// Lunera Vault: TOTP (RFC 6238) für 2FA-Codes in Einträgen.

const B32 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';

export function base32Decode(input) {
  const s = String(input).toUpperCase().replace(/[\s=-]/g, '');
  if (!s) throw new Error('Leerer 2FA-Schlüssel');
  let bits = 0, val = 0;
  const out = [];
  for (const c of s) {
    const i = B32.indexOf(c);
    if (i < 0) throw new Error('Ungültiger 2FA-Schlüssel');
    val = ((val << 5) | i) & 0xfff;
    bits += 5;
    if (bits >= 8) {
      out.push((val >>> (bits - 8)) & 0xff);
      bits -= 8;
    }
  }
  if (!out.length) throw new Error('Ungültiger 2FA-Schlüssel');
  return new Uint8Array(out);
}

// Akzeptiert einen reinen Schlüssel ("JBSW Y3DP …") oder eine otpauth://-Adresse.
export function parseTotp(input) {
  const raw = String(input || '').trim();
  if (!raw) return null;
  let cfg = { secret: raw, digits: 6, period: 30, algorithm: 'SHA-1' };
  if (/^otpauth:\/\//i.test(raw)) {
    const url = new URL(raw);
    const p = url.searchParams;
    cfg.secret = p.get('secret') || '';
    if (p.get('digits')) cfg.digits = Math.min(10, Math.max(6, parseInt(p.get('digits'), 10) || 6));
    if (p.get('period')) cfg.period = Math.max(10, parseInt(p.get('period'), 10) || 30);
    const alg = (p.get('algorithm') || 'SHA1').toUpperCase().replace('-', '');
    cfg.algorithm = { SHA1: 'SHA-1', SHA256: 'SHA-256', SHA512: 'SHA-512' }[alg] || 'SHA-1';
  }
  cfg.key = base32Decode(cfg.secret);
  return cfg;
}

export async function totpCode(cfg, now = Date.now()) {
  const counter = Math.floor(now / 1000 / cfg.period);
  const msg = new Uint8Array(8);
  let c = counter;
  for (let i = 7; i >= 0; i--) { msg[i] = c & 0xff; c = Math.floor(c / 256); }
  const key = await crypto.subtle.importKey('raw', cfg.key, { name: 'HMAC', hash: cfg.algorithm }, false, ['sign']);
  const h = new Uint8Array(await crypto.subtle.sign('HMAC', key, msg));
  const o = h[h.length - 1] & 0x0f;
  const bin = ((h[o] & 0x7f) << 24) | (h[o + 1] << 16) | (h[o + 2] << 8) | h[o + 3];
  return String(bin % 10 ** cfg.digits).padStart(cfg.digits, '0');
}

export function totpRemaining(cfg, now = Date.now()) {
  const p = cfg.period * 1000;
  return (p - (now % p)) / 1000;
}
