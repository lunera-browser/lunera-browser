// Lunera Vault: Verschlüsselung im Client (Zero-Knowledge).
// Der Server bekommt nie das Master-Passwort und nie entschlüsselte Einträge.
//
// Master-Passwort --PBKDF2-SHA256 (600.000 Runden)--> Master-Schlüssel
//   Master-Schlüssel --HKDF "enc"--> AES-256-GCM-Schlüssel (entschlüsselt den Tresor-Schlüssel)
//   Master-Schlüssel --HKDF "auth"--> Anmelde-Hash (nur der geht an den Server)
// Tresor-Schlüssel: zufälliger AES-256-GCM-Schlüssel, verschlüsselt jeden Eintrag einzeln.

const te = new TextEncoder();
const td = new TextDecoder();

export const KDF_ITERATIONS = 600000;

export function b64e(buf) {
  const bytes = buf instanceof Uint8Array ? buf : new Uint8Array(buf);
  let s = '';
  for (let i = 0; i < bytes.length; i += 0x8000) {
    s += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
  }
  return btoa(s);
}

export function b64d(str) {
  const s = atob(str);
  const out = new Uint8Array(s.length);
  for (let i = 0; i < s.length; i++) out[i] = s.charCodeAt(i);
  return out;
}

export function randomBytes(n) {
  return crypto.getRandomValues(new Uint8Array(n));
}

export function randomId() {
  return b64e(randomBytes(18)).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

export function newSalt() {
  return b64e(randomBytes(16));
}

// Die Rundenzahl kommt bei der Anmeldung vom Server. Ohne Untergrenze koennte ein gefaelschter Server
// (oder jemand im Netz bei http://) sie auf 1 setzen und das Master-Passwort billig durchprobieren.
export const MIN_KDF_ITERATIONS = 100000;

export async function deriveKeys(password, saltB64, iterations = KDF_ITERATIONS) {
  if (!Number.isInteger(iterations) || iterations < MIN_KDF_ITERATIONS) {
    throw new Error('Der Server verlangt eine unsichere Schlüsselableitung. Anmeldung abgebrochen.');
  }
  if (!crypto.subtle) {
    throw new Error('Verschlüsselung nicht verfügbar. Die App muss über die Desktop-App oder die Browser-Erweiterung geöffnet werden.');
  }
  const base = await crypto.subtle.importKey('raw', te.encode(password.normalize('NFKC')), 'PBKDF2', false, ['deriveBits']);
  const master = await crypto.subtle.deriveBits(
    { name: 'PBKDF2', hash: 'SHA-256', salt: b64d(saltB64), iterations }, base, 256);
  const hk = await crypto.subtle.importKey('raw', master, 'HKDF', false, ['deriveBits', 'deriveKey']);
  const zero = new Uint8Array(32);
  const encKey = await crypto.subtle.deriveKey(
    { name: 'HKDF', hash: 'SHA-256', salt: zero, info: te.encode('nachttresor/enc') },
    hk, { name: 'AES-GCM', length: 256 }, false, ['encrypt', 'decrypt']);
  const authBits = await crypto.subtle.deriveBits(
    { name: 'HKDF', hash: 'SHA-256', salt: zero, info: te.encode('nachttresor/auth') }, hk, 256);
  return { encKey, authHash: b64e(authBits) };
}

async function seal(key, bytes) {
  const iv = randomBytes(12);
  const ct = await crypto.subtle.encrypt({ name: 'AES-GCM', iv }, key, bytes);
  return 'v1.' + b64e(iv) + '.' + b64e(ct);
}

async function open(key, sealed) {
  const parts = String(sealed).split('.');
  if (parts.length !== 3 || parts[0] !== 'v1') throw new Error('Unbekanntes Datenformat');
  const pt = await crypto.subtle.decrypt({ name: 'AES-GCM', iv: b64d(parts[1]) }, key, b64d(parts[2]));
  return new Uint8Array(pt);
}

export async function generateVaultKey() {
  return crypto.subtle.generateKey({ name: 'AES-GCM', length: 256 }, true, ['encrypt', 'decrypt']);
}

export async function exportKey(key) {
  return b64e(await crypto.subtle.exportKey('raw', key));
}

export async function importVaultKey(rawB64) {
  return crypto.subtle.importKey('raw', b64d(rawB64), { name: 'AES-GCM' }, true, ['encrypt', 'decrypt']);
}

export async function wrapVaultKey(vaultKey, encKey) {
  const raw = new Uint8Array(await crypto.subtle.exportKey('raw', vaultKey));
  return seal(encKey, raw);
}

export async function unwrapVaultKey(protectedKey, encKey) {
  try {
    const raw = await open(encKey, protectedKey);
    return crypto.subtle.importKey('raw', raw, { name: 'AES-GCM' }, true, ['encrypt', 'decrypt']);
  } catch {
    throw new Error('Tresor-Schlüssel konnte nicht entschlüsselt werden.');
  }
}

// Wiederherstellungsschlüssel: 160 Bit Zufall als 32 Zeichen, umschließt wie das Master-Passwort nur den Tresor-Schlüssel
const B32 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
export function newRecoveryCode() {
  const bits = Array.from(randomBytes(20), b => b.toString(2).padStart(8, '0')).join('');
  return bits.match(/.{5}/g).map(x => B32[parseInt(x, 2)]).join('').match(/.{4}/g).join(' ');
}
export function cleanRecoveryCode(input) {
  const code = String(input || '').toUpperCase().replace(/0/g, 'O').replace(/1/g, 'I').replace(/8/g, 'B').replace(/[^A-Z2-7]/g, '');
  if (code.length !== 32) throw new Error('Der Wiederherstellungsschlüssel hat 32 Zeichen.');
  return code;
}

export async function encryptJson(key, obj) {
  return seal(key, te.encode(JSON.stringify(obj)));
}

export async function decryptJson(key, sealed) {
  return JSON.parse(td.decode(await open(key, sealed)));
}

// ---------- Passwort-Generator ----------

const SETS = {
  lower: 'abcdefghijkmnopqrstuvwxyz',
  upper: 'ABCDEFGHJKLMNPQRSTUVWXYZ',
  digits: '23456789',
  symbols: '!#$%&*+-=?@^_~.,:;'
};

function randomInt(max) {
  // gleichverteilt ohne Modulo-Verzerrung
  const limit = Math.floor(0x100000000 / max) * max;
  const buf = new Uint32Array(1);
  do { crypto.getRandomValues(buf); } while (buf[0] >= limit);
  return buf[0] % max;
}

export function generatePassword({ length = 20, lower = true, upper = true, digits = true, symbols = true } = {}) {
  const sets = [];
  if (lower) sets.push(SETS.lower);
  if (upper) sets.push(SETS.upper);
  if (digits) sets.push(SETS.digits);
  if (symbols) sets.push(SETS.symbols);
  if (!sets.length) sets.push(SETS.lower);
  const all = sets.join('');
  length = Math.max(sets.length, Math.min(128, length));
  const chars = sets.map(s => s[randomInt(s.length)]);
  while (chars.length < length) chars.push(all[randomInt(all.length)]);
  for (let i = chars.length - 1; i > 0; i--) {
    const j = randomInt(i + 1);
    [chars[i], chars[j]] = [chars[j], chars[i]];
  }
  return chars.join('');
}

export { passwordStrength } from './strength.js';
