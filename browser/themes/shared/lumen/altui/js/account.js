// Lunera (Android) – Anmeldung mit dem Lunera-Konto auf dem Homeserver.
// Gleiche Verschlüsselung wie am PC und in Lunera Vault: das Passwort verlässt das Gerät nie, der Server sieht nur
// den Anmelde-Hash. Nach der Anmeldung werden die Einträge hier entschlüsselt und nur an die App übergeben
// (zum Ausfüllen), gespeichert wird nichts im Klartext.
import * as C from '../shared/crypto.js';
import { Api, ApiError, normalizeServerUrl } from '../shared/api.js';

const host = window.chrome && window.chrome.webview;
const post = m => host && host.postMessage(m);
const $app = document.getElementById('app');

function h(tag, attrs, ...kids) {
  const el = document.createElement(tag);
  for (const [k, v] of Object.entries(attrs || {})) {
    if (v == null || v === false) continue;
    if (k.startsWith('on')) el.addEventListener(k.slice(2), v);
    else if (k === 'class') el.className = v;
    else if (k === 'value') el.value = v;
    else if (k === 'checked') el.checked = !!v;
    else el.setAttribute(k, v === true ? '' : v);
  }
  for (const c of kids.flat()) if (c != null && c !== false) el.append(c.nodeType ? c : document.createTextNode(String(c)));
  return el;
}

let state = { server: '', username: '' };
let pending2fa = null;

async function decryptItems(api, vaultKey) {
  const { items } = await api.items();
  const out = [];
  for (const it of items) {
    try {
      const d = await C.decryptJson(vaultKey, it.data);
      if (d.kind === 'groups') continue;
      if (d.password || d.username) out.push({ name: d.name || '', username: d.username || '', password: d.password || '', url: d.url || '' });
    } catch { /* nicht lesbar */ }
  }
  return out;
}

async function finish(api, sess, vaultKey, remember) {
  const items = await decryptItems(api, vaultKey);
  cur = { api, vaultKey, sess };
  post({ type: 'account', remember, session: sess, items });
}

// ====================================================================== Abgleich mit dem Homeserver (wie am PC)
// Favoriten, Startseiten-Verknüpfungen, Verlauf und Suchen liegen verschlüsselt auf dem Homeserver (/api/sync/<bereich>).
// Gleiches Format und gleiche dreiseitige Zusammenführung wie im Lunera Browser für Windows (browser.js, syncMerge).
// Die App schickt ihren Stand ({type:'sync', data}), hier wird abgeglichen, das Ergebnis geht als 'sync-apply' zurück.
let cur = null;
let syncing = false, syncAgain = null;
const same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const clone = v => JSON.parse(JSON.stringify(v));
const syncKey = (name, e) => name === 'history' ? e.url + '|' + e.t : name === 'searches' ? String(e).toLowerCase() : e.url;
const normHistory = v => (Array.isArray(v) ? v.filter(e => e && typeof e.url === 'string') : []).sort((a, b) => (a.t || 0) - (b.t || 0));
const stKey = () => 'lumen.sync.' + cur.sess.server + '|' + cur.sess.username;
function loadSt() { try { return JSON.parse(localStorage.getItem(stKey())) || {}; } catch { return {}; } }
function saveSt(st) { try { localStorage.setItem(stKey(), JSON.stringify(st)); } catch { /* Speicher voll: nächstes Mal komplett */ } }

function syncMerge(name, base, local, remote) {
  base = base || [];
  if (same(remote, base)) return local;
  if (same(local, base)) return remote;
  const K = e => syncKey(name, e);
  const B = new Map(base.map(e => [K(e), e])), L = new Map(local.map(e => [K(e), e])), R = new Map(remote.map(e => [K(e), e]));
  const out = [], seen = new Set();
  for (const r of remote) {
    const k = K(r);
    if (seen.has(k) || (!L.has(k) && B.has(k))) continue;
    const l = L.get(k), b = B.get(k);
    out.push(l && (!b || !same(l, b)) ? l : r); seen.add(k);
  }
  const added = [];
  for (const l of local) { const k = K(l); if (seen.has(k) || (B.has(k) && !R.has(k))) continue; added.push(l); seen.add(k); }
  let res = name === 'searches' ? [...added, ...out] : [...out, ...added];
  if (name === 'history') { res = normHistory(res); if (res.length > 4000) res = res.slice(res.length - 4000); }
  if (name === 'searches') res = res.slice(0, 60);
  return res;
}

// Android-Verlauf (eine Zeile je Adresse, neueste zuerst, {u,t,ts,q}) ↔ Verlauf am PC (jeder Besuch, älteste zuerst, {url,title,t}).
// Dass Android ältere Besuche derselben Adresse zusammenfasst, zählt nicht als Löschen – nur ausdrücklich Gelöschtes (deleted).
function localHistory(android, deleted, base) {
  const del = new Set(deleted || []), B = base || [], bk = new Set(B.map(e => e.url + '|' + e.t));
  const out = B.filter(e => !del.has(e.url + '|' + e.t));
  for (const e of android || []) {
    const d = { url: e.u, title: e.t || '', t: e.ts };
    const k = d.url + '|' + d.t;
    if (d.url && d.t && !bk.has(k) && !del.has(k)) out.push(d);
  }
  const r = normHistory(out);
  return r.length > 4000 ? r.slice(r.length - 4000) : r;
}
function toAndroidHistory(merged, android) {
  const q = new Map((android || []).filter(e => e.q).map(e => [e.u, e.q])), seen = new Set(), out = [];
  for (const e of merged.slice().sort((a, b) => (b.t || 0) - (a.t || 0))) {
    if (seen.has(e.url)) continue;
    seen.add(e.url);
    const o = { u: e.url, t: e.title || '', ts: e.t };
    if (q.has(e.url)) o.q = q.get(e.url);
    out.push(o);
    if (out.length >= 500) break;
  }
  return out;
}

async function syncReq(method, path, body) {
  const api = cur.api;
  api.token = cur.sess.token;
  try { return await api.req(method, path, body); }
  catch (e) {
    if (e.status !== 401) throw e;
    const r = await api.login({ username: cur.sess.username, authHash: cur.sess.authHash });   // Sitzung abgelaufen
    cur.sess.token = api.token = r.token;
    post({ type: 'session', session: cur.sess });
    return api.req(method, path, body);
  }
}

// einen Bereich abgleichen: local = Stand des Geräts (PC-Format), toApp = Umwandlung fürs Gerät
async function syncOne(st, name, localOf, toApp) {
  const me = st[name] || { rev: -1, base: null };
  let remote = await syncReq('GET', '/api/sync/' + name);
  for (let round = 0; round < 3; round++) {
    const rv = remote.data ? await C.decryptJson(cur.vaultKey, remote.data) : null;
    const local = localOf(me.base);
    const merged = rv == null ? local : (me.rev === remote.rev ? local : syncMerge(name, me.base, local, rv));
    if (!same(merged, local) || name === 'history') post({ type: 'sync-apply', name, value: toApp(merged) });
    if (rv != null && same(merged, rv)) { st[name] = { rev: remote.rev, base: clone(merged) }; return; }
    try {
      const r = await syncReq('PUT', '/api/sync/' + name, { data: await C.encryptJson(cur.vaultKey, merged), baseRev: remote.rev || 0 });
      st[name] = { rev: r.rev, base: clone(merged) };
      return;
    } catch (e) {
      if (e.status !== 409 || !e.data) throw e;
      me.base = rv; me.rev = remote.rev;
      remote = { rev: e.data.rev, data: e.data.data };
    }
  }
}

// Offene Tabs der Geräte (Bereich „opentabs“, gleiches Format wie am PC): eigenen Eintrag schreiben, die anderen ans Handy geben
async function syncOpenTabs(d) {
  let id = null;
  try { id = localStorage.getItem('lumen.deviceId'); } catch { /* egal */ }
  if (!id) { id = (crypto.randomUUID ? crypto.randomUUID() : String(Math.random()).slice(2)).replace(/-/g, '').slice(0, 16); try { localStorage.setItem('lumen.deviceId', id); } catch { /* egal */ } }
  const mine = { name: d.device || 'Handy', at: Date.now(), tabs: (d.tabs || []).filter(t => t && /^https?:/.test(t.url)).slice(0, 60).map(t => ({ url: t.url, title: t.title || '' })) };
  let remote = await syncReq('GET', '/api/sync/opentabs');
  for (let round = 0; round < 3; round++) {
    const map = (remote.data ? await C.decryptJson(cur.vaultKey, remote.data) : null) || {};
    for (const [k, v] of Object.entries(map)) if (!v || Date.now() - (v.at || 0) > 14 * 864e5) delete map[k];
    const changed = !same((map[id] || {}).tabs, mine.tabs);
    map[id] = changed ? mine : map[id];
    const others = Object.entries(map).filter(([k]) => k !== id).map(([, v]) => v).filter(v => v && Array.isArray(v.tabs) && v.tabs.length).sort((a, b) => (b.at || 0) - (a.at || 0));
    post({ type: 'remote-tabs', devices: others });
    if (!changed) return;
    try { await syncReq('PUT', '/api/sync/opentabs', { data: await C.encryptJson(cur.vaultKey, map), baseRev: remote.rev || 0 }); return; }
    catch (e) { if (e.status !== 409 || !e.data) throw e; remote = { rev: e.data.rev, data: e.data.data }; }
  }
}

async function syncAll(d) {
  if (!cur || !d) return;
  if (syncing) { syncAgain = d; return; }
  syncing = true;
  try {
    const st = loadSt();
    const meta = (await syncReq('GET', '/api/sync')).collections || {};
    const androidQ = [];
    for (const e of d.history || []) if (e.q && !androidQ.some(x => x.toLowerCase() === e.q.toLowerCase())) androidQ.push(e.q);
    const jobs = [
      ['bookmarks', () => (d.bookmarks || []).filter(b => b && b.url), v => v],
      ['shortcuts', () => (d.shortcuts || []).filter(b => b && b.url).map(b => ({ title: b.title || '', url: b.url })), v => v],
      ['history', base => localHistory(d.history, d.histDeleted, base), v => toAndroidHistory(v, d.history)],
      ['searches', base => { const seen = new Set(), out = []; for (const s of [...androidQ, ...(base || [])]) { const k = String(s).toLowerCase(); if (!seen.has(k)) { seen.add(k); out.push(s); } } return out.slice(0, 60); }, v => v]
    ];
    for (const [name, localOf, toApp] of jobs) {
      const m = meta[name], mine = st[name];
      const changed = !m || !mine || m.rev !== mine.rev || !same(localOf(mine.base), mine.base);
      if (!changed) continue;
      try { await syncOne(st, name, localOf, toApp); saveSt(st); }
      catch (e) { post({ type: 'sync-error', name, error: (e && e.message) || '' }); }
    }
    try { await syncOpenTabs(d); } catch (e) { post({ type: 'sync-error', name: 'opentabs', error: (e && e.message) || '' }); }
    post({ type: 'sync-done', histDeleted: d.histDeleted || [] });
  } catch (e) { post({ type: 'sync-error', error: (e && e.message) || '' }); }
  finally {
    syncing = false;
    if (syncAgain) { const n = syncAgain; syncAgain = null; syncAll(n); }
  }
}

function busy(text) {
  $app.replaceChildren(h('div', { class: 'busy' }, h('div', { class: 'spinner' }), text));
}

function renderLogin(msg) {
  const server = h('input', { class: 'input', placeholder: 'Server-Adresse eingeben', value: state.server || '', autocapitalize: 'off', spellcheck: 'false' });
  const user = h('input', { class: 'input', placeholder: 'Benutzername', value: state.username || '', autocapitalize: 'off', autocomplete: 'username', spellcheck: 'false' });
  const pw = h('input', { class: 'input', type: 'password', placeholder: 'Passwort', autocomplete: 'current-password' });
  const code = h('input', { class: 'input mono', placeholder: '6-stelliger Code', inputmode: 'numeric', maxlength: '6' });
  const remember = h('input', { type: 'checkbox', checked: true });
  const err = h('div', { class: 'error' }, msg || '');
  const btn = h('button', { class: 'btn btn-primary btn-block', type: 'submit' }, 'Anmelden');
  const need2fa = !!pending2fa;
  const form = h('form', { class: 'stack' },
    need2fa ? h('div', { class: 'field' }, h('label', null, 'Zwei-Faktor-Code'), code) : [
      h('div', { class: 'field' }, h('label', null, 'Homeserver'), server),
      h('div', { class: 'field' }, h('label', null, 'Benutzername'), user),
      h('div', { class: 'field' }, h('label', null, 'Passwort'), pw)],
    h('label', { class: 'check' }, remember, h('span', { class: 'small' }, 'Angemeldet bleiben (verschlüsselt auf diesem Gerät)')),
    err, btn);
  form.onsubmit = async e => {
    e.preventDefault();
    err.textContent = '';
    btn.disabled = true;
    btn.textContent = need2fa ? 'Prüfe Code …' : 'Schlüssel wird berechnet …';
    try {
      let api, keys, pre, username;
      if (need2fa) ({ api, keys, pre, username } = pending2fa);
      else {
        api = new Api();
        api.base = normalizeServerUrl(server.value);
        username = user.value.toLowerCase().trim();
        if (!username) throw new Error('Bitte den Benutzernamen eingeben.');
        state = { server: api.base, username };
        const st = await api.status();
        if (st.app !== 'nachttresor') throw new ApiError('Unter dieser Adresse läuft kein Lunera-Server.');
        pre = await api.prelogin(username);
        keys = await C.deriveKeys(pw.value, pre.salt, pre.iterations);
      }
      let res;
      try { res = await api.login({ username, authHash: keys.authHash, totp: need2fa ? code.value.trim() : undefined }); }
      catch (ex) {
        if (ex.data && ex.data.twoFactorRequired && !need2fa) { pending2fa = { api, keys, pre, username }; renderLogin(); return; }
        throw ex;
      }
      pending2fa = null;
      api.token = res.token;
      const vaultKey = await C.unwrapVaultKey(res.protectedKey, keys.encKey);
      const sess = { server: api.base, username, authHash: keys.authHash, token: res.token, vk: await C.exportKey(vaultKey),
        salt: pre.salt, iterations: pre.iterations, protectedKey: res.protectedKey, role: res.user && res.user.role };
      busy('Tresor wird geladen …');
      await finish(api, sess, vaultKey, remember.checked);
    } catch (ex) {
      btn.disabled = false;
      btn.textContent = 'Anmelden';
      err.textContent = ex.message || 'Anmeldung fehlgeschlagen';
    }
  };
  $app.replaceChildren(
    h('button', { class: 'close', type: 'button', onclick: () => post({ type: 'close' }) }, '✕'),
    h('div', { class: 'card glass' },
      h('div', { class: 'brand' }, h('img', { src: 'img/icon.svg', alt: '' }), h('div', null, h('div', { class: 'brand-name' }, 'lunera'), h('div', { class: 'brand-sub' }, 'Lunera-Konto'))),
      h('h1', null, need2fa ? 'Bestätigen' : 'Anmelden'),
      h('p', { class: 'lead' }, need2fa ? 'Gib den Code aus deiner Authenticator-App ein.' : 'Melde dich bei deinem Lunera-Konto an – dann füllst du Logins aus deinem Passwort-Tresor direkt im Browser aus.'),
      need2fa ? null : h('div', { class: 'note' }, 'Auf dem Handy brauchst du ein Konto auf deinem Homeserver. Konten, die nur auf deinem PC liegen, gibt es hier nicht.'),
      form,
      need2fa ? h('div', { class: 'links' }, h('button', { class: 'link', type: 'button', onclick: () => { pending2fa = null; renderLogin(); } }, 'Zurück')) : null));
  setTimeout(() => (need2fa ? code : state.username ? pw : server).focus(), 60);
}

// Angemeldet geblieben: zuerst mit der gespeicherten Sitzung weiter (bleibt am Server 30 Tage gültig – so muss man bei
// eingeschalteter 2FA nicht bei jedem Start einen Code eingeben), sonst mit dem gespeicherten Anmelde-Hash neu anmelden
async function resume(sess) {
  busy('Verbinde mit deinem Lunera-Konto …');
  try {
    const api = new Api();
    api.base = sess.server;
    let ok = false;
    if (sess.token) { api.token = sess.token; try { await api.me(); ok = true; } catch (e) { if (e.status !== 401) throw e; } }
    if (!ok) {
      const res = await api.login({ username: sess.username, authHash: sess.authHash });
      api.token = res.token;
      sess.token = res.token;
    }
    const vaultKey = await C.importVaultKey(sess.vk);
    await finish(api, sess, vaultKey, true);
  } catch (ex) {
    // Server gerade nicht erreichbar ≠ Anmeldung ungültig: nur bei echter Ablehnung abmelden
    post({ type: ex && (ex.status === 401 || ex.status === 403) ? 'resume-failed' : 'resume-offline', error: ex.message || '' });
  }
}

if (host) host.addEventListener('message', e => {
  const m = e.data || {};
  if (m.type === 'init') { state = { server: m.server || '', username: m.username || '' }; pending2fa = null; renderLogin(); }
  else if (m.type === 'resume' && m.session) resume(m.session);
  else if (m.type === 'sync' && m.data) syncAll(m.data);
});
post({ type: 'ready' });
if (!host) renderLogin();
