/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Lunera: Schalter "Tracker blockieren" fuer das mitgelieferte uBlock Origin. Er waehlt dort die beiden
// Tracker-Listen an oder ab, alles andere bleibt, wie es dort eingestellt ist. Laeuft uBlock Origin gerade
// nicht, merkt sich der Pref die Wahl bis zum naechsten Start der Erweiterung.

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  AddonManager: "resource://gre/modules/AddonManager.sys.mjs",
  clearTimeout: "resource://gre/modules/Timer.sys.mjs",
  setTimeout: "resource://gre/modules/Timer.sys.mjs",
});

const ID = "uBlock0@raymondhill.net";
const PENDING = "lunera.trackers.pending";
const LEVEL = "lumen.privacy.tracking";
const ADOPTED = "lunera.trackers.adopted";
const LISTS = ["easyprivacy", "ublock-privacy"];
const SCRIPT = "chrome://browser/content/lunera-ubo.js";
const MESSAGE = "Lunera:TrackerLists";

export const LuneraTrackers = {
  _inited: false,
  _busy: null,
  _n: 0,

  init() {
    if (this._inited) {
      return;
    }
    this._inited = true;
    // Bis 0.9.3 galt der Schalter nur fuer den Browser selbst. Wer ihn dort ausgeschaltet hat, bekommt
    // einmalig auch die Listen in uBlock Origin abgewaehlt.
    if (!Services.prefs.getBoolPref(ADOPTED, false)) {
      if (
        Services.prefs.getStringPref(LEVEL, "strict") == "none" &&
        !Services.prefs.getStringPref(PENDING, "")
      ) {
        Services.prefs.setStringPref(PENDING, "off");
      }
      Services.prefs.setBoolPref(ADOPTED, true);
    }
    lazy.AddonManager.addAddonListener({
      onEnabled: a => a.id == ID && this.apply(),
      onInstalled: a => a.id == ID && this.apply(),
      // Neu installiert kommt uBlock Origin mit den Tracker-Listen zurueck
      onUninstalled: a => {
        if (a.id == ID && Services.prefs.getStringPref(LEVEL, "strict") == "none") {
          Services.prefs.setStringPref(PENDING, "off");
        }
      },
    });
    this.apply();
  },

  set(on) {
    Services.prefs.setStringPref(PENDING, on ? "on" : "off");
    return this.apply();
  },

  apply() {
    this._busy ??= this._apply()
      .catch(console.error)
      .finally(() => (this._busy = null));
    return this._busy;
  },

  async _apply() {
    let want;
    let misses = 0;
    while ((want = Services.prefs.getStringPref(PENDING, ""))) {
      const mm = await this._background();
      if (!mm) {
        return;
      }
      if (!(await this._send(mm, want == "on"))) {
        // Beim Start laedt uBlock Origin gerade erst oder noch einmal neu
        if (++misses >= 15) {
          return;
        }
        await new Promise(r => lazy.setTimeout(r, 2000));
        continue;
      }
      if (Services.prefs.getStringPref(PENDING, "") == want) {
        Services.prefs.clearUserPref(PENDING);
      }
    }
  },

  async _background() {
    for (let i = 0; i < 120; i++) {
      const ext = WebExtensionPolicy.getByID(ID)?.extension;
      for (const view of ext?.views || []) {
        if (view.viewType == "background" && view.xulBrowser?.messageManager) {
          return view.xulBrowser.messageManager;
        }
      }
      const addon = await lazy.AddonManager.getAddonByID(ID);
      if (!addon?.isActive) {
        return null;
      }
      await new Promise(r => lazy.setTimeout(r, 500));
    }
    return null;
  },

  _send(mm, on) {
    return new Promise(resolve => {
      const id = ++this._n;
      const end = ok => {
        lazy.clearTimeout(timer);
        Services.obs.removeObserver(closed, "message-manager-close");
        mm.removeMessageListener(MESSAGE, got);
        resolve(ok);
      };
      const got = m => m.data.id == id && end(m.data.ok);
      const closed = subject => subject === mm && end(false);
      Services.obs.addObserver(closed, "message-manager-close");
      mm.addMessageListener(MESSAGE, got);
      mm.loadFrameScript(SCRIPT, false);
      mm.sendAsyncMessage(MESSAGE, { id, on, lists: LISTS });
      const timer = lazy.setTimeout(() => end(false), 90000);
    });
  },
};
