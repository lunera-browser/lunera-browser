/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Liste mit Betrugs- und Schadseiten. Sie wird hoechstens einmal am Tag geladen und als sortierte Pruefsummen im
// Profil abgelegt. Der Abgleich laeuft nur hier, besuchte Adressen werden nie gesendet.

import { setTimeout, clearTimeout } from "resource://gre/modules/Timer.sys.mjs";

const PREF_ON = "lumen.safety.enabled";
const PREF_OLD = "lumen.warnlist.enabled";
const PREF_URL = "lumen.safety.url";
const PREF_ETAG = "lumen.safety.etag";
const PREF_CHECKED = "lumen.safety.checked";
const FILE = "lumen-schutzliste.bin";
const DAY = 24 * 3600;
const HOUR = 3600 * 1000;
const FIRST = 20 * 1000;
const MIN = 50000;
const MAX_BYTES = 40 * 1024 * 1024;
const HOST_RE = /^[a-z0-9_-]+(\.[a-z0-9_-]+)+$/;

// 53 Bit, passt genau in eine Gleitkommazahl
function hash(text) {
  let a = 0xdeadbeef;
  let b = 0x41c6ce57;
  for (let i = 0; i < text.length; i++) {
    const c = text.charCodeAt(i);
    a = Math.imul(a ^ c, 2654435761);
    b = Math.imul(b ^ c, 1597334677);
  }
  a = Math.imul(a ^ (a >>> 16), 2246822507) ^ Math.imul(b ^ (b >>> 13), 3266489909);
  b = Math.imul(b ^ (b >>> 16), 2246822507) ^ Math.imul(a ^ (a >>> 13), 3266489909);
  return 4294967296 * (2097151 & b) + (a >>> 0);
}

// Lunera selbst und Adressen im eigenen Netz werden nie gesperrt, auch wenn die Liste sie nennt
const NEVER_RE =
  /(^|\.)lunera\.lu$|(^|\.)(localhost|local|lan|internal|home|home\.arpa|fritz\.box)$|^(0|10|127)\.[\d.]+$|^192\.168\.[\d.]+$|^169\.254\.[\d.]+$|^172\.(1[6-9]|2\d|3[01])\.[\d.]+$/;

const pause = () => new Promise(r => ChromeUtils.idleDispatch(r, { timeout: 200 }));

export const LuneraSafety = {
  _list: null,
  _timer: 0,
  _busy: false,
  _changed: null,

  get enabled() {
    return Services.prefs.getBoolPref(PREF_ON, true);
  },

  get path() {
    return PathUtils.join(PathUtils.profileDir, FILE);
  },

  get size() {
    return this._list?.length || 0;
  },

  async init(changed) {
    this._changed = changed;
    const { prefs } = Services;
    // Wer die alte Warnung selbst ausgeschaltet hat, bekommt auch die neue nicht ungefragt
    if (prefs.prefHasUserValue(PREF_OLD)) {
      if (!prefs.getBoolPref(PREF_OLD, true) && !prefs.prefHasUserValue(PREF_ON)) {
        prefs.setBoolPref(PREF_ON, false);
      }
      prefs.clearUserPref(PREF_OLD);
    }
    prefs.addObserver(PREF_ON, () => this.start());
    await this.start();
  },

  async start() {
    clearTimeout(this._timer);
    if (!this.enabled) {
      this._list = null;
      this._changed();
      return;
    }
    if (!this._list) {
      try {
        const bytes = await IOUtils.read(this.path);
        if (bytes.length < MIN * 8 || bytes.length % 8) {
          throw new Error("Datei beschädigt");
        }
        this._list = new Float64Array(bytes.buffer, bytes.byteOffset, bytes.length >> 3);
      } catch (e) {
        if (e.name != "NotFoundError") {
          console.error("Lunera Schutzliste lesen", e);
        }
        Services.prefs.clearUserPref(PREF_ETAG);
        Services.prefs.clearUserPref(PREF_CHECKED);
      }
      this._changed();
    }
    this._plan(FIRST);
  },

  _plan(ms) {
    clearTimeout(this._timer);
    this._timer = setTimeout(() => this.update().finally(() => this.enabled && this._plan(HOUR)), ms);
  },

  has(host) {
    const list = this._list;
    if (!list) {
      return false;
    }
    let h = host.endsWith(".") ? host.slice(0, -1) : host;
    if (NEVER_RE.test(h)) {
      return false;
    }
    while (h.includes(".")) {
      const want = hash(h);
      let lo = 0;
      let hi = list.length - 1;
      while (lo <= hi) {
        const mid = (lo + hi) >> 1;
        if (list[mid] == want) {
          return true;
        }
        if (list[mid] < want) {
          lo = mid + 1;
        } else {
          hi = mid - 1;
        }
      }
      h = h.slice(h.indexOf(".") + 1);
    }
    return false;
  },

  async update() {
    const { prefs } = Services;
    const now = Math.floor(Date.now() / 1000);
    const age = now - prefs.getIntPref(PREF_CHECKED, 0);
    if (this._busy || !this.enabled || Services.io.offline || (age >= 0 && age < DAY)) {
      return;
    }
    this._busy = true;
    try {
      const etag = this._list ? prefs.getStringPref(PREF_ETAG, "") : "";
      const res = await fetch(prefs.getStringPref(PREF_URL), {
        cache: "no-store",
        credentials: "omit",
        referrerPolicy: "no-referrer",
        headers: etag ? { "If-None-Match": etag } : {},
      });
      if (res.status != 304) {
        if (!res.ok) {
          throw new Error("HTTP " + res.status);
        }
        if (Number(res.headers.get("Content-Length")) > MAX_BYTES) {
          throw new Error("Liste zu groß");
        }
        const text = await res.text();
        const list = await this._parse(text);
        await IOUtils.write(this.path, new Uint8Array(list.buffer), { tmpPath: this.path + ".tmp" });
        prefs.setStringPref(PREF_ETAG, res.headers.get("ETag") || "");
        if (this.enabled) {
          this._list = list;
          this._changed();
        }
      }
      prefs.setIntPref(PREF_CHECKED, now);
    } catch (e) {
      // Die bisherige Liste gilt weiter, in einer Stunde folgt der naechste Versuch
      console.error("Lunera Schutzliste laden", e);
    } finally {
      this._busy = false;
    }
  },

  async _parse(text) {
    if (text.length > MAX_BYTES) {
      throw new Error("Liste zu groß");
    }
    const out = [];
    let bad = 0;
    let n = 0;
    let start = 0;
    while (start < text.length) {
      let end = text.indexOf("\n", start);
      if (end < 0) {
        end = text.length;
      }
      const line = text.slice(start, end).trim().toLowerCase();
      start = end + 1;
      if (line && !line.startsWith("#")) {
        if (HOST_RE.test(line)) {
          out.push(hash(line));
        } else {
          bad++;
        }
      }
      if (++n % 8000 == 0) {
        await pause();
      }
    }
    if (out.length < MIN || bad > out.length / 20) {
      throw new Error(`Liste unbrauchbar: ${out.length} Einträge, ${bad} ungültig`);
    }
    return Float64Array.from(out).sort();
  },
};
