/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/**
 * Lunera Konto: gemeinsame Anmeldung von Browser und Lunera Vault.
 * Daten und Dateiformate bleiben wie in Lunera fuer Windows (%LOCALAPPDATA%\Lumen):
 *   lumen-data.json     Konten, lokaler Tresor, Anzeigenamen, Profilbilder (hier nur Eintraege, Master-Passwort und Profilfelder geschrieben)
 *   active-session.dat  gemeinsame Anmeldung, DPAPI mit Entropie "Lumen-Handoff-v1"
 * Der Tresorschluessel steht nicht in active-session.dat (Format v2), sondern im Speicher und, solange keine
 * eigene Sperrzeit gewaehlt ist, geschuetzt in key-store.dat. Ohne ihn gilt das Konto als gesperrt.
 */

const { setInterval, clearInterval, setTimeout, clearTimeout } = ChromeUtils.importESModule(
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

const { AsyncShutdown } = ChromeUtils.importESModule(
  "resource://gre/modules/AsyncShutdown.sys.mjs"
);
const { PlacesUtils } = ChromeUtils.importESModule(
  "resource://gre/modules/PlacesUtils.sys.mjs"
);
const WIN = AppConstants.platform == "win";
const MAC = AppConstants.platform == "macosx";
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

// Meldungen fuer die deutsche Oberflaeche, sonst Englisch
const GERMAN = {
  "Lunera data is busy. Please try again.":
    "Die Daten von Lunera sind gerade belegt. Bitte erneut versuchen.",
  "The vault key could not be decrypted.":
    "Der Tresorschlüssel konnte nicht entschlüsselt werden.",
  "Invalid 2FA key":
    "Ungültiger 2FA-Schlüssel",
  "Servers on the internet need https. Enter the address with https://.":
    "Server im Internet brauchen https. Gib die Adresse mit https:// ein.",
  "The server asks for insecure sign-in values. Sign-in cancelled.":
    "Der Server verlangt unsichere Anmeldewerte. Anmeldung abgebrochen.",
  "Server not reachable. Is the home server running and is the address correct?":
    "Server nicht erreichbar. Läuft der Homeserver und stimmt die Adresse?",
  "Enter username and password.":
    "Gib Benutzername und Passwort ein.",
  "Username: 3 to 32 characters, only a to z, 0 to 9, dot, minus, underscore.":
    "Benutzername: 3 bis 32 Zeichen, nur a bis z, 0 bis 9, Punkt, Minus, Unterstrich.",
  "This user already exists.":
    "Diesen Benutzer gibt es schon.",
  "Lunera data could not be read. Nothing was saved.":
    "Die Daten von Lunera konnten nicht gelesen werden. Es wurde nichts gespeichert.",
  "Your Lunera data could not be read.":
    "Deine Lunera-Daten konnten nicht gelesen werden.",
  "Saving failed. Is the disk full or read-only?":
    "Speichern fehlgeschlagen. Ist die Festplatte voll oder schreibgeschützt?",
  "Wrong master password.":
    "Master-Passwort falsch.",
  "Enter the 2FA code.":
    "Gib den 2FA-Code ein.",
  "Wrong 2FA code.":
    "2FA-Code falsch.",
  "Nobody is signed in.":
    "Niemand ist angemeldet.",
  "Enter the master password.":
    "Gib das Master-Passwort ein.",
  "Local account not found.":
    "Lokales Konto nicht gefunden.",
  "Sign in again.":
    "Melde dich erneut an.",
  "The vault is locked.":
    "Der Tresor ist gesperrt.",
  "The master password needs at least 10 characters.":
    "Das Master-Passwort braucht mindestens 10 Zeichen.",
  "The recovery key has 32 characters.":
    "Der Wiederherstellungsschlüssel hat 32 Zeichen.",
  "The recovery key is wrong.":
    "Der Wiederherstellungsschlüssel ist falsch.",
  "Invalid entry.":
    "Ungültiger Eintrag.",
  "There is no account “$1” on this device.":
    "Auf diesem Gerät gibt es kein Konto „$1“.",
};

function fail(text, name = "") {
  let german = false;
  try {
    german =
      ChromeUtils.importESModule(
        "chrome://browser/content/LuneraStrings.sys.mjs"
      ).LuneraStrings.language() == "de";
  } catch {}
  const e = new Error(((german && GERMAN[text]) || text).replace("$1", () => name));
  // Lunera Vault ist auf Deutsch geschrieben und uebersetzt diese Fassung selbst in die gewaehlte Sprache
  e.german = (GERMAN[text] || text).replace("$1", () => name);
  return e;
}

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
    await IOUtils.write(tmp, bytes, { flush: !WIN || backup });
    if (!WIN) {
      await IOUtils.setPermissions(tmp, 0o600, false);
    }
    if (backup && (await IOUtils.exists(file))) {
      await IOUtils.copy(file, tmp + "2");
      if (!WIN) {
        await IOUtils.setPermissions(tmp + "2", 0o600, false);
      }
      await moveOver(tmp + "2", file + ".bak");
    }
    await moveOver(tmp, file);
  } catch (e) {
    await IOUtils.remove(tmp, { ignoreAbsent: true }).catch(() => {});
    await IOUtils.remove(tmp + "2", { ignoreAbsent: true }).catch(() => {});
    console.error("Lunera Konto: schreiben", e);
    throw fail("Saving failed. Is the disk full or read-only?");
  }
}

// Unter Windows kann ein anderes Programm (Virenscanner, Lunera Vault) die Zieldatei kurz festhalten
async function moveOver(from, to) {
  for (let i = 0; ; i++) {
    try {
      await IOUtils.move(from, to);
      return;
    } catch (e) {
      if (!WIN || i == 9) {
        throw e;
      }
      await new Promise(r => setTimeout(r, 50 * (i + 1)));
    }
  }
}

async function readObject(name) {
  const data = JSON.parse((await IOUtils.readUTF8(dataPath(name))).replace(/^\uFEFF/, ""));
  if (!data || typeof data !== "object" || Array.isArray(data)) {
    throw new SyntaxError("kein Objekt");
  }
  return data;
}

// lumen-data.json fuer eine Aenderung lesen. Beschaedigt oder verschwunden (Stromausfall): wie in Lunera Vault aus der
// .bak wiederherstellen, die alte Datei wird nur umbenannt. Sonst Fehler, damit nichts ueberschrieben wird.
let tidied = false;
async function readDataForWrite() {
  const file = dataPath(DATA_FILE);
  try {
    const data = await readObject(DATA_FILE);
    if (!tidied) {
      tidied = true;
      await removeLeftovers(DATA_FILE);
    }
    return data;
  } catch (e) {
    console.error("Lunera Konto: Daten lesen", e);
    try {
      // Nur bei kaputtem Inhalt oder fehlender Datei, nicht wenn ein anderes Programm sie gerade festhaelt
      const bytes = (await IOUtils.exists(file)) ? await IOUtils.read(file) : null;
      const data = await readObject(DATA_FILE + ".bak");
      if (bytes) {
        const now = new Date();
        const time = [now.getHours(), now.getMinutes(), now.getSeconds()].map(n => String(n).padStart(2, "0")).join("");
        await moveOver(file, `${file}.corrupt-${stamp(now)}-${time}.json`);
      }
      await replaceFile(file, te.encode(JSON.stringify(data)));
      return data;
    } catch (e2) {
      console.error("Lunera Konto: aus Sicherung lesen", e2);
    }
    throw fail("Lunera data could not be read. Nothing was saved.");
  }
}

const stamp = d =>
  [d.getFullYear(), d.getMonth() + 1, d.getDate()].map(n => String(n).padStart(2, "0")).join("");

// Sicherung wie in Lunera Vault: der erste Stand jedes Tages, 30 Tage lang (backup\JJJJMMTT\lumen-data.json).
// Mit extra zusaetzlich eine Kopie vor einem groesseren Eingriff. Schlaegt nur die Tageskopie fehl, wird trotzdem gespeichert.
async function snapshotData(extra = "") {
  const file = dataPath(DATA_FILE);
  const root = dataPath("backup");
  const now = new Date();
  const copy = async (dir, name) => {
    const dst = PathUtils.join(root, dir, name);
    await IOUtils.makeDirectory(PathUtils.join(root, dir), { ignoreExisting: true, permissions: 0o700 });
    if (!(await IOUtils.exists(dst))) {
      await IOUtils.copy(file, dst);
      if (!WIN) {
        await IOUtils.setPermissions(dst, 0o600, false);
      }
    }
  };
  if (extra) {
    const time = [now.getHours(), now.getMinutes(), now.getSeconds()].map(n => String(n).padStart(2, "0")).join("");
    await copy(extra, `${stamp(now)}-${time}-${DATA_FILE}`);
  }
  // Einmal der Stand, bevor 0.9.5 zum ersten Mal schreibt
  try {
    await copy("vor-0.9.5", DATA_FILE);
  } catch (e) {
    console.error("Lunera Konto: Sicherung vor 0.9.5", e);
  }
  try {
    await copy(stamp(now), DATA_FILE);
    // Die letzten 30 Staende bleiben immer, auch wenn die Uhr des Geraets falsch geht
    const oldest = stamp(new Date(now.getTime() - 30 * 864e5));
    const days = (await IOUtils.getChildren(root)).filter(p => /^\d{8}$/.test(PathUtils.filename(p))).sort();
    for (const path of days.slice(0, -30)) {
      if (PathUtils.filename(path) < oldest) {
        await IOUtils.remove(path, { recursive: true });
      }
    }
  } catch (e) {
    console.error("Lunera Konto: Tagessicherung", e);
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
  const user32 = ctypes.open("User32.dll");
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
  const openMutex = kernel32.declare(
    "OpenMutexW", abi, ctypes.voidptr_t, ctypes.uint32_t, ctypes.int32_t, ctypes.char16_t.ptr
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
  const openInputDesktop = user32.declare(
    "OpenInputDesktop", abi, ctypes.voidptr_t, ctypes.uint32_t, ctypes.int32_t, ctypes.uint32_t
  );
  const closeDesktop = user32.declare(
    "CloseDesktop", abi, ctypes.int32_t, ctypes.voidptr_t
  );
  dpapi = {
    openInputDesktop, closeDesktop, ctypes, BLOB, protect, unprotect, localFree, openMutex, createMutex, waitFor, release, closeHandle,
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
          throw fail("Lunera data is busy. Please try again.");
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
  // Ein Windows-Mutex laesst denselben Thread mehrfach hinein: im selben Browser ordnet deshalb die Kette.
  // Gewartet wird ohne den Browser anzuhalten.
  const before = locks.get(name) || Promise.resolve();
  const run = before.then(async () => {
    const d = loadDpapi();
    const h = d.createMutex(null, 0, name);
    const valid = h && !h.isNull();
    let own = false;
    try {
      for (const end = Date.now() + ms; valid; ) {
        const r = d.waitFor(h, 0);
        own = r === 0 || r === 0x80;
        if (own || Date.now() > end) {
          break;
        }
        await new Promise(ok => setTimeout(ok, 25));
      }
      if (!own && name == DATA_MUTEX_NAME) {
        throw fail("Lunera data is busy. Please try again.");
      }
      return await fn();
    } finally {
      if (own) {
        d.release(h);
      }
      if (valid) {
        d.closeHandle(h);
      }
    }
  });
  locks.set(name, run.catch(() => {}));
  return run;
}

// Laeuft noch ein Lunera Vault als Programm (bis 0.9.4 mitgeliefert)? Eine Testkopie des Browsers spricht nie mit dem echten Programm.
function programRunning() {
  if (!WIN) {
    return false;
  }
  if (Services.env.get("LUMEN_DATA_ROOT")) {
    return !!Services.env.get("LUMEN_LOCK_PORT");
  }
  const d = loadDpapi();
  const h = d.openMutex(0x00100000, 0, "Local\\Lumen-Lock");
  if (!h || h.isNull()) {
    return false;
  }
  d.closeHandle(h);
  return true;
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
  const h = keyHandle || d.openMapping(0x06, 0, await keyShareName());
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
const LOCK_SCREEN_PREF = "lumen.vault.lockWithScreen";
const LOCK_CLOSE_PREF = "lumen.vault.lockOnClose";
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

// Jeder Zugriff auf den Eintrag einer anderen Fassung kann auf macOS ohne Ende haengen, auch die Frage, ob es ihn gibt.
// Darum benutzt jede Fassung nur einen selbst angelegten Eintrag. Die Datei merkt sich die Namen: { own: { Fassung: Eintrag } }
const KEYSTORE_NAMES = "key-store.names";
const KEYSTORE_WAIT_MS = 5000;
const KEY_FILE_INVALID_PREF = "lumen.vault.keyFileInvalid";
const buildName = () => `${Services.prefs.getStringPref("lunera.version", "")} ${Services.appinfo.appBuildID}`;
let sealing = Promise.resolve();
let keychainRest = Promise.resolve();
let unreadable = false;
let keychainStuck = false;
let keychainAsking = 0;
let setPrompts;
let storeTurn = 0;
let clearedAt = 0;
let keyFileWork = Promise.resolve();

if (MAC) {
  // Lunera endet direkt nach dem Speichern aller Daten (Stufe 3), ohne auf den Schluesselbund zu warten.
  // Gilt immer: auch die Zertifikate kommen von dort, mit und ohne Konto.
  Services.prefs.getDefaultBranch("").setIntPref("toolkit.shutdown.fastShutdownStage", 3);
}

async function keyStoreNames() {
  try {
    const { own } = JSON.parse(await IOUtils.readUTF8(dataPath(KEYSTORE_NAMES)));
    return { ...own };
  } catch (e) {
    if (!DOMException.isInstance(e) || e.name != "NotFoundError") {
      console.error("Lunera Konto: Namen im Schluesselbund lesen", e);
    }
  }
  return {};
}

// Ohne den eigenen Eintrag "", dann darf der Schluesselbund nicht gefragt werden
async function ownLabel() {
  const own = await keyStoreNames();
  const label = Object.hasOwn(own, buildName()) ? own[buildName()] : "";
  return typeof label == "string" && label.startsWith(`${KEYSTORE_LABEL} `) ? label : "";
}

// Rueckfragefenster von macOS: waehrend eines Zugriffs aus, dann lehnt macOS ab, statt auf eine Antwort zu warten
function keychainPrompts(allowed) {
  try {
    if (setPrompts === undefined) {
      setPrompts = null;
      const { ctypes } = ChromeUtils.importESModule("resource://gre/modules/ctypes.sys.mjs");
      setPrompts = ctypes
        .open("/System/Library/Frameworks/Security.framework/Security")
        .declare("SecKeychainSetUserInteractionAllowed", ctypes.default_abi, ctypes.int32_t, ctypes.unsigned_char);
    }
    setPrompts?.(allowed ? 1 : 0);
  } catch (e) {
    console.error("Lunera Konto: Rueckfragen des Schluesselbunds", e);
  }
}

// Alle Zugriffe laufen hintereinander. Haengt einer, haengt jeder weitere, darum bis zum Neustart keiner mehr.
// Eine spaete Antwort wird verworfen.
async function keychain(call, ...args) {
  if (keychainStuck) {
    throw new Error("Schluesselbund antwortet nicht");
  }
  if (!keychainAsking++) {
    keychainPrompts(false);
  }
  let timer;
  try {
    return await Promise.race([
      osKeyStore()[call](...args),
      new Promise((_, no) => {
        timer = setTimeout(
          () => {
            keychainStuck = true;
            no(new Error("Schluesselbund antwortet nicht"));
          },
          Services.startup.shuttingDown ? 500 : KEYSTORE_WAIT_MS
        );
      }),
    ]);
  } finally {
    clearTimeout(timer);
    if (!--keychainAsking) {
      keychainPrompts(true);
    }
  }
}

// Sperren wartet nicht auf den Schluesselbund, nur das Beenden gibt dem Rest noch kurz Zeit
function finishLater(work) {
  keychainRest = Promise.allSettled([keychainRest, work]);
}

async function sealMac(bytes) {
  let label = await ownLabel();
  if (!label) {
    label = `${KEYSTORE_LABEL} ${b64e(crypto.getRandomValues(new Uint8Array(6))).replace(/\W/g, "0")}`;
    // Erst den Namen merken, dann anlegen: ein Abbruch dazwischen hinterlaesst keinen unbekannten Eintrag
    await makeDataDir();
    const own = { ...(await keyStoreNames()), [buildName()]: label };
    await replaceFile(dataPath(KEYSTORE_NAMES), te.encode(JSON.stringify({ own })));
  }
  if (!(await keychain("asyncSecretAvailable", label))) {
    await keychain("asyncGenerateSecret", label);
  }
  const sealed = te.encode(await keychain("asyncEncryptBytes", label, Array.from(bytes)));
  unreadable = false;
  return sealed;
}

async function seal(bytes) {
  if (WIN) {
    return dpapiProtect(bytes);
  }
  if (MAC) {
    const done = sealing.then(() => sealMac(bytes));
    sealing = done.catch(() => {});
    return done;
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
  if (MAC) {
    // Ein gescheiterter Zugriff wird bis zum naechsten Entsperren nicht wiederholt, sonst fragte macOS alle paar Sekunden
    const label = await ownLabel();
    if (!label || unreadable) {
      return null;
    }
    try {
      return new Uint8Array(await keychain("asyncDecryptBytes", label, td.decode(bytes)));
    } catch (e) {
      unreadable = true;
      throw e;
    }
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

const locksItself = () =>
  Services.prefs.getIntPref(AUTOLOCK_PREF, 0) > 0 || Services.prefs.getBoolPref(LOCK_CLOSE_PREF, false);

// Bei gesperrtem Windows gehoert die Eingabe einem anderen Desktop, den dieses Programm nicht oeffnen darf
function screenLocked() {
  const d = loadDpapi();
  const h = d.openInputDesktop(0, 0, 0x0100);
  if (!h || h.isNull()) {
    return true;
  }
  d.closeDesktop(h);
  return false;
}

async function mayStoreKey() {
  if (!storeAllowed || PrivateBrowsingUtils.permanentPrivateBrowsing || locksItself()) {
    return false;
  }
  return !ownLockMinutes((await LumenAccounts.readShared()).prefs);
}

async function keyStoreWrite(entry, session) {
  const turn = ++storeTurn;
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
  if (clearedAt > turn) {
    // Inzwischen gesperrt oder abgemeldet, ein neuerer Auftrag behaelt seinen Eintrag
    if (storeTurn === clearedAt) {
      await keyStoreClear();
    }
    return;
  }
  if (MAC && storeTurn !== turn) {
    // Ein neuerer Auftrag schreibt die Datei
    return;
  }
  if (!sealed) {
    await keyStoreClear();
    return;
  }
  const store = async () => {
    await makeDataDir();
    await replaceFile(dataPath(KEY_FILE), sealed);
  };
  if (MAC) {
    keyFileWork = keyFileWork
      .catch(() => {})
      .then(async () => {
        if (clearedAt < turn) {
          await store();
          Services.prefs.clearUserPref(KEY_FILE_INVALID_PREF);
        }
      });
    await keyFileWork;
    return;
  }
  await store();
  if (clearedAt > turn) {
    // Waehrend des Speicherns gesperrt oder abgemeldet
    await keyStoreClear();
  }
}

async function keyStoreRead() {
  const file = dataPath(KEY_FILE);
  if (!(await IOUtils.exists(file)) || (MAC && Services.prefs.getBoolPref(KEY_FILE_INVALID_PREF, false))) {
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
async function removeKeyFiles() {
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
    if (MAC) {
      // Datei nicht zu entfernen: sie gilt ab sofort nicht mehr, auch nach einem Absturz
      Services.prefs.setBoolPref(KEY_FILE_INVALID_PREF, true);
      Services.prefs.savePrefFile(null);
    }
  }
}

async function dropOwnEntry() {
  const label = await ownLabel();
  if (label && (await keychain("asyncSecretAvailable", label))) {
    await keychain("asyncDeleteSecret", label);
  }
}

async function keyStoreClear() {
  clearedAt = ++storeTurn;
  if (MAC) {
    // Beides in derselben Reihe wie das Speichern: was nach dem Entsperren neu entsteht, kommt erst danach.
    // Gewartet wird nur auf die Datei.
    sealing = sealing
      .then(dropOwnEntry)
      .catch(e => console.error("Lunera Konto: Eintrag im Schluesselbund entfernen", e));
    finishLater(sealing);
    keyFileWork = keyFileWork.catch(() => {}).then(removeKeyFiles);
    await keyFileWork;
    return;
  }
  await removeKeyFiles();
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
    throw fail("The vault key could not be decrypted.");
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
      throw fail("Invalid 2FA key");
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
    throw fail("Servers on the internet need https. Enter the address with https://.");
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
    throw fail("The server asks for insecure sign-in values. Sign-in cancelled.");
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
    throw fail("Server not reachable. Is the home server running and is the address correct?");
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

async function wrapVaultKey(vaultKeyB64, encKey) {
  const iv = crypto.getRandomValues(new Uint8Array(12));
  const sealed = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, encKey, b64d(vaultKeyB64));
  return "v1." + b64e(iv) + "." + b64e(new Uint8Array(sealed));
}

// Oeffnet der Tresorschluessel einen der Eintraege? Ohne Eintraege laesst es sich nicht pruefen.
async function keyFits(keyB64, items) {
  const one = Object.values(items || {}).find(v => String(v?.data).startsWith("v1."));
  if (!one) {
    return false;
  }
  try {
    const [, iv, ct] = one.data.split(".");
    const key = await crypto.subtle.importKey("raw", b64d(keyB64), "AES-GCM", false, ["decrypt"]);
    await crypto.subtle.decrypt({ name: "AES-GCM", iv: b64d(iv) }, key, b64d(ct));
    return true;
  } catch {
    return false;
  }
}

// Wiederherstellungsschluessel: 160 Bit Zufall als 32 Zeichen, umschliesst wie das Master-Passwort nur den
// Tresorschluessel. Gespeichert wird user.recovery = {v, salt, iterations, protectedKey}, nie der Schluessel selbst.
function newRecoveryCode() {
  const bits = Array.from(crypto.getRandomValues(new Uint8Array(20)), b => b.toString(2).padStart(8, "0")).join("");
  return bits.match(/.{5}/g).map(x => B32[parseInt(x, 2)]).join("").match(/.{4}/g).join(" ");
}
function cleanRecoveryCode(input) {
  const code = String(input || "").toUpperCase().replace(/0/g, "O").replace(/1/g, "I").replace(/8/g, "B").replace(/[^A-Z2-7]/g, "");
  if (code.length != 32) {
    throw fail("The recovery key has 32 characters.");
  }
  return code;
}

// Vermerk, was hier geloescht wurde: Lunera Vault als Programm fuehrt seinen Stand sonst mit dem alten Eintrag zusammen
function noteDeleted(user, del, now) {
  const limit = new Date(Date.parse(now) - 7 * 86400000).toISOString();
  const kept = Object.entries(user.deletedItems || {}).filter(([id, at]) => at > limit && !user.items[id]);
  user.deletedItems = Object.fromEntries([...kept, ...del.map(id => [String(id), now])]);
}

async function dataSig() {
  try {
    const info = await IOUtils.stat(dataPath(DATA_FILE));
    return `${info.lastModified}:${info.size}`;
  } catch (e) {
    return "";
  }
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
    this._dropLockLoopback();
    this._tellProgram().catch(e => console.error("Lunera Konto: Sperrzeit weitergeben", e));
    this._poll();
    this._timer = setInterval(() => this._tick(), POLL_MS);
    this._usedAt = Date.now();
    Services.obs.addObserver(this, "user-interaction-active");
    AsyncShutdown.appShutdownConfirmed.addBlocker("Lunera Vault: beim Schliessen sperren", async () => {
      if (Services.prefs.getBoolPref(LOCK_CLOSE_PREF, false)) {
        await this.lock();
      }
      if (MAC) {
        await Promise.race([keychainRest, new Promise(r => setTimeout(r, 1000))]);
      }
    });
  },

  observe() {
    this._checkLock();
    this._usedAt = Date.now();
  },

  // Zuletzt benutzt: jede Eingabe im Browser zaehlt, nicht nur die in Lunera Vault
  lastUsed() {
    return Math.max(this._usedAt || 0, this._openedAt || 0);
  },

  _checkLock() {
    if (!this._session?.key) {
      return;
    }
    const m = Services.prefs.getIntPref(AUTOLOCK_PREF, 0);
    // Uhr zurueckgestellt: ab jetzt zaehlen, sonst sperrt es erst, wenn die alte Uhrzeit wieder erreicht ist
    if (this.lastUsed() > Date.now()) {
      this._usedAt = this._openedAt = Date.now();
    }
    if ((m > 0 && Date.now() - this.lastUsed() >= m * 60000) ||
        (WIN && Services.prefs.getBoolPref(LOCK_SCREEN_PREF, false) && screenLocked())) {
      this.lock().catch(e => console.error("Lunera Konto: sperren", e));
    }
  },

  // Fruehere Freigabe fuer 127.0.0.1 zuruecknehmen: das eingebaute Add-in spricht nur noch mit dem Browser
  _dropLockLoopback() {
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
      Services.perms.removeFromPrincipal(principal, "loopback-network");
      this._lnaDone = true;
    } catch (e) {
      console.error("Lunera Vault: Freigabe fuer 127.0.0.1 zuruecknehmen", e);
    }
  },

  // Hat das Programm die Tresordatei geaendert, laden offene Vault-Seiten ihre Eintraege neu
  async _checkData() {
    const sig = await dataSig();
    if (!sig) {
      return;
    }
    const changed = this._dataSig && this._dataSig !== sig;
    this._dataSig = sig;
    if (changed && this._session?.local && this._session.key) {
      Services.obs.notifyObservers(null, TOPIC, "items");
    }
  },

  // Kein Lunera-Fenster vorn: seltener nachsehen. Beim Zurueckkehren fragt lumen-account-ui.js sofort nach.
  _tick() {
    this._checkLock();
    if (!Services.focus.activeWindow && Date.now() - this._polledAt < POLL_IDLE_MS) {
      return;
    }
    this._poll();
  },

  uninit() {
    clearInterval(this._timer);
    if (this._inited) {
      Services.obs.removeObserver(this, "user-interaction-active");
    }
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

  // Es gibt Daten, sie lassen sich aber nicht lesen: nicht mit "noch kein Konto" verwechseln
  async unreadable() {
    let bad = false;
    for (const name of [DATA_FILE, DATA_FILE + ".bak"]) {
      try {
        await readObject(name);
        return false;
      } catch (e) {
        bad ||= e.name != "NotFoundError";
      }
    }
    return bad;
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
      throw fail("Enter username and password.");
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
    if (!storeAllowed || locksItself()) {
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

  // Zusaetzliche Anlaesse zum Sperren, beide ab Werk aus
  lockOptions() {
    return {
      screen: WIN ? Services.prefs.getBoolPref(LOCK_SCREEN_PREF, false) : null,
      close: Services.prefs.getBoolPref(LOCK_CLOSE_PREF, false),
    };
  },

  async setLockOptions({ screen, close }) {
    Services.prefs.setBoolPref(LOCK_SCREEN_PREF, !!screen);
    Services.prefs.setBoolPref(LOCK_CLOSE_PREF, !!close);
    await this._tellProgram();
    const s = this._session;
    if (s?.key) {
      await keyStoreWrite(keyEntryFor(s), s);
    } else if (close) {
      await this._dropStoredKey();
    }
  },

  async _dropStoredKey() {
    await keyStoreClear();
    const s = this._session;
    if (!WIN && s && !s.local) {
      const rest = keyStoreWrite({ ...keyEntryFor(s), key: undefined }, s);
      if (MAC) {
        finishLater(rest);
      } else {
        await rest;
      }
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
      const cleared = clearedAt;
      entry = await this._storedKey(s);
      // Inzwischen gesperrt: eine spaete Antwort oeffnet nicht wieder
      if (!entry || this._session !== s || s.key || (MAC && clearedAt !== cleared)) {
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
      throw fail("Username: 3 to 32 characters, only a to z, 0 to 9, dot, minus, underscore.");
    }
    const salt = b64e(crypto.getRandomValues(new Uint8Array(16)));
    const iterations = 600000;
    const keys = await deriveKeys(password, salt, iterations);
    const protectedKey = await wrapVaultKey(b64e(crypto.getRandomValues(new Uint8Array(32))), keys.encKey);
    const file = dataPath(DATA_FILE);
    await makeDataDir();
    const result = await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      let data = {};
      if ((await IOUtils.exists(file)) || (await IOUtils.exists(file + ".bak"))) {
        try {
          data = await readDataForWrite();
        } catch (e) {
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
      throw fail("This user already exists.");
    }
    if (result !== "ok") {
      throw fail("Lunera data could not be read. Nothing was saved.");
    }
    return this.signIn({ scope: "local", username, password });
  },

  async _signInLocal(username, password, code) {
    const shared = await this.readShared();
    const users = shared.localVault?.users || {};
    const user = Object.hasOwn(users, username) && users[username];
    const wrong = fail("Wrong master password.");
    if (!user) {
      if (await this.unreadable()) {
        throw fail("Your Lunera data could not be read.");
      }
      throw fail("There is no account “$1” on this device.", username);
    }
    const keys = await deriveKeys(password, user.salt, user.iterations);
    if (!timingSafeEqual(keys.authHash, user.authHash)) {
      throw wrong;
    }
    if (user.totp) {
      if (!code) {
        const err = fail("Enter the 2FA code.");
        err.twoFactorRequired = true;
        throw err;
      }
      if (!(await totpMatches(user.totp, code))) {
        const err = fail("Wrong 2FA code.");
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

  // Wer fragt nach dem Speichern: hoechstens einer, aber immer einer
  _saveAsk: new Map(),

  claimSave(browserId, submittedAt) {
    const c = this._saveAsk.get(browserId);
    if (c && c.owner === "browser" && c.at > submittedAt) {
      return false;
    }
    this._saveAsk.set(browserId, { owner: "vault", at: Date.now() });
    return true;
  },

  async vaultAsksToSave(browserId, wait = 8000) {
    const start = Date.now();
    while (Date.now() - start < wait) {
      const c = this._saveAsk.get(browserId);
      if (c && c.at >= start - 500) {
        return true;
      }
      await new Promise(r => setTimeout(r, 250));
    }
    this._saveAsk.set(browserId, { owner: "browser", at: Date.now() });
    return false;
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
      throw fail("Nobody is signed in.");
    }
    if (s.key) {
      return this.state();
    }
    if (!password) {
      throw fail("Enter the master password.");
    }
    const wrong = fail("Wrong master password.");
    let meta = s.meta || {};
    if (s.local) {
      const shared = await this.readShared();
      const user = shared.localVault?.users?.[s.user.username];
      if (!user) {
        throw fail("Local account not found.");
      }
      meta = { salt: user.salt, iterations: user.iterations, protectedKey: user.protectedKey };
      const keys = await deriveKeys(password, meta.salt, meta.iterations);
      if (!timingSafeEqual(keys.authHash, user.authHash)) {
        throw wrong;
      }
      s.key = await unwrapVaultKey(meta.protectedKey, keys.encKey);
      if (s.meta?.protectedKey !== meta.protectedKey) {
        s.meta = { ...s.meta, ...meta };
        this._identity = identity(s);
        await this._write(s, true);
      }
    } else {
      if (!meta.salt || !meta.protectedKey) {
        throw fail("Sign in again.");
      }
      checkIterations(meta.iterations);
      const keys = await deriveKeys(password, meta.salt, meta.iterations);
      try {
        s.key = await unwrapVaultKey(meta.protectedKey, keys.encKey);
      } catch (e) {
        throw wrong;
      }
    }
    this._openedAt = Date.now();
    await this._noteWindow();
    await this._shareKey(s);
    Services.obs.notifyObservers(null, TOPIC);
    return this.state();
  },

  handoff() {
    return this._session
      ? { ...JSON.parse(JSON.stringify(this._session)), openedAt: this._openedAt || 0 }
      : null;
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

  // Eintraege des angemeldeten lokalen Kontos speichern. put: [{ id, data }] mit bereits verschluesselten Daten, del: [id].
  // Ergebnis: { id: Zeitpunkt }, oder null, wenn Lunera Vault als Programm laeuft: dann schreibt dieses,
  // damit es seinen aelteren Stand nicht darueberlegt. force: auch dann selbst schreiben.
  async saveLocalItems(put, del, force = false) {
    const s = this._session;
    if (!s?.local || !s.key) {
      throw fail("The vault is locked.");
    }
    if (put.length + del.length > 1000 ||
        put.some(p => !p?.id || typeof p.id !== "string" || typeof p.data !== "string" || !p.data.startsWith("v1."))) {
      throw fail("Invalid entry.");
    }
    // Eintraege, die noch fuer ein anderes Konto verschluesselt sind, waeren hier nicht lesbar
    if (put.length && !(await keyFits(s.key, put))) {
      throw fail("Invalid entry.");
    }
    if (!force && programRunning()) {
      return null;
    }
    const out = {};
    let meta = null;
    await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      const data = await readDataForWrite();
      const user = data.localVault?.users?.[s.user.username];
      if (!user) {
        throw fail("Local account not found.");
      }
      // Master-Passwort inzwischen in Lunera Vault geaendert: der Tresorschluessel bleibt dabei gleich
      if (user.protectedKey !== s.meta?.protectedKey) {
        if (!(await keyFits(s.key, user.items))) {
          throw fail("Local account not found.");
        }
        meta = { salt: user.salt, iterations: user.iterations, protectedKey: user.protectedKey };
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
      noteDeleted(user, del, now);
      await snapshotData();
      await replaceFile(dataPath(DATA_FILE), te.encode(JSON.stringify(data)), true);
      this._dataSig = await dataSig();
    });
    if (meta) {
      await this._useMeta(s, meta);
    }
    Services.obs.notifyObservers(null, TOPIC);
    return out;
  },

  // Vom Browser selbst gespeicherte Anmeldungen zaehlen, ohne sie zu entschluesseln (fragt nie nach einem Hauptpasswort)
  async savedLoginCount() {
    if (!this._session?.local || !this._session.key) {
      return 0;
    }
    await Services.logins.initializationPromise;
    return (await Services.logins.countLoginsAsync("", "", "")) -
      (await Services.logins.countLoginsAsync("chrome://FirefoxAccounts", "", ""));
  },

  // Diese Anmeldungen in den lokalen Tresor uebernehmen. Aus dem Browser entfernt wird nur mit remove und nur, was
  // danach frisch aus der Datei gelesen und entschluesselt gleich ist. Bei jedem Fehler bleibt im Browser alles stehen.
  async takeLogins(remove) {
    if (this._taking) {
      return { error: "failed" };
    }
    this._taking = true;
    try {
      return await this._takeLogins(remove);
    } catch (e) {
      console.error("Lunera Konto: Uebernahme", e?.name || "Fehler");
      return { error: "failed" };
    } finally {
      this._taking = false;
    }
  },

  async _takeLogins(remove) {
    const s = this._session;
    if (!s?.local || !s.key) {
      return { error: "failed" };
    }
    // Ein laufendes Programm koennte einen aelteren Stand zurueckschreiben
    if (programRunning()) {
      return { error: "program" };
    }
    const same = () => {
      if (this._session !== s || !s.key) {
        throw new Error("Tresor gesperrt");
      }
    };
    const key = await crypto.subtle.importKey("raw", b64d(s.key), "AES-GCM", false, ["encrypt", "decrypt"]);
    const seal = async data => {
      const iv = crypto.getRandomValues(new Uint8Array(12));
      const ct = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, key, te.encode(JSON.stringify(data)));
      return "v1." + b64e(iv) + "." + b64e(new Uint8Array(ct));
    };
    const vault = async () => {
      const items = (await this.readShared()).localVault?.users?.[s.user.username]?.items || {};
      const out = new Map();
      for (const [id, item] of Object.entries(items)) {
        try {
          const [, iv, ct] = item.data.split(".");
          const raw = await crypto.subtle.decrypt({ name: "AES-GCM", iv: b64d(iv) }, key, b64d(ct));
          out.set(id, JSON.parse(new TextDecoder().decode(raw)));
        } catch {
          // unlesbarer Eintrag, bleibt unberuehrt
        }
      }
      return out;
    };
    const origin = url => {
      const u = URL.parse(/^[a-z][a-z0-9+.-]*:/i.test(url) ? url : "https://" + url);
      return u && u.origin !== "null" ? u.origin : String(url);
    };
    const sig = (url, username, password) => JSON.stringify([origin(url), username, password]);

    const logins = (await Services.logins.getAllLogins()).filter(l => l.origin !== "chrome://FirefoxAccounts");
    const have = new Map();
    for (const [id, d] of await vault()) {
      if (typeof d?.password === "string") {
        have.set(sig(String(d.url || ""), String(d.username || ""), d.password), id);
      }
    }
    const put = [];
    const plan = [];
    for (const login of logins) {
      const mark = sig(login.origin, login.username, login.password);
      let id = have.get(mark);
      const old = !!id;
      if (!old) {
        id = b64e(crypto.getRandomValues(new Uint8Array(18))).replace(/\+/g, "-").replace(/\//g, "_");
        const u = URL.parse(login.origin);
        const realm = login.httpRealm && login.httpRealm !== login.origin ? login.httpRealm : "";
        put.push({ id, data: await seal({
          name: u?.host.replace(/^www\./, "") || login.origin, url: login.origin, username: login.username,
          password: login.password, totp: "", notes: realm, favorite: false, group: "",
        }) });
        have.set(mark, id);
      }
      plan.push({ login, id, mark, old });
    }
    for (let i = 0; i < put.length; i += 500) {
      same();
      if (!(await this.saveLocalItems(put.slice(i, i + 500), []))) {
        return { error: "program" };
      }
    }
    same();
    const now = await vault();
    const good = plan.filter(p => {
      const d = now.get(p.id);
      return d && sig(String(d.url || ""), String(d.username || ""), d.password) === p.mark;
    });
    // Anmeldefenster von Servern fuellt nur der Browser selbst aus, diese Kopie bleibt
    const server = l => l.httpRealm !== null || !/^https?:/.test(l.origin);
    let removed = 0;
    if (remove && good.length) {
      // Zweiter Schreibvorgang, damit auch die .bak alle uebernommenen Eintraege enthaelt
      if (!(await this.saveLocalItems([], []))) {
        return { error: "program" };
      }
      for (const { login } of good) {
        same();
        if (server(login)) {
          continue;
        }
        const [cur] = await Services.logins.searchLoginsAsync({ guid: login.guid });
        if (cur?.equals(login)) {
          await Services.logins.removeLoginAsync(cur);
          removed++;
        }
      }
    }
    Services.obs.notifyObservers(null, TOPIC, "items");
    const failed = plan.length - good.length;
    return {
      taken: good.filter(p => !p.old).length, there: good.filter(p => p.old).length, removed, failed,
      kept: good.length - removed, server: good.filter(p => server(p.login)).length,
    };
  },

  // Master-Passwort des angemeldeten lokalen Kontos aendern. Der Tresorschluessel bleibt derselbe und wird nur neu
  // verpackt, die Eintraege werden nicht angefasst. Vorher entsteht eine Kopie in backup/passwort.
  async changePassword(current, next) {
    const s = this._session;
    if (!s?.local || !s.key) {
      throw fail("The vault is locked.");
    }
    if (String(next || "").length < 10) {
      throw fail("The master password needs at least 10 characters.");
    }
    const name = s.user.username;
    const user = (await this.readShared()).localVault?.users?.[name];
    if (!user) {
      throw fail("Local account not found.");
    }
    const old = await deriveKeys(String(current || ""), user.salt, user.iterations);
    if (!timingSafeEqual(old.authHash, user.authHash)) {
      throw fail("Wrong master password.");
    }
    const vaultKey = await unwrapVaultKey(user.protectedKey, old.encKey);
    if (vaultKey !== s.key) {
      throw fail("The vault key could not be decrypted.");
    }
    const salt = b64e(crypto.getRandomValues(new Uint8Array(16)));
    const iterations = 600000;
    const keys = await deriveKeys(next, salt, iterations);
    const protectedKey = await wrapVaultKey(vaultKey, keys.encKey);
    if ((await unwrapVaultKey(protectedKey, keys.encKey)) !== vaultKey) {
      throw fail("The vault key could not be decrypted.");
    }
    await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      const data = await readDataForWrite();
      const cur = data.localVault?.users?.[name];
      if (!cur || cur.protectedKey !== user.protectedKey || cur.authHash !== user.authHash) {
        throw fail("Lunera data is busy. Please try again.");
      }
      Object.assign(cur, { salt, iterations, authHash: keys.authHash, protectedKey, keyAt: new Date().toISOString() });
      await snapshotData("passwort");
      await replaceFile(dataPath(DATA_FILE), te.encode(JSON.stringify(data)), true);
    });
    await this._useMeta(s, { salt, iterations, protectedKey });
    return s.meta;
  },

  async recoveryAccounts() {
    const users = (await this.readShared()).localVault?.users || {};
    return Object.keys(users).filter(n => users[n]?.recovery).map(n => ({ username: n, at: users[n].recoveryAt || "" }));
  },

  // Anlegen und Erneuern (make) oder Entfernen, nur mit Master-Passwort. Liefert den neuen Schluessel ein einziges Mal.
  async setRecovery(password, make) {
    const s = this._session;
    if (!s?.local || !s.key) {
      throw fail("The vault is locked.");
    }
    const name = s.user.username;
    const user = (await this.readShared()).localVault?.users?.[name];
    if (!user) {
      throw fail("Local account not found.");
    }
    const old = await deriveKeys(String(password || ""), user.salt, user.iterations);
    if (!timingSafeEqual(old.authHash, user.authHash)) {
      throw fail("Wrong master password.");
    }
    const vaultKey = await unwrapVaultKey(user.protectedKey, old.encKey);
    let code = "";
    let recovery = null;
    if (make) {
      code = newRecoveryCode();
      const salt = b64e(crypto.getRandomValues(new Uint8Array(16)));
      const { encKey } = await deriveKeys(cleanRecoveryCode(code), salt, 600000);
      recovery = { v: 1, salt, iterations: 600000, protectedKey: await wrapVaultKey(vaultKey, encKey) };
      if ((await unwrapVaultKey(recovery.protectedKey, encKey)) !== vaultKey) {
        throw fail("The vault key could not be decrypted.");
      }
    }
    await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      const data = await readDataForWrite();
      const cur = data.localVault?.users?.[name];
      if (!cur || cur.protectedKey !== user.protectedKey || cur.recoveryAt !== user.recoveryAt) {
        throw fail("Lunera data is busy. Please try again.");
      }
      const had = !!cur.recovery;
      delete cur.recovery;
      if (recovery) {
        cur.recovery = recovery;
      }
      cur.recoveryAt = new Date().toISOString();
      await snapshotData();
      const bytes = te.encode(JSON.stringify(data));
      await replaceFile(dataPath(DATA_FILE), bytes, true);
      if (had) {
        // Noch einmal, damit auch die .bak den alten Schluessel nicht mehr kennt
        await replaceFile(dataPath(DATA_FILE), bytes, true);
      }
    });
    return code;
  },

  // Mit dem Wiederherstellungsschluessel oeffnen: geht nur zusammen mit einem neuen Master-Passwort
  async recover({ username, code, next }) {
    const name = String(username || "");
    const clean = cleanRecoveryCode(code);
    if (String(next || "").length < 10) {
      throw fail("The master password needs at least 10 characters.");
    }
    const users = (await this.readShared()).localVault?.users || {};
    const user = Object.hasOwn(users, name) ? users[name] : null;
    const wrong = fail("The recovery key is wrong.");
    if (!user?.recovery) {
      throw wrong;
    }
    checkIterations(user.recovery.iterations);
    const { encKey } = await deriveKeys(clean, user.recovery.salt, user.recovery.iterations);
    let vaultKey;
    try {
      vaultKey = await unwrapVaultKey(user.recovery.protectedKey, encKey);
    } catch {
      throw wrong;
    }
    if (Object.keys(user.items || {}).length && !(await keyFits(vaultKey, user.items))) {
      throw wrong;
    }
    const salt = b64e(crypto.getRandomValues(new Uint8Array(16)));
    const keys = await deriveKeys(next, salt, 600000);
    const protectedKey = await wrapVaultKey(vaultKey, keys.encKey);
    if ((await unwrapVaultKey(protectedKey, keys.encKey)) !== vaultKey) {
      throw fail("The vault key could not be decrypted.");
    }
    await withMutex(DATA_MUTEX_NAME, 5000, async () => {
      const data = await readDataForWrite();
      const cur = data.localVault?.users?.[name];
      if (!cur || cur.protectedKey !== user.protectedKey || cur.recovery?.protectedKey !== user.recovery.protectedKey) {
        throw fail("Lunera data is busy. Please try again.");
      }
      Object.assign(cur, { salt, iterations: 600000, authHash: keys.authHash, protectedKey, keyAt: new Date().toISOString() });
      await snapshotData("passwort");
      await replaceFile(dataPath(DATA_FILE), te.encode(JSON.stringify(data)), true);
    });
    const s = this._session;
    if (s?.local && s.user.username === name) {
      return s.key ? this.state() : this.unlock(next);
    }
    return this.signIn({ scope: "local", username: name, password: next });
  },

  // Neue Schluesseldaten in die gemeinsame Anmeldung uebernehmen (Passwort hier oder am Homeserver geaendert)
  async _useMeta(s, meta) {
    if (this._session !== s) {
      return;
    }
    s.meta = { ...s.meta, ...meta };
    this._identity = identity(s);
    await this._write(s, true);
    await this._shareKey(s);
    Services.obs.notifyObservers(null, TOPIC);
  },

  async passwordChanged({ salt, iterations, protectedKey }) {
    const s = this._session;
    if (!s || s.local || !salt || !String(protectedKey).startsWith("v1.")) {
      return false;
    }
    checkIterations(iterations);
    await this._useMeta(s, { salt, iterations, protectedKey });
    return true;
  },

  // Stimmt das Master-Passwort? Fuer Schritte wie den unverschluesselten Export
  async checkPassword(password) {
    const s = this._session;
    if (!s) {
      return false;
    }
    const user = s.local ? (await this.readShared()).localVault?.users?.[s.user.username] : null;
    const meta = user || s.meta || {};
    if (!meta.salt || !meta.protectedKey) {
      return false;
    }
    checkIterations(meta.iterations);
    const keys = await deriveKeys(String(password || ""), meta.salt, meta.iterations);
    try {
      return !!(await unwrapVaultKey(meta.protectedKey, keys.encKey));
    } catch (e) {
      return false;
    }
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
        data = await readDataForWrite();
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
    }).catch(e => {
      console.error("Lunera Konto: Profil speichern", e);
      return false;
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
    // Ein Konto auf diesem Geraet steht in SESSION_FILE und wartet auf dem Mac nicht auf den Schluesselbund
    if (!WIN && !(MAC && (await IOUtils.exists(dataPath(SESSION_FILE))))) {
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

  // Logo einer Website, nur aus dem, was der Browser beim Surfen schon geladen hat. Es wird nichts angefragt.
  async siteIcon(url) {
    let uri;
    try {
      uri = Services.io.newURI(/^[a-z][a-z0-9+.-]*:\/\//i.test(url) ? url : "https://" + url);
    } catch (e) {
      return null;
    }
    if (!uri.schemeIs("https") && !uri.schemeIs("http")) {
      return null;
    }
    const tryPage = async page => {
      try {
        const icon = await PlacesUtils.favicons.getFaviconForPage(page, 64);
        return icon?.dataURI?.spec || null;
      } catch (e) {
        return null;
      }
    };
    const found = await tryPage(uri);
    if (found) {
      return found;
    }
    const host = uri.asciiHost.replace(/^www\./, "");
    const db = await PlacesUtils.promiseDBConnection();
    const rows = await db.executeCached(
      `SELECT url FROM moz_places WHERE rev_host IN (:a, :b) ORDER BY frecency DESC LIMIT 5`,
      {
        a: PlacesUtils.getReversedHost({ host }),
        b: PlacesUtils.getReversedHost({ host: "www." + host }),
      }
    );
    for (const row of rows) {
      const icon = await tryPage(Services.io.newURI(row.getResultByName("url")));
      if (icon) {
        return icon;
      }
    }
    return null;
  },

  // Ordner mit den Tagessicherungen in der Dateiverwaltung zeigen. "none": es gibt noch keine Sicherung.
  async openBackups() {
    const path = dataPath("backup");
    if (!(await IOUtils.exists(path))) {
      return "none";
    }
    const dir = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
    dir.initWithPath(path);
    dir.launch();
    return "ok";
  },

  // Lunera Vault als Seite des eingebauten Add-ins in einem Tab
  async openLock() {
    const policy = WebExtensionPolicy.getByID("lock@lumen.browser");
    const win = Services.wm.getMostRecentWindow("navigator:browser");
    if (!policy || !win?.gBrowser) {
      return false;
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
      if (MAC && this._polling && !this._session) {
        // Laufende Abfrage abwarten, sonst hiesse es kurz, niemand sei angemeldet
        await this._run;
      }
      return;
    }
    this._run = this._pollNow();
    await this._run;
  },

  async _pollNow() {
    this._polling = true;
    this._polledAt = Date.now();
    this._dropLockLoopback();
    try {
      await this._checkData();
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
