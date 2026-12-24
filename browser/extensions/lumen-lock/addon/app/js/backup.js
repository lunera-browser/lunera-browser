// Lunera Vault: Sicherung schreiben und JSON-Dateien lesen. Ohne DOM, damit es sich testen lässt.
// Die verschlüsselte Sicherung nutzt dieselben Bausteine wie der Tresor (PBKDF2, HKDF, AES-256-GCM aus crypto.js).

import * as C from './crypto.js';
import { hostOf } from './csvimport.js';

const APP = 'lunera-vault';
const SEALED = 'encrypted-backup';
const OURS = /^(lunera|lumen|nachttresor)/i;
const MAX_ITERATIONS = 5000000;
const str = v => (typeof v === 'string' ? v : v === null || v === undefined ? '' : String(v));

export const TEXT = {
  noJson: 'Die Datei ist kein lesbares JSON.',
  foreign: 'Diese Datei kennt Lunera Vault nicht. Es wurde nichts übernommen. Exportiere die Passwörter im anderen Programm als CSV.',
  foreignSealed: 'Diese Datei ist mit dem anderen Programm verschlüsselt. Exportiere sie dort noch einmal unverschlüsselt als JSON oder CSV.',
  newer: 'Diese Sicherung stammt aus einer neueren Version von Lunera Vault.',
  broken: 'Die Sicherung ist beschädigt.',
  wrong: 'Passwort der Sicherung falsch oder Datei beschädigt.'
};

const cleanHistory = h => (Array.isArray(h) ? h : []).filter(x => x && typeof x.password === 'string' && x.password)
  .map(x => ({ password: x.password, at: Number(x.at) || 0 })).slice(0, 5);

export function plainBackup(items, groups) {
  return {
    app: APP, version: 2, exportedAt: new Date().toISOString(), groups: [...groups],
    items: items.filter(i => !i.broken).map(i => {
      const o = {
        name: i.name, url: i.url, username: i.username, password: i.password, totp: i.totp, notes: i.notes,
        favorite: !!i.favorite, group: i.group || ''
      };
      if (Number.isFinite(i.order)) o.order = i.order;
      const history = cleanHistory(i.history);
      if (history.length) o.history = history;
      return o;
    })
  };
}

export async function sealBackup(plain, password) {
  const salt = C.newSalt();
  const { encKey } = await C.deriveKeys(password, salt, C.KDF_ITERATIONS);
  const file = { app: APP, type: SEALED, version: 1, salt, iterations: C.KDF_ITERATIONS, data: await C.encryptJson(encKey, plain) };
  // Vor dem Herausgeben gegenlesen: eine Sicherung, die sich nicht öffnen lässt, ist schlimmer als keine
  if ((await openBackup(file, password)).entries.length !== plain.items.length) throw new Error(TEXT.broken);
  return file;
}

export async function openBackup(file, password) {
  if (file.version !== 1) throw new Error(TEXT.newer);
  if (typeof file.salt !== 'string' || typeof file.data !== 'string' || !(file.iterations <= MAX_ITERATIONS)) throw new Error(TEXT.broken);
  let plain;
  try {
    const { encKey } = await C.deriveKeys(password, file.salt, file.iterations);
    plain = await C.decryptJson(encKey, file.data);
  } catch { throw new Error(TEXT.wrong); }
  return ours(plain);
}

function ours(data) {
  const list = Array.isArray(data) ? data : data && data.items;
  if (!Array.isArray(list)) throw new Error(TEXT.broken);
  if (data.version > 2) throw new Error(TEXT.newer);
  const groups = (Array.isArray(data.groups) ? data.groups : []).map(g => str(g).trim()).filter(Boolean);
  const bad = [];
  const entries = [];
  list.forEach((it, i) => {
    if (!it || typeof it !== 'object') { bad.push({ line: i + 1, why: 'Kein Login-Eintrag' }); return; }
    const url = str(it.url).trim(), username = str(it.username);
    const e = {
      line: i + 1, name: str(it.name).trim() || hostOf(url) || username.trim() || 'Import', url, username, password: str(it.password),
      totp: str(it.totp).trim(), notes: str(it.notes), favorite: !!it.favorite, group: str(it.group).trim()
    };
    if (Number.isFinite(it.order)) e.order = it.order;
    const history = cleanHistory(it.history);
    if (history.length) e.history = history;
    entries.push(e);
  });
  return { format: 'Lunera Vault', exact: true, entries, groups, bad, total: list.length, lost: [] };
}

// Felder: 1 Login, 2 Notiz. Karten, Identitäten und Passkeys kennt der Tresor nicht, sie werden genannt.
function bitwarden(data) {
  const folders = new Map([...(data.folders || []), ...(data.collections || [])].filter(f => f && f.id).map(f => [f.id, str(f.name).trim()]));
  const entries = [], bad = [], lost = new Set();
  data.items.forEach((it, i) => {
    const type = it && Number(it.type), login = (it && it.login) || {};
    if (type !== 1 && type !== 2) { bad.push({ line: i + 1, why: 'Kein Login-Eintrag' }); return; }
    const uris = (Array.isArray(login.uris) ? login.uris : []).map(u => str(u && u.uri).trim()).filter(Boolean);
    const notes = [str(it.notes)];
    if (uris.length > 1) notes.push(uris.slice(1).join('\n'));
    const extra = (Array.isArray(it.fields) ? it.fields : []).filter(f => f && (f.name || f.value)).map(f => str(f.name) + ': ' + str(f.value));
    if (extra.length) notes.push(extra.join('\n'));
    if (Array.isArray(login.fido2Credentials) && login.fido2Credentials.length) lost.add('Passkeys');
    const url = uris[0] || '', username = str(login.username);
    const e = {
      line: i + 1, name: str(it.name).trim() || hostOf(url) || username.trim() || 'Import', url, username, password: str(login.password),
      totp: str(login.totp).trim(), notes: notes.filter(Boolean).join('\n\n'), favorite: !!it.favorite,
      group: folders.get(it.folderId) || folders.get((it.collectionIds || [])[0]) || ''
    };
    const history = cleanHistory((it.passwordHistory || []).map(x => ({ password: x && x.password, at: Date.parse(x && x.lastUsedDate) || 0 })));
    if (history.length) e.history = history;
    if (!e.password && !e.username.trim() && !e.notes && !e.totp) { bad.push({ line: i + 1, why: 'Weder Benutzername noch Passwort' }); return; }
    entries.push(e);
  });
  return { format: 'Bitwarden', exact: true, entries, groups: [...new Set(entries.map(e => e.group).filter(Boolean))], bad, total: data.items.length, lost: [...lost] };
}

// → { sealed: Datei } (Passwort nötig, dann openBackup) oder { format, entries, groups, bad, total, lost }
export function readJson(text) {
  let data;
  try { data = JSON.parse(String(text || '').replace(/^\uFEFF/, '')); } catch { throw new Error(TEXT.noJson); }
  if (!data || typeof data !== 'object') throw new Error(TEXT.foreign);
  const app = typeof data.app === 'string' ? data.app : '';
  if (OURS.test(app)) return data.type === SEALED ? { sealed: data } : ours(data);
  if (Array.isArray(data)) {
    // Frühe eigene Exporte waren eine reine Liste
    if (data.length && data.every(it => it && typeof it.name === 'string' && typeof it.password === 'string' && typeof it.username === 'string')) return ours(data);
    throw new Error(TEXT.foreign);
  }
  if (data.encrypted === true) throw new Error(TEXT.foreignSealed);
  if (data.encrypted === false && Array.isArray(data.items)) return bitwarden(data);
  throw new Error(TEXT.foreign);
}
