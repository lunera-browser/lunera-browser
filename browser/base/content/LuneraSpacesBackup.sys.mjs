/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Zweitschrift der Spaces im Profil (lumen-spaces.json). Geht die Einstellungsdatei verloren, etwa durch einen
// Stromausfall, kommen die Spaces daraus zurueck. Die Tabs tragen die Kennung ihres Space selbst.

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  AsyncShutdown: "resource://gre/modules/AsyncShutdown.sys.mjs",
  DeferredTask: "resource://gre/modules/DeferredTask.sys.mjs",
});

const LIST = "lumen.spaces";
const SETTINGS = "lumen.spacesettings";
const CURRENT = "lumen.space.current";
const MARK = "lumen.spaces.backup";

const parse = text => {
  try {
    return JSON.parse(text);
  } catch (e) {
    return null;
  }
};

export const LuneraSpacesBackup = {
  _started: null,

  get path() {
    return PathUtils.join(PathUtils.profileDir, "lumen-spaces.json");
  },

  // Liefert true, wenn Spaces zurueckgeholt wurden
  start() {
    return (this._started ??= this._start());
  },

  async _start() {
    const { prefs } = Services;
    const list = parse(prefs.getStringPref(LIST, "[]"));
    let restored = false;
    // Die Marke steht in derselben Einstellungsdatei: fehlt sie, ist die Datei neu. Sonst wurden die Spaces geloescht.
    if (!Array.isArray(list) || (!list.length && !prefs.getBoolPref(MARK, false))) {
      restored = await this._restore();
    }
    const task = new lazy.DeferredTask(() => this._save().catch(console.error), 1000);
    const arm = () => task.arm();
    for (const p of [LIST, SETTINGS]) {
      prefs.addObserver(p, arm);
    }
    lazy.AsyncShutdown.profileBeforeChange.addBlocker("Lunera Spaces: Zweitschrift", () => {
      for (const p of [LIST, SETTINGS]) {
        prefs.removeObserver(p, arm);
      }
      return task.finalize();
    });
    arm();
    return restored;
  },

  async _restore() {
    const data = await IOUtils.readJSON(this.path).catch(() => null);
    if (!Array.isArray(data?.list) || !data.list.length) {
      return false;
    }
    const { prefs } = Services;
    if (data.settings && typeof data.settings == "object") {
      prefs.setStringPref(SETTINGS, JSON.stringify(data.settings));
    }
    if (typeof data.current == "string") {
      prefs.setStringPref(CURRENT, data.current);
    }
    prefs.setStringPref(LIST, JSON.stringify(data.list));
    return true;
  },

  async _save() {
    const { prefs } = Services;
    const list = parse(prefs.getStringPref(LIST, "[]"));
    if (!Array.isArray(list)) {
      return;
    }
    if (list.length) {
      await IOUtils.writeJSON(
        this.path,
        { list, settings: parse(prefs.getStringPref(SETTINGS, "{}")), current: prefs.getStringPref(CURRENT, "") },
        { tmpPath: this.path + ".tmp", flush: true }
      );
    } else {
      await IOUtils.remove(this.path, { ignoreAbsent: true });
    }
    prefs.setBoolPref(MARK, true);
  },
};
