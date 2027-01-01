// Lunera – Speicher für Einstellungen und die entsperrte Sitzung.
// In der Browser-Erweiterung: chrome.storage (Sitzung nur im Arbeitsspeicher, endet mit dem Browser).
// In der Desktop-App: eigene Datei, die das Programmfenster sofort auf die Festplatte schreibt
// (%LOCALAPPDATA%\Lumen\lumen-data.json, mit Sicherungskopien). localStorage dient nur noch als Zweitkopie –
// der Browser-Speicher von WebView2 ging sonst gelegentlich beim Start verloren (Konto „nicht erkannt“).
// Ohne Programmfenster (z. B. Android) ist localStorage der eigentliche Speicher.
//
// Desktop-Protokoll (Nachttresor.cs):
//   store:load                         → store:data:<b64> | store:missing | store:error   (+ store:recovered bei Rückfall auf eine Sicherung)
//   store:set:<seq>:<key>:<b64 json>   → store:saved:<seq>:<b64 ganze Datei> | store:save-failed:<seq>
//   store:changed                      ← die Datei wurde von außen geändert (Lunera-Browser)
// Das Programmfenster führt Änderungen mit dem Stand auf der Festplatte zusammen (nie wird die ganze Datei überschrieben).

const ext = typeof chrome !== 'undefined' && chrome.storage && chrome.storage.local;
export const isExtension = !!ext;
const host = !ext && typeof window !== 'undefined' && window.chrome && window.chrome.webview;

const memory = {};
const PREFIX = 'nt.';

// Zustand der Datei (nur Desktop-App): 'pending' (noch nicht gelesen) | 'ok' | 'missing' (wirklich keine Datei) | 'failed'
export let fileState = host ? 'pending' : 'ok';
let fileData = null;   // Inhalt der Datei (Objekt) – null, solange nicht geladen oder nicht lesbar
let loading = null;

// Die Datei konnte nicht gelesen werden: dann darf nichts so tun, als gäbe es keine Daten (sonst „Tresor einrichten“)
export class DataUnavailableError extends Error {
  constructor(msg) {
    super(msg || 'Lunera-Daten konnten nicht gelesen werden');
    this.name = 'DataUnavailableError';
    this.dataUnavailable = true;
    this.status = 503;
  }
}
// Speichern hat nicht geklappt (Datei gesperrt, Festplatte voll …): der Aufrufer muss es melden
export class SaveFailedError extends Error {
  constructor(msg) {
    super(msg || 'Nicht gespeichert – bitte erneut versuchen.');
    this.name = 'SaveFailedError';
    this.saveFailed = true;
    this.status = 500;
  }
}
// Rein optische Einstellungen dürfen auch ohne lesbare Datei (aus der Zweitkopie) benutzt werden
const COSMETIC = new Set(['prefs']);

const toB64 = s => btoa(unescape(encodeURIComponent(s)));
const fromB64 = s => decodeURIComponent(escape(atob(s)));
const sleep = ms => new Promise(r => setTimeout(r, ms));

function lsGet(key) {
  try { const v = localStorage.getItem(PREFIX + key); return v === null ? undefined : JSON.parse(v); } catch { return undefined; }
}
function lsSet(key, value) {
  try { localStorage.setItem(PREFIX + key, JSON.stringify(value)); return true; } catch { /* z. B. Speicher voll */ }
  // Keine veraltete Zweitkopie stehen lassen
  try { localStorage.removeItem(PREFIX + key); } catch { /* egal */ }
  return false;
}
function lsAll() {
  const out = {};
  try {
    for (let i = 0; i < localStorage.length; i++) {
      const k = localStorage.key(i);
      if (k && k.startsWith(PREFIX)) { const v = lsGet(k.slice(PREFIX.length)); if (v !== undefined) out[k.slice(PREFIX.length)] = v; }
    }
  } catch { /* egal */ }
  return out;
}
function refreshLs() {
  if (!fileData) return;
  for (const [k, v] of Object.entries(fileData)) lsSet(k, v);   // Zweitkopie auffrischen
}

// Nur wenn es WIRKLICH keine Datei gibt (Neuinstallation): Daten aus der Zweitkopie übernehmen –
// Konten werden zusammengeführt, bewusst gelöschte nicht zurückgeholt
function merge(file, ls) {
  let changed = false;
  const lv = ls.localVault || {};
  const deleted = (file.localVault && file.localVault.deletedUsers) || lv.deletedUsers || [];
  for (const [k, v] of Object.entries(ls)) {
    if (!(k in file)) { file[k] = v; changed = true; continue; }
    if (k === 'localVault' && v && file[k]) {
      for (const part of ['users', 'invites']) {
        const a = file[k][part] = file[k][part] || {};
        for (const [name, val] of Object.entries(v[part] || {})) {
          if (part === 'users' && deleted.includes(name)) continue;
          if (!(name in a)) { a[name] = val; changed = true; }
        }
      }
    } else if (k === 'accounts' && v && file[k]) {
      for (const [scope, list] of Object.entries(v)) {
        const a = file[k][scope] = file[k][scope] || [];
        for (const name of list || []) if (!a.includes(name) && !(scope === 'local' && deleted.includes(name))) { a.push(name); changed = true; }
      }
    }
  }
  return changed;
}

// Einmal lesen: { state: 'ok', data } | { state: 'missing' } | { state: 'failed' }
function loadOnce() {
  return new Promise(resolve => {
    let timer = null;
    const done = v => { host.removeEventListener('message', onMsg); clearTimeout(timer); resolve(v); };
    const onMsg = e => {
      if (typeof e.data !== 'string' || !e.data.startsWith('store:')) return;
      if (e.data.startsWith('store:data:')) {
        const s = e.data.slice(11);
        let d = null;
        try { d = s ? JSON.parse(fromB64(s)) : null; } catch { d = null; }
        done(d && typeof d === 'object' && !Array.isArray(d) ? { state: 'ok', data: d } : { state: 'failed' });
      } else if (e.data === 'store:missing') done({ state: 'missing' });
      else if (e.data === 'store:error') done({ state: 'failed' });
    };
    host.addEventListener('message', onMsg);
    timer = setTimeout(() => done({ state: 'failed' }), 5000);
    try { host.postMessage('store:load'); } catch { done({ state: 'failed' }); }
  });
}

// Mit Wiederholungen (500/1000/2000 ms) – z. B. Virenscanner oder ein gerade schreibender Lunera-Browser
async function readFile() {
  const waits = [500, 1000, 2000];
  for (let i = 0; ; i++) {
    const r = await loadOnce();
    if (r.state !== 'failed' || i >= waits.length) return r;
    await sleep(waits[i]);
  }
}

// Wirklich keine Datei (und keine Sicherung): neu anfangen; eine ältere Zweitkopie wird übernommen und gespeichert
function applyMissing() {
  fileState = 'missing';
  fileData = {};
  if (merge(fileData, lsAll())) {
    const snapshot = { ...fileData };
    (async () => {
      for (const [k, v] of Object.entries(snapshot)) {
        try { await sendSet(k, v); } catch { /* nächstes Speichern versucht es erneut */ }
      }
    })();
  }
}

function load() {
  if (!host) return Promise.resolve(null);
  if (loading) return loading;
  loading = readFile().then(r => {
    if (r.state === 'ok') {
      fileData = r.data;
      fileState = 'ok';
      refreshLs();
    } else if (r.state === 'missing') {
      applyMissing();
    } else {
      // Nicht lesbar: nichts erfinden. Beim nächsten Zugriff erneut versuchen.
      if (fileState !== 'ok' && fileState !== 'missing') fileState = 'failed';
      loading = null;
    }
    return fileData;
  });
  return loading;
}

// Einzelne Änderung an das Programmfenster schicken und auf die Bestätigung warten (8 s)
let setSeq = 0;
function sendSetOnce(key, value) {
  return new Promise((resolve, reject) => {
    const seq = String(++setSeq);
    let timer = null;
    const finish = (ok, v) => { host.removeEventListener('message', onMsg); clearTimeout(timer); ok ? resolve(v) : reject(v); };
    const onMsg = e => {
      if (typeof e.data !== 'string') return;
      if (e.data.startsWith('store:saved:' + seq + ':')) {
        const s = e.data.slice(12 + seq.length + 1);
        let d = null;
        try { d = JSON.parse(fromB64(s)); } catch { d = null; }
        finish(true, d && typeof d === 'object' && !Array.isArray(d) ? d : null);
      } else if (e.data === 'store:save-failed:' + seq) finish(false, new SaveFailedError());
    };
    host.addEventListener('message', onMsg);
    timer = setTimeout(() => finish(false, new SaveFailedError('Nicht gespeichert (keine Antwort) – bitte erneut versuchen.')), 8000);
    try {
      host.postMessage('store:set:' + seq + ':' + key + ':' + toB64(JSON.stringify(value === undefined ? null : value)));
    } catch { finish(false, new SaveFailedError()); }
  });
}
async function sendSet(key, value) {
  let merged;
  try { merged = await sendSetOnce(key, value); }
  catch (e) {
    if (!(e && e.saveFailed) || /keine Antwort/.test(e.message)) throw e;
    await sleep(500);
    merged = await sendSetOnce(key, value);   // ein zweiter Versuch
  }
  if (merged) fileData = merged;
  else { fileData = fileData || {}; fileData[key] = value === undefined ? null : value; }
  fileState = 'ok';
  loading = Promise.resolve(fileData);
  return fileData;
}

// Datei wurde von außen geändert (Lunera-Browser: Profilbild, Anzeigename, neues Konto) bzw. aus einer Sicherung gerettet
if (host) host.addEventListener('message', e => {
  if (e.data === 'store:recovered') { dispatchEvent(new Event('lumen-store-recovered')); return; }
  if (e.data !== 'store:changed') return;
  reloadSettings().then(ok => { if (ok) dispatchEvent(new Event('lumen-store-changed')); });
});

// Datei erneut einlesen. Klappt es nicht, bleibt der bisherige Stand erhalten (nie durch leere Daten ersetzen).
// Ergebnis: true = neu eingelesen, false = bisheriger Stand bleibt
let reloading = null;
export function reloadSettings() {
  if (!host) return Promise.resolve(true);
  if (reloading) return reloading;
  reloading = (async () => {
    try {
      const r = await readFile();
      if (r.state === 'ok') {
        fileData = r.data;
        fileState = 'ok';
        loading = Promise.resolve(fileData);
        refreshLs();
        return true;
      }
      if (r.state === 'missing') {
        // Datei war lesbar und ist jetzt weg: den bekannten Stand behalten (nächstes Speichern legt sie wieder an)
        if (fileState === 'ok' && fileData) return false;
        if (fileState !== 'missing') { applyMissing(); loading = Promise.resolve(fileData); }
        return true;
      }
      if (fileState === 'pending') fileState = 'failed';
      return false;
    } finally { reloading = null; }
  })();
  return reloading;
}

// Ist die Datei benutzbar? (immer ja ohne Programmfenster)
export function storeReady() {
  return !host || fileState === 'ok' || fileState === 'missing';
}

export const settings = {
  async get(key, def) {
    if (ext) {
      const r = await chrome.storage.local.get(key);
      return r[key] === undefined ? def : r[key];
    }
    if (!host) { const v = lsGet(key); return v === undefined ? def : v; }
    await load();
    if (fileState === 'ok' || fileState === 'missing') {
      return fileData && key in fileData && fileData[key] !== undefined ? fileData[key] : def;
    }
    if (COSMETIC.has(key)) { const v = lsGet(key); return v === undefined ? def : v; }
    throw new DataUnavailableError();
  },
  // Gibt den gespeicherten (zusammengeführten) Stand der ganzen Datei zurück – wirft bei Fehlern
  async set(key, value) {
    if (ext) return chrome.storage.local.set({ [key]: value });
    if (!host) { lsSet(key, value); return null; }
    await load();
    if (fileState !== 'ok' && fileState !== 'missing') {
      if (COSMETIC.has(key)) { lsSet(key, value); return null; }
      throw new DataUnavailableError();
    }
    const merged = await sendSet(key, value);
    lsSet(key, merged && key in merged ? merged[key] : value);   // nur Zweitkopie
    return merged;
  }
};

export const session = {
  async get() {
    if (ext && chrome.storage.session) {
      const r = await chrome.storage.session.get('session');
      return r.session || null;
    }
    return memory.session || null;
  },
  async set(value) {
    if (ext && chrome.storage.session) return chrome.storage.session.set({ session: value });
    memory.session = value;
  },
  async clear() {
    if (ext && chrome.storage.session) return chrome.storage.session.remove('session');
    delete memory.session;
  }
};
