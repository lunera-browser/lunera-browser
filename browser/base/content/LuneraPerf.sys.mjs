/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Lunera: Tabs schlafen legen (lunera.tabsleep.*) und Zustand der Verbindung
// fuer das Vorladen von Links (lunera.preload.*, ab Werk aus).
// Dazu "Speicher sparen" (lumen.perf.saveMem, ab Werk an): wird Lunera eine Weile nicht benutzt,
// geben alle Prozesse ungenutzten Speicher frei. Es wird nichts entladen und kein Tab neu geladen.

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  Downloads: "resource://gre/modules/Downloads.sys.mjs",
  PrivateBrowsingUtils: "resource://gre/modules/PrivateBrowsingUtils.sys.mjs",
  SessionStore: "resource:///modules/sessionstore/SessionStore.sys.mjs",
  clearInterval: "resource://gre/modules/Timer.sys.mjs",
  clearTimeout: "resource://gre/modules/Timer.sys.mjs",
  setInterval: "resource://gre/modules/Timer.sys.mjs",
  setTimeout: "resource://gre/modules/Timer.sys.mjs",
  webrtcUI: "resource:///modules/webrtcUI.sys.mjs",
});

const PREF_ON = "lunera.tabsleep.enabled";
const PREF_MIN = "lunera.tabsleep.minutes";
const PREF_KEEP = "lunera.tabsleep.keepMinutes";
const PREF_FREED = "lunera.tabsleep.freedMB";
const PREF_METERED = "lunera.preload.metered";
const PREF_SAVE = "lumen.perf.saveMem";
const CHECK_MS = 60000;
const TRIM_AWAY_MS = 180000;
const TRIM_IDLE_S = 300;
const TRIM_GAP_MS = 600000;
const SETTLE_MS = 8000;

function hasFormData(state) {
  if (!state || typeof state != "object") {
    return false;
  }
  const fd = state.formdata;
  if (fd && typeof fd == "object") {
    if (
      (fd.id && Object.keys(fd.id).length) ||
      (fd.xpath && Object.keys(fd.xpath).length) ||
      fd.innerHTML
    ) {
      return true;
    }
    if (Array.isArray(fd.children) && fd.children.some(c => hasFormData({ formdata: c }))) {
      return true;
    }
  }
  return false;
}

export const LuneraPerf = {
  _inited: false,
  _timer: 0,
  _busy: false,
  _trimTimer: 0,
  _trimmedAt: 0,

  init() {
    if (this._inited) {
      return;
    }
    this._inited = true;
    // Wer "Speicher sparen" frueher ausgeschaltet hat, bekommt den Tab-Schlaf nicht ungefragt
    if (
      !Services.prefs.getBoolPref(PREF_SAVE, true) &&
      !Services.prefs.prefHasUserValue(PREF_ON)
    ) {
      Services.prefs.setBoolPref(PREF_ON, false);
    }
    // 15 und 60 Minuten gibt es nicht mehr
    for (const pref of [PREF_MIN, PREF_KEEP]) {
      const min = Services.prefs.getIntPref(pref, 0);
      if (min > 0 && min != 30 && min != 120) {
        Services.prefs.setIntPref(pref, min < 60 ? 30 : 120);
      }
    }
    Services.prefs.addObserver(PREF_ON, () => this._arm());
    Services.obs.addObserver(() => this._updateMetered(), "network:link-type-changed");
    this._updateMetered();
    this._arm();
    Cc["@mozilla.org/widget/useridleservice;1"]
      .getService(Ci.nsIUserIdleService)
      .addIdleObserver((subject, topic) => {
        if (topic == "idle") {
          this.trim();
        }
      }, TRIM_IDLE_S);
  },

  // Ein minimiertes Fenster kann fuer den Fokusdienst weiter das aktive sein
  inUse() {
    const win = Services.focus.activeWindow;
    return !!win && win.windowState != win.STATE_MINIMIZED;
  },

  // Fenster verliert oder bekommt den Fokus oder wird minimiert (browser-init.js)
  windowActive(active) {
    lazy.clearTimeout(this._trimTimer);
    this._trimTimer = active
      ? 0
      : lazy.setTimeout(() => {
          this._trimTimer = 0;
          if (!this.inUse()) {
            this.trim();
          }
        }, TRIM_AWAY_MS);
  },

  // Das Aufraeumen haelt jeden Prozess kurz an: nie, solange etwas laeuft, das man sieht oder hoert.
  _mediaActive() {
    for (const win of Services.wm.getEnumerator("navigator:browser")) {
      for (const tab of win.gBrowser?.tabs || []) {
        if (!tab.linkedPanel) {
          continue;
        }
        const browser = tab.linkedBrowser;
        if (
          tab.soundPlaying ||
          tab.pictureinpicture ||
          browser.browsingContext?.mediaController?.isPlaying ||
          lazy.webrtcUI.browserHasStreams(browser) ||
          browser.browsingContext?.currentWindowGlobal?.hasActivePeerConnections()
        ) {
          return true;
        }
      }
    }
    return false;
  },

  trim() {
    if (
      !Services.prefs.getBoolPref(PREF_SAVE, true) ||
      Date.now() - this._trimmedAt < TRIM_GAP_MS ||
      this._mediaActive()
    ) {
      return false;
    }
    this._trimmedAt = Date.now();
    Services.obs.notifyObservers(null, "memory-pressure", "heap-minimize");
    return true;
  },

  _arm() {
    lazy.clearInterval(this._timer);
    this._timer = 0;
    if (Services.prefs.getBoolPref(PREF_ON, false)) {
      this._timer = lazy.setInterval(() => this.check().catch(console.error), CHECK_MS);
    }
  },

  _updateMetered() {
    let metered = false;
    try {
      const svc = Cc["@mozilla.org/network/network-link-service;1"].getService(
        Ci.nsINetworkLinkService
      );
      metered = [svc.LINK_TYPE_WIMAX, svc.LINK_TYPE_MOBILE].includes(svc.linkType);
    } catch (e) {
      metered = false;
    }
    if (Services.prefs.getBoolPref(PREF_METERED, false) != metered) {
      Services.prefs.setBoolPref(PREF_METERED, metered);
    }
  },

  // Angeheftete Tabs, Tabs mit Ton, Video, Anruf oder Eingaben in Formularen und private Tabs bleiben wach.
  maySleep(tab, limit) {
    if (
      !tab.linkedPanel ||
      tab.selected ||
      tab.pinned ||
      tab.undiscardable ||
      tab.soundPlaying ||
      tab.pictureinpicture ||
      tab.hasAttribute("busy") ||
      tab.lastAccessed > limit
    ) {
      return false;
    }
    const browser = tab.linkedBrowser;
    if (!browser?.isConnected || !browser.isRemoteBrowser) {
      return false;
    }
    try {
      const bc = browser.browsingContext;
      if (
        bc?.mediaController?.isActive ||
        lazy.webrtcUI.browserHasStreams(browser) ||
        bc?.currentWindowGlobal?.hasActivePeerConnections()
      ) {
        return false;
      }
      if (hasFormData(JSON.parse(lazy.SessionStore.getTabState(tab)))) {
        return false;
      }
    } catch (e) {
      return false;
    }
    return true;
  },

  async _memory() {
    const info = await ChromeUtils.requestProcInfo();
    return info.children.reduce((sum, c) => sum + c.memory, info.memory);
  },

  async check() {
    if (this._busy || !Services.prefs.getBoolPref(PREF_ON, false)) {
      return 0;
    }
    const minutes = Math.max(1, Math.min(720, Services.prefs.getIntPref(PREF_MIN, 30)));
    const limit = Date.now() - minutes * 60000;
    const found = [];
    for (const win of Services.wm.getEnumerator("navigator:browser")) {
      if (win.closed || !win.gBrowser || lazy.PrivateBrowsingUtils.isWindowPrivate(win)) {
        continue;
      }
      for (const tab of win.gBrowser.tabs) {
        if (this.maySleep(tab, limit)) {
          found.push([win.gBrowser, tab]);
        }
      }
    }
    if (!found.length) {
      return 0;
    }
    this._busy = true;
    try {
      const list = await lazy.Downloads.getList(lazy.Downloads.ALL);
      if ((await list.getAll()).some(d => !d.stopped)) {
        return 0;
      }
      const before = await this._memory();
      let count = 0;
      for (const [gBrowser, tab] of found) {
        try {
          if (tab.isConnected && !tab.selected && gBrowser.discardBrowser(tab)) {
            tab.toggleAttribute("discarded", true);
            count++;
          }
        } catch (e) {
          console.error(e);
        }
      }
      if (count) {
        await new Promise(r => lazy.setTimeout(r, SETTLE_MS));
        const freed = Math.round((before - (await this._memory())) / 1048576);
        if (freed > 0) {
          Services.prefs.setIntPref(
            PREF_FREED,
            Math.min(2000000000, Services.prefs.getIntPref(PREF_FREED, 0) + freed)
          );
        }
      }
      return count;
    } finally {
      this._busy = false;
    }
  },
};
