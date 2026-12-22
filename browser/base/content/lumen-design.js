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

  apply() {
    const root = document.documentElement;
    const tint = Services.prefs.getStringPref("lumen.design.tint", "");
    const color = tint == "eigene" || tint == "farben"
      ? this.hexTint(Services.prefs.getStringPref(tint == "farben" ? "lumen.design.customBg1" : "lumen.design.tintColor", ""))
      : null;
    const vars = {
      "--lumen-custom-h": color && color.h,
      "--lumen-custom-s": color && color.s,
      "--lumen-custom-sl": color && Math.min(Math.round(color.s * 2.4), 62),
    };
    for (const [name, value] of Object.entries(vars)) {
      if (value === null || value === undefined) {
        root.style.removeProperty(name);
      } else {
        root.style.setProperty(name, String(value));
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
    const onScheme = () => this.applyIconsSoon();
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
  run() {
    const P = Services.prefs;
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
  _held: [],
  _heldLeft: null,

  init() {
    const mark = () => this.markSky();
    gBrowser.tabContainer.addEventListener("TabSelect", mark);
    const progress = { onLocationChange: mark };
    gBrowser.addProgressListener(progress);
    Services.prefs.addObserver("lumen.design.backdrop", mark);
    window.addEventListener("unload", () => {
      gBrowser.removeProgressListener(progress);
      Services.prefs.removeObserver("lumen.design.backdrop", mark);
    }, { once: true });
    mark();
  },

  // Sterne: Leiste und Startseite sind eine Flaeche, die Trennlinie entfaellt (lumen-ruhe.css)
  markSky() {
    const on = Services.prefs.getStringPref("lumen.design.backdrop", "") == "sterne" && !!this.doc();
    document.documentElement.toggleAttribute("lunera-sky", on);
  },

  // Die Startseite zeigt den Himmel des Fensters an derselben Stelle weiter. Ruft lumen-newtab-host.js auf.
  sky(doc) {
    const page = doc.defaultView;
    const root = doc.documentElement;
    const browser = page?.docShell?.chromeEventHandler;
    const cs = getComputedStyle(document.documentElement);
    const on =
      browser?.ownerDocument == document &&
      Services.prefs.getStringPref("lumen.design.backdrop", "") == "sterne" &&
      cs.backgroundImage.includes("url(");
    root.classList.toggle("lunera-sky", on);
    if (!on) {
      return;
    }
    const box = browser.getBoundingClientRect();
    const zoom = window.devicePixelRatio / page.devicePixelRatio;
    const set = (name, value) => root.style.setProperty("--sky-" + name, value);
    set("x", `${-(this._heldLeft ?? box.left) * zoom}px`);
    set("y", `${-box.top * zoom}px`);
    set("w", `${window.innerWidth * zoom}px`);
    set("h", `${window.innerHeight * zoom}px`);
    set("size", `${460 * zoom}px ${460 * zoom}px, ${730 * zoom}px ${730 * zoom}px, 100% 100%`);
    set("color", cs.backgroundColor);
    set("image", cs.backgroundImage);
  },

  doc(browser = gBrowser.selectedBrowser) {
    const spec = browser?.currentURI?.spec.split(/[?#]/)[0];
    return spec == "chrome://browser/content/lumen/altui/newtab.html"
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
    const sky = doc.documentElement.classList.contains("lunera-sky");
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

/* Eingeklappte Tab-Leiste: Die Adressleiste hat dort keinen Platz. Ein neuer Tab setzt den Cursor ins Suchfeld der
 * Startseite, Strg+L oeffnet die Adressleiste schwebend. Die Leiste klappt nur der Nutzer selbst auf. */
var gLuneraCollapsedUrlbar = {
  selectedAt: -Infinity,

  get collapsed() {
    const st = window.SidebarController?._state;
    return (
      !!st &&
      !!SidebarController.sidebarMain &&
      !(st.launcherVisible && st.launcherExpanded) &&
      !document.documentElement.hasAttribute("sidebar-expand-on-hover") &&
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
      if (gLuneraStartPage.focusSearch()) {
        return;
      }
      const spec = browser.currentURI?.spec;
      if (i > 4 && spec != "about:blank" && !gLuneraStartPage.doc()) {
        browser.focus();
        return;
      }
      await new Promise(r => setTimeout(r, 25));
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
window.addEventListener("load", () => gLuneraCollapsedUrlbar.init(), { once: true });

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
  gLuneraStartPage.init();
}, { once: true });
