// Lunera – App (gemeinsam für Desktop-App und Browser-Erweiterung).

import * as C from './crypto.js';
import { parseTotp, totpCode, totpRemaining } from './totp.js';
import { Api, ApiError, normalizeServerUrl } from './api.js';
import { LocalBackend, vaultQueue } from './local.js';
import { applyDesign, TINTS, tintOf, hexTint, tintPreview } from './design.js';
import { resolveLanguage, setLanguage, currentLanguage, translate, locale } from './i18n.js';
import { settings, session, isExtension, reloadSettings, storeReady, DataUnavailableError } from './store.js';
import * as CSV from './csvimport.js';
import * as Backup from './backup.js';
import { markPlace, keepPlaces, restorePlaces } from './place.js';
import { withHistory, addToTrash, liveTrash, liveGenerated } from './vaultdata.js';
import { APP_NAME, APP_TAGLINE, APP_SLOGANS, APP_VERSION } from './config.js';
import { transferBox, transferTitle } from './transfer.js';

const VERSION = APP_VERSION;
const params = new URLSearchParams(location.search);
const POPUP = params.get('mode') === 'popup';
let startView = params.get('view') === 'settings' ? 'settings' : 'vault';
if (POPUP) document.body.classList.add('popup');
document.title = APP_NAME;
// Standard ist die breite Ansicht (Seitenleiste, Tresor, Details). Kompakt: Fenster in der Symbolleiste und schmale Fenster.
// Auf Touch-Geräten (Handy, Tablet) automatisch kompakt, sobald das Gerät hochkant gehalten wird.
const TOUCH = matchMedia('(pointer: coarse)').matches;
const portrait = () => TOUCH && innerHeight > innerWidth;
let COMPACT = POPUP || innerWidth < 640 || portrait();
document.body.classList.toggle('compact', COMPACT);
function updateCompact(rerender = true) {
  const c = POPUP || innerWidth < 640 || portrait();
  if (c === COMPACT) return;
  if (rerender) keepPlaces();   // vor dem Umschalten, danach ist die Liste vielleicht schon ausgeblendet
  COMPACT = c;
  document.body.classList.toggle('compact', c);
  if (rerender) render();
}
addEventListener('resize', () => updateCompact());

// Rechtsklick in der App zeigt kein Browser-Menü (nur in Eingabefeldern bleibt Kopieren/Einfügen möglich)
addEventListener('contextmenu', e => {
  if (!e.target.closest || !e.target.closest('input, textarea')) e.preventDefault();
});

// ---------- Verbindung zum eigenen Programmfenster (nur Desktop-App)
// Nicht in der Erweiterung: läuft das Add-in im Lunera-Browser (WebView2), gibt es dort ebenfalls chrome.webview –
// das ist aber der Browser, nicht Lunera Vault (Aufrufe würden nie beantwortet).
const host = !isExtension && window.chrome && window.chrome.webview;
const hostCalls = new Map();
let hostSeq = 0;
if (host) {
  host.addEventListener('message', e => {
    if (typeof e.data !== 'string' || !e.data.startsWith('rpc:')) return;
    const [, id, status, payload] = e.data.split(':');
    const call = hostCalls.get(id);
    if (!call) return;
    hostCalls.delete(id);
    // "none" = wirklich nichts da (z. B. keine gemeinsame Anmeldung) – das ist kein Fehler
    if (status === 'ok') call.resolve(payload || '');
    else if (status === 'none') call.resolve({ none: true });
    else call.reject(new Error('Programmfenster: ' + status));
  });
}
// Ruft eine Funktion im Programmfenster auf (z. B. Windows-Verschlüsselung). Antwort kommt als Base64-Text,
// bei „gibt es nicht“ als { none: true }. Abgelehnt wird nur bei einem Fehler oder einer Zeitüberschreitung.
function hostCall(type, data = '') {
  if (!host) return Promise.reject(new Error('nur in der Desktop-App'));
  const id = String(++hostSeq);
  return new Promise((resolve, reject) => {
    hostCalls.set(id, { resolve, reject });
    host.postMessage('rpc:' + id + ':' + type + ':' + data);
    setTimeout(() => { if (hostCalls.delete(id)) reject(new Error('Zeitüberschreitung')); }, 8000);
  });
}
const b64utf8 = s => btoa(unescape(encodeURIComponent(s)));
const utf8b64 = s => decodeURIComponent(escape(atob(s)));

const api = new Api();
// Schnittstelle zum Browser, nur wenn Lunera Vault darin läuft
const inBrowser = isExtension ? (globalThis.browser || {}).lumenAccount || null : null;
const $app = document.getElementById('app');
const $overlay = document.getElementById('overlay');

const S = {
  screen: 'boot',
  server: null,
  serverDown: false,
  demo: false,
  lastUser: '',
  user: null,
  vaultKey: null,
  meta: null,            // { salt, iterations, protectedKey } für die Offline-Kopie
  items: [],
  groups: [],
  trash: [],
  collapsed: {},
  offline: false,
  view: 'vault',
  query: '',
  selectedId: null,
  editing: null,
  failed: [],            // nicht gespeicherte Einträge, die schon verlassen waren
  pending2fa: null,
  tab: null,
  prefs: {
    // Design wie im Lunera Browser: einfarbig im gewählten Farbton
    theme: 'dark', style: 'flat', tint: 'nacht', tintColor: '',
    autoLock: 0, offlineCache: false, fontSize: 'normal', lang: 'auto',
    tone: 25, siteIcons: true
  },
  parked: {},            // „Benutzer wechseln“: weiterhin angemeldete Konten (im Arbeitsspeicher)
  lastActive: Date.now(),
  gen: { length: 20, lower: true, upper: true, digits: true, symbols: true }
};

// ================================================================= DOM-Helfer

function h(tag, attrs, ...children) {
  const el = document.createElement(tag);
  if (attrs) {
    for (const [k, v] of Object.entries(attrs)) {
      if (v === null || v === undefined || v === false) continue;
      if (k === 'class') el.className = v;
      else if (k.startsWith('on') && typeof v === 'function') el.addEventListener(k.slice(2).toLowerCase(), v);
      else if (k === 'style') el.style.cssText = v;
      else if (k === 'value') el.value = v;
      else if (k === 'checked') el.checked = !!v;
      else el.setAttribute(k, v === true ? '' : v);
    }
  }
  append(el, children);
  return el;
}

function append(el, children) {
  for (const c of children.flat(Infinity)) {
    if (c === null || c === undefined || c === false) continue;
    el.appendChild(c instanceof Node ? c : document.createTextNode(String(c)));
  }
}

const ICONS = {
  folder: '<path d="M3 7.5A2.5 2.5 0 0 1 5.5 5h3.6l2 2.2h7.4A2.5 2.5 0 0 1 21 9.7v7.8a2.5 2.5 0 0 1-2.5 2.5h-13A2.5 2.5 0 0 1 3 17.5z"/>',
  folderPlus: '<path d="M3 7.5A2.5 2.5 0 0 1 5.5 5h3.6l2 2.2h7.4A2.5 2.5 0 0 1 21 9.7v7.8a2.5 2.5 0 0 1-2.5 2.5h-13A2.5 2.5 0 0 1 3 17.5z"/><path d="M12 11v5M9.5 13.5h5"/>',
  chevron: '<path d="m9 6 6 6-6 6"/>',
  search: '<circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/>',
  plus: '<path d="M12 5v14M5 12h14"/>',
  copy: '<rect x="9" y="9" width="11" height="11" rx="2.5"/><path d="M5 15V6a2 2 0 0 1 2-2h9"/>',
  eye: '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/>',
  eyeOff: '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/><path d="M3 3l18 18"/>',
  star: '<path d="M12 3.5l2.6 5.4 5.9.8-4.3 4.1 1 5.8L12 16.8l-5.2 2.8 1-5.8-4.3-4.1 5.9-.8z"/>',
  trash: '<path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3"/>',
  edit: '<path d="M4 20h4L19 9l-4-4L4 16z"/><path d="m13.5 6.5 4 4"/>',
  key: '<circle cx="8" cy="15" r="4"/><path d="M11 12l9-9M17 6l3 3M14.5 8.5l2 2"/>',
  vault: '<rect x="4" y="10.5" width="16" height="10.5" rx="2.5"/><path d="M8 10.5V7a4 4 0 0 1 8 0v3.5"/><path d="M12 15v2"/>',
  shield: '<path d="M12 3l8 3v6c0 5-3.5 8-8 9-4.5-1-8-4-8-9V6z"/><path d="m9 12 2 2 4-4"/>',
  users: '<circle cx="9" cy="8" r="4"/><path d="M2 21c0-4 3-6 7-6s7 2 7 6"/><path d="M16 4a4 4 0 0 1 0 8M22 21c0-3-1.5-5-4-5.7"/>',
  settings: '<path d="M4 6h9M17 6h3M4 12h3M11 12h9M4 18h11M19 18h1"/><circle cx="15" cy="6" r="2"/><circle cx="9" cy="12" r="2"/><circle cx="17" cy="18" r="2"/>',
  dice: '<rect x="4" y="4" width="16" height="16" rx="4"/><circle cx="9" cy="9" r="1.2"/><circle cx="15" cy="15" r="1.2"/><circle cx="15" cy="9" r="1.2"/><circle cx="9" cy="15" r="1.2"/>',
  clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
  lock: '<rect x="5" y="11" width="14" height="10" rx="2.5"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/>',
  logout: '<path d="M15 4h4v16h-4M10 8l-4 4 4 4M6 12h10"/>',
  moon: '<path d="M20 14.5A8 8 0 0 1 9.5 4 8 8 0 1 0 20 14.5z"/>',
  sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/>',
  monitor: '<rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4"/>',
  external: '<path d="M14 4h6v6M20 4l-9 9M18 14v5a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V7a1 1 0 0 1 1-1h5"/>',
  back: '<path d="M15 5l-7 7 7 7"/>',
  globe: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/>',
  wand: '<path d="M4 20 15 9l2 2L6 22zM15 3v3M20 8h-3M18.5 4.5l-2 2M10 4l.6 1.6M21 13l-1.6-.6"/>',
  refresh: '<path d="M20 11a8 8 0 0 0-14-5L4 8M4 4v4h4M4 13a8 8 0 0 0 14 5l2-2M20 20v-4h-4"/>',
  check: '<path d="m5 12 5 5 9-10"/>',
  x: '<path d="M6 6l12 12M18 6 6 18"/>',
  download: '<path d="M12 4v11M7 10l5 5 5-5M5 20h14"/>',
  upload: '<path d="M12 16V5M7 10l5-5 5 5M5 20h14"/>',
  offline: '<path d="M3 3l18 18M8.5 8.6A6 6 0 0 0 6 13a4 4 0 0 0 0 8h11M20 17.5A4.5 4.5 0 0 0 16 11a6 6 0 0 0-5.3-4.5"/>',
  server: '<rect x="3" y="4" width="18" height="7" rx="2"/><rect x="3" y="13" width="18" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01"/>',
  info: '<circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7.5h.01"/>',
  mail: '<rect x="3" y="5" width="18" height="14" rx="2.5"/><path d="m4 7 8 6 8-6"/>',
  gear: '<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>',
  help: '<circle cx="12" cy="12" r="9"/><path d="M9.5 9.5a2.5 2.5 0 1 1 3.5 2.3c-.7.3-1 .9-1 1.7v.5"/><path d="M12 17h.01"/>',
  palette: '<path d="M12 3a9 9 0 1 0 0 18c1.1 0 1.6-.8 1.6-1.6 0-.9-.7-1.3-.7-2.2 0-.9.7-1.6 1.6-1.6H17a4 4 0 0 0 4-4C21 7 17 3 12 3z"/><circle cx="7.5" cy="11" r="1.2"/><circle cx="10" cy="7" r="1.2"/><circle cx="15" cy="7.5" r="1.2"/>',
  sparkle: '<path d="M12 3l1.8 5.2L19 10l-5.2 1.8L12 17l-1.8-5.2L5 10l5.2-1.8z"/>'
};

function icon(name, cls = '') {
  const s = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
  s.setAttribute('viewBox', '0 0 24 24');
  s.setAttribute('class', 'i ' + cls);
  s.innerHTML = ICONS[name] || '';
  return s;
}

function avatar(name, cls = '') {
  return h('div', { class: 'avatar letter ' + cls }, (String(name || '?').trim()[0] || '?').toUpperCase());
}

// ---------- Profilbilder (pro Konto auf diesem Gerät gespeichert)

function avatarKey(name) { return (S.local ? 'local' : (S.server || '')) + '|' + name; }

function displayName(name) { return (S.displayNames && S.displayNames[avatarKey(name)]) || name; }
// Im Add-in: Konto auf diesem PC (über Lunera Vault) → „Lokal“, Homeserver-Konto → „Benutzer“ (nie „Administrator“)
function roleLabel() {
  if (isExtension) return S.local || S.server === DESKTOP_URL ? 'Lokal' : 'Benutzer';
  return S.local ? 'Lokal' : S.user && S.user.role === 'admin' ? 'Administrator' : 'Benutzer';
}
// Konten eindeutig benennen: Anzeigename und – falls anders – der Benutzername, damit nichts verwechselt wird
function accountLabel(name) { const d = displayName(name); return d !== name ? `${d} (${name})` : name; }
function whoLine() { const u = S.user.username; return (displayName(u) !== u ? u + ' · ' : '') + roleLabel(); }

// Profilbild: eigenes Foto, sonst Anfangsbuchstabe in eigener Farbe oder in den Farben des Designs
function userAvatar(name, cls = '') {
  const key = avatarKey(name);
  const pic = S.avatars && S.avatars[key];
  if (pic) return h('div', { class: 'avatar user photo ' + cls }, h('img', { src: pic, alt: '' }));
  const col = S.avatarColors && S.avatarColors[key];
  const letter = (displayName(name).trim()[0] || '?').toUpperCase();
  return h('div', { class: 'avatar user ' + (col ? '' : 'letter ') + cls, style: col ? `background:${col};color:${inkOn(col)}` : null }, letter);
}

function inkOn(hex) {
  const m = /^#?([0-9a-f]{6})$/i.exec(hex || '');
  if (!m) return 'inherit';
  const n = parseInt(m[1], 16);
  const [r, g, b] = [n >> 16 & 255, n >> 8 & 255, n & 255].map(v => { v /= 255; return v <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4; });
  return 0.2126 * r + 0.7152 * g + 0.0722 * b > 0.18 ? '#111' : '#fff';
}

// Logo der Website nur aus dem, was der Browser beim Surfen schon geladen hat. Sonst bleibt der Anfangsbuchstabe.
const siteIconCache = new Map();   // Host → Bild als data:, null oder laufende Anfrage
const iconWatch = typeof IntersectionObserver === 'function' ? new IntersectionObserver(list => {
  for (const e of list) if (e.isIntersecting) { iconWatch.unobserve(e.target); e.target.__load(); }
}, { rootMargin: '200px' }) : null;
function siteIcon(item, cls = '') {
  const el = avatar(item.name, cls);
  const host = item.url ? hostOf(item.url) : '';
  if (!inBrowser || !inBrowser.siteIcon || S.prefs.siteIcons === false || !host) return el;
  const show = src => {
    if (!src || el.classList.contains('loaded')) return;
    el.classList.add('site', 'loaded');
    el.appendChild(h('img', { alt: '', src }));
  };
  const known = siteIconCache.get(host);
  if (typeof known === 'string') { show(known); return el; }
  if (known === null || !iconWatch) return el;
  el.__load = async () => {
    if (!siteIconCache.has(host)) siteIconCache.set(host, inBrowser.siteIcon(item.url).catch(() => null).then(src => { siteIconCache.set(host, src || null); return src; }));
    show(await siteIconCache.get(host));
  };
  iconWatch.observe(el);
  return el;
}

// Sperrzeit in Millisekunden – 0 bedeutet „Nie“
function lockMs() { return S.prefs.autoLock > 0 ? S.prefs.autoLock * 60000 : Infinity; }

function profileButton(cls = 'sm') {
  return h('button', { class: 'avatar-btn', type: 'button', title: 'Profilbild ändern', 'aria-label': 'Profilbild ändern', onclick: e => { e.stopPropagation(); toggleMenu(false); profileDialog(); } },
    userAvatar(S.user.username, cls), h('span', { class: 'avatar-edit' }, icon('edit')));
}

// Bild quadratisch zuschneiden und verkleinern (256 × 256), damit es klein bleibt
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

// Nach dem Umbenennen: alles, was auf diesem Gerät am alten Namen hängt, mitnehmen
async function applyRename(oldName, newName) {
  if (oldName === newName) return;
  const scope = accountScope();
  const move = (obj, a, b) => { if (obj && obj[a] !== undefined) { obj[b] = obj[a]; delete obj[a]; } };
  move(S.avatars, scope + '|' + oldName, scope + '|' + newName);
  move(S.displayNames, scope + '|' + oldName, scope + '|' + newName);
  move(S.avatarColors, scope + '|' + oldName, scope + '|' + newName);
  await settings.set('avatarColors', S.avatarColors || {});
  S.accounts = S.accounts || {};
  S.accounts[scope] = (S.accounts[scope] || []).map(u => (u === oldName ? newName : u));
  await settings.set('avatars', S.avatars || {});
  await settings.set('displayNames', S.displayNames || {});
  await saveAccounts([scope + '|' + oldName]);
  // Umbenennung festhalten: der Lunera-Browser übernimmt damit Favoriten, Einstellungen, Verlauf usw. des alten Namens
  try {
    const renames = { ...((await settings.get('renames', {})) || {}) };
    renames[scope + '|' + oldName] = { to: newName, at: Date.now() };
    await settings.set('renames', renames);
  } catch (ex) { console.warn('renames', ex); toast('Umbenennung konnte nicht für den Lunera-Browser vermerkt werden.', true); }
  const copy = await settings.get(offlineKey(oldName), null);
  if (copy) {
    await settings.set(offlineKey(newName), { ...copy, user: { ...copy.user, username: newName } });
    await settings.set(offlineKey(oldName), null);
  }
  S.user.username = newName;
  S.lastUser = newName;
  await settings.set('lastUser', newName);
  await saveSession({ explicit: true, force: true });   // dasselbe Konto mit neuem Namen ersetzt die gemeinsame Anmeldung
}

// Kleiner Rückfrage-Dialog innerhalb eines geöffneten Fensters (ersetzt kurz dessen Inhalt)
function askInline(root, title, text, buttons) {
  return new Promise(resolve => {
    const saved = [...root.childNodes];
    const done = v => { root.replaceChildren(...saved); resolve(v); };
    root.replaceChildren(
      h('h2', null, title),
      h('p', { class: 'muted', style: 'margin:0;line-height:1.5' }, text),
      h('div', { class: 'actions' }, buttons.map(([v, label, cls]) =>
        h('button', { class: 'btn ' + (cls || ''), type: 'button', onclick: () => done(v) }, label))));
  });
}

async function profileDialog() {
  const key = avatarKey(S.user.username);
  const savedName = () => (S.displayNames && S.displayNames[key]) || '';
  await modal(close => {
    const root = h('div', { class: 'stack profile-dialog' });
    const preview = h('div', { class: 'profile-preview' }, userAvatar(S.user.username, 'xl'));
    const refreshPreview = () => preview.replaceChildren(userAvatar(S.user.username, 'xl'));
    const err = h('div', { class: 'error' });

    // Profilbild
    const file = h('input', { type: 'file', accept: 'image/*', style: 'display:none' });
    const savePic = async pic => {
      S.avatars = S.avatars || {};
      if (pic) S.avatars[key] = pic; else delete S.avatars[key];
      await settings.set('avatars', S.avatars);
      refreshPreview();
      render();
      picRow.replaceChildren(...picButtons());
    };
    file.addEventListener('change', async () => {
      err.textContent = '';
      try { await savePic(await cropImage(file.files[0])); toast('Profilbild gespeichert'); }
      catch (e) { err.textContent = e.message; }
      file.value = '';
    });
    const picButtons = () => [
      h('button', { class: 'btn btn-primary', type: 'button', onclick: () => file.click() }, icon('upload'), 'Bild auswählen'),
      S.avatars && S.avatars[key] ? h('button', { class: 'btn btn-danger', type: 'button', onclick: async () => { await savePic(null); toast('Profilbild entfernt'); } }, icon('trash'), 'Entfernen') : null
    ];
    const picRow = h('div', { class: 'row wrap', style: 'justify-content:center' }, ...picButtons());

    // Farbe des Profilbilds (gilt, solange kein Foto gewählt ist)
    const designColor = () => getComputedStyle(document.documentElement).getPropertyValue('--none').trim() || '#6b7280';
    const colorInp = h('input', { type: 'color', class: 'color-input', value: (S.avatarColors && S.avatarColors[key]) || designColor(), 'aria-label': 'Farbe' });
    const colorReset = h('button', { class: 'btn btn-sm', type: 'button' }, 'Wie Design');
    const syncColorReset = () => { colorReset.style.display = S.avatarColors && S.avatarColors[key] ? '' : 'none'; };
    colorInp.addEventListener('input', () => {
      S.avatarColors = S.avatarColors || {};
      S.avatarColors[key] = colorInp.value;
      refreshPreview();
      syncColorReset();
    });
    colorInp.addEventListener('change', async () => { await settings.set('avatarColors', S.avatarColors); render(); });
    colorReset.addEventListener('click', async () => {
      delete S.avatarColors[key];
      await settings.set('avatarColors', S.avatarColors);
      colorInp.value = designColor();
      refreshPreview();
      syncColorReset();
      render();
    });
    syncColorReset();

    // Anzeigename – wird mit „Speichern“ gespeichert
    const nameInput = h('input', { class: 'input', maxlength: '40', spellcheck: 'false', placeholder: 'Anzeigename', value: savedName() });
    const saveName = async () => {
      S.displayNames = S.displayNames || {};
      const v = nameInput.value.trim();
      if (savedName() === v) return;
      // Kein Anzeigename, den schon ein anderes Konto auf diesem Gerät hat (sonst Verwechslungsgefahr)
      const clash = v && knownAccounts().find(o => o !== S.user.username && (o.toLowerCase() === v.toLowerCase() || displayName(o).toLowerCase() === v.toLowerCase()));
      if (clash) throw new Error('Dieser Anzeigename gehört schon zum Konto „' + clash + '“.');
      if (v && v !== S.user.username) S.displayNames[key] = v; else delete S.displayNames[key];
      await settings.set('displayNames', S.displayNames);
      refreshPreview();
      render();
      toast(v ? 'Anzeigename gespeichert' : 'Anzeigename entfernt');
    };

    // Benutzername ändern – mit Prüfung, ob der Name noch frei ist
    const userInput = h('input', { class: 'input', value: S.user.username, maxlength: '32', spellcheck: 'false', autocomplete: 'off', placeholder: 'Benutzername', disabled: S.offline || api.demo instanceof BrowserLocalBackend });
    const status = h('div', { class: 'name-status' });
    let renameOk = false, checking = null;
    const setStatus = (cls, text) => { status.className = 'name-status ' + cls; status.textContent = text; };
    let checkTimer = null;
    userInput.addEventListener('input', () => {
      const v = userInput.value.toLowerCase().trim();
      clearTimeout(checkTimer);
      renameOk = false;
      checking = null;
      if (v === S.user.username) { setStatus('', ''); return; }
      if (!/^[a-z0-9._-]{3,32}$/.test(v)) { setStatus('err', '3–32 Zeichen: a–z, 0–9, Punkt, Minus oder Unterstrich'); return; }
      setStatus('', 'Prüfe …');
      const run = new Promise(resolve => {
        checkTimer = setTimeout(async () => {
          try {
            const r = await api.usernameAvailable(v);
            if (userInput.value.toLowerCase().trim() !== v) return resolve();
            if (r.available) { setStatus('ok', '✓ „' + v + '“ ist verfügbar'); renameOk = true; }
            else setStatus('err', '✗ „' + v + '“ ist schon vergeben');
          } catch (e) { setStatus('err', e.message); }
          resolve();
        }, 350);
      });
      checking = run;
    });

    const changes = () => ({
      name: nameInput.value.trim() !== savedName(),
      user: !S.offline && userInput.value.toLowerCase().trim() !== S.user.username
    });

    // „Speichern“: alle Änderungen übernehmen und schließen
    const saveBtn = h('button', { class: 'btn btn-primary', type: 'button' }, icon('check'), 'Speichern');
    const save = async () => {
      const c = changes();
      if (c.user) {
        if (checking) await checking;
        if (!renameOk) { if (!status.textContent || status.textContent === 'Prüfe …') setStatus('err', '3–32 Zeichen: a–z, 0–9, Punkt, Minus oder Unterstrich'); return false; }
      }
      busy(saveBtn, true, 'Speichern …');
      try {
        if (c.name) await saveName();
        if (c.user) {
          const res = await api.renameAccount(userInput.value.toLowerCase().trim());
          await applyRename(S.user.username, res.username);
          toast('Benutzername ist jetzt „' + res.username + '“');
        }
      } catch (e) { setStatus('err', e.message); busy(saveBtn, false); return false; }
      close(true);
      render();
      return true;
    };
    saveBtn.addEventListener('click', save);
    for (const inp of [nameInput, userInput]) inp.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); save(); } });

    // „Schließen“: bei ungespeicherten Änderungen nachfragen
    const closeDialog = async () => {
      const c = changes();
      if (!c.name && !c.user) return close(true);
      const choice = await askInline(root, 'Ungespeicherte Änderungen', 'Ohne Speichern schließen?',
        [['yes', 'Ja'], ['no', 'Nein'], ['save', 'Speichern', 'btn-primary']]);
      if (choice === 'yes') return close(true);
      if (choice === 'save') save();
    };

    append(root, [
      h('h2', null, 'Profil'),
      preview,
      h('div', { class: 'profile-name' }, h('span', { class: 'small muted' }, roleLabel())),
      field('Benutzername', userInput, status),
      field('Anzeigename (optional)', nameInput,
        h('span', { class: 'hint' }, 'Wird in der App statt des Benutzernamens angezeigt. Anmelden musst du dich weiterhin mit dem Benutzernamen.')),
      h('div', { class: 'set-row profile-color' }, h('div', { class: 'txt' }, h('b', null, 'Farbe'), h('span', null, 'Wenn kein Bild gewählt ist.')), colorReset, colorInp),
      file, err, picRow,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: closeDialog }, 'Schließen'), saveBtn)
    ]);
    return root;
  });
}

// Zeichen Lunera Vault als eingebettete Grafik, Farbe aus svg.logo (app.css)
function logo() {
  const s = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
  s.setAttribute('viewBox', '8 9 84 84');
  s.setAttribute('class', 'logo');
  s.setAttribute('aria-hidden', 'true');
  s.innerHTML =
    `<g fill="none" stroke="currentColor" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"><path d="M34,46 V34 A15,15 0 0 1 47.5,19"/><path d="M66,46 V34 A15,15 0 0 0 52.5,19"/></g>` +
    `<path fill="currentColor" fill-rule="evenodd" d="M33,42 H67 A16,16 0 0 1 83,58 V72 A16,16 0 0 1 67,88 H33 A16,16 0 0 1 17,72 V58 A16,16 0 0 1 33,42 Z M45.52,63.71 A6.5,6.5 0 1 1 54.48,63.71 L55.54,72.89 A1,1 0 0 1 54.55,74 H45.45 A1,1 0 0 1 44.46,72.89 Z"/>`;
  return s;
}

// Fokusrahmen am Logo nur, wenn man mit der Tab-Taste durchgeht (Klasse „tabnav“), nicht nach Maus oder Entsperren
addEventListener('keydown', e => { if (e.key === 'Tab') document.documentElement.classList.add('tabnav'); }, true);
addEventListener('pointerdown', () => document.documentElement.classList.remove('tabnav'), true);

function brand(sub) {
  return h('div', { class: 'brand' },
    logo(),
    h('div', null, h('div', { class: 'brand-name' }, APP_NAME), sub ? h('div', { class: 'brand-sub' }, sub) : null));
}

function toast(msg, err = false) {
  const box = document.getElementById('toasts');
  // dieselbe Meldung nicht stapeln (mehrfach geklickt): vorhandene bleibt einfach länger stehen
  const same = [...box.children].find(x => x.__msg === msg && !x.classList.contains('out'));
  const hide = el => { el.classList.add('out'); setTimeout(() => el.remove(), 300); };
  if (same) { clearTimeout(same.__t); same.__t = setTimeout(() => hide(same), err ? 4200 : 2400); return; }
  const t = h('div', { class: 'toast glass' + (err ? ' err' : '') }, icon(err ? 'x' : 'check'), msg);
  t.__msg = msg;
  box.appendChild(t);
  // höchstens drei Meldungen gleichzeitig
  const live = [...box.children].filter(x => !x.classList.contains('out'));
  if (live.length > 3) hide(live[0]);
  t.__t = setTimeout(() => hide(t), err ? 4200 : 2400);
}

function modal(build) {
  return new Promise(resolve => {
    const close = v => { $overlay.innerHTML = ''; resolve(v); };
    const box = h('div', { class: 'modal glass glass-strong', role: 'dialog', 'aria-modal': 'true' });
    append(box, [build(close)]);
    $overlay.innerHTML = '';
    $overlay.appendChild(box);
    $overlay.onclick = e => { if (e.target === $overlay) close(null); };
    const first = box.querySelector('input, button.btn-primary, button');
    if (first) setTimeout(() => first.focus(), 30);
  });
}

function confirmBox(title, text, okLabel = 'OK', danger = false) {
  return modal(close => [
    h('h2', null, title),
    h('p', { class: 'muted', style: 'margin:0;line-height:1.5' }, text),
    h('div', { class: 'actions' },
      h('button', { class: 'btn', onclick: () => close(false) }, 'Abbrechen'),
      h('button', { class: 'btn ' + (danger ? 'btn-danger' : 'btn-primary'), onclick: () => close(true) }, okLabel))
  ]);
}

// secret: Passwörter, Codes und Schlüssel. Sie werden als vertraulich gekennzeichnet und landen nicht im Verlauf der Zwischenablage.
async function copy(text, label = 'Kopiert', secret = false) {
  try {
    let done = false;
    if (secret && inBrowser && inBrowser.copySecret) done = await inBrowser.copySecret(text).catch(() => false);
    else if (secret && host) done = await hostCall('copysecret', b64utf8(text)).then(() => true, () => false);
    if (!done) await navigator.clipboard.writeText(text);
    toast(label + ' – wird in 30 s aus der Zwischenablage gelöscht');
    S.copied = text;
    // Im Browser leert der Browser die Zwischenablage: das Fenster lebt keine 30 s, und ohne Klick darf die Seite nicht schreiben
    if (inBrowser && inBrowser.clearClipboardLater) { inBrowser.clearClipboardLater(text, 30).catch(() => {}); return; }
    setTimeout(async () => {
      if (S.copied === text) { try { await navigator.clipboard.writeText(''); } catch { /* Fenster nicht aktiv */ } }
    }, 30000);
  } catch {
    toast('Kopieren nicht möglich', true);
  }
}

function busy(btn, on, label) {
  if (!btn) return;
  if (on) {
    btn._label = btn._label || [...btn.childNodes];
    btn.disabled = true;
    btn.replaceChildren(h('span', { class: 'spinner' }), label || 'Bitte warten …');
  } else {
    btn.disabled = false;
    if (btn._label) btn.replaceChildren(...btn._label);
  }
}

function field(label, input, extra) {
  return h('div', { class: 'field' }, h('label', null, label), input, extra || null);
}

function passwordInput(attrs = {}, withStrength = false, known = null) {
  const inp = h('input', { class: 'input mono', type: 'password', autocomplete: 'off', spellcheck: 'false', ...attrs });
  // Auge per Maus erreichbar, aber nicht per Tab – Tab springt direkt ins nächste Feld
  const eye = h('button', { class: 'icon-btn', type: 'button', title: 'Anzeigen', tabindex: '-1' }, icon('eye'));
  eye.onclick = () => {
    const show = inp.type === 'password';
    inp.type = show ? 'text' : 'password';
    eye.replaceChildren(icon(show ? 'eyeOff' : 'eye'));
  };
  const wrap = h('div', { class: 'input-wrap' }, inp, h('div', { class: 'input-actions' }, eye));
  if (withStrength) {
    const meter = strengthMeter(inp.value, known);
    inp.addEventListener('input', () => meter.update(inp.value));
    return { wrap, inp, meter: meter.el, eye };
  }
  return { wrap, inp, eye };
}

function strengthMeter(value, known = null) {
  const em = h('em');
  const el = h('div', { class: 'strength' }, h('span'), h('span'), h('span'), h('span'), em);
  const update = v => { const s = C.passwordStrength(v, known ? known() : []); el.dataset.level = s.level; em.textContent = v ? s.label : ''; };
  update(value || '');
  return { el, update };
}

// ================================================================= Einstellungen, Theme, Sitzung

function resolvedTheme() {
  if (LUMEN_UI) return LUMEN_UI.dark ? 'dark' : 'light';   // im Lunera Browser: hell/dunkel wie der Browser
  if (S.prefs.theme === 'system') return matchMedia('(prefers-color-scheme: light)').matches ? 'light' : 'dark';
  return S.prefs.theme === 'light' ? 'light' : 'dark';
}

// Im Lunera Browser: Farben des Browser-Designs, deckende Flächen.
let LUMEN_UI = null;
async function loadLumenDesign() {
  const api = isExtension ? (globalThis.browser || {}).lumenAccount : null;
  if (!api || !api.getDesign) return false;
  let d = null;
  try { d = await api.getDesign(); } catch { d = null; }
  const changed = JSON.stringify(d) !== JSON.stringify(LUMEN_UI);
  LUMEN_UI = d && d.bg ? d : null;
  return changed;
}
const LX_VARS = { bg: '--lx-bg', surface: '--lx-surface', strong: '--lx-strong', field: '--lx-field', fieldFocus: '--lx-field-focus',
  text: '--lx-text', text2: '--lx-text-2', text3: '--lx-text-3', accent: '--lx-accent', link: '--lx-link', edge: '--lx-edge',
  hover: '--lx-hover', primary: '--lx-primary', onPrimary: '--lx-on-primary' };

function applyLumenDesign(html) {
  const c = LUMEN_UI, mode = c.dark ? 'dark' : 'light';
  html.dataset.theme = mode;
  html.dataset.style = 'pur';
  // Grundwerte (Schriftgröße, Symbol) wie gewohnt, Farben danach aus dem Browser
  applyDesign(S.prefs);
  for (const [k, v] of Object.entries(LX_VARS)) { if (c[k]) html.style.setProperty(v, c[k]); else html.style.removeProperty(v); }
  html.dataset.lumen = 'on';
  keepBootColor(mode);
}

function keepBootColor(mode) {
  const html = document.documentElement;
  delete html.dataset.boot;
  html.style.backgroundColor = '';
  try {
    const el = document.createElement('i');
    el.style.cssText = 'position:absolute;width:0;height:0;color:' + getComputedStyle(document.body).getPropertyValue('--bg-1').trim();
    document.body.append(el);
    localStorage.setItem('lunera-boot', JSON.stringify({ theme: mode, bg: getComputedStyle(el).color }));
    el.remove();
  } catch { /* dann beim nächsten Öffnen neutral */ }
}

function applyTheme() {
  const html0 = document.documentElement;
  if (LUMEN_UI) { applyLumenDesign(html0); return; }
  delete html0.dataset.lumen;
  const mode = resolvedTheme();
  const html = document.documentElement;
  html.dataset.theme = mode;
  // eigene Attribute (nicht body.flat/body.lq des Browsers): app.css teilt sich der Browser, dort greifen sie nie
  html.dataset.style = 'pur';
  const t = tintOf(S.prefs);
  html.style.setProperty('--th', String(t.h));
  html.style.setProperty('--ts', String(t.s));
  applyDesign(S.prefs);
  keepBootColor(mode);
  // Titelleiste des Fensters in der tatsächlichen Hintergrundfarbe
  if (host) {
    try {
      const c = getComputedStyle(document.body).getPropertyValue('--bg').trim();
      const el = document.createElement('i');
      el.style.cssText = 'position:absolute;width:0;height:0;color:' + c;
      document.body.append(el);
      const m = getComputedStyle(el).color.match(/\d+(\.\d+)?/g);
      el.remove();
      if (m && m.length >= 3) host.postMessage('caption:#' + m.slice(0, 3).map(v => Math.round(+v).toString(16).padStart(2, '0')).join('') + ':' + mode);
    } catch { /* egal */ }
  }
}
matchMedia('(prefers-color-scheme: light)').addEventListener('change', applyTheme);

async function savePrefs() {
  await settings.set('prefs', S.prefs);
}

// opts.explicit: nach einer ausdrücklichen Anmeldung (Passwort, Auswahl eines geparkten Kontos) – dann darf die gemeinsame
// Anmeldung auch ein anderes Konto ersetzen. opts.force: auch eine aus einer anderen App übernommene Anmeldung neu
// veröffentlichen (z. B. nach dem Ändern des Master-Passworts, damit die Schlüsseldaten stimmen).
async function saveSession(opts = {}) {
  if (!S.vaultKey || S.offline) return;
  // Konto auf diesem PC im Add-in: dieselbe Kennung wie im Hintergrund (background.js), sonst hält er die Sitzung für ein Server-Konto
  const browserLocal = !!S.local && api.demo instanceof BrowserLocalBackend;
  const payload = {
    local: S.local, server: S.local ? (browserLocal ? 'lumen-local:' : null) : S.server, token: api.token, user: S.user, key: await C.exportKey(S.vaultKey),
    meta: S.meta, lastActive: S.lastActive, shared: !!S.sharedToken, browserLocal
  };
  await session.set(payload);
  if (isExtension) noteLockActivity(payload);
  publishLockSession(opts).catch(() => {});
  // „Angemeldet bleiben“ (Desktop-App): Sitzung mit der Windows-Verschlüsselung des Benutzerkontos sichern (DPAPI)
  if (S.remember && host) {
    try {
      const blob = await hostCall('protect', b64utf8(JSON.stringify(payload)));
      await settings.set('remembered', { blob, username: S.user.username });
      rememberWritten = Date.now();
      await settings.set('rememberedActive', rememberWritten);
    } catch { /* dann eben nicht */ }
  }
}

// ---------- Gemeinsame Anmeldung aller Lunera-Apps (active-session.dat, Desktop-App)
// Verglichen wird nie der rohe Inhalt (Token und lastActive ändern sich ständig), sondern die Kennung
// „bereich|benutzer#fingerabdruck-des-schlüssels“.
const sleep = ms => new Promise(r => setTimeout(r, ms));
// { state: 'ok', sess } | { state: 'missing' } – wirft, wenn die Datei gerade nicht lesbar ist (dann nichts ändern!)
async function readShared() {
  const r = await hostCall('handoff');
  if (!r || typeof r === 'object') return { state: 'missing' };
  let sess;
  try { sess = JSON.parse(utf8b64(r)); } catch { throw new Error('Gemeinsame Anmeldung nicht lesbar'); }
  if (!sess || typeof sess !== 'object') throw new Error('Gemeinsame Anmeldung nicht lesbar');
  return { state: 'ok', sess };
}
function identityOf(sess) {
  if (!sess || !sess.user) return null;
  const name = typeof sess.user === 'string' ? sess.user : sess.user.username;
  if (!name) return null;
  let server = '';
  if (!sess.local) { try { server = normalizeServerUrl(sess.server || ''); } catch { server = String(sess.server || ''); } }
  return (sess.local ? 'local' : server) + '|' + name;
}
async function sharedId(sess) {
  const ident = identityOf(sess);
  if (!ident || !sess.key) return null;
  try {
    const d = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(String(sess.key)));
    return ident + '#' + [...new Uint8Array(d)].slice(0, 8).map(b => b.toString(16).padStart(2, '0')).join('');
  } catch { return ident + '#?'; }
}
const idIdentity = id => (id ? id.split('#')[0] : null);
function myIdentity() { return S.user ? identityOf({ local: S.local, server: S.server, user: S.user }) : null; }
function sharedName(sess) {
  const ident = identityOf(sess) || '';
  const name = typeof sess.user === 'string' ? sess.user : (sess.user && sess.user.username) || '';
  return (S.displayNames && S.displayNames[ident]) || name;
}

// Gemeinsame Anmeldung beobachten (Desktop-App): meldet man sich im Browser (oder einer anderen Lunera-App) an, ist
// Lunera Vault sofort mit demselben Benutzer angemeldet; meldet man sich dort ab, wird auch Lunera Vault abgemeldet.
// Nach „Sperren“ (auch automatisch) entsperrt sich Lunera Vault NICHT von selbst für dasselbe Konto – nur bei einer
// neuen Anmeldung (anderes Konto oder die Anmeldung war zwischendurch weg).
let sharedSeen = null;        // Kennung der zuletzt gesehenen gemeinsamen Anmeldung
let sharedGap = false;        // war die gemeinsame Anmeldung seit dem Sperren einmal weg?
let sharedNotice = '';
let sharedWatching = false;
function watchShared() {
  if (!host || POPUP || sharedWatching) return;
  sharedWatching = true;
  let busy = false;
  setInterval(async () => {
    if (busy) return;
    busy = true;
    try { await checkShared(); } catch (ex) { console.warn('checkShared', ex); } finally { busy = false; }
  }, 2500);
}

async function checkShared() {
  if (S.authBusy || S.publishing || S.screen === 'dataerror') return;
  let st;
  try { st = await readShared(); } catch { return; }   // gerade nicht lesbar: diese Runde auslassen, nichts abmelden
  if (S.authBusy || S.publishing) return;
  const id = st.state === 'ok' ? await sharedId(st.sess) : null;
  if (!S.vaultKey) {
    if (st.state === 'missing') { sharedGap = true; sharedSeen = null; return; }
    if (!id || id === sharedSeen) return;
    sharedSeen = id;
    if (S.lockedIdentity && S.lockedIdentity === id && !sharedGap) return;   // eben hier gesperrt – nicht selbst entsperren
    if (await resumeSession(st.sess, { fromBrowser: true })) { S.lockedIdentity = null; sharedGap = false; toast('Angemeldet'); }
    return;
  }
  if (st.state === 'missing') {
    if (!sharedSeen) return;
    // Zur Sicherheit nach 1 s noch einmal nachsehen (eine andere App schreibt die Datei evtl. gerade neu)
    await sleep(1000);
    let again;
    try { again = await readShared(); } catch { return; }
    if (again.state !== 'missing' || !S.vaultKey || S.authBusy) return;
    sharedSeen = null;
    await lock('In einer anderen Lunera-App abgemeldet');
    return;
  }
  if (!id || id === sharedSeen) return;
  if (idIdentity(id) === myIdentity()) { sharedSeen = id; return; }   // dasselbe Konto (z. B. neues Token)
  // In einer anderen Lunera-App wurde ein anderes Konto angemeldet: mitwechseln – aber nie mitten in einer Bearbeitung
  if (S.editing || S.failed.length || $overlay.childElementCount) {
    if (sharedNotice !== id) {
      sharedNotice = id;
      toast('In einer anderen Lunera-App ist jetzt ' + sharedName(st.sess) + ' angemeldet – nach dem Speichern wird gewechselt.');
    }
    return;
  }
  sharedNotice = '';
  const next = st.sess;
  await lock(null);
  sharedSeen = id;
  if (await resumeSession(next, { fromBrowser: true })) {
    S.lockedIdentity = null;
    sharedGap = false;
    toast('Gewechselt zu ' + sharedName(next) + ' (in einer anderen Lunera-App angemeldet)');
  }
}

// Gemeinsame Anmeldung aller Lunera-Apps (Desktop-App): Wer sich in Lunera Vault anmeldet, wird auch im Lunera-Browser
// angemeldet (Vertrag: siehe LuneraVault.cs, active-session.dat). Stammt die Anmeldung selbst aus einer anderen
// Lunera-App, wird nichts zurückgeschrieben. Eine fremde Anmeldung (anderes Konto) wird nur nach einer ausdrücklichen
// Anmeldung hier ersetzt. Gelöscht wird die Datei nur beim ausdrücklichen „Abmelden“ (clearShared).
async function publishLockSession(opts = {}) {
  if (!host || isExtension) return false;
  if (!S.vaultKey || !S.user || S.offline || !S.meta) return false;
  if (S.fromBrowser && !opts.force) return false;
  const mine = myIdentity();
  S.publishing = (S.publishing || 0) + 1;
  try {
    if (!opts.explicit) {
      let st;
      try { st = await readShared(); } catch { return false; }
      if (st.state === 'ok') {
        const id = await sharedId(st.sess);
        if (id && idIdentity(id) !== mine) return false;
      }
    }
    // Lokale Konten: Platzhalter-Token bleibt für diese Anmeldung gleich (keine „neue“ Anmeldung bei jedem Speichern)
    if (S.local && !S.handoffToken) S.handoffToken = C.randomId();
    const key = await C.exportKey(S.vaultKey);
    const payload = {
      local: !!S.local, server: S.local ? null : S.server, token: S.local ? S.handoffToken : api.token,
      user: S.user, key, meta: S.meta, lastActive: Date.now()
    };
    await hostCall('locksession', b64utf8(JSON.stringify(payload)));
    if (!S.local) S.tokenPublished = true;   // ab jetzt nutzen evtl. andere Apps dieses Token – beim Sperren nicht abmelden
    sharedSeen = await sharedId(payload);
    return true;
  } catch { return false; }
  finally { S.publishing--; }
}

// Gemeinsame Anmeldung entfernen (nur bei „Abmelden“). true = entfernt
async function clearShared() {
  if (!host || isExtension) return true;
  S.publishing = (S.publishing || 0) + 1;
  try { await hostCall('locksession', ''); return true; } catch { return false; } finally { S.publishing--; }
}

async function clearRemembered() {
  try {
    await settings.set('remembered', null);
    await settings.set('rememberedActive', 0);
    rememberWritten = 0;
  } catch (ex) { console.warn('clearRemembered', ex); }
}

let activityTimer = null;
let rememberWritten = 0;
function activity() {
  S.lastActive = Date.now();
  if (isExtension && S.vaultKey && !activityTimer) {
    activityTimer = setTimeout(() => { activityTimer = null; saveSession(); }, 5000);
  }
  // Inaktivität zählt auch über einen Neustart hinweg – höchstens alle 5 Minuten in die Datei schreiben
  if (S.remember && S.vaultKey && host && Date.now() - rememberWritten > 5 * 60000) flushRememberedActive();
}
function flushRememberedActive() {
  if (!S.remember || !S.vaultKey || !host) return;
  rememberWritten = Date.now();
  settings.set('rememberedActive', S.lastActive).catch(() => {});
}
addEventListener('pointerdown', activity, true);
addEventListener('keydown', activity, true);
addEventListener('pagehide', flushRememberedActive);

// Im Browser zählt jede Eingabe im Browser als Aktivität, nicht nur die in Lunera Vault.
// Aktivität in einem anderen Fenster der Erweiterung zählt mit.
async function lastActive(at = S.lastActive) {
  const used = inBrowser && inBrowser.lastUsed ? await inBrowser.lastUsed().catch(() => 0) : 0;
  let shared = 0;
  if (isExtension) { try { shared = ((await session.get()) || {}).lastActive || 0; } catch { /* egal */ } }
  return Math.max(at || 0, used || 0, shared);
}
setInterval(async () => {
  if (!S.vaultKey || Date.now() - S.lastActive <= lockMs()) return;
  if (Date.now() - await lastActive() > lockMs() && S.vaultKey) lock('Automatisch gesperrt');
}, 10000);

// ================================================================= Tresor-Logik

const EMPTY = { name: '', url: '', username: '', password: '', totp: '', notes: '', favorite: false, group: '' };

// Gruppen: die Liste der Gruppennamen liegt verschlüsselt in einem eigenen, unsichtbaren Datensatz
const GROUPS_ID = 'lumen-groups';
// Gruppen in der gespeicherten (selbst sortierbaren) Reihenfolge; unbekannte Gruppen hinten alphabetisch
function allGroups() {
  const out = [...new Set(S.groups || [])];
  const extra = [...new Set(S.items.map(i => i.group).filter(g => g && !out.includes(g)))]
    .sort((a, b) => a.localeCompare(b, 'de', { sensitivity: 'base' }));
  return out.concat(extra);
}

// Einträge: eigene Reihenfolge (per Ziehen), sonst alphabetisch dahinter
function sortItems(list) {
  const ord = i => (Number.isFinite(i.order) ? i.order : 1e9);
  return list.sort((a, b) => ord(a) - ord(b) || a.name.localeCompare(b.name, 'de', { sensitivity: 'base' }));
}
// Der Datensatz der Gruppen trägt auch den Papierkorb: vor jedem Schreiben frisch lesen, nie einen unlesbaren überschreiben
async function readGroupsRecord() {
  const rec = (await api.items()).items.find(i => i.id === GROUPS_ID);
  if (!rec) return { groups: [...(S.groups || [])], trash: [] };
  const d = await C.decryptJson(S.vaultKey, rec.data);
  return { groups: Array.isArray(d.groups) ? d.groups : [], trash: liveTrash(d.trash) };
}
async function sealGroups(groups, trash) {
  return { id: GROUPS_ID, data: await C.encryptJson(S.vaultKey, trash.length ? { kind: 'groups', groups, trash } : { kind: 'groups', groups }) };
}
// Zusammengehörige Änderungen: lokal ein einziger Speichervorgang, sonst zuerst schreiben, dann löschen
async function commitItems(put, del = []) {
  if (api.demo && !api.noBatch) {
    try { return await api.batch(put, del); }
    catch (e) { if (!e || e.status !== 404) throw e; api.noBatch = true; }
  }
  const updatedAt = {};
  for (const p of put) updatedAt[p.id] = (await api.putItem(p.id, p.data)).updatedAt;
  for (const id of del) await api.deleteItem(id);
  return { updatedAt };
}
async function saveGroups(list) {
  const groups = [...new Set(list.map(g => g.trim()).filter(Boolean))];
  const { trash } = await readGroupsRecord();
  await commitItems([await sealGroups(groups, trash)]);
  S.groups = groups;
  S.trash = trash;
  writeOfflineCopy().catch(() => {});
}

async function decryptAll(list) {
  const out = [];
  S.groups = [];
  let trash = [];
  for (const it of list) {
    try {
      const data = await C.decryptJson(S.vaultKey, it.data);
      if (it.id === GROUPS_ID || data.kind === 'groups') { S.groups = Array.isArray(data.groups) ? data.groups : []; trash = liveTrash(data.trash); continue; }
      out.push({ ...EMPTY, ...data, id: it.id, updatedAt: it.updatedAt });
    } catch {
      if (it.id === GROUPS_ID) continue;
      out.push({ ...EMPTY, id: it.id, name: 'Nicht lesbarer Eintrag', broken: true });
    }
  }
  const there = new Set(out.map(i => i.id));
  S.trash = trash.filter(t => !there.has(t.id));
  return sortItems(out);
}

async function loadItems() {
  const { items } = await api.items();
  S.items = await decryptAll(items);
  // Add-in: verschlüsselte Einträge für diesen Browserlauf merken (nur im Arbeitsspeicher, endet mit dem Browser) –
  // beim nächsten Öffnen erscheinen sie sofort, aufgefrischt wird im Hintergrund
  if (isExtension && chrome.storage && chrome.storage.session && S.user) {
    try { await chrome.storage.session.set({ itemsCache: { u: S.user.username, s: S.server || null, items } }); } catch { /* egal */ }
  }
  // Die Offline-Kopie ist nur eine Zugabe – ein Speicherfehler darf das Laden nicht verhindern
  try { await writeOfflineCopy(items); } catch (ex) { console.warn('writeOfflineCopy', ex); }
}

function offlineKey(username) {
  return 'offline:' + (S.server || '') + ':' + username;
}

async function writeOfflineCopy(rawItems) {
  if (S.local || S.offline || !S.user || !S.meta) return;
  const key = offlineKey(S.user.username);
  if (!S.prefs.offlineCache) { await settings.set(key, null); return; }
  if (!rawItems) rawItems = (await api.items()).items;
  // Nur verschlüsselte Daten – ohne Master-Passwort nutzlos.
  await settings.set(key, { ...S.meta, user: S.user, items: rawItems, syncedAt: new Date().toISOString() });
}

// Während einer Anmeldung hier nicht von der gemeinsamen Anmeldung dazwischenfunken lassen
async function unlockOnline(username, password, code, btn) {
  S.authBusy = (S.authBusy || 0) + 1;
  try { return await unlockOnlineInner(username, password, code, btn); }
  finally { S.authBusy--; }
}
async function unlockOnlineInner(username, password, code, btn) {
  username = username.toLowerCase().trim();
  let keys, pre;
  if (S.pending2fa && S.pending2fa.username === username && !password) {
    ({ keys, pre } = S.pending2fa);
  } else {
    pre = await api.prelogin(username);
    keys = await C.deriveKeys(password, pre.salt, pre.iterations);
  }
  let res;
  try {
    res = await api.login({ username, authHash: keys.authHash, totp: code || undefined });
  } catch (e) {
    if (e.data && e.data.twoFactorRequired) {
      const first = !S.pending2fa;
      S.pending2fa = { username, keys, pre };
      if (first && !code) { render(); return; }
    }
    throw e;
  }
  api.token = res.token;
  S.user = res.user;
  S.vaultKey = await C.unwrapVaultKey(res.protectedKey, keys.encKey);
  S.meta = { salt: pre.salt, iterations: pre.iterations, protectedKey: res.protectedKey };
  S.pending2fa = null;
  S.offline = false;
  S.sharedToken = false;
  S.fromBrowser = false;
  S.tokenPublished = false;
  S.handoffToken = null;
  S.lockedIdentity = null;
  S.lastActive = Date.now();
  await rememberAccount(username);
  S.otherAccount = false;
  busy(btn, true, 'Tresor wird geladen …');
  await loadItems();
  await saveSession({ explicit: true });   // ausdrückliche Anmeldung: gilt jetzt für alle Lunera-Apps
  enterMain();
}

async function unlockOffline(username, password) {
  username = username.toLowerCase().trim();
  const copy = await settings.get(offlineKey(username), null);
  if (!copy) throw new ApiError('Für diesen Benutzer gibt es auf diesem Gerät keine Offline-Kopie.');
  const keys = await C.deriveKeys(password, copy.salt, copy.iterations);
  try {
    S.vaultKey = await C.unwrapVaultKey(copy.protectedKey, keys.encKey);
  } catch {
    throw new ApiError('Master-Passwort falsch.');
  }
  S.user = copy.user;
  S.meta = { salt: copy.salt, iterations: copy.iterations, protectedKey: copy.protectedKey };
  await rememberAccount(username);
  S.otherAccount = false;
  S.offline = true;
  S.offlineSyncedAt = copy.syncedAt;
  S.items = await decryptAll(copy.items);
  S.lastActive = Date.now();
  enterMain();
}

function enterMain() {
  S.screen = 'main';
  S.view = startView;
  startView = 'vault';
  S.query = '';
  S.editing = null;
  S.selectedId = null;
  if (POPUP && S.tab) {
    const m = matchingItems();
    if (m.length === 1) S.selectedId = m[0].id;
  }
  render();
  restoreDraft();
  if (host) setTimeout(takePendingImport, 400);
}

let locking = null;
function lock(reason) {
  if (locking) return locking;   // z. B. automatisches Sperren, während schon gesperrt wird
  locking = lockInner(reason).finally(() => { locking = null; });
  return locking;
}
async function lockInner(reason) {
  dropRecoverySheet();
  // Ein Benutzer für alle Lunera-Apps: nur „Abmelden“ meldet überall ab (gemeinsame Anmeldung wird entfernt).
  // Sperren (auch automatisch) betrifft nur Lunera Vault – die gemeinsame Anmeldung bleibt, und Lunera Vault
  // entsperrt sich danach nicht von selbst wieder für dasselbe Konto (S.lockedIdentity).
  const signOut = reason === 'Abgemeldet';
  let cleared = false;
  if (signOut && host) {
    cleared = await clearShared();
    if (!cleared) toast('Abmelden in den anderen Lunera-Apps hat nicht geklappt.', true);
  }
  // Server-Token beim Server abmelden: nie, wenn es einer anderen App gehört (sharedToken). Ein von hier
  // veröffentlichtes Token (tokenPublished) nutzen Browser und Add-in mit – das nur beim ausdrücklichen
  // „Abmelden“, nachdem die gemeinsame Anmeldung entfernt wurde.
  const mayLogout = (shared, published) => !shared && (!published || (signOut && (cleared || !host)));
  if (!S.local && mayLogout(S.sharedToken, S.tokenPublished)) { try { await api.logout(); } catch { /* egal */ } }
  // Auch die per „Benutzer wechseln“ geparkten Konten (nach derselben Regel)
  for (const p of Object.values(S.parked)) {
    if (!p.local && p.token && mayLogout(p.sharedToken, p.tokenPublished)) { try { const a = new Api(); a.base = p.server; a.token = p.token; await a.logout(); } catch { /* egal */ } }
  }
  if (signOut && cleared) { sharedSeen = null; S.lockedIdentity = null; sharedGap = true; }
  else if (host && !isExtension) {
    try {
      const st = await readShared();
      const id = st.state === 'ok' ? await sharedId(st.sess) : null;
      sharedSeen = id;
      S.lockedIdentity = id;
      sharedGap = !id;
    } catch { S.lockedIdentity = sharedSeen; sharedGap = false; }
  }
  S.sharedToken = false;
  S.fromBrowser = false;
  S.tokenPublished = false;
  S.handoffToken = null;
  if (isExtension) {
    S.handoff = reason === 'Im Lunera-Browser abgemeldet' ? 'none' : 'unlock';
    S.unlockUser = S.user;
    clearDraft();
    if (reason === 'Tresor gesperrt' || reason === 'Automatisch gesperrt') { try { await browser.lumenAccount.lock(); } catch { /* egal */ } }
    try { await chrome.storage.local.remove('lockActivity'); lockActivityWritten = 0; } catch { /* egal */ }
    // Hintergrund (Ausfüllen auf Webseiten) bleibt gesperrt, bis das Add-in wieder geöffnet bzw. entsperrt wird
    try { await chrome.storage.session.set({ lumenLocked: true }); } catch { /* egal */ }
  }
  S.parked = {};
  S.remember = false;
  await clearRemembered();
  api.token = null;
  S.vaultKey = null;
  S.items = [];
  S.trash = [];
  S.draft = null;
  S.user = null;
  S.meta = null;
  S.editing = null;
  S.failed = [];
  S.selectedId = null;
  S.pending2fa = null;
  S.otherAccount = false;
  S.newLocalAccount = false;
  $overlay.innerHTML = '';
  toggleMenu(false);
  await session.clear();
  S.screen = isExtension ? 'handoff' : S.local ? 'login' : (S.server ? 'login' : 'connect');
  render();
  if (isExtension) startHandoffPoll();
  if (reason) toast(reason);
}

// Stern an/aus: nur die betroffenen Stellen aktualisieren statt alles neu zu zeichnen (kein Flackern)
async function toggleFavorite(id) {
  const cur = S.items.find(x => x.id === id);
  if (!cur) return;
  const saved = await saveItem({ ...cur, favorite: !cur.favorite });
  if (S.view === 'favorites' && !saved.favorite) { render(); return; }   // Eintrag verschwindet aus der Liste
  const on = saved.favorite;
  const sel = CSS.escape(id);
  document.querySelectorAll(`[data-fav="${sel}"]`).forEach(b => { b.classList.toggle('on', on); });
  document.querySelectorAll(`[data-fav-detail="${sel}"]`).forEach(b => { b.classList.toggle('on', on); b.replaceChildren(icon('star', on ? 'filled' : '')); });
  const n = S.items.filter(i => i.favorite).length;
  document.querySelectorAll('[data-count="favorites"]').forEach(c => { c.textContent = String(n); });
}

async function itemPayload(draft) {
  if (draft.broken) throw new Error('Dieser Eintrag konnte nicht entschlüsselt werden.');
  const data = {
    name: draft.name.trim(), url: draft.url.trim(), username: draft.username, password: draft.password,
    totp: draft.totp.trim(), notes: draft.notes, favorite: !!draft.favorite, group: (draft.group || '').trim(),
    order: Number.isFinite(draft.order) ? draft.order : undefined,
    history: Array.isArray(draft.history) && draft.history.length ? draft.history : undefined
  };
  if (!data.name) throw new Error('Bitte einen Namen eingeben.');
  if (data.totp) parseTotp(data.totp); // wirft bei ungültigem Schlüssel
  const id = draft.id || C.randomId();
  return { id, data: withHistory(S.items.find(x => x.id === id), data) };
}

function keepItem(data, id, updatedAt) {
  const item = { ...data, id, updatedAt };
  const i = S.items.findIndex(x => x.id === id);
  if (i >= 0) S.items[i] = item; else S.items.push(item);
  return item;
}

async function saveItem(draft, bulk = false) {
  const { id, data } = await itemPayload(draft);
  const res = await api.putItem(id, await C.encryptJson(S.vaultKey, data));
  const item = keepItem(data, id, res.updatedAt);
  sortItems(S.items);
  if (!bulk) { writeOfflineCopy().catch(() => {}); tellItemsChanged(); }
  return item;
}

// Viele Einträge auf einmal: lokal (auch über Lunera Vault) in Paketen mit je einem Speichervorgang, sonst einzeln.
// → Anzahl gespeicherter Einträge; onStep(n) nach jedem Paket bzw. Eintrag
async function saveItems(drafts, onStep) {
  let ok = 0;
  const batch = api.demo && !api.noBatch;
  for (let at = 0; at < drafts.length;) {
    const part = drafts.slice(at, at + (batch ? 50 : 1));
    at += part.length;
    if (!batch || api.noBatch) {
      for (const d of part) { try { await saveItem(d, true); ok++; } catch { /* zählt als nicht gespeichert */ } }
    } else {
      const ready = [];
      for (const d of part) { try { const p = await itemPayload(d); ready.push({ ...p, enc: await C.encryptJson(S.vaultKey, p.data) }); } catch { /* ungültig */ } }
      try {
        const res = ready.length ? await api.putItems(ready.map(p => ({ id: p.id, data: p.enc }))) : null;
        const when = (res && res.updatedAt) || {};
        for (const p of ready) keepItem(p.data, p.id, when[p.id] || new Date().toISOString());
        ok += ready.length;
      } catch (e) {
        if (e && e.status === 404 && !ok) { api.noBatch = true; at -= part.length; continue; }
      }
    }
    onStep && onStep(at);
  }
  sortItems(S.items);
  tellItemsChanged();
  return ok;
}

// Gelöschtes bleibt 30 Tage im Papierkorb. Der Datensatz darf am Server höchstens 1 MB groß werden.
const TRASH_BYTES = 700000;
async function deleteItem(item, forever = false) {
  if (item.broken || forever) await api.deleteItem(item.id);
  else {
    const { id, updatedAt, ...data } = item;
    const rec = await readGroupsRecord();
    const trash = addToTrash(rec.trash, id, data);
    if (new TextEncoder().encode(JSON.stringify(trash)).length > TRASH_BYTES) throw Object.assign(new Error('Der Papierkorb ist voll.'), { trashFull: true });
    await commitItems([await sealGroups(rec.groups, trash)], [id]);
    S.trash = trash;
  }
  S.items = S.items.filter(x => x.id !== item.id);
  writeOfflineCopy().catch(() => {});
  tellItemsChanged();
}
async function restoreItem(entry) {
  const rec = await readGroupsRecord();
  const cur = rec.trash.find(t => t.id === entry.id) || entry;
  const trash = rec.trash.filter(t => t.id !== entry.id);
  const res = await commitItems([{ id: cur.id, data: await C.encryptJson(S.vaultKey, cur.data) }, await sealGroups(rec.groups, trash)]);
  S.trash = trash;
  keepItem({ ...EMPTY, ...cur.data }, cur.id, res.updatedAt[cur.id] || new Date().toISOString());
  sortItems(S.items);
  writeOfflineCopy().catch(() => {});
}
async function dropTrash(ids) {
  const rec = await readGroupsRecord();
  const trash = rec.trash.filter(t => !ids.includes(t.id));
  await commitItems([await sealGroups(rec.groups, trash)]);
  S.trash = trash;
  writeOfflineCopy().catch(() => {});
}

function hostOf(url) {
  try {
    const u = new URL(/^[a-z]+:\/\//i.test(url) ? url : 'https://' + url);
    return u.hostname.replace(/^www\./, '').toLowerCase();
  } catch { return ''; }
}

// Gleicher Host oder gleiche registrierbare Domain des Tabs (S.tab.site, aus der Public Suffix List des Browsers;
// ohne sie nur der exakte Host). Ein über https gespeicherter Eintrag passt nie zu einer http-Seite.
function matchesTab(item) {
  if (!S.tab || !item.url) return false;
  const a = hostOf(item.url), b = S.tab.host.replace(/^www\./, '').toLowerCase();
  if (!a) return false;
  if (/^https:\/\//i.test(item.url) && !/^https:/i.test(S.tab.url)) return false;
  if (a === b) return true;
  const site = S.tab.site;
  return !!site && (a === site || a.endsWith('.' + site));
}

function matchingItems() {
  return S.items.filter(matchesTab);
}

function filteredItems() {
  const q = S.query.trim().toLowerCase();
  let list = S.items;
  if (S.view === 'favorites') list = list.filter(i => i.favorite);
  if (q) list = list.filter(i => [i.name, i.username, i.url, i.notes].some(v => (v || '').toLowerCase().includes(q)));
  return list;
}

// ================================================================= TOTP-Anzeige

let totpWatch = [];
function totpView(secret, big = false) {
  let cfg;
  try { cfg = parseTotp(secret); } catch { return h('span', { class: 'error' }, 'Ungültiger 2FA-Schlüssel'); }
  const code = h('span', { class: 'code' }, '••• •••');
  const C2 = 2 * Math.PI * 10;
  const ring = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
  ring.setAttribute('viewBox', '0 0 26 26');
  ring.setAttribute('class', 'ring');
  ring.innerHTML = `<circle class="bg" cx="13" cy="13" r="10"/><circle class="fg" cx="13" cy="13" r="10" stroke-dasharray="${C2}" stroke-dashoffset="0"/>`;
  const w = { code, ring, cfg, last: '', C2 };
  totpWatch.push(w);
  updateTotp(w);
  const el = h('div', { class: 'totp' }, ring, code);
  if (big) el.style.gap = '14px';
  return el;
}

async function updateTotp(w) {
  const value = await totpCode(w.cfg);
  w.last = value;
  w.code.textContent = value.length === 6 ? value.slice(0, 3) + ' ' + value.slice(3) : value;
  const rem = totpRemaining(w.cfg);
  w.ring.querySelector('.fg').setAttribute('stroke-dashoffset', String(w.C2 * (1 - rem / w.cfg.period)));
  w.ring.classList.toggle('low', rem <= 5);
}

setInterval(() => {
  totpWatch = totpWatch.filter(w => w.code.isConnected);
  totpWatch.forEach(updateTotp);
}, 1000);

async function currentTotp(secret) {
  return totpCode(parseTotp(secret));
}

// ================================================================= Autofill (nur Erweiterung)

// Läuft im Kontext der Webseite: füllt Benutzername und Passwort in die sichtbaren Felder.
function fillPage(user, pass, origin) {
  // Die Seite kann gewechselt haben, seit das Add-in geöffnet wurde: nur in die erwartete Herkunft schreiben
  if (origin && location.origin !== origin) return { user: false, pass: false, moved: true };
  const visible = el => {
    const r = el.getBoundingClientRect();
    const cs = getComputedStyle(el);
    return r.width > 0 && r.height > 0 && cs.visibility !== 'hidden' && cs.display !== 'none' && !el.disabled && !el.readOnly;
  };
  const setter = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set;
  const set = (el, v) => {
    el.focus();
    setter.call(el, v);
    el.dispatchEvent(new Event('input', { bubbles: true }));
    el.dispatchEvent(new Event('change', { bubbles: true }));
  };
  const inputs = [...document.querySelectorAll('input')].filter(visible);
  const pw = inputs.find(i => i.type === 'password');
  let userField = null;
  const textLike = i => ['text', 'email', 'tel', ''].includes(i.type);
  if (pw) {
    for (let i = inputs.indexOf(pw) - 1; i >= 0; i--) if (textLike(inputs[i])) { userField = inputs[i]; break; }
  } else {
    userField = inputs.find(i => textLike(i) && /user|mail|login|name|konto|account/i.test(i.name + i.id + i.autocomplete));
  }
  if (userField && user) set(userField, user);
  if (pw && pass) set(pw, pass);
  return { user: !!userField, pass: !!pw };
}

async function sameSiteFrames() {
  if (!inBrowser || !inBrowser.frameAllowed) return [];
  const all = await chrome.scripting.executeScript({ target: { tabId: S.tab.id, allFrames: true }, func: () => location.origin }).catch(() => []);
  const out = [];
  for (const f of all) if (f.frameId && f.result && await inBrowser.frameAllowed(S.tab.id, f.frameId).catch(() => false)) out.push({ frameId: f.frameId, origin: f.result });
  return out;
}

async function autofill(item) {
  if (!S.tab) return;
  if (!matchesTab(item)) {
    const ok = await confirmBox('Andere Webseite',
      `Der Eintrag „${item.name}“ gehört zu ${hostOf(item.url) || 'keiner Webseite'}, die geöffnete Seite ist aber ${S.tab.host}. Trotzdem ausfüllen?`,
      'Trotzdem ausfüllen', true);
    if (!ok) return;
  }
  try {
    const into = async (frameId, origin) => (await chrome.scripting.executeScript({
      target: { tabId: S.tab.id, frameIds: [frameId] }, func: fillPage, args: [item.username || '', item.password || '', origin]
    }))[0];
    let r = await into(0, new URL(S.tab.url).origin);
    if (r && r.result && !r.result.moved && !r.result.pass) {
      // Anmeldung in einem eingebetteten Bereich derselben Website
      for (const f of await sameSiteFrames()) {
        const inner = await into(f.frameId, f.origin).catch(() => null);
        if (inner && inner.result && inner.result.pass) { r = inner; break; }
      }
    }
    if (r && r.result && r.result.moved) toast('Ausfüllen auf dieser Seite nicht möglich', true);
    else if (r && r.result && (r.result.user || r.result.pass)) {
      if (item.totp) {
        await copy(await currentTotp(item.totp), '2FA-Code kopiert', true);
        setTimeout(() => window.close(), 900);
      } else window.close();
    } else toast('Kein Anmeldeformular auf dieser Seite gefunden', true);
  } catch (e) {
    toast('Ausfüllen auf dieser Seite nicht möglich', true);
  }
}

// ================================================================= Bildschirme: Verbinden, Einrichten, Anmelden

function authLayout(...content) {
  const slogan = h('span', { class: 'slogan-text', translate: 'no' });
  typewriter(slogan, APP_SLOGANS);
  // Sprache ändern – oben links, schon vor der Anmeldung
  // (nicht im Add-in: dort gilt automatisch die Sprache des Lunera-Browsers)
  const langBtn = isExtension ? null : h('button', { class: 'round glass lang-btn', type: 'button', title: 'Sprache', 'aria-label': 'Sprache',
    onclick: e => { const r = e.currentTarget.getBoundingClientRect(); languageMenu(r.left, r.bottom + 6); } }, icon('globe'));
  return h('div', { class: 'auth' }, langBtn, h('div', { class: 'auth-card glass' },
    h('div', { class: 'hero' },
      h('button', { class: 'hero-top logo-link', type: 'button', title: S.local ? 'Zurück zur Auswahl Server / lokal' : 'Startseite', onclick: logoClick },
        logo(), h('span', { class: 'brand-name' }, APP_NAME)),
      h('div', { class: 'slogan', 'aria-label': APP_SLOGANS.join(' – ') }, slogan, h('span', { class: 'caret', 'aria-hidden': 'true' }))),
    ...content));
}

// Klick aufs Logo: angemeldet → Hauptmenü (Tresor), Demo → zurück zur Anmeldung, sonst → Startbildschirm.
async function logoClick() {
  toggleMenu(false);
  if (S.screen === 'dataerror') return;   // keine Einrichtung o. Ä. anbieten, solange die Daten nicht lesbar sind
  if (S.vaultKey && S.screen === 'main') { go('vault'); S.selectedId = null; render(); return; }
  if (S.local) { leaveLocal(); return; }
  S.pending2fa = null;
  if (!S.server) { S.screen = 'connect'; render(); return; }
  await checkServer();
}

// Schreibmaschinen-Effekt: tippt die Slogans nacheinander, löscht sie wieder und beginnt mit dem nächsten.
let typeRun = 0;
function typewriter(el, lines) {
  const run = ++typeRun;
  lines = (lines || []).filter(Boolean).map(l => translate(l));
  if (!lines.length) return;
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) { el.textContent = lines[0]; return; }
  let i = 0, n = 0, deleting = false;
  const step = () => {
    if (run !== typeRun) return; // neuer Bildschirm – alter Effekt endet
    const s = lines[i % lines.length];
    if (!deleting) {
      n++;
      el.textContent = s.slice(0, n);
      if (n >= s.length) {
        if (lines.length === 1) return; // einziger Slogan bleibt stehen
        deleting = true;
        return setTimeout(step, 5200);
      }
      return setTimeout(step, 45 + Math.random() * 70);
    }
    n--;
    el.textContent = s.slice(0, n);
    if (n <= 0) { deleting = false; i++; return setTimeout(step, 900); }
    setTimeout(step, 22);
  };
  setTimeout(step, 600);
}

function renderConnect() {
  const url = h('input', { class: 'input', placeholder: 'Server-Adresse', value: S.server || '', autocomplete: 'off', spellcheck: 'false' });
  const err = h('div', { class: 'error' });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('server'), 'Verbinden');
  if (!url.value && isExtension) {
    const acc = (globalThis.browser || {}).lumenAccount;
    if (acc && acc.homeServer) acc.homeServer().then(v => { if (v && !url.value) url.value = v; }).catch(() => {});
  }
  const form = h('form', { class: 'stack' },
    field('Adresse deines Homeservers', url),
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    busy(btn, true, 'Verbinde …');
    try {
      const base = normalizeServerUrl(url.value);
      api.demo = null;
      api.base = base;
      const st = await api.status();
      if (st.app !== 'nachttresor') throw new ApiError('Unter dieser Adresse läuft kein ' + APP_NAME + '-Server.');
      S.server = base;
      S.local = false;
      await settings.set('server', base);
      S.screen = st.setupRequired ? 'setup' : 'login';
      render();
    } catch (ex) {
      err.textContent = ex.message;
      busy(btn, false);
    }
  };
  return authLayout(
    brand(APP_TAGLINE),
    h('h1', null, 'Mit dem Homeserver verbinden'),
    h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' }, 'Gib die Adresse ein, unter der ' + APP_NAME + ' auf deinem Homeserver läuft.'),
    form,
    h('div', { class: 'stack', style: 'margin-top:14px' },
      h('div', { class: 'notice' }, icon('info'), h('span', null,
        'Der Server ist nur in deinem Heimnetz erreichbar. Deine Einträge werden auf diesem Gerät verschlüsselt, bevor sie gesendet werden.')),
      isExtension ? h('button', { class: 'btn btn-block', onclick: e => connectDesktop(e.currentTarget) }, icon('monitor'), 'Mit Lunera Vault auf diesem PC verbinden') : null,
      h('button', { class: 'btn btn-block', onclick: () => startLocal() }, icon('vault'), 'Nur lokal verwenden (ohne Server)'))
  );
}

// Lokaler Modus: Tresor wird verschlüsselt auf diesem Gerät gespeichert (Desktop: im App-Profil, Erweiterung: chrome.storage).
// Es gibt genau einen lokalen Tresor pro App – die App selbst und die verbundene Browser-Erweiterung teilen ihn.
// Desktop-App: nur aus der wirklich gelesenen Datei aufbauen. Ist sie nicht lesbar, wird nichts gebaut (und nichts
// zwischengespeichert) – sonst sähe es aus, als gäbe es keine Konten („Tresor einrichten“), und ein neues Konto würde
// die echten Daten überschreiben. Ein bisheriger Tresor bleibt dann unverändert bestehen.
let localBackendCache = null;
async function makeLocalBackend(fresh = false) {
  if (localBackendCache && !fresh) return localBackendCache;
  if (host && !storeReady()) {
    for (let i = 0; i < 2 && !storeReady(); i++) await reloadSettings();
    if (!storeReady()) throw new DataUnavailableError();
  }
  const saved = await settings.get('localVault', null);
  localBackendCache = new LocalBackend(saved, async data => {
    const merged = await settings.set('localVault', data);
    return merged && merged.localVault;
  });
  return localBackendCache;
}

// Konto auf diesem PC, das der Lunera-Browser bereits entsperrt hat (Format v2): Das Add-in liest Kopf und verschlüsselte
// Einträge über den Browser und speichert auch über ihn. Läuft Lunera Vault als Programm, schreibt es selbst, damit sein
// eigener Stand aktuell bleibt. Antwortet es nicht, schreibt doch der Browser.
const OTHER_ACCOUNT = 'Im Browser ist jetzt ein anderes Konto angemeldet. Speichern geht erst wieder mit dem bisherigen Konto.';
class BrowserLocalBackend extends LocalBackend {
  handle(method, path, body, token) {
    if (method === 'GET' && path === '/api/items') return vaultQueue(() => this.fresh(token));
    if (!/^(PUT \/api\/items\/|DELETE \/api\/items\/|POST \/api\/items\/batch$)/.test(method + ' ' + path)) return super.handle(method, path, body, token);
    return vaultQueue(() => this.forward(method, path, body, token));
  }
  async fresh(token) {
    const u = this.user(token), list = await inBrowser.localItems().catch(() => null);
    if (list) {
      u.items = {};
      for (const it of list) u.items[it.id] = { data: it.data, updatedAt: it.updatedAt || null };
    }
    return { items: Object.entries(u.items).map(([id, v]) => ({ id, ...v })) };
  }
  async forward(method, path, body, token) {
    const u = this.user(token), one = method === 'POST' ? '' : decodeURIComponent(path.split('/').pop());
    const put = (method === 'PUT' ? [{ id: one, data: body.data }] : method === 'POST' ? body.put || [] : []).map(p => ({ id: p.id, data: p.data }));
    const del = (method === 'DELETE' ? [one] : method === 'POST' ? body.delete || [] : []).map(String);
    let at = null;
    // Der Browser schreibt in das Konto, das dort gerade angemeldet ist: nie Einträge dieses Kontos in ein anderes
    const now = await fetchFromBrowser();
    if (now && now.state === 'ok' && !(now.sess.local && now.sess.user.username === u.username)) throw new ApiError(OTHER_ACCOUNT, 409);
    let own = await inBrowser.saveLocalItems(put, del, false);
    if (!own) {
      const d = await this.viaProgram(method, path, body, u.username);
      if (d) at = d.updatedAt && typeof d.updatedAt === 'object' ? d.updatedAt : { [one]: d.updatedAt };
      else own = await inBrowser.saveLocalItems(put, del, true);
    }
    if (own && own.error) throw new ApiError(own.error, 503, own);
    if (!at) at = (own && own.updatedAt) || {};
    for (const p of put) u.items[p.id] = { data: p.data, updatedAt: at[p.id] || new Date().toISOString() };
    for (const id of del) delete u.items[id];
    return one ? { id: one, updatedAt: (u.items[one] && u.items[one].updatedAt) || null, ok: true } : { updatedAt: at };
  }
  reload(name) {
    return vaultQueue(async () => {
      const list = await (globalThis.browser || globalThis.chrome).lumenAccount.localItems();
      if (!list || !this.users[name]) return;
      const items = {};
      for (const it of list) items[it.id] = { data: it.data, updatedAt: it.updatedAt || null };
      this.users[name].items = items;
    });
  }
  // null: das Programm ist gesperrt, mit einem anderen Konto offen oder antwortet nicht
  async viaProgram(method, path, body, name) {
    try {
      const r = await fetchLumenSessionAt(DESKTOP_URL, 4000, false);
      if (r.state !== 'ok' || r.sess.user.username !== name) return null;
      const res = await fetch(DESKTOP_URL + path, {
        method, cache: 'no-store', signal: AbortSignal.timeout(8000),
        headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + r.sess.token },
        body: body ? JSON.stringify(body) : undefined
      });
      return res.ok ? (await res.json()) || {} : null;
    } catch { return null; }
  }
}
async function makeBrowserLocalBackend(sess) {
  const host = (globalThis.browser || globalThis.chrome || {}).lumenAccount;
  const list = (host && host.localItems && await host.localItems()) || [];
  const meta = sess.meta || {};
  const items = {};
  for (const it of list) items[it.id] = { data: it.data, updatedAt: it.updatedAt || null };
  const name = sess.user.username;
  const users = { [name]: { username: name, role: sess.user.role || 'admin', salt: meta.salt, iterations: meta.iterations, authHash: '', protectedKey: meta.protectedKey, totp: null, items } };
  return new BrowserLocalBackend({ users, invites: {} }, async () => { throw new Error('nur Einträge'); });
}

// Stand neu aus der Datei übernehmen, laufende Sitzungen (App und Erweiterung) behalten. Nur nach erfolgreichem Einlesen.
// Dasselbe Objekt bleibt bestehen, damit keine Anfrage mehr auf einem veralteten Stand speichert.
function rebuildLocalBackend() {
  return vaultQueue(async () => {
    const cur = localBackendCache;
    if (!cur) return makeLocalBackend(true);
    cur.adopt((await settings.get('localVault', null)) || {});
    cur.good = cur.snapshot();
    return cur;
  });
}

// Lunera-Daten nicht lesbar: eigener Hinweis statt Einrichtung oder „Nur lokal verwenden“
const isDataError = ex => !!(ex && ex.dataUnavailable);
function showDataError() {
  if (S.vaultKey) { toast('Lunera-Daten konnten gerade nicht gelesen werden – es wurde nichts verändert.', true); return; }
  S.screen = 'dataerror';
  render();
}
function renderDataError() {
  const retry = h('button', { class: 'btn btn-primary btn-block', type: 'button' }, icon('refresh'), 'Erneut versuchen');
  retry.onclick = async () => {
    busy(retry, true, 'Lese Daten …');
    if (await reloadSettings() && storeReady()) { location.reload(); return; }
    busy(retry, false);
    toast('Die Lunera-Daten sind weiterhin nicht lesbar.', true);
  };
  const backups = host ? h('button', {
    class: 'btn btn-block', type: 'button',
    onclick: async () => { try { await hostCall('openbackups'); } catch { toast('Der Ordner mit den Sicherungen ließ sich nicht öffnen.', true); } }
  }, icon('folder'), 'Sicherungen anzeigen') : null;
  return authLayout(
    brand(APP_TAGLINE),
    h('h1', null, 'Deine Lunera-Daten konnten nicht gelesen werden.'),
    h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' },
      'Es wurde nichts verändert. Die Datei ist vermutlich gerade gesperrt (z. B. durch einen Virenscanner oder eine andere Lunera-App). Bitte versuche es gleich noch einmal.'),
    h('div', { class: 'stack' }, retry, backups));
}
addEventListener('unhandledrejection', e => {
  const r = e.reason;
  if (isDataError(r)) { e.preventDefault(); showDataError(); }
  else if (r && r.saveFailed) { e.preventDefault(); toast(r.message || 'Nicht gespeichert – bitte erneut versuchen.', true); }
});
addEventListener('lumen-store-recovered', () => {
  setTimeout(() => toast('Die Lunera-Daten waren beschädigt und wurden aus einer Sicherung wiederhergestellt.', true), 600);
});

// Desktop-App: Anfragen der Browser-Erweiterung beantworten (kommen über das Programmfenster)
if (host) {
  host.addEventListener('message', async e => {
    if (typeof e.data !== 'string' || !e.data.startsWith('bridge:')) return;
    const sep = e.data.indexOf(':', 7);
    const id = e.data.slice(7, sep);
    let status = 200, data = null;
    try {
      const req = JSON.parse(utf8b64(e.data.slice(sep + 1)));
      if (req.path === '/api/lumen-session') { data = await sessionForExtension(); }
      else {
        const backend = await makeLocalBackend();
        data = await backend.handle(req.method, req.path, req.body, req.token || null);
      }
      if (req.method !== 'GET' && req.path.startsWith('/api/items')) refreshFromExtension();
    } catch (ex) {
      status = ex.status || 500;
      data = ex.data || { error: ex.message || 'Fehler' };
    }
    host.postMessage('bridge-reply:' + id + ':' + status + ':' + b64utf8(JSON.stringify(data === undefined ? null : data)));
  });
}

// Änderungen aus dem Lunera-Browser (Profilbild, Anzeigename, Farbe, neues Konto) sofort übernehmen
// (das Ereignis kommt nur, wenn die Datei erfolgreich neu eingelesen wurde)
addEventListener('lumen-store-changed', async () => {
  try {
    S.displayNames = await settings.get('displayNames', {});
    S.avatars = await settings.get('avatars', {});
    S.avatarColors = await settings.get('avatarColors', {});
    S.accounts = await settings.get('accounts', {});
    // Lokale Konten neu einlesen, laufende Sitzungen (App und Erweiterung) behalten
    if (localBackendCache) await rebuildLocalBackend();
  } catch (ex) { console.warn('lumen-store-changed', ex); return; }
  if (!S.editing && S.screen !== 'dataerror') render();
});

// Erweiterung (Add-in) automatisch mit dem Konto anmelden, das im Lunera-Browser angemeldet ist –
// nur solange der Browser läuft und dort jemand angemeldet ist (browser-session.dat, siehe LuneraVault.cs).
// Ist im Browser niemand angemeldet, wird die Anmeldung von Lunera Vault selbst weitergegeben (falls entsperrt).
// Früher musste dafür die Lunera-Vault-Oberfläche mit genau diesem Konto entsperrt sein (sonst „keine Sitzung“) –
// jetzt wird die Übergabe direkt geprüft, unabhängig davon, was im Lunera-Vault-Fenster gerade angezeigt wird.
const extTokens = {};   // lokale Konten: ein Token je Konto für die Erweiterung (statt bei jedem Öffnen ein neues)
// Öffnet der Schlüssel (Base64) einen Eintrag? Ohne Einträge lässt es sich nicht prüfen → ja.
async function keyFitsItems(items, b64) {
  const list = Object.entries(items || {}).filter(([, it]) => it && it.data);
  if (!list.length) return true;
  const pick = (list.find(([id]) => id !== GROUPS_ID) || list[0])[1];
  try { const k = await C.importVaultKey(b64); await C.decryptJson(k, pick.data); return true; } catch { return false; }
}
async function sessionForExtension() {
  let sess = null, source = 'browser';
  // Gemeinsame Anmeldung gerade nicht lesbar: 503 (vorübergehend) – nie „niemand angemeldet“ melden
  let st;
  try { st = await readShared(); } catch { const e = new Error('Anmeldung gerade nicht lesbar – bitte gleich erneut versuchen.'); e.status = 503; throw e; }
  sess = st.state === 'ok' ? st.sess : null;
  if (!sess || !sess.user || !sess.key) {
    if (!S.vaultKey || !S.user || S.offline || !S.meta) return { none: true };
    sess = { local: !!S.local, server: S.local ? null : S.server, token: api.token, user: S.user, key: await C.exportKey(S.vaultKey), meta: S.meta };
    source = 'lock';
  }
  if (sess.local) {
    // Lokale Konten liegen in Lunera Vault: die Erweiterung greift über die Brücke (DESKTOP_URL) darauf zu.
    // Immer den aktuellen Tresor aus der Datei nehmen (nie eine veraltete Zweitkopie); laufende Sitzungen behalten.
    // Klappt das Einlesen nicht, bleibt der bisherige Tresor (nie aus veralteten oder leeren Daten neu bauen)
    try {
      if (await reloadSettings()) await rebuildLocalBackend();
    } catch { /* dann der bisherige Stand */ }
    const backend = await makeLocalBackend();   // nicht lesbar und noch nie gelesen: DataUnavailableError (503)
    const name = sess.user.username;
    const acc = backend.users[name];
    if (!acc || !sess.meta || acc.salt !== sess.meta.salt || acc.protectedKey !== sess.meta.protectedKey) return { none: true };
    // Passt der Schlüssel wirklich zu den Einträgen? (veraltete Anmeldedatei, z. B. nach Neuanlage des Kontos)
    // Sonst den eigenen Schlüssel nehmen, falls Lunera Vault mit diesem Konto entsperrt ist – nie einen falschen weitergeben.
    if (!(await keyFitsItems(acc.items, sess.key))) {
      if (S.vaultKey && S.user && S.user.username === name && S.local) sess = { ...sess, key: await C.exportKey(S.vaultKey) };
      else return { none: true, error: 'Der Schlüssel der Anmeldung ist veraltet. Bitte melde dich einmal mit deinem Passwort im Lunera-Browser oder in Lunera Vault an.' };
    }
    let token = extTokens[name];
    if (!token || backend.sessions[token] !== name) { token = C.randomId(); extTokens[name] = token; }
    backend.resume(token, name);
    return { source, local: false, server: DESKTOP_URL, token, user: sess.user, key: sess.key, meta: sess.meta, shared: false };
  }
  if (!sess.server || !sess.token) return { none: true };
  // Server-Konto: dasselbe Token wie Browser/Lunera Vault („shared“ – die Erweiterung meldet es beim Sperren nicht ab)
  return { source, local: false, server: sess.server, token: sess.token, user: sess.user, key: sess.key, meta: sess.meta, shared: true };
}

// Server-Konto: Einträge anderer Geräte übernehmen, sobald man zur App zurückkehrt (und alle 2 Minuten im Vordergrund)
let lastServerRefresh = 0;
function refreshFromServer(force) {
  if (S.local || !S.vaultKey || S.offline || S.editing || isExtension) return;
  if (!force && Date.now() - lastServerRefresh < 20000) return;
  lastServerRefresh = Date.now();
  loadItems().then(() => { if (S.vaultKey && !S.editing) render(); }).catch(() => { /* nächstes Mal */ });
}
window.addEventListener('focus', () => refreshFromServer(false));
document.addEventListener('visibilitychange', () => { if (!document.hidden) refreshFromServer(false); });
setInterval(() => { if (!document.hidden) refreshFromServer(false); }, 120000);

// Hat die Erweiterung Einträge geändert, die App-Liste kurz danach neu laden
let extRefreshTimer = null;
function refreshFromExtension() {
  clearTimeout(extRefreshTimer);
  extRefreshTimer = setTimeout(async () => {
    if (!S.local || !S.vaultKey || S.offline) return;
    try { await loadItems(); if (!S.editing) render(); } catch { /* egal */ }
  }, 300);
}

async function startLocal(quiet) {
  try { api.demo = await makeLocalBackend(); }
  catch (ex) { if (isDataError(ex)) { showDataError(); return; } throw ex; }
  api.base = '';
  api.token = null;
  S.local = true;
  S.serverDown = false;
  await settings.set('mode', 'local');
  const st = await api.status();
  S.screen = st.setupRequired ? 'setup' : 'login';
  render();
  if (!quiet && st.setupRequired) toast('Lokaler Modus: Daten bleiben verschlüsselt auf diesem Gerät');
}

function renderSetup() {
  const user = h('input', { class: 'input', placeholder: 'Benutzername', autocomplete: 'username', spellcheck: 'false' });
  const pw = passwordInput({ placeholder: 'Master-Passwort' }, true);
  const pw2 = passwordInput({ placeholder: 'Master-Passwort wiederholen' });
  const ack = h('input', { type: 'checkbox' });
  const err = h('div', { class: 'error' });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('shield'), 'Tresor anlegen');
  const form = h('form', { class: 'stack' },
    field('Benutzername', user),
    field('Master-Passwort', pw.wrap, pw.meter),
    field('Master-Passwort wiederholen', pw2.wrap),
    h('label', { class: 'check' }, ack, h('span', { class: 'small' },
      'Ich weiß: Vergesse ich das Master-Passwort, sind die Daten verloren.')),
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    try {
      checkNewPassword(pw.inp.value, pw2.inp.value);
      if (!ack.checked) throw new Error('Bitte den Hinweis zum Master-Passwort bestätigen.');
      busy(btn, true, 'Schlüssel wird berechnet …');
      const username = user.value.toLowerCase().trim();
      await api.setup({ username, ...(await newAccountKeys(pw.inp.value)) });
      busy(btn, true, 'Anmelden …');
      await unlockOnline(username, pw.inp.value, null, btn);
      toast(S.newLocalAccount ? 'Konto angelegt' : S.local ? 'Tresor angelegt – gespeichert auf diesem Gerät' : 'Tresor angelegt – du bist Administrator');
      S.newLocalAccount = false;
    } catch (ex) {
      err.textContent = ex.message;
      busy(btn, false);
    }
  };
  const page = authLayout(
    brand(S.local ? 'Lokal' : 'Erster Start'),
    h('h1', null, S.newLocalAccount ? 'Neues Konto' : 'Tresor einrichten'),
    h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' },
      S.newLocalAccount ? 'Ein weiteres Konto auf diesem Gerät, mit eigenem Master-Passwort und eigenen Einträgen.'
        : S.local ? 'Deine Passwörter werden verschlüsselt nur auf diesem Gerät gespeichert.'
        : 'Du wirst Administrator und kannst später weitere Benutzer einladen.'),
    form,
    S.newLocalAccount ? h('div', { class: 'auth-links' },
      h('button', { class: 'link', type: 'button', onclick: () => { S.newLocalAccount = false; S.screen = 'login'; render(); } }, 'Zurück zur Anmeldung'))
      : h('div', { class: 'auth-links' },
        h('button', { class: 'link', type: 'button', onclick: retryLogin }, 'Ich habe schon ein Konto'),
        h('button', { class: 'link', type: 'button', onclick: () => (S.local ? leaveLocal() : (S.screen = 'connect', render())) }, S.local ? 'Mit Server verbinden' : 'Andere Adresse'))
  );
  page.classList.add('auth-tight'); // längstes Formular: kompakter, damit alles ohne Scrollen ins Fenster passt
  return page;
}

// „Ich habe schon ein Konto“: gespeicherte Daten neu einlesen und zur Anmeldung wechseln
async function retryLogin() {
  try {
    if (await reloadSettings()) await rebuildLocalBackend();
    else await makeLocalBackend();
    S.accounts = await settings.get('accounts', {});
    S.lastUser = await settings.get('lastUser', '');
    S.displayNames = await settings.get('displayNames', {});
    S.avatars = await settings.get('avatars', {});
    S.avatarColors = await settings.get('avatarColors', {});
  } catch (ex) { if (isDataError(ex)) { showDataError(); return; } throw ex; }
  if (S.local) {
    await startLocal(true);
    if (S.screen === 'setup') toast('Auf diesem Gerät ist noch kein Konto gespeichert.', true);
    return;
  }
  if (!S.server) { S.screen = 'connect'; render(); return; }
  await checkServer();
}

function checkNewPassword(a, b) {
  if (a.length < 10) throw new Error('Das Master-Passwort sollte mindestens 10 Zeichen haben.');
  if (C.passwordStrength(a).level < 2) throw new Error('Das Master-Passwort ist zu schwach.');
  if (a !== b) throw new Error('Die Passwörter stimmen nicht überein.');
}

async function newAccountKeys(password) {
  const salt = C.newSalt();
  const keys = await C.deriveKeys(password, salt, C.KDF_ITERATIONS);
  const vaultKey = await C.generateVaultKey();
  return { salt, iterations: C.KDF_ITERATIONS, authHash: keys.authHash, protectedKey: await C.wrapVaultKey(vaultKey, keys.encKey) };
}

// Zurück zur Auswahl Server/lokal. Der lokale Tresor bleibt gespeichert.
async function leaveLocal() {
  await lock();
  api.demo = null;
  S.local = false;
  api.base = S.server || '';
  await settings.set('mode', 'server');
  S.screen = 'connect';
  render();
}

// Konten, die auf diesem Gerät schon benutzt wurden – getrennt nach lokal und Server
function accountScope() { return S.local ? 'local' : (S.server || ''); }
function knownAccounts() { return (S.accounts && S.accounts[accountScope()]) || []; }
// Bekannte Konten speichern. Das Programmfenster vereinigt die Liste mit der Datei (der Lunera-Browser trägt dort
// ebenfalls Konten ein) – was bewusst entfernt wird, steht deshalb in „deleted“ („bereich|name“).
async function saveAccounts(removed = []) {
  const value = { ...(S.accounts || {}) };
  delete value.deleted;
  if (removed.length) value.deleted = removed;
  const merged = await settings.set('accounts', value);
  if (merged && merged.accounts && typeof merged.accounts === 'object') S.accounts = { ...merged.accounts };
}
async function rememberAccount(username) {
  S.accounts = S.accounts || {};
  const scope = accountScope();
  S.accounts[scope] = [username, ...(S.accounts[scope] || []).filter(u => u !== username)].slice(0, 8);
  S.lastUser = username;
  // Nur die Kontoliste – ein Speicherfehler darf die Anmeldung nicht verhindern
  try {
    await saveAccounts();
    await settings.set('lastUser', username);
  } catch (ex) { console.warn('rememberAccount', ex); }
}
async function forgetAccount(username) {
  const scope = accountScope();
  S.accounts[scope] = (S.accounts[scope] || []).filter(u => u !== username);
  if (S.lastUser === username) S.lastUser = S.accounts[scope][0] || '';
  try { await saveAccounts([scope + '|' + username]); }
  catch (ex) { toast(ex.message || 'Nicht gespeichert – bitte erneut versuchen.', true); }
  render();
}

// „Benutzer wechseln“: das aktuelle Konto bleibt angemeldet (geparkt), man kann sich zusätzlich mit einem anderen anmelden.
// Ein Klick auf das geparkte Konto in der Kontoauswahl führt ohne Passwort zurück.
function parkKey(username) { return accountScope() + '|' + username; }

async function switchUser() {
  if (S.vaultKey && S.user) {
    // Den lokalen Tresor selbst NICHT parken: beim Zurückwechseln wird er frisch aus der Datei gebaut
    // (ein geparkter, veralteter Stand würde neuere Änderungen überschreiben)
    S.parked[parkKey(S.user.username)] = {
      local: S.local, server: S.server, token: api.token, user: S.user, vaultKey: S.vaultKey,
      meta: S.meta, items: S.items, offline: S.offline, offlineSyncedAt: S.offlineSyncedAt, remember: S.remember,
      sharedToken: S.sharedToken, fromBrowser: S.fromBrowser, tokenPublished: S.tokenPublished, handoffToken: S.handoffToken
    };
  }
  // Die gemeinsame Anmeldung bleibt bestehen: „Benutzer wechseln“ ist kein Abmelden (Browser und Add-in bleiben angemeldet).
  // Die nächste ausdrückliche Anmeldung hier ersetzt sie.
  try {
    const st = await readShared();
    sharedSeen = st.state === 'ok' ? await sharedId(st.sess) : null;
    S.lockedIdentity = sharedSeen;
    sharedGap = !sharedSeen;
  } catch { S.lockedIdentity = sharedSeen; sharedGap = false; }
  S.sharedToken = false;
  S.fromBrowser = false;
  S.tokenPublished = false;
  S.handoffToken = null;
  api.token = null;
  S.vaultKey = null;
  S.items = [];
  S.trash = [];
  S.draft = null;
  S.user = null;
  S.meta = null;
  S.editing = null;
  S.failed = [];
  S.selectedId = null;
  S.pending2fa = null;
  S.remember = false;
  await session.clear();
  await clearRemembered();
  $overlay.innerHTML = '';
  toggleMenu(false);
  S.otherAccount = true;
  S.screen = 'login';
  render();
}

async function resumeParked(username) {
  const k = parkKey(username);
  const p = S.parked[k];
  if (!p) return false;
  let backend = null;
  if (p.local) {
    // Lokaler Tresor frisch aus der Datei; das Konto muss noch genau dasselbe sein (sonst Passwort verlangen)
    try { backend = await makeLocalBackend(); }
    catch (ex) { if (isDataError(ex)) { showDataError(); return false; } throw ex; }
    const acc = backend.users[p.user.username];
    if (!acc || !p.meta || acc.salt !== p.meta.salt || acc.protectedKey !== p.meta.protectedKey) {
      delete S.parked[k];
      S.otherAccount = false;
      S.lastUser = username;
      render();
      toast('Bitte erneut mit dem Master-Passwort anmelden.', true);
      return false;
    }
    backend.resume(p.token, p.user.username);
  }
  delete S.parked[k];
  S.local = p.local;
  S.server = p.server;
  api.demo = backend;
  api.base = p.local ? '' : p.server;
  api.token = p.token;
  S.user = p.user;
  S.vaultKey = p.vaultKey;
  S.meta = p.meta;
  S.items = p.items;
  S.offline = p.offline;
  S.offlineSyncedAt = p.offlineSyncedAt;
  S.remember = p.remember;
  S.sharedToken = !!p.sharedToken;
  S.fromBrowser = !!p.fromBrowser;
  S.tokenPublished = !!p.tokenPublished;
  S.handoffToken = p.handoffToken || null;
  S.lockedIdentity = null;
  S.lastActive = Date.now();
  S.lastUser = username;
  settings.set('lastUser', username).catch(() => {});   // beim nächsten Start ist dieses Konto vorausgewählt
  S.otherAccount = false;
  if (p.local) { try { S.items = (await decryptAll((await api.items()).items)); } catch { /* geparkter Stand */ } }
  // Ausdrücklich in der Kontoauswahl gewählt: gilt jetzt wieder für alle Lunera-Apps
  saveSession({ explicit: true, force: true }).catch(() => {});
  enterMain();
  return true;
}

function accountPicker(userInput) {
  const list = knownAccounts();
  if (!list.length) return null;
  const selected = S.otherAccount ? null : (list.includes(S.lastUser) ? S.lastUser : list[0]);
  if (selected) userInput.value = selected;
  const chip = (name, active, onClick, extra) => h('button', { class: 'acct' + (active ? ' active' : ''), type: 'button', onclick: onClick, title: name }, extra || userAvatar(name, 'sm'), h('span', extra ? { class: 'acct-label' } : null, extra ? name : accountLabel(name)));
  return h('div', { class: 'field' },
    h('label', null, 'Konto'),
    h('div', { class: 'accounts' },
      list.map(u => {
        const parked = !!S.parked[parkKey(u)];
        const c = chip(u, u === selected, () => {
          if (parked) { resumeParked(u).catch(ex => toast(errText(ex), true)); return; }
          S.otherAccount = false; S.lastUser = u; render();
        });
        if (parked) {
          c.classList.add('parked');
          c.title = 'Angemeldet';
          c.appendChild(h('span', { class: 'acct-on', title: 'Angemeldet' }));
        }
        if (u === selected) {
          c.appendChild(h('span', {
            class: 'acct-x', title: 'Von diesem Gerät entfernen', role: 'button',
            onclick: async e => { e.stopPropagation(); await forgetAccount(u); }
          }, icon('x')));
        }
        return c;
      }),
      chip('Anderes Konto', !selected, () => { S.otherAccount = true; render(); }, h('span', { class: 'avatar sm acct-plus' }, icon('plus')))));
}

function renderLogin() {
  const pending = S.pending2fa;
  const user = h('input', { class: 'input', placeholder: 'Benutzername', value: pending ? pending.username : (S.otherAccount ? '' : S.lastUser), autocomplete: 'username', spellcheck: 'false' });
  const picker = pending ? null : accountPicker(user);
  const showUserField = !pending && (!picker || S.otherAccount);
  const pw = passwordInput({ placeholder: 'Master-Passwort', autocomplete: 'current-password' });
  const code = h('input', { class: 'input mono', placeholder: '2FA-Code', inputmode: 'numeric', autocomplete: 'one-time-code', maxlength: '7', style: 'letter-spacing:4px;font-size:18px;text-align:center' });
  const err = h('div', { class: 'error' });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('lock'), pending ? 'Bestätigen' : 'Entsperren');
  // „Angemeldet bleiben“ – nur in der Desktop-App (Windows-Verschlüsselung), endet nach der Sperrzeit ohne Aktivität
  const rememberCb = h('input', { type: 'checkbox', checked: !!S.prefs.remember });
  const form = h('form', { class: 'stack' },
    picker,
    showUserField ? field('Benutzername', user) : null,
    pending ? null : field('Master-Passwort', pw.wrap),
    pending ? field('2FA-Code aus deiner Authenticator-App', code) : null,
    host && !pending ? h('label', { class: 'check' }, rememberCb, h('span', { class: 'small' }, 'Angemeldet bleiben')) : null,
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    if (host && !pending) {
      S.remember = rememberCb.checked;
      if (S.prefs.remember !== rememberCb.checked) { S.prefs.remember = rememberCb.checked; savePrefs(); }
      // Ohne „Angemeldet bleiben“ darf keine ältere gemerkte Sitzung (evtl. eines anderen Kontos) übrig bleiben
      if (!rememberCb.checked) await clearRemembered();
    }
    busy(btn, true, pending ? 'Prüfe Code …' : 'Schlüssel wird berechnet …');
    try {
      if (S.serverDown && !S.local) await unlockOffline(user.value, pw.inp.value);
      else await unlockOnline(pending ? pending.username : user.value, pending ? '' : pw.inp.value, code.value, btn);
    } catch (ex) {
      err.textContent = ex.message;
      busy(btn, false);
      if (ex.status === 0 && !S.local) { S.serverDown = true; render(); toast('Server nicht erreichbar – Offline-Kopie nutzen?', true); }
    }
  };
  const links = h('div', { class: 'auth-links' });
  if (pending) {
    append(links, [h('button', { class: 'link', type: 'button', onclick: () => { S.pending2fa = null; render(); } }, 'Zurück')]);
  } else {
    append(links, [
      S.local
        ? h('button', { class: 'link', type: 'button', onclick: () => { S.newLocalAccount = true; S.screen = 'setup'; render(); } }, 'Neues Konto anlegen')
        : h('button', { class: 'link', type: 'button', onclick: () => { S.screen = 'register'; render(); } }, 'Einladung einlösen'),
      S.local ? h('button', { class: 'link', type: 'button', onclick: leaveLocal }, 'Mit Server verbinden') : h('button', { class: 'link', type: 'button', onclick: () => { S.screen = 'connect'; render(); } }, 'Server ändern'),
      // Erweiterung: jederzeit mit der Lunera-App auf diesem PC verbinden
      isExtension && !isDesktopLink() ? h('button', { class: 'link', type: 'button', onclick: e => connectDesktop(e.currentTarget) }, 'Mit Lunera Vault auf diesem PC verbinden') : null
    ]);
  }
  setTimeout(() => (pending ? code : (user.value && !showUserField ? pw.inp : (user.value ? pw.inp : user))).focus(), 50);
  return authLayout(
    brand(S.local ? 'Lokal' : (S.server || '').replace(/^https?:\/\//, '')),
    h('h1', null, pending ? 'Zwei-Faktor-Bestätigung' : 'Tresor entsperren'),
    h('p', { class: 'muted', style: 'margin:0 0 18px' }, pending ? 'Öffne deine Authenticator-App und gib den 6-stelligen Code ein.' : 'Entsperre deinen Tresor mit dem Master-Passwort.'),
    S.serverDown && !S.local ? h('div', { class: 'notice warn', style: 'margin-bottom:14px' }, icon('offline'), h('span', null,
      isDesktopLink() ? 'Lunera Vault ist auf diesem PC nicht geöffnet. Starte die App und verbinde dich dann erneut.'
        : 'Homeserver nicht erreichbar. Falls auf diesem Gerät eine Offline-Kopie gespeichert ist, kannst du deine Einträge trotzdem lesen.',
      h('br'), h('button', { class: 'link', type: 'button', onclick: async () => { S.serverDown = false; await checkServer(); } }, 'Erneut verbinden'))) : null,
    form, links,
    S.local && !pending ? recoverLink(null, async (name, next) => {
      try { await unlockOnline(name, next, null); }
      catch (ex) { if (S.pending2fa) render(); else toast(errText(ex), true); }
    }) : null
  );
}

function renderRegister() {
  const user = h('input', { class: 'input', placeholder: 'Benutzername', autocomplete: 'username', spellcheck: 'false' });
  const code = h('input', { class: 'input mono', placeholder: 'Einladungscode', autocomplete: 'off', spellcheck: 'false', style: 'letter-spacing:2px;text-transform:uppercase' });
  const pw = passwordInput({ placeholder: 'Master-Passwort' }, true);
  const pw2 = passwordInput({ placeholder: 'Master-Passwort wiederholen' });
  const err = h('div', { class: 'error' });
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, icon('mail'), 'Konto anlegen');
  const form = h('form', { class: 'stack' },
    field('Benutzername', user), field('Einladungscode', code),
    field('Eigenes Master-Passwort', pw.wrap, pw.meter), field('Master-Passwort wiederholen', pw2.wrap),
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    try {
      checkNewPassword(pw.inp.value, pw2.inp.value);
      busy(btn, true, 'Schlüssel wird berechnet …');
      const username = user.value.toLowerCase().trim();
      await api.register({ username, inviteCode: code.value, ...(await newAccountKeys(pw.inp.value)) });
      busy(btn, true, 'Anmelden …');
      await unlockOnline(username, pw.inp.value, null, btn);
      toast('Konto angelegt');
    } catch (ex) {
      err.textContent = ex.message;
      busy(btn, false);
    }
  };
  return authLayout(
    brand('Einladung'),
    h('h1', null, 'Einladung einlösen'),
    h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' },
      'Dein Master-Passwort kennt nur du. Auch der Admin kann deine Einträge nicht sehen.'),
    form,
    h('div', { class: 'auth-links' }, h('button', { class: 'link', onclick: () => { S.screen = 'login'; render(); } }, 'Zurück zur Anmeldung'))
  );
}

// ================================================================= Hauptansicht

const NAV = [
  ['vault', 'vault', 'Alle Einträge'],
  ['favorites', 'star', 'Favoriten'],
  ['authenticator', 'clock', 'Authenticator'],
  ['generator', 'dice', 'Generator'],
  ['check', 'shield', 'Passwörter prüfen'],
  ['trash', 'trash', 'Papierkorb']
];

function go(view) {
  S.view = view;
  S.editing = null;
  if (view !== 'vault' && view !== 'favorites') S.selectedId = null;
  render();
}

// Darstellung im eigenen Programm. Im Browser kommen die Farben vom Browser.
const THEME_OPTS = [['system', 'Auto', 'monitor'], ['light', 'Hell', 'sun'], ['dark', 'Dunkel', 'moon']];

// Umschalter mit einer Fläche hinter der Auswahl, die sich mit Maus oder Finger ziehen lässt. Beim Loslassen rastet sie
// an der nächsten Option ein, erst dann wird gespeichert. onChange zeichnet meist die Ansicht neu: lastSeg merkt sich
// Stelle und Fokus, damit die Fläche dort weitergleitet.
let lastSeg = null;
function segmented(options, value, onChange, cls = '', label = '') {
  const thumb = h('i', { class: 'thumb', 'aria-hidden': 'true' });
  const btns = options.map(([v, text, ic]) => h('button', {
    class: value === v ? 'active' : '', type: 'button', role: 'radio', 'aria-checked': String(value === v),
    tabindex: value === v ? '0' : '-1', title: ic ? text : null, onclick: () => pick(v)
  }, ic ? icon(ic) : null, h('span', null, text)));
  const root = h('div', { class: 'segmented' + (cls ? ' ' + cls : ''), role: 'radiogroup', 'aria-label': label || null }, thumb, btns);
  const key = options.map(o => o[0]).join();
  let cur = Math.max(0, options.findIndex(o => o[0] === value)), at = null, drag = null, swallow = 0;
  if (!options.some(o => o[0] === value)) btns[0].tabIndex = 0;
  const box = b => ({ x: b.offsetLeft, y: b.offsetTop, w: b.offsetWidth, h: b.offsetHeight });
  const put = (r, anim) => {
    at = r;
    thumb.style.transition = anim ? '' : 'none';
    Object.assign(thumb.style, { width: r.w + 'px', height: r.h + 'px', transform: `translate(${r.x}px, ${r.y}px)` });
    if (!anim) void thumb.offsetWidth;
  };
  const pick = v => {
    const i = options.findIndex(o => o[0] === v);
    if (i === cur && value === v) { put(box(btns[i]), true); return; }
    lastSeg = { key, at, focus: root.contains(document.activeElement), time: Date.now() };
    cur = i; value = v;
    btns.forEach((b, n) => { b.classList.toggle('active', n === i); b.setAttribute('aria-checked', String(n === i)); b.tabIndex = n === i ? 0 : -1; });
    put(box(btns[i]), true);
    onChange(v);
  };
  new ResizeObserver(() => {
    if (!btns[cur].offsetWidth || drag) return;
    const from = !at && lastSeg && lastSeg.key === key && Date.now() - lastSeg.time < 600 ? lastSeg : null;
    if (from) {
      lastSeg = null;
      if (from.at) put(from.at, false);
      if (from.focus) btns[cur].focus({ preventScroll: true });
    }
    put(box(btns[cur]), !!from);
  }).observe(root);
  root.addEventListener('keydown', e => {
    const d = { ArrowRight: 1, ArrowDown: 1, ArrowLeft: -1, ArrowUp: -1 }[e.key];
    if (!d) return;
    e.preventDefault();
    const i = (cur + d + options.length) % options.length;
    btns[i].focus();
    pick(options[i][0]);
  });
  root.addEventListener('click', e => { if (e.isTrusted && Date.now() < swallow) { swallow = 0; e.stopPropagation(); e.preventDefault(); } }, true);
  root.addEventListener('pointerdown', e => {
    if (e.button === 0 && at && btns[cur].contains(e.target)) drag = { x: e.clientX, y: e.clientY, from: at, id: e.pointerId, moved: false };
  });
  root.addEventListener('pointermove', e => {
    if (!drag || e.pointerId !== drag.id) return;
    const dx = e.clientX - drag.x, dy = e.clientY - drag.y;
    if (!drag.moved) {
      if (Math.hypot(dx, dy) < 4) return;
      drag.moved = true;
      root.classList.add('drag');
      try { root.setPointerCapture(e.pointerId); } catch { /* egal */ }
    }
    const all = btns.map(box), clamp = (v, k) => Math.max(Math.min(...all.map(r => r[k])), Math.min(Math.max(...all.map(r => r[k])), v));
    put({ ...drag.from, x: clamp(drag.from.x + dx, 'x'), y: clamp(drag.from.y + dy, 'y') }, false);
  });
  const end = e => {
    if (!drag || e.pointerId !== drag.id) return;
    const d = drag;
    drag = null;
    root.classList.remove('drag');
    if (!d.moved) return;
    swallow = Date.now() + 400;
    if (e.type === 'pointercancel') { put(box(btns[cur]), true); return; }
    const far = b => { const r = box(b); return Math.hypot(r.x + r.w / 2 - at.x - at.w / 2, r.y + r.h / 2 - at.y - at.h / 2); };
    const best = btns.reduce((a, b) => (far(b) < far(a) ? b : a));
    pick(options[btns.indexOf(best)][0]);
  };
  root.addEventListener('pointerup', end);
  root.addEventListener('pointercancel', end);
  return root;
}
const themeSwitch = done => segmented(THEME_OPTS, S.prefs.theme, async v => { S.prefs.theme = v; applyTheme(); await savePrefs(); render(); if (done) done(); }, 'theme-seg', 'Erscheinungsbild');

function renderSidebar() {
  const count = { vault: S.items.length, favorites: S.items.filter(i => i.favorite).length, authenticator: S.items.filter(i => i.totp).length, trash: S.trash.length || undefined };
  const navBtn = (id, ic, label) => h('button', { class: 'nav-item' + (S.view === id ? ' active' : ''), title: label, onclick: () => go(id) },
    icon(ic), h('span', null, label), count[id] !== undefined ? h('span', { class: 'count', 'data-count': id }, count[id]) : null);
  return h('aside', { class: 'sidebar glass' },
    h('div', { class: 'sidebar-head' },
      h('button', { class: 'logo-link', type: 'button', title: 'Zum Hauptmenü', onclick: logoClick },
        brand(S.offline ? 'Offline – nur lesen' : S.local ? 'Nur lokal' : isDesktopLink() ? 'Auf diesem PC' : 'Heimnetz')),
      helpButton()),
    h('nav', { class: 'nav' },
      NAV.map(n => navBtn(...n)),
      h('div', { class: 'nav-sep' }),
      S.user.role === 'admin' && !S.offline && !S.local ? navBtn('admin', 'users', 'Benutzer') : null,
      navBtn('settings', 'settings', 'Einstellungen')),
    h('div', { class: 'sidebar-foot' },
      h('div', { class: 'me' },
        profileButton('sm'),
        h('div', { class: 'who' }, h('b', null, displayName(S.user.username)), h('span', null, whoLine())),
        h('button', { class: 'icon-btn', title: 'Sperren', onclick: () => lock('Tresor gesperrt') }, icon('lock'))))
  );
}

function renderTopbar() {
  const titles = { vault: 'Tresor', favorites: 'Favoriten', authenticator: 'Authenticator', generator: 'Generator', settings: 'Einstellungen', admin: 'Benutzer', check: 'Passwörter prüfen', trash: 'Papierkorb', help: 'Hilfe' };
  return h('header', { class: 'topbar' },
    h('button', { class: 'round glass burger', title: 'Menü', 'aria-label': 'Menü', onclick: toggleMenu }, h('span'), h('span'), h('span')),
    h('button', { class: 'title logo-link', type: 'button', title: 'Zum Hauptmenü', onclick: logoClick },
      logo(),
      h('div', null, h('b', { class: 'brand-name' }, APP_NAME), h('span', null,
        (titles[S.view] || '') + (S.offline ? ' · offline' : S.local ? ' · lokal' : '')))),
    h('button', { class: 'round glass', title: 'Sperren', onclick: () => lock('Tresor gesperrt') }, icon('lock')));
}

// Runder „?“-Button oben: öffnet die Hilfe
function helpButton(extra = '') {
  return h('button', {
    class: 'round glass help-btn ' + extra, title: 'Hilfe', 'aria-label': 'Hilfe',
    onclick: () => { toggleMenu(false); go('help'); }
  }, h('span', { class: 'qmark', 'aria-hidden': 'true' }, '?'));
}

// Nur im eigenen Lunera-Programmfenster verfügbar (nicht in der Browser-Erweiterung)
function isDesktopApp() { return !!host; }

function createShortcut() {
  if (!isDesktopApp()) return;
  const onReply = e => {
    if (typeof e.data !== 'string' || !e.data.startsWith('shortcut:')) return;
    window.chrome.webview.removeEventListener('message', onReply);
    if (e.data === 'shortcut:ok') toast('Verknüpfung auf dem Desktop erstellt');
    else toast('Verknüpfung konnte nicht erstellt werden', true);
  };
  window.chrome.webview.addEventListener('message', onReply);
  window.chrome.webview.postMessage('shortcut');
}

// Add-in: dieselbe App als normalen Tab der Erweiterung öffnen (?mode=tab).
// Der Tab meldet sich genauso automatisch an wie das Add-in-Fenster.
async function openExtensionTab(view) {
  const url = chrome.runtime.getURL('app/index.html') + '?mode=tab' + (view ? '&view=' + view : '');
  try {
    if (!chrome.tabs || !chrome.tabs.create) throw new Error('keine Tabs');
    await chrome.tabs.create({ url });
  } catch {
    // z. B. im Lunera-Browser: neues Fenster anfordern, der Browser öffnet es als Tab
    window.open(url, '_blank');
  }
  window.close();
}

function toggleMenu(force) {
  const open = typeof force === 'boolean' ? force : !document.body.classList.contains('menu-open');
  document.body.classList.toggle('menu-open', open);
}
addEventListener('keydown', e => { if (e.key === 'Escape') toggleMenu(false); });

function renderDrawer() {
  const count = { vault: S.items.length, favorites: S.items.filter(i => i.favorite).length, authenticator: S.items.filter(i => i.totp).length, trash: S.trash.length || undefined };
  const item = (id, ic, label) => h('button', { class: 'nav-item' + (S.view === id ? ' active' : ''), onclick: () => { toggleMenu(false); go(id); } },
    icon(ic), h('span', null, label), count[id] !== undefined ? h('span', { class: 'count', 'data-count': id }, count[id]) : null);
  return h('div', { class: 'drawer-wrap' },
    h('div', { class: 'drawer-dim', onclick: () => toggleMenu(false) }),
    h('nav', { class: 'drawer glass', 'aria-label': 'Menü' },
      helpButton('drawer-help'),
      NAV.map(n => item(...n)),
      h('div', { class: 'nav-sep' }),
      S.user.role === 'admin' && !S.offline && !S.local ? item('admin', 'users', 'Benutzer') : null,
      item('settings', 'settings', 'Einstellungen'),
      isExtension ? null : h('button', { class: 'nav-item', onclick: () => { toggleMenu(false); switchUser(); } }, icon('users'), h('span', null, 'Benutzer wechseln')),
      isExtension && POPUP ? h('button', { class: 'nav-item', onclick: () => openExtensionTab() }, icon('external'), h('span', null, 'Im großen Fenster öffnen')) : null,
      h('div', { class: 'me' },
        profileButton('sm'),
        h('div', { class: 'who' }, h('b', null, displayName(S.user.username)), h('span', null, whoLine())),
        h('button', { class: 'icon-btn', title: 'Sperren', onclick: () => { toggleMenu(false); lock('Tresor gesperrt'); } }, icon('lock')))));
}

function renderMain() {
  const views = {
    vault: renderVault, favorites: renderVault, authenticator: renderAuthenticator,
    generator: renderGenerator, settings: renderSettings, admin: renderAdmin, check: renderCheck, trash: renderTrash, help: renderHelp
  };
  const content = h('main', { class: 'main' },
    S.offline ? h('div', { class: 'banner glass' }, icon('offline'),
      h('span', null, `Offline-Kopie vom ${fmtDate(S.offlineSyncedAt)} – nur lesen. Änderungen sind im Heimnetz möglich.`)) : null,
    (views[S.view] || renderVault)());
  const page = content.querySelector('.page');
  if (page) markPlace('main', page, S.view);
  if (COMPACT) return h('div', { class: 'shell' }, renderTopbar(), content, renderDrawer());
  return h('div', { class: 'shell' }, renderSidebar(), content);
}

function fmtDate(iso) {
  if (!iso) return '–';
  return new Date(iso).toLocaleString(locale(), { day: '2-digit', month: '2-digit', year: 'numeric', hour: '2-digit', minute: '2-digit' });
}

// ---------- Tresor-Liste und Details

function renderVault() {
  const hasDetail = !!(S.editing || S.selectedId);
  const wrap = h('div', { class: 'vault' + (hasDetail ? ' has-detail' : '') });
  const listPane = h('section', { class: 'pane glass list-pane' });
  const listBody = h('div', { class: 'pane-body' });
  listPane.addEventListener('contextmenu', listContextMenu);
  setupListDrop(listBody);
  const search = h('input', { class: 'input', placeholder: 'Suchen …', value: S.query, spellcheck: 'false', 'aria-label': 'Einträge durchsuchen' });
  const listKey = () => S.view + '\n' + S.query;
  search.addEventListener('input', () => { S.query = search.value; fillList(listBody); listBody.scrollTop = 0; markPlace('main', listBody, listKey()); });
  append(listPane, [
    h('div', { class: 'pane-head' },
      h('div', { class: 'row' },
        h('h2', { style: 'flex:1' }, S.view === 'favorites' ? 'Favoriten' : 'Tresor'),
        S.offline ? null : h('button', { class: 'btn btn-primary btn-sm', onclick: () => newEntry() }, icon('plus'), 'Neu')),
      h('div', { class: 'search' }, icon('search'), search),
      COMPACT ? segmented([['vault', 'Alle'], ['favorites', 'Favoriten', 'star']], S.view, go, 'list-seg') : null),
    listBody
  ]);
  fillList(listBody);
  markPlace('main', listBody, listKey());
  const detailPane = h('section', { class: 'pane glass detail-pane' });
  if (S.editing) append(detailPane, [renderEditor()]);
  else if (S.selectedId && S.items.find(i => i.id === S.selectedId)) append(detailPane, [renderDetail(S.items.find(i => i.id === S.selectedId))]);
  else append(detailPane, [h('div', { class: 'empty' }, h('div', null,
    h('div', { class: 'big' }, icon('key')),
    h('h3', null, S.items.length ? 'Eintrag auswählen' : 'Noch keine Einträge'),
    S.items.length ? h('p', { class: 'small', style: 'margin:6px 0 0' }, 'Wähle links einen Eintrag aus.') : S.offline ? null : emptyAction()))]);
  const detail = detailPane.querySelector('.detail');
  if (detail) markPlace('detail', detail, S.selectedId);
  append(wrap, [listPane, detailPane]);
  // Suchfeld nur am PC automatisch aktiv – auf dem Handy erst beim Antippen (sonst springt sofort die Tastatur auf)
  if (!COMPACT && !S.editing && !matchMedia('(pointer: coarse)').matches) setTimeout(() => { if (document.activeElement === document.body) search.focus(); }, 30);
  return wrap;
}

function itemRow(item) {
  const fill = POPUP && S.tab && isExtension && matchesTab(item)
    ? h('button', { class: 'btn btn-sm btn-primary item-fill', title: 'Auf der Seite ausfüllen', onclick: e => { e.stopPropagation(); autofill(item); } }, icon('wand'), 'Füllen')
    : null;
  // Stern: grau beim Überfahren (zum Favorisieren), gelb bei Favoriten – Klick schaltet um
  const star = S.offline || item.broken ? (item.favorite ? icon('star', 'filled star fav-static') : null) : h('button', {
    class: 'fav-btn' + (item.favorite ? ' on' : ''), type: 'button', 'data-fav': item.id,
    'aria-label': 'Favorit',
    onclick: async e => {
      e.stopPropagation();
      try { await toggleFavorite(item.id); } catch (ex) { toast(ex.message, true); }
    }
  }, icon('star', 'filled'));
  const open = () => { leaveEditor(); S.selectedId = item.id; render(); };
  const canDrag = !S.offline && !item.broken && !S.query;
  return h('div', {
    class: 'item' + (item.id === S.selectedId ? ' active' : ''), role: 'button', tabindex: '0',
    'data-item': item.id, 'data-in-group': item.group || '', draggable: canDrag ? 'true' : 'false',
    ondragstart: canDrag ? e => { e.dataTransfer.setData(ITEM_TYPE, item.id); e.dataTransfer.effectAllowed = 'move'; e.currentTarget.classList.add('dragging'); } : null,
    ondragend: e => { e.currentTarget.classList.remove('dragging'); clearDropMarks(); },
    onclick: open, onkeydown: e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); open(); } }
  },
  siteIcon(item),
  h('div', { class: 'meta' }, h('b', null, item.name), h('span', null, item.username || hostOf(item.url) || ' ')),
  star,
  fill);
}

// ---------- Rechtsklick-Menü
let ctxMenu = null;
function closeContextMenu() { if (ctxMenu) { ctxMenu.remove(); ctxMenu = null; } }
function contextMenu(x, y, entries) {
  closeContextMenu();
  const m = h('div', { class: 'ctx-menu glass glass-strong', role: 'menu' },
    entries.filter(Boolean).map(([ic, label, fn, danger]) => h('button', {
      class: 'ctx-item' + (danger ? ' danger' : ''), type: 'button', role: 'menuitem',
      onclick: () => { closeContextMenu(); fn(); }
    }, icon(ic), h('span', null, label))));
  document.body.appendChild(m);
  const r = m.getBoundingClientRect();
  m.style.left = Math.max(6, Math.min(x, innerWidth - r.width - 6)) + 'px';
  m.style.top = Math.max(6, Math.min(y, innerHeight - r.height - 6)) + 'px';
  ctxMenu = m;
  const first = m.querySelector('button');
  if (first) first.focus();
}
addEventListener('mousedown', e => { if (ctxMenu && !ctxMenu.contains(e.target)) closeContextMenu(); }, true);
addEventListener('keydown', e => { if (e.key === 'Escape') closeContextMenu(); });
addEventListener('blur', closeContextMenu);
addEventListener('resize', closeContextMenu);

function newEntry(group = '') {
  S.editing = { ...EMPTY, url: S.tab && POPUP ? S.tab.url.split('?')[0] : '', favorite: S.view === 'favorites', group };
  S.selectedId = null;
  render();
}

// Kleiner Dialog für einen Gruppennamen (neu oder umbenennen)
function groupNameDialog(title, okLabel, initial = '') {
  return modal(close => {
    const inp = h('input', { class: 'input', value: initial, maxlength: '40', spellcheck: 'false', placeholder: 'Name der Gruppe' });
    const err = h('div', { class: 'error' });
    const form = h('form', { class: 'stack' },
      h('h2', null, title),
      field('Name der Gruppe', inp), err,
      h('div', { class: 'actions' },
        h('button', { class: 'btn', type: 'button', onclick: () => close(null) }, 'Abbrechen'),
        h('button', { class: 'btn btn-primary', type: 'submit' }, okLabel)));
    form.onsubmit = e => {
      e.preventDefault();
      const v = inp.value.trim();
      if (!v) { err.textContent = 'Bitte einen Namen eingeben.'; return; }
      if (v.toLowerCase() !== initial.toLowerCase() && allGroups().some(g => g.toLowerCase() === v.toLowerCase())) { err.textContent = 'Diese Gruppe gibt es schon.'; return; }
      close(v);
    };
    // Sofort ins Namensfeld (noch bevor getippt wird), danach zur Sicherheit noch einmal
    Promise.resolve().then(() => { inp.focus(); inp.select(); });
    setTimeout(() => { if (document.activeElement !== inp) inp.focus(); }, 60);
    return form;
  });
}

async function createGroup() {
  const name = await groupNameDialog('Neue Gruppe', 'Erstellen');
  if (!name) return;
  try { await saveGroups([...allGroups(), name]); S.collapsed[name] = false; render(); toast('Gruppe erstellt'); }
  catch (e) { toast(e.message, true); }
}

async function renameGroup(old) {
  const name = await groupNameDialog('Gruppe umbenennen', 'Speichern', old);
  if (!name || name === old) return;
  try {
    for (const it of S.items.filter(i => i.group === old)) await saveItem({ ...it, group: name });
    await saveGroups(allGroups().map(g => (g === old ? name : g)).filter(g => g !== old).concat(name));
    render();
  } catch (e) { toast(e.message, true); }
}

async function deleteGroup(name) {
  const n = S.items.filter(i => i.group === name).length;
  const ok = await confirmBox('Gruppe löschen', n ? 'Die Einträge der Gruppe bleiben erhalten und stehen danach ohne Gruppe in der Liste.' : 'Die leere Gruppe wird entfernt.', 'Löschen', true);
  if (!ok) return;
  try {
    for (const it of S.items.filter(i => i.group === name)) await saveItem({ ...it, group: '' });
    await saveGroups((S.groups || []).filter(g => g !== name));
    render();
  } catch (e) { toast(e.message, true); }
}

// Rechtsklick in „Alle Einträge“ oder „Favoriten“
function listContextMenu(e) {
  if (S.offline || (e.target.closest && e.target.closest('input, textarea'))) return;
  e.preventDefault();
  const header = e.target.closest && e.target.closest('[data-group]');
  const group = header ? header.getAttribute('data-group') : '';
  contextMenu(e.clientX, e.clientY, [
    ['folderPlus', 'Neue Gruppe erstellen', createGroup],
    ['plus', 'Neuen Eintrag erstellen', () => newEntry(group)],
    header ? ['edit', 'Gruppe umbenennen', () => renameGroup(group)] : null,
    header ? ['trash', 'Gruppe löschen', () => deleteGroup(group), true] : null
  ]);
}

// ---------- Drag & Drop: Einträge umsortieren und in Gruppen verschieben, Gruppen umsortieren
function clearDropMarks() {
  document.querySelectorAll('.drop-target, .drop-before, .drop-after').forEach(el => el.classList.remove('drop-target', 'drop-before', 'drop-after'));
}
const ITEM_TYPE = 'text/lumen-item', GROUP_TYPE = 'text/lumen-group';
const afterHalf = (el, e) => { const r = el.getBoundingClientRect(); return e.clientY > r.top + r.height / 2; };

// Eintrag an eine Stelle setzen: in Gruppe `group`, vor/hinter `refId` (ohne refId: ans Ende der Gruppe)
async function moveItem(id, group, refId, after) {
  const item = S.items.find(i => i.id === id);
  if (!item) return false;
  // nicht lesbare Eintraege nie mitspeichern: das ueberschriebe ihren verschluesselten Inhalt mit einem leeren Eintrag
  const siblings = S.items.filter(i => !i.broken && (i.group || '') === group && i.id !== id);
  let idx = siblings.length;
  if (refId) { const r = siblings.findIndex(i => i.id === refId); if (r >= 0) idx = r + (after ? 1 : 0); }
  siblings.splice(idx, 0, item);
  const changes = [];
  siblings.forEach((it, i) => {
    const order = (i + 1) * 10;
    const moved = it.id === id && (it.group || '') !== group;
    if (it.order !== order || moved) changes.push({ ...it, order, group: it.id === id ? group : (it.group || '') });
  });
  for (const c of changes) await saveItem(c);
  return changes.length > 0;
}

// Gruppe vor/hinter eine andere Gruppe setzen
async function moveGroup(name, refName, after) {
  const list = allGroups().filter(g => g !== name);
  let idx = list.indexOf(refName);
  idx = idx < 0 ? list.length : idx + (after ? 1 : 0);
  list.splice(idx, 0, name);
  await saveGroups(list);
}

function setupListDrop(body) {
  body.addEventListener('dragover', e => {
    const types = e.dataTransfer.types;
    const isItem = types.includes(ITEM_TYPE), isGroup = types.includes(GROUP_TYPE);
    if (!isItem && !isGroup) return;
    e.preventDefault();
    e.dataTransfer.dropEffect = 'move';
    clearDropMarks();
    const head = e.target.closest('[data-group]');
    const row = e.target.closest('.item[data-item]');
    if (isGroup) {
      if (head) head.classList.add(afterHalf(head, e) ? 'drop-after' : 'drop-before');
      return;
    }
    if (row) row.classList.add(afterHalf(row, e) ? 'drop-after' : 'drop-before');
    else (head || body).classList.add('drop-target');
  });
  body.addEventListener('dragleave', e => { if (!body.contains(e.relatedTarget)) clearDropMarks(); });
  body.addEventListener('drop', async e => {
    const itemId = e.dataTransfer.getData(ITEM_TYPE), groupName = e.dataTransfer.getData(GROUP_TYPE);
    clearDropMarks();
    if (!itemId && !groupName) return;
    e.preventDefault();
    const head = e.target.closest('[data-group]');
    const row = e.target.closest('.item[data-item]');
    try {
      if (groupName) {
        if (!head || head.getAttribute('data-group') === groupName) return;
        await moveGroup(groupName, head.getAttribute('data-group'), afterHalf(head, e));
        fillList(body);
        return;
      }
      const item = S.items.find(i => i.id === itemId);
      if (!item) return;
      let group, refId = null, after = false;
      if (row) { group = row.getAttribute('data-in-group') || ''; refId = row.getAttribute('data-item'); after = afterHalf(row, e); }
      else if (head) group = head.getAttribute('data-group');
      else group = '';   // freie Stelle: ohne Gruppe, ans Ende
      if (refId === itemId) return;
      const changedGroup = (item.group || '') !== group;
      if (!(await moveItem(itemId, group, refId, after))) return;
      if (group) S.collapsed[group] = false;
      fillList(body);
      if (changedGroup) toast(group ? 'In „' + group + '“ verschoben' : 'Ohne Gruppe');
    } catch (ex) { toast(ex.message, true); }
  });
}

function groupHeader(name, count) {
  const collapsed = !!S.collapsed[name];
  const canDrag = !S.offline && !S.query;
  return h('button', {
    class: 'group-head' + (collapsed ? ' collapsed' : ''), type: 'button', 'data-group': name,
    draggable: canDrag ? 'true' : 'false',
    ondragstart: canDrag ? e => { e.dataTransfer.setData(GROUP_TYPE, name); e.dataTransfer.effectAllowed = 'move'; e.currentTarget.classList.add('dragging'); } : null,
    ondragend: e => { e.currentTarget.classList.remove('dragging'); clearDropMarks(); },
    onclick: () => { S.collapsed[name] = !collapsed; fillList(document.querySelector('.list-pane .pane-body')); }
  }, icon('chevron', 'group-chev'), icon('folder'), h('span', { class: 'group-name' }, name), h('span', { class: 'count' }, String(count)));
}

function fillList(body) {
  if (!body) return;
  const list = filteredItems();
  body.replaceChildren();
  if (!S.query) append(body, [...S.failed.map(failedRow), S.draft ? draftRow() : null]);
  if (POPUP && S.tab && !S.query && S.view === 'vault') {
    const m = matchingItems();
    if (m.length) {
      append(body, [h('div', { class: 'section-label' }, 'Für ' + S.tab.host), m.map(itemRow), h('div', { class: 'section-label' }, 'Alle')]);
    }
  }
  const groups = S.query ? [] : allGroups();
  if (groups.length) {
    // Gruppiert: zuerst Einträge ohne Gruppe, dann jede Gruppe mit Überschrift (auf- und zuklappbar)
    const loose = list.filter(i => !i.group || !groups.includes(i.group));
    append(body, [loose.map(itemRow)]);
    for (const g of groups) {
      const inGroup = list.filter(i => i.group === g);
      const total = S.items.filter(i => i.group === g).length;
      if (S.view === 'favorites' && !inGroup.length && total) continue;   // Gruppe ohne Favoriten ausblenden
      append(body, [groupHeader(g, inGroup.length)]);
      if (!S.collapsed[g]) append(body, [inGroup.length ? inGroup.map(itemRow) : h('div', { class: 'group-empty small muted' }, 'Leer')]);
    }
    return;
  }
  if (!list.length && !S.query && S.view !== 'favorites') {
    // Leerer Tresor: Symbol von „Alle Einträge“ mittig, Text darunter
    append(body, [h('div', { class: 'empty', style: 'height:100%' }, h('div', null,
      h('div', { class: 'big' }, icon('vault')),
      h('p', { class: 'small', style: 'margin:0' }, 'Noch leer.'),
      COMPACT && !S.offline ? emptyAction() : null))]);
    return;
  }
  if (!list.length) {
    append(body, [h('p', { class: 'muted small', style: 'padding:14px 8px' }, S.query ? 'Keine Treffer.' : 'Markiere Einträge mit dem Stern als Favorit.')]);
    return;
  }
  append(body, [list.map(itemRow)]);
}

function frow(label, valueEl, ...actions) {
  return h('div', { class: 'frow' }, h('div', { class: 'fv' }, h('span', { class: 'label' }, label), valueEl), ...actions);
}

// Klick auf Bezeichnung oder Wert kopiert. Wer Text mit der Maus markiert, will nur den markierten Teil.
function copyRow(label, valueEl, fn, ...actions) {
  const row = frow(label, valueEl, ...actions, iconBtn('copy', 'Kopieren', fn));
  const fv = row.querySelector('.fv');
  fv.classList.add('copy');
  fv.title = 'Kopieren';
  fv.addEventListener('click', () => { if (!String(getSelection())) fn(); });
  return row;
}

function iconBtn(ic, title, fn) {
  return h('button', { class: 'icon-btn', title, onclick: fn }, icon(ic));
}

function renderDetail(item) {
  const pwVal = h('span', { class: 'val mono' }, '••••••••••••');
  let shown = false;
  const eye = iconBtn('eye', 'Anzeigen', () => {
    shown = !shown;
    pwVal.textContent = shown ? item.password : '••••••••••••';
    eye.replaceChildren(icon(shown ? 'eyeOff' : 'eye'));
  });
  const openUrl = () => {
    const u = /^[a-z]+:\/\//i.test(item.url) ? item.url : 'https://' + item.url;
    if (isExtension) chrome.tabs.create({ url: u }); else window.open(u, '_blank', 'noopener');
  };
  const back = COMPACT
    ? iconBtn('back', 'Zurück', () => { S.selectedId = null; render(); }) : null;
  const fav = h('button', {
    class: 'icon-btn' + (item.favorite ? ' on' : ''), 'aria-label': 'Favorit', disabled: S.offline,
    'data-fav-detail': item.id,
    onclick: async () => { try { await toggleFavorite(item.id); } catch (e) { toast(e.message, true); } }
  }, icon('star', item.favorite ? 'filled' : ''));

  const fields = h('div', { class: 'fields' },
    item.username ? copyRow('Benutzername', h('span', { class: 'val' }, item.username), () => copy(item.username, 'Benutzername kopiert')) : null,
    item.password ? copyRow('Passwort', pwVal, () => copy(item.password, 'Passwort kopiert', true), eye) : null,
    item.totp ? copyRow('2FA-Code', totpView(item.totp), async () => copy(await currentTotp(item.totp), '2FA-Code kopiert', true)) : null,
    item.url ? frow('Webseite', h('span', { class: 'val' }, item.url), iconBtn('external', 'Öffnen', openUrl)) : null,
    item.notes ? frow('Notizen', h('span', { class: 'val notes' }, item.notes)) : null
  );
  return h('div', { class: 'detail' },
    h('div', { class: 'detail-head' }, back, siteIcon(item),
      h('div', { class: 'title' }, h('h2', null, item.name), h('span', { class: 'small muted' }, 'Geändert: ' + fmtDate(item.updatedAt))),
      fav),
    item.broken ? h('div', { class: 'notice warn' }, icon('info'), 'Dieser Eintrag konnte nicht entschlüsselt werden.') : fields,
    item.broken ? null : historyBlock(item),
    h('div', { class: 'row wrap', style: 'margin-top:18px' },
      POPUP && isExtension && S.tab ? h('button', { class: 'btn btn-primary', onclick: () => autofill(item) }, icon('wand'), 'Auf Seite ausfüllen') : null,
      S.offline || item.broken ? null : h('button', { class: 'btn', onclick: () => { S.editing = { ...item }; render(); } }, icon('edit'), 'Bearbeiten'),
      h('div', { class: 'spacer' }),
      S.offline ? null : h('button', {
        class: 'btn btn-danger', onclick: async () => {
          if (!await confirmBox('Eintrag löschen?', item.broken ? `„${item.name}“ wird endgültig gelöscht.` : 'Der Eintrag bleibt 30 Tage im Papierkorb.', 'Löschen', true)) return;
          const gone = () => { S.selectedId = null; render(); toast('Eintrag gelöscht'); };
          try { await deleteItem(item); gone(); } catch (e) {
            if (!e.trashFull) { toast(e.message, true); return; }
            if (!await confirmBox('Der Papierkorb ist voll.', `„${item.name}“ wird endgültig gelöscht.`, 'Endgültig löschen', true)) return;
            try { await deleteItem(item, true); gone(); } catch (ex) { toast(ex.message, true); }
          }
        }
      }, icon('trash'), 'Löschen'))
  );
}

function renderEditor() {
  const d = S.editing;
  const isNew = !d.id;
  const inp = (key, attrs = {}) => {
    const el = h('input', { class: 'input', value: d[key] || '', spellcheck: 'false', autocomplete: 'off', ...attrs });
    el.addEventListener('input', () => { d[key] = el.value; });
    return el;
  };
  const pw = passwordInput({ value: d.password, placeholder: 'Passwort' }, true, () => [d.username, d.url, d.name]);
  pw.inp.addEventListener('input', () => { d.password = pw.inp.value; });
  const gen = h('button', { class: 'icon-btn', type: 'button', title: 'Sicheres Passwort erzeugen' }, icon('dice'));
  gen.onclick = () => {
    d.password = C.generatePassword(S.gen);
    pw.inp.value = d.password;
    pw.inp.type = 'text';
    pw.eye.replaceChildren(icon('eyeOff'));
    pw.inp.dispatchEvent(new Event('input', { bubbles: true }));
  };
  pw.wrap.querySelector('.input-actions').prepend(gen);
  const notes = h('textarea', { class: 'input', placeholder: 'Notizen' });
  notes.value = d.notes || '';
  notes.addEventListener('input', () => { d.notes = notes.value; });
  const fav = h('input', { type: 'checkbox', checked: d.favorite });
  fav.addEventListener('change', () => { d.favorite = fav.checked; });
  // Gruppe (optional)
  const groupList = allGroups();
  if (d.group && !groupList.includes(d.group)) groupList.push(d.group);
  const groupSel = h('select', { class: 'input' },
    h('option', { value: '' }, 'Keine Gruppe'),
    groupList.map(g => h('option', { value: g, selected: g === d.group, translate: 'no' }, g)));
  groupSel.addEventListener('change', () => { d.group = groupSel.value; });
  const err = h('div', { class: 'error' });
  const save = h('button', { class: 'btn btn-primary', type: 'submit' }, icon('check'), 'Speichern');
  const head = h('h2', null, isNew ? 'Neuer Eintrag' : 'Bearbeiten');
  let dropped = false;
  const name = inp('name', { placeholder: 'Name' });
  const form = h('form', { class: 'stack' },
    h('div', { class: 'editor-grid' },
      h('div', { class: 'full' }, field('Name', name)),
      field('Benutzername / E-Mail', inp('username', { placeholder: 'Benutzername / E-Mail' })),
      field('Webseite', inp('url', { placeholder: 'Webseite' })),
      h('div', { class: 'full' }, field('Passwort', pw.wrap, pw.meter)),
      h('div', { class: 'full' }, field('2FA-Schlüssel (optional)', inp('totp', { placeholder: '2FA-Schlüssel', class: 'input mono' }))),
      h('div', { class: 'full' }, field('Notizen', notes)),
      groupList.length ? h('div', { class: 'full' }, field('Gruppe', groupSel)) : null,
      h('label', { class: 'check full' }, fav, 'Favorit')),
    err,
    h('div', { class: 'row' },
      h('button', { class: 'btn', type: 'button', onclick: () => { dropped = true; if (!draftOf || draftOf === d) { clearDraft(); S.editing = null; } else leaveEditor(); render(); } }, 'Abbrechen'),
      h('div', { class: 'spacer' }), save));
  // Steht bis zum nächsten Versuch oben in der Liste. Der Entwurf eines anderen Eintrags wird nicht überschrieben
  const keepUnsaved = () => {
    S.failed.push(d);
    if (draftOf ? draftOf === d : !S.draft) keepDraft(d);
    if (!S.editing) render();
  };
  form.addEventListener('input', () => keepDraft(d));
  form.addEventListener('change', () => keepDraft(d));
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    if (saving.has(d)) return;
    saving.add(d);
    const key = S.vaultKey, sent = JSON.stringify(d), first = !d.id;
    busy(save, true, 'Wird gespeichert …');
    try {
      const item = await saveItem(d);
      const more = JSON.stringify(d) !== sent && !dropped && S.vaultKey === key;
      Object.assign(d, { id: item.id, order: item.order, history: item.history });
      toast(first ? 'Eintrag angelegt' : 'Gespeichert');
      if (more) {
        // Während des Speicherns weitergetippt: die Nachträge sind noch nicht gespeichert
        head.textContent = 'Bearbeiten';
        if (S.editing === d) { busy(save, false); keepDraft(d); } else keepUnsaved();
        return;
      }
      if (!draftOf || draftOf === d) clearDraft(); else S.draft = null;
      // Inzwischen schon beim nächsten Eintrag: der bleibt offen
      if (S.editing === d) {
        S.editing = null;
        S.selectedId = item.id;
      }
      if (!S.editing) render();
    } catch (ex) {
      err.textContent = ex.message;
      busy(save, false);
      if (S.editing !== d) {
        toast(ex.message, true);
        if (S.vaultKey && S.vaultKey === key) keepUnsaved();
      }
    } finally { saving.delete(d); }
  };
  setTimeout(() => name.focus(), 30);
  return h('div', { class: 'editor' },
    h('div', { class: 'detail-head' }, isNew ? null : siteIcon(d), h('div', { class: 'title' }, head)),
    form);
}

// ---------- Frühere Passwörter, Entwurf, Prüfung, Papierkorb

function secretRow(label, password) {
  const val = h('span', { class: 'val mono' }, '••••••••••••');
  let shown = false;
  const eye = iconBtn('eye', 'Anzeigen', () => {
    shown = !shown;
    val.textContent = shown ? password : '••••••••••••';
    eye.replaceChildren(icon(shown ? 'eyeOff' : 'eye'));
  });
  return copyRow(label, val, () => copy(password, 'Passwort kopiert', true), eye);
}

function historyBlock(item) {
  const list = Array.isArray(item.history) ? item.history : [];
  if (!list.length) return null;
  return h('details', { class: 'more' },
    h('summary', null, icon('chevron', 'chev'), h('span', null, 'Frühere Passwörter'), h('span', { class: 'count', translate: 'no' }, String(list.length))),
    h('div', { class: 'fields' }, list.map(x => secretRow(h('span', { translate: 'no' }, x.at ? fmtDate(x.at) : '–'), x.password))));
}

// Angefangener Eintrag: verschlüsselt im Arbeitsspeicher des Browsers, bis zum Sperren
const draftBox = isExtension && chrome.storage && chrome.storage.session;
const whoAmI = () => S.user.username + '@' + (S.local ? 'lumen-local:' : S.server || '');
const saving = new Set();
let draftSeq = 0, draftOf = null;
async function keepDraft(d) {
  if (!draftBox || !S.vaultKey) return;
  draftOf = d;
  const n = ++draftSeq;
  const draft = { at: Date.now(), who: whoAmI(), data: await C.encryptJson(S.vaultKey, d) };
  if (n === draftSeq) await draftBox.set({ draft }).catch(() => {});
}
function clearDraft() {
  draftSeq++;
  draftOf = null;
  S.draft = null;
  if (draftBox) draftBox.remove('draft').catch(() => {});
}
async function restoreDraft(offer = false) {
  if (!draftBox || S.editing || S.failed.includes(draftOf) || saving.has(draftOf)) return;
  try {
    const { draft } = await draftBox.get('draft');
    if (!draft || draft.who !== whoAmI()) return;
    const data = await C.decryptJson(S.vaultKey, draft.data);
    if (S.editing) return;
    // Eben erst angefangen: gleich weiter, sonst nur oben in der Liste anbieten
    if (!offer && POPUP && Date.now() - draft.at < 5 * 60000) S.editing = draftOf = data; else S.draft = data;
    render();
  } catch { /* nicht lesbar */ }
}
function leaveEditor() {
  const was = S.editing;
  S.editing = null;
  if (was) restoreDraft(true);
}
function draftRow() {
  return unsavedRow(S.draft, () => { S.editing = draftOf = S.draft; S.draft = null; }, clearDraft);
}
function failedRow(d) {
  const drop = () => { S.failed = S.failed.filter(x => x !== d); };
  return unsavedRow(d, () => {
    drop();
    // Ein anderer angefangener Eintrag wartet so lange ebenfalls in der Liste
    const other = S.editing && draftOf === S.editing ? S.editing : S.draft;
    if (other) S.failed.push(other);
    S.draft = null;
    S.editing = d;
    keepDraft(d);
  }, () => { drop(); if (draftOf === d) clearDraft(); });
}
function unsavedRow(d, take, discard) {
  const open = () => { take(); S.selectedId = null; render(); };
  return h('div', { class: 'item draft', role: 'button', tabindex: '0', onclick: open, onkeydown: e => { if (e.key === 'Enter') open(); } },
    h('div', { class: 'avatar letter' }, icon('edit')),
    h('div', { class: 'meta' }, h('b', null, d.name || hostOf(d.url) || '…'), h('span', { class: 'said' }, 'Angefangener Eintrag')),
    iconBtn('x', 'Verwerfen', e => { e.stopPropagation(); discard(); render(); }));
}

const openItem = id => { S.view = 'vault'; S.query = ''; leaveEditor(); S.selectedId = id; render(); };
const plainRow = (id, item, sub, ...actions) => h('div', { class: 'urow', 'data-place': id }, siteIcon(item, 'sm'),
  h('div', { class: 'who' }, h('b', { translate: 'no' }, item.name), h('span', null, sub)), actions);

// Rechnet nur hier auf dem Gerät
function renderCheck() {
  const list = S.items.filter(i => !i.broken && i.password);
  const weak = list.filter(i => C.passwordStrength(i.password, [i.username, i.url]).level === 1);
  const by = new Map();
  for (const i of list) by.set(i.password, [...(by.get(i.password) || []), i]);
  const reused = [...by.values()].filter(g => g.length > 1);
  const row = i => h('div', { class: 'urow click', role: 'button', tabindex: '0', onclick: () => openItem(i.id), onkeydown: e => { if (e.key === 'Enter') openItem(i.id); } },
    siteIcon(i, 'sm'), h('div', { class: 'who' }, h('b', { translate: 'no' }, i.name || hostOf(i.url) || i.username || '…'), h('span', { translate: 'no' }, i.username || hostOf(i.url))), icon('chevron'));
  const card = (title, n, rows) => h('div', { class: 'set-card glass' }, h('h3', null, h('span', null, title), h('span', { class: 'count', translate: 'no' }, numFmt(n))), h('div', { class: 'users' }, rows));
  return h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('div', null, h('h2', null, 'Passwörter prüfen'), h('p', { class: 'muted small' }, 'Wird nur auf diesem Gerät berechnet.'))),
    h('div', { class: 'settings' },
      weak.length ? card('Schwach', weak.length, weak.map(row)) : null,
      reused.length ? card('Mehrfach benutzt', reused.reduce((n, g) => n + g.length, 0), reused.map(g => h('div', { class: 'same' }, g.map(row)))) : null,
      weak.length || reused.length ? null : h('p', { class: 'muted' }, 'Keine schwachen oder mehrfach benutzten Passwörter.')));
}

function renderTrash() {
  const list = liveTrash(S.trash);
  const act = fn => async () => { try { await fn(); render(); } catch (e) { toast(e.message, true); } };
  const forever = (ids, text) => act(async () => {
    if (!await confirmBox('Endgültig löschen?', text, 'Endgültig löschen', true)) return;
    await dropTrash(ids);
  });
  return h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('div', { style: 'flex:1;min-width:0' }, h('h2', null, 'Papierkorb'), h('p', { class: 'muted small' }, 'Gelöschte Einträge bleiben hier 30 Tage.')),
      list.length && !S.offline ? h('button', { class: 'btn btn-sm btn-danger', onclick: forever(list.map(t => t.id), 'Alle Einträge im Papierkorb werden endgültig gelöscht.') }, icon('trash'), 'Papierkorb leeren') : null),
    h('div', { class: 'settings' }, list.length ? h('div', { class: 'set-card glass' }, h('div', { class: 'users' }, list.map(t => plainRow(t.id, t.data,
      h('span', { translate: 'no' }, fmtDate(t.at)),
      S.offline ? null : h('button', { class: 'btn btn-sm', onclick: act(async () => { await restoreItem(t); toast('Eintrag wiederhergestellt'); }) }, 'Wiederherstellen'),
      S.offline ? null : iconBtn('trash', 'Endgültig löschen', forever([t.id], 'Der Eintrag wird endgültig gelöscht.')))))) : h('p', { class: 'muted' }, 'Der Papierkorb ist leer.')));
}

// ---------- Authenticator

function renderAuthenticator() {
  const list = S.items.filter(i => i.totp);
  return h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('div', { style: 'flex:1;min-width:0' }, h('h2', null, 'Authenticator'),
      h('p', { class: 'muted small' }, 'Klick kopiert den Code.')),
      S.offline ? null : h('button', { class: 'round glass add-btn', title: '2FA-Code hinzufügen', 'aria-label': '2FA-Code hinzufügen', onclick: addTotpDialog }, icon('plus'))),
    list.length
      ? h('div', { class: 'cards' }, list.map(item => h('div', {
        class: 'card glass click', title: 'Code kopieren', 'data-place': item.id,
        onclick: async () => copy(await currentTotp(item.totp), `Code für ${item.name} kopiert`, true)
      },
      h('div', { class: 'row', style: 'margin-bottom:12px' }, siteIcon(item, 'sm'),
        h('div', { style: 'min-width:0' }, h('b', null, item.name), h('div', { class: 'small muted' }, item.username || ''))),
      totpView(item.totp, true))))
      : h('div', { class: 'empty' }, h('div', null,
        h('button', { class: 'big big-btn', title: '2FA-Code hinzufügen', disabled: S.offline, onclick: addTotpDialog },
          icon('clock')),
        h('h3', null, 'Noch keine 2FA-Codes'),
        h('p', { class: 'small' }, 'Tippe auf das Symbol oder auf + und füge den Schlüssel ein, den dir die Webseite bei der 2FA-Einrichtung zeigt.'))));
}

// 2FA-Code zu einem vorhandenen Account hinzufügen oder einen neuen Account nur für 2FA anlegen
async function addTotpDialog() {
  await modal(close => {
    const without = S.items.filter(i => !i.totp && !i.broken);
    const target = h('select', { class: 'input' },
      h('option', { value: '' }, '+  Neuer Account'),
      without.map(i => h('option', { value: i.id }, i.name + (i.username ? ' – ' + i.username : ''))));
    const name = h('input', { class: 'input', placeholder: 'Name', spellcheck: 'false' });
    const user = h('input', { class: 'input', placeholder: 'Benutzername / E-Mail', spellcheck: 'false' });
    const newFields = h('div', { class: 'stack-sm' }, field('Name', name), user);
    target.addEventListener('change', () => { newFields.style.display = target.value ? 'none' : ''; });
    const key = h('input', { class: 'input mono', placeholder: '2FA-Schlüssel', spellcheck: 'false', autocomplete: 'off' });
    const preview = h('div', { class: 'hint' }, 'Die Webseite zeigt den Schlüssel bei der 2FA-Einrichtung an, meist unter „Code manuell eingeben“ oder „QR-Code kann nicht gescannt werden“.');
    key.addEventListener('input', () => {
      const v = key.value.trim();
      if (!v) { preview.replaceChildren('Die Webseite zeigt den Schlüssel bei der 2FA-Einrichtung an, meist unter „Code manuell eingeben“ oder „QR-Code kann nicht gescannt werden“.'); return; }
      try { parseTotp(v); preview.replaceChildren(h('span', { class: 'small muted' }, 'Aktueller Code:'), totpView(v)); }
      catch { preview.replaceChildren(h('span', { class: 'error' }, 'Das sieht nicht wie ein gültiger 2FA-Schlüssel aus.')); }
    });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, icon('check'), 'Hinzufügen');
    const form = h('form', { class: 'stack' },
      h('h2', null, '2FA-Code hinzufügen'),
      field('Für welchen Account?', target),
      newFields,
      field('2FA-Schlüssel', key),
      preview, err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(false) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      err.textContent = '';
      try {
        const secret = key.value.trim();
        if (!secret) throw new Error('Bitte den 2FA-Schlüssel einfügen.');
        parseTotp(secret);
        busy(ok, true, 'Speichern …');
        let item;
        if (target.value) {
          item = await saveItem({ ...S.items.find(i => i.id === target.value), totp: secret });
        } else {
          let label = name.value.trim();
          if (!label && /^otpauth:/i.test(secret)) {
            try { const u = new URL(secret); label = u.searchParams.get('issuer') || decodeURIComponent(u.pathname.replace(/^\/+totp\//i, '')).split(':')[0]; } catch { /* egal */ }
          }
          item = await saveItem({ ...EMPTY, name: label || '2FA-Code', username: user.value.trim(), totp: secret });
        }
        close(true);
        render();
        toast(`2FA für ${item.name} hinzugefügt`);
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

// ---------- Generator

// Erzeugte Passwörter einen Tag lang verschlüsselt behalten, auch die auf Webseiten vorgeschlagenen (background.js)
async function noteGenerated(password) {
  if (!inBrowser || !S.vaultKey) return;
  const list = liveGenerated((await chrome.storage.local.get('generated')).generated);
  const data = await C.encryptJson(S.vaultKey, { password, host: S.tab ? S.tab.host.replace(/^www\./, '') : '' });
  await chrome.storage.local.set({ generated: [{ at: Date.now(), who: whoAmI(), data }, ...list].slice(0, 50) });
  const box = document.querySelector('.gen-last');
  if (box) fillGenerated(box);
}
async function fillGenerated(box) {
  if (!inBrowser) return;
  const list = liveGenerated((await chrome.storage.local.get('generated')).generated, whoAmI());
  const rows = [], seen = new Set();
  for (const g of list) {
    try {
      const d = await C.decryptJson(S.vaultKey, g.data);
      if (seen.has(d.password)) continue;
      seen.add(d.password);
      rows.push(secretRow(h('span', { translate: 'no' }, (d.host ? d.host + ' · ' : '') + fmtDate(g.at)), d.password));
    } catch { /* anderer Schlüssel */ }
  }
  box.replaceChildren();
  if (rows.length) append(box, [h('h3', null, 'Zuletzt erzeugt'), h('p', { class: 'muted small' }, 'Bleibt einen Tag lang hier.'), h('div', { class: 'fields' }, rows)]);
}

function renderGenerator() {
  const last = h('div', { class: 'gen-last stack-sm' });
  fillGenerated(last).catch(() => {});
  const g = S.gen;
  const out = h('div', { class: 'pw' });
  const meter = strengthMeter('');
  let current = '';
  const regen = () => {
    current = C.generatePassword(g);
    out.replaceChildren(...[...current].map(ch => /\d/.test(ch) ? h('span', { class: 'd' }, ch) : /[^a-zA-Z]/.test(ch) ? h('span', { class: 's' }, ch) : ch));
    meter.update(current);
  };
  const len = h('input', { type: 'range', min: '8', max: '64', value: String(g.length) });
  const lenLabel = h('b', null, g.length);
  len.addEventListener('input', () => { g.length = +len.value; lenLabel.textContent = g.length; regen(); });
  const toggle = (key, label) => {
    const cb = h('input', { type: 'checkbox', checked: g[key] });
    cb.addEventListener('change', () => { g[key] = cb.checked; if (!g.lower && !g.upper && !g.digits && !g.symbols) { g.lower = true; } regen(); });
    return h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, label)),
      h('label', { class: 'switch' }, cb, h('span', { class: 'track' }), h('span', { class: 'knob' })));
  };
  regen();
  return h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('div', null, h('h2', null, 'Passwort-Generator'), h('p', { class: 'muted small' }, 'Zufällig erzeugt auf diesem Gerät.'))),
    h('div', { class: 'stack', style: 'max-width:640px' },
      h('div', { class: 'gen-out' }, out,
        iconBtn('refresh', 'Neu erzeugen', regen),
        iconBtn('copy', 'Kopieren', () => { copy(current, 'Passwort kopiert', true); noteGenerated(current); })),
      meter.el,
      h('div', { class: 'set-card glass' },
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Länge')), lenLabel),
        len,
        toggle('upper', 'Großbuchstaben (A–Z)'),
        toggle('lower', 'Kleinbuchstaben (a–z)'),
        toggle('digits', 'Ziffern (2–9)'),
        toggle('symbols', 'Sonderzeichen (!#$%…)')),
      last));
}

// ---------- Hilfe

const MAC = /mac/i.test(navigator.platform);
const HELP = [
  ['sparkle', 'Erste Schritte', isExtension ? [
    ['Lunera Vault öffnest du mit', ' ', h('kbd', { translate: 'no' }, MAC ? '⌘ ⇧ L' : 'Ctrl + Shift + L'), '.'],
    'Das Schloss in Anmeldefeldern füllt gespeicherte Anmeldungen aus.',
    'Ein Klick auf das Logo bringt dich zurück zur Übersicht.'] : [
    'Nur lokal: Der Tresor liegt verschlüsselt nur auf diesem Gerät. Du brauchst keinen Server.',
    'Ein Klick auf das Logo bringt dich zurück zur Übersicht.']],
  ['key', 'Einträge', [
    'Mit „Neu“ legst du einen Eintrag an: Name, Benutzername, Passwort, Webseite und Notizen.',
    'Der Würfel im Passwortfeld erzeugt ein sicheres Passwort.',
    'Mit dem Stern markierst du Favoriten.',
    'Rechtsklick in der Liste: neue Gruppe oder neuer Eintrag. Einträge ziehst du mit der Maus in eine Gruppe.',
    'Gelöschte Einträge bleiben hier 30 Tage im Papierkorb. Frühere Passwörter stehen im Eintrag.']],
  ['clock', '2FA-Codes', [
    'Unter Authenticator fügst du mit + einen 2FA-Schlüssel hinzu. Lunera Vault zeigt dann die 6-stelligen Codes an.',
    'Den Schlüssel zeigt die Webseite bei der 2FA-Einrichtung, meist unter „Code manuell eingeben“.',
    'Ein Klick auf einen Code kopiert ihn.']],
  ['shield', 'Sicherheit', [
    'Alles wird auf deinem Gerät mit AES-256 verschlüsselt. Der Schlüssel entsteht aus deinem Master-Passwort.',
    isExtension ? 'Das Master-Passwort kann niemand wiederherstellen.' : 'Das Master-Passwort kann niemand wiederherstellen, auch kein Admin.',
    'Mit einem Wiederherstellungsschlüssel setzt du ein neues Master-Passwort. Du legst ihn in den Einstellungen an.',
    'Lunera Vault sperrt sich nach der eingestellten Zeit automatisch.',
    isExtension ? null : 'Die Offline-Kopie speichert den verschlüsselten Tresor auf dem Gerät, damit du ihn unterwegs lesen kannst. Sie ist nur durch das Master-Passwort geschützt.']],
  ['download', 'Import und Export', [
    'Exportiere deine Passwörter aus dem bisherigen Programm als CSV-Datei und lade sie unter Einstellungen hoch.',
    'Lösche die CSV-Datei danach – sie ist unverschlüsselt.',
    'Die verschlüsselte Sicherung hat ein eigenes Passwort. Ohne dieses Passwort lässt sie sich nicht öffnen.']],
  ['users', 'Konten und Profil', [
    'Über den Stift am Profilbild änderst du Bild, Anzeigename und Benutzername.',
    'Profilbild und Anzeigename werden nur auf diesem Gerät gespeichert.',
    isExtension ? null : 'Mit „Benutzer wechseln“ meldest du dich mit einem anderen Konto an.',
    isExtension ? null : 'Admins laden neue Benutzer ein, sehen aber nie deren Einträge.']],
  ['settings', 'Sprache und Schrift', [
    'Sprache und Schriftgröße stehen in den Einstellungen.',
    isExtension ? 'Die Farben kommen vom Lunera Browser.' : null]],
  ['info', 'Über Lunera Vault', [
    'Zero-Knowledge: AES-256-GCM, PBKDF2-SHA256 mit 600.000 Runden.',
    'Version ' + VERSION]]
];

function renderHelp() {
  // Immer nur ein Thema offen – so passt die ganze Hilfe ohne Scrollen auf eine Seite
  const list = h('div', { class: 'help-list' },
    HELP.map(([ic, title, lines], i) => {
      const d = h('details', { class: 'help glass', open: i === 0 },
        h('summary', null, icon(ic), h('span', null, title), icon('back', 'chev')),
        h('ul', null, lines.filter(Boolean).map(l => h('li', null, l))));
      d.addEventListener('toggle', () => { if (d.open) list.querySelectorAll('details[open]').forEach(o => { if (o !== d) o.open = false; }); });
      return d;
    }));
  return h('section', { class: 'page glass help-page' },
    h('div', { class: 'page-head' }, h('div', null, h('h2', null, 'Hilfe'), h('p', { class: 'muted small' }, 'Tippe auf ein Thema.'))),
    list);
}

// Sprachauswahl (Liste – Sprachnamen in der jeweiligen Sprache)
const LANGUAGES = [['auto', 'Automatisch'],
  ['de', 'Deutsch'], ['de-by', 'Deutsch – Bairisch'], ['de-sw', 'Deutsch – Schwäbisch'], ['de-sx', 'Deutsch – Sächsisch'],
  ['de-ks', 'Deutsch – Kölsch'], ['de-nd', 'Deutsch – Plattdüütsch'], ['de-ch', 'Deutsch – Schwiizerdütsch'],
  ['en', 'English'], ['zh', '中文'], ['es', 'Español'], ['fr', 'Français'], ['ja', '日本語'],
  ['ru', 'Русский'], ['nl', 'Nederlands'], ['pt', 'Português'], ['it', 'Italiano'], ['tr', 'Türkçe'], ['pl', 'Polski']];

// Sprachmenü (Anmeldeseite): gleiche Auswahl wie in den Einstellungen
function languageMenu(x, y) {
  const cur = S.prefs.lang || 'auto';
  contextMenu(x, y, LANGUAGES.map(([v, label]) => [v === cur ? 'check' : 'globe', label, async () => {
    S.prefs.lang = v;
    setLanguage(resolveLanguage(v, LUMEN_UI && LUMEN_UI.langs));
    applyTheme();
    await savePrefs();
    render();
  }]));
  if (ctxMenu) {
    ctxMenu.classList.add('lang-menu');
    ctxMenu.querySelectorAll('.ctx-item span').forEach((s, i) => { if (LANGUAGES[i][0] !== 'auto') s.setAttribute('translate', 'no'); });
  }
}

function languageSelect() {
  const sel = h('select', { class: 'input lang-select', 'aria-label': 'Sprache' },
    LANGUAGES.map(([v, label]) => h('option', { value: v, selected: (S.prefs.lang || 'auto') === v, translate: v === 'auto' ? null : 'no' }, label)));
  sel.addEventListener('change', async () => {
    S.prefs.lang = sel.value;
    setLanguage(resolveLanguage(sel.value, LUMEN_UI && LUMEN_UI.langs));
    applyTheme();
    await savePrefs();
    render();
  });
  return sel;
}

// Farbtöne im eigenen Programm (im Browser kommen die Farben vom Browser)
function tintPicker() {
  const p = S.prefs, mode = resolvedTheme();
  const persist = async () => { applyTheme(); await savePrefs(); render(); };
  const tintCard = (k, t, extra) => h('button', {
    class: 'lk-tint' + ((k === 'eigene' ? p.tint === 'eigene' : p.tint === k) ? ' active' : ''), type: 'button', 'data-k': k,
    onclick: async e => {
      if (extra && e.target === extra) return;
      p.tint = k;
      if (k === 'eigene') {
        // ohne neu zu zeichnen, sonst schließt sich der Farbwähler sofort wieder
        if (!p.tintColor) p.tintColor = extra.value;
        applyTheme(); savePrefs();
        tints.querySelectorAll('.lk-tint').forEach(b => b.classList.toggle('active', b === e.currentTarget));
        extra.click();
        return;
      }
      await persist();
    }
  }, h('span', { class: 'lk-tint-prev' }, tintPreview(t, mode).map(c => h('i', { style: 'background:' + c }))), h('b', null, t.label), extra || null);
  const ownPick = h('input', { type: 'color', class: 'lk-tint-pick', value: /^#[0-9a-f]{6}$/i.test(p.tintColor || '') ? p.tintColor : '#5b6bb0', title: 'Farbe wählen', 'aria-label': 'Farbe wählen' });
  ownPick.addEventListener('input', () => { p.tint = 'eigene'; p.tintColor = ownPick.value; applyTheme(); });
  ownPick.addEventListener('change', () => { p.tint = 'eigene'; p.tintColor = ownPick.value; persist(); });
  const tints = h('div', { class: 'lk-tints' },
    Object.entries(TINTS).map(([k, t]) => tintCard(k, t)),
    tintCard('eigene', hexTint(ownPick.value), ownPick));
  return tints;
}

// ---------- Einstellungen

function switchRow(title, desc, on, change) {
  const cb = h('input', { type: 'checkbox', checked: on });
  cb.addEventListener('change', () => change(cb.checked, cb));
  return h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, title), desc ? h('span', null, desc) : null),
    h('label', { class: 'switch' }, cb, h('span', { class: 'track' }), h('span', { class: 'knob' })));
}

// Sperren bei gesperrtem PC oder beim Schließen: entscheidet der Browser, deshalb liegt die Wahl auch dort
function lockSwitches() {
  const box = h('div', { class: 'set-more' });
  if (!inBrowser || !inBrowser.lockOptions) return null;
  inBrowser.lockOptions().then(o => {
    if (!o) return;
    const row = (key, title) => switchRow(title, null, !!o[key], async v => { o[key] = v; await inBrowser.setLockOptions({ screen: !!o.screen, close: !!o.close }).catch(() => {}); });
    append(box, [o.screen === null ? null : row('screen', 'Bei gesperrtem PC sperren'), row('close', 'Beim Schließen des Browsers sperren')]);
  }).catch(() => {});
  return box;
}

function neverCard() {
  const box = h('div', { class: 'set-card glass', hidden: true });
  if (!inBrowser) return null;
  const fill = async () => {
    const list = (await chrome.storage.local.get('neverSave')).neverSave || [];
    box.hidden = !list.length;
    box.replaceChildren();
    append(box, [h('h3', null, icon('globe'), 'Hier wird nie gefragt'),
      h('p', { class: 'muted small', style: 'margin:-6px 0 8px' }, 'Für diese Websites bietet Lunera Vault das Speichern nicht an.'),
      h('div', { class: 'users' }, list.map(site => h('div', { class: 'urow' }, h('div', { class: 'who' }, h('b', { translate: 'no' }, site)),
        iconBtn('x', 'Entfernen', async () => {
          const now = (await chrome.storage.local.get('neverSave')).neverSave || [];
          await chrome.storage.local.set({ neverSave: now.filter(x => x !== site) });
          fill();
        }))))]);
  };
  fill().catch(() => {});
  return box;
}

function renderSettings() {
  const autoLock = h('select', { class: 'input', style: 'width:auto' },
    [1, 5, 15, 30, 60, 0].map(m => h('option', { value: String(m), selected: S.prefs.autoLock === m }, m ? m + ' Min.' : 'Nie')));
  autoLock.addEventListener('change', async () => { S.prefs.autoLock = +autoLock.value; S.prefs.autoLockSet = true; await savePrefs(); toast('Gespeichert'); });

  const offlineCb = h('input', { type: 'checkbox', checked: S.prefs.offlineCache, disabled: S.local || S.offline });
  offlineCb.addEventListener('change', async () => {
    S.prefs.offlineCache = offlineCb.checked;
    await savePrefs();
    try { await writeOfflineCopy(); toast(offlineCb.checked ? 'Offline-Kopie gespeichert' : 'Offline-Kopie gelöscht'); } catch (e) { toast(e.message, true); }
  });

  const twoFa = S.user.twoFactor;

  return h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('h2', null, 'Einstellungen')),
    h('div', { class: 'settings' },
      h('div', { class: 'set-card glass' },
        h('h3', null, icon('users'), 'Konto'),
        h('div', { class: 'account-row' },
          profileButton('md'),
          h('div', { class: 'txt' }, h('b', null, displayName(S.user.username)),
            h('span', null, roleLabel() + (displayName(S.user.username) !== S.user.username ? ' · ' + S.user.username : '') + (S.offline ? ' · offline' : '')))),
        h('div', { class: 'account-actions' },
          isExtension ? null : h('button', { class: 'btn', onclick: switchUser }, icon('users'), 'Benutzer wechseln'),
          h('button', { class: 'btn', onclick: () => lock(isExtension ? 'Tresor gesperrt' : 'Abgemeldet') }, icon(isExtension ? 'lock' : 'logout'), isExtension ? 'Sperren' : 'Abmelden'))),
      h('div', { class: 'set-card glass' },
        h('h3', null, icon('sparkle'), 'Darstellung'),
        h('div', { class: 'set-row lang-row' }, h('div', { class: 'txt' }, h('b', null, 'Sprache'), h('span', null, 'Wähle die Sprache der App.')),
          languageSelect()),
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Schriftgröße')),
          segmented([['small', 'Klein'], ['normal', 'Normal'], ['large', 'Groß']], S.prefs.fontSize || 'normal',
            async v => { S.prefs.fontSize = v; applyTheme(); await savePrefs(); }, '', 'Schriftgröße')),
        LUMEN_UI ? null : h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Design')),
          themeSwitch()),
        LUMEN_UI ? null : tintPicker(),
        inBrowser ? switchRow('Website-Logos anzeigen', 'Nur Logos, die der Browser beim Surfen schon geladen hat.', S.prefs.siteIcons !== false,
          async v => { S.prefs.siteIcons = v; await savePrefs(); }) : null),
      h('div', { class: 'set-card glass' },
        h('h3', null, icon('shield'), 'Sicherheit'),
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Automatisch sperren'), h('span', null, inBrowser ? 'Nach dieser Zeit ohne Eingabe im Browser.' : 'Nach dieser Zeit ohne Aktivität.')), autoLock),
        lockSwitches(),
        S.local ? null : h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Offline-Kopie auf diesem Gerät'),
          h('span', null, 'Tresor auch unterwegs lesen.')),
        h('label', { class: 'switch' }, offlineCb, h('span', { class: 'track' }), h('span', { class: 'knob' }))),
        S.local ? null : h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Zwei-Faktor-Anmeldung (2FA)'),
          h('span', null, twoFa ? 'Aktiv beim Anmelden.' : 'Zusätzlicher Code beim Anmelden.')),
        twoFa ? h('span', { class: 'badge ok' }, icon('check'), 'Aktiv') : null,
        h('button', { class: 'btn btn-sm' + (twoFa ? ' btn-danger' : ' btn-primary'), disabled: S.offline, onclick: twoFa ? disable2fa : setup2fa }, twoFa ? 'Abschalten' : 'Einrichten')),
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Master-Passwort ändern'), h('span', null, 'Deine Einträge bleiben erhalten.')),
          h('button', { class: 'btn btn-sm', disabled: S.offline, onclick: changePassword }, 'Ändern')),
        recoveryRow()),
      neverCard(),
      h('div', { class: 'set-card glass', id: 'lumen-import' },
        h('h3', null, icon('download'), 'Import und Export'),
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Passwörter importieren'),
          h('span', null, 'CSV oder JSON aus anderen Programmen oder eine eigene Sicherung.')),
        h('button', { class: 'btn btn-sm', disabled: S.offline, onclick: () => importDialog() }, icon('upload'), 'Importieren')),
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Exportieren'), h('span', null, 'Alle Einträge als Datei sichern.')),
          h('button', { class: 'btn btn-sm', onclick: exportDialog }, icon('download'), 'Exportieren'))),
      h('div', { class: 'set-card glass' },
        h('h3', null, icon('server'), 'Verbindung'),
        isExtension ? h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, isDesktopLink() ? APP_NAME + ' auf diesem PC' : S.server),
          h('span', null, 'Angemeldet wie im Lunera-Browser.'))) :
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, S.local ? 'Nur lokal auf diesem Gerät' : S.server),
          h('span', null, S.local ? 'Verschlüsselt, ohne Server.' : 'Homeserver im Heimnetz')),
        h('button', { class: 'btn btn-sm', onclick: S.local ? leaveLocal : async () => { await lock(); S.screen = 'connect'; render(); } }, S.local ? 'Server verwenden' : 'Server ändern')),
        isDesktopApp() ? h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Verknüpfung erstellen'), h('span', null, 'Lunera-Vault-Symbol auf den Desktop legen.')),
          h('button', { class: 'btn btn-sm', onclick: createShortcut }, icon('plus'), 'Erstellen')) : null,
        h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, APP_NAME), h('span', null, 'Version ' + VERSION))))));
}

async function setup2fa() {
  let data;
  try { data = await api.twoFactorSetup(); } catch (e) { return toast(e.message, true); }
  const grouped = data.secret.match(/.{1,4}/g).join(' ');
  await modal(close => {
    const code = h('input', { class: 'input mono', placeholder: '2FA-Code', inputmode: 'numeric', maxlength: '7', style: 'letter-spacing:4px;font-size:18px;text-align:center' });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, 'Aktivieren');
    const form = h('form', { class: 'stack' },
      h('h2', null, '2FA einrichten'),
      h('p', { class: 'muted small', style: 'margin:0;line-height:1.5' },
        '1. Öffne deine Authenticator-App und wähle „Schlüssel eingeben“ (manuell hinzufügen).', h('br'),
        '2. Name: ' + APP_NAME + ', Schlüssel: der Code unten, Typ: zeitbasiert.', h('br'),
        '3. Gib den 6-stelligen Code aus der App ein.'),
      h('div', { class: 'secret' }, grouped),
      h('div', { class: 'row' },
        h('button', { class: 'btn btn-sm', type: 'button', onclick: () => copy(data.secret, 'Schlüssel kopiert', true) }, icon('copy'), 'Schlüssel kopieren'),
        h('button', { class: 'btn btn-sm', type: 'button', onclick: () => copy(data.uri, 'otpauth-Link kopiert', true) }, icon('copy'), 'otpauth-Link')),
      field('Code aus der App', code), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(false) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      busy(ok, true, 'Prüfe …');
      try {
        await api.twoFactorEnable(code.value);
        S.user.twoFactor = true;
        await saveSession();
        close(true);
        render();
        toast('2FA ist aktiv');
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

async function disable2fa() {
  await modal(close => {
    const pw = passwordInput({ placeholder: 'Master-Passwort' });
    const code = h('input', { class: 'input mono', placeholder: '2FA-Code', inputmode: 'numeric', maxlength: '7' });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn btn-danger', type: 'submit' }, '2FA abschalten');
    const form = h('form', { class: 'stack' }, h('h2', null, '2FA abschalten'),
      field('Master-Passwort', pw.wrap), field('Aktueller 2FA-Code', code), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(false) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      busy(ok, true, 'Prüfe …');
      try {
        const pre = await api.prelogin(S.user.username);
        const keys = await C.deriveKeys(pw.inp.value, pre.salt, pre.iterations);
        await api.twoFactorDisable(keys.authHash, code.value);
        S.user.twoFactor = false;
        await saveSession();
        close(true);
        render();
        toast('2FA abgeschaltet');
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

async function changePassword() {
  await modal(close => {
    const cur = passwordInput({ placeholder: 'Aktuelles Master-Passwort' });
    const nw = passwordInput({ placeholder: 'Neues Master-Passwort' }, true);
    const nw2 = passwordInput({ placeholder: 'Master-Passwort wiederholen' });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, 'Ändern');
    const form = h('form', { class: 'stack' }, h('h2', null, 'Master-Passwort ändern'),
      field('Aktuell', cur.wrap), field('Neu', nw.wrap, nw.meter), field('Neu wiederholen', nw2.wrap), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(false) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      err.textContent = '';
      try {
        checkNewPassword(nw.inp.value, nw2.inp.value);
        busy(ok, true, 'Schlüssel wird berechnet …');
        if (api.demo instanceof BrowserLocalBackend) {
          const res = await inBrowser.changePassword(cur.inp.value, nw.inp.value);
          if (!res || !res.meta) throw new Error((res && res.error) || 'Nicht gespeichert – bitte erneut versuchen.');
          S.meta = res.meta;
          Object.assign(api.demo.user(api.token), res.meta);
          await saveSession();
          close(true);
          toast('Master-Passwort geändert');
          return;
        }
        const pre = await api.prelogin(S.user.username);
        const oldKeys = await C.deriveKeys(cur.inp.value, pre.salt, pre.iterations);
        const salt = C.newSalt();
        const newKeys = await C.deriveKeys(nw.inp.value, salt, C.KDF_ITERATIONS);
        const protectedKey = await C.wrapVaultKey(S.vaultKey, newKeys.encKey);
        await api.changePassword({ authHash: oldKeys.authHash, newAuthHash: newKeys.authHash, newSalt: salt, newIterations: C.KDF_ITERATIONS, newProtectedKey: protectedKey });
        S.meta = { salt, iterations: C.KDF_ITERATIONS, protectedKey };
        if (inBrowser && inBrowser.passwordChanged) await inBrowser.passwordChanged(S.meta).catch(() => {});
        await saveSession({ force: true });   // neue Schlüsseldaten auch in der gemeinsamen Anmeldung
        writeOfflineCopy().catch(() => {});
        close(true);
        toast('Master-Passwort geändert');
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

// ---------- Wiederherstellungsschlüssel (nur örtliche Tresore)

// Das Blatt mit dem Schlüssel steht nur hier im Fenster. Beim Sperren verschwindet es zuerst, auch wenn anderswo gesperrt wird.
let recoverySheet = null;
function dropRecoverySheet() {
  if (!recoverySheet) return;
  const { box, off } = recoverySheet;
  recoverySheet = null;
  if (off) off();
  box.replaceChildren();
  if ($overlay.contains(box)) $overlay.innerHTML = '';
}

function recoveryAccounts() {
  if (inBrowser) return inBrowser.recoveryAccounts ? inBrowser.recoveryAccounts().catch(() => []) : Promise.resolve([]);
  const users = (localBackendCache && localBackendCache.users) || {};
  return Promise.resolve(Object.keys(users).filter(n => users[n].recovery).map(n => ({ username: n, at: users[n].recoveryAt || '' })));
}

async function setRecovery(password, make) {
  if (inBrowser) {
    const r = await inBrowser.setRecovery(password, make);
    if (!r || !r.ok) throw new Error((r && r.error) || 'Nicht gespeichert – bitte erneut versuchen.');
    return r.code;
  }
  const name = S.user.username, u = api.demo.users[name];
  const old = await C.deriveKeys(password, u.salt, u.iterations);
  if (old.authHash !== u.authHash) throw new Error('Master-Passwort falsch.');
  const key = await C.unwrapVaultKey(u.protectedKey, old.encKey);
  if (!make) { await api.demo.setRecovery(name, old.authHash, null); return ''; }
  const code = C.newRecoveryCode(), salt = C.newSalt();
  const { encKey } = await C.deriveKeys(C.cleanRecoveryCode(code), salt, C.KDF_ITERATIONS);
  const protectedKey = await C.wrapVaultKey(key, encKey);
  if (await C.exportKey(await C.unwrapVaultKey(protectedKey, encKey)) !== await C.exportKey(key)) throw new Error('Tresor-Schlüssel konnte nicht entschlüsselt werden.');
  await api.demo.setRecovery(name, old.authHash, { v: 1, salt, iterations: C.KDF_ITERATIONS, protectedKey });
  return code;
}

async function recoverAccount(username, code, next) {
  if (inBrowser) return inBrowser.recover(username, code, next);
  const u = localBackendCache.users[username], rec = u && u.recovery;
  const clean = C.cleanRecoveryCode(code);
  if (!rec) throw new Error('Der Wiederherstellungsschlüssel ist falsch.');
  const { encKey } = await C.deriveKeys(clean, rec.salt, rec.iterations);
  let key;
  try {
    key = await C.unwrapVaultKey(rec.protectedKey, encKey);
    const one = Object.values(u.items || {})[0];
    if (one) await C.decryptJson(key, one.data);
  } catch { throw new Error('Der Wiederherstellungsschlüssel ist falsch.'); }
  const salt = C.newSalt(), keys = await C.deriveKeys(next, salt, C.KDF_ITERATIONS);
  await localBackendCache.recover(username, rec.protectedKey, { salt, iterations: C.KDF_ITERATIONS, authHash: keys.authHash, protectedKey: await C.wrapVaultKey(key, keys.encKey) });
  return { ok: true };
}

function showRecoverySheet(code) {
  if (!S.vaultKey) return;
  dropRecoverySheet();
  const name = S.user.username;
  let box;
  const canPrint = !!(host || (inBrowser && inBrowser.printPage));
  modal(() => {
    box = h('div', { class: 'recovery-sheet' },
      h('h2', null, 'Wiederherstellungsschlüssel'),
      h('p', { class: 'muted no-print' }, canPrint ? 'Er wird nur jetzt angezeigt. Drucke ihn aus oder schreibe ihn ab.' : 'Er wird nur jetzt angezeigt. Schreibe ihn ab.'),
      h('p', { class: 'recovery-who' }, 'Lunera Vault', ' · ', h('b', { translate: 'no' }, name), ' · ', h('span', { translate: 'no' }, fmtDate(new Date().toISOString()))),
      h('div', { class: 'recovery-code', translate: 'no' }, code.split(' ').map(x => h('span', null, x))),
      h('div', { class: 'notice warn recovery-warn' }, icon('info'), h('span', null, 'Wer dieses Blatt hat, kommt an alle deine Passwörter. Bewahre es an einem sicheren Ort auf, nicht beim Computer.')),
      h('p', { class: 'print-only' }, 'Master-Passwort vergessen? Klicke in Lunera Vault auf „Wiederherstellungsschlüssel verwenden“ und gib den Schlüssel ein.'),
      h('div', { class: 'actions no-print' },
        h('button', { class: 'btn', type: 'button', onclick: () => { dropRecoverySheet(); render(); } }, 'Fertig'),
        canPrint ? h('button', { class: 'btn btn-primary', type: 'button', onclick: printRecoverySheet }, 'Drucken') : null));
    for (const t of ['copy', 'cut', 'dragstart', 'contextmenu']) box.addEventListener(t, e => e.preventDefault());
    return box;
  });
  $overlay.onclick = null;
  let off = null;
  if (inBrowser && inBrowser.onChanged) {
    const check = async () => {
      const r = await inBrowser.getSession().catch(() => null);
      if (!r || r.state !== 'local') dropRecoverySheet();
    };
    inBrowser.onChanged.addListener(check);
    off = () => inBrowser.onChanged.removeListener(check);
  }
  recoverySheet = { box, off };
}

async function printRecoverySheet() {
  try {
    if (inBrowser ? !await inBrowser.printPage() : !await hostCall('printpage')) throw new Error('');
  } catch { if (recoverySheet) toast('Drucken hat nicht geklappt.', true); }
}

if (host) host.addEventListener('message', e => { if (e.data === 'print:failed') toast('Drucken hat nicht geklappt.', true); });

const recoveryTitle = { neu: 'Wiederherstellungsschlüssel anlegen', erneuern: 'Wiederherstellungsschlüssel erneuern', entfernen: 'Wiederherstellungsschlüssel entfernen' };
async function recoveryDialog(kind) {
  const code = await modal(close => {
    const pw = passwordInput({ placeholder: 'Master-Passwort' });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn ' + (kind === 'entfernen' ? 'btn-danger' : 'btn-primary'), type: 'submit' }, kind === 'neu' ? 'Anlegen' : kind === 'erneuern' ? 'Erneuern' : 'Entfernen');
    const form = h('form', { class: 'stack' }, h('h2', null, recoveryTitle[kind]),
      kind === 'entfernen' ? null : h('div', { class: 'notice warn recovery-warn' }, icon('info'), h('span', null, 'Wer dieses Blatt hat, kommt an alle deine Passwörter. Bewahre es an einem sicheren Ort auf, nicht beim Computer.')),
      kind === 'neu' ? null : h('p', { class: 'muted', style: 'margin:0;line-height:1.5' }, 'Das bisherige Blatt gilt danach nicht mehr. Ältere Sicherungen auf diesem Gerät öffnet es weiterhin.'),
      field('Master-Passwort', pw.wrap), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(null) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      if (ok.disabled) return;
      err.textContent = '';
      busy(ok, true, 'Schlüssel wird berechnet …');
      try { close(await setRecovery(pw.inp.value, kind !== 'entfernen')); }
      catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
  if (code === null || !S.vaultKey) return;
  render();
  if (code) showRecoverySheet(code);
  else toast('Wiederherstellungsschlüssel entfernt');
}

function recoveryRow() {
  if (!S.local || S.offline || (inBrowser && !inBrowser.setRecovery)) return null;
  const sub = h('span', null, 'Ein Blatt zum Ausdrucken, falls du das Master-Passwort vergisst.');
  const act = h('div', { class: 'row', style: 'gap:8px' });
  const btn = (label, kind) => h('button', { class: 'btn btn-sm', type: 'button', onclick: () => (POPUP && isExtension ? openExtensionTab('settings') : recoveryDialog(kind)) }, label);
  const name = S.user.username;
  recoveryAccounts().then(list => {
    const rec = list.find(x => x.username === name);
    if (rec) sub.replaceChildren(h('span', null, 'Angelegt am'), ' ', h('span', { translate: 'no' }, fmtDate(rec.at)));
    append(act, rec ? [btn('Entfernen', 'entfernen'), btn('Erneuern', 'erneuern')] : [btn('Anlegen', 'neu')]);
  });
  return h('div', { class: 'set-row' }, h('div', { class: 'txt' }, h('b', null, 'Wiederherstellungsschlüssel'), sub), act);
}

// Beim Entsperren: Schlüssel vom Blatt und im selben Schritt ein neues Master-Passwort
function recoverDialog(names, preset, done) {
  return modal(close => {
    const who = h('select', { class: 'input' }, names.map(n => h('option', { value: n, selected: n === preset, translate: 'no' }, n)));
    const code = passwordInput({ placeholder: 'Wiederherstellungsschlüssel' });
    const nw = passwordInput({ placeholder: 'Neues Master-Passwort' }, true, () => [who.value]);
    const nw2 = passwordInput({ placeholder: 'Master-Passwort wiederholen' });
    const err = h('div', { class: 'error', role: 'alert' });
    const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, 'Entsperren');
    const form = h('form', { class: 'stack' }, h('h2', null, 'Wiederherstellungsschlüssel verwenden'),
      h('p', { class: 'muted', style: 'margin:0;line-height:1.5' }, 'Gib den Schlüssel von deinem Blatt ein und setze ein neues Master-Passwort.'),
      names.length > 1 ? field('Konto', who) : null,
      field('Wiederherstellungsschlüssel', code.wrap), field('Neues Master-Passwort', nw.wrap, nw.meter), field('Neu wiederholen', nw2.wrap), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(null) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      if (ok.disabled) return;
      err.textContent = '';
      try {
        C.cleanRecoveryCode(code.inp.value);
        checkNewPassword(nw.inp.value, nw2.inp.value);
        busy(ok, true, 'Schlüssel wird berechnet …');
        const res = await recoverAccount(who.value, code.inp.value, nw.inp.value);
        if (!res || (!res.ok && !res.twoFactorRequired)) throw new Error((res && res.error) || 'Entsperren hat nicht geklappt.');
        const next = nw.inp.value, name = who.value;
        close(true);
        toast('Neues Master-Passwort gesetzt');
        await done(name, next, res);
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

function recoverLink(only, done) {
  const box = h('div', { class: 'auth-links', hidden: true });
  recoveryAccounts().then(list => {
    const names = list.map(x => x.username).filter(n => !only || n === only);
    if (!names.length) return;
    box.hidden = false;
    append(box, [h('button', { class: 'link', type: 'button', onclick: () => recoverDialog(names, S.lastUser, done) }, 'Wiederherstellungsschlüssel verwenden')]);
  });
  return box;
}

// Leerer Tresor: gibt es im Browser gespeicherte Passwörter, bietet der Knopf die Übernahme an, sonst den Import einer Datei
function emptyAction() {
  const box = h('div', { class: 'empty-action' });
  const show = n => box.replaceChildren(n
    ? h('button', { class: 'btn btn-sm', type: 'button', translate: 'no', onclick: () => transferDialog(n) }, transferTitle(n, currentLanguage()).replace(/^¿|\s?[?？]$/g, ''))
    : h('button', { class: 'btn btn-sm', type: 'button', onclick: () => importDialog() }, 'Passwörter importieren'));
  if (S.local && inBrowser && inBrowser.savedLoginCount) inBrowser.savedLoginCount().then(show, () => show(0));
  else show(0);
  return box;
}

function transferDialog(n) {
  return modal(close => transferBox(document, n, currentLanguage(), async remove => {
    $overlay.onclick = null;
    const r = await inBrowser.takeLogins(remove);
    if (!r.error) { itemsStale = true; tellItemsChanged(); }
    return r;
  }, changed => { close(changed); if (changed) refreshStaleItems(); }));
}

const numFmt = n => Number(n).toLocaleString('de-DE');
const validTotp = t => { try { parseTotp(t); return true; } catch { return false; } };

const mergeEntry = (target, entry) => CSV.merge(target, entry, translate('Vorheriges Passwort'));

// Import mit Vorschau (CSV, JSON, eigene Sicherung). preset = { name, text } überspringt die Dateiauswahl. → true, wenn etwas gespeichert wurde
function importDialog(preset) {
  if (document.querySelector('#overlay .imp')) return Promise.resolve(false);
  let saved = false;
  return modal(close => {
    const root = h('div', { class: 'imp' });
    const input = h('input', { type: 'file', accept: '.csv,.txt,.json,text/csv,application/json', style: 'display:none' });
    let st = null, mode = 'skip', running = false;
    const popupHost = POPUP && isExtension ? (globalThis.browser || globalThis.chrome || {}).lumenAccount : null;
    const hold = on => { if (popupHost && popupHost.holdPopup) popupHost.holdPopup(on).catch(() => {}); };
    const choose = async () => {
      if (popupHost && popupHost.holdPopup) await popupHost.holdPopup(true).catch(() => {});
      input.click();
    };
    input.addEventListener('cancel', () => hold(false));
    const finish = () => { if (running) return; hold(false); close(saved); render(); };
    const note = () => h('p', { class: 'imp-note' }, icon('shield'),
      h('span', null, st && st.read && st.read.sealed ? 'Die Einträge werden verschlüsselt in deinem Tresor gespeichert.'
        : 'Die Einträge werden verschlüsselt nur in deinem Tresor auf diesem Gerät gespeichert. Die CSV-Datei selbst ist unverschlüsselt – lösche sie nach dem Import.'));
    const stat = (n, label) => h('div', { class: 'imp-stat' }, h('b', { translate: 'no' }, numFmt(n)), h('span', null, label));

    const load = async file => {
      if (!file || running) return;
      try {
        if (file.size > 20 * 1024 * 1024) throw new Error('Die Datei ist größer als 20 MB.');
        const text = CSV.decodeBytes(await file.arrayBuffer());
        if (!/\.json$/i.test(file.name) && !/^\s*[{[]/.test(text)) { prepare(file.name, text); return; }
        const read = Backup.readJson(text);
        if (read.sealed) { unseal(file.name, read.sealed); return; }
        st = { name: file.name, read };
        preview();
      } catch (e) { pick(e.message || 'Die Datei konnte nicht gelesen werden.'); }
    };
    input.addEventListener('change', () => { hold(false); load(input.files[0]); input.value = ''; });
    root.addEventListener('dragover', e => e.preventDefault());
    root.addEventListener('drop', e => { e.preventDefault(); load(e.dataTransfer.files[0]); });

    function unseal(name, sealed) {
      const pw = passwordInput({ placeholder: 'Passwort der Sicherung' });
      const err = h('div', { class: 'error' });
      const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, 'Öffnen');
      const form = h('form', { class: 'stack' }, h('h2', null, 'Verschlüsselte Sicherung'),
        h('p', { class: 'muted imp-file', title: name, translate: 'no' }, name),
        field('Passwort der Sicherung', pw.wrap), err,
        h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: finish }, 'Abbrechen'), ok));
      form.onsubmit = async e => {
        e.preventDefault();
        err.textContent = '';
        busy(ok, true, 'Schlüssel wird berechnet …');
        try { st = { name, read: { ...await Backup.openBackup(sealed, pw.inp.value), sealed: true } }; preview(); }
        catch (ex) { err.textContent = ex.message; busy(ok, false); }
      };
      root.replaceChildren(form);
      setTimeout(() => pw.inp.focus(), 30);
    }

    function prepare(name, text) {
      const f = CSV.readFile(text);
      st = { name, f, format: f.format, map: f.map };
      preview();
    }

    function pick(err) {
      root.replaceChildren(); append(root, [
        h('h2', null, 'Passwörter importieren'),
        h('p', { class: 'muted imp-text' }, 'CSV oder JSON aus anderen Programmen oder eine Sicherung von Lunera Vault. Die Datei kannst du auch hierher ziehen.'),
        err ? h('p', { class: 'error' }, err) : null,
        input,
        h('div', { class: 'actions' },
          h('button', { class: 'btn', onclick: finish }, 'Abbrechen'),
          h('button', { class: 'btn btn-primary', onclick: choose }, icon('upload'), 'Datei wählen'))]);
      setTimeout(() => root.querySelector('.btn-primary')?.focus(), 30);
    }

    function preview() {
      const { f, read } = st, count0 = read ? read.total : f.body.length;
      const shaped = read ? null : { ...f, format: st.format === 'generic' ? 'generic' : st.format };
      const a = st.a = read ? CSV.analyzeEntries(read, S.items, validTotp) : CSV.analyze(shaped, st.map, S.items, validTotp);
      const lost = read ? read.lost : CSV.unusedColumns(shaped, st.map);
      const dup = a.same.length + a.conflict.length;
      const count = a.fresh.length + (mode === 'merge' ? a.conflict.length : 0);
      const unmapped = !read && st.map.password < 0 && st.map.username < 0;
      const fmtSel = read ? h('span', { translate: 'no' }, read.format) : h('select', { class: 'input', 'aria-label': 'Format' },
        CSV.FORMAT_ORDER.map(id => h('option', { value: id, selected: id === st.format }, CSV.FORMATS[id].label)));
      if (!read) fmtSel.onchange = () => { st.format = fmtSel.value; st.map = CSV.mappingFor(st.format, f.head); preview(); };
      const mapping = !read && st.format === 'generic' && f.header.length ? h('div', { class: 'imp-map' }, CSV.FIELDS.map(([k, label]) => {
        const s = h('select', { class: 'input' }, h('option', { value: '-1' }, 'nicht importieren'),
          f.header.map((c, i) => c ? h('option', { value: String(i), selected: st.map[k] === i, translate: 'no' }, c) : h('option', { value: String(i), selected: st.map[k] === i, translate: 'no' }, `#${i + 1}`)));
        s.onchange = () => { st.map = { ...st.map, [k]: +s.value }; preview(); };
        return h('label', null, h('span', null, label), s);
      })) : null;
      const radio = (v, label) => h('label', { class: 'imp-radio' },
        h('input', { type: 'radio', name: 'imp-dup', value: v, checked: mode === v, onchange: () => { mode = v; preview(); } }), h('span', null, label));
      const btn = h('button', { class: 'btn btn-primary', disabled: !count || unmapped, onclick: () => run(btn) },
        count ? ['Importieren', ' ', h('span', { class: 'imp-num', translate: 'no' }, `(${numFmt(count)})`)] : 'Nichts zu importieren');
      root.replaceChildren(); append(root, [
        h('h2', null, 'Passwörter importieren'),
        h('p', { class: 'muted imp-file', title: st.name, translate: 'no' }, st.name),
        !count0 ? h('p', { class: 'imp-text' }, 'Die Datei enthält keine Einträge.') : [
          h('div', { class: 'imp-row' }, h('span', { class: 'muted' }, 'Format'), fmtSel),
          mapping,
          unmapped ? h('p', { class: 'error' }, 'Ordne mindestens Benutzername oder Passwort einer Spalte zu.') : null,
          h('div', { class: 'imp-stats' }, stat(a.total, read ? 'Einträge' : 'Zeilen'), stat(a.fresh.length, 'Neu'), stat(dup, 'Duplikate'), stat(a.bad.length, 'Fehlerhaft')),
          a.conflict.length ? h('div', { class: 'imp-dup' },
            h('p', { class: 'imp-text' }, 'Schon mit anderem Passwort vorhanden:', ' ', h('span', { class: 'imp-num', translate: 'no' }, numFmt(a.conflict.length))),
            radio('skip', 'Überspringen'), radio('merge', 'Zusammenführen (neues Passwort, altes in den Notizen)')) : null,
          a.same.length ? h('p', { class: 'muted imp-text' }, 'Identisch, werden übersprungen:', ' ', h('span', { class: 'imp-num', translate: 'no' }, numFmt(a.same.length))) : null,
          a.bad.length ? h('ul', { class: 'imp-bad' },
            a.bad.slice(0, 5).map(b => h('li', null, h('b', null, read ? 'Eintrag' : 'Zeile', ' ', h('span', { class: 'imp-num', translate: 'no' }, numFmt(b.line))), ' ', b.why)),
            a.bad.length > 5 ? h('li', { class: 'muted' }, 'Weitere Zeilen:', ' ', h('span', { class: 'imp-num', translate: 'no' }, numFmt(a.bad.length - 5))) : null) : null,
          lost.length ? h('p', { class: 'imp-text imp-lost' }, 'Wird nicht übernommen:', ' ', h('span', { translate: 'no' }, lost.join(', '))) : null
        ],
        note(),
        h('div', { class: 'actions' },
          preset ? null : h('button', { class: 'btn', onclick: () => pick() }, 'Andere Datei'),
          h('button', { class: 'btn', onclick: finish }, 'Abbrechen'),
          count0 ? btn : null)]);
    }

    async function run(btn) {
      running = true;
      hold(true);
      $overlay.onclick = null;
      root.querySelectorAll('button, select, input').forEach(x => { x.disabled = true; });
      const a = st.a, merge = mode === 'merge';
      const r = { created: 0, merged: 0, skipped: a.same.length + (merge ? 0 : a.conflict.length), bad: a.bad.length, failed: 0 };
      const inFile = merge ? a.conflict.filter(c => !c.target.id) : [];
      for (const c of inFile) Object.assign(c.target, mergeEntry(c.target, c.entry));
      // Mehrere Zeilen für denselben Eintrag nacheinander zusammenführen, sonst ginge das Passwort der früheren verloren
      const inVault = new Map();
      for (const { target, entry } of merge ? a.conflict : []) {
        if (target.id) inVault.set(target.id, mergeEntry(inVault.get(target.id) || S.items.find(x => x.id === target.id) || target, entry));
      }
      const total = a.fresh.length + inVault.size;
      const shown = n => busy(btn, true, `${numFmt(n)} / ${numFmt(total)}`);
      shown(0);
      const fresh = a.fresh.map(e => ({ ...EMPTY, name: e.name, url: e.url, username: e.username, password: e.password, notes: e.notes, totp: e.totp,
        favorite: !!e.favorite, group: e.group || '', order: e.order, history: e.history }));
      const made = await saveItems(fresh, shown);
      r.created += made; r.failed += fresh.length - made;
      r.merged += inFile.length;
      const upd = [...inVault.values()].map(d => ({ ...EMPTY, ...d }));
      const changed = await saveItems(upd, n => shown(fresh.length + n));
      r.merged += changed; r.failed += upd.length - changed;
      const names = [...((st.read && st.read.groups) || []), ...a.fresh.map(e => e.group)].filter(Boolean);
      const known = allGroups(), fresher = [...new Set(names)].filter(g => !(S.groups || []).includes(g));
      if (made && fresher.length) { try { await saveGroups([...(S.groups || []), ...fresher, ...known]); } catch { /* die Einträge tragen ihre Gruppe selbst */ } }
      if (made + changed) saved = true;
      if (saved) writeOfflineCopy().catch(() => {});
      running = false;
      hold(false);
      $overlay.onclick = e => { if (e.target === $overlay) finish(); };
      render();
      result(r);
    }

    function result(r) {
      root.replaceChildren(); append(root, [
        h('h2', null, r.failed ? 'Import mit Fehlern beendet' : 'Import abgeschlossen'),
        h('p', { class: 'muted imp-file', title: st.name, translate: 'no' }, st.name),
        h('div', { class: 'imp-stats' }, stat(r.created, 'Neu angelegt'), stat(r.merged, 'Aktualisiert'), stat(r.skipped, 'Übersprungen'),
          stat(r.bad + r.failed, 'Fehlerhaft')),
        r.failed ? h('p', { class: 'error' }, 'Nicht gespeichert:', ' ', h('span', { class: 'imp-num', translate: 'no' }, numFmt(r.failed))) : null,
        note(),
        h('div', { class: 'actions' }, h('button', { class: 'btn btn-primary', onclick: finish }, 'Fertig'))]);
      setTimeout(() => root.querySelector('.btn-primary')?.focus(), 30);
    }

    if (preset) prepare(preset.name, String(preset.text || '').replace(/^﻿/, ''));
    else pick();
    return root;
  }).then(v => !!v || saved);
}

async function importCsvText(fileName, text) {
  return importDialog({ name: fileName, text });
}

// Vom Lunera-Browser übergebene CSV-Datei (Lunera Vault --import): abholen, sobald der Tresor offen ist
let importTaking = false;
async function takePendingImport() {
  if (!host || importTaking || S.screen !== 'main' || !S.vaultKey) return;
  importTaking = true;
  try {
    const r = await hostCall('importtake');
    if (!r || r.none) return;
    const d = JSON.parse(utf8b64(r));
    let done = false;
    try { done = await importCsvText(d.name, d.text); }
    catch (e) { toast(e.message, true); }
    if (done && await confirmBox('CSV-Datei löschen?', 'Die Datei enthält deine Passwörter unverschlüsselt. Lunera Vault kann sie jetzt in den Papierkorb verschieben.', 'In den Papierkorb')) {
      try { await hostCall('recycleimport'); toast('CSV-Datei in den Papierkorb verschoben'); }
      catch { toast('Die Datei konnte nicht verschoben werden. Bitte lösche sie selbst.', true); }
    }
  } catch { toast('Die Datei konnte nicht gelesen werden.', true); }
  finally { importTaking = false; }
}
if (host) host.addEventListener('message', e => { if (e.data === 'import:ready') takePendingImport(); });

async function checkMaster(password) {
  if (inBrowser && !S.offline) {
    const r = await inBrowser.getSession().catch(() => null);
    if (r && r.meta && r.user && r.user.username === S.user.username) S.meta = r.meta;
  }
  let ok = false;
  try {
    const { encKey } = await C.deriveKeys(password, S.meta.salt, S.meta.iterations);
    ok = (await C.exportKey(await C.unwrapVaultKey(S.meta.protectedKey, encKey))) === (await C.exportKey(S.vaultKey));
  } catch { ok = false; }
  if (!ok) throw new Error('Master-Passwort falsch.');
}

function saveFile(name, data) {
  const url = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' }));
  const a = h('a', { href: url, download: name });
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 60000);
}

function exportDialog() {
  let sealed = true;
  return modal(close => {
    const master = passwordInput({ placeholder: 'Master-Passwort' });
    const pw = passwordInput({ placeholder: 'Passwort der Sicherung' }, true);
    const pw2 = passwordInput({ placeholder: 'Passwort wiederholen' });
    const err = h('div', { class: 'error' });
    const ok = h('button', { class: 'btn btn-primary', type: 'submit' }, icon('download'), 'Exportieren');
    const own = h('div', { class: 'stack' }, field('Passwort der Sicherung', pw.wrap, pw.meter), pw2.wrap,
      h('p', { class: 'hint', style: 'margin:0' }, 'Ohne dieses Passwort lässt sich die Sicherung nicht öffnen.'));
    const open = h('p', { class: 'notice warn', style: 'margin:0', hidden: true }, icon('info'),
      h('span', null, 'Die Datei enthält alle Passwörter im Klartext. Bewahre sie sicher auf und lösche sie nach Gebrauch.'));
    const pick = (v, label) => h('label', { class: 'imp-radio' }, h('input', { type: 'radio', name: 'exp', checked: sealed === v,
      onchange: () => { sealed = v; own.hidden = !v; open.hidden = v; err.textContent = ''; } }), h('span', null, label));
    const form = h('form', { class: 'stack' }, h('h2', null, 'Exportieren'),
      h('div', null, pick(true, 'Verschlüsselte Sicherung'), pick(false, 'Lesbare Datei')),
      own, open, field('Master-Passwort', master.wrap), err,
      h('div', { class: 'actions' }, h('button', { class: 'btn', type: 'button', onclick: () => close(false) }, 'Abbrechen'), ok));
    form.onsubmit = async e => {
      e.preventDefault();
      err.textContent = '';
      try {
        if (sealed) {
          if (pw.inp.value.length < 10 || C.passwordStrength(pw.inp.value).level < 2) throw new Error('Das Passwort der Sicherung ist zu schwach. Nimm mindestens 10 Zeichen.');
          if (pw.inp.value !== pw2.inp.value) throw new Error('Die Passwörter stimmen nicht überein.');
        }
        busy(ok, true, 'Schlüssel wird berechnet …');
        await checkMaster(master.inp.value);
        const plain = Backup.plainBackup(S.items, S.groups || []);
        const data = sealed ? await Backup.sealBackup(plain, pw.inp.value) : plain;
        saveFile(`Lunera-Vault-${sealed ? 'Sicherung' : 'Export'}-${new Date().toISOString().slice(0, 10)}.json`, data);
        close(true);
        toast(sealed ? 'Sicherung erstellt' : 'Datei erstellt');
      } catch (ex) { err.textContent = ex.message; busy(ok, false); }
    };
    return form;
  });
}

// ---------- Benutzerverwaltung (Admin)

function renderAdmin() {
  const page = h('section', { class: 'page glass' },
    h('div', { class: 'page-head' }, h('div', null, h('h2', null, 'Benutzer'),
      h('p', { class: 'muted small' }, 'Konten verwalten und neue Benutzer einladen.'))),
    h('div', { class: 'settings' },
      h('div', { class: 'notice' }, icon('shield'), h('span', null,
        h('b', null, 'Ende-zu-Ende verschlüsselt. '),
        'Du siehst keine fremden Einträge.')),
      inviteCard(),
      h('div', { class: 'set-card glass', id: 'users-card' }, h('h3', null, icon('users'), 'Konten'), h('p', { class: 'muted small' }, 'Lade …')),
      h('div', { class: 'set-card glass', id: 'invites-card' }, h('h3', null, icon('mail'), 'Offene Einladungen'), h('p', { class: 'muted small' }, 'Lade …'))));
  loadAdmin(page);
  return page;
}

function inviteCard() {
  const user = h('input', { class: 'input', placeholder: 'Benutzername', spellcheck: 'false' });
  const role = h('select', { class: 'input', style: 'width:auto' }, h('option', { value: 'user' }, 'Benutzer'), h('option', { value: 'admin' }, 'Administrator'));
  const err = h('div', { class: 'error' });
  const result = h('div');
  const btn = h('button', { class: 'btn btn-primary', type: 'submit' }, icon('plus'), 'Einladen');
  const form = h('form', { class: 'stack' }, h('div', { class: 'row wrap' }, h('div', { style: 'flex:1;min-width:180px' }, user), role, btn), err, result);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    busy(btn, true, '…');
    try {
      const inv = await api.adminInvite(user.value, role.value);
      result.replaceChildren(h('div', { class: 'stack-sm' },
        h('span', { class: 'label' }, `Einladungscode für ${inv.username} – wird nur jetzt angezeigt, gültig bis ${fmtDate(inv.expiresAt)}`),
        h('div', { class: 'invite-code' }, inv.code),
        h('div', { class: 'row wrap' },
          h('button', { class: 'btn btn-sm', type: 'button', onclick: () => copy(inv.code, 'Code kopiert', true) }, icon('copy'), 'Code kopieren'),
          h('button', {
            class: 'btn btn-sm', type: 'button', onclick: () => copy(
              `Einladung zu ${APP_NAME}\nServer: ${S.server || '(Demo)'}\nBenutzername: ${inv.username}\nEinladungscode: ${inv.code}\nGültig bis: ${fmtDate(inv.expiresAt)}\n\nIn der App „Einladung einlösen“ wählen und ein eigenes Master-Passwort festlegen.`,
              'Einladungstext kopiert')
          }, icon('mail'), 'Text zum Weitergeben kopieren'))));
      user.value = '';
      busy(btn, false);
      loadAdmin(document);
    } catch (ex) { err.textContent = ex.message; busy(btn, false); }
  };
  return h('div', { class: 'set-card glass' }, h('h3', null, icon('mail'), 'Neuen Benutzer einladen'),
    h('p', { class: 'hint', style: 'margin:-6px 0 12px' }, 'Der Benutzer bekommt einen Einladungscode und legt sein Master-Passwort selbst fest.'),
    form);
}

async function loadAdmin(root) {
  const usersCard = root.querySelector('#users-card');
  const invCard = root.querySelector('#invites-card');
  try {
    const [{ users }, { invites }] = await Promise.all([api.adminUsers(), api.adminInvites()]);
    usersCard.replaceChildren(h('h3', null, icon('users'), `Konten (${users.length})`), h('div', { class: 'users' }, users.map(u => {
      const self = u.username === S.user.username;
      return h('div', { class: 'urow' }, avatar(u.username, 'sm'),
        h('div', { class: 'who' },
          h('b', null, u.username, self ? h('span', { class: 'small muted' }, '(du)') : null,
            u.role === 'admin' ? h('span', { class: 'badge admin' }, 'Admin') : null,
            u.twoFactor ? h('span', { class: 'badge ok' }, icon('shield'), '2FA') : h('span', { class: 'badge warn' }, 'ohne 2FA')),
          h('span', null, `${u.itemCount} verschlüsselte Einträge · zuletzt angemeldet: ${fmtDate(u.lastLogin)}`)),
        !self && u.twoFactor ? h('button', {
          class: 'btn btn-sm', title: 'Falls das Handy verloren ist', onclick: async () => {
            if (!await confirmBox('2FA zurücksetzen?', `${u.username} kann sich danach nur mit dem Master-Passwort anmelden und sollte 2FA neu einrichten.`, 'Zurücksetzen', true)) return;
            try { await api.adminReset2fa(u.username); toast('2FA zurückgesetzt'); loadAdmin(root); } catch (e) { toast(e.message, true); }
          }
        }, '2FA zurücksetzen') : null,
        !self ? h('button', {
          class: 'icon-btn', title: 'Benutzer löschen', onclick: async () => {
            if (!await confirmBox('Benutzer löschen?', `${u.username} und alle ${u.itemCount} Einträge werden endgültig gelöscht.`, 'Löschen', true)) return;
            try { await api.adminDeleteUser(u.username); toast('Benutzer gelöscht'); loadAdmin(root); } catch (e) { toast(e.message, true); }
          }
        }, icon('trash')) : null);
    })));
    invCard.replaceChildren(h('h3', null, icon('mail'), 'Offene Einladungen'), invites.length
      ? h('div', { class: 'users' }, invites.map(i => h('div', { class: 'urow' }, avatar(i.username, 'sm'),
        h('div', { class: 'who' }, h('b', null, i.username, i.role === 'admin' ? h('span', { class: 'badge admin' }, 'Admin') : null),
          h('span', null, 'gültig bis ' + fmtDate(i.expiresAt))),
        h('button', {
          class: 'btn btn-sm btn-danger', onclick: async () => {
            try { await api.adminRevokeInvite(i.id); toast('Einladung zurückgezogen'); loadAdmin(root); } catch (e) { toast(e.message, true); }
          }
        }, 'Zurückziehen'))))
      : h('p', { class: 'muted small', style: 'margin:0' }, 'Keine offenen Einladungen.'));
  } catch (e) {
    usersCard.replaceChildren(h('h3', null, 'Konten'), h('p', { class: 'error' }, e.message));
  }
}

// ================================================================= Start

function render() {
  // Add-in: niemals ein eigenes Anmelde-, Verbindungs- oder Einrichtungsformular – stattdessen der Hinweis auf den Lunera-Browser
  if (isExtension && ['connect', 'setup', 'login', 'register'].includes(S.screen)) {
    S.screen = 'handoff';
    if (!S.handoff) S.handoff = 'checking';
  }
  const screens = { connect: renderConnect, setup: renderSetup, login: renderLogin, register: renderRegister, main: renderMain, handoff: renderHandoff, dataerror: renderDataError };
  const fn = screens[S.screen];
  keepPlaces();
  $app.replaceChildren(fn ? fn() : h('div'));
  restorePlaces(S.screen === 'main' ? S.vaultKey : null);
}

async function checkServer() {
  try {
    api.base = S.server;
    const st = await api.status();
    S.serverDown = false;
    S.screen = st.setupRequired ? 'setup' : 'login';
  } catch {
    S.serverDown = true;
    S.screen = 'login';
  }
  render();
}

// Gespeicherte Sitzung fortsetzen (Erweiterung: Browsersitzung, Desktop: „Angemeldet bleiben“)
// opts.fromBrowser: Anmeldung stammt aus dem Lunera-Browser (Übergabe) – Token gehört dem Browser
// Grund des letzten Fehlschlags steht in S.handoffError (Add-in zeigt ihn an)
async function resumeSession(sess, opts = {}) {
  S.handoffError = '';
  try {
    if (!sess || !sess.user || !sess.key) throw new Error('keine Sitzung');
    if (typeof sess.user === 'string') sess = { ...sess, user: { username: sess.user } };
    if (!sess.user.username) throw new Error('kein Benutzername');
    if (sess.local) {
      api.demo = sess.browserLocal ? await makeBrowserLocalBackend(sess) : await makeLocalBackend();
      // Nur fortsetzen, wenn es noch genau dasselbe Konto ist (gleicher Schlüssel) – nicht nur der gleiche Name.
      // Sonst könnte ein anderes oder umbenanntes Konto mit demselben Namen geöffnet werden.
      const acc = api.demo.users[sess.user.username];
      if (!acc || !sess.meta || acc.salt !== sess.meta.salt || acc.protectedKey !== sess.meta.protectedKey) throw new Error('anderes Konto');
      api.demo.resume(sess.token, sess.user.username);
      S.local = true;
    } else {
      if (!sess.server) throw new Error('kein Server');
      api.demo = null;
      S.local = false;
      S.server = sess.server;
      api.base = sess.server;
    }
    api.token = sess.token;
    S.user = sess.user;
    S.meta = sess.meta;
    try { S.vaultKey = await C.importVaultKey(sess.key); } catch (ex) { throw new Error('Tresorschlüssel ungültig (' + errText(ex) + ')'); }
    S.offline = false;
    S.fromBrowser = !!opts.fromBrowser;
    S.sharedToken = !sess.local && (!!sess.shared || !!opts.fromBrowser);
    S.tokenPublished = false;
    S.handoffToken = null;
    S.lastActive = Date.now();
    // Schnellweg im Add-in: zuerst die gemerkten (verschlüsselten) Einträge zeigen, frische Daten kommen gleich danach
    let fromCache = false;
    if (opts.quick && isExtension) {
      try {
        const c = (await chrome.storage.session.get('itemsCache')).itemsCache;
        if (c && c.u === sess.user.username && c.s === (sess.server || null) && Array.isArray(c.items)) { S.items = await decryptAll(c.items); fromCache = true; }
      } catch { fromCache = false; }
    }
    if (!fromCache) { try { await loadItems(); } catch (ex) { throw new Error('Einträge konnten nicht geladen werden (' + errText(ex) + ')'); } }
    // Passt der gemerkte Schlüssel nicht zu den Einträgen, ist es nicht dieselbe Sitzung – dann normal anmelden
    // (leerer Tresor ist in Ordnung)
    if (S.items.length && S.items.every(i => i.broken)) throw new Error('Schlüssel passt nicht zu den Einträgen');
    // Merken/Speichern darf die Anmeldung nicht verhindern (z. B. Speicher im Add-in nicht verfügbar)
    try { await rememberAccount(S.user.username); } catch (ex) { console.warn('rememberAccount', ex); }
    try { await saveSession(); } catch (ex) { console.warn('saveSession', ex); }
    try { enterMain(); } catch (ex) { console.error('enterMain', ex); throw new Error('Tresor-Ansicht konnte nicht angezeigt werden (' + errText(ex) + ')'); }
    if (fromCache) {
      // im Hintergrund auffrischen; gilt die gemerkte Anmeldung nicht mehr (z. B. Lunera Vault neu gestartet): neu übernehmen
      loadItems().then(() => { if (S.vaultKey && !S.editing) render(); })
        .catch(() => { extensionSignIn().then(r => { if (r !== 'ok') { S.vaultKey = null; S.handoff = r; S.screen = 'handoff'; render(); startHandoffPoll(); } }).catch(() => {}); });
    }
    return true;
  } catch (ex) {
    S.handoffError = errText(ex);
    api.token = null;
    S.vaultKey = null;
    S.user = null;
    S.sharedToken = false;
    S.fromBrowser = false;
    try { await session.clear(); } catch { /* egal */ }
    return false;
  }
}
function errText(ex) { return (ex && ex.message) || String(ex || 'unbekannter Fehler'); }

// Lunera-Desktop-App auf diesem PC (die Browser-Erweiterung verbindet sich damit)
const DESKTOP_URL = 'http://127.0.0.1:47811';
async function desktopAvailable() {
  if (await noDesktop) return false;
  try {
    const ctl = new AbortController();
    const t = setTimeout(() => ctl.abort(), 1500);
    const r = await fetch(DESKTOP_URL + '/api/status', { cache: 'no-store', signal: ctl.signal });
    clearTimeout(t);
    const st = await r.json();
    return r.ok && st.app === 'nachttresor';
  } catch { return false; }
}
const isDesktopLink = () => S.server === DESKTOP_URL;

// „Mit Lunera auf diesem PC verbinden“ (Erweiterung)
async function connectDesktop(btn) {
  if (btn) busy(btn, true, 'Verbinde …');
  if (!(await desktopAvailable())) {
    // Lunera Vault läuft nicht: über den Lunera-Browser im Hintergrund starten lassen und kurz warten
    let starting = false;
    try {
      const ctl = new AbortController();
      const t = setTimeout(() => ctl.abort(), 1500);
      const r = await fetch(BROWSER_BRIDGE + '/api/start-lock', { method: 'POST', cache: 'no-store', signal: ctl.signal });
      clearTimeout(t);
      starting = r.ok;
    } catch { starting = false; }
    let up = false;
    if (starting) {
      if (btn) busy(btn, true, 'Lunera Vault wird gestartet …');
      for (let i = 0; i < 25 && !up; i++) { await new Promise(r => setTimeout(r, 800)); up = await desktopAvailable(); }
    }
    if (!up) {
      if (btn) busy(btn, false);
      toast('Lunera Vault läuft nicht auf diesem PC. Bitte die App starten.', true);
      return;
    }
    if (btn) busy(btn, false);
  }
  api.demo = null;
  S.local = false;
  S.server = DESKTOP_URL;
  await settings.set('server', DESKTOP_URL);
  await settings.set('mode', 'server');
  await checkServer();
}

// ================================================================= Add-in: Anmeldung aus dem Lunera-Browser übernehmen
// Ablauf: Add-in öffnet sich → POST DESKTOP_URL/api/lumen-session (Lunera Vault auf diesem PC, Brücke in LuneraVault.cs)
// → Lunera Vault liest die Übergabe des Lunera-Browsers (browser-session.dat) bzw. die eigene Anmeldung → resumeSession.
// Ergebnis: 'ok' (angemeldet), 'none' (wirklich niemand angemeldet), 'nolock' (Lunera Vault nicht erreichbar / startet noch),
// 'error' (Anmeldung kam an, Tresor ließ sich aber nicht öffnen – Grund in S.handoffError).
// Erst beim Lunera-Browser fragen (läuft immer, wenn das Add-in darin geöffnet ist), sonst bei Lunera Vault
const BROWSER_BRIDGE = 'http://127.0.0.1:47812';
async function fetchFromBrowser() {
  const host = (globalThis.browser || globalThis.chrome || {}).lumenAccount;
  if (!host) return null;
  let r;
  try { r = await host.getSession(); } catch { return null; }
  if (r.state === 'ok') {
    return { state: 'ok', sess: { local: false, server: r.server, token: r.token, user: r.user, key: r.key, meta: r.meta, openedAt: r.openedAt, shared: true, lastActive: Date.now() } };
  }
  // Konto auf diesem PC (Format v2): Schlüssel kommt direkt vom Browser, Lunera Vault muss dafür nicht entsperrt sein
  if (r.state === 'local' && r.key && r.user) {
    return { state: 'ok', sess: { local: true, server: 'lumen-local:', token: r.token, user: r.user, key: r.key, meta: r.meta, openedAt: r.openedAt, shared: true, browserLocal: true, lastActive: Date.now() } };
  }
  if (r.state === 'none') return { state: 'none' };
  if (r.state === 'locked') return { state: 'unlock', user: r.user };
  host.startLock().catch(() => {});
  return null;
}

async function fetchLumenSession() {
  const direct = await fetchFromBrowser();
  if (direct) return direct;
  // Browser und Lunera Vault gleichzeitig fragen (spart einen ganzen Durchlauf, wenn das Konto in Lunera Vault liegt)
  const bP = fetchLumenSessionAt(BROWSER_BRIDGE, 4000, true);
  const lP = fetchLumenSessionAt(DESKTOP_URL, 12000, false);
  const b = await bP;
  // Browser-Schnittstelle nur bei „200 + Anmeldung“ oder „200 + {}“ (niemand angemeldet) übernehmen – sonst Lunera Vault fragen
  if (b.state === 'ok' || b.state === 'none') return b;
  const first = await lP;
  if (first.state === 'ok' || first.state === 'none' || first.state === 'error' || first.state === 'unlock') return first;
  // Antwortet der Browser mit 503, ist ein Konto auf diesem PC angemeldet und Lunera Vault wird gerade im Hintergrund
  // gestartet. Dann geduldig nachfragen (der Ladebildschirm bleibt stehen), statt sofort „Bitte im Lunera-Browser
  // öffnen“ zu zeigen – vorher musste man dafür erst auf „Erneut prüfen“ klicken.
  const waitMs = b.state === 'starting' || (globalThis.browser || globalThis.chrome || {}).lumenAccount ? 25000 : 4000;
  const end = Date.now() + waitMs;
  let last;
  for (;;) {
    last = await fetchLumenSessionAt(DESKTOP_URL, 12000, false);
    if (last.state === 'ok' || last.state === 'none' || last.state === 'error' || last.state === 'unlock') return last;
    if (Date.now() > end) break;
    await new Promise(ok => setTimeout(ok, 200));   // kurz: sobald Lunera Vault bereit ist, sofort anmelden
  }
  return last && last.reason ? { state: 'error', reason: last.reason } : { state: 'nolock' };
}
const noDesktop = isExtension ? (globalThis.browser || globalThis.chrome).runtime.getPlatformInfo().then(i => i.os !== 'win', () => false) : Promise.resolve(false);
async function fetchLumenSessionAt(base, ms, strict) {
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
  if (r.status === 200 && d && d.locked && d.user) return { state: 'unlock', user: typeof d.user === 'string' ? { username: d.user } : d.user };
  const usable = d && typeof d === 'object' && d.key && d.user && d.token && d.server;
  if ((strict ? r.status === 200 : r.ok) && usable) {
    const user = typeof d.user === 'string' ? { username: d.user } : d.user;
    return { state: 'ok', sess: { local: false, server: d.server, token: d.token, user, key: d.key, meta: d.meta, shared: !!d.shared, lastActive: Date.now() } };
  }
  const empty = r.status === 200 && d && typeof d === 'object' && !Array.isArray(d) && (d.none === true || !Object.keys(d).length);
  if (empty && d.error) return { state: 'error', reason: d.error };   // z. B. veralteter Schlüssel: Grund anzeigen
  if (empty) return { state: 'none' };
  // 503: Lunera Vault startet gerade (bzw. der Browser startet es gerade für ein Konto auf diesem PC) → kurz warten
  if (r.status === 503) return { state: 'starting' };
  // 403 von Lunera Vault: das Add-in ist dort (noch) nicht als Lunera-Add-in bekannt – direkt nach einem Update
  // schreibt der Browser seine Einstellungen erst nach einigen Sekunden. Weiter versuchen, Grund merken.
  if (!strict && r.status === 403) return { state: 'starting', reason: 'Lunera Vault: ' + ((d && d.error) || 'Zugriff verweigert') };
  // Browser-Schnittstelle: jede andere Antwort (403/404/5xx, unbrauchbarer Inhalt) → weiter bei Lunera Vault
  if (strict || r.status === 504) return { state: 'nolock' };
  if (r.ok) return { state: 'none' };
  return { state: 'error', reason: 'Lunera Vault: ' + ((d && d.error) || 'Fehler ' + r.status) };
}

// Letzte Aktivität je Anmeldung (wie background.js), damit die Sperrzeit auch nach einem Browser-Neustart gilt
let lockActivityWritten = 0;
async function lockActivityId(s) {
  const raw = new TextEncoder().encode((s.user && s.user.username) + '|' + s.token);
  return Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256', raw)), b => b.toString(16).padStart(2, '0')).join('');
}
async function noteLockActivity(s) {
  if (!s || !s.token || Date.now() - lockActivityWritten < 30000) return;
  lockActivityWritten = Date.now();
  try { await chrome.storage.local.set({ lockActivity: { id: await lockActivityId(s), at: s.lastActive || Date.now() } }); } catch { /* egal */ }
}
async function lockTimeOver(d, stored) {
  if (lockMs() === Infinity) return false;
  let at = Date.now();
  if (stored && stored.user && stored.user.username === d.user.username && stored.server === d.server && stored.key === d.key) at = stored.lastActive || 0;
  else {
    try {
      const rec = (await chrome.storage.local.get('lockActivity')).lockActivity;
      if (rec && rec.id === await lockActivityId(d)) at = rec.at || 0;
    } catch { /* egal */ }
  }
  at = await lastActive(at);
  // Eben erst mit dem Master-Passwort geöffnet: die Sperrzeit zählt ab da
  return Date.now() - Math.max(at, d.openedAt || 0) >= lockMs();
}

async function extensionSignIn(retried = false) {
  const res = await fetchLumenSession();
  let stored = null;
  try { stored = await session.get(); } catch { stored = null; }
  const fresh = stored && Date.now() - await lastActive(stored.lastActive) < lockMs();
  let r = res.state;
  const lockApi = (globalThis.browser || {}).lumenAccount;
  if (res.state === 'ok' && lockApi && lockApi.lock && await lockTimeOver(res.sess, stored)) {
    try { await lockApi.lock(); } catch { /* egal */ }
    try { await chrome.storage.local.remove('lockActivity'); lockActivityWritten = 0; } catch { /* egal */ }
    await session.clear();
    S.unlockUser = res.sess.user;
    return 'unlock';
  }
  if (res.state === 'ok') {
    const d = res.sess;
    // Gleiches Konto wie zuletzt (lokal über Lunera Vault): gespeicherte Sitzung weiterverwenden
    if (fresh && !d.shared && stored.user && stored.user.username === d.user.username && stored.server === d.server && stored.key === d.key) {
      if (await resumeSession(stored)) return 'ok';
    }
    if (await resumeSession(d)) return 'ok';
    // Anmeldung übernommen, Tresor ließ sich aber nicht öffnen – NICHT „niemand angemeldet“
    r = 'error';
  } else if (res.state === 'error') {
    S.handoffError = res.reason;
  } else if (res.state === 'unlock') {
    S.unlockUser = res.user;
  } else if (res.state === 'none' && lockApi && lockApi.hasAccounts) {
    S.hasAccounts = await lockApi.hasAccounts().catch(() => true);
    S.unreadable = !S.hasAccounts && !!lockApi.dataUnreadable && await lockApi.dataUnreadable().catch(() => false);
  }
  // Lunera Vault läuft nicht: eine noch gültige Sitzung direkt mit dem Homeserver darf weiterlaufen
  if (res.state === 'nolock' && fresh && stored.server && stored.server !== DESKTOP_URL && stored.shared) {
    if (await resumeSession(stored)) return 'ok';
  }
  if (r === 'error' && !retried) {
    // Einmal nach 1,5 s automatisch wiederholen (Lunera Vault startet evtl. gerade)
    if (S.handoff !== 'error' && !S.vaultKey) { S.handoff = 'opening'; S.screen = 'handoff'; render(); }
    await new Promise(ok => setTimeout(ok, 1500));
    return extensionSignIn(true);
  }
  return r;
}

async function afterExtensionLogin() {
  try { await chrome.storage.session.remove('lumenLocked'); } catch { /* egal */ }
  // Zum Entsperren von einer Webseite aus geöffnet: dort geht es im selben Feld weiter
  if (POPUP && S.unlockFor) window.close();
}

let handoffPoll = null, handoffBusy = false, handoffShownError = '', handoffRedraw = false;
async function handoffTry(manual) {
  // Läuft schon eine Prüfung (Abfrage im Hintergrund): danach neu zeichnen, damit der Knopf nicht auf „Prüfe …“ hängen bleibt
  if (handoffBusy) { if (manual) handoffRedraw = true; return; }
  handoffBusy = true;
  let r;
  try { r = await extensionSignIn(); } catch (ex) { S.handoffError = errText(ex); r = 'error'; } finally { handoffBusy = false; }
  if (handoffRedraw) { handoffRedraw = false; manual = true; }
  if (r === 'ok') {
    clearInterval(handoffPoll);
    await afterExtensionLogin();
    return;
  }
  if (manual || S.handoff !== r || (r === 'error' && handoffShownError !== S.handoffError)) { S.handoff = r; S.screen = 'handoff'; render(); }
  if (manual && r !== 'unlock') toast(r === 'nolock' ? 'Keine Verbindung zum Lunera-Browser.'
    : r === 'error' ? translate('Tresor ließ sich nicht öffnen:') + ' ' + translate(S.handoffError || 'unbekannter Fehler')
    : 'Im Lunera-Browser ist niemand angemeldet.', true);
  startHandoffPoll();
}

// Solange das Add-in-Fenster offen ist, regelmäßig nachsehen – sobald der Browser angemeldet ist, geht es los
function startHandoffPoll() {
  clearInterval(handoffPoll);
  handoffPoll = setInterval(() => {
    if (S.vaultKey || S.screen !== 'handoff') { clearInterval(handoffPoll); return; }
    handoffTry(false);
  }, 2500);
}

// Mehrere offene Fenster der Erweiterung: Sperren, Entsperren und geänderte Einträge gelten in allen
const PAGE_ID = isExtension ? C.randomId() : '';
let itemsStale = false;
function tellItemsChanged() {
  if (isExtension) chrome.storage.session.set({ itemsChanged: { by: PAGE_ID, at: Date.now() } }).catch(() => {});
}
async function refreshStaleItems() {
  if (!itemsStale || accountStale || !S.vaultKey || S.editing) return;
  itemsStale = false;
  try {
    if (api.demo instanceof BrowserLocalBackend) await api.demo.reload(S.user.username);
    await loadItems();
  } catch { itemsStale = true; return; }
  if (S.vaultKey && !S.editing) render();
}
// Im Browser wurde ohne Abmelden ein anderes Konto angemeldet: mitwechseln, aber nie mitten in einer Eingabe
const accountId = (local, server, name) => (local || server === DESKTOP_URL ? 'lumen-local:' : String(server || '').replace(/\/+$/, '').toLowerCase()) + '|' + name;
let accountStale = false;
async function switchAccount() {
  if (S.editing || S.failed.length || $overlay.childElementCount) {
    if (!accountStale) toast(OTHER_ACCOUNT, true);
    accountStale = true;
    return;
  }
  accountStale = false;
  S.vaultKey = null;
  S.items = [];
  S.trash = [];
  S.draft = null;
  S.failed = [];
  S.selectedId = null;
  S.query = '';
  api.token = null;
  S.handoff = 'opening';
  S.screen = 'handoff';
  render();
  await session.clear();
  handoffTry(false);
}
async function followBrowserSession(what) {
  if (what === 'items') itemsStale = true;
  let r;
  try { r = await fetchFromBrowser(); } catch { return; }
  if (!r) return;
  if (S.vaultKey && (r.state === 'unlock' || r.state === 'none')) { accountStale = false; await lock(); }
  else if (S.vaultKey && S.user && r.state === 'ok' && accountId(r.sess.local, r.sess.server, r.sess.user.username) !== accountId(S.local, S.server, S.user.username)) await switchAccount();
  else if (!S.vaultKey && r.state === 'ok' && S.handoff !== 'checking') handoffTry(false);
  else { accountStale = false; refreshStaleItems(); }
}
if (isExtension && chrome.storage && chrome.storage.session) {
  const account = (globalThis.browser || globalThis.chrome).lumenAccount;
  if (account && account.onChanged) account.onChanged.addListener(followBrowserSession);
  chrome.storage.onChanged.addListener((changes, area) => {
    const c = area === 'session' && changes.itemsChanged && changes.itemsChanged.newValue;
    if (!c || c.by === PAGE_ID) return;
    itemsStale = true;
    refreshStaleItems();
  });
  setInterval(() => { if (accountStale && !S.editing && !S.failed.length && !$overlay.childElementCount) followBrowserSession(); else refreshStaleItems(); }, 3000);
}

async function extensionBoot() {
  S.handoff = 'checking';
  try {
    const { unlockFor } = await chrome.storage.session.get('unlockFor');
    S.unlockFor = !!unlockFor && Date.now() - unlockFor.at < 30000;
    if (unlockFor) await chrome.storage.session.remove('unlockFor');
  } catch { /* egal */ }
  // Schnellweg: In diesem Browserlauf schon angemeldet (Sitzung im Arbeitsspeicher des Browsers, noch nicht
  // abgelaufen, nicht gesperrt) → Tresor sofort zeigen und erst danach im Hintergrund mit dem Browser abgleichen
  let quick = null;
  try {
    const st = await session.get();
    const locked = (await chrome.storage.session.get('lumenLocked')).lumenLocked;
    if (!locked && st && st.user && st.key && Date.now() - await lastActive(st.lastActive) < lockMs()) quick = st;
  } catch { quick = null; }
  if (quick && await resumeSession(quick, { quick: true })) { await afterExtensionLogin(); recheckHandoff(quick); return; }
  const slow = setTimeout(() => { if (!S.vaultKey) { S.screen = 'handoff'; render(); } }, 350);
  let r;
  try { r = await extensionSignIn(); } catch (ex) { S.handoffError = errText(ex); r = 'error'; } finally { clearTimeout(slow); }
  if (r === 'ok') { await afterExtensionLogin(); return; }
  S.handoff = r;
  S.screen = 'handoff';
  render();
  startHandoffPoll();
}

// Nach dem Schnellweg: stimmt die Anmeldung im Browser noch? Abgemeldet → sperren; anderes Konto → wechseln
async function recheckHandoff(prev) {
  let res;
  try { res = await fetchLumenSession(); } catch { return; }
  if (!S.vaultKey) return;
  if (res.state === 'none') { lock('Im Lunera-Browser abgemeldet'); return; }
  if (res.state !== 'ok') return;   // gerade nicht erreichbar: weiterarbeiten
  const d = res.sess, pu = prev.user && prev.user.username;
  if (d.user.username !== pu || d.key !== prev.key || d.server !== prev.server) {
    if (!(await resumeSession(d))) { S.handoff = 'error'; S.screen = 'handoff'; render(); }
  }
}

function renderHandoff() {
  const st = S.handoff || 'checking';
  if (st === 'error') handoffShownError = S.handoffError || '';
  const text = {
    checking: ['Anmeldung wird übernommen …'],
    opening: ['Anmeldung übernommen, Tresor wird geöffnet …'],
    error: ['Anmeldung übernommen, aber der Tresor ließ sich nicht öffnen.', translate('Grund:') + ' ' + (S.handoffError || translate('unbekannter Fehler'))],
    none: ['Bitte melde dich zuerst im Lunera Browser an.'],
    nolock: ['Bitte im Lunera Browser öffnen.'],
    unlock: ['Tresor entsperren', 'Angemeldet als ' + ((S.unlockUser && S.unlockUser.username) || '') + '. Gib dein Master Passwort ein, um den Tresor zu öffnen.']
  }[st] || [''];
  if (st === 'unlock') {
    const pw = h('input', { class: 'input', type: 'password', autocomplete: 'current-password', spellcheck: 'false', placeholder: 'Master-Passwort' });
    const msg = h('div', { class: 'notice', style: 'margin-bottom:14px;display:none', role: 'alert' });
    const unlockApi = (globalThis.browser || {}).lumenAccount;
    const go = async e => {
      if (!pw.value || !unlockApi || !unlockApi.unlock) return;
      const b = e && e.currentTarget;
      if (b) busy(b, true, 'Entsperre …');
      let res;
      try { res = await unlockApi.unlock(pw.value); } catch (ex) { res = { error: errText(ex) }; }
      pw.value = '';
      if (res && res.ok) { await handoffTry(true); return; }
      msg.style.display = '';
      msg.textContent = (res && res.error) || 'Entsperren hat nicht geklappt.';
      if (b) busy(b, false);
    };
    pw.addEventListener('keydown', ev => { if (ev.key === 'Enter') go(); });
    setTimeout(() => pw.focus(), 50);
    return authLayout(
      brand(),
      h('h1', { class: 'lumen-handoff-title' }, text[0]),
      h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' }, text[1]),
      unlockApi && unlockApi.unlock
        ? h('div', null, msg, h('div', { class: 'stack', style: 'margin-bottom:14px' }, pw),
          h('button', { class: 'btn btn-primary btn-block', type: 'button', onclick: go }, icon('lock'), 'Entsperren'),
          recoverLink((S.unlockUser && S.unlockUser.username) || '-', () => handoffTry(true)))
        : h('div', { class: 'notice', style: 'margin-bottom:14px' }, icon('info'), h('span', null, 'Entsperre den Tresor im Lunera Browser oder in Lunera Vault.')));
  }
  const account = (globalThis.browser || {}).lumenAccount;
  if (st === 'none' && S.unreadable) return renderDataError();
  const create = cls => h('button', { class: cls, type: 'button', onclick: async () => { await account.openAccountSettings().catch(() => {}); if (POPUP) window.close(); } }, 'Konto erstellen');
  if (st === 'none' && account && account.openAccountSettings && S.hasAccounts === false && !S.showSignIn) {
    return authLayout(
      brand(),
      h('h1', { class: 'lumen-handoff-title' }, 'Noch kein Konto'),
      h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' }, 'Lege zuerst ein Lunera Konto an. Es gilt für den Lunera Browser und Lunera Vault.'),
      create('btn btn-primary btn-block'),
      h('div', { class: 'auth-links' }, h('button', { class: 'link', type: 'button', onclick: () => { S.showSignIn = true; render(); } }, 'Anmelden')));
  }
  if (st === 'none' && account && account.signIn) {
    const user = h('input', { class: 'input', type: 'text', autocomplete: 'username', spellcheck: 'false', placeholder: 'Benutzername' });
    const pw = h('input', { class: 'input', type: 'password', autocomplete: 'current-password', spellcheck: 'false', placeholder: 'Master-Passwort' });
    const code = h('input', { class: 'input', type: 'text', inputmode: 'numeric', autocomplete: 'off', maxlength: '7', placeholder: '2FA-Code', style: 'display:none' });
    const msg = h('div', { class: 'notice', style: 'margin-bottom:14px;display:none', role: 'alert' });
    const submit = h('button', { class: 'btn btn-primary btn-block', type: 'button' }, icon('lock'), 'Anmelden');
    const go = async () => {
      if (!user.value.trim() || !pw.value || submit.disabled) return;
      busy(submit, true, 'Anmelden …');
      let res;
      try { res = await account.signIn(user.value, pw.value, code.value); } catch (ex) { res = { error: errText(ex) }; }
      if (res && res.ok) { pw.value = ''; await handoffTry(true); return; }
      if (res && res.twoFactorRequired) { code.style.display = ''; setTimeout(() => code.focus(), 50); }
      msg.style.display = '';
      msg.textContent = translate((res && res.error) || 'Anmelden hat nicht geklappt.');
      busy(submit, false);
    };
    submit.onclick = go;
    for (const f of [user, pw, code]) f.addEventListener('keydown', ev => { if (ev.key === 'Enter') go(); });
    setTimeout(() => user.focus(), 50);
    return authLayout(
      brand(),
      h('h1', { class: 'lumen-handoff-title' }, 'Mit deinem Lunera Konto anmelden'),
      h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' }, 'Die Anmeldung gilt für den Lunera Browser und Lunera Vault.'),
      msg, h('div', { class: 'stack', style: 'margin-bottom:14px' }, user, pw, code), submit,
      account.openAccountSettings ? h('div', { class: 'auth-links' }, create('link')) : null,
      recoverLink(null, () => handoffTry(true)));
  }
  const btn = st === 'checking' || st === 'opening' ? null : h('button', {
    class: 'btn btn-primary btn-block', type: 'button',
    onclick: async e => { busy(e.currentTarget, true, 'Prüfe …'); await handoffTry(true); }
  }, icon('refresh'), st === 'error' ? 'Erneut versuchen' : 'Erneut prüfen');
  return authLayout(
    brand(),
    h('h1', { class: 'lumen-handoff-title' }, text[0]),
    text[1] ? h('p', { class: 'muted', style: 'margin:0 0 18px;line-height:1.5' }, text[1]) : null,
    btn);
}

// Nur noch Hell und Dunkel, ein schlichtes Design: frühere Werte (Grau, Farbverlauf, Spezialdesigns, Prisma, Regler)
// umwandeln. Läuft bei jedem Start, weil auch ein älteres Programm sie noch einmal schreiben kann.
const OLD_DESIGN = ['liquid', 'edition', 'edBest', 'scheme', 'custom', 'accent', 'glass', 'glassMode', 'glow', 'tone'];
function convertDesign(saved) {
  const p = S.prefs, before = JSON.stringify([p, OLD_DESIGN.filter(k => k in p)]);
  if (p.theme === 'gray') p.theme = 'light';
  if (p.theme === 'tone') p.theme = (p.tone || 0) >= 50 ? 'light' : 'dark';
  if (!THEME_OPTS.some(o => o[0] === p.theme)) p.theme = 'dark';
  if (!saved.tint && Object.keys(saved).length) {
    const near = { lavendel: 'pflaume', ozean: 'ozean', polarlicht: 'salbei', wald: 'wald', graphit: 'grau', sand: 'sand', glut: 'terrakotta', abendrot: 'terrakotta', sternennebel: 'pflaume', gletscher: 'ozean' };
    const own = saved.scheme === 'custom' && saved.custom ? saved.custom.acc1 : saved.accent;
    if (own) { p.tint = 'eigene'; p.tintColor = own; }
    else p.tint = near[saved.scheme] || 'nacht';
  }
  if (!TINTS[p.tint] && p.tint !== 'eigene') p.tint = 'nacht';
  OLD_DESIGN.forEach(k => { delete p[k]; });
  p.style = 'flat';
  return JSON.stringify([p, []]) !== before;
}

async function boot() {
  const saved = await settings.get('prefs', {}) || {};
  S.prefs = { ...S.prefs, ...saved };
  // 15 Minuten war früher ab Werk eingestellt: nur eine selbst gewählte Sperrzeit bleibt
  if (S.prefs.autoLock === 15 && !S.prefs.autoLockSet) S.prefs.autoLock = 0;
  if (convertDesign(saved)) await settings.set('prefs', S.prefs);
  delete S.prefs.compact;
  await loadLumenDesign();
  applyTheme();
  // Design im Browser geändert, während Lunera Vault offen ist (großes Fenster): beim Zurückkommen übernehmen
  if (LUMEN_UI) {
    const reload = async () => { if (await loadLumenDesign()) { setLanguage(resolveLanguage(S.prefs.lang, LUMEN_UI && LUMEN_UI.langs)); applyTheme(); render(); } };
    window.addEventListener('focus', reload);
    const acc = (globalThis.browser || {}).lumenAccount;
    if (acc && acc.onDesignChanged) acc.onDesignChanged.addListener(reload);
  }
  setLanguage(resolveLanguage(S.prefs.lang, LUMEN_UI && LUMEN_UI.langs));
  updateCompact(false);
  // Programmfenster: passende Fenstergröße für breite oder kompakte Ansicht
  if (host && !POPUP) host.postMessage('layout:wide');
  S.server = await settings.get('server', null);
  S.lastUser = await settings.get('lastUser', '');
  S.accounts = await settings.get('accounts', {});
  S.avatars = await settings.get('avatars', {});
  S.avatarColors = await settings.get('avatarColors', {});
  S.displayNames = await settings.get('displayNames', {});

  if (isExtension && chrome.tabs && POPUP) {
    try {
      const [t] = await chrome.tabs.query({ active: true, currentWindow: true });
      if (t && t.url && /^https?:/.test(t.url)) S.tab = { id: t.id, url: t.url, host: new URL(t.url).hostname };
    } catch { /* keine Tab-Infos */ }
    if (S.tab && globalThis.browser && browser.lumenAccount && browser.lumenAccount.baseDomain) {
      try { S.tab.site = await browser.lumenAccount.baseDomain(S.tab.host.replace(/^www\./, '').toLowerCase()); } catch { /* nur exakter Host */ }
    }
  }

  // Erweiterung (Add-in): keine eigene Anmeldung – immer mit dem Konto aus dem Lunera-Browser (bzw. Lunera Vault)
  if (isExtension) { await extensionBoot(); return; }

  // Desktop-App: gemeinsame Anmeldung aller Lunera-Apps – ist irgendwo angemeldet, hier direkt mit demselben Benutzer
  if (host && !POPUP) {
    watchShared();
    try {
      const st = await readShared();
      sharedSeen = st.state === 'ok' ? await sharedId(st.sess) : null;
      sharedGap = st.state === 'missing';
      if (st.state === 'ok' && await resumeSession(st.sess, { fromBrowser: true })) return;
    } catch { /* gerade nicht lesbar – der Wächter versucht es weiter */ }
  }

  // Desktop-App: „Angemeldet bleiben“ – nur, wenn die Sperrzeit seit der letzten Aktivität nicht abgelaufen ist
  if (host) {
    const rem = await settings.get('remembered', null);
    const active = await settings.get('rememberedActive', 0);
    // Nur fortsetzen, wenn die gemerkte Sitzung zum zuletzt benutzten Konto gehört – sonst nicht raten, sondern anmelden lassen
    if (rem && rem.blob && rem.username === S.lastUser && Date.now() - active < lockMs()) {
      try {
        const saved = JSON.parse(utf8b64(await hostCall('unprotect', rem.blob)));
        S.remember = true;
        if (await resumeSession(saved)) return;
      } catch { /* Sitzung nicht mehr gültig */ }
    }
    if (rem) await clearRemembered();
    S.remember = false;
  }

  if (params.get('local') === '1' || (await settings.get('mode', '')) === 'local') return startLocal(true);
  if (!S.server) { S.screen = 'connect'; render(); return; }
  await checkServer();
}
// Lunera-Daten nicht lesbar: Hinweis mit „Erneut versuchen“ statt Einrichtung (es wird nichts verändert)
boot().catch(ex => {
  if (isDataError(ex)) { showDataError(); return; }
  console.error('boot', ex);
  // nie ein leeres Fenster: Grund zeigen, „Erneut versuchen“ ist auf dem Hinweis-Bildschirm
  try {
    if (isExtension) { S.handoff = 'error'; S.handoffError = errText(ex); S.screen = 'handoff'; }
    else if (!S.screen || S.screen === 'boot') S.screen = 'connect';
    render();
  } catch (e2) { console.error('boot render', e2); }
});
