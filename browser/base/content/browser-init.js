/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

try {
  ChromeUtils.importESModule(
    "chrome://browser/content/LuneraStrings.sys.mjs"
  ).LuneraStrings.init();
} catch (e) {
  console.error(e);
}

var gSerialDeviceObserver = {
  _activePortCounts: new WeakMap(),

  observe(subject, topic, _data) {
    if (topic != "serial-device-state-changed") {
      return;
    }

    let props = subject.QueryInterface(Ci.nsIPropertyBag2);
    const browserId = props.getPropertyAsUint64("browserId");
    let bc = BrowsingContext.getCurrentTopByBrowserId(browserId);
    if (!bc) {
      console.warn("BrowsingContext not found for browser ID:", browserId);
      return;
    }
    let browser = bc.embedderElement;
    if (!browser) {
      console.warn("No embedder element for BrowsingContext");
      return;
    }

    let connected = props.getPropertyAsBool("connected");
    let count = this._activePortCounts.get(browser) || 0;
    count = connected ? count + 1 : Math.max(0, count - 1);
    this._activePortCounts.set(browser, count);

    if (gBrowser) {
      gBrowser.updateBrowserSharing(browser, {
        serial: count > 0 ? "serial" : null,
      });
    }
  },

  resetBrowserCount(browser) {
    this._activePortCounts.delete(browser);
  },
};

let _resolveDelayedStartup;
var delayedStartupPromise = new Promise(resolve => {
  _resolveDelayedStartup = resolve;
});

var gBrowserInit = {
  delayedStartupFinished: false,
  domContentLoaded: false,

  _tabToAdopt: undefined,
  _firstContentWindowPaintDeferred: Promise.withResolvers(),
  idleTasksFinished: Promise.withResolvers(),
  _reducedProtectionPrefObserver: null,

  /**
   * Handles considerations when the enabled state of the Translations feature
   * changes during runtime, such as being blocked or re-enabled in the AI Settings.
   */
  _translationsEnabledStateObserver: {
    observe(_subject, topic, data) {
      if (topic !== "translations:enabled-state-changed") {
        console.warn(`received unexpected topic: ${topic}`);
        return;
      }

      // Ensures that the Application Menu correctly includes or omits the translate-page menu item.
      XULBrowserWindow._updateElementsForContentType();

      if (data === "enabled") {
        // When the feature is re-enabled, ensure that actor instances exist for all tabs.
        // This loop is synchronous, but should be lightweight to instantiate only the actor objects.
        // Any expensive work is scheduled asynchronously to the event loop by the actor itself after construction.
        for (const tab of gBrowser.tabs) {
          try {
            const windowGlobal =
              tab.linkedBrowser?.browsingContext?.currentWindowGlobal;

            if (
              !windowGlobal ||
              windowGlobal.isClosed ||
              !windowGlobal.isCurrentGlobal
            ) {
              // This tab's windowGlobal is not relevant to create a Translations actor.
              continue;
            }

            // Ensure that a Translations actor instance is (re)created for each open tab that is allowed to have one.
            windowGlobal.getActor("Translations");
          } catch {
            // Not every tab is allowed to have a Translations actor, which is okay.
            // See ActorManagerParent for the official allow list of URLs.
          }
        }
      }
    },
  },

  _setupFirstContentWindowPaintPromise() {
    let lastTransactionId = window.windowUtils.lastTransactionId;
    let layerTreeListener = () => {
      if (this.getTabToAdopt()) {
        // Need to wait until we finish adopting the tab, or we might end
        // up focusing the initial browser and then losing focus when it
        // gets swapped out for the tab to adopt.
        return;
      }
      removeEventListener("MozLayerTreeReady", layerTreeListener);
      let listener = e => {
        if (e.transactionId > lastTransactionId) {
          window.removeEventListener("MozAfterPaint", listener);
          this._firstContentWindowPaintDeferred.resolve();
        }
      };
      addEventListener("MozAfterPaint", listener);
    };
    addEventListener("MozLayerTreeReady", layerTreeListener);
  },

  getTabToAdopt() {
    if (this._tabToAdopt !== undefined) {
      return this._tabToAdopt;
    }

    if (window.arguments && window.XULElement.isInstance(window.arguments[0])) {
      this._tabToAdopt = window.arguments[0];

      // Clear the reference of the tab being adopted from the arguments.
      window.arguments[0] = null;
    } else {
      // There was no tab to adopt in the arguments, set _tabToAdopt to null
      // to avoid checking it again.
      this._tabToAdopt = null;
    }

    return this._tabToAdopt;
  },

  _clearTabToAdopt() {
    this._tabToAdopt = null;
  },

  // Used to check if the new window is still adopting an existing tab as its first tab
  // (e.g. from the WebExtensions internals).
  isAdoptingTab() {
    return !!this.getTabToAdopt();
  },

  onBeforeInitialXULLayout() {
    this._setupFirstContentWindowPaintPromise();

    updateBookmarkToolbarVisibility();

    // Set a sane starting width/height for all resolutions on new profiles.
    if (ChromeUtils.shouldResistFingerprinting("RoundWindowSize", null)) {
      // When the fingerprinting resistance is enabled, making sure that we don't
      // have a maximum window to interfere with generating rounded window dimensions.
      document.documentElement.setAttribute("sizemode", "normal");
    } else if (!document.documentElement.hasAttribute("width")) {
      const TARGET_WIDTH = 1280;
      const TARGET_HEIGHT = 1040;
      let width = Math.min(screen.availWidth * 0.9, TARGET_WIDTH);
      let height = Math.min(screen.availHeight * 0.9, TARGET_HEIGHT);

      document.documentElement.setAttribute("width", width);
      document.documentElement.setAttribute("height", height);

      if (width < TARGET_WIDTH && height < TARGET_HEIGHT) {
        document.documentElement.setAttribute("sizemode", "maximized");
      }
    }
    this.lumenInitWelcome();
    {
      const toolbarMenubar = document.getElementById("toolbar-menubar");
      const nativeMenubar = Services.appinfo.nativeMenubar;
      toolbarMenubar.collapsed = nativeMenubar;
      if (nativeMenubar) {
        toolbarMenubar.removeAttribute("autohide");
      } else {
        document.l10n.setAttributes(
          toolbarMenubar,
          "toolbar-context-menu-menu-bar-cmd"
        );
        toolbarMenubar.setAttribute("data-l10n-attrs", "toolbarname");
      }
    }
    // If opening a Taskbar Tab or AI window, add an attribute to the top-level element
    // to inform window styling.
    if (window.arguments?.[1] instanceof Ci.nsIPropertyBag2) {
      let extraOptions = window.arguments[1];
      if (extraOptions.hasKey("taskbartab")) {
        let taskbarTabId = extraOptions.getPropertyAsAString("taskbartab");
        let taskbarTabClass = extraOptions.get("taskbartabclass");
        if (taskbarTabClass) {
          window.document.documentElement.setAttribute(
            "windowclass",
            taskbarTabClass
          );
        }
        window.document.documentElement.setAttribute(
          "taskbartab",
          taskbarTabId
        );
        window.document.documentElement.id = "taskbartab-" + taskbarTabId;
      }
      if (extraOptions.hasKey("ai-window")) {
        document.documentElement.setAttribute("ai-window", true);
      }
      if (extraOptions.hasKey("aiwindow-immersive-view")) {
        document.documentElement.setAttribute("aiwindow-immersive-view", true);
      }
      if (extraOptions.hasKey("aiwindow-new-window")) {
        document.documentElement.setAttribute("aiwindow-new-window", true);
      }
    }

    // Run menubar initialization first, to avoid CustomTitlebar code picking
    // up mutations from it and causing a reflow.
    BrowserUtils.callModulesFromCategory(
      {
        categoryName:
          "browser-window-before-initial-xul-layout-document-preparation",
        jsGlobal: globalThis,
      },
      window
    );

    // Update the customtitlebar attribute so the window can be sized
    // correctly.
    window.TabBarVisibility.update();

    if (
      Services.prefs.getBoolPref(
        "toolkit.legacyUserProfileCustomizations.windowIcon",
        false
      )
    ) {
      document.documentElement.setAttribute("icon", "main-window");
    }

    // The following modules would be initialized:
    // CustomTitlebar, LightweightThemeConsumer, and ToolbarIconColor.
    // ToolbarIconColor.init should be called after we set the attributes, since
    // it might change the toolbars' computed text color.
    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-before-initial-xul-layout",
        jsGlobal: globalThis,
      },
      window
    );
  },

  onDOMContentLoaded() {
    // All of this needs setting up before we create the first remote browser.
    window.docShell.treeOwner
      .QueryInterface(Ci.nsIInterfaceRequestor)
      .getInterface(Ci.nsIAppWindow).XULBrowserWindow = window.XULBrowserWindow;
    BrowserUtils.callModulesFromCategory(
      { categoryName: "browser-window-domcontentloaded-before-tabbrowser" },
      window
    );

    // This adds gBrowser to the global scope.
    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-domcontentloaded-tabbrowser",
        jsGlobal: globalThis,
      },
      window
    );
    gURLBar.addGBrowserListeners();
    if (Services.prefs.getBoolPref("browser.search.widget.new", false)) {
      document.getElementById("searchbar-new")?.addGBrowserListeners();
    }

    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-domcontentloaded",
        jsGlobal: globalThis,
      },
      window
    );

    gURLBar.initPlaceHolder();

    // Hack to ensure that the various initial pages favicon is loaded
    // instantaneously, to avoid flickering and improve perceived performance.
    this._callWithURIToLoad(uriToLoad => {
      let url = URL.parse(uriToLoad);
      if (!url) {
        return;
      }
      let nonQuery = url.URI.prePath + url.pathname;
      if (nonQuery in gPageIcons) {
        gBrowser.setIcon(gBrowser.selectedTab, gPageIcons[nonQuery]);
      }
    });

    updateFxaToolbarMenu(gFxaToolbarEnabled, true);

    updatePrintCommands(gPrintEnabled);

    // Setting the focus will cause a style flush, it's preferable to call anything
    // that will modify the DOM from within this function before this call.
    this._setInitialFocus();

    this.domContentLoaded = true;
  },

  lumenApplyToolbarPrefs() {
    const brand = document.getElementById("lumen-brand");
    Services.prefs.clearUserPref("lumen.brand.visible");
    if (brand) {
      brand.hidden = true;
    }
    const minimal = Services.prefs.getBoolPref("lumen.toolbar.minimal", true);
    const home = document.getElementById("home-button");
    if (home) {
      home.hidden = minimal;
    }
    const root = document.documentElement;
    root.toggleAttribute("lumenminimal", minimal);
    if (!Services.prefs.prefIsLocked("browser.ml.linkPreview.optin")) {
      Services.prefs
        .getDefaultBranch("")
        .setBoolPref("browser.ml.linkPreview.optin", false);
      Services.prefs.lockPref("browser.ml.linkPreview.optin");
    }
    for (const pref of [
      "browser.ml.linkPreview.enabled",
      "lumen.linkpreview.enabled",
    ]) {
      if (Services.prefs.getBoolPref(pref, false)) {
        Services.prefs.setBoolPref(pref, false);
      }
    }
    const tabsToolbar = document.getElementById("TabsToolbar");
    if (tabsToolbar) {
      const tabsAtBottom =
        Services.prefs.getStringPref("lumen.tabbar.position", "top") ==
          "bottom" && !Services.prefs.getBoolPref("sidebar.verticalTabs", false);
      if (tabsAtBottom) {
        tabsToolbar.removeAttribute("flex");
      } else {
        tabsToolbar.setAttribute("flex", "1");
      }
    }
    const switcher = document.querySelector("#urlbar .searchmode-switcher");
    if (switcher) {
      switcher.hidden = !Services.prefs.getBoolPref(
        "lumen.urlbar.searchSwitcher",
        false
      );
    }
  },

  lumenApplyUrlbarArea() {
    const url = document.getElementById("urlbar-container");
    if (!url) {
      return;
    }
    if (!window.toolbar.visible) {
      // Pop-up-Fenster haben keine Seitenleiste, die Adresse muss trotzdem zu sehen sein
      const nav = document.getElementById("nav-bar-customization-target");
      if (url.parentNode != nav) {
        nav.prepend(url);
      }
      return;
    }
    const wantSidebar =
      Services.prefs.getStringPref("lumen.urlbar.position", "top") === "sidebar" &&
      Services.prefs.getBoolPref("sidebar.verticalTabs", false);
    const placement = CustomizableUI.getPlacementOfWidget("urlbar-container");
    if (!placement) {
      return;
    }
    const inSidebar = placement.area == CustomizableUI.AREA_VERTICAL_TABSTRIP;
    if (wantSidebar == inSidebar) {
      return;
    }
    url.setAttribute("removable", "true");
    CustomizableUI.addWidgetToArea(
      "urlbar-container",
      wantSidebar
        ? CustomizableUI.AREA_VERTICAL_TABSTRIP
        : CustomizableUI.AREA_NAVBAR,
      wantSidebar ? this.lumenSidebarSnapIndex() : null
    );
    url.setAttribute("removable", "false");
  },

  lumenSidebarSnapIndex() {
    return Services.prefs.getStringPref("lumen.urlbar.sidebarSnap", "top") ==
      "bottom"
      ? null
      : 0;
  },

  lumenInitSidebarUrlbarDrag() {
    const url = document.getElementById("urlbar-container");
    const sidebar = document.getElementById("vertical-tabs");
    if (!url || !sidebar) {
      return;
    }
    let drag = false;
    url.addEventListener("mousedown", e => {
      if (
        e.button !== 0 ||
        Services.prefs.getStringPref("lumen.urlbar.position", "top") !=
          "sidebar" ||
        e.target.closest(
          "input, button, toolbarbutton, #urlbar, .urlbar-input-container"
        )
      ) {
        return;
      }
      drag = true;
      e.preventDefault();
    });
    window.addEventListener("mousemove", e => {
      if (!drag) {
        return;
      }
      const r = sidebar.getBoundingClientRect();
      const top = e.clientY < r.top + r.height / 2;
      url.setAttribute("lumen-dragging", "true");
      sidebar.setAttribute("lumen-snap", top ? "top" : "bottom");
    });
    window.addEventListener("mouseup", e => {
      if (!drag) {
        return;
      }
      drag = false;
      url.removeAttribute("lumen-dragging");
      sidebar.removeAttribute("lumen-snap");
      const r = sidebar.getBoundingClientRect();
      const top = e.clientY < r.top + r.height / 2;
      Services.prefs.setStringPref(
        "lumen.urlbar.sidebarSnap",
        top ? "top" : "bottom"
      );
      CustomizableUI.addWidgetToArea(
        "urlbar-container",
        CustomizableUI.AREA_VERTICAL_TABSTRIP,
        top ? 0 : null
      );
    });
  },

  // Leiste in der unteren Fensterhaelfte (unten): Vorschlaege oeffnen nach oben.
  lumenInitUrlbarUp() {
    const toolbox = document.getElementById("navigator-toolbox");
    // in dieser Version ist gURLBar selbst das Element <moz-urlbar id="urlbar"> (kein .textbox mehr)
    const bar = gURLBar?.textbox || document.getElementById("urlbar");
    if (!toolbox || !bar) {
      return;
    }
    const root = document.documentElement;
    const shift = () => {
      const input = bar.querySelector(".urlbar-input-container");
      if (root.hasAttribute("lumen-urlbar-up") && bar.hasAttribute("breakout-extend") && input) {
        const d = bar.offsetHeight - input.offsetHeight;
        bar.style.transform = d > 0 ? `translateY(${-d}px)` : "";
      } else if (bar.style.transform) {
        bar.style.transform = "";
      }
    };
    this.lumenUpdateUrlbarUp = () => {
      const r = bar.closest("#urlbar-container")?.getBoundingClientRect();
      const up =
        !!r &&
        r.height > 0 &&
        Services.prefs.getStringPref("lumen.urlbar.position", "top") != "sidebar" &&
        r.top + r.height / 2 > window.innerHeight / 2;
      root.toggleAttribute("lumen-urlbar-up", up);
      shift();
    };
    new ResizeObserver(shift).observe(bar);
    const openChanged = () => {
      root.toggleAttribute("lumen-urlbar-open", bar.hasAttribute("open"));
      shift();
    };
    openChanged();
    new MutationObserver(openChanged).observe(bar, {
      attributes: true,
      attributeFilter: ["breakout-extend", "open"],
    });
    bar.addEventListener("focus", this.lumenUpdateUrlbarUp, true);
    let upFrame = 0;
    window.addEventListener("resize", () => {
      if (!upFrame) {
        upFrame = requestAnimationFrame(() => {
          upFrame = 0;
          this.lumenUpdateUrlbarUp();
        });
      }
    });
    this.lumenUpdateUrlbarUp();
    setTimeout(this.lumenUpdateUrlbarUp, 500);
  },

  async lumenApplyAdblock() {
    // Oeffentliche Ausgabe: mitgeliefertes uBlock Origin, Lunera schaltet keine Werbeblocker um.
    if (!Services.prefs.getBoolPref("lunera.private.edition", false)) {
      await this.lumenUboRestore();
      await this.lumenUboPrivateWindows();
      ChromeUtils.importESModule("chrome://browser/content/LuneraTrackers.sys.mjs").LuneraTrackers.init();
      return;
    }
    // Private Ausgabe: genau ein Werbeblocker laeuft, Lunera Schutz (lumen.adblock.engine "lumen")
    // oder ein selbst installierter Werbeblocker ("ext:<id>"). Erst ausschalten, dann einschalten,
    // damit nie beide gleichzeitig blockieren.
    await this.lumenUboHandover();
    const on = Services.prefs.getBoolPref("lumen.adblock.enabled", true);
    const pref = Services.prefs.getStringPref("lumen.adblock.engine", "lumen");
    const engine = pref.startsWith("ext:") ? pref : "lumen";
    this.lumenWatchAdblock();
    const key = on + "|" + engine;
    if (this._lumenAdblockKey === key) {
      return;
    }
    this._lumenAdblockKey = key;
    try {
      await this.lumenSwitchAdblock(on, engine);
    } catch (e) {
      this._lumenAdblockKey = null;
      throw e;
    }
  },

  // Profil lief vorher mit der oeffentlichen Ausgabe: das dort mitgelieferte uBlock Origin ist im Profil
  // eingeschaltet, hier kaeme Lunera Schutz dazu und beide wuerden blockieren. Einmalig bleibt der
  // Werbeblocker gewaehlt, der schon lief; umstellen kann man in den Einstellungen.
  async lumenUboHandover() {
    const DONE = "lunera.adblock.uboHandover";
    if (Services.prefs.getBoolPref(DONE, false)) {
      return;
    }
    Services.prefs.setBoolPref(DONE, true);
    if (Services.prefs.prefHasUserValue("lumen.adblock.engine")) {
      return;
    }
    const id = "uBlock0@raymondhill.net";
    const { AddonManager } = ChromeUtils.importESModule(
      "resource://gre/modules/AddonManager.sys.mjs"
    );
    const ubo = await AddonManager.getAddonByID(id);
    if (ubo && ubo.isActive) {
      Services.prefs.setStringPref("lumen.adblock.engine", "ext:" + id);
    }
  },

  // Baut die Basis eine beschaedigte Erweiterungsliste neu auf, gilt das mitgelieferte uBlock Origin als
  // fremd und bleibt aus. "seen" ist nur dann falsch: vom Nutzer ausgeschaltet bleibt ausgeschaltet.
  async lumenUboRestore() {
    const { AddonManager } = ChromeUtils.importESModule(
      "resource://gre/modules/AddonManager.sys.mjs"
    );
    const addon = await AddonManager.getAddonByID("uBlock0@raymondhill.net");
    if (addon?.userDisabled && !addon.seen) {
      await addon.enable();
      addon.markAsSeen();
    }
  },

  // Mitgeliefertes uBlock Origin einmalig auch in privaten Fenstern erlauben (danach entscheidet der Nutzer).
  async lumenUboPrivateWindows() {
    const done = "lunera.adblock.uboPrivateWindows";
    if (Services.prefs.getBoolPref(done, false)) {
      return;
    }
    const { AddonManager } = ChromeUtils.importESModule(
      "resource://gre/modules/AddonManager.sys.mjs"
    );
    const addon = await AddonManager.getAddonByID("uBlock0@raymondhill.net");
    if (!addon || Services.prefs.getBoolPref(done, false)) {
      return;
    }
    Services.prefs.setBoolPref(done, true);
    try {
      const { ExtensionPermissions } = ChromeUtils.importESModule(
        "resource://gre/modules/ExtensionPermissions.sys.mjs"
      );
      await ExtensionPermissions.add(addon.id, {
        permissions: ["internal:privateBrowsingAllowed"],
        origins: [],
      });
      if (addon.isActive) {
        await addon.reload();
      }
    } catch (e) {
      Services.prefs.clearUserPref(done);
      throw e;
    }
  },

  // Gewaehlter Werbeblocker wird entfernt oder ausgeschaltet: Lunera Schutz uebernimmt sofort.
  lumenWatchAdblock() {
    if (this._lumenAdblockWatch) {
      return;
    }
    const { AddonManager } = ChromeUtils.importESModule(
      "resource://gre/modules/AddonManager.sys.mjs"
    );
    const gone = addon => {
      const pref = Services.prefs.getStringPref("lumen.adblock.engine", "lumen");
      const chosen = pref.startsWith("ext:") ? pref.slice(4) : null;
      if (
        chosen &&
        addon.id === chosen &&
        Services.prefs.getBoolPref("lumen.adblock.enabled", true)
      ) {
        Services.prefs.setStringPref("lumen.adblock.engine", "lumen");
      }
    };
    this._lumenAdblockWatch = { onUninstalled: gone, onDisabled: gone };
    AddonManager.addAddonListener(this._lumenAdblockWatch);
    window.addEventListener(
      "unload",
      () => AddonManager.removeAddonListener(this._lumenAdblockWatch),
      { once: true }
    );
  },

  async lumenSwitchAdblock(on, engine) {
    const { AddonManager } = ChromeUtils.importESModule(
      "resource://gre/modules/AddonManager.sys.mjs"
    );
    const addons = {
      lumen: await AddonManager.getAddonByID("lumen-shield@lumen.browser"),
    };
    if (engine.startsWith("ext:")) {
      const own = await AddonManager.getAddonByID(engine.slice(4));
      if (!own) {
        // gewaehlter Werbeblocker nicht mehr da: zurueck zu Lunera Schutz
        Services.prefs.setStringPref("lumen.adblock.engine", "lumen");
        engine = "lumen";
      } else {
        addons[engine] = own;
      }
    }
    for (const [name, addon] of Object.entries(addons)) {
      if (name.startsWith("ext:")) {
        continue; // selbst installierte Erweiterung: Lunera schaltet sie nie aus
      }
      if (addon && !addon.userDisabled && !(on && name === engine)) {
        // eingebaute Erweiterungen gelten als System Add-ons und brauchen allowSystemAddons
        await addon.disable({ allowSystemAddons: true });
      }
    }
    const wanted = on ? addons[engine] : null;
    if (wanted && wanted.userDisabled) {
      await wanted.enable(
        engine.startsWith("ext:") ? undefined : { allowSystemAddons: true }
      );
    }
    // Lunera Schutz schuetzt auch private Fenster
    if (wanted && engine === "lumen") {
      const { ExtensionPermissions } = ChromeUtils.importESModule(
        "resource://gre/modules/ExtensionPermissions.sys.mjs"
      );
      const perms = await ExtensionPermissions.get(wanted.id);
      if (!perms.permissions.includes("internal:privateBrowsingAllowed")) {
        await ExtensionPermissions.add(wanted.id, {
          permissions: ["internal:privateBrowsingAllowed"],
          origins: [],
        });
      }
    }
  },

  lumenInitCtrlDrag() {
    const threshold = 4;
    let start = null;
    let last = null;
    let dragging = false;
    let suppressClick = false;
    window.addEventListener(
      "mousedown",
      e => {
        suppressClick = false;
        if (
          e.button !== 0 ||
          !ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs").LuneraKeys.dragKey(e) ||
          !Services.prefs.getBoolPref("lumen.window.ctrlDrag", true) ||
          e.target.closest(
            "input, textarea, #urlbar, .urlbar-input-container, browser"
          )
        ) {
          return;
        }
        start = { x: e.screenX, y: e.screenY };
        last = start;
        dragging = false;
      },
      true
    );
    window.addEventListener(
      "mousemove",
      e => {
        if (!start) {
          return;
        }
        if (!(e.buttons & 1)) {
          start = null;
          dragging = false;
          return;
        }
        if (
          !dragging &&
          Math.abs(e.screenX - start.x) < threshold &&
          Math.abs(e.screenY - start.y) < threshold
        ) {
          return;
        }
        dragging = true;
        e.preventDefault();
        if (window.windowState == window.STATE_NORMAL) {
          window.moveBy(e.screenX - last.x, e.screenY - last.y);
        }
        last = { x: e.screenX, y: e.screenY };
      },
      true
    );
    window.addEventListener(
      "mouseup",
      () => {
        if (dragging) {
          suppressClick = true;
        }
        start = null;
        dragging = false;
      },
      true
    );
    window.addEventListener(
      "click",
      e => {
        if (suppressClick) {
          suppressClick = false;
          e.preventDefault();
          e.stopPropagation();
        }
      },
      true
    );
  },

  // Lunera: "Tabs schlafen legen" (lunera.tabsleep.*) laeuft einmal fuer alle Fenster in LuneraPerf.sys.mjs.
  lumenInitTabSleep() {
    ChromeUtils.idleDispatch(() => {
      try {
        const { LuneraPerf } = ChromeUtils.importESModule(
          "chrome://browser/content/LuneraPerf.sys.mjs"
        );
        LuneraPerf.init();
        window.addEventListener("activate", () => LuneraPerf.windowActive(true));
        window.addEventListener("deactivate", () => LuneraPerf.windowActive(false));
        window.addEventListener("sizemodechange", () => LuneraPerf.windowActive(LuneraPerf.inUse()));
        LuneraPerf.windowActive(LuneraPerf.inUse());
        if (AppConstants.platform == "win") {
          ChromeUtils.importESModule(
            "chrome://browser/content/LuneraStartWindow.sys.mjs"
          ).LuneraStartWindow.init(window);
        }
      } catch (e) {
        console.error(e);
      }
    });
  },

  lumenPrefObserver(name, fn) {
    const obs = { observe: fn };
    Services.prefs.addObserver(name, obs);
    window.addEventListener(
      "unload",
      () => Services.prefs.removeObserver(name, obs),
      { once: true }
    );
  },

  lumenResetUrlbarPosition() {
    Services.prefs.setStringPref("lumen.urlbar.sidebarSnap", "top");
    const placement = CustomizableUI.getPlacementOfWidget("urlbar-container");
    if (placement?.area == CustomizableUI.AREA_VERTICAL_TABSTRIP) {
      CustomizableUI.addWidgetToArea(
        "urlbar-container",
        CustomizableUI.AREA_VERTICAL_TABSTRIP,
        0
      );
    }
  },

  // Knoepfe "Neuer Tab" (oben, senkrechte Tableiste, Symbolleiste) folgen ebenfalls lumen.ui.lang.
  lumenInitNewTabLang() {
    const buttons = ["tabs-newtab-button", "vertical-tabs-newtab-button", "new-tab-button"]
      .map(id => document.getElementById(id))
      .filter(Boolean);
    const isDe = () => lumenUiGerman();
    const fix = () => {
      const [want, other] = isDe()
        ? ["Neuer Tab", "New tab"]
        : ["New tab", "Neuer Tab"];
      for (const b of buttons) {
        if (b.getAttribute("label") == other) {
          b.setAttribute("label", want);
        }
      }
    };
    for (const b of buttons) {
      new MutationObserver(fix).observe(b, {
        attributes: true,
        attributeFilter: ["label"],
      });
    }
    this.lumenPrefObserver("lumen.ui.lang", fix);
    fix();

    // Ein offener leerer Tab heisst "Startseite", damit er nicht wie der Knopf "Neuer Tab" aussieht.
    const BLANK = [
      "Neuer Tab", "New tab", "New Tab", "Nieuw tabblad", "Nouvel onglet", "Nueva pestaña",
      "新しいタブ", "Nowa karta", "新标签页", "Nová karta", "Nový panel",
    ];
    const START = {
      de: "Startseite",
      en: "Start page",
      nl: "Startpagina",
      fr: "Page d’accueil",
      es: "Página de inicio",
      ja: "スタートページ",
      pl: "Strona startowa",
      zh: "起始页",
      cs: "Úvodní stránka",
    };
    const { LuneraStrings } = ChromeUtils.importESModule(
      "chrome://browser/content/LuneraStrings.sys.mjs"
    );
    const tabName = () => START[LuneraStrings.lang];
    const fixTab = tab => {
      const name = tabName();
      const label = tab?.getAttribute("label");
      if (label != name && (BLANK.includes(label) || Object.values(START).includes(label))) {
        tab.setAttribute("label", name);
      }
    };
    gBrowser.tabContainer.addEventListener("TabAttrModified", e => fixTab(e.target));
    gBrowser.tabContainer.addEventListener("TabOpen", e => fixTab(e.target));
    gBrowser.tabs.forEach(fixTab);
    this.lumenPrefObserver("lumen.ui.lang", () => {
      for (const tab of gBrowser.tabs) {
        fixTab(tab);
        const url = tab.hasAttribute("pending")
          ? tab._lumenRestoreURL
          : tab.linkedBrowser.currentURI?.spec;
        const title = gBrowser.LumenPages.tabTitle(url);
        if (title) {
          gBrowser.setInitialTabTitle(tab, title, { isContentTitle: true });
        }
      }
    });
  },

  // Platzhalter der Adressleiste in der Sprache der Oberflaeche (lumen.ui.lang). In der Seitenleiste
  // steht nur das Suchwort, sonst die laengste Fassung, die hineinpasst.
  lumenInitUrlbarLang() {
    const input = gURLBar?.inputField;
    if (!input) {
      return;
    }
    // mit Suchmaschine, ohne, knapp, kurz, nur Adresse, Websuche, Suchbegriffe
    const TEXTS = {
      de: ["Mit $1 suchen oder Adresse eingeben", "Suchen oder Adresse eingeben", "Suche oder Adresse", "Suchen", "Adresse eingeben", "Im Web suchen", "Suchbegriffe eingeben"],
      en: ["Search with $1 or enter address", "Search or enter address", "Search or address", "Search", "Enter address", "Search the web", "Enter search terms"],
      nl: ["Zoeken met $1 of adres invoeren", "Zoek of voer adres in", "Zoek of adres", "Zoeken", "Voer adres in", "Zoeken op het web", "Voer zoektermen in"],
      fr: ["Rechercher avec $1 ou saisir une adresse", "Rechercher ou saisir une adresse", "Recherche ou adresse", "Rechercher", "Saisir une adresse", "Rechercher sur le Web", "Saisir les termes à rechercher"],
      es: ["Busca con $1 o escribe una dirección", "Buscar o escribir dirección", "Buscar o dirección", "Buscar", "Escribir dirección", "Buscar en la web", "Escribir términos de búsqueda"],
      ja: ["$1 で検索またはアドレスを入力", "検索またはアドレスを入力", "検索またはアドレス", "検索", "アドレスを入力", "ウェブを検索", "検索語句を入力"],
      pl: ["Szukaj w $1 lub wpisz adres", "Szukaj lub wpisz adres", "Szukaj lub adres", "Szukaj", "Wpisz adres", "Szukaj w internecie", "Wpisz szukane słowa"],
      zh: ["使用 $1 搜索或输入网址", "搜索或输入网址", "搜索或网址", "搜索", "输入网址", "在网上搜索", "输入搜索词"],
      cs: ["Hledej přes $1 nebo zadej adresu", "Hledej nebo zadej adresu", "Hledání nebo adresa", "Hledat", "Zadej adresu", "Hledat na webu", "Zadej hledané výrazy"],
    };
    const { LuneraStrings } = ChromeUtils.importESModule(
      "chrome://browser/content/LuneraStrings.sys.mjs"
    );
    const texts = () => TEXTS[LuneraStrings.lang] || TEXTS.en;
    const ctx = document
      .createElementNS("http://www.w3.org/1999/xhtml", "canvas")
      .getContext("2d");
    const fix = () => {
      const { id, args } = document.l10n.getAttributes(input);
      const [named, plain, mid, short, address, web, terms] = texts();
      let options;
      if (id == "urlbar-placeholder-with-name") {
        options = [named.replace("$1", () => args?.name || ""), plain, mid, short];
      } else if (id == "urlbar-placeholder") {
        options = [plain, mid, short];
      } else if (id == "urlbar-placeholder-keyword-disabled") {
        options = [address];
      } else if (id == "urlbar-placeholder-search-mode-web-2") {
        options = [web];
      } else if (id?.startsWith("urlbar-placeholder-search-mode-other-")) {
        options = [terms];
      } else {
        return;
      }
      if (options.length > 1 && input.closest("sidebar-main, #sidebar-container")) {
        options = [short];
      }
      const width = input.clientWidth;
      if (width && options.length > 1) {
        const style = getComputedStyle(input);
        ctx.font = `${style.fontWeight} ${style.fontSize} ${style.fontFamily}`;
        const room = width - parseFloat(style.paddingLeft) - parseFloat(style.paddingRight);
        while (options.length > 1 && ctx.measureText(options[0]).width > room) {
          options.shift();
        }
      }
      if (input.getAttribute("placeholder") != options[0]) {
        input.setAttribute("placeholder", options[0]);
      }
    };
    new MutationObserver(fix).observe(input, {
      attributes: true,
      attributeFilter: ["placeholder", "data-l10n-id", "data-l10n-args"],
    });
    new ResizeObserver(() => requestAnimationFrame(fix)).observe(input);
    this.lumenPrefObserver("lumen.ui.lang", () => {
      if (gBrowser.userTypedValue === null && !gURLBar.focused) {
        gURLBar.setURI({ dueToTabSwitch: true });
      }
      fix();
    });
    fix();
  },

  // Trackerschutz nach der Lunera Einstellung (lumen.privacy.tracking, Standard streng). Gecko setzt beim ersten
  // Start eigene Werte fuer seine Schutzstufe; Lunera bleibt massgeblich, wie in Chromium Lunera.
  lumenApplyTracking() {
    const P = Services.prefs;
    const v = P.getStringPref("lumen.privacy.tracking", "strict");
    const on = v === "strict" || v === "balanced";
    if (P.getBoolPref("privacy.trackingprotection.enabled", false) !== on) {
      P.setBoolPref("privacy.trackingprotection.enabled", on);
    }
    if (P.getBoolPref("privacy.trackingprotection.pbmode.enabled", true) !== (v !== "none")) {
      P.setBoolPref("privacy.trackingprotection.pbmode.enabled", v !== "none");
    }
    if (P.getBoolPref("privacy.trackingprotection.socialtracking.enabled", false) !== (v === "strict")) {
      P.setBoolPref("privacy.trackingprotection.socialtracking.enabled", v === "strict");
    }
  },

  // Einfuehrung beim ersten Start, nur im ersten normalen Fenster und nur einmal. Solange "lumen-welcome" gesetzt ist,
  // ist das Fenster klein und zeigt nur die Einfuehrung, Minimieren und Schliessen (lumen-ruhe.css)
  lumenInitWelcome() {
    if (Services.prefs.getBoolPref("lumen.onboarded", false) || PrivateBrowsingUtils.isWindowPrivate(window)) {
      return;
    }
    if (!window.toolbar.visible || [...Services.wm.getEnumerator("navigator:browser")].length > 1) {
      return;
    }
    // bestehendes Profil (schon etwas eingestellt): nach einem Update keine Einfuehrung mehr
    const { LuneraStrings } = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs");
    const isNew = LuneraStrings.isNewProfile();
    LuneraStrings.onboarded();
    if (!isNew) {
      return;
    }
    const root = document.documentElement;
    root.setAttribute("lumen-welcome", "true");
    // die kleine Groesse gilt nur fuer die Einfuehrung
    root.removeAttribute("persist");
    root.setAttribute("sizemode", "normal");
    const { availLeft, availTop, availWidth, availHeight } = screen;
    const width = Math.min(availWidth, 720);
    const height = Math.min(availHeight, 640);
    root.setAttribute("width", width);
    root.setAttribute("height", height);
    // screenX und screenY zaehlen unter Windows in Geraetepixeln
    const scale = AppConstants.platform == "win" ? window.devicePixelRatio : 1;
    root.setAttribute("screenX", Math.round((availLeft + (availWidth - width) / 2) * scale));
    root.setAttribute("screenY", Math.round((availTop + (availHeight - height) / 2) * scale));
    delayedStartupPromise.then(() => {
      // Windows uebernimmt vom letzten Start die maximierte Groesse, auch bei einem neuen Profil
      if (window.windowState == window.STATE_MAXIMIZED) {
        this.lumenShrinkWelcome();
      }
      this._lumenWelcomeSelect = () => {
        if (gBrowser.selectedTab != this._lumenWelcomeTab) {
          this.lumenEndWelcome();
        }
      };
      gBrowser.tabContainer.addEventListener("TabSelect", this._lumenWelcomeSelect);
      this._lumenWelcomeTab = gBrowser.selectedTab;
      this._callWithURIToLoad(uri => this.lumenShowWelcome(uri));
      // Laedt die Einfuehrung nicht, darf das Fenster nicht leer bleiben
      setTimeout(() => {
        const browser = this._lumenWelcomeTab?.linkedBrowser;
        if (browser && !browser.contentDocument?.querySelector(".panel.welcome")) {
          this.lumenFinishWelcome(browser);
        }
      }, 15000);
    });
  },

  lumenShrinkWelcome() {
    const { availLeft, availTop, availWidth, availHeight } = screen;
    const width = Math.min(availWidth, 720);
    const height = Math.min(availHeight, 640);
    window.restore();
    window.resizeTo(width, height);
    window.moveTo(availLeft + (availWidth - width) / 2, availTop + (availHeight - height) / 2);
  },

  lumenShowWelcome(uriToLoad) {
    if (window.closed || !this._lumenWelcomeTab) {
      return;
    }
    const url = "chrome://browser/content/lumen/altui/settings.html#welcome";
    // Mit einem Link gestartet: die Seite wartet in ihrem Tab, bis die Einfuehrung fertig ist
    const link =
      uriToLoad &&
      (Array.isArray(uriToLoad)
        ? uriToLoad
        : String(uriToLoad).split("|")
      ).some(u => !isBlankPageURL(u) && u != HomePage.get());
    if (link) {
      this._lumenWelcomeTab = gBrowser.addTrustedTab(url);
      gBrowser.selectedTab = this._lumenWelcomeTab;
    } else {
      this.lumenLoadInPlace(gBrowser.selectedBrowser, url);
    }
  },

  lumenLoadInPlace(browser, url) {
    browser.fixupAndLoadURIString(url, {
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
      loadFlags: Ci.nsIWebNavigation.LOAD_FLAGS_REPLACE_HISTORY,
    });
  },

  // Einfuehrung fertig oder uebersprungen: weiter auf der Startseite, bildschirmfuellend
  lumenFinishWelcome(browser) {
    const tab = gBrowser.getTabForBrowser(browser);
    this.lumenEndWelcome();
    if (!tab || tab.closing) {
      return;
    }
    if (gBrowser.visibleTabs.length > 1) {
      gBrowser.removeTab(tab, { skipSessionStore: true });
    } else {
      this.lumenLoadInPlace(tab.linkedBrowser, BROWSER_NEW_TAB_URL);
    }
  },

  lumenEndWelcome() {
    const root = document.documentElement;
    if (!root.hasAttribute("lumen-welcome")) {
      return;
    }
    root.removeAttribute("lumen-welcome");
    gBrowser.tabContainer.removeEventListener("TabSelect", this._lumenWelcomeSelect);
    this._lumenWelcomeTab = this._lumenWelcomeSelect = null;
    // macOS: nach dem gruenen Knopf ist das Fenster im Vollbild, dann erst beim Verlassen vergroessern
    if (AppConstants.platform == "macosx" && window.windowState == window.STATE_FULLSCREEN) {
      const onSize = () => {
        if (![window.STATE_FULLSCREEN, window.STATE_MINIMIZED].includes(window.windowState)) {
          window.removeEventListener("sizemodechange", onSize);
          setTimeout(() => this.lumenGrowWindow(), 0);
        }
      };
      window.addEventListener("sizemodechange", onSize);
      return;
    }
    this.lumenGrowWindow();
  },

  lumenGrowWindow() {
    document.documentElement.setAttribute("persist", "screenX screenY width height sizemode");
    const { availLeft, availTop, availWidth, availHeight } = screen;
    const width = Math.round(Math.min(availWidth * 0.9, 1280));
    const height = Math.round(Math.min(availHeight * 0.9, 1040));
    window.moveTo(availLeft + (availWidth - width) / 2, availTop + (availHeight - height) / 2);
    window.resizeTo(width, height);
    window.maximize();
  },

  // Die schwebende Adressleiste gibt es nicht mehr: alte Profile fallen auf "oben" zurueck.
  lumenDropFloating() {
    const P = Services.prefs;
    if (P.getStringPref("lumen.urlbar.position", "top").startsWith("floating")) {
      P.setStringPref("lumen.urlbar.position", "top");
    }
    for (const pref of ["lumen.urlbar.floatX", "lumen.urlbar.floatY", "lumen.urlbar.floatSnap"]) {
      P.clearUserPref(pref);
    }
  },

  onLoad() {
    this.lumenDropFloating();
    this.lumenApplyToolbarPrefs();
    this.lumenApplyUrlbarArea();
    this.lumenApplyAdblock().catch(console.error);
    this.lumenInitUrlbarLang();
    this.lumenInitNewTabLang();
    this.lumenInitUrlbarUp();
    this.lumenInitSidebarUrlbarDrag();
    this.lumenInitCtrlDrag();
    this.lumenInitTabSleep();
    this.lumenApplyTracking();
    setTimeout(() => this.lumenApplyTracking(), 3000);
    // neuer Tab: kurz markieren, lumen.css blendet ihn damit weich ein
    gBrowser.tabContainer.addEventListener("TabOpen", e => {
      const tab = e.target;
      tab.setAttribute("lumen-new", "");
      setTimeout(() => tab.removeAttribute("lumen-new"), 300);
      // vorgeladene Startseite: das Seitensymbol wurde gemeldet, bevor es den Tab gab
      setTimeout(() => {
        if (
          tab.isConnected &&
          !tab.getAttribute("image") &&
          tab.linkedBrowser?.currentURI?.spec == BROWSER_NEW_TAB_URL
        ) {
          gBrowser.setIcon(
            tab,
            window.gLumenDesign?.TAB_ICON ||
              "chrome://browser/skin/lumen/icons/home.svg"
          );
        }
      }, 0);
    });
    gLumenWorkspaces.init();
    gLumenAppMenu.init();
    try {
      gLumenAccountUI.init();
    } catch (e) {
      console.error("Lunera Konto", e);
    }
    ChromeUtils.importESModule("chrome://browser/content/LumenFilters.sys.mjs")
      .LumenFilters.init()
      .catch(console.error);
    ChromeUtils.importESModule(
      "chrome://browser/content/LumenAccounts.sys.mjs"
    ).LumenAccounts.init();
    if (
      Services.prefs.getBoolPref("lunera.private.edition", false) ||
      Services.prefs.prefHasUserValue("lunera.private.vpn.savedProxy")
    ) {
      ChromeUtils.importESModule(
        "chrome://browser/content/LuneraVpn.sys.mjs"
      ).LuneraVpn.init();
    }
    this.lumenPrefObserver("sidebar.verticalTabs", () => {
      this.lumenApplyToolbarPrefs();
      this.lumenApplyUrlbarArea();
    });
    let lumenPrefsPending = false;
    this.lumenPrefObserver("lumen.", (subject, topic, name) => {
      if (lumenPrefsPending) {
        return;
      }
      lumenPrefsPending = true;
      Promise.resolve().then(() => {
        lumenPrefsPending = false;
        this.lumenApplyToolbarPrefs();
        this.lumenApplyUrlbarArea();
        setTimeout(() => this.lumenUpdateUrlbarUp?.(), 60);
        this.lumenApplyAdblock().catch(console.error);
      });
    });
    gBrowser.addEventListener("DOMUpdateBlockedPopups", e =>
      PopupAndRedirectBlockerObserver.handleEvent(e)
    );
    gBrowser.addEventListener("DOMUpdateBlockedRedirect", e =>
      PopupAndRedirectBlockerObserver.handleEvent(e)
    );
    gBrowser.addEventListener(
      "TranslationsParent:LanguageState",
      FullPageTranslationsPanel
    );
    gBrowser.addEventListener(
      "TranslationsParent:OfferTranslation",
      FullPageTranslationsPanel
    );
    gBrowser.tabContainer.addEventListener("TabSelect", () => {
      FullPageTranslationsPanel.onLocationChange(gBrowser.selectedBrowser);
    });
    gBrowser.addTabsProgressListener(FullPageTranslationsPanel);

    window.addEventListener("AppCommand", HandleAppCommandEvent, true);

    if (!gMultiProcessBrowser) {
      // There is a Content:Click message manually sent from content.
      gBrowser.tabpanels.addEventListener("click", contentAreaClick, {
        capture: true,
        mozSystemGroup: true,
      });
    }

    // hook up UI through progress listener
    gBrowser.addProgressListener(window.XULBrowserWindow);
    gBrowser.addTabsProgressListener(window.TabsProgressListener);

    // TODO bug 2038578: audit these consumers and move any that don't need
    // to run before SessionStore's per-window init to 'browser-window-load'.
    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-load-before-sessionstore-init",
        jsGlobal: globalThis,
      },
      window
    );

    // Certain kinds of automigration rely on this notification to complete
    // their tasks BEFORE the browser window is shown. SessionStore uses it to
    // restore tabs into windows AFTER important parts like gMultiProcessBrowser
    // have been initialized.
    Services.obs.notifyObservers(window, "browser-window-before-show");

    if (
      !window.toolbar.visible ||
      window.document.documentElement.hasAttribute("taskbartab")
    ) {
      // adjust browser UI for popups
      gURLBar.readOnly = true;
    }

    BrowserUtils.callModulesFromCategory(
      { categoryName: "browser-window-load", jsGlobal: globalThis },
      window
    );

    // Update UI if browser is under remote control.
    gRemoteControl.updateVisualCue();

    // If we are given a tab to swap in, take care of it before first paint to
    // avoid an about:blank flash.
    let tabToAdopt = this.getTabToAdopt();
    if (tabToAdopt) {
      let evt = new CustomEvent("before-initial-tab-adopted", {
        bubbles: true,
      });
      gBrowser.tabpanels.dispatchEvent(evt);

      // Stop the about:blank load
      gBrowser.stop();

      // Remove the speculative focus from the urlbar to let the url be formatted.
      gURLBar.removeAttribute("focused");

      let swapBrowsers = () => {
        if (gBrowser.isTabGroupLabel(tabToAdopt)) {
          // TODO bug 1967937: Merge this case with the tab group case below.
          gBrowser.adoptTabGroup(tabToAdopt.group, { elementIndex: 0 });
          gBrowser.removeTab(gBrowser.selectedTab);
        } else if (gBrowser.isTabGroup(tabToAdopt)) {
          // Via gBrowser.replaceGroupWithWindow
          let tempBlankTab = gBrowser.selectedTab;
          gBrowser.adoptTabGroup(tabToAdopt, { tabIndex: 0, selectTab: true });
          gBrowser.removeTab(tempBlankTab);
          Glean.tabgroup.groupInteractions.move_window.add(1);
        } else if (gBrowser.isSplitViewWrapper(tabToAdopt)) {
          let tempBlankTab = gBrowser.selectedTab;
          let splitview = gBrowser.adoptSplitView(tabToAdopt, {
            elementIndex: 0,
            selectTab: true,
          });
          // If tabs are multiselected, add the newly adopted splitview back into the selection
          if (gBrowser.selectedTabs.length > 1) {
            gBrowser.addRangeToMultiSelectedTabs(
              splitview.tabs[0],
              splitview.tabs[splitview.tabs.length - 1]
            );
          }
          gBrowser.removeTab(tempBlankTab);
        } else {
          if (tabToAdopt.group) {
            Glean.tabgroup.tabInteractions.remove_new_window.add();
          }
          gBrowser.swapBrowsersAndCloseOther(gBrowser.selectedTab, tabToAdopt);
        }

        // Clear the reference to the tab once its adoption has been completed.
        this._clearTabToAdopt();
      };
      if (
        gBrowser.isTab(tabToAdopt) &&
        !tabToAdopt.linkedBrowser.isRemoteBrowser
      ) {
        swapBrowsers();
      } else {
        // For remote browsers, wait for the paint event, otherwise the tabs
        // are not yet ready and focus gets confused because the browser swaps
        // out while tabs are switching.
        addEventListener("MozAfterPaint", swapBrowsers, { once: true });
      }
    }

    // Wait until chrome is painted before executing code not critical to making the window visible
    this._boundDelayedStartup = this._delayedStartup.bind(this);
    window.addEventListener("MozAfterPaint", this._boundDelayedStartup);

    if (!PrivateBrowsingUtils.enabled) {
      document.getElementById("Tools:PrivateBrowsing").hidden = true;
      document.getElementById("menu_newPrivateWindow").hidden = true;
      // Setting disabled doesn't disable the shortcut, so we just remove
      // the keybinding.
      document.getElementById("key_privatebrowsing").remove();
    }

    if (BrowserUIUtils.quitShortcutDisabled) {
      document.getElementById("key_quitApplication").remove();
      document.getElementById("menu_FileQuitItem").removeAttribute("key");

      PanelMultiView.getViewNode(
        document,
        "appMenu-quit-button2"
      )?.removeAttribute("key");
    }

    if (window.browsingContext.isDocumentPiP) {
      for (const cmd of ["Browser:AddBookmarkAs", "Browser:Reload"]) {
        document.getElementById(cmd).setAttribute("disabled", "true");
      }
    }

    this._loadHandled = true;
  },

  _cancelDelayedStartup() {
    window.removeEventListener("MozAfterPaint", this._boundDelayedStartup);
    this._boundDelayedStartup = null;
  },

  _delayedStartup() {
    Glean.browserTimings.startupTimeline.delayedStartupStarted.set(
      Services.telemetry.msSinceProcessStart()
    );

    this._cancelDelayedStartup();

    gBrowser.addEventListener(
      "PermissionStateChange",
      function () {
        gIdentityHandler.refreshIdentityBlock();
        gPermissionPanel.updateSharingIndicator();
      },
      true
    );

    this._handleURIToLoad();

    Services.obs.addObserver(gIdentityHandler, "perm-changed");
    Services.obs.addObserver(gRemoteControl, "devtools-socket");
    Services.obs.addObserver(gRemoteControl, "marionette-listening");
    Services.obs.addObserver(gRemoteControl, "remote-listening");
    Services.obs.addObserver(
      gSessionHistoryObserver,
      "browser:purge-session-history"
    );
    Services.obs.addObserver(
      gStoragePressureObserver,
      "QuotaManager::StoragePressure"
    );
    Services.obs.addObserver(gXPInstallObserver, "addon-install-disabled");
    Services.obs.addObserver(gXPInstallObserver, "addon-install-started");
    Services.obs.addObserver(gXPInstallObserver, "addon-install-blocked");
    Services.obs.addObserver(
      gXPInstallObserver,
      "addon-install-fullscreen-blocked"
    );
    Services.obs.addObserver(
      gXPInstallObserver,
      "addon-install-origin-blocked"
    );
    Services.obs.addObserver(
      gXPInstallObserver,
      "addon-install-policy-blocked"
    );
    Services.obs.addObserver(
      gXPInstallObserver,
      "addon-install-webapi-blocked"
    );
    Services.obs.addObserver(gXPInstallObserver, "addon-install-failed");
    Services.obs.addObserver(gXPInstallObserver, "addon-install-confirmation");
    Services.obs.addObserver(gKeywordURIFixup, "keyword-uri-fixup");
    Services.obs.addObserver(gLocaleChangeObserver, "intl:app-locales-changed");
    TranslationsParent.ensurePrefObservers();
    Services.obs.addObserver(
      this._translationsEnabledStateObserver,
      "translations:enabled-state-changed"
    );
    Services.obs.addObserver(
      gSerialDeviceObserver,
      "serial-device-state-changed"
    );

    BrowserOffline.init();

    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-delayed-startup",
        profilerMarker: "delayed-startup-task",
      },
      window
    );

    // Initialize the full zoom setting.
    // We do this before the session restore service gets initialized so we can
    // apply full zoom settings to tabs restored by the session restore service.
    FullZoom.init();
    PanelUI.init(shouldSuppressPopupNotifications);

    UpdateUrlbarSearchSplitterState();

    BookmarkingUI.init();
    gURLBar.delayedStartupInit();
    if (Services.prefs.getBoolPref("browser.search.widget.new", false)) {
      document.getElementById("searchbar-new")?.delayedStartupInit();
    }
    gProtectionsHandler.init();
    gTrustPanelHandler.init();

    let safeMode = document.getElementById("helpSafeMode");
    if (Services.appinfo.inSafeMode) {
      document.l10n.setAttributes(safeMode, "menu-help-exit-troubleshoot-mode");
      safeMode.setAttribute(
        "appmenu-data-l10n-id",
        "appmenu-help-exit-troubleshoot-mode"
      );
    }

    // BiDi UI
    gBidiUI = isBidiEnabled();
    if (gBidiUI) {
      document.getElementById("documentDirection-separator").hidden = false;
      document.getElementById("documentDirection-swap").hidden = false;
      document.getElementById("textfieldDirection-separator").hidden = false;
      document.getElementById("textfieldDirection-swap").hidden = false;
    }

    // Setup click-and-hold gestures access to the session history
    // menus if global click-and-hold isn't turned on
    if (!Services.prefs.getBoolPref("ui.click_hold_context_menus", false)) {
      SetClickAndHoldHandlers();
    }

    function initBackForwardButtonTooltip(tooltipId, l10nId, shortcutId) {
      let shortcut = document.getElementById(shortcutId);
      shortcut = ShortcutUtils.prettifyShortcut(shortcut);

      let tooltip = document.getElementById(tooltipId);
      document.l10n.setAttributes(tooltip, l10nId, { shortcut });
    }

    initBackForwardButtonTooltip(
      "back-button-tooltip-description",
      "navbar-tooltip-back-2",
      "goBackKb"
    );

    initBackForwardButtonTooltip(
      "forward-button-tooltip-description",
      "navbar-tooltip-forward-2",
      "goForwardKb"
    );

    PlacesToolbarHelper.init();

    ctrlTab.readPref();
    Services.prefs.addObserver(ctrlTab.prefName, ctrlTab);

    ReducedProtectionNotification.observePref();

    // The object handling the downloads indicator is initialized here in the
    // delayed startup function, but the actual indicator element is not loaded
    // unless there are downloads to be displayed.
    DownloadsButton.initializeIndicator();

    if (AppConstants.platform != "macosx") {
      updateEditUIVisibility();
      let placesContext = document.getElementById("placesContext");
      placesContext.addEventListener("popupshowing", updateEditUIVisibility);
      placesContext.addEventListener("popuphiding", updateEditUIVisibility);
    }

    FullScreen.init();

    if (AppConstants.MOZ_DATA_REPORTING) {
      gDataNotificationInfoBar.init();
    }

    gExtensionsNotifications.init();

    let wasMinimized = window.windowState == window.STATE_MINIMIZED;
    window.addEventListener("sizemodechange", () => {
      let isMinimized = window.windowState == window.STATE_MINIMIZED;
      if (wasMinimized != isMinimized) {
        wasMinimized = isMinimized;
        UpdatePopupNotificationsVisibility();
      }
    });

    window.addEventListener("mousemove", MousePosTracker);
    window.addEventListener("mouseout", MousePosTracker);
    window.addEventListener("dragover", MousePosTracker);

    // aHTMLTooltip is used for both the browser UI and in-process <browser>s.
    // Set an attribute for in-process pages such as about:preferences, so we
    // can adjust the tooltip style (e.g. follow content's preferred color
    // scheme) for that case. We only do this for tabbrowser <browser>s, since
    // other in-process <browser>s (e.g. the sidebar) follow the chrome's style.
    let htmlTooltip = document.getElementById("aHTMLTooltip");
    htmlTooltip.addEventListener("popupshowing", () => {
      let browser =
        htmlTooltip.triggerNode?.documentGlobal.browsingContext.top
          .embedderElement;
      htmlTooltip.toggleAttribute(
        "contenttooltip",
        browser?.getTabBrowser() == gBrowser
      );
    });

    gNavToolbox.addEventListener("customizationstarting", CustomizationHandler);
    gNavToolbox.addEventListener("aftercustomization", CustomizationHandler);

    SessionStore.promiseInitialized.then(() => {
      // Bail out if the window has been closed in the meantime.
      if (window.closed) {
        return;
      }

      // Enable the Restore Last Session command if needed
      gRestoreLastSessionObserver.init();

      SidebarController.startDelayedLoad();

      PanicButtonNotifier.init();
    });

    if (BrowserHandler.kiosk) {
      // We don't modify popup windows for kiosk mode
      if (!gURLBar.readOnly) {
        window.fullScreen = true;
      }
    }

    if (Services.policies.status === Services.policies.ACTIVE) {
      if (!Services.policies.isAllowed("hideShowMenuBar")) {
        document
          .getElementById("toolbar-menubar")
          .removeAttribute("toolbarname");
      }
      if (!Services.policies.isAllowed("profileImport")) {
        document.documentElement.setAttribute("disableprofileimport", "true");
      }
      if (!Services.policies.isAllowed("filepickers")) {
        let savePageCommand = document.getElementById("Browser:SavePage");
        let openFileCommand = document.getElementById("Browser:OpenFile");

        savePageCommand.setAttribute("disabled", "true");
        openFileCommand.setAttribute("disabled", "true");

        document.addEventListener("FilePickerBlocked", function (event) {
          let browser = event.target;

          let notificationBox = browser
            .getTabBrowser()
            ?.getNotificationBox(browser);

          // Prevent duplicate notifications
          if (
            notificationBox &&
            !notificationBox.getNotificationWithValue("filepicker-blocked")
          ) {
            notificationBox.appendNotification("filepicker-blocked", {
              label: {
                "l10n-id": "filepicker-blocked-infobar",
              },
              priority: notificationBox.PRIORITY_INFO_LOW,
            });
          }
        });
      }
      let policies = Services.policies.getActivePolicies();
      if ("ManagedBookmarks" in policies) {
        let managedBookmarks = policies.ManagedBookmarks;
        let children = managedBookmarks.filter(
          child => !("toplevel_name" in child)
        );
        if (children.length) {
          let managedBookmarksButton =
            document.createXULElement("toolbarbutton");
          managedBookmarksButton.setAttribute("id", "managed-bookmarks");
          managedBookmarksButton.setAttribute("class", "bookmark-item");
          let toplevel = managedBookmarks.find(
            element => "toplevel_name" in element
          );
          if (toplevel) {
            managedBookmarksButton.setAttribute(
              "label",
              toplevel.toplevel_name
            );
          } else {
            document.l10n.setAttributes(
              managedBookmarksButton,
              "managed-bookmarks"
            );
          }
          managedBookmarksButton.setAttribute("context", "placesContext");
          managedBookmarksButton.setAttribute("container", "true");
          managedBookmarksButton.setAttribute("removable", "false");
          managedBookmarksButton.setAttribute("type", "menu");

          let managedBookmarksPopup = document.createXULElement("menupopup");
          managedBookmarksPopup.setAttribute("id", "managed-bookmarks-popup");
          managedBookmarksPopup.addEventListener("command", event =>
            PlacesToolbarHelper.openManagedBookmark(event)
          );
          managedBookmarksPopup.addEventListener(
            "dragover",
            event => (event.dataTransfer.effectAllowed = "none")
          );
          managedBookmarksPopup.addEventListener("dragstart", event =>
            PlacesToolbarHelper.onDragStartManaged(event)
          );
          managedBookmarksPopup.addEventListener("popupshowing", event =>
            PlacesToolbarHelper.populateManagedBookmarks(event.currentTarget)
          );
          managedBookmarksPopup.setAttribute("placespopup", "true");
          managedBookmarksPopup.toggleAttribute("nonnative", true);
          managedBookmarksPopup.setAttribute("is", "places-popup");
          managedBookmarksPopup.classList.add("toolbar-menupopup");
          managedBookmarksButton.appendChild(managedBookmarksPopup);

          gNavToolbox.palette.appendChild(managedBookmarksButton);

          CustomizableUI.ensureWidgetPlacedInWindow(
            "managed-bookmarks",
            window
          );

          // Add button if it doesn't exist
          if (!CustomizableUI.getPlacementOfWidget("managed-bookmarks")) {
            CustomizableUI.addWidgetToArea(
              "managed-bookmarks",
              CustomizableUI.AREA_BOOKMARKS,
              0
            );
          }
        }
      }
    }

    CaptivePortalWatcher.delayedStartup();

    SessionStore.promiseAllWindowsRestored.then(() => {
      this._schedulePerWindowIdleTasks();
      document.documentElement.setAttribute("sessionrestored", "true");
    });

    this.delayedStartupFinished = true;
    _resolveDelayedStartup();
    Services.obs.notifyObservers(window, "browser-delayed-startup-finished");
    Glean.browserTimings.startupTimeline.delayedStartupFinished.set(
      Services.telemetry.msSinceProcessStart()
    );
    // We've announced that delayed startup has finished. Do not add code past this point.
  },

  /**
   * Resolved on the first MozLayerTreeReady and next MozAfterPaint in the
   * parent process.
   */
  get firstContentWindowPaintPromise() {
    return this._firstContentWindowPaintDeferred.promise;
  },

  _setInitialFocus() {
    let initiallyFocusedElement = document.commandDispatcher.focusedElement;

    // To prevent startup flicker, the urlbar has the 'focused' attribute set
    // by default. If we are not sure the urlbar will be focused in this
    // window, we need to remove the attribute before first paint.
    // TODO (bug 1629956): The urlbar having the 'focused' attribute by default
    // isn't a useful optimization anymore since UrlbarInput needs layout
    // information to focus the urlbar properly.
    let shouldRemoveFocusedAttribute = true;

    this._callWithURIToLoad(uriToLoad => {
      if (
        isBlankPageURL(uriToLoad) ||
        uriToLoad == "about:privatebrowsing" ||
        this.getTabToAdopt()?.isEmpty
      ) {
        gURLBar.select();
        shouldRemoveFocusedAttribute = false;
        return;
      }

      // If the initial browser is remote, in order to optimize for first paint,
      // we'll defer switching focus to that browser until it has painted.
      // Otherwise use a regular promise to guarantee that mutationobserver
      // microtasks that could affect focusability have run.
      let promise = gBrowser.selectedBrowser.isRemoteBrowser
        ? this.firstContentWindowPaintPromise
        : Promise.resolve();

      promise.then(() => {
        // If focus didn't move while we were waiting, we're okay to move to
        // the browser.
        if (
          document.commandDispatcher.focusedElement == initiallyFocusedElement
        ) {
          gBrowser.selectedBrowser.focus();
        }
      });
    });

    // Delay removing the attribute using requestAnimationFrame to avoid
    // invalidating styles multiple times in a row if uriToLoadPromise
    // resolves before first paint.
    if (shouldRemoveFocusedAttribute) {
      window.requestAnimationFrame(() => {
        if (shouldRemoveFocusedAttribute) {
          gURLBar.removeAttribute("focused");
        }
      });
    }
  },

  _handleURIToLoad() {
    this._callWithURIToLoad(uriToLoad => {
      if (!uriToLoad) {
        // We don't check whether window.arguments[5] (userContextId) is set
        // because tabbrowser.js takes care of that for the initial tab.
        return;
      }

      // We don't check if uriToLoad is a XULElement because this case has
      // already been handled before first paint, and the argument cleared.
      if (Array.isArray(uriToLoad)) {
        // This function throws for certain malformed URIs, so use exception handling
        // so that we don't disrupt startup
        try {
          gBrowser.loadTabs(uriToLoad, {
            inBackground: false,
            replace: true,
            // See below for the semantics of window.arguments. Only the minimum is supported.
            userContextId: window.arguments[5],
            triggeringPrincipal:
              window.arguments[8] ||
              Services.scriptSecurityManager.getSystemPrincipal(),
            allowInheritPrincipal: window.arguments[9],
            policyContainer: window.arguments[10],
            fromExternal: true,
          });
        } catch (e) {}
      } else if (window.arguments.length >= 3) {
        // window.arguments[1]: extraOptions (nsIPropertyBag)
        //                 [2]: referrerInfo (nsIReferrerInfo)
        //                 [3]: postData (nsIInputStream)
        //                 [4]: allowThirdPartyFixup (bool)
        //                 [5]: userContextId (int)
        //                 [6]: originPrincipal (nsIPrincipal)
        //                 [7]: originStoragePrincipal (nsIPrincipal)
        //                 [8]: triggeringPrincipal (nsIPrincipal)
        //                 [9]: allowInheritPrincipal (bool)
        //                 [10]: policyContainer (nsIPolicyContainer)
        //                 [11]: nsOpenWindowInfo
        let userContextId =
          window.arguments[5] != undefined
            ? window.arguments[5]
            : Ci.nsIScriptSecurityManager.DEFAULT_USER_CONTEXT_ID;

        let hasValidUserGestureActivation = undefined;
        let textDirectiveUserActivation = undefined;
        let fromExternal = undefined;
        let globalHistoryOptions = undefined;
        let triggeringRemoteType = undefined;
        let forceAllowDataURI = false;
        let schemelessInput = Ci.nsILoadInfo.SchemelessInputTypeUnset;
        if (window.arguments[1]) {
          if (!(window.arguments[1] instanceof Ci.nsIPropertyBag2)) {
            throw new Error(
              "window.arguments[1] must be null or Ci.nsIPropertyBag2!"
            );
          }

          let extraOptions = window.arguments[1];
          if (extraOptions.hasKey("hasValidUserGestureActivation")) {
            hasValidUserGestureActivation = extraOptions.getPropertyAsBool(
              "hasValidUserGestureActivation"
            );
          }
          if (extraOptions.hasKey("textDirectiveUserActivation")) {
            textDirectiveUserActivation = extraOptions.getPropertyAsBool(
              "textDirectiveUserActivation"
            );
          }
          if (extraOptions.hasKey("fromExternal")) {
            fromExternal = extraOptions.getPropertyAsBool("fromExternal");
          }
          if (extraOptions.hasKey("triggeringSponsoredURL")) {
            globalHistoryOptions = {
              triggeringSponsoredURL: extraOptions.getPropertyAsACString(
                "triggeringSponsoredURL"
              ),
            };
            if (extraOptions.hasKey("triggeringSponsoredURLVisitTimeMS")) {
              globalHistoryOptions.triggeringSponsoredURLVisitTimeMS =
                extraOptions.getPropertyAsUint64(
                  "triggeringSponsoredURLVisitTimeMS"
                );
            }
            if (extraOptions.hasKey("triggeringSource")) {
              globalHistoryOptions.triggeringSource =
                extraOptions.getPropertyAsACString("triggeringSource");
            }
          }
          if (extraOptions.hasKey("triggeringRemoteType")) {
            triggeringRemoteType = extraOptions.getPropertyAsACString(
              "triggeringRemoteType"
            );
          }
          if (extraOptions.hasKey("forceAllowDataURI")) {
            forceAllowDataURI =
              extraOptions.getPropertyAsBool("forceAllowDataURI");
          }
          if (extraOptions.hasKey("schemelessInput")) {
            schemelessInput =
              extraOptions.getPropertyAsUint32("schemelessInput");
          }
        }

        try {
          openLinkIn(uriToLoad, "current", {
            referrerInfo: window.arguments[2] || null,
            postData: window.arguments[3] || null,
            allowThirdPartyFixup: window.arguments[4] || false,
            userContextId,
            // pass the origin principal (if any) and force its use to create
            // an initial about:blank viewer if present:
            originPrincipal: window.arguments[6],
            originStoragePrincipal: window.arguments[7],
            triggeringPrincipal: window.arguments[8],
            // TODO fix allowInheritPrincipal to default to false.
            // Default to true unless explicitly set to false because of bug 1475201.
            allowInheritPrincipal: window.arguments[9] !== false,
            policyContainer: window.arguments[10],
            forceAboutBlankViewerInCurrent: !!window.arguments[6],
            forceAllowDataURI,
            hasValidUserGestureActivation,
            textDirectiveUserActivation,
            fromExternal,
            globalHistoryOptions,
            triggeringRemoteType,
            schemelessInput,
          });
        } catch (e) {
          console.error(e);
        }

        window.focus();
      } else {
        // Note: loadOneOrMoreURIs *must not* be called if window.arguments.length >= 3.
        // Such callers expect that window.arguments[0] is handled as a single URI.
        loadOneOrMoreURIs(uriToLoad, {
          newWindowLoad: true,
        });
      }
    });
  },

  /**
   * Use this function as an entry point to schedule tasks that
   * need to run once per window after startup, and can be scheduled
   * by using an idle callback.
   *
   * The functions scheduled here will fire from idle callbacks
   * once every window has finished being restored by session
   * restore, and after the equivalent only-once tasks
   * have run (from _scheduleStartupIdleTasks in BrowserGlue.sys.mjs).
   */
  _schedulePerWindowIdleTasks() {
    // Bail out if the window has been closed in the meantime.
    if (window.closed) {
      return;
    }

    function scheduleIdleTask(func, options) {
      requestIdleCallback(function idleTaskRunner() {
        if (!window.closed) {
          func();
        }
      }, options);
    }

    scheduleIdleTask(() => {
      // Initialize the Sync UI
      gSync.init();
    });

    scheduleIdleTask(() => {
      // Read prefers-reduced-motion setting
      let reduceMotionQuery = window.matchMedia(
        "(prefers-reduced-motion: reduce)"
      );
      function readSetting() {
        gReduceMotionSetting = reduceMotionQuery.matches;
      }
      reduceMotionQuery.addListener(readSetting);
      readSetting();
    });

    scheduleIdleTask(() => {
      // setup simple gestures support
      gGestureSupport.init(true);

      // setup history swipe animation
      gHistorySwipeAnimation.init();
    });

    scheduleIdleTask(() => {
      gBrowserThumbnails.init();
    });

    scheduleIdleTask(
      () => {
        // Initialize the download manager some time after the app starts so that
        // auto-resume downloads begin (such as after crashing or quitting with
        // active downloads) and speeds up the first-load of the download manager UI.
        // If the user manually opens the download manager before the timeout, the
        // downloads will start right away, and initializing again won't hurt.
        try {
          DownloadsCommon.initializeAllDataLinks();
          if (AppConstants.platform == "macosx") {
            ChromeUtils.importESModule(
              "moz-src:///browser/components/downloads/DownloadsMacFinderProgress.sys.mjs"
            ).DownloadsMacFinderProgress.register();
          } else {
            ChromeUtils.importESModule(
              "moz-src:///browser/components/downloads/DownloadsTaskbar.sys.mjs"
            )
              .DownloadsTaskbar.registerIndicator(window)
              .catch(ex => {
                console.error(ex);
              });
          }
        } catch (ex) {
          console.error(ex);
        }
      },
      { timeout: 10000 }
    );

    if (Win7Features) {
      scheduleIdleTask(() => Win7Features.onOpenWindow());
    }

    scheduleIdleTask(async () => {
      NewTabPagePreloading.maybeCreatePreloadedBrowser(window);
    });

    scheduleIdleTask(() => {
      gGfxUtils.init();
    });

    scheduleIdleTask(async () => {
      await gProfiles.init();
    });

    // This should always go last, since the idle tasks (except for the ones with
    // timeouts) should execute in order. Note that this observer notification is
    // not guaranteed to fire, since the window could close before we get here.
    scheduleIdleTask(() => {
      this.idleTasksFinished.resolve();
      Services.obs.notifyObservers(
        window,
        "browser-idle-startup-tasks-finished"
      );
    });
  },

  // Returns the URI(s) to load at startup if it is immediately known, or a
  // promise resolving to the URI to load.
  get uriToLoadPromise() {
    delete this.uriToLoadPromise;
    return (this.uriToLoadPromise = (function () {
      // window.arguments[0]: URI to load (string), or an nsIArray of
      //                      nsISupportsStrings to load, or a xul:tab of
      //                      a tabbrowser, which will be replaced by this
      //                      window (for this case, all other arguments are
      //                      ignored).
      let uri = window.arguments?.[0];
      if (!uri || window.XULElement.isInstance(uri)) {
        return null;
      }

      let defaultArgs = BrowserHandler.defaultArgs;

      // If the given URI is different from the homepage, we want to load it.
      if (uri != defaultArgs) {
        AboutNewTab.noteNonDefaultStartup();

        if (uri instanceof Ci.nsIArray) {
          // Transform the nsIArray of nsISupportsString's into a JS Array of
          // JS strings.
          return Array.from(
            uri.enumerate(Ci.nsISupportsString),
            supportStr => supportStr.data
          );
        } else if (uri instanceof Ci.nsISupportsString) {
          return uri.data;
        }
        return uri;
      }

      // The URI appears to be the the homepage. We want to load it only if
      // session restore isn't about to override the homepage.
      let willOverride = SessionStartup.willOverrideHomepage;
      if (typeof willOverride == "boolean") {
        return willOverride ? null : uri;
      }
      return willOverride.then(willOverrideHomepage =>
        willOverrideHomepage ? null : uri
      );
    })());
  },

  // Calls the given callback with the URI to load at startup.
  // Synchronously if possible, or after uriToLoadPromise resolves otherwise.
  _callWithURIToLoad(callback) {
    let uriToLoad = this.uriToLoadPromise;
    if (uriToLoad && uriToLoad.then) {
      uriToLoad.then(callback);
    } else {
      callback(uriToLoad);
    }
  },

  onUnload() {
    BrowserUtils.callModulesFromCategory(
      { categoryName: "browser-window-unload-begin", jsGlobal: globalThis },
      window
    );

    // In certain scenarios it's possible for unload to be fired before onload,
    // (e.g. if the window is being closed after browser.js loads but before the
    // load completes). In that case, there's nothing to do here.
    if (!this._loadHandled) {
      return;
    }

    gGestureSupport.init(false);

    gHistorySwipeAnimation.uninit();

    FullScreen.uninit();

    gSync.uninit();

    gExtensionsNotifications.uninit();

    try {
      gBrowser.removeProgressListener(window.XULBrowserWindow);
      gBrowser.removeTabsProgressListener(window.TabsProgressListener);
    } catch (ex) {}

    PlacesToolbarHelper.uninit();

    BookmarkingUI.uninit();

    // Bug 1952900 to allow switching to unload category without leaking
    ChromeUtils.importESModule(
      "moz-src:///browser/components/genai/LinkPreview.sys.mjs"
    ).LinkPreview.teardown(window);

    BrowserUtils.callModulesFromCategory(
      { categoryName: "browser-window-unload", jsGlobal: globalThis },
      window
    );

    // Now either cancel delayedStartup, or clean up the services initialized from
    // it.
    if (this._boundDelayedStartup) {
      this._cancelDelayedStartup();
    } else {
      if (Win7Features) {
        Win7Features.onCloseWindow();
      }
      Services.prefs.removeObserver(ctrlTab.prefName, ctrlTab);
      ctrlTab.uninit();
      gBrowserThumbnails.uninit();
      gProtectionsHandler.uninit();
      gTrustPanelHandler.uninit();
      FullZoom.destroy();

      Services.obs.removeObserver(gIdentityHandler, "perm-changed");
      Services.obs.removeObserver(gRemoteControl, "devtools-socket");
      Services.obs.removeObserver(gRemoteControl, "marionette-listening");
      Services.obs.removeObserver(gRemoteControl, "remote-listening");
      Services.obs.removeObserver(
        gSessionHistoryObserver,
        "browser:purge-session-history"
      );
      Services.obs.removeObserver(
        gStoragePressureObserver,
        "QuotaManager::StoragePressure"
      );
      Services.obs.removeObserver(gXPInstallObserver, "addon-install-disabled");
      Services.obs.removeObserver(gXPInstallObserver, "addon-install-started");
      Services.obs.removeObserver(gXPInstallObserver, "addon-install-blocked");
      Services.obs.removeObserver(
        gXPInstallObserver,
        "addon-install-fullscreen-blocked"
      );
      Services.obs.removeObserver(
        gXPInstallObserver,
        "addon-install-origin-blocked"
      );
      Services.obs.removeObserver(
        gXPInstallObserver,
        "addon-install-policy-blocked"
      );
      Services.obs.removeObserver(
        gXPInstallObserver,
        "addon-install-webapi-blocked"
      );
      Services.obs.removeObserver(gXPInstallObserver, "addon-install-failed");
      Services.obs.removeObserver(
        gXPInstallObserver,
        "addon-install-confirmation"
      );
      Services.obs.removeObserver(gKeywordURIFixup, "keyword-uri-fixup");
      Services.obs.removeObserver(
        gLocaleChangeObserver,
        "intl:app-locales-changed"
      );
      Services.obs.removeObserver(
        this._translationsEnabledStateObserver,
        "translations:enabled-state-changed"
      );
      Services.obs.removeObserver(
        gSerialDeviceObserver,
        "serial-device-state-changed"
      );

      BrowserOffline.uninit();
      PanelUI.uninit();
    }

    BrowserUtils.callModulesFromCategory(
      {
        categoryName: "browser-window-unload-tabbrowser",
        jsGlobal: globalThis,
      },
      window
    );
    window.XULBrowserWindow = null;
    window.docShell.treeOwner
      .QueryInterface(Ci.nsIInterfaceRequestor)
      .getInterface(Ci.nsIAppWindow).XULBrowserWindow = null;

    BrowserUtils.callModulesFromCategory(
      { categoryName: "browser-window-final-unload", jsGlobal: globalThis },
      window
    );
  },
};

// Lunera: the old workspaces are now Spaces (gLumenSpaces in lumen-workspaces-ui.js).
// This thin wrapper keeps older callers working.
var gLumenWorkspaces = {
  init() {
    gLumenSpaces.init();
  },
  list() {
    return gLumenSpaces.list();
  },
  current() {
    return gLumenSpaces.current();
  },
  tabWorkspace(tab) {
    return gLumenSpaces.tabSpace(tab);
  },
  switchTo(id) {
    gLumenSpaces.switchTo(id);
  },
  moveTab(tab, id) {
    gLumenSpaces.moveTabs([tab], id);
  },
  remove(id) {
    gLumenSpaces.remove(id);
  },
  apply() {
    gLumenSpaces.apply();
  },
};

// Lunera main menu: commands of the entries that Firefox does not handle.
var gLumenAppMenu = {
  THEMES: ["system", "light", "dark"],

  currentTheme() {
    if (!Services.prefs.prefHasUserValue("ui.systemUsesDarkTheme")) {
      return "system";
    }
    if (Services.prefs.getIntPref("ui.systemUsesDarkTheme") === 1) {
      return "dark";
    }
    return "light";
  },

  setTheme(theme) {
    if (theme === "system") {
      Services.prefs.clearUserPref("ui.systemUsesDarkTheme");
    } else {
      Services.prefs.setIntPref(
        "ui.systemUsesDarkTheme",
        theme === "dark" ? 1 : 0
      );
    }
    Services.prefs.setStringPref("lumen.design.tone", "");
    this.showTheme();
  },

  showTheme() {
    const current = this.currentTheme();
    for (const theme of this.THEMES) {
      const button = document.getElementById("lumen-appMenu-theme-" + theme);
      if (button) {
        button.toggleAttribute("checked", theme === current);
        button.setAttribute("aria-pressed", theme === current);
      }
    }
    const reset = document.getElementById("appMenu-zoomReset-button2");
    if (reset) {
      document.l10n.formatMessages(["lumen-appmenu-zoom-reset"]).then(([message]) => {
        const text = message?.attributes?.find(a => a.name == "tooltiptext")?.value;
        if (text) {
          reset.setAttribute("tooltiptext", text);
        }
      });
    }
  },

  SETTINGS_URL: "chrome://browser/content/lumen/altui/settings.html",

  openSettings(hash = "") {
    switchToTabHavingURI(this.SETTINGS_URL + hash, true, {
      ignoreFragment: "whenComparingAndReplace",
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    });
  },

  VPN_STATES: {
    off: ["Aus", "Off"],
    connecting: ["Verbindet …", "Connecting …"],
    connected: ["Verbunden", "Connected"],
    down: ["Keine Verbindung", "No connection"],
    stalled: ["Keine Verbindung", "No connection"],
    none: ["Nicht eingerichtet", "Not set up"],
  },

  vpn() {
    return ChromeUtils.importESModule("chrome://browser/content/LuneraVpn.sys.mjs").LuneraVpn;
  },

  async showVpn() {
    if (!Services.prefs.getBoolPref("lunera.private.edition", false)) {
      return;
    }
    const before = document.getElementById("lumen-appMenu-theme");
    if (!before) {
      return;
    }
    let row = document.getElementById("lumen-appMenu-vpn");
    if (!row) {
      row = document.createXULElement("toolbaritem");
      row.id = "lumen-appMenu-vpn";
      row.className = "subviewbutton toolbaritem-combined-buttons";
      row.setAttribute("closemenu", "none");
      const name = document.createXULElement("label");
      name.className = "toolbarbutton-text";
      name.setAttribute("value", "VPN");
      const state = document.createXULElement("label");
      state.id = "lumen-appMenu-vpn-state";
      const toggle = document.createElement("moz-toggle");
      toggle.id = "lumen-appMenu-vpn-toggle";
      toggle.setAttribute("aria-label", "VPN");
      toggle.addEventListener("toggle", async () => {
        try {
          await this.vpn().setEnabled(toggle.pressed);
        } catch (e) {}
        this.showVpn();
      });
      const setup = document.createXULElement("toolbarbutton");
      setup.id = "lumen-appMenu-vpn-setup";
      setup.className = "subviewbutton";
      setup.addEventListener("command", () => {
        PanelUI.hide();
        this.openSettings("#vpn");
      });
      row.append(name, state, toggle, setup);
      before.before(row);
      Services.obs.addObserver(() => {
        if (PanelUI.panel?.state == "open") {
          this.showVpn();
        }
      }, "lunera-vpn-changed");
    }
    const st = await this.vpn().status();
    row.hidden = !st.available;
    const key = st.configured ? st.state : "none";
    const state = document.getElementById("lumen-appMenu-vpn-state");
    state.setAttribute("value", lumenUiText(this.VPN_STATES[key] || this.VPN_STATES.off));
    const toggle = document.getElementById("lumen-appMenu-vpn-toggle");
    toggle.hidden = !st.configured;
    toggle.pressed = !!st.enabled;
    const setup = document.getElementById("lumen-appMenu-vpn-setup");
    setup.hidden = st.configured;
    setup.setAttribute("label", lumenUiText(["Einrichten", "Set up"]));
  },

  onCommand(event) {
    const target = event.target;
    switch (target.id) {
      case "lumen-appMenu-tools-button":
        PanelUI.showSubView("lumen-appMenu-toolsView", target);
        break;
      case "lumen-appMenu-devtools-button":
        PanelUI.hide();
        document
          .getElementById("key_toggleToolbox")
          ?.dispatchEvent(new Event("command"));
        break;
      case "lumen-appMenu-permissions":
        PanelUI.hide();
        BrowserCommands.pageInfo(null, "permTab");
        break;
      default:
        if (target.classList?.contains("lumen-theme-button")) {
          this.setTheme(target.dataset.theme);
        }
    }
  },

  init() {
    // Grau gibt es nicht mehr, wer es eingestellt hatte, bekommt Hell
    if (Services.prefs.getStringPref("lumen.design.tone", "") === "gray") {
      Services.prefs.setStringPref("lumen.design.tone", "");
    }
    window.addEventListener("command", event => this.onCommand(event), true);
    window.addEventListener(
      "ViewShowing",
      event => {
        if (event.target.id === "appMenu-mainView") {
          this.showTheme();
          this.showVpn();
        }
      },
      true
    );
  },
};
