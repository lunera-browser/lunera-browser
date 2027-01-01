// Lunera – lokaler Modus ohne Server.
// Bildet die Schnittstelle von server/server.js nach und speichert alles auf diesem Gerät.
// Gespeichert werden nur verschlüsselte Einträge – die Verschlüsselung läuft genau wie mit Server.

import { ApiError } from './api.js';
import { b64e, randomBytes } from './crypto.js';
import { base32Decode, totpCode } from './totp.js';

const B32 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
const USERNAME_RE = /^[a-z0-9._-]{3,32}$/;
// ohne Prototyp: Namen wie constructor oder __proto__ treffen keine geerbten Eigenschaften
const dict = o => Object.assign(Object.create(null), o || {});

function b32(bytes) {
  let bits = 0, val = 0, out = '';
  for (const b of bytes) {
    val = ((val << 8) | b) & 0xffff;
    bits += 8;
    while (bits >= 5) { out += B32[(val >>> (bits - 5)) & 31]; bits -= 5; }
  }
  if (bits > 0) out += B32[(val << (5 - bits)) & 31];
  return out;
}

function inviteCode() {
  const s = b32(randomBytes(8)).slice(0, 12);
  return s.slice(0, 4) + '-' + s.slice(4, 8) + '-' + s.slice(8, 12);
}

// Vermerk, was hier gelöscht wurde: beim Zusammenführen mit der Datei bleibt es sonst erhalten (LuneraVault.cs MergeUser)
function noteDeleted(u, ids) {
  const limit = new Date(Date.now() - 7 * 864e5).toISOString(), now = new Date().toISOString();
  const kept = Object.entries(u.deletedItems || {}).filter(([id, at]) => at > limit && !u.items[id]);
  u.deletedItems = Object.fromEntries([...kept, ...ids.map(id => [String(id), now])]);
}

const wait = ms => new Promise(r => setTimeout(r, ms));

class MemoryBackend {
  constructor() {
    this.users = dict();
    this.invites = {};
    this.sessions = {};
  }

  fail(status, error, extra = {}) {
    throw new ApiError(error, status, { error, ...extra });
  }

  user(token) {
    const name = this.sessions[token];
    const u = name && this.users[name];
    if (!u) this.fail(401, 'Sitzung abgelaufen. Bitte neu anmelden.');
    return u;
  }

  admin(token) {
    const u = this.user(token);
    if (u.role !== 'admin') this.fail(403, 'Nur für Administratoren.');
    return u;
  }

  async checkTotp(secret, code) {
    code = String(code || '').replace(/\s/g, '');
    if (!/^\d{6}$/.test(code)) return false;
    const cfg = { key: base32Decode(secret), digits: 6, period: 30, algorithm: 'SHA-1' };
    for (const d of [0, -1, 1]) {
      if (await totpCode(cfg, Date.now() + d * 30000) === code) return true;
    }
    return false;
  }

  newUser(b, role) {
    if (!USERNAME_RE.test(b.username || '')) this.fail(400, 'Benutzername: 3–32 Zeichen, nur a–z, 0–9, Punkt, Minus, Unterstrich.');
    if (this.users[b.username]) this.fail(409, 'Diesen Benutzer gibt es schon.');
    this.users[b.username] = {
      username: b.username, role, salt: b.salt, iterations: b.iterations, authHash: b.authHash,
      protectedKey: b.protectedKey, totp: null, totpPending: null, items: {},
      createdAt: new Date().toISOString(), lastLogin: null
    };
  }

  async handle(method, path, b, token) {
    // (Früher hier eine künstliche Pause von 120 ms aus dem Demo-Modus – im versteckten Lunera Vault wurde daraus
    // durch die Zeitgeber-Drosselung bis zu 1 s je Anfrage. Entfernt: lokale Anfragen antworten sofort.)
    const key = method + ' ' + path.replace(/\/[^/]+$/, '/:id');
    const id = decodeURIComponent(path.split('/').pop());

    if (method === 'GET' && path === '/api/status') {
      return { app: 'nachttresor', version: 'lokal', setupRequired: Object.keys(this.users).length === 0, local: true };
    }
    if (method === 'POST' && path === '/api/setup') {
      if (Object.keys(this.users).length) this.fail(409, 'Der Server ist schon eingerichtet.');
      this.newUser(b, 'admin');
      return { ok: true };
    }
    if (method === 'POST' && path === '/api/prelogin') {
      const u = this.users[(b.username || '').toLowerCase()];
      return { salt: u ? u.salt : b64e(randomBytes(16)), iterations: u ? u.iterations : 600000 };
    }
    if (method === 'POST' && path === '/api/login') {
      const u = this.users[(b.username || '').toLowerCase()];
      if (!u || u.authHash !== b.authHash) this.fail(401, 'Benutzername oder Master-Passwort falsch.');
      if (u.totp) {
        if (!b.totp) this.fail(401, 'Bitte den 2FA-Code eingeben.', { twoFactorRequired: true });
        if (!await this.checkTotp(u.totp, b.totp)) this.fail(401, '2FA-Code falsch.', { twoFactorRequired: true });
      }
      const t = b64e(randomBytes(24));
      this.sessions[t] = u.username;
      u.lastLogin = new Date().toISOString();
      return { token: t, user: { username: u.username, role: u.role, twoFactor: !!u.totp }, protectedKey: u.protectedKey };
    }
    if (method === 'POST' && path === '/api/logout') { delete this.sessions[token]; return { ok: true }; }
    if (method === 'POST' && path === '/api/register') {
      const norm = c => String(c || '').toUpperCase().replace(/[^A-Z2-7]/g, '');
      const inv = Object.values(this.invites).find(i => norm(i.code) === norm(b.inviteCode) && i.username === b.username);
      if (!inv) this.fail(403, 'Einladungscode ungültig oder abgelaufen.');
      this.newUser(b, inv.role);
      delete this.invites[inv.id];
      return { ok: true };
    }
    if (method === 'GET' && path === '/api/me') {
      const u = this.user(token);
      return { username: u.username, role: u.role, twoFactor: !!u.totp };
    }

    if (method === 'GET' && path === '/api/items') {
      const u = this.user(token);
      return { items: Object.entries(u.items).map(([id, v]) => ({ id, ...v })) };
    }
    if (key === 'PUT /api/items/:id') {
      const u = this.user(token);
      u.items[id] = { data: b.data, updatedAt: new Date().toISOString() };
      return { id, updatedAt: u.items[id].updatedAt };
    }
    if (method === 'POST' && path === '/api/items/batch') {
      const u = this.user(token);
      const put = Array.isArray(b && b.put) ? b.put : [], del = Array.isArray(b && b.delete) ? b.delete : [];
      if (put.length + del.length > 1000) this.fail(413, 'Zu viele Einträge auf einmal.');
      for (const p of put) if (!p || typeof p.id !== 'string' || !p.id || p.data == null) this.fail(400, 'Ungültiger Eintrag.');
      const updatedAt = new Date().toISOString(), out = {};
      for (const p of put) { u.items[p.id] = { data: p.data, updatedAt }; out[p.id] = updatedAt; }
      for (const id of del) delete u.items[String(id)];
      noteDeleted(u, del);
      return { updatedAt: out };
    }
    if (key === 'DELETE /api/items/:id') {
      const u = this.user(token);
      delete u.items[id];
      noteDeleted(u, [id]);
      return { ok: true };
    }

    if (method === 'POST' && path === '/api/account/username-available') {
      this.user(token);
      const name = String(b.username || '').toLowerCase().trim();
      if (!USERNAME_RE.test(name)) return { available: false, reason: 'invalid' };
      const taken = !!this.users[name] || Object.values(this.invites).some(i => i.username === name);
      return { available: !taken };
    }
    if (method === 'POST' && path === '/api/account/rename') {
      const u = this.user(token);
      const name = String(b.username || '').toLowerCase().trim();
      if (!USERNAME_RE.test(name)) this.fail(400, 'Benutzername: 3–32 Zeichen, nur a–z, 0–9, Punkt, Minus, Unterstrich.');
      if (name === u.username) return { username: name };
      if (this.users[name] || Object.values(this.invites).some(i => i.username === name)) this.fail(409, 'Dieser Benutzername ist schon vergeben.');
      const old = u.username;
      delete this.users[old];
      u.username = name;
      this.users[name] = u;
      for (const [t, n] of Object.entries(this.sessions)) if (n === old) this.sessions[t] = name;
      return { username: name };
    }
    if (method === 'POST' && path === '/api/account/password') {
      const u = this.user(token);
      if (u.authHash !== b.authHash) this.fail(403, 'Aktuelles Master-Passwort falsch.');
      Object.assign(u, { authHash: b.newAuthHash, salt: b.newSalt, iterations: b.newIterations, protectedKey: b.newProtectedKey, keyAt: new Date().toISOString() });
      return { ok: true };
    }
    if (method === 'POST' && path === '/api/account/2fa/setup') {
      const u = this.user(token);
      u.totpPending = b32(randomBytes(20));
      return { secret: u.totpPending, uri: `otpauth://totp/Lunera%20Vault:${u.username}?secret=${u.totpPending}&issuer=Lunera%20Vault` };
    }
    if (method === 'POST' && path === '/api/account/2fa/enable') {
      const u = this.user(token);
      if (!u.totpPending || !await this.checkTotp(u.totpPending, b.code)) this.fail(400, 'Code stimmt nicht. Uhrzeit am Handy prüfen und neuen Code eingeben.');
      u.totp = u.totpPending;
      u.totpPending = null;
      return { ok: true };
    }
    if (method === 'POST' && path === '/api/account/2fa/disable') {
      const u = this.user(token);
      if (u.authHash !== b.authHash) this.fail(403, 'Master-Passwort falsch.');
      if (!u.totp || !await this.checkTotp(u.totp, b.code)) this.fail(400, '2FA-Code falsch.');
      u.totp = null;
      return { ok: true };
    }

    if (method === 'GET' && path === '/api/admin/users') {
      this.admin(token);
      return {
        users: Object.values(this.users).map(u => ({
          username: u.username, role: u.role, twoFactor: !!u.totp, itemCount: Object.keys(u.items).length,
          createdAt: u.createdAt, lastLogin: u.lastLogin
        }))
      };
    }
    if (method === 'GET' && path === '/api/admin/invites') {
      this.admin(token);
      return { invites: Object.values(this.invites).map(({ code, ...rest }) => rest) };
    }
    if (method === 'POST' && path === '/api/admin/invites') {
      const a = this.admin(token);
      const username = String(b.username || '').toLowerCase().trim();
      if (!USERNAME_RE.test(username)) this.fail(400, 'Benutzername: 3–32 Zeichen, nur a–z, 0–9, Punkt, Minus, Unterstrich.');
      if (this.users[username]) this.fail(409, 'Diesen Benutzer gibt es schon.');
      const inv = {
        id: b64e(randomBytes(9)).replace(/[+/=]/g, 'x'), username, role: b.role === 'admin' ? 'admin' : 'user',
        code: inviteCode(), createdBy: a.username, expiresAt: new Date(Date.now() + 7 * 864e5).toISOString()
      };
      this.invites[inv.id] = inv;
      return { id: inv.id, username, code: inv.code, expiresAt: inv.expiresAt };
    }
    if (key === 'DELETE /api/admin/invites/:id') {
      this.admin(token);
      delete this.invites[id];
      return { ok: true };
    }
    if (key === 'DELETE /api/admin/users/:id') {
      const a = this.admin(token);
      if (id === a.username) this.fail(400, 'Du kannst dich nicht selbst löschen.');
      delete this.users[id];
      for (const [t, n] of Object.entries(this.sessions)) if (n === id) delete this.sessions[t];
      return { ok: true };
    }
    if (method === 'POST' && /^\/api\/admin\/users\/[^/]+\/reset-2fa$/.test(path)) {
      this.admin(token);
      const u = this.users[decodeURIComponent(path.split('/')[4])];
      if (!u) this.fail(404, 'Benutzer nicht gefunden.');
      u.totp = null;
      return { ok: true };
    }
    this.fail(404, 'Nicht gefunden');
  }
}

// Alle Änderungen am lokalen Tresor nacheinander: gleichzeitige Anfragen (z. B. Import über die Brücke) würden sich sonst
// beim Speichern gegenseitig überschreiben oder beim Zurückrollen eines Fehlers fremde Änderungen mitverwerfen.
let vaultChain = Promise.resolve();
export function vaultQueue(fn) {
  const run = vaultChain.then(fn, fn);
  vaultChain = run.catch(() => {});
  return run;
}

// Dauerhaft gespeicherte Variante: nach jeder Änderung wird der Zustand gesichert.
// Gelöschte (und beim Umbenennen alte) Kontonamen werden in deletedUsers mitgeschickt, damit das Programmfenster
// beim Zusammenführen mit der Datei weiß, dass sie bewusst entfernt wurden (sonst blieben sie erhalten).
// Klappt das Speichern nicht, wird der letzte gespeicherte Stand wiederhergestellt und ein Fehler gemeldet –
// nie „gespeichert“ anzeigen, was nicht auf der Festplatte steht.
const clone = v => JSON.parse(JSON.stringify(v === undefined ? null : v));

export class LocalBackend extends MemoryBackend {
  constructor(saved, persist) {
    super();
    this.deletedUsers = [];
    this.deletedAt = {};
    if (saved) this.adopt(saved);
    this.good = this.snapshot();
    this.persist = persist;
  }

  // Stand aus der Datei übernehmen (Sitzungen bleiben)
  adopt(saved) {
    this.users = dict(saved.users);
    this.invites = saved.invites || {};
    // Ein Name, den es (wieder) gibt, ist nicht mehr gelöscht
    this.deletedUsers = (Array.isArray(saved.deletedUsers) ? saved.deletedUsers : []).filter(n => !this.users[n]);
    this.deletedAt = {};
    for (const n of this.deletedUsers) if (saved.deletedAt && saved.deletedAt[n]) this.deletedAt[n] = saved.deletedAt[n];
  }

  snapshot() {
    return clone({ users: this.users, invites: this.invites, deletedUsers: this.deletedUsers, deletedAt: this.deletedAt });
  }

  markDeleted(name) {
    if (!name) return;
    if (!this.deletedUsers.includes(name)) this.deletedUsers.push(name);
    this.deletedAt[name] = Date.now();
  }

  newUser(b, role) {
    super.newUser(b, role);
    this.deletedUsers = this.deletedUsers.filter(n => n !== b.username);
    delete this.deletedAt[b.username];
  }

  async save(sessionsBefore) {
    const data = { users: this.users, invites: this.invites, deletedUsers: this.deletedUsers, deletedAt: this.deletedAt };
    let merged;
    try {
      merged = await this.persist(data);
    } catch (e) {
      // Letzten gespeicherten Stand wiederherstellen – die fehlgeschlagene Änderung darf nicht später „mitgespeichert“ werden
      const g = clone(this.good);
      this.users = dict(g.users);
      this.invites = g.invites || {};
      this.deletedUsers = g.deletedUsers || [];
      this.deletedAt = g.deletedAt || {};
      if (sessionsBefore) this.sessions = sessionsBefore;
      const msg = 'Nicht gespeichert – bitte erneut versuchen.';
      throw new ApiError(msg, (e && e.status) || 500, { error: (e && e.dataUnavailable) ? 'Lunera-Daten konnten nicht gelesen werden – nicht gespeichert.' : msg });
    }
    // Zusammengeführter Stand der Datei (enthält z. B. Konten, die gerade im Lunera-Browser angelegt wurden)
    if (merged && typeof merged === 'object' && merged.users) this.adopt(merged);
    this.good = this.snapshot();
  }

  // Nicht über handle(): die Schnittstelle für andere Programme darf hier nie heran
  setRecovery(name, authHash, recovery) {
    return vaultQueue(async () => {
      const u = this.users[name];
      if (!u || u.authHash !== authHash) this.fail(403, 'Master-Passwort falsch.');
      const had = !!u.recovery;
      delete u.recovery;
      if (recovery) u.recovery = recovery;
      u.recoveryAt = new Date().toISOString();
      await this.save();
      if (had) await this.save();   // damit auch die .bak den alten Schlüssel nicht mehr kennt
    });
  }

  recover(name, before, keys) {
    return vaultQueue(async () => {
      const u = this.users[name];
      if (!u || !u.recovery || u.recovery.protectedKey !== before) this.fail(403, 'Der Wiederherstellungsschlüssel ist falsch.');
      Object.assign(u, keys, { keyAt: new Date().toISOString() });
      await this.save();
    });
  }

  handle(method, path, body, token) {
    return vaultQueue(() => this.handleNow(method, path, body, token));
  }

  async handleNow(method, path, body, token) {
    const sessionsBefore = { ...this.sessions };
    // Lokal darf man jederzeit weitere eigene Konten anlegen (ohne Einladung)
    if (method === 'POST' && path === '/api/setup' && Object.keys(this.users).length) {
      this.newUser(JSON.parse(JSON.stringify(body)), 'admin');
      await this.save(sessionsBefore);
      return { ok: true };
    }
    // Vorher merken, was gelöscht bzw. umbenannt wird
    let gone = null;
    if (method === 'DELETE' && /^\/api\/admin\/users\/[^/]+$/.test(path)) gone = decodeURIComponent(path.split('/').pop());
    let renamedFrom = null;
    if (method === 'POST' && path === '/api/account/rename') { const n = this.sessions[token]; renamedFrom = n || null; }
    const result = await super.handle(method, path, body, token);
    if (gone && !this.users[gone]) this.markDeleted(gone);
    if (renamedFrom && result && result.username && result.username !== renamedFrom && !this.users[renamedFrom]) {
      this.markDeleted(renamedFrom);
      this.deletedUsers = this.deletedUsers.filter(n => n !== result.username);
      delete this.deletedAt[result.username];
    }
    if (method === 'POST' && path === '/api/login') {
      // Nur „zuletzt angemeldet“ hat sich geändert – ein Speicherfehler darf die Anmeldung nicht verhindern
      try { await this.save(null); } catch { /* egal */ }
      return result;
    }
    if (method !== 'GET' && !/\/api\/(prelogin|logout)$/.test(path)) {
      await this.save(sessionsBefore);
    }
    return result;
  }

  // Sitzung nach dem Wiedereröffnen der Browser-Erweiterung fortsetzen
  resume(token, username) {
    if (this.users[username]) this.sessions[token] = username;
  }
}