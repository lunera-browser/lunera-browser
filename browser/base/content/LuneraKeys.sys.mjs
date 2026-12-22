/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { AppConstants } from "resource://gre/modules/AppConstants.sys.mjs";

// Kuerzel, die Lunera selbst abfaengt (alle anderen stehen als <key> in browser-sets.inc.xhtml).
// Ctrl steht auf dem Mac fuer ⌘, Control fuer ⌃. {n} ist die Nummer des Space.
const MAC = AppConstants.platform == "macosx";

export const LuneraKeys = {
  KEYS: MAC
    ? { spotlight: "Ctrl+Shift+K", space: "Control+Ctrl+{n}", spacePrev: "Control+Ctrl+Left", spaceNext: "Control+Ctrl+Right" }
    : { spotlight: "Ctrl+Q", space: "Ctrl+Alt+{n}", spacePrev: "Ctrl+Alt+Left", spaceNext: "Ctrl+Alt+Right" },

  mods(e, id) {
    const m = this.KEYS[id].split("+").slice(0, -1);
    return (
      e.metaKey == (MAC && m.includes("Ctrl")) &&
      e.ctrlKey == m.includes(MAC ? "Control" : "Ctrl") &&
      e.altKey == m.includes("Alt") &&
      e.shiftKey == m.includes("Shift") &&
      (MAC || !m.includes("Alt") || !e.getModifierState("AltGraph"))
    );
  },

  isSpotlight(e) {
    return this.mods(e, "spotlight") && e.key.toLowerCase() == this.KEYS.spotlight.at(-1).toLowerCase();
  },

  // Zum Ziehen des Fensters: ⌘, weil ⌃-Klick auf dem Mac der Rechtsklick ist
  dragKey(e) {
    return MAC ? e.metaKey && !e.ctrlKey : e.ctrlKey;
  },

  // Mac-Zeichen in der ueblichen Reihenfolge
  label(id) {
    const parts = this.KEYS[id].split("+");
    const SIGNS = [["Control", "⌃"], ["Alt", "⌥"], ["Shift", "⇧"], ["Ctrl", "⌘"]];
    return SIGNS.filter(([m]) => parts.includes(m)).map(s => s[1]).join("") + parts.at(-1);
  },

  // <key> eines Fensters als Kombination in derselben Schreibweise; null, wenn es keine Taste hat
  ofElement(key) {
    const code = key?.getAttribute("keycode");
    const char = key?.getAttribute("key");
    if (!code && !char) {
      return null;
    }
    const NAMES = { VK_BACK: "Backspace", VK_RETURN: "Enter", VK_PAGE_UP: "PageUp", VK_PAGE_DOWN: "PageDown", "+": "Plus", "-": "Minus", ",": "Comma", ".": "Period" };
    const MODS = { accel: "Ctrl", meta: MAC ? "Ctrl" : "Meta", control: MAC ? "Control" : "Ctrl", alt: "Alt", shift: "Shift" };
    const name = code || char.toUpperCase();
    const mods = (key.getAttribute("modifiers") || "").split(/[\s,]+/).filter(Boolean).map(m => MODS[m] || m);
    return [...mods, NAMES[name] || name.replace(/^VK_(.)(.*)$/, (_, a, b) => a + b.toLowerCase())].join("+");
  },
};
