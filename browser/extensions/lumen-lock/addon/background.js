// Lunera Vault – Hintergrund der Erweiterung. Läuft in Firefox (Gecko) und Chromium; `api` ist der gemeinsame Zugang.
// Die entsperrte Sitzung liegt nur in api.storage.session (Arbeitsspeicher, endet mit dem Browser).
// Damit sie nicht von Inhaltsskripten gelesen werden kann, wird der Zugriff auf vertrauenswürdige Seiten beschränkt.
//
// Webseiten-Integration (content.js): Der Hintergrund hält die Anmeldung, entschlüsselt die Einträge und beantwortet
// Anfragen des Inhaltsskripts. Passwörter verlassen den Hintergrund nur bei einem ausdrücklichen „Ausfüllen“ –
// und nur für Einträge, die zur Seite passen, von der die Anfrage kommt (Absender wird von Chrome festgelegt).
// Angemeldet ist die Erweiterung immer mit dem Konto aus dem Lunera-Browser (Übergabe über Lunera Vault auf diesem PC).

import * as C from './app/js/crypto.js';
import { pageTexts, pickLang } from './page-texts.js';
import { parseTotp, totpCode } from './app/js/totp.js';
import { withHistory, liveGenerated } from './app/js/vaultdata.js';

const DESKTOP_URL = 'http://127.0.0.1:47811';
// Lokales Konto aus dem Lunera-Browser: Einträge kommen lesend über api.lumenAccount, Speichern über Lunera Vault
const BROWSER_LOCAL = 'lumen-local:';
const GROUPS_ID = 'lumen-groups';
const api = globalThis.browser || chrome;
const PENDING_MS = 3 * 60 * 1000;

function restrictSession() {
  try { if (api.storage.session.setAccessLevel) api.storage.session.setAccessLevel({ accessLevel: 'TRUSTED_CONTEXTS' }).catch(() => {}); } catch { /* ältere Browser */ }
}
api.runtime.onInstalled.addListener(restrictSession);
api.runtime.onStartup.addListener(restrictSession);
restrictSession();

// ---------------------------------------------------------------- Anmeldung

async function prefs() {
  try { const r = await api.storage.local.get('prefs'); return r.prefs || {}; } catch { return {}; }
}
// Ab Werk nie. 15 Minuten ohne autoLockSet ist der frühere Standard, keine eigene Wahl
function lockMinutes(p) {
  const m = Number(p.autoLock) || 0;
  return m === 15 && !p.autoLockSet ? 0 : m;
}
function lockMs(p) {
  const m = lockMinutes(p);
  return m > 0 ? m * 60000 : Infinity;
}
if (api.lumenAccount) {
  const tell = p => api.lumenAccount.setAutoLock(lockMinutes(p || {})).catch(() => {});
  prefs().then(tell);
  api.storage.onChanged.addListener((changes, area) => { if (area === 'local' && changes.prefs) tell(changes.prefs.newValue); });
}

// Dieselbe Übergabe wie im Add-in-Fenster (app.js → fetchLumenSession)
// Erst beim Lunera-Browser fragen (läuft immer, wenn das Add-in darin geöffnet ist), sonst bei Lunera Vault
const BROWSER_BRIDGE = 'http://127.0.0.1:47812';
async function fetchFromBrowser() {
  const host = api.lumenAccount;
  if (!host) return null;
  let r;
  try { r = await host.getSession(); } catch { return null; }
  if (r.state === 'ok') {
    return { state: 'ok', sess: { local: false, server: r.server, token: r.token, user: r.user, key: r.key, meta: r.meta, openedAt: r.openedAt, shared: true, lastActive: Date.now() } };
  }
  if (r.state === 'local' && r.key && r.user) {
    return { state: 'ok', sess: { local: true, server: BROWSER_LOCAL, token: r.token, user: r.user, key: r.key, meta: r.meta, openedAt: r.openedAt, shared: true, lastActive: Date.now() } };
  }
  if (r.state === 'none') return { state: 'none' };
  // Im Browser angemeldet, aber gesperrt (Schlüssel nur im Speicher): Lunera Vault kann ihn haben, wenn es entsperrt ist
  if (r.state === 'locked') {
    const l = await fetchHandoffAt(DESKTOP_URL, 4000, false);
    const same = l.state === 'ok' && l.sess.user && r.user && l.sess.user.username === r.user.username && (r.local || l.sess.server === r.server);
    return same && !r.local ? l : { state: 'locked' };
  }
  host.startLock().catch(() => {});
  return null;
}

async function fetchHandoff() {
  const direct = await fetchFromBrowser();
  if (direct) return direct;
  const b = api.lumenAccount ? { state: 'nolock' } : await fetchHandoffAt(BROWSER_BRIDGE, 4000, true);
  // Browser-Schnittstelle nur bei „200 + Anmeldung“ oder „200 + {}“ (niemand angemeldet) übernehmen.
  if (b.state === 'ok' || b.state === 'none') return b;
  // Alles andere – auch 503 – weiter bei Lunera Vault: lokale Konten bedient nur Lunera Vault (die Browser-Schnittstelle
  // antwortet dafür immer mit 503). Ist Lunera Vault nicht erreichbar, gilt ein 503 des Browsers als „vorübergehend“.
  const l = await fetchHandoffAt(DESKTOP_URL, 12000, false);
  if (l.state === 'nolock' && b.state === 'busy') return b;
  return l;
}
// Ergebnis: 'ok', 'none' (wirklich niemand angemeldet), 'busy' (gerade nicht lesbar – vorübergehend),
// 'nolock' (nicht erreichbar), 'error' (Lunera Vault meldet Fehler)
// Lunera Vault als Programm gibt es nur unter Windows. Woanders keinem fremden Dienst auf diesem Anschluss trauen.
const noDesktop = api.runtime.getPlatformInfo().then(i => i.os !== 'win', () => false);
async function fetchHandoffAt(base, ms, strict) {
  if (base === DESKTOP_URL && await noDesktop) return { state: 'nolock' };
  let r;
  try {
    const ctl = new AbortController();
    const t = setTimeout(() => ctl.abort(), ms);
    r = await fetch(base + '/api/lumen-session', {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}', cache: 'no-store', signal: ctl.signal
    });
    clearTimeout(t);
  } catch { return { state: 'nolock' }; }
  let d = null;
  try { d = await r.json(); } catch { /* leer */ }
  const usable = d && typeof d === 'object' && d.key && d.user && d.token && d.server;
  if ((strict ? r.status === 200 : r.ok) && usable) {
    const user = typeof d.user === 'string' ? { username: d.user } : d.user;
    return { state: 'ok', sess: { local: false, server: d.server, token: d.token, user, key: d.key, meta: d.meta, shared: !!d.shared, lastActive: Date.now() } };
  }
  // Nur eine ausdrückliche Antwort „niemand angemeldet“ (200 mit { none: true } bzw. leerem Objekt) meldet ab
  if (r.status === 200 && d && d.locked === true) return { state: 'locked' };
  const empty = r.status === 200 && d && typeof d === 'object' && !Array.isArray(d) && (d.none === true || !Object.keys(d).length);
  if (empty) return { state: 'none' };
  // 503 mit Inhalt: Anmeldung gerade nicht lesbar (oder Lunera Vault startet noch) → vorübergehend
  if (r.status === 503 || r.status === 504) return { state: 'busy' };
  // Browser-Schnittstelle: jede andere Antwort (403/404/5xx, unbrauchbarer Inhalt) → weiter bei Lunera Vault
  if (strict) return { state: 'nolock' };
  return { state: 'error' };
}

let checkedAt = 0;
let activityWritten = 0;
async function lockId(s) {
  const raw = new TextEncoder().encode((s.user && s.user.username) + '|' + s.token);
  return Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256', raw)), b => b.toString(16).padStart(2, '0')).join('');
}
async function noteActivity(s) {
  if (!s || !s.token || Date.now() - activityWritten < 30000) return;
  activityWritten = Date.now();
  try { await api.storage.local.set({ lockActivity: { id: await lockId(s), at: s.lastActive || Date.now() } }); } catch { /* egal */ }
}
async function browserUsed() {
  try { return (await api.lumenAccount.lastUsed()) || 0; } catch { return 0; }
}
// Letzte Aktivität für diese Anmeldung, auch über einen Browser-Neustart; neue Anmeldung (anderes Token) zählt als aktiv
async function idleSince(s, stored) {
  // Eingaben irgendwo im Browser zählen mit, nicht nur die in Lunera Vault
  const used = Math.max(await browserUsed(), s.openedAt || 0);
  if (stored && sameAccount(stored, s)) return Math.max(stored.lastActive || 0, used);
  try {
    const r = (await api.storage.local.get('lockActivity')).lockActivity;
    if (r && r.id === await lockId(s)) return Math.max(r.at || 0, used);
  } catch { /* egal */ }
  return Date.now();
}
// Sperrzeit abgelaufen: Schlüssel auch im Browser verwerfen, das Add-in fragt dann nach dem Master-Passwort
async function autoLock() {
  if (api.lumenAccount) { try { await api.lumenAccount.lock(); } catch { /* egal */ } }
  else await api.storage.session.set({ lumenLocked: true });
  await api.storage.local.remove('lockActivity');
  activityWritten = 0;
  await api.storage.session.remove('session');
  await dropPageData();
  cache = null;
}
const isPageKey = k => /^(offer|pending|first):|^draft$/.test(k);
async function dropPageData() {
  const stale = Object.keys(await api.storage.session.get(null)).filter(isPageKey);
  if (stale.length) await api.storage.session.remove(stale);
}
const sameAccount = (a, b) => a && b && a.user && b.user && a.user.username === b.user.username && a.server === b.server && a.key === b.key;

// Aktuelle Sitzung – oder null, wenn niemand angemeldet ist (dann bietet die Erweiterung auf Webseiten nichts an)
async function getSession(force = false) {
  const s = await api.storage.session.get(['session', 'lumenLocked']);
  if (s.lumenLocked) return null;   // im Add-in ausdrücklich gesperrt
  const p = await prefs();
  const stored = s.session && s.session.key && s.session.token ? s.session : null;
  let sess = stored && Date.now() - Math.max(stored.lastActive || 0, await browserUsed()) < lockMs(p) ? stored : null;
  // Höchstens alle 30 s nachsehen, ob im Lunera-Browser noch dasselbe Konto angemeldet ist
  if (!force && sess && Date.now() - checkedAt < 30000) return sess;
  const h = await fetchHandoff();
  checkedAt = Date.now();
  if (h.state === 'ok') {
    const limit = lockMs(p);
    if (limit !== Infinity && Date.now() - await idleSince(h.sess, stored) >= limit) { await autoLock(); return null; }
    // Gleiches Konto (und bei Server-Konten gleiches Token): bestehende Sitzung behalten
    const keep = stored && sameAccount(stored, h.sess) && (!h.sess.shared || stored.token === h.sess.token);
    const next = keep ? stored : h.sess;
    if (!keep) cache = null;
    if (stored && !sameAccount(stored, h.sess)) await dropPageData();
    await api.storage.session.set({ session: next });
    noteActivity(next);
    return next;
  }
  if (h.state === 'none' || h.state === 'locked') {
    // Im Browser (und in Lunera Vault) niemand mehr angemeldet: auch hier abmelden
    // auch eine wegen der Sperrzeit schon abgelaufene Sitzung (mit Schlüssel) und offene Speichern-Abfragen entfernen
    if (stored) await api.storage.session.remove('session');
    await dropPageData();
    cache = null;
    return null;
  }
  // Vorübergehend nicht lesbar (503) oder Fehler: nichts ändern, die bisherige Sitzung bleibt (nicht abmelden)
  if (h.state === 'busy' || h.state === 'error') {
    checkedAt = Date.now() - 25000;   // bald erneut nachsehen
    return sess;
  }
  // Lunera Vault nicht erreichbar: nur eine direkte Homeserver-Sitzung kann weiterlaufen – nicht abmelden
  return sess && sess.server !== DESKTOP_URL ? sess : null;
}

async function touch() {
  try {
    const s = await api.storage.session.get('session');
    if (s.session) { s.session.lastActive = Date.now(); await api.storage.session.set({ session: s.session }); noteActivity(s.session); }
  } catch { /* egal */ }
}

api.storage.onChanged.addListener((changes, area) => {
  if (area !== 'session') return;
  if (changes.lumenLocked) cache = null;
  // Frage verworfen (anderes Konto, gesperrt): das Fenster auf der Seite schließt mit
  for (const k of Object.keys(changes)) {
    if (k.startsWith('offer:') && !changes[k].newValue) api.tabs.sendMessage(Number(k.slice(6)), { lumen: 'drop' }, { frameId: 0 }).catch(() => {});
  }
  if (changes.session) {
    const n = changes.session.newValue;
    if (!n || !cache || cache.id !== n.server + '|' + n.token) cache = null;
  }
});

// ---------------------------------------------------------------- Tresor

async function apiReq(sess, method, path, body) {
  if (sess.server === BROWSER_LOCAL || (sess.local && !sess.server)) return localReq(sess, method, path, body);
  const res = await fetch(sess.server + path, {
    method,
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + sess.token },
    body: body ? JSON.stringify(body) : undefined,
    cache: 'no-store'
  });
  let data = null;
  try { data = await res.json(); } catch { /* leer */ }
  if (!res.ok) { const e = new Error((data && data.error) || 'Error ' + res.status); e.status = res.status; throw e; }
  return data;
}

// Der Browser schreibt den lokalen Tresor selbst. null heißt: Lunera Vault läuft als Programm und ist zuständig.
async function saveInBrowser(method, path, body, force = false) {
  const id = /^\/api\/items\/(?!batch$)/.test(path) ? decodeURIComponent(path.split('/').pop()) : '';
  const put = id ? (method === 'PUT' ? [{ id, data: body.data }] : []) : ((body && body.put) || []).map(p => ({ id: p.id, data: p.data }));
  const del = id ? (method === 'DELETE' ? [id] : []) : ((body && body.delete) || []).map(String);
  const r = await api.lumenAccount.saveLocalItems(put, del, force);
  if (!r) return null;
  if (r.error) { const e = new Error(r.error); e.status = 503; throw e; }
  return id ? { id, updatedAt: r.updatedAt[id] || null, ok: true } : { updatedAt: r.updatedAt };
}

async function localReq(sess, method, path, body) {
  if (method === 'GET' && path === '/api/items') {
    const items = await api.lumenAccount.localItems();
    if (!items) { const e = new Error('Session expired'); e.status = 401; throw e; }
    return { items };
  }
  const own = await saveInBrowser(method, path, body);
  if (own) return own;
  // Lunera Vault läuft: es schreibt, damit sein eigener Stand aktuell bleibt. Antwortet es nicht, schreibt doch der Browser.
  const h = await fetchHandoffAt(DESKTOP_URL, 4000, false);
  if (h.state === 'ok' && h.sess.user && h.sess.user.username === sess.user.username) {
    try { return await apiReq({ ...h.sess, server: DESKTOP_URL }, method, path, body); } catch { /* dann hier */ }
  }
  return saveInBrowser(method, path, body, true);
}

let cache = null;   // { id, at, sess, vaultKey, items: [{ id, data }] }

async function vault(fresh = false) {
  let sess = await getSession();
  if (!sess) return null;
  const id = sess.server + '|' + sess.token;
  if (!fresh && cache && cache.id === id && Date.now() - cache.at < 20000) return cache;
  let list;
  try {
    list = (await apiReq(sess, 'GET', '/api/items')).items;
  } catch (e) {
    if (e.status !== 401) throw e;
    // Token abgelaufen (z. B. Lunera Vault neu gestartet): Übergabe neu holen und einmal wiederholen
    await api.storage.session.remove('session');
    sess = await getSession(true);
    if (!sess) return null;
    list = (await apiReq(sess, 'GET', '/api/items')).items;
  }
  const vaultKey = await C.importVaultKey(sess.key);
  const items = [];
  for (const it of list || []) {
    if (it.id === GROUPS_ID) continue;
    try {
      const data = await C.decryptJson(vaultKey, it.data);
      if (data.kind === 'groups') continue;
      items.push({ id: it.id, data });
    } catch { /* nicht lesbar */ }
  }
  cache = { id: sess.server + '|' + sess.token, at: Date.now(), sess, vaultKey, items };
  return cache;
}

const bareHost = h => String(h || '').replace(/^www\./, '').toLowerCase();
function hostOf(url) {
  try {
    const u = new URL(/^[a-z]+:\/\//i.test(url) ? url : 'https://' + url);
    return bareHost(u.hostname);
  } catch { return ''; }
}
// Schema des gespeicherten Eintrags: 'https:', 'http:' oder '' (ohne Schema gespeichert)
function schemeOf(url) {
  const m = /^([a-z]+:)\/\//i.exec(String(url || ''));
  return m ? m[1].toLowerCase() : '';
}

// Registrierbare Domain über die Public Suffix List des Browsers. Ohne sie (Chromium) zählt nur der exakte Host,
// denn „die letzten zwei Namensteile“ würden a.co.uk und b.co.uk oder alle *.github.io zusammenwerfen.
const siteCache = new Map();
async function siteOf(host) {
  if (!host) return null;
  if (siteCache.has(host)) return siteCache.get(host);
  let s = null;
  if (api.lumenAccount && api.lumenAccount.baseDomain) {
    try { s = (await api.lumenAccount.baseDomain(host)) || null; } catch { s = null; }
  }
  if (siteCache.size > 2000) siteCache.clear();
  siteCache.set(host, s);
  return s;
}

// Passt ein Eintrag zur Seite? Gleicher Host oder gleiche registrierbare Domain.
// Ein über https gespeicherter Eintrag wird nie auf einer http-Seite angeboten oder ausgefüllt.
async function matchesPage(itemUrl, page) {
  const a = hostOf(itemUrl || ''), b = bareHost(page.host);
  if (!a || !b) return false;
  if (schemeOf(itemUrl) === 'https:' && page.protocol !== 'https:') return false;
  if (a === b) return true;
  const sa = await siteOf(a);
  return !!sa && sa === (await siteOf(b));
}
async function itemsFor(items, page) {
  const out = [];
  for (const i of items) if (await matchesPage(i.data.url, page)) out.push(i);
  return out;
}
async function sameSite(h1, h2) {
  const a = bareHost(h1), b = bareHost(h2);
  if (a === b) return true;
  const sa = await siteOf(a);
  return !!sa && sa === (await siteOf(b));
}

async function offerFor(o) {
  return { offer: { kind: o.kind, fresh: !!o.fresh, host: o.host.replace(/^www\./, ''), username: o.username, name: o.name || '' }, ...(await pageLook()) };
}

// Die Seite ist weitergesprungen, bevor jemand antworten konnte: dieselbe Frage noch einmal
async function openOffer(page) {
  const key = 'offer:' + page.tabId;
  const o = (await api.storage.session.get(key))[key];
  if (!o || Date.now() - o.at > PENDING_MS || !(await sameSite(o.host, page.host))) return { offer: null };
  return offerFor(o);
}

// Eingebettete Bereiche nur, wenn alles darüber zur selben Website gehört wie die Adressleiste
async function senderPage(sender) {
  if (!sender || sender.id !== api.runtime.id || !sender.tab || !sender.url) return null;
  try {
    const u = new URL(sender.url);
    if (u.protocol !== 'http:' && u.protocol !== 'https:') return null;
    let ok = 'origin';
    if (sender.frameId) {
      ok = api.lumenAccount && api.lumenAccount.frameAllowed && await api.lumenAccount.frameAllowed(sender.tab.id, sender.frameId);
      if (!ok) return null;
    }
    return { tabId: sender.tab.id, frameId: sender.frameId || 0, host: u.hostname.toLowerCase(), origin: u.origin, protocol: u.protocol, exact: ok === 'origin' };
  } catch { return null; }
}

// ---------------------------------------------------------------- Anfragen des Inhaltsskripts

// Hell oder dunkel und Sprache fuer Abfragen auf Webseiten: im Lunera-Browser wie die Oberflaeche, sonst die eigene Einstellung
async function pageLook() {
  const p = await prefs();
  let d = null;
  try { d = api.lumenAccount && api.lumenAccount.getDesign ? await api.lumenAccount.getDesign() : null; } catch { /* eigene Einstellung */ }
  const own = p.lang && p.lang !== 'auto' ? [p.lang] : [];
  const theme = d && typeof d.dark === 'boolean' ? (d.dark ? 'dark' : 'light') : p.theme === 'gray' ? 'light' : p.theme || 'dark';
  return { theme, texts: pageTexts(pickLang(...own, ...((d && d.langs) || navigator.languages || []))) };
}
const fail = async key => ({ error: (await pageLook()).texts[key] });

// Im Lunera-Browser angemeldet, aber gesperrt: Felder behalten ihr Schloss und führen zum Entsperren
async function isLocked() {
  const { lumenLocked } = await api.storage.session.get('lumenLocked');
  if (!api.lumenAccount) return !!lumenLocked;
  try {
    const r = await api.lumenAccount.getSession();
    return r.state === 'locked' || (!!lumenLocked && r.state !== 'none');
  } catch { return !!lumenLocked; }
}

const siteKey = async host => (await siteOf(bareHost(host))) || bareHost(host);
async function neverSaved(host) {
  const list = (await api.storage.local.get('neverSave')).neverSave || [];
  return list.includes(await siteKey(host));
}
// Neue Passwörter dürfen nicht verloren gehen: bleibt das Formular einfach gefüllt stehen, wird danach doch gefragt
const FRESH_WAIT_MS = 15000;
const claim = (page, at) => (api.lumenAccount?.claimSave ? api.lumenAccount.claimSave(page.tabId, at) : true);
const sameName = (a, b) => String(a || '').trim().toLowerCase() === String(b || '').trim().toLowerCase();
const whoOf = sess => sess.user.username + '@' + (sess.server || '');

async function copyCode(secret) {
  if (!api.lumenAccount?.copySecret) return false;
  try {
    const code = await totpCode(parseTotp(secret));
    if (!(await api.lumenAccount.copySecret(code))) return false;
    api.lumenAccount.clearClipboardLater(code, 30).catch(() => {});
    return true;
  } catch { return false; }
}

// Lässt sich nicht messen, ob die Auswahl verdeckt ist, fragt der Browser selbst nach
async function allowed(msg, page, item) {
  if (!page.exact) return false;
  if (!msg.ask) return true;
  if (!api.lumenAccount?.confirmFill) return false;
  const { texts } = await pageLook();
  const who = item.data.username || item.data.name || texts.entry;
  return api.lumenAccount.confirmFill(page.tabId, texts.askFill.replace('{0}', () => who).replace('{1}', () => page.host));
}

const handlers = {
  // Angemeldet? Wie viele passende Einträge? (ohne Passwörter)
  async state(msg, page) {
    const v = await vault().catch(() => null);
    if (!v) return { signedIn: false, locked: await isLocked(), ...(await pageLook()) };
    const mine = await itemsFor(v.items, page);
    return { signedIn: true, count: mine.length, codes: mine.filter(i => i.data.totp).length, ...(await pageLook()) };
  },

  // Passende Einträge für die Auswahlliste: nur Name und Benutzername
  async list(msg, page) {
    const v = await vault().catch(() => null);
    if (!v) return { signedIn: false, locked: await isLocked(), entries: [], texts: (await pageLook()).texts };
    const entries = (await itemsFor(v.items, page))
      .filter(i => !msg.codes || i.data.totp)
      .map(i => ({ id: i.id, name: i.data.name || hostOf(i.data.url), username: i.data.username || '' }))
      .sort((a, b) => a.name.localeCompare(b.name, 'de', { sensitivity: 'base' }));
    return { signedIn: true, entries, texts: (await pageLook()).texts };
  },

  // Ausdrückliches Ausfüllen: erst jetzt geht das Passwort an die Seite – nur, wenn der Eintrag zu ihr passt
  async fill(msg, page) {
    const v = await vault().catch(() => null);
    if (!v) return fail('notSignedIn');
    const it = v.items.find(i => i.id === msg.id);
    if (!it || !(await matchesPage(it.data.url, page))) return fail('mismatch');
    if (!(await allowed(msg, page, it))) return { refused: true };
    touch();
    return { username: it.data.username || '', password: it.data.password || '', codeCopied: !!it.data.totp && await copyCode(it.data.totp) };
  },

  async code(msg, page) {
    const v = await vault().catch(() => null);
    if (!v) return fail('notSignedIn');
    const it = v.items.find(i => i.id === msg.id);
    if (!it || !it.data.totp || !(await matchesPage(it.data.url, page))) return fail('mismatch');
    if (!(await allowed(msg, page, it))) return { refused: true };
    touch();
    try { return { code: await totpCode(parseTotp(it.data.totp)) }; } catch { return fail('fillFailed'); }
  },

  // Starkes Passwort (derselbe Generator wie in der App)
  async generate() {
    const s = await getSession();
    if (!s) return { ...(await fail('notSignedIn')), locked: await isLocked(), texts: (await pageLook()).texts };
    return { password: C.generatePassword({ length: 20, lower: true, upper: true, digits: true, symbols: true }) };
  },

  // Vorschlag eingesetzt: einen Tag lang verschlüsselt merken, falls das Speichern danach ausbleibt
  async used(msg, page) {
    const v = await vault().catch(() => null);
    const password = String(msg.password || '');
    if (!v || !password || password.length > 512) return { ok: false };
    const list = liveGenerated((await api.storage.local.get('generated')).generated);
    list.unshift({ at: Date.now(), who: whoOf(v.sess), data: await C.encryptJson(v.vaultKey, { password, host: page.host.replace(/^www\./, '') }) });
    await api.storage.local.set({ generated: list.slice(0, 50) });
    return { ok: true };
  },

  // Tresor entsperren: Fenster von Lunera Vault öffnen. Danach bekommt dieser Tab Bescheid.
  async unlock(msg, page) {
    const { unlockTabs = [] } = await api.storage.session.get('unlockTabs');
    await api.storage.session.set({ unlockTabs: [...new Set([...unlockTabs, page.tabId])], unlockFor: { tab: page.tabId, at: Date.now() } });
    await api.lumenAccount?.openPopup?.();
    return { ok: true };
  },

  // Erster Schritt einer zweistufigen Anmeldung: Name ohne Passwort, nur im Arbeitsspeicher
  async first(msg, page) {
    const username = String(msg.username || '').trim().slice(0, 256);
    if (!username || !(await getSession())) return { ok: false };
    await api.storage.session.set({ ['first:' + page.tabId]: { host: page.host, username, at: Date.now() } });
    return { ok: true };
  },

  // Formular mit Passwort abgeschickt: merken (nur im Arbeitsspeicher), nach dem Seitenwechsel fragen
  async submitted(msg, page) {
    const password = String(msg.password || '');
    if (!password || password.length > 512) return { ok: false };
    if (!(await getSession())) return { ok: false };
    if (await neverSaved(page.host)) { await claim(page, Date.now()); return { ok: false }; }
    let username = String(msg.username || '').slice(0, 256);
    if (!username) {
      const key = 'first:' + page.tabId;
      const f = (await api.storage.session.get(key))[key];
      if (f && Date.now() - f.at < 10 * 60 * 1000 && await sameSite(f.host, page.host)) username = f.username;
    }
    await api.storage.session.set({ ['pending:' + page.tabId]: {
      host: page.host, origin: page.origin, frameId: page.frameId, doc: String(msg.doc || ''), fresh: !!msg.fresh, username, password, at: Date.now()
    } });
    // Die Frage stellt immer die Seite selbst, auch wenn die Anmeldung in einem eingebetteten Bereich steckt
    setTimeout(() => { api.tabs.sendMessage(page.tabId, { lumen: 'check' }, { frameId: 0 }).catch(() => {}); }, 2000);
    return { ok: true };
  },

  // Gibt es etwas zu speichern? Antwort ohne Passwort.
  async pending(msg, page) {
    if (page.frameId) return { offer: null };
    const key = 'pending:' + page.tabId;
    const r = await api.storage.session.get(key);
    const p = r[key];
    if (!p) return openOffer(page);
    if (Date.now() - p.at > PENDING_MS || !(await sameSite(p.host, page.host))) {
      if (Date.now() - p.at > PENDING_MS) await api.storage.session.remove(key);
      return { offer: null };
    }
    // Steht das Anmeldefeld noch da, hat die Anmeldung (noch) nicht geklappt
    const form = await api.tabs.sendMessage(page.tabId, { lumen: 'form' }, { frameId: p.frameId || 0 }).catch(() => null);
    if (form && (p.fresh ? form.fresh && Date.now() - p.at < FRESH_WAIT_MS : form.login)) {
      await claim(page, p.at);
      if (form.doc === p.doc) return { offer: null, wait: true };
      await api.storage.session.remove(key);
      return { offer: null };
    }
    await api.storage.session.remove([key, 'first:' + page.tabId]);
    const v = await vault(true).catch(() => null);
    if (!v) return { offer: null };
    const pPage = { host: p.host, protocol: p.origin.startsWith('https:') ? 'https:' : 'http:' };
    if (!(await claim(page, p.at))) return { offer: null };
    const mine = await itemsFor(v.items, pPage);
    if (!p.username && mine.some(i => i.data.password === p.password)) return { offer: null };
    const same = mine.find(i => sameName(i.data.username, p.username));
    if (same && same.data.password === p.password) return { offer: null };   // identischer Eintrag vorhanden
    const offer = { kind: same ? 'update' : 'save', fresh: p.fresh, id: same ? same.id : null, name: same ? (same.data.name || '') : '', host: p.host, origin: p.origin, username: p.username, password: p.password, at: Date.now() };
    await api.storage.session.set({ ['offer:' + page.tabId]: offer });
    return offerFor(offer);
  },

  async save(msg, page) {
    if (page.frameId) return fail('late');
    const key = 'offer:' + page.tabId;
    const r = await api.storage.session.get(key);
    const o = r[key];
    if (!o || Date.now() - o.at > PENDING_MS) { await api.storage.session.remove(key); return fail('late'); }
    const v = await vault(true).catch(() => null);
    if (!v) return fail(await isLocked() ? 'locked' : 'notSignedIn');
    const username = msg.username === undefined ? o.username : String(msg.username).trim().slice(0, 256);
    let cur = o.id ? v.items.find(i => i.id === o.id) : null;
    if (!sameName(username, o.username)) {
      const pPage = { host: o.host, protocol: o.origin.startsWith('https:') ? 'https:' : 'http:' };
      cur = (await itemsFor(v.items, pPage)).find(i => sameName(i.data.username, username)) || null;
    }
    const id = cur ? cur.id : C.randomId();
    const data = cur ? withHistory(cur.data, { ...cur.data, password: o.password })
      : { name: o.host.replace(/^www\./, ''), url: o.origin, username, password: o.password, totp: '', notes: '', favorite: false, group: '' };
    try {
      await apiReq(v.sess, 'PUT', '/api/items/' + encodeURIComponent(id), { data: await C.encryptJson(v.vaultKey, data) });
    } catch (e) {
      console.error('Lunera Vault: speichern', e);
      return { ...(await fail('saveFailed')), again: true };
    }
    await api.storage.session.remove(key);
    api.storage.session.set({ itemsChanged: { by: 'background', at: Date.now() } }).catch(() => {});
    cache = null;
    touch();
    return { ok: true, updated: !!cur };
  },

  async never(msg, page) {
    const key = 'offer:' + page.tabId;
    const o = (await api.storage.session.get(key))[key];
    const site = await siteKey(o ? o.host : page.host);
    const list = (await api.storage.local.get('neverSave')).neverSave || [];
    if (!list.includes(site)) await api.storage.local.set({ neverSave: [...list, site].sort() });
    await api.storage.session.remove([key, 'pending:' + page.tabId]);
    return { ok: true };
  },

  async dismiss(msg, page) {
    await api.storage.session.remove(['offer:' + page.tabId, 'pending:' + page.tabId]);
    return { ok: true };
  }
};

api.runtime.onMessage.addListener((msg, sender, sendResponse) => {
  if (!msg || typeof msg.lumen !== 'string' || !Object.hasOwn(handlers, msg.lumen)) return false;
  senderPage(sender).then(page => (page ? handlers[msg.lumen](msg, page) : { error: 'not allowed' }))
    .then(sendResponse, e => { console.error('Lunera Vault', e); sendResponse({}); });
  return true;
});

api.tabs.onRemoved.addListener(tabId => {
  api.storage.session.remove(['offer:' + tabId, 'pending:' + tabId, 'first:' + tabId]).catch(() => {});
});

if (api.lumenAccount) {
  api.lumenAccount.onChanged.addListener(() => {
    checkedAt = 0;
    cache = null;
    afterChange().catch(() => {});
  });
}

// Entsperrt: Tabs, die danach gefragt haben, machen im selben Feld weiter
async function afterChange() {
  const r = await api.lumenAccount.getSession();
  if (r.key) await api.storage.session.remove('lumenLocked');
  if (!(await getSession(true))) return;
  const { unlockTabs = [] } = await api.storage.session.get('unlockTabs');
  if (!unlockTabs.length) return;
  await api.storage.session.remove('unlockTabs');
  // Im eigenen Tab entsperrt: zurück zur Seite, von der es ausging
  const [now] = await api.tabs.query({ active: true, lastFocusedWindow: true });
  if (now && (now.url || '').startsWith(api.runtime.getURL(''))) await api.tabs.update(unlockTabs.at(-1), { active: true }).catch(() => {});
  for (const id of unlockTabs) api.tabs.sendMessage(id, { lumen: 'unlocked' }).catch(() => {});
}
