// Lunera Schutz: eingebauter Schutz vor Werbung und Trackern (Port von linux/src/browser/shield.js und der
// Shield Logik in host/LumenBrowser.cs). Liste: data/blocklist.txt plus feste Grundliste.
//   "a domain"        Werbung (Subdomains eingeschlossen)     "t domain"        Tracker/Analyse
//   "x domain/pfad"   nur Adressen, deren Pfad so beginnt     "x domain/*text"  nur Adressen, deren Pfad den Text enthaelt
// Staerke: off | mild (nur Werbung) | normal (Werbung und Tracker) | strict (zusaetzlich Koederdateien wie /ads.js
// und allgemeine Werbeflaechen), dazu Schalter (ads, trackers, cosmetic, yt, auto) und eigene Staerken je Website.
// Seitenaufrufe selbst und Anfragen an die eigene Website werden nie gesperrt.
// Einstellungen: Prefs lumen.shield.* (ueber browser.lumenShieldHost), damit die Einstellungsseite sie direkt nutzt.
'use strict';

const BASE = [
  'doubleclick.net', 'googlesyndication.com', 'googleadservices.com', 'google-analytics.com', 'googletagmanager.com',
  'googletagservices.com', 'adservice.google.com', 'pagead2.googlesyndication.com', 'amazon-adsystem.com',
  'adnxs.com', 'adsrvr.org', 'advertising.com', 'taboola.com', 'outbrain.com', 'criteo.com', 'criteo.net',
  'rubiconproject.com', 'pubmatic.com', 'openx.net', 'casalemedia.com', 'smartadserver.com', 'adform.net',
  'scorecardresearch.com', 'quantserve.com', 'moatads.com', 'hotjar.com', 'mouseflow.com', 'crazyegg.com',
  'ads-twitter.com', 'analytics.twitter.com', 'static.ads-twitter.com',
  'bat.bing.com', 'clarity.ms', 'yieldlab.net', 'ioam.de', 'xiti.com', 'chartbeat.com', 'chartbeat.net',
  'media.net', 'zedo.com', 'teads.tv', '3lift.com', 'sharethrough.com', 'indexww.com', 'bidswitch.net',
  'adsafeprotected.com', 'doubleverify.com', 'serving-sys.com', 'mathtag.com', 'everesttech.net',
  'demdex.net', 'omtrdc.net', '2o7.net', 'krxd.net', 'bluekai.com', 'exelator.com', 'agkn.com',
  'adition.com', 'stroeerdigitalgroup.de', 'emetriq.de', 'theadex.com', 'seedtag.com', 'adscale.de',
  'mc.yandex.ru', 'an.yandex.ru', 'adsco.re', 'popads.net', 'propellerads.com', 'exoclick.com'
];
const BASE_PATHS = [['yandex.ru', '/ads', 'a']];
const BAIT_FILES = new Set(['ads.js', 'pagead.js', 'adsbygoogle.js', 'show_ads.js', 'prebid.js', 'advertisement.js']);

// YouTube Werbung: nur Anfragen, die Werbung laden oder zaehlen (Videos und Player bleiben unberuehrt)
const YT_PATTERNS = [
  [/(^|\.)youtube\.com$/, /^\/pagead\//], [/(^|\.)youtube\.com$/, /^\/api\/stats\/ads/], [/(^|\.)youtube\.com$/, /^\/get_midroll_/],
  [/(^|\.)youtube\.com$/, /^\/ptracking/], [/(^|\.)youtube\.com$/, /^\/pcs\/activeview/], [/(^|\.)youtube\.com$/, /^\/youtubei\/v1\/player\/ad_break/],
  [/(^|\.)youtube-nocookie\.com$/, /^\/pagead\//], [/(^|\.)youtube-nocookie\.com$/, /^\/api\/stats\/ads/]
];
const YT_MATCHES = ['*://*.youtube.com/*', '*://*.youtube-nocookie.com/*'];
const MODES = new Set(['off', 'mild', 'normal', 'strict']);
const MODE_LABEL = { off: 'Off', mild: 'Gentle', normal: 'Normal', strict: 'Strict' };

let map = null;          // Domain -> 'a' | 't'
let paths = new Map();   // Domain -> [[fragment, kind]]
const since = new Date();
const byDomain = new Map(), bySite = new Map();
let ads = 0, trackers = 0;

const cfg = { mode: 'normal', ads: true, trackers: true, cosmetic: true, yt: true, auto: true, sites: {}, autoSites: {} };
// Nur bis zum Ende der Sitzung (nie in den Prefs): automatische Lockerungen und Regeln aus privaten Fenstern.
// Eine Website kann so den Schutz nicht dauerhaft fuer sich abschalten, und private Fenster hinterlassen keine Spur.
const temp = { sites: {}, auto: {} };
let sitesEff = {};
function recompute() { sitesEff = Object.assign({}, cfg.sites, temp.sites); }

function normHost(h) { return String(h || '').trim().toLowerCase().replace(/^www\./, ''); }

function load(listText) {
  const m = new Map(), ps = new Map();
  for (const d of BASE) m.set(d, 'a');
  for (const [h, f, k] of BASE_PATHS) ps.set(h, [[f, k]]);
  for (const raw of String(listText || '').split('\n')) {
    const l = raw.trim();
    if (l.length < 3 || l[0] === '#' || l[1] !== ' ') continue;
    const kind = l[0] === 't' ? 't' : 'a';
    const e = l.slice(2).trim().toLowerCase();
    const sl = e.indexOf('/');
    if (sl < 0) { m.set(e, kind); continue; }
    const host = e.slice(0, sl);
    let frag = e.slice(sl);
    if (frag.startsWith('/*')) frag = frag.slice(2);
    if (!host || frag.length < 2) continue;
    if (!ps.has(host)) ps.set(host, []);
    ps.get(host).push([frag, kind]);
  }
  map = m; paths = ps;
}

// Domain und ihre uebergeordneten Domains (mindestens zwei Teile)
function* parents(host) {
  let h = String(host || '').toLowerCase();
  for (;;) {
    yield h;
    const dot = h.indexOf('.');
    if (dot < 0 || h.indexOf('.', dot + 1) < 0) return;
    h = h.slice(dot + 1);
  }
}

function kind(host) {
  if (!host || !map) return '';
  for (const h of parents(host)) { const k = map.get(h); if (k) return k; }
  return '';
}

// Pfad Eintrag: "/x" = Pfad beginnt mit /x (danach Ende oder "/"), sonst: Pfad enthaelt den Text
function pathKind(host, pathName) {
  if (!paths.size) return '';
  const p = String(pathName || '').toLowerCase();
  for (const h of parents(host)) {
    for (const [f, k] of paths.get(h) || []) {
      if (f[0] === '/') { if (p.startsWith(f) && (f.endsWith('/') || p.length === f.length || p[f.length] === '/')) return k; }
      else if (p.includes(f)) return k;
    }
  }
  return '';
}

// Regel fuer die ganze Website (bild.de statt m.bild.de; bei co.uk, com.au usw. drei Teile)
function repairSite(host) {
  if (/^[\d.]+$/.test(host) || String(host).includes(':')) return String(host).toLowerCase();   // IP Adresse: ganz
  const parts = String(host || '').toLowerCase().split('.');
  const n = parts.length >= 3 && ['co', 'com', 'org', 'net', 'gov', 'ac', 'edu', 'or', 'ne'].includes(parts[parts.length - 2]) ? 3 : 2;
  return parts.slice(-n).join('.');
}

function parse(u) { try { return new URL(u); } catch (e) { return null; } }

// Staerke fuer eine Website (eigene Regel, auch fuer uebergeordnete Domains; sonst die allgemeine)
function modeFor(host) {
  let h = String(host || '').toLowerCase();
  if (!h) return cfg.mode;
  for (;;) {
    if (Object.prototype.hasOwnProperty.call(sitesEff, h)) return sitesEff[h];
    const dot = h.indexOf('.');
    if (dot < 0) return cfg.mode;
    h = h.slice(dot + 1);
  }
}
function modeForUrl(pageUrl) { const p = parse(pageUrl); return p && p.hostname ? modeFor(p.hostname) : cfg.mode; }
function ytOn() { return cfg.yt && modeFor('www.youtube.com') !== 'off'; }
// Website mit eigener Regel (Hostname ohne "www." oder eine uebergeordnete Domain)
function ruleHost(h) {
  for (let x = h; x; x = x.includes('.') ? x.slice(x.indexOf('.') + 1) : '') if (sitesEff[x]) return x;
  return null;
}

// 'a' (Werbung), 't' (Tracker) oder '' (durchlassen)
function check(url, pageUrl, mainFrame, thirdParty) {
  if (mainFrame) return '';
  const mode = modeForUrl(pageUrl);
  if (mode === 'off') return '';
  const u = parse(url);
  if (!u || !/^(https?|wss?):$/.test(u.protocol)) return '';
  const host = u.hostname.toLowerCase();
  for (const [h, p] of YT_PATTERNS) if (h.test(host) && p.test(u.pathname)) return ytOn() ? 'a' : '';
  const k = kind(host) || pathKind(host, u.pathname);
  if (!k) {
    // Koederdateien wie /ads.js auf der eigenen Website nur in der Staerke "streng"
    if (mode !== 'strict' || !cfg.ads) return '';
    const file = u.pathname.slice(u.pathname.lastIndexOf('/') + 1).toLowerCase();
    return BAIT_FILES.has(file) ? 'a' : '';
  }
  // Eigene Website nie sperren. Firefox meldet thirdParty nach der Public Suffix List; sonst Rueckfall mit repairSite
  if (thirdParty === false) return '';
  const p = parse(pageUrl);
  if (thirdParty === undefined && p && p.hostname && repairSite(p.hostname) === repairSite(host)) return '';
  if (k === 't' && (!cfg.trackers || mode === 'mild')) return '';
  if (k === 'a' && !cfg.ads) return '';
  return k;
}

// Ersatzskript fuer gesperrte Google Skripte (Name oder null)
function surrogateName(url) {
  const u = parse(url);
  if (!u) return null;
  const h = u.hostname.toLowerCase(), p = u.pathname.toLowerCase();
  if (h.endsWith('googletagmanager.com') && (p === '/gtm.js' || p.startsWith('/gtag/js'))) return 'gtm';
  if (h.endsWith('google-analytics.com') && p.endsWith('/analytics.js')) return 'ga';
  if (h.endsWith('google-analytics.com') && (p === '/ga.js' || p === '/urchin.js' || p.endsWith('/gtag/js'))) return 'gtm';
  if (h.endsWith('googlesyndication.com') && p.endsWith('/adsbygoogle.js')) return 'adsbygoogle';
  if ((h.endsWith('doubleclick.net') || h.endsWith('googletagservices.com')) && p.endsWith('/gpt.js')) return 'gpt';
  return null;
}

// ---------------------------------------------------------------- Einstellungen (Prefs lumen.shield.*)

function applyPrefs(d) {
  if (!d || typeof d !== 'object') return;
  const b = k => typeof d[k] !== 'boolean' || d[k];
  const sites = {};
  if (d.sites && typeof d.sites === 'object') {
    for (const [k, v] of Object.entries(d.sites)) {
      const h = normHost(k);
      const sm = v && typeof v === 'object' ? v.mode : v;
      if (h && h.length < 254 && MODES.has(sm)) sites[h] = sm;
    }
  }
  cfg.mode = MODES.has(d.mode) ? d.mode : 'normal';
  cfg.ads = b('ads'); cfg.trackers = b('trackers'); cfg.cosmetic = b('cosmetic'); cfg.yt = b('yt'); cfg.auto = b('auto');
  cfg.sites = sites;
  cfg.autoSites = d.autoSites && typeof d.autoSites === 'object' ? d.autoSites : {};
  recompute();
}

async function reloadPrefs() {
  try { applyPrefs(await browser.lumenShieldHost.getPrefs()); } catch (e) { console.error('Lunera Schutz: Einstellungen', e); }
  await syncScripts();
}

function savePrefs() {
  return browser.lumenShieldHost.setPrefs({ mode: cfg.mode, sites: cfg.sites, autoSites: cfg.autoSites });
}

// ---------------------------------------------------------------- Skripte in den Seiten

let pageReg = null, pageRegBusy = Promise.resolve();
async function registerPageScript() {
  // Fuer das Skript in den Seiten (wie window.__lumenFlags.sh im Lunera fuer Windows)
  const flags = { m: cfg.mode, c: cfg.cosmetic ? 1 : 0, s: sitesEff };
  const old = pageReg;
  pageReg = null;
  if (old) { try { await old.unregister(); } catch (e) { } }
  pageReg = await browser.contentScripts.register({
    matches: ['http://*/*', 'https://*/*'],
    allFrames: true,
    matchAboutBlank: true,
    runAt: 'document_start',
    js: [{ code: 'var __lumenShieldFlags = ' + JSON.stringify(flags) + ';' }, { file: 'content/page.js' }]
  });
}

async function syncYt() {
  const want = ytOn();
  let have = false;
  try { have = (await browser.scripting.getRegisteredContentScripts({ ids: ['lumen-yt'] })).length > 0; } catch (e) { }
  if (want && !have) {
    await browser.scripting.registerContentScripts([{
      id: 'lumen-yt', matches: YT_MATCHES, js: ['content/youtube-adblock.js'], runAt: 'document_start',
      allFrames: true, world: 'MAIN', persistAcrossSessions: false
    }]);
  } else if (!want && have) {
    await browser.scripting.unregisterContentScripts({ ids: ['lumen-yt'] });
  }
}

function syncScripts() {
  pageRegBusy = pageRegBusy.then(async () => {
    try { await registerPageScript(); } catch (e) { console.error('Lunera Schutz: Seitenskript', e); }
    try { await syncYt(); } catch (e) { console.error('Lunera Schutz: YouTube Skript', e); }
  });
  return pageRegBusy;
}

// ---------------------------------------------------------------- Tabs, Zaehler, Abzeichen

const tabs = new Map();   // tabId -> { blocked, blockedSite, repairedSite, toast }
function tabState(id) {
  let t = tabs.get(id);
  if (!t) { t = { blocked: 0, blockedSite: '', repairedSite: '', toast: null }; tabs.set(id, t); }
  return t;
}
const badgeTimers = new Map();
function badge(tabId) {
  if (tabId < 0 || badgeTimers.has(tabId)) return;
  badgeTimers.set(tabId, setTimeout(() => {
    badgeTimers.delete(tabId);
    const t = tabs.get(tabId);
    const n = t ? t.blocked : 0;
    browser.browserAction.setBadgeText({ tabId, text: n > 0 ? (n > 999 ? '999+' : String(n)) : '' }).catch(() => { });
  }, 200));
}

function count(url, pageUrl, k, tabId, priv) {
  const u = parse(url), p = parse(pageUrl);
  const d = u ? u.hostname.toLowerCase() : '?', s = p && p.hostname ? p.hostname.toLowerCase() : '?';
  // private Fenster hinterlassen im Schutzbericht keine Namen, nur die Summen zaehlen mit
  if (!priv) {
    const e = byDomain.get(d) || { c: 0, k };
    e.c++;
    byDomain.set(d, e);
    bySite.set(s, (bySite.get(s) || 0) + 1);
  }
  if (k === 't') trackers++; else ads++;
  if (tabId >= 0) {
    const t = tabState(tabId);
    t.blocked++;
    if (p && p.hostname) t.blockedSite = repairSite(p.hostname);
    badge(tabId);
  }
}

function pageOf(d) {
  if (d.frameAncestors && d.frameAncestors.length) return d.frameAncestors[d.frameAncestors.length - 1].url;
  return d.documentUrl || d.originUrl || '';
}

function onRequest(d) {
  if (d.type === 'main_frame') {
    if (d.tabId >= 0) { const t = tabState(d.tabId); t.blocked = 0; t.blockedSite = ''; badge(d.tabId); }
    return undefined;
  }
  const page = pageOf(d);
  if (/^moz-extension:/.test(page) || /^moz-extension:/.test(d.originUrl || '')) return undefined;
  const k = check(d.url, page, false, d.thirdParty);
  if (!k) return undefined;
  count(d.url, page, k, d.tabId, !!d.incognito);
  if (d.type === 'script') {
    const s = surrogateName(d.url);
    if (s) return { redirectUrl: browser.runtime.getURL('surrogates/' + s + '.js') };
  }
  return { cancel: true };
}

browser.webRequest.onBeforeRequest.addListener(onRequest, { urls: ['<all_urls>'] }, ['blocking']);
browser.tabs.onRemoved.addListener(id => { tabs.delete(id); });

// Hinweis nach der automatischen Reparatur, sobald die neu geladene Seite steht
browser.webNavigation.onCompleted.addListener(d => {
  if (d.frameId !== 0) return;
  const t = tabs.get(d.tabId);
  if (!t || !t.toast) return;
  const m = t.toast;
  t.toast = null;
  browser.tabs.sendMessage(d.tabId, Object.assign({ t: 'toast' }, m), { frameId: 0 }).catch(() => { });
});

// ---------------------------------------------------------------- Automatische Reparatur
// repair.js meldet eine Sperre gegen Werbeblocker ("wall") oder eine leere Seite ("blank"). Schutz fuer die Website
// lockern (Sperre: aus, leere Seite: eine Stufe sanfter), Seite neu laden und einen Hinweis mit Rueckgaengig zeigen.
async function shieldRepair(tabId, pageUrl, reason) {
  if (!cfg.auto) return;
  const p = parse(pageUrl);
  if (!p || !/^https?:$/.test(p.protocol)) return;
  const st = repairSite(p.hostname);
  const t = tabState(tabId);
  if (reason !== 'wall' && t.blocked === 0 && t.blockedSite !== st) return;
  if (t.repairedSite === st) return;   // hoechstens einmal je Website und Tab
  const cur = modeFor(st);
  if (cur === 'off') return;
  const next = reason === 'wall' ? 'off' : cur === 'strict' ? 'normal' : cur === 'normal' ? 'mild' : 'off';
  t.repairedSite = st;
  temp.sites[st] = next;
  temp.auto[st] = { prev: cur, reason, t: Date.now() };
  recompute();
  let priv = false;
  try { priv = !!(await browser.tabs.get(tabId)).incognito; } catch (e) { }
  t.toast = { site: st, mode: next, prev: cur, reason, label: MODE_LABEL[next], keep: !priv };
  await syncScripts();
  const again = /adblock/i.test(p.pathname) ? p.protocol + '//' + p.host + '/' : p.href;
  setTimeout(() => {
    if (again === p.href) browser.tabs.reload(tabId).catch(() => { });
    else browser.tabs.update(tabId, { url: again }).catch(() => { });
  }, 200);
}

async function undoRepair(tabId, st, prev) {
  if (!st || !MODES.has(prev)) return;
  if (temp.sites[st]) {
    delete temp.sites[st]; delete temp.auto[st];
    recompute();
    await syncScripts();
    setTimeout(() => browser.tabs.reload(tabId).catch(() => { }), 150);
    return;
  }
  const sites = Object.assign({}, cfg.sites), autoSites = Object.assign({}, cfg.autoSites);
  sites[st] = prev;
  delete autoSites[st];
  if (prev === cfg.mode) delete sites[st];
  cfg.sites = sites; cfg.autoSites = autoSites;
  recompute();
  await savePrefs();
  await syncScripts();
  setTimeout(() => browser.tabs.reload(tabId).catch(() => { }), 150);
}

// Lockerung aus dem Hinweis dauerhaft uebernehmen (nur auf ausdruecklichen Klick, nicht in privaten Fenstern)
async function keepRepair(st) {
  const a = temp.auto[st];
  if (!a || !temp.sites[st]) return;
  const mode = temp.sites[st];
  delete temp.sites[st]; delete temp.auto[st];
  cfg.sites = Object.assign({}, cfg.sites, { [st]: mode });
  cfg.autoSites = Object.assign({}, cfg.autoSites, { [st]: a });
  recompute();
  await savePrefs();
  await syncScripts();
}

// Staerke nur fuer eine Website ('' = wie ueberall); wie setShieldSite in der Oberflaeche.
// In privaten Fenstern gilt die Regel nur bis zum Ende der Sitzung.
async function setSiteMode(st, mode, priv) {
  if (!st) return;
  // Die automatische Lockerung liegt unter der Hauptdomain: auch dort aufheben, sonst gilt sie auf m.example.de weiter
  const r = ruleHost(st);
  for (const x of [st, r]) if (x) { delete temp.sites[x]; delete temp.auto[x]; }
  recompute();
  if (priv) {
    // '' gegen eine gespeicherte Regel: fuer diese Sitzung ausdruecklich die allgemeine Staerke
    if (MODES.has(mode)) temp.sites[st] = mode;
    else if (ruleHost(st)) temp.sites[st] = cfg.mode;
    recompute();
    await syncScripts();
    return;
  }
  const sites = Object.assign({}, cfg.sites), autoSites = Object.assign({}, cfg.autoSites);
  if (r && r !== st) { delete sites[r]; delete autoSites[r]; }
  if (MODES.has(mode)) sites[st] = mode; else delete sites[st];
  delete autoSites[st];
  cfg.sites = sites; cfg.autoSites = autoSites;
  recompute();
  await savePrefs();
  await syncScripts();
}

// ---------------------------------------------------------------- Schutzbericht

function report() {
  const p = n => String(n).padStart(2, '0');
  return {
    since: `${since.getFullYear()}-${p(since.getMonth() + 1)}-${p(since.getDate())} ${p(since.getHours())}:${p(since.getMinutes())}`,
    ads, trackers, listSize: (map ? map.size : 0) + [...paths.values()].reduce((a, l) => a + l.length, 0),
    domains: [...byDomain].map(([domain, e]) => ({ domain, count: e.c, kind: e.k === 't' ? 'Tracker' : 'Werbung' })),
    sites: [...bySite].map(([s, c]) => ({ site: s, count: c }))
  };
}

function reportHtml(r) {
  const esc = s => String(s == null ? '' : s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
  const doms = (r.domains || []).slice().sort((a, b) => b.count - a.count);
  const sts = (r.sites || []).slice().sort((a, b) => b.count - a.count);
  const total = (r.ads || 0) + (r.trackers || 0);
  const row = (a, b, c) => `<tr><td>${a}</td><td class="n">${b}</td>${c != null ? `<td>${c}</td>` : ''}</tr>`;
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="color-scheme" content="light dark"><title>Lunera protection report</title><style>
:root{--bg:#f4f5fb;--fg:#1a1d33;--fg2:#5b6080;--card:#fff;--edge:#e3e5f0;--acc:#6d5ce8}
@media (prefers-color-scheme:dark){:root{--bg:#0b0d1d;--fg:#eef0ff;--fg2:#a3a9cc;--card:#151933;--edge:#262b4d}}
body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.5 'Segoe UI',system-ui,sans-serif}main{max-width:880px;margin:0 auto;padding:40px 24px}
h1{font-size:28px;margin:0 0 4px}p.s{color:var(--fg2);margin:0 0 28px}.k{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin-bottom:28px}
.k div{background:var(--card);border:1px solid var(--edge);border-radius:16px;padding:16px 18px}.k b{display:block;font-size:30px}.k span{color:var(--fg2);font-size:13px}
h2{font-size:17px;margin:28px 0 10px}table{width:100%;border-collapse:collapse;background:var(--card);border:1px solid var(--edge);border-radius:14px;overflow:hidden}
td,th{padding:9px 14px;border-bottom:1px solid var(--edge);text-align:left;font-size:14px}th{color:var(--fg2);font-weight:600}td.n{text-align:right;font-variant-numeric:tabular-nums}
</style></head><body><main><h1>Lunera protection report</h1><p class="s">Blocked since ${esc(r.since)} · List: ${esc(r.listSize)} domains</p>
<div class="k"><div><b>${total}</b><span>Requests blocked</span></div><div><b>${esc(r.ads)}</b><span>Ads</span></div><div><b>${esc(r.trackers)}</b><span>Trackers</span></div></div>
<h2>Blocked services</h2><table><tr><th>Domain</th><th style="text-align:right">Requests</th><th>Type</th></tr>${doms.map(d => row(esc(d.domain), d.count, esc(d.kind === 'Werbung' ? 'Ad' : d.kind))).join('') || row('·', 0, '')}</table>
<h2>By site</h2><table><tr><th>Site</th><th style="text-align:right">Blocked</th></tr>${sts.map(s => row(esc(s.site), s.count)).join('') || row('·', 0)}</table>
</main></body></html>`;
}

// Datei speichern (fragt nach dem Ort); true = gespeichert
async function saveHtml(name, content) {
  const url = URL.createObjectURL(new Blob([String(content || '')], { type: 'text/html' }));
  try {
    await browser.downloads.download({ url, filename: String(name || 'Lunera-protection-report.html').replace(/[\\/:*?"<>|]/g, '_'), saveAs: true });
    return true;
  } catch (e) {
    return false;
  } finally {
    setTimeout(() => URL.revokeObjectURL(url), 60000);
  }
}
function exportReport() {
  return saveHtml('Lunera-protection-report-' + new Date().toISOString().slice(0, 10) + '.html', reportHtml(report()));
}

// ---------------------------------------------------------------- Nachrichten

async function popupState(tabId) {
  let tab = null;
  try { tab = await browser.tabs.get(tabId); } catch (e) { }
  const url = tab ? tab.url || '' : '';
  const p = parse(url);
  const web = !!(p && /^https?:$/.test(p.protocol));
  const host = web ? p.hostname.toLowerCase() : '';
  const st = normHost(host);
  const own = st ? ruleHost(st) : null;
  const t = tabs.get(tabId);
  return {
    web, host: host.replace(/^www\./, ''), site: st, own: own ? sitesEff[own] : '', mode: web ? modeFor(host) : cfg.mode,
    auto: !!(own && (temp.auto[own] || cfg.autoSites[own])), blocked: t ? t.blocked : 0
  };
}

// Seitenskripte (sender.tab gesetzt) duerfen nur melden, Stile nachreichen und die Lockerung ihres eigenen Tabs
// zuruecknehmen oder behalten. Alles andere nur aus dem Popup der Erweiterung.
const extPage = u => typeof u === 'string' && u.startsWith(browser.runtime.getURL(''));
browser.runtime.onMessage.addListener((m, sender) => {
  if (!m || typeof m !== 'object' || !sender || sender.id !== browser.runtime.id) return undefined;
  if (sender.tab) {
    const st = tabs.get(sender.tab.id);
    const own = st && st.repairedSite && m.site === st.repairedSite;
    switch (m.t) {
      case 'broken':
        if (sender.frameId === 0) shieldRepair(sender.tab.id, sender.url || sender.tab.url, m.r === 'wall' ? 'wall' : 'blank');
        return undefined;
      case 'undo': return own ? undoRepair(sender.tab.id, m.site, m.prev) : undefined;
      case 'keep': return own && !sender.tab.incognito ? keepRepair(m.site) : undefined;
      case 'cosmetic':
        // Rueckfall, wenn die Seite eingefuegte Stile verbietet (Content Security Policy)
        return browser.tabs.insertCSS(sender.tab.id, { code: String(m.css || '').slice(0, 200000), frameId: sender.frameId, runAt: 'document_start', cssOrigin: 'user' }).catch(() => { });
    }
    return undefined;
  }
  if (!extPage(sender.url)) return undefined;
  switch (m.t) {
    case 'state': return popupState(m.tabId);
    case 'set-site': return browser.tabs.get(m.tabId).then(t => setSiteMode(m.site, m.mode, !!t.incognito), () => setSiteMode(m.site, m.mode, false));
    case 'undo': return undoRepair(m.tabId, m.site, m.prev);
    case 'export': return exportReport();
    case 'settings': return browser.lumenShieldHost.openSettings();
  }
  return undefined;
});

browser.lumenShieldHost.onPrefsChanged.addListener(() => { reloadPrefs(); });
browser.lumenShieldHost.onRequest.addListener(async (k, data) => {
  if (k === 'report') return report();
  if (k === 'save') return saveHtml(data && data.name, data && data.content);
  if (k === 'export') return exportReport();
  if (k === 'ping') return true;
  return null;
});

// ---------------------------------------------------------------- Start

// Grundliste gilt ab der ersten Anfrage; erst die gespeicherten Einstellungen, dann die grosse Liste
load('');
(async () => {
  await reloadPrefs();
  try {
    const r = await fetch(browser.runtime.getURL('data/blocklist.txt'));
    load(await r.text());
  } catch (e) { console.error('Lunera Schutz: Liste', e); }
})();
