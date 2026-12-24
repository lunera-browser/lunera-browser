/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */
"use strict";

// Lunera Schutz: Bruecke zwischen der Erweiterung und Lunera selbst (laeuft im Hauptprozess).
// Die Einstellungen liegen in den Prefs lumen.shield.* (Vorgaben in defaults/pref/lumen-shield.js), damit die
// Einstellungsseite sie wie alle anderen Lunera Einstellungen lesen und schreiben kann. Die Einstellungsseite
// fragt Daten der Erweiterung (Schutzbericht, Datei speichern) ueber das Thema "lumen-shield-request" an.

/* global ExtensionAPI, Services, ChromeUtils */

const { ExtensionCommon } = ChromeUtils.importESModule(
  "resource://gre/modules/ExtensionCommon.sys.mjs"
);

const PREFIX = "lumen.shield.";
const BOOLS = ["ads", "trackers", "yt", "cosmetic", "auto"];
const JSONS = ["sites", "autoSites"];
const MODES = ["off", "mild", "normal", "strict"];

function readJson(name) {
  try {
    const v = JSON.parse(Services.prefs.getStringPref(PREFIX + name, "{}"));
    return v && typeof v === "object" && !Array.isArray(v) ? v : {};
  } catch (e) {
    return {};
  }
}

function readPrefs() {
  const out = {
    enabled: Services.prefs.getBoolPref("lumen.adblock.enabled", true),
    engine: Services.prefs.getStringPref("lumen.adblock.engine", "lumen"),
    mode: Services.prefs.getStringPref(PREFIX + "mode", "normal"),
  };
  if (!MODES.includes(out.mode)) {
    out.mode = "normal";
  }
  for (const k of BOOLS) {
    out[k] = Services.prefs.getBoolPref(PREFIX + k, true);
  }
  for (const k of JSONS) {
    out[k] = readJson(k);
  }
  return out;
}

function writePrefs(values) {
  if (!values || typeof values !== "object") {
    return;
  }
  if (MODES.includes(values.mode)) {
    Services.prefs.setStringPref(PREFIX + "mode", values.mode);
  }
  for (const k of BOOLS) {
    if (typeof values[k] === "boolean") {
      Services.prefs.setBoolPref(PREFIX + k, values[k]);
    }
  }
  for (const k of JSONS) {
    if (values[k] && typeof values[k] === "object") {
      Services.prefs.setStringPref(PREFIX + k, JSON.stringify(values[k]));
    }
  }
}

this.lumenShieldHost = class extends ExtensionAPI {
  getAPI(context) {
    return {
      lumenShieldHost: {
        async getPrefs() {
          return readPrefs();
        },
        async setPrefs(values) {
          writePrefs(values);
        },
        async openSettings() {
          const win = Services.wm.getMostRecentWindow("navigator:browser");
          // Lumens Einstellungsseite (Bereich "Werbeblocker"); sonst die normalen Einstellungen
          if (win && win.gLumenAppMenu && typeof win.gLumenAppMenu.openSettings === "function") {
            win.gLumenAppMenu.openSettings();
          } else if (win && typeof win.openPreferences === "function") {
            win.openPreferences();
          }
        },
        onPrefsChanged: new ExtensionCommon.EventManager({
          context,
          name: "lumenShieldHost.onPrefsChanged",
          register: fire => {
            // mehrere Prefs auf einmal (z. B. sites und autoSites) loesen nur eine Meldung aus
            let queued = false;
            const obs = {
              observe: () => {
                if (queued) {
                  return;
                }
                queued = true;
                Services.tm.dispatchToMainThread(() => {
                  queued = false;
                  fire.async();
                });
              },
            };
            Services.prefs.addObserver(PREFIX, obs);
            Services.prefs.addObserver("lumen.adblock.", obs);
            return () => {
              Services.prefs.removeObserver(PREFIX, obs);
              Services.prefs.removeObserver("lumen.adblock.", obs);
            };
          },
        }).api(),
        onRequest: new ExtensionCommon.EventManager({
          context,
          name: "lumenShieldHost.onRequest",
          register: fire => {
            const obs = {
              observe: subject => {
                const m = subject && subject.wrappedJSObject;
                if (!m || m.handled || typeof m.resolve !== "function") {
                  return;
                }
                m.handled = true;
                let data = null;
                try {
                  data = m.data == null ? null : JSON.parse(JSON.stringify(m.data));
                } catch (e) {}
                fire
                  .async(String(m.kind || ""), data)
                  .then(
                    v => m.resolve(v === undefined ? null : JSON.parse(JSON.stringify(v))),
                    e => m.reject(String((e && e.message) || e))
                  );
              },
            };
            Services.obs.addObserver(obs, "lumen-shield-request");
            return () => Services.obs.removeObserver(obs, "lumen-shield-request");
          },
        }).api(),
      },
    };
  }
};
