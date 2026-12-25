// CSV-Import: Datei lesen, Format erkennen, Zeilen prüfen, Duplikate finden. Ohne DOM, damit es sich testen lässt.

export const FIELDS = [
  ['name', 'Titel'], ['url', 'Adresse'], ['username', 'Benutzername'],
  ['password', 'Passwort'], ['notes', 'Notizen'], ['totp', '2FA-Schlüssel']
];

const SYN = {
  name: ['name', 'title', 'titel', 'account', 'konto', 'eintrag', 'bezeichnung'],
  url: ['url', 'login_uri', 'website', 'web site', 'webseite', 'origin', 'uri', 'adresse', 'link', 'domain'],
  username: ['username', 'login_username', 'login name', 'user', 'user name', 'benutzername', 'benutzer', 'login', 'email', 'e-mail'],
  password: ['password', 'login_password', 'passwort', 'kennwort', 'pass', 'pw'],
  notes: ['note', 'notes', 'comments', 'comment', 'extra', 'notiz', 'notizen', 'bemerkung'],
  totp: ['totp', 'login_totp', 'otpauth', 'otp', '2fa']
};

export const FORMATS = {
  firefox: { label: 'Firefox / Lunera', test: h => has(h, 'url', 'username', 'password') && (has(h, 'httprealm') || has(h, 'formactionorigin') || has(h, 'guid')),
    map: { url: ['url'], username: ['username'], password: ['password'] } },
  bitwarden: { label: 'Bitwarden', test: h => has(h, 'login_uri') || has(h, 'login_password'),
    map: { name: ['name'], url: ['login_uri'], username: ['login_username'], password: ['login_password'], notes: ['notes'], totp: ['login_totp'] } },
  keepass: { label: 'KeePass', test: h => has(h, 'login name') || (has(h, 'group', 'title', 'password') && (has(h, 'url') || has(h, 'username'))),
    map: { name: ['account', 'title'], url: ['web site', 'url'], username: ['login name', 'username'], password: ['password'], notes: ['comments', 'notes'], totp: ['totp'] } },
  chrome: { label: 'Chrome / Edge', test: h => has(h, 'name', 'url', 'username', 'password'),
    map: { name: ['name'], url: ['url'], username: ['username'], password: ['password'], notes: ['note', 'notes'] } },
  generic: { label: 'Eigene Zuordnung', test: () => true, map: null }
};
export const FORMAT_ORDER = ['firefox', 'chrome', 'bitwarden', 'keepass', 'generic'];

function has(head, ...names) { return names.every(n => head.includes(n)); }

export function decodeBytes(buf) {
  const u8 = buf instanceof Uint8Array ? buf : new Uint8Array(buf);
  let text = new TextDecoder('utf-8').decode(u8);
  // Ältere Exporte (KeePass 1, Excel) sind oft Windows-1252
  if (text.includes('�')) text = new TextDecoder('windows-1252').decode(u8);
  return text.replace(/^﻿/, '');
}

export function sniffDelimiter(text) {
  let q = false, line = '';
  for (let i = 0; i < text.length && i < 20000; i++) {
    const c = text[i];
    if (c === '"') q = !q;
    if (!q && (c === '\n' || c === '\r')) break;
    if (!q) line += c;
  }
  const score = d => line.split(d).length - 1;
  const best = [',', ';', '\t'].map(d => [d, score(d)]).sort((a, b) => b[1] - a[1])[0];
  return best[1] > 0 ? best[0] : ',';
}

// → { rows: [{ cells, line }], open: Zeilennummer eines nicht geschlossenen Anführungszeichens oder 0 }
export function parseCsv(text, delim = ',') {
  const rows = [];
  let row = [], f = '', q = false, line = 1, start = 1, quoteLine = 0;
  const end = () => { row.push(f); if (row.some(x => x.trim())) rows.push({ cells: row, line: start }); row = []; f = ''; start = line + 1; };
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (q) {
      if (c === '"') { if (text[i + 1] === '"') { f += '"'; i++; } else q = false; }
      else {
        if (c === '\r') { line++; if (text[i + 1] === '\n') i++; f += '\n'; }
        else { if (c === '\n') line++; f += c; }
      }
    } else if (c === '"' && !f) { q = true; quoteLine = line; }
    else if (c === delim) { row.push(f); f = ''; }
    else if (c === '\n' || c === '\r') {
      if (c === '\r' && text[i + 1] === '\n') i++;
      end(); line++; start = line;
    } else f += c;
  }
  if (f || row.length) end();
  return { rows, open: q ? quoteLine : 0 };
}

export function hostOf(url) {
  try {
    const u = new URL(/^[a-z][a-z0-9+.-]*:\/\//i.test(url) ? url : 'https://' + url);
    return u.hostname.replace(/^www\./, '').toLowerCase();
  } catch { return ''; }
}

export function detectFormat(head) {
  return FORMAT_ORDER.find(id => FORMATS[id].test(head));
}

// Spalten-Zuordnung: Index je Feld (-1 = keine)
export function mappingFor(formatId, head) {
  const map = {};
  const spec = FORMATS[formatId] && FORMATS[formatId].map;
  for (const [k] of FIELDS) {
    const names = spec ? spec[k] || [] : SYN[k];
    map[k] = head.findIndex(x => names.includes(x));
  }
  return map;
}

export function readFile(text) {
  const clean = String(text || '').replace(/^﻿/, '');
  const delim = sniffDelimiter(clean);
  const { rows, open } = parseCsv(clean, delim);
  const header = rows.length ? rows[0].cells.map(x => x.trim()) : [];
  const head = header.map(x => x.toLowerCase());
  const format = rows.length ? detectFormat(head) : 'generic';
  return { delim, header, head, body: rows.slice(1), open, format, map: mappingFor(format, head) };
}

// Ohne Adresse zählt der Name mit: sonst wären alle Einträge ohne Adresse (WLAN, Router, PIN) untereinander Duplikate
const keyOf = (url, user, name) => {
  const site = hostOf(url) || String(url || '').trim().toLowerCase();
  return (site || 'name:' + String(name || '').trim().toLowerCase()) + '\n' + String(user || '').trim().toLowerCase();
};

// Vorschau: was würde importiert, was ist doppelt, was ist kaputt
// existing: Einträge des Tresors ({ id, url, username, password, … })
export function analyze(file, map, existing, validTotp = () => true) {
  const width = file.header.length;
  const vault = new Map();
  for (const it of existing) if (!it.broken && it.kind !== 'groups') { const k = keyOf(it.url, it.username, it.name); if (!vault.has(k)) vault.set(k, it); }
  const seen = new Map();
  const out = { fresh: [], same: [], conflict: [], bad: [], total: file.body.length };
  const bitwarden = file.format === 'bitwarden' ? file.head.indexOf('type') : -1;
  for (const r of file.body) {
    const get = k => (map[k] >= 0 ? (r.cells[map[k]] || '') : '');
    if (file.open && r.line >= file.open) { out.bad.push({ line: r.line, why: 'Anführungszeichen nicht geschlossen' }); continue; }
    if (r.cells.length !== width && !(r.cells.length > width && r.cells.slice(width).every(x => !x.trim()))) {
      out.bad.push({ line: r.line, why: 'Falsche Spaltenzahl' }); continue;
    }
    if (bitwarden >= 0 && r.cells[bitwarden] && r.cells[bitwarden].trim().toLowerCase() !== 'login') {
      out.bad.push({ line: r.line, why: 'Kein Login-Eintrag' }); continue;
    }
    const url = get('url').trim(), username = get('username'), password = get('password');
    if (!password && !username.trim()) { out.bad.push({ line: r.line, why: 'Weder Benutzername noch Passwort' }); continue; }
    let totp = get('totp').trim();
    if (totp && !validTotp(totp)) totp = '';
    const entry = { line: r.line, name: get('name').trim() || hostOf(url) || username.trim() || 'Untitled', url, username, password, notes: get('notes'), totp };
    const k = keyOf(url, username, entry.name);
    const prev = seen.get(k) || vault.get(k);
    if (!prev) { seen.set(k, entry); out.fresh.push(entry); continue; }
    if (prev.password === password) { out.same.push({ entry, target: prev }); continue; }
    // Ziel bleibt der erste Eintrag (Tresor oder erste Zeile der Datei): weitere Passwörter desselben Kontos werden dort gesammelt
    out.conflict.push({ entry, target: prev });
  }
  return out;
}

// Zusammenführen: neues Passwort übernehmen, leere Felder füllen, Notizen anhängen, altes Passwort in den Notizen merken
export function merge(target, entry) {
  const notes = [target.notes || ''];
  if (entry.notes && !String(target.notes || '').includes(entry.notes)) notes.push(entry.notes);
  if (target.password && target.password !== entry.password) notes.push('Previous password: ' + target.password);
  return {
    ...target,
    name: target.name || entry.name, url: target.url || entry.url, username: target.username || entry.username,
    password: entry.password || target.password, totp: target.totp || entry.totp,
    notes: notes.filter(Boolean).join('\n\n')
  };
}
