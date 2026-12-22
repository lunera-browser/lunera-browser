/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/**
 * Lunera VPN (nur private Ausgabe): leitet den Browser ueber ein WireGuard-Profil.
 * wireproxy (Programmordner vpn\) baut den Tunnel im Nutzerkontext auf und bietet ihn als SOCKS5 auf 127.0.0.1 an.
 * Das Profil liegt nur im Profilordner (lunera-vpn\wg.conf), nie in Prefs, Logs oder Meldungen.
 * Bei eingeschaltetem VPN bleibt der Proxy gesetzt, auch wenn der Tunnel faellt: dann laedt nichts (kein Direktweg).
 */

const { setTimeout, clearTimeout } = ChromeUtils.importESModule(
  "resource://gre/modules/Timer.sys.mjs"
);
const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  AppConstants: "resource://gre/modules/AppConstants.sys.mjs",
  Subprocess: "resource://gre/modules/Subprocess.sys.mjs",
});

const PREF_ON = "lunera.private.vpn.enabled";
const PREF_NAME = "lunera.private.vpn.name";
const PREF_SAVED = "lunera.private.vpn.savedProxy";
const SOCKS_PORT = 25344;
const INFO_PORT = 25345;
const TOPIC = "lunera-vpn-changed";
const PROXY_PREFS = {
  "network.proxy.type": 1,
  "network.proxy.socks": "127.0.0.1",
  "network.proxy.socks_port": SOCKS_PORT,
  "network.proxy.socks_version": 5,
  "network.proxy.socks_remote_dns": true,
  "network.proxy.socks5_remote_dns": true,
  "network.proxy.http": "",
  "network.proxy.ssl": "",
  "network.proxy.share_proxy_settings": false,
  "network.proxy.failover_direct": false,
  "network.proxy.allow_bypass": false,
  "network.trr.mode": 5,
  "media.peerconnection.ice.proxy_only": true,
};

const isPrivate = () =>
  Services.prefs.getBoolPref("lunera.private.edition", false);

function vpnDir() {
  return PathUtils.join(PathUtils.profileDir, "lunera-vpn");
}
function exePath() {
  const gre = Services.dirsvc.get("GreD", Ci.nsIFile).path;
  return PathUtils.join(
    gre,
    "vpn",
    lazy.AppConstants.platform == "win" ? "wireproxy.exe" : "wireproxy"
  );
}

function readPref(name) {
  switch (Services.prefs.getPrefType(name)) {
    case Services.prefs.PREF_BOOL:
      return Services.prefs.getBoolPref(name);
    case Services.prefs.PREF_INT:
      return Services.prefs.getIntPref(name);
    case Services.prefs.PREF_STRING:
      return Services.prefs.getStringPref(name);
  }
  return null;
}
function writePref(name, v) {
  if (typeof v == "boolean") {
    Services.prefs.setBoolPref(name, v);
  } else if (typeof v == "number") {
    Services.prefs.setIntPref(name, v);
  } else {
    Services.prefs.setStringPref(name, String(v));
  }
}

// Prueft ein WireGuard-Profil, ohne Schluessel herauszugeben. Ergebnis: { ok, error?, endpoint?, dns }
export function inspectConfig(text) {
  if (typeof text != "string" || text.length > 64 * 1024) {
    return { ok: false, error: "format" };
  }
  let section = "";
  const seen = { iface: 0, peer: 0 };
  const f = {};
  for (const raw of text.split(/\r?\n/)) {
    const line = raw.replace(/[#;].*$/, "").trim();
    if (!line) {
      continue;
    }
    const sec = /^\[(\w+)\]$/.exec(line);
    if (sec) {
      section = sec[1].toLowerCase();
      if (section == "interface") {
        seen.iface++;
      } else if (section == "peer") {
        seen.peer++;
      }
      continue;
    }
    const kv = /^([A-Za-z]+)\s*=\s*(.+)$/.exec(line);
    if (!kv) {
      return { ok: false, error: "format" };
    }
    const name = section + "." + kv[1].toLowerCase();
    if (!(name in f)) {
      f[name] = kv[2].trim();
    }
  }
  const key = /^[A-Za-z0-9+/]{42}[AEIMQUYcgkosw048]=$/;
  if (
    seen.iface != 1 ||
    !seen.peer ||
    !key.test(f["interface.privatekey"] || "") ||
    !key.test(f["peer.publickey"] || "") ||
    !f["interface.address"] ||
    !f["peer.endpoint"]
  ) {
    return { ok: false, error: "fields" };
  }
  const ep = f["peer.endpoint"];
  return {
    ok: true,
    endpoint: ep
      .replace(/:\d+$/, "")
      .replace(/^\[|\]$/g, "")
      .slice(0, 64),
    dns: !!f["interface.dns"],
  };
}

export const LuneraVpn = {
  _inited: false,
  _proc: null,
  _starting: null,
  _restarts: [],
  _retryTimer: 0,
  _lastError: "",
  _info: null,
  _lastMetrics: null,
  _gen: 0,

  init() {
    if (this._inited) {
      return;
    }
    if (!isPrivate()) {
      // Profil lief zuvor mit der privaten Ausgabe und eingeschaltetem VPN: ohne wireproxy laedt sonst nichts,
      // und den Schalter gibt es hier nicht
      if (Services.prefs.prefHasUserValue(PREF_SAVED)) {
        Services.prefs.clearUserPref(PREF_ON);
        this._applyProxy(false);
      }
      return;
    }
    this._inited = true;
    Services.obs.addObserver(() => this._stop(), "quit-application");
    if (Services.prefs.getBoolPref(PREF_ON, false)) {
      this._applyProxy(true);
      this._start().catch(() => {});
    }
  },

  async status() {
    if (!isPrivate()) {
      return { available: false };
    }
    const on = Services.prefs.getBoolPref(PREF_ON, false);
    const conf = await this._readConf();
    const info = conf ? inspectConfig(conf) : null;
    let state = "off";
    let handshakeAge = -1;
    if (on) {
      state = "connecting";
      const m = await this._metrics();
      const prev = this._lastMetrics;
      this._lastMetrics = m;
      if (m && m.handshake > 0) {
        handshakeAge = Math.max(0, Math.round(Date.now() / 1000 - m.handshake));
        const unanswered =
          prev && m.tx > prev.tx && m.rx == prev.rx && handshakeAge >= 180;
        state = unanswered ? "stalled" : "connected";
      } else if (!this._proc && !this._starting) {
        state = "down";
      }
    }
    return {
      available: true,
      exe: await IOUtils.exists(exePath()),
      configured: !!(info && info.ok),
      name: Services.prefs.getStringPref(PREF_NAME, ""),
      endpoint: info && info.ok ? info.endpoint : "",
      dns: !!(info && info.dns),
      enabled: on,
      state,
      handshakeAge,
      error: this._lastError,
    };
  },

  async setEnabled(on) {
    if (!isPrivate()) {
      return this.status();
    }
    if (on && !(await this._readConf())) {
      throw new Error("noconfig");
    }
    Services.prefs.setBoolPref(PREF_ON, !!on);
    this._applyProxy(!!on);
    if (on) {
      this._restarts = [];
      await this._start();
    } else {
      this._stop();
    }
    Services.obs.notifyObservers(null, TOPIC);
    return this.status();
  },

  // text = Inhalt der .conf, name = Dateiname ohne Pfad (nur zur Anzeige)
  async importConfig(text, name) {
    if (!isPrivate()) {
      throw new Error("unavailable");
    }
    const info = inspectConfig(text);
    if (!info.ok) {
      throw new Error(info.error);
    }
    await IOUtils.makeDirectory(vpnDir(), { permissions: 0o700 });
    await IOUtils.writeUTF8(PathUtils.join(vpnDir(), "wg.conf"), text, {
      tmpPath: PathUtils.join(vpnDir(), "wg.conf.tmp"),
    });
    const label = String(name || "")
      .replace(/^.*[\\/]/, "")
      .replace(/\.conf$/i, "")
      .slice(0, 80);
    Services.prefs.setStringPref(PREF_NAME, label);
    this._lastError = "";
    if (Services.prefs.getBoolPref(PREF_ON, false)) {
      this._stop();
      this._restarts = [];
      await this._start();
    }
    Services.obs.notifyObservers(null, TOPIC);
    return this.status();
  },

  async removeConfig() {
    await this.setEnabled(false);
    await IOUtils.remove(vpnDir(), { recursive: true, ignoreAbsent: true });
    Services.prefs.clearUserPref(PREF_NAME);
    this._lastError = "";
    Services.obs.notifyObservers(null, TOPIC);
    return this.status();
  },

  async _readConf() {
    try {
      return await IOUtils.readUTF8(PathUtils.join(vpnDir(), "wg.conf"));
    } catch {
      return null;
    }
  },

  _applyProxy(on) {
    if (on) {
      let saved = null;
      try {
        saved = JSON.parse(Services.prefs.getStringPref(PREF_SAVED, "null"));
      } catch {}
      const fresh = !saved || typeof saved != "object";
      if (fresh) {
        saved = {};
      }
      let changed = fresh;
      for (const k of Object.keys(PROXY_PREFS)) {
        // auch Werte, die eine aeltere Version noch nicht gesichert hat
        if (fresh || !(k in saved)) {
          saved[k] = Services.prefs.prefHasUserValue(k) ? readPref(k) : null;
          changed = true;
        }
      }
      if (changed) {
        Services.prefs.setStringPref(PREF_SAVED, JSON.stringify(saved));
      }
      for (const [k, v] of Object.entries(PROXY_PREFS)) {
        writePref(k, v);
      }
      return;
    }
    // Nichts gesichert heisst: das VPN hat die Werte nie gesetzt. Dann bleiben eigene Proxy-Einstellungen stehen.
    if (!Services.prefs.prefHasUserValue(PREF_SAVED)) {
      return;
    }
    let saved = {};
    try {
      saved = JSON.parse(Services.prefs.getStringPref(PREF_SAVED, "{}")) || {};
    } catch {}
    for (const k of Object.keys(PROXY_PREFS)) {
      if (saved[k] == null) {
        Services.prefs.clearUserPref(k);
      } else {
        writePref(k, saved[k]);
      }
    }
    Services.prefs.clearUserPref(PREF_SAVED);
  },

  async _start() {
    if (this._starting) {
      // ein abgebrochener Start laeuft noch aus: abwarten, sonst startet danach niemand mehr
      await this._starting.catch(() => {});
    }
    if (this._proc || this._starting) {
      return this._starting;
    }
    const gen = this._gen;
    this._starting = (async () => {
      const exe = exePath();
      if (!(await IOUtils.exists(exe))) {
        this._lastError = "noexe";
        return;
      }
      await this._killOrphan();
      const conf = PathUtils.join(vpnDir(), "wg.conf");
      const wp = PathUtils.join(vpnDir(), "wireproxy.conf");
      await IOUtils.writeUTF8(
        wp,
        `WGConfig = ${conf}\n\n[Socks5]\nBindAddress = 127.0.0.1:${SOCKS_PORT}\n`
      );
      const proc = await lazy.Subprocess.call({
        command: exe,
        arguments: ["-s", "-c", wp, "-i", "127.0.0.1:" + INFO_PORT],
        stderr: "stdout",
      });
      if (gen !== this._gen) {
        // inzwischen ausgeschaltet oder Profil gewechselt: diesen Prozess nicht weiterlaufen lassen
        this._drain(proc);
        try {
          proc.kill();
        } catch {}
        return;
      }
      this._proc = proc;
      this._lastError = "";
      await IOUtils.writeUTF8(this._pidFile(), String(proc.pid)).catch(
        () => {}
      );
      this._drain(proc);
      proc.wait().then(({ exitCode }) => {
        if (this._proc !== proc) {
          return;
        }
        this._proc = null;
        this._lastError = "exit";
        this._scheduleRestart(exitCode);
      });
    })().finally(() => {
      this._starting = null;
    });
    return this._starting;
  },

  _pidFile() {
    return PathUtils.join(vpnDir(), "wireproxy.pid");
  },

  // Nach einem Absturz laeuft wireproxy weiter und haelt die Ports: alten Prozess ueber seine PID beenden.
  async _killOrphan() {
    let pid = 0;
    try {
      pid = parseInt(await IOUtils.readUTF8(this._pidFile()), 10);
    } catch {
      return;
    }
    await IOUtils.remove(this._pidFile(), { ignoreAbsent: true });
    if (!(pid > 0) || lazy.AppConstants.platform != "win") {
      return;
    }
    try {
      const taskkill = PathUtils.join(
        Services.dirsvc.get("SysD", Ci.nsIFile).path,
        "taskkill.exe"
      );
      const p = await lazy.Subprocess.call({
        command: taskkill,
        arguments: ["/F", "/PID", String(pid), "/FI", "IMAGENAME eq wireproxy.exe"],
        stderr: "stdout",
      });
      this._drain(p);
      await p.wait();
    } catch {}
  },

  // Ausgabe lesen und verwerfen, sonst blockiert wireproxy bei vollem Puffer. Nichts davon wird geloggt.
  async _drain(proc) {
    try {
      while (await proc.stdout.readString()) {}
    } catch {}
  },

  _scheduleRestart() {
    if (!Services.prefs.getBoolPref(PREF_ON, false)) {
      return;
    }
    const now = Date.now();
    this._restarts = this._restarts.filter(t => now - t < 120000);
    this._restarts.push(now);
    Services.obs.notifyObservers(null, TOPIC);
    clearTimeout(this._retryTimer);
    this._retryTimer = setTimeout(
      () => this._start().catch(() => {}),
      Math.min(30000, 2000 * this._restarts.length)
    );
  },

  _stop() {
    this._gen++;
    clearTimeout(this._retryTimer);
    const p = this._proc;
    this._proc = null;
    if (p) {
      try {
        p.kill();
      } catch {}
    }
    IOUtils.remove(this._pidFile(), { ignoreAbsent: true }).catch(() => {});
  },

  // Nur der Zeitpunkt des letzten Handshakes wird gelesen, der Rest der Antwort (enthaelt Schluessel) verworfen.
  async _metrics() {
    if (!this._proc) {
      return null;
    }
    try {
      const ctl = new AbortController();
      const t = setTimeout(() => ctl.abort(), 1500);
      const r = await fetch(`http://127.0.0.1:${INFO_PORT}/metrics`, {
        signal: ctl.signal,
        cache: "no-store",
      });
      const body = await r.text();
      clearTimeout(t);
      const sum = key =>
        [...body.matchAll(new RegExp(`^${key}=(\\d+)$`, "gm"))].reduce(
          (acc, x) => acc + Number(x[1]),
          0
        );
      let best = 0;
      for (const m of body.matchAll(/^last_handshake_time_sec=(\d+)$/gm)) {
        best = Math.max(best, Number(m[1]));
      }
      return { handshake: best, tx: sum("tx_bytes"), rx: sum("rx_bytes") };
    } catch {
      return null;
    }
  },
};
