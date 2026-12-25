/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/**
 * Lunera Konto: gemeinsame Anmeldung von Browser, Lunera Vault und Lunera Vault Add-in.
 * Daten und Dateiformate bleiben wie in Lunera fuer Windows (%LOCALAPPDATA%\Lumen):
 *   lumen-data.json     Konten, lokaler Tresor, Anzeigenamen, Profilbilder (hier nur Profilfelder geschrieben)
 *   active-session.dat  gemeinsame Anmeldung, DPAPI mit Entropie "Lumen-Handoff-v1"
 * Der Tresorschluessel steht nicht in active-session.dat (Format v2), sondern im Speicher und, solange keine
 * eigene Sperrzeit gewaehlt ist, geschuetzt in key-store.dat. Ohne ihn gilt das Konto als gesperrt.
 */

const { setInterval, clearInterval, setTimeout } = ChromeUtils.importESModule(
  "resource://gre/modules/Timer.sys.mjs"
);

const { AppConstants } = ChromeUtils.importESModule(
  "resource://gre/modules/AppConstants.sys.mjs"
);

// macOS und Linux: kein Lunera Vault als Programm. Der Browser schreibt den lokalen Tresor selbst. Tresorschluessel und
// Anmeldung an einem Server stehen nur mit dem Schutz des Betriebssystems auf der Platte (siehe key-store.dat).
const { PrivateBrowsingUtils } = ChromeUtils.importESModule(
  "resource://gre/modules/PrivateBrowsingUtils.sys.mjs"
);

const WIN = AppConstants.platform == "win";
let memKey = null;
let memSession = null;
const locks = new Map();

const TOPIC = "lumen-account-changed";
const HANDOFF_ENTROPY = "Lumen-Handoff-v1";
const MUTEX_NAME = "Local\\Lumen-Handoff";
// Schreibsperre fuer lumen-data.json, dieselbe wie in Lunera Vault (EnterData)
const DATA_MUTEX_NAME = "Local\\Lumen-Data-Write";
const PROFILE_FIELDS = new Set(["displayNames", "avatars", "avatarColors"]);
const DATA_FILE = "lumen-data.json";
const SESSION_FILE = "active-session.dat";
const KEY_FILE = "key-store.dat";
const POLL_MS = 3000;
const POLL_IDLE_MS = 15000;

const te = new TextEncoder();
const td = new TextDecoder();

function b64e(bytes) {
  let s = "";
  const a = new Uint8Array(bytes);
  for (let i = 0; i < a.length; i += 0x8000) {
    s += String.fromCharCode.apply(null, a.subarray(i, i + 0x8000));
  }
  return btoa(s);
}

function b64d(str) {
  const s = atob(str);
  const out = new Uint8Array(s.length);
  for (let i = 0; i < s.length; i++) {
    out[i] = s.charCodeAt(i);
  }
  return out;
}

// Laesst sich kein Datenordner bestimmen, gibt es kein Lunera Konto: dann nicht alle paar Sekunden einen Fehler melden.
let dataDirOk = null;
function hasDataDir() {
  if (dataDirOk === null) {
    try {
      dataDir();
      dataDirOk = true;
    } catch (e) {
      dataDirOk = false;
    }
  }
  return dataDirOk;
}

function dataDir() {
  // LUMEN_DATA_ROOT ersetzt wie in Lunera Vault nur %LOCALAPPDATA%, der Ordner "Lunera" kommt dazu
  const root = Services.env.get("LUMEN_DATA_ROOT");
  if (root) {
    return PathUtils.join(root, "Lumen");
  }
  if (!WIN) {
    const home = Services.dirsvc.get("Home", Ci.nsIFile).path;
    if (AppConstants.platform == "macosx") {
      return PathUtils.join(home, "Library", "Application Support", "Lunera", "Lock");
    }
    const xdg = Services.env.get("XDG_DATA_HOME");
    return PathUtils.join(xdg.startsWith("/") ? xdg : PathUtils.join(home, ".local", "share"), "Lunera", "Lock");
  }
  const dir = Services.dirsvc.get("LocalAppData", Ci.nsIFile);
  dir.append("Lumen");
  return dir.path;
}

const dataPath = name => PathUtils.join(dataDir(), name);

async function makeDataDir() {
  await IOUtils.makeDirectory(dataDir(), { ignoreExisting: true, permissions: 0o700 });
  if (!WIN) {
    await IOUtils.setPermissions(dataDir(), 0o700, false);
  }
}

// Datei ueber eine Zwischendatei ersetzen: bricht das Schreiben ab, bleibt die alte Datei ganz.
// backup: den bisherigen Stand als .bak behalten.
async function replaceFile(file, bytes, backup = false) {
  const tmp = file + "." + Math.random().toString(36).slice(2) + ".tmp";
  try {
    await IOUtils.write(tmp, bytes, { flush: !WIN });
    if (!WIN) {
      await IOUtils.setPermissions(tmp, 0o600, false);
    }
    if (backup && (await IOUtils.exists(file))) {
      if (WIN) {
        await IOUtils.copy(file, file + ".bak");
      } else {
        await IOUtils.copy(file, tmp + "2");
        await IOUtils.setPermissions(tmp + "2", 0o600, false);
        await IOUtils.move(tmp + "2", file + ".bak");
      }
    }
    await IOUtils.move(tmp, file);
  } catch (e) {
    await IOUtils.remove(tmp, { ignoreAbsent: true }).catch(() => {});
    throw e;
  }
}

let dpapi = null;
function loadDpapi() {
  if (dpapi) {
    return dpapi;
  }
  const { ctypes } = ChromeUtils.importESModule(
    "resource://gre/modules/ctypes.sys.mjs"
  );
  const crypt32 = ctypes.open("Crypt32.dll");
  const kernel32 = ctypes.open("Kernel32.dll");
  const BLOB = new ctypes.StructType("DATA_BLOB", [
    { cbData: ctypes.uint32_t },
    { pbData: ctypes.uint8_t.ptr },
  ]);
  const abi = ctypes.winapi_abi;
  const protect = crypt32.declare(
    "CryptProtectData", abi, ctypes.int32_t,
    BLOB.ptr, ctypes.char16_t.ptr, BLOB.ptr, ctypes.voidptr_t, ctypes.voidptr_t,
    ctypes.uint32_t, BLOB.ptr
  );
  const unprotect = crypt32.declare(
    "CryptUnprotectData", abi, ctypes.int32_t,
    BLOB.ptr, ctypes.char16_t.ptr, BLOB.ptr, ctypes.voidptr_t, ctypes.voidptr_t,
    ctypes.uint32_t, BLOB.ptr
  );
  const localFree = kernel32.declare(
    "LocalFree", abi, ctypes.voidptr_t, ctypes.voidptr_t
  );
  const createMutex = kernel32.declare(
    "CreateMutexW", abi, ctypes.voidptr_t,
    ctypes.voidptr_t, ctypes.int32_t, ctypes.char16_t.ptr
  );
  const waitFor = kernel32.declare(
    "WaitForSingleObject", abi, ctypes.uint32_t, ctypes.voidptr_t, ctypes.uint32_t
  );
  const release = kernel32.declare(
    "ReleaseMutex", abi, ctypes.int32_t, ctypes.voidptr_t
  );
  const closeHandle = kernel32.declare(
    "CloseHandle", abi, ctypes.int32_t, ctypes.voidptr_t
  );
  const createMapping = kernel32.declare(
    "CreateFileMappingW", abi, ctypes.voidptr_t,
    ctypes.intptr_t, ctypes.voidptr_t, ctypes.uint32_t, ctypes.uint32_t, ctypes.uint32_t, ctypes.char16_t.ptr
  );
  const openMapping = kernel32.declare(
    "OpenFileMappingW", abi, ctypes.voidptr_t, ctypes.uint32_t, ctypes.int32_t, ctypes.char16_t.ptr
  );
  const mapView = kernel32.declare(
    "MapViewOfFile", abi, ctypes.voidptr_t,
    ctypes.voidptr_t, ctypes.uint32_t, ctypes.uint32_t, ctypes.uint32_t, ctypes.uintptr_t
  );
  const unmapView = kernel32.declare(
    "UnmapViewOfFile", abi, ctypes.int32_t, ctypes.voidptr_t
  );
  dpapi = {
    ctypes, BLOB, protect, unprotect, localFree, createMutex, waitFor, release, closeHandle,
    createMapping, openMapping, mapView, unmapView,
  };
  return dpapi;
}

function blobFrom(d, bytes) {
  const buf = d.ctypes.uint8_t.array(Math.max(bytes.length, 1))();
  for (let i = 0; i < bytes.length; i++) {
    buf[i] = bytes[i];
  }
  const blob = new d.BLOB();
  blob.cbData = bytes.length;
  blob.pbData = buf.addressOfElement(0);
  return { blob, buf };
}

function blobBytes(d, blob) {
  const n = Number(blob.cbData);
  const arr = d.ctypes.cast(blob.pbData, d.ctypes.uint8_t.array(n).ptr).contents;
  const out = new Uint8Array(n);
  for (let i = 0; i < n; i++) {
    out[i] = arr[i];
  }
  d.localFree(blob.pbData);
  return out;
}

function dpapiProtect(bytes) {
  if (!WIN) {
    return bytes;
  }
  const d = loadDpapi();
  const input = blobFrom(d, bytes);
  const entropy = blobFrom(d, te.encode(HANDOFF_ENTROPY));
  const out = new d.BLOB();
  const ok = d.protect(input.blob.address(), null, entropy.blob.address(), null, null, 0, out.address());
  if (!ok) {
    throw new Error("DPAPI protect failed");
  }
  return blobBytes(d, out);
}

function dpapiUnprotect(bytes) {
  if (!WIN) {
    return bytes;
  }
  const d = loadDpapi();
  const input = blobFrom(d, bytes);
  const entropy = blobFrom(d, te.encode(HANDOFF_ENTROPY));
  const out = new d.BLOB();
  const ok = d.unprotect(input.blob.address(), null, entropy.blob.address(), null, null, 0, out.address());
  if (!ok) {
    throw new Error("DPAPI unprotect failed");
  }
  return blobBytes(d, out);
}

function withHandoffMutex(fn) {
  return withMutex(MUTEX_NAME, 3000, fn);
}

// Zwischendateien, die nach einem Absturz beim Schreiben liegen blieben
async function removeLeftovers(name) {
  for (const path of await IOUtils.getChildren(dataDir()).catch(() => [])) {
    const f = PathUtils.filename(path);
    if (f.startsWith(name + ".") && /\.tmp2?$/.test(f)) {
      await IOUtils.remove(path, { ignoreAbsent: true }).catch(() => {});
    }
  }
}

// Reihenfolge im selben Browser ueber eine Kette, zwischen zwei Browsern ueber eine Sperrdatei.
// Eine Sperrdatei, die nach einem Absturz liegen blieb, gilt nach 10 Sekunden nicht mehr.
async function withFileLock(name, ms, fn) {
  const before = locks.get(name) || Promise.resolve();
  const run = before.then(async () => {
    const file = dataPath("." + name.replace(/^.*\\/, "") + ".lock");
    const end = Date.now() + ms + 10000;
    let own = false;
    let crashed = false;
    while (!own) {
      try {
        await IOUtils.writeUTF8(file, "", { mode: "create" });
        own = true;
      } catch (e) {
        const info = await IOUtils.stat(file).catch(() => null);
        if (info && Math.abs(Date.now() - info.lastModified) > 10000) {
          crashed = true;
          await IOUtils.remove(file, { ignoreAbsent: true });
        } else if (Date.now() > end) {
          throw new Error("Lunera data is busy. Please try again.");
        } else {
          await new Promise(r => setTimeout(r, 50));
        }
      }
    }
    try {
      if (crashed) {
        await removeLeftovers(name == DATA_MUTEX_NAME ? DATA_FILE : SESSION_FILE);
      }
      return await fn();
    } finally {
      await IOUtils.remove(file, { ignoreAbsent: true });
    }
  });
  locks.set(name, run.catch(() => {}));
  return run;
}

async function withMutex(name, ms, fn) {
  if (!WIN) {
    await makeDataDir();
    return withFileLock(name, ms, fn);
  }
  const d = loadDpapi();
  const h = d.createMutex(null, 0, name);
  let own = false;
  try {
    if (h && !h.isNull()) {
      const r = d.waitFor(h, ms);
      own = r === 0 || r === 0x80;
    }
    return await fn();
  } finally {
    if (h && !h.isNull()) {
      if (own) {
        d.release(h);
      }
      d.closeHandle(h);
    }
  }
}

// Tresorschluessel der gemeinsamen Anmeldung: nur im Arbeitsspeicher (benannter Speicherbereich, Gegenstueck in
// LuneraVault.cs KeyShare). Er besteht nur, solange ein angemeldetes Lunera-Programm ihn offen haelt.
const KEY_SIZE = 8192;
let keyHandle = null;

async function keyShareName() {
  const dir = dataDir().replace(/\//g, "\\").replace(/\\+$/, "").toLowerCase();
  const h = new Uint8Array(await crypto.subtle.digest("SHA-256", te.encode(dir)));
  return "Local\\Lumen-Key-" + [...h.slice(0, 8)].map(b => b.toString(16).padStart(2, "0")).join("");
}

function keyView(d, h, access) {
  const v = d.mapView(h, access, 0, 0, KEY_SIZE);
  if (!v || v.isNull()) {
    return null;
  }
  return { v, bytes: d.ctypes.cast(v, d.ctypes.uint8_t.array(KEY_SIZE).ptr).contents };
}

async function keyShareWrite(entry) {
  if (!WIN) {
    memKey = entry;
    return true;
  }
  const d = loadDpapi();
  const name = await keyShareName();
  const blob = entry ? dpapiProtect(te.encode(JSON.stringify(entry))) : new Uint8Array(0);
  if (blob.length > KEY_SIZE - 4) {
    return false;
  }
  let h = keyHandle;
  if (!h) {
    h = entry ? d.createMapping(-1, null, 0x04, 0, KEY_SIZE, name) : d.openMapping(0x06, 0, name);
    if (!h || h.isNull()) {
      return false;
    }
  }
  const view = keyView(d, h, 0x02);
  if (view) {
    const n = blob.length;
    view.bytes[0] = n & 0xff;
    view.bytes[1] = (n >>> 8) & 0xff;
    view.bytes[2] = 0;
    view.bytes[3] = 0;
    for (let i = 0; i < KEY_SIZE - 4; i++) {
      view.bytes[4 + i] = i < n ? blob[i] : 0;
    }
    d.unmapView(view.v);
  }
  if (entry) {
    keyHandle = h;
  } else {
    d.closeHandle(h);
    keyHandle = null;
  }
  return !!view;
}

async function keyShareRead() {
  if (!WIN) {
    return memKey;
  }
  const d = loadDpapi();
  const h = keyHandle || d.openMapping(0x04, 0, await keyShareName());
  if (!h || h.isNull()) {
    return null;
  }
  let raw = null;
  const view = keyView(d, h, 0x04);
  if (view) {
    const n = view.bytes[0] | (view.bytes[1] << 8);
    if (n > 0 && n <= KEY_SIZE - 4) {
      raw = new Uint8Array(n);
      for (let i = 0; i < n; i++) {
        raw[i] = view.bytes[4 + i];
      }
    }
    d.unmapView(view.v);
  }
  if (!raw) {
    if (h !== keyHandle) {
      d.closeHandle(h);
    }
    return null;
  }
  try {
    const entry = JSON.parse(td.decode(dpapiUnprotect(raw)));
    if (h !== keyHandle) {
      if (keyHandle) {
        d.closeHandle(keyHandle);
      }
      keyHandle = h;
    }
    return entry;
  } catch (e) {
    if (h !== keyHandle) {
      d.closeHandle(h);
    }
    return null;
  }
}

function keyShareRelease() {
  memKey = null;
  if (keyHandle) {
    loadDpapi().closeHandle(keyHandle);
    keyHandle = null;
  }
}

// Derselbe Eintrag auf der Platte, damit der Tresor nach einem Neustart offen bleibt. Geschuetzt vom Betriebssystem:
// Windows DPAPI, macOS Schluesselbund, Linux Secret Service. Ohne diesen Schutz wird nichts gespeichert.
// Sperren, Abmelden, eine eigene Sperrzeit und ein neues Master-Passwort entfernen ihn.
// macOS und Linux: Die Anmeldung an einem Server steht mit im Eintrag (dort gibt es dafuer keine eigene Datei).
const KEYSTORE_LABEL = "Lunera Vault";
const AUTOLOCK_PREF = "lumen.vault.autoLockMinutes";
const NO_STORE_FILE = "key-store.off";
let storeAllowed = true;

function osKeyStore() {
  if (AppConstants.platform == "linux") {
    // Ohne libsecret nimmt die Engine einen eigenen Speicher ohne Schutz des Betriebssystems
    try {
      const { ctypes } = ChromeUtils.importESModule("resource://gre/modules/ctypes.sys.mjs");
      ctypes.open("libsecret-1.so.0").close();
    } catch (e) {
      return null;
    }
  }
  return Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore);
}

async function seal(bytes) {
  if (WIN) {
    return dpapiProtect(bytes);
  }
  const ks = osKeyStore();
  if (!ks) {
    return null;
  }
  if (!(await ks.asyncSecretAvailable(KEYSTORE_LABEL))) {
    await ks.asyncGenerateSecret(KEYSTORE_LABEL);
  }
  return te.encode(await ks.asyncEncryptBytes(KEYSTORE_LABEL, Array.from(bytes)));
}

async function unseal(bytes) {
  if (WIN) {
    return dpapiUnprotect(bytes);
  }
  const ks = osKeyStore();
  if (!ks || !(await ks.asyncSecretAvailable(KEYSTORE_LABEL))) {
    return null;
  }
  return new Uint8Array(await ks.asyncDecryptBytes(KEYSTORE_LABEL, td.decode(bytes)));
}

// 15 Minuten ohne autoLockSet ist der fruehere Standard, keine eigene Wahl
function ownLockMinutes(prefs) {
  const m = Number(prefs?.autoLock) || 0;
  return m === 15 && !prefs.autoLockSet ? 0 : m;
}

async function mayStoreKey() {
  if (!storeAllowed || PrivateBrowsingUtils.permanentPrivateBrowsing ||
      Services.prefs.getIntPref(AUTOLOCK_PREF, 0) > 0) {
    return false;
  }
  return !ownLockMinutes((await LumenAccounts.readShared()).prefs);
}

async function keyStoreWrite(entry, session) {
  const keep = await mayStoreKey();
  if (!keep && (WIN || !session || session.local)) {
    await keyStoreClear();
    return;
  }
  const out = { ...entry };
  if (!keep) {
    delete out.key;
  }
  if (!WIN && session && !session.local) {
    const { key, ...rest } = session;
    out.session = rest;
  }
  const sealed = await seal(te.encode(JSON.stringify(out))).catch(() => null);
  if (!sealed) {
    await keyStoreClear();
    return;
  }
  await makeDataDir();
  await replaceFile(dataPath(KEY_FILE), sealed);
}

async function keyStoreRead() {
  const file = dataPath(KEY_FILE);
  if (!(await IOUtils.exists(file))) {
    return null;
  }
  try {
    const plain = await unseal(await IOUtils.read(file));
    const entry = plain && JSON.parse(td.decode(plain));
    if (entry && !(await mayStoreKey())) {
      delete entry.key;
    }
    return entry;
  } catch (e) {
    return null;
  }
}

// Erst ueberschreiben, dann loeschen. Ohne den Schluessel im Schluesselbund sind auch alte Kopien wertlos.
async function keyStoreClear() {
  try {
    if (hasDataDir()) {
      for (const path of await IOUtils.getChildren(dataDir(), { ignoreAbsent: true })) {
        const name = PathUtils.filename(path);
        if (name !== KEY_FILE && !(name.startsWith(KEY_FILE + ".") && name.endsWith(".tmp"))) {
          continue;
        }
        const { size } = await IOUtils.stat(path);
        await IOUtils.write(path, new Uint8Array(size), { mode: "overwrite", flush: true }).catch(() => {});
        await IOUtils.remove(path, { ignoreAbsent: true });
      }
    }
  } catch (e) {
    console.error("Lunera Konto: gespeicherten Schluessel entfernen", e);
  }
  if (!WIN) {
    try {
      const ks = osKeyStore();
      if (ks && (await ks.asyncSecretAvailable(KEYSTORE_LABEL))) {
        await ks.asyncDeleteSecret(KEYSTORE_LABEL);
      }
    } catch (e) {
      console.error("Lunera Konto: Eintrag im Schluesselbund entfernen", e);
    }
  }
}

function keyEntryFor(session) {
  const u = session.user;
  return {
    v: 1,
    local: !!session.local,
    server: session.local ? null : session.server || null,
    username: typeof u === "string" ? u : u && u.username,
    protectedKey: (session.meta && session.meta.protectedKey) || "",
    key: session.key,
  };
}

const sameServer = (a, b) =>
  String(a || "").replace(/\/+$/, "").toLowerCase() === String(b || "").replace(/\/+$/, "").toLowerCase();

function keyEntryMatches(entry, session) {
  if (!entry || !entry.key || !session) {
    return false;
  }
  const want = keyEntryFor({ ...session, key: "" });
  return !!entry.local === want.local &&
    (want.local || sameServer(entry.server, want.server)) &&
    entry.username === want.username && !!want.protectedKey && entry.protectedKey === want.protectedKey;
}

function identity(json) {
  try {
    const p = typeof json === "string" ? JSON.parse(json) : json;
    const u = p.user;
    const meta = p.meta || {};
    return [
      !!p.local, p.server || "", typeof u === "string" ? u : u && u.username,
      meta.salt || "", meta.protectedKey || "",
    ].join("|");
  } catch (e) {
    return null;
  }
}

async function deriveKeys(password, saltB64, iterations) {
  const base = await crypto.subtle.importKey(
    "raw", te.encode(password.normalize("NFKC")), "PBKDF2", false, ["deriveBits"]
  );
  const master = await crypto.subtle.deriveBits(
    { name: "PBKDF2", hash: "SHA-256", salt: b64d(saltB64), iterations }, base, 256
  );
  const hk = await crypto.subtle.importKey("raw", master, "HKDF", false, ["deriveBits", "deriveKey"]);
  const zero = new Uint8Array(32);
  const encKey = await crypto.subtle.deriveKey(
    { name: "HKDF", hash: "SHA-256", salt: zero, info: te.encode("nachttresor/enc") },
    hk, { name: "AES-GCM", length: 256 }, false, ["encrypt", "decrypt"]
  );
  const authBits = await crypto.subtle.deriveBits(
    { name: "HKDF", hash: "SHA-256", salt: zero, info: te.encode("nachttresor/auth") }, hk, 256
  );
  return { encKey, authHash: b64e(authBits) };
}

async function unwrapVaultKey(protectedKey, encKey) {
  const parts = String(protectedKey).split(".");
  if (parts.length !== 3 || parts[0] !== "v1") {
    throw new Error("Unknown data format");
  }
  try {
    const raw = await crypto.subtle.decrypt(
      { name: "AES-GCM", iv: b64d(parts[1]) }, encKey, b64d(parts[2])
    );
    return b64e(new Uint8Array(raw));
  } catch (e) {
    throw new Error("The vault key could not be decrypted.");
  }
}

const B32 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
function base32Decode(input) {
  const s = String(input).toUpperCase().replace(/[\s=-]/g, "");
  let bits = 0;
  let val = 0;
  const out = [];
  for (const c of s) {
    const i = B32.indexOf(c);
    if (i < 0) {
      throw new Error("Invalid 2FA key");
    }
    val = ((val << 5) | i) & 0xfff;
    bits += 5;
    if (bits >= 8) {
      out.push((val >>> (bits - 8)) & 0xff);
      bits -= 8;
    }
  }
  return new Uint8Array(out);
}

async function totpMatches(secret, code, now = Date.now()) {
  code = String(code || "").replace(/\s/g, "");
  if (!/^\d{6}$/.test(code)) {
    return false;
  }
  const key = await crypto.subtle.importKey(
    "raw", base32Decode(secret), { name: "HMAC", hash: "SHA-1" }, false, ["sign"]
  );
  for (const d of [0, -1, 1]) {
    const counter = Math.floor(now / 30000) + d;
    const msg = new Uint8Array(8);
    new DataView(msg.buffer).setUint32(4, counter >>> 0);
    new DataView(msg.buffer).setUint32(0, Math.floor(counter / 4294967296));
    const h = new Uint8Array(await crypto.subtle.sign("HMAC", key, msg));
    const o = h[19] & 15;
    const n = ((h[o] & 127) << 24) | (h[o + 1] << 16) | (h[o + 2] << 8) | h[o + 3];
    if (String(n % 1000000).padStart(6, "0") === code) {
      return true;
    }
  }
  return false;
}

function timingSafeEqual(a, b) {
  a = String(a);
  b = String(b);
  let diff = a.length ^ b.length;
  for (let i = 0; i < Math.max(a.length, b.length); i++) {
    diff |= (a.charCodeAt(i) || 0) ^ (b.charCodeAt(i) || 0);
  }
  return diff === 0;
}

// Homeserver im eigenen Netz (Loopback, private Adressen, .local/.lan/.home.arpa, Name ohne Punkt)
// duerfen http nutzen. Alles andere nur ueber https, sonst gingen Anmeldewert und Token im Klartext durchs Netz.
function isPrivateHost(host) {
  const h = String(host || "").toLowerCase().replace(/^\[|\]$/g, "");
  if (!h.includes(".") && !h.includes(":")) {
    return true;
  }
  if (h === "localhost" || /\.(local|lan|home\.arpa|internal|localhost)$/.test(h)) {
    return true;
  }
  const m = /^(\d+)\.(\d+)\.(\d+)\.(\d+)$/.exec(h);
  if (m) {
    const [a, b] = [Number(m[1]), Number(m[2])];
    return a === 10 || a === 127 || (a === 172 && b >= 16 && b <= 31) || (a === 192 && b === 168) || (a === 169 && b === 254) || (a === 100 && b >= 64 && b <= 127);
  }
  return h === "::1" || /^f[cd][0-9a-f]{2}:/.test(h) || /^fe[89ab][0-9a-f]:/.test(h);
}

function normalizeServer(input) {
  let s = String(input || "").trim();
  if (!/^https?:\/\//i.test(s)) {
    const host = new URL("http://" + s).hostname;
    s = (isPrivateHost(host) ? "http://" : "https://") + s;
  }
  const u = new URL(s);
  if (u.protocol === "http:" && !isPrivateHost(u.hostname)) {
    throw new Error("Servers on the internet need https. Enter the address with https://.");
  }
  return u.origin;
}

// Der Server bestimmt Salz und Iterationen. Zu wenige Iterationen wuerden das Master-Passwort
// fuer Angriffe mit Woerterbuechern oeffnen, zu viele den Browser blockieren.
const MIN_ITERATIONS = 100000;
const MAX_ITERATIONS = 10000000;
function checkIterations(v) {
  const n = typeof v === "string" && /^\d+$/.test(v) ? Number(v) : v;
  if (!Number.isInteger(n) || n < MIN_ITERATIONS || n > MAX_ITERATIONS) {
    throw new Error("The server asks for insecure sign-in values. Sign-in cancelled.");
  }
}

async function serverRequest(base, method, path, body, token) {
  let res;
  try {
    res = await fetch(base + path, {
      method,
      headers: {
        "Content-Type": "application/json",
        ...(token ? { Authorization: "Bearer " + token } : {}),
      },
      body: body ? JSON.stringify(body) : undefined,
      cache: "no-store",
    });
  } catch (e) {
    throw new Error("Server not reachable. Is the home server running and is the address correct?");
  }
  let data = null;
  try {
    data = await res.json();
  } catch (e) {
    data = null;
  }
  if (!res.ok) {
    const err = new Error((data && data.error) || "Error " + res.status);
    err.status = res.status;
    err.data = data;
    throw err;
  }
  return data;
}

export const LumenAccounts = {
  TOPIC,
  _session: null,
  _identity: null,
  _timer: 0,
  _polledAt: 0,
  _inited: false,

  init() {
    if (this._inited) {
      return;
    }
    this._inited = true;
    this._allowLockLoopback();
    this._tellProgram().catch(e => console.error("Lunera Konto: Sperrzeit weitergeben", e));
    this._poll();
    this._timer = setInterval(() => this._tick(), POLL_MS);
  },

  // Das eingebaute Add-in darf Lunera Vault auf 127.0.0.1 erreichen, ohne dass
  // die Abfrage zum lokalen Netzwerk erscheint. Gilt nur fuer dieses Add-in.
  _allowLockLoopback() {
    if (this._lnaDone) {
      return;
    }
    try {
      const policy = WebExtensionPolicy.getByID("lock@lumen.browser");
      if (!policy) {
        return;
      }
      const principal = Services.scriptSecurityManager.createContentPrincipal(
        Services.io.newURI(policy.getURL("/")),
        {}
      );
      Services.perms.addFromPrincipal(
        principal,
        "loopback-network",
        Services.perms.ALLOW_ACTION
      );
      this._lnaDone = true;
    } catch (e) {
      console.error("Lunera Vault: Freigabe fuer 127.0.0.1 fehlgeschlagen", e);
    }
  },

  // Kein Lunera-Fenster vorn: seltener nachsehen. Beim Zurueckkehren fragt lumen-account-ui.js sofort nach.
  _tick() {
    if (!Services.focus.activeWindow && Date.now() - this._polledAt < POLL_IDLE_MS) {
      return;
    }
    this._poll();
  },

  uninit() {
    clearInterval(this._timer);
    this._inited = false;
  },

  async readShared() {
    for (const name of [DATA_FILE, DATA_FILE + ".bak"]) {
      try {
        const data = JSON.parse((await IOUtils.readUTF8(dataPath(name))).replace(/^\uFEFF/, ""));
        if (data && typeof data === "object") {
          return data;
        }
      } catch (e) {
        // naechste Datei
      }
    }
    return {};
  },

  async accounts() {
    const shared = await this.readShared();
    const list = [];
    const users = (shared.localVault && shared.localVault.users) || {};
    for (const username of Object.keys(users)) {
      list.push(this._accountInfo(shared, "local", username, users[username]));
    }
    const servers = shared.accounts || {};
    for (const scope of Object.keys(servers)) {
      if (scope === "local" || !Array.isArray(servers[scope])) {
        continue;
      }
      for (const username of servers[scope]) {
        list.push(this._accountInfo(shared, scope, username, null));
      }
    }
    return list.filter(a => a.username);
  },

  _accountInfo(shared, scope, username, user) {
    const key = scope + "|" + username;
    return {
      scope,
      username,
      displayName: (shared.displayNames || {})[key] || username,
      avatar: (shared.avatars || {})[key] || null,
      color: (shared.avatarColors || {})[key] || null,
      role: (user && user.role) || null,
      twoFactor: !!(user && user.totp),
    };
  },

  async signIn({ scope, username, password, code }) {
    username = String(username || "").trim().toLowerCase();
    if (!username || !password) {
      throw new Error("Enter username and password.");
    }
    scope = scope || "local";
    if (scope === "local") {
      ({ scope, username } = await this._resolveLocal(username));
    }
    const session = scope === "local"
      ? await this._signInLocal(username, password, code)
      : await this._signInServer(scope, username, password, code);
    await this._noteWindow();
    await this._shareKey(session);
    await this._write(session);
    this._setSession(session);
    return this.state();
  },

  // Eingabe auf ein bekanntes Konto abbilden: Benutzername, sonst Anzeigename, sonst ein in Lunera Vault
  // benutztes Homeserver-Konto mit diesem Namen
  async _resolveLocal(input) {
    const shared = await this.readShared();
    const users = shared.localVault?.users || {};
    if (users[input]) {
      return { scope: "local", username: input };
    }
    const names = shared.displayNames || {};
    for (const key of Object.keys(names)) {
      const i = key.indexOf("|");
      const scope = key.slice(0, i);
      const name = key.slice(i + 1);
      if (scope === "local" && users[name] && String(names[key]).trim().toLowerCase() === input) {
        return { scope, username: name };
      }
    }
    const servers = Object.keys(shared.accounts || {}).filter(sc =>
      sc !== "local" && sc !== "deleted" && Array.isArray(shared.accounts[sc]) && shared.accounts[sc].includes(input)
    );
    if (servers.length === 1) {
      return { scope: servers[0], username: input };
    }
    return { scope: "local", username: input };
  },

  // In einem privaten Fenster angemeldet oder entsperrt: gilt nur bis zum Beenden
  async _noteWindow() {
    const win = Services.wm.getMostRecentWindow("navigator:browser");
    storeAllowed = !(win && PrivateBrowsingUtils.isWindowPrivate(win));
    await this._tellProgram();
  },

  // key-store.off sagt dem Programm unter Windows, dass auch es keinen Schluessel speichern darf
  async _tellProgram() {
    if (!WIN || !hasDataDir()) {
      return;
    }
    const file = dataPath(NO_STORE_FILE);
    if (!storeAllowed || Services.prefs.getIntPref(AUTOLOCK_PREF, 0) > 0) {
      await makeDataDir();
      await IOUtils.write(file, new Uint8Array(0));
    } else {
      await IOUtils.remove(file, { ignoreAbsent: true });
    }
  },

  // Sperrzeit aus Lunera Vault in Minuten, 0 = nie. Mit eigener Sperrzeit wird kein Schluessel gespeichert.
  async setAutoLock(minutes) {
    const m = Math.max(0, Math.round(Number(minutes) || 0));
    if (m === Services.prefs.getIntPref(AUTOLOCK_PREF, -1)) {
      return;
    }
    Services.prefs.setIntPref(AUTOLOCK_PREF, m);
    await this._tellProgram();
    const s = this._session;
    if (s?.key) {
      await keyStoreWrite(keyEntryFor(s), s);
    } else if (m) {
      await this._dropStoredKey();
    }
  },

  async _dropStoredKey() {
    await keyStoreClear();
    const s = this._session;
    if (!WIN && s && !s.local) {
      await keyStoreWrite({ ...keyEntryFor(s), key: undefined }, s);
    }
  },

  async _shareKey(session) {
    if (!session?.key) {
      return;
    }
    const entry = keyEntryFor(session);
    try {
      await keyShareWrite(entry);
    } catch (e) {
      console.error("Lunera Konto: Schluessel weitergeben", e);
    }
    try {
      await keyStoreWrite(entry, session);
    } catch (e) {
      console.error("Lunera Konto: Schluessel speichern", e);
    }
  },

  async _takeKey() {
    const s = this._session;
    if (!s || s.key) {
      return false;
    }
    let entry = null;
    try {
      entry = await keyShareRead();
    } catch (e) {
      return false;
    }
    if (this._session !== s || s.key) {
      return false;
    }
    if (!keyEntryMatches(entry, s)) {
      entry = await this._storedKey(s);
      if (!entry || this._session !== s || s.key) {
        return false;
      }
      try {
        await keyShareWrite(entry);
      } catch (e) {
        console.error("Lunera Konto: Schluessel weitergeben", e);
      }
    }
    s.key = entry.key;
    Services.obs.notifyObservers(null, TOPIC);
    return true;
  },

  // Gespeicherter Schluessel, nur wenn er zur Anmeldung und zum aktuellen Master-Passwort passt
  async _storedKey(s) {
    const entry = await keyStoreRead();
    if (!entry?.key) {
      if (WIN && entry) {
        await keyStoreClear();
      }
      return null;
    }
    let ok = keyEntryMatches(entry, s);
    if (ok && s.local) {
      const shared = await this.readShared();
      const user = shared.localVault?.users?.[entry.username];
      ok = !!user && user.protectedKey === entry.protectedKey;
    }
    if (!ok) {
      await keyStoreClear();
      return null;
    }
    return entry;
  },

  // Ausdruecklich sperren: Schluessel aus dem Speicher und von der Platte entfernen, Anmeldung bleibt
  async lock() {
    const s = this._session;
    if (!s) {
      return;
    }
    try {
      await keyShareWrite(null);
    } catch (e) {
      keyShareRelease();
    }
    await this._dropStoredKey();
    if (s.key) {
      delete s.key;
      Services.obs.notifyObservers(null, TOPIC);
    }
  },

  // Neues Konto auf diesem Geraet, im selben Format wie Lunera Vault (lumen-data.json -> localVault.users)
  async createLocalAccount({ username, password }) {
    username = String(username || "").trim().toLowerCase();
    if (!/^[a-z0-9._-]{3,32}$/.test(username)) {
      throw new Error("Username: 3 to 32 characters, only a to z, 0 to 9, dot, minus, underscore.");
    }
    const salt = b64e(crypto.getRandomValues(new Uint8Array(16)));
    const iterations = 600000;
    const keys = await deriveKeys(password, salt, iterations);
    const rawKey = crypto.getRandomValues(new Uint8Array(32));
    const iv = crypto.getRandomValues(new Uint8Array(12));
    const sealed = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, keys.encKey, rawKey);
    const protectedKey = "v1." + b64e(iv) + "." + b64e(new Uint8Array(sealed));
    const file = dataPath(DATA_FILE);
    await makeDataDir();
    const result = await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      let data = {};
      if (await IOUtils.exists(file)) {
        try {
          data = JSON.parse((await IOUtils.readUTF8(file)).replace(/^\uFEFF/, ""));
        } catch (e) {
          return "unreadable";
        }
        if (!data || typeof data !== "object" || Array.isArray(data)) {
          return "unreadable";
        }
      }
      const lv = data.localVault && typeof data.localVault === "object" ? data.localVault : {};
      const users = lv.users && typeof lv.users === "object" ? lv.users : {};
      if (users[username]) {
        return "exists";
      }
      users[username] = {
        username, role: "admin", salt, iterations, authHash: keys.authHash,
        protectedKey, totp: null, totpPending: null, items: {},
        createdAt: new Date().toISOString(), lastLogin: null,
      };
      lv.users = users;
      if (Array.isArray(lv.deletedUsers)) {
        lv.deletedUsers = lv.deletedUsers.filter(n => n !== username);
      }
      if (lv.deletedAt && typeof lv.deletedAt === "object") {
        delete lv.deletedAt[username];
      }
      data.localVault = lv;
      const acc = data.accounts && typeof data.accounts === "object" ? data.accounts : {};
      acc.local = [username, ...(Array.isArray(acc.local) ? acc.local : []).filter(n => n !== username)].slice(0, 8);
      data.accounts = acc;
      await replaceFile(file, te.encode(JSON.stringify(data)), true);
      return "ok";
    });
    if (result === "exists") {
      throw new Error("This user already exists.");
    }
    if (result !== "ok") {
      throw new Error("Lunera data could not be read. Nothing was saved.");
    }
    return this.signIn({ scope: "local", username, password });
  },

  async _signInLocal(username, password, code) {
    const shared = await this.readShared();
    const user = shared.localVault && shared.localVault.users && shared.localVault.users[username];
    const wrong = new Error("Wrong master password.");
    if (!user) {
      throw new Error("There is no account “" + username + "” on this device.");
    }
    const keys = await deriveKeys(password, user.salt, user.iterations);
    if (!timingSafeEqual(keys.authHash, user.authHash)) {
      throw wrong;
    }
    if (user.totp) {
      if (!code) {
        const err = new Error("Enter the 2FA code.");
        err.twoFactorRequired = true;
        throw err;
      }
      if (!(await totpMatches(user.totp, code))) {
        const err = new Error("Wrong 2FA code.");
        err.twoFactorRequired = true;
        throw err;
      }
    }
    const key = await unwrapVaultKey(user.protectedKey, keys.encKey);
    const token = b64e(crypto.getRandomValues(new Uint8Array(24)));
    return {
      local: true,
      server: null,
      token,
      user: { username, role: user.role || "admin", twoFactor: !!user.totp },
      key,
      meta: { salt: user.salt, iterations: user.iterations, protectedKey: user.protectedKey },
      lastActive: Date.now(),
    };
  },

  async _signInServer(scope, username, password, code) {
    const base = normalizeServer(scope);
    const pre = await serverRequest(base, "POST", "/api/prelogin", { username });
    checkIterations(pre && pre.iterations);
    const keys = await deriveKeys(password, pre.salt, pre.iterations);
    let res;
    try {
      res = await serverRequest(base, "POST", "/api/login", {
        username, authHash: keys.authHash, totp: code || undefined,
      });
    } catch (e) {
      if (e.data && e.data.twoFactorRequired) {
        e.twoFactorRequired = true;
      }
      throw e;
    }
    const key = await unwrapVaultKey(res.protectedKey, keys.encKey);
    return {
      local: false,
      server: base,
      token: res.token,
      user: {
        username: (res.user && res.user.username) || username,
        role: res.user && res.user.role,
        twoFactor: !!(res.user && res.user.twoFactor),
      },
      key,
      meta: { salt: pre.salt, iterations: pre.iterations, protectedKey: res.protectedKey },
      lastActive: Date.now(),
    };
  },

  async signOut() {
    const old = this._session;
    this._restored = Promise.resolve();
    try {
      await keyShareWrite(null);
    } catch (e) {
      keyShareRelease();
    }
    await this._clearFile();
    await keyStoreClear();
    this._setSession(null);
    if (old && !old.local && old.server && old.token) {
      serverRequest(old.server, "POST", "/api/logout", null, old.token).catch(() => {});
    }
  },

  state() {
    const s = this._session;
    if (!s) {
      return { signedIn: false };
    }
    const scope = s.local ? "local" : s.server;
    return {
      signedIn: true,
      scope,
      username: s.user.username,
      role: s.user.role || null,
      twoFactor: !!s.user.twoFactor,
      locked: !s.key,
    };
  },

  // Gesperrtes Konto mit dem Master-Passwort entsperren: Schluessel aus meta.protectedKey auswickeln
  async unlock(password) {
    const s = this._session;
    if (!s) {
      throw new Error("Nobody is signed in.");
    }
    if (s.key) {
      return this.state();
    }
    if (!password) {
      throw new Error("Enter the master password.");
    }
    const wrong = new Error("Wrong master password.");
    let meta = s.meta || {};
    if (s.local) {
      const shared = await this.readShared();
      const user = shared.localVault?.users?.[s.user.username];
      if (!user) {
        throw new Error("Local account not found.");
      }
      meta = { salt: user.salt, iterations: user.iterations, protectedKey: user.protectedKey };
      const keys = await deriveKeys(password, meta.salt, meta.iterations);
      if (!timingSafeEqual(keys.authHash, user.authHash)) {
        throw wrong;
      }
      s.key = await unwrapVaultKey(meta.protectedKey, keys.encKey);
    } else {
      if (!meta.salt || !meta.protectedKey) {
        throw new Error("Sign in again.");
      }
      checkIterations(meta.iterations);
      const keys = await deriveKeys(password, meta.salt, meta.iterations);
      try {
        s.key = await unwrapVaultKey(meta.protectedKey, keys.encKey);
      } catch (e) {
        throw wrong;
      }
    }
    await this._noteWindow();
    await this._shareKey(s);
    Services.obs.notifyObservers(null, TOPIC);
    return this.state();
  },

  handoff() {
    return this._session ? JSON.parse(JSON.stringify(this._session)) : null;
  },

  async profile() {
    const st = this.state();
    if (!st.signedIn) {
      return null;
    }
    let sig = "";
    try {
      const info = await IOUtils.stat(dataPath(DATA_FILE));
      sig = `${info.lastModified}:${info.size}:${st.scope}:${st.username}`;
    } catch (e) {
      sig = "";
    }
    if (sig && sig === this._profileSig) {
      return this._profileCache;
    }
    const shared = await this.readShared();
    const user = shared.localVault && shared.localVault.users && shared.localVault.users[st.username];
    const out = this._accountInfo(shared, st.scope, st.username, st.scope === "local" ? user : null);
    this._profileSig = sig;
    this._profileCache = out;
    return out;
  },

  // Eintraege des angemeldeten lokalen Kontos speichern (nur ohne Lunera Vault als Programm, unter Windows schreibt dieses).
  // put: [{ id, data }] mit bereits verschluesselten Daten, del: [id]. Ergebnis: { id: Zeitpunkt } oder null.
  async saveLocalItems(put, del) {
    const s = this._session;
    if (WIN) {
      return null;
    }
    if (!s?.local || !s.key) {
      throw new Error("The vault is locked.");
    }
    if (put.length + del.length > 1000 ||
        put.some(p => !p?.id || typeof p.id !== "string" || typeof p.data !== "string" || !p.data.startsWith("v1."))) {
      throw new Error("Invalid entry.");
    }
    const file = dataPath(DATA_FILE);
    const out = {};
    await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      const data = JSON.parse(await IOUtils.readUTF8(file));
      const user = data?.localVault?.users?.[s.user.username];
      if (!user || user.protectedKey !== s.meta?.protectedKey) {
        throw new Error("Local account not found.");
      }
      const items = user.items && typeof user.items === "object" ? user.items : {};
      const now = new Date().toISOString();
      for (const p of put) {
        items[p.id] = { data: p.data, updatedAt: now };
        out[p.id] = now;
      }
      for (const id of del) {
        delete items[String(id)];
      }
      user.items = items;
      await replaceFile(file, te.encode(JSON.stringify(data)), true);
    });
    Services.obs.notifyObservers(null, TOPIC);
    return out;
  },

  // Profilbild, Farbe oder Anzeigename des angemeldeten Kontos in lumen-data.json setzen (value null = entfernen).
  // Lunera Vault merkt die Aenderung an der Datei und liest sie neu ein.
  async saveProfileField(field, key, value) {
    const st = this.state();
    if (!st.signedIn || !PROFILE_FIELDS.has(field) || key !== st.scope + "|" + st.username) {
      return false;
    }
    if (value != null) {
      const ok =
        field === "avatars" ? typeof value === "string" && /^data:image\/(jpeg|png|webp);base64,/.test(value) && value.length < 2e6
        : field === "avatarColors" ? /^#[0-9a-f]{6}$/i.test(value)
        : typeof value === "string" && value.trim().length > 0 && value.length <= 40;
      if (!ok) {
        return false;
      }
    }
    const file = dataPath(DATA_FILE);
    const done = await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      let data;
      try {
        data = JSON.parse(await IOUtils.readUTF8(file));
      } catch (e) {
        return false; // unlesbar: nichts ueberschreiben
      }
      if (!data || typeof data !== "object" || Array.isArray(data)) {
        return false;
      }
      const map = data[field] && typeof data[field] === "object" ? data[field] : {};
      if (value == null) {
        delete map[key];
      } else {
        map[key] = value;
      }
      data[field] = map;
      await replaceFile(file, te.encode(JSON.stringify(data)), true);
      return true;
    });
    if (done) {
      Services.obs.notifyObservers(null, TOPIC);
    }
    return done;
  },

  _setSession(session) {
    const id = session ? identity(session) : null;
    const changed = id !== this._identity;
    this._session = session;
    this._identity = id;
    if (!session) {
      keyShareRelease();
    }
    if (changed) {
      Services.obs.notifyObservers(null, TOPIC);
    }
  },

  // macOS und Linux: Anmeldung am Homeserver aus dem letzten Lauf
  async _restoreSession() {
    const saved = await keyStoreRead();
    if (saved?.session && !memSession) {
      memSession = JSON.stringify({ ...saved.session, v: 2 });
    }
  },

  async _read() {
    if (!WIN) {
      await (this._restored ??= this._restoreSession());
    }
    if (memSession) {
      return { state: "ok", json: memSession };
    }
    const file = dataPath(SESSION_FILE);
    let sig = "";
    try {
      const info = await IOUtils.stat(file);
      sig = `${info.lastModified}:${info.size}`;
    } catch (e) {
      this._readSig = "";
      return { state: "missing" };
    }
    if (sig === this._readSig && this._readOk) {
      return this._readOk;
    }
    try {
      return await withHandoffMutex(async () => {
        const enc = await IOUtils.read(file);
        const out = { state: "ok", json: td.decode(dpapiUnprotect(enc)) };
        this._readSig = sig;
        this._readOk = out;
        return out;
      });
    } catch (e) {
      if (!(await IOUtils.exists(file))) {
        return { state: "missing" };
      }
      return { state: "error", error: e };
    }
  },

  async _write(session, force = false) {
    const { key, ...rest } = session;
    const json = JSON.stringify({ ...rest, v: 2 });
    memSession = !WIN && !session.local ? json : null;
    if (memSession) {
      await IOUtils.remove(dataPath(SESSION_FILE), { ignoreAbsent: true });
      return;
    }
    await makeDataDir();
    await withHandoffMutex(async () => {
      const file = dataPath(SESSION_FILE);
      if (await IOUtils.exists(file)) {
        try {
          const cur = td.decode(dpapiUnprotect(await IOUtils.read(file)));
          if (!force && identity(cur) === identity(json)) {
            return;
          }
        } catch (e) {
          // unlesbar: wird ersetzt
        }
      }
      await replaceFile(file, dpapiProtect(te.encode(json)));
    });
  },

  async _clearFile() {
    memSession = null;
    await withHandoffMutex(async () => {
      await IOUtils.remove(dataPath(SESSION_FILE), { ignoreAbsent: true });
    });
  },

  lockExe() {
    // Nur feste Orte. Ein Pref mit freiem Pfad haette jedem, der prefs.js aendern kann, einen Programmstart erlaubt.
    const candidates = [];
    // Neuer Name zuerst, danach die frueheren, damit bestehende Installationen weiter gefunden werden
    const names = ["Lunera Vault", "Lunera Lock", "Lumen Lock"];
    try {
      const exe = Services.dirsvc.get("XREExeF", Ci.nsIFile);
      for (const name of names) {
        candidates.push(PathUtils.join(exe.parent.path, name + ".exe"));
        candidates.push(PathUtils.join(exe.parent.parent.path, name, name + ".exe"));
      }
    } catch (e) {
      // kein Programmordner
    }
    try {
      const local = Services.dirsvc.get("LocalAppData", Ci.nsIFile).path;
      for (const name of names) {
        candidates.push(PathUtils.join(local, "Programs", name, name + ".exe"));
        candidates.push(PathUtils.join(local, name, name + ".exe"));
      }
    } catch (e) {
      // kein %LOCALAPPDATA% (nicht Windows)
    }
    return candidates.filter(Boolean);
  },

  async startLock(visible = false, extra = []) {
    if (!WIN) {
      return false;
    }
    if (!visible && Date.now() - (this._lockStartedAt || 0) < 20000) {
      return true;
    }
    for (const path of this.lockExe()) {
      if (!(await IOUtils.exists(path))) {
        continue;
      }
      const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
      file.initWithPath(path);
      const proc = Cc["@mozilla.org/process/util;1"].createInstance(Ci.nsIProcess);
      proc.init(file);
      proc.run(
        false,
        visible ? extra : ["--background", "--parent=" + Services.appinfo.processID],
        visible ? extra.length : 2
      );
      this._lockStartedAt = Date.now();
      return true;
    }
    return false;
  },

  createAccount() {
    return this.startLock(true, ["--konto-erstellen"]);
  },

  // Lunera Vault als Seite des eingebauten Add-ins in einem Tab, sonst das Programm
  async openLock() {
    const policy = WebExtensionPolicy.getByID("lock@lumen.browser");
    const win = Services.wm.getMostRecentWindow("navigator:browser");
    if (!policy || !win?.gBrowser) {
      return this.startLock(true);
    }
    const base = policy.getURL("app/index.html");
    const open = win.gBrowser.tabs.find(t => t.linkedBrowser.currentURI?.spec.startsWith(base));
    if (open) {
      win.gBrowser.selectedTab = open;
    } else {
      win.gBrowser.selectedTab = win.gBrowser.addTab(base + "?mode=tab", {
        triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
      });
    }
    win.focus();
    return true;
  },

  async refresh() {
    await this._poll();
  },

  async _poll() {
    if (this._polling || !hasDataDir()) {
      return;
    }
    this._polling = true;
    this._polledAt = Date.now();
    this._allowLockLoopback();
    try {
      const r = await this._read();
      if (r.state === "missing") {
        if (this._session) {
          await keyStoreClear();
        }
        this._setSession(null);
      } else if (r.state === "ok") {
        const id = identity(r.json);
        const file = JSON.parse(r.json);
        if (id && id !== this._identity) {
          this._setSession(file);
        } else if (id) {
          this._session.token = file.token || this._session.token;
          if (!this._session.key && file.key) {
            this._session.key = file.key;
            Services.obs.notifyObservers(null, TOPIC);
          }
        }
        if (id && file.key) {
          // altes Format mit Schluessel: ohne Schluessel neu schreiben
          await this._shareKey(file);
          await this._write(file, true);
        }
        if (this._session && !this._session.key) {
          await this._takeKey();
        }
      }
    } catch (e) {
      console.error("Lunera Konto: Anmeldung lesen", e);
    } finally {
      this._polling = false;
    }
  },
};
