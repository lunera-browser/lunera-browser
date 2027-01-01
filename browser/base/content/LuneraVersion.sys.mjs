/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at https://mozilla.org/MPL/2.0/. */

// Mac und Linux haben keinen eingebauten Updater: einmal am Tag bei Lunera nach der neuesten Version fragen
// und darauf hinweisen. Geladen und installiert wird nur von Hand.

import { AppConstants } from "resource://gre/modules/AppConstants.sys.mjs";
import {
  clearTimeout,
  setInterval,
  setTimeout,
} from "resource://gre/modules/Timer.sys.mjs";

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  AppMenuNotifications: "resource://gre/modules/AppMenuNotifications.sys.mjs",
});

const PAGE = "https://lunera.lu/#download";
const NOTE = "update-manual";
const DAY = 24 * 60 * 60;
const TIMEOUT_MS = 15000;
const now = () => Math.floor(Date.now() / 1000);

export const LuneraVersion = {
  state: "idle",
  _listeners: new Set(),
  _running: null,

  get used() {
    return !AppConstants.MOZ_UPDATER;
  },

  get allowed() {
    return this.used && Services.policies?.isAllowed("appUpdate") !== false;
  },

  // Neueste bekannte Version, falls sie neuer ist als diese hier
  get newer() {
    const latest = Services.prefs.getStringPref("lunera.update.latest", "");
    const own = Services.prefs.getStringPref("lunera.version", "");
    return latest && own && Services.vc.compare(latest, own) > 0 ? latest : "";
  },

  start() {
    if (!this.allowed) {
      return;
    }
    if (this.newer) {
      this._set("available");
    }
    const due = () => {
      const since = now() - Services.prefs.getIntPref("lunera.update.lastCheck", 0);
      if (Services.prefs.getBoolPref("lunera.update.check", true) && (since < 0 || since >= DAY)) {
        this.check();
      }
    };
    setTimeout(due, 60 * 1000);
    setInterval(due, 60 * 60 * 1000);
  },

  check() {
    if (!this.allowed) {
      this._set("off");
      return Promise.resolve();
    }
    this._running ??= this._check().finally(() => {
      this._running = null;
    });
    return this._running;
  },

  async _check() {
    this._set("checking");
    const abort = new AbortController();
    const timer = setTimeout(() => abort.abort(), TIMEOUT_MS);
    try {
      const os = AppConstants.platform == "macosx" ? "mac" : "linux";
      const url = Services.prefs.getStringPref("lunera.update.url").replace("%OS%", os);
      const answer = await fetch(url, {
        credentials: "omit",
        cache: "no-store",
        redirect: "error",
        signal: abort.signal,
      });
      if (!answer.ok) {
        throw new Error("HTTP " + answer.status);
      }
      const { version } = await answer.json();
      if (!/^\d{1,4}(\.\d{1,4}){1,3}$/.test(version)) {
        throw new Error("Antwort ohne Version");
      }
      Services.prefs.setStringPref("lunera.update.latest", version);
      Services.prefs.setIntPref("lunera.update.lastCheck", now());
      this._set(this.newer ? "available" : "current");
    } catch (e) {
      console.warn("Lunera: Suche nach neuer Version", e);
      this._set(this.newer ? "available" : "error");
    } finally {
      clearTimeout(timer);
    }
  },

  openPage(win) {
    win.openTrustedLinkIn(PAGE, "tab");
  },

  _set(state) {
    this.state = state;
    if (state == "available") {
      lazy.AppMenuNotifications.showNotification(
        NOTE,
        { callback: win => this.openPage(win), dismiss: false },
        null,
        { dismissed: true }
      );
    } else if (state == "current") {
      lazy.AppMenuNotifications.removeNotification(NOTE);
    }
    for (const f of this._listeners) {
      try {
        f(state);
      } catch (e) {
        console.error(e);
      }
    }
  },

  onChange(f) {
    this._listeners.add(f);
    return () => this._listeners.delete(f);
  },
};
