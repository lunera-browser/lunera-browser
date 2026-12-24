// Lunera Vault: Verbindung zum Server (oder zum Demo-Server im Arbeitsspeicher).

export class ApiError extends Error {
  constructor(message, status = 0, data = null) {
    super(message);
    this.status = status;
    this.data = data;
  }
}

export function normalizeServerUrl(input) {
  let s = String(input || '').trim();
  if (!s) throw new ApiError('Bitte eine Server-Adresse eingeben.');
  const bad = 'Server nicht erreichbar. Läuft der Homeserver und stimmt die Adresse?';
  if (/^[a-z][a-z0-9+.-]*:\/\//i.test(s) && !/^https?:\/\//i.test(s)) throw new ApiError(bad);
  if (!/^https?:\/\//i.test(s)) s = 'http://' + s;
  let u;
  try { u = new URL(s); } catch { throw new ApiError(bad); }
  return u.origin;
}

export class Api {
  constructor() {
    this.base = '';
    this.token = null;
    this.demo = null;
  }

  async req(method, path, body) {
    if (this.demo) {
      try {
        return await this.demo.handle(method, path, body ? JSON.parse(JSON.stringify(body)) : null, this.token);
      } catch (e) {
        if (e instanceof ApiError) throw e;
        throw new ApiError(e.message || 'Fehler im Demo-Server', 500);
      }
    }
    let res;
    const ctl = new AbortController();
    const timer = setTimeout(() => ctl.abort(), 30000);
    try {
      res = await fetch(this.base + path, {
        method,
        headers: {
          'Content-Type': 'application/json',
          ...(this.token ? { Authorization: 'Bearer ' + this.token } : {})
        },
        body: body ? JSON.stringify(body) : undefined,
        cache: 'no-store',
        signal: ctl.signal
      });
    } catch {
      throw new ApiError('Server nicht erreichbar. Läuft der Homeserver und stimmt die Adresse?', 0);
    } finally {
      clearTimeout(timer);
    }
    let data = null;
    try { data = await res.json(); } catch { /* leer */ }
    if (!res.ok) throw new ApiError((data && data.error) || `Fehler ${res.status}`, res.status, data);
    return data;
  }

  status() { return this.req('GET', '/api/status').then(d => d || {}); }
  setup(body) { return this.req('POST', '/api/setup', body); }
  prelogin(username) { return this.req('POST', '/api/prelogin', { username }); }
  login(body) { return this.req('POST', '/api/login', body); }
  logout() { return this.req('POST', '/api/logout').catch(() => {}); }
  register(body) { return this.req('POST', '/api/register', body); }
  me() { return this.req('GET', '/api/me'); }

  items() { return this.req('GET', '/api/items'); }
  putItem(id, data) { return this.req('PUT', '/api/items/' + encodeURIComponent(id), { data }); }
  deleteItem(id) { return this.req('DELETE', '/api/items/' + encodeURIComponent(id)); }
  putItems(put) { return this.req('POST', '/api/items/batch', { put }); }
  batch(put, del) { return this.req('POST', '/api/items/batch', { put, delete: del }); }

  usernameAvailable(username) { return this.req('POST', '/api/account/username-available', { username }); }
  renameAccount(username) { return this.req('POST', '/api/account/rename', { username }); }
  changePassword(body) { return this.req('POST', '/api/account/password', body); }
  twoFactorSetup() { return this.req('POST', '/api/account/2fa/setup'); }
  twoFactorEnable(code) { return this.req('POST', '/api/account/2fa/enable', { code }); }
  twoFactorDisable(authHash, code) { return this.req('POST', '/api/account/2fa/disable', { authHash, code }); }

  adminUsers() { return this.req('GET', '/api/admin/users'); }
  adminInvites() { return this.req('GET', '/api/admin/invites'); }
  adminInvite(username, role) { return this.req('POST', '/api/admin/invites', { username, role }); }
  adminRevokeInvite(id) { return this.req('DELETE', '/api/admin/invites/' + encodeURIComponent(id)); }
  adminDeleteUser(username) { return this.req('DELETE', '/api/admin/users/' + encodeURIComponent(username)); }
  adminReset2fa(username) { return this.req('POST', '/api/admin/users/' + encodeURIComponent(username) + '/reset-2fa'); }
}
