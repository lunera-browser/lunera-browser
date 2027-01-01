// Lunera – Browser-Oberfläche. Tabs, Adressleiste, Menüs und Anmeldung mit dem Lunera-Konto (dasselbe Konto wie in Lunera Vault).
// Die Webseiten selbst laufen in Chromium-Ansichten des Programms (host\LumenBrowser.cs);
// diese Oberfläche steuert sie über Nachrichten.

import { APP_NAME, APP_VERSION, APP_SLOGANS_BY_LANG } from './config.js';
import { icon, logoSvg } from './icons.js';
import { applyDesign, SCHEMES, CUSTOM_DEFAULT } from '../shared/design.js';
import * as C from '../shared/crypto.js';
import { Api, ApiError, normalizeServerUrl } from '../shared/api.js';
const PRIVAT = typeof Services !== 'undefined' && Services.prefs.getBoolPref('lunera.private.edition', false);
import { LocalBackend } from '../shared/local.js';
import { setLanguage, resolveLanguage, LANGUAGES, AUTO_LABEL, locale, currentLanguage, translate } from './i18n-browser.js';
import { IS_WIN, IS_MAC, macCombo } from './platform.js';

const $ = s => document.querySelector(s);
const host = window.chrome && window.chrome.webview;
const NEWTAB = 'https://lumen.internal/newtab.html';
const isInternal = u => typeof u === 'string' && u.startsWith('https://lumen.internal/');
const isNewtab = u => !u || u === 'about:blank' || u.startsWith(NEWTAB);

// ====================================================================== kleine Helfer

function h(tag, attrs, ...kids) {
  const el = document.createElement(tag);
  if (attrs) for (const [k, v] of Object.entries(attrs)) {
    if (v == null || v === false) continue;
    if (k.startsWith('on') && typeof v === 'function') el.addEventListener(k.slice(2), v);
    else if (k === 'class') el.className = v;
    else if (k === 'style') el.style.cssText = v;
    else if (k === 'html') el.innerHTML = v;
    else if (k === 'value') el.value = v;
    else if (k === 'checked') el.checked = !!v;
    else if (v === true) el.setAttribute(k, '');
    else el.setAttribute(k, v);
  }
  for (const c of kids.flat(Infinity)) if (c != null && c !== false) el.append(c.nodeType ? c : document.createTextNode(String(c)));
  return el;
}
const iconBtn = (name, title, onclick, cls = '') => h('button', { class: 'icon-btn ' + cls, type: 'button', title, 'aria-label': title, onclick }, icon(name));
const sleep = ms => new Promise(r => setTimeout(r, ms));
// replaceChildren ohne leere Einträge (null würde sonst als Text „null“ erscheinen)
const fill = (el, ...kids) => el.replaceChildren(...kids.flat(Infinity).filter(k => k != null && k !== false));
const debounceMap = new Map();
function later(key, ms, fn) {
  const old = debounceMap.get(key);
  if (old) clearTimeout(old.timer);
  const entry = { fn, timer: setTimeout(() => { debounceMap.delete(key); fn(); }, ms) };
  debounceMap.set(key, entry);
}
function dropLater(key) { const e = debounceMap.get(key); if (e) { clearTimeout(e.timer); debounceMap.delete(key); } }
// Alles Ausstehende sofort speichern (vor dem Schließen des Fensters)
function flushAll() {
  for (const [key, e] of [...debounceMap.entries()]) {
    if (!key.startsWith('kv:')) continue;
    clearTimeout(e.timer); debounceMap.delete(key);
    try { const r = e.fn(); if (r && r.catch) r.catch(() => {}); } catch (err) { console.error(err); }
  }
}
// Ausstehende Speicherungen verwerfen, ohne sie auszuführen (Abmelden/Anmeldebildschirm: sie gehören zum alten Konto)
function dropPendingSaves() { for (const key of [...debounceMap.keys()]) if (key.startsWith('kv:')) dropLater(key); }

function hostOf(url) {
  try { const u = new URL(/^[a-z][a-z0-9+.-]*:\/\//i.test(url) ? url : 'https://' + url); return u.hostname.replace(/^www\./, '').toLowerCase(); } catch { return ''; }
}
const sameSite = (a, b) => !!a && !!b && (a === b || a.endsWith('.' + b) || b.endsWith('.' + a));
function fmtTime(t) { return new Date(t).toLocaleTimeString(locale(), { hour: '2-digit', minute: '2-digit' }); }
function dayLabel(t) {
  const d = new Date(t), today = new Date(); today.setHours(0, 0, 0, 0);
  const diff = Math.round((today - new Date(d.getFullYear(), d.getMonth(), d.getDate())) / 864e5);
  if (diff === 0) return 'Heute';
  if (diff === 1) return 'Gestern';
  return d.toLocaleDateString(locale(), { weekday: 'long', day: 'numeric', month: 'long' });
}
function esc(s) { return String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c])); }
async function sha(text) {
  const b = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(text));
  return [...new Uint8Array(b)].map(x => x.toString(16).padStart(2, '0')).join('');
}

// ====================================================================== Verbindung zum Programm

// Anfrage-Nummern mit eigenem Präfix pro Seite: Antworten an eine frühere (abgestürzte) Oberfläche werden ignoriert
const RPC_PREFIX = String(crypto.randomUUID ? crypto.randomUUID() : Math.random().toString(36).slice(2)).replace(/[^a-z0-9]/gi, '').slice(0, 8);
let rpcN = 0;
const pending = new Map();
const mock = !host;   // Vorschau im normalen Browser (ohne Programm)
function call(c, args = {}) { return callT(c, args, 0); }
// Anfrage mit Zeitgrenze (ms > 0): die Oberfläche wartet nie endlos auf das Programm
function callT(c, args = {}, ms = 0) {
  if (mock) return Promise.resolve(mockCall(c, args));
  const id = RPC_PREFIX + ':' + (++rpcN);
  return new Promise((resolve, reject) => {
    let timer = 0;
    if (ms > 0) timer = setTimeout(() => { pending.delete(id); reject(new Error('timeout')); }, ms);
    pending.set(id, { resolve: v => { clearTimeout(timer); resolve(v); }, reject: e => { clearTimeout(timer); reject(e); } });
    host.postMessage(JSON.stringify({ c, id, ...args }));
  });
}
function send(c, args = {}) {
  if (mock) { mockCall(c, args); return; }
  host.postMessage(JSON.stringify({ c, ...args }));
}
if (host) host.addEventListener('message', e => {
  const m = e.data;
  if (!m || typeof m !== 'object') return;
  if ('r' in m) {
    if (typeof m.r !== 'string' || m.r.indexOf(RPC_PREFIX + ':') !== 0) return;   // Antwort an eine andere Seite
    const p = pending.get(m.r);
    if (!p) return;
    pending.delete(m.r);
    if (m.e) p.reject(new Error(m.e)); else p.resolve(m.v);
    return;
  }
  if (m.ev) onEvent(m.ev, m);
});

// Server von Lunera Vault im Heimnetz: Anfragen laufen über das Programm (die Oberfläche selbst ist https)
class HostApi extends Api {
  async req(method, path, body) {
    if (this.demo) return super.req(method, path, body);
    const r = await call('http', { method, url: this.base + path, body: body ? JSON.stringify(body) : null, token: this.token || null });
    if (!r || !r.status) throw new ApiError('Lunera-Vault-Server nicht erreichbar. Läuft der Homeserver und bist du im Heimnetz?', 0);
    let data = null;
    try { data = r.body ? JSON.parse(r.body) : null; } catch { /* leer */ }
    if (r.status < 200 || r.status >= 300) throw new ApiError((data && data.error) || `Fehler ${r.status}`, r.status, data);
    return data;
  }
}

// ====================================================================== Zustand

const DEFAULTS = {
  theme: null,          // null = wie Lunera Vault; sonst 'system' | 'light' | 'dark'
  design: 'lock',       // 'lock' = Farben aus Lunera Vault, 'own' = eigenes Farbschema
  scheme: 'nacht',
  layout: 'vertical',   // 'vertical' (Tabs in der Seitenleiste) | 'horizontal'
  addrPos: 'top',       // Adressleiste: 'top' | 'bottom' | 'side' (in der Seitenleiste, nur bei senkrechten Tabs)
  tabsPos: 'top',       // Tableiste bei Tabs oben: 'top' | 'bottom'
  ntLayout: 'full',     // Startseite zeigt: 'full' | 'empty' | 'shortcuts' | 'search'
  sidebar: true,
  bookmarksBar: false,  // Favoritenleiste unter der Adressleiste (standardmäßig aus)
  v: 2,
  engine: 'ddg',
  startup: 'restore',   // 'restore' | 'newtab'
  adblock: true,
  ytAdblock: true,     // eigener YouTube-Werbeblocker (wirkt, wenn der Werbeblocker an ist)
  // Werbeblocker: Stärke ('off' | 'mild' | 'normal' | 'strict'), Auswahl, automatische Reparatur und eigene Stärke je Website
  // (sites: Hostname ohne „www.“ → Stärke; autoSites: von der Reparatur gesetzt, mit vorheriger Stärke)
  shield: { mode: 'normal', ads: true, trackers: true, yt: true, cosmetic: true, auto: true, sites: {}, autoSites: {} },
  httpsOnly: true,    // http-Seiten im Internet automatisch über https
  smartscreen: true,
  tracking: 'strict',
  brightness: 100,
  night: 'off',         // Nachtmodus: 'off' | 'on' | 'auto' (nach Uhrzeit)
  nightWarmth: 50,
  nightFrom: '20:00',
  nightTo: '07:00',
  webDark: true,        // Webseiten im Erscheinungsbild von Lunera anzeigen (hell/dunkel)
  sleepMin: 30,
  pinnedExt: []        // Erweiterungen, die direkt in der Leiste stehen
};

const S = {
  win: null,            // Infos vom Programm (Fenster-Nr., privat, Start-Adresse …)
  shared: {},           // lumen-data.json von Lunera Vault (Konten, Anzeigenamen, Profilbilder, Design)
  user: null,           // angemeldetes Konto
  vault: null,          // { key, items, api, token, authHash }
  settings: { ...DEFAULTS },
  tabs: [],
  active: null,
  closed: [],
  bookmarks: [],
  shortcuts: [],
  history: [],
  favicons: {},
  max: false,
  fs: false,
  find: { open: false, q: '', count: 0, index: 0, cs: false },
  loginSel: null,
  loginOther: false,
  pending2fa: null,
  loaded: {},           // welche Bereiche (settings, bookmarks …) wirklich gelesen wurden – nur diese werden gespeichert
  sessionReady: false,  // Sitzung darf gespeichert werden (erst nach erfolgreichem Laden/Wiederherstellen)
  dataWarn: null,       // Hinweis „Daten konnten nicht gelesen werden“ (Bereiche, Wiederholungen)
  sharedLoaded: false,  // lumen-data.json mindestens einmal erfolgreich gelesen
  readOnly: false       // Lunera läuft schon in einer anderen Windows-Sitzung: nichts speichern
};

const ephemeral = () => !S.user || S.user.guest || (S.win && S.win.private);

// ---------------------------------------------------------------- Gespeicherte Daten (Schlüssel/Wert im Programm)
// Grundregel: Was nicht gelesen werden konnte, wird nie überschrieben. Lesefehler und „gibt es noch nicht“ sind verschieden.
class KvReadError extends Error {}
const kv = {
  // → { state: 'ok' | 'missing', value } – wirft bei einem Lesefehler
  async read(key) {
    const r = await call('kv-get', { key });
    if (r == null || r.s === 'missing') return { state: 'missing', value: undefined };
    if (r.s !== 'ok' || typeof r.v !== 'string') throw new KvReadError('Lesefehler ' + key);
    try { return { state: 'ok', value: JSON.parse(r.v) }; } catch { throw new KvReadError('Ungültiger Inhalt ' + key); }
  },
  // mit Wiederholungen; wirft, wenn es nicht klappt
  async strict(key, def, tries = 3) {
    for (let i = 0; ; i++) {
      try { const r = await kv.read(key); return r.value == null ? def : r.value; }
      catch (e) { if (i >= tries - 1) { send('log', { msg: String(e && e.message) }); throw e; } await sleep(250 * (i + 1)); }
    }
  },
  // NUR für Werte, die nie zurückgeschrieben werden (onboarded, uiLang, lastAccount)
  async get(key, def) { try { return await kv.strict(key, def, 2); } catch { return def; } },
  set(key, value, opt = {}) {
    if (S.readOnly) return opt.sync ? Promise.reject(new Error('schreibgeschützt')) : Promise.resolve(1);
    return call('kv-set', { key, value: JSON.stringify(value === undefined ? null : value), sync: !!opt.sync, allowShrink: !!opt.allowShrink });
  }
};
const ukey = name => S.user.uid + '.' + name;
const STORE_LABEL = { settings: 'Einstellungen', bookmarks: 'Lesezeichen', shortcuts: 'Verknüpfungen', history: 'Verlauf', searches: 'Suchverlauf', favicons: 'Website-Symbole', downloads: 'Downloads', session: 'Letzte Sitzung' };
// Was gespeichert wird, wird erst beim Speichern gelesen (nie ein veralteter Stand vom Zeitpunkt des Auftrags)
const PERSIST = {
  settings: () => S.settings, bookmarks: () => S.bookmarks, shortcuts: () => S.shortcuts, history: () => S.history, searches: () => S.searches,
  favicons: () => S.favicons, downloads: () => downloadsForSave(), session: () => sessionData()
};
// Verlauf, Suchen, Downloads und Symbole werden im Programm zusammengeführt (mehrere Fenster überschreiben sich nicht)
const MERGE_KINDS = { history: true, searches: true, downloads: true, favicons: true };
const shrinkOk = new Set(), replaceOk = new Set();
const removedQ = { history: new Set(), searches: new Set(), downloads: new Set(), favicons: new Set() };
// opt.allowShrink: ausdrückliches Löschen durch den Benutzer; opt.replace: ganze Liste ersetzen (Verlauf löschen …);
// opt.removed: einzeln gelöschte Einträge (bleiben auch nach dem Zusammenführen gelöscht)
// Abgleich zwischen Fenstern: was zuletzt auf der Platte stand (Schlüssel). Ein Eintrag, der dort stand und jetzt fehlt,
// wurde in einem anderen Fenster gelöscht; ein Eintrag, der nie dort stand, ist eine eigene, noch nicht gespeicherte Ergänzung.
const syncedKeys = { history: new Set(), searches: new Set(), downloads: new Set() };
// Ersetzen (Verlauf löschen, Liste leeren): Antworten und Meldungen von davor dürfen den geleerten Stand nicht zurückholen
const replaceGen = { history: 0, searches: 0, downloads: 0, favicons: 0 }, replaceDone = { history: 0, searches: 0, downloads: 0, favicons: 0 };
const replacePending = name => replaceDone[name] < replaceGen[name];
function diskList(name, v) {
  if (!Array.isArray(v)) return null;
  if (name === 'history') return normHistory(v);
  if (name === 'downloads') return v.map(e => (e && e.old ? e : normDl(e))).filter(Boolean);
  return v;
}
function markSynced(name, disk) {
  if (!syncedKeys[name]) return;
  const d = diskList(name, disk);
  syncedKeys[name] = new Set((d || []).map(e => entryKey(name, e)).filter(k => k != null));
}
// Stand der Platte übernehmen: eigene Einträge bleiben nur, wenn sie dort stehen oder noch nie dort standen
function rebaseList(name, local, disk) {
  if (!syncedKeys[name]) return mergeList(name, local, disk);
  const d = diskList(name, disk);
  if (!d) return local || [];
  const synced = syncedKeys[name];
  const onDisk = new Set(d.map(e => entryKey(name, e)).filter(k => k != null));
  const keep = (local || []).filter(e => {
    if (name === 'downloads' && e && e.state === 'running' && !e.old) return true;
    const k = entryKey(name, e);
    return k != null && (onDisk.has(k) || !synced.has(k));
  });
  syncedKeys[name] = onDisk;
  return mergeList(name, keep, d);
}
function saveUser(name, ms = 600, opt = {}) {
  if (!S.user || S.user.guest || !S.win) return;
  if (S.win.private && name !== 'bookmarks' && name !== 'settings') return;
  if (opt.removed && removedQ[name]) for (const r of opt.removed) if (r != null) removedQ[name].add(r);
  if (S.readOnly) return;
  if (!S.loaded[name]) { warnNotSaved(name); return; }
  if (opt.replace && MERGE_KINDS[name]) replaceGen[name]++;
  if (name === 'session' && !S.sessionReady) return;
  const k = ukey(name), uid = S.user.uid;
  if (opt.allowShrink) shrinkOk.add(k);
  if (opt.replace) replaceOk.add(k);
  later('kv:' + k, ms, () => {
    if (!S.user || S.user.uid !== uid || !S.loaded[name]) return;
    return persistNow(name, k);
  });
  if (SYNC_NAMES.includes(name)) syncSoon(name);   // Server-Konto: Änderung auch auf den Homeserver
}
function persistNow(name, k) {
  const allow = shrinkOk.delete(k), replace = replaceOk.delete(k);
  const value = PERSIST[name]();
  if (name === 'session' && !(value.tabs && value.tabs.length) && !S.userClosedAll) return;   // Sitzung nie ungewollt leeren
  if (MERGE_KINDS[name]) return mergeSave(name, k, value, replace, allow);
  return kv.set(k, value, { allowShrink: allow }).catch(e => send('log', { msg: 'kv-set ' + k + ': ' + (e && e.message) }));
}
async function mergeSave(name, k, value, replace, allow) {
  if (S.readOnly) return;
  const uid = S.user && S.user.uid;
  const removed = replace ? [] : [...removedQ[name]];
  const gen = replaceGen[name];
  let text;
  try {
    text = await call('kv-merge', { key: k, kind: replace ? 'replace' : name, value: JSON.stringify(value), removed: removed.length ? removed : undefined });
  } catch (e) {
    // nichts geschrieben (z. B. Datei gerade nicht lesbar): später erneut versuchen, der Stand bleibt im Speicher
    send('log', { msg: 'kv-merge ' + k + ': ' + (e && e.message) });
    if (S.user && S.user.uid === uid) {
      // gleich wieder vormerken: eine Speicherung dazwischen darf nicht zusammenführen statt zu ersetzen
      if (replace) replaceOk.add(k);
      if (allow) shrinkOk.add(k);
      setTimeout(() => saveUser(name, 100, { allowShrink: allow }), 5000);
    }
    return;
  }
  for (const r of removed) removedQ[name].delete(r);
  if (replace) replaceDone[name] = Math.max(replaceDone[name], gen);
  if (!S.user || S.user.uid !== uid || typeof text !== 'string' || name === 'favicons') return;   // Symbole: kein Abgleich (nur Zwischenspeicher)
  // inzwischen wurde die Liste geleert (oder das Leeren ist noch nicht gespeichert): diese Antwort ist veraltet
  if (replaceGen[name] !== gen || replacePending(name)) return;
  let merged; try { merged = JSON.parse(text); } catch { return; }
  S[name] = rebaseList(name, S[name], merged);
  if (name === 'downloads') { renderDlButton(); if (dlList && dlList.isConnected) renderDlList(); }
}
// Eintrags-Schlüssel wie im Programm: Verlauf url|t, Suchen der Text, Downloads die Kennung (sonst url|t)
function entryKey(name, e) {
  if (typeof e === 'string') return e;
  if (!e || typeof e !== 'object') return null;
  if (name === 'downloads') return e.sid || (e.url + '|' + e.t);
  if (name === 'searches') return e.q || e.text || null;
  return e.url + '|' + e.t;
}
// Download aus der Datei: Kennung als sid (die Nummer id gehört zu laufenden Downloads des Programms)
function normDl(d) {
  if (!d || typeof d !== 'object') return null;
  const { id, ...rest } = d;
  return { ...rest, sid: d.sid || (typeof id === 'string' ? id : undefined), old: true };
}
function normHistory(v) { return (Array.isArray(v) ? v.filter(e => e && typeof e.url === 'string') : []).sort((a, b) => (a.t || 0) - (b.t || 0)); }
// Vereinigung: eigener Stand zuerst, dazu was es nur auf der Platte gibt; gerade gelöschte Einträge bleiben draußen
function mergeList(name, local, incoming) {
  if (name === 'favicons') {
    const out = { ...(incoming && typeof incoming === 'object' && !Array.isArray(incoming) ? incoming : {}), ...(local || {}) };
    for (const r of removedQ.favicons) delete out[r];
    return out;
  }
  if (!Array.isArray(incoming)) return local || [];
  if (name === 'downloads') incoming = incoming.map(normDl).filter(Boolean);
  const rm = removedQ[name] || new Set(), seen = new Set(), out = [];
  const add = e => { const k = entryKey(name, e); if (k == null || seen.has(k) || rm.has(k)) return; seen.add(k); out.push(e); };
  (local || []).forEach(add); incoming.forEach(add);
  if (name === 'history') { out.sort((a, b) => (a.t || 0) - (b.t || 0)); if (out.length > 4000) out.splice(0, out.length - 4000); }
  else if (name === 'searches') out.splice(60);
  else if (name === 'downloads') {
    out.sort((a, b) => (b.t || 0) - (a.t || 0));
    let n = 0;
    return out.filter(d => d.state === 'running' && !d.old ? true : ++n <= 100);
  }
  return out;
}
function downloadsForSave() {
  return S.downloads.filter(d => d.state !== 'running').slice(0, 30).map(d => {
    const o = { file: d.file, path: d.path, url: d.url, total: d.total, received: d.received, state: d.state, t: d.t };
    if (d.sid) o.id = d.sid;
    return o;
  });
}
// Bereich noch nicht geladen: nichts speichern (würde die Datei überschreiben), Änderungen bleiben im Speicher
function warnNotSaved(name) {
  if (!S.user || S.user.guest) return;
  if (!S.dataWarn || !S.dataWarn.names.has(name)) showDataWarning([name]);
  warnNotSaved.done = warnNotSaved.done || new Set();
  if ((name === 'bookmarks' || name === 'settings') && !warnNotSaved.done.has(name)) {
    warnNotSaved.done.add(name);
    toast(translate('Noch nicht geladen:') + ' ' + translate(STORE_LABEL[name]) + ' – ' + translate('Änderungen werden gespeichert, sobald die Daten geladen sind.'), true, 'warn');
  }
}
const toastSeen = new Map();
function toastOnce(msg, ic = 'warn', ms = 60000) {
  const t = toastSeen.get(msg);
  if (t && Date.now() - t < ms) return;
  toastSeen.set(msg, Date.now());
  toast(msg, true, ic);
}

// ---------------------------------------------------------------- Hinweisleisten (bleiben stehen, bis sie erledigt sind)
const banners = new Map();
function showBanner(key, text, actions = [], ic = 'warn') {
  const old = banners.get(key);
  const el = h('div', { class: 'toast lumen-banner', role: 'alert',
    style: 'height:auto;min-height:34px;padding:9px 12px 9px 16px;border-radius:16px;max-width:min(760px,calc(100vw - 32px));white-space:normal;line-height:1.4;font-weight:500;flex-wrap:wrap;row-gap:6px;animation:none' },
    icon(ic), h('span', { style: 'flex:1 1 260px;min-width:0' }, text),
    actions.length ? h('span', { style: 'display:flex;gap:6px;flex:none;margin-left:auto' }, actions) : null);
  if (old && old.isConnected) old.replaceWith(el); else $('#toast').prepend(el);
  banners.set(key, el);
  setTimeout(() => { if (el.isConnected && S.screen === 'browser') revealOverContent('banner:' + key, el, () => el.isConnected); }, 60);
  return el;
}
function hideBanner(key) {
  const el = banners.get(key);
  banners.delete(key);
  if (holes.has('banner:' + key)) setHole('banner:' + key, null);
  if (el) el.remove();
}
const bannerBtn = (label, fn, primary = false) => h('button', { class: 'btn btn-sm' + (primary ? ' btn-primary' : ''), type: 'button', onclick: fn }, label);

// Ein Teil der Daten konnte nicht gelesen werden: Hinweis, „Erneut laden“ und automatische Wiederholung (1 min)
function showDataWarning(failed) {
  if (!S.dataWarn) S.dataWarn = { names: new Set(), tries: 0, timer: 0, busy: false, sessionLate: undefined };
  const W = S.dataWarn;
  for (const n of failed) W.names.add(n);
  if (!W.timer && W.names.size) {
    W.timer = setInterval(() => {
      if (S.dataWarn !== W || ++W.tries > 12) { clearInterval(W.timer); W.timer = 0; return; }
      reloadFailedKeys();
    }, 5000);
  }
  renderDataWarning();
}
function clearDataWarning() {
  const W = S.dataWarn;
  if (W && W.timer) clearInterval(W.timer);
  S.dataWarn = null;
  hideBanner('data');
}
function renderDataWarning() {
  const W = S.dataWarn;
  if (!W) { hideBanner('data'); return; }
  if (!W.names.size && W.sessionLate === undefined) { clearDataWarning(); return; }
  if (W.names.size) {
    showBanner('data', 'Ein Teil deiner Daten (' + [...W.names].map(n => translate(STORE_LABEL[n] || n)).join(', ') + ') konnte gerade nicht gelesen werden. Damit nichts verloren geht, speichert Lunera diese Bereiche erst wieder, wenn sie geladen sind.',
      [bannerBtn('Erneut laden', () => reloadFailedKeys(), true)]);
  } else {
    showBanner('data', 'Deine letzte Sitzung konnte jetzt geladen werden.',
      [bannerBtn('Letzte Sitzung wiederherstellen', () => restoreLateSession(true), true), bannerBtn('Ausblenden', () => restoreLateSession(false))], 'info');
  }
}
// Nachladen: was jetzt lesbar ist, mit den Änderungen zusammenführen, die der Benutzer inzwischen gemacht hat
async function reloadFailedKeys() {
  const W = S.dataWarn;
  if (!W || W.busy || !S.user || S.user.guest) return;
  W.busy = true;
  const uid = S.user.uid;
  try {
    for (const n of [...W.names]) {
      if (S.loaded[n]) { W.names.delete(n); continue; }
      let val;
      try { val = await kv.strict(ukey(n), undefined, 1); } catch { continue; }
      if (!S.user || S.user.uid !== uid || S.dataWarn !== W) return;
      W.names.delete(n);
      if (n === 'session') {   // nicht automatisch öffnen: der Benutzer entscheidet
        S.loaded.session = true;
        if (val && Array.isArray(val.tabs) && val.tabs.length) W.sessionLate = val;
        else { S.restoredOnce = true; S.sessionReady = true; }
        continue;
      }
      const changed = mergeLate(n, val);
      S.loaded[n] = true;
      rerenderStore(n);
      if (changed) saveUser(n, 300);
    }
  } finally { W.busy = false; }
  if (S.dataWarn === W) renderDataWarning();
}
function mergeLate(n, val) {
  if (n === 'settings') {
    const loaded = val && typeof val === 'object' && !Array.isArray(val) ? val : {};
    const base = S.settingsBase || {};
    const touched = Object.keys(S.settings).filter(k => JSON.stringify(S.settings[k]) !== JSON.stringify(base[k]));
    const next = { ...DEFAULTS, ...loaded };
    for (const k of touched) next[k] = S.settings[k];
    S.settings = next; S.settingsBase = null;
    return touched.length > 0;
  }
  if (n === 'bookmarks') {
    const loaded = Array.isArray(val) ? val : [];
    const have = new Set(loaded.map(b => b && b.url));
    const extra = S.bookmarks.filter(b => b && !have.has(b.url));
    S.bookmarks = loaded.concat(extra);
    return extra.length > 0;
  }
  if (n === 'history') { const had = S.history.length; S.history = rebaseList('history', S.history, normHistory(val)); return had > 0; }
  if (n === 'favicons') { const had = Object.keys(S.favicons).length; S.favicons = mergeList('favicons', S.favicons, val); return had > 0; }
  const had = (S[n] || []).filter(d => !(n === 'downloads' && d.state === 'running')).length;
  S[n] = rebaseList(n, S[n] || [], val);
  return had > 0;
}
function rerenderStore(n) {
  if (S.screen !== 'browser') return;
  if (n === 'settings') { applyTheme(); applyLayout(); renderStatic(); renderBookmarkBar(); }
  else if (n === 'bookmarks') { renderBookmarkBar(); renderToolbarState(); pushNewtabs(); }
  else if (n === 'shortcuts') { pushNewtabs(); loadMissingFavicons(); }
  else if (n === 'downloads') renderDlButton();
}

// ====================================================================== Abgleich mit dem Homeserver (alle Geräte eines Kontos)
// Favoriten, Startseiten-Verknüpfungen, Verlauf, Suchen und Einstellungen eines Server-Kontos liegen zusätzlich verschlüsselt
// auf dem Homeserver (GET/PUT /api/sync/<bereich>). Verschlüsselt wird hier mit dem Tresor-Schlüssel – der Server sieht
// nur „v1.…“. Zusammengeführt wird dreiseitig mit dem zuletzt abgeglichenen Stand („base“): so bleiben Änderungen beider
// Seiten erhalten und Löschungen kommen auch auf den anderen Geräten an.
const SYNC_NAMES = ['settings', 'bookmarks', 'shortcuts', 'history', 'searches'];
const SYNC = { st: null, busy: new Map(), timer: new Map(), poll: 0, last: 0 };
// nur das erste Fenster eines Server-Kontos gleicht ab (weitere Fenster bekommen die Änderungen über die gemeinsamen Daten)
function syncOn() {
  return !!(S.screen === 'browser' && S.user && !S.user.guest && S.user.scope && /^https?:/.test(S.user.scope) && S.vault && S.vault.key && S.vault.api && S.win && S.win.first && !S.win.private && !S.readOnly);
}
const syncKey = (name, e) => name === 'history' ? e.url + '|' + e.t : name === 'searches' ? String(e).toLowerCase() : e.url;
const same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const clone = v => JSON.parse(JSON.stringify(v));   // Basis als Kopie – sonst ändert sie sich mit der Liste mit
function syncLocal(name) {
  if (name === 'settings') { const o = {}; for (const [k, v] of Object.entries(S.settings)) if (!same(v, DEFAULTS[k])) o[k] = v; return o; }
  return S[name] || [];
}
// dreiseitig zusammenführen
function syncMerge(name, base, local, remote) {
  if (name === 'settings') {
    const b = base || {}, out = { ...remote };
    for (const k of new Set([...Object.keys(local), ...Object.keys(b)])) {
      const lc = !same(local[k], b[k]);
      if (lc) { if (k in local) out[k] = local[k]; else delete out[k]; }
    }
    return out;
  }
  base = base || [];
  if (same(remote, base)) return local;
  if (same(local, base)) return remote;
  const K = e => syncKey(name, e);
  const B = new Map(base.map(e => [K(e), e])), L = new Map(local.map(e => [K(e), e])), R = new Map(remote.map(e => [K(e), e]));
  const out = [], seen = new Set();
  for (const r of remote) {
    const k = K(r);
    if (seen.has(k) || (!L.has(k) && B.has(k))) continue;   // hier gelöscht
    const l = L.get(k), b = B.get(k);
    out.push(l && (!b || !same(l, b)) ? l : r); seen.add(k);
  }
  const added = [];
  for (const l of local) { const k = K(l); if (seen.has(k) || (B.has(k) && !R.has(k))) continue; added.push(l); seen.add(k); }   // drüben gelöscht → weg
  let res = name === 'searches' ? [...added, ...out] : [...out, ...added];
  if (name === 'history') { res = normHistory(res); if (res.length > 4000) res = res.slice(res.length - 4000); }
  if (name === 'searches') res = res.slice(0, 60);
  return res;
}
function syncApply(name, val) {
  if (same(val, syncLocal(name))) return;
  if (name === 'settings') { S.settings = { ...DEFAULTS, ...val }; saveUser('settings', 300, { allowShrink: true }); }
  else { S[name] = val; saveUser(name, 300, MERGE_KINDS[name] ? { replace: true, allowShrink: true } : { allowShrink: true }); }
  rerenderStore(name);
  if (name === 'settings') pushNewtabs();
}
async function syncReq(method, path, body) {
  const V = S.vault;
  V.api.token = V.token;
  try { return await V.api.req(method, path, body); }
  catch (e) {
    if (e.status !== 401) throw e;
    const r = await V.api.login({ username: S.user.username, authHash: V.authHash });   // Sitzung abgelaufen: neu anmelden
    V.token = V.api.token = r.token;
    return V.api.req(method, path, body);
  }
}
async function syncState() {
  if (!SYNC.st) { try { SYNC.st = (await kv.strict(ukey('sync'), {})) || {}; } catch { SYNC.st = {}; } }
  return SYNC.st;
}
function syncSaveState() { const uid = S.user && S.user.uid; later('sync-state', 1000, () => { if (S.user && S.user.uid === uid) kv.set(ukey('sync'), SYNC.st).catch(() => {}); }); }
// einen Bereich abgleichen: holen, zusammenführen, übernehmen, ggf. hochladen (bei Konflikt bis zu dreimal)
async function syncOne(name, remoteHint) {
  if (!syncOn() || !S.loaded[name]) return;
  if (SYNC.busy.get(name)) { SYNC.busy.set(name, 'again'); return; }
  SYNC.busy.set(name, true);
  const uid = S.user.uid;
  try {
    const st = await syncState();
    const me = st[name] || { rev: -1, base: null };
    let remote = remoteHint || null;
    for (let round = 0; round < 3; round++) {
      if (!remote) remote = await syncReq('GET', '/api/sync/' + name);
      if (!S.user || S.user.uid !== uid) return;
      const rv = remote.data ? await C.decryptJson(S.vault.key, remote.data) : null;
      const local = syncLocal(name);
      const merged = rv == null ? local : (me.rev === remote.rev ? local : syncMerge(name, me.base, local, rv));
      syncApply(name, merged);
      if (rv != null && same(merged, rv)) { st[name] = { rev: remote.rev, base: clone(merged) }; syncSaveState(); return; }
      try {
        const data = await C.encryptJson(S.vault.key, merged);
        const r = await syncReq('PUT', '/api/sync/' + name, { data, baseRev: remote.rev || 0 });
        st[name] = { rev: r.rev, base: clone(merged) }; syncSaveState();
        return;
      } catch (e) {
        if (e.status !== 409 || !e.data) throw e;
        me.base = rv; me.rev = remote.rev;           // anderes Gerät war schneller: dessen Stand als neue Basis
        remote = { rev: e.data.rev, data: e.data.data };
      }
    }
  } catch (e) { send('log', { msg: 'sync ' + name + ': ' + (e && e.message) }); }
  finally {
    const again = SYNC.busy.get(name) === 'again';
    SYNC.busy.delete(name);
    if (again) syncSoon(name, 500);
  }
}
// ---------------------------------------------------------------------- Link-Vorschau (Alt + auf Link zeigen)
const PEEK = { el: null, url: null };
function showPeek(url) {
  if (!url || S.screen !== 'browser') return;
  if (PEEK.el && PEEK.url === url) return;
  PEEK.url = url;
  const frame = h('div', { class: 'peek-frame' });
  const done = () => { if (!PEEK.el) return; PEEK.el = null; call('peek-close').catch(() => {}); };
  const openTab = bg => { const u = PEEK.url; done(); closeOverlay(); newTab(u, { active: !bg, after: S.active }); };
  const el = h('div', { class: 'panel glass glass-strong peek' },
    h('div', { class: 'panel-head' }, icon('eye'),
      h('div', { class: 'peek-title' }, h('b', null, hostOf(url)), h('span', null, prettyUrl(url))),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => openTab(true) }, icon('plus'), 'Im Hintergrund öffnen'),
      h('button', { class: 'btn btn-sm btn-primary', type: 'button', onclick: () => openTab(false) }, icon('external'), 'Als Tab öffnen'),
      iconBtn('x', 'Schließen (Esc)', () => { done(); closeOverlay(); })),
    frame);
  if (PEEK.el) closeOverlay(true);
  PEEK.el = el;
  openPanel(el, { focus: false, onClose: done });
  // Position des Vorschaufelds an das Programm geben, sobald das Fenster steht (nach der Einblend-Animation)
  setTimeout(() => {
    if (PEEK.el !== el) return;
    const r = frame.getBoundingClientRect();
    call('peek-show', { url, x: r.left, y: r.top, w: r.width, h: r.height }).catch(() => {});
  }, 260);
}
window.addEventListener('resize', () => { if (PEEK.el) { PEEK.el = null; call('peek-close').catch(() => {}); closeOverlay(); } });

// ---------------------------------------------------------------------- Offene Tabs auf anderen Geräten
// Bereich „opentabs“ auf dem Server (verschlüsselt): { <Geräte-ID>: { name, at, tabs:[{url,title}] } }. Jedes Gerät
// schreibt nur seinen eigenen Eintrag; Einträge, die 14 Tage nicht aktualisiert wurden, fallen weg.
const DEV = { id: null, name: null, timer: 0, last: null, rev: -1, remote: {} };
async function devInfo() {
  if (!DEV.id) {
    let readOk = true;
    try { DEV.id = await kv.strict('deviceId', null); } catch { DEV.id = null; readOk = false; }
    if (!DEV.id) { DEV.id = (crypto.randomUUID ? crypto.randomUUID() : String(Math.random()).slice(2)).replace(/-/g, '').slice(0, 16); if (readOk) kv.set('deviceId', DEV.id).catch(() => {}); }
  }
  if (!DEV.name) { try { DEV.name = await call('device-name'); } catch { DEV.name = null; } DEV.name = DEV.name || 'PC'; }
  return DEV;
}
function devTabsSoon(tabs) {
  if (!syncOn()) return;
  const list = (tabs || []).filter(t => /^https?:/.test(t.url || '')).slice(0, 60).map(t => ({ url: t.url, title: t.title || '' }));
  if (same(list, DEV.last)) return;
  clearTimeout(DEV.timer);
  DEV.timer = setTimeout(() => devTabsPush(list), 6000);
}
async function devTabsPush(list) {
  if (!syncOn()) return;
  const uid = S.user.uid;
  try {
    await devInfo();
    let remote = await syncReq('GET', '/api/sync/opentabs');
    for (let round = 0; round < 3; round++) {
      if (!S.user || S.user.uid !== uid) return;
      const map = (remote.data ? await C.decryptJson(S.vault.key, remote.data) : null) || {};
      const now = Date.now();
      for (const [k, v] of Object.entries(map)) if (!v || now - (v.at || 0) > 14 * 864e5) delete map[k];
      map[DEV.id] = { name: DEV.name, at: now, tabs: list };
      try {
        const r = await syncReq('PUT', '/api/sync/opentabs', { data: await C.encryptJson(S.vault.key, map), baseRev: remote.rev || 0 });
        DEV.last = list; DEV.rev = r.rev;
        delete map[DEV.id]; DEV.remote = map;
        return;
      } catch (e) {
        if (e.status !== 409 || !e.data) throw e;
        remote = { rev: e.data.rev, data: e.data.data };
      }
    }
  } catch (e) { send('log', { msg: 'opentabs: ' + (e && e.message) }); }
}
// Tabs der anderen Geräte holen (bei jeder Abgleich-Runde, nur wenn sich etwas geändert hat)
async function devTabsPull(meta) {
  if (!syncOn()) return;
  const m = meta && meta.opentabs;
  if (!m || m.rev === DEV.rev) return;
  try {
    await devInfo();
    const r = await syncReq('GET', '/api/sync/opentabs');
    const map = (r.data ? await C.decryptJson(S.vault.key, r.data) : null) || {};
    DEV.rev = r.rev;
    delete map[DEV.id];
    const changed = !same(map, DEV.remote);
    DEV.remote = map;
    if (changed) { pushNewtabs(); autoOpenDeviceTabs(); }   // Startseiten zeigen die Tabs der anderen Geräte gleich an
  } catch (e) { send('log', { msg: 'opentabs holen: ' + (e && e.message) }); }
}
// Tabs, die auf anderen Geräten (gleiches Konto) offen sind, hier automatisch mit öffnen – als schlafende Tabs, die erst
// beim Anklicken laden. Jede Adresse nur einmal: schließt man so einen Tab, kommt er nicht wieder (Merkliste pro Gerät).
const devSeenKey = () => 'lumen.devSeen.' + (S.user ? akey(S.user) : '');
function autoOpenDeviceTabs() {
  if (S.settings.devAuto === false || !S.user || S.user.guest || (S.win && S.win.private)) return;
  let seen;
  try { seen = new Set(JSON.parse(localStorage.getItem(devSeenKey()) || '[]')); } catch { seen = new Set(); }
  const have = new Set(S.tabs.map(t => t.pendingUrl || t.url));
  let n = 0;
  for (const d of Object.values(DEV.remote || {})) {
    if (!d || !Array.isArray(d.tabs)) continue;
    for (const t of d.tabs) {
      if (!t || typeof t.url !== 'string' || !/^https?:/i.test(t.url) || seen.has(t.url)) continue;
      seen.add(t.url);
      if (have.has(t.url)) continue;
      have.add(t.url);
      newTab(t.url, { lazy: true, title: t.title || hostOf(t.url), end: true });
      n++;
    }
  }
  try { localStorage.setItem(devSeenKey(), JSON.stringify([...seen].slice(-500))); } catch { /* egal */ }
  if (n) { renderTabs(); toast(n + ' ' + translate(n === 1 ? 'Tab von einem anderen Gerät geöffnet' : 'Tabs von anderen Geräten geöffnet'), false, 'devices'); }
}
function openDeviceTabs() {
  const devs = Object.entries(DEV.remote || {}).filter(([, v]) => v && Array.isArray(v.tabs) && v.tabs.length).sort((a, b) => (b[1].at || 0) - (a[1].at || 0));
  const fmt = t => { try { return new Date(t).toLocaleString(locale(), { weekday: 'short', hour: '2-digit', minute: '2-digit' }); } catch { return ''; } };
  const body = h('div', { class: 'panel-body' },
    !syncOn() ? h('div', { class: 'notice' }, icon('info'), h('span', null, PRIVAT ? 'Tabs von anderen Geräten gibt es mit einem Konto auf deinem Server – dort angemeldete Geräte zeigen sich hier gegenseitig ihre offenen Tabs.' : 'Tabs von anderen Geräten gibt es in dieser Version noch nicht.'))
      : !devs.length ? h('div', { class: 'empty', style: 'padding:18px 4px' }, 'Noch keine anderen Geräte mit offenen Tabs. Melde dich auf deinem Handy oder einem anderen PC mit demselben Konto an.')
      : devs.map(([, d]) => h('div', { class: 'dev-block' },
        h('div', { class: 'sec-title' }, icon(/handy|phone|android/i.test(d.name) ? 'phone' : 'monitor'), ' ', d.name, h('span', { class: 'dev-at' }, fmt(d.at))),
        d.tabs.map(t => h('button', { class: 'dev-tab', type: 'button', title: t.url, onclick: () => { closeOverlay(); newTab(t.url, { active: true, after: S.active }); } },
          h('span', { class: 'fav' }, S.favicons[hostOf(t.url)] ? h('img', { src: S.favicons[hostOf(t.url)], alt: '' }) : icon('globe')),
          h('span', { class: 'dev-t' }, t.title || prettyUrl(t.url)), h('span', { class: 'dev-u' }, hostOf(t.url)))),
        h('button', { class: 'btn btn-sm', type: 'button', style: 'margin-top:6px', onclick: () => { closeOverlay(); for (const t of d.tabs) newTab(t.url, { active: false }); } }, icon('plus'), 'Alle öffnen'))));
  openPanel(h('div', { class: 'panel glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('devices'), h('h2', null, 'Tabs von anderen Geräten'), iconBtn('x', 'Schließen (Esc)', closeOverlay)), body), { focus: false });
  syncPoll(true);
}

// nach einer Änderung: kurz warten, dann hochladen
function syncSoon(name, ms = 4000) {
  if (!SYNC_NAMES.includes(name) || !syncOn()) return;
  if (SYNC.st && SYNC.st[name] && same(syncLocal(name), SYNC.st[name].base)) return;   // nichts Neues (z. B. gerade vom Server übernommen)
  clearTimeout(SYNC.timer.get(name));
  SYNC.timer.set(name, setTimeout(() => { SYNC.timer.delete(name); syncOne(name); }, ms));
}
// regelmäßig nachsehen, ob ein anderes Gerät etwas geändert hat (nur die Versionsnummern – klein)
async function syncPoll(force) {
  if (!syncOn() || (!force && document.hidden) || Date.now() - SYNC.last < 15000) return;
  SYNC.last = Date.now();
  try {
    const st = await syncState();
    const meta = (await syncReq('GET', '/api/sync')).collections || {};
    for (const n of SYNC_NAMES) {
      const m = meta[n], mine = st[n];
      // drüben neuer – oder hier etwas, das noch nicht oben ist (z. B. offline geändert)
      if (!m || !mine || m.rev !== mine.rev || (S.loaded[n] && !same(syncLocal(n), mine.base))) await syncOne(n);
    }
    await devTabsPull(meta);
  } catch (e) { send('log', { msg: 'sync-poll: ' + (e && e.message) }); }
}
function syncStart() {
  SYNC.st = null; SYNC.last = 0;
  clearInterval(SYNC.poll);
  if (!syncOn()) return;
  setTimeout(() => syncPoll(true), 1500);
  SYNC.poll = setInterval(() => syncPoll(false), 45000);
}
window.addEventListener('focus', () => syncPoll(false));
// Sitzung, die erst später lesbar war: nur auf Wunsch öffnen; danach (oder beim Ausblenden) wieder normal speichern
async function restoreLateSession(open) {
  const W = S.dataWarn;
  if (!W || W.sessionLate === undefined) return;
  const sess = W.sessionLate;
  W.sessionLate = undefined;
  if (open && sess && Array.isArray(sess.tabs)) await openSessionTabs(sess);
  S.loaded.session = true; S.restoredOnce = true; S.sessionReady = true;
  saveSession();
  renderDataWarning();
}
// Tabs einer gespeicherten Sitzung zusätzlich öffnen (im Hintergrund, laden erst beim Anklicken)
async function openSessionTabs(sess) {
  if (Array.isArray(sess.groups)) for (const g of sess.groups) if (g && g.id && !groupById(g.id)) S.groups.push(g);
  for (const t of sess.tabs) {
    if (!t || !t.url) continue;
    await newTab(t.url, { active: false, lazy: true, title: t.title, pinned: !!t.pinned, end: true, group: t.group && groupById(t.group) ? t.group : null, ws: t.ws || null });
  }
  cleanupGroups(); renderTabs();
}

// ====================================================================== Konten aus Lunera Vault

const AV_COLORS = [['#8b7cf6', '#5b8cf0'], ['#e59ac8', '#a57cf0'], ['#4fd1dc', '#3c86d8'], ['#5fb4f0', '#5466d8']];
const akey = a => a.scope + '|' + a.username;
function displayName(a) { return (S.shared.displayNames && S.shared.displayNames[akey(a)]) || a.username; }
function shadeHex(hex, f) {
  const m = /^#?([0-9a-f]{6})$/i.exec(hex || '');
  if (!m) return hex;
  const n = parseInt(m[1], 16), c = [(n >> 16) & 255, (n >> 8) & 255, n & 255], t = f < 0 ? 0 : 255, p = Math.abs(f);
  return '#' + c.map(v => Math.round((t - v) * p + v).toString(16).padStart(2, '0')).join('');
}
// Profilbild genau wie in Lunera Vault: eigenes Foto, sonst Anfangsbuchstabe in eigener Farbe oder Designfarbe
function userAvatar(a, cls = '') {
  if (a.guest) return h('div', { class: 'avatar user ' + cls, style: 'background:linear-gradient(135deg,#7a8499,#4c5364)' }, icon('user'));
  const k = akey(a);
  const pic = S.shared.avatars && S.shared.avatars[k];
  if (pic) return h('div', { class: 'avatar user photo ' + cls }, h('img', { src: pic, alt: '' }));
  const col = S.shared.avatarColors && S.shared.avatarColors[k];
  const bg = col ? `linear-gradient(135deg, ${col}, ${shadeHex(col, -0.28)})` : 'var(--accent)';
  return h('div', { class: 'avatar user ' + cls, style: `background:${bg}` }, (displayName(a).trim()[0] || '?').toUpperCase());
}
function scopeLabel(scope) {
  if (scope === 'local') return IS_WIN ? 'Dieser PC' : 'Dieses Gerät';
  try { return 'Homeserver ' + new URL(scope).host; } catch { return 'Homeserver'; }
}

function accountList() {
  const d = S.shared || {};
  const out = [], seen = new Set();
  const add = (scope, username) => { const a = { scope, username }; if (!seen.has(akey(a))) { seen.add(akey(a)); out.push(a); } };
  const lv = (d.localVault && d.localVault.users) || {};
  for (const u of (d.accounts && d.accounts.local) || []) if (lv[u]) add('local', u);
  for (const u of Object.keys(lv)) add('local', u);
  for (const [scope, list] of Object.entries(d.accounts || {})) if (scope !== 'local') for (const u of list || []) add(scope, u);
  // zuletzt verwendetes Konto zuerst
  const last = S.lastAccount;
  out.sort((x, y) => (akey(y) === last) - (akey(x) === last));
  return out;
}

// → true, wenn gelesen. Bei einem Lesefehler bleibt der bisherige Stand (nie „leer“ annehmen).
async function loadShared() {
  let text;
  try { text = await call('shared'); }
  catch (e) { send('log', { msg: 'shared: ' + (e && e.message) }); return false; }
  if (text == null || text === '') { S.shared = {}; S.sharedLoaded = true; return true; }   // Datei gibt es noch nicht
  try {
    const d = JSON.parse(text);
    if (!d || typeof d !== 'object') return false;
    S.shared = d; S.sharedLoaded = true; return true;
  } catch { return false; }
}

function makeApi(a) {
  const api = new HostApi();
  if (a.scope === 'local') {
    const saved = JSON.parse(JSON.stringify(S.shared.localVault || { users: {}, invites: {} }));
    api.demo = new LocalBackend(saved, async () => { /* nur lesen – Lunera Vault bleibt Eigentümer der Daten */ });
  } else api.base = a.scope;
  return api;
}

// ====================================================================== Design

function lockPrefs() { return S.shared.prefs || {}; }
// Design des Browsers: eigenständig (Farbschema, hell/dunkel) – nicht mehr an den Passwort-Manager gekoppelt
// Grau gibt es nicht mehr: ältere Einstellungen mit Grau gelten als Hell
function themeChoice() { const t = S.settings.theme; return t === 'gray' ? 'light' : t === 'light' || t === 'dark' ? t : 'system'; }
// Hell oder dunkel wie das Fenster, nicht wie die Vorgabe für Webseiten
const lightQuery = () => { let w; try { w = window.browsingContext.topChromeWindow; } catch { /* egal */ } return (w || window).matchMedia('(prefers-color-scheme: light)'); };
function mode() {
  const t = themeChoice();
  if (t === 'light' || t === 'dark') return t;
  return lightQuery().matches ? 'light' : 'dark';
}
// Design-Vorschauen: bei „Auto“ beide Varianten (links hell, rechts dunkel), sonst die gewählte
const previewModes = () => themeChoice() === 'system' ? ['light', 'dark'] : [mode()];
function tintStripes(t, m) {
  const light = m === 'light', sat = light ? Math.min(t.s * 1.8, 60) : t.s, c = (l, s = sat) => 'hsl(' + t.h + ' ' + s + '% ' + l + '%)';
  const list = t.stripes ? t.stripes[light ? 'light' : 'dark'] : light ? [c(93), c(99), c(36)] : [c(12), c(24), c(74, Math.min(t.s * 2, 60))];
  return list.map(bg => h('i', { style: 'background:' + bg }));
}
function tintPrev(t) {
  const [a, b] = previewModes();
  const out = tintStripes(t, a);
  if (b) out.push(h('span', { class: 'prev-half' }, tintStripes(t, b)));
  return out;
}
const customColors = () => ({ ...CUSTOM_DEFAULT, ...(S.settings.custom || {}) });
const colorList = () => {
  const c = customColors();
  const list = (Array.isArray(c.colors) ? c.colors : []).filter(x => /^#[0-9a-f]{6}$/i.test(x)).slice(0, 4);
  return list.length ? list : [c.bg1];
};
const schemeKey = () => S.settings.scheme === 'custom' || SCHEMES[S.settings.scheme] ? S.settings.scheme : 'nacht';
function designPrefs() {
  const scheme = schemeKey();
  const p = { scheme, custom: customColors(), accent: null, glass: 1, glow: true };
  return p;
}

// Einziges Design: einfarbig in einem
// natürlichen, gedämpften Farbton – h = Farbton (Grad), s = Sättigung (Prozent). Grau = ganz neutral.
// Nachtblau steht vorn: Standard für neue Konten (bestehende ohne eigene Wahl behalten Grau, siehe Umstellung d3)
const TINTS = {
  kobalt: { label: 'Kobalt', h: 219, s: 52, stripes: { light: ['linear-gradient(165deg, #cddbf4 8%, #bccdee)', '#f4f7fe', '#1746b8'], dark: ['linear-gradient(165deg, #0f1a2f 8%, #15223a)', '#283c61', '#7db4fa'] } },
  ozean: { label: 'Ozean', h: 188, s: 78, stripes: { light: ['linear-gradient(165deg, #cfedf2 8%, #bfe5eb)', '#f4fcfd', '#176673'], dark: ['linear-gradient(165deg, #073036 8%, #0b3c44)', '#165660', '#71e2f4'] } },
  wald: { label: 'Wald', h: 154, s: 62, stripes: { light: ['linear-gradient(165deg, #d2efe2 8%, #c3e7d7)', '#f5fcf9', '#1f6b4a'], dark: ['linear-gradient(165deg, #0c3221 8%, #113e2b)', '#1e593f', '#77eeba'] } },
  salbei: { label: 'Salbei', h: 88, s: 46, stripes: { light: ['linear-gradient(165deg, #e1edd4 8%, #d6e5c5)', '#f9fcf5', '#476723'], dark: ['linear-gradient(165deg, #202d11 8%, #293817)', '#3d5125', '#b5de87'] } },
  sand: { label: 'Sand', h: 42, s: 66, stripes: { light: ['linear-gradient(165deg, #f5e9cc 8%, #efe0ba)', '#fefbf3', '#785a11'], dark: ['linear-gradient(165deg, #33270a 8%, #403110)', '#5a481c', '#f2cc73'] } },
  terrakotta: { label: 'Terrakotta', h: 18, s: 66, stripes: { light: ['linear-gradient(165deg, #f5d8cb 8%, #f0caba)', '#fef6f3', '#913a15'], dark: ['linear-gradient(165deg, #33170a 8%, #401e10)', '#693620', '#f29e7a'] } },
  rubin: { label: 'Rubin', h: 350, s: 62, stripes: { light: ['linear-gradient(165deg, #f5ccd3 8%, #efbac3)', '#fef3f5', '#9c162d'], dark: ['linear-gradient(165deg, #320c12 8%, #3e1118)', '#67232e', '#f08799'] } },
  pflaume: { label: 'Pflaume', h: 316, s: 52, stripes: { light: ['linear-gradient(165deg, #f2cfe9 8%, #ecbee0)', '#fdf4fb', '#941c74'], dark: ['linear-gradient(165deg, #2f0f26 8%, #3a1530)', '#612852', '#e68bce'] } },
  violett: { label: 'Violett', h: 268, s: 58, stripes: { light: ['linear-gradient(165deg, #dfccf5 8%, #d3baef)', '#f8f3fe', '#5c18aa'], dark: ['linear-gradient(165deg, #1d0d30 8%, #26123d)', '#432565', '#b88aec'] } },
  nacht: { label: 'Nachtblau', h: 242, s: 46, stripes: { light: ['linear-gradient(165deg, #cfcdf3 8%, #bebcee)', '#f4f4fe', '#1e19a9'], dark: ['linear-gradient(165deg, #11112d 8%, #181738)', '#2d2c5e', '#9593e2'] } },
  sturm: { label: 'Sturm', h: 208, s: 20, stripes: { light: ['linear-gradient(165deg, #d9e1e8 8%, #cbd6de)', '#f7f9fb', '#3f5a71'], dark: ['linear-gradient(165deg, #181f25 8%, #20282f)', '#3a4650', '#a3b6c8'] } },
  grau: { label: 'Grau', h: 0, s: 0, stripes: { light: ['linear-gradient(165deg, #e0e0e0 8%, #d5d5d5)', '#f9f9f9', '#585858'], dark: ['linear-gradient(165deg, #1f1f1f 8%, #282828)', '#454545', '#b4b4b4'] } }
};
const isFlat = () => true;
// Liquid Glass gibt es nur noch fest am Umschalter Erscheinungsbild (shared/app.css), keinen Schalter mehr dafür
// Weniger Bewegung: Schalter „Animationen reduzieren“ oder die entsprechende Windows Einstellung
function lessMotion() { return !!(S.settings && S.settings.reduceMotion) || matchMedia('(prefers-reduced-motion: reduce)').matches; }
const DEFAULT_TINT = 'kobalt';
const tintKeyNow = () => TINTS[S.settings.tint] || S.settings.tint === 'farben' ? S.settings.tint : DEFAULT_TINT;
// Pur „Eigene“: frei gewählte Farbe → Farbton und Sättigung (die Helligkeit bestimmt weiter das Design)
function hexTint(hex) {
  const m = /^#?([0-9a-f]{6})$/i.exec(String(hex || '')); if (!m) return TINTS[DEFAULT_TINT];
  const n = parseInt(m[1], 16), r = (n >> 16 & 255) / 255, g = (n >> 8 & 255) / 255, b = (n & 255) / 255;
  const mx = Math.max(r, g, b), mn = Math.min(r, g, b), d = mx - mn, l = (mx + mn) / 2;
  let hh = 0; if (d) hh = mx === r ? ((g - b) / d) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4;
  const s = d ? d / (1 - Math.abs(2 * l - 1)) : 0;
  return { label: 'Eigene', h: Math.round((hh * 60 + 360) % 360), s: Math.round(Math.min(60, s * 100)) };
}
const BACKDROPS = ['kurven', 'sterne', 'wellen', 'ruhig'];
const backdropKey = () => BACKDROPS.includes(S.settings.backdrop) ? S.settings.backdrop : 'kurven';
const curTint = () => S.settings.tint === 'farben' ? hexTint(colorList()[0]) : TINTS[tintKeyNow()];

function applyTheme() {
  // Beim Start (Einstellungen des Kontos noch nicht geladen): das gespeicherte Design vom letzten Mal stehen lassen,
  // statt kurz das Standard-Design zu zeigen (ui-boot.js hat es schon vor dem ersten Bild gesetzt)
  if (S.screen !== 'browser' && window.__uiBoot) return;
  const m = mode();
  document.documentElement.dataset.theme = m;
  applyLogoPref();
  document.body.classList.toggle('minimal', isMinimal());
  document.body.classList.toggle('flat', isFlat());
  // früher gespeichertes liquid: true (Schalter Prisma gibt es nicht mehr) einmalig verwerfen
  if (S.settings.liquid) {
    S.settings.liquid = false;
    try { saveUser('settings', 300); } catch { /* wird mit der nächsten Änderung gespeichert */ }
  }
  document.body.style.setProperty('--th', String(curTint().h));
  document.body.style.setProperty('--ts', String(curTint().s));
  // früherer „Schlichter Modus“ (einfarbig, ohne Glas, weniger Bewegung): einfarbig ohne Glas ist jetzt der Stil „Flach“,
  // die Bewegung regelt der Schalter „Animationen reduzieren“. Alte Einstellung einmalig übernehmen.
  if (S.settings.style === 'gradient' && S.settings.scheme === 'custom') S.settings.tint = 'farben';
  // Farbverlauf und Spezialdesigns gibt es nicht mehr: einheitlich Pur
  if (S.settings.style && S.settings.style !== 'flat') S.settings.style = 'flat';
  if (S.settings.simple) {
    S.settings.style = 'flat'; S.settings.reduceMotion = true; delete S.settings.simple;
    try { saveUser('settings', 300); } catch { /* wird mit der nächsten Änderung gespeichert */ }
  }
  document.documentElement.classList.remove('simple');
  document.documentElement.classList.toggle('reduce-motion', !!S.settings.reduceMotion);
  document.documentElement.dataset.tone = '';
  const p = designPrefs();
  // feste Grundfarbe von ui-boot.js nur fürs allererste Bild (sonst bliebe die alte Farbe stehen und käme in neue Tabs)
  document.documentElement.style.removeProperty('background-color');
  applyDesign({ ...p, theme: m }, m);
  // Stil „Flach“: Fenster und Titelleiste in der tatsächlichen Hintergrundfarbe (applyDesign meldet die des Farbverlaufs)
  if (isFlat()) { const hex = cssHex('var(--bg)'); if (hex) { try { host.postMessage('caption:' + hex + ':' + m); } catch { /* egal */ } } }
  document.body.style.fontSize = '';
  try { refreshShotSoon(); } catch { /* beim Start noch nicht bereit */ }   // offener Dialog: Foto dahinter mit neuen Farben
  send('corners');   // Farbe für die geglätteten Ecken der Webseite neu messen
  send('prefs', { tracking: S.settings.tracking, scheme: S.settings.webDark ? m : 'auto', adblock: true, ytads: true, https: S.settings.httpsOnly !== false, smartscreen: S.settings.smartscreen !== false, bgTabs: S.settings.bgTabs !== false,
    gestures: S.settings.gestures !== false, dnd: !!S.settings.dnd, shieldOff: S.settings.shieldOff || [], shield: shieldCfg(), saveMem: !!S.settings.saveMem });
  pushNewtabs();
  saveBootTheme(m);
  document.documentElement.classList.add('themed');   // Oberfläche erst jetzt zeigen (erster Start ohne gemerktes Design)
}
// Design für den nächsten Start und für neue Tabs merken (ui-boot.js, nt-boot.js), nicht im Inkognito-Fenster
// CSS-Farbe (auch hsl/var) als #rrggbb – über ein unsichtbares Element, das der Browser ausrechnen lässt
function cssHex(css) {
  try {
    const el = document.createElement('i');
    el.style.cssText = 'position:absolute;width:0;height:0;color:' + css;
    document.body.append(el);
    const m = getComputedStyle(el).color.match(/\d+(\.\d+)?/g);
    el.remove();
    if (!m || m.length < 3) return null;
    return '#' + m.slice(0, 3).map(v => Math.round(+v).toString(16).padStart(2, '0')).join('');
  } catch { return null; }
}
let bootThemeKey = '';
function saveBootTheme(m) {
  if (S.screen !== 'browser' || (S.win && S.win.private)) return;
  const html = document.documentElement;
  const t = { mode: m, tone: '', vars: html.style.cssText, glass: html.dataset.glass || 'normal', simple: false, reduceMotion: !!S.settings.reduceMotion,
    flat: isFlat(), th: curTint().h, ts: curTint().s, minimal: isMinimal(),
    bg: cssHex(isFlat() ? 'var(--bg)' : 'var(--bg-1)') };   // Hintergrundfarbe fürs allererste Bild (noch vor dem CSS)
  const js = JSON.stringify(t);
  // Design geändert: den im Hintergrund vorbereiteten neuen Tab frisch anlegen (er zeigt sonst kurz das alte Design)
  if (bootThemeKey && bootThemeKey !== js) send('spare-reset');
  bootThemeKey = js;
  try { localStorage.setItem('lumen.boot', js); } catch { /* egal */ }
  // auch die gemerkte Startseite (gleiche Herkunft) – sonst zeigt ein neuer Tab kurz das alte Design
  try { const nt = JSON.parse(localStorage.getItem('lumen.nt') || 'null'); if (nt) localStorage.setItem('lumen.nt', JSON.stringify({ ...nt, ...t })); } catch { /* egal */ }
}
{
  const qs = [lightQuery(), matchMedia('(prefers-color-scheme: light)')];   // eigener Tab: gilt auch nach dem Verschieben in ein anderes Fenster
  qs.forEach(q => q.addEventListener('change', applyTheme));
  window.addEventListener('unload', () => qs.forEach(q => q.removeEventListener('change', applyTheme)), { once: true });
}

// ====================================================================== Fenstersteuerung

function winControls() {
  return h('div', { class: 'winctl nodrag' },
    h('button', { type: 'button', title: 'Minimieren', onclick: () => send('win', { a: 'min' }) }, ''),
    h('button', { type: 'button', class: 'maxbtn', title: S.max ? 'Wiederherstellen' : 'Maximieren', onclick: () => send('win', { a: 'max' }) }, S.max ? '' : ''),
    h('button', { type: 'button', class: 'close', title: 'Schließen', onclick: () => send('win', { a: 'close' }) }, ''));
}
function updateWinButtons() {
  document.body.classList.toggle('max', S.max);
  document.querySelectorAll('.maxbtn').forEach(b => { b.textContent = S.max ? '' : ''; b.title = S.max ? 'Wiederherstellen' : 'Maximieren'; });
}
// Ziehen/Doppelklick in freien Leistenbereichen (falls Windows die Ziehfläche nicht selbst übernimmt)
document.addEventListener('mousedown', e => {
  if (e.button !== 0) return;
  const d = e.target.closest('.drag');
  if (!d || e.target.closest('button, input, a, select, label, .tab, .omni, .nodrag')) return;
  if (e.detail === 2) { send('win', { a: 'max' }); return; }
  send('drag');
});
$('#resize-top').addEventListener('mousedown', e => {
  const w = innerWidth;
  send('resize', { edge: e.clientX < 10 ? 13 : e.clientX > w - 10 ? 14 : 12 });
});

// ====================================================================== Anmeldung

function brandBlock(sub) {
  return h('div', { class: 'brand' }, h('span', { html: logoSvg(46) }),
    h('div', null, h('div', { class: 'brand-name' }, 'lunera'), h('div', { class: 'brand-sub' }, sub)));
}

function showLogin(message) {
  // Zustand des vorigen Kontos verwerfen: ab jetzt wird nichts mehr für dieses Konto gespeichert
  dropPendingSaves();
  clearDataWarning();
  S.user = null; S.vault = null; S.loaded = {}; S.sessionReady = false; S.restoredOnce = false; S.settingsBase = null;
  send('ui-state', { s: 'login' });
  S.screen = 'login';
  $('#shell').hidden = true;
  $('#titlebar').hidden = false;
  $('#titlebar').replaceChildren(winControls());
  send('content', { on: false });
  renderLogin(message);
  $('#login').hidden = false;
  document.body.classList.remove('booting');
  // angemeldete Konten markieren (ein Klick öffnet sie ohne Passwort)
  if (!(S.win && S.win.private)) signedInMap().then(m => { S.signedInKeys = Object.keys(m); if (S.screen === 'login' && S.signedInKeys.length) renderLogin(message); }).catch(() => {});
}

function renderLogin(message) {
  const list = accountList();
  // Noch kein Lunera-Konto auf diesem PC: gleich „Konto erstellen“ zeigen (dort gibt es „Mit einem Heimserver verbinden“)
  const anyLocal = !!(S.shared.localVault && Object.keys(S.shared.localVault.users || {}).length);
  if (!message && !list.length && !anyLocal && !S.loginWantServer && !S.pending2fa) { renderRegister(true); return; }
  if (!S.loginOther && !S.loginSel && list.length) S.loginSel = akey(list[0]);
  const sel = list.find(a => akey(a) === S.loginSel) || null;
  const other = S.loginOther || !list.length;
  const err = h('div', { class: 'error' }, message || '');

  const chips = list.length ? h('div', { class: 'acct-list' },
    list.map(a => h('button', {
      class: 'acct' + (!other && sel && akey(a) === akey(sel) ? ' active' : ''), type: 'button', title: a.username + ' · ' + scopeLabel(a.scope),
      onclick: async () => {
        if (loginBusy) return;
        const k = akey(a);
        // noch angemeldet: direkt hinein, ohne Passwort (wie in Lunera Vault)
        if ((S.signedInKeys || []).includes(k)) {
          let r;
          try { r = await loginFlow(() => resumeSignedIn(k)); } catch (e) { S.lastLoginError = (e && e.message) || null; r = 'transient'; }
          if (r === 'ok' || S.screen === 'browser') return;
          if (r === 'transient') {
            // Server/Daten gerade nicht erreichbar: angemeldet bleiben, nur Hinweis
            S.loginSel = k; S.loginOther = false; S.pending2fa = null; renderLogin(S.lastLoginError || TRANSIENT_MSG); return;
          }
          if (r === 'invalid' || r === 'missing') S.signedInKeys = S.signedInKeys.filter(x => x !== k);
        }
        S.loginSel = k; S.loginOther = false; S.pending2fa = null; renderLogin();
      }
    }, userAvatar(a, 'sm'), h('span', { translate: 'no' }, displayName(a)), a.scope !== 'local' ? h('span', { class: 'where' }, 'Server') : null,
      (S.signedInKeys || []).includes(akey(a)) ? h('span', { class: 'acct-on', title: 'Angemeldet' }) : null)),
    h('button', { class: 'acct' + (other ? ' active' : ''), type: 'button', onclick: () => { S.loginOther = true; S.pending2fa = null; renderLogin(); } },
      h('span', { class: 'avatar sm acct-plus' }, icon('plus')), h('span', { class: 'acct-label' }, 'Anderes Konto'))) : null;

  // Anderes Konto: Benutzername und wo das Konto gespeichert ist (dieser PC oder Homeserver)
  const userInp = h('input', { class: 'input', placeholder: 'Benutzername', autocomplete: 'username', spellcheck: 'false' });
  const hasLocal = !!(S.shared.localVault && Object.keys(S.shared.localVault.users || {}).length);
  let where = !PRIVAT ? 'local' : S.loginWhere || (S.shared.mode === 'server' || !hasLocal ? 'server' : 'local');
  const serverInp = h('input', { class: 'input', placeholder: 'Server-Adresse eingeben', value: S.shared.server || '', spellcheck: 'false' });
  const serverField = h('div', { class: 'field' }, h('label', null, 'Adresse des Homeservers'), serverInp);
  const whereSeg = whereChoice(where, v => { where = S.loginWhere = v; serverField.hidden = v !== 'server'; });
  serverField.hidden = where !== 'server';

  const pw = h('input', { class: 'input', type: 'password', placeholder: 'Passwort', autocomplete: 'current-password' });
  const needs2fa = S.pending2fa && (other ? true : sel && S.pending2fa.key === akey(sel));
  const code = h('input', { class: 'input mono', placeholder: '6-stelliger Code', inputmode: 'numeric', autocomplete: 'one-time-code', maxlength: '6' });
  const remember = h('input', { type: 'checkbox', checked: true });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('lock'), 'Anmelden');

  const form = h('form', { class: 'stack' },
    other ? [h('div', { class: 'field' }, h('label', null, 'Benutzername'), userInp), PRIVAT ? [h('div', { class: 'field' }, h('label', null, 'Wo ist dein Konto gespeichert?'), whereSeg), serverField] : null] : null,
    needs2fa ? h('div', { class: 'field' }, h('label', null, 'Zwei-Faktor-Code'), code)
      : h('div', { class: 'field' }, h('label', null, 'Passwort'), pwField(pw)),
    h('label', { class: 'check' }, remember, h('span', { class: 'small' }, IS_WIN ? 'Angemeldet bleiben (verschlüsselt mit deinem Windows-Konto)' : 'Angemeldet bleiben')),
    err, btn);

  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    btn.disabled = true;
    btn.replaceChildren(h('span', { class: 'spinner' }), needs2fa ? 'Prüfe Code …' : 'Schlüssel wird berechnet …');
    try {
      let acc = sel;
      if (other) {
        const username = userInp.value.toLowerCase().trim();
        if (!username) throw new Error('Bitte den Benutzernamen eingeben.');
        acc = { scope: where === 'server' ? normalizeServerUrl(serverInp.value) : 'local', username };
      }
      if (!acc) throw new Error('Bitte ein Konto wählen.');
      const pwv = needs2fa ? null : pw.value, codev = needs2fa ? code.value.trim() : null, rem = remember.checked;
      await loginFlow(() => signIn(acc, pwv, codev, rem));
    } catch (ex) {
      if (ex && ex.need2fa) { renderLogin(); return; }
      btn.disabled = false;
      btn.replaceChildren(icon('lock'), 'Anmelden');
      err.textContent = (ex && ex.message) || 'Anmeldung fehlgeschlagen';
    }
  };

  const noAccounts = !list.length && !hasLocal;
  const card = h('div', { class: 'login-card glass' },
    brandBlock('Browser'),
    h('h1', null, 'Anmelden'),
    h('p', { class: 'lead' }, 'Melde dich bei deinem Lunera-Konto an.'),
    noAccounts && !S.loginWantServer ? h('div', { class: 'notice', style: 'margin-bottom:14px' }, icon('info'),
      h('span', null, PRIVAT ? 'Auf diesem PC gibt es noch kein Lunera-Konto. Erstelle eins – oder melde dich unten mit einem Konto von deinem Homeserver an.' : 'Auf diesem PC gibt es noch kein Lunera-Konto. Erstelle eins.')) : null,
    chips, h('div', { style: 'height:12px' }), form,
    h('div', { class: 'login-links' },
      h('button', { class: 'link', type: 'button', onclick: () => renderRegister() }, 'Neues Konto erstellen'),
      h('button', { class: 'link', type: 'button', onclick: () => { if (!loginBusy) loginFlow(() => startGuest()).catch(e => renderLogin((e && e.message) || 'Fehler')); } }, 'Als Gast surfen')));
  $('#login').replaceChildren(card);
  if (loginBusy) setLoginDisabled(true);
  setTimeout(() => { const f = card.querySelector(needs2fa ? '.mono' : other ? 'input' : 'input[type=password]'); if (f) f.focus(); }, 30);
}

// Passwortfeld mit Auge zum Anzeigen/Verbergen
function pwField(input) {
  const eye = h('button', { class: 'pw-eye', type: 'button', tabindex: '-1', title: 'Passwort anzeigen', 'aria-label': 'Passwort anzeigen' }, icon('eye'));
  eye.onclick = () => {
    const show = input.type === 'password';
    input.type = show ? 'text' : 'password';
    eye.replaceChildren(icon(show ? 'eyeOff' : 'eye'));
    eye.title = show ? 'Passwort verbergen' : 'Passwort anzeigen';
    eye.setAttribute('aria-label', eye.title);
    input.focus();
  };
  return h('div', { class: 'pw-wrap' }, input, eye);
}

// Auswahl, wo das Konto gespeichert ist – zwei klare Karten statt kleiner Schalter
function whereChoice(value, onChange) {
  const box = h('div', { class: 'where-choice', role: 'radiogroup' });
  const opt = (v, ic, title, desc) => h('button', {
    type: 'button', class: 'where-opt' + (value === v ? ' active' : ''), role: 'radio', 'aria-checked': value === v ? 'true' : 'false',
    onclick: e => {
      box.querySelectorAll('.where-opt').forEach(b => { b.classList.toggle('active', b === e.currentTarget); b.setAttribute('aria-checked', b === e.currentTarget ? 'true' : 'false'); });
      onChange(v);
    }
  }, h('span', { class: 'where-ic' }, icon(ic)), h('span', { class: 'where-txt' }, h('b', null, title), h('span', null, desc)), h('span', { class: 'where-check' }, icon('check')));
  box.append(
    opt('local', 'monitor', 'Auf diesem PC', 'Nur auf diesem Computer'),
    opt('server', 'globe', 'Auf meinem Homeserver', 'Für alle Geräte im Heimnetz'));
  return box;
}

// Slogans (nur noch hier und im Setup): wechseln alle paar Sekunden, sanft überblendet; jede Sprache hat eigene
// Die Slogans stehen in einer Suchleiste und werden wie live eingetippt und wieder gelöscht.
let sloganTimer = 0, sloganGen = 0;
function sloganLine() {
  const list = (APP_SLOGANS_BY_LANG[currentLanguage()] || APP_SLOGANS_BY_LANG.en).filter(Boolean);
  const text = h('span', { class: 'rs-text', translate: 'no' });
  const el = h('div', { class: 'reg-search', 'aria-hidden': 'true' },
    h('span', { class: 'rs-ic' }, icon('search')), text, h('span', { class: 'rs-caret' }));
  // nur eine Tipp-Kette gleichzeitig: wird die Seite neu aufgebaut, endet die alte sofort (sonst mischten sich zwei Slogans)
  clearTimeout(sloganTimer);
  const gen = ++sloganGen;
  const alive = () => gen === sloganGen && el.isConnected;
  if (!list.length) return el;
  let i = Math.floor(Math.random() * list.length);
  // weniger Bewegung: ganzer Satz, alle paar Sekunden der nächste
  if (lessMotion()) {
    text.textContent = list[i];
    const next = () => { if (!alive()) return; i = (i + 1) % list.length; text.textContent = list[i]; sloganTimer = setTimeout(next, 8000); };
    if (list.length > 1) sloganTimer = setTimeout(next, 8000);
    return el;
  }
  // gleichmäßig tippen und löschen, über die echte Zeit gesteuert (ein Ruckler holt auf, statt sich zu stauen)
  let pos = 0, deleting = false, last = 0;
  const TYPE = 55, DEL = 24;
  const step = now => {
    if (!alive()) return;
    if (!last) last = now;
    const s = list[i];
    const per = deleting ? DEL : TYPE;
    const n = Math.floor((now - last) / per);
    if (n > 0) {
      last += n * per;
      pos = deleting ? Math.max(0, pos - n) : Math.min(s.length, pos + n);
      text.textContent = s.slice(0, pos);
      if (!deleting && pos >= s.length) {
        deleting = true; el.classList.add('hold');
        sloganTimer = setTimeout(() => { if (!alive()) return; el.classList.remove('hold'); last = 0; requestAnimationFrame(step); }, 4400);
        return;
      }
      if (deleting && pos <= 0) {
        deleting = false; i = (i + 1) % list.length;
        sloganTimer = setTimeout(() => { if (!alive()) return; last = 0; requestAnimationFrame(step); }, 900);
        return;
      }
    }
    requestAnimationFrame(step);
  };
  sloganTimer = setTimeout(() => requestAnimationFrame(step), 400);
  return el;
}

// Neues Lunera-Konto auf diesem PC (gilt intern auch für den Passwort-Manager – in der Oberfläche nicht erwähnt)
function renderRegister(first = false) {
  S.loginWantServer = false;
  const user = h('input', { class: 'input', placeholder: 'Benutzername', autocomplete: 'username', spellcheck: 'false', maxlength: '32' });
  const pw = h('input', { class: 'input', type: 'password', placeholder: 'Passwort (mind. 10 Zeichen)', autocomplete: 'new-password' });
  const pw2 = h('input', { class: 'input', type: 'password', placeholder: 'Passwort wiederholen', autocomplete: 'new-password' });
  const meter = h('div', { class: 'strength' }, h('span'), h('span'), h('span'), h('span'), h('em', null, ''));
  pw.addEventListener('input', () => { const s = C.passwordStrength(pw.value); meter.dataset.level = s.level; meter.querySelector('em').textContent = pw.value ? s.label : ''; });
  const err = h('div', { class: 'error' });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('user'), 'Konto erstellen');
  const form = h('form', { class: 'stack' },
    h('div', { class: 'field' }, h('label', null, 'Benutzername'), user, h('span', { class: 'hint' }, '3–32 Zeichen: a–z, 0–9, Punkt, Minus oder Unterstrich')),
    h('div', { class: 'field' }, h('label', null, 'Passwort'), pwField(pw), meter),
    h('div', { class: 'field' }, h('label', null, 'Passwort wiederholen'), pwField(pw2)),
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    try {
      const username = user.value.toLowerCase().trim();
      if (!/^[a-z0-9._-]{3,32}$/.test(username)) throw new Error('Benutzername: 3–32 Zeichen, nur a–z, 0–9, Punkt, Minus, Unterstrich.');
      if (pw.value.length < 10) throw new Error('Das Passwort sollte mindestens 10 Zeichen haben.');
      if (C.passwordStrength(pw.value).level < 2) throw new Error('Das Passwort ist zu schwach.');
      if (pw.value !== pw2.value) throw new Error('Die Passwörter stimmen nicht überein.');
      btn.disabled = true;
      btn.replaceChildren(h('span', { class: 'spinner' }), 'Schlüssel wird berechnet …');
      if (!(await loadShared())) throw new Error(DATA_UNREADABLE_MSG);
      const vault = JSON.parse(JSON.stringify(S.shared.localVault || { users: {}, invites: {} }));
      let saved = null;
      const backend = new LocalBackend(vault, async data => { saved = data; });
      const salt = C.newSalt();
      const keys = await C.deriveKeys(pw.value, salt, C.KDF_ITERATIONS);
      const vaultKey = await C.generateVaultKey();
      await backend.handle('POST', '/api/setup', { username, salt, iterations: C.KDF_ITERATIONS, authHash: keys.authHash, protectedKey: await C.wrapVaultKey(vaultKey, keys.encKey) }, null);
      if (!saved) saved = { users: backend.users, invites: backend.invites };
      const ok = await call('account-created', { vault: JSON.stringify(saved), username });
      if (!ok) throw new Error(DATA_UNREADABLE_MSG);
      await loadShared();
      toast('Lunera-Konto erstellt', false, 'check');
      const pwv = pw.value;
      await loginFlow(() => signIn({ scope: 'local', username }, pwv, null, true));
    } catch (ex) {
      btn.disabled = false;
      btn.replaceChildren(icon('user'), 'Konto erstellen');
      err.textContent = ex.message || 'Fehler';
    }
  };
  // Konto liegt schon auf dem eigenen Server: direkt zur Anmeldung mit Server-Adresse
  const toServer = () => { if (loginBusy) return; S.loginWantServer = true; S.loginOther = true; S.loginWhere = 'server'; S.pending2fa = null; renderLogin(); };
  const guest = () => { if (!loginBusy) loginFlow(() => startGuest()).catch(e => renderLogin((e && e.message) || 'Fehler')); };
  $('#login').replaceChildren(h('div', { class: 'login-card glass' },
    brandBlock('Browser'),
    h('h1', null, 'Lunera-Konto erstellen'),
    sloganLine(),
    h('p', { class: 'lead' }, first ? 'Erstelle dein Lunera-Konto. Es wird verschlüsselt auf diesem PC gespeichert.' : 'Dein Konto wird verschlüsselt auf diesem PC gespeichert.'),
    form,
    PRIVAT ? h('div', { class: 'or-sep' }, h('span', null, 'oder')) : null,
    PRIVAT ? h('button', { class: 'btn btn-block server-connect', type: 'button', onclick: toServer }, icon('globe'), 'Mit einem Heimserver verbinden') : null,
    h('div', { class: 'login-links' },
      first ? null : h('button', { class: 'link', type: 'button', onclick: () => { S.loginWantServer = true; renderLogin(); } }, 'Zurück zur Anmeldung'),
      h('button', { class: 'link', type: 'button', onclick: guest }, 'Als Gast surfen'))));
  setTimeout(() => user.focus(), 30);
}

async function signIn(acc, password, code, remember) {
  const key = akey(acc);
  let keys, pre, api;
  if (S.pending2fa && S.pending2fa.key === key && !password) ({ keys, pre, api } = S.pending2fa);
  else {
    api = makeApi(acc);
    pre = await api.prelogin(acc.username);
    if (!password) throw new Error('Bitte das Passwort eingeben.');
    keys = await C.deriveKeys(password, pre.salt, pre.iterations);
  }
  let res;
  try {
    res = await api.login({ username: acc.username, authHash: keys.authHash, totp: code || undefined });
  } catch (e) {
    if (e.data && e.data.twoFactorRequired && !code) {
      S.pending2fa = { key, keys, pre, api };
      S.loginSel = key; S.loginOther = false;
      if (!accountList().some(a => akey(a) === key)) S.loginOther = true;
      const err = new Error('2FA'); err.need2fa = true; throw err;
    }
    throw e;
  }
  S.pending2fa = null;
  api.token = res.token;
  const vaultKey = await C.unwrapVaultKey(res.protectedKey, keys.encKey);
  const sess = { scope: acc.scope, username: acc.username, authHash: keys.authHash, token: res.token, vk: await C.exportKey(vaultKey),
    salt: pre.salt, iterations: pre.iterations, protectedKey: res.protectedKey, role: res.user && res.user.role, twoFactor: !!(res.user && res.user.twoFactor) };
  // Zwei-Faktor-Code wurde bei dieser Anmeldung geprüft: „Angemeldet bleiben“ darf ohne erneuten Code fortsetzen
  sess.twoFactorPassed = !!code || !!(res.user && res.user.twoFactor);
  if (remember && !S.win.private) {
    // pro Konto merken; ist die Liste gerade nicht lesbar, nichts schreiben (sonst gingen die anderen Einträge verloren)
    try {
      const m = await rememberMap();
      m[key] = await call('protect', { data: JSON.stringify(sess) });
      await kv.set('remember', m, { sync: true });
    } catch { /* dann eben ohne „Angemeldet bleiben“ */ }
  }
  await startSession(sess, api, vaultKey);
}

const TRANSIENT_MSG = 'Anmeldung gerade nicht möglich (Server nicht erreichbar). Bitte erneut versuchen.';
const DATA_UNREADABLE_MSG = 'Konto konnte nicht gespeichert werden – die Lunera-Daten sind gerade nicht lesbar. Bitte erneut versuchen.';
const OTHER_ACCOUNT_MSG = 'In einem anderen Fenster ist ein anderes Konto angemeldet. Bitte dort abmelden oder Konto wechseln.';

// Nur eine Anmeldung zur Zeit (Formular, Konto-Chips, Gast, gemeinsame Anmeldung, Start) – sonst mischen sich Konten
let loginBusy = null;
function setLoginDisabled(on) {
  const box = $('#login');
  if (!box) return;
  box.querySelectorAll('button, input').forEach(b => { if (on) { if (!b.disabled) { b.disabled = true; b.dataset.lf = '1'; } } else if (b.dataset.lf) { b.disabled = false; delete b.dataset.lf; } });
}
function loginFlow(fn) {
  if (loginBusy) return loginBusy;
  if (S.screen === 'browser') return Promise.resolve(false);
  S.signingIn = true; setLoginDisabled(true);
  loginBusy = (async () => {
    try { return await fn(); }
    finally { S.signingIn = false; loginBusy = null; setLoginDisabled(false); }
  })();
  return loginBusy;
}

// „Angemeldet bleiben“ pro Konto: { 'scope|name': DPAPI-Blob }. Wirft bei einem Lesefehler.
async function rememberMap() {
  const v = await kv.strict('remember', null);
  if (v == null) return {};
  if (typeof v === 'string') {
    // altes Format (ein einziger Blob): einmalig in die Liste übernehmen
    try {
      const s = JSON.parse(await call('unprotect', { data: v }));
      if (s && s.username) {
        const m = { [akey({ scope: s.scope, username: s.username })]: v };
        try { await kv.set('remember', m, { sync: true }); } catch { /* beim nächsten Mal */ }
        return m;
      }
    } catch { /* unlesbar */ }
    return {};
  }
  return v && typeof v === 'object' && !Array.isArray(v) ? v : {};
}
async function forgetRemember(key) {
  const m = await rememberMap();   // Lesefehler → Ausnahme, nichts wird überschrieben
  if (key in m) { delete m[key]; await kv.set('remember', m, { sync: true, allowShrink: true }); }
}

// Öffnet der Schlüssel (Base64) einen Eintrag des lokalen Tresors? Ohne Einträge lässt es sich nicht prüfen → ja.
async function keyFitsItems(items, vk) {
  const list = Object.entries(items || {}).filter(([id, it]) => it && it.data);
  if (!list.length) return true;
  const pick = (list.find(([id]) => id !== 'lumen-groups') || list[0])[1];
  try { const key = await C.importVaultKey(vk); await C.decryptJson(key, pick.data); return true; } catch { return false; }
}

// ---------------------------------------------------------------- Angemeldete Konten (wie in Lunera Vault)
// Jedes angemeldete Konto bleibt angemeldet – verschlüsselt mit dem Windows-Konto (DPAPI) gespeichert.
// „Benutzer wechseln“ wechselt ohne Passwort zurück; „Abmelden“ meldet nur das aktuelle Konto ab.
// Liste lesen – wirft bei einem Lesefehler (dann wird sie auch nicht geschrieben)
async function signedInMap() { const m = await kv.strict('signedIn', {}); return m && typeof m === 'object' && !Array.isArray(m) ? m : {}; }
async function rememberSignedIn(sess) {
  if (!sess || !sess.username || (S.win && S.win.private)) return;
  try {
    const m = await signedInMap();
    m[akey({ scope: sess.scope, username: sess.username })] = await call('protect', { data: JSON.stringify(sess) });
    await kv.set('signedIn', m, { sync: true });
  } catch { /* Liste nicht lesbar: nicht überschreiben */ }
}
async function forgetSignedIn(key) {
  const m = await signedInMap();
  if (key in m) { delete m[key]; await kv.set('signedIn', m, { sync: true, allowShrink: true }); }
}
// Angemeldete Konten (ohne das aktuelle) – nur zur Anzeige
async function signedInAccounts() {
  let m;
  try { m = await signedInMap(); } catch { return []; }
  const cur = S.user && !S.user.guest ? akey(S.user) : null;
  return Object.keys(m).filter(k => k !== cur).map(k => { const i = k.indexOf('|'); return { key: k, scope: k.slice(0, i), username: k.slice(i + 1) }; });
}

// ---------------------------------------------------------------- Mehrere Fenster (Zählen über einen Kanal zwischen den Oberflächen)
const uiChannel = (() => { try { return typeof BroadcastChannel === 'function' ? new BroadcastChannel('lumen-ui') : null; } catch { return null; } })();
if (uiChannel) uiChannel.addEventListener('message', e => {
  const d = e.data || {};
  if (d.t === 'ping' && d.from !== RPC_PREFIX) { try { uiChannel.postMessage({ t: 'pong', to: d.from, id: d.id }); } catch { /* egal */ } }
});
async function otherWindows() {
  if (!uiChannel || mock) return 0;
  const id = Math.random().toString(36).slice(2);
  let n = 0;
  const on = e => { const d = e.data || {}; if (d.t === 'pong' && d.to === RPC_PREFIX && d.id === id) n++; };
  uiChannel.addEventListener('message', on);
  try { uiChannel.postMessage({ t: 'ping', from: RPC_PREFIX, id }); } catch { /* egal */ }
  await sleep(300);
  uiChannel.removeEventListener('message', on);
  return n;
}
// Dialog in der Oberfläche (blockiert das Programm nicht wie window.confirm) → true/false
function askDialog(title, text, okLabel = 'OK', cancelLabel = 'Abbrechen', ic = 'info') {
  return new Promise(resolve => {
    let done = false;
    const fin = v => { if (!done) { done = true; resolve(v); } };
    const el = h('div', { class: 'panel narrow glass glass-strong' },
      h('div', { class: 'panel-head' }, icon(ic), h('h2', null, title), iconBtn('x', 'Schließen (Esc)', () => closeOverlay())),
      h('div', { class: 'panel-body' },
        h('p', { class: 'hint', style: 'margin:0 0 6px' }, text),
        h('div', { class: 'row', style: 'justify-content:flex-end;margin-top:14px' },
          h('button', { class: 'btn', type: 'button', onclick: () => closeOverlay() }, cancelLabel),
          h('button', { class: 'btn btn-primary', type: 'button', onclick: () => { fin(true); closeOverlay(); } }, okLabel))));
    openPanel(el, { focus: false, onClose: () => fin(false) });
  });
}
// Neustart schließt alle Fenster: bei mehreren Fenstern vorher fragen
async function confirmMultiWindow() {
  if ((await otherWindows()) === 0) return true;
  return askDialog('Alle Fenster werden geschlossen', 'Alle Fenster werden geschlossen und anschließend wiederhergestellt.', 'Fortfahren', 'Abbrechen');
}
// Alles Offene sicher speichern (wartet auf das Schreiben der Sitzung)
async function flushForRelaunch() {
  flushAll();
  try { await saveSession(true, { sync: true }); } catch (e) { send('log', { msg: 'session vor Neustart: ' + (e && e.message) }); }
}
// Zu einem angemeldeten Konto wechseln: Fenster startet mit diesem Konto neu (eigene Tabs, eigenes Profil)
async function switchToAccount(key) {
  if (loginBusy || S.switching) return;
  if (!(await confirmMultiWindow())) return;
  S.switching = true;
  try {
    await flushForRelaunch();
    const r = await kv.set('switchTo', key, { sync: true });
    if (r !== 1 && r !== true) throw new Error('nicht gespeichert');
  } catch {
    S.switching = false;
    toast('Kontowechsel nicht möglich – Daten konnten nicht gespeichert werden.', true, 'warn');
    return;
  }
  // ein einziger Neustart: gleich mit den Engine-Daten des Zielkontos und mit sanftem Übergang (Logo statt leerem Fenster)
  let prof = null;
  try { prof = 'L' + (await sha(key)).slice(0, 24); } catch { /* dann normaler Neustart */ }
  if (prof) engineSwitch(prof); else send('relaunch');
}
// → 'ok' | 'invalid' (vergessen) | 'transient' (behalten, später erneut) | 'relogin' (Code nötig) | 'missing'
async function resumeSignedIn(key) {
  let m;
  try { m = await signedInMap(); } catch { S.lastLoginError = 'Die Anmeldedaten konnten gerade nicht gelesen werden. Bitte erneut versuchen.'; return 'transient'; }
  if (!m[key]) return 'missing';
  let sess;
  try { sess = JSON.parse(await call('unprotect', { data: m[key] })); } catch { sess = null; }
  if (!sess || !sess.username) { try { await forgetSignedIn(key); } catch { /* egal */ } return 'invalid'; }
  const r = await resumeStored(sess);
  if (r === 'invalid') { try { await forgetSignedIn(key); } catch { /* Liste nicht lesbar: behalten */ } }   // Passwort geändert o. ä.
  return r;
}

// „Angemeldet bleiben“: gespeicherte Sitzung prüfen (Passwort in Lunera Vault geändert → neu anmelden)
// → wie resumeSignedIn, 'none' = nichts gespeichert/nicht eindeutig
async function tryRemembered() {
  let m;
  try { m = await rememberMap(); } catch { return 'none'; }   // nicht lesbar: keine Automatik, nichts schreiben
  const keys = Object.keys(m);
  if (!keys.length) return 'none';
  const k = m[S.lastAccount] ? S.lastAccount : keys.length === 1 ? keys[0] : null;
  if (!k) return 'none';
  let sess;
  try { sess = JSON.parse(await call('unprotect', { data: m[k] })); } catch { return 'none'; }
  if (!sess || !sess.username) return 'none';
  const r = await resumeStored(sess);
  if (r === 'invalid') { try { await forgetRemember(k); } catch { /* egal */ } }
  return r;
}
// → 'ok' | 'invalid' | 'transient' | 'relogin'
async function resumeStored(sess) {
  const acc = { scope: sess.scope, username: sess.username };
  S.lastAccount = akey(acc);
  S.lastLoginError = null;
  if (sess.scope === 'local') {
    if (!S.sharedLoaded && !(await loadShared())) { S.lastLoginError = 'Die Lunera-Daten konnten gerade nicht gelesen werden. Bitte erneut versuchen.'; return 'transient'; }
    const u = ((S.shared.localVault || {}).users || {})[sess.username];
    if (!u || u.authHash !== sess.authHash) return 'invalid';
    if (u.totp && !sess.twoFactorPassed) return 'relogin';
    if (!(await keyFitsItems(u.items, sess.vk))) return 'invalid';   // gespeicherter Schlüssel veraltet
    try { await resumeSession(sess); return 'ok'; }
    catch (e) { S.lastLoginError = (e && e.message) || null; return 'transient'; }
  }
  let api;
  try {
    api = makeApi(acc);
    const res = await api.login({ username: sess.username, authHash: sess.authHash });
    api.token = res.token;
    sess.token = res.token;
    sess.protectedKey = res.protectedKey;
    if (res.user) { sess.role = res.user.role; sess.twoFactor = !!res.user.twoFactor; }
  } catch (e) {
    if (e && e.data && e.data.twoFactorRequired) return 'relogin';
    if (e && (e.status === 401 || e.status === 403)) return 'invalid';
    S.lastLoginError = (e && e.message) || null;
    return 'transient';
  }
  try { await startSession(sess, api, await C.importVaultKey(sess.vk)); return 'ok'; }
  catch (e) { S.lastLoginError = (e && e.message) || null; return 'transient'; }
}

// Ein Benutzer für alle Lunera-Apps: gemeinsame Anmeldung (active-session.dat, siehe Program.HandoffFile).
// Meldet man sich in Lunera Vault (oder einem anderen Fenster) an, ist der Browser automatisch auch angemeldet.
// → { state: 'ok', raw } | { state: 'missing' }; wirft bei einem Lesefehler (dann nie abmelden)
async function readSharedState() {
  if (mock) return { state: 'missing' };
  const r = await call('lock-session');
  if (r == null || r.s === 'missing') return { state: 'missing' };
  if (r.s === 'ok' && typeof r.v === 'string') return { state: 'ok', raw: r.v };
  if (typeof r === 'string') return { state: 'ok', raw: r };   // älteres Programm: Inhalt direkt
  throw new Error('busy');
}
// Konto plus Schlüssel-Fingerabdruck – Token und lastActive ändern sich ständig und zählen nicht
async function sharedId(raw) {
  try {
    const p = JSON.parse(raw);
    if (!p || !p.user || !p.user.username || !p.key) return null;
    return (p.local ? 'local' : normalizeServerUrl(p.server || '')) + '|' + p.user.username + '#' + (await sha(p.key)).slice(0, 16);
  } catch { return null; }
}
async function tryLockSession(raw) {
  if (mock || (S.win && S.win.private)) return false;
  if (raw === undefined) {
    try { const st = await readSharedState(); raw = st.state === 'ok' ? st.raw : null; } catch { return false; }
  }
  if (!raw) return false;
  let p;
  try { p = JSON.parse(raw); } catch { return false; }
  if (!p || !p.user || !p.user.username || !p.key) return false;
  const scope = p.local ? 'local' : normalizeServerUrl(p.server || '');
  const meta = p.meta || {};
  const sess = { scope, username: p.user.username, token: p.token, vk: p.key, salt: meta.salt, iterations: meta.iterations,
    protectedKey: meta.protectedKey, role: p.user.role, twoFactor: !!p.user.twoFactor };
  if (scope === 'local') {
    const u = ((S.shared.localVault || {}).users || {})[sess.username];
    if (!u) return false;
    // Passt der übergebene Schlüssel wirklich zum Tresor? (z. B. veraltet nach Neuanlage des Kontos) – sonst nicht übernehmen
    if (!(await keyFitsItems(u.items, sess.vk))) return false;
    sess.authHash = u.authHash;
  }
  try { await resumeSession(sess); return true; } catch { return false; }
}

// Gemeinsame Anmeldung beobachten: neu angemeldet (andere App) → hier auch; abgemeldet (andere App) → hier auch
// Das Programm meldet Änderungen der Anmeldedatei ('lock-changed'); zur Sicherheit zusätzlich jede Minute prüfen
// Verglichen wird die Identität (Konto + Schlüssel), nie der rohe Dateiinhalt. Ein Lesefehler meldet nie ab.
let sharedSeenId = null, checkingShared = false;
async function checkShared() {
  if (mock || (S.win && S.win.private)) return;
  if (checkingShared) { checkShared.again = true; return; }   // Meldung während einer Prüfung: danach noch einmal
  checkingShared = true;
  checkShared.again = false;
  try {
    // Stand vor dem Lesen: hat sich währenddessen Anmeldung oder Konto geändert, ist das Gelesene veraltet
    const screen0 = S.screen, user0 = S.user;
    const stale = () => S.screen !== screen0 || S.user !== user0;
    let st;
    try { st = await readSharedState(); }
    catch { clearTimeout(checkShared.retry); checkShared.retry = setTimeout(checkShared, 5000); return; }   // gerade nicht lesbar: später erneut
    const id = st.state === 'ok' ? await sharedId(st.raw) : null;
    if (stale()) { checkShared.again = true; return; }   // mit frischem Stand noch einmal prüfen
    if (S.screen === 'login') {
      // Anmeldung läuft gerade (eigene Übergabe hat die Datei geschrieben): nur merken, nicht doppelt anmelden
      if (loginBusy || S.signingIn) { sharedSeenId = id; return; }
      if (id && id !== sharedSeenId) {
        sharedSeenId = id;
        const raw = st.raw;
        let ok = false;
        try { ok = await loginFlow(() => tryLockSession(raw)); } catch { ok = false; }
        if (ok === true) toast('Angemeldet', false, 'check');
        return;
      }
      sharedSeenId = id;
      return;
    }
    if (S.screen !== 'browser' || !S.user || S.user.guest || S.signingOut) { sharedSeenId = id; return; }
    if (!id) {
      if (!sharedSeenId) return;
      // Abgemeldet? Zweimal nachprüfen – während Lunera Vault die Datei ersetzt, fehlt sie kurz
      for (const ms of [1000, 2500]) {
        await sleep(ms);
        let again;
        try { again = await readSharedState(); } catch { return; }
        if (again.state === 'ok') { checkShared.again = true; return; }
        if (stale()) { checkShared.again = true; return; }
      }
      if (S.signingIn || S.switching || !S.win.first) { sharedSeenId = null; return; }   // abmelden macht das Hauptfenster
      sharedSeenId = null;
      toast('In einer anderen Lunera-App abgemeldet');
      setTimeout(() => signOut(false, { fromOtherApp: true }), 900);
      return;
    }
    if (id === sharedSeenId) return;
    const ident = id.slice(0, id.lastIndexOf('#'));
    if (ident !== akey(S.user)) {
      // In einer anderen Lunera-App wurde das Konto gewechselt: mitwechseln (nur das Hauptfenster, kein offener Dialog)
      if (!S.win.first) { sharedSeenId = id; return; }
      if (overlay || S.switching || loginBusy) { clearTimeout(checkShared.retry); checkShared.retry = setTimeout(checkShared, 4000); return; }
      sharedSeenId = id;
      toast('In einer anderen Lunera-App wurde das Konto gewechselt – Lunera wechselt mit.');
      S.switching = true;
      try {
        await flushForRelaunch();
        const r = await kv.set('switchTo', '@shared', { sync: true });
        if (r !== 1 && r !== true) throw new Error('nicht gespeichert');
      } catch {
        S.switching = false;
        toast('Kontowechsel nicht möglich – Daten konnten nicht gespeichert werden.', true, 'warn');
        return;
      }
      send('relaunch');
      return;
    }
    // gleiches Konto, anderer Schlüssel (Passwort geändert): Daten neu lesen, Sitzung bleibt
    sharedSeenId = id;
    refreshShared();
  } finally {
    checkingShared = false;
    if (checkShared.again) { checkShared.again = false; setTimeout(checkShared, 0); }
  }
}
function watchShared() {
  if (mock || (S.win && S.win.private)) return;
  setInterval(checkShared, 60000);
}

async function resumeSession(sess) {
  const acc = { scope: sess.scope, username: sess.username };
  const api = makeApi(acc);
  if (sess.token) api.token = sess.token;
  await startSession(sess, api, await C.importVaultKey(sess.vk));
  return true;
}

// Reihenfolge: erst alles Wichtige erledigen (Konto beim Programm, Übergabe, Liste), dann die Daten laden
async function startSession(sess, api, vaultKey) {
  if (S.screen === 'browser') throw new Error('Bereits angemeldet');
  const acc = { scope: sess.scope, username: sess.username };
  const uid = (await sha(akey(acc))).slice(0, 24);
  await migrateRenamedAccount(acc, uid);
  try { await callT('session', { s: sess }, 15000); }
  catch (e) {
    if (String(e && e.message) === 'anderes-konto') throw new Error(OTHER_ACCOUNT_MSG);
    send('log', { msg: 'session: ' + (e && e.message) });
  }
  S.user = { ...acc, uid, guest: false };
  S.vault = { key: vaultKey, items: [], api, token: sess.token, authHash: sess.authHash, sess };
  S.lastUse = Date.now(); S.loaded = {}; S.sessionReady = false;
  send('ui-state', { s: 'loading' });
  // Übergabe an Lunera Vault und „zuletzt angemeldet“ merken laufen nebenher, der Browser erscheint dadurch schneller
  (async () => {
    if (S.win.first) {   // weitere Fenster schreiben die gemeinsame Anmeldung nie neu
      try { const raw = await handoffToLock(); if (raw) sharedSeenId = await sharedId(raw); } catch { /* nur Hinweis */ }
    }
    try { await rememberSignedIn(sess); } catch { /* nicht wichtig */ }
    try { await kv.set('lastAccount', akey(acc), { sync: true }); } catch { /* nicht wichtig */ }
  })();
  await enterBrowser('L' + uid);
}

async function startGuest() {
  if (S.screen === 'browser') return false;
  try { await callT('session', { s: { guest: true } }, 15000); }
  catch (e) {
    if (String(e && e.message) === 'anderes-konto') throw new Error(OTHER_ACCOUNT_MSG);
    send('log', { msg: 'session: ' + (e && e.message) });
  }
  S.user = { guest: true, uid: 'gast', username: 'gast', scope: 'guest' };
  S.vault = null; S.loaded = {}; S.sessionReady = false;
  send('ui-state', { s: 'loading' });
  await enterBrowser('Gast', true);
  return true;
}

// forget: „Abmelden“ (Konto vergessen); opt.fromOtherApp: in einer anderen Lunera-App abgemeldet (Datei ist schon weg)
async function signOut(forget, opt = {}) {
  if (S.signingOut) return;
  S.signingOut = true;
  try { await flushForRelaunch(); } catch { /* egal */ }
  if (S.user && !S.user.guest && (forget || opt.fromOtherApp)) {
    const k = akey(S.user);
    try { await forgetRemember(k); } catch { /* nicht lesbar: behalten, nicht überschreiben */ }
    try { await forgetSignedIn(k); } catch { /* nicht lesbar: behalten, nicht überschreiben */ }
  }
  if (!opt.fromOtherApp) {
    let ok = false;
    try { ok = await callT('lock-handoff', { data: null }, 8000); } catch { ok = false; }
    if (ok === false) { toast('Abmelden in den anderen Lunera-Apps hat nicht geklappt.', true, 'warn'); await sleep(1500); }
  }
  dropPendingSaves();
  send('restart');
}

// Lunera Vault entsperrt sich automatisch mit dem Konto, das hier angemeldet ist (solange Lunera läuft).
// Die Übergabe ist mit dem Windows-Konto verschlüsselt und wird beim Abmelden, Sperren und Beenden gelöscht.
// Nur das Hauptfenster übergibt. → geschriebener Inhalt oder null
async function handoffToLock() {
  const V = S.vault;
  if (mock || !V || !V.key || !S.user || S.user.guest || !S.win || !S.win.first || S.win.private) return null;
  const sess = V.sess || {};
  try {
    let meta, user, token;
    if (S.user.scope === 'local') {
      if (!((S.shared.localVault || {}).users || {})[S.user.username]) await loadShared();   // Konto evtl. gerade erst angelegt
      const u = ((S.shared.localVault || {}).users || {})[S.user.username];
      if (!u) return null;
      meta = { salt: u.salt, iterations: u.iterations, protectedKey: u.protectedKey };
      user = { username: S.user.username, role: u.role || 'admin', twoFactor: !!u.totp };
      token = sess.handoffToken = sess.handoffToken || C.randomId();   // fest pro Anmeldung: keine unnötigen Schreibvorgänge
    } else {
      if (!sess.salt) { const pre = await V.api.prelogin(S.user.username); sess.salt = pre.salt; sess.iterations = pre.iterations; }
      if (!sess.protectedKey) return null;
      meta = { salt: sess.salt, iterations: sess.iterations, protectedKey: sess.protectedKey };
      user = { username: S.user.username, role: sess.role || 'user', twoFactor: !!sess.twoFactor };
      token = V.token;
    }
    const payload = { local: S.user.scope === 'local', server: S.user.scope === 'local' ? null : S.user.scope, token, user, key: await C.exportKey(V.key), meta, lastActive: Date.now() };
    const data = JSON.stringify(payload);
    const ok = await callT('lock-handoff', { data }, 8000);
    return ok === false ? null : data;
  } catch { return null; }
}

// Konto in Lunera Vault umbenannt: Daten des alten Namens übernehmen (kopieren, nur wo beim neuen noch nichts ist)
async function migrateRenamedAccount(acc, uid) {
  const ren = S.shared && S.shared.renames;
  if (mock || !ren || typeof ren !== 'object') return;
  const target = akey(acc);
  const follow = k => {
    const seen = new Set();
    let cur = k;
    while (ren[cur] && ren[cur].to && !seen.has(cur)) { seen.add(cur); cur = cur.slice(0, cur.indexOf('|') + 1) + ren[cur].to; }
    return cur;
  };
  for (const old of Object.keys(ren)) {
    if (old === target || old.indexOf('|') < 0 || follow(old) !== target) continue;
    try {
      const oldUid = (await sha(old)).slice(0, 24);
      if (oldUid === uid) continue;
      const n = await callT('kv-migrate', { from: oldUid, to: uid }, 20000);
      if (n > 0) send('log', { msg: 'kv-migrate: ' + n + ' Bereiche übernommen' });
    } catch (e) { send('log', { msg: 'kv-migrate: ' + (e && e.message) }); }
  }
}

// ====================================================================== Browser starten

// Bereiche lesen: jeder einzeln, mit Wiederholungen. Was nicht lesbar ist, gilt als „nicht geladen“ und wird nie gespeichert.
async function loadUserKeys(names) {
  const res = {};
  await Promise.all(names.map(async n => {
    try { const value = await kv.strict(ukey(n), undefined); res[n] = { ok: true, value }; S.loaded[n] = true; }
    catch { res[n] = { ok: false }; S.loaded[n] = false; }
  }));
  return res;
}

// Eigene Engine, anderes Konto: Lunera startet kurz mit den Daten dieses Kontos neu. Damit das nicht nach Absturz aussieht,
// blendet die Oberfläche auf das Logo über; der neue Prozess zeigt genau dasselbe Bild an derselben Stelle, bis er steht.
function engineSwitch(profileName) {
  // Grundfarbe des Designs als feste Farbe (der Hintergrund selbst ist ein Verlauf)
  const probe = document.createElement('div');
  probe.style.cssText = 'position:absolute;width:0;height:0;color:var(--bg-1, #121b3c)';
  document.body.append(probe);
  const bg = getComputedStyle(probe).color;
  probe.remove();
  const m = bg.match(/\d+/g) || [18, 27, 60];
  const hex = m.slice(0, 3).map(n => (+n).toString(16).padStart(2, '0')).join('');
  const text = translate('Konto wird gewechselt …');
  const ov = h('div', { class: 'engine-switch' }, h('div', { class: 'es-logo', html: logoSvg(72) }), h('div', { class: 'es-text' }, text));
  ov.style.background = bg;
  document.body.append(ov);
  requestAnimationFrame(() => ov.classList.add('on'));
  setTimeout(() => send('cef-switch', { name: profileName, bg: hex, text }), 260);
}

async function enterBrowser(profileName, inPrivate = false) {
  if (S.screen === 'browser') return;   // nur einmal
  // Profil und gespeicherte Daten gleichzeitig abfragen statt nacheinander (schnellerer Start)
  const myUser = S.user, priv = !!S.win.private;
  const wantSess = S.win.first && !ephemeral() && !S.restoredOnce;
  const g = S.user.guest;
  const names = g ? [] : ['settings', 'bookmarks', 'shortcuts', 'favicons', 'downloads'].concat(priv ? [] : ['history', 'searches']).concat(wantSess ? ['session'] : []);
  S.loaded = {};
  const [prof, res] = await Promise.all([call('profile', { name: profileName, private: inPrivate || priv }), loadUserKeys(names)]);
  if (S.user !== myUser || S.screen === 'browser') return;   // inzwischen hat eine andere Anmeldung übernommen
  if (prof && prof.switch) { engineSwitch(profileName); return; }
  if (!g) {
    const v = (n, def) => (res[n] && res[n].ok && res[n].value != null ? res[n].value : def);
    const s0 = v('settings', {});
    const saved = s0 && typeof s0 === 'object' && !Array.isArray(s0) ? { ...s0 } : {};
    // Ab Version 2 ist die Favoritenleiste standardmäßig aus (vorher war sie an)
    const hadSettings = S.loaded.settings && Object.keys(saved).length > 0;
    if (S.loaded.settings && (!saved.v || saved.v < 2)) { saved.bookmarksBar = false; saved.v = 2; if (Object.keys(saved).length > 2) kv.set(ukey('settings'), saved); }
    // Neuer Standard Nachtblau (Pur): bestehende Konten ohne eigene Farbwahl behalten ihr bisheriges Grau
    if (!saved.d3) {
      if (hadSettings && !saved.tint) saved.tint = 'grau';
      saved.d3 = 1;
      if (S.loaded.settings && Object.keys(saved).length > 1) kv.set(ukey('settings'), saved);
    }
    S.settings = { ...DEFAULTS, ...saved };
    S.settingsBase = S.loaded.settings ? null : JSON.parse(JSON.stringify(S.settings));   // später: nur Geändertes übernehmen
    const bm = v('bookmarks', []);
    S.bookmarks = Array.isArray(bm) ? bm : [];
    // Startseiten-Verknüpfungen (getrennt von den Favoriten). Gab es sie noch nie, einmal die bisherigen Kacheln übernehmen.
    const sc = v('shortcuts', null);
    if (Array.isArray(sc)) S.shortcuts = sc;
    else {
      S.shortcuts = S.bookmarks.slice(0, 12).map(b => ({ title: b.title, url: b.url }));
      if (S.loaded.shortcuts && S.shortcuts.length) setTimeout(() => saveUser('shortcuts', 100), 1500);
    }
    S.history = normHistory(v('history', []));
    const sr = v('searches', []);
    S.searches = Array.isArray(sr) ? sr : [];
    const fv = v('favicons', {});
    S.favicons = fv && typeof fv === 'object' && !Array.isArray(fv) ? fv : {};
    const dl = v('downloads', []);
    S.downloads = (Array.isArray(dl) ? dl : []).map(normDl).filter(Boolean);
    for (const n of ['history', 'searches', 'downloads']) { replaceDone[n] = replaceGen[n]; markSynced(n, S.loaded[n] ? S[n] : []); }
    const failed = names.filter(n => !S.loaded[n]);
    if (failed.length) showDataWarning(failed);
  }
  S.screen = 'browser';
  syncHotkeys();   // eigene Tastenkürzel dieses Kontos an den Host
  send('ui-state', { s: 'browser' });
  syncStart();   // Server-Konto: mit den anderen Geräten abgleichen
  applyTheme();
  $('#login').hidden = true;
  $('#titlebar').hidden = true;
  $('#shell').hidden = false;
  document.body.classList.remove('booting');
  document.body.classList.toggle('private', !!S.win.private);
  $('#private-badge').hidden = !S.win.private && !S.user.guest;
  $('#private-badge').textContent = S.user.guest ? 'Gast' : 'Privat';
  applyLayout();
  renderStatic();
  send('content', { on: true });
  observeContent();

  setTimeout(() => { for (const [k, el] of banners) if (el.isConnected) revealOverContent('banner:' + k, el, () => el.isConnected); }, 120);

  // Tabs: letzte Sitzung (nur Hauptfenster) und/oder Start-Adresse
  let restored = false;
  const sessOk = S.loaded.session === true;
  const sess = sessOk && res.session ? res.session.value : null;
  const doRestore = wantSess && sessOk && S.loaded.settings && S.settings.startup === 'restore';
  if (doRestore && sess && Array.isArray(sess.tabs) && sess.tabs.length) {
    const act = Math.max(0, Math.min(sess.active || 0, sess.tabs.length - 1));
    S.groups = Array.isArray(sess.groups) ? sess.groups : [];
    for (let i = 0; i < sess.tabs.length; i++) {
      const t = sess.tabs[i];
      if (!t || !t.url) continue;
      await newTab(t.url, { active: i === act, lazy: i !== act, title: t.title, pinned: !!t.pinned, end: true, group: t.group && groupById(t.group) ? t.group : null, ws: t.ws || null });
      if (S.user !== myUser) return;
    }
    cleanupGroups();
    restored = S.tabs.length > 0;
  }
  const winUrls = Array.isArray(S.win.urls) ? S.win.urls.filter(u => typeof u === 'string' && u) : [];
  if (winUrls.length) {
    // wiederhergestelltes weiteres Fenster: alle seine Tabs öffnen (der aktive sofort, die anderen beim ersten Anklicken)
    const act = Math.max(0, Math.min(Number(S.win.active) || 0, winUrls.length - 1));
    for (let i = 0; i < winUrls.length; i++) {
      await newTab(winUrls[i], { active: i === act, lazy: i !== act, end: true });
      if (S.user !== myUser) return;
    }
    S.win.urls = null;
  }
  else if (S.win.url) await newTab(S.win.url, { active: true });
  else if (!restored) await newTab(null, { active: true });
  if (S.user !== myUser) return;
  // Sitzung erst nach erfolgreichem Laden speichern – nie ein leerer Stand über eine nicht gelesene Datei
  S.sessionReady = false;
  if (wantSess && sessOk) {
    const hasTabs = !!(sess && Array.isArray(sess.tabs) && sess.tabs.length);
    if (S.loaded.settings || !hasTabs) { S.restoredOnce = true; S.sessionReady = true; }
    else if (S.dataWarn) { S.dataWarn.sessionLate = sess; }   // Einstellungen (Start-Verhalten) fehlen: später fragen
  }
  if (S.sessionReady) saveSession();
  loadItems();
  if (doRestore) restoreExtraWindows().catch(e => console.error(e));
  else if (wantSess && sessOk && S.loaded.settings) clearExtraWindows();
  sleepTimer();
  setTimeout(loadExts, 1500);   // Erweiterungen erst, wenn die erste Seite Zeit zum Laden hatte
  // fehlende Symbole (Favoriten, Tabs, Verlauf) nach dem Start im Leerlauf holen
  setTimeout(() => (window.requestIdleCallback ? requestIdleCallback(() => loadMissingFavicons(), { timeout: 4000 }) : loadMissingFavicons()), 1500);
  // Erster Start: Willkommen und Ersteinrichtung
  if (!S.win.private && (!mock || location.search.includes('welcome'))) {
    try { if (!(await kv.get('onboarded', false))) setTimeout(() => { if (S.screen === 'browser' && !overlay) openWelcome(); }, 700); } catch { /* egal */ }
  }
}

// ====================================================================== Einträge aus Lunera Vault (Ausfüllen)

async function loadItems() {
  const V = S.vault;
  if (!V || !V.key) return;
  let raw = [];
  try {
    if (S.user.scope === 'local') {
      const u = ((S.shared.localVault || {}).users || {})[S.user.username];
      raw = u ? Object.entries(u.items || {}).map(([id, v]) => ({ id, ...v })) : [];
    } else {
      V.api.token = V.token;
      try { raw = (await V.api.items()).items; }
      catch (e) {
        if (e.status !== 401) throw e;
        const r = await V.api.login({ username: S.user.username, authHash: V.authHash });
        V.token = V.api.token = r.token;
        raw = (await V.api.items()).items;
      }
    }
    V.error = null;
  } catch (e) { V.error = e.message || 'Lunera Vault nicht erreichbar'; return; }
  const out = [];
  for (const it of raw) {
    try {
      const d = await C.decryptJson(V.key, it.data);
      if (d.kind === 'groups') continue;
      if (d.password || d.username) out.push({ id: it.id, name: d.name || hostOf(d.url) || 'Eintrag', username: d.username || '', password: d.password || '', url: d.url || '' });
    } catch { /* nicht lesbar */ }
  }
  out.sort((a, b) => a.name.localeCompare(b.name, 'de', { sensitivity: 'base' }));
  V.items = out;
  renderToolbarState();
}

function matchingItems(url) {
  if (!S.vault || !S.vault.items || !url || isInternal(url)) return [];
  const b = hostOf(url);
  if (!b) return [];
  return S.vault.items.filter(i => sameSite(hostOf(i.url), b));
}

// ====================================================================== Tabs

const tabById = id => S.tabs.find(t => t.id === id);
const activeTab = () => tabById(S.active);

// Startseite der gewählten Suchmaschine (z. B. https://duckduckgo.com/) für „Neuer Tab zeigt: Suchmaschine“
function engineHome() {
  try { return new URL((ENGINES[S.settings.engine] || ENGINES.ddg)[1].replace('%s', '')).origin + '/'; } catch { return null; }
}
const tabTitle = t => (!t.title || t.title === 'Neuer Tab') ? translate('Neuer Tab') : t.title;

async function newTab(url, opt = {}) {
  // Einstellung „Neuer Tab zeigt: Suchmaschine“: statt der Lunera Startseite gleich die Seite der Suchmaschine
  if (!url && !opt.lazy && S.settings.ntMode === 'engine') url = engineHome();
  const t = {
    id: 0, url: url || NEWTAB, title: opt.title || (url ? hostOf(url) || url : 'Neuer Tab'), favicon: null, loading: !opt.lazy && !isNewtab(url || NEWTAB),
    back: false, fwd: false, audio: false, muted: false, zoom: 1, blocked: 0, pinned: !!opt.pinned, lazy: !!opt.lazy, last: Date.now(), group: opt.group || null,
    ws: opt.ws !== undefined ? opt.ws : wsCurrent()
  };
  // Wiederhergestellte Hintergrund-Tabs bekommen erst beim ersten Anklicken eine Chromium-Ansicht (schneller Start, weniger Speicher)
  let id;
  if (opt.lazy) { id = --lazyIds; t.pendingUrl = url; }
  else {
    // Beim ersten Start nach einem Update kann die Engine kurz noch nicht bereit sein: dann kurz warten und erneut
    // versuchen, statt ohne Tab (und damit ohne Erweiterungen und Startseiten-Daten) weiterzumachen
    for (let i = 0; i < 4; i++) {
      try { id = await call('tab-new', { url: url || NEWTAB, active: !!opt.active }); } catch { id = 0; }
      if (id) break;
      await sleep(400 * (i + 1));
    }
    if (!id) { toast('Der Tab konnte nicht geöffnet werden.', true); return null; }
  }
  t.id = id;
  const cur = S.tabs.findIndex(x => x.id === (opt.after || 0));
  if (cur >= 0 && !opt.end) S.tabs.splice(cur + 1, 0, t);
  else if (t.pinned) S.tabs.splice(S.tabs.filter(x => x.pinned).length, 0, t);
  else S.tabs.push(t);
  if (opt.active) setActive(id);
  renderTabs();
  saveSession();
  // Neuer Tab: Adressleiste sofort aktiv, damit man direkt tippen kann – sonst die Seite
  if (opt.active) { if (isNewtab(url)) focusOmni(); else send('focus-content'); }
  if (isNewtab(url)) send('page', { tab: id, data: JSON.stringify(newtabData()) });   // auch der vorbereitete Reserve-Tab bekommt den neuesten Stand
  return t;
}

let lazyIds = 0;
// Platzhalter-Tab zum echten Tab machen
async function materialize(t) {
  if (t.materializing) return;
  t.materializing = true;
  const old = t.id;
  let id = 0;
  try { id = await call('tab-new', { url: t.pendingUrl || NEWTAB, active: S.active === old }); } catch { id = 0; }
  t.materializing = false;
  if (!id) return;
  if (!S.tabs.includes(t)) { send('tab-close', { tab: id }); return; }   // inzwischen geschlossen
  t.id = id;
  t.lazy = false;
  t.loading = !isNewtab(t.pendingUrl || NEWTAB);
  const e = tabEls.get(old);
  if (e) { tabEls.delete(old); tabEls.set(id, e); }
  if (S.active === old) { S.active = id; send('focus-content'); }
  renderTabs();
  renderToolbarState();
}

// ---------------------------------------------------------------- Einstellungen als eigener Tab
// Ein „virtueller“ Tab ohne Chromium-Ansicht: in der Tab-Leiste wie jeder andere, zeigt die Einstellungen im Seitenbereich.
const SETTINGS_TAB = -999999;
const SETTINGS_URL = 'lumen://einstellungen';
// Interne Adressen folgen der Sprache (lumen://settings auf Englisch usw.); alle Namen funktionieren beim Eintippen
const SETTINGS_NAMES = { de: 'einstellungen', en: 'settings', nl: 'instellingen', fr: 'parametres', es: 'ajustes', pl: 'ustawienia', cs: 'nastaveni', ja: 'settings', zh: 'settings' };
const settingsUrl = () => 'lumen://' + (SETTINGS_NAMES[currentLanguage()] || 'settings');
const isSettingsUrl = u => { const m = /^lumen:\/\/([a-z]+)\/?$/i.exec(String(u || '').trim()); return !!m && Object.values(SETTINGS_NAMES).includes(m[1].toLowerCase()); };
function settingsPage() {
  let p = $('#settings-page');
  if (!p) { p = h('div', { id: 'settings-page', hidden: true }); $('#content').append(p); }
  return p;
}
function showVirtual(t) {
  const p = settingsPage();
  const on = !!(t && t.virtual);
  p.hidden = !on;
  send('content', { on: !on });   // Webseite ausblenden, solange die Einstellungen offen sind
  if (on && !p.firstChild) renderSettings(p);
}
function openSettingsTab() {
  let t = tabById(SETTINGS_TAB);
  if (!t) {
    t = { id: SETTINGS_TAB, url: settingsUrl(), title: translate('Einstellungen'), virtual: true, favicon: null, loading: false, back: false, fwd: false, audio: false, muted: false, zoom: 1, blocked: 0, pinned: false, last: Date.now(), group: null };
    const cur = S.tabs.findIndex(x => x.id === S.active);
    if (cur >= 0) S.tabs.splice(cur + 1, 0, t); else S.tabs.push(t);
  }
  t.url = settingsUrl(); t.title = translate('Einstellungen');
  settingsPage().replaceChildren();   // jedes Öffnen zeigt den aktuellen Stand
  if (S.screen === 'browser') $('#login').hidden = true;
  setActive(SETTINGS_TAB);
}

function setActive(id, tellHost = false) {
  const t = tabById(id);
  if (!t) return;
  if (S.active !== id) sideShot = null;   // Foto zeigt die bisherige Seite – nicht mehr verwenden
  const prev = activeTab();
  const wasVirtual = !!(prev && prev.virtual);
  // „zuletzt benutzt“ = als man den Tab verlassen hat – sonst schlief (und verschwand) ein Tab, an dem man gerade
  // stundenlang gearbeitet hat, schon eine Minute nach dem Wechsel
  if (prev && prev.id !== id) prev.last = Date.now();
  S.active = id;
  t.last = Date.now();
  // Tab in einer eingeklappten Gruppe (Strg+Tab, Strg+1…9, Suche …): Gruppe aufklappen, sonst bliebe er unsichtbar
  if (t.group) { const g = groupById(t.group); if (g && g.collapsed) g.collapsed = false; }
  if (t.virtual || wasVirtual) showVirtual(t);
  if (t.virtual) { /* keine Chromium-Ansicht */ }
  else if (t.lazy) materialize(t);
  else if (tellHost) call('tab-activate', { tab: id });
  if (t.sleeping) t.sleeping = false;
  if (!inWs(t)) { S.settings.wsCurrent = t.ws || null; saveUser('settings', 300); renderWsBar(); }   // Tab aus einem anderen Arbeitsbereich: dorthin wechseln
  hideTabTip();
  scheduleThumb(1500);
  if (S.find.open) closeFind();
  renderTabs();
  renderToolbarState();
  saveSession();
}

function activate(id) {
  if (id === S.active) return;
  setActive(id, true);
  const t = tabById(id);
  send('focus-content');
}

function closeTab(id) {
  const i = S.tabs.findIndex(t => t.id === id);
  if (i < 0) return;
  const t = S.tabs[i];
  if (!isNewtab(t.url) && !t.virtual) S.closed.push({ url: t.pendingUrl || t.url, title: t.title, pinned: t.pinned, index: i, group: t.group || null });
  if (S.closed.length > 25) S.closed.shift();
  const hadSaveable = S.tabs.some(saveableTab);
  S.tabs.splice(i, 1);
  cleanupGroups();
  if (t.virtual) { settingsPage().hidden = true; settingsPage().replaceChildren(); send('content', { on: true }); }
  else send('tab-close', { tab: id });
  if (t.virtual && !S.tabs.length) { newTab(NEWTAB, { active: true }); return; }
  // der Benutzer hat selbst den letzten Tab geschlossen: leere Sitzung ist gewollt
  const closedAll = hadSaveable && !S.tabs.some(saveableTab);
  if (closedAll) S.userClosedAll = true;
  if (!S.tabs.length) { if (closedAll) saveSession(true, { userClosedAll: true }); send('win', { a: 'close' }); return; }
  if (S.active === id) {
    const vis = visibleTabs(), next = vis.length ? vis[(k => k < 0 ? vis.length - 1 : k)(vis.findIndex(x => S.tabs.indexOf(x) >= i))] : S.tabs[Math.min(i, S.tabs.length - 1)];
    setActive(next.id, true);
    send('focus-content');
  }
  renderTabs();
  saveSession();
}

// Tab sanft schließen (mittlere Maustaste): ausblenden und zusammenschieben, dann wirklich schließen
const closingTabs = new Set();
function closeTabAnimated(id) {
  if (closingTabs.has(id)) return;
  const c = tabEls.get(id), el = c && c.el;
  if (!el || !el.isConnected || S.tabs.length < 2 || lessMotion()) { closeTab(id); return; }
  closingTabs.add(id);
  // war es der aktive Tab: den nächsten sofort zeigen – die Animation läuft nur noch in der Tab-Leiste
  if (S.active === id) {
    const vis = S.tabs.filter(t => (t.id === id || !closingTabs.has(t.id)) && inWs(t));
    const i = vis.findIndex(t => t.id === id), rest = vis.filter(t => t.id !== id);
    const next = rest[Math.min(i, rest.length - 1)];
    if (next) { setActive(next.id, true); send('focus-content'); }
  }
  const horiz = !!el.closest('#strip-tabs') || (!!el.closest('#pinned') && !document.body.classList.contains('side-collapsed'));
  const r = el.getBoundingClientRect(), cs = getComputedStyle(el);
  const from = horiz ? { width: r.width + 'px', minWidth: '0px', opacity: 1, transform: 'none' } : { height: r.height + 'px', marginTop: cs.marginTop, marginBottom: cs.marginBottom, opacity: 1, transform: 'none' };
  const to = horiz ? { width: '0px', minWidth: '0px', opacity: 0, transform: 'scale(.92)' } : { height: '0px', marginTop: '0px', marginBottom: '0px', opacity: 0, transform: 'scale(.96)' };
  el.style.pointerEvents = 'none';
  el.style.overflow = 'hidden';
  el.animate([from, to], { duration: 140, easing: 'cubic-bezier(.32, .72, 0, 1)', fill: 'forwards' }).finished   // schneller (vorher 240 ms)
    .catch(() => {}).then(() => { closingTabs.delete(id); closeTab(id); });
}
// Mehrere Tabs auf einmal schließen („Andere Tabs“, „Tabs rechts“, Gruppe): alle gleichzeitig sanft ausblenden.
// Bleibt kein Tab übrig, wird ohne Animation geschlossen (closeTab kümmert sich dann um den neuen Tab).
function closeTabsAnimated(ids) {
  ids = ids.filter(id => !closingTabs.has(id));
  if (!ids.length) return;
  if (ids.length >= S.tabs.length - [...closingTabs].length) { for (const id of ids) closeTab(id); return; }
  // ist der aktive Tab dabei: zuerst auf einen Tab wechseln, der bleibt
  if (ids.includes(S.active)) {
    const keep = S.tabs.filter(t => !ids.includes(t.id) && !closingTabs.has(t.id) && inWs(t));
    const i = S.tabs.findIndex(t => t.id === S.active);
    const next = keep.find(t => S.tabs.indexOf(t) > i) || keep[keep.length - 1];
    if (next) { setActive(next.id, true); send('focus-content'); }
  }
  for (const id of ids) closeTabAnimated(id);
}

async function reopenClosed() {
  const c = S.closed.pop();
  if (!c) return;
  const t = await newTab(c.url, { active: true, title: c.title, pinned: c.pinned, end: true });
  if (!t) return;
  const g = c.group && groupById(c.group);
  if (g) { addToGroup(t, g); return; }   // zurück in seine Gruppe (falls es sie noch gibt)
  S.tabs.splice(S.tabs.indexOf(t), 1); S.tabs.splice(Math.min(c.index, S.tabs.length), 0, t); renderTabs();
}

function cycleTab(dir) {
  const list = visibleTabs();
  if (list.length < 2) return;
  const i = list.findIndex(t => t.id === S.active);
  activate(list[(i + dir + list.length) % list.length].id);
}

function navigate(input, opt = {}) {
  const url = resolveInput(input);
  if (!url) return;
  if (isSettingsUrl(url)) { openSettingsTab(); return; }
  const t = activeTab();
  if (opt.newTab || !t) { newTab(url, { active: !opt.background, after: S.active }); return; }
  t.url = url; t.loading = true; t.lazy = false;
  send('navigate', { tab: t.id, url });
  renderToolbarState();
  send('focus-content');
}

function togglePin(t) {
  t.pinned = !t.pinned;
  if (t.pinned) t.group = null;
  S.tabs.splice(S.tabs.indexOf(t), 1);
  const n = S.tabs.filter(x => x.pinned).length;
  S.tabs.splice(t.pinned ? n : n, 0, t);
  renderTabs(); saveSession();
}

const saveableTab = t => !t.virtual && (!isNewtab(t.pendingUrl || t.url) || t.pinned);
function sessionData() {
  const list = S.tabs.filter(saveableTab);
  const data = { tabs: list.map(t => ({ url: t.pendingUrl || t.url, title: t.title, pinned: t.pinned, group: t.group || null, ws: t.ws || null })), active: 0, groups: S.groups };
  data.active = Math.max(0, list.findIndex(t => t.id === S.active));
  return data;
}
// Nur das Hauptfenster speichert die Sitzung – und erst, wenn sie geladen/entschieden ist (sessionReady).
// Leer speichern nur, wenn der Benutzer selbst alle Tabs geschlossen hat (opt.userClosedAll).
// now: sofort (gibt das Versprechen zurück; mit opt.sync wartet es auf das Schreiben)
function saveSession(now, opt = {}) {
  if (!S.win || !S.win.first || ephemeral() || !S.sessionReady || !S.loaded.session) return Promise.resolve();
  const data = sessionData();
  devTabsSoon(data.tabs);   // offene Tabs auch für die anderen Geräte (Server-Konto)
  if (data.tabs.length) S.userClosedAll = false;
  else if (opt.userClosedAll) S.userClosedAll = true;
  const allow = !!S.userClosedAll || data.tabs.length > 0;
  if (!allow) return Promise.resolve();   // nur ein leerer neuer Tab: nichts zu speichern (nie eine Sitzung leeren)
  if (now) {
    const k = ukey('session');
    dropLater('kv:' + k);
    shrinkOk.delete(k);
    return kv.set(k, data, { allowShrink: allow, sync: !!opt.sync });
  }
  saveUser('session', 800, { allowShrink: allow });
  return Promise.resolve();
}

// ---------------------------------------------------------------- Weitere Fenster beim Beenden merken und beim nächsten Start wieder öffnen
function saveExtraWindow() {
  if (!S.user || S.user.guest || !S.win || S.win.first || S.win.private || S.screen !== 'browser' || S.readOnly) return;
  const d = sessionData();
  if (!d.tabs.length) return;
  const entry = { id: 'w' + (S.win.windowId || 0) + '-' + Date.now().toString(36) + Math.random().toString(36).slice(2, 5), tabs: d.tabs, active: d.active, groups: d.groups, t: Date.now() };
  // Zusammenführen im Programm (Vereinigung nach id) – mehrere Fenster schreiben gleichzeitig
  call('kv-merge', { key: ukey('session-extra'), kind: 'downloads', value: JSON.stringify([entry]) }).catch(() => {});
}
async function restoreExtraWindows() {
  if (!S.win.first || ephemeral()) return;
  const k = ukey('session-extra');
  let list;
  try { list = await kv.strict(k, []); } catch { return; }   // nicht lesbar: liegen lassen, nächstes Mal
  if (!Array.isArray(list) || !list.length) return;
  for (const w of list) {
    const tabs = (w && Array.isArray(w.tabs) ? w.tabs : []).filter(t => t && typeof t.url === 'string' && t.url);
    if (!tabs.length) continue;
    const urls = tabs.map(t => t.url);
    const active = Math.max(0, Math.min(Number(w.active) || 0, urls.length - 1));
    let ok = false;
    try { ok = await callT('window-new-with', { urls, active }, 10000); } catch { ok = false; }
    if (ok === false || ok == null) {
      // Programm kann (noch) keine Fenster mit mehreren Tabs öffnen: Tabs hier im Hintergrund öffnen, nichts geht verloren
      for (const t of tabs) await newTab(t.url, { active: false, lazy: true, title: t.title, pinned: !!t.pinned, end: true });
    }
  }
  try { await kv.set(k, [], { allowShrink: true, sync: true }); } catch { /* beim nächsten Start erneut */ }
  saveSession();
}
function clearExtraWindows() {
  if (!S.user || S.user.guest || !S.win.first) return;
  const k = ukey('session-extra');
  kv.strict(k, []).then(list => { if (Array.isArray(list) && list.length) return kv.set(k, [], { allowShrink: true }); }).catch(() => {});
}

// Tabs, die lange nicht benutzt wurden, schlafen legen (spart Arbeitsspeicher)
function sleepTimer() {
  clearInterval(S.sleepIv);
  S.sleepIv = setInterval(() => {
    // „Speicher sparen“: Tabs schon nach 5 Minuten schlafen legen und nach 15 Minuten ganz entladen
    const save = !!S.settings.saveMem;
    let min = Number(S.settings.sleepMin) || 0;
    if (save) min = min ? Math.min(min, 5) : 5;
    if (!min) return;
    // nie schlafen legen: aktiver Tab, die andere Hälfte der geteilten Ansicht, Tabs, die gerade laden oder Ton abspielen
    const inSplit = t => !!(S.split && (S.split.a === t.id || S.split.b === t.id));
    const wasAsleep = new Set(S.tabs.filter(t => t.sleeping).map(t => t.id));   // entladen erst ab der nächsten Runde
    for (const t of S.tabs) {
      if (t.virtual || t.id === S.active || t.sleeping || t.lazy || t.audio || t.loading || inSplit(t)) continue;
      if (Date.now() - t.last > min * 60000) { t.sleeping = true; send('suspend', { tab: t.id }); }
    }
    // sehr lange schlafende Tabs ganz entladen: wieder Platzhalter wie wiederhergestellte Tabs, laden beim Anklicken neu
    const discMin = save ? 15 : Math.max(min * 4, 60);
    for (const t of S.tabs) {
      if (wasAsleep.has(t.id) && t.sleeping && !t.lazy && !t.pinned && !t.audio && !t.materializing && !inSplit(t) && t.id !== S.active && /^https?:/.test(t.url) && !isInternal(t.url) && Date.now() - t.last > discMin * 60000) discard(t);
    }
    renderTabs();
  }, 60000);
}
function discard(t) {
  const old = t.id;
  t.pendingUrl = t.url;
  t.lazy = true;
  t.sleeping = false;
  t.loading = false;
  t.crashed = false;
  t.id = --lazyIds;
  const e = tabEls.get(old);
  if (e) { tabEls.delete(old); tabEls.set(t.id, e); }
  send('tab-close', { tab: old });
}

// ---------------------------------------------------------------- Tab-Darstellung

function favEl(t) {
  if (t.virtual) return h('span', { class: 'fav' }, icon('settings'));
  if (t.loading && !t.lazy) return h('span', { class: 'fav' }, h('span', { class: 'spin' }));
  const fav = t.favicon || S.favicons[hostOf(t.url)];
  if (isNewtab(t.url)) return h('span', { class: 'fav', html: logoSvg(16) });
  if (fav) return h('span', { class: 'fav' }, h('img', { src: fav, alt: '' }));
  return h('span', { class: 'fav' }, icon(t.crashed ? 'warn' : 'globe'));
}

// ---------------------------------------------------------------- Tab-Gruppen

const GROUP_COLORS = [['lila', '#8b7cf6'], ['blau', '#5b8cf0'], ['tuerkis', '#3fc4d6'], ['gruen', '#4fd1a0'], ['gelb', '#f0c75c'], ['orange', '#f09a5c'], ['rot', '#f07c8a'], ['grau', '#9aa3b5']];
const groupColor = c => (GROUP_COLORS.find(x => x[0] === c) || GROUP_COLORS[0])[1];
S.groups = [];
const groupById = id => S.groups.find(g => g.id === id);
const groupTabs = g => S.tabs.filter(t => t.group === g.id);

function cleanupGroups() {
  const used = new Set(S.tabs.map(t => t.group).filter(Boolean));
  S.groups = S.groups.filter(g => used.has(g.id));
}
// Tab in eine Gruppe holen: er wandert ans Ende der Gruppe, damit Gruppen zusammenhängend bleiben
function addToGroup(t, g) {
  const i = S.tabs.indexOf(t);
  t.pinned = false;
  t.group = g.id;
  S.tabs.splice(i, 1);
  const last = S.tabs.map(x => x.group).lastIndexOf(g.id);
  S.tabs.splice(last >= 0 ? last + 1 : Math.min(i, S.tabs.length), 0, t);
  g.collapsed = false;
  cleanupGroups(); renderTabs(); saveSession();
}
function newGroupFor(t) {
  const used = new Set(S.groups.map(g => g.color));
  const color = (GROUP_COLORS.find(c => !used.has(c[0])) || GROUP_COLORS[0])[0];
  const g = { id: 'g' + Date.now().toString(36) + Math.random().toString(36).slice(2, 5), name: '', color, collapsed: false };
  S.groups.push(g);
  addToGroup(t, g);
  return g;
}
function removeFromGroup(t) {
  const g = groupById(t.group);
  if (!g) return;
  const i = S.tabs.indexOf(t);
  S.tabs.splice(i, 1);
  const last = S.tabs.map(x => x.group).lastIndexOf(g.id);
  t.group = null;
  S.tabs.splice(last >= 0 ? last + 1 : i, 0, t);
  cleanupGroups(); renderTabs(); saveSession();
}
function toggleGroup(g) {
  g.collapsed = !g.collapsed;
  // Ist der aktive Tab in der eingeklappten Gruppe, zum nächsten sichtbaren Tab wechseln
  const a = activeTab();
  if (g.collapsed && a && a.group === g.id) {
    const other = S.tabs.find(t => t.group !== g.id);
    if (other) activate(other.id); else g.collapsed = false;
  }
  renderTabs(); saveSession();
}
function groupMenu(g, anchor) {
  const name = h('input', { class: 'input', placeholder: 'Name des Ordners', value: g.name, maxlength: '30', style: 'height:36px' });
  const saveName = () => { g.name = name.value.trim(); renderTabs(); saveSession(); };
  name.addEventListener('input', saveName);
  name.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); closeOverlay(); } });
  const colors = h('div', { class: 'group-colors' }, GROUP_COLORS.map(([c, hex]) =>
    h('button', { class: 'gc' + (g.color === c ? ' active' : ''), type: 'button', title: c, style: '--gc:' + hex, onclick: e => {
      g.color = c; renderTabs(); saveSession();
      e.currentTarget.parentElement.querySelectorAll('.gc').forEach(b => b.classList.toggle('active', b === e.currentTarget));
    } })));
  openMenu(h('div', { class: 'menu', style: 'width:300px;padding:10px' },
    name, colors, msep(),
    mi('plus', 'Neuer Tab in diesem Ordner', null, async () => { const t = await newTab(null, { active: true, end: true }); if (t) addToGroup(t, g); }),
    mi(g.collapsed ? 'down' : 'up', g.collapsed ? 'Ordner aufklappen' : 'Ordner einklappen', null, () => toggleGroup(g)),
    mi('tabs', 'Ordner auflösen', null, () => { for (const t of groupTabs(g)) t.group = null; cleanupGroups(); renderTabs(); saveSession(); }),
    mi('x', 'Ordner schließen', null, () => closeTabsAnimated(groupTabs(g).map(t => t.id)), 'danger')), anchor, { alignLeft: true });
}

// ---------------------------------------------------------------- Tabs mit der Maus verschieben (in Seitenleiste und Tab-Leiste)

// Der gezogene Tab hängt am Mauszeiger, die übrigen gleiten weich auf ihren neuen Platz (FLIP-Animation).
// Weit genug aus der Leiste gezogen → eigenes Fenster (über einer anderen Lunera-Tab-Leiste losgelassen → dort einfügen).
// Ist es der einzige Tab, wird stattdessen das ganze Fenster mitgenommen.
const elTab = new WeakMap();
let drag = null, justDragged = 0;
const DRAG_EASE = 'cubic-bezier(.2, .8, .2, 1)';
function tabRects(container) {
  const m = new Map();
  if (container) container.querySelectorAll('.tab, .tab-group').forEach(el => m.set(el, el.getBoundingClientRect()));
  return m;
}
function flip(before, skip) {
  for (const [el, r0] of before) {
    if (el === skip || !el.isConnected) continue;
    const r1 = el.getBoundingClientRect();
    const dx = r0.left - r1.left, dy = r0.top - r1.top;
    if (Math.abs(dx) < .5 && Math.abs(dy) < .5) continue;
    el.animate([{ transform: `translate(${dx}px, ${dy}px)` }, { transform: 'none' }], { duration: 190, easing: DRAG_EASE });
  }
}
function startTabDrag(e, t, el) {
  if (e.button !== 0 || e.target.closest('button')) return;
  const r = el.getBoundingClientRect();
  drag = { t, el, x: e.clientX, y: e.clientY, offX: e.clientX - r.left, offY: e.clientY - r.top, started: false, tear: false, lastMove: 0, pid: e.pointerId };
  // Maus festhalten: so kommen Bewegung und Loslassen auch außerhalb des Fensters an (Tab in ein anderes Fenster ziehen).
  // Deshalb kommt danach kein „click“ mehr am Tab an – der Tab wird gleich beim Drücken ausgewählt (wie in Chrome).
  try { document.documentElement.setPointerCapture(e.pointerId); } catch { /* egal */ }
  activate(t.id);
}
function dragEl() { const c = tabEls.get(drag.t.id); return c ? c.el : drag.el; }
function dragContainer(el) { return el.closest('#strip-tabs, #tablist, #pinned') || el.parentElement; }
function placeDragged(e) {
  const el = dragEl();
  // natürliche Position (ohne die eigene Verschiebung) aus der aktuellen minus der gesetzten Verschiebung
  const r = el.getBoundingClientRect(), tx = drag.tx || 0, ty = drag.ty || 0;
  const horiz = !!el.closest('#strip-tabs') || (!!el.closest('#pinned') && !document.body.classList.contains('side-collapsed'));
  let nx = e.clientX - drag.offX - (r.left - tx), ny = e.clientY - drag.offY - (r.top - ty);
  if (!drag.tear) { if (horiz) ny = 0; else nx = 0; }   // in der Leiste nur entlang der Leiste
  drag.tx = nx; drag.ty = ny;
  el.style.transform = `translate(${nx}px, ${ny}px)`;
}
addEventListener('pointermove', e => {
  if (!drag) return;
  if (!drag.started) {
    if (Math.hypot(e.clientX - drag.x, e.clientY - drag.y) < 5) return;
    drag.started = true;
    document.body.classList.add('tab-dragging');
    dragEl().classList.add('dragging');
  }
  const el = dragEl();
  const box = dragContainer(el).getBoundingClientRect();
  const horiz = !!el.closest('#strip-tabs') || (!!el.closest('#pinned') && !document.body.classList.contains('side-collapsed'));
  const far = horiz ? (e.clientY < box.top - 70 || e.clientY > box.bottom + 70) : (e.clientX < box.left - 70 || e.clientX > box.right + 70);
  const outside = e.clientX < 0 || e.clientY < 0 || e.clientX > innerWidth || e.clientY > innerHeight;
  if ((far || outside) && !drag.t.pinned) {
    if (S.tabs.length === 1) {
      // einziger Tab: das ganze Fenster mitnehmen (über einer anderen Tab-Leiste losgelassen → dort einfügen)
      const t = drag.t;
      endDragVisual(false);
      try { document.documentElement.releasePointerCapture(drag.pid); } catch { /* egal */ }   // Maus an Windows abgeben
      drag = null;
      send('tab-window-drag', { url: t.url });
      return;
    }
    if (!drag.tear) { drag.tear = true; document.body.classList.add('tab-tearing'); el.classList.add('tearing'); }
    placeDragged(e);
    return;
  }
  if (drag.tear) { drag.tear = false; document.body.classList.remove('tab-tearing'); el.classList.remove('tearing'); }
  // Ziel unter dem Mauszeiger (der gezogene Tab selbst lässt Klicks durch, siehe CSS .dragging)
  const hit = document.elementFromPoint(e.clientX, e.clientY);
  const overEl = hit && hit.closest('.tab, .tab-group');
  if (overEl && overEl !== el) {
    const r = overEl.getBoundingClientRect();
    const oh = !!overEl.closest('#strip-tabs, #pinned');
    const before = oh ? e.clientX < r.left + r.width / 2 : e.clientY < r.top + r.height / 2;
    const moving = drag.t;
    const oldIndex = S.tabs.indexOf(moving), oldGroup = moving.group, oldPinned = moving.pinned;
    if (overEl.classList.contains('tab-group')) {
      // auf den Gruppenkopf: vor die Gruppe setzen (außerhalb) oder als ersten Tab hinein
      const g = groupById(overEl.dataset.group);
      const first = g && S.tabs.find(t => t.group === g.id);
      if (first && first !== moving) {
        S.tabs.splice(S.tabs.indexOf(moving), 1);
        moving.pinned = false;
        moving.group = before ? null : g.id;
        S.tabs.splice(S.tabs.indexOf(first), 0, moving);
      }
    } else {
      const target = elTab.get(overEl);
      if (target && target !== moving) {
        S.tabs.splice(S.tabs.indexOf(moving), 1);
        moving.pinned = target.pinned;
        moving.group = target.pinned ? null : target.group || null;
        S.tabs.splice(S.tabs.indexOf(target) + (before ? 0 : 1), 0, moving);
      }
    }
    if (S.tabs.indexOf(moving) !== oldIndex || moving.group !== oldGroup || moving.pinned !== oldPinned) {
      const container = dragContainer(el);
      const snap = tabRects(container);
      renderTabs();
      flip(snap, dragEl());
      dragEl().classList.add('dragging');
    }
  }
  placeDragged(e);
});
function endDragVisual(animate) {
  document.body.classList.remove('tab-dragging', 'tab-tearing');
  const el = dragEl();
  el.classList.remove('tearing');
  if (animate && (drag.tx || drag.ty)) {
    // sanft an den endgültigen Platz gleiten
    const from = el.style.transform;
    el.style.transform = '';
    el.animate([{ transform: from }, { transform: 'none' }], { duration: 170, easing: DRAG_EASE }).finished
      .catch(() => {}).then(() => el.classList.remove('dragging'));
  } else { el.style.transform = ''; el.classList.remove('dragging'); }
}
addEventListener('pointerup', e => {
  if (!drag) return;
  try { document.documentElement.releasePointerCapture(drag.pid); } catch { /* egal */ }
  if (drag.started) {
    justDragged = Date.now();
    const t = drag.t, tear = drag.tear;
    endDragVisual(!tear);
    if (tear && S.tabs.length > 1) {
      // herausgezogen: in neues Fenster (oder in die Tab-Leiste eines anderen Fensters) und hier schließen
      send('tear-off', { url: t.url || NEWTAB });
      closeTab(t.id);
    } else { cleanupGroups(); renderTabs(); saveSession(); }
  }
  drag = null;
});

// Strg+Umschalt+Bild auf/ab: aktiven Tab nach links/oben bzw. rechts/unten schieben
function moveActiveTab(dir) {
  const t = activeTab();
  if (!t) return;
  const i = S.tabs.indexOf(t), j = i + dir;
  if (j < 0 || j >= S.tabs.length || S.tabs[j].pinned !== t.pinned) return;
  const n = S.tabs[j];
  S.tabs[j] = t; S.tabs[i] = n;
  t.group = t.pinned ? null : (n.group || null);
  cleanupGroups(); renderTabs(); saveSession();
}

// Tabs mit der Tastatur bedienen (Rollen-Fokus wie bei Registerkarten)
function tabKey(e, t, el) {
  if (e.target !== el) return;
  const list = [...document.querySelectorAll('#tablist .tab, #strip-tabs .tab, #pinned .tab')].filter(x => x.offsetParent !== null);
  const i = list.indexOf(el);
  let to = null;
  if (e.key === 'ArrowDown' || e.key === 'ArrowRight') to = list[Math.min(list.length - 1, i + 1)];
  else if (e.key === 'ArrowUp' || e.key === 'ArrowLeft') to = list[Math.max(0, i - 1)];
  else if (e.key === 'Home') to = list[0];
  else if (e.key === 'End') to = list[list.length - 1];
  else if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); activate(t.id); return; }
  else if (e.key === 'Delete') { e.preventDefault(); const n = list[i + 1] || list[i - 1]; closeTabAnimated(t.id); if (n) setTimeout(() => n.isConnected && n.focus(), 0); return; }
  if (to) { e.preventDefault(); list.forEach(x => x.setAttribute('tabindex', x === to ? '0' : '-1')); to.focus(); }
}

function tabEl(t) {
  const g = t.group && groupById(t.group);
  const el = h('div', {
    class: 'tab' + (t.id === S.active ? ' active' : '') + (t.pinned ? ' pinned' : '') + (t.sleeping || t.lazy ? ' sleeping' : '') + (g ? ' grouped' : '') + (S.split && (S.split.a === t.id || S.split.b === t.id) ? ' in-split' : ''),
    style: g ? '--gc:' + groupColor(g.color) : null,
    role: 'tab', 'aria-selected': t.id === S.active ? 'true' : 'false', title: S.settings.tabPreview === false ? t.title + (t.url && !isNewtab(t.url) ? '\n' + t.url : '') : null,
    onpointerenter: () => tabHover(t, el, true), onpointerleave: () => tabHover(t, el, false),
    onclick: () => { if (Date.now() - justDragged < 80) return; activate(t.id); },
    onpointerdown: e => { hideTabTip(); startTabDrag(e, t, el); },
    onmousedown: e => { if (e.button === 1) { e.preventDefault(); closeTabAnimated(t.id); } },
    oncontextmenu: e => { e.preventDefault(); tabMenu(t, e.clientX, e.clientY); },
    // Tastatur: der aktive Tab ist per Tab-Taste erreichbar; Pfeile wechseln den Fokus, Enter/Leertaste öffnet, Entf schließt
    tabindex: t.id === S.active ? '0' : '-1',
    onkeydown: e => tabKey(e, t, el)
  },
  favEl(t),
  h('span', { class: 'title', translate: 'no' }, tabTitle(t)),
  t.audio || t.muted ? h('button', { class: 'snd', type: 'button', tabindex: '-1', title: t.muted ? 'Ton einschalten' : 'Stummschalten', 'aria-label': translate(t.muted ? 'Ton einschalten' : 'Stummschalten'), onclick: e => { e.stopPropagation(); send('mute', { tab: t.id }); } }, icon(t.muted ? 'mute' : 'volume')) : null,
  h('button', { class: 'x', type: 'button', tabindex: '-1', title: 'Tab schließen (Strg+W)', 'aria-label': translate('Tab schließen'), onclick: e => { e.stopPropagation(); closeTabAnimated(t.id); } }, icon('x')));
  elTab.set(el, t);
  return el;
}

// Kopf einer Tab-Gruppe (Farbe, Name, Anzahl) – Klick klappt ein/aus, Rechtsklick öffnet die Gruppen-Einstellungen
const groupEls = new Map();
function groupNode(g) {
  const n = groupTabs(g).length;
  const sig = [g.name, g.color, g.collapsed, n].join('|');
  let e = groupEls.get(g.id);
  if (!e || e.sig !== sig) {
    const el = h('div', {
      class: 'tab-group' + (g.collapsed ? ' collapsed' : ''), style: '--gc:' + groupColor(g.color), 'data-group': g.id,
      title: (g.name || 'Ordner') + ' – Klick: ' + (g.collapsed ? 'aufklappen' : 'einklappen') + ', Rechtsklick: bearbeiten',
      // immer das aktuelle Gruppenobjekt nehmen: das Element bleibt zwischengespeichert, S.groups kann inzwischen neu sein
      onclick: () => { if (Date.now() - justDragged < 80) return; const cg = groupById(g.id); if (cg) toggleGroup(cg); },
      onpointerdown: ev => { const cg = groupById(g.id); if (cg) startGroupDrag(ev, cg, el); },
      oncontextmenu: ev => { ev.preventDefault(); const cg = groupById(g.id); if (cg) groupMenu(cg, el); }
    }, h('span', { class: 'gdot' }), h('span', { class: 'gname' }, g.name || (n + (n === 1 ? ' Tab' : ' Tabs'))), g.name ? h('span', { class: 'gcount' }, n) : null, icon('down', 'gchev'));
    if (e && e.el.parentNode) e.el.replaceWith(el);
    e = { el, sig };
    groupEls.set(g.id, e);
  }
  return e.el;
}
// Reihenfolge für die Anzeige: Gruppenkopf vor dem ersten Tab der Gruppe, eingeklappte Tabs ausblenden
function tabNodes(list) {
  const out = [], seen = new Set();
  for (const t of list) {
    const g = t.group && groupById(t.group);
    if (g && !seen.has(g.id)) { seen.add(g.id); out.push(groupNode(g)); }
    if (g && g.collapsed) continue;
    out.push(tabNode(t));
  }
  return out;
}

// Tabs werden nur dort neu gezeichnet, wo sich wirklich etwas geändert hat (flüssiger bei vielen Tabs und beim Laden)
const tabEls = new Map();
const stripNew = iconBtn('plus', 'Neuer Tab (Strg+T)', () => newTab(null, { active: true }), 'strip-new');
function tabSig(t) {
  const f = t.favicon || S.favicons[hostOf(t.url)] || '';
  const g = t.group && groupById(t.group);
  return [t.id === S.active, t.pinned, !!(t.sleeping || t.lazy), !!(t.loading && !t.lazy), t.title, t.url, f.length, f.slice(-24), t.audio, t.muted, t.crashed, g ? g.color : '', !!(S.split && (S.split.a === t.id || S.split.b === t.id))].join('|');
}
function tabNode(t) {
  const sig = tabSig(t);
  let e = tabEls.get(t.id);
  if (!e || e.sig !== sig) {
    const el = tabEl(t);
    if (!e && tabsShown) el.classList.add('enter');   // neuer Tab: kurz einblenden
    if (e && e.el.parentNode) e.el.replaceWith(el);
    e = { el, sig };
    tabEls.set(t.id, e);
  }
  return e.el;
}
function syncChildren(box, els) {
  for (let i = 0; i < els.length; i++) if (box.children[i] !== els[i]) box.insertBefore(els[i], box.children[i] || null);
  while (box.children.length > els.length) box.lastElementChild.remove();
}

let tabsRaf = 0, lastActiveShown = null, tabsShown = false;
function renderTabs() {
  if (tabsRaf) return;
  tabsRaf = requestAnimationFrame(() => {
    tabsRaf = 0;
    const alive = new Set(S.tabs.map(t => t.id));
    for (const id of [...tabEls.keys()]) if (!alive.has(id)) { tabEls.get(id).el.remove(); tabEls.delete(id); }
    for (const id of [...groupEls.keys()]) if (!groupById(id)) { groupEls.get(id).el.remove(); groupEls.delete(id); }
    if (S.settings.layout === 'horizontal') {
      syncChildren($('#pinned'), []);
      syncChildren($('#tablist'), []);
      syncChildren($('#strip-tabs'), [...S.tabs.filter(t => t.pinned).map(tabNode), ...tabNodes(S.tabs.filter(t => !t.pinned && inWs(t))), stripNew]);
    } else {
      syncChildren($('#strip-tabs'), []);
      syncChildren($('#pinned'), S.tabs.filter(t => t.pinned).map(tabNode));
      syncChildren($('#tablist'), tabNodes(S.tabs.filter(t => !t.pinned && inWs(t))));
      if (lastActiveShown !== S.active) {
        const a = $('#tablist .tab.active');
        if (a) a.scrollIntoView({ block: 'nearest' });
      }
    }
    lastActiveShown = S.active;
    tabsShown = true;
    const t = activeTab();
    const title = window.__lumenGeckoSettings ? translate('Einstellungen') : t ? tabTitle(t) + ' – Lunera' : 'Lunera';
    if (document.title !== title) document.title = title;
    fakeHoverSoon();   // rückt ein Tab unter den Zeiger (z. B. nach dem Schließen): sofort hervorheben
  });
}

// Chromium setzt :hover erst bei der nächsten Mausbewegung neu. Rückt nach dem Schließen ein anderer Tab unter den
// Zeiger, markiert die Klasse „hov“ ihn (und ein Schließen-Kreuz darunter „hov“) sofort genauso wie beim Darüberfahren.
// Die nächste echte Mausbewegung oder das Verlassen des Fensters entfernt sie wieder.
let ptLast = null, fakeHovTimers = [];
function clearFakeHover() { for (const el of document.querySelectorAll('.tab.hov, .tab .x.hov, .tab .snd.hov')) el.classList.remove('hov'); }
document.addEventListener('pointermove', e => {
  const moved = !ptLast || Math.abs(ptLast.x - e.clientX) > 0 || Math.abs(ptLast.y - e.clientY) > 0;
  ptLast = { x: e.clientX, y: e.clientY };
  if (moved) clearFakeHover();
}, { passive: true, capture: true });
document.documentElement.addEventListener('mouseleave', () => { ptLast = null; clearFakeHover(); });
addEventListener('blur', () => clearFakeHover());
function fakeHover() {
  clearFakeHover();
  if (!ptLast || document.body.classList.contains('tab-dragging')) return;
  const el = document.elementFromPoint(ptLast.x, ptLast.y);
  const tab = el && el.closest && el.closest('#tablist .tab, #pinned .tab, #strip-tabs .tab');
  if (!tab) return;
  tab.classList.add('hov');   // auch wenn :hover schon stimmt (gleiches Aussehen) – beim Nutzer kommt es sonst erst mit der Maus
  const btn = el.closest('.x, .snd');
  if (btn && tab.contains(btn)) btn.classList.add('hov');
}
// gleich und noch einmal nach den Animationen (Tab schrumpft weg, Nachbarn rücken nach)
let fakeHovAt = 0;
function fakeHoverSoon() {
  if (!ptLast) return;
  fakeHovAt = Date.now();
  for (const t of fakeHovTimers) clearTimeout(t);
  fakeHovTimers = [0, 180, 320, 650].map(ms => setTimeout(fakeHover, ms));
}
// Tabs oben ändern nach dem Schließen ihre Breite mit Übergang: am Ende jeder Tab-Animation noch einmal prüfen
for (const id of ['tablist', 'strip-tabs', 'pinned']) {
  const box = document.getElementById(id);
  if (box) for (const ev of ['transitionend', 'animationend']) box.addEventListener(ev, () => { if (ptLast && Date.now() - fakeHovAt < 2000) fakeHover(); });
}

// ====================================================================== Werkzeugleiste und Adressleiste

const omni = h('input', { type: 'text', spellcheck: 'false', autocomplete: 'off', placeholder: 'Suchen oder Adresse eingeben', 'aria-label': 'Adressleiste' });
const omniWrap = h('div', { class: 'omni nodrag' });
const secEl = h('span', { class: 'sec' });
const btnBack = iconBtn('back', 'Zurück (Alt+←)', () => { const t = activeTab(); if (t) send('back', { tab: t.id }); });
const btnFwd = iconBtn('forward', 'Vorwärts (Alt+→)', () => { const t = activeTab(); if (t) send('forward', { tab: t.id }); });
const btnReload = iconBtn('reload', 'Neu laden (Strg+R)', e => reload(e.shiftKey || e.ctrlKey));
// Planet = Startseite (wie Alt+Pos1); mit Strg oder mittlerer Maustaste in neuem Tab
const btnHome = iconBtn('planet', 'Startseite (Alt+Pos1)', e => goTo(NEWTAB, e.ctrlKey));
btnHome.addEventListener('auxclick', e => { if (e.button === 1) newTab(null, { active: true }); });
// Reagiert schon beim Drücken der Maustaste (nicht erst beim Loslassen) – spart die Zeit, die die Taste unten ist.
// Tastatur (Enter/Leertaste) löst weiter über click aus.
let sideDownAt = 0;
const btnSide = iconBtn('sidebar', 'Seitenleiste ein/aus (Strg+B)', () => { if (Date.now() - sideDownAt < 1500) return; toggleSidebar(); });
btnSide.addEventListener('pointerdown', e => { if (e.button !== 0) return; sideDownAt = Date.now(); toggleSidebar(); });
// Schon beim Überfahren ein verlustfreies Foto holen (dauert etwas länger, ist bis zum Klick meist fertig)
let sideShot = null;
function maybePrefetchSideShot() {
  // nur einmal je Annäherung (jedes Foto kostet den Browser spürbar Rechenzeit)
  if (sideAnimating || freezeState !== 'off' || S.screen !== 'browser' || (sideShot && Date.now() - sideShot.t < 20000)) return;
  prefetchSideShot();
}
btnSide.addEventListener('pointerenter', maybePrefetchSideShot);
// Schon wenn die Maus in die Ecke oben links kommt (auf dem Weg zum Knopf) – dann ist das Foto beim Klick fertig
document.addEventListener('pointermove', e => { if (e.clientX < 240 && e.clientY < 64 && !sideShot) maybePrefetchSideShot(); }, { passive: true });
// Foto wird gleich nach der Aufnahme dekodiert – beim Klick ist es sofort zeichenbereit
function decodeShot(src) {
  if (!src) return Promise.resolve(null);
  const im = new Image(); im.src = src;
  return im.decode().catch(() => {}).then(() => ({ src, img: im }));
}
function prefetchSideShot() {
  clearTimeout(prefetchSideShot.t);
  const s = sideShot = { t: Date.now(), p: call('freeze', { dim: false }).catch(() => null).then(decodeShot) };
  prefetchSideShot.t = setTimeout(() => { if (sideShot === s) sideShot = null; }, 20000);   // abgelaufenes Foto freigeben
}
const btnShield = h('button', { class: 'o-btn', type: 'button', onclick: e => shieldMenu(e.currentTarget) }, icon('shieldCheck'));
const btnKey = h('button', { class: 'o-btn key', type: 'button', title: 'Mit Lunera Vault ausfüllen (Strg+Umschalt+L)', onclick: e => fillMenu(e.currentTarget) }, icon('key'));
const btnStar = h('button', { class: 'o-btn', type: 'button', title: 'Lesezeichen (Strg+D)', onclick: () => toggleBookmark() }, icon('star'));
const zoomChip = h('button', { class: 'chip', type: 'button', title: 'Zoom zurücksetzen (Strg+0)', onclick: () => zoom(0) });
const btnSettingsTb = iconBtn('settings', 'Einstellungen (Strg+,)', () => openSettings());
const btnMenu = iconBtn('dots', 'Menü (Alt+F)', e => mainMenu(e.currentTarget));
btnMenu.dataset.menu = '';   // öffnet ein Menü (Foto der Seite schon beim Drücken)
const btnAvatar = h('button', { class: 'tb-avatar nodrag', type: 'button', title: 'Profil', onclick: e => profileMenu(e.currentTarget) });

// Chrome Web Store: Erweiterung direkt in Lunera installieren (der „Hinzufügen“-Knopf der Seite funktioniert nur in Chrome)
const storeId = url => { const m = /^https:\/\/(?:chromewebstore\.google\.com\/detail\/(?:[^/?#]+\/)?|chrome\.google\.com\/webstore\/detail\/(?:[^/?#]+\/)?)([a-p]{32})(?:[/?#]|$)/.exec(url || ''); return m ? m[1] : null; };
const btnStore = h('button', { class: 'chip store-add', type: 'button', title: 'Diese Erweiterung in Lunera installieren', onclick: () => installFromStore() }, icon('puzzle'), h('span', null, 'Zu Lunera hinzufügen'));
async function installFromStore() {
  const t = activeTab(), id = t && storeId(t.url);
  if (!id || btnStore.disabled) return;
  btnStore.disabled = true;
  btnStore.classList.add('busy');
  btnStore.lastChild.textContent = translate('Wird installiert …');
  try {
    const r = await callT('ext-store', { ext: id }, 120000);
    if (!r) return;
    await loadExts().catch(() => {});
    if (r.restart) {
      if (await askDialog('„' + r.name + '“ installiert', translate('Die Erweiterung ist installiert und wird nach einem kurzen Neustart von Lunera aktiv. Deine Tabs bleiben offen.'), translate('Jetzt neu starten'), translate('Später'), 'puzzle')) {
        if (await confirmMultiWindow()) { await flushForRelaunch(); send('relaunch'); }
      }
    } else toast('„' + r.name + '“ ist jetzt in Lunera', false, 'puzzle');
  } catch (e) { toast(e.message || String(e), true); }
  finally { btnStore.disabled = false; btnStore.classList.remove('busy'); btnStore.lastChild.textContent = translate('Zu Lunera hinzufügen'); }
}
omniWrap.append(secEl, omni, zoomChip, btnStore, btnShield, btnKey, btnStar);

// Symbolleiste anpassen: jedes Symbol einzeln ein-/ausblenden
const tbExtra = {};
const tbBtn = (k, ic, title, fn) => () => tbExtra[k] || (tbExtra[k] = iconBtn(ic, title, fn));
const TB_ITEMS = [
  { k: 'back', side: 'left', ic: 'back', label: 'Zurück', def: true, el: () => btnBack },
  { k: 'forward', side: 'left', ic: 'forward', label: 'Vorwärts', def: true, el: () => btnFwd },
  { k: 'reload', side: 'left', ic: 'reload', label: 'Neu laden', def: true, el: () => btnReload },
  { k: 'home', side: 'left', ic: 'planet', label: 'Startseite', def: true, el: () => btnHome },
  { k: 'newtab', side: 'left', ic: 'plus', label: 'Neuer Tab', def: false, el: tbBtn('newtab', 'plus', 'Neuer Tab (Strg+T)', () => newTab(null, { active: true })) },
  { k: 'ext', side: 'none', ic: 'puzzle', label: 'Erweiterungen', def: true },
  { k: 'history', side: 'right', ic: 'history', label: 'Verlauf', def: false, el: tbBtn('history', 'history', 'Verlauf (Strg+H)', () => openHistory()) },
  { k: 'bookmarks', side: 'right', ic: 'star', label: 'Lesezeichen', def: false, el: tbBtn('bookmarks', 'star', 'Lesezeichen (Strg+Umschalt+O)', () => openBookmarks()) },
  { k: 'downloads', side: 'right', ic: 'download', label: 'Downloads', def: true, el: () => btnDl },
  { k: 'clear', side: 'right', ic: 'trash', label: 'Browserdaten löschen', def: false, el: tbBtn('clear', 'trash', 'Browserdaten löschen (Strg+Umschalt+Entf)', () => openClearData()) },
  { k: 'incognito', side: 'right', ic: 'incognito', label: 'Neues privates Fenster', def: false, el: tbBtn('incognito', 'incognito', 'Neues privates Fenster (Strg+Umschalt+N)', () => send('new-window', { private: true })) },
  { k: 'print', side: 'right', ic: 'print', label: 'Drucken', def: false, el: tbBtn('print', 'print', 'Drucken (Strg+P)', () => { const t = activeTab(); if (t) send('print', { tab: t.id }); }) },
  { k: 'copylink', side: 'right', ic: 'copy', label: 'Link kopieren', def: false, el: tbBtn('copylink', 'copy', 'Link kopieren', () => { const t = activeTab(); if (t && !isNewtab(t.url)) { navigator.clipboard.writeText(t.url).then(() => toast('Link kopiert', false, 'check')).catch(() => {}); } }) },
  { k: 'profile', side: 'none', ic: 'user', label: 'Profil (Tabs oben)', def: true },
  { k: 'settings', side: 'none', ic: 'settings', label: 'Einstellungen', def: true }
];
// Minimalistische Oberfläche (Standard: an): weniger Symbole und Rahmen, alles bleibt über ⋮,
// Rechtsklick und Strg+Umschalt+P erreichbar. Startseite und Einstellungs-Zahnrad stehen dann nicht in der Leiste.
const isMinimal = () => S.settings.minimal !== false;
const TB_MIN_OFF = { home: true, settings: true };
function tbShown(k) {
  const v = (S.settings.toolbar || {})[k];
  if (v === true || v === false) return v;
  if (isMinimal() && TB_MIN_OFF[k]) return false;
  const it = TB_ITEMS.find(x => x.k === k);
  return it ? it.def : true;
}
function openToolbarSettings() {
  const set = (k, v) => { S.settings.toolbar = { ...(S.settings.toolbar || {}), [k]: v }; saveUser('settings', 150); renderStatic(); };
  const list = h('div', { class: 'tb-custom' }, TB_ITEMS.map(x => h('label', { class: 'srow tb-crow', style: 'cursor:pointer' },
    h('span', { class: 'tb-cic' }, icon(x.ic)), h('div', { class: 'txt' }, h('b', null, x.label)), switchEl(tbShown(x.k), v => set(x.k, v)))));
  openPanel(h('div', { class: 'panel glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('settings'), h('h2', null, 'Symbolleiste'), iconBtn('x', 'Schließen (Esc)', () => openSettings())),
    h('div', { class: 'panel-body' },
      h('p', { class: 'hint', style: 'margin:0 0 6px' }, 'Wähle, welche Symbole oben in der Leiste stehen. Das Menü (⋮) bleibt immer sichtbar.'),
      list,
      h('div', { class: 'row', style: 'justify-content:center;margin-top:12px' },
        h('button', { class: 'btn', type: 'button', onclick: () => { S.settings.toolbar = {}; saveUser('settings', 150); renderStatic(); openToolbarSettings(); } }, icon('reload'), 'Auf Standard zurücksetzen')))));
}

function renderStatic() {
  const vertical = S.settings.layout !== 'horizontal';
  const tb = $('#toolbar');
  // Einklapp-Knopf: bei offener Seitenleiste oben links neben dem Lunera-Logo, eingeklappt an derselben Stelle in der Leiste
  const sideOpen = vertical && sideMode() === 'full';
  // Der Knopf bleibt beim Umschalten an derselben Stelle: oben in der Tab-Leiste (ausgeklappt neben dem Logo,
  // eingeklappt als oberstes Symbol der schmalen Leiste).
  // nur einsetzen, wenn er nicht schon dort ist – erneutes Einsetzen löscht den Hover-Zustand (Flackern)
  const head = $('.side-head');
  if (vertical && head.firstChild !== btnSide) head.prepend(btnSide);
  // Ausgeklappt sitzen Zurück, Vor, Neu laden und Startseite oben in der Tab-Leiste; in der schmalen Leiste ist
  // dafür kein Platz – dann stehen sie wie gewohnt links in der oberen Leiste.
  let nav = $('#side-nav');
  if (!nav) { nav = h('div', { id: 'side-nav', class: 'side-nav' }); $('.side-head').after(nav); }
  // Zurück, Vor, Neu laden und Startseite stehen immer oben in der Leiste – so bleiben die Tab-Symbole beim
  // Ein-/Ausklappen exakt an ihrem Platz (keine zusätzliche Reihe, die auftaucht oder verschwindet)
  fill(nav);
  // Drei gleich breite Bereiche: links | Adressleiste genau mittig | rechts.
  // Welche Symbole erscheinen, legt man unter Einstellungen → Symbolleiste fest.
  const on = k => tbShown(k);
  // Layout „alles senkrecht“: die Adressleiste sitzt oben in der Seitenleiste (nur bei ausgeklappter Leiste)
  const omniSide = vertical && S.settings.addrPos === 'side' && sideOpen;
  // die schwebende Adressleiste gibt es nicht mehr: alte Einstellung fällt auf oben zurück
  if (S.settings.addrPos === 'float') S.settings.addrPos = 'top';
  const addrFloat = false;
  // Fensterknöpfe gehören in die oberste Leiste
  const addrBottom = S.settings.addrPos === 'bottom', tabsBottom = !vertical && S.settings.tabsPos === 'bottom';
  const winAt = !vertical && !tabsBottom ? 'tabstrip' : !addrBottom && !omniSide && !addrFloat ? 'toolbar' : 'winbar';
  let sideOmni = $('#side-omni');
  if (!sideOmni) { sideOmni = h('div', { id: 'side-omni', class: 'side-omni nodrag' }); nav.after(sideOmni); }
  document.body.classList.toggle('addr-side', omniSide);
  document.body.classList.toggle('addr-float', addrFloat);
  const leftEls = () => TB_ITEMS.filter(x => x.side === 'left' && on(x.k)).map(x => x.el());
  const rightEls = () => [
    on('ext') ? [extBar, btnExt] : null,
    TB_ITEMS.filter(x => x.side === 'right' && on(x.k)).map(x => x.el()),
    !vertical && on('profile') ? btnAvatar : null,
    on('settings') ? btnSettingsTb : null,
    btnMenu];   // Hauptmenü bleibt immer (sonst kommt man nicht mehr an die Einstellungen)
  // Adressleiste in der Seitenleiste: ALLE Knöpfe der oberen Leiste wandern mit (die obere Leiste entfällt)
  // … die rechten Knöpfe (Erweiterungen, Downloads, Menü …) stehen oben in der Zeile mit dem Einklapp-Knopf,
  // Zurück/Vor/Neu laden darunter. Was oben nicht passt, rutscht in die Zeile darunter (fitHeadTools).
  let tools = $('#side-tools');
  if (!tools) { tools = h('div', { id: 'side-tools', class: 'side-tools nodrag' }); head.append(tools); headToolsRO.observe(head); }
  sideRight = omniSide ? rightEls().flat(Infinity).filter(Boolean) : [];
  sideLeft = omniSide ? leftEls() : [];
  fill(nav, omniSide ? sideLeft : null);
  fill(tools, sideRight);
  if (omniSide) requestAnimationFrame(fitHeadTools);
  fill(sideOmni, omniSide ? omniWrap : null);
  if (omniSide) fill(tb);
  else if (addrFloat) {
    fill(tb);
    renderFloat({
      left: TB_ITEMS.filter(x => x.side === 'left' && on(x.k)).map(x => [x.k, x.el()]),
      right: [...(on('ext') && extBar.childElementCount ? [['ext', extBar]] : []), ...(on('ext') ? [['extbtn', btnExt]] : []),
        ...TB_ITEMS.filter(x => x.side === 'right' && on(x.k)).map(x => [x.k, x.el()]),
        ...(!vertical && on('profile') ? [['profile', btnAvatar]] : []), ...(on('settings') ? [['settings', btnSettingsTb]] : []), ['menu', btnMenu]],
      winW: winAt === 'winbar' ? 150 : 0   // rechts Platz für die Fensterknöpfe lassen
    });
  }
  else fill(tb,
    h('div', { class: 'tb-side tb-left' }, leftEls()),
    omniWrap,
    h('div', { class: 'tb-side tb-right' }, rightEls(), winAt === 'toolbar' ? winControls() : null));
  if (!addrFloat) renderFloat(null);
  if (!vertical) {
    fill($('#tabstrip .strip-rest'), winAt === 'tabstrip' ? winControls() : null);
    if (!$('#tabstrip .strip-logo')) $('#tabstrip').prepend(h('div', { class: 'strip-logo', html: logoSvg(22) }));
  }
  // Tabs und Adressleiste beide unten: oben bleibt eine schmale Leiste zum Ziehen mit den Fensterknöpfen
  let winbar = $('#winbar');
  if (winAt === 'winbar' && !winbar) { winbar = h('div', { id: 'winbar', class: 'drag' }); $('#main').prepend(winbar); }
  if (winbar) fill(winbar, winAt === 'winbar' ? winControls() : null);
  document.body.classList.toggle('has-winbar', winAt === 'winbar');
  // Schwebend: die Fensterknöpfe liegen oben rechts über der Seite (Aussparung in der Seite)
  if (winbar) setHole('banner:float:win', addrFloat && winAt === 'winbar' ? winbar : null);
  const logo = $('#side-logo');
  if (!logo.firstChild) logo.innerHTML = logoSvg(24);
  const ntb = $('#newtab-btn');
  if (!ntb.querySelector('.lbl')) ntb.replaceChildren(icon('plus'), h('span', { class: 'lbl' }, 'Neuer Tab'), h('kbd', null, translate('Strg+T')));
  renderSideFoot();
  renderBookmarkBar();
  renderTabs();
  renderToolbarState();
}
$('#newtab-btn').onclick = () => newTab(null, { active: true });

// Kopfzeile der Seitenleiste (Adressleiste in der Seitenleiste): so viele rechte Knöpfe wie neben Einklapp-Knopf und
// Schriftzug passen; der Rest steht in der Zeile darunter (nach Zurück/Vor/Neu laden). Das Menü bleibt immer oben.
let sideRight = [], sideLeft = [];
const headToolsRO = new ResizeObserver(() => { if (sideRight.length) fitHeadTools(); });
function fitHeadTools() {
  const tools = $('#side-tools'), nav = $('#side-nav'), head = $('.side-head');
  if (!tools || !nav || !head || !sideRight.length || !document.body.classList.contains('addr-side')) return;
  fill(tools, sideRight);
  fill(nav, sideLeft);
  const brand = head.querySelector('.side-brand');
  const free = () => {
    const tl = tools.getBoundingClientRect().left;
    const br = brand && brand.offsetParent ? Math.max(...[...brand.children].filter(c => c.offsetParent && getComputedStyle(c).visibility !== 'hidden').map(c => c.getBoundingClientRect().right), brand.getBoundingClientRect().left) : btnSide.getBoundingClientRect().right;
    return tl - br - 6;
  };
  const moved = [];
  while (free() < 0) {
    const cand = [...tools.children].filter(el => el !== btnMenu);
    if (!cand.length) break;
    moved.unshift(cand[cand.length - 1]);
    nav.append(...moved);
  }
  nav.classList.toggle('has-overflow', moved.length > 0);
}

// ---------------------------------------------------------------- Schwebende Adressleiste (Einstellung Adressleiste → Schwebend)
// Adressleiste und jeder Knopf schweben einzeln über der Seite. Die Seite wird dort ausgespart (Aussparung wie bei
// Hinweisleisten, Schlüssel „banner:“, damit ein Klick in die Seite sie nicht entfernt). Strg+Umschalt+Linksklick und
// Ziehen verschiebt ein Element; die Positionen stehen (relativ zum Fenster) in S.settings.floatPos.
const floatEls = new Map();
let floatDragAt = 0;
const floatPos = (k, def) => { const p = (S.settings.floatPos || {})[k]; return p && isFinite(p.x) && isFinite(p.y) ? p : def; };
function placeFloat(w, p) {
  const r = w.getBoundingClientRect(), ww = r.width || 40, hh = r.height || 40;
  w.style.left = Math.round(Math.max(4, Math.min(innerWidth - ww - 4, p.x * innerWidth))) + 'px';
  w.style.top = Math.round(Math.max(4, Math.min(innerHeight - hh - 4, p.y * innerHeight))) + 'px';
}
function renderFloat(spec) {
  const keep = new Set();
  if (spec) {
    const c = $('#content').getBoundingClientRect();
    const y = (c.top + 10) / innerHeight;
    const add = (k, child, cls, def) => {
      let w = floatEls.get(k);
      if (!w) {
        w = h('div', { class: 'float-item nodrag ' + cls, 'data-k': k });
        w.addEventListener('pointerdown', e => floatDrag(e, k, w), true);
        w.addEventListener('click', e => { if (Date.now() - floatDragAt < 250) { e.preventDefault(); e.stopPropagation(); } }, true);
        floatEls.set(k, w);
        document.body.append(w);
      }
      if (w.firstChild !== child || w.childNodes.length !== 1) w.replaceChildren(child);
      w._def = def;
      keep.add(k);
      placeFloat(w, floatPos(k, def));
    };
    const GAP = 6;
    // Linke Knöpfe: eine Reihe ab dem linken Rand der Seite
    spec.left.forEach(([k, el], i) => add(k, el, 'float-btn', { x: (c.left + 12 + i * (40 + GAP)) / innerWidth, y }));
    const leftEnd = c.left + 12 + spec.left.length * (40 + GAP);
    // Rechte Knöpfe: eine lückenlose Reihe von rechts (echte Breiten, z. B. die Erweiterungsleiste ist breiter)
    for (const [k, el] of spec.right) add(k, el, 'float-btn' + (k === 'ext' ? ' float-ext' : ''), { x: 0, y });
    let xr = c.right - 12 - (spec.winW || 0);
    for (const [k] of [...spec.right].reverse()) {
      const w = floatEls.get(k), bw = Math.round(w.getBoundingClientRect().width) || 40;
      xr -= bw; w._def = { x: xr / innerWidth, y }; placeFloat(w, floatPos(k, w._def)); xr -= GAP;
    }
    const rightStart = xr;
    // Adressleiste: mittig im Seitenbereich; nur schmaler, wenn sie sonst an die Knöpfe stößt
    const mid = c.left + c.width / 2;
    const ow = Math.max(220, Math.min(560, 2 * Math.min(mid - leftEnd, rightStart - mid) - 24));
    // Breite oder Lage der Adressleiste ändert sich: angedockte Knöpfe wandern mit (Kette bezogen auf die alte Lage)
    const prevOm = floatEls.get('omni');
    const before = prevOm && prevOm.isConnected && prevOm.getBoundingClientRect().width ? prevOm.getBoundingClientRect() : null;
    const chainsBefore = before ? floatDocked(before) : null;
    add('omni', omniWrap, 'float-omni', { x: (mid - ow / 2) / innerWidth, y });
    floatEls.get('omni').style.width = ow + 'px';
    placeFloat(floatEls.get('omni'), floatPos('omni', floatEls.get('omni')._def));
    if (before && chainsBefore) {
      const now = floatEls.get('omni').getBoundingClientRect();
      for (const k of chainsBefore.right) shiftFloat(k, now.right - before.right, now.top - before.top);
      for (const k of chainsBefore.left) shiftFloat(k, now.left - before.left, now.top - before.top);
    }
    floatOrder = { left: spec.left.map(([k]) => k), right: spec.right.map(([k]) => k) };
    // Schnellwahl „Oben mittig“ / „Unten mittig“: Reihe bleibt mittig (auch nach Größenänderung oder neuen Knöpfen)
    const fr = S.settings.floatRow;
    if (fr && fr.row) floatArrange(fr.row, fr.align || 'center');
    else if (S.settings.floatPreset === 'top' || S.settings.floatPreset === 'bottom') floatArrange(S.settings.floatPreset, 'center');
    else floatResolve();   // frei angeordnet: nichts überdeckt die Adressleiste
  }
  for (const [k, w] of [...floatEls]) if (!keep.has(k)) { setHole('banner:float:' + k, null); w.remove(); floatEls.delete(k); }
  floatSoon();
}

// Durchsichtige Kreise: der Host zeigt jedes Element als eigenes Fenster mit Alpha pro Pixel über der Seite
// (send 'float-overlay'). Die Elemente oben bleiben unsichtbar als Platzhalter stehen (Lage, Klickziel der Knöpfe).
// Nur zum Tippen erscheint die echte Adressleiste kurz an derselben Stelle (mit Aussparung in der Seite).
let floatRaf = 0, floatEditing = false, floatSent = '', floatJob = 0;
const floatImgCache = new Map();
function floatSoon() { cancelAnimationFrame(floatRaf); floatRaf = requestAnimationFrame(() => { floatRaf = 0; sendFloats(); }); }
function cssRgb(v, a) {
  const probe = h('i', { style: 'position:absolute;visibility:hidden;color:' + v });
  document.body.append(probe);
  const m = getComputedStyle(probe).color.match(/[\d.]+/g) || [20, 24, 40];
  probe.remove();
  return 'rgba(' + m[0] + ',' + m[1] + ',' + m[2] + ',' + (a == null ? (m[3] != null ? m[3] : 1) : a) + ')';
}
function svgImage(svg, color, size) {
  const c = svg.cloneNode(true);
  c.setAttribute('xmlns', 'http://www.w3.org/2000/svg'); c.setAttribute('width', size); c.setAttribute('height', size);
  c.style.color = color;
  // Strich-Stil kommt sonst aus browser.css (.i): als Attribute übernehmen, sonst würden die Symbole schwarz gefüllt
  const cs = svg.isConnected ? getComputedStyle(svg) : null;
  c.setAttribute('fill', cs && cs.fill && cs.fill !== 'rgb(0, 0, 0)' ? cs.fill : 'none');
  c.setAttribute('stroke', color);
  c.setAttribute('stroke-width', cs ? (parseFloat(cs.strokeWidth) || 1.75) : 1.75);
  c.setAttribute('stroke-linecap', cs ? cs.strokeLinecap : 'round');
  c.setAttribute('stroke-linejoin', cs ? cs.strokeLinejoin : 'round');
  const src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(c.outerHTML.replace(/currentColor/g, color));
  return new Promise(res => { const im = new Image(); im.onload = () => res(im); im.onerror = () => res(null); im.src = src; });
}
// Ein Element als PNG mit Alpha zeichnen (in Geräteauflösung): Knopf = Kreis mit Symbol, Adressleiste = Pille mit Adresse
async function floatImage(k, w, hover) {
  const r = w.getBoundingClientRect(), dpr = devicePixelRatio || 1;
  const W = Math.round(r.width), H = Math.round(r.height);
  const fill = cssRgb('var(--bg-2)', hover ? 0.78 : 0.55), edge = 'rgba(255,255,255,' + (hover ? 0.32 : 0.2) + ')';
  const btn = w.querySelector('button, .icon-btn');
  const disabled = !!(btn && btn.disabled);
  const ink = cssRgb('var(--text)', disabled ? 0.35 : 0.92);
  const isOmni = k === 'omni';
  const t = activeTab();
  const label = isOmni ? (t && !isNewtab(t.url) ? displayUrl(t.url) : translate('Suchen oder Adresse eingeben')) : '';
  const key = [k, W, H, dpr, fill, edge, ink, label, hover ? 1 : 0, btn ? btn.innerHTML.length : 0].join('|');
  if (floatImgCache.has(key)) return floatImgCache.get(key);
  const cv = document.createElement('canvas'); cv.width = Math.round(W * dpr); cv.height = Math.round(H * dpr);
  const g = cv.getContext('2d'); g.scale(dpr, dpr);
  const rad = H / 2;
  g.beginPath(); g.roundRect(0.5, 0.5, W - 1, H - 1, rad - 0.5); g.fillStyle = fill; g.fill(); g.lineWidth = 1; g.strokeStyle = edge; g.stroke();
  if (isOmni) {
    const ic = await svgImage(icon(t && !isNewtab(t.url) ? 'globe' : 'search'), ink, 16);
    if (ic) g.drawImage(ic, 16, H / 2 - 8, 16, 16);
    g.font = '500 13.5px ' + (getComputedStyle(document.body).fontFamily || 'sans-serif');
    g.fillStyle = cssRgb('var(--text)', t && !isNewtab(t.url) ? 0.92 : 0.55); g.textBaseline = 'middle';
    let s = label; while (s.length > 4 && g.measureText(s).width > W - 64) s = s.slice(0, -2);
    if (s !== label) s = s.slice(0, -1) + '…';
    g.textAlign = 'center'; g.fillText(s, W / 2 + 8, H / 2 + 0.5);
  } else if (k === 'profile') {
    // Konto: Profilbild (falls vorhanden) rund, sonst das Konto-Symbol (Männchen) im selben Strichstil – nie der Bearbeiten-Stift
    const pic = w.querySelector('img');
    let drawn = false;
    if (pic && pic.complete && pic.naturalWidth) {
      try { g.save(); g.beginPath(); g.arc(W / 2, H / 2, Math.min(W, H) / 2 - 7, 0, Math.PI * 2); g.clip(); g.drawImage(pic, 7, 7, W - 14, H - 14); g.restore(); drawn = true; } catch { g.restore(); }
    }
    if (!drawn) { const ic = await svgImage(icon('user'), ink, 18); if (ic) g.drawImage(ic, W / 2 - 9, H / 2 - 9, 18, 18); }
  } else {
    const svg = w.querySelector('svg');
    if (svg) { const ic = await svgImage(svg, ink, 18); if (ic) g.drawImage(ic, W / 2 - 9, H / 2 - 9, 18, 18); }
    else if (k === 'ext') { const im = w.querySelector('img'); if (im && im.complete) try { g.drawImage(im, W / 2 - 9, H / 2 - 9, 18, 18); } catch { /* egal */ } }
  }
  const url = cv.toDataURL('image/png');
  if (floatImgCache.size > 80) floatImgCache.clear();
  floatImgCache.set(key, url);
  return url;
}
// Menüs, Vorschläge oder Dialoge offen: die Kreise verdecken sie sonst (die Host-Fenster liegen immer oben)
// Nur die Kreise ausblenden, die ein offenes Menü, Vorschläge oder ein Dialog wirklich überdecken
function floatCovers() {
  if (S.screen !== 'browser' || document.body.classList.contains('fs')) return null;   // null = alles aus
  const out = [];
  const sug = $('#suggest');
  if (sug && !sug.hidden) out.push(sug.getBoundingClientRect());
  const layer = $('#layer');
  if (layer && !layer.hidden) for (const el of layer.children) {
    if (el.classList.contains('layer-dim')) continue;   // unsichtbare Klickfläche hinter einem Menü
    if (el.classList.contains('panel') || el.querySelector('.panel')) return null;   // Dialog: alles aus
    out.push(el.getBoundingClientRect());
  }
  return out;
}
async function sendFloats() {
  const job = ++floatJob;
  const items = [];
  const covers = floatCovers();
  if (document.body.classList.contains('addr-float') && covers) {
    for (const [k, w] of floatEls) {
      if (k === 'omni' && floatEditing) continue;
      const r = w.getBoundingClientRect();
      if (!r.width || !r.height) continue;
      // nur wirklich überdeckte Kreise ausblenden (kein Spielraum: Menüs öffnen oft direkt über oder neben der Reihe)
      if (covers.some(c => c.width && c.height && Math.min(r.right, c.right) - Math.max(r.left, c.left) > 2 && Math.min(r.bottom, c.bottom) - Math.max(r.top, c.top) > 2)) continue;
      const [img, hover] = await Promise.all([floatImage(k, w, false), floatImage(k, w, true)]);
      // Tooltip zeigt der Host selbst (Titel des Knopfs, z. B. „Zurück (Alt+←)“)
      const tb = w.querySelector('button');
      const tip = k === 'omni' ? '' : translate((tb && (tb.title || tb.getAttribute('aria-label'))) || '');
      items.push({ k, x: Math.round(r.left), y: Math.round(r.top), w: Math.round(r.width), h: Math.round(r.height), img, hover, ...(tip ? { tip } : {}) });
    }
  }
  // Beim Ziehen der Adressleiste: dezente Zielmarken an den Stellen, an denen sie einrastet
  if (floatDragK === 'omni' && S.settings.floatSnap !== false && covers) {
    const M = floatRowMetrics();
    const img = floatMarkImage(Math.round(M.ow), 44);
    const shown = [];
    for (const row of ['top', 'bottom']) for (const align of ['center', 'left', 'right']) {
      const x = floatRowX(row, align, M) + M.lw, y = row === 'top' ? M.c.top + 10 : M.c.bottom - 54;
      // bei schmalem Fenster liegen Ecke und Mitte fast übereinander: nur deutlich verschiedene Marken zeigen
      if (shown.some(s => s.y === y && Math.abs(s.x - x) < M.ow * 0.6)) continue;
      shown.push({ x, y });
      items.push({ k: 'mark-' + row + '-' + align, x: Math.round(x), y: Math.round(y), w: Math.round(M.ow), h: 44, img });
    }
  }
  if (job !== floatJob) return;
  const sig = JSON.stringify(items.map(i => [i.k, i.x, i.y, i.w, i.h, i.img.length, i.img.slice(-40), i.tip || '']));
  if (sig === floatSent) return;
  floatSent = sig;
  send('float-overlay', { items });
}
let floatDragK = null;
// Zielmarke: gestrichelter, fast durchsichtiger Umriss in Pillenform
function floatMarkImage(W, H) {
  const key = 'mark|' + W + '|' + H + '|' + (devicePixelRatio || 1);
  if (floatImgCache.has(key)) return floatImgCache.get(key);
  const dpr = devicePixelRatio || 1, cv = document.createElement('canvas');
  cv.width = Math.round(W * dpr); cv.height = Math.round(H * dpr);
  const g = cv.getContext('2d'); g.scale(dpr, dpr);
  g.beginPath(); g.roundRect(1, 1, W - 2, H - 2, H / 2 - 1);
  g.fillStyle = 'rgba(255,255,255,0.07)'; g.fill();
  g.setLineDash([6, 5]); g.lineWidth = 1.5; g.strokeStyle = 'rgba(255,255,255,0.6)'; g.stroke();
  const url = cv.toDataURL('image/png');
  floatImgCache.set(key, url);
  return url;
}
// Klick auf ein schwebendes Fenster (vom Host): Aktion des Platzhalters auslösen
function onFloatClick(m) {
  const w = floatEls.get(m.k);
  if (!w) return;
  if (m.k === 'omni') { floatEdit(true); return; }
  const btn = w.querySelector('button') || w.firstElementChild;
  if (!btn || btn.disabled) return;
  const r = btn.getBoundingClientRect();
  if (m.button === 2) btn.dispatchEvent(new MouseEvent('contextmenu', { bubbles: true, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2 }));
  else btn.click();
}
// Adressleiste bearbeiten: das echte Feld erscheint an derselben Stelle (Aussparung), nach dem Verlassen wieder als Bild
function floatEdit(on) {
  const w = floatEls.get('omni');
  if (!w) return;
  floatEditing = on;
  w.classList.toggle('editing', on);
  setHole('banner:float:omni', on ? w : null);
  // ein Klick genügt: erst die Tastatur in die Lunera-Oberfläche holen (sonst bräuchte es einen zweiten Klick), dann fokussieren
  if (on) { send('focus-ui'); for (const ms of [0, 40, 120]) setTimeout(() => { if (floatEditing && document.activeElement !== omni) { omni.focus(); omni.select(); } }, ms); }
  floatSoon();
}
omni.addEventListener('blur', () => { if (floatEditing) setTimeout(() => { if (floatEditing && document.activeElement !== omni) floatEdit(false); }, 300); });
function onFloatMoved(m) {
  const w = floatEls.get(m.k);
  if (!w) return;
  let x = m.x, y = m.y;
  if (S.settings.floatSnap !== false) {
    if (m.k === 'omni') { const a = snapOmni(w, x, y); if (a) { floatArrange(a.row, a.align); return; } }
    else { const p = snapIcon(m.k, w, x, y); if (p) { x = p.x; y = p.y; } }
  }
  // Adressleiste frei verschoben: die an ihr angedockten Knöpfe wandern als Gruppe mit (gleicher Abstand)
  const old = w.getBoundingClientRect();
  const chains = m.k === 'omni' ? floatDocked(old) : null;
  setFloatXY(m.k, x, y);
  if (chains) {
    const group = ['omni', ...chains.left, ...chains.right];
    for (const k of [...chains.left, ...chains.right]) shiftFloat(k, x - old.left, y - old.top);
    // die ganze Gruppe bleibt im Seitenbereich (nicht über die Seitenleiste oder den Fensterrand hinaus)
    const c = $('#content').getBoundingClientRect(), bx = group.map(floatBox).filter(Boolean);
    const gl = Math.min(...bx.map(b => b.left)), gr = Math.max(...bx.map(b => b.right));
    const dx = gl < c.left + 4 ? c.left + 4 - gl : gr > c.right - 4 ? c.right - 4 - gr : 0;
    if (dx) for (const k of group) shiftFloat(k, dx, 0);
  }
  S.settings.floatPreset = 'free';
  S.settings.floatRow = null;   // frei angeordnet
  floatResolve(m.k === 'omni' ? null : m.k);
  saveUser('settings', 300);
  floatSoon();
}
// ---------- Andocken: Knöpfe direkt neben der Adressleiste (Kette mit kleinem Abstand) gehören zu ihr
const floatBox = k => { const e = floatEls.get(k); return e ? e.getBoundingClientRect() : null; };
const floatOverlap = (a, b) => Math.min(a.right, b.right) - Math.max(a.left, b.left) > 1 && Math.min(a.bottom, b.bottom) - Math.max(a.top, b.top) > 1;
function setFloatXY(k, x, y) {
  const e = floatEls.get(k); if (!e) return;
  e.style.left = Math.round(x) + 'px'; e.style.top = Math.round(y) + 'px';
  S.settings.floatPos = { ...(S.settings.floatPos || {}), [k]: { x: +(x / innerWidth).toFixed(4), y: +(y / innerHeight).toFixed(4) } };
}
function shiftFloat(k, dx, dy) { const r = floatBox(k); if (r) setFloatXY(k, r.left + dx, r.top + dy); }
// Ketten links und rechts der Adressleiste (bezogen auf ihre bisherige Lage)
function floatDocked(om) {
  const icons = [...floatEls].filter(([k]) => k !== 'omni').map(([k, e]) => [k, e.getBoundingClientRect()]);
  const inBand = r => { const cy = r.top + r.height / 2; return cy > om.top - 6 && cy < om.bottom + 6; };
  const chain = right => {
    const out = []; let edge = right ? om.right : om.left, more = true;
    while (more) {
      more = false;
      for (const [k, r] of icons) {
        if (out.includes(k) || !inBand(r)) continue;
        const gap = right ? r.left - edge : edge - r.right;
        if (gap >= -2 && gap <= 14) { out.push(k); edge = right ? r.right : r.left; more = true; }
      }
    }
    return out;
  };
  return { left: chain(false), right: chain(true) };
}
// Kein Knopf überdeckt die Adressleiste oder einen anderen Knopf: wer überlappt, weicht an den nächsten freien Platz aus
function floatResolve(prefer) {
  if (!floatEls.get('omni')) return;
  const c = $('#content').getBoundingClientRect();
  const keys = ['omni', ...[...floatEls.keys()].filter(k => k !== 'omni' && k !== prefer), ...(prefer ? [prefer] : [])];
  const placed = [];
  for (const k of keys) {
    const e = floatEls.get(k);
    let r = e.getBoundingClientRect();
    if (k !== 'omni' && placed.some(p => floatOverlap(r, p))) {
      const bw = r.width, bh = r.height, cands = [];
      for (const p of placed) { const yy = p.top + (p.height - bh) / 2; cands.push([p.right + FLOAT_GAP, yy], [p.left - FLOAT_GAP - bw, yy]); }
      cands.push([r.left, c.top + 12], [r.left, c.bottom - 12 - bh]);
      const ok = (x, y) => x >= c.left + 4 && x + bw <= c.right - 4 && y >= c.top && y + bh <= c.bottom && !placed.some(p => floatOverlap({ left: x, right: x + bw, top: y, bottom: y + bh }, p));
      let best = null, bd = Infinity;
      // lieber in derselben Reihe neben der Gruppe als ganz woanders (senkrechter Abstand zählt dreifach)
      for (const [x, y] of cands) { const d = Math.hypot(x - r.left, (y - r.top) * 3); if (d < bd && ok(x, y)) { bd = d; best = [x, y]; } }
      if (best) { setFloatXY(k, best[0], best[1]); r = e.getBoundingClientRect(); }
    }
    placed.push(r);
  }
}
// ---------- Einrasten und Schnellwahl der schwebenden Leiste
// Reihe aus linken Knöpfen, Adressleiste und rechten Knöpfen (6 px Abstand) oben oder unten, mittig oder an einer Ecke
let floatOrder = { left: [], right: [] };
const FLOAT_GAP = 6;
const floatW = el => Math.round(el.getBoundingClientRect().width) || 40;
function floatRowMetrics() {
  const c = $('#content').getBoundingClientRect(), om = floatEls.get('omni');
  const L = floatOrder.left.map(k => [k, floatEls.get(k)]).filter(x => x[1]), R = floatOrder.right.map(k => [k, floatEls.get(k)]).filter(x => x[1]);
  const lw = L.reduce((s, [, e]) => s + floatW(e) + FLOAT_GAP, 0), rw = R.reduce((s, [, e]) => s + FLOAT_GAP + floatW(e), 0);
  const winW = document.body.classList.contains('has-winbar') ? 150 : 0;
  // Breite der Adressleiste passt sich dem Platz an, damit die Reihe nie in die Fensterknöpfe oder über den Rand ragt
  const ow = Math.max(220, Math.min(560, c.width - 24 - lw - rw - winW));
  if (om && Math.abs(floatW(om) - ow) > 1) om.style.width = ow + 'px';
  return { c, om, ow, L, R, lw, rw, winW };
}
function floatRowX(row, align, M) {
  const total = M.lw + M.ow + M.rw, maxR = M.c.right - 12 - (row === 'top' ? M.winW : 0);
  let x0 = align === 'left' ? M.c.left + 12 : align === 'right' ? maxR - total : M.c.left + M.c.width / 2 - M.ow / 2 - M.lw;   // mittig: die Adressleiste selbst in der Mitte
  return Math.max(M.c.left + 12, Math.min(x0, maxR - total));
}
function floatArrange(row, align) {
  const M = floatRowMetrics();
  if (!M.om) return;
  const y = row === 'top' ? M.c.top + 10 : M.c.bottom - 10 - 44;
  const pos = {};
  let x = floatRowX(row, align, M);
  for (const [k, e] of M.L) { pos[k] = [x, y + 2]; x += floatW(e) + FLOAT_GAP; }
  pos.omni = [x, y]; x += M.ow;
  for (const [k, e] of M.R) { x += FLOAT_GAP; pos[k] = [x, y + 2]; x += floatW(e); }
  const fp = {};
  for (const [k, [px, py]] of Object.entries(pos)) {
    fp[k] = { x: +(px / innerWidth).toFixed(4), y: +(py / innerHeight).toFixed(4) };
    const el = floatEls.get(k); if (el) { el.style.left = Math.round(px) + 'px'; el.style.top = Math.round(py) + 'px'; }
  }
  S.settings.floatPos = fp;
  S.settings.floatPreset = align === 'center' ? row : 'free';
  S.settings.floatRow = { row, align };   // eingerastete Reihe: bei Größenänderung neu anordnen (nichts überlappt)
  saveUser('settings', 300);
  floatSoon();
}
// Adressleiste losgelassen: nah an oben/unten mittig oder einer Ecke → dort einrasten (mit den Knöpfen als Reihe)
function snapOmni(w, x, y) {
  const M = floatRowMetrics();
  const cx = x + M.ow / 2, cy = y + 22;
  let best = null, bd = 110;
  for (const row of ['top', 'bottom']) for (const align of ['center', 'left', 'right']) {
    const ax = floatRowX(row, align, M) + M.lw + M.ow / 2, ay = row === 'top' ? M.c.top + 32 : M.c.bottom - 32;
    const d = Math.hypot(cx - ax, cy - ay);
    if (d < bd) { bd = d; best = { row, align }; }
  }
  return best;
}
// Einzelner Knopf losgelassen: an einem anderen Element derselben Höhe andocken (6 px) oder an den Seitenrand
function snapIcon(k, w, x, y) {
  const c = $('#content').getBoundingClientRect(), bw = floatW(w), bh = Math.round(w.getBoundingClientRect().height) || 40;
  const others = [...floatEls].filter(([kk]) => kk !== k).map(([, e]) => e.getBoundingClientRect());
  const cands = [];
  for (const r of others) {
    const yy = r.top + (r.height - bh) / 2;
    cands.push([r.right + FLOAT_GAP, yy], [r.left - FLOAT_GAP - bw, yy]);
  }
  cands.push([c.left + 12, y], [c.right - 12 - bw, y], [x, c.top + 12], [x, c.bottom - 12 - bh]);
  const free = (px, py) => px >= c.left && px + bw <= c.right && !others.some(r => px < r.right - 1 && px + bw > r.left + 1 && py < r.bottom - 1 && py + bh > r.top + 1);
  let best = null, bd = 60;
  for (const [px, py] of cands) { const d = Math.hypot(px - x, py - y); if (d < bd && free(px, py)) { bd = d; best = { x: px, y: py }; } }
  return best;
}
// Neu zeichnen, wenn sich Design, Menüs oder Vorschläge ändern
new MutationObserver(() => { if (floatEls.size) floatSoon(); }).observe(document.body, { attributes: true, attributeFilter: ['class', 'style'] });
new MutationObserver(() => { if (floatEls.size) floatSoon(); }).observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme', 'style'] });
// Menüs wachsen beim Öffnen kurz auf (Animation): nach dem Aufgehen noch einmal mit der endgültigen Größe prüfen
for (const id of ['layer', 'suggest']) { const el = document.getElementById(id); if (el) new MutationObserver(() => { if (floatEls.size) { floatSoon(); setTimeout(floatSoon, 280); } }).observe(el, { attributes: true, attributeFilter: ['hidden', 'class'], childList: true }); }
function floatDrag(e, k, w) {
  if (e.button !== 0 || !(e.ctrlKey && e.shiftKey)) return;
  e.preventDefault(); e.stopPropagation();
  const r = w.getBoundingClientRect(), ox = e.clientX - r.left, oy = e.clientY - r.top;
  w.classList.add('dragging');
  try { w.setPointerCapture(e.pointerId); } catch { /* egal */ }
  const move = ev => {
    w.style.left = Math.round(Math.max(0, Math.min(innerWidth - r.width, ev.clientX - ox))) + 'px';
    w.style.top = Math.round(Math.max(0, Math.min(innerHeight - r.height, ev.clientY - oy))) + 'px';
    queueHoles();
  };
  const up = () => {
    w.removeEventListener('pointermove', move); w.removeEventListener('pointerup', up); w.removeEventListener('pointercancel', up);
    w.classList.remove('dragging');
    floatDragAt = Date.now();
    const b = w.getBoundingClientRect();
    S.settings.floatPos = { ...(S.settings.floatPos || {}), [k]: { x: +(b.left / innerWidth).toFixed(4), y: +(b.top / innerHeight).toFixed(4) } };
    saveUser('settings', 300);
    queueHoles();
  };
  w.addEventListener('pointermove', move); w.addEventListener('pointerup', up); w.addEventListener('pointercancel', up);
}
// auch wenn sich nur der Seitenbereich ändert (Seitenleiste ein/aus, Breite gezogen): wie beim Ändern der Fenstergröße
new ResizeObserver(() => { if (floatEls.size) dispatchEvent(new Event('resize')); }).observe($('#content'));
addEventListener('resize', () => {
  if (!floatEls.size) return;
  const fr = S.settings.floatRow;
  if (fr && fr.row) floatArrange(fr.row, fr.align || 'center');
  else if (S.settings.floatPreset === 'top' || S.settings.floatPreset === 'bottom') floatArrange(S.settings.floatPreset, 'center');
  else { for (const [k, w] of floatEls) placeFloat(w, floatPos(k, w._def)); floatResolve(); }
  queueHoles(); floatSoon();
});

let sideFootKey = '';
function renderSideFoot() {
  if (!S.user) return;
  // nur neu aufbauen, wenn sich Name, Bild oder Farbe geändert haben (sonst lädt das Profilbild kurz neu → Flackern)
  const key = JSON.stringify([S.user.guest, S.user.username, S.user.scope, displayName(S.user), ((S.shared.avatars || {})[akey(S.user)] || '').length, (S.shared.avatarColors || {})[akey(S.user)] || '', mode()]);
  if (key === sideFootKey && $('#side-foot').firstChild) return;
  sideFootKey = key;
  const a = S.user.guest ? { guest: true } : S.user;
  $('#side-foot').replaceChildren(
    h('div', { class: 'who', role: 'button', tabindex: '0', title: S.user.guest ? translate('Gast') : displayName(S.user), onclick: e => profileMenu(e.currentTarget, true),
      onkeydown: e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); profileMenu(e.currentTarget, true); } } },
      S.user.guest ? userAvatar(a, 'sm') : avatarEditBtn('sm', () => profileDialog()),
      h('div', null, S.user.guest ? h('b', null, 'Gast') : h('b', { translate: 'no' }, displayName(S.user)), h('span', null, S.user.guest ? 'Nichts wird gespeichert' : S.user.username + ' · ' + scopeLabel(S.user.scope)))));
  btnAvatar.replaceChildren(...[userAvatar(a, 'sm'), S.user.guest ? null : h('span', { class: 'avatar-edit', title: 'Profil bearbeiten', onclick: e => { e.stopPropagation(); profileDialog(); } }, icon('edit'))].filter(Boolean));
}

// Profilbild mit Stift (wie in Lunera Vault): Stift öffnet den Profil-Dialog
// Nur der Stift bearbeitet das Profil – ein Klick aufs Bild selbst öffnet (über das umgebende Element) das Kontomenü.
// In der schmalen Tab-Leiste ist das Bild das Einzige, was man vom Profil sieht.
function avatarEditBtn(cls, onEdit) {
  return h('span', { class: 'avatar-btn' },
    userAvatar(S.user, cls), h('span', { class: 'avatar-edit', title: 'Profil bearbeiten', onclick: e => { e.stopPropagation(); onEdit(); } }, icon('edit')));
}

// ---------------------------------------------------------------- Profil: Bild, Farbe, Anzeigename (gemeinsam mit Lunera Vault)

// Bild quadratisch zuschneiden und verkleinern (256 × 256) – genau wie Lunera Vault
function cropImage(file) {
  return new Promise((resolve, reject) => {
    if (!file || !/^image\//.test(file.type)) return reject(new Error('Bitte eine Bilddatei wählen (JPG, PNG …).'));
    const url = URL.createObjectURL(file);
    const img = new Image();
    img.onload = () => {
      const size = 256, s = Math.min(img.naturalWidth, img.naturalHeight);
      const c = document.createElement('canvas');
      c.width = c.height = size;
      const ctx = c.getContext('2d');
      ctx.imageSmoothingQuality = 'high';
      ctx.drawImage(img, (img.naturalWidth - s) / 2, (img.naturalHeight - s) / 2, s, s, 0, 0, size, size);
      URL.revokeObjectURL(url);
      resolve(c.toDataURL('image/jpeg', 0.86));
    };
    img.onerror = () => { URL.revokeObjectURL(url); reject(new Error('Das Bild konnte nicht gelesen werden.')); };
    img.src = url;
  });
}

// In die gemeinsamen Daten schreiben – Lunera Vault zeigt die Änderung sofort an
async function saveProfileField(field, value) {
  const key = akey(S.user);
  const ok = await call('profile-save', { field, key, value: value || null });
  if (!ok) throw new Error(DATA_UNREADABLE_MSG);
  S.shared[field] = S.shared[field] || {};
  if (value) S.shared[field][key] = value; else delete S.shared[field][key];
  if ($('#side-foot')) renderSideFoot();
  pushNewtabs();
}

function profileDialog() {
  if (!S.user || S.user.guest) return;
  const key = akey(S.user);
  const savedName = () => (S.shared.displayNames && S.shared.displayNames[key]) || '';
  const preview = h('div', { class: 'profile-preview' }, userAvatar(S.user, 'xl'));
  const refreshPreview = () => preview.replaceChildren(userAvatar(S.user, 'xl'));
  const err = h('div', { class: 'error' });

  const file = h('input', { type: 'file', accept: 'image/*', style: 'display:none' });
  const picRow = h('div', { class: 'row wrap', style: 'justify-content:center' });
  const picButtons = () => fill(picRow,
    h('button', { class: 'btn btn-primary', type: 'button', onclick: () => file.click() }, icon('plus'), 'Bild auswählen'),
    S.shared.avatars && S.shared.avatars[key] ? h('button', { class: 'btn btn-danger', type: 'button', onclick: async () => {
      try { await saveProfileField('avatars', null); refreshPreview(); picButtons(); toast('Profilbild entfernt'); } catch (e) { err.textContent = e.message; }
    } }, icon('trash'), 'Entfernen') : null);
  picButtons();
  file.addEventListener('change', async () => {
    err.textContent = '';
    try { await saveProfileField('avatars', await cropImage(file.files[0])); refreshPreview(); picButtons(); toast('Profilbild gespeichert'); }
    catch (e) { err.textContent = e.message; }
    file.value = '';
  });

  // Farbe (gilt, solange kein Foto gewählt ist)
  const designColor = () => getComputedStyle(document.documentElement).getPropertyValue('--logo-1').trim() || '#6c5fd6';
  const colorInp = h('input', { type: 'color', class: 'color-input', value: (S.shared.avatarColors && S.shared.avatarColors[key]) || designColor(), 'aria-label': 'Farbe' });
  const colorReset = h('button', { class: 'btn btn-sm', type: 'button' }, 'Wie Design');
  const syncColorReset = () => { colorReset.style.display = S.shared.avatarColors && S.shared.avatarColors[key] ? '' : 'none'; };
  colorInp.addEventListener('input', () => {
    S.shared.avatarColors = S.shared.avatarColors || {};
    S.shared.avatarColors[key] = colorInp.value;
    refreshPreview(); syncColorReset();
  });
  colorInp.addEventListener('change', async () => { try { await saveProfileField('avatarColors', colorInp.value); } catch (e) { err.textContent = e.message; } });
  colorReset.addEventListener('click', async () => {
    try { await saveProfileField('avatarColors', null); colorInp.value = designColor(); refreshPreview(); syncColorReset(); } catch (e) { err.textContent = e.message; }
  });
  syncColorReset();

  // Anzeigename
  const nameInput = h('input', { class: 'input', maxlength: '40', spellcheck: 'false', placeholder: 'Anzeigename', value: savedName() });
  const saveBtn = h('button', { class: 'btn btn-primary', type: 'button' }, icon('check'), 'Speichern');
  const save = async () => {
    err.textContent = '';
    const v = nameInput.value.trim();
    if (v !== savedName()) {
      // Kein Anzeigename, den schon ein anderes Konto hat (sonst Verwechslungsgefahr) – gleiche Regel wie in Lunera Vault
      const clash = v && accountList().find(o => o.scope === S.user.scope && o.username !== S.user.username &&
        (o.username.toLowerCase() === v.toLowerCase() || displayName(o).toLowerCase() === v.toLowerCase()));
      if (clash) { err.textContent = 'Dieser Anzeigename gehört schon zum Konto „' + clash.username + '“.'; return; }
      try { await saveProfileField('displayNames', v && v !== S.user.username ? v : null); toast(v ? 'Anzeigename gespeichert' : 'Anzeigename entfernt'); }
      catch (e) { err.textContent = e.message; return; }
    }
    closeOverlay();
  };
  saveBtn.addEventListener('click', save);
  nameInput.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); save(); } });

  openPanel(h('div', { class: 'panel narrow glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('user'), h('h2', null, 'Profil'), iconBtn('x', 'Schließen (Esc)', closeOverlay)),
    h('div', { class: 'panel-body stack' },
      preview,
      h('div', { class: 'small muted', style: 'text-align:center;margin-top:-4px' }, S.user.username + ' · ' + scopeLabel(S.user.scope)),
      file, picRow,
      h('div', { class: 'srow' }, h('div', { class: 'txt' }, h('b', null, 'Farbe'), h('span', null, 'Wenn kein Bild gewählt ist.')), colorReset, colorInp),
      h('div', { class: 'field' }, h('label', null, 'Anzeigename (optional)'), nameInput,
        h('span', { class: 'hint' }, 'Gilt in Lunera und Lunera Vault. Anmelden musst du dich weiterhin mit dem Benutzernamen.')),
      err,
      h('div', { class: 'row', style: 'justify-content:flex-end' }, h('button', { class: 'btn', type: 'button', onclick: closeOverlay }, 'Abbrechen'), saveBtn))), { focus: false });
}

function prettyUrl(u) {
  if (!u || isNewtab(u)) return '';
  try {
    const x = new URL(u);
    if (x.protocol === 'https:' || x.protocol === 'http:') {
      const rest = (x.pathname === '/' ? '' : x.pathname) + x.search + x.hash;
      return decodeURIComponent(x.host.replace(/^www\./, '') + rest);
    }
  } catch { /* egal */ }
  return u;
}
// Adressleiste ohne Fokus: nur der Name der Website (youtube.com) – beim Klick erscheint die volle Adresse
// (Einstellung „Adresse vollständig anzeigen“: dann immer die ganze Adresse)
function displayUrl(u) {
  if (!u || isNewtab(u)) return '';
  if (S.settings.fullUrl) { try { return decodeURI(u); } catch { return u; } }
  try {
    const x = new URL(u);
    if (x.protocol === 'https:' || x.protocol === 'http:') return decodeURIComponent(x.host.replace(/^www\./, ''));
  } catch { /* egal */ }
  return prettyUrl(u);
}

function renderToolbarState() {
  const t = activeTab();
  if (floatEls.size) floatSoon();   // schwebende Kreise zeigen Zustand und Adresse als Bild
  btnBack.disabled = !t || !t.back;
  btnFwd.disabled = !t || !t.fwd;
  const rl = t && t.loading && !t.lazy ? 'x' : 'reload';
  if (btnReload.dataset.ic !== rl) { btnReload.dataset.ic = rl; btnReload.replaceChildren(icon(rl)); }
  btnReload.title = t && t.loading ? 'Laden abbrechen (Esc)' : 'Neu laden (Strg+R)';
  btnSide.hidden = S.settings.layout === 'horizontal';
  if (document.activeElement !== omni || !omniWrap.classList.contains('focus')) omni.value = t ? (t.virtual ? translate('Einstellungen') : displayUrl(t.pendingUrl || t.url)) : '';
  // Sicherheit
  let sec = 'search', cls = '', title = 'Suchen oder Adresse eingeben';
  if (t && t.virtual) { sec = 'settings'; title = ''; }
  else if (t && !isNewtab(t.url)) {
    if (t.url.startsWith('https:')) { sec = 'lock'; cls = 'ok'; title = 'Sichere Verbindung (HTTPS)'; }
    else if (t.url.startsWith('http:')) { sec = 'warn'; cls = 'bad'; title = 'Nicht sicher – Verbindung ist nicht verschlüsselt'; }
    else { sec = 'globe'; title = ''; }
  }
  if (secEl.dataset.ic !== sec + cls) { secEl.dataset.ic = sec + cls; secEl.className = 'sec ' + cls; secEl.replaceChildren(icon(sec)); }
  secEl.title = title;
  // Zoom
  const z = t ? Math.round((t.zoom || 1) * 100) : 100;
  zoomChip.hidden = z === 100;
  zoomChip.textContent = z + ' %';
  // Chrome Web Store (nicht im Gast-/Inkognito-Modus: Erweiterungen gelten fürs Konto)
  btnStore.hidden = !t || !storeId(t.url) || !!(S.user && S.user.guest) || !!(S.win && S.win.private);
  // Blocker
  // Luneras Schild nur in der privaten Ausgabe, sonst blockiert das mitgelieferte uBlock Origin
  btnShield.hidden = !PRIVAT || !t || isNewtab(t.url) || !!t.virtual;
  const shOff = !!t && shieldOffFor(t.url);
  btnShield.title = shOff ? translate('Schutz für diese Website ausgeschaltet')
    : translate('Schutz vor Werbung und Trackern') + ': ' + (t ? t.blocked : 0) + ' ' + translate('blockiert');
  btnShield.classList.toggle('off', shOff);
  btnShield.replaceChildren(icon(shOff ? 'shield' : 'shieldCheck'));
  if (t && t.blocked && !shOff) btnShield.append(h('span', { class: 'cnt' }, t.blocked > 99 ? '99+' : t.blocked));
  // Ausfüllen
  const m = t ? matchingItems(t.url) : [];
  btnKey.hidden = !m.length && !(S.vault && S.vault.locked && t && /^https?:/.test(t.url));
  fill(btnKey, icon('key'), m.length > 1 ? h('span', { class: 'cnt' }, m.length) : null);
  // Favoriten
  const bm = t && S.bookmarks.some(b => b.url === t.url);
  btnStar.classList.toggle('on', !!bm);
  btnStar.hidden = !t || isNewtab(t.url) || !!t.virtual || !!(S.user && S.user.guest);
  btnStar.title = bm ? 'Aus Lesezeichen entfernen (Strg+D)' : 'Zu Lesezeichen hinzufügen (Strg+D)';
}

function reload(hard) {
  const t = activeTab();
  if (!t) return;
  if (t.loading && !hard && !t.lazy) { send('stop', { tab: t.id }); return; }
  t.crashed = false;
  send('reload', { tab: t.id, hard: !!hard });
}

function zoom(dir) {
  const t = activeTab();
  if (!t) return;
  const steps = [.25, .33, .5, .67, .75, .8, .9, 1, 1.1, 1.25, 1.5, 1.75, 2, 2.5, 3, 4, 5];
  let z = t.zoom || 1;
  if (dir === 0) z = 1;
  else {
    const i = steps.findIndex(s => s >= z - 0.001);
    z = dir > 0 ? steps[Math.min(steps.length - 1, (steps[i] > z + 0.001 ? i : i + 1))] : steps[Math.max(0, i - 1)];
  }
  t.zoom = z;
  send('zoom', { tab: t.id, f: z });
  renderToolbarState();
  if (S.menuZoom) S.menuZoom.textContent = Math.round(z * 100) + ' %';
}

// ---------------------------------------------------------------- Adressleiste: Eingabe, !Bangs, Vorschläge

const ENGINES = {
  ddg: ['DuckDuckGo', 'https://duckduckgo.com/?q=%s'],
  startpage: ['Startpage', 'https://www.startpage.com/do/search?q=%s'],
  ecosia: ['Ecosia', 'https://www.ecosia.org/search?q=%s'],
  qwant: ['Qwant', 'https://www.qwant.com/?q=%s'],
  brave: ['Brave Search', 'https://search.brave.com/search?q=%s'],
  google: ['Google', 'https://www.google.com/search?q=%s'],
  bing: ['Bing', 'https://www.bing.com/search?q=%s'],
  kagi: ['Kagi', 'https://kagi.com/search?q=%s'],
  // nicht mehr angeboten, bleibt aber bei allen, die sie eingestellt haben
  yahoo: ['Yahoo', 'https://search.yahoo.com/search?p=%s'],
  yandex: ['Yandex', 'https://yandex.com/search/?text=%s'],
  wikipedia: ['Wikipedia', 'https://www.wikipedia.org/search-redirect.php?family=wikipedia&search=%s']
};
// !Bangs werden lokal aufgelöst – die Suche geht direkt an die Zielseite
const BANGS = {
  g: ['Google', 'https://www.google.com/search?q=%s'], ddg: ['DuckDuckGo', 'https://duckduckgo.com/?q=%s'], b: ['Bing', 'https://www.bing.com/search?q=%s'],
  sp: ['Startpage', 'https://www.startpage.com/do/search?q=%s'], br: ['Brave Search', 'https://search.brave.com/search?q=%s'], e: ['Ecosia', 'https://www.ecosia.org/search?q=%s'],
  yt: ['YouTube', 'https://www.youtube.com/results?search_query=%s'], w: ['Wikipedia (de)', 'https://de.wikipedia.org/w/index.php?search=%s'],
  wen: ['Wikipedia (en)', 'https://en.wikipedia.org/w/index.php?search=%s'], gh: ['GitHub', 'https://github.com/search?q=%s'],
  a: ['Amazon', 'https://www.amazon.de/s?k=%s'], ebay: ['eBay', 'https://www.ebay.de/sch/i.html?_nkw=%s'], m: ['Google Maps', 'https://www.google.com/maps/search/%s'],
  osm: ['OpenStreetMap', 'https://www.openstreetmap.org/search?query=%s'], i: ['Bilder', 'https://duckduckgo.com/?q=%s&ia=images&iax=images'],
  r: ['Reddit', 'https://www.reddit.com/search/?q=%s'], so: ['Stack Overflow', 'https://stackoverflow.com/search?q=%s'], mdn: ['MDN', 'https://developer.mozilla.org/de/search?q=%s'],
  t: ['Übersetzen', 'https://translate.google.com/?sl=auto&tl=de&text=%s'], deepl: ['DeepL', 'https://www.deepl.com/translator#auto/de/%s'],
  leo: ['LEO', 'https://dict.leo.org/englisch-deutsch/%s'], duden: ['Duden', 'https://www.duden.de/suchen/dudenonline/%s'], imdb: ['IMDb', 'https://www.imdb.com/find/?q=%s'],
  x: ['X', 'https://x.com/search?q=%s'], npm: ['npm', 'https://www.npmjs.com/search?q=%s'], pypi: ['PyPI', 'https://pypi.org/search/?q=%s'],
  idealo: ['idealo', 'https://www.idealo.de/preisvergleich/MainSearchProductCategory.html?q=%s'], kl: ['Kleinanzeigen', 'https://www.kleinanzeigen.de/s-%s/k0'],
  db: ['Deutsche Bahn', 'https://www.bahn.de/buchung/fahrplan/suche#sts=true&so=&zo=%s'], wa: ['WolframAlpha', 'https://www.wolframalpha.com/input?i=%s'],
  spotify: ['Spotify', 'https://open.spotify.com/search/%s']
};

const engineName = () => (ENGINES[S.settings.engine] || ENGINES.ddg)[0];
const engineUrl = q => (ENGINES[S.settings.engine] || ENGINES.ddg)[1].replace('%s', encodeURIComponent(q));

// Dateinamen-Endungen, die keine Domain-Endung sind: „bericht.pdf“ oder „notizen.txt“ wird gesucht, nicht aufgerufen
const FILE_EXT = /\.(txt|json|exe|zip|rar|7z|pdf|docx?|xlsx?|pptx?|csv|log|bat|ps1|cpp|hpp|jpe?g|png|gif|webp|mp3|mp4|mkv|wav|iso|msi|dll|ini|cfg)$/i;
function looksLikeUrl(s) {
  if (/\s/.test(s)) return false;
  if (/^[a-z][a-z0-9+.-]*:\/\//i.test(s) || /^(about|data|view-source|file|mailto):/i.test(s) ||
    /^localhost(:\d+)?(\/|$)/i.test(s) || /^\d{1,3}(\.\d{1,3}){3}(:\d+)?(\/|$)/.test(s)) return true;
  const host = s.split(/[/?#]/)[0];
  if (host.includes('@')) return false;                       // E-Mail-Adresse → suchen
  if (s === host && FILE_EXT.test(host)) return false;        // nur ein Dateiname → suchen
  if (/^[a-z0-9-]+(:\d+)?\/$/i.test(s)) return true;           // „nas/“ oder „router:8080/“ = Rechner im Heimnetz
  return /^[^\s/:]+\.[a-z]{2,24}(:\d+)?([/?#].*)?$/i.test(s);
}

function resolveInput(raw) {
  const s = String(raw || '').trim();
  if (!s) return null;
  const m = s.match(/(^|\s)!([a-z0-9.]+)(?=\s|$)/i);
  if (m && BANGS[m[2].toLowerCase()]) {
    const tpl = BANGS[m[2].toLowerCase()][1];
    const q = (s.slice(0, m.index) + ' ' + s.slice(m.index + m[0].length)).trim();
    if (!q) return new URL(tpl.replace('%s', '')).origin;
    return tpl.replace('%s', encodeURIComponent(q));
  }
  if (/^lumen:\/\/(newtab|neuertab)?\/?$/i.test(s)) return NEWTAB;
  if (isSettingsUrl(s)) return settingsUrl();
  if (looksLikeUrl(s)) {
    if (/^[a-z][a-z0-9+.-]*:/i.test(s) && !/^[^\s/:]+\.[a-z]{2,24}:\d/i.test(s) && !/^localhost:/i.test(s) && !/^[a-z0-9-]+:\d+(\/|$)/i.test(s)) return s;
    const local = /^(localhost|127\.|10\.|192\.168\.|172\.(1[6-9]|2\d|3[01])\.)/i.test(s) || /^[^/]+\.(local|lan|home|internal|fritz\.box)(:|\/|$)/i.test(s);
    return (local ? 'http://' : 'https://') + s;
  }
  return engineUrl(s);
}

const sugBox = $('#suggest');
let sugList = [], sugSel = 0, omniTyped = '';

function highlight(text, q) {
  const i = text.toLowerCase().indexOf(q.toLowerCase());
  if (!q || i < 0) return esc(text);
  return esc(text.slice(0, i)) + '<mark>' + esc(text.slice(i, i + q.length)) + '</mark>' + esc(text.slice(i + q.length));
}

// Suchverlauf: letzte Suchbegriffe (pro Konto, nie im Inkognito-Fenster)
function recordSearch(q) {
  q = String(q || '').trim();
  if (!q || looksLikeUrl(q) || (S.win && S.win.private) || !S.searches) return;
  const ql = q.toLowerCase();
  // andere Schreibweisen derselben Suche ersetzen: das Programm führt Suchen ohne Groß-/Kleinschreibung zusammen
  // (die neue zuerst), sie dürfen daher nicht als gelöscht gemeldet werden – sonst fiele die neue Suche mit heraus
  for (const r of [...removedQ.searches]) if (typeof r === 'string' && r.toLowerCase() === ql) removedQ.searches.delete(r);
  S.searches = [q, ...S.searches.filter(x => typeof x !== 'string' || x.toLowerCase() !== ql)].slice(0, 60);
  saveUser('searches', 2000);
}
// eine frühere Suche löschen (alle Schreibweisen) und die Vorschläge sofort neu zeigen
function removeSearch(q) {
  const ql = String(q || '').toLowerCase();
  const gone = (S.searches || []).filter(x => typeof x === 'string' && x.toLowerCase() === ql);
  if (!gone.length) return;
  S.searches = S.searches.filter(x => !gone.includes(x));
  saveUser('searches', 300, { removed: gone });
  const keep = sugList[sugSel];
  // war die gelöschte Suche mit den Pfeiltasten ins Feld geholt, steht wieder das Getippte da
  if (omni.value.toLowerCase() === ql) omni.value = omniTyped;
  sugList = buildSuggestions(omniTyped);
  sugSel = Math.max(0, Math.min(sugList.length - 1, keep && keep.title.toLowerCase() !== ql ? sugList.findIndex(x => x.title === keep.title && x.kind === keep.kind) : sugSel));
  if (sugSel < 0) sugSel = 0;
  renderSuggestions();
}
function buildSuggestions(q) {
  const out = [];
  const ql = q.toLowerCase().trim();
  if (!ql) {
    // leeres Feld: letzte Suchen anbieten
    for (const s of (S.searches || []).slice(0, 7)) out.push({ kind: 'search', title: s, sub: 'Suchverlauf', url: engineUrl(s), ic: 'history', recent: true });
    return out;
  }
  // frühere Suchen, die mit der Eingabe beginnen (kommen direkt nach der eigenen Eingabe)
  const recent = (S.searches || []).filter(s => s.toLowerCase().startsWith(ql) && s.toLowerCase() !== ql).slice(0, 2)
    .map(s => ({ kind: 'search', title: s, sub: 'Suchverlauf', url: engineUrl(s), ic: 'history', recent: true }));
  if (ql.startsWith('!') && !/\s/.test(ql)) {
    const pre = ql.slice(1);
    for (const [k, [name]] of Object.entries(BANGS)) if (k.startsWith(pre)) out.push({ kind: 'bang', title: '!' + k, sub: name, fill: '!' + k + ' ' });
    return out.slice(0, 8);
  }
  const target = resolveInput(q);
  const urlish = looksLikeUrl(q.trim());
  const bang = /(^|\s)![a-z0-9.]+(\s|$)/i.test(q) && target && !target.startsWith((ENGINES[S.settings.engine] || ENGINES.ddg)[1].split('?')[0]);
  out.push(urlish ? { kind: 'url', title: q.trim(), sub: 'Öffnen', url: target, ic: 'globe' }
    : { kind: 'search', title: q.trim(), sub: bang ? 'Mit !Bang direkt suchen' : 'Mit ' + engineName() + ' suchen', url: target, ic: 'search' });
  out.push(...recent);
  const seen = new Set([target, ...recent.map(r => r.url)]);
  const match = (title, url) => (title || '').toLowerCase().includes(ql) || (url || '').toLowerCase().includes(ql);
  for (const t of S.tabs) {
    if (t.id === S.active || isNewtab(t.url) || !match(t.title, t.url) || seen.has(t.url)) continue;
    seen.add(t.url); out.push({ kind: 'tab', title: t.title, url: t.url, sub: 'Zu Tab wechseln', id: t.id, fav: t.favicon });
    if (out.length > 3) break;
  }
  for (const b of S.bookmarks) {
    if (!match(b.title, b.url) || seen.has(b.url)) continue;
    seen.add(b.url); out.push({ kind: 'bookmark', title: b.title, url: b.url, ic: 'star' });
    if (out.length > 6) break;
  }
  const agg = new Map();
  for (const e of S.history) {
    if (!match(e.title, e.url)) continue;
    const a = agg.get(e.url) || { url: e.url, title: e.title, n: 0, t: 0 };
    a.n++; a.t = Math.max(a.t, e.t); if (e.title) a.title = e.title;
    agg.set(e.url, a);
  }
  const hist = [...agg.values()].sort((x, y) => (y.n * 3 + y.t / 864e5) - (x.n * 3 + x.t / 864e5));
  for (const e of hist) {
    if (seen.has(e.url)) continue;
    seen.add(e.url); out.push({ kind: 'history', title: e.title || e.url, url: e.url, ic: 'history' });
    if (out.length >= 9) break;
  }
  if (urlish) out.push({ kind: 'search', title: q.trim(), sub: 'Mit ' + engineName() + ' suchen', url: engineUrl(q.trim()), ic: 'search' });
  return out;
}

function renderSuggestions() {
  if (!sugList.length) { hideSuggestions(); return; }
  const r = omniWrap.getBoundingClientRect();
  // Adressleiste unten: Vorschläge darüber; in der Seitenleiste: breiter als die schmale Leiste
  const up = r.top > innerHeight / 2;
  sugBox.style.left = r.left + 'px';
  sugBox.style.top = up ? 'auto' : (r.bottom + 6) + 'px';
  sugBox.style.bottom = up ? (innerHeight - r.top + 6) + 'px' : 'auto';
  sugBox.style.width = Math.max(r.width, Math.min(460, innerWidth - r.left - 12)) + 'px';
  sugBox.style.transformOrigin = up ? 'bottom center' : '';
  sugBox.replaceChildren(...sugList.map((s, i) => {
    const fav = s.fav || (s.url && S.favicons[hostOf(s.url)]);
    return h('div', { class: 'sg' + (i === sugSel ? ' sel' : ''), onmousedown: e => { e.preventDefault(); pickSuggestion(i, e); } },
      h('span', { class: 'fav' }, fav ? h('img', { src: fav, alt: '' }) : icon(s.kind === 'bang' ? 'bolt' : s.kind === 'tab' ? 'tabs' : s.ic || 'globe')),
      h('span', { class: 't', html: highlight(s.title, omniTyped.trim()) }),
      s.url && s.kind !== 'search' ? h('span', { class: 'u', html: '— ' + highlight(prettyUrl(s.url), omniTyped.trim()) }) : h('span', { class: 'u' }),
      s.sub ? h('span', { class: 'k' }, s.sub) : null,
      // frühere Suche einzeln entfernen (wie in Chrome/Edge)
      s.recent ? h('button', { class: 'sg-x', type: 'button', title: 'Aus dem Suchverlauf entfernen', 'aria-label': 'Aus dem Suchverlauf entfernen',
        onmousedown: e => { e.preventDefault(); e.stopPropagation(); removeSearch(s.title); } }, icon('x')) : null);
  }));
  if (sugBox.hidden && sugList.length && document.activeElement === omni) {
    sugBox.hidden = false;
    revealOverContent('sug', sugBox, () => !sugBox.hidden);
  }
}
function hideSuggestions() {
  if (sugBox.hidden) return;
  setHole('sug', null);
  sugBox.hidden = true;
  sugBox.replaceChildren();
}
function pickSuggestion(i, e) {
  const s = sugList[i];
  if (!s) return;
  if (s.kind === 'bang') { omni.value = s.fill; omniTyped = s.fill; sugList = buildSuggestions(s.fill); sugSel = 0; renderSuggestions(); return; }
  if (s.kind === 'search') recordSearch(s.title);
  hideSuggestions();
  omni.blur();
  if (s.kind === 'tab') { activate(s.id); return; }
  goTo(s.url, e && (e.altKey || e.ctrlKey));
}
function goTo(url, newTabFlag) {
  if (isSettingsUrl(url)) { openSettingsTab(); return; }
  const t = activeTab();
  if (newTabFlag || !t || t.virtual) { newTab(url, { active: true, after: S.active }); return; }   // Einstellungs-Tab lädt keine Seiten
  t.url = url; t.loading = true; t.lazy = false;
  send('navigate', { tab: t.id, url });
  renderToolbarState();
  send('focus-content');
}

omni.addEventListener('focus', () => {
  omniWrap.classList.add('focus');
  const t = activeTab();
  omni.value = t && !isNewtab(t.url) ? t.url : '';
  setTimeout(() => omni.select(), 0);
  // leere Adressleiste: letzte Suchen anzeigen
  if (!omni.value) { omniTyped = ''; sugList = buildSuggestions(''); sugSel = -1; setTimeout(() => { if (document.activeElement === omni && !omni.value) renderSuggestions(); }, 0); }
});
// Klick auf den Rand des Feldes (Innenabstand, Schloss-Symbol, Lücken) zählt wie ein Klick ins Feld: erster Klick
// markiert alles, ein weiterer setzt die Schreibmarke – vorher verlor das Feld dort den Fokus, die Markierung blieb stehen
omniWrap.addEventListener('mousedown', e => {
  if (e.button !== 0 || e.target === omni || (e.target.closest && e.target.closest('button, .chip, .zoom-chip'))) return;
  e.preventDefault();
  if (document.activeElement !== omni) { omni.focus(); return; }
  const r = omni.getBoundingClientRect(), p = e.clientX < r.left + r.width / 2 ? 0 : omni.value.length;
  omni.setSelectionRange(p, p);
});
omni.addEventListener('blur', () => { omniWrap.classList.remove('focus'); hideSuggestions(); unfreeze('omni-pre'); renderToolbarState(); });
omni.addEventListener('input', () => { omniTyped = omni.value; sugList = buildSuggestions(omni.value); sugSel = 0; renderSuggestions(); queueEngineSuggest(omni.value); });
// Vorschläge der Suchmaschine (wie man die Suche vervollständigen könnte) – kurz nach dem Tippen, nicht bei Adressen,
// nicht im Inkognito-Fenster und nur, wenn in den Einstellungen erlaubt
let suggestTimer = 0, suggestSeq = 0;
function queueEngineSuggest(raw) {
  clearTimeout(suggestTimer);
  const q = raw.trim();
  if ((mock && !window.__filmMock) || !q || S.settings.suggest === false || (S.win && S.win.private) || looksLikeUrl(q) || q.startsWith('!') || q.length > 120) return;
  const seq = ++suggestSeq;
  suggestTimer = setTimeout(async () => {
    let list = null;
    try { list = await call('suggest', { q, engine: S.settings.engine }); } catch { /* egal */ }
    if (seq !== suggestSeq || omni.value.trim() !== q || document.activeElement !== omni || !Array.isArray(list) || !list.length) return;
    const have = new Set(sugList.map(s => (s.title || '').toLowerCase()));
    const add = list.filter(s => typeof s === 'string' && !have.has(s.toLowerCase())).slice(0, 5)
      .map(s => ({ kind: 'search', title: s, url: engineUrl(s), ic: 'search', engine: true }));
    if (!add.length) return;
    // direkt nach der eigenen Eingabe und den passenden früheren Suchen
    let at = 1;
    while (at < sugList.length && sugList[at].recent) at++;
    const keep = sugList[sugSel];
    sugList.splice(at, 0, ...add);
    if (sugList.length > 12) sugList.length = 12;
    sugSel = Math.max(0, sugList.indexOf(keep));
    renderSuggestions();
  }, 110);
}
omni.addEventListener('keydown', e => {
  // Pfeiltasten oder Tab / Umschalt+Tab: durch die Vorschläge springen
  if (e.key === 'ArrowDown' || e.key === 'ArrowUp' || (e.key === 'Tab' && !e.ctrlKey && !e.altKey)) {
    if (!sugList.length || sugBox.hidden) { if (e.key === 'Tab') e.preventDefault(); return; }
    e.preventDefault();
    const down = e.key === 'ArrowDown' || (e.key === 'Tab' && !e.shiftKey);
    sugSel = sugSel < 0 ? (down ? 0 : sugList.length - 1) : (sugSel + (down ? 1 : -1) + sugList.length) % sugList.length;
    const s = sugList[sugSel];
    if (s && s.kind !== 'search' && s.kind !== 'bang') omni.value = s.url; else if (s) omni.value = s.kind === 'bang' ? s.fill : s.title;
    renderSuggestions();
  } else if (e.key === 'Delete' && e.shiftKey && !sugBox.hidden && sugList[sugSel] && sugList[sugSel].recent) {
    // Umschalt+Entf: markierte frühere Suche entfernen
    e.preventDefault();
    removeSearch(sugList[sugSel].title);
  } else if (e.key === 'Enter') {
    e.preventDefault();
    if (!sugBox.hidden && sugList.length && (sugSel > 0 || (sugList[0] && sugList[0].kind === 'bang'))) { pickSuggestion(sugSel, e); return; }
    const v = omni.value;
    hideSuggestions();
    omni.blur();
    if (!v.trim()) return;
    const url = resolveInput(v);
    if (url) { recordSearch(v); goTo(url, e.altKey); }
  } else if (e.key === 'Escape') {
    e.preventDefault();
    e.stopPropagation();   // nur die Adressleiste schließen – nicht zusätzlich Dialoge oder das Vollbild
    hideSuggestions();
    const t = activeTab();
    omni.value = t && !isNewtab(t.url) ? t.url : '';
    omni.blur();
    send('focus-content');
  }
});

// Geht die Tastatur an die Webseite (oder ein anderes Fenster), die Adressleiste wirklich verlassen –
// sonst würde sie sich beim Zurückkommen (Menü, Fensterwechsel) von selbst wieder markieren
addEventListener('blur', () => { if (document.activeElement === omni) omni.blur(); });

function focusOmni(text, pre = false) {
  send('focus-ui');   // Tastatur von der Webseite in die Lunera-Leiste holen
  setTimeout(() => {
    if (S.screen !== 'browser') return;
    omni.focus();
    if (text != null) { omni.value = text; omniTyped = text; }
    omni.select();
  }, 40);
}

// ---------------------------------------------------------------- Favoriten

async function toggleBookmark() {
  const t = activeTab();
  if (!t || isNewtab(t.url) || S.user.guest) return;
  const i = S.bookmarks.findIndex(b => b.url === t.url);
  if (i >= 0) { S.bookmarks.splice(i, 1); toast('Aus Lesezeichen entfernt'); }
  else { S.bookmarks.push({ title: t.title || prettyUrl(t.url), url: t.url, t: Date.now() }); toast('Zu Lesezeichen hinzugefügt', false, 'star'); }
  saveUser('bookmarks', 200, { allowShrink: i >= 0 });
  renderBookmarkBar();
  renderToolbarState();
  pushNewtabs();
}

function renderBookmarkBar() {
  const on = !!S.settings.bookmarksBar;
  const wasOn = !document.body.classList.contains('no-bbar');
  document.body.classList.toggle('no-bbar', !on);
  const bar = $('#bookmarkbar');
  // ausgeblendet: nichts aufbauen (keine Symbol-Downloads für eine unsichtbare Leiste)
  if (!on) { if (bar.firstChild || wasOn) { bar.replaceChildren(); requestAnimationFrame(sendBounds); } return; }
  bar.replaceChildren(...S.bookmarks.slice(0, 40).map(b => {
    // Symbol wie auf der Startseite: gespeichertes Favicon, sonst das der Seite selbst, sonst Weltkugel
    const host = hostOf(b.url);
    const fav = S.favicons[host] || (lockPrefs().siteIcons !== false && host && /^https?:/i.test(b.url) ? `https://${host}/favicon.ico` : null);
    const favEl = fav ? h('img', { src: fav, alt: '', onerror: e => e.target.replaceWith(icon('globe')) }) : icon('globe');
    const el = h('button', {
      class: 'bm nodrag', type: 'button', title: b.title + '\n' + b.url,
      onpointerdown: e => startBmDrag(e, b, el),
      ondragstart: e => e.preventDefault(),   // kein Bild-Ziehen des Browsers (würde unser Ziehen abbrechen)
      onclick: e => { if (Date.now() - bmJust < 120) return; goTo(b.url, e.ctrlKey); }, onauxclick: e => { if (e.button === 1) newTab(b.url, { active: false, after: S.active }); },
      oncontextmenu: e => { e.preventDefault(); bookmarkMenu(b, e.clientX, e.clientY); }
    }, h('span', { class: 'fav' }, favEl), h('span', null, b.title || prettyUrl(b.url)));
    return el;
  }));
  requestAnimationFrame(sendBounds);
}

// Favorit in die Tab-Leiste ziehen → öffnet die Seite als neuen Tab (an der Stelle, wo er losgelassen wird)
let bmDrag = null, bmJust = 0, lastLinkDrop = 0;
function startBmDrag(e, b, el) {
  if (e.button !== 0) return;
  bmDrag = { b, el, x: e.clientX, y: e.clientY, pid: e.pointerId, started: false, ghost: null, over: null, zone: null };
}
function bmDropTarget(x, y) {
  const hit = document.elementFromPoint(x, y);
  const zone = hit && hit.closest('#sidebar, #tabstrip');
  if (!zone) return { zone: null, tab: null };
  const tab = hit.closest('.tab');
  return { zone, tab: tab && elTab.has(tab) ? tab : null };
}
addEventListener('pointermove', e => {
  const d = bmDrag;
  if (!d) return;
  if (!d.started) {
    if (Math.hypot(e.clientX - d.x, e.clientY - d.y) < 6) return;
    d.started = true;
    try { document.documentElement.setPointerCapture(d.pid); } catch { /* egal */ }
    const r = d.el.getBoundingClientRect();
    d.dx = d.x - r.left; d.dy = d.y - r.top;
    d.ghost = d.el.cloneNode(true);
    d.ghost.className = 'bm bm-ghost';
    d.ghost.style.width = r.width + 'px';
    document.body.append(d.ghost);
    document.body.classList.add('bm-dragging');
    d.el.classList.add('bm-lifted');
  }
  d.ghost.style.transform = 'translate(' + (e.clientX - d.dx) + 'px,' + (e.clientY - d.dy) + 'px)';
  const t = bmDropTarget(e.clientX, e.clientY);
  if (d.over && d.over !== t.tab) d.over.classList.remove('drop-after');
  d.over = t.tab; d.zone = t.zone;
  if (d.over) d.over.classList.add('drop-after');
  document.body.classList.toggle('bm-drop-ok', !!d.zone);
});
function endBmDrag(e, cancel) {
  const d = bmDrag;
  if (!d) return;
  bmDrag = null;
  if (!d.started) return;
  try { document.documentElement.releasePointerCapture(d.pid); } catch { /* egal */ }
  bmJust = Date.now();
  if (d.over) d.over.classList.remove('drop-after');
  document.body.classList.remove('bm-dragging', 'bm-drop-ok');
  d.el.classList.remove('bm-lifted');
  if (!cancel && d.zone) {
    d.ghost.remove();
    const t = d.over && elTab.get(d.over);
    newTab(d.b.url, t ? { active: true, after: t.id } : { active: true, end: true });
    return;
  }
  // nicht über der Tab-Leiste losgelassen: sanft zurück an den Platz
  const r = d.el.getBoundingClientRect(), g = d.ghost;
  g.animate([{ transform: g.style.transform, opacity: 1 }, { transform: 'translate(' + r.left + 'px,' + r.top + 'px)', opacity: .4 }],
    { duration: 260, easing: 'cubic-bezier(.32, .72, 0, 1)' }).finished.catch(() => {}).then(() => g.remove());
  g.style.opacity = '0';
}
addEventListener('pointerup', e => endBmDrag(e, false));
// Links (Kacheln der Startseite, Links aus Webseiten) per Ziehen in die Tab-Leiste → neuer Tab an dieser Stelle
(() => {
  let over = null;
  const clear = () => { if (over) over.classList.remove('drop-after'); over = null; document.body.classList.remove('bm-drop-ok'); };
  const urlOf = dt => {
    const raw = (dt.getData('text/uri-list') || dt.getData('text/plain') || '').split(/\r?\n/).map(x => x.trim()).find(x => x && !x.startsWith('#'));
    if (!raw) return null;
    if (/^https?:\/\//i.test(raw)) return raw;
    if (/^[\w-]+(\.[\w-]+)+(\/\S*)?$/.test(raw)) return 'https://' + raw;
    return null;
  };
  const hasLink = dt => dt && [...dt.types].some(t => t === 'text/uri-list' || t === 'text/plain');
  for (const sel of ['#sidebar', '#tabstrip']) {
    const z = $(sel);
    if (!z) continue;
    z.addEventListener('dragover', e => {
      if (!hasLink(e.dataTransfer)) return;
      e.preventDefault();
      e.dataTransfer.dropEffect = 'copy';
      const tab = e.target.closest && e.target.closest('.tab');
      const t = tab && elTab.has(tab) ? tab : null;
      if (over !== t) { if (over) over.classList.remove('drop-after'); over = t; if (over) over.classList.add('drop-after'); }
      document.body.classList.add('bm-drop-ok');
    });
    z.addEventListener('dragleave', e => { if (!e.relatedTarget || !z.contains(e.relatedTarget)) clear(); });
    z.addEventListener('drop', e => {
      e.preventDefault();
      const t = over && elTab.get(over);
      clear();
      const u = urlOf(e.dataTransfer);
      lastLinkDrop = Date.now();
      if (u) newTab(u, t ? { active: true, after: t.id } : { active: true, end: true });
    });
  }
  // Fallen gelassene Links woanders in der Oberfläche nicht als Navigation behandeln
  addEventListener('dragover', e => { if (hasLink(e.dataTransfer)) e.preventDefault(); });
  addEventListener('drop', e => { e.preventDefault(); clear(); });
})();
addEventListener('pointercancel', e => endBmDrag(e, true));

// ====================================================================== Inhaltsbereich (Position der Chromium-Ansicht)

let ro = null;
function sendBounds() {
  if (S.screen !== 'browser' || document.body.classList.contains('side-anim')) return;   // Seitenleisten-Animation: Endgröße ist schon gesetzt
  const r = $('#content').getBoundingClientRect();
  send('bounds', { x: r.left, y: r.top, w: r.width, h: r.height, r: S.fs ? 0 : 12 });
}
function observeContent() {
  if (ro) return;
  ro = new ResizeObserver(() => sendBounds());
  ro.observe($('#content'));
  addEventListener('resize', () => requestAnimationFrame(sendBounds));
  requestAnimationFrame(sendBounds);
}

// Menüs liegen über der Webseite: dafür wird die Seite kurz als Bild eingefroren.
// Ablauf ohne Ruckeln: Bild einblenden → (bei Dialogen) weich unscharf werden → … → wieder scharf → echte Seite zurück.
const freezeOwners = new Set();
// Beim Drücken auf Knöpfe, Tabs oder Profil schon das Seitenfoto holen – bis zum Loslassen ist es fertig,
// das Menü erscheint dann ohne Verzögerung
// Menüs werden aus der live weiterlaufenden Seite ausgespart (siehe setHole). Damit ihre runden Ecken weich
// aussehen, liegt darunter ein Foto der Seite – schon beim Drücken aufgenommen, damit nichts wartet.
let preShot = null;
document.addEventListener('pointerdown', e => {
  if (e.button !== 0 && e.button !== 2) return;
  if (freezeState !== 'off' || S.screen !== 'browser') return;
  // Nur dort, wo gleich ein Menü aufgeht: Das Foto kostet den Host spürbar Zeit – bei Tabs, Zurück, Neu laden oder
  // dem Seitenleisten-Knopf würde es nur bremsen (ließ z. B. das Ausklappen der Seitenleiste ruckeln).
  const menuTarget = e.button === 2
    ? e.target.closest('#tablist, #strip-tabs, #bookmarkbar .bm')
    : e.target.closest('.tb-avatar, .side-foot button, .omni .o-btn, .ext-bar button, [data-menu]');
  if (!menuTarget) return;
  if (preShot && Date.now() - preShot.t < 400) return;
  preShot = { t: Date.now(), p: call('freeze', { dim: false, fmt: 'jpg' }).catch(() => null) };
  const ps = preShot;
  setTimeout(() => { if (preShot === ps) preShot = null; }, 1600);   // ungenutztes Foto freigeben
}, true);
// Winziges, weiches Abbild der Seite (72 px breit) – hochskaliert wirkt es unscharf, kostet aber nichts
function drawBlur(img) {
  const c = $('#shot-blur');
  if (!c || !img.naturalWidth) return;
  const w = 72, hh = Math.max(8, Math.round(72 * img.naturalHeight / img.naturalWidth));
  if (c.width !== w || c.height !== hh) { c.width = w; c.height = hh; }
  const g = c.getContext('2d');
  g.filter = 'blur(1.6px)';
  g.drawImage(img, -2, -2, w + 4, hh + 4);
}let freezeState = 'off', freezeJob = null, dimWanted = false, unfreezeTimer = 0;
const contentEl = $('#content');
function applyDim() { requestAnimationFrame(() => requestAnimationFrame(() => { if (dimWanted && freezeState === 'on') contentEl.classList.add('dim'); })); }
function freeze(owner, dim = false) {
  freezeOwners.add(owner);
  if (dim) dimWanted = true;
  if (freezeState === 'closing') { clearTimeout(unfreezeTimer); freezeState = 'on'; applyDim(); return Promise.resolve(); }
  if (freezeState === 'on') { applyDim(); return Promise.resolve(); }
  if (freezeState === 'pending') return freezeJob;
  freezeState = 'pending';
  freezeJob = (async () => {
    let img = null;
    // Foto, das schon beim Drücken der Maustaste aufgenommen wurde, direkt verwenden
    if (preShot && Date.now() - preShot.t < 900) { try { img = await preShot.p; } catch { /* egal */ } }
    preShot = null;
    if (!img) { try { img = await call('freeze', { dim }); } catch { /* egal */ } }
    if (!freezeOwners.size) { freezeState = 'off'; return; }
    const shot = $('#shot');
    if (img) {
      shot.src = img;
      try { await shot.decode(); } catch { /* egal */ }
      drawBlur(shot);
    } else shot.removeAttribute('src');
    contentEl.classList.add('frozen');
    // Erst wenn das Foto wirklich gezeichnet ist, die Seite wegschieben – sonst sieht man für ein Bild
    // weder Seite noch Foto (Flackern)
    await raf2();
    if (!freezeOwners.size) { contentEl.classList.remove('frozen'); freezeState = 'off'; return; }
    send('freeze-hide');
    freezeState = 'on';
    applyDim();
  })();
  return freezeJob;
}
// Foto hinter einem offenen Dialog neu aufnehmen (z. B. nachdem sich das Design geändert hat – die Startseite
// hat ihre Farben schon gewechselt, nur das Foto davor noch nicht)
let refreshTimer = 0;
function refreshShotSoon() {
  if (freezeState !== 'on') return;
  clearTimeout(refreshTimer);
  refreshTimer = setTimeout(async () => {
    if (freezeState !== 'on') return;
    let img = null;
    try { img = await call('freeze-shot'); } catch { /* egal */ }
    if (!img || freezeState !== 'on') return;
    const pre = new Image();
    pre.src = img;
    try { await pre.decode(); } catch { return; }
    const shot = $('#shot');
    shot.src = img;
    drawBlur(pre);
  }, 180);
}
async function unfreeze(owner, delay = 0) {
  freezeOwners.delete(owner);
  const hadDim = contentEl.classList.contains('dim');
  if (![...freezeOwners].some(o => o.startsWith('modal'))) { dimWanted = false; contentEl.classList.remove('dim'); }
  if (freezeOwners.size) return;
  if (freezeState === 'pending') await freezeJob;
  if (freezeOwners.size || freezeState !== 'on') return;
  freezeState = 'closing';
  unfreezeTimer = setTimeout(() => {
    if (freezeState !== 'closing') return;
    send('unfreeze');
    freezeState = 'off';
    setTimeout(() => { if (freezeState === 'off') { contentEl.classList.remove('frozen'); dropShot(); } }, 90);
  }, Math.max(delay, hadDim ? 200 : 0));
}
// Seitenfoto freigeben, sobald es nicht mehr zu sehen ist (spart mehrere MB in der Oberfläche)
function dropShot() {
  if (!contentEl.classList.contains('frozen') && !contentEl.classList.contains('under') && freezeState === 'off' && !holes.size) $('#shot').removeAttribute('src');
}

// ====================================================================== Menüs und Dialoge

const layer = $('#layer');
let overlay = null, closingTimer = 0;

// Aussparungen: Menüs und Vorschläge liegen über der live weiterlaufenden Webseite. Lunera schneidet dafür
// genau die Fläche des Menüs (mit runden Ecken) aus der Seite aus – kein Standbild, kein Tausch, kein Flackern.
const holes = new Map();
let holeRaf = 0, lastHoleSpec = '';
const holeRO = new ResizeObserver(() => queueHoles());
// zwei Bilder abwarten (mit Zeitgrenze, falls das Fenster gerade nicht zeichnet)
const raf2 = () => new Promise(r => { const t = setTimeout(r, 60); requestAnimationFrame(() => requestAnimationFrame(() => { clearTimeout(t); r(); })); });
function overlapsContent(el) {
  const a = el.getBoundingClientRect(), c = contentEl.getBoundingClientRect();
  return a.right > c.left && a.left < c.right && a.bottom > c.top && a.top < c.bottom;
}
function setHole(key, el) {
  const old = holes.get(key);
  if (old && old !== el) holeRO.unobserve(old);
  if (el) { holes.set(key, el); holeRO.observe(el); } else holes.delete(key);
  queueHoles(!el);   // Entfernen sofort, damit die Seite das Menü verdeckt, bevor es verschwindet
}
function queueHoles(now) {
  if (now) { cancelAnimationFrame(holeRaf); holeRaf = 0; flushHoles(); return; }
  if (!holeRaf) holeRaf = requestAnimationFrame(() => { holeRaf = 0; flushHoles(); });
}
function flushHoles() {
  const parts = [];
  // Liegt das Seitenfoto darunter, wird eckig ausgespart: die runden Menü-Ecken zeichnet dann die Oberfläche
  // kantengeglättet über dem Foto (Windows-Regionen selbst sind nicht geglättet)
  const square = contentEl.classList.contains('under');
  for (const el of holes.values()) {
    if (!el.isConnected || el.hidden) continue;
    const r = el.getBoundingClientRect();
    if (!r.width || !r.height) continue;
    const rad = square ? 0 : parseFloat(getComputedStyle(el).borderTopLeftRadius) || 0;
    parts.push([r.left, r.top, r.width, r.height, rad].map(v => v.toFixed(1)).join(','));
  }
  const s = parts.join(';');
  if (!s && contentEl.classList.contains('under')) {
    underJob++;
    setTimeout(() => { if (!holes.size) { contentEl.classList.remove('under'); dropShot(); } }, 140);
  }
  if (s === lastHoleSpec) return;
  lastHoleSpec = s;
  send('holes', { s });
}
// Foto der Seite unter die (noch verdeckte) Oberfläche legen – unsichtbar, bis ein Menü die Seite ausspart
let underJob = 0;
async function prepareUnder() {
  if (contentEl.classList.contains('under')) return true;
  const job = ++underJob;
  let img = null;
  if (preShot && Date.now() - preShot.t < 1500) { try { img = await preShot.p; } catch { /* egal */ } }
  preShot = null;
  if (!img) { try { img = await call('freeze', { dim: false, fmt: 'jpg' }); } catch { /* egal */ } }
  if (!img || job !== underJob) return false;
  const shot = $('#shot');
  shot.src = img;
  try { await shot.decode(); } catch { /* egal */ }
  if (job !== underJob) return false;
  contentEl.classList.add('under');
  return true;
}
// Menü über der Seite einblenden: erst fertig zeichnen (noch von der Seite verdeckt), dann aussparen
async function revealOverContent(key, el, stillWanted) {
  if (S.screen !== 'browser' || contentEl.classList.contains('frozen') || !overlapsContent(el)) return;
  el.classList.add('instant');
  await raf2();
  if (!stillWanted()) return;
  setHole(key, el);
  // Foto erst danach – das Menü wartet nicht darauf; ist es da, werden die Ecken weich
  if (await prepareUnder() && holes.size) { lastHoleSpec = ''; queueHoles(); }
}

function showLayer(...kids) {
  clearTimeout(closingTimer);
  layer.classList.remove('closing');
  layer.replaceChildren(...kids);
  layer.hidden = false;
}

async function openMenu(el, anchor, opt = {}) {
  closeOverlay(true);
  const owner = 'menu', token = {};
  overlay = { owner, token, onClose: opt.onClose };
  send('focus-ui');
  showLayer(h('div', { class: 'layer-dim', onmousedown: () => closeOverlay() }), el);
  const r = anchor && anchor.getBoundingClientRect ? anchor.getBoundingClientRect() : { left: anchor.x, right: anchor.x, top: anchor.y, bottom: anchor.y };
  const w = el.offsetWidth, hgt = el.offsetHeight;
  let x = opt.alignLeft ? r.left : r.right - w;
  let y = r.bottom + 6;
  if (opt.at) { x = r.left; y = r.top; }
  if (opt.above) y = r.top - hgt - 6;
  x = Math.max(8, Math.min(x, innerWidth - w - 8));
  if (y + hgt > innerHeight - 8) y = Math.max(8, (opt.at ? r.top : r.top - 6) - hgt);
  el.style.left = x + 'px';
  el.style.top = y + 'px';
  // Menü wächst aus der Ecke, an der es hängt
  el.style.transformOrigin = (x + w / 2 < r.left + (r.right - r.left) / 2 ? 'right ' : 'left ') + (y < r.top ? 'bottom' : 'top');
  const f = el.querySelector('input, .mi');
  if (f && f.tagName === 'INPUT') setTimeout(() => f.focus(), 20);
  revealOverContent('menu', el, () => overlay && overlay.token === token);
}

async function openPanel(el, opt = {}) {
  // Aus einem Menü heraus (z. B. ⋮ → Einstellungen): das Menü bleibt stehen, bis das Seitenfoto liegt –
  // sonst ist für einen Moment die echte Seite zu sehen (Flackern)
  const prev = overlay;
  let pre = false;
  if (prev && prev.owner === 'menu') {
    prev.handoff = true;
    pre = true;
    await freeze('modal-pre', true);
    if (overlay !== prev) { unfreeze('modal-pre'); return; }
  }
  closeOverlay(true);
  const owner = 'modal', token = {};
  const from = document.activeElement && document.activeElement !== document.body ? document.activeElement : null;
  overlay = { owner, token, onClose: opt.onClose, sticky: !!opt.sticky, from };
  dialogA11y(el);
  await freeze(owner, true);
  if (pre) unfreeze('modal-pre');
  if (!overlay || overlay.token !== token) return;
  send('focus-ui');
  // sticky (z. B. Einführung): Klick daneben schließt nicht – nur die eigenen Knöpfe
  showLayer(h('div', { class: 'layer-dim dimmed', onmousedown: () => { if (!(overlay && overlay.sticky)) closeOverlay(); } }), h('div', { class: 'panel-wrap' }, el));
  const f = el.querySelector('input:not([type=checkbox]):not([type=color])');
  if (f && opt.focus !== false) setTimeout(() => f.focus(), 30);
  else setTimeout(() => { if (overlay && overlay.token === token && !el.contains(document.activeElement)) el.focus(); }, 30);
}
let dialogSeq = 0;
function dialogA11y(el) {
  el.setAttribute('role', 'dialog');
  el.setAttribute('aria-modal', 'true');
  el.tabIndex = -1;
  const title = el.querySelector('h2, h1');
  if (title) { if (!title.id) title.id = 'dlg-title-' + (++dialogSeq); el.setAttribute('aria-labelledby', title.id); }
  el.addEventListener('keydown', e => {
    if (e.key !== 'Tab') return;
    const items = [...el.querySelectorAll('button, input, select, textarea, a[href], [tabindex]:not([tabindex="-1"])')].filter(x => !x.disabled && x.offsetParent !== null);
    if (!items.length) { e.preventDefault(); return; }
    const first = items[0], last = items[items.length - 1];
    if (e.shiftKey && (document.activeElement === first || document.activeElement === el)) { e.preventDefault(); last.focus(); }
    else if (!e.shiftKey && document.activeElement === last) { e.preventDefault(); first.focus(); }
  });
}

// Schließen: kurz ausblenden, dann erst die echte Seite zurückholen
function closeOverlay(instant = false) {
  if (!overlay) return;
  const o = overlay;
  overlay = null;
  S.menuZoom = null;
  if (holes.has('menu')) setHole('menu', null);
  const animate = !instant && !layer.hidden;
  unfreeze(o.owner, animate ? 150 : 0);
  if (o.onClose) o.onClose();
  if (o.from && o.from.isConnected && !overlay) { try { o.from.focus({ preventScroll: true }); } catch { /* egal */ } }
  clearTimeout(closingTimer);
  if (!animate) { layer.classList.remove('closing'); layer.hidden = true; layer.replaceChildren(); return; }
  layer.classList.add('closing');
  closingTimer = setTimeout(() => {
    layer.classList.remove('closing');
    if (!overlay) { layer.hidden = true; layer.replaceChildren(); }
  }, 150);
}
function mi(ic, label, kbd, fn, cls = '') {
  // Öffnet der Eintrag einen Dialog, übernimmt openPanel das Schließen des Menüs (ohne Flackern)
  return h('button', { class: 'mi ' + cls, type: 'button', onclick: () => {
    const o = overlay;
    fn();
    if (o && overlay === o && !o.handoff) closeOverlay();
  } }, icon(ic), h('span', null, label), kbd ? h('kbd', null, translate(kbd)) : null);
}
const msep = () => h('div', { class: 'msep' });

function themeSeg(onChange, compact = false) {
  const cur = themeChoice();
  return dragSeg(h('div', { class: 'segmented' }, [['system', 'Auto', 'monitor'], ['light', 'Hell', 'sun'], ['dark', 'Dunkel', 'moon']].map(([v, l, ic]) =>
    h('button', { type: 'button', class: (cur === v || (cur === 'tone' && v === mode())) ? 'active' : '', title: l, onclick: async e => {
      S.settings.theme = v;
      saveUser('settings', 100);
      applyTheme();
      e.currentTarget.parentElement.querySelectorAll('button').forEach(b => b.classList.toggle('active', b === e.currentTarget));
      if (onChange) onChange();
    } }, icon(ic), compact ? null : l))));
}

function mainMenu(anchor) {
  const t = activeTab();
  S.menuZoom = h('b', null, Math.round(((t && t.zoom) || 1) * 100) + ' %');
  const el = h('div', { class: 'menu main' },
    mi('plus', 'Neuer Tab', 'Strg+T', () => newTab(null, { active: true })),
    mi('window', 'Neues Fenster', 'Strg+N', () => send('new-window', { private: false })),
    mi('incognito', 'Neues privates Fenster', 'Strg+Umschalt+N', () => send('new-window', { private: true })),
    msep(),
    mi('history', 'Verlauf', 'Strg+H', () => openHistory()),
    mi('devices', 'Tabs von anderen Geräten', null, () => openDeviceTabs()),
    mi('star', 'Lesezeichen', 'Strg+Umschalt+O', () => openBookmarks()),
    mi('download', 'Downloads', 'Strg+J', () => dlMenu(btnDl)),
    mi('search', 'Auf der Seite suchen', 'Strg+F', () => openFind()),
    h('div', { class: 'mrow' }, h('span', { class: 'lbl' }, icon('zoom'), 'Zoom'),
      h('div', { class: 'zoomctl' }, iconBtn('minus', 'Verkleinern (Strg+-)', () => zoom(-1)), S.menuZoom, iconBtn('plus', 'Vergrößern (Strg++)', () => zoom(1)),
        iconBtn('expand', 'Vollbild (F11)', () => { closeOverlay(); send('win', { a: 'fullscreen' }); }))),
    mi('print', 'Drucken …', 'Strg+P', () => { if (t) send('print', { tab: t.id }); }),
    mi('sparkle', 'Werkzeuge', null, () => toolsMenu(btnMenu)),
    msep(),
    h('div', { class: 'mrow' }, h('span', { class: 'lbl' }, icon(mode() === 'dark' ? 'moon' : 'sun'), 'Erscheinungsbild'), themeSeg(() => closeOverlay(), true)),
    msep(),
    S.user && !S.user.guest ? mi('key', 'Mit Lunera Vault ausfüllen', 'Strg+Umschalt+L', () => fillMenu(btnKey.hidden ? btnMenu : btnKey)) : null,
    mi('vault', 'Lunera Vault öffnen', null, async () => { if (!(await call('open-lock'))) toast('Lunera Vault wurde nicht gefunden.', true); }),
    mi('settings', 'Einstellungen', 'Strg+,', () => openSettings()),
    mi('code', 'Entwicklertools', 'F12', () => { if (t) send('devtools', { tab: t.id }); }),
    msep(),
    mi('power', 'Lunera beenden', 'Strg+Umschalt+Q', () => send('quit')));
  openMenu(el, anchor);
}

async function profileMenu(anchor, fromSide) {
  const u = S.user;
  const a = u.guest ? { guest: true } : u;
  // weitere angemeldete Konten: ein Klick wechselt ohne Passwort (wie in Lunera Vault)
  const others = S.win && S.win.private ? [] : await signedInAccounts();
  const el = h('div', { class: 'menu' },
    h('div', { class: 'menu-head' }, u.guest ? userAvatar(a, 'md') : avatarEditBtn('md', () => { closeOverlay(true); profileDialog(); }),
      h('div', null, u.guest ? h('b', null, 'Gast') : h('b', { translate: 'no' }, displayName(u)), h('span', null, u.guest ? 'Privates Surfen ohne Konto' : u.username + ' · ' + scopeLabel(u.scope)))),
    msep(),
    others.length ? h('div', { class: 'menu-label' }, 'Angemeldete Konten') : null,
    ...others.map(o => h('button', { class: 'mi acct-mi', type: 'button', title: 'Zu diesem Konto wechseln', onclick: () => { closeOverlay(true); switchToAccount(o.key); } },
      userAvatar(o, 'sm'), h('span', { translate: 'no' }, displayName(o)), h('span', { class: 'acct-on', title: 'Angemeldet' }))),
    mi('plus', 'Konto hinzufügen', null, () => addAccount()),
    u.guest ? null : mi('logout', 'Abmelden', null, () => signOut(true), 'danger'));
  openMenu(el, anchor, fromSide ? { above: true, alignLeft: true } : {});
}
// Weiteres Konto anmelden – das aktuelle bleibt angemeldet und ist danach im Menü wählbar
async function addAccount() {
  closeOverlay(true);
  if (loginBusy || S.switching) return;
  if (!(await confirmMultiWindow())) return;
  S.switching = true;
  await flushForRelaunch();   // offene Änderungen sicher auf die Platte, bevor alle Fenster schließen
  send('restart');   // Anmeldebildschirm; „Abmelden“ wird dabei nicht ausgeführt
}

// Rechtsklick auf eine freie Stelle der Tab-Liste (Seitenleiste oder Tab-Leiste oben)
function tabListMenu(x, y) {
  const el = h('div', { class: 'menu' },
    mi('plus', 'Neuer Tab', 'Strg+T', () => newTab(null, { active: true, end: true })),
    mi('tabs', 'Neuer Ordner', null, async () => {
      const t = await newTab(null, { active: true, end: true });
      if (!t) return;
      const g = newGroupFor(t);
      // gleich benennen und Farbe wählen
      setTimeout(() => { const ge = groupEls.get(g.id); if (ge) groupMenu(g, ge.el); }, 80);
    }),
    mi('layers', 'Neuer Arbeitsbereich …', null, () => newWorkspace()),
    S.groups.length ? msep() : null,
    S.groups.length ? mi('down', 'Alle Ordner aufklappen', null, () => { for (const g of S.groups) g.collapsed = false; renderTabs(); saveSession(); }) : null,
    S.groups.length ? mi('up', 'Alle Ordner einklappen', null, () => { for (const g of S.groups) g.collapsed = true; renderTabs(); saveSession(); }) : null);
  openMenu(el, { x, y }, { at: true });
}
for (const sel of ['#tablist', '#strip-tabs', '#tabstrip .strip-rest']) {
  const box = document.querySelector(sel);
  if (box) box.addEventListener('contextmenu', e => {
    if (e.target.closest('.tab, .tab-group, button')) return;   // Tabs und Gruppen haben ihr eigenes Menü
    e.preventDefault();
    tabListMenu(e.clientX, e.clientY);
  });
}

function tabMenu(t, x, y) {
  const i = S.tabs.indexOf(t);
  const el = h('div', { class: 'menu' },
    mi('plus', 'Neuer Tab daneben', null, () => newTab(null, { active: true, after: t.id, group: t.pinned ? null : t.group })),
    mi('reload', 'Neu laden', 'Strg+R', () => { t.crashed = false; send('reload', { tab: t.id }); }),
    mi('copy', 'Tab duplizieren', null, () => newTab(t.url, { active: true, after: t.id, group: t.pinned ? null : t.group })),
    mi('pin', t.pinned ? 'Tab lösen' : 'Tab anheften', null, () => togglePin(t)),
    !t.virtual && t.id !== S.active && !S.split ? mi('split', 'Neben dem aktiven Tab zeigen', null, () => startSplitWith(activeTab(), t)) : null,
    S.split && (S.split.a === t.id || S.split.b === t.id) ? mi('split', 'Geteilte Ansicht beenden', null, () => endSplit()) : null,
    mi('layers', 'Neuer Arbeitsbereich …', null, () => newWorkspace()),
    wsList().length && !t.pinned ? h('div', { class: 'menu-label' }, 'In Arbeitsbereich verschieben') : null,
    wsList().length && !t.pinned ? [{ id: null, name: translate('Ohne Arbeitsbereich'), color: null }, ...wsList()].filter(w => (w.id || null) !== wsOf(t)).map(w => h('button', { class: 'mi', type: 'button', onclick: () => { closeOverlay(); t.ws = w.id; if (t.id === S.active) { const v = visibleTabs().filter(x => x !== t && !x.pinned); if (v.length) activate(v[v.length - 1].id); else newTab(null, { active: true }); } renderTabs(); saveSession(); } }, h('span', { class: 'gdot', style: '--gc:' + (w.color ? groupColor(w.color) : 'var(--text-2)') }), h('span', { translate: 'no' }, w.name))) : null,
    msep(),
    mi('tabs', 'Zu neuem Ordner hinzufügen', null, () => { const g = newGroupFor(t); setTimeout(() => { const el = groupEls.get(g.id); if (el) groupMenu(g, el.el); }, 60); }),
    S.groups.filter(g => g.id !== t.group).map(g => h('button', { class: 'mi', type: 'button', onclick: () => { closeOverlay(); addToGroup(t, g); } },
      h('span', { class: 'gdot', style: '--gc:' + groupColor(g.color) }), h('span', null, 'Zu „' + (g.name || 'Ordner') + '“ hinzufügen'))),
    t.group ? mi('x', 'Aus Ordner entfernen', null, () => removeFromGroup(t)) : null,
    msep(),
    mi(t.muted ? 'volume' : 'mute', t.muted ? 'Ton einschalten' : 'Tab stummschalten', null, () => send('mute', { tab: t.id })),
    mi('external', 'Adresse kopieren', null, () => { navigator.clipboard.writeText(t.pendingUrl || t.url).then(() => toast('Adresse kopiert')); }),
    msep(),
    mi('x', 'Tab schließen', 'Strg+W', () => closeTabAnimated(t.id)),
    mi('x', 'Andere Tabs schließen', null, () => closeTabsAnimated(S.tabs.filter(o => o !== t && !o.pinned).map(o => o.id))),
    mi('down', S.settings.layout === 'horizontal' ? 'Tabs rechts schließen' : 'Tabs darunter schließen', null, () => closeTabsAnimated(S.tabs.slice(i + 1).filter(o => !o.pinned).map(o => o.id))),
    S.closed.length ? mi('history', 'Geschlossenen Tab wieder öffnen', 'Strg+Umschalt+T', () => reopenClosed()) : null);
  openMenu(el, { x, y }, { at: true });
}

function bookmarkMenu(b, x, y) {
  const el = h('div', { class: 'menu' },
    mi('external', 'In neuem Tab öffnen', null, () => newTab(b.url, { active: true, after: S.active })),
    mi('window', 'In neuem Fenster öffnen', null, () => send('new-window', { url: b.url })),
    mi('star', 'Lesezeichen bearbeiten …', null, () => openBookmarks()),
    mi('trash', 'Entfernen', null, () => { S.bookmarks = S.bookmarks.filter(x => x !== b); saveUser('bookmarks', 100, { allowShrink: true }); renderBookmarkBar(); renderToolbarState(); pushNewtabs(); }, 'danger'));
  openMenu(el, { x, y }, { at: true });
}

// „Logo ausblenden“ gilt auch für Logo und Schriftzug oben in der Seitenleiste
function applyLogoPref() {
  document.body.classList.toggle('no-logo', !!S.settings && S.settings.showLogo === false);
  // Zeichen oben links in der Leiste: Standard aus (eigene Einstellung)
  document.body.classList.toggle('no-side-logo', !(S.settings && S.settings.sideLogo === true));
}

// Schutz pro Website: Liste der Hostnamen (ohne „www.“), auf denen Werbung und Tracker nicht blockiert werden
function shieldSite(url) { return (hostOf(url) || '').toLowerCase().replace(/^www\./, ''); }
const SHIELD_MODES = [['off', 'Aus'], ['mild', 'Sanft'], ['normal', 'Normal'], ['strict', 'Streng']];
const SHIELD_INFO = {
  off: 'Nichts wird blockiert.',
  mild: 'Nur Werbung wird blockiert, Tracker nicht. Am wenigsten Probleme mit Websites.',
  normal: 'Werbung und Tracker werden blockiert.',
  strict: 'Zusätzlich Köderdateien und allgemeine Werbeflächen. Kann einzelne Websites stören.'
};
// Einstellungen des Werbeblockers (fehlende Felder ergänzen; alte Liste „shieldOff“ wird zu Regeln „aus“)
var shieldOwn = false;   // var: shieldCfg kann schon beim Start (applyTheme) vor dieser Zeile laufen
function shieldCfg() {
  const d = { mode: 'normal', ads: true, trackers: true, yt: true, cosmetic: true, auto: true, sites: {}, autoSites: {} };
  let c = S.settings.shield;
  let fresh = false;
  if (!shieldOwn || !c || typeof c !== 'object') { c = S.settings.shield = Object.assign({}, d, c && typeof c === 'object' ? JSON.parse(JSON.stringify(c)) : {}); shieldOwn = fresh = true; }
  if (!c.sites || typeof c.sites !== 'object') c.sites = {};
  if (!c.autoSites || typeof c.autoSites !== 'object') c.autoSites = {};
  if (fresh) for (const s of S.settings.shieldOff || []) if (!c.sites[s]) c.sites[s] = 'off';
  return c;
}
// Stärke für eine Adresse (eigene Regel der Website oder einer übergeordneten Domain, sonst die allgemeine Stärke)
function shieldRuleHost(h) {
  const c = shieldCfg();
  for (let x = h; x; x = x.includes('.') ? x.slice(x.indexOf('.') + 1) : '') if (c.sites[x]) return x;
  return null;
}
function shieldModeFor(url) {
  const c = shieldCfg(), r = shieldRuleHost(shieldSite(url));
  return r ? c.sites[r] : c.mode;
}
function shieldOffFor(url) { return !!shieldSite(url) && shieldModeFor(url) === 'off'; }
// speichern, an Lunera senden; „shieldOff“ bleibt als Liste der Websites ohne Schutz erhalten (Linux und ältere Fassungen)
function saveShield(reloadTab) {
  const c = shieldCfg();
  S.settings.shieldOff = Object.keys(c.sites).filter(s => c.sites[s] === 'off');
  if (window.__lumenShieldSave) window.__lumenShieldSave(c);   // Gecko: Lunera Schutz liest die Prefs lumen.shield.*
  saveUser('settings', 100);
  applyTheme();
  renderToolbarState();
  if (reloadTab) setTimeout(() => reload(false), 150);   // erst nach dem Umschalten im Hintergrund neu laden
}
// Stärke nur für eine Website ('' = wie überall)
function setShieldSite(site, mode, reloadTab) {
  const c = shieldCfg();
  if (!site) return;
  const r = shieldRuleHost(site);
  if (r && r !== site) delete c.sites[r];
  if (mode) c.sites[site] = mode; else delete c.sites[site];
  delete c.autoSites[site];
  saveShield(reloadTab);
}
function setShieldFor(url, on) {
  const s = shieldSite(url);
  setShieldSite(s, on ? '' : 'off', true);
  toast(translate('Schutz für') + ' ' + s + ' ' + translate(on ? 'wieder eingeschaltet' : 'ausgeschaltet'));
}
function shieldModeLabel(m) { const x = SHIELD_MODES.find(e => e[0] === m); return translate(x ? x[1] : 'Normal'); }
// Lunera hat eine kaputte Seite erkannt und den Schutz für die Website gelockert (Regel speichern, Hinweis mit Rückgängig)
function onShieldAuto(m) {
  const c = shieldCfg();
  if (!m || !m.site) return;
  c.sites[m.site] = m.mode;
  c.autoSites[m.site] = { prev: m.prev, reason: m.reason, t: Date.now() };
  saveShield(false);
  const why = translate(m.reason === 'wall' ? 'Die Seite zeigte eine Sperre gegen Werbeblocker.' : 'Die Seite blieb leer.');
  const el = h('div', { class: 'toast' }, icon('shield'),
    h('span', null, translate('Schutz automatisch gelockert') + ': ' + m.site + ' → ' + shieldModeLabel(m.mode) + '. ' + why),
    h('button', { class: 'btn btn-sm', type: 'button', style: 'margin-left:10px', onclick: () => {
      el.remove();
      c.sites[m.site] = m.prev;
      delete c.autoSites[m.site];
      if (m.prev === c.mode) delete c.sites[m.site];
      saveShield(true);
    } }, translate('Rückgängig')));
  $('#toast').append(el);
  setTimeout(() => { el.classList.add('out'); setTimeout(() => el.remove(), 220); }, 9000);
}

function shieldMenu(anchor) {
  const t = activeTab();
  const site = t ? shieldSite(t.url) : '';
  const own = site ? shieldRuleHost(site) : null, mode = t ? shieldModeFor(t.url) : 'normal', off = mode === 'off';
  const c = shieldCfg(), auto = own && c.autoSites[own];
  const el = h('div', { class: 'menu', style: 'max-width:360px' },
    h('div', { class: 'menu-head' }, h('span', { class: 'letter' }, icon(off ? 'shield' : 'shieldCheck')),
      h('div', null, h('b', null, translate('Schutz für') + ' ' + (t ? hostOf(t.url) : '')),
        h('span', null, off ? translate('Ausgeschaltet, hier wird nichts blockiert') : shieldModeLabel(mode) + ': ' + (t ? t.blocked : 0) + ' ' + translate('Anfragen blockiert')))),
    msep(),
    h('div', { class: 'mrow', style: 'display:flex;flex-direction:column;align-items:stretch;gap:8px' },
      h('span', null, translate('Stärke für diese Website')),
      seg([['', 'Wie überall'], ...SHIELD_MODES], own ? c.sites[own] : '', v => { closeOverlay(); if (site) setShieldSite(site, v, true); })),
    h('div', { class: 'mrow', style: 'color:var(--text-2);font-size:12.5px;line-height:1.45' },
      auto ? translate('Automatisch gelockert, weil die Seite sonst nicht richtig lud.')
        : translate('Lädt eine Seite nicht richtig, stelle hier nur für diese Website eine sanftere Stärke ein. Alle anderen Websites bleiben wie eingestellt.')),
    mi('settings', 'Werbeblocker einstellen …', null, () => { closeOverlay(); openSettings(); }),
    mi('chart', 'Schutzbericht exportieren …', null, () => exportShieldReport()),
    mi('reload', 'Seite neu laden', null, () => reload(false)));
  openMenu(el, anchor);
}

// Abschnitt „Werbeblocker“ in den Einstellungen
// Öffentliche Ausgabe: Werbeblocker ist das mitgelieferte uBlock Origin
function updateRow() {
  const U = window.__lumenUpdate;
  if (!U) return null;
  const info = h('span', null, '');
  const btn = h('button', { class: 'btn btn-sm', type: 'button' }, '');
  const row = h('div', { class: 'srow' }, h('div', { class: 'txt' }, h('b', null, 'Updates'), info), btn);
  const VIEW = {
    idle: ['', 'Suchen', () => U.check()],
    checking: ['Sucht …'],
    current: ['Lunera ist aktuell.', 'Suchen', () => U.check()],
    available: U.newer ? [() => translate('Version %s ist da.').replace('%s', U.newer()), 'Zur Download-Seite', () => U.openPage()]
      : ['Eine neue Version ist verfügbar.', 'Herunterladen', () => U.download()],
    loading: ['Das Update wird geladen …'],
    ready: ['Das Update ist bereit und wird beim Neustart eingerichtet.', 'Neu starten', () => U.restart()],
    error: ['Die Suche nach Updates ist fehlgeschlagen.', 'Erneut versuchen', () => U.check()],
    off: ['Updates sind hier nicht verfügbar.']
  };
  const show = s => {
    const [text, label, fn] = VIEW[s] || VIEW.idle;
    info.textContent = typeof text === 'function' ? text() : text ? translate(text) : '';
    info.hidden = !text;
    btn.hidden = !label;
    btn.textContent = label ? translate(label) : '';
    btn.onclick = fn || null;
  };
  show(U.state());
  U.onChange(s => { if (row.isConnected) show(s); });
  return row;
}

function uboSettings() {
  const open = async () => { if (!(await call('ubo-options'))) toast('uBlock Origin ist ausgeschaltet oder nicht installiert.', true); };
  const info = h('span', { hidden: true }, translate('uBlock Origin ist nicht installiert.'));
  const filt = h('button', { class: 'btn btn-sm', type: 'button', onclick: open }, 'Filter anpassen …');
  const sw = switchEl(true, v => Promise.resolve(call('ubo-set', { on: v })).then(show).catch(e => { toast(e.message || String(e), true); Promise.resolve(call('ubo-state')).then(show); }));
  const cb = sw.querySelector('input');
  cb.setAttribute('aria-label', translate('Werbung blockieren'));
  const filtRow = srow('Filter', 'uBlock Origin', filt);
  const again = h('button', { class: 'btn btn-sm', type: 'button', hidden: true, onclick: () => {
    again.disabled = true;
    Promise.resolve(call('ubo-install')).then(show).catch(e => toast(e.message || String(e), true)).finally(() => { again.disabled = false; });
  } }, 'Wieder installieren');
  function show(r) {
    if (!r) return;
    cb.disabled = !r.installed;
    cb.checked = !!r.on;
    sw.hidden = !r.installed && !!r.canInstall;
    again.hidden = !sw.hidden;
    filtRow.hidden = !r.on;
    info.hidden = !!r.installed;
  }
  Promise.resolve(call('ubo-state')).then(show).catch(() => {});
  window.__lumenUboView = r => { if (sw.isConnected) show(r); };
  const rows = [
    h('div', { class: 'sec-title' }, 'Werbung und Tracker'),
    h('div', { class: 'srow' }, h('div', { class: 'txt' }, h('b', null, 'Werbung blockieren'), info), again, sw)
  ];
  rows.filtRow = filtRow;
  return rows;
}

function shieldSettings() {
  if (!PRIVAT) return uboSettings();
  const c = shieldCfg();
  if (c.ads === false || c.trackers === false || c.cosmetic === false) { c.ads = c.trackers = c.cosmetic = true; saveShield(false); }
  if (c.mode === 'off') { c.mode = 'normal'; saveShield(false); S.settings.adblock = false; saveUser('settings', 150); }
  const info = h('span', null, translate(SHIELD_INFO[c.mode] || ''));
  const list = h('div', { class: 'shield-sites', style: 'width:100%;margin-top:8px' });
  const set = (k, v, rl) => { c[k] = v; saveShield(rl); };
  function renderList() {
    const keys = Object.keys(c.sites).sort();
    list.replaceChildren(...(keys.length ? keys.map(s => h('div', { class: 'shield-site', style: 'display:flex;align-items:center;gap:10px;padding:6px 0;border-top:1px solid var(--lp-edge, var(--glass-edge))' },
      h('b', { translate: 'no', style: 'flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap' }, s),
      c.autoSites[s] ? h('span', { class: 'shield-auto', style: 'font-size:12px;color:var(--text-2)' }, translate('automatisch gelockert')) : null,
      selectEl(SHIELD_MODES, c.sites[s], v => { c.sites[s] = v; delete c.autoSites[s]; saveShield(false); renderList(); }),
      h('button', { class: 'btn btn-sm', type: 'button', title: translate('Regel entfernen'), onclick: () => { delete c.sites[s]; delete c.autoSites[s]; saveShield(false); renderList(); } }, icon('x'))))
      : [h('div', { class: 'hint' }, translate('Keine eigenen Regeln.'))]));
  }
  renderList();
  const inp = h('input', { class: 'input', placeholder: translate('Website eingeben'), style: 'flex:1;min-width:160px' });
  let newMode = 'off';
  const add = () => {
    const s = (inp.value || '').trim().toLowerCase().replace(/^[a-z]+:\/\//, '').replace(/[\/?#].*$/, '').replace(/^www\./, '');
    if (!/^[a-z0-9.-]+\.[a-z]{2,}$/.test(s)) { toast(translate('Bitte eine gültige Website eingeben.'), true); return; }
    c.sites[s] = newMode; delete c.autoSites[s]; inp.value = ''; saveShield(false); renderList();
  };
  inp.addEventListener('keydown', e => { if (e.key === 'Enter') add(); });
  // Welcher Blocker: Lunera (eingebaut) oder ein erkannter Werbeblocker (mitgeliefert oder selbst installiert, z. B.
  // uBlock Origin, AdGuard, Adblock Plus). Mit echtem Logo der Erweiterung; wird sie entfernt, blockiert wieder Lunera.
  const engInfo = h('span', null, '');
  const engBox = h('div', { class: 'row', style: 'gap:8px;flex-wrap:wrap;align-items:center' });
  const engRow = h('div', { class: 'srow srow-stack', hidden: true }, h('div', { class: 'txt' }, h('b', null, 'Welcher Werbeblocker'), engInfo), engBox);
  const lumenRows = [];
  let engAvail = false;
  const engLabel = o => h('span', { class: 'eng-opt' },
    o.id === 'lumen' ? h('span', { class: 'eng-ic', html: logoSvg(16) }) : h('span', { class: 'eng-ic' }, o.icon ? h('img', { src: o.icon, alt: '' }) : icon('puzzle')),
    o.id === 'lumen' ? translate('Lunera (eingebaut)') : h('span', { translate: 'no' }, o.name));
  const showEngine = r => {
    if (!r) return;
    engAvail = !!r.available;
    engRow.hidden = !r.available || S.settings.adblock === false;
    const opts = r.options || [{ id: 'lumen', name: 'Lunera' }];
    const ext = r.active !== 'lumen';
    lumenRows.forEach(x => { x.style.display = ext ? 'none' : ''; });
    const nameOf = id => { const o = opts.find(x => x.id === id); return o ? o.name : ''; };
    // weitere erkannte Werbeblocker, die gerade auch laufen (dann wird doppelt blockiert)
    const others = (r.alsoActive || []).filter(n => n && n !== nameOf(r.active));
    let msg = ext ? translate('{name} blockiert. Einstellungen über das Symbol bei den Erweiterungen. Luneras eigener Blocker ist aus.').replace('{name}', nameOf(r.active))
      : '';
    if (others.length) msg += (msg ? ' ' : '') + translate('Ebenfalls aktiv, dadurch wird doppelt blockiert:') + ' ' + others.join(', ');
    engInfo.textContent = msg;
    engBox.replaceChildren(opts.length > 1 ? seg(opts.map(o => [o.id, engLabel(o)]), opts.some(o => o.id === r.saved) ? r.saved : 'lumen',
      v => Promise.resolve(call('shield-engine', { set: v })).then(showEngine).catch(e => toast(e.message || String(e), true))) : engLabel(opts[0]));
  };
  Promise.resolve(call('shield-engine', {})).then(showEngine).catch(() => {});
  // Erweiterung hinzugefuegt oder entfernt, waehrend die Seite offen ist
  window.__lumenEngineView = r => { if (engRow.isConnected) showEngine(r); };
  const lumenOnly = el => { lumenRows.push(el); return el; };
  const offHide = () => { const on = S.settings.adblock !== false; rows.slice(2).forEach(x => { x.hidden = !on || (x === engRow && !engAvail); }); };
  const rows = [
    h('div', { class: 'sec-title' }, 'Werbung und Tracker'),
    srow('Werbung blockieren', null, switchEl(S.settings.adblock !== false, v => { S.settings.adblock = v; saveUser('settings', 150); offHide(); })),
    engRow,
    lumenOnly(h('div', { class: 'srow srow-stack' }, h('div', { class: 'txt' }, h('b', null, 'Stärke'), info),
      seg(SHIELD_MODES.filter(m => m[0] !== 'off'), c.mode, v => { set('mode', v, true); info.textContent = translate(SHIELD_INFO[v] || ''); }))),
    srow('Werbung in Videos blockieren', 'Vor und in Videos.', switchEl(c.yt !== false, v => set('yt', v, false))),
    srow('Bei kaputten Seiten lockern', 'Lädt eine Seite wegen des Blockers nicht, wird er nur dort gelockert.',
      switchEl(c.auto !== false, v => set('auto', v, false))),
    h('div', { class: 'srow srow-stack' }, h('div', { class: 'txt' }, h('b', null, 'Eigene Regeln je Website')),
      list,
      h('div', { class: 'row', style: 'gap:8px;flex-wrap:wrap;margin-top:8px' }, inp,
        selectEl(SHIELD_MODES, newMode, v => { newMode = v; }),
        h('button', { class: 'btn btn-sm', type: 'button', onclick: add }, icon('plus'), 'Hinzufügen')))
  ];
  rows.slice(4).forEach(lumenOnly);
  offHide();
  return rows;
}

function switchEl(on, onChange) {
  const cb = h('input', { type: 'checkbox', role: 'switch', checked: on, onchange: () => onChange(cb.checked) });
  return dragSwitch(h('label', { class: 'switch' }, cb, h('span', { class: 'track' }), h('span', { class: 'knob' })), cb);
}

// ---------------------------------------------------------------- Downloads (eigenes Menü statt Chromium-Fenster)

S.downloads = [];
const dlRing = h('span', { class: 'dl-ring', html: '<svg viewBox="0 0 36 36"><circle cx="18" cy="18" r="15.5"/></svg>' });
const btnDl = h('button', { class: 'icon-btn dl-btn', type: 'button', title: 'Downloads (Strg+J)', 'data-menu': '', onclick: e => dlMenu(e.currentTarget) }, icon('download'), dlRing);
let dlList = null;

function fmtBytes(n) {
  if (!(n >= 0)) return '';
  const u = ['B', 'KB', 'MB', 'GB'];
  let i = 0;
  while (n >= 1024 && i < u.length - 1) { n /= 1024; i++; }
  return (i ? n.toFixed(n < 10 ? 1 : 0) : n) + ' ' + u[i];
}

function onDownload(m) {
  let d = S.downloads.find(x => x.id === m.id && !x.old);
  if (!d) {
    // sid: dauerhafte Kennung zum Zusammenführen (die Nummer id vergibt das Programm pro Sitzung neu)
    d = { id: m.id, t: Date.now(), sid: 'd' + Date.now().toString(36) + Math.random().toString(36).slice(2, 7) };
    S.downloads.unshift(d);
    if (m.started) {
      toast('Download gestartet: ' + (m.file || 'Datei'), false, 'download');
      btnDl.classList.remove('bump'); void btnDl.offsetWidth; btnDl.classList.add('bump');
    }
  }
  const prev = d.received || 0, prevT = d.at || Date.now();
  Object.assign(d, { file: m.file, path: m.path, url: m.url, received: m.received, total: m.total, state: m.state, canResume: m.canResume, paused: m.paused, reason: m.reason });
  const now = Date.now();
  if (now - prevT > 200) { d.speed = Math.max(0, (m.received - prev) / ((now - prevT) / 1000)); d.at = now; } else if (!d.at) d.at = now;
  if (m.state === 'done' && !d.saved) { d.saved = true; toast('Fertig: ' + (m.file || 'Datei'), false, 'check'); }
  if (m.state !== 'running') saveDownloads();
  renderDlButton();
  if (dlList && dlList.isConnected) renderDlList();
}

// gespeichert wird beim Auslösen (downloadsForSave); opt.replace: Liste wurde vom Benutzer geleert
function saveDownloads(opt = {}) {
  saveUser('downloads', 500, opt.replace ? { replace: true, allowShrink: true } : {});
}

function renderDlButton() {
  const running = S.downloads.filter(d => !d.old && d.state === 'running' && !d.paused);
  btnDl.classList.toggle('active', running.length > 0);
  btnDl.classList.toggle('idle', !S.downloads.length);   // minimal: ohne Downloads unsichtbar (Strg+J und ⋮ gehen weiter)
  let rec = 0, tot = 0;
  for (const d of running) { if (d.total > 0) { rec += d.received; tot += d.total; } }
  const p = tot > 0 ? rec / tot : 0.15;
  const c = dlRing.querySelector('circle');
  c.style.strokeDasharray = (2 * Math.PI * 15.5).toFixed(1);
  c.style.strokeDashoffset = ((1 - p) * 2 * Math.PI * 15.5).toFixed(1);
  dlRing.classList.toggle('spin-ring', running.length > 0 && tot === 0);
}

function dlRow(d) {
  const done = d.state === 'done', running = d.state === 'running' && !d.paused, paused = !!d.paused && !d.old;
  const failed = d.state === 'interrupted' && !paused;
  const pct = d.total > 0 ? Math.min(100, d.received / d.total * 100) : (done ? 100 : 0);
  let sub;
  if (done) sub = fmtBytes(d.total > 0 ? d.total : d.received) + ' · ' + (hostOf(d.url) || 'fertig');
  else if (running) sub = fmtBytes(d.received) + (d.total > 0 ? ' von ' + fmtBytes(d.total) : '') + (d.speed ? ' · ' + fmtBytes(d.speed) + '/s' : '');
  else if (paused) sub = 'Angehalten · ' + fmtBytes(d.received) + (d.total > 0 ? ' von ' + fmtBytes(d.total) : '');
  else sub = d.reason === 'UserCanceled' ? 'Abgebrochen' : 'Fehlgeschlagen';
  return h('div', { class: 'dl-item' + (failed ? ' failed' : ''), title: d.path || '' },
    h('span', { class: 'dl-file' }, icon(done ? 'check' : failed ? 'warn' : 'download')),
    h('div', { class: 'meta', onclick: () => { if (done) send('dl-open', { path: d.path }); } },
      h('b', { translate: 'no' }, d.file || 'Datei'),
      h('span', null, sub),
      running || paused ? h('div', { class: 'dl-bar' + (d.total > 0 ? '' : ' unknown') }, h('i', { style: 'width:' + pct.toFixed(1) + '%' })) : null),
    running && !d.old ? iconBtn('pause', 'Anhalten', () => send('dl-pause', { dl: d.id })) : null,
    paused && d.canResume ? iconBtn('play', 'Fortsetzen', () => send('dl-resume', { dl: d.id })) : null,
    (running || paused) && !d.old ? iconBtn('x', 'Abbrechen', () => send('dl-cancel', { dl: d.id })) : null,
    done ? iconBtn('folder', 'Im Ordner anzeigen', () => send('dl-folder', { path: d.path })) : null);
}

function renderDlList() {
  const list = S.downloads.slice(0, 30);
  if (dlHead) {
    const running = list.filter(d => d.state === 'running' && !d.paused && !d.old).length;
    dlHead.textContent = running ? (running === 1 ? '1 Download läuft' : running + ' Downloads laufen') : list.length ? 'Geprüft von Microsoft Defender SmartScreen' : 'Heruntergeladene Dateien erscheinen hier';
  }
  if (!list.length) {
    fill(dlList, h('div', { class: 'ext-empty' },
      h('span', { class: 'ext-empty-ic' }, icon('download')),
      h('b', null, 'Noch keine Downloads'),
      h('span', null, 'Jede Datei wird beim Herunterladen von Microsoft Defender SmartScreen geprüft.'),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => { closeOverlay(); send('dl-folder', { path: '' }); } }, icon('folder'), 'Download-Ordner öffnen')));
    return;
  }
  fill(dlList, h('div', { class: 'ext-list' }, list.map(dlRow)));
}

let dlHead = null;
function dlMenu(anchor) {
  dlList = h('div');
  dlHead = h('span');
  renderDlList();
  const any = S.downloads.length > 0;
  openMenu(h('div', { class: 'menu ext-menu' },
    h('div', { class: 'ext-head' },
      h('div', { class: 'ext-head-txt' }, h('b', null, 'Downloads'), dlHead),
      iconBtn('folder', 'Download-Ordner öffnen', () => { closeOverlay(); send('dl-folder', { path: '' }); })),
    dlList,
    any ? [msep(), mi('trash', 'Liste leeren', null, () => { S.downloads = S.downloads.filter(d => d.state === 'running' && !d.old); saveDownloads({ replace: true }); renderDlButton(); })] : null), anchor);
}

// ---------------------------------------------------------------- Erweiterungen in der Leiste

const extBar = h('div', { class: 'ext-bar nodrag' });
const btnExt = iconBtn('puzzle', 'Erweiterungen', e => extMenu(e.currentTarget));
btnExt.dataset.menu = '';
S.exts = [];

// Eingebaute Microsoft-Teile der Engine (Zwischenablage, PDF-Anzeige) sind keine echten Erweiterungen – ausblenden
const userExt = x => !/^Microsoft\b.*(Clipboard|PDF)/i.test(x.name || '');
async function loadExts() {
  // Einmal pro Fenster abgleichen: Erweiterungen gelten für alle Lunera-Konten
  if (!S.extSynced) {
    S.extSynced = true;
    try {
      const r = await call('ext-sync');
      // Erweiterung wurde auf Luneras eigene Kopie umgestellt (neue ID): angepinnte Symbole mitnehmen
      const mv = r && r.moved;
      if (mv && Object.keys(mv).length && Array.isArray(S.settings.pinnedExt)) {
        const next = S.settings.pinnedExt.map(id => mv[id] || id);
        if (next.join() !== S.settings.pinnedExt.join()) { S.settings.pinnedExt = [...new Set(next)]; saveUser('settings', 150); }
      }
    } catch { /* egal */ }
  }
  S.extError = null;
  try { S.exts = (await call('ext-list') || []).filter(userExt); } catch (e) { S.exts = []; S.extError = e.message || 'Erweiterungen konnten nicht gelesen werden'; }
  renderExtBar();
}
const isPinned = id => (S.settings.pinnedExt || []).includes(id);
function pinExt(id, on) {
  const list = (S.settings.pinnedExt || []).filter(x => x !== id);
  if (on) list.push(id);
  S.settings.pinnedExt = list;
  saveUser('settings', 150);
  renderExtBar();
}
function extIcon(x) {
  return h('span', { class: 'ext-ic' }, x.icon ? h('img', { src: x.icon, alt: '' }) : icon('puzzle'));
}
function renderExtBar() {
  btnExt.classList.toggle('idle', !S.exts.length);   // minimal: ohne Erweiterungen unsichtbar (⋮ → Erweiterungen)
  const pinned = (S.settings.pinnedExt || []).map(id => S.exts.find(x => x.id === id)).filter(x => x && x.enabled);
  fill(extBar, pinned.map(x => h('button', {
    class: 'icon-btn ext-btn', type: 'button', title: x.name,
    onclick: e => openExt(x, e.currentTarget),
    oncontextmenu: e => { e.preventDefault(); extItemMenu(x, e.currentTarget); }
  }, extIcon(x))));
}
// Fenster der Erweiterung direkt unter ihrem Symbol öffnen
async function openExt(x, anchor) {
  closeOverlay(true);
  if (x.missing) { toast('„' + x.name + '“ wurde nicht gefunden – der Ordner wurde verschoben oder gelöscht. Bitte die Erweiterung neu laden.', true, 'puzzle'); return; }
  if (!x.popup) {
    if (x.options) { const url = await call('ext-options', { ext: x.id }); if (url) { newTab(url, { active: true, after: S.active }); return; } }
    toast('„' + x.name + '“ hat kein eigenes Fenster – sie arbeitet im Hintergrund.', false, 'puzzle');
    return;
  }
  const r = (anchor && anchor.isConnected ? anchor : btnExt).getBoundingClientRect();
  send('ext-open', { ext: x.id, x: r.left, y: r.top, w: r.width, h: r.height });
}
async function extOptions(x) {
  const url = await call('ext-options', { ext: x.id });
  if (url) newTab(url, { active: true, after: S.active }); else toast('Diese Erweiterung hat keine Optionen.', false, 'puzzle');
}
function extItemMenu(x, anchor) {
  openMenu(h('div', { class: 'menu' },
    h('div', { class: 'menu-head' }, extIcon(x), h('div', null, h('b', null, x.name))),
    msep(),
    x.popup ? mi('external', 'Öffnen', null, () => openExt(x, anchor)) : null,
    x.options ? mi('settings', 'Optionen', null, () => extOptions(x)) : null,
    mi('pin', isPinned(x.id) ? 'Aus der Leiste lösen' : 'In der Leiste anpinnen', null, () => pinExt(x.id, !isPinned(x.id)))), anchor);
}
async function addExtension() {
  try { const n = await call('ext-add'); if (n) { toast('„' + n + '“ ist jetzt in allen deinen Lunera-Konten', false, 'puzzle'); await loadExts(); } }
  catch (e) { toast(e.message, true); }
}

async function extMenu(anchor) {
  await loadExts();
  const list = S.exts;
  const pinBtn = x => h('button', {
    class: 'icon-btn pin' + (isPinned(x.id) ? ' on' : ''), type: 'button', title: isPinned(x.id) ? 'Aus der Leiste lösen' : 'In der Leiste anpinnen',
    onclick: e => { pinExt(x.id, !isPinned(x.id)); e.currentTarget.classList.toggle('on', isPinned(x.id)); e.currentTarget.title = isPinned(x.id) ? 'Aus der Leiste lösen' : 'In der Leiste anpinnen'; }
  }, icon('pin'));
  const rows = list.map(x => !x.enabled ? h('div', { class: 'ext-item off' },
    h('span', { class: 'ext-open' }, h('span', { class: 'ext-tile' }, x.icon ? h('img', { src: x.icon, alt: '' }) : icon('puzzle')),
      h('span', { class: 'ext-name' }, h('b', { translate: 'no' }, x.name), h('span', null, 'Ausgeschaltet'))),
    h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => { await call('ext-toggle', { ext: x.id, on: true }); closeOverlay(true); await loadExts(); extMenu(anchor); } }, 'Einschalten'))
  : h('div', { class: 'ext-item' },
    h('button', { class: 'ext-open', type: 'button', title: x.popup ? 'Öffnen' : x.options ? 'Optionen öffnen' : 'Arbeitet im Hintergrund',
      onclick: () => { const a = isPinned(x.id) ? null : btnExt; closeOverlay(true); openExt(x, a); } },
      h('span', { class: 'ext-tile' }, x.icon ? h('img', { src: x.icon, alt: '' }) : icon('puzzle')),
      h('span', { class: 'ext-name' }, h('b', { translate: 'no' }, x.name), h('span', null, x.missing ? 'Nicht gefunden' : x.popup ? 'Antippen zum Öffnen' : x.options ? 'Optionen' : 'Arbeitet im Hintergrund'))),
    x.options ? iconBtn('settings', 'Optionen', () => { closeOverlay(); extOptions(x); }) : null,
    pinBtn(x)));
  const head = h('div', { class: 'ext-head' },
    h('div', { class: 'ext-head-txt' }, h('b', null, 'Erweiterungen'),
      h('span', null, S.extError ? S.extError : list.length ? list.length + ' ' + translate(list.length === 1 ? 'Erweiterung installiert' : 'Erweiterungen installiert') + ' · ' + translate('gilt für alle Konten') : 'Gilt für alle deine Lunera-Konten')),
    iconBtn('settings', 'Erweiterungen verwalten', () => { closeOverlay(); openSettings(); }));
  const empty = h('div', { class: 'ext-empty' },
    h('span', { class: 'ext-empty-ic' }, icon('puzzle')),
    h('b', null, 'Noch keine Erweiterungen'),
    h('span', null, 'Lade eine entpackte Erweiterung.'),
    h('button', { class: 'btn btn-primary btn-sm', type: 'button', onclick: () => { closeOverlay(); addExtension(); } }, icon('plus'), 'Erweiterung laden …'));
  openMenu(h('div', { class: 'menu ext-menu' },
    head,
    list.length ? [h('div', { class: 'ext-list' }, rows), h('div', { class: 'ext-tip' }, icon('pin'), 'Mit der Stecknadel holst du eine Erweiterung direkt in die Leiste.'),
      msep(), mi('plus', 'Erweiterung laden …', null, () => addExtension())] : empty), anchor);
}
// ---------------------------------------------------------------- Ausfüllen mit Lunera Vault

function letterEl(item) {
  const hst = hostOf(item.url);
  const fav = hst && S.favicons[hst];
  return h('span', { class: 'letter' }, fav ? h('img', { src: fav, alt: '' }) : (item.name.trim()[0] || '?').toUpperCase());
}

// ---------------------------------------------------------------- automatische Sperre (gleiche Zeit wie in Lunera Vault)

function vaultLockMs() { const p = lockPrefs(), m = Number(p.autoLock) === 15 && !p.autoLockSet ? 0 : Number(p.autoLock); return m > 0 ? m * 60000 : Infinity; }
function touchVault() { S.lastUse = Date.now(); }
addEventListener('pointerdown', touchVault, true);
addEventListener('keydown', touchVault, true);
setInterval(() => {
  const V = S.vault;
  if (!V || !V.key || !S.lastUse) return;
  if (Date.now() - S.lastUse > vaultLockMs()) lockVault();
}, 20000);

function lockVault() {
  const V = S.vault;
  if (!V || !V.key) return;
  V.key = null;
  V.items = [];
  V.locked = true;
  // Nur den Tresor in diesem Fenster sperren. Die gemeinsame Anmeldung (active-session.dat) bleibt bestehen:
  // ein Benutzer für alle Lunera-Apps – sonst wären Lunera Vault und das Add-in nach jeder Auto-Sperre abgemeldet.
  renderToolbarState();
}

async function unlockVault(password) {
  const V = S.vault;
  let salt, iterations, protectedKey;
  if (S.user.scope === 'local') {
    const u = ((S.shared.localVault || {}).users || {})[S.user.username];
    if (!u) throw new Error('Konto nicht gefunden');
    ({ salt, iterations, protectedKey } = u);
    const keys = await C.deriveKeys(password, salt, iterations);
    if (keys.authHash !== u.authHash) throw new Error('Passwort falsch.');
    V.authHash = u.authHash;
    V.key = await C.unwrapVaultKey(protectedKey, keys.encKey);
  } else {
    const s = V.sess || {};
    if (!s.salt || !s.protectedKey) throw new Error('Bitte einmal neu anmelden (Benutzer wechseln).');
    const keys = await C.deriveKeys(password, s.salt, s.iterations);
    try { V.key = await C.unwrapVaultKey(s.protectedKey, keys.encKey); } catch { throw new Error('Passwort falsch.'); }
  }
  V.locked = false;
  touchVault();
  await loadItems();
  handoffToLock();
}

function fillMenu(anchor) {
  const t = activeTab();
  if (!S.vault) { toast('Als Gast gibt es keine gespeicherten Passwörter.', true); return; }
  if (!S.vault.key) {
    // gesperrt: Master-Passwort von Lunera Vault abfragen
    const pw = h('input', { class: 'input', type: 'password', placeholder: 'Passwort deines Lunera-Kontos', autocomplete: 'current-password', style: 'height:38px' });
    const err = h('div', { class: 'error' });
    const btn = h('button', { class: 'btn btn-primary btn-sm', type: 'submit' }, icon('lock'), 'Entsperren');
    const form = h('form', { class: 'stack-sm' }, pw, err, h('div', { class: 'row' }, h('span', { class: 'spacer' }), btn));
    form.onsubmit = async e => {
      e.preventDefault();
      err.textContent = '';
      btn.disabled = true;
      try { await unlockVault(pw.value); closeOverlay(); setTimeout(() => fillMenu(anchor), 50); }
      catch (ex) { err.textContent = ex.message; btn.disabled = false; pw.select(); }
    };
    openMenu(h('div', { class: 'menu', style: 'width:340px;padding:14px' },
      h('div', { class: 'row', style: 'margin-bottom:10px' }, h('span', { html: logoSvg(22) }), h('b', null, 'Lunera Vault ist gesperrt')),
      h('p', { class: 'hint', style: 'margin:0 0 10px' }, S.vault.error || 'Nach längerer Pause gesperrt. Zum Ausfüllen das Passwort deines Lunera-Kontos eingeben.'),
      form), anchor);
    return;
  }
  const search = h('input', { class: 'input', placeholder: 'In Lunera Vault suchen …', style: 'height:36px' });
  const list = h('div', { class: 'stack-sm', style: 'gap:2px;margin-top:8px;max-height:340px;overflow:auto' });
  const render = () => {
    const q = search.value.trim().toLowerCase();
    const matches = t ? matchingItems(t.url) : [];
    let items = q ? S.vault.items.filter(i => (i.name + ' ' + i.username + ' ' + i.url).toLowerCase().includes(q)) : matches;
    if (!q && !items.length) items = [];
    list.replaceChildren(...(items.length ? items.slice(0, 50).map(it => h('div', { class: 'fill-item' }, letterEl(it),
      h('div', { class: 'meta' }, h('b', { translate: 'no' }, it.name), h('span', { translate: 'no' }, it.username || hostOf(it.url))),
      iconBtn('copy', 'Passwort kopieren', async () => { await navigator.clipboard.writeText(it.password); toast('Passwort kopiert – wird in 30 s gelöscht'); setTimeout(() => navigator.clipboard.writeText('').catch(() => {}), 30000); }),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => fillWith(it) }, 'Ausfüllen')))
      : [h('div', { class: 'empty', style: 'padding:16px 6px' }, S.vault.error ? S.vault.error : q ? 'Nichts gefunden.' : 'Für diese Seite ist in Lunera Vault nichts gespeichert. Suche oben nach einem Eintrag.')]));
  };
  search.addEventListener('input', render);
  render();
  const el = h('div', { class: 'menu', style: 'width:380px;max-width:380px;padding:12px' },
    h('div', { class: 'row', style: 'margin-bottom:8px' }, h('span', { html: logoSvg(22) }), h('b', null, 'Lunera Vault'), h('span', { class: 'spacer' }),
      h('span', { class: 'small muted' }, S.vault.items.length + ' Einträge')),
    search, list);
  openMenu(el, anchor);
  setTimeout(() => search.focus(), 30);
}

async function fillWith(it) {
  const t = activeTab();
  closeOverlay();
  if (!t) return;
  const page = hostOf(t.url), own = hostOf(it.url);
  if (own && page && !sameSite(own, page)) {
    if (!(await askDialog('Trotzdem ausfüllen?', `Der Eintrag „${it.name}“ gehört zu ${own}, die geöffnete Seite ist aber ${page}. Trotzdem ausfüllen?`, 'Ausfüllen', 'Abbrechen', 'warn'))) return;
    if (activeTab() !== t) return;
  }
  await sleep(120);
  const r = await call('fill', { tab: t.id, user: it.username, pass: it.password });
  let res = null;
  try { res = r ? JSON.parse(r) : null; } catch { /* egal */ }
  if (res && (res.user || res.pass)) { toast('Ausgefüllt mit Lunera Vault', false, 'key'); send('focus-content'); }
  else toast('Kein Anmeldeformular gefunden', true);
}

// ---------------------------------------------------------------- Auf der Seite suchen

function openFind() {
  const t = activeTab();
  if (!t || isNewtab(t.url)) return;
  S.find.open = true;
  const inp = h('input', { class: 'input', placeholder: 'Auf der Seite suchen', value: S.find.q });
  const count = h('span', { class: 'count' });
  const cs = h('button', { class: 'icon-btn', type: 'button', title: 'Groß-/Kleinschreibung beachten', style: 'font-weight:800;font-size:13px' }, 'Aa');
  const run = dir => { S.find.q = inp.value; send('find', { tab: t.id, q: inp.value, dir: dir || 'next', cs: S.find.cs }); };
  inp.addEventListener('input', () => later('find', 150, () => run('start')));
  inp.addEventListener('keydown', e => {
    if (e.key === 'Enter') { e.preventDefault(); run(e.shiftKey ? 'prev' : 'next'); }
    if (e.key === 'Escape') { e.preventDefault(); closeFind(); send('focus-content'); }
  });
  cs.onclick = () => { S.find.cs = !S.find.cs; cs.classList.toggle('on', S.find.cs); run('start'); };
  cs.classList.toggle('on', S.find.cs);
  S.find.countEl = count;
  const bar = $('#findbar');
  bar.replaceChildren(icon('search'), inp, count, cs,
    iconBtn('up', 'Vorheriger Treffer (Umschalt+F3)', () => run('prev')),
    iconBtn('down', 'Nächster Treffer (F3)', () => run('next')),
    h('span', { class: 'spacer' }),
    iconBtn('x', 'Schließen (Esc)', () => { closeFind(); send('focus-content'); }));
  bar.hidden = false;
  send('focus-ui');
  setTimeout(() => { inp.focus(); inp.select(); if (inp.value) run('start'); }, 20);
}
function closeFind() {
  if (!S.find.open) return;
  S.find.open = false;
  $('#findbar').hidden = true;
  const t = activeTab();
  if (t) send('find', { tab: t.id, dir: 'stop' });
}
function findStep(dir) {
  if (!S.find.open) { openFind(); return; }
  const t = activeTab();
  if (t) send('find', { tab: t.id, q: S.find.q, dir, cs: S.find.cs });
}

// ---------------------------------------------------------------- Verlauf und Favoriten

function openHistory() {
  const search = h('input', { class: 'input', placeholder: 'Verlauf durchsuchen' });
  const body = h('div', { class: 'panel-body' });
  const render = () => {
    const q = search.value.trim().toLowerCase();
    const list = S.history.slice().reverse().filter(e => !q || (e.title + ' ' + e.url).toLowerCase().includes(q)).slice(0, 400);
    if (!list.length) { body.replaceChildren(h('div', { class: 'empty' }, q ? 'Nichts gefunden.' : S.win.private ? 'Private Fenster speichern keinen Verlauf.' : 'Noch kein Verlauf.')); return; }
    let lastDay = '';
    const rows = [];
    for (const e of list) {
      const d = dayLabel(e.t);
      if (d !== lastDay) { rows.push(h('div', { class: 'day' }, d)); lastDay = d; }
      const fav = S.favicons[hostOf(e.url)];
      rows.push(h('div', { class: 'list-row', onclick: ev => { closeOverlay(); goTo(e.url, ev.ctrlKey); } },
        h('span', { class: 'fav' }, fav ? h('img', { src: fav, alt: '' }) : icon('globe')),
        h('div', { class: 'meta' }, h('b', { translate: 'no' }, e.title || prettyUrl(e.url)), h('span', { translate: 'no' }, prettyUrl(e.url))),
        h('span', { class: 'time' }, fmtTime(e.t)),
        iconBtn('x', 'Aus dem Verlauf entfernen', ev => { ev.stopPropagation(); S.history = S.history.filter(x => x !== e); saveUser('history', 300, { removed: [e.url + '|' + e.t] }); render(); })));
    }
    body.replaceChildren(...rows);
  };
  search.addEventListener('input', render);
  render();
  openPanel(h('div', { class: 'panel glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('history'), h('h2', null, 'Verlauf'), iconBtn('x', 'Schließen (Esc)', closeOverlay)),
    h('div', { class: 'panel-tools' }, search, h('button', { class: 'btn btn-sm btn-danger', type: 'button', onclick: () => openClearData() }, icon('trash'), 'Browserdaten löschen …')),
    body));
}

function openBookmarks() {
  const search = h('input', { class: 'input', placeholder: 'Lesezeichen durchsuchen' });
  const body = h('div', { class: 'panel-body' });
  const render = () => {
    const q = search.value.trim().toLowerCase();
    const list = S.bookmarks.filter(b => !q || (b.title + ' ' + b.url).toLowerCase().includes(q));
    if (!list.length) { body.replaceChildren(h('div', { class: 'empty' }, q ? 'Nichts gefunden.' : 'Noch keine Lesezeichen. Mit Strg+D, dem Stern in der Adressleiste oder dem Plus auf der Startseite fügst du welche hinzu.')); return; }
    body.replaceChildren(...list.map(b => {
      const fav = S.favicons[hostOf(b.url)];
      const title = h('b', { contenteditable: 'false', translate: 'no' }, b.title || prettyUrl(b.url));
      return h('div', { class: 'list-row', onclick: ev => { if (title.isContentEditable) return; closeOverlay(); goTo(b.url, ev.ctrlKey); } },
        h('span', { class: 'fav' }, fav ? h('img', { src: fav, alt: '' }) : icon('star')),
        h('div', { class: 'meta' }, title, h('span', { translate: 'no' }, prettyUrl(b.url))),
        iconBtn('settings', 'Umbenennen', ev => {
          ev.stopPropagation();
          title.contentEditable = 'true'; title.focus();
          document.getSelection().selectAllChildren(title);
          const done = () => { title.contentEditable = 'false'; b.title = title.textContent.trim() || b.title; saveUser('bookmarks', 100); renderBookmarkBar(); pushNewtabs(); };
          title.onblur = done;
          title.onkeydown = e => { if (e.key === 'Enter' || e.key === 'Escape') { e.preventDefault(); title.blur(); } };
        }),
        iconBtn('up', 'Nach oben', ev => { ev.stopPropagation(); const i = S.bookmarks.indexOf(b); if (i > 0) { S.bookmarks.splice(i, 1); S.bookmarks.splice(i - 1, 0, b); saveUser('bookmarks', 100); renderBookmarkBar(); render(); pushNewtabs(); } }),
        iconBtn('trash', 'Entfernen', ev => { ev.stopPropagation(); S.bookmarks = S.bookmarks.filter(x => x !== b); saveUser('bookmarks', 100, { allowShrink: true }); renderBookmarkBar(); renderToolbarState(); render(); pushNewtabs(); }));
    }));
  };
  search.addEventListener('input', render);
  render();
  openPanel(h('div', { class: 'panel glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('star'), h('h2', null, 'Lesezeichen'), iconBtn('x', 'Schließen (Esc)', closeOverlay)),
    h('div', { class: 'panel-tools' }, search,
      h('label', { class: 'row small', style: 'white-space:nowrap;gap:8px' }, switchEl(S.settings.bookmarksBar, v => { S.settings.bookmarksBar = v; saveUser('settings', 100); renderBookmarkBar(); }), 'Leiste anzeigen')),
    body));
}

function openReport() {
  const R = window.__lumenReport, info = R.info((S.win && S.win.version) || APP_VERSION);
  const text = h('textarea', { class: 'input', rows: '7', translate: 'no', spellcheck: 'false', 'aria-label': translate('Text der E-Mail'), style: 'width:100%;height:auto;resize:vertical;font:inherit;line-height:1.5;padding:10px 12px' });
  text.value = translate('Was ist passiert?') + '\n\n\n' + info;
  const copy = (v, done) => navigator.clipboard.writeText(v).then(() => toast(done, false, 'check'), e => toast(e.message || String(e), true));
  const more = h('p', { class: 'hint', id: 'report-ki', role: 'note', hidden: true, style: 'margin:6px 0 0' }, 'Gegebenenfalls werden die angegebenen Informationen mithilfe von KI ausgewertet, um dein Anliegen zu bearbeiten.');
  const info2 = iconBtn('info', translate('Hinweis zur Auswertung'), () => { more.hidden = !more.hidden; info2.setAttribute('aria-expanded', String(!more.hidden)); });
  info2.setAttribute('aria-expanded', 'false'); info2.setAttribute('aria-controls', 'report-ki');
  const el = h('div', { class: 'panel narrow glass glass-strong', onkeydown: e => {
    if (e.key !== 'Escape' || more.hidden) return;
    e.stopPropagation(); more.hidden = true; info2.setAttribute('aria-expanded', 'false'); info2.focus();
  } },
    h('div', { class: 'panel-head' }, icon('note'), h('h2', null, 'Problem melden'), iconBtn('x', 'Schließen (Esc)', closeOverlay)),
    h('div', { class: 'panel-body' },
      h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Lunera sendet nichts. Die E-Mail öffnet sich in deinem Mailprogramm, abschicken tust du selbst. Ohne Mailprogramm kopierst du Adresse und Text.'),
      srow('An', h('span', { translate: 'no' }, R.address), h('button', { class: 'btn btn-sm', type: 'button', onclick: () => copy(R.address, 'Adresse kopiert') }, icon('copy'), 'Adresse kopieren')),
      text,
      h('div', { class: 'row', style: 'gap:6px;margin-top:8px' }, h('span', null, 'Bitte keine Passwörter angeben.'), info2),
      more,
      h('div', { class: 'row', style: 'justify-content:flex-end;margin-top:14px;gap:8px;flex-wrap:wrap' },
        h('button', { class: 'btn', type: 'button', onclick: () => copy(text.value, 'Text kopiert') }, icon('copy'), 'Text kopieren'),
        h('button', { class: 'btn btn-primary', type: 'button', onclick: () => { try { R.open(text.value); } catch (e) { toast(translate('Kein Mailprogramm gefunden. Kopiere Adresse und Text.'), true); } } }, 'E-Mail öffnen'))));
  openPanel(el, { focus: false });
}
function openClearData() {
  const opts = [['history', 'Verlauf', '', true], ['cookies', 'Cookies und Websitedaten', 'Meldet dich von den meisten Seiten ab', false],
    ['cache', 'Bilder und Dateien im Cache', 'Seiten laden danach etwas langsamer', false], ['autofill', 'Formulardaten', 'Gespeicherte Eingaben in Formularen', false]];
  const boxes = {};
  let range = 'hour';
  const picked = () => Object.keys(boxes).filter(k => boxes[k].querySelector('input').checked);
  const go = h('button', { class: 'btn btn-primary', type: 'button', onclick: async () => {
    const pick = { range }; for (const k of picked()) pick[k] = true;
    if (picked().length === 0) return;
    closeOverlay();
    try { await call('clear-data', pick); } catch (e) { toast(e.message, true); return; }
    if (pick.history && range === 'all') {
      S.history = []; saveUser('history', 50, { replace: true, allowShrink: true });
      S.searches = []; saveUser('searches', 50, { replace: true, allowShrink: true });
    }
    toast('Browserdaten gelöscht', false, 'check');
  } }, icon('trash'), 'Löschen');
  const sync = () => { go.disabled = picked().length === 0; };
  const el = h('div', { class: 'panel narrow glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('trash'), h('h2', null, 'Browserdaten löschen'), iconBtn('x', 'Schließen (Esc)', closeOverlay)),
    h('div', { class: 'panel-body' },
      window.__lumenGeckoSettings ? null : h('p', { class: 'hint', style: 'margin:0 0 6px' }, 'Gilt nur für dein Konto ' + (S.user.guest ? '(Gast)' : displayName(S.user)) + '. Passwörter in Lunera Vault bleiben unberührt.'),
      window.__lumenGeckoSettings ? srow('Welcher Zeitraum', null, selectEl([['hour', 'Letzte Stunde'], ['today', 'Heute'], ['week', 'Letzte 7 Tage'], ['all', 'Gesamter Zeitraum']], range, v => { range = v; })) : null,
      opts.map(([k, l, d, on]) => {
        boxes[k] = switchEl(on, sync);
        boxes[k].querySelector('input').setAttribute('aria-label', l);
        return h('label', { class: 'srow', style: 'cursor:pointer' }, h('div', { class: 'txt' }, h('b', null, l), d ? h('span', null, d) : null), boxes[k]);
      }),
      h('div', { class: 'row', style: 'justify-content:flex-end;margin-top:14px' },
        h('button', { class: 'btn', type: 'button', onclick: closeOverlay }, 'Abbrechen'), go)));
  if (!window.__lumenGeckoSettings) range = 'all';
  openPanel(el, { focus: false });
}

// ---------------------------------------------------------------- Einstellungen

// Suchmaschinen als Kacheln mit Logo (Einführung und Einstellungen). Logos liegen in Lunera (img/engines), es wird
// dafür keine Website kontaktiert. Fehlt ein Logo, steht der Anfangsbuchstabe da.
function engineGrid(withOwn = false) {
  const OWN = withOwn && window.__lumenCustomEngine ? window.__lumenCustomEngine : null;
  const cur = OWN && S.settings.engine === 'custom' ? 'custom' : ENGINES[S.settings.engine] ? S.settings.engine : 'ddg';
  const logo = k => {
    const box = h('span', { class: 'ec-ic has-logo' });
    const img = h('img', { src: 'img/engines/' + k + '.png', alt: '', draggable: 'false' });
    img.onerror = () => { box.classList.remove('has-logo'); box.style.background = 'var(--field)'; box.replaceChildren(icon('search')); };
    box.append(img);
    return box;
  };
  const GONE = ['yahoo', 'yandex', 'wikipedia'];
  const list = Object.entries(ENGINES).filter(([k]) => !GONE.includes(k) || k === cur);
  const grid = h('div', { class: 'engine-list', role: 'radiogroup' }, list.map(([k, v]) => h('button', { class: 'engine-row' + (cur === k ? ' active' : ''), type: 'button', role: 'radio', 'aria-checked': String(cur === k), 'data-engine': k, onclick: e => {
    S.settings.engine = k; saveUser('settings', 150);
    grid.querySelectorAll('.engine-row').forEach(b => { b.classList.toggle('active', b === e.currentTarget); b.setAttribute('aria-checked', String(b === e.currentTarget)); });
    try { pushNewtabs(); } catch { /* Startseite noch nicht bereit */ }
  } }, logo(k), h('b', { translate: 'no' }, v[0]), h('span', { class: 'er-check' }, icon('check')))));
  if (!OWN) return grid;
  const saved = OWN.get();
  const name = h('input', { class: 'input', type: 'text', maxlength: '40', spellcheck: 'false', value: saved.name });
  const url = h('input', { class: 'input', type: 'url', spellcheck: 'false', placeholder: 'https://example.org/search?q=%s', value: saved.url });
  const err = h('div', { class: 'eo-err', role: 'alert' });
  const form = h('div', { class: 'engine-own', hidden: cur !== 'custom' },
    h('label', null, h('span', null, 'Name'), name),
    h('label', null, h('span', null, 'Adresse der Suche'), url),
    h('p', { class: 'hint' }, 'An der Stelle des Suchworts steht %s.'),
    err,
    h('div', { class: 'row' }, h('button', { class: 'btn btn-sm btn-primary', type: 'button', onclick: async e => {
      const b = e.currentTarget;
      b.disabled = true; err.textContent = '';
      try {
        await OWN.set({ name: name.value, url: url.value });
        S.settings.engine = 'custom'; saveUser('settings', 150);
        mark(ownRow);
        ownRow.querySelector('b').textContent = name.value.trim();
        toast('Suchmaschine gespeichert', false, 'check');
      } catch (ex) { err.textContent = translate(ex.message || String(ex)); }
      b.disabled = false;
    } }, 'Speichern')));
  const mark = el => grid.querySelectorAll('.engine-row').forEach(b => { b.classList.toggle('active', b === el); b.setAttribute('aria-checked', String(b === el)); });
  const ownRow = h('button', { class: 'engine-row' + (cur === 'custom' ? ' active' : ''), type: 'button', role: 'radio', 'aria-checked': String(cur === 'custom'), 'data-engine': 'custom', onclick: () => {
    form.hidden = false;
    if (OWN.get().url) { S.settings.engine = 'custom'; saveUser('settings', 150); mark(ownRow); } else name.focus();
  } }, h('span', { class: 'ec-ic' }, icon('search')), saved.name ? h('b', { translate: 'no' }, saved.name) : h('b', null, 'Eigene'), h('span', { class: 'er-check' }, icon('check')));
  grid.append(ownRow);
  grid.addEventListener('click', e => { const r = e.target.closest('.engine-row'); if (r && r !== ownRow) form.hidden = true; });
  return h('div', { class: 'engine-wrap' }, grid, form);
}
function srow(title, desc, ctrl) {
  const field = ctrl?.matches?.('select, input') ? ctrl : ctrl?.querySelector?.('input[type="checkbox"]') || (ctrl?.classList?.contains('segmented') ? ctrl : null);
  if (field && !field.getAttribute('aria-label') && typeof title === 'string') field.setAttribute('aria-label', translate(title));
  return h('div', { class: 'srow' }, h('div', { class: 'txt' }, h('b', null, title), desc ? h('span', null, desc) : null), ctrl);
}
function seg(options, value, onChange) {
  return dragSeg(h('div', { class: 'segmented', role: 'group' }, options.map(([v, l, ic]) =>
    h('button', { type: 'button', class: value === v ? 'active' : '', 'data-k': v, 'aria-pressed': String(value === v), onclick: e => {
      e.currentTarget.parentElement.querySelectorAll('button').forEach(b => { b.classList.toggle('active', b === e.currentTarget); b.setAttribute('aria-pressed', String(b === e.currentTarget)); });
      onChange(v);
    } }, ic ? icon(ic) : null, l))));
}
// Wert von außen geändert: seg, selectEl oder switchEl zeigt ihn an, ohne onChange auszulösen
function showValue(el, value) {
  if (el.matches('select')) { el.value = value; return; }
  if (el.matches('.switch')) { el.querySelector('input').checked = value; return; }
  el.querySelectorAll('button').forEach(b => { b.classList.toggle('active', b.dataset.k === value); b.setAttribute('aria-pressed', String(b.dataset.k === value)); });
  requestAnimationFrame(() => el.syncThumb());
}
// Auswahlleisten: ein Schieber hinter der Auswahl, den man mit gedrückter Maus verschieben kann.
// Beim Loslassen rastet er an der nächsten Option ein (löst deren Klick aus). Klick und Tastatur funktionieren wie bisher.
function dragSeg(root) {
  root.classList.add('dg');
  const thumb = h('i', { class: 'thumb', 'aria-hidden': 'true' });
  root.prepend(thumb);
  const btns = () => [...root.querySelectorAll('button')];
  const place = (b, anim = true) => {
    if (!b || !b.offsetWidth) return;
    if (!anim) thumb.style.transition = 'none';
    thumb.style.width = b.offsetWidth + 'px';
    thumb.style.transform = 'translateX(' + b.offsetLeft + 'px)';
    if (!anim) requestAnimationFrame(() => { thumb.style.transition = ''; });
  };
  const sync = (anim = true) => place(btns().find(b => b.classList.contains('active')), anim);
  root.syncThumb = sync;
  // Klick auf eine Option: Schieber gleitet hin
  root.addEventListener('click', e => { if (e.target.closest('button')) requestAnimationFrame(() => sync()); });
  // erst sichtbar = erst messbar
  const ro = new ResizeObserver(() => sync(false));
  ro.observe(root);
  let drag = null, swallow = 0;
  root.addEventListener('click', ev => { if (ev.isTrusted && Date.now() < swallow) { swallow = 0; ev.stopPropagation(); ev.preventDefault(); } }, true);
  root.addEventListener('pointerdown', e => {
    if (e.button !== 0) return;
    const act = btns().find(b => b.classList.contains('active'));
    if (!act) return;
    drag = { x: e.clientX, start: act.offsetLeft, w: act.offsetWidth, moved: false, id: e.pointerId };
  });
  root.addEventListener('pointermove', e => {
    if (!drag || e.pointerId !== drag.id) return;
    const dx = e.clientX - drag.x;
    if (!drag.moved && Math.abs(dx) < 4) return;
    if (!drag.moved) { drag.moved = true; root.classList.add('drag'); try { root.setPointerCapture(e.pointerId); } catch { /* egal */ } }
    const list = btns(), min = list[0].offsetLeft, max = list[list.length - 1].offsetLeft + list[list.length - 1].offsetWidth - drag.w;
    thumb.style.transform = 'translateX(' + Math.max(min, Math.min(max, drag.start + dx)) + 'px)';
  });
  const end = e => {
    if (!drag) return;
    const d = drag; drag = null;
    root.classList.remove('drag');
    if (!d.moved) return;
    // nächste Option zur Mitte des Schiebers
    const m = /translateX\(([-\d.]+)px\)/.exec(thumb.style.transform), cx = (m ? +m[1] : d.start) + d.w / 2;
    let best = null, bd = Infinity;
    for (const b of btns()) { const c = b.offsetLeft + b.offsetWidth / 2, dd = Math.abs(c - cx); if (dd < bd) { bd = dd; best = b; } }
    // der echte Klick vom Loslassen darf nicht noch einmal auslösen (der eigene, ausgelöste Klick schon)
    swallow = Date.now() + 400;
    setTimeout(() => { if (best && !best.classList.contains('active')) best.click(); else sync(); }, 0);
  };
  root.addEventListener('pointerup', end);
  root.addEventListener('pointercancel', end);
  return root;
}
// Ein/Aus-Schalter: Knopf lässt sich auch ziehen; losgelassen rechts = an, links = aus
function dragSwitch(label, cb) {
  label.classList.add('dg');
  const knob = label.querySelector('.knob');
  let d = null, swallow = 0;
  label.addEventListener('click', ev => { if (ev.isTrusted && Date.now() < swallow) { swallow = 0; ev.preventDefault(); ev.stopPropagation(); } }, true);
  label.addEventListener('pointerdown', e => { if (e.button === 0) d = { x: e.clientX, on: cb.checked, moved: false, id: e.pointerId }; });
  label.addEventListener('pointermove', e => {
    if (!d || e.pointerId !== d.id) return;
    const dx = e.clientX - d.x;
    if (!d.moved && Math.abs(dx) < 3) return;
    if (!d.moved) { d.moved = true; label.classList.add('drag'); try { label.setPointerCapture(e.pointerId); } catch { /* egal */ } }
    const travel = 14, base = d.on ? travel : 0;   // beim Ziehen ist der Knopf breiter (26 px), Weg 46 − 6 − 26
    knob.style.transform = 'translateX(' + Math.max(0, Math.min(travel, base + dx)) + 'px)';
  });
  const end = () => {
    if (!d) return;
    const s = d; d = null;
    label.classList.remove('drag');
    if (!s.moved) return;
    const m = /translateX\(([-\d.]+)px\)/.exec(knob.style.transform), on = (m ? +m[1] : 0) > 7;
    knob.style.transform = '';
    // den echten Klick vom Loslassen schlucken, Zustand selbst setzen
    swallow = Date.now() + 400;
    if (on !== cb.checked) { cb.checked = on; cb.dispatchEvent(new Event('change', { bubbles: true })); }
  };
  label.addEventListener('pointerup', end);
  label.addEventListener('pointercancel', end);
  return label;
}
function selectEl(options, value, onChange) {
  const s = h('select', { class: 'input', onchange: () => onChange(s.value) }, options.map(([v, l]) => h('option', { value: v }, l)));
  s.value = value;
  return s;
}

// ---------------------------------------------------------------- Tastenkürzel (frei belegbar)
// Jeder Befehl hat feste Standard-Kombinationen; eigene Belegung steht pro Konto in S.settings.hotkeys = { id: [kombis] }
// (leere Liste = Kürzel entfernt). Kombis im Format des Hosts: „Ctrl+Alt+Shift+Taste“.
const tabN = n => () => { const v = visibleTabs(); const target = n === 9 ? v[v.length - 1] : v[n - 1]; if (target) activate(target.id); };
const COMMANDS = [
  { id: 'newTab', l: 'Neuer Tab', def: ['Ctrl+T'], run: () => newTab(null, { active: true }) },
  { id: 'closeTab', l: 'Tab schließen', def: ['Ctrl+W', 'Ctrl+F4'], run: t => { if (t) closeTabAnimated(t.id); } },
  { id: 'reopenTab', l: 'Geschlossenen Tab wieder öffnen', def: ['Ctrl+Shift+T'], run: () => reopenClosed() },
  { id: 'newWindow', l: 'Neues Fenster', def: ['Ctrl+N'], run: () => send('new-window', { private: false }) },
  { id: 'newPrivate', l: 'Neues privates Fenster', def: ['Ctrl+Shift+N'], run: () => send('new-window', { private: true }) },
  { id: 'closeWindow', l: 'Fenster schließen', def: ['Ctrl+Shift+W'], always: true, run: () => send('win', { a: 'close' }) },
  { id: 'quit', l: 'Lunera beenden', def: ['Ctrl+Shift+Q'], always: true, run: () => send('quit') },
  { id: 'reload', l: 'Neu laden', def: ['Ctrl+R', 'F5'], run: () => reload(false) },
  { id: 'hardReload', l: 'Ohne Cache neu laden', def: ['Ctrl+Shift+R', 'Ctrl+F5', 'Shift+F5'], run: () => reload(true) },
  { id: 'omni', l: 'Adressleiste', def: ['Ctrl+L', 'Alt+D', 'F6'], run: () => focusOmni(undefined, true) },
  { id: 'search', l: 'Suchen', def: ['Ctrl+K', 'Ctrl+E'], run: () => focusOmni('', true) },
  { id: 'tabSearch', l: 'Tabs durchsuchen', def: ['Ctrl+Shift+A'], run: () => { focusOmni(''); toast('Tippe, um offene Tabs, Lesezeichen und Verlauf zu durchsuchen', false, 'tabs'); } },
  { id: 'nextTab', l: 'Nächster Tab', def: ['Ctrl+Tab', 'Ctrl+PageDown'], run: () => cycleTab(1) },
  { id: 'prevTab', l: 'Vorheriger Tab', def: ['Ctrl+Shift+Tab', 'Ctrl+PageUp'], run: () => cycleTab(-1) },
  { id: 'moveTabLeft', l: 'Tab nach links verschieben', def: ['Ctrl+Shift+PageUp'], run: () => moveActiveTab(-1) },
  { id: 'moveTabRight', l: 'Tab nach rechts verschieben', def: ['Ctrl+Shift+PageDown'], run: () => moveActiveTab(1) },
  ...[1, 2, 3, 4, 5, 6, 7, 8].map(n => ({ id: 'tab' + n, l: 'Tab ' + n, def: ['Ctrl+' + n], run: tabN(n) })),
  { id: 'tabLast', l: 'Letzter Tab', def: ['Ctrl+9'], run: tabN(9) },
  { id: 'back', l: 'Zurück', def: ['Alt+Left'], run: t => { if (t) send('back', { tab: t.id }); } },
  { id: 'forward', l: 'Vorwärts', def: ['Alt+Right'], run: t => { if (t) send('forward', { tab: t.id }); } },
  { id: 'home', l: 'Startseite', def: ['Alt+Home'], run: () => goTo(NEWTAB) },
  { id: 'bookmark', l: 'Zu Lesezeichen hinzufügen', def: ['Ctrl+D'], run: () => toggleBookmark() },
  { id: 'bookmarksBar', l: 'Lesezeichenleiste', def: ['Ctrl+Shift+B'], run: () => { S.settings.bookmarksBar = !S.settings.bookmarksBar; saveUser('settings', 200); renderBookmarkBar(); } },
  { id: 'bookmarks', l: 'Lesezeichen verwalten', def: ['Ctrl+Shift+O'], run: () => openBookmarks() },
  { id: 'history', l: 'Verlauf', def: ['Ctrl+H'], run: () => openHistory() },
  { id: 'downloads', l: 'Downloads', def: ['Ctrl+J'], run: () => dlMenu(btnDl) },
  { id: 'clearData', l: 'Browserdaten löschen', def: ['Ctrl+Shift+Delete'], run: () => openClearData() },
  { id: 'find', l: 'Auf der Seite suchen', def: ['Ctrl+F'], run: () => openFind() },
  { id: 'findNext', l: 'Weitersuchen', def: ['F3', 'Ctrl+G'], run: () => findStep('next') },
  { id: 'findPrev', l: 'Rückwärts suchen', def: ['Shift+F3', 'Ctrl+Shift+G'], run: () => findStep('prev') },
  { id: 'viewSource', l: 'Quelltext anzeigen', def: ['Ctrl+U'], run: t => { if (t && /^https?:/.test(t.url)) newTab('view-source:' + t.url, { active: true, after: t.id }); } },
  { id: 'devtools', l: 'Entwicklertools', def: ['F12', 'Ctrl+Shift+I', 'Ctrl+Shift+J', 'Ctrl+Shift+C'], run: t => { if (t) send('devtools', { tab: t.id }); } },
  { id: 'fullscreen', l: 'Vollbild', def: ['F11'], run: () => send('win', { a: 'fullscreen' }) },
  { id: 'zoomIn', l: 'Vergrößern', def: ['Ctrl+Plus'], run: () => zoom(1) },
  { id: 'zoomOut', l: 'Verkleinern', def: ['Ctrl+Minus'], run: () => zoom(-1) },
  { id: 'zoomReset', l: 'Originalgröße', def: ['Ctrl+0'], run: () => zoom(0) },
  { id: 'print', l: 'Drucken', def: ['Ctrl+P'], run: t => { if (t) send('print', { tab: t.id }); } },
  { id: 'fill', l: 'Mit Lunera Vault ausfüllen', def: ['Ctrl+Shift+L'], run: () => fillMenu(btnKey.hidden ? btnMenu : btnKey) },
  { id: 'sidebar', l: 'Seitenleiste ein/aus', def: ['Ctrl+B'], run: () => cycleSidebar() },
  { id: 'settings', l: 'Einstellungen', def: ['Ctrl+Comma'], run: () => openSettings() },
  { id: 'account', l: 'Konto wechseln / hinzufügen', def: ['Ctrl+Shift+M'], run: () => profileMenu(btnAvatar.isConnected ? btnAvatar : (document.querySelector('.side-foot .who') || btnMenu), !btnAvatar.isConnected) },
  { id: 'menu', l: 'Menü', def: ['Alt+F'], run: () => mainMenu(btnMenu) },
  { id: 'palette', l: 'Befehlspalette', def: ['Ctrl+Shift+P'], run: () => openPalette() },
  { id: 'readAloud', l: 'Vorlesen', def: ['Ctrl+Shift+U'], run: t => readAloud(t) },
  { id: 'shotVisible', l: 'Bildschirmfoto: sichtbarer Bereich', def: [], run: t => capturePage(t, false) },
  { id: 'shotFull', l: 'Bildschirmfoto: ganze Seite', def: ['Ctrl+Shift+S'], run: t => capturePage(t, true) },
  { id: 'pip', l: 'Bild-im-Bild', def: [], run: t => pictureInPicture(t) },
  { id: 'reader', l: 'Leseansicht', def: ['Ctrl+Alt+R'], run: t => openReader(t) },
  { id: 'split', l: 'Geteilte Ansicht', def: [], run: t => splitMenu(t) },
  { id: 'notes', l: 'Notizen', def: [], run: () => openNotes() },
  { id: 'sessionSave', l: 'Sitzung speichern …', def: [], run: () => saveNamedSession() },
  { id: 'sessionList', l: 'Gespeicherte Sitzungen …', def: [], run: () => openSessions() },
  { id: 'workspaces', l: 'Arbeitsbereiche', def: [], run: () => workspaceMenu(wsBtnAnchor()) },
  { id: 'dnd', l: 'Nicht stören', def: [], run: () => toggleDnd() },
  { id: 'permissions', l: 'Website-Berechtigungen', def: [], run: () => openPermissions() }
];
const CMD = Object.fromEntries(COMMANDS.map(c => [c.id, c]));
// Kürzel von Lunera Gecko zur Anzeige in den Einstellungen: Name, Windows und Linux, Mac
const GECKO_KEYS = [
  ['Neuer Tab', ['Ctrl+T'], 'key_newNavigatorTab'],
  ['Tab schließen', ['Ctrl+W', 'Ctrl+F4'], 'key_close'],
  ['Geschlossenen Tab wieder öffnen', ['Ctrl+Shift+T'], 'key_restoreLastClosedTabOrWindowOrSession'],
  ['Neues Fenster', ['Ctrl+N'], 'key_newNavigator'],
  ['Neues privates Fenster', ['Ctrl+Shift+P'], 'key_privatebrowsing'],
  ['Fenster schließen', ['Ctrl+Shift+W'], 'key_closeWindow'],
  ['Lunera beenden', ['Ctrl+Shift+Q'], 'key_quitApplication'],
  ['Einstellungen', [], 'key_lumenSettings'],
  ['Neu laden', ['F5', 'Ctrl+R'], 'key_reload'],
  ['Ohne Cache neu laden', ['Ctrl+F5', 'Ctrl+Shift+R'], 'key_reload_skip_cache'],
  ['Adressleiste', ['Ctrl+L', 'Alt+D', 'F6'], 'focusURLBar'],
  ['Adresse der Seite kopieren', ['Alt+Shift+C'], 'key_lumenCopyAddress'],
  ['Suchen', ['Ctrl+K', 'Ctrl+E'], 'key_search key_search2'],
  ['Nächster Tab', ['Ctrl+Tab', 'Ctrl+PageDown'], '=Control+Tab =Ctrl+Alt+Right'],
  ['Vorheriger Tab', ['Ctrl+Shift+Tab', 'Ctrl+PageUp'], '=Control+Shift+Tab =Ctrl+Alt+Left'],
  ['Tab nach links oder rechts verschieben', ['Ctrl+Shift+PageUp', 'Ctrl+Shift+PageDown'], '=Control+Shift+PageUp =Control+Shift+PageDown'],
  ['Tab 1 bis 8', ['Ctrl+1', 'Ctrl+8'], 'key_selectTab1 key_selectTab8'],
  ['Letzter Tab', ['Ctrl+9'], 'key_selectLastTab'],
  ['Tab stumm schalten', ['Ctrl+M'], 'key_toggleMute'],
  ['Zurück', ['Alt+Left'], 'goBackKb goBackKb2'],
  ['Vorwärts', ['Alt+Right'], 'goForwardKb goForwardKb2'],
  ['Startseite', ['Alt+Home'], 'goHome'],
  ['Seite als Lesezeichen speichern', ['Ctrl+D'], 'addBookmarkAsKb'],
  ['Lesezeichenleiste ein oder aus', ['Ctrl+Shift+B'], 'viewBookmarksToolbarKb'],
  ['Lesezeichen verwalten', ['Ctrl+Shift+O'], 'manBookmarkKb'],
  ['Seitenleiste umschalten', ['Ctrl+B'], 'viewBookmarksSidebarKb'],
  ['Verlauf', ['Ctrl+H'], 'key_gotoHistory'],
  ['Downloads', ['Ctrl+J'], 'key_openDownloads'],
  ['Browserdaten löschen', ['Ctrl+Shift+Delete'], 'key_sanitize_mac'],
  ['Auf der Seite suchen', ['Ctrl+F'], 'key_find'],
  ['Weitersuchen', ['F3', 'Ctrl+G'], 'key_findAgain'],
  ['Rückwärts suchen', ['Shift+F3', 'Ctrl+Shift+G'], 'key_findPrevious'],
  ['Seite speichern', ['Ctrl+S'], 'key_savePage'],
  ['Drucken', ['Ctrl+P'], 'printKb'],
  ['Quelltext anzeigen', ['Ctrl+U'], 'key_viewSource'],
  ['Entwicklerwerkzeuge', ['F12', 'Ctrl+Shift+I'], 'key_toggleToolbox'],
  ['Vollbild', ['F11'], 'key_enterFullScreen'],
  ['Vergrößern', ['Ctrl+Plus'], 'key_fullZoomEnlarge'],
  ['Verkleinern', ['Ctrl+Minus'], 'key_fullZoomReduce'],
  ['Originalgröße', ['Ctrl+0'], 'key_fullZoomReset'],
  ['Bildschirmfoto', ['Ctrl+Shift+S'], 'key_screenshot'],
  ['Leseansicht', ['F9'], 'key_toggleReaderMode'],
  ['Menüleiste zeigen', ['Alt']],
  ['Space wechseln', ['Ctrl+Alt+1', 'Ctrl+Alt+Left', 'Ctrl+Alt+Right'], 'space spacePrev spaceNext'],
  ['Suchfeld mitten im Fenster', ['Ctrl+Q'], 'spotlight'],
  ['Lunera Vault öffnen', ['Ctrl+Shift+L'], 'vault'],
];
// Mac: dritte Spalte, Kennungen der echten Tasten im Fenster; „=“ steht vor Kürzeln, die Gecko fest einbaut
const geckoKeys = () => GECKO_KEYS.map(([l, win, mac]) => {
  const ids = (mac || '').split(' ').filter(Boolean);
  if (IS_MAC) return [l, ids.map(k => k[0] === '=' ? k.slice(1) : window.__lumenKeyCombo(k)?.replace('{n}', '1')).filter(Boolean), mac];
  // Windows und Linux: feste Liste, eigene Belegungen aus about:keyboard ersetzen den jeweiligen Standard
  let list = win.slice();
  for (const id of ids) {
    if (id[0] === '=' || !window.__lumenKeyDefault) continue;
    const was = window.__lumenKeyDefault(id);
    const now = window.__lumenKeyCombo(id);
    if (!list.length && now) { list.push(now.replace('{n}', '1')); continue; }
    if (!was || was === now) continue;
    const i = list.indexOf(was);
    if (i >= 0) list.splice(i, 1, ...(now ? [now] : [])); else if (now) list.push(now);
  }
  return [l, [...new Set(list)], mac];
}).filter(r => r[1].length);
function hotkeysOf(id) {
  const o = S.settings && S.settings.hotkeys;
  return o && Array.isArray(o[id]) ? o[id] : CMD[id].def;
}
// Kombi → Befehl (eigene Belegung schlägt Standard)
function hotkeyMap() {
  const m = new Map();
  for (const c of COMMANDS) for (const k of hotkeysOf(c.id)) if (!m.has(k)) m.set(k, c.id);
  return m;
}
// Dem Host sagen, welche Kombinationen Lunera abfangen soll (auch wenn eine Webseite den Fokus hat)
function syncHotkeys(rec = false) {
  send('set-shortcuts', { keys: rec ? [] : [...hotkeyMap().keys()], rec });
}
// Gleiche Namen wie KeyName() im Host (Windows-Tastencode → Name)
function vkName(vk) {
  if (vk >= 65 && vk <= 90) return String.fromCharCode(vk);
  if (vk >= 48 && vk <= 57) return String.fromCharCode(vk);
  if (vk >= 96 && vk <= 105) return String(vk - 96);
  if (vk >= 112 && vk <= 135) return 'F' + (vk - 111);
  return ({ 9: 'Tab', 33: 'PageUp', 34: 'PageDown', 36: 'Home', 37: 'Left', 39: 'Right', 46: 'Delete', 187: 'Plus', 107: 'Plus', 189: 'Minus', 109: 'Minus', 188: 'Comma',
    35: 'End', 38: 'Up', 40: 'Down', 45: 'Insert', 32: 'Space', 13: 'Enter', 8: 'Backspace', 190: 'Period', 191: 'Slash', 186: 'Semicolon', 220: 'Backslash',
    222: 'Quote', 219: 'BracketLeft', 221: 'BracketRight', 192: 'Backquote', 226: 'IntlBackslash' })[vk] || null;
}
// Anzeige: „Ctrl+Shift+PageUp“ → „Strg+Umschalt+Bild↑“ (bzw. englisch)
function hotkeyLabel(k) {
  if (IS_MAC) return macCombo(k, (S.settings && S.settings.hotkeyLabels) || {});
  const de = currentLanguage() === 'de';
  const N = de ? { Ctrl: 'Strg', Shift: 'Umschalt', Alt: 'Alt', PageUp: 'Bild↑', PageDown: 'Bild↓', Home: 'Pos1', End: 'Ende', Delete: 'Entf', Insert: 'Einfg', Space: 'Leertaste', Enter: 'Eingabe', Backspace: 'Rück', Tab: 'Tab' }
    : { PageUp: 'PgUp', PageDown: 'PgDn', Delete: 'Del', Insert: 'Ins', Backspace: 'Bksp' };
  const sym = { Left: '←', Right: '→', Up: '↑', Down: '↓', Plus: '+', Minus: '-', Comma: ',', Period: '.' };
  const labels = (S.settings && S.settings.hotkeyLabels) || {};
  return k.split('+').map((p, i, a) => i === a.length - 1 && labels[p] ? labels[p] : (N[p] || sym[p] || p)).join('+');
}

// ---------------------------------------------------------------- Werkzeuge: Befehlspalette, Screenshot, Vorlesen, Leseansicht …
// Skripte für die Seite werden als Funktion geschrieben und als Text übergeben (laufen in der Seite, nicht hier).
const execIn = (t, js, gesture) => call('exec', { tab: t.id, js, gesture: !!gesture });
const cdpIn = (t, method, params) => call('cdp', { tab: t.id, method, params: JSON.stringify(params || {}) });
const fnJs = (fn, arg) => '(' + fn.toString() + ')(' + (arg === undefined ? '' : JSON.stringify(arg)) + ')';
const webTab = t => !!(t && !t.virtual && /^https?:/i.test(t.pendingUrl || t.url || ''));
function needWeb(t) {
  if (webTab(t)) return true;
  toast(translate('Das geht nur auf Webseiten.'), false, 'info');
  return false;
}
async function liveTab(t) { if (t && t.lazy) await materialize(t); return t; }

// Seite meldet sich (Mausgeste, Vorlesen) – nur feste Wörter, siehe Host
function onLumenMsg(tabId, m) {
  if (typeof m !== 'string') return;
  if (m.startsWith('lumen-gesture:')) {
    if (S.settings.gestures === false) return;
    const t = tabById(tabId), d = m.slice(14);
    if (d === 'L' && t) send('back', { tab: t.id });
    else if (d === 'R' && t) send('forward', { tab: t.id });
    else if (d === 'U') cycleTab(-1);
    else if (d === 'D') cycleTab(1);
    return;
  }
  if (m === 'lumen-tts:start') showTtsBar(tabId);
  else if (m === 'lumen-tts:end') { if (ttsBar && ttsBar.tab === tabId) hideTtsBar(); }
  else if (m === 'lumen-tts:error') { if (ttsBar && ttsBar.tab === tabId) hideTtsBar(); toast(translate('Vorlesen ist hier nicht möglich.'), true); }
}

// Kleines Eingabe-Fenster (Name für Sitzung, Arbeitsbereich …)
function promptDialog(title, value, okLabel, ic = 'edit', hint = '') {
  return new Promise(resolve => {
    let done = false;
    const fin = v => { if (!done) { done = true; resolve(v); } };
    const input = h('input', { class: 'input', type: 'text', value: value || '', maxlength: '60', spellcheck: 'false' });
    const ok = () => { const v = input.value.trim(); if (!v) { input.focus(); return; } fin(v); closeOverlay(); };
    input.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); ok(); } });
    openPanel(h('div', { class: 'panel narrow glass glass-strong' },
      h('div', { class: 'panel-head' }, icon(ic), h('h2', null, title), iconBtn('x', 'Schließen (Esc)', () => closeOverlay())),
      h('div', { class: 'panel-body' },
        hint ? h('p', { class: 'hint', style: 'margin:0 0 8px' }, hint) : null,
        input,
        h('div', { class: 'row', style: 'justify-content:flex-end;margin-top:14px' },
          h('button', { class: 'btn', type: 'button', onclick: () => closeOverlay() }, 'Abbrechen'),
          h('button', { class: 'btn btn-primary', type: 'button', onclick: ok }, okLabel || 'OK')))),
      { onClose: () => fin(null) });
    setTimeout(() => { try { input.select(); } catch { /* egal */ } }, 60);
  });
}

// ---------- Werkzeuge-Menü (⋮ → Werkzeuge)
function toolsMenu(anchor) {
  const t = activeTab(), web = webTab(t);
  const el = h('div', { class: 'menu tools' },
    mi('command', 'Befehlspalette', hotkeyLabel('Ctrl+Shift+P'), () => openPalette()),
    msep(),
    mi('camera', 'Bildschirmfoto: sichtbarer Bereich', null, () => capturePage(t, false), web ? '' : 'disabled'),
    mi('camera', 'Bildschirmfoto: ganze Seite', hotkeyLabel('Ctrl+Shift+S'), () => capturePage(t, true), web ? '' : 'disabled'),
    mi('book', 'Leseansicht', null, () => openReader(t), web ? '' : 'disabled'),
    mi('volume', 'Vorlesen', hotkeyLabel('Ctrl+Shift+U'), () => readAloud(t), web ? '' : 'disabled'),
    mi('pip', 'Bild-im-Bild', null, () => pictureInPicture(t), web ? '' : 'disabled'),
    mi('split', S.split ? 'Geteilte Ansicht beenden' : 'Geteilte Ansicht …', null, () => splitMenu(t)),
    msep(),
    mi('note', 'Notizen', null, () => openNotes()),
    mi('layers', 'Arbeitsbereiche', null, () => workspaceMenu(wsBtnAnchor())),
    mi('save', 'Sitzung speichern …', null, () => saveNamedSession()),
    mi('history', 'Gespeicherte Sitzungen …', null, () => openSessions()),
    msep(),
    mi('bellOff', S.settings.dnd ? 'Nicht stören ausschalten' : 'Nicht stören einschalten', null, () => toggleDnd(), S.settings.dnd ? 'on' : ''),
    mi('shield', 'Website-Berechtigungen …', null, () => openPermissions()));
  openMenu(el, anchor);
}

// ---------- Befehlspalette (Strg+Umschalt+P): Befehle, offene Tabs und Arbeitsbereiche per Tippen finden
const normQ = x => String(x || '').toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
function fuzzyScore(q, s) {
  q = normQ(q); s = normQ(s);
  if (!q) return 1;
  if (s.includes(q)) return 100 - s.indexOf(q) - s.length * .01;
  let qi = 0, score = 0, last = -2;
  for (let i = 0; i < s.length && qi < q.length; i++) {
    if (q[qi] === ' ') { qi++; i--; continue; }
    if (s[i] === q[qi]) { score += (i === last + 1 ? 3 : 1) + (i === 0 || s[i - 1] === ' ' ? 2 : 0); last = i; qi++; }
  }
  return qi >= q.length ? score - s.length * .01 : -1;
}
function paletteItems() {
  const items = [];
  for (const c of COMMANDS) {
    if (/^tab\d$/.test(c.id) || c.id === 'palette') continue;
    const k = hotkeysOf(c.id)[0];
    items.push({ ic: 'command', label: translate(c.l), kbd: k ? hotkeyLabel(k) : '', run: () => c.run(activeTab()) });
  }
  for (const t of S.tabs) if (!t.virtual) items.push({ ic: 'tabs', label: tabTitle(t), sub: t.url && !isNewtab(t.url) ? prettyUrl(t.pendingUrl || t.url) : '', run: () => activate(t.id) });
  items.push({ ic: 'layers', label: translate('Arbeitsbereich') + ': ' + translate('Ohne Arbeitsbereich'), run: () => switchWorkspace(null) });
  for (const w of wsList()) items.push({ ic: 'layers', label: translate('Arbeitsbereich') + ': ' + w.name, run: () => switchWorkspace(w.id) });
  return items;
}
function openPalette() {
  if (S.screen !== 'browser') return;
  const input = h('input', { class: 'input pal-input', type: 'text', placeholder: translate('Befehl oder Tab suchen …'), spellcheck: 'false' });
  const list = h('div', { class: 'pal-list' });
  const all = paletteItems();
  let rows = [], sel = 0;
  const mark = () => list.querySelectorAll('.pal-row').forEach((r, i) => r.classList.toggle('sel', i === sel));
  const scrollSel = () => { const r = list.children[sel]; if (r) r.scrollIntoView({ block: 'nearest' }); };
  const run = it => { closeOverlay(); setTimeout(() => it.run(), 40); };
  const draw = () => {
    const q = input.value.trim();
    rows = all.map(it => [it, fuzzyScore(q, it.label + ' ' + (it.sub || ''))]).filter(x => x[1] >= 0).sort((a, b) => b[1] - a[1]).slice(0, 50).map(x => x[0]);
    sel = Math.min(sel, Math.max(0, rows.length - 1));
    list.replaceChildren(...(rows.length ? rows.map((it, i) => h('button', { class: 'pal-row' + (i === sel ? ' sel' : ''), type: 'button',
      onmousemove: () => { if (sel !== i) { sel = i; mark(); } }, onclick: () => run(it) },
      icon(it.ic), h('span', { class: 'pal-l' }, h('b', { translate: 'no' }, it.label), it.sub ? h('small', { translate: 'no' }, it.sub) : null),
      it.kbd ? h('kbd', null, translate(it.kbd)) : null)) : [h('div', { class: 'pal-empty' }, translate('Keine Treffer'))]));
  };
  input.addEventListener('input', () => { sel = 0; draw(); });
  input.addEventListener('keydown', e => {
    if (e.key === 'ArrowDown') { e.preventDefault(); sel = Math.min(rows.length - 1, sel + 1); mark(); scrollSel(); }
    else if (e.key === 'ArrowUp') { e.preventDefault(); sel = Math.max(0, sel - 1); mark(); scrollSel(); }
    else if (e.key === 'Enter') { e.preventDefault(); if (rows[sel]) run(rows[sel]); }
  });
  draw();
  openPanel(h('div', { class: 'panel palette glass glass-strong' }, h('div', { class: 'pal-head' }, icon('command'), input), list));
}

// ---------- Screenshot (sichtbarer Bereich oder ganze Seite) → speichern oder kopieren
// Ganze Seite: abschnittsweise scrollen, jeden Abschnitt aufnehmen und zusammensetzen (die eingebaute Ganzseiten-
// Aufnahme der Engine blockiert die Seite). Leisten, die beim Scrollen stehen bleiben, erscheinen nur im ersten Bild.
function fullPrep(step) {
  const se = document.scrollingElement || document.documentElement;
  if (step === 'start') {
    window.__lumenShot = { y: se.scrollTop, beh: se.style.scrollBehavior, fixed: [] };
    se.style.scrollBehavior = 'auto';
    for (const el of document.querySelectorAll('body *')) {
      const p = getComputedStyle(el).position;
      if ((p === 'fixed' || p === 'sticky') && el.offsetHeight > 0) window.__lumenShot.fixed.push([el, el.style.visibility]);
    }
    return { h: Math.max(se.scrollHeight, document.body ? document.body.scrollHeight : 0), vh: innerHeight, w: innerWidth, dpr: devicePixelRatio || 1 };
  }
  const st = window.__lumenShot;
  if (!st) return 0;
  if (step === 'end') {
    for (const [el, v] of st.fixed) el.style.visibility = v;
    se.scrollTop = st.y; se.style.scrollBehavior = st.beh;
    window.__lumenShot = null;
    return 1;
  }
  // step = [y, verbergen]: scrollen, feste Leisten ab dem zweiten Abschnitt ausblenden, zwei Bilder warten
  for (const [el, v] of st.fixed) el.style.visibility = step[1] ? 'hidden' : v;
  se.scrollTop = step[0];
  return new Promise(r => requestAnimationFrame(() => requestAnimationFrame(() => setTimeout(() => r(se.scrollTop), 60))));
}
async function captureFull(t) {
  const info = await execIn(t, fnJs(fullPrep, 'start'));
  if (!info || !info.vh) return null;
  const total = Math.min(info.h, 12000), vh = info.vh;
  const cut = info.h > 12000;
  const canvas = document.createElement('canvas');
  // sehr große Seiten etwas verkleinern (Speicher), sonst in voller Schärfe
  const k = Math.min(info.dpr, Math.sqrt(40e6 / (info.w * total)));
  canvas.width = Math.round(info.w * k); canvas.height = Math.round(total * k);
  const g = canvas.getContext('2d');
  try {
    for (let i = 0, y = 0; y < total; i++, y += vh) {
      const want = Math.min(y, Math.max(0, total - vh));
      const got = await execIn(t, fnJs(fullPrep, [want, i > 0]));
      const r = await cdpIn(t, 'Page.captureScreenshot', { format: 'png' });
      if (!r || !r.data) throw new Error('shot');
      const img = new Image();
      img.src = 'data:image/png;base64,' + r.data;
      await img.decode();
      const top = typeof got === 'number' ? got : want;
      g.drawImage(img, 0, Math.round(top * k), canvas.width, Math.round(img.naturalHeight * canvas.width / img.naturalWidth));
      if (top + vh >= total) break;
    }
  } finally { try { await execIn(t, fnJs(fullPrep, 'end')); } catch { /* egal */ } }
  return { data: canvas.toDataURL('image/jpeg', .9).split(',')[1], cut };
}
async function capturePage(t, full) {
  t = t || activeTab();
  if (!needWeb(t)) return;
  await liveTab(t);
  let data = null, cut = false;
  try {
    if (full) { const r = await captureFull(t); if (r) { data = r.data; cut = r.cut; } }
    else { const r = await cdpIn(t, 'Page.captureScreenshot', { format: 'png' }); data = r && r.data; }
  } catch { data = null; }
  if (!data) { toast(translate('Das Bildschirmfoto ist nicht gelungen.'), true); return; }
  if (cut) toast(translate('Sehr lange Seite – nur der obere Teil wurde aufgenommen.'), false, 'info');
  const stamp = new Date().toISOString().slice(0, 19).replace(/[:T]/g, '-');
  const jpg = full && data.startsWith('/9j/');
  const name = 'Lunera-' + (hostOf(t.url) || 'Seite').replace(/[^\w.-]+/g, '_') + '-' + stamp + (jpg ? '.jpg' : '.png');
  const el = h('div', { class: 'menu shot-menu' },
    h('div', { class: 'shot-prev' }, h('img', { src: (jpg ? 'data:image/jpeg;base64,' : 'data:image/png;base64,') + data, alt: '' })),
    mi('save', 'Speichern …', null, async () => { try { if (await call('save-bin', { b64: data, name })) toast(translate('Bildschirmfoto gespeichert'), false, 'check'); } catch (e) { toast(e.message, true); } }),
    mi('copy', 'In die Zwischenablage kopieren', null, async () => { try { await call('clip-image', { b64: data }); toast(translate('Bildschirmfoto kopiert'), false, 'check'); } catch (e) { toast(e.message, true); } }));
  openMenu(el, btnMenu);
}

// ---------- Bild-im-Bild: größtes Video der Seite in ein schwebendes Fenster
function pipPage() {
  return (async function () {
    if (document.pictureInPictureElement) { await document.exitPictureInPicture(); return 'exit'; }
    const v = [].slice.call(document.querySelectorAll('video')).filter(x => x.readyState > 0 && !x.disablePictureInPicture)
      .sort((a, b) => b.videoWidth * b.videoHeight - a.videoWidth * a.videoHeight)[0];
    if (!v) return 'none';
    try { await v.requestPictureInPicture(); return 'ok'; } catch (e) { return 'error'; }
  })();
}
async function pictureInPicture(t) {
  t = t || activeTab();
  if (!needWeb(t)) return;
  await liveTab(t);
  let r;
  try { r = await execIn(t, fnJs(pipPage), true); } catch { r = 'error'; }
  if (r === 'none') toast(translate('Auf dieser Seite läuft kein Video.'), false, 'info');
  else if (r !== 'ok' && r !== 'exit') toast(translate('Bild-im-Bild ist hier nicht verfügbar.'), true);
}

// ---------- Vorlesen (Stimmen von Windows, läuft offline in der Seite)
function ttsPage() {
  if (window.__lumenTTS) window.__lumenTTS.stop(true);
  const post = m => { try { if (window.chrome && chrome.webview) chrome.webview.postMessage(m); else if (window.CefSharp) CefSharp.PostMessage(m); } catch (e) { /* egal */ } };
  const sel = String(getSelection() || '').trim();
  const root = document.querySelector('article, main, [role=main]') || document.body;
  const txt = (sel || (root && root.innerText) || '').replace(/\s+/g, ' ').trim().slice(0, 30000);
  if (!txt || !window.speechSynthesis) return txt ? 'error' : 'empty';
  const chunks = [];
  let cur = '';
  for (let p of (txt.match(/[^.!?。！？]+[.!?。！？]*\s*/g) || [txt])) {
    if ((cur + p).length > 200 && cur) { chunks.push(cur); cur = ''; }
    while (p.length > 200) { chunks.push(p.slice(0, 200)); p = p.slice(200); }
    cur += p;
  }
  if (cur) chunks.push(cur);
  const ss = speechSynthesis, lang = (document.documentElement.lang || navigator.language || 'de').toLowerCase();
  let i = 0, rate = 1, gen = 0;
  const voice = () => {
    const vs = ss.getVoices(), b = lang.split('-')[0];
    return vs.find(v => v.lang.toLowerCase() === lang) || vs.find(v => v.lang.toLowerCase().indexOf(b) === 0) || null;
  };
  const next = g => {
    if (g !== gen) return;
    if (i >= chunks.length) { gen++; post('lumen-tts:end'); return; }
    const u = new SpeechSynthesisUtterance(chunks[i++]);
    const v = voice();
    if (v) { u.voice = v; u.lang = v.lang; } else u.lang = lang;
    u.rate = rate;
    u.onend = () => next(g);
    u.onerror = e => { if (g !== gen || e.error === 'interrupted' || e.error === 'canceled') return; gen++; post('lumen-tts:error'); };
    ss.speak(u);
  };
  window.__lumenTTS = {
    pause: () => ss.pause(), resume: () => ss.resume(),
    stop: quiet => { gen++; ss.cancel(); if (!quiet) post('lumen-tts:end'); },
    rate: r => { rate = r; gen++; const g = gen; ss.cancel(); i = Math.max(0, i - 1); setTimeout(() => next(g), 60); }
  };
  ss.cancel();
  const go = () => { const g = ++gen; post('lumen-tts:start'); next(g); };
  if (ss.getVoices().length) go();
  else { let done = false; ss.onvoiceschanged = () => { if (!done) { done = true; go(); } }; setTimeout(() => { if (!done) { done = true; go(); } }, 700); }
  return 'ok';
}
let ttsBar = null;
async function readAloud(t) {
  t = t || activeTab();
  if (!needWeb(t)) return;
  if (ttsBar && ttsBar.tab === t.id) { execIn(t, 'window.__lumenTTS&&window.__lumenTTS.stop()').catch(() => {}); hideTtsBar(); return; }
  await liveTab(t);
  let r;
  try { r = await execIn(t, fnJs(ttsPage), true); } catch { r = 'error'; }
  if (r === 'empty') toast(translate('Auf dieser Seite gibt es keinen Text zum Vorlesen.'), false, 'info');
  else if (r !== 'ok') toast(translate('Vorlesen ist hier nicht möglich.'), true);
}
function showTtsBar(tabId) {
  hideTtsBar();
  const t = tabById(tabId);
  if (!t) return;
  let paused = false;
  const run = js => execIn(t, 'window.__lumenTTS&&window.__lumenTTS.' + js).catch(() => {});
  const pp = iconBtn('pause', translate('Pause'), () => {
    paused = !paused;
    run(paused ? 'pause()' : 'resume()');
    pp.replaceChildren(icon(paused ? 'play' : 'pause'));
    pp.title = translate(paused ? 'Fortsetzen' : 'Pause');
  });
  const speed = selectEl([['0.8', '0,8×'], ['1', '1×'], ['1.25', '1,25×'], ['1.5', '1,5×'], ['2', '2×']], '1', v => run('rate(' + Number(v) + ')'));
  const el = h('div', { class: 'tts-bar glass glass-strong' }, icon('volume'), h('span', { class: 'tts-l', translate: 'no' }, translate('Vorlesen') + ' · ' + (t.title || hostOf(t.url))),
    pp, iconBtn('stop', translate('Stopp'), () => { run('stop()'); hideTtsBar(); }), speed);
  el.tab = tabId;
  document.body.append(el);
  ttsBar = el;
  setHole('tts', el);
}
function hideTtsBar() {
  if (!ttsBar) return;
  ttsBar.remove();
  ttsBar = null;
  setHole('tts', null);
}

// ---------- Leseansicht: der Artikel ohne Werbung und Menüs, über der Seite (Schriftgröße, Schriftart, hell/dunkel/Sepia)
function readerPage(P) {
  const ID = '__lumen_reader';
  const old = document.getElementById(ID);
  if (old) { if (window.__lumenReaderClose) window.__lumenReaderClose(); else { old.remove(); document.documentElement.style.overflow = window.__lumenReaderOv || ''; } return 'closed'; }
  const len = n => n ? (n.textContent || '').replace(/\s+/g, ' ').trim().length : 0;   // textContent: ohne Neuberechnung des Layouts (schnell)
  const BAD = /comment|footer|nav|sidebar|advert|\bads?\b|share|social|promo|related|cookie|banner|subscribe|newsletter|popup|modal|menu|breadcrumb/i;
  const score = new Map();
  for (const p of document.querySelectorAll('p, pre, blockquote, td')) {
    const l = len(p);
    if (l < 60) continue;
    const s = 1 + Math.min(3, l / 100) + (p.textContent.match(/,/g) || []).length * .3;
    [[p.parentElement, 1], [p.parentElement && p.parentElement.parentElement, .5]].forEach(([n, w]) => {
      if (!n || n === document.documentElement) return;
      const bad = BAD.test(String(n.className && n.className.baseVal === undefined ? n.className : '') + ' ' + (n.id || '')) ? .3 : 1;
      score.set(n, (score.get(n) || 0) + s * w * bad);
    });
  }
  let best = null, bs = 0;
  score.forEach((s, n) => { if (s > bs) { bs = s; best = n; } });
  const art = document.querySelector('article');
  if (art && len(art) > len(best) * .6) best = art;
  if (!best || len(best) < 400) return 'none';
  const KEEP = /^(H[1-6]|P|UL|OL|LI|BLOCKQUOTE|PRE|CODE|IMG|FIGURE|FIGCAPTION|A|EM|STRONG|B|I|BR|HR|TABLE|THEAD|TBODY|TR|TD|TH|SUP|SUB|MARK|DL|DT|DD)$/;
  const DROP = /^(SCRIPT|STYLE|NOSCRIPT|IFRAME|FORM|BUTTON|INPUT|SELECT|TEXTAREA|SVG|CANVAS|VIDEO|AUDIO|NAV|ASIDE|FOOTER|HEADER|OBJECT|EMBED|TEMPLATE|DIALOG)$/;
  const clean = (src, out) => {
    for (let c = src.firstChild; c; c = c.nextSibling) {
      if (c.nodeType === 3) { out.appendChild(document.createTextNode(c.nodeValue)); continue; }
      if (c.nodeType !== 1) continue;
      const tag = c.tagName;
      if (DROP.test(tag) || c.hidden || c.getAttribute('aria-hidden') === 'true') continue;
      const cls = String(c.className && c.className.baseVal === undefined ? c.className : '') + ' ' + (c.id || '');
      if (tag !== 'P' && BAD.test(cls) && len(c) < 1000) continue;
      if (KEEP.test(tag)) {
        const e = document.createElement(tag);
        if (tag === 'A') { const href = c.href; if (/^https?:/i.test(href)) { e.href = href; e.target = '_blank'; e.rel = 'noopener noreferrer'; } }
        if (tag === 'IMG') {
          const s = c.currentSrc || c.src || c.getAttribute('data-src') || '';
          if (!/^(https?:|data:image\/)/i.test(s)) continue;
          e.src = s; e.alt = c.alt || ''; e.loading = 'lazy';
        }
        clean(c, e);
        out.appendChild(e);
      } else clean(c, out);
    }
  };
  const body = document.createElement('div');
  clean(best, body);
  const h1 = document.querySelector('h1');
  const title = (h1 && len(h1) > 8 ? h1.innerText : document.title || '').trim();
  const first = body.querySelector('h1');
  if (first && first.textContent.trim() === title) first.remove();
  const host = document.createElement('div');
  host.id = ID;
  host.style.cssText = 'position:fixed;inset:0;z-index:2147483647;';
  const sr = host.attachShadow({ mode: 'closed' });
  const st = { size: P.size || 19, serif: P.serif !== false, theme: P.theme || 'light' };
  const css = document.createElement('style');
  css.textContent = ':host{all:initial}.wrap{position:absolute;inset:0;overflow:auto;background:var(--bg);color:var(--fg);transition:background .2s,color .2s}'
    + '.wrap.light{--bg:#fbfaf7;--fg:#1d1f24;--mut:#6b6f78;--ln:#2c5fd6;--bar:rgba(251,250,247,.9)}.wrap.dark{--bg:#15161c;--fg:#e8e8ea;--mut:#9a9ca6;--ln:#8ab4ff;--bar:rgba(21,22,28,.9)}'
    + '.wrap.sepia{--bg:#f4ecd8;--fg:#3b2f22;--mut:#7b6a55;--ln:#8a4b12;--bar:rgba(244,236,216,.92)}'
    + '.bar{position:sticky;top:0;display:flex;gap:6px;justify-content:center;align-items:center;padding:10px;background:var(--bar);backdrop-filter:blur(10px);z-index:1;font:600 13px/1 system-ui,Segoe UI,sans-serif}'
    + '.bar button{all:unset;cursor:pointer;padding:7px 11px;border-radius:9px;color:var(--fg);box-shadow:inset 0 0 0 1px color-mix(in srgb,var(--fg) 18%,transparent)}.bar button:hover{background:color-mix(in srgb,var(--fg) 8%,transparent)}.bar .x{margin-left:14px}'
    + 'article{max-width:720px;margin:0 auto;padding:28px 24px 80px;line-height:1.65;font-size:var(--fs);font-family:var(--ff)}'
    + 'article h1.t{font-size:1.9em;line-height:1.2;margin:.3em 0 .2em}.meta{color:var(--mut);font:14px system-ui,Segoe UI,sans-serif;margin-bottom:1.6em}'
    + 'article img{max-width:100%;height:auto;border-radius:8px}article a{color:var(--ln)}article pre{overflow:auto;padding:12px;border-radius:8px;background:color-mix(in srgb,var(--fg) 7%,transparent)}'
    + 'article blockquote{margin:1em 0;padding-left:1em;border-left:3px solid color-mix(in srgb,var(--fg) 25%,transparent);color:var(--mut)}article table{border-collapse:collapse}article td,article th{border:1px solid color-mix(in srgb,var(--fg) 15%,transparent);padding:4px 8px}';
  const wrap = document.createElement('div');
  const bar = document.createElement('div'); bar.className = 'bar';
  const btn = (label, fn, cls) => { const b = document.createElement('button'); b.textContent = label; if (cls) b.className = cls; b.addEventListener('click', fn); bar.appendChild(b); return b; };
  const article = document.createElement('article');
  const apply = () => {
    wrap.className = 'wrap ' + st.theme;
    article.style.setProperty('--fs', st.size + 'px');
    article.style.setProperty('--ff', st.serif ? 'Georgia,Cambria,"Times New Roman",serif' : 'system-ui,"Segoe UI",sans-serif');
    themeBtn.textContent = P.l[st.theme];
    fontBtn.textContent = st.serif ? P.l.sans : P.l.serif;
  };
  btn('A−', () => { st.size = Math.max(14, st.size - 1); apply(); }).title = P.l.smaller;
  btn('A+', () => { st.size = Math.min(30, st.size + 1); apply(); }).title = P.l.bigger;
  const fontBtn = btn('', () => { st.serif = !st.serif; apply(); });
  const themeBtn = btn('', () => { st.theme = { light: 'sepia', sepia: 'dark', dark: 'light' }[st.theme]; apply(); });
  const close = () => { host.remove(); document.documentElement.style.overflow = window.__lumenReaderOv || ''; removeEventListener('keydown', onKey, true); };
  const onKey = e => { if (e.key === 'Escape') { e.preventDefault(); close(); } };
  window.__lumenReaderClose = close;
  btn('✕ ' + P.l.close, close, 'x');
  const t = document.createElement('h1'); t.className = 't'; t.textContent = title;
  const meta = document.createElement('div'); meta.className = 'meta'; meta.textContent = location.hostname.replace(/^www\./, '');
  article.append(t, meta, body);
  wrap.append(bar, article);
  sr.append(css, wrap);
  apply();
  window.__lumenReaderOv = document.documentElement.style.overflow;
  document.documentElement.style.overflow = 'hidden';
  document.documentElement.appendChild(host);
  addEventListener('keydown', onKey, true);
  return 'ok';
}
async function openReader(t) {
  t = t || activeTab();
  if (!needWeb(t)) return;
  await liveTab(t);
  const P = { size: 19, serif: true, theme: mode() === 'dark' ? 'dark' : 'light',
    l: { close: translate('Schließen'), bigger: translate('Schrift größer'), smaller: translate('Schrift kleiner'), serif: translate('Mit Serifen'), sans: translate('Ohne Serifen'),
      light: translate('Hell'), dark: translate('Dunkel'), sepia: translate('Sepia') } };
  let r;
  try { r = await execIn(t, fnJs(readerPage, P)); } catch { r = 'error'; }
  if (r === 'none') toast(translate('Für diese Seite gibt es keine Leseansicht.'), false, 'info');
  else if (r === 'error' || r == null) toast(translate('Die Leseansicht ließ sich nicht öffnen.'), true);
  else send('focus-content');
}

// ---------- Nicht stören
function toggleDnd() {
  S.settings.dnd = !S.settings.dnd;
  saveUser('settings', 150);
  applyTheme();   // schickt die Schalter an den Host (prefs)
  toast(translate(S.settings.dnd ? 'Nicht stören ist an: keine Benachrichtigungen, selbst startende Videos bleiben stumm' : 'Nicht stören ist aus'), false, 'bellOff');
}

// ---------- Notizen (pro Konto, über die Einstellungen auch auf anderen Geräten)
function notesList() { if (!Array.isArray(S.settings.notes)) S.settings.notes = []; return S.settings.notes; }
function openNotes() {
  const list = h('div', { class: 'notes-list' });
  const ta = h('textarea', { class: 'input notes-text', placeholder: translate('Schreibe etwas …'), spellcheck: 'true' });
  let cur = null, tm = 0, drawTm = 0;
  const title = n => (n.text.split('\n').find(l => l.trim()) || translate('Neue Notiz')).trim().slice(0, 60);
  const when = n => new Date(n.t).toLocaleString(locale(), { dateStyle: 'medium', timeStyle: 'short' });
  const save = () => { clearTimeout(tm); tm = setTimeout(() => saveUser('settings', 100), 400); };
  const draw = () => {
    const ns = notesList().slice().sort((a, b) => b.t - a.t);
    list.replaceChildren(...(ns.length ? ns.map(n => h('button', { class: 'note-row' + (n === cur ? ' sel' : ''), type: 'button', onclick: () => pick(n) },
      h('b', { translate: 'no' }, title(n)), h('small', null, when(n)))) : [h('div', { class: 'hint', style: 'padding:10px' }, translate('Noch keine Notizen'))]));
  };
  const pick = n => { cur = n || null; ta.value = cur ? cur.text : ''; ta.disabled = !cur; draw(); if (cur) setTimeout(() => ta.focus(), 20); };
  const add = () => {
    const n = { id: 'n' + Date.now().toString(36), text: '', t: Date.now() };
    notesList().push(n);
    if (notesList().length > 200) S.settings.notes = notesList().slice(-200);
    pick(n); save();
  };
  ta.addEventListener('input', () => {
    if (!cur) return;
    cur.text = ta.value.slice(0, 20000);
    cur.t = Date.now();
    save();
    clearTimeout(drawTm); drawTm = setTimeout(draw, 300);
  });
  const del = iconBtn('trash', translate('Notiz löschen'), () => {
    if (!cur) return;
    S.settings.notes = notesList().filter(x => x !== cur);
    save();
    pick(notesList().slice().sort((a, b) => b.t - a.t)[0]);
  });
  const latest = notesList().slice().sort((a, b) => b.t - a.t)[0];
  openPanel(h('div', { class: 'panel notes-panel glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('note'), h('h2', null, 'Notizen'), iconBtn('plus', translate('Neue Notiz'), add), del, iconBtn('x', 'Schließen (Esc)', () => closeOverlay())),
    h('div', { class: 'notes-body' }, list, ta)), { focus: false, onClose: () => { clearTimeout(tm); saveUser('settings', 50); } });
  if (latest) pick(latest); else add();
}

// ---------- Sitzungen speichern und später wieder öffnen
function sessList() { if (!Array.isArray(S.settings.savedSessions)) S.settings.savedSessions = []; return S.settings.savedSessions; }
async function saveNamedSession() {
  const d = sessionData();
  if (!d.tabs.length) { toast(translate('Es sind keine Tabs zum Speichern offen.'), false, 'info'); return; }
  const def = new Date().toLocaleString(locale(), { dateStyle: 'medium', timeStyle: 'short' });
  const name = await promptDialog(translate('Sitzung speichern'), def, translate('Speichern'), 'save', d.tabs.length + ' ' + translate(d.tabs.length === 1 ? 'Tab wird gespeichert.' : 'Tabs werden gespeichert.'));
  if (!name) return;
  sessList().unshift({ id: 's' + Date.now().toString(36), name, t: Date.now(), tabs: d.tabs.slice(0, 100).map(x => ({ url: x.url, title: x.title })) });
  S.settings.savedSessions = sessList().slice(0, 30);
  saveUser('settings', 150);
  toast(translate('Sitzung gespeichert') + ': ' + name, false, 'check');
}
function openSessions() {
  const body = h('div', { class: 'sess-list' });
  const draw = () => {
    const ss = sessList();
    body.replaceChildren(...(ss.length ? ss.map(s => h('div', { class: 'sess-row' },
      h('div', { class: 'sess-l' }, h('b', { translate: 'no' }, s.name), h('small', null, s.tabs.length + ' ' + translate(s.tabs.length === 1 ? 'Tab' : 'Tabs') + ' · ' + new Date(s.t).toLocaleDateString(locale()))),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => { closeOverlay(); openSavedSession(s); } }, icon('external'), 'Öffnen'),
      iconBtn('edit', translate('Umbenennen'), async () => { const n = await promptDialog(translate('Sitzung umbenennen'), s.name, translate('Speichern')); if (n) { s.name = n; saveUser('settings', 150); } openSessions(); }),
      iconBtn('trash', translate('Löschen'), () => { S.settings.savedSessions = sessList().filter(x => x !== s); saveUser('settings', 150); draw(); })))
      : [h('div', { class: 'hint' }, translate('Noch keine gespeicherten Sitzungen. Über ⋮ → Werkzeuge → „Sitzung speichern …“ sicherst du die offenen Tabs unter einem Namen.'))]));
  };
  draw();
  openPanel(h('div', { class: 'panel glass glass-strong sess-panel' },
    h('div', { class: 'panel-head' }, icon('history'), h('h2', null, 'Gespeicherte Sitzungen'), iconBtn('plus', translate('Sitzung speichern …'), () => { closeOverlay(true); saveNamedSession(); }), iconBtn('x', 'Schließen (Esc)', () => closeOverlay())),
    h('div', { class: 'panel-body' }, body)), { focus: false });
}
async function openSavedSession(s) {
  let first = true;
  for (const x of s.tabs) {
    if (!x || !x.url) continue;
    await newTab(x.url, { active: first, lazy: !first, title: x.title, end: true });
    first = false;
  }
  toast(translate('Sitzung geöffnet') + ': ' + s.name, false, 'check');
}

// ---------- Arbeitsbereiche: eigene Tab-Sätze mit Farbe, schnell umschaltbar (angeheftete Tabs gelten überall)
function wsList() { const w = S.settings && S.settings.workspaces; return Array.isArray(w) ? w : []; }
function wsCurrent() { const c = S.settings && S.settings.wsCurrent; return c && wsList().some(w => w.id === c) ? c : null; }
function wsOf(t) { return t.ws && wsList().some(w => w.id === t.ws) ? t.ws : null; }
function inWs(t) { return !!t.pinned || !!t.virtual || wsOf(t) === wsCurrent(); }
function visibleTabs() { return S.tabs.filter(inWs); }
function wsBtnAnchor() { const b = document.getElementById('ws-bar'); return b && b.offsetWidth ? b : btnMenu; }
async function switchWorkspace(id) {
  const cur = wsCurrent();
  if (cur === (id || null)) return;
  const a = activeTab();
  if (a && !a.pinned && !a.virtual) { const w = wsList().find(x => x.id === cur); if (w) w.lastActive = a.id; else S.settings.wsHomeLast = a.id; }
  S.settings.wsCurrent = id || null;
  saveUser('settings', 150);
  renderWsBar();
  renderTabs();
  const vis = visibleTabs().filter(t => !t.pinned && !t.virtual);
  const want = id ? (wsList().find(x => x.id === id) || {}).lastActive : S.settings.wsHomeLast;
  const tgt = vis.find(t => t.id === want) || vis[vis.length - 1];
  if (tgt) activate(tgt.id);
  else await newTab(null, { active: true });
  saveSession();
}
function workspaceMenu(anchor) {
  const cur = wsCurrent(), ws = wsList();
  const row = (id, name, color) => h('button', { class: 'mi ws-mi' + (cur === id ? ' on' : ''), type: 'button', onclick: () => { closeOverlay(); switchWorkspace(id); } },
    h('span', { class: 'gdot', style: '--gc:' + (color ? groupColor(color) : 'var(--text-2)') }), h('span', { translate: id ? 'no' : null }, name), cur === id ? icon('check') : null);
  const curW = ws.find(w => w.id === cur);
  const el = h('div', { class: 'menu' },
    h('div', { class: 'menu-label' }, 'Arbeitsbereiche'),
    row(null, translate('Ohne Arbeitsbereich'), null),
    ...ws.map(w => row(w.id, w.name, w.color)),
    msep(),
    mi('plus', 'Neuer Arbeitsbereich …', null, () => newWorkspace()),
    curW ? mi('edit', 'Arbeitsbereich umbenennen …', null, async () => { const n = await promptDialog(translate('Arbeitsbereich umbenennen'), curW.name, translate('Speichern'), 'layers'); if (n) { curW.name = n; saveUser('settings', 150); renderWsBar(); } }) : null,
    curW ? h('div', { class: 'mrow ws-colors' }, GROUP_COLORS.map(([c]) => h('button', { class: 'gcol' + (curW.color === c ? ' on' : ''), type: 'button', style: '--gc:' + groupColor(c), title: c,
      onclick: () => { curW.color = c; saveUser('settings', 150); renderWsBar(); closeOverlay(); } }))) : null,
    curW ? mi('trash', 'Arbeitsbereich löschen …', null, () => deleteWorkspace(curW), 'danger') : null);
  openMenu(el, anchor, anchor && anchor.id === 'ws-bar' ? { alignLeft: true } : {});
}
async function newWorkspace() {
  const name = await promptDialog(translate('Neuer Arbeitsbereich'), '', translate('Anlegen'), 'layers', translate('Jeder Arbeitsbereich hat seine eigenen Tabs.'));
  if (!name) return;
  const used = new Set(wsList().map(w => w.color));
  const color = (GROUP_COLORS.find(([c]) => !used.has(c)) || GROUP_COLORS[0])[0];
  const w = { id: 'w' + Date.now().toString(36), name, color };
  S.settings.workspaces = [...wsList(), w].slice(0, 12);
  saveUser('settings', 150);
  await switchWorkspace(w.id);
}
async function deleteWorkspace(w) {
  const n = S.tabs.filter(t => wsOf(t) === w.id).length;
  const ok = await askDialog(translate('Arbeitsbereich löschen?'), '„' + w.name + '“ – ' + n + ' ' + translate(n === 1 ? 'Tab wandert nach „Ohne Arbeitsbereich“.' : 'Tabs wandern nach „Ohne Arbeitsbereich“.'), translate('Löschen'), translate('Abbrechen'), 'layers');
  if (!ok) return;
  for (const t of S.tabs) if (t.ws === w.id) t.ws = null;
  S.settings.workspaces = wsList().filter(x => x !== w);
  if (S.settings.wsCurrent === w.id) S.settings.wsCurrent = null;
  saveUser('settings', 150);
  renderWsBar(); renderTabs(); saveSession();
}
function renderWsBar() {
  const side = document.getElementById('sidebar'), pinned = document.getElementById('pinned');
  if (!side || !pinned) return;
  let bar = document.getElementById('ws-bar');
  const ws = wsList();
  if (!ws.length) { if (bar) bar.remove(); return; }
  if (!bar) {
    bar = h('button', { id: 'ws-bar', class: 'ws-bar', type: 'button', onclick: () => workspaceMenu(bar) });
    side.insertBefore(bar, pinned);
  }
  const cur = ws.find(w => w.id === wsCurrent());
  bar.title = translate('Arbeitsbereich') + ': ' + (cur ? cur.name : translate('Ohne Arbeitsbereich'));
  bar.replaceChildren(h('span', { class: 'gdot', style: '--gc:' + (cur ? groupColor(cur.color) : 'var(--text-2)') }),
    h('span', { class: 'ws-name', translate: cur ? 'no' : null }, cur ? cur.name : translate('Ohne Arbeitsbereich')), icon('down', 'ws-chev'));
}

// ---------- Website-Berechtigungen (Kamera, Mikrofon, Standort, Benachrichtigungen …)
const PERM_LABEL = { Microphone: 'Mikrofon', Camera: 'Kamera', Geolocation: 'Standort', Notifications: 'Benachrichtigungen', OtherSensors: 'Bewegungssensoren',
  ClipboardRead: 'Zwischenablage lesen', MultipleAutomaticDownloads: 'Mehrere Downloads', FileReadWrite: 'Dateien bearbeiten', Autoplay: 'Automatische Wiedergabe',
  LocalFonts: 'Schriftarten des PCs', MidiSystemExclusiveMessages: 'MIDI-Geräte', WindowManagement: 'Fenster verwalten' };
async function openPermissions() {
  let items;
  try { items = await call('perm-list'); } catch (e) {
    toast(translate(e && e.message === 'unsupported' ? 'Mit der eingebauten Engine nicht verfügbar.' : 'Die Berechtigungen ließen sich nicht lesen.'), true);
    return;
  }
  items = (items || []).filter(x => PERM_LABEL[x.kind]);
  const body = h('div', { class: 'perm-list' });
  const draw = () => {
    const by = new Map();
    for (const it of items) { if (!by.has(it.origin)) by.set(it.origin, []); by.get(it.origin).push(it); }
    body.replaceChildren(...(by.size ? [...by.entries()].sort((a, b) => a[0].localeCompare(b[0])).map(([origin, list]) => h('div', { class: 'perm-site' },
      h('div', { class: 'perm-host', translate: 'no' }, icon('globe'), origin.replace(/^https?:\/\//, '')),
      ...list.map(it => h('div', { class: 'perm-row' }, h('span', null, translate(PERM_LABEL[it.kind])),
        selectEl([['Default', translate('Fragen')], ['Allow', translate('Erlauben')], ['Deny', translate('Blockieren')]], it.state, async v => {
          try { await call('perm-set', { origin: it.origin, kind: it.kind, state: v }); it.state = v; if (v === 'Default') { items = items.filter(x => x !== it); draw(); } }
          catch (e) { toast(e.message, true); }
        })))))
      : [h('div', { class: 'hint' }, translate('Keine Website hat bisher besondere Rechte bekommen oder wurde blockiert.'))]));
  };
  draw();
  openPanel(h('div', { class: 'panel glass glass-strong perm-panel' },
    h('div', { class: 'panel-head' }, icon('shield'), h('h2', null, 'Website-Berechtigungen'), iconBtn('x', 'Schließen (Esc)', () => closeOverlay())),
    h('div', { class: 'panel-body' }, h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Was Websites dürfen. „Fragen“ setzt die Entscheidung zurück.'), body)), { focus: false });
}

// ---------- Geteilte Ansicht: zwei Tabs nebeneinander (Spalt in der Mitte verschiebbar)
function splitMenu(t) {
  t = t || activeTab();
  if (!t) return;
  if (S.split) { endSplit(); return; }
  if (t.virtual) { toast(translate('Das geht nur mit Webseiten-Tabs.'), false, 'info'); return; }
  if (innerWidth < 700) { toast(translate('Das Fenster ist zu schmal für die geteilte Ansicht.'), true); return; }
  const others = visibleTabs().filter(x => x !== t && !x.virtual).slice(-14).reverse();
  const el = h('div', { class: 'menu' },
    h('div', { class: 'menu-label' }, 'Rechts daneben zeigen'),
    mi('plus', 'Neuer Tab', null, async () => { const n = await newTab(null, { active: false, after: t.id }); if (n) startSplitWith(t, n); }),
    others.length ? msep() : null,
    ...others.map(o => h('button', { class: 'mi', type: 'button', onclick: () => { closeOverlay(); startSplitWith(t, o); } }, favEl(o), h('span', { translate: 'no' }, tabTitle(o)))));
  openMenu(el, btnMenu);
}
async function startSplitWith(a, b) {
  if (!a || !b || a === b) return;
  await liveTab(a); await liveTab(b);
  if (S.active !== a.id) setActive(a.id, true);
  S.split = { a: a.id, b: b.id };
  try { await call('split', { a: a.id, b: b.id, ratio: S.settings.splitRatio || .5 }); } catch { S.split = null; }
  renderTabs();
  send('focus-content');
}
function endSplit() {
  if (!S.split) return;
  S.split = null;
  send('split', { off: true });
  renderTabs();
}

// ---------- Tab-Vorschau beim Darüberfahren (Bild der Seite vom letzten Mal, als sie sichtbar war)
const thumbs = new Map();
let thumbTimer = 0, tipTimer = 0, tipEl = null;
function scheduleThumb(ms) { clearTimeout(thumbTimer); thumbTimer = setTimeout(takeThumb, ms); }
async function takeThumb() {
  const t = activeTab();
  if (!webTab(t) || t.lazy || overlay || freezeState !== 'off' || sideAnimating || S.fs || S.split || document.hidden || S.settings.tabPreview === false) { scheduleThumb(20000); return; }
  try {
    const img = await call('thumb', { tab: t.id });
    if (img) { thumbs.delete(t.id); thumbs.set(t.id, img); while (thumbs.size > 40) thumbs.delete(thumbs.keys().next().value); }
  } catch { /* egal */ }
  scheduleThumb(20000);
}
function tabHover(t, el, on) {
  clearTimeout(tipTimer);
  if (!on) { hideTabTip(); return; }
  if (S.settings.tabPreview === false) return;
  tipTimer = setTimeout(() => showTabTip(t, el), 420);
}
function showTabTip(t, el) {
  hideTabTip();
  if (!el.isConnected || overlay || document.body.classList.contains('tab-dragging') || document.body.classList.contains('side-moving')) return;
  for (const id of [...thumbs.keys()]) if (!tabById(id)) thumbs.delete(id);
  const img = t.id !== S.active ? thumbs.get(t.id) : null;
  const tip = h('div', { class: 'tab-tip glass glass-strong' + (img ? ' has-img' : '') },
    img ? h('img', { src: img, alt: '' }) : null,
    h('b', { translate: 'no' }, tabTitle(t)),
    t.url && !isNewtab(t.url) ? h('small', { translate: 'no' }, prettyUrl(t.pendingUrl || t.url)) : null);
  document.body.append(tip);
  const r = el.getBoundingClientRect(), w = tip.offsetWidth, ht = tip.offsetHeight;
  const below = !!el.closest('#strip-tabs');
  let x = below ? r.left : r.right + 8, y = below ? r.bottom + 6 : r.top;
  x = Math.max(8, Math.min(x, innerWidth - w - 8));
  y = Math.max(8, Math.min(y, innerHeight - ht - 8));
  tip.style.left = x + 'px'; tip.style.top = y + 'px';
  tipEl = tip;
  setHole('tabtip', tip);
}
function hideTabTip() {
  clearTimeout(tipTimer);
  if (!tipEl) return;
  tipEl.remove();
  tipEl = null;
  setHole('tabtip', null);
}

// ---------- Ganze Tab-Gruppe am Gruppenkopf ziehen (Reihenfolge in der Leiste)
function startGroupDrag(e, g, el) {
  if (e.button !== 0) return;
  const sx = e.clientX, sy = e.clientY, horiz = !!el.closest('#strip-tabs');
  let moving = false, lastKey = '';
  const move = ev => {
    if (!moving) {
      if (Math.hypot(ev.clientX - sx, ev.clientY - sy) < 6) return;
      moving = true;
      el.classList.add('dragging');
      document.body.classList.add('tab-dragging');
      hideTabTip();
    }
    const hit = document.elementFromPoint(ev.clientX, ev.clientY);
    const unit = hit && hit.closest ? hit.closest('.tab, .tab-group') : null;
    if (!unit || unit === el || !el.parentElement || !el.parentElement.contains(unit)) return;
    let target;
    if (unit.classList.contains('tab-group')) {
      const tg = groupById(unit.dataset.group);
      if (!tg || tg.id === g.id) return;
      target = groupTabs(tg);
    } else {
      const tt = elTab.get(unit);
      if (!tt || tt.pinned || tt.group === g.id) return;
      const tg = tt.group && groupById(tt.group);
      target = tg ? groupTabs(tg) : [tt];
    }
    const mine = groupTabs(g);
    if (!mine.length || !target.length) return;
    const r = unit.getBoundingClientRect();
    const after = horiz ? ev.clientX > r.left + r.width / 2 : ev.clientY > r.top + r.height / 2;
    const key = target[0].id + ':' + after;
    if (key === lastKey) return;
    lastKey = key;
    S.tabs = S.tabs.filter(t => !mine.includes(t));
    const at = after ? S.tabs.indexOf(target[target.length - 1]) + 1 : S.tabs.indexOf(target[0]);
    S.tabs.splice(Math.max(0, at), 0, ...mine);
    renderTabs();
  };
  const up = () => {
    removeEventListener('pointermove', move, true);
    removeEventListener('pointerup', up, true);
    if (!moving) return;
    el.classList.remove('dragging');
    document.body.classList.remove('tab-dragging');
    justDragged = Date.now();
    cleanupGroups(); renderTabs(); saveSession();
  };
  addEventListener('pointermove', move, true);
  addEventListener('pointerup', up, true);
}

// ---------------------------------------------------------------- Willkommen und Ersteinrichtung (erster Start)
// Schritte gleiten weich ineinander (nur Verschieben und Einblenden – das läuft flüssig auf der Grafikkarte).
const keyOf = id => { const r = geckoKeys().find(x => x[2] === id); return r ? hotkeyLabel(r[1][0]) : ''; };
function tourFacts() {
  const vault = keyOf('vault'), priv = keyOf('key_privatebrowsing');
  return [
    ['shieldCheck', translate('Werbung und Tracker werden von Anfang an blockiert.')],
    ['lock', vault ? translate('Lunera Vault füllt Anmeldungen aus: über das Schloss im Eingabefeld oder mit {key}.').replace('{key}', vault)
      : translate('Lunera Vault füllt Anmeldungen aus: über das Schloss im Eingabefeld.')],
    priv ? ['incognito', translate('{key} öffnet ein privates Fenster.').replace('{key}', priv)] : null
  ].filter(Boolean);
}
// Nach „Als Standardbrowser“: bis zu 2 Minuten prüfen, ob Windows Lunera übernommen hat
function watchDefault(btn, sub, status) {
  clearInterval(watchDefault.t);
  let n = 0;
  watchDefault.t = setInterval(async () => {
    if (++n > 80 || !btn.isConnected) { clearInterval(watchDefault.t); return; }
    let v = false;
    try { v = await call('is-default'); } catch { /* egal */ }
    if (!v) return;
    clearInterval(watchDefault.t);
    btn.classList.add('done');
    sub.textContent = 'Lunera ist dein Standardbrowser';
    if (status) status.textContent = '';
    toast('Lunera ist jetzt dein Standardbrowser', false, 'check');
  }, 1500);
}

async function openWelcome() {
  const set = (k, v) => { S.settings[k] = v; saveUser('settings', 150); };
  let step = 0, dir = 1;
  const stage = h('div', { class: 'wl-stage' });
  const dots = h('div', { class: 'wl-dots' });
  const back = h('button', { class: 'btn', type: 'button' }, 'Zurück');
  const next = h('button', { class: 'btn btn-primary', type: 'button' }, 'Weiter');
  const skip = h('button', { class: 'link', type: 'button' }, 'Überspringen');
  const done = () => { kv.set('onboarded', true); closeOverlay(); };
  const steps = [
    () => h('div', { class: 'wl-hero' },
      h('div', { class: 'wl-logo', html: logoSvg(84) }),
      h('h1', null, 'Lunera einrichten'),
      h('p', null, 'Design, Suchmaschine, Import, Standardbrowser und weitere Optionen.')),
    () => {
      const mark = el => { box.querySelectorAll('.tint-card').forEach(b => b.classList.toggle('active', b === el)); };
      const tintKey = tintKeyNow();
      const tintGrid = h('div', { class: 'tint-grid' }, Object.entries(TINTS).map(([k, t]) => h('button', { class: 'tint-card' + (tintKey === k ? ' active' : ''), type: 'button', 'data-k': k, onclick: e => {
        set('style', 'flat'); set('tint', k); applyTheme(); mark(e.currentTarget);
      } }, h('span', { class: 'tc-prev' }, tintPrev(t)), h('b', null, t.label))));
      const ownPick = h('input', { type: 'color', class: 'tint-own-pick', tabindex: '-1', value: tintKey === 'farben' ? colorList()[0] : '#5b6bb0', 'aria-label': 'Farbe wählen' });
      const ownCard = h('button', { class: 'tint-card tint-own' + (tintKey === 'farben' ? ' active' : ''), type: 'button', 'data-k': 'farben', onclick: e => {
        if (e.target === ownPick) return;
        if (S.settings.tint !== 'farben') useOwn();
        ownPick.click();
      } }, h('span', { class: 'tc-prev' }, tintPrev(hexTint(ownPick.value))), h('b', null, 'Eigene'), ownPick);
      const useOwn = () => {
        set('style', 'flat'); set('custom', { ...customColors(), colors: [ownPick.value], bg1: ownPick.value }); set('tint', 'farben'); applyTheme(); mark(ownCard); refresh();
      };
      ownPick.addEventListener('input', useOwn);
      tintGrid.append(ownCard);
      const refresh = () => {
        tintGrid.querySelectorAll('.tint-card').forEach(b => b.querySelector('.tc-prev').replaceChildren(...tintPrev(b === ownCard ? hexTint(ownPick.value) : TINTS[b.dataset.k])));
      };
      const box = h('div', null, h('h2', null, 'Wie soll Lunera aussehen?'), h('p', { class: 'wl-sub' }, 'Du kannst das jederzeit in den Einstellungen ändern.'),
        h('div', { class: 'wl-row' }, themeSeg(refresh)),
        tintGrid);
      return box;
    },
    () => {
      const opt = (v, title, desc) => h('button', { class: 'wl-choice' + ((S.settings.layout || 'vertical') === v ? ' active' : ''), type: 'button', onclick: e => {
        set('layout', v); applyLayout(); renderStatic();
        e.currentTarget.parentElement.querySelectorAll('.wl-choice').forEach(b => b.classList.toggle('active', b === e.currentTarget));
      } }, h('span', { class: 'wl-illu ' + v + (IS_MAC ? ' mac' : '') }, h('i'), h('i'), h('i')), h('b', null, title), h('span', null, desc));
      return h('div', null, h('h2', null, 'Wo sollen deine Tabs sein?'), h('p', { class: 'wl-sub' }, 'Vertikale Tabs zeigen lange Titel und passen gut auf breite Bildschirme.'),
        h('div', { class: 'wl-choices' }, opt('vertical', 'Seitenleiste', 'Vertikale Tabs links'), opt('horizontal', 'Oben', 'Klassisch wie in anderen Browsern')));
    },
    // Suchmaschine wählen (dieselbe Einstellung wie unter Einstellungen → Suche); Logos liegen in Lunera (img/engines),
    // es wird dafür keine Website kontaktiert. Fehlt ein Logo, steht der Anfangsbuchstabe da.
    () => h('div', null, h('h2', null, 'Welche Suchmaschine möchtest du nutzen?'),
      h('p', { class: 'wl-sub' }, 'Für Suchen in der Adressleiste. Das kannst du jederzeit in den Einstellungen ändern.'), engineGrid()),
    () => {
      const status = h('div', { class: 'hint', style: 'min-height:18px;margin-top:10px' });
      // Auswahl, aus welchem Browser importiert wird (erscheint nach Klick auf „Favoriten importieren“)
      const picker = h('div', { class: 'import-list wl-picker', hidden: true });
      const pwBox = h('div', { class: 'wl-picker', hidden: true });
      const { want, checks } = importChecks();
      const all = !!window.__lumenGeckoSettings;
      const importFrom = async (s, btn) => {
        picker.querySelectorAll('.import-opt').forEach(x => x.disabled = true);
        status.textContent = s.other ? otherHint(s) : 'Wird aus ' + s.name + ' übernommen …';
        try {
          if (all && s.id !== 'html') {
            const r = await callT('import-all', { src: s.id, want }, 120000);
            if (!r) { if (!s.other) status.textContent = ''; return; }
            btn.classList.add('done');
            status.textContent = importSummary(r.counts || {}, s.name);
            if (r.counts && r.counts.shortcuts) { try { pushNewtabs(); } catch { /* Startseite noch nicht bereit */ } }
            return;
          }
          const items = await call('import', { src: s.id });
          if (items == null) { status.textContent = ''; return; }
          let total = items.counts ? items.counts.bookmarks : 0;
          const have = new Set(S.bookmarks.map(x => x.url));
          if (!items.counts) for (const it of items) if (it && it.url && !have.has(it.url)) { S.bookmarks.push({ title: it.title || hostOf(it.url), url: it.url, t: Date.now() }); have.add(it.url); total++; }
          if (total) favoritesChanged();
          btn.classList.add('done');
          status.textContent = total ? total + (total === 1 && currentLanguage() !== 'de' ? ' Favorit' : ' Lesezeichen') + ' aus ' + s.name + ' übernommen.' : 'Keine neuen Lesezeichen in ' + s.name + ' gefunden.';
        } catch (ex) { status.textContent = translate((ex && ex.message) || 'Import fehlgeschlagen'); }
        finally { picker.querySelectorAll('.import-opt').forEach(x => x.disabled = false); }
      };
      // Standardbrowser: ein Klick genügt – Lunera meldet sich bei Windows an, öffnet direkt die passende Seite
      // (dort nur noch „Als Standard festlegen“) und erkennt selbst, sobald es geklappt hat
      let favBtn = null, pwBtn = null;
      const defSub = h('span', null, 'Links öffnen sich dann in Lunera');
      const defBtn = h('button', { class: 'wl-action', type: 'button', onclick: () => {
        if (defBtn.classList.contains('done')) return;
        send('set-default');
        defSub.textContent = IS_WIN ? 'Windows: „Als Standard festlegen“ klicken' : IS_MAC ? 'Bitte im Fenster von macOS bestätigen' : 'Wird festgelegt …';
        watchDefault(defBtn, defSub, status);
      } }, h('span', { class: 'wl-aic' }, icon('check')), h('b', null, 'Als Standardbrowser'), defSub);
      call('is-default').then(v => { if (v) { defBtn.classList.add('done'); defSub.textContent = 'Lunera ist dein Standardbrowser'; } }).catch(() => {});
      return h('div', null, h('h2', null, 'Bring deine Sachen mit'), h('p', { class: 'wl-sub' }, canImportPasswords() ? 'Übernimm Lesezeichen und Passwörter aus deinem bisherigen Browser und mach Lunera zum Standard.' : all ? 'Übernimm Lesezeichen, Verlauf und Verknüpfungen aus deinem bisherigen Browser und mach Lunera zum Standard.' : 'Übernimm Lesezeichen aus deinem bisherigen Browser und mach Lunera zum Standard.'),
        h('div', { class: 'wl-actions' },
          favBtn = h('button', { class: 'wl-action', type: 'button', onclick: async e => {
            // nochmal klicken: Auswahl aufheben (Liste zu)
            if (favBtn.classList.contains('done')) { favBtn.classList.remove('done'); picker.hidden = true; status.textContent = ''; return; }
            favBtn.classList.add('done');
            if (pwBtn) pwBtn.classList.remove('done');
            let sources = [];
            try { sources = await call('import-sources') || []; } catch { /* egal */ }
            if (!favBtn.classList.contains('done')) return;   // inzwischen wieder abgewählt
            const found = sources.filter(s => !s.other);
            const row = s => h('button', { class: 'import-opt', type: 'button', onclick: ev => importFrom(s, ev.currentTarget) },
              h('span', { class: 'import-ic' + (s.icon ? ' has-img' : '') }, s.icon ? h('img', { src: s.icon, alt: '' }) : icon(s.id === 'html' ? 'folder' : 'globe')), h('b', null, s.name), h('span', { class: 'spacer' }), icon('chevronRight'));
            fill(picker, [all ? checks : null, ...found.map(row), ...otherSources(sources, row)]);
            picker.hidden = false; pwBox.hidden = true;
            status.textContent = found.length > 1 ? 'Wähle, aus welchem Browser du importieren möchtest.' : 'Kein anderer Browser gefunden – du kannst eine Lesezeichen-Datei wählen.';
          } }, h('span', { class: 'wl-aic' }, icon('download2')), h('b', null, all ? 'Daten importieren' : 'Lesezeichen importieren'), h('span', null, all ? 'Lesezeichen, Verlauf, Verknüpfungen' : 'Browser auswählen …')),
          pwBtn = canImportPasswords() ? h('button', { class: 'wl-action', type: 'button', onclick: async e => {
            if (pwBtn.classList.contains('done')) { pwBtn.classList.remove('done'); pwBox.hidden = true; status.textContent = ''; return; }
            pwBtn.classList.add('done');
            favBtn.classList.remove('done');
            let sources = [];
            try { sources = await call('import-sources') || []; } catch { /* egal */ }
            if (!pwBtn.classList.contains('done')) return;
            picker.hidden = true;
            fill(pwBox, passwordImportBox(sources, status));
            pwBox.hidden = false;
            status.textContent = 'Wähle, aus welchem Browser du importieren möchtest.';
          } }, h('span', { class: 'wl-aic' }, icon('key')), h('b', null, 'Passwörter importieren'), h('span', null, 'In Lunera Vault übernehmen')) : null,
          defBtn),
        picker, pwBox, status);
    },
    () => h('div', null, h('h2', null, 'Gut zu wissen'),
      h('ul', { class: 'wl-facts' }, tourFacts().map(([ic, t]) => h('li', null, icon(ic), h('span', { translate: 'no' }, t))))),
    () => h('div', { class: 'wl-hero' },
      h('div', { class: 'wl-logo', html: logoSvg(76) }),
      h('h1', null, 'Alles bereit'),
      h('p', null, 'Viel Spaß mit Lunera. Die Einführung findest du jederzeit wieder in den Einstellungen.'))
  ];
  const render = () => {
    // Schnelles Durchklicken: Übergänge, die noch laufen, sofort beenden und ältere Schritte ganz entfernen –
    // nur der zuletzt sichtbare Schritt blendet aus (sonst blieben Symbole und Texte übereinander stehen)
    for (const n of [...stage.children]) {
      if (n.classList.contains('out')) { clearTimeout(n._rm); n.getAnimations({ subtree: true }).forEach(a => a.cancel()); n.remove(); }
    }
    const old = stage.lastElementChild;
    const view = h('div', { class: 'wl-view' }, steps[step]());
    view.style.setProperty('--from', (dir * 36) + 'px');
    stage.append(view);
    if (old) {
      old.style.setProperty('--to', (-dir * 36) + 'px');
      old.classList.add('out');
      old._rm = setTimeout(() => old.remove(), lessMotion() ? 0 : 240);
    }
    fill(dots, steps.map((_, i) => h('span', { class: i === step ? 'on' : '' })));
    back.style.visibility = step ? 'visible' : 'hidden';
    next.replaceChildren(step === steps.length - 1 ? 'Los geht’s' : step === 0 ? 'Einrichten' : 'Weiter');
    skip.style.visibility = step === steps.length - 1 ? 'hidden' : 'visible';
  };
  back.onclick = () => { if (step > 0) { step--; dir = -1; render(); } };
  next.onclick = () => { if (step < steps.length - 1) { step++; dir = 1; render(); } else done(); };
  skip.onclick = done;
  const panel = h('div', { class: 'panel welcome glass glass-strong' },
    stage,
    h('div', { class: 'wl-foot' }, skip, dots, h('div', { class: 'wl-btns' }, back, next)));
  panel.addEventListener('keydown', e => {
    if (e.target.closest('input, select')) return;
    if (e.key === 'ArrowRight') { e.preventDefault(); next.click(); } else if (e.key === 'ArrowLeft') { e.preventDefault(); back.click(); }
  });
  render();
  openPanel(panel, { focus: false, sticky: true, onClose: () => kv.set('onboarded', true) });
  setTimeout(() => next.focus(), 60);
}

// ---------------------------------------------------------------- Passwörter aus anderen Browsern (über Lunera Vault)
// Gespeicherte Passwörter liest Lunera nicht selbst aus fremden Browsern (Chrome und Edge geben sie nur an sich selbst heraus).
// Ablauf: Export-Seite des Browsers öffnen → dort als CSV speichern → Datei wählen → Lunera Vault übernimmt sie verschlüsselt
// in den Tresor (fragt vorher nach, überspringt Doppelte) und bietet an, die unverschlüsselte Datei zu löschen.
function passwordImportBox(sources, status) {
  const steps = h('div', { class: 'pw-steps', hidden: true });
  const opts = sources.filter(s => s.id !== 'html' && !s.other);
  const list = h('div', { class: 'import-list' });
  const choose = (s, btn) => {
    list.querySelectorAll('.import-opt').forEach(x => x.classList.toggle('done', x === btn));
    status.textContent = '';
    const pick = h('button', { class: 'btn btn-primary btn-sm', type: 'button', onclick: async () => {
      pick.disabled = true;
      try {
        const r = await call('pw-import', { title: translate('Passwort-Export (CSV) wählen'), filter: translate('Passwort-Export') });
        if (r === 'ok') { status.textContent = 'Lunera Vault übernimmt die Passwörter. Bitte dort bestätigen.'; toast(status.textContent, false, 'check'); }
        else if (r === 'nolock') status.textContent = 'Lunera Vault wurde nicht gefunden.';
      } catch (ex) { status.textContent = translate((ex && ex.message) || 'Import fehlgeschlagen'); }
      finally { pick.disabled = false; }
    } }, icon('upload'), 'CSV-Datei wählen …');
    const items = [];
    if (s) {
      items.push(h('li', null, h('span', null, 'Passwort-Einstellungen öffnen'), h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
        const ok = await call('pw-export', { src: s.id }).catch(() => false);
        if (!ok) status.textContent = 'Die Export-Seite konnte nicht geöffnet werden. Öffne die Passwort-Einstellungen dort selbst.';
      } }, icon('external'), 'Export-Seite öffnen')));
      items.push(h('li', null, h('span', null, s.id === 'firefox' ? 'Im Menü (⋯) „Passwörter exportieren“ wählen und die Datei speichern.' : 'Dort „Passwörter exportieren“ wählen und die Datei speichern.')));
    } else items.push(h('li', null, h('span', null, 'Exportiere die Passwörter als CSV-Datei.')));
    items.push(h('li', null, h('span', null, 'Die gespeicherte Datei hier auswählen'), pick));
    fill(steps, [h('ol', { class: 'pw-ol' }, items),
      h('p', { class: 'hint', style: 'margin:8px 0 0' }, 'Lunera Vault speichert die Einträge verschlüsselt und bietet danach an, die unverschlüsselte Datei zu löschen.')]);
    steps.hidden = false;
  };
  fill(list, [...opts.map(s => h('button', { class: 'import-opt', type: 'button', onclick: e => choose(s, e.currentTarget) },
    h('span', { class: 'import-ic' + (s.icon ? ' has-img' : '') }, s.icon ? h('img', { src: s.icon, alt: '' }) : icon('globe')), h('b', null, s.name), h('span', { class: 'spacer' }), icon('chevronRight'))),
    h('button', { class: 'import-opt', type: 'button', onclick: e => choose(null, e.currentTarget) },
      h('span', { class: 'import-ic' }, icon('key')), h('b', null, 'Andere Quelle (CSV-Datei)'), h('span', { class: 'spacer' }), icon('chevronRight'))]);
  return h('div', { class: 'pw-import' }, list, steps);
}
// Gecko Version: Passwoerter gehen erst mit der Lunera Vault Anbindung (noch offen), bis dahin kein Knopf
const canImportPasswords = () => !window.__lumenGeckoSettings && !!(S.user &&!S.user.guest && !(S.win && S.win.private));

// ---------------------------------------------------------------- Import aus anderen Browsern, Export
const otherHint = s => translate('Wähle die Datei mit den Lesezeichen (HTML), die du in {name} exportiert hast.').replace('{name}', s.name);
function otherSources(sources, row) {
  const rest = sources.filter(s => s.other);
  return rest.length ? [h('div', { class: 'import-more' }, 'Weitere Browser'), ...rest.map(row)] : [];
}
function importChecks() {
  const WANT = [['bookmarks', 'Lesezeichen', 'star'], ['history', 'Verlauf', 'history'], ['searches', 'Suchverlauf', 'search'], ['shortcuts', 'Startseiten-Verknüpfungen', 'grid']];
  const want = {};
  const checks = h('div', { class: 'import-what' }, WANT.filter(([k]) => !(window.__lumenGeckoSettings && k === 'searches')).map(([k, label, ic]) => {
    want[k] = true;
    return h('label', { class: 'import-chk' }, h('input', { type: 'checkbox', checked: true, onchange: e => { want[k] = e.target.checked; } }), icon(ic), h('span', null, translate(label)));
  }));
  return { want, checks };
}
function importSummary(n, name) {
  const parts = [];
  if (n.bookmarks) parts.push(n.bookmarks + ' ' + bmUnit(n.bookmarks));
  if (n.history) parts.push(n.history + ' ' + translate('Einträge im Verlauf'));
  if (n.searches) parts.push(n.searches + ' ' + translate(n.searches === 1 ? 'Suchanfrage' : 'Suchanfragen'));
  if (n.shortcuts) parts.push(n.shortcuts + ' ' + translate(n.shortcuts === 1 ? 'Verknüpfung' : 'Verknüpfungen'));
  return parts.length ? translate('Übernommen aus') + ' ' + name + ': ' + parts.join(', ') : translate('Nichts Neues gefunden in') + ' ' + name;
}
async function openImport(fromWelcome = false) {
  let sources = [];
  try { sources = await call('import-sources') || []; } catch { /* egal */ }
  const status = h('div', { class: 'hint', style: 'min-height:18px;margin-top:8px' });
  // Was übernommen wird (alles vorausgewählt). Website-Anmeldungen (Cookies) gehen nicht: die Browser verschlüsseln sie nur für sich.
  const { want, checks } = importChecks();
  const mergeAll = r => {
    if (r && r.counts) return r.counts;   // Gecko: direkt in Lesezeichen und Verlauf übernommen
    const out = { bookmarks: 0, history: 0, searches: 0, shortcuts: 0 };
    if (want.bookmarks && Array.isArray(r.bookmarks)) {
      const have = new Set(S.bookmarks.map(x => x.url));
      for (const it of r.bookmarks) if (it && it.url && !have.has(it.url)) { S.bookmarks.push({ title: it.title || hostOf(it.url), url: it.url, t: Date.now() }); have.add(it.url); out.bookmarks++; }
      if (out.bookmarks) favoritesChanged();
    }
    if (want.history && Array.isArray(r.history) && !ephemeral()) {
      const have = new Set(S.history.map(e => e.url + '|' + e.t));
      for (const it of r.history) if (it && it.url && it.t && !have.has(it.url + '|' + it.t)) { S.history.push({ url: it.url, title: it.title || '', t: it.t }); have.add(it.url + '|' + it.t); out.history++; }
      if (out.history) { S.history = normHistory(S.history); if (S.history.length > 4000) S.history.splice(0, S.history.length - 4000); saveUser('history', 300); }
    }
    if (want.searches && Array.isArray(r.searches) && S.searches && !ephemeral()) {
      const have = new Set(S.searches.map(x => String(x).toLowerCase()));
      for (const q of r.searches.slice().reverse()) if (typeof q === 'string' && !have.has(q.toLowerCase())) { S.searches.unshift(q); have.add(q.toLowerCase()); out.searches++; }
      if (out.searches) { S.searches = S.searches.slice(0, 60); saveUser('searches', 300); }
    }
    if (want.shortcuts && Array.isArray(r.shortcuts)) {
      const have = new Set(S.shortcuts.map(x => x.url));
      for (const it of r.shortcuts) if (it && it.url && !have.has(it.url) && S.shortcuts.length < 24) { S.shortcuts.push({ title: it.title || hostOf(it.url), url: it.url }); have.add(it.url); out.shortcuts++; }
      if (out.shortcuts) shortcutsChanged();
    }
    return out;
  };
  const found = sources.filter(s => !s.other);
  const row = s => h('button', { class: 'import-opt', type: 'button', onclick: async e => {
    const b = e.currentTarget;
    list.querySelectorAll('.import-opt').forEach(x => x.disabled = true);
    status.textContent = s.other ? otherHint(s) : translate('Wird übernommen …');
    try {
      let r;
      if (s.id === 'html') {
        const items = await call('import', { src: s.id });
        if (items == null) { status.textContent = ''; return; }
        r = items.counts ? items : { bookmarks: items };
      } else r = await callT('import-all', { src: s.id, want }, 120000);
      if (!r) { if (!s.other) status.textContent = ''; return; }
      const n = mergeAll(r);
      b.classList.add('done');
      // aus übersetzbaren Bausteinen zusammensetzen (sonst bliebe die Meldung in anderen Sprachen deutsch)
      const parts = [];
      if (n.bookmarks) parts.push(n.bookmarks + ' ' + bmUnit(n.bookmarks));
      if (n.history) parts.push(n.history + ' ' + translate('Einträge im Verlauf'));
      if (n.searches) parts.push(n.searches + ' ' + translate(n.searches === 1 ? 'Suchanfrage' : 'Suchanfragen'));
      if (n.shortcuts) parts.push(n.shortcuts + ' ' + translate(n.shortcuts === 1 ? 'Verknüpfung' : 'Verknüpfungen'));
      status.textContent = parts.length ? translate('Übernommen aus') + ' ' + (s.id === 'html' ? translate(s.name) : s.name) + ': ' + parts.join(', ') : translate('Nichts Neues gefunden in') + ' ' + s.name;
      toast(parts.length ? translate('Daten übernommen aus') + ' ' + s.name : status.textContent, false, 'check');
    } catch (ex) { status.textContent = translate((ex && ex.message) || 'Import fehlgeschlagen'); }
    finally { list.querySelectorAll('.import-opt').forEach(x => x.disabled = false); }
  } }, h('span', { class: 'import-ic' + (s.icon ? ' has-img' : '') }, s.icon ? h('img', { src: s.icon, alt: '' }) : icon(s.id === 'html' ? 'folder' : 'globe')), h('b', null, s.id === 'html' ? translate(s.name) : s.name), h('span', { class: 'spacer' }), icon('chevronRight'));
  const list = h('div', { class: 'import-list' }, found.map(row), otherSources(sources, row));
  openPanel(h('div', { class: 'panel narrow import glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('download2'), h('h2', null, 'Daten importieren'), iconBtn('x', 'Schließen (Esc)', fromWelcome ? closeOverlay : () => openSettings())),
    h('div', { class: 'panel-body' },
      h('h3', { class: 'imp-h' }, icon('download2'), 'Alles aus einem anderen Browser'),
      h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Wähle, was übernommen wird, und dann den Browser. Bereits Vorhandenes wird nicht doppelt angelegt.'),
      checks,
      found.length > 1 ? list : h('div', { class: 'hint' }, 'Kein anderer Browser gefunden. Du kannst eine Lesezeichen-Datei (HTML) wählen.'),
      found.length <= 1 ? list : null,
      h('p', { class: 'hint small', style: 'margin:8px 0 0' }, 'Anmeldungen auf Websites (Cookies) lassen sich nicht übernehmen – andere Browser verschlüsseln sie nur für sich. Du meldest dich dort einmal neu an.'),
      canImportPasswords() ? [
        h('h3', { class: 'imp-h' }, icon('key'), 'Passwörter'),
        h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Gespeicherte Passwörter aus einem anderen Browser in Lunera Vault übernehmen.'),
        passwordImportBox(sources, status)] : window.__lumenGeckoSettings ? [
        h('h3', { class: 'imp-h' }, icon('key'), 'Passwörter'),
        h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Passwörter kommen hier nicht mit. Speichere sie im alten Browser als CSV-Datei und lies sie in Lunera Vault unter „Einstellungen“ ein.'),
        h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => { if (!(await call('open-lock'))) toast('Lunera Vault wurde nicht gefunden.', true); } }, icon('vault'), 'In Lunera Vault importieren')] : null,
      status)), { focus: false });
}

// Schutzbericht: was Lunera seit dem Start blockiert hat – als eigenständige HTML-Seite (hell/dunkel) zum Speichern
async function exportShieldReport() {
  let r;
  try { r = await call('shield-report'); } catch { r = null; }
  if (!r) { toast('Bericht nicht verfügbar', true); return; }
  const esc = s => String(s == null ? '' : s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
  const tr = s => esc(translate(s));
  const doms = (r.domains || []).slice().sort((a, b) => b.count - a.count);
  const sites = (r.sites || []).slice().sort((a, b) => b.count - a.count);
  const total = (r.ads || 0) + (r.trackers || 0);
  const row = (a, b, c) => `<tr><td>${a}</td><td class="n">${b}</td>${c != null ? `<td>${c}</td>` : ''}</tr>`;
  const html = `<!doctype html><html lang="${esc(currentLanguage())}"><head><meta charset="utf-8"><meta name="color-scheme" content="light dark"><title>${tr('Lunera Schutzbericht')}</title><style>
:root{--bg:#f4f5fb;--fg:#1a1d33;--fg2:#5b6080;--card:#fff;--edge:#e3e5f0;--acc:#6d5ce8}
@media (prefers-color-scheme:dark){:root{--bg:#0b0d1d;--fg:#eef0ff;--fg2:#a3a9cc;--card:#151933;--edge:#262b4d}}
body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.5 'Segoe UI',system-ui,sans-serif}main{max-width:880px;margin:0 auto;padding:40px 24px}
h1{font-size:28px;margin:0 0 4px}p.s{color:var(--fg2);margin:0 0 28px}.k{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin-bottom:28px}
.k div{background:var(--card);border:1px solid var(--edge);border-radius:16px;padding:16px 18px}.k b{display:block;font-size:30px}.k span{color:var(--fg2);font-size:13px}
h2{font-size:17px;margin:28px 0 10px}table{width:100%;border-collapse:collapse;background:var(--card);border:1px solid var(--edge);border-radius:14px;overflow:hidden}
td,th{padding:9px 14px;border-bottom:1px solid var(--edge);text-align:left;font-size:14px}th{color:var(--fg2);font-weight:600}td.n{text-align:right;font-variant-numeric:tabular-nums}
</style></head><body><main><h1>${tr('Lunera Schutzbericht')}</h1><p class="s">${tr('Blockiert seit')} ${esc(r.since)} · ${tr('Liste')}: ${esc(r.listSize)} ${tr('Domains')}</p>
<div class="k"><div><b>${total}</b><span>${tr('Anfragen blockiert')}</span></div><div><b>${esc(r.ads)}</b><span>${tr('Werbung')}</span></div><div><b>${esc(r.trackers)}</b><span>${tr('Tracker')}</span></div></div>
<h2>${tr('Blockierte Dienste')}</h2><table><tr><th>${tr('Domain')}</th><th style="text-align:right">${tr('Anfragen')}</th><th>${tr('Art')}</th></tr>${doms.map(d => row(esc(d.domain), d.count, tr(d.kind))).join('') || row('–', 0, '')}</table>
<h2>${tr('Nach Website')}</h2><table><tr><th>${tr('Website')}</th><th style="text-align:right">${tr('Blockiert')}</th></tr>${sites.map(s => row(esc(s.site), s.count)).join('') || row('–', 0)}</table>
</main></body></html>`;
  const day = new Date().toISOString().slice(0, 10);
  const ok = await call('save-file', { name: 'Lunera-Schutzbericht-' + day + '.html', filter: 'HTML (*.html)|*.html', content: html }).catch(() => false);
  if (ok) toast('Schutzbericht gespeichert', false, 'check');
}

async function exportData() {
  const esc = s => String(s || '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/"/g, '&quot;');
  const now = Math.floor(Date.now() / 1000);
  const html = '<!DOCTYPE NETSCAPE-Bookmark-file-1>\n<META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=UTF-8">\n<TITLE>Bookmarks</TITLE>\n<H1>Lunera Lesezeichen</H1>\n<DL><p>\n'
    + S.bookmarks.map(b => '    <DT><A HREF="' + esc(b.url) + '" ADD_DATE="' + Math.floor((b.t || Date.now()) / 1000 || now) + '">' + esc(b.title) + '</A>').join('\n') + '\n</DL><p>\n';
  const ok = await call('save-file', { name: 'Lunera-Favoriten.html', filter: 'Lesezeichen (*.html)|*.html', content: html }).catch(() => false);
  if (ok) toast('Lesezeichen exportiert', false, 'check');
  if (!S.history.length && !mock) return;
  const q = v => '"' + String(v || '').replace(/"/g, '""') + '"';
  const csv = 'Zeit;Titel;Adresse\n' + S.history.slice().reverse().map(e => [new Date(e.t).toLocaleString(locale()), e.title, e.url].map(q).join(';')).join('\n');
  const ok2 = await call('save-file', { name: 'Lunera-Verlauf.csv', filter: 'CSV (*.csv)|*.csv', content: csv }).catch(() => false);
  if (ok2) toast('Verlauf exportiert', false, 'check');
}

// Sprache der Oberfläche (gilt für alle Konten und Fenster; die Browser-Engine übernimmt sie beim nächsten Start)
// Standardbrowser: Knopf zum Festlegen; meldet der Host, dass Lunera es schon ist, steht dort ein Hinweis
function defaultRow() {
  const desc = 'Links aus anderen Programmen öffnen sich dann in Lunera.';
  const btn = h('button', { class: 'btn btn-sm', type: 'button', onclick: () => { send('set-default'); watchDefault(btn, sub, null); } }, 'Als Standard festlegen');
  const sub = h('span', { class: 'hint', hidden: true });
  const row = srow('Lunera als Standardbrowser', desc, h('div', { class: 'def-ctl' }, btn, sub));
  const isDef = () => { btn.hidden = true; sub.hidden = false; sub.replaceChildren(icon('check'), h('span', null, translate('Lunera ist bereits dein Standardbrowser'))); };
  // watchDefault meldet Erfolg über die Klasse „done“ am Knopf
  new MutationObserver(() => { if (btn.classList.contains('done')) isDef(); }).observe(btn, { attributes: true, attributeFilter: ['class'] });
  if (!mock || window.__filmMock) Promise.resolve().then(() => call('is-default')).then(v => { if (v === true) isDef(); }).catch(() => { /* Host kennt die Abfrage nicht: Knopf bleibt */ });
  return row;
}
// Sprachen: Englisch zuerst, dann alphabetisch nach angezeigtem Namen, Japanisch und Chinesisch am Ende
function langOrder() {
  const last = ['ja', 'zh'];
  const w = c => c === 'en' ? 0 : last.includes(c) ? 2 + last.indexOf(c) : 1;
  return [...LANGUAGES].sort((a, b) => w(a[0]) - w(b[0]) || a[1].localeCompare(b[1], 'en', { sensitivity: 'base' }));
}
function langRow() {
  const sel = h('select', { class: 'input', translate: 'no', onchange: async () => {
    S.uiLang = sel.value;
    try { await kv.set('uiLang', S.uiLang, { sync: true }); } catch { toast('Sprache konnte nicht gespeichert werden.', true, 'warn'); }
    send('ui-lang', { lang: S.uiLang });
    setLanguage(resolveLanguage(S.uiLang));
    pushNewtabs();
    note.hidden = false;
  } }, [['auto', AUTO_LABEL[resolveLanguage('auto')] || AUTO_LABEL.en], ...langOrder()].map(([v, l]) => h('option', { value: v }, l)));
  sel.value = S.uiLang || 'auto';
  const note = h('div', { class: 'notice', style: 'margin-top:10px', hidden: true }, icon('info'),
    h('span', null, 'Menüs und Dialoge wechseln erst nach einem Neustart.'),
    h('button', { class: 'btn btn-sm', type: 'button', style: 'margin-left:auto', onclick: async () => {
      if (S.switching || !(await confirmMultiWindow())) return;
      S.switching = true;
      await flushForRelaunch();
      send('relaunch');
      setTimeout(() => { S.switching = false; }, 3000);
    } }, icon('reload'), 'Jetzt neu starten'));
  return h('div', null, srow('Sprache', 'Gilt für Lunera und wird Websites als Wunschsprache genannt.', sel), note);
}
// ---------------------------------------------------------------- Datensicherung: frühere Stände zurückholen
const BACKUP_STORES = [
  ['bookmarks', 'Lesezeichen', 'Gespeicherte Lesezeichen und ihre Reihenfolge.'],
  ['settings', 'Einstellungen', 'Design, Suchmaschine, Datenschutz und alles andere aus den Einstellungen.'],
  ['history', 'Verlauf', 'Besuchte Seiten.'],
  ['session', 'Sitzung', 'Die Tabs, die beim Start wieder geöffnet werden.']
];
const bmUnit = c => translate(c === 1 && currentLanguage() !== 'de' ? 'Favorit' : 'Lesezeichen');
const backupUnit = (n, c) => n === 'bookmarks' ? (c === 1 && currentLanguage() !== 'de' ? 'Favorit' : 'Lesezeichen') : n === 'session' ? (c === 1 ? 'Tab' : 'Tabs') : n === 'settings' ? (c === 1 ? 'Einstellung' : 'Einstellungen') : (c === 1 ? 'Eintrag' : 'Einträge');
async function openRestore(name) {
  if (!S.user || S.user.guest) return;
  const meta = BACKUP_STORES.find(x => x[0] === name) || [name, name];
  const body = h('div', { class: 'panel-body' }, h('div', { class: 'hint' }, h('span', { class: 'spinner' }), h('span', null, 'Sicherungen werden gesucht …')));
  openPanel(h('div', { class: 'panel narrow glass glass-strong' },
    h('div', { class: 'panel-head' }, icon('history'), h('h2', null, meta[1] + ' wiederherstellen'), iconBtn('x', 'Schließen (Esc)', () => openSettings())),
    body), { focus: false });
  let list = [];
  try { list = await callT('kv-backups', { key: ukey(name) }, 15000); } catch (e) { list = null; }
  if (!body.isConnected) return;
  if (!Array.isArray(list)) { fill(body, h('div', { class: 'hint' }, 'Die Sicherungen konnten nicht gelesen werden.')); return; }
  if (!list.length) { fill(body, h('div', { class: 'empty' }, 'Noch keine Sicherungen vorhanden. Lunera legt sie beim ersten Speichern eines Tages an.')); return; }
  list = list.slice().sort((a, b) => (b.at || 0) - (a.at || 0));
  fill(body,
    h('p', { class: 'hint', style: 'margin:0 0 10px' }, 'Der aktuelle Stand wird vorher selbst gesichert – du kannst also auch wieder zurück.'),
    h('div', { class: 'ext-list' }, list.map(b => h('div', { class: 'ext-row' },
      h('div', { class: 'meta', style: 'flex:1;min-width:0' }, h('b', null, b.label || new Date(b.at || 0).toLocaleString(locale())),
        h('span', { class: 'small muted' }, ' · ' + (Number(b.count) || 0) + ' ' + translate(backupUnit(name, Number(b.count) || 0)))),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
        const ok = await askDialog(meta[1] + ' wiederherstellen?', 'Der aktuelle Stand wird durch diese Sicherung ersetzt. Er wird vorher gesichert.', 'Wiederherstellen', 'Abbrechen', 'history');
        if (ok) await doRestore(name, b.source);
      } }, 'Wiederherstellen')))));
}
async function doRestore(name, source) {
  if (!S.user || S.user.guest) return;
  const k = ukey(name), uid = S.user.uid, label = STORE_LABEL[name] || name;
  dropLater('kv:' + k);   // eine noch ausstehende eigene Speicherung würde die Sicherung sofort wieder überschreiben
  let ok = false;
  try { ok = await callT('kv-restore', { key: k, source }, 30000); } catch { ok = false; }
  if (!ok) { toast('Wiederherstellen fehlgeschlagen – es wurde nichts verändert.', true); return; }
  let val;
  try { val = await kv.strict(k, undefined); } catch { toast('Wiederhergestellt. Bitte Lunera neu starten, damit es übernommen wird.', true, 'warn'); return; }
  if (!S.user || S.user.uid !== uid) return;
  if (name === 'session') {
    // wiederhergestellte Tabs gleich öffnen; danach speichert das Hauptfenster sie wieder mit
    if (val && Array.isArray(val.tabs) && val.tabs.length) await openSessionTabs(val);
    S.loaded.session = true;
    if (S.win.first && !ephemeral()) { S.restoredOnce = true; S.sessionReady = true; saveSession(); }
  } else {
    if (name === 'settings') { S.settings = { ...DEFAULTS, ...(val && typeof val === 'object' && !Array.isArray(val) ? val : {}) }; S.settingsBase = null; }
    else if (name === 'bookmarks') S.bookmarks = Array.isArray(val) ? val : [];
    else if (name === 'shortcuts') { S.shortcuts = Array.isArray(val) ? val : []; pushNewtabs(); }
    else if (name === 'history') { removedQ.history.clear(); replaceDone.history = replaceGen.history; S.history = normHistory(val); markSynced('history', S.history); }
    S.loaded[name] = true;
    if (S.dataWarn) { S.dataWarn.names.delete(name); renderDataWarning(); }
    rerenderStore(name);
  }
  toast(label + ' wiederhergestellt', false, 'check');
}

// VPN (nur private Ausgabe): Browser über ein WireGuard-Profil leiten, siehe LuneraVpn.sys.mjs
const VPN_ERR = { format: 'Das ist kein gültiges WireGuard-Profil.', fields: 'Das ist kein gültiges WireGuard-Profil.', noconfig: 'Zuerst ein WireGuard-Profil wählen.' };
function wgRow() {
  if (!PRIVAT) return null;
  const stateTxt = h('span', { style: 'font-variant-numeric:tabular-nums' });
  const sw = h('span', { style: 'display:flex' });
  const profTxt = h('span');
  const profBtns = h('div', { class: 'row', style: 'gap:8px;flex-wrap:wrap;justify-content:flex-end' });
  const fail = e => toast(translate(VPN_ERR[e && e.message] || 'VPN konnte nicht geändert werden.'), true);
  let busy = false;
  const refresh = async () => {
    let st = null;
    try { st = await call('vpn-status'); } catch { /* Bridge fehlt */ }
    if (!st || !st.available) { stateTxt.textContent = translate('VPN ist nicht verfügbar.'); return; }
    const where = st.endpoint ? ' · ' + st.endpoint : '';
    stateTxt.textContent = !st.configured ? translate('Zuerst ein WireGuard-Profil wählen.')
      : st.error === 'noexe' ? translate('VPN ist nicht verfügbar.')
      : !st.enabled ? ''
      : st.state === 'connected' ? translate('Verbunden') + where
      : st.state === 'connecting' ? translate('Verbindet …') + where
      : translate('Keine Verbindung. Seiten laden nicht, solange das VPN an ist.');
    const cb = switchEl(!!st.enabled, async v => {
      if (busy) return;
      busy = true;
      try { await call('vpn-set', { on: v }); } catch (e) { fail(e); }
      busy = false;
      refresh();
    });
    const input = cb.querySelector('input');
    if (input) input.disabled = !st.configured;
    sw.replaceChildren(cb);
    profTxt.textContent = st.configured ? (st.name || translate('WireGuard-Profil')) + (st.dns ? '' : ' · ' + translate('ohne DNS-Eintrag')) : translate('Kein Profil gewählt.');
    profBtns.replaceChildren(
      h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
        try { if (await call('vpn-import')) toast(translate('WireGuard-Profil übernommen'), false, 'check'); } catch (e) { fail(e); }
        refresh();
      } }, icon('plus'), st.configured ? 'Anderes Profil …' : 'Profil wählen …'),
      st.configured ? h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
        if (!(await askDialog('Profil entfernen', translate('Das WireGuard-Profil wird aus Lunera gelöscht und das VPN ausgeschaltet.'), translate('Entfernen'), 'Abbrechen', 'vpn'))) return;
        try { await call('vpn-remove'); } catch (e) { fail(e); }
        refresh();
      } }, icon('x'), 'Entfernen') : '');
  };
  window.__lumenVpnView = refresh;
  const rowOn = srow('Über VPN verbinden', null, sw);
  rowOn.querySelector('.txt').append(stateTxt);
  const rowProf = srow('WireGuard-Profil', null, profBtns);
  rowProf.querySelector('.txt').append(profTxt);
  const tick = setInterval(() => { if (!rowOn.isConnected) clearInterval(tick); else refresh(); }, 4000);
  refresh();
  return [h('div', { class: 'sec-title' }, 'VPN'), rowOn, rowProf];
}

// Einstellungen öffnen = Einstellungs-Tab zeigen (bzw. dorthin wechseln)
function openSettings() { closeOverlay(true); openSettingsTab(); }
// Was von anderen stammt: Name und Lizenz. Die vollen Texte stehen in about:license
const PARTS = [
  ['Software', [['Gecko', 'MPL 2.0', 'https://firefox-source-docs.mozilla.org/'], ['uBlock Origin', 'GPL 3.0', 'https://github.com/gorhill/uBlock'],
    ['Hunspell', 'MPL 1.1', 'https://hunspell.github.io/'], ['Comfortaa', 'SIL OFL 1.1', 'https://github.com/alexeiva/comfortaa']]],
  ['Warnlisten', [['HaGeZi Threat Intelligence Feeds', 'GPL 3.0', 'https://github.com/hagezi/dns-blocklists'],
    ['Online Malicious URL Blocklist (URLhaus)', 'CC0 1.0', 'https://gitlab.com/malware-filter/urlhaus-filter'],
    ['uBlock filters – Badware risks', 'GPL 3.0', 'https://github.com/uBlockOrigin/uAssets']]],
  ['Filterlisten', [['uBlock filters', 'GPL 3.0', 'https://github.com/uBlockOrigin/uAssets'], ['EasyList, EasyPrivacy', 'GPL 3.0 / CC BY-SA 3.0', 'https://easylist.to/'],
    ['Peter Lowe’s Ad and tracking server list', 'McRae GPL 4.r53', 'https://pgl.yoyo.org/adservers/']]],
  ['Wörterbücher', [['igerman98, frami', 'GPL 2.0 / 3.0', 'https://www.j3e.de/ispell/igerman98/', 'de'], ['SCOWL', 'SCOWL License', 'http://wordlist.aspell.net/', 'en'],
    ['OpenTaal', 'BSD', 'https://www.opentaal.org/', 'nl'], ['Grammalecte', 'MPL 2.0', 'https://grammalecte.net/', 'fr'],
    ['RLA-ES', 'MPL 1.1', 'https://github.com/sbosio/rla-es', 'es'], ['SJP.pl', 'Apache 2.0', 'https://sjp.pl/sl/en/', 'pl'],
    ['LibreOffice', 'GPL 2.0', 'https://github.com/LibreOffice/dictionaries', 'cs']]]
];
function partsBox() {
  const names = new Intl.DisplayNames(currentLanguage(), { type: 'language' });
  return h('div', { class: 'srow srow-stack parts', id: 'parts-list', hidden: true }, PARTS.map(([group, list]) => h('div', null, h('b', null, group),
    h('ul', { translate: 'no' }, list.map(([name, licence, url, lang]) => h('li', null,
      h('a', { href: url, onclick: e => { e.preventDefault(); window.__lumenOpenPage(url); } }, lang ? names.of(lang) + ' (' + name + ')' : name),
      h('span', null, licence)))))));
}
async function renderSettings(container) {
  if (location.pathname.endsWith('/settings.html')) document.title = translate('Einstellungen');
  const set = (k, v) => { S.settings[k] = v; saveUser('settings', 150); };
  // Eigene Farben: eine bis vier, wirken sofort (Startseite, Fenster)
  const setColors = list => {
    S.settings.custom = { ...customColors(), colors: list, bg1: list[0], ...(list[1] ? { bg2: list[1] } : {}) };
    applyTheme(); try { refreshTints(); } catch { /* noch nicht da */ }
    saveUser('settings', 300);
  };
  const colorGrid = h('div', { class: 'cc-grid' });
  const addColor = h('button', { class: 'btn btn-sm', type: 'button', onclick: () => {
    const list = colorList();
    if (list.length >= 4) return;
    setColors([...list, list[list.length - 1]]); drawColors(list.length);
    colorGrid.lastChild.querySelector('input').focus();
  } }, icon('plus'), 'Farbe hinzufügen');
  const drawColors = (active = 0) => {
    const list = colorList();
    colorGrid.replaceChildren(...list.map((c, i) => {
      const label = translate('Farbe') + ' ' + (i + 1);
      const inp = h('input', { type: 'color', class: 'cc-input', value: c, 'aria-label': label, autocomplete: 'off' });
      if (i === active) inp.setAttribute('aria-current', 'true');
      inp.addEventListener('input', () => { const l = colorList(); l[i] = inp.value; setColors(l); });
      return h('div', { class: 'cc-field' }, h('label', null, inp, h('span', { translate: 'no' }, label)),
        i ? iconBtn('x', translate('Farbe entfernen'), () => { const l = colorList(); l.splice(i, 1); setColors(l); drawColors(i - 1); }) : null);
    }));
    addColor.hidden = list.length >= 4;
    if (box.el) box.el.dispatchEvent(new Event('lumen-colors'));
  };
  const box = {};
  drawColors();
  const customBox = box.el = h('div', { class: 'custom-box', hidden: S.settings.tint !== 'farben' },
    h('div', { class: 'cc-head' }, h('b', null, 'Eigene Farben'),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => { setColors([CUSTOM_DEFAULT.bg1]); drawColors(); } }, icon('reload'), 'Zurücksetzen')),
    colorGrid,
    h('div', { class: 'cc-foot' }, addColor, h('span', null, 'Ab zwei Farben entsteht ein Verlauf. Lunera dämpft die Farben, damit Text lesbar bleibt.')));
  const extList = h('div');
  const loadExt = async () => {
    try {
      S.exts = (await call('ext-list') || []).filter(userExt);
      const list = S.exts;
      renderExtBar();
      extList.replaceChildren(...(list.length ? list.map(x => h('div', { class: 'ext-row' }, extIcon(x), h('b', { translate: 'no' }, x.name),
        window.__lumenGeckoSettings ? extSwitch(x) : h('label', { class: 'row small', style: 'gap:8px;white-space:nowrap;cursor:pointer' }, 'In der Leiste', switchEl(isPinned(x.id), v => { pinExt(x.id, v); })),
        x.bundled ? null : iconBtn('trash', 'Entfernen', async () => {
          if (!(await askDialog(translate('Erweiterung entfernen?'), translate('„{name}“ wird mit allen Einstellungen entfernt.').replace('{name}', () => x.name), translate('Entfernen'), translate('Abbrechen'), 'trash'))) return;
          await call('ext-remove', { ext: x.id }); pinExt(x.id, false); loadExt();
        })))
        : [h('div', { class: 'hint' }, 'Keine eigenen Erweiterungen.')]));
    } catch (e) { extList.replaceChildren(h('div', { class: 'hint' }, e.message)); }
  };
  const extSwitch = x => {
    const sw = switchEl(!!x.enabled, v => Promise.resolve(call('ext-toggle', { ext: x.id, on: v })).catch(e => toast(e.message || String(e), true)).then(loadExt));
    sw.querySelector('input').setAttribute('aria-label', x.name);
    return sw;
  };
  window.__lumenExtView = () => { if (extList.isConnected) loadExt(); };
  const ro = !!(S.user && S.user.guest);
  // Tastenkürzel erst auf Knopfdruck zeigen (übersichtlicher)
  const keysBox = h('div', { class: 'hk-box', id: 'hk-list', hidden: true });
  const keysToggle = h('button', { class: 'btn btn-sm', type: 'button', 'aria-controls': 'hk-list', 'aria-expanded': 'false', onclick: () => {
    keysBox.hidden = !keysBox.hidden;
    keysToggle.setAttribute('aria-expanded', String(!keysBox.hidden));
    keysToggle.textContent = translate(keysBox.hidden ? 'Anzeigen' : 'Ausblenden');
  } }, 'Anzeigen');
  const parts = partsBox();
  const partsToggle = h('button', { class: 'btn btn-sm', type: 'button', 'aria-controls': 'parts-list', 'aria-expanded': 'false', onclick: () => {
    parts.hidden = !parts.hidden;
    partsToggle.setAttribute('aria-expanded', String(!parts.hidden));
    partsToggle.textContent = translate(parts.hidden ? 'Anzeigen' : 'Ausblenden');
  } }, 'Anzeigen');
  const keysBar = h('div', { class: 'row', style: 'gap:8px;flex-wrap:wrap' }, keysToggle,
    window.__lumenKeyboard ? h('button', { class: 'btn btn-sm', type: 'button', onclick: () => window.__lumenKeyboard() }, 'Anpassen …') : null);
  const saveHotkeys = (id, list) => {
    const o = { ...(S.settings.hotkeys || {}) };
    const def = CMD[id].def;
    if (list && !(list.length === def.length && list.every((k, i) => k === def[i]))) o[id] = list; else delete o[id];
    set('hotkeys', o);
    syncHotkeys();
  };
  const renderKeys = () => {
    // Lunera Gecko: dort gelten die festen Kürzel des Browsers, eigene Belegung gibt es (noch) nicht
    if (window.__lumenGeckoSettings) {
      keysBox.replaceChildren(
        ...geckoKeys().map(([l, ks]) => h('div', { class: 'hk-row' },
          h('div', { class: 'hk-name' }, l),
          h('div', { class: 'hk-keys' }, ...ks.map(k => h('span', { class: 'hk-chip' }, h('kbd', null, hotkeyLabel(k))))))));
      return;
    }
    const custom = S.settings.hotkeys || {};
    keysBox.replaceChildren(
      h('div', { class: 'hint', style: 'margin:0 0 8px' }, 'Klicke auf +, um eine Tastenkombination aufzunehmen. Mit × entfernst du sie.'),
      ...COMMANDS.map(c => {
        const ks = hotkeysOf(c.id);
        const changed = Array.isArray(custom[c.id]);
        const add = h('button', { class: 'hk-add', type: 'button', title: translate('Kürzel hinzufügen') }, icon('plus'));
        add.onclick = () => recordHotkey(c, add);
        return h('div', { class: 'hk-row' + (changed ? ' changed' : '') },
          h('div', { class: 'hk-name' }, c.l),
          h('div', { class: 'hk-keys' },
            ks.length ? ks.map(k => h('span', { class: 'hk-chip' }, h('kbd', null, hotkeyLabel(k)),
              h('button', { class: 'hk-x', type: 'button', title: translate('Entfernen'), onclick: () => { saveHotkeys(c.id, ks.filter(x => x !== k)); renderKeys(); } }, '×')))
              : h('span', { class: 'hk-none' }, 'Kein Kürzel'),
            add,
            changed ? h('button', { class: 'hk-reset', type: 'button', title: translate('Standard wiederherstellen'), onclick: () => { saveHotkeys(c.id, null); renderKeys(); } }, icon('history')) : null));
      }),
      h('div', { class: 'row', style: 'justify-content:flex-end;margin-top:10px' },
        h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
          if (!Object.keys(S.settings.hotkeys || {}).length) return;
          if (!(await askDialog(translate('Alle Tastenkürzel zurücksetzen?'), translate('Alle eigenen Belegungen gehen verloren.'), translate('Zurücksetzen')))) return;
          set('hotkeys', {}); syncHotkeys(); renderKeys();
        } }, icon('history'), 'Alle zurücksetzen')));
  };
  // Tastenkombination aufnehmen: Lunera fängt dabei nichts ab, damit jede Taste hier ankommt
  const recordHotkey = (c, btn) => {
    if (hotkeyRec) return;
    const chip = h('span', { class: 'hk-chip rec' }, h('kbd', null, translate('Taste drücken …')));
    btn.replaceWith(chip);
    const stop = () => { document.removeEventListener('keydown', onKey, true); document.removeEventListener('mousedown', onDown, true); hotkeyRec = null; syncHotkeys(); };
    const finish = async combo => {
      stop();
      if (!combo) { renderKeys(); return; }
      const other = hotkeyMap().get(combo);
      if (other === c.id) { renderKeys(); return; }
      if (other) {
        const ok = await askDialog(translate('Kürzel schon belegt'),
          [h('kbd', null, hotkeyLabel(combo)), ' ', h('span', null, 'gehört zu'), ' „', h('b', null, CMD[other].l), '“. ', h('span', null, 'Dort entfernen und hier verwenden?')],
          translate('Tauschen'), translate('Abbrechen'), 'keyboard');
        if (!ok) { renderKeys(); return; }
        saveHotkeys(other, hotkeysOf(other).filter(x => x !== combo));
      }
      saveHotkeys(c.id, hotkeysOf(c.id).concat(combo));
      renderKeys();
    };
    const onDown = e => { if (!chip.contains(e.target)) finish(null); };
    const onKey = e => {
      e.preventDefault(); e.stopPropagation();
      if ([16, 17, 18, 91, 92, 93].includes(e.keyCode)) return;   // nur Umschalt/Strg/Alt/Win
      if (e.keyCode === 27 && !e.ctrlKey && !e.altKey && !e.shiftKey) { finish(null); return; }
      const key = vkName(e.keyCode);
      if (!key) return;
      const accel = IS_MAC ? e.metaKey : e.ctrlKey;
      if (!accel && !e.altKey && !/^F\d+$/.test(key)) { toast('Bitte mit Strg oder Alt kombinieren (oder eine F-Taste nehmen).', true, 'keyboard'); return; }
      if (key.length > 1 && !e.shiftKey && e.key && e.key.length === 1 && !/^(Plus|Minus|Comma|Period|Space)$/.test(key)) {
        // Sonderzeichen-Tasten (Ü, #, ß …): so beschriften, wie sie auf der Tastatur stehen
        set('hotkeyLabels', { ...(S.settings.hotkeyLabels || {}), [key]: e.key.toUpperCase() });
      }
      finish((accel ? 'Ctrl+' : '') + (e.altKey ? 'Alt+' : '') + (e.shiftKey ? 'Shift+' : '') + key);
    };
    hotkeyRec = () => { /* der Host schickt währenddessen nichts – nur zur Sicherheit */ };
    syncHotkeys(true);
    document.addEventListener('keydown', onKey, true);
    setTimeout(() => document.addEventListener('mousedown', onDown, true), 0);
  };
  renderKeys();
  if (window.__lumenGeckoSettings) document.addEventListener('visibilitychange', () => { if (!document.hidden && keysBox.isConnected) renderKeys(); });
  // Stil „Flach“: natürliche Farbtöne als Karten (Vorschau: Hintergrund, Fläche, Feld – je nach hell/dunkel)
  const curTintKey = tintKeyNow();
  const tints = h('div', { class: 'tint-grid' }, Object.entries(TINTS).map(([k, t]) => h('button', { class: 'tint-card' + (curTintKey === k ? ' active' : ''), type: 'button', 'data-k': k, onclick: e => {
    set('tint', k); applyTheme(); customBox.hidden = true;
    tints.querySelectorAll('.tint-card').forEach(b => b.classList.toggle('active', b === e.currentTarget));
  } }, h('span', { class: 'tc-prev' }, tintPrev(t)), h('b', null, t.label))));
  const colorsCard = h('button', { class: 'tint-card' + (S.settings.tint === 'farben' ? ' active' : ''), type: 'button', 'data-k': 'farben', onclick: () => {
    set('tint', 'farben'); applyTheme(); customBox.hidden = false;
    tints.querySelectorAll('.tint-card').forEach(b => b.classList.toggle('active', b === colorsCard));
  } }, h('span', { class: 'tc-prev' }, tintPrev(hexTint(colorList()[0]))), h('b', null, 'Eigene'));
  tints.append(colorsCard);
  const refreshTints = () => tints.querySelectorAll('.tint-card').forEach(b => b.querySelector('.tc-prev').replaceChildren(...tintPrev(b.dataset.k === 'farben' ? hexTint(colorList()[0]) : TINTS[b.dataset.k])));
  const tintHead = h('div', { class: 'ap-h' }, 'Farbton');
  // Aussehen als Karten: Erscheinungsbild (Mini-Fenster), Stil, Hintergrund. Auswahl nur als Ring.
  const pickCards = (box, el) => box.querySelectorAll('.ap-card').forEach(b => b.classList.toggle('active', b === el));
  const themeCards = onChange => {
    const cur = themeChoice();
    const box = h('div', { class: 'ap-cards ap-3' }, [['system', 'Automatisch'], ['light', 'Hell'], ['dark', 'Dunkel']].map(([v, l]) =>
      h('button', { type: 'button', class: 'ap-card' + (cur === v || (cur === 'tone' && v === mode()) ? ' active' : ''), 'data-k': v, onclick: e => {
        S.settings.theme = v; saveUser('settings', 100); applyTheme();
        pickCards(box, e.currentTarget);
        if (onChange) onChange();
      } }, h('span', { class: 'ap-win ap-win-' + v, 'aria-hidden': 'true' }, h('i', { class: 'ap-side' }), h('i', { class: 'ap-field' }), h('i', { class: 'ap-page' })), h('b', null, l))));
    return box;
  };
  // Vorschau: derselbe Ausschnitt und dieselben Pfade wie auf der Startseite (sturm.css)
  const BG_STARS = [[9, 15, 0.7, 0.5], [21, 47, 1.1, 0.85], [34, 27, 0.5, 0.45], [43, 12, 0.9, 0.7], [52, 52, 0.6, 0.5], [63, 34, 1.4, 0.95], [76, 18, 0.6, 0.5], [84, 49, 0.9, 0.65], [97, 12, 0.5, 0.45], [104, 30, 0.7, 0.6], [113, 51, 1.2, 0.85], [124, 14, 1, 0.75], [133, 41, 0.5, 0.5], [147, 24, 0.7, 0.55], [155, 52, 0.6, 0.45], [163, 13, 1.3, 0.9], [174, 36, 0.9, 0.65], [182, 52, 0.7, 0.5], [191, 20, 0.6, 0.55]];
  const bgPrev = k => {
    const el = (n, a, ...c) => { const e = document.createElementNS('http://www.w3.org/2000/svg', n); for (const x in a) e.setAttribute(x, a[x]); e.append(...c); return e; };
    if (k === 'wellen') {
      const wave = [6, 7, 7, 7, 6, 5, 4, 3, 2, 1, 0, 0, -1, -1, -1, -1, -1, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 5, 5, 4, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -6, -6, -7, -7, -7, -8, -8];
      return el('svg', { viewBox: '0 0 200 64', preserveAspectRatio: 'xMidYMid slice' },
        ...[0, 1, 2, 3].map(n => el('path', { d: wave.map((v, x) => { let s = ''; for (let y = Math.max(0, Math.round(5 + 3 * n + v * (.55 - .06 * n))); y < 16; y++) s += `M${x * 4} ${y * 4}h3.36v3.36h-3.36z`; return s; }).join('') })));
    }
    if (k === 'sterne') {
      return el('svg', { viewBox: '0 0 200 64', preserveAspectRatio: 'xMidYMid slice' },
        ...BG_STARS.map(([cx, cy, r, o]) => el('circle', { cx, cy, r, opacity: o })));
    }
    return null;
  };
  const bgTile = (k, l) => h('button', { type: 'button', class: 'ap-card ap-bg' + (backdropKey() === k ? ' active' : ''), 'data-k': k, onclick: e => { pickCards(bgBox, e.currentTarget); set('backdrop', k); } },
    h('span', { class: 'ap-bgp ap-bgp-' + k, 'aria-hidden': 'true' }, bgPrev(k)), h('b', null, l));
  const bgBox = h('div', { class: 'ap-cards ap-4' }, [['kurven', 'Streifen'], ['sterne', 'Sterne'], ['wellen', 'Wellen'], ['ruhig', 'Schlicht']].map(([k, l]) => bgTile(k, l)));
  const themeBox = themeCards(refreshTints);
  const live = [];
  const follow = (el, get) => { live.push(() => showValue(el, get())); return el; };
  window.__lumenLook = () => {
    applyTheme(); refreshTints();
    for (const [grid, k] of [[themeBox, themeChoice()], [tints, tintKeyNow()], [bgBox, backdropKey()]]) {
      for (const b of grid.children) b.classList.toggle('active', b.dataset.k === k);
    }
    customBox.hidden = S.settings.tint !== 'farben';
    const shown = [...colorGrid.querySelectorAll('.cc-input')].map(i => i.value);
    if (shown.join() !== colorList().join().toLowerCase()) drawColors();
    live.forEach(f => f()); showLayoutRows();
  };
  const ntModeNow = () => S.settings.ntMode === 'engine' ? 'engine' : 'lumen';
  const ntLayoutNow = () => ['full', 'empty', 'shortcuts', 'search'].includes(S.settings.ntLayout) ? S.settings.ntLayout : 'full';
  const urlNow = () => S.settings.fullUrl ? 'full' : 'compact';
  // Anordnung: Tabs oben oder unten (nur bei Tabs oben), Adressleiste oben, unten oder in der Seitenleiste
  const relayout = (k, v) => { set(k, v); applyLayout(); renderStatic(); };
  const addrOpts = () => [['top', 'Oben'], ['bottom', 'Unten'], ...(S.settings.layout !== 'horizontal' ? [['side', 'In der Seitenleiste']] : [])];
  const addrVal = () => { const v = S.settings.addrPos || 'top'; return (v === 'side' && S.settings.layout === 'horizontal') || v === 'float' ? 'top' : v; };
  const layoutRows = {
    tabsPos: srow('Tableiste oben oder unten', null, follow(seg([['top', 'Oben'], ['bottom', 'Unten']], S.settings.tabsPos || 'top', v => relayout('tabsPos', v)), () => S.settings.tabsPos || 'top')),
    addr: srow('Adressleiste', 'In der Seitenleiste reicht die Webseite bis ganz nach oben.', seg(addrOpts(), addrVal(), v => { relayout('addrPos', v); showLayoutRows(); })),
    overlay: window.__lumenGeckoSettings ? srow('Seitenleiste nur bei Bedarf', 'Die Leiste ist ausgeblendet und öffnet sich über das Symbol oben.',
      switchEl(!!S.settings.sideOverlay, v => set('sideOverlay', v))) : null
  };
  const showLayoutRows = () => {
    layoutRows.tabsPos.hidden = S.settings.layout !== 'horizontal';
    if (layoutRows.overlay) layoutRows.overlay.hidden = S.settings.layout === 'horizontal';
    layoutRows.addr.replaceChild(seg(addrOpts(), addrVal(), v => { relayout('addrPos', v); showLayoutRows(); }), layoutRows.addr.lastChild);
  };
  showLayoutRows();
  const sleepRow = srow('Schlafen nach', null,
    selectEl([['0', 'Nie'], ['30', '30 Minuten'], ['120', '2 Stunden']], S.settings.tabSleep ? String(S.settings.tabSleepMin || 30) : '0',
      v => { if (v === '0') set('tabSleep', false); else { set('tabSleepMin', Number(v)); set('tabSleep', true); } }));
  const memOn = !!(S.settings.saveMem || (window.__lumenGeckoSettings && S.settings.tabSleep));
  sleepRow.hidden = !memOn || !window.__lumenGeckoSettings;
  // Helligkeit und Nachtmodus (gLuneraLight in lumen-design.js)
  const slideEl = (key, label, min) => {
    const out = h('output', null, S.settings[key] + ' %');
    return h('div', { class: 'light-slide' }, h('input', { type: 'range', min, max: 100, step: 5, value: S.settings[key], 'aria-label': translate(label), oninput: e => {
      out.textContent = e.target.value + ' %';
      set(key, Number(e.target.value));
    } }), out);
  };
  const timeEl = (key, label) => h('input', { class: 'input', type: 'time', value: S.settings[key], 'aria-label': translate(label), onchange: e => { if (e.target.value) set(key, e.target.value); } });
  const warmRow = srow('Wärme', null, slideEl('nightWarmth', 'Wärme', 10));
  const timeRow = srow('Zeitraum', null, h('div', { class: 'light-times' }, timeEl('nightFrom', 'Beginn'), h('span', { 'aria-hidden': 'true' }, '–'), timeEl('nightTo', 'Ende')));
  const showLight = () => { warmRow.hidden = S.settings.night === 'off'; timeRow.hidden = S.settings.night !== 'auto'; };
  showLight();
  const lightRows = window.__lumenGeckoSettings ? [
    srow('Helligkeit', 'Dunkelt Lunera und alle Webseiten ab.', slideEl('brightness', 'Helligkeit', 40)),
    srow('Nachtmodus', 'Wärmere Farben mit weniger Blau.', seg([['off', 'Aus'], ['on', 'Ein'], ['auto', 'Nach Uhrzeit']], S.settings.night, v => { set('night', v); showLight(); })),
    warmRow, timeRow] : [];
  const ZOOMS = [80, 90, 100, 110, 120, 133, 150, 170, 200];
  const zoomSel = selectEl(ZOOMS.map(z => [String(z), z + ' %']), '100', v => window.__lumenZoom.set(Number(v)).catch(e => toast(e.message || String(e), true)));
  zoomSel.style.fontVariantNumeric = 'tabular-nums';
  const zoomRow = window.__lumenZoom ? srow('Standardgröße für Webseiten', 'Einzelne Seiten änderst du mit Strg+Plus und Strg+Minus.', zoomSel) : null;
  if (zoomRow) window.__lumenZoom.get().then(z => { zoomSel.value = String(ZOOMS.reduce((a, b) => (Math.abs(b - z) < Math.abs(a - z) ? b : a))); }).catch(() => {});
  const DNS = window.__lumenDns;
  let dnsRows = [];
  if (DNS) {
    const cur = DNS.get();
    const note = h('span', { role: 'status' });
    const DNS_TEXT = {
      ok: 'Die Verbindung zum Anbieter steht.',
      trying: 'Die Verbindung zum Anbieter wird aufgebaut …',
      failed: 'Der Anbieter antwortet nicht. Solange schlägt Lunera Adressen unverschlüsselt über dein Netz nach.',
      vpn: 'Dein VPN ist an und schlägt Adressen selbst nach. Diese Einstellung ruht so lange.',
    };
    const who = selectEl(DNS.providers.map(p => [p.id, p.name]), cur.provider, v => { DNS.set({ provider: v }); tick(); });
    who.setAttribute('translate', 'no');
    const whoRow = srow('Anbieter', note, who);
    const tick = () => {
      const on = DNS.get().on;
      whoRow.hidden = !on;
      if (on) note.textContent = translate(DNS_TEXT[DNS.state()] || DNS_TEXT.trying);
    };
    tick();
    const timer = setInterval(() => { if (!whoRow.isConnected) clearInterval(timer); else if (!document.hidden) tick(); }, 3000);
    dnsRows = [
      srow('Adressen verschlüsselt nachschlagen', 'Die Abfrage läuft verschlüsselt zu einem Anbieter. Dieser Anbieter sieht dann, welche Adressen du aufrufst.', switchEl(cur.on, v => { DNS.set({ on: v }); tick(); })),
      whoRow];
  }
  const DL = window.__lumenDownloads;
  const dlPath = h('span', { translate: 'no', style: 'overflow-wrap:anywhere' });
  if (DL) DL.dir().then(p => { dlPath.textContent = p; }).catch(() => {});
  const dlRows = DL ? [
    srow('Speicherort', dlPath, h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
      try { const p = await DL.pick(translate('Speicherort für Downloads')); if (p) dlPath.textContent = p; } catch (e) { toast(e.message || String(e), true); }
    } }, 'Ändern …')),
    srow('Vor jedem Download fragen', 'Du wählst dann jedes Mal Ordner und Namen.', switchEl(DL.ask(), v => DL.setAsk(v)))] : [];
  const shutSw = k => switchEl(!!S.settings[k], v => set(k, v));
  const shutRows = window.__lumenGeckoSettings ? [
    srow('Verlauf', 'Die letzten Tabs öffnen sich dann beim Start nicht wieder.', shutSw('shutHistory')),
    srow('Cookies und Websitedaten', 'Meldet dich von den meisten Seiten ab', shutSw('shutCookies')),
    srow('Bilder und Dateien im Cache', null, shutSw('shutCache'))] : [];
  const showShut = () => shutRows.forEach(r => { r.hidden = !S.settings.shutClear; });
  showShut();
  const shutRow = window.__lumenGeckoSettings ? srow('Beim Beenden löschen', 'Löscht die gewählten Daten jedes Mal, wenn du Lunera beendest.', switchEl(!!S.settings.shutClear, v => {
    if (v && !S.settings.shutChosen) {
      for (const [k, on] of [['shutHistory', false], ['shutCookies', false], ['shutCache', true]]) { set(k, on); shutRows[['shutHistory', 'shutCookies', 'shutCache'].indexOf(k)].querySelector('input').checked = on; }
      set('shutChosen', true);
    }
    set('shutClear', v); showShut();
  })) : null;
  // Suchwörter für Zeilen, die nicht mehr im Bereich dieses Namens stehen
  const kw = (row, name) => { if (row) row.dataset.kw = (name + ' ' + translate(name)).toLowerCase(); return row; };
  const perfRow = kw(srow('Speicher sparen', 'Unbenutzte Tabs schlafen und laden beim Anklicken neu. Tabs mit Ton, Eingaben oder Anheftung bleiben wach.',
    switchEl(memOn, v => {
      set('saveMem', v);
      if (window.__lumenGeckoSettings) {
        const sel = sleepRow.querySelector('select');
        if (!v) { set('tabSleepKeep', S.settings.tabSleep ? Number(S.settings.tabSleepMin) || 30 : 0); set('tabSleep', false); }
        else if (S.settings.tabSleepKeep > 0) { set('tabSleepMin', S.settings.tabSleepKeep); set('tabSleep', true); }
        sel.value = S.settings.tabSleep ? String(S.settings.tabSleepMin || 30) : '0';
      }
      sleepRow.hidden = !v || !window.__lumenGeckoSettings; applyTheme();
    })), 'Leistung');
  perfRow.id = 'set-perf';
  const keysRow = srow('Tastenkürzel', null, keysBar);
  keysRow.id = 'set-keys';
  const shield = shieldSettings();
  const body = h('div', { class: 'panel-body' },
    h('div', { class: 'sec-title' }, 'Design'),
    h('div', { class: 'design-box ap' },
      h('div', { class: 'ap-h' }, 'Hell oder dunkel'),
      themeBox,
      tintHead,
      tints,
      customBox,
      h('div', { class: 'ap-h' }, 'Hintergrund'),
      bgBox),
    window.__lumenGeckoSettings
      ? srow('Webseiten hell oder dunkel', 'Nur Seiten, die beides anbieten.', selectEl([['lumen', 'Wie Lunera'], ['light', 'Immer hell'], ['dark', 'Immer dunkel']], S.settings.webScheme || 'lumen', v => set('webScheme', v)))
      : srow('Webseiten folgen hell oder dunkel', 'Nur Seiten, die beides anbieten.', switchEl(S.settings.webDark, v => { set('webDark', v); applyTheme(); })),
    window.__lumenGeckoSettings ? srow('Seiten übersetzen', 'Über „Seite übersetzen“ im Menü. Der Text bleibt auf diesem Gerät, je Sprache wird beim ersten Übersetzen ein Sprachpaket geladen.', switchEl(!!S.settings.translatePages, v => set('translatePages', v))) : null,
    ...lightRows,
    h('div', { class: 'sec-title' }, 'Aufbau'),
    srow('Tableiste', null, follow(seg([['vertical', 'Seitlich', 'layoutV'], ['horizontal', 'Oben', 'layoutH']], S.settings.layout, v => { set('layout', v); applyLayout(); renderStatic(); showLayoutRows(); }), () => S.settings.layout)),
    layoutRows.tabsPos,
    layoutRows.addr,
    layoutRows.overlay,
    srow('Lesezeichenleiste', 'Unter der Adressleiste. Strg+Umschalt+B schaltet um.', switchEl(S.settings.bookmarksBar, v => { set('bookmarksBar', v); renderBookmarkBar(); })),
    srow('Weniger Symbole', 'Ausgeblendetes steht im Menü und im Rechtsklick.',
      follow(switchEl(isMinimal(), v => { set('minimal', v); applyTheme(); renderStatic(); renderExtBar(); renderDlButton(); }), isMinimal)),
    srow('Symbolleiste', null, h('button', { class: 'btn btn-sm', type: 'button', onclick: () => (window.__lumenCustomize ? window.__lumenCustomize() : openToolbarSettings()) }, 'Anpassen …')),
    h('div', { class: 'sec-title' }, 'Startseite'),
    srow('Neuer Tab zeigt', null,
      follow(seg([['lumen', 'Startseite'], ['engine', 'Suchmaschine']], ntModeNow(), v => set('ntMode', v)), ntModeNow)),
    srow('Startseite zeigt', null,
      follow(selectEl([['full', 'Suche und Verknüpfungen'], ['search', 'Nur Suche'], ['shortcuts', 'Nur Verknüpfungen'], ['empty', 'Leer']], ntLayoutNow(), v => { set('ntLayout', v); pushNewtabs(); }), ntLayoutNow)),
    h('div', { class: 'sec-title' }, 'Suche'),
    h('div', { class: 'srow srow-stack' }, h('div', { class: 'txt' }, h('b', null, 'Suchmaschine')), engineGrid(true)),
    srow('Suchvorschläge', null, switchEl(S.settings.suggest !== false, v => set('suggest', v))),
    srow('Adresse anzeigen', null,
      follow(seg([['compact', 'Nur Website'], ['full', 'Ganze Adresse']], urlNow(), v => { set('fullUrl', v === 'full'); renderToolbarState(); }), urlNow)),
    h('div', { class: 'sec-title' }, 'Sicherheit und Datenschutz'),
    srow('Nur sichere Verbindungen (HTTPS)', 'Unverschlüsselte Seiten öffnen erst nach einer Warnung. Geräte im Heimnetz sind ausgenommen.', switchEl(S.settings.httpsOnly !== false, v => { set('httpsOnly', v); applyTheme(); })),
    window.__lumenGeckoSettings ? srow('Vor gefährlichen Seiten warnen', 'Der Abgleich läuft nur auf diesem Gerät.', switchEl(S.settings.smartscreen !== false, v => set('smartscreen', v))) : null,
    srow('Passwörter', 'Anmeldungen füllst du über das Schloss im Eingabefeld aus.',
      h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => { if (!(await call('open-lock'))) toast('Lunera Vault wurde nicht gefunden.', true); } }, icon('vault'), 'Lunera Vault')),
    shield,
    kw(srow('Tracker blockieren', null, switchEl(S.settings.tracking !== 'none', v => {
      set('tracking', v ? 'strict' : 'none'); applyTheme();
      if (!PRIVAT) Promise.resolve(call('ubo-trackers', { on: v })).catch(e => toast(e.message || String(e), true));
    })), 'Tracking-Schutz'),
    wgRow(),
    h('div', { class: 'sec-title' }, 'Tabs'),
    srow('Beim Start', null, seg([['restore', 'Letzte Tabs öffnen'], ['newtab', 'Neuer Tab']], S.settings.startup, v => set('startup', v))),
    srow('Tab-Vorschau', null, switchEl(S.settings.tabPreview !== false, v => { set('tabPreview', v); renderTabs(); })),
    srow('Neue Tabs aus Links', 'Mittelklick oder Strg+Klick.',
      selectEl([['bg', 'Im Hintergrund'], ['fg', 'Im Vordergrund']], S.settings.bgTabs === false ? 'fg' : 'bg', v => { set('bgTabs', v === 'bg'); applyTheme(); })),
    h('div', { class: 'sec-title' }, 'Bedienung'),
    zoomRow,
    ...dlRows,
    srow('Websites dürfen nicht nach Benachrichtigungen fragen', 'Schon erlaubte Websites bleiben erlaubt.', switchEl(!!S.settings.dnd, v => { set('dnd', v); applyTheme(); })),
    window.__lumenGeckoSettings ? srow('Suche mit Strg+Q', 'Öffnet ein Suchfeld mitten im Fenster.',
      switchEl(S.settings.spotlight !== false, v => set('spotlight', v))) : null,
    perfRow,
    kw(sleepRow, 'Leistung'),
    keysRow,
    keysBox,
    h('div', { class: 'sec-title' }, 'Erweiterungen'),
    extList,
    window.__lumenGeckoSettings ? h('div', { class: 'row', style: 'margin-top:8px;gap:8px;flex-wrap:wrap' },
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => call('ext-manage') }, 'Verwalten …'),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: async () => {
        try { const n = await call('ext-install-file'); if (n) { toast(translate('„{name}“ ist installiert.').replace('{name}', n)); loadExt(); } } catch (e) { toast(e.message || String(e), true); }
      } }, icon('folder'), 'Aus Datei installieren …'),
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => call('ext-store') }, icon('puzzle'), 'Erweiterungen finden …')) : null,
    h('div', { class: 'sec-title' }, 'Daten'),
    srow('Aus anderem Browser importieren', 'Lesezeichen, Verlauf und Verknüpfungen übernehmen, auch aus einer Datei.',
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => openImport() }, icon('download2'), 'Importieren …')),
    srow('Daten exportieren', 'Lesezeichen und Verlauf als Datei speichern.',
      h('button', { class: 'btn btn-sm', type: 'button', onclick: () => exportData() }, icon('upload'), 'Exportieren …')),
    srow('Browserdaten löschen', 'Verlauf, Cookies und Cache.', h('button', { class: 'btn btn-sm', type: 'button', onclick: () => openClearData() }, icon('trash'), 'Löschen …')),
    shutRow,
    ...shutRows,
    defaultRow(),
    h('div', { class: 'sec-title' }, 'Erweitert'),
    srow('Mausgesten', 'Rechte Maustaste halten und ziehen: nach links zurück, nach rechts vor, hoch und runter wechselt den Tab.', switchEl(S.settings.gestures !== false, v => { set('gestures', v); applyTheme(); })),
    window.__lumenGeckoSettings ? kw(srow('Strg+Tab zeigt zuletzt benutzte Tabs', 'Sonst geht es der Reihe nach durch die Tabs.', switchEl(!!S.settings.ctrlTabRecent, v => set('ctrlTabRecent', v))), 'Tabs') : null,
    window.__lumenGeckoSettings ? kw(srow('Bild-im-Bild beim Tabwechsel', 'Laufende Videos spielen in einem kleinen Fenster weiter.',
      switchEl(S.settings.autoPip !== false, v => set('autoPip', v))), 'Tabs') : null,
    kw(shield.filtRow, 'Werbung und Tracker'),
    ...dnsRows.map(r => kw(r, 'Sicherheit und Datenschutz')),
    h('div', { class: 'sec-title' }, 'Über'),
    srow(APP_NAME + ' ' + ((S.win && S.win.version) || APP_VERSION), (S.win && S.win.engine) || null,
      window.__lumenOpenPage ? h('button', { class: 'btn btn-sm', type: 'button', onclick: () => {
        window.__lumenNewsSeen?.();
        window.__lumenOpenPage('https://lunera.lu/news/');
      } }, 'Neuerungen') : null),
    langRow(),
    updateRow(),
    window.__lumenGeckoSettings ? srow('Einführung', null, h('button', { class: 'btn btn-sm', type: 'button', onclick: () => { location.hash = '#welcome-again'; location.reload(); } }, 'Anzeigen')) : null,
    window.__lumenReport ? srow('Problem melden', 'Bereitet eine E-Mail an support@lunera.lu vor, mit Version und System. Abschicken tust du selbst.', h('button', { class: 'btn btn-sm', type: 'button', onclick: () => openReport() }, 'Vorbereiten …')) : null,
    window.__lumenOpenPage ? srow('Lizenzen', null, h('button', { class: 'btn btn-sm', type: 'button', onclick: () => window.__lumenOpenPage('about:license') }, 'Anzeigen')) : null,
    ...(window.__lumenGeckoSettings ? [srow('Verwendete Software', null, partsToggle), parts] : []));
  // Ganze Seite wie die Einstellungen eines Browsers: links Navigation mit Suche, rechts die Bereiche als Karten.
  // Aus der flachen Liste (Abschnittstitel, Zeilen …) werden Abschnitte mit Überschrift und Karte.
  const SEC_ICON = { 'Design': 'palette', 'Aufbau': 'layoutV', 'Startseite': 'home', 'Suche': 'search',
    'Sicherheit und Datenschutz': 'shieldCheck', 'Werbung und Tracker': 'shield', 'VPN': 'vpn', 'Daten': 'download2', 'Tabs': 'tabs',
    'Bedienung': 'hand', 'Erweiterungen': 'puzzle', 'Erweitert': 'sliders', 'Über': 'info' };
  const sections = [];
  let cur = null;
  for (const node of [...body.childNodes]) {
    if (node.nodeType === 1 && node.classList.contains('sec-title')) {
      const key = node.textContent.trim();
      cur = { key, card: h('div', { class: 'set-card' }), el: null };
      cur.el = h('section', { class: 'set-sec', id: 'set-sec-' + sections.length },
        h('h2', { class: 'set-sec-h' }, h('span', null, key)), cur.card);
      sections.push(cur);
    } else if (cur) cur.card.append(node);
    else { const lead = h('div', { class: 'set-lead' }); lead.append(node); sections.push({ key: '', el: lead, lead: true }); }
  }
  const noHit = h('p', { class: 'hint set-nohits', role: 'status', hidden: true }, 'Keine Treffer');
  const page = h('div', { class: 'set-page' }, sections.map(s => s.el), noHit);
  // Angeklickter Abschnitt bleibt markiert, auch wenn die Seite nicht weiter scrollen kann (die letzten Abschnitte
  // erreichen den oberen Rand nie) – bis man selbst scrollt
  let picked = -1;
  const navItems = sections.filter(s => !s.lead).map((s, i) => h('button', { class: 'set-nav-item', type: 'button', onclick: () => {
    picked = i;
    navItems.forEach((b, j) => b.classList.toggle('active', j === i));
    // nur den rechten Bereich scrollen: scrollIntoView verschob bei den unteren Abschnitten auch die ganze Seite samt Navigation
    main.scrollTo({ top: Math.max(0, s.el.getBoundingClientRect().top - main.getBoundingClientRect().top + main.scrollTop), behavior: lessMotion() ? 'auto' : 'smooth' });
  } }, icon(SEC_ICON[s.key] || 'settings'), h('span', null, s.key)));
  // Suche: Zeilen und Abschnitte ausblenden, die nicht passen
  const search = h('input', { class: 'input set-search', type: 'search', placeholder: 'Einstellungen durchsuchen', spellcheck: 'false' });
  search.addEventListener('input', () => {
    const q = search.value.trim().toLowerCase();
    keysBox.hidden = q ? !keysBox.textContent.toLowerCase().includes(q) : keysToggle.getAttribute('aria-expanded') !== 'true';
    parts.hidden = q ? !parts.textContent.toLowerCase().includes(q) : partsToggle.getAttribute('aria-expanded') !== 'true';
    for (const s of sections) {
      if (s.lead) { s.el.hidden = !!q; continue; }
      let any = false;
      for (const row of s.card.children) {
        const hit = !q || row.textContent.toLowerCase().includes(q) || (row.dataset.kw || '').includes(q) || s.key.toLowerCase().includes(q) || translate(s.key).toLowerCase().includes(q);
        row.classList.toggle('set-nohit', !hit); if (hit && !row.hidden) any = true;
      }
      s.el.hidden = !any;
    }
    const acc = page.querySelector('.lumen-account');
    if (acc) acc.hidden = !!q && !acc.textContent.toLowerCase().includes(q);
    noHit.hidden = !q || sections.some(s => !s.el.hidden) || !!(acc && !acc.hidden);
    main.scrollTop = 0;
  });
  const nav = h('nav', { class: 'set-nav' },
    h('div', { class: 'set-nav-head' }, h('h1', null, 'Einstellungen')),
    search, h('div', { class: 'set-nav-list' }, navItems));
  const main = h('div', { class: 'set-main' }, page);
  const mark = () => {
    if (picked >= 0) return;
    const top = main.getBoundingClientRect().top + 80;
    let idx = 0;
    sections.filter(s => !s.lead).forEach((s, i) => { if (!s.el.hidden && s.el.getBoundingClientRect().top <= top) idx = i; });
    navItems.forEach((b, i) => b.classList.toggle('active', i === idx));
  };
  main.addEventListener('scroll', mark, { passive: true });
  // selbst scrollen (Mausrad, Ziehen, Tasten) hebt die feste Markierung wieder auf
  const unpick = () => { if (picked >= 0) { picked = -1; mark(); } };
  for (const ev of ['wheel', 'touchstart', 'pointerdown', 'keydown']) main.addEventListener(ev, unpick, { passive: true });
  search.addEventListener('input', unpick);
  container.replaceChildren(h('div', { class: 'settings-page' }, nav, main));
  requestAnimationFrame(mark);
  loadExt();
}

// ====================================================================== Layout

// Breite der Seitenleiste mit den vertikalen Tabs: am rechten Rand ziehen, Doppelklick = Standardbreite
const SIDE_MIN = 180, SIDE_MAX = 520, SIDE_DEFAULT = 256, SIDE_FLUID_MIN = 64;
function applySideWidth(w) {
  w = Math.round(Math.max(SIDE_FLUID_MIN, Math.min(SIDE_MAX, Number(w) || SIDE_DEFAULT)));
  document.documentElement.style.setProperty('--side-w', w + 'px');
  return w;
}
// Seitenleiste: drei Zustände – 'full' (Titel sichtbar, Breite frei ziehbar), 'rail' (schmale Leiste mit Symbolen),
// 'hidden' (ganz weg, nur per Tastenkürzel erreichbar). S.settings.sidebar bleibt als „ausgeklappt“ erhalten (ältere Fassungen).
function sideMode() {
  const m = S.settings.sideMode;
  if (m === 'full' || m === 'rail' || m === 'hidden') return m;
  return S.settings.sidebar === false ? 'rail' : 'full';
}
function setSideMode(m) {
  S.settings.sideMode = m;
  S.settings.sidebar = m === 'full';
  saveUser('settings', 200);
  applySideFluid();   // schmal/ausgeblendet: fließende Zwischenbreite aus
}
// Ziehen am Rand: die Breite folgt der Maus fließend zwischen schmaler Leiste (58 px) und 520 px – Beschriftungen blenden
// mit der Breite aus, Symbole bleiben stehen. Loslassen: unter 120 px gleitet sie zur schmalen Leiste, zwischen 120 und
// 180 px auf 180 px, sonst bleibt die Breite. Ganz ausblenden geht nur mit Strg+B.
const SIDE_RAIL = 58, SIDE_SNAP = 120, SIDE_LAB0 = 84, SIDE_LAB1 = 150, SIDE_LOGO0 = 96, SIDE_LOGO1 = 124, SIDE_BR0 = 138, SIDE_BR1 = 178;
let sideDragging = false, sideGlideRaf = 0;
function setSideLive(w) {
  const side = $('#sidebar');
  w = Math.round(Math.max(SIDE_RAIL, Math.min(SIDE_MAX, w)));
  if (!side) return w;
  const t = Math.max(0, Math.min(1, (w - SIDE_LAB0) / (SIDE_LAB1 - SIDE_LAB0)));
  side.style.setProperty('--side-live', w + 'px');
  side.style.setProperty('--lab', (t * t * (3 - 2 * t)).toFixed(3));
  side.classList.toggle('narrow', w < SIDE_LAB1);
  side.classList.toggle('tiny', w <= SIDE_LAB0);
  // Logo erst ab genug Platz, Schriftzug noch später – beide werden weich von blass zu voll sichtbar
  const sm = (a, b) => { const k = Math.max(0, Math.min(1, (w - a) / (b - a))); return (k * k * (3 - 2 * k)).toFixed(3); };
  side.style.setProperty('--logo', sm(SIDE_LOGO0, SIDE_LOGO1));
  // Schriftzug passt sich der Breite an: wird kleiner (19 → 12 px), statt abgeschnitten zu werden; erst wenn er auch
  // klein nicht mehr passt, blendet er aus
  const br = side.querySelector('.brand-name');
  if (br) {
    if (!sideBrandNat) { const fs = br.style.fontSize; br.style.fontSize = ''; sideBrandNat = br.scrollWidth || 0; sideBrandFs = parseFloat(getComputedStyle(br).fontSize) || 19; br.style.fontSize = fs; }
    const badge = 0;   // das Gast/Inkognito Abzeichen ist bei schmaler Leiste ausgeblendet (Container Abfrage in browser.css)
    // Abstand des Schriftzugs vom linken Rand der Leiste (bleibt beim Ziehen gleich, Symbole stehen fest)
    const left = br.getBoundingClientRect().left - side.getBoundingClientRect().left;
    const avail = w - left - 16 - badge;
    const k = sideBrandNat ? Math.min(1, avail / sideBrandNat) : 1;
    br.style.fontSize = k < 1 ? Math.max(12, sideBrandFs * k).toFixed(1) + 'px' : '';
    const kMin = 12 / sideBrandFs;
    const f = Math.max(0, Math.min(1, (k - kMin) / (kMin * .18)));
    side.style.setProperty('--brand', (f * f * (3 - 2 * f)).toFixed(3));
  }
  // Tastenkürzel neben „Neuer Tab“ nur, wenn Beschriftung und Kürzel nebeneinander Platz haben
  side.classList.toggle('nokbd', w < SIDE_MIN);
  // Schließen-Kreuz der Tabs nur bei normal ausgeklappter Leiste (ab Mindestbreite)
  side.classList.toggle('noclose', w < SIDE_MIN);
  if (document.body.classList.contains('side-drag')) fitSideSoon();
  return w;
}
let sideBrandNat = 0, sideBrandFs = 19;
// Schmale Zwischenbreite in Ruhe: Logo und Beschriftungen nur, wenn sie ganz hineinpassen – nichts Blasses,
// nichts mit „…“ abgeschnitten (beim Ziehen selbst blenden sie weiter fließend)
const SIDE_FIT = '#side-logo, .brand-name, #private-badge, .side-new .lbl, .side-foot .who > div:not(.avatar), .tab .title, .tab-group .gname, .tab-group .gcount, .ws-bar .ws-name, .side-nav .icon-btn, .side-nav .ext-bar';
let fitSideRaf = 0;
function fitSideSoon() { cancelAnimationFrame(fitSideRaf); fitSideRaf = requestAnimationFrame(fitSide); }
function fitSide() {
  const side = $('#sidebar');
  // auch beim Ziehen: nichts wird halb durchsichtig, was nicht ganz passt, ist weg (siehe browser.css)
  if (!side || !(document.body.classList.contains('side-fluid') || document.body.classList.contains('side-drag'))) return;
  const right = side.getBoundingClientRect().right - 6;
  for (const el of side.querySelectorAll(SIDE_FIT)) {
    el.classList.remove('nofit');
    const r = el.getBoundingClientRect();
    let fit = r.width > 0 && r.right <= right + .5;
    // Tab-Titel sind absichtlich weich gekürzt: sie brauchen nur genug Platz für ein paar Zeichen
    if (el.classList.contains('title') || el.classList.contains('gname')) fit = right - r.left >= 56;
    else if (el.classList.contains('brand-name')) fit = fit && parseFloat(getComputedStyle(side).getPropertyValue('--brand') || '1') >= .99;
    else fit = fit && !Array.from(el.querySelectorAll('*')).concat(el).some(x => x.scrollWidth > x.clientWidth + 1 && getComputedStyle(x).overflow !== 'visible');
    el.classList.toggle('nofit', !fit);
  }
}
new MutationObserver(() => { if (document.body.classList.contains('side-fluid')) fitSideSoon(); })
  .observe(document.getElementById('sidebar') || document.body, { childList: true, subtree: true });
function sideGlide(from, to, done) {
  cancelAnimationFrame(sideGlideRaf);
  const dist = Math.abs(to - from);
  const dur = lessMotion() || dist < 2 ? 0 : Math.round(Math.min(240, 110 + dist * .9));
  if (!dur) { setSideLive(to); done(); return; }
  const t0 = performance.now();
  const step = now => {
    const k = Math.min(1, (now - t0) / dur);
    setSideLive(from + (to - from) * (1 - Math.pow(1 - k, 3)));
    if (k < 1) sideGlideRaf = requestAnimationFrame(step); else done();
  };
  sideGlideRaf = requestAnimationFrame(step);
}
function sideDragStart() {
  const side = $('#sidebar'), body = document.body;
  cancelAnimationFrame(sideGlideRaf);
  const w = side.getBoundingClientRect().width;
  sideDragging = true;
  side.classList.remove('reveal');
  setSideLive(w);
  body.classList.add('side-resizing', 'side-drag');
  body.classList.remove('side-collapsed');
  return w;
}
function sideCommit(target) {
  const body = document.body, side = $('#sidebar'), rail = target <= SIDE_RAIL;
  if (!rail) S.settings.sideWidth = applySideWidth(target);
  setSideMode(rail ? 'rail' : 'full');
  body.classList.toggle('side-collapsed', rail);
  body.classList.remove('side-drag', 'side-resizing');
  sideDragging = false;
  applySideFluid();
  renderStatic();
  requestAnimationFrame(sendBounds);
}
// Zwischenbreite (schmaler als die normale Mindestbreite): dieselbe fließende Darstellung wie beim Ziehen bleibt stehen
function applySideFluid() {
  const body = document.body, side = $('#sidebar');
  if (!side || sideDragging) return;
  const w = Number(S.settings.sideWidth) || SIDE_DEFAULT;
  const on = S.settings.layout !== 'horizontal' && sideMode() === 'full' && w < SIDE_MIN;
  body.classList.toggle('side-fluid', on);
  if (on) { setSideLive(w); fitSideSoon(); }
  else {
    for (const el of side.querySelectorAll('.nofit')) el.classList.remove('nofit');
    for (const p of ['--side-live', '--lab', '--logo', '--brand']) side.style.removeProperty(p);
    side.classList.remove('narrow', 'tiny', 'nokbd', 'noclose');
    const br = side.querySelector('.brand-name'); if (br) br.style.fontSize = '';
  }
}
function initSideResize() {  const side = $('#sidebar');
  if (!side || side.querySelector('.side-resize')) return;
  const grip = h('div', { class: 'side-resize' });
  side.append(grip);
  let startX = 0, startW = 0, cur = 0, want = 0, raf = 0, active = false;
  const title = () => { grip.title = translate(sideMode() === 'rail' ? 'Ziehen zum Erweitern · Doppelklick: ausklappen' : 'Breite ziehen · Doppelklick: Standard'); };
  grip.addEventListener('pointerdown', e => {
    if (e.button !== 0 || sideAnimating) return;
    e.preventDefault();
    grip.setPointerCapture(e.pointerId);
    startX = e.clientX;
    startW = cur = want = sideDragStart();
    active = true;
  });
  grip.addEventListener('pointermove', e => {
    if (!active || !grip.hasPointerCapture(e.pointerId)) return;
    want = startW + e.clientX - startX;
    if (!raf) raf = requestAnimationFrame(() => { raf = 0; cur = setSideLive(want); });
  });
  const end = () => {
    if (!active) return;
    active = false;
    cancelAnimationFrame(raf); raf = 0;
    cur = setSideLive(want);
    // bleibt genau so breit, wie losgelassen – nur ganz nah an der schmalen Leiste rastet sie dort ein
    const target = cur <= SIDE_RAIL + 6 ? SIDE_RAIL : cur;
    sideGlide(cur, target, () => { sideCommit(target); title(); });
  };
  grip.addEventListener('pointerup', end);
  grip.addEventListener('pointercancel', end);
  grip.addEventListener('lostpointercapture', end);
  grip.addEventListener('dblclick', () => {
    if (sideDragging || sideAnimating) return;
    const from = sideDragStart();
    const to = sideMode() === 'rail' ? (S.settings.sideWidth || SIDE_DEFAULT) : SIDE_DEFAULT;
    sideGlide(from, to, () => { sideCommit(to); title(); });
  });
  title();
  grip.addEventListener('pointerenter', title);
}// Strg+B: ausgeklappt → schmale Leiste → ganz ausgeblendet → wieder ausgeklappt
function cycleSidebar() {
  if (S.settings.layout === 'horizontal') { toggleSidebar(); return; }
  const next = { full: 'rail', rail: 'hidden', hidden: 'full' }[sideMode()];
  toggleSidebar(next);
  if (next === 'hidden') {
    const k = hotkeysOf('sidebar')[0];
    toast(translate('Seitenleiste ausgeblendet') + (k ? ' – ' + translate('wieder einblenden mit') + ' ' + hotkeyLabel(k) : ''), false, 'sidebar');
  }
}

function applyLayout() {
  applySideWidth(S.settings.sideWidth);
  initSideResize();
  applySideFluid();
  renderWsBar();
  const horiz = S.settings.layout === 'horizontal';
  document.body.classList.toggle('layout-horizontal', horiz);
  const sm = sideMode();
  document.body.classList.toggle('side-collapsed', !horiz && sm === 'rail');
  document.body.classList.toggle('side-hidden', !horiz && sm === 'hidden');
  // Weitere Anordnungen: Adressleiste unten, Tabs unten (nur Tabs oben), Adressleiste in der Seitenleiste (renderStatic)
  document.body.classList.toggle('addr-bottom', S.settings.addrPos === 'bottom');
  document.body.classList.toggle('tabs-bottom', horiz && S.settings.tabsPos === 'bottom');
  renderTabs();
  requestAnimationFrame(sendBounds);
}
// Vertikale Tabs (wie bei Edge): eingeklappt bleibt eine schmale Leiste mit den Tab-Symbolen stehen, ausgeklappt
// zeigt sie die Titel. Beim Umschalten gleitet ein Foto der Seite an die neue Stelle (nur Grafikkarte, kein
// Neuzeichnen der Webseite); die echte Seite bekommt währenddessen unsichtbar ihre neue Größe und steht am Ende
// fertig gezeichnet da. Die Webseite selbst Bild für Bild zu verschieben ruckelt (Windows blockiert je Schritt).
let sideAnimating = false, sideAnimAt = 0;
async function toggleSidebar(target) {
  if (S.settings.layout === 'horizontal') { toast('Die Seitenleiste gibt es beim Tab-Layout „Seitenleiste“ (Einstellungen → Tabs)', false, 'sidebar'); return; }
  // Sicherheitsnetz: eine hängengebliebene Animation blockiert die Leiste nie dauerhaft
  if (sideAnimating && Date.now() - sideAnimAt > 4000) sideAnimating = false;
  if (S.screen !== 'browser' || sideAnimating || sideDragging) return;
  const cur = sideMode();
  const to = target === 'full' || target === 'rail' || target === 'hidden' ? target : (cur === 'full' ? 'rail' : 'full');
  if (to === cur) return;
  const opening = to === 'full';
  setSideMode(to);
  const body = document.body, side = $('#sidebar');
  const reveal = () => {
    if (!opening || !side) return;
    side.classList.remove('reveal'); void side.offsetWidth; side.classList.add('reveal');
    clearTimeout(toggleSidebar.t); toggleSidebar.t = setTimeout(() => side.classList.remove('reveal'), 700);
  };
  // ganz aus- bzw. wieder einblenden: ohne Gleit-Animation (die ist für schmal ↔ breit gebaut)
  if (cur === 'hidden' || to === 'hidden' || S.split || S.fs || !activeTab() || freezeState !== 'off' || lessMotion()) {
    applyLayout(); renderStatic(); sendBounds(); reveal(); return;
  }
  sideAnimating = true; sideAnimAt = Date.now();
  let box = null, shade = null, hidden = false;
  // Leiste wieder normal ins Layout (am Ende bzw. bei einem Fehler)
  const endMove = () => {
    if (!body.classList.contains('side-moving')) return;
    const nav = $('#side-nav');
    if (nav) { nav.getAnimations().forEach(a => a.cancel()); nav.style.display = nav.style.overflow = nav.style.height = nav.style.marginBottom = ''; }
    if (side) { side.getAnimations().forEach(a => a.cancel()); side.style.width = ''; }
    body.classList.remove('side-moving', 'side-shrink', 'side-fluid', 'side-closing');
    applyLayout();
  };
  const R = r => ({ left: Math.round(r.left), top: Math.round(r.top), width: Math.round(r.width), height: Math.round(r.height) });
  try {
    const r0 = R(contentEl.getBoundingClientRect());
    const r1 = R(finalContentRect(opening));
    // Foto holen (meist schon beim Drücken aufgenommen) – die echte Seite bleibt dabei sichtbar
    let src = null, img = null;
    // verlustfreies Foto, das beim Überfahren des Knopfs vorab aufgenommen wurde (keine JPEG-Blöcke in Verläufen)
    // Nur das verlustfreie Foto: das schnelle JPEG der Engine ist so stark komprimiert, dass Verläufe pixelig wirken.
    // Meist liegt es schon bereit (beim Überfahren aufgenommen); sonst wird kurz darauf gewartet (~0,3 s).
    if (sideShot && Date.now() - sideShot.t < 20000) { try { const got = await Promise.race([sideShot.p, sleep(700).then(() => null)]); if (got) { src = got.src; img = got.img; } } catch { /* egal */ } }
    sideShot = null;
    preShot = null;
    // ohne vorab aufgenommenes Foto (z. B. Strg+B): schnelles JPEG – sonst wartet die Animation spürbar aufs Foto
    if (!src) { try { src = await callT('freeze', { dim: false, fmt: 'jpg' }, 1500); } catch { /* egal */ } }
    if (!src) throw new Error('kein Foto der Seite');
    // Aufbau (nur Verschieben auf der Grafikkarte, kein Neuberechnen pro Bild):
    //   box    – fester Rahmen über der ganzen Fläche (rechter Rand bleibt stehen)
    //   slider – runde Karte, gleitet nach links/rechts
    //   fg     – Foto, gleitet halb so weit mit → mittige Inhalte landen genau an ihrer neuen Stelle
    const uL = Math.min(r0.left, r1.left), uW = Math.max(r0.left + r0.width, r1.left + r1.width) - uL;
    const s0 = r0.left - uL, s1 = r1.left - uL;
    box = h('div', { id: 'side-shot', 'aria-hidden': 'true' });
    const slider = h('div', { class: 'slider' });
    if (!img) { img = new Image(); img.src = src; try { await img.decode(); } catch { /* egal */ } }
    // Foto so breit wie die breitere der beiden Flächen: die Seite mittig, die Ränder mit der jeweils äußersten
    // Bildspalte verlängert (Seitenhintergrund) – scharf statt weichgezeichnet, sieht aus wie die echte Seite
    const W = Math.max(r0.width, r1.width), k = img.naturalWidth / r0.width || 1;
    // rechter Rand (Bildlaufleiste der Seite) wird getrennt behandelt: bleibt fest am rechten Rand stehen
    const sbw = Math.min(img.naturalWidth >> 2, Math.round(18 * k)), iw = img.naturalWidth - sbw, nh = img.naturalHeight || 1;
    const sb = document.createElement('canvas');
    sb.className = 'sb'; sb.width = sbw; sb.height = nh;
    sb.getContext('2d').drawImage(img, iw, 0, sbw, nh, 0, 0, sbw, nh);
    sb.style.width = (sbw / k) + 'px';
    const bg = h('span', { class: 'bg' });
    Object.assign(box.style, { left: uL + 'px', top: r0.top + 'px', width: uW + 'px', height: r0.height + 'px' });
    slider.style.transform = 'translateX(' + s0 + 'px)';
    const sbCss = sbw / k;
    // Startseite (mittig aufgebaut): ein Foto, mittig verankert.
    // Websites bestehen meist aus drei Teilen – links Menü/Logo, Mitte Inhalt, rechts Knöpfe –, die sich bei neuer Breite
    // unterschiedlich bewegen. Das Foto wird deshalb an zwei leeren Stellen (Hintergrund) in drei Streifen geteilt:
    // links bleibt am linken Rand, die Mitte wandert mit der Mitte, rechts bleibt am rechten Rand. So springt am Ende nichts.
    const at = activeTab(), centered = !at || isNewtab(at.url) || isInternal(at.url);
    let fg = null, mid = null;
    if (centered) {
      fg = document.createElement('canvas');
      fg.className = 'fg';
      fg.width = Math.round(W * k); fg.height = nh;
      { const g = fg.getContext('2d'), off = Math.round((fg.width - iw) / 2);
        g.drawImage(img, 0, 0, 1, nh, 0, 0, Math.max(1, off + 1), nh);
        g.drawImage(img, iw - 1, 0, 1, nh, off + iw - 1, 0, fg.width - off - iw + 1, nh);
        g.drawImage(img, 0, 0, iw, nh, off, 0, iw, nh); }
      Object.assign(fg.style, { width: W + 'px', left: Math.round((uW - sbCss - s0) / 2 - W / 2) + 'px' });
      slider.append(bg, fg);
    } else {
      // Schnittstellen suchen: Spalten mit möglichst gleichmäßigem Inhalt (leerer Hintergrund) im 1./3. Drittel
      const SW = 240, sc = document.createElement('canvas');
      sc.width = SW; sc.height = Math.max(1, Math.round(nh * SW / iw));
      const sg = sc.getContext('2d', { willReadFrequently: true });
      sg.drawImage(img, 0, 0, iw, nh, 0, 0, sc.width, sc.height);
      const px = sg.getImageData(0, 0, sc.width, sc.height).data, varOf = x => {
        let s = 0, q = 0, n = 0;
        for (let y = 0; y < sc.height; y += 2) { const i = (y * sc.width + x) * 4, l = px[i] + px[i + 1] + px[i + 2]; s += l; q += l * l; n++; }
        return q / n - (s / n) * (s / n);
      };
      const best = (lo, hi) => { let bx = lo, bv = Infinity; for (let x = lo; x <= hi; x++) { const v = varOf(x); if (v < bv) { bv = v; bx = x; } } return bx; };
      const cutA = Math.round(best(Math.round(SW * .10), Math.round(SW * .42)) * iw / SW);
      const cutB = Math.round(best(Math.round(SW * .58), Math.round(SW * .90)) * iw / SW);
      const A = cutA / k, B = cutB / k, cw0 = iw / k;
      const E = Math.ceil(Math.abs(r1.width - r0.width) / 2) + 6;   // Verlängerung der Mitte (füllt Lücken beim Auseinanderziehen)
      const band = (sx, sw, extend) => {
        const c = document.createElement('canvas'), ek = extend ? Math.round(E * k) : 0;
        c.width = sw + ek * 2; c.height = nh;
        const g = c.getContext('2d');
        if (ek) { g.drawImage(img, sx, 0, 1, nh, 0, 0, ek + 1, nh); g.drawImage(img, sx + sw - 1, 0, 1, nh, ek + sw - 1, 0, ek + 1, nh); }
        g.drawImage(img, sx, 0, sw, nh, ek, 0, sw, nh);
        Object.assign(c.style, { position: 'absolute', top: '0', height: '100%', width: (c.width / k) + 'px' });
        return c;
      };
      mid = band(cutA, cutB - cutA, true);  mid.style.left = (A - E) + 'px';            // wandert mit der Mitte
      const left = band(0, cutA, false);    left.style.left = '0px';                     // am linken Rand (gleitet mit)
      const right = band(cutB, iw - cutB, false);                                         // am rechten Rand (steht)
      right.style.left = Math.round(uW - sbCss - (cw0 - B)) + 'px';
      right.style.zIndex = '1';   // über der gleitenden Karte
      mid.style.willChange = 'transform';
      slider.append(bg, mid, left);
      box.append(right);
    }    box.append(slider, sb);
    // weicher Schatten am Rand wie bei der echten Seite (im Foto-Rahmen würde er abgeschnitten → eigene Ebene)
    shade = h('div', { id: 'side-shade', 'aria-hidden': 'true' });
    const shadeIn = h('div');
    Object.assign(shade.style, { left: uL + 'px', top: r0.top + 'px', width: uW + 'px', height: r0.height + 'px' });
    shadeIn.style.transform = 'translateX(' + s0 + 'px)';
    shade.append(shadeIn);
    body.classList.add('side-anim');           // Schatten der Seite aus – im selben Bild übernimmt der Gleitschatten
    const edgeEls = new Set([btnBack, btnFwd, btnReload, btnHome, $('#bookmarkbar'), $('#findbar')]);
    const flipEls = () => [omniWrap, btnSide, btnBack, btnFwd, btnReload, btnHome, $('#bookmarkbar'), $('#findbar')].filter(e => e && e.isConnected);
    const before = new Map(flipEls().map(e => [e, e.getBoundingClientRect()]));
    // Tab-Leiste schrumpft bzw. wächst gleichzeitig mit der Seite (gleiche Kurve): Sie liegt dafür kurz frei über dem
    // Fenster, die obere Leiste steht schon am Endplatz. Symbole bleiben an ihrem Platz, Titel blenden weich aus/ein.
    const fullW = parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--side-w')) || 256;
    const railW = 58;
    document.documentElement.style.setProperty('--move-ml', (opening ? fullW : railW) + 'px');
    body.classList.add('side-moving');
    body.classList.toggle('side-closing', !opening);   // Einklappen: Schriftzug sofort weich aus (die obere Leiste rückt schon nach)
    if (opening) applyLayout();               // breite Darstellung (Titel …) – Breite gleitet gleich von schmal auf breit
    renderStatic();
    // Breite, Beschriftungen, Logo und Schriftzug laufen über dieselben Werte wie beim Ziehen (--side-live, --lab …)
    body.classList.add('side-fluid');
    setSideLive(opening ? railW : fullW);
    // fließend: sanft anlaufen, gleichmäßig gleiten, weich ausrollen (kein Hochschnellen am Anfang)
    const timing = { duration: 320, easing: 'cubic-bezier(.3, 0, .1, 1)' };
    const moves = [];
    for (const e of flipEls()) {
      const a = before.get(e); if (!a) continue;
      const b = e.getBoundingClientRect();
      const dx = Math.round(a.left - b.left), dy = Math.round(a.top - b.top);
      if (!dx && !dy) continue;
      // erst nur an den Startplatz halten – losgelaufen wird gemeinsam mit dem Foto, wenn der Umbau gezeichnet ist
      const from = 'translate(' + dx + 'px,' + dy + 'px)';
      e.style.transition = 'none';   // Knöpfe haben eine Druck-Animation auf transform – die würde den Startplatz verschlucken
      e.style.transform = from;
      moves.push([e, from]);
    }
    // Foto und vorbereiteter Umbau (alles noch an seinen Startplätzen gehalten) in denselben Wartebildern zeichnen lassen,
    // dann die echte Seite ausblenden. Zwei Doppelbilder: das große Foto braucht eins, bis es auf der Grafikkarte liegt –
    // sonst sieht man kurz eine leere Fläche.
    body.append(shade, box);
    await raf2(); await raf2();
    // (Seite nicht pausieren: das löst auf Websites ein Sichtbarkeits-Ereignis aus – YouTube & Co. zeichnen danach neu)
    send('freeze-hide'); hidden = true;
    await raf2();
    // Symbole und Felder sind schon am Ziel, bevor die Seite ausrollt (wirkt aufgeräumt statt nachziehend)
    const quick = { duration: 200, easing: 'cubic-bezier(.4, 0, .2, 1)' };
    for (const [e, from] of moves) {
      const an = e.animate([{ transform: from }, { transform: 'none' }], edgeEls.has(e) ? timing : quick);
      e.style.transform = '';
      an.finished.catch(() => {}).then(() => { e.style.transition = ''; });
    }
    const f = Object.assign({ fill: 'forwards' }, timing);
    shadeIn.animate([{ transform: 'translateX(' + s0 + 'px)' }, { transform: 'translateX(' + s1 + 'px)' }], f);
    const a1 = slider.animate([{ transform: 'translateX(' + s0 + 'px)' }, { transform: 'translateX(' + s1 + 'px)' }], f);
    const half = [{ transform: 'none' }, { transform: 'translateX(' + Math.round((s0 - s1) / 2) + 'px)' }];
    if (fg) fg.animate(half, f); else if (mid) mid.animate(half, f);
    // Breite Bild für Bild im gleichen Takt wie das Foto (gleicher Fortschritt: keine Lücke, nichts ragt heraus)
    { const w0 = opening ? railW : fullW, w1 = opening ? fullW : railW;
      const follow = () => { const p = a1.effect.getComputedTiming().progress; if (p == null || a1.playState === 'finished') return; setSideLive(w0 + (w1 - w0) * p); requestAnimationFrame(follow); };
      requestAnimationFrame(follow); }
    await a1.finished;
    endMove();
    // Erst jetzt bekommt die echte Seite ihre neue Größe (währenddessen hätte der Host die Bewegung gebremst);
    // das Foto steht so lange still, bis die Seite neu gezeichnet ist
    // warten, bis die Seite in der neuen Breite wirklich gezeichnet ist (bei aufwendigen Websites länger), höchstens 0,7 s
    try { await callT('side-settle', { x: r1.left, y: r1.top, w: r1.width, h: r1.height, r: 12 }, 1500); } catch { /* egal */ }
  } catch (err) { send('trace', { s: 'side ERR ' + (err && err.stack || err) }); endMove(); applyLayout(); renderStatic(); }
  finally {
    body.classList.remove('side-anim');
    if (shade) { shade.remove(); shade = null; }   // im selben Bild wie der Seitenschatten zurückkommt
    sendBounds();
    if (hidden) send('unfreeze');
    send('corners');                              // Eckfarben neu messen (Hintergrund neben der Seite hat sich verschoben)
    const b = box, sh = shade;
    setTimeout(() => { if (b) b.remove(); if (sh) sh.remove(); }, 200);
    sideAnimating = false;
    setTimeout(() => { if (!sideAnimating && !sideShot && btnSide.matches(':hover') && freezeState === 'off') prefetchSideShot(); }, 450);
  }
}function finalContentRect(opening) {
  const body = document.body, had = body.classList.contains('side-collapsed');
  body.classList.toggle('side-collapsed', !opening);
  const r = contentEl.getBoundingClientRect();
  body.classList.toggle('side-collapsed', had);
  return r;
}
// ====================================================================== Hinweise

function toast(msg, err = false, ic = null) {
  const el = h('div', { class: 'toast' + (err ? ' err' : ''), role: err ? 'alert' : 'status' }, icon(ic || (err ? 'warn' : 'check')), msg);
  $('#toast').append(el);
  let timer = 0;
  const out = () => { document.removeEventListener('visibilitychange', arm); el.classList.add('out'); setTimeout(() => el.remove(), 220); };
  const arm = () => { clearTimeout(timer); if (!document.hidden && !el.matches(':hover')) timer = setTimeout(out, err ? 8000 : 2600); };
  el.addEventListener('mouseenter', () => clearTimeout(timer));
  el.addEventListener('mouseleave', arm);
  document.addEventListener('visibilitychange', arm);
  arm();
}

// ====================================================================== Neuer-Tab-Seite

function newtabData() {
  const cs = document.documentElement.style.cssText;
  // Auf der Startseite stehen eigene Verknüpfungen (getrennt von den Favoriten, wie in Chrome) – nie zuvor besuchte Seiten
  const tiles = (S.shortcuts || []).slice(0, 24).map(b => ({ title: b.title, url: b.url, fav: S.favicons[hostOf(b.url)] || null }));
  return {
    type: 'init', lang: currentLanguage(), vars: cs, mode: mode(), tone: '', glass: document.documentElement.dataset.glass || 'normal', engine: engineName(),
    name: S.user ? (S.user.guest ? '' : displayName(S.user)) : '',
    private: !!(S.win && S.win.private) || !!(S.user && S.user.guest),
    privateText: S.win && S.win.private ? 'Privates Fenster: Verlauf, Suchen, Cookies und Eingaben werden nach dem Schließen des Fensters gelöscht.' : null,
    siteIcons: lockPrefs().siteIcons !== false,
    showLogo: S.settings.showLogo !== false,
    minimal: isMinimal(),
    flat: isFlat(), th: curTint().h, ts: curTint().s,
    showSlogans: S.settings.showLogo !== false,   // ein Schalter „Logo ausblenden“ für Logo und Sprüche
    simple: false, reduceMotion: !!S.settings.reduceMotion,
    ntLayout: ['full', 'empty', 'shortcuts', 'search'].includes(S.settings.ntLayout) ? S.settings.ntLayout : 'full',
    remoteTabs: Object.values(DEV.remote || {}).filter(v => v && Array.isArray(v.tabs) && v.tabs.length).sort((a, b) => (b.at || 0) - (a.at || 0)),
    tiles
  };
}

function shortcutsChanged(opt = {}) {
  saveUser('shortcuts', 100, opt);
  pushNewtabs();
  loadMissingFavicons();
}
function favoritesChanged(opt = {}) {
  saveUser('bookmarks', 100, opt);
  renderBookmarkBar();
  renderToolbarState();
  pushNewtabs();
  loadMissingFavicons();
}

// Symbole der Favoriten sofort laden (nicht erst beim ersten Besuch): Lunera liest die Seite, nimmt das dort
// angegebene Symbol (link rel=icon / apple-touch-icon), sonst /favicon.ico, und speichert es als Bild
const favLoading = new Set();
async function loadMissingFavicons() {
  if (mock) return;
  // Favoriten, offene (auch noch nicht geladene) Tabs und die zuletzt besuchten Seiten
  const seen = new Set(), todo = [];
  const recent = S.history.slice(-60).reverse();
  for (const u of [...S.bookmarks.map(b => b.url), ...(S.shortcuts || []).map(b => b.url), ...S.tabs.map(t => t.url), ...recent.map(e => e.url)]) {
    const host = u && /^https?:/i.test(u) ? hostOf(u) : '';
    if (!host || seen.has(host) || S.favicons[host] || favLoading.has(host)) continue;
    seen.add(host); todo.push({ url: u, host });
  }
  if (!todo.length) return;
  let changed = false;
  const run = async () => {
    for (let x = todo.shift(); x; x = todo.shift()) {
      favLoading.add(x.host);
      try {
        const data = await call('favicon', { url: x.url });
        if (data) { S.favicons[x.host] = data; changed = true; later('fav-render', 150, () => { renderBookmarkBar(); renderTabs(); }); }   // gebündelt neu zeichnen
      } catch { /* dann eben die Weltkugel */ }
    }
  };
  await Promise.all([run(), run(), run(), run()]);   // vier gleichzeitig, im Hintergrund
  if (changed) { trimFavicons(); saveUser('favicons', 2000); pushNewtabs(); }
}
// Startseiten, die sich gemeldet haben (Tab-Nummern) – bekommen jede Änderung, auch wenn der Tab-Zustand hinterherhinkt
const ntSeen = new Set();
function pushNewtabs() {
  if (S.screen !== 'browser') return;
  const data = JSON.stringify(newtabData());
  const ids = new Set(ntSeen);
  for (const t of S.tabs) if (!t.lazy && isNewtab(t.url)) ids.add(t.id);
  for (const id of ids) send('page', { tab: id, data });
}
function onPageMessage(tabId, msg) {
  if (!msg || typeof msg !== 'object') return;
  if (tabId != null) ntSeen.add(tabId);
  // Startseite meldet sich, bevor die Daten des Kontos geladen sind (vorbereiteter Tab): noch nichts schicken –
  // sonst stünde sie ohne Favoriten und Design da. Sie bekommt die Daten, sobald der Tab übernommen wird.
  if (msg.type === 'ready') { if (S.screen === 'browser') send('page', { tab: tabId, data: JSON.stringify(newtabData()) }); }
  else if (msg.type === 'go' && msg.q) {
    const url = resolveInput(msg.q);
    if (!url) return;
    if (isSettingsUrl(url)) { openSettingsTab(); return; }
    recordSearch(msg.q);
    if (msg.newTab) { newTab(url, { active: false, after: tabId }); return; }
    const t = tabById(tabId);
    if (t) { t.url = url; t.loading = true; send('navigate', { tab: tabId, url }); renderToolbarState(); }
  } else if (msg.type === 'focus-omni') focusOmni();
  else if (msg.type === 'fav-add' || msg.type === 'fav-edit') {
    const raw = String(msg.url || '').trim();
    const url = looksLikeUrl(raw) ? resolveInput(raw) : null;
    if (!url) { toast('Bitte eine gültige Adresse eingeben.', true); return; }
    const title = String(msg.title || '').trim() || hostOf(url) || url;
    // Kacheln der Startseite sind eigene Verknüpfungen – unabhängig von den Favoriten
    if (msg.type === 'fav-add') {
      if (S.shortcuts.some(b => b.url === url)) { toast('Diese Seite ist schon auf der Startseite', true); return; }
      S.shortcuts.push({ title, url });
      toast('Verknüpfung hinzugefügt', false, 'check');
    } else {
      const b = S.shortcuts.find(x => x.url === msg.old);
      if (!b) return;
      if (url !== b.url && S.shortcuts.some(x => x.url === url)) { toast('Diese Seite ist schon auf der Startseite', true); return; }
      b.title = title; b.url = url;
      toast('Verknüpfung gespeichert', false, 'check');
    }
    shortcutsChanged();
  } else if (msg.type === 'fav-del') {
    const n = S.shortcuts.length;
    S.shortcuts = S.shortcuts.filter(b => b.url !== msg.url);
    if (S.shortcuts.length !== n) { shortcutsChanged({ allowShrink: true }); toast('Verknüpfung entfernt'); }
  } else if (msg.type === 'tile-dragend' && msg.url) {
    // Kachel der Startseite über der Tab-Leiste losgelassen → als neuen Tab öffnen
    if (Date.now() - lastLinkDrop < 800) return;
    const x = Number(msg.sx) - screenX, y = Number(msg.sy) - screenY;
    for (const sel of ['#sidebar', '#tabstrip']) {
      const z = $(sel);
      if (!z || !z.offsetParent) continue;
      const r = z.getBoundingClientRect();
      if (x < r.left - 6 || x > r.right + 6 || y < r.top - 6 || y > r.bottom + 6) continue;
      const hit = document.elementFromPoint(Math.max(r.left + 1, Math.min(r.right - 1, x)), Math.max(r.top + 1, Math.min(r.bottom - 1, y)));
      const tab = hit && hit.closest('.tab');
      const t = tab && elTab.get(tab);
      newTab(msg.url, t ? { active: true, after: t.id } : { active: true, end: true });
      return;
    }
  } else if (msg.type === 'fav-move') {
    const i = S.shortcuts.findIndex(b => b.url === msg.url);
    const j = Math.max(0, Math.min(S.shortcuts.length - 1, Number(msg.to)));
    if (i < 0 || i === j) return;
    const [b] = S.shortcuts.splice(i, 1);
    S.shortcuts.splice(j, 0, b);
    shortcutsChanged();
  }
}

// ====================================================================== Ereignisse vom Programm

function onEvent(ev, m) {
  switch (ev) {
    case 'open-tab':
      // Tab aus einem anderen Lunera-Fenster hierher gezogen
      if (S.screen === 'browser' && m.url) newTab(m.url, { active: true, end: true });
      return;
    case 'content-click':
      // In die Webseite geklickt, während ein Menü offen war
      if (overlay && overlay.owner === 'menu') closeOverlay(true);
      else if (holes.size) { for (const k of [...holes.keys()]) if (!k.startsWith('banner:')) setHole(k, null); }
      // Adressleiste verlassen: sie zeigt dann wieder die kurze Adresse (nicht die volle aus dem Bearbeiten)
      if (document.activeElement === omni) omni.blur(); else if (!omniWrap.classList.contains('focus')) renderToolbarState();
      return;
    case 'tab': {
      const t = tabById(m.id);
      if (!t) return;
      const wasLoading = t.loading;
      if (t.id === S.active && ((m.url && m.url !== t.url) || (m.loading && !wasLoading))) sideShot = null;   // neue Seite: altes Foto verwerfen
      if (m.url && !(t.lazy && m.url === 'about:blank')) t.url = m.url;
      if (!t.lazy) {
        t.title = m.title || (isNewtab(t.url) ? 'Neuer Tab' : prettyUrl(t.url)) || 'Neuer Tab';
        t.loading = !!m.loading && !isNewtab(t.url);
      }
      if (m.favicon !== undefined) t.favicon = m.favicon;
      // Ton: meldet der Host ihn eigens (tab-audio), gilt diese Meldung
      Object.assign(t, { back: m.back, fwd: m.fwd, audio: t.audioEv ? t.audio : m.audio, muted: m.muted, zoom: m.zoom, blocked: m.blocked, crashed: m.crashed, error: m.error });
      if (m.suspended) t.sleeping = true;
      if (t.favicon && !isNewtab(t.url) && !ephemeral()) {
        const k = hostOf(t.url);
        if (k && S.favicons[k] !== t.favicon) { S.favicons[k] = t.favicon; trimFavicons(); saveUser('favicons', 30000); }
      }
      renderTabs();
      if (t.id === S.active) renderToolbarState();
      if (wasLoading && !t.loading) saveSession();
      if (t.crashed && t.id === S.active) toast('Die Seite ist abgestürzt – Strg+R lädt sie neu.', true);
      break;
    }
    case 'nav': {
      const t = tabById(m.tab);
      if (!t) return;
      if (m.url && !isInternal(m.url) && m.ok && !ephemeral() && /^https?:/.test(m.url)) {
        const last = S.history[S.history.length - 1];
        if (!last || last.url !== m.url || Date.now() - last.t > 60000) S.history.push({ url: m.url, title: m.title || '', t: Date.now() });
        else last.title = m.title || last.title;
        if (S.history.length > 4000) S.history.splice(0, S.history.length - 4000);
        saveUser('history', 10000);
      }
      saveSession();
      if (t.id === S.active) renderToolbarState();
      if (ttsBar && ttsBar.tab === t.id) hideTtsBar();   // neue Seite: Vorlesen ist dort beendet
      if (t.id === S.active && m.ok) scheduleThumb(1200);
      break;
    }
    case 'tab-opened': {
      if (tabById(m.id)) return;
      const t = { id: m.id, url: m.url || '', title: hostOf(m.url) || 'Neuer Tab', favicon: null, loading: !isNewtab(m.url), back: false, fwd: false, zoom: 1, blocked: 0, pinned: false, last: Date.now() };
      const i = S.tabs.findIndex(x => x.id === m.opener);
      // neue Tabs aus einer Seite direkt hinter dem öffnenden Tab (und hinter weiteren aus derselben Seite)
      let at = i >= 0 ? i + 1 : S.tabs.length;
      while (at < S.tabs.length && S.tabs[at].openedBy === m.opener) at++;
      t.openedBy = m.opener;
      const opener = tabById(m.opener);
      if (opener && opener.group && !opener.pinned) t.group = opener.group;
      t.ws = opener && !opener.pinned ? (opener.ws || null) : wsCurrent();
      S.tabs.splice(at, 0, t);
      if (m.active) { setActive(m.id); send('focus-content'); }
      renderTabs(); saveSession();
      break;
    }
    case 'tab-close-request': closeTab(m.id); break;
    case 'new-workspace': if (S.screen === 'browser') newWorkspace(); break;
    case 'float-click': onFloatClick(m); break;     // schwebende Elemente (Host-Fenster mit Alpha)
    case 'float-moved': onFloatMoved(m); break;
    case 'float-hover': break;                       // das Hover-Bild tauscht der Host selbst
    case 'float-drag': floatDragK = m.on ? m.k : null; floatSoon(); break;   // Zielmarken zum Einrasten zeigen   // Eintrag im Seiten-Kontextmenü (Host)
    case 'tab-audio': {
      // Host meldet: Tab spielt Ton ab (oder nicht mehr) – Lautsprecher am Tab zeigen
      const t = tabById(m.tab != null ? m.tab : m.id);
      if (!t) return;
      const a = !!m.playing;
      t.audioEv = true;
      if (t.audio !== a || (m.muted !== undefined && t.muted !== !!m.muted)) {
        t.audio = a; if (m.muted !== undefined) t.muted = !!m.muted;
        renderTabs();
      }
      break;
    }
    case 'page': { let d = null; try { d = JSON.parse(m.data); } catch { /* egal */ } onPageMessage(m.tab, d); break; }
    case 'peek': showPeek(m.url); break;
    case 'shield-auto': onShieldAuto(m); break;
    case 'peek-closed': if (PEEK.el) { PEEK.el = null; closeOverlay(); } break;
    case 'key': doKey(m.k, m.fromContent); break;
    case 'lumen-msg': onLumenMsg(m.tab, m.m); break;
    case 'split-ended': if (S.split) { S.split = null; renderTabs(); } break;
    case 'split-active': if (S.split && tabById(m.id)) setActive(m.id); break;
    case 'split-ratio': S.settings.splitRatio = Math.round(m.ratio * 1000) / 1000; saveUser('settings', 300); break;
    case 'win':
      S.max = !!m.max;
      if (S.fs !== !!m.fs) { S.fs = !!m.fs; document.body.classList.toggle('fs', S.fs); requestAnimationFrame(sendBounds); raf2().then(() => send('fs-ui-ready')); }
      updateWinButtons();
      break;
    case 'find':
      if (S.find.countEl && m.tab === S.active) S.find.countEl.textContent = m.count > 0 ? `${m.index + 1} von ${m.count}` : (S.find.q ? 'Keine Treffer' : '');
      break;
    case 'dl': onDownload(m); break;
    case 'toast': toast(m.msg, true, 'puzzle'); break;
    case 'win-video': toast(translate('Dieses Video braucht ein Format, das die Lunera-Engine nicht hat – es läuft hier mit der Windows-Videoengine.'), false, 'check'); break;
    case 'external': {
      const scheme = String(m.url || '').split(':')[0];
      // Dialog in der Oberfläche statt window.confirm (das würde das Programm blockieren)
      if (/^(mailto|tel)$/i.test(scheme) && S.screen === 'browser') {
        const url = m.url;
        askDialog('Externe App öffnen', 'Diese Seite möchte eine externe App öffnen (' + scheme + '). Zulassen?', 'Zulassen', 'Abbrechen', 'external')
          .then(ok => { if (ok) send('open-external', { url }); });
      }
      break;
    }
    case 'https-fallback': if (m.tab === S.active) toast(m.host + ' ' + translate('unterstützt kein HTTPS – die Verbindung ist nicht verschlüsselt'), true, 'warn'); break;
    case 'open': newTab(m.url, { active: true }); break;
    case 'shared-changed': refreshShared(); break;
    case 'lock-changed': checkShared(); break;   // gemeinsame Anmeldung (active-session.dat) geändert
    case 'closing': {
      // Fenster schließt: Ausstehendes sofort speichern. Beim Beenden aller Fenster merken sich weitere Fenster ihre Tabs.
      try { flushAll(); } catch (e) { console.error(e); }
      try { if (m.all && S.win && !S.win.first) saveExtraWindow(); else saveSession(true).catch(() => {}); } catch (e) { console.error(e); }
      send('win', { a: 'close-now' });
      break;
    }
    case 'kv': {
      // ein anderes Fenster hat gespeichert: neu lesen – nie auf Standardwerte zurückfallen
      if (!S.user || S.user.guest || S.screen !== 'browser') break;
      const name = Object.keys(PERSIST).find(n => m.key === ukey(n));
      if (!name || name === 'session' || !S.loaded[name]) break;
      if (!MERGE_KINDS[name] && debounceMap.has('kv:' + m.key)) break;   // eigene Änderung steht noch aus: sie ist neuer
      if (MERGE_KINDS[name] && replacePending(name)) break;   // eigenes Leeren ist noch nicht gespeichert
      const uid = S.user.uid, gen = MERGE_KINDS[name] ? replaceGen[name] : 0;
      kv.strict(m.key, undefined).then(val => {
        if (val === undefined || !S.user || S.user.uid !== uid || !S.loaded[name]) return;
        if (!MERGE_KINDS[name] && debounceMap.has('kv:' + m.key)) return;
        if (MERGE_KINDS[name] && (replaceGen[name] !== gen || replacePending(name))) return;
        if (name === 'bookmarks') { if (Array.isArray(val)) { S.bookmarks = val; renderBookmarkBar(); renderToolbarState(); pushNewtabs(); } }
        else if (name === 'settings') { if (val && typeof val === 'object') { S.settings = { ...DEFAULTS, ...val }; applyTheme(); applyLayout(); renderStatic(); renderBookmarkBar(); } }
        // Stand der Platte übernehmen: in anderen Fenstern Gelöschtes verschwindet auch hier, eigene neue Einträge bleiben
        else if (name === 'history') S.history = rebaseList('history', S.history, val);
        else if (name === 'searches' || name === 'downloads') { S[name] = rebaseList(name, S[name], val); if (name === 'downloads') { renderDlButton(); if (dlList && dlList.isConnected) renderDlList(); } }
        // Symbole: nur Zwischenspeicher, kein Abgleich nötig
      }).catch(() => { /* Stand behalten */ });
      break;
    }
    case 'kv-error':
      if (!S.readOnly) toastOnce('Speichern fehlgeschlagen – Lunera versucht es weiter. Bitte Lunera nicht hart beenden.');
      break;
    case 'kv-refused': send('log', { msg: 'refused ' + m.key }); break;
    case 'became-first':
      // Hauptfenster wurde geschlossen: dieses Fenster übernimmt die Sitzung
      if (!S.win) break;
      S.win.first = true;
      if (S.screen === 'browser' && S.user && !ephemeral()) {
        S.restoredOnce = true; S.loaded.session = true; S.sessionReady = !!S.loaded.settings;
        saveSession(true).catch(() => {});
      }
      break;
  }
}

function trimFavicons() {
  // Symbole von Favoriten bleiben immer erhalten, nur sonstige werden begrenzt
  const keep = new Set([...S.bookmarks.map(b => hostOf(b.url)), ...S.tabs.map(t => hostOf(t.url))]);
  const keys = Object.keys(S.favicons).filter(k => !keep.has(k));
  if (keys.length > 150) for (const k of keys.slice(0, keys.length - 150)) delete S.favicons[k];
}

// Lunera Vault hat etwas geändert (Profilbild, Anzeigename, Design, Passwort, Einträge)
async function refreshShared() {
  if (!(await loadShared())) return;   // gerade nicht lesbar: bisherigen Stand behalten
  if (S.screen === 'login') { if (!loginBusy) renderLogin(); applyTheme(); return; }
  if (!S.user) return;
  applyTheme();
  renderSideFoot();
  if (!S.user.guest && S.user.scope === 'local') {
    const u = ((S.shared.localVault || {}).users || {})[S.user.username];
    if (!u || u.authHash !== S.vault.authHash) {
      // Konto gelöscht oder Passwort geändert: Ausfüllen sperren, gespeicherte Anmeldung vergessen
      S.vault.items = []; S.vault.key = null; S.vault.error = 'Das Passwort deines Lunera-Kontos wurde geändert. Bitte neu entsperren.';
      forgetRemember(akey(S.user)).catch(() => { /* Liste nicht lesbar: nichts überschreiben */ });   // nur dieses Konto
      renderToolbarState();
      return;
    }
  }
  loadItems();
}

// ====================================================================== Tastenkürzel

let hotkeyRec = null;   // gerade aufnehmendes Kürzel (Einstellungen) – dann keine Befehle ausführen
function doKey(k, fromContent) {
  if (hotkeyRec) { hotkeyRec(k); return; }
  // Beenden über Strg+Umschalt+Q geht immer (der Host fängt es immer ab), außer die Kombi ist anders belegt
  const id = (S.screen === 'browser' ? hotkeyMap() : new Map()).get(k) || (k === 'Ctrl+Shift+Q' ? 'quit' : null)
    || (S.screen !== 'browser' && hotkeysOf('closeWindow').includes(k) ? 'closeWindow' : null)
    || (S.screen !== 'browser' && hotkeysOf('quit').includes(k) ? 'quit' : null);
  if (!id) return;
  const c = CMD[id];
  if (S.screen !== 'browser' && !c.always) return;
  if (overlay && id !== 'quit') closeOverlay();
  c.run(activeTab());
}

document.addEventListener('keydown', e => {
  if (e.key === 'Escape') {
    if (overlay) { e.preventDefault(); if (!overlay.sticky) closeOverlay(); return; }
    if (S.fs) { send('win', { a: 'exit-fullscreen' }); return; }
    if (S.find.open) { closeFind(); return; }
  }
});
document.addEventListener('contextmenu', e => { if (!e.target.closest('input, textarea, [contenteditable=true]')) e.preventDefault(); });

// ====================================================================== Start

async function boot() {
  S.win = await call('ready');
  S.max = !!S.win.max;
  S.readOnly = !!S.win.readOnly;
  updateWinButtons();
  // unabhängige Abfragen gleichzeitig (schnellerer Start)
  const [, last, sharedSt, uiLang] = await Promise.all([loadShared(), kv.get('lastAccount', null), readSharedState().catch(() => null), kv.get('uiLang', 'auto')]);
  S.uiLang = uiLang || 'auto';
  setLanguage(resolveLanguage(S.uiLang));
  S.lastAccount = last;
  S.loginSel = S.lastAccount;
  applyTheme();
  if (S.readOnly) showBanner('readonly', 'Lunera läuft bereits in einer anderen Sitzung – Änderungen werden nicht gespeichert.');
  if (S.win.afterCrash) toast('Die Oberfläche wurde nach einem Fehler neu geladen.', true, 'warn');
  // weiteres Fenster: dieselbe Anmeldung wie im ersten Fenster
  const sess = S.win.session;
  const sharedRaw = sharedSt && sharedSt.state === 'ok' ? sharedSt.raw : null;
  sharedSeenId = sharedRaw ? await sharedId(sharedRaw) : null;   // Lesefehler: unbekannt (nie deshalb abmelden)
  watchShared();
  let msg;
  const entered = await loginFlow(async () => {
    if (sess && sess.guest) { await startGuest(); return true; }
    if (sess && sess.username) { try { await resumeSession(sess); return true; } catch (e) { if (S.screen === 'browser') return true; msg = (e && e.message) || undefined; } }
    if (!S.win.private && S.win.first) {
      // „Benutzer wechseln“: direkt mit dem gewählten (angemeldeten) Konto starten. Erst nach dem Versuch löschen.
      let switchTo = null;
      try { switchTo = await kv.strict('switchTo', null); } catch { switchTo = null; }
      if (switchTo) {
        let r;
        if (switchTo === '@shared') r = (await tryLockSession().catch(() => false)) ? 'ok' : 'none';   // Konto in anderer Lunera-App gewechselt
        else { try { r = await resumeSignedIn(switchTo); } catch (e) { S.lastLoginError = (e && e.message) || null; r = 'transient'; } }
        try { await kv.set('switchTo', null, { sync: true }); } catch { /* egal */ }
        if (r === 'ok' || S.screen === 'browser') return true;
        if (switchTo !== '@shared') {
          S.loginSel = switchTo; S.loginOther = false;
          msg = r === 'transient' ? (S.lastLoginError || TRANSIENT_MSG) : 'Bitte melde dich erneut an.';
          return false;
        }
      }
    }
    if (!S.win.forceLogin && !S.win.private) {
      // zuerst die gemeinsame Anmeldung aller Lunera-Apps, dann „Angemeldet bleiben“
      try { if (await tryLockSession(sharedRaw || undefined)) return true; } catch { /* neu anmelden */ }
      if (S.screen === 'browser') return true;
      let r = 'none';
      try { r = await tryRemembered(); } catch { r = 'none'; }
      if (r === 'ok' || S.screen === 'browser') return true;
      if (r === 'transient') msg = S.lastLoginError || TRANSIENT_MSG;
    }
    return false;
  });
  if (entered !== true && S.screen !== 'browser') showLogin(msg);
}

// ====================================================================== Vorschau ohne Programm (zum Gestalten im normalen Browser)

let mockTab = 0;
function mockCall(c, a) {
  // Aufnahmen für Videos: Antworten des Programms von außen vorgeben (nur in der Vorschau)
  if (window.__filmMock) { const r = window.__filmMock(c, a); if (r !== undefined) return r; }
  switch (c) {
    case 'ready': return { windowId: 1, first: true, url: null, private: false, session: null, version: APP_VERSION, engine: 'Vorschau', max: false };
    case 'shared': return JSON.stringify({ prefs: { theme: 'dark', scheme: 'nacht' }, displayNames: { 'local|alex': 'Alex' }, localVault: { users: { alex: {} } }, accounts: { local: ['alex'] } });
    case 'kv-get': return null;
    case 'tab-new': return ++mockTab;
    case 'freeze': return null;
    case 'ext-list': return [];
    default: return true;
  }
}
if (mock) window.__lumenPreview = { S, askDialog, promptDialog, startGuest, openSettings, openWelcome, openImport, openClearData, profileDialog, mainMenu: () => mainMenu(btnMenu), showLogin, onEvent, newtabData, newTab, setActive, applyTheme, renderTabs, closeOverlay };

boot().catch(e => { console.error(e); showLogin(e.message); });

