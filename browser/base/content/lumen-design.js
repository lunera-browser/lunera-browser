/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/* Lunera design: the custom flat color (lumen.design.tintColor) becomes the
 * --lumen-custom-* variables that lumen.css reads. */

var gLumenDesign = {
  hexTint(hex) {
    const m = /^#?([0-9a-f]{6})$/i.exec(String(hex || ""));
    if (!m) {
      return null;
    }
    const n = parseInt(m[1], 16);
    const r = ((n >> 16) & 255) / 255;
    const g = ((n >> 8) & 255) / 255;
    const b = (n & 255) / 255;
    const max = Math.max(r, g, b);
    const min = Math.min(r, g, b);
    const d = max - min;
    const l = (max + min) / 2;
    let h = 0;
    if (d) {
      if (max == r) {
        h = ((g - b) / d) % 6;
      } else if (max == g) {
        h = (b - r) / d + 2;
      } else {
        h = (r - g) / d + 4;
      }
    }
    const s = d ? d / (1 - Math.abs(2 * l - 1)) : 0;
    return {
      h: Math.round((h * 60 + 360) % 360),
      s: Math.round(Math.min(60, s * 100)),
    };
  },

  customList() {
    const P = Services.prefs;
    const list = P.getStringPref("lumen.design.customColors", "")
      .split(",")
      .filter(c => /^#[0-9a-f]{6}$/i.test(c))
      .slice(0, 4);
    return list.length ? list : [P.getStringPref("lumen.design.customBg1", "#1a2452")];
  },

  rgb(hex) {
    const n = parseInt(hex.slice(1), 16);
    return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
  },

  hex(c) {
    return "#" + c.map(v => Math.round(Math.max(0, Math.min(255, v))).toString(16).padStart(2, "0")).join("");
  },

  mix(a, b, share) {
    return a.map((v, i) => v * share + b[i] * (1 - share));
  },

  lum(c) {
    const [r, g, b] = c.map(v => {
      v /= 255;
      return v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4;
    });
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  },

  // Bringt eine Farbe auf die Helligkeit, die sie vor dem Grund mit Helligkeit "ground" lesbar macht
  readable(c, ground, dark) {
    const ok = x => {
      const a = this.lum(x) + 0.05, b = ground + 0.05;
      return Math.max(a, b) / Math.min(a, b) >= 4.6;
    };
    const end = dark ? [255, 255, 255] : [0, 0, 0];
    let out = c;
    for (let i = 1; i <= 50 && !ok(out); i++) {
      out = this.mix(end, c, i / 50);
    }
    return out;
  },

  /* Eigene Farben: bis zu vier, im Dunklen so weit gedaempft, dass heller Text lesbar bleibt.
   * Flaechen, Textstufen und Akzent ergeben sich daraus; die Formeln der Flaechen stehen in lumen-sturm.css. */
  customVars() {
    const WHITE = [255, 255, 255], BLACK = [0, 0, 0], PAPER = [244, 246, 248];
    const picks = this.customList().map(c => this.rgb(c));
    const dark = picks.map(c => {
      const l = this.lum(c);
      if (l <= 0.05) {
        return c;
      }
      let out = c;
      for (let i = 1; i <= 100 && this.lum(out) > 0.05; i++) {
        out = this.mix(BLACK, c, i / 100);
      }
      return out;
    });
    const light = picks.map(c => this.mix(c, PAPER, 0.14));
    const d1 = dark[0], d2 = dark[1] || this.mix(WHITE, d1, 0.06);
    const p1 = picks[0], p2 = picks[1] || p1;
    const darkField = this.lum(this.mix(d2, WHITE, 0.9));
    const lightField = Math.min(this.lum(this.mix(p1, PAPER, 0.22)), ...light.map(c => this.lum(c)), this.lum(this.mix(p2, WHITE, 0.06)));
    const darkGround = Math.max(darkField, ...dark.map(c => this.lum(c)));
    let best = picks[0], sat = -1;
    for (const c of picks) {
      const s = Math.max(...c) - Math.min(...c);
      if (s > sat) {
        sat = s;
        best = c;
      }
    }
    const grey = sat < 24;
    const vars = {
      "--lumen-custom-bg1": this.hex(d1),
      "--lumen-custom-bg2": this.hex(d2),
      "--lumen-custom-l1": this.hex(p1),
      "--lumen-custom-l2": this.hex(p2),
      "--lumen-custom-acc1": this.hex(this.readable(grey ? [201, 210, 217] : this.mix(best, WHITE, 0.55), darkGround, true)),
      "--lumen-custom-accl": this.hex(this.readable(grey ? [54, 66, 77] : this.mix(best, BLACK, 0.7), lightField, false)),
      "--lumen-custom-t2d": this.hex(this.readable([185, 195, 202], darkGround, true)),
      "--lumen-custom-t3d": this.hex(this.readable([151, 163, 173], darkGround, true)),
      "--lumen-custom-t2l": this.hex(this.readable([54, 66, 77], lightField, false)),
      "--lumen-custom-t3l": this.hex(this.readable([76, 89, 101], lightField, false)),
    };
    if (picks.length > 1) {
      vars["--lumen-custom-verlauf"] =
        "linear-gradient(135deg, " + dark.map((c, i) => `light-dark(${this.hex(light[i])}, ${this.hex(c)})`).join(", ") + ")";
    }
    return vars;
  },

  CUSTOM_VARS: ["bg1", "bg2", "l1", "l2", "acc1", "accl", "t2d", "t3d", "t2l", "t3l", "verlauf", "image", "size"],

  layers(image) {
    const out = [];
    let depth = 0, start = 0;
    for (let i = 0; i < image.length; i++) {
      const ch = image[i];
      depth += ch == "(" ? 1 : ch == ")" ? -1 : 0;
      if (ch == "," && !depth) {
        out.push(image.slice(start, i).trim());
        start = i + 1;
      }
    }
    out.push(image.slice(start).trim());
    return out;
  },

  apply() {
    const root = document.documentElement;
    const P = Services.prefs;
    gLumenDesignMigrate.customColors(P);
    if (P.getStringPref("lumen.design.tint", "") == "eigene") {
      P.clearUserPref("lumen.design.tint");
      return;
    }
    const custom = P.getStringPref("lumen.design.tint", "") == "farben";
    const color = custom ? this.hexTint(this.customList()[0]) : null;
    const vars = {
      "--lumen-custom-h": color && color.h,
      "--lumen-custom-s": color && color.s,
      "--lumen-custom-sl": color && Math.min(Math.round(color.s * 2.4), 62),
    };
    for (const k of this.CUSTOM_VARS) {
      vars["--lumen-custom-" + k] = null;
    }
    if (custom) {
      Object.assign(vars, this.customVars());
    }
    const verlauf = custom && vars["--lumen-custom-verlauf"];
    root.removeAttribute("lumen-verlauf");
    if (verlauf) {
      // Sterne bleiben ueber dem Verlauf stehen: nur ihre unterste Ebene wird ersetzt
      const own = this.layers(getComputedStyle(root).backgroundImage);
      const stars = own.length == 3 && own[0].startsWith("url(");
      vars["--lumen-custom-image"] = stars ? `${own[0]}, ${own[1]}, ${verlauf}` : verlauf;
      vars["--lumen-custom-size"] = stars ? "820px 820px, 1270px 1270px, 100% 100%" : "100% 100%";
    }
    for (const [name, value] of Object.entries(vars)) {
      if (value === null || value === undefined) {
        root.style.removeProperty(name);
      } else {
        root.style.setProperty(name, String(value));
      }
    }
    root.toggleAttribute("lumen-verlauf", !!verlauf);
    if (typeof gLuneraStartPage == "object" && window.gBrowser) {
      const doc = gLuneraStartPage.doc();
      if (doc) {
        gLuneraStartPage.sky(doc);
      }
    }
  },

  // Leere Tabs (Startseite) zeigen das Haus aus dem Symbolsatz, nicht das Markenzeichen
  TAB_ICON: "chrome://browser/skin/lumen/icons/home.svg",

  applyIcons() {
    // Icon of the new tab page in the tab strip
    const NEWTAB = [
      "about:newtab",
      "about:home",
      "chrome://browser/content/lumen/altui/newtab.html",
    ];
    if (typeof gPageIcons == "object") {
      for (const u of NEWTAB) {
        gPageIcons[u] = this.TAB_ICON;
      }
    }
  },

  applyIconsSoon() {
    // wait until the -moz-pref() media queries of lumen.css have restyled
    clearTimeout(this._iconTimer);
    this._iconTimer = setTimeout(() => this.applyIcons(), 120);
  },

  init() {
    this.apply();
    this.applyIconsSoon();
    Services.prefs.addObserver("lumen.design.", this);
    Services.prefs.addObserver("ui.systemUsesDarkTheme", this);
    this.guardNewtabIcons();
    const mq = window.matchMedia("(prefers-color-scheme: dark)");
    const onScheme = () => {
      this.apply();
      this.applyIconsSoon();
    };
    mq.addEventListener("change", onScheme);
    window.addEventListener("unload", () => {
      Services.prefs.removeObserver("lumen.design.", this);
      Services.prefs.removeObserver("ui.systemUsesDarkTheme", this);
      mq.removeEventListener("change", onScheme);
    });
  },

  // Start page tabs always show the Lunera mark. A tab can keep the icon of the page it
  // showed before (e.g. the Lunera Vault page, or a stale icon from session restore);
  // a new tab must never show that.
  guardNewtabIcons() {
    if (!window.gBrowser) {
      return;
    }
    const NEWTAB = [
      "about:newtab",
      "about:home",
      "chrome://browser/content/lumen/altui/newtab.html",
    ];
    const OK = [this.TAB_ICON];
    const fix = tab => {
      const spec = tab?.linkedBrowser?.currentURI?.spec.split(/[?#]/)[0];
      if (!NEWTAB.includes(spec)) {
        return;
      }
      const img = tab.getAttribute("image") || "";
      if (!OK.includes(img)) {
        gBrowser.setIcon(tab, this.TAB_ICON);
      }
    };
    const onAttr = e => {
      if (e.detail?.changed?.includes("image")) {
        fix(e.target);
      }
    };
    gBrowser.tabContainer.addEventListener("TabAttrModified", onAttr);
    const progress = {
      onLocationChange: b => {
        const tab = gBrowser.getTabForBrowser(b);
        if (tab) {
          setTimeout(() => fix(tab), 0);
        }
      },
    };
    gBrowser.addTabsProgressListener(progress);
    for (const tab of gBrowser.tabs) {
      fix(tab);
    }
    window.addEventListener(
      "unload",
      () => {
        gBrowser.tabContainer.removeEventListener("TabAttrModified", onAttr);
        gBrowser.removeTabsProgressListener(progress);
      },
      { once: true }
    );
  },

  observe(subject, topic, data) {
    if (String(data).startsWith("lumen.design.")) {
      this.apply();
      // die Abfragen in lumen.css folgen der Einstellung einen Moment spaeter
      clearTimeout(this._applyTimer);
      this._applyTimer = setTimeout(() => this.apply(), 150);
    }
    this.applyIconsSoon();
  },
};

window.addEventListener("load", () => gLumenDesign.init(), { once: true });

/* Sidebar as overlay (sidebar.visibility = expand-on-hover): collapsed, the sidebar is
 * not shown at all (lumen.css gives it no width). The sidebar button at the top slides
 * it in over the page, flush with the window edge; it stays until the button is clicked
 * again or Esc is pressed. */
var gLumenSideOverlay = {
  EDGE_PX: 6,

  get on() {
    return document.documentElement.hasAttribute("sidebar-expand-on-hover");
  },

  init() {
    const SC = window.SidebarController;
    if (!SC || SC._lumenOverlay) {
      return;
    }
    SC._lumenOverlay = true;
    const origRect = SC.getMouseTargetRect.bind(SC);
    SC.getMouseTargetRect = () => {
      if (!this.on) {
        return origRect();
      }
      const b = window.windowUtils.getBoundsWithoutFlushing(
        document.getElementById("browser")
      );
      const start = SC._positionStart !== false;
      if (SC._state?.launcherExpanded) {
        // the floating card starts a few pixels from the edge: count the gap as inside,
        // otherwise a mouse resting at the edge would open and close it in a loop
        const r = origRect();
        return start ? { ...r, left: b.left } : { ...r, right: b.right };
      }
      // hidden launcher: a thin strip at the window edge opens it
      return {
        top: b.top,
        bottom: b.bottom,
        left: start ? b.left : b.right - this.EDGE_PX,
        right: start ? b.left + this.EDGE_PX : b.right,
      };
    };
    const origEnter = SC.onMouseEnter.bind(SC);
    const origLeave = SC.onMouseLeave.bind(SC);
    SC.onMouseEnter = () => (this.on ? undefined : origEnter());
    SC.onMouseLeave = () => (this.on ? undefined : origLeave());
    const origHovered = SC._checkIsHoveredOverLauncher.bind(SC);
    SC._checkIsHoveredOverLauncher = () =>
      (this.on && !!SC._state?.launcherExpanded) || origHovered();
    const origClick = SC.handleToolbarButtonClick.bind(SC);
    SC.handleToolbarButtonClick = async () => {
      if (SC.sidebarRevampVisibility !== "expand-on-hover" || !SC._state) {
        return origClick();
      }
      // overlay stays an overlay: the button only shows or hides it over the page
      if (SC._state.launcherExpanded) {
        SC._collapseLauncher();
      } else {
        SC.mouseEnterTask?.disarm();
        SC._mouseEnterDeferred = Promise.withResolvers();
        SC.debouncedMouseEnter();
      }
      SC.updateToolbarButton();
      return undefined;
    };
    const origAnimate = SC._animateSidebarContainer.bind(SC);
    SC._animateSidebarContainer = async () => {
      if (!this.on) {
        return origAnimate();
      }
      if (this._quiet || SC._state?.launcherExpanded) {
        return undefined;
      }
      await new Promise(resolve =>
        queueMicrotask(() => resolve(SC.sidebarMain.updateComplete))
      );
      this.slide(SC, true);
      return undefined;
    };
    const origCollapse = SC._collapseLauncher.bind(SC);
    SC._collapseLauncher = () => {
      if (
        !this.on ||
        this._closing ||
        !SC._state?.launcherExpanded ||
        !SC._animationEnabled ||
        window.gReduceMotion
      ) {
        return origCollapse();
      }
      this._closing = this.slide(SC, false);
      this._closing.finished
        .catch(() => {})
        .then(() => {
          this._quiet = true;
          try {
            origCollapse();
          } finally {
            this._quiet = false;
          }
          requestAnimationFrame(() => {
            this._closing?.cancel();
            this._closing = null;
          });
        });
      return undefined;
    };
  },

  slide(SC, opening) {
    const start = SC._positionStart !== false;
    const out = { translate: start ? "-100% 0" : "100% 0", opacity: 0.35 };
    const shown = { translate: "0 0", opacity: 1 };
    return SC.sidebarContainer.animate(opening ? [out, shown] : [shown, out], {
      duration: opening ? 220 : 170,
      easing: opening
        ? "cubic-bezier(0.22, 0.9, 0.3, 1)"
        : "cubic-bezier(0.4, 0, 0.9, 0.6)",
      fill: opening ? "none" : "forwards",
    });
  },
};

window.addEventListener(
  "load",
  () => {
    try {
      gLumenSideOverlay.init();
    } catch (e) {
      console.error(e);
    }
  },
  { once: true }
);

/* Fruehere Designs auf die heutigen umstellen: Farbverlauf und die Spezialdesigns
 * (Werkstoffe) gibt es nicht mehr, sie fallen auf Pur im Standard-Farbton zurueck. */
var gLumenDesignMigrate = {
  /* Eine Karte "Eigene" mit bis zu vier Farben. Der fruehere Stand wird vorher gesichert und bleibt liegen.
   * Die alte Einzelfarbe wird nicht uebernommen; die beiden Hintergrundfarben werden Farbe 1 und 2. */
  customColors(P) {
    const DONE = "lumen.design.custom091";
    if (P.getBoolPref(DONE, false)) {
      return;
    }
    P.setBoolPref(DONE, true);
    const D = "lumen.design.";
    const OLD = ["tint", "tintColor", "customBg1", "customBg2", "customAcc1", "customAcc2"];
    const prefs = {};
    for (const k of OLD) {
      if (P.prefHasUserValue(D + k)) {
        prefs[k] = P.getStringPref(D + k, "");
      }
    }
    const spaces = P.getStringPref("lumen.spacesettings", "");
    if (Object.keys(prefs).length || spaces) {
      P.setStringPref(D + "backup091", JSON.stringify({ prefs, spaces }));
    }
    const pair = (a, b) => [a, b].filter(c => /^#[0-9a-f]{6}$/i.test(c || "")).join(",");
    if (!P.getStringPref(D + "customColors", "") && (prefs.tint == "farben" || prefs.customBg1 || prefs.customBg2)) {
      const list = pair(P.getStringPref(D + "customBg1", ""), P.getStringPref(D + "customBg2", ""));
      if (list) {
        P.setStringPref(D + "customColors", list);
      }
    }
    if (prefs.tint == "eigene") {
      P.clearUserPref(D + "tint");
    }
    try {
      const d = JSON.parse(spaces || "{}");
      let changed = false;
      for (const e of Object.values(d)) {
        if (!e || typeof e != "object") {
          continue;
        }
        const tint = e[D + "tint"]?.v;
        if (tint == "eigene") {
          delete e[D + "tint"];
          changed = true;
        } else if (!e[D + "customColors"]?.v && (tint == "farben" || e[D + "customBg1"] || e[D + "customBg2"])) {
          const list = pair(e[D + "customBg1"]?.v || P.getDefaultBranch("").getStringPref(D + "customBg1", ""), e[D + "customBg2"]?.v || P.getDefaultBranch("").getStringPref(D + "customBg2", ""));
          if (list) {
            e[D + "customColors"] = { t: "s", v: list };
            changed = true;
          }
        }
      }
      if (changed) {
        P.setStringPref("lumen.spacesettings", JSON.stringify(d));
      }
    } catch (e) {}
  },

  run() {
    const P = Services.prefs;
    this.customColors(P);
    const style = P.getStringPref("lumen.design.style", "");
    if (style === "gradient") {
      if (P.getStringPref("lumen.design.scheme", "") === "custom") {
        P.setStringPref("lumen.design.tint", "farben");
      }
      P.clearUserPref("lumen.design.scheme");
    }
    if (style && style !== "flat") {
      P.clearUserPref("lumen.design.style");
    }
    if (P.getBoolPref("lumen.design.nostars", false)) {
      if (!P.prefHasUserValue("lumen.design.backdrop")) {
        P.setStringPref("lumen.design.backdrop", "ruhig");
      }
      P.clearUserPref("lumen.design.nostars");
    }
    if (["baender", "sturm"].includes(P.getStringPref("lumen.design.backdrop", ""))) {
      P.clearUserPref("lumen.design.backdrop");
    }
    for (const old of [
      "lumen.design.edition",
      "lumen.usage.searches",
      "lumen.usage.searchesMigrated",
      "lumen.usage.activeMinutes",
      "lumen.usage.activeDays",
      "lumen.usage.lastDay",
      "lumen.founder.code",
      "lumen.install.created",
    ]) {
      P.clearUserPref(old);
    }
  },
};

window.addEventListener("load", () => gLumenDesignMigrate.run(), { once: true });

var gLuneraSideTop = {
  PREFS: ["lumen.urlbar.position", "sidebar.verticalTabs", "sidebar.visibility", "sidebar.position_start"],

  init() {
    this.toolbox = document.getElementById("navigator-toolbox");
    this.side = document.querySelector("sidebar-main");
    this.tabs = document.getElementById("tabbrowser-tabs");
    if (!this.toolbox || !this.side || !this.tabs) {
      return;
    }
    this.update = this.update.bind(this);
    for (const p of this.PREFS) {
      Services.prefs.addObserver(p, this.update);
    }
    const watch = (el, attributeFilter) =>
      new MutationObserver(this.update).observe(el, { attributes: true, attributeFilter });
    watch(this.side, ["hidden"]);
    watch(this.tabs, ["expanded"]);
    watch(document.documentElement, ["customizing", "inFullscreen", "inDOMFullscreen"]);
    const root = document.documentElement.style;
    new ResizeObserver(() => {
      root.setProperty("--lunera-side-w", this.side.getBoundingClientRect().width + "px");
    }).observe(this.side);
    new ResizeObserver(() => {
      root.setProperty("--lunera-top-h", this.toolbox.getBoundingClientRect().height + "px");
    }).observe(this.toolbox);
    this.urlbar = document.getElementById("urlbar");
    if (this.urlbar) {
      new MutationObserver(() => this.floatUrlbar()).observe(this.urlbar, {
        attributes: true,
        attributeFilter: ["open"],
      });
    }
    window.addEventListener("fullscreen", () => setTimeout(this.update, 0));
    window.addEventListener("aftercustomization", this.update);
    window.addEventListener("unload", () => {
      for (const p of this.PREFS) {
        Services.prefs.removeObserver(p, this.update);
      }
    }, { once: true });
    this.update();
    setTimeout(this.update, 500);
  },

  wanted() {
    const P = Services.prefs;
    const root = document.documentElement;
    return (
      P.getStringPref("lumen.urlbar.position", "top") == "sidebar" &&
      P.getBoolPref("sidebar.verticalTabs", false) &&
      P.getStringPref("sidebar.visibility", "always-show") != "expand-on-hover" &&
      P.getBoolPref("sidebar.position_start", true) &&
      !!document.getElementById("urlbar-container")?.closest("#vertical-tabs") &&
      !this.side.hidden &&
      this.tabs.hasAttribute("expanded") &&
      !window.fullScreen &&
      !root.hasAttribute("customizing") &&
      !root.hasAttribute("inDOMFullscreen")
    );
  },

  update() {
    const on = this.wanted();
    const root = document.documentElement;
    if (on != root.hasAttribute("lunera-sidetop")) {
      root.toggleAttribute("lunera-sidetop", on);
    }
    this.floatUrlbar();
  },

  floatUrlbar() {
    const bar = this.urlbar;
    if (!bar || bar.hasAttribute("breakout")) {
      return;
    }
    const want =
      document.documentElement.hasAttribute("lunera-spotlight") ||
      (bar.hasAttribute("open") &&
        document.documentElement.hasAttribute("lunera-sidetop") &&
        !!bar.closest("#vertical-tabs"));
    try {
      if (want && !bar.matches(":popover-open")) {
        bar.showPopover();
      } else if (!want && bar.matches(":popover-open")) {
        bar.hidePopover();
      }
    } catch (e) {
      console.error("Lunera: Adressleiste schweben lassen", e);
    }
  },
};

window.addEventListener("load", () => setTimeout(() => gLuneraSideTop.init(), 0), { once: true });

var gLuneraCenterBar = {
  LEFT: ["sidebar-button", "lumen-brand", "back-button", "forward-button", "stop-reload-button", "home-button"],

  init() {
    this.nav = document.getElementById("nav-bar");
    this.target = document.getElementById("nav-bar-customization-target");
    if (!this.nav || !this.target) {
      return;
    }
    const soon = () => {
      this.frame ??= requestAnimationFrame(() => {
        this.frame = null;
        this.update();
      });
    };
    const size = new ResizeObserver(soon);
    size.observe(this.nav);
    size.observe(this.target);
    new MutationObserver(soon).observe(this.target, {
      childList: true,
      subtree: true,
      attributes: true,
      attributeFilter: ["hidden", "overflowedItem"],
    });
    soon();
  },

  update() {
    const bar = document.getElementById("urlbar-container");
    const style = this.nav.style;
    if (bar?.parentNode != this.target || getComputedStyle(bar).position != "absolute") {
      style.removeProperty("--lunera-center-w");
      style.removeProperty("--lunera-center-x");
      return;
    }
    const nav = this.nav.getBoundingClientRect();
    let from = nav.left;
    let to = nav.right;
    const beside = [...this.nav.children].slice([...this.nav.children].indexOf(this.target) + 1);
    for (const el of [...this.target.children, ...beside]) {
      if (el == bar || el.localName == "toolbarspring") {
        continue;
      }
      const box = el.getBoundingClientRect();
      if (!box.width || getComputedStyle(el).position == "absolute") {
        continue;
      }
      if (this.LEFT.includes(el.id)) {
        from = Math.max(from, box.right);
      } else {
        to = Math.min(to, box.left);
      }
    }
    from += 8;
    to -= 8;
    const centre = nav.left + nav.width / 2;
    const centred = 2 * Math.min(centre - from, to - centre);
    const width = Math.min(
      720,
      Math.max(320, innerWidth - 640),
      Math.max(400, centred),
      Math.max(160, to - from)
    );
    const left = Math.max(from, Math.min(centre - width / 2, to - width));
    style.setProperty("--lunera-center-w", Math.round(width) + "px");
    style.setProperty("--lunera-center-x", Math.round(left - nav.left) + "px");
  },
};

window.addEventListener("load", () => setTimeout(() => gLuneraCenterBar.init(), 0), { once: true });

var gLuneraSpotlight = {
  PREF: "lumen.spotlight.enabled",
  active: false,
  shown: false,
  scrim: null,

  init() {
    // frueherer Name der Einstellung: Wert einmalig uebernehmen
    if (Services.prefs.prefHasUserValue("lumen.spotlight.ctrlS")) {
      Services.prefs.setBoolPref(this.PREF, Services.prefs.getBoolPref("lumen.spotlight.ctrlS", true));
      Services.prefs.clearUserPref("lumen.spotlight.ctrlS");
    }
    this.bar = document.getElementById("urlbar");
    if (!this.bar || !window.toolbar.visible) {
      return;
    }
    window.addEventListener("keydown", e => this.onKey(e), true);
    gURLBar.inputField.addEventListener("blur", () => setTimeout(() => this.blurred(), 0));
    // Ein Fenster im Hintergrund meldet den Fokuswechsel nicht
    gBrowser.addEventListener("TabSwitchDone", () => this.blurred());
    window.addEventListener("activate", () => setTimeout(() => this.blurred(), 0));
    new MutationObserver(() => {
      if (!this.active) {
        return;
      }
      if (this.bar.hasAttribute("open")) {
        this.shown = true;
      } else if (this.shown) {
        this.close(false);
      }
    }).observe(this.bar, { attributes: true, attributeFilter: ["open"] });
  },

  onKey(e) {
    if (this.active && e.key == "Escape") {
      e.preventDefault();
      e.stopPropagation();
      this.close(true);
      return;
    }
    if (
      e.repeat ||
      !ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs").LuneraKeys.isSpotlight(e) ||
      !Services.prefs.getBoolPref(this.PREF, true) ||
      document.documentElement.hasAttribute("customizing")
    ) {
      return;
    }
    e.preventDefault();
    e.stopPropagation();
    if (this.active) {
      this.close(true);
    } else {
      this.open();
    }
  },

  open() {
    this.show();
    gURLBar.search("");
  },

  show() {
    if (document.fullscreenElement) {
      document.exitFullscreen();
    }
    this.active = true;
    this.shown = false;
    if (!this.scrim) {
      this.scrim = document.createElement("div");
      this.scrim.id = "lunera-spotlight-scrim";
      this.scrim.addEventListener("mousedown", e => {
        e.preventDefault();
        this.close(true);
      });
      document.body.append(this.scrim);
    }
    this.scrim.hidden = false;
    document.documentElement.setAttribute("lunera-spotlight", "");
    gLuneraSideTop.floatUrlbar();
  },

  blurred() {
    if (this.active && document.activeElement != gURLBar.inputField) {
      this.close(false);
    }
  },

  close(refocus) {
    if (!this.active) {
      return;
    }
    this.active = false;
    this.scrim.hidden = true;
    document.documentElement.removeAttribute("lunera-spotlight");
    if (gURLBar.view.isOpen) {
      gURLBar.view.close();
    }
    gLuneraSideTop.floatUrlbar();
    if (refocus) {
      gURLBar.handleRevert();
      gBrowser.selectedBrowser.focus();
    }
  },
};

window.addEventListener("load", () => setTimeout(() => gLuneraSpotlight.init(), 0), { once: true });

var gLuneraNoPrivatePage = {
  init() {
    gBrowser.addTabsProgressListener(this);
    // Tabs, die schon vor dem Anmelden des Beobachters geladen haben (Start, Sitzung)
    for (const tab of gBrowser.tabs) {
      const browser = tab.linkedBrowser;
      if (tab.linkedPanel && browser?.currentURI && this.target(browser.currentURI)) {
        this.redirect(browser, browser.currentURI, true);
      }
    }
  },

  // Die eingebauten Seiten about:newtab, about:home und about:privatebrowsing zeigen in jedem
  // Fenster die Lunera-Startseite. Sonst erscheint bei wiederhergestellten Tabs, getippten
  // Adressen oder internen Aufrufen die alte Seite mit ihrem eigenen Suchfeld.
  target(uri) {
    if (uri?.scheme != "about") {
      return null;
    }
    const page = uri.filePath.toLowerCase();
    if (page != "newtab" && page != "home" && page != "privatebrowsing") {
      return null;
    }
    const target = AboutNewTab.newTabURL;
    if (target.startsWith("about:")) {
      // Lunera-Startseite abgeschaltet (lumen.newtab.useAltPage): nur die private Seite ersetzen
      return page == "privatebrowsing" && target != "about:privatebrowsing" ? target : null;
    }
    return target;
  },

  redirect(browser, uri, replace) {
    const target = this.target(uri);
    if (!target || browser._luneraStartRedirect == target) {
      return;
    }
    browser._luneraStartRedirect = target;
    try {
      browser.loadURI(Services.io.newURI(target), {
        triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
        // Nur eine schon angezeigte eingebaute Seite im Verlauf ersetzen. Beim Beginn des Ladens
        // steht sie noch nicht im Verlauf: Ersetzen wuerde dort die Seite davor entfernen.
        loadFlags: replace
          ? Ci.nsIWebNavigation.LOAD_FLAGS_REPLACE_HISTORY
          : Ci.nsIWebNavigation.LOAD_FLAGS_NONE,
      });
    } catch (e) {
      console.error(e);
    }
    setTimeout(() => {
      browser._luneraStartRedirect = null;
    }, 0);
  },

  // Schon beim Beginn des Ladens umleiten: so wird die eingebaute Seite nie gezeichnet
  onStateChange(browser, webProgress, request, stateFlags) {
    if (
      !webProgress?.isTopLevel ||
      !(stateFlags & Ci.nsIWebProgressListener.STATE_START) ||
      !(stateFlags & Ci.nsIWebProgressListener.STATE_IS_NETWORK) ||
      !(request instanceof Ci.nsIChannel)
    ) {
      return;
    }
    let uri = null;
    try {
      uri = request.originalURI;
    } catch (e) {
      return;
    }
    this.redirect(browser, uri, false);
  },

  // Rueckfall, falls der Beginn des Ladens nicht gemeldet wurde
  onLocationChange(browser, webProgress, request, location, flags) {
    if (
      !webProgress?.isTopLevel ||
      flags & Ci.nsIWebProgressListener.LOCATION_CHANGE_SAME_DOCUMENT
    ) {
      return;
    }
    if (this.target(location)) {
      setTimeout(() => this.redirect(browser, location, true), 0);
    }
  },
};
window.addEventListener("load", () => gLuneraNoPrivatePage.init(), { once: true });

/* Startseite im gewaehlten Tab: Suchfeld und Bewegung beim Ein- und Ausklappen der Tab-Leiste */
var gLuneraStartPage = {
  URL: "chrome://browser/content/lumen/altui/newtab.html",
  _held: [],
  _heldLeft: null,

  // Die Startseite zeigt den Himmel des Fensters an derselben Stelle weiter. Ruft lumen-newtab-host.js auf.
  sky(doc) {
    const page = doc.defaultView;
    const root = doc.documentElement;
    const browser = page?.docShell?.chromeEventHandler;
    const cs = getComputedStyle(document.documentElement);
    const mine = browser?.ownerDocument == document;
    const on =
      mine &&
      Services.prefs.getStringPref("lumen.design.backdrop", "") == "sterne" &&
      cs.backgroundImage.includes("url(");
    const verlauf = mine && !on && cs.backgroundImage.includes("gradient(");
    root.classList.toggle("lunera-sky", on);
    root.classList.toggle("lumen-verlauf", verlauf);
    const waves = mine && Services.prefs.getStringPref("lumen.design.backdrop", "") == "wellen";
    root.classList.toggle("lunera-wellen", waves);
    if (!on && !verlauf && !waves) {
      return;
    }
    const box = browser.getBoundingClientRect();
    const zoom = window.devicePixelRatio / page.devicePixelRatio;
    const set = (name, value) => root.style.setProperty("--sky-" + name, value);
    set("x", `${-(this._heldLeft ?? box.left) * zoom}px`);
    set("y", `${-box.top * zoom}px`);
    set("w", `${window.innerWidth * zoom}px`);
    set("h", `${window.innerHeight * zoom}px`);
    if (waves) {
      this.waves(root, zoom);
    }
    set("size", `${820 * zoom}px ${820 * zoom}px, ${1270 * zoom}px ${1270 * zoom}px, 100% 100%`);
    set("color", cs.backgroundColor);
    set("image", cs.backgroundImage);
  },

  // Vier Flaechen uebereinander im Raster der Mosaik-Streifen, gezeichnet ueber das ganze Fenster.
  // So springt nichts, wenn die Leiste ein- oder ausklappt.
  waves(root, zoom) {
    const w = window.innerWidth;
    const h = window.innerHeight;
    const k = Math.min(1, h / 820);
    const g = Math.round(10 * window.devicePixelRatio) / window.devicePixelRatio;
    const cols = Math.ceil(w / g);
    const px = v => (v * zoom).toFixed(3);
    root.style.setProperty("--sky-g", `${g * zoom}px`);
    for (let n = 0; n < 4; n++) {
      const a = (70 - 8 * n) * k * Math.min(1, w / 900);
      const y = h - (300 - 72 * n) * k;
      const tops = new Array(cols);
      for (const [x0, y0, x1, y1, x2, y2, x3, y3] of [
        [-20, y + a, w * 0.22, y + a * 1.5, w * 0.3, y - a, w * 0.55, y - a * 0.2],
        [w * 0.55, y - a * 0.2, w * 0.8, y + a * 0.6, w * 0.85, y + a, w + 20, y - a * 0.9],
      ]) {
        for (let i = 0, steps = cols * 3; i <= steps; i++) {
          const t = i / steps;
          const u = 1 - t;
          const at = (c0, c1, c2, c3) => u * u * u * c0 + 3 * u * u * t * c1 + 3 * u * t * t * c2 + t * t * t * c3;
          const col = Math.floor(at(x0, x1, x2, x3) / g);
          if (col >= 0 && col < cols) {
            tops[col] = Math.round(at(y0, y1, y2, y3) / g) * g;
          }
        }
      }
      let d = `M0,${px(h + g)}`;
      let last = null;
      for (let i = 0; i < cols; i++) {
        const top = tops[i] ?? last;
        if (top !== last) {
          d += `H${px(i * g)}V${px(top)}`;
          last = top;
        }
      }
      root.style.setProperty(`--welle-${n}`, `path("${d}H${px(cols * g)}V${px(h + g)}Z")`);
    }
  },

  doc(browser = gBrowser.selectedBrowser) {
    const spec = browser?.currentURI?.spec.split(/[?#]/)[0];
    return spec == this.URL
      ? browser.contentDocument
      : null;
  },

  // Waehrend der Animation hat die Seite schon (oder noch) die groessere Breite und wird als Ganzes verschoben.
  // Die Streifen bleiben an der rechten Fensterkante stehen, der Inhalt gleitet von der alten in die neue Mitte.
  hold(from, to, onLeft, options) {
    this.release();
    const doc = this.doc();
    if (!doc || from.width == to.width) {
      return [];
    }
    const width = Math.max(from.width, to.width);
    const left = onLeft ? to.left : to.right - width;
    const shift = onLeft ? from.left - to.left : from.right - to.right;
    // Zeitachse des Fensters statt der Seite: beide Bewegungen laufen im selben Takt
    const slide = (el, start, end) => {
      if (!el) {
        return null;
      }
      const animation = new Animation(
        new KeyframeEffect(
          el,
          [{ translate: `${start}px 0` }, { translate: `${end}px 0` }],
          { ...options, fill: "forwards" }
        ),
        document.timeline
      );
      animation.play();
      return animation;
    };
    const right = left + width;
    const mid = left + width / 2;
    const { classList } = doc.documentElement;
    const sky = classList.contains("lunera-sky") || classList.contains("lunera-wellen");
    if (sky) {
      const inner = gBrowser.selectedBrowser.getBoundingClientRect().left - gBrowser.tabbox.getBoundingClientRect().left;
      this._heldLeft = left + inner;
      this.sky(doc);
    }
    const zoom = window.devicePixelRatio / doc.defaultView.devicePixelRatio;
    this._held = [
      sky
        ? slide(doc.querySelector(".backdrop"), -shift * zoom, 0)
        : slide(doc.querySelector(".backdrop"), from.right - right - shift, to.right - right),
      slide(
        doc.querySelector("main.nt"),
        (from.left + from.right) / 2 - mid - shift,
        (to.left + to.right) / 2 - mid
      ),
    ].filter(Boolean);
    return this._held;
  },

  release() {
    for (const a of this._held) {
      try {
        a.cancel();
      } catch (e) {}
    }
    this._held = [];
    if (this._heldLeft !== null) {
      this._heldLeft = null;
      const doc = this.doc();
      if (doc) {
        this.sky(doc);
      }
    }
  },

  focusSearch() {
    const field = this.doc()?.getElementById("q");
    if (!field?.getClientRects().length) {
      return false;
    }
    gBrowser.selectedBrowser.focus();
    field.focus();
    // Direkt nach dem Tab-Wechsel ist die Seite noch nicht sichtbar und nimmt den Fokus nicht an
    return field.ownerDocument.activeElement == field;
  },
};

/* Neuer Tab: Der Cursor steht im Suchfeld der Startseite. Bis die Seite geladen ist, nimmt ein unsichtbares Feld die
 * Eingabe an und gibt sie dann weiter, so geht auf langsamen Rechnern kein Buchstabe verloren. Ohne Suchfeld bleibt
 * es bei der Adressleiste. */
var gLuneraNewTabFocus = {
  TIMEOUT: 20000,
  run: null,
  input: null,

  init() {
    if (!window.toolbar.visible) {
      return;
    }
    const wrap = (name, fn) => {
      const orig = gBrowser[name];
      gBrowser[name] = (...args) => fn(() => orig.apply(gBrowser, args), ...args);
    };
    wrap("_adjustFocusBeforeTabSwitch", (orig, oldTab, newTab) => {
      oldTab._luneraInSearch =
        document.activeElement == oldTab.linkedBrowser &&
        gLuneraStartPage.doc(oldTab.linkedBrowser)?.activeElement?.id == "q";
      this.claim(newTab, oldTab);
      const run = this.run;
      orig();
      if (run?.tab == newTab && run.from == oldTab) {
        gURLBar.getBrowserState(oldTab.linkedBrowser).urlbarFocused = run.urlbar;
        oldTab._findBarFocused = run.findbar;
      }
    });
    wrap("_adjustFocusAfterTabSwitch", (orig, tab) => {
      this.claim(tab);
      if (this.run?.tab == tab) {
        this.input.focus();
        return;
      }
      orig();
      if (tab._luneraInSearch) {
        this.back(tab);
      }
    });
    gBrowser.tabContainer.addEventListener("TabSelect", e =>
      this.claim(e.target, e.detail?.previousTab)
    );
  },

  // Zurueck zu einem Tab, dessen Suchfeld den Cursor hatte
  async back(tab) {
    for (let i = 0; i < 20; i++) {
      await new Promise(r => setTimeout(r, 25));
      if (!tab.selected || ![tab.linkedBrowser, document.body, null].includes(document.activeElement)) {
        return;
      }
      if (gLuneraStartPage.focusSearch()) {
        return;
      }
    }
  },

  hasField(url) {
    if (["empty", "shortcuts"].includes(Services.prefs.getStringPref("lumen.newtab.layout", "full"))) {
      return false;
    }
    const uri = URL.canParse(url) ? Services.io.newURI(url) : null;
    return (gLuneraNoPrivatePage.target(uri) ?? url) == gLuneraStartPage.URL;
  },

  claim(tab, from = null) {
    const url = tab._luneraNewTabURL;
    if (!url || !tab.selected) {
      return;
    }
    delete tab._luneraNewTabURL;
    if (!this.hasField(url)) {
      return;
    }
    if (this.run) {
      this.leave(this.run);
    }
    const oldBar = from && gBrowser.isFindBarInitialized(from) ? gBrowser.getCachedFindBar(from) : null;
    this.run = {
      tab,
      from,
      urlbar: gURLBar.focused,
      findbar: !!oldBar && !oldBar.hidden && oldBar._findField.getAttribute("focused") == "true",
      enter: false,
    };
    gURLBar.getBrowserState(tab.linkedBrowser).urlbarFocused = false;
    this.makeInput();
    this.input.value = "";
    this.input.focus();
    this.wait(this.run);
  },

  makeInput() {
    if (this.input) {
      return;
    }
    const input = document.createElement("input");
    input.id = "lunera-newtab-typing";
    input.setAttribute("aria-label", lumenUiText(["Suchen", "Search"]));
    input.addEventListener("keydown", e => {
      if (e.isComposing) {
        return;
      }
      if (e.key == "Enter") {
        e.preventDefault();
        if (this.run && input.value.trim()) {
          this.run.enter = true;
        }
      } else if (this.run?.enter && !e.ctrlKey && !e.metaKey && !e.altKey) {
        e.preventDefault();
      }
    });
    input.addEventListener("compositionstart", () => (this.composing = true));
    input.addEventListener("compositionend", () => (this.composing = false));
    document.body.append(input);
    this.input = input;
  },

  async wait(run) {
    const browser = run.tab.linkedBrowser;
    const end = performance.now() + this.TIMEOUT;
    let settled = 0;
    await new Promise(r => setTimeout(r, 0));
    while (this.run == run || (run.text && !run.tab.closing)) {
      const active = document.activeElement;
      if (this.run == run && (!run.tab.selected || (active && ![this.input, browser, document.body].includes(active)))) {
        this.leave(run);
        continue;
      }
      const field = gLuneraStartPage.doc(browser)?.getElementById("q");
      if (field?.getAttribute("role") == "combobox" && field.getClientRects().length) {
        if (this.run != run) {
          this.fill(field, run.text);
          return;
        }
        if (!this.composing && this.handOver(run, field)) {
          return;
        }
      } else if (browser.currentURI.spec != "about:blank" && !browser.webProgress.isLoadingDocument) {
        settled++;
      }
      if ((settled > 20 && !this.composing) || performance.now() > end) {
        if (this.run == run) {
          this.toUrlbar(run);
        }
        return;
      }
      await new Promise(r => setTimeout(r, 25));
    }
  },

  // Der Nutzer ist schon woanders: Text im Suchfeld des Tabs ablegen, ohne den Cursor zu holen
  leave(run) {
    run.text = this.input.value;
    this.input.value = "";
    this.run = null;
  },

  fill(field, value) {
    const win = field.ownerDocument.defaultView;
    field.value = value;
    field.dispatchEvent(new win.InputEvent("input", { bubbles: true }));
  },

  handOver(run, field) {
    const { value, selectionStart, selectionEnd } = this.input;
    if (!gLuneraStartPage.focusSearch()) {
      this.input.focus();
      this.input.setSelectionRange(selectionStart, selectionEnd);
      return false;
    }
    this.leave(run);
    run.text = "";
    if (value) {
      this.fill(field, value);
      field.setSelectionRange(selectionStart, selectionEnd);
      if (run.enter) {
        field.form.requestSubmit();
      }
    }
    return true;
  },

  toUrlbar(run) {
    const { value } = this.input;
    this.leave(run);
    run.text = "";
    if (gLuneraCollapsedUrlbar.collapsed) {
      gLuneraSpotlight.show();
    }
    gURLBar.focus();
    if (value) {
      gURLBar.search(value);
      if (run.enter) {
        gURLBar.handleCommand();
      }
    } else {
      gURLBar.select();
    }
  },
};

/* Eingeklappte Tab-Leiste: Die Adressleiste hat dort keinen Platz. Ein neuer Tab setzt den Cursor ins Suchfeld der
 * Startseite, Strg+L oeffnet die Adressleiste schwebend. Die Leiste klappt nur der Nutzer selbst auf. */
var gLuneraCollapsedUrlbar = {
  selectedAt: -Infinity,
  openedAt: -Infinity,

  get collapsed() {
    const st = window.SidebarController?._state;
    return (
      !!st &&
      !!SidebarController.sidebarMain &&
      !(st.launcherVisible && st.launcherExpanded) &&
      !document.documentElement.hasAttribute("customizing") &&
      Services.prefs.getBoolPref("sidebar.verticalTabs", false) &&
      !!document.getElementById("urlbar-container")?.closest("sidebar-main, #sidebar-container")
    );
  },

  init() {
    const adjust = gBrowser._adjustFocusAfterTabSwitch;
    gBrowser._adjustFocusAfterTabSwitch = (...args) => {
      const browser = args[0].linkedBrowser;
      if (
        !this.collapsed ||
        !gURLBar.getBrowserState(browser).urlbarFocused ||
        document.activeElement == args[0] ||
        browser.hasAttribute("tabDialogShowing")
      ) {
        return adjust.apply(gBrowser, args);
      }
      return this.toPage();
    };
    window.SidebarController?.promiseInitialized.then(() => setTimeout(() => this.windowReady(), 0));
    gBrowser.tabContainer.addEventListener("TabOpen", () => {
      this.openedAt = performance.now();
    });
    gBrowser.tabContainer.addEventListener("TabSelect", () => {
      this.selectedAt = performance.now();
    });
    gURLBar.inputField.addEventListener("focus", () => {
      if (!this.collapsed || gLuneraSpotlight.active) {
        return;
      }
      const newTab = performance.now() - this.selectedAt < 600 && isBlankPageURL(gBrowser.currentURI.spec);
      if (window.windowUtils.isHandlingUserInput && !newTab) {
        gLuneraSpotlight.show();
      } else {
        this.toPage();
      }
    });
  },

  // Neues Fenster: der Fokus wurde vergeben, bevor feststand, dass die Leiste eingeklappt ist
  windowReady() {
    const active = document.activeElement;
    if (
      this.collapsed &&
      isBlankPageURL(gBrowser.currentURI.spec) &&
      (!active || active == document.body || active == gURLBar.inputField)
    ) {
      this.toPage();
    }
  },

  // Neue Tabs laden ihre Seite noch: kurz warten, bis das Suchfeld da und sichtbar ist
  async toPage() {
    const fresh = performance.now() - this.openedAt < 600;
    const noField = ["empty", "shortcuts"].includes(Services.prefs.getStringPref("lumen.newtab.layout", "full"));
    gURLBar.blur();
    // Der Tab-Wechsel ist hier noch nicht fertig und nimmt den Fokus noch einmal weg: erst danach setzen
    await new Promise(r => setTimeout(r, 0));
    const browser = gBrowser.selectedBrowser;
    browser.focus();
    for (let i = 0; i < 40; i++) {
      const active = document.activeElement;
      if (gBrowser.selectedBrowser != browser || (active && active != browser && active != document.body)) {
        return;
      }
      if (!noField && gLuneraStartPage.focusSearch()) {
        return;
      }
      const spec = browser.currentURI?.spec;
      if (i > 4 && spec != "about:blank" && !isBlankPageURL(spec)) {
        browser.focus();
        return;
      }
      if (i > 4 && fresh && (noField || (spec != "about:blank" && !gLuneraStartPage.doc()))) {
        break;
      }
      await new Promise(r => setTimeout(r, 25));
    }
    // Startseite ohne Suchfeld
    if (fresh && this.collapsed && isBlankPageURL(browser.currentURI.spec)) {
      gLuneraSpotlight.open();
    }
  },
};

/* Menueknopf oben rechts: Die drei Punkte werden beim Oeffnen zur Lunera-Kurve und beim Schliessen wieder zu Punkten.
 * Bewegung in lumen.css (Uebergaenge am Attribut "open"), hier nur die Zeichnung. */
var gLuneraMenuMark = {
  init() {
    const stack = document
      .getElementById("PanelUI-menu-button")
      ?.querySelector(".toolbarbutton-badge-stack");
    if (!stack || stack.querySelector(".lunera-menu-mark")) {
      return;
    }
    const NS = "http://www.w3.org/2000/svg";
    const make = (name, attrs) => {
      const el = document.createElementNS(NS, name);
      for (const [k, v] of Object.entries(attrs)) {
        el.setAttribute(k, v);
      }
      return el;
    };
    const svg = make("svg", {
      class: "lunera-menu-mark",
      viewBox: "0 0 24 24",
      "aria-hidden": "true",
    });
    svg.append(
      make("path", {
        class: "lunera-mark-curve",
        d: "M6.6 5.3V11.9A6.8 6.8 0 0 0 13.4 18.7H17.4",
        pathLength: "100",
      }),
      make("circle", { class: "lunera-mark-start", cx: "5.5", cy: "12", r: "2.15" }),
      make("circle", { class: "lunera-mark-end", cx: "18.5", cy: "12", r: "2.15" })
    );
    stack.append(svg);
  },
};
window.addEventListener("load", () => gLuneraMenuMark.init(), { once: true });

var gLuneraSidebarCycle = {
  step() {
    const SC = SidebarController;
    const st = SC._state;
    if (SC.isOpen) {
      SC.hide();
    }
    if (
      !st ||
      SC.inSingleTabWindow ||
      SC.uninitializing ||
      !Services.prefs.getBoolPref("sidebar.revamp", false)
    ) {
      return;
    }
    st.command = "";
    if (!Services.prefs.getBoolPref("sidebar.verticalTabs", false)) {
      st.launcherVisible = !st.launcherVisible;
      SC.updateToolbarButton?.();
      return;
    }
    if (SC.sidebarRevampVisibility === "expand-on-hover") {
      SC.handleToolbarButtonClick();
      return;
    }
    if (SC._animationEnabled && !window.gReduceMotion) {
      SC._animateSidebarContainer?.();
    }
    if (!st.launcherVisible) {
      st.launcherVisible = true;
      st.launcherExpanded = true;
    } else if (st.launcherExpanded) {
      st.launcherExpanded = false;
    } else {
      st.launcherVisible = false;
    }
    SC.updateToolbarButton?.();
  },
};
window.addEventListener("load", () => {
  gLuneraCollapsedUrlbar.init();
  gLuneraNewTabFocus.init();
}, { once: true });

var gLuneraOverlayResize = {
  init() {
    const box = document.getElementById("sidebar-container");
    if (!box || document.getElementById("lumen-overlay-resizer")) {
      return;
    }
    const grip = document.createElementNS("http://www.w3.org/1999/xhtml", "div");
    grip.id = "lumen-overlay-resizer";
    box.append(grip);
    let drag = false;
    grip.addEventListener("pointerdown", e => {
      if (e.button !== 0) {
        return;
      }
      e.preventDefault();
      drag = true;
      grip.setPointerCapture(e.pointerId);
      SidebarController._addHoverStateBlocker?.();
      document.documentElement.setAttribute("lumen-overlay-resizing", "");
    });
    grip.addEventListener("pointermove", e => {
      if (!drag) {
        return;
      }
      const r = box.getBoundingClientRect();
      const end = box.hasAttribute("sidebar-positionend");
      const w = Math.round(Math.min(560, Math.max(160, end ? r.right - e.clientX : e.clientX - r.left)));
      SidebarController._state.expandedLauncherWidth = w;
    });
    const stop = e => {
      if (!drag) {
        return;
      }
      drag = false;
      try {
        grip.releasePointerCapture(e.pointerId);
      } catch (ex) {}
      document.documentElement.removeAttribute("lumen-overlay-resizing");
      SidebarController._removeHoverStateBlocker?.();
    };
    grip.addEventListener("pointerup", stop);
    grip.addEventListener("pointercancel", stop);
  },
};
window.addEventListener("load", () => gLuneraOverlayResize.init(), { once: true });

// Menues blenden bei jedem Oeffnen kurz ein (lumen-guss.css)
window.addEventListener("popupshowing", e => {
  if (e.target.localName == "menupopup" || e.target.localName == "panel") {
    e.target.setAttribute("lumen-open", "");
  }
}, true);
window.addEventListener("popuphidden", e => e.target.removeAttribute?.("lumen-open"), true);

/* Helligkeit und Nachtmodus: eine Ebene ueber Oberflaeche und Webseite. Abdunkeln allein ist einfaches Schwarz,
 * der Nachtmodus nimmt multiplizierend Gruen und vor allem Blau zurueck (Schwarz bleibt schwarz). */
var gLuneraLight = {
  BRANCH: "lunera.light.",

  init() {
    this.update = this.update.bind(this);
    Services.prefs.addObserver(this.BRANCH, this.update);
    window.addEventListener("unload", () => {
      Services.prefs.removeObserver(this.BRANCH, this.update);
      clearInterval(this.timer);
    }, { once: true });
    // Andere schwebende Ebenen (Adressleiste, Vollbild) kommen sonst ueber dieser zu liegen
    const raise = e => {
      if (this.el?.matches(":popover-open") && e.target != this.el && (e.type != "toggle" || e.newState == "open")) {
        this.el.hidePopover();
        this.el.showPopover();
      }
    };
    document.addEventListener("toggle", raise, true);
    document.addEventListener("fullscreenchange", raise, true);
    this.update();
  },

  minutes(text, fallback) {
    const m = /^(\d{1,2}):(\d{2})$/.exec(text);
    return m && m[1] < 24 && m[2] < 60 ? m[1] * 60 + +m[2] : fallback;
  },

  night() {
    const P = Services.prefs;
    const mode = P.getStringPref(this.BRANCH + "night", "off");
    if (mode != "auto") {
      return mode == "on";
    }
    const from = this.minutes(P.getStringPref(this.BRANCH + "from", ""), 1200);
    const to = this.minutes(P.getStringPref(this.BRANCH + "to", ""), 420);
    const d = new Date();
    const now = d.getHours() * 60 + d.getMinutes();
    return from <= to ? now >= from && now < to : now >= from || now < to;
  },

  update() {
    const P = Services.prefs;
    const clamp = (v, lo) => Math.min(100, Math.max(lo, v)) / 100;
    const b = clamp(P.getIntPref(this.BRANCH + "brightness", 100), 40);
    const s = clamp(P.getIntPref(this.BRANCH + "warmth", 50), 10);
    const night = this.night();
    clearInterval(this.timer);
    if (P.getStringPref(this.BRANCH + "night", "off") == "auto") {
      this.timer = setInterval(() => this.night() != this.last && this.update(), 30000);
    }
    this.last = night;
    const root = document.documentElement;
    const on = night || b < 1;
    root.toggleAttribute("lunera-light", on);
    if (!on) {
      this.el?.remove();
      this.el = null;
      return;
    }
    if (!this.el) {
      this.el = document.createElement("div");
      this.el.id = "lunera-light-layer";
      this.el.setAttribute("popover", "manual");
      this.el.setAttribute("aria-hidden", "true");
      document.body.append(this.el);
      this.el.showPopover();
    }
    this.el.toggleAttribute("night", night);
    const part = f => Math.round(255 * b * f);
    this.el.style.backgroundColor = night
      ? `rgb(${part(1)}, ${part(1 - 0.28 * s)}, ${part(1 - 0.62 * s)})`
      : `rgba(0, 0, 0, ${(1 - b).toFixed(2)})`;
    const m = night ? [b, b * (1 - 0.28 * s), b * (1 - 0.62 * s)] : [b, b, b];
    const [r, g, bl] = m.map(v => v.toFixed(3));
    root.style.setProperty(
      "--lunera-light-filter",
      `url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='f' color-interpolation-filters='sRGB'%3E%3CfeColorMatrix values='${r} 0 0 0 0 0 ${g} 0 0 0 0 0 ${bl} 0 0 0 0 0 1 0'/%3E%3C/filter%3E%3C/svg%3E#f")`
    );
  },
};

window.addEventListener("load", () => {
  gLuneraLight.init();
}, { once: true });

/* Misst Websitesymbole in 16 x 16 Pixeln: lunera-icon-tone, wenn das ganze Zeichen fast schwarz oder fast weiss ist,
 * lunera-icon-bright, wenn es im Mittel eher hell ist. Die Farben dazu stehen in lumen.css. */
var gLuneraIconTone = {
  SIZE: 16,
  MAX: 200,
  cache: new Map(),
  waiting: new Set(),

  init() {
    if (!window.gBrowser || !window.toolbar.visible) {
      return;
    }
    this.dark = window.matchMedia("(prefers-color-scheme: dark)");
    this.dark.addEventListener("change", () => this.all());
    gBrowser.tabContainer.addEventListener("TabAttrModified", e => {
      if (e.detail.changed.includes("image")) {
        this.queue(e.target);
      }
    });
    gBrowser.tabContainer.addEventListener("TabOpen", e => this.queue(e.target));
    this.all();
  },

  all() {
    for (const tab of gBrowser.tabs) {
      this.queue(tab);
    }
  },

  queue(tab) {
    this.waiting.add(tab);
    this.idle ??= requestIdleCallback(() => {
      this.idle = null;
      const tabs = [...this.waiting];
      this.waiting.clear();
      tabs.forEach(t => this.apply(t).catch(console.error));
    }, { timeout: 500 });
  },

  async apply(tab) {
    const src = tab.getAttribute("image") || "";
    let found = null;
    if (src && !src.startsWith("chrome:")) {
      // Ein Symbol kann sich selbst nach hell und dunkel richten
      const key = this.dark.matches + src;
      if (!this.cache.has(key)) {
        if (this.cache.size >= this.MAX) {
          this.cache.delete(this.cache.keys().next().value);
        }
        this.cache.set(key, this.measure(src));
      }
      found = await this.cache.get(key);
      if (!tab.isConnected || (tab.getAttribute("image") || "") != src) {
        return;
      }
    }
    if (found?.tone) {
      tab.setAttribute("lunera-icon-tone", found.tone);
    } else {
      tab.removeAttribute("lunera-icon-tone");
    }
    tab.toggleAttribute("lunera-icon-bright", !!found?.bright);
  },

  async measure(src) {
    const img = new Image();
    img.src = src;
    try {
      await img.decode();
    } catch (e) {
      return null;
    }
    const n = this.SIZE;
    const canvas = document.createElementNS("http://www.w3.org/1999/xhtml", "canvas");
    canvas.width = canvas.height = n;
    const ctx = canvas.getContext("2d", { willReadFrequently: true });
    ctx.drawImage(img, 0, 0, n, n);
    const { data } = ctx.getImageData(0, 0, n, n);
    let all = 0, sum = 0, dark = 0, light = 0;
    for (let i = 0; i < data.length; i += 4) {
      const a = data[i + 3] / 255;
      const grey = (0.2126 * data[i] + 0.7152 * data[i + 1] + 0.0722 * data[i + 2]) / 255;
      all += a;
      sum += a * grey;
      dark += grey < 0.27 ? a : 0;
      light += grey > 0.88 ? a : 0;
    }
    if (all < 4) {
      return null;
    }
    const part = 0.94 * all;
    return { tone: dark > part ? "dark" : light > part ? "light" : "", bright: sum / all >= 0.5 };
  },
};

window.addEventListener("load", () => gLuneraIconTone.init(), { once: true });
