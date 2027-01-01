/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Lunera: Das Fenster, das Windows beim Start sofort zeigt, zeichnet mozglue (PreXULSkeletonUI.cpp),
// bevor es Designs gibt. Hier werden Farben und Aufteilung des letzten Fensters dafuer abgelegt.
// Gespeichert werden nur Farbwerte und Masse, keine Titel und keine Adressen.

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  WindowsRegistry: "resource://gre/modules/WindowsRegistry.sys.mjs",
  PrivateBrowsingUtils: "resource://gre/modules/PrivateBrowsingUtils.sys.mjs",
  clearTimeout: "resource://gre/modules/Timer.sys.mjs",
  setTimeout: "resource://gre/modules/Timer.sys.mjs",
});

const KEY = "Software\\Lumen\\Lumen\\PreXULSkeletonUISettings";
const SAMPLES = 16;
const WAIT_MS = 4000;
const BRANCHES = ["lumen.design.", "lumen.urlbar.", "sidebar.", "browser.theme.", "browser.uidensity"];
const PRIVATE = "browser.privatebrowsing.autostart";

const rgb = ([r, g, b]) => (r << 16) | (g << 8) | b;

function parse(win, color, under) {
  const c = win.InspectorUtils.colorToRGBA(color);
  if (!c) {
    return under;
  }
  return [c.r, c.g, c.b].map((v, i) => Math.round(v * c.a + under[i] * (1 - c.a)));
}

// skip: Bereich des Inhalts. Dort zaehlt der letzte Wert davor, Farben der Webseite gehoeren nicht hierher.
async function strip(win, x, y, width, height, skip = null) {
  const image = await win.browsingContext.currentWindowGlobal.drawSnapshot(
    new win.DOMRect(x, y, width, height),
    1,
    "rgb(0, 0, 0)"
  );
  const canvas = new win.OffscreenCanvas(image.width, image.height);
  const ctx = canvas.getContext("2d");
  ctx.drawImage(image, 0, 0);
  image.close();
  const { data } = ctx.getImageData(0, 0, canvas.width, canvas.height);
  const count = data.length / 4;
  const length = Math.max(canvas.width, canvas.height);
  const across = count / length;
  const down = canvas.height == length;
  const out = [];
  for (let i = 0; i < SAMPLES; i++) {
    const at = Math.round((i * (length - 1)) / (SAMPLES - 1));
    if (skip && at + 4 >= skip[0] && at - 4 < skip[1]) {
      out.push(out.at(-1) ?? null);
      continue;
    }
    const near = [];
    for (let l = Math.max(0, at - 4); l <= Math.min(length - 1, at + 4); l++) {
      for (let a = 0; a < across; a++) {
        const p = 4 * (down ? l * canvas.width + a : a * canvas.width + l);
        near.push([data[p], data[p + 1], data[p + 2]]);
      }
    }
    out.push([0, 1, 2].map(c => near.map(v => v[c]).sort((v, w) => v - w)[near.length >> 1]));
  }
  const first = out.find(v => v);
  return first && out.map(v => v ?? first);
}

export const LuneraStartWindow = {
  _timer: 0,
  _last: "",

  init(win) {
    if (!this._watching) {
      this._watching = true;
      for (const branch of BRANCHES) {
        Services.prefs.addObserver(branch, () => this.later());
      }
      Services.prefs.addObserver(PRIVATE, () => this.forget());
      if (Services.prefs.getBoolPref(PRIVATE, false)) {
        this.forget();
      }
    }
    if (win.toolbar.visible) {
      win.addEventListener("resize", () => this.later());
      for (const query of ["(prefers-color-scheme: dark)", "(forced-colors: active)"]) {
        win.matchMedia(query).addEventListener("change", () => this.later());
      }
      this.later();
    }
  },

  later() {
    lazy.clearTimeout(this._timer);
    this._timer = lazy.setTimeout(() => {
      const win = Services.wm.getMostRecentWindow("navigator:browser");
      if (win) {
        win.requestIdleCallback(() => this.save(win).catch(console.error));
      }
    }, WAIT_MS);
  },

  // Dieselben Stellen liest PreXULSkeletonUI.cpp, es vergleicht beide Werte.
  _system() {
    const read = (path, name) => lazy.WindowsRegistry.readRegKey(Ci.nsIWindowsRegKey.ROOT_KEY_CURRENT_USER, path, name);
    const light = read("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize", "AppsUseLightTheme");
    const contrast = parseInt(read("Control Panel\\Accessibility\\HighContrast", "Flags"), 10) & 1;
    return (light === 0 ? 1 : 0) | (contrast ? 2 : 0);
  },

  // Dauerhaft privat: nichts ablegen und nichts vom normalen Fenster zeigen.
  forget() {
    lazy.clearTimeout(this._timer);
    this._forgotten = true;
    const key = Cc["@mozilla.org/windows-registry-key;1"].createInstance(Ci.nsIWindowsRegKey);
    key.create(Ci.nsIWindowsRegKey.ROOT_KEY_CURRENT_USER, KEY, Ci.nsIWindowsRegKey.ACCESS_ALL);
    try {
      const name = Services.dirsvc.get("XREExeF", Ci.nsIFile).path + "|Look";
      if (this._isDefaultProfile() && key.hasValue(name)) {
        key.removeValue(name);
      }
    } finally {
      key.close();
    }
  },

  // Die Werte gelten je Programmordner, also nur fuer das Profil, das der naechste Start oeffnet.
  _isDefaultProfile() {
    if (Services.env.get("LUMEN_DATA_ROOT")) {
      return true;
    }
    const service = Cc["@mozilla.org/toolkit/profile-service;1"].getService(Ci.nsIToolkitProfileService);
    return !!service.currentProfile && service.currentProfile == service.defaultProfile;
  },

  async save(win) {
    if (
      this._forgotten ||
      win.closed ||
      win.fullScreen ||
      win.windowState == win.STATE_MINIMIZED ||
      !win.gBrowserInit?.delayedStartupFinished ||
      !win.toolbar.visible ||
      lazy.PrivateBrowsingUtils.isWindowPrivate(win) ||
      !this._isDefaultProfile()
    ) {
      return;
    }
    const doc = win.document;
    const { innerWidth: width, innerHeight: height } = win;
    const panels = doc.getElementById("tabbrowser-tabpanels");
    const box = win.gBrowser.selectedBrowser.closest(".browserContainer") ?? panels;
    const content = win.windowUtils.getBoundsWithoutFlushing(box);
    const bar = win.windowUtils.getBoundsWithoutFlushing(win.gURLBar.closest("#urlbar-container") ?? win.gURLBar);
    if (!content.width || !content.height) {
      return;
    }
    const column = await strip(win, 1, 0, 3, height, content.left < 4 ? [content.top, content.bottom] : null);
    const row = await strip(win, 0, 1, width, 3, content.top < 4 ? [content.left, content.right] : null);
    if (win.closed || !column || !row) {
      return;
    }
    const boxStyle = win.getComputedStyle(box);
    const field = doc.querySelector("#urlbar .urlbar-background");
    const fieldStyle = field && win.getComputedStyle(field);
    // Aufgeklappt reicht das Feld ueber die Vorschlaege, dann zaehlt nur seine normale Hoehe.
    const open = win.gURLBar.hasAttribute("breakout-extend");
    const shown = field && win.windowUtils.getBoundsWithoutFlushing(field);
    const barHeight = shown?.height && !open ? shown.height : 32;
    const barLeft = shown?.height && !open ? shown.left : bar.left;
    const barWidth = shown?.height && !open ? shown.width : bar.width;
    const barTop = shown?.height && !open ? shown.top : bar.top + (bar.height - barHeight) / 2;
    const barAt = column[Math.min(SAMPLES - 1, Math.round(((bar.top + bar.height / 2) / height) * (SAMPLES - 1)))];
    const dark = win.matchMedia("(prefers-color-scheme: dark)").matches;
    const px = v => Math.max(0, Math.round(v));
    const look = [
      1,
      dark ? 1 : 0,
      px(content.left),
      px(content.top),
      px(width - content.right),
      px(height - content.bottom),
      px(parseFloat(boxStyle.borderTopLeftRadius) || 0),
      px(parseFloat(boxStyle.borderTopRightRadius) || 0),
      rgb(parse(win, win.getComputedStyle(panels).backgroundColor, column[0])),
      px(barLeft),
      px(barTop),
      fieldStyle && barWidth >= 100 ? px(barWidth) : 0,
      px(barHeight),
      fieldStyle ? px(parseFloat(fieldStyle.borderTopLeftRadius) || 0) : 0,
      fieldStyle ? rgb(parse(win, fieldStyle.backgroundColor, barAt)) : 0,
      ...column.map(rgb),
      ...row.map(rgb),
      px(width),
      this._system(),
    ]
      .map(v => v.toString(16))
      .join(" ");
    if (look != this._last) {
      this._write(win, look);
      this._last = look;
    }
  },

  _write(win, look) {
    const key = Cc["@mozilla.org/windows-registry-key;1"].createInstance(Ci.nsIWindowsRegKey);
    const exe = Services.dirsvc.get("XREExeF", Ci.nsIFile).path;
    key.create(Ci.nsIWindowsRegKey.ROOT_KEY_CURRENT_USER, KEY, Ci.nsIWindowsRegKey.ACCESS_ALL);
    try {
      key.writeStringValue(exe + "|Look", look);
      if (!key.hasValue(exe + "|ScreenX")) {
        // Die Basis legt Groesse und Lage erst ab, wenn das Fenster einmal bewegt wurde.
        const scale = win.devicePixelRatio;
        for (const [name, value] of [
          ["ScreenX", win.screenX * scale],
          ["ScreenY", win.screenY * scale],
          ["Width", win.outerWidth * scale],
          ["Height", win.outerHeight * scale],
          ["Maximized", win.windowState == win.STATE_MAXIMIZED ? 1 : 0],
          ["Flags", 0],
        ]) {
          key.writeIntValue(exe + "|" + name, Math.round(value) >>> 0);
        }
        key.writeBinaryValue(
          exe + "|CssToDevPixelScaling",
          String.fromCharCode(...new Uint8Array(new Float64Array([scale]).buffer))
        );
        key.writeBinaryValue(exe + "|UrlbarCSSSpan", "\0".repeat(16));
        key.writeBinaryValue(exe + "|SearchbarCSSSpan", "\0".repeat(16));
        key.writeBinaryValue(exe + "|SpringsCSSSpan", "\0".repeat(16));
      }
    } finally {
      key.close();
    }
  },
};
