/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/* Lunera Erweiterungen: kleines Fenster am Erweiterungsknopf statt der Seite about:addons.
 * Pro Erweiterung: Einstellungen, Anheften, Aktualisieren, Aus/Ein, Entfernen. */

var gLumenExtensions = {
  HIDE: new Set(["lumen-shield@lumen.browser"]),
  SETTINGS_URL: "chrome://browser/content/lumen/altui/settings.html",

  TEXT: {
    title: ["Erweiterungen", "Extensions"],
    count: ["%s installiert", "%s installed"],
    none: ["Keine Erweiterungen installiert", "No extensions installed"],
    off: ["Ausgeschaltet", "Off"],
    ready: ["Update bereit", "Update ready"],
    options: ["Einstellungen", "Settings"],
    pin: ["In der Leiste anheften", "Pin to toolbar"],
    unpin: ["Aus der Leiste lösen", "Unpin from toolbar"],
    more: ["Mehr", "More"],
    updateNow: ["Jetzt aktualisieren", "Update now"],
    check: ["Nach Update suchen", "Check for update"],
    noUpdate: ["Kein Update verfügbar", "No update available"],
    turnOff: ["Ausschalten", "Turn off"],
    turnOn: ["Einschalten", "Turn on"],
    remove: ["Entfernen …", "Remove …"],
    removeAsk: ["„%s“ entfernen?", "Remove “%s”?"],
    fromFile: ["Aus Datei installieren …", "Install from file …"],
    browse: ["Erweiterungen finden …", "Find extensions …"],
  },

  t(key, arg) {
    const s = lumenUiText(this.TEXT[key] || [key, key]);
    return arg === undefined ? s : s.replace("%s", arg);
  },

  get AM() {
    return ChromeUtils.importESModule("resource://gre/modules/AddonManager.sys.mjs").AddonManager;
  },

  init() {
    if (this.panel || !window.gUnifiedExtensions || !window.BrowserAddonUI) {
      return;
    }
    const panel = document.createXULElement("panel");
    panel.id = "lumen-ext-panel";
    panel.setAttribute("role", "dialog");
    panel.setAttribute("noautofocus", "true");
    panel.addEventListener("popupshowing", e => {
      if (e.target == panel) {
        this.build().catch(console.error);
      }
    });
    document.getElementById("mainPopupSet").append(panel);
    this.panel = panel;

    const ue = gUnifiedExtensions;
    const origToggle = ue.togglePanel.bind(ue);
    ue.togglePanel = (ev, reason) => {
      if (reason == "extension_browser_action_popup" || CustomizationHandler.isCustomizing()) {
        return origToggle(ev, reason);
      }
      if (
        ev &&
        ((ev.type == "mousedown" && ev.button !== 0) ||
          (ev.type == "keypress" && ev.charCode !== KeyEvent.DOM_VK_SPACE && ev.keyCode !== KeyEvent.DOM_VK_RETURN))
      ) {
        return Promise.resolve();
      }
      this.toggle();
      return Promise.resolve();
    };

    BrowserAddonUI.openAddonsMgr = async view => {
      const m = /^addons:\/\/detail\/([^/]+)/.exec(view || "");
      if (m) {
        const addon = await this.AM.getAddonByID(decodeURIComponent(m[1]));
        if (addon?.optionsURL && addon.isActive) {
          this.openOptions(addon);
          return null;
        }
      }
      this.open();
      return null;
    };

    this.pinLockOnce();
    gBrowser.addTabsProgressListener(this);
    window.addEventListener("unload", () => gBrowser.removeTabsProgressListener(this), { once: true });
  },

  // Lunera Vault bekommt einmalig seinen Platz oben rechts in der Leiste
  pinLockOnce() {
    const PREF = "lumen.lock.toolbarPinned";
    if (Services.prefs.getBoolPref(PREF, false)) {
      return;
    }
    const id = "lock_lumen_browser-browser-action";
    const place = () => {
      if (!CustomizableUI.getPlacementOfWidget(id)) {
        return false;
      }
      Services.prefs.setBoolPref(PREF, true);
      gUnifiedExtensions.pinToToolbar(id, true);
      return true;
    };
    if (!place()) {
      const l = {
        onWidgetAfterCreation: w => {
          if (w == id && place()) {
            CustomizableUI.removeListener(l);
          }
        },
      };
      CustomizableUI.addListener(l);
      window.addEventListener("unload", () => CustomizableUI.removeListener(l), { once: true });
    }
  },

  // about:addons gibt es nicht mehr: Aufrufe landen bei den Erweiterungen in den Einstellungen
  onLocationChange(browser, webProgress, request, location) {
    if (webProgress.isTopLevel && location?.spec.startsWith("about:addons")) {
      browser.fixupAndLoadURIString(this.SETTINGS_URL + "#erweiterungen", {
        triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
      });
    }
  },

  anchor() {
    for (const id of ["unified-extensions-button", "PanelUI-menu-button"]) {
      const el = document.getElementById(id);
      if (el && !el.hidden && el.getBoundingClientRect().width) {
        return el;
      }
    }
    return document.getElementById("nav-bar");
  },

  open() {
    if (this.panel.state == "closed") {
      this.panel.openPopup(this.anchor(), "bottomright topright", 0, 6);
    }
  },

  toggle() {
    if (this.panel.state == "open" || this.panel.state == "showing") {
      this.panel.hidePopup();
    } else {
      this.open();
    }
  },

  html(tag, cls, text) {
    const el = document.createElementNS("http://www.w3.org/1999/xhtml", tag);
    if (cls) {
      el.className = cls;
    }
    if (text) {
      el.textContent = text;
    }
    return el;
  },

  iconBtn(icon, label, onClick) {
    const b = this.html("button", "lumen-ext-btn");
    b.type = "button";
    b.setAttribute("icon", icon);
    b.title = label;
    b.setAttribute("aria-label", label);
    b.addEventListener("click", onClick);
    return b;
  },

  widgetId(addon) {
    const { ExtensionCommon } = ChromeUtils.importESModule("resource://gre/modules/ExtensionCommon.sys.mjs");
    return ExtensionCommon.makeWidgetId(addon.id) + "-browser-action";
  },

  isPinned(addon) {
    const p = CustomizableUI.getPlacementOfWidget(this.widgetId(addon));
    return !!p && p.area != CustomizableUI.AREA_ADDONS;
  },

  updateInstall(addon) {
    return addon.updateInstall || addon.pendingUpgrade?.install || null;
  },

  openOptions(addon) {
    this.panel.hidePopup();
    openTrustedLinkIn(addon.optionsURL, "tab");
  },

  async build() {
    const all = await this.AM.getAddonsByTypes(["extension"]);
    const list = all
      .filter(a => !a.isBuiltin && !a.isSystem && !a.hidden && !this.HIDE.has(a.id))
      .sort((a, b) => String(a.name || a.id).localeCompare(String(b.name || b.id)));
    const head = this.html("div", "lumen-ext-head");
    head.append(this.html("b", null, this.t("title")));
    if (list.length) {
      head.append(this.html("span", null, this.t("count", list.length)));
    }
    const box = this.html("div", "lumen-ext-list");
    for (const a of list) {
      box.append(this.row(a));
    }
    if (!list.length) {
      box.append(this.html("div", "lumen-ext-empty", this.t("none")));
    }
    const foot = this.html("div", "lumen-ext-foot");
    const file = this.html("button", "lumen-ext-action", this.t("fromFile"));
    file.type = "button";
    file.setAttribute("icon", "folder");
    file.addEventListener("click", () => {
      this.panel.hidePopup();
      this.installFromFile().catch(console.error);
    });
    const store = this.html("button", "lumen-ext-action", this.t("browse"));
    store.type = "button";
    store.setAttribute("icon", "puzzle");
    store.addEventListener("click", () => {
      this.panel.hidePopup();
      this.openStore();
    });
    foot.append(file, store);
    const card = this.html("div", "lumen-ext-card");
    card.append(head, box, foot);
    this.panel.replaceChildren(card);
  },

  row(a) {
    const row = this.html("div", "lumen-ext-row");
    row.toggleAttribute("off", !a.isActive);
    const tile = this.html("span", "lumen-ext-tile");
    const url = a.iconURL || a.icons?.[32] || a.icons?.[48];
    if (url) {
      const img = this.html("img");
      img.src = url;
      img.alt = "";
      tile.append(img);
    }
    const txt = this.html("span", "lumen-ext-txt");
    txt.append(this.html("b", null, a.name || a.id));
    const upd = this.updateInstall(a);
    const meta = !a.isActive ? this.t("off") : upd ? this.t("ready") : "";
    if (meta) {
      txt.append(this.html("span", null, meta));
    }
    row.append(tile, txt);
    if (a.isActive && a.optionsURL) {
      row.append(this.iconBtn("settings", this.t("options"), () => this.openOptions(a)));
    }
    if (a.isActive && CustomizableUI.getWidget(this.widgetId(a))?.provider) {
      const pinned = this.isPinned(a);
      const pin = this.iconBtn("pin", this.t(pinned ? "unpin" : "pin"), () => {
        gUnifiedExtensions.pinToToolbar(this.widgetId(a), !this.isPinned(a));
        this.build().catch(console.error);
      });
      pin.toggleAttribute("on", pinned);
      row.append(pin);
    }
    row.append(this.iconBtn("dots", this.t("more"), e => this.more(a, e.currentTarget)));
    return row;
  },

  more(a, anchor) {
    const menu = document.createXULElement("menupopup");
    menu.id = "lumen-ext-menu";
    const item = (label, fn) => {
      const mi = document.createXULElement("menuitem");
      mi.setAttribute("label", label);
      mi.addEventListener("command", () => fn().catch(console.error));
      menu.append(mi);
    };
    const upd = this.updateInstall(a);
    if (upd) {
      item(this.t("updateNow"), async () => {
        if (upd.state == this.AM.STATE_POSTPONED) {
          upd.continuePostponedInstall();
        } else {
          await this.installUpdate(upd);
        }
      });
    } else if (a.permissions & this.AM.PERM_CAN_UPGRADE) {
      item(this.t("check"), () => this.checkUpdate(a));
    }
    item(this.t(a.isActive ? "turnOff" : "turnOn"), async () => {
      await (a.isActive ? a.disable() : a.enable());
      this.build();
    });
    if (a.permissions & this.AM.PERM_CAN_UNINSTALL) {
      item(this.t("remove"), async () => {
        const ok = Services.prompt.confirm(window, this.t("title"), this.t("removeAsk", a.name || a.id));
        if (ok) {
          await a.uninstall();
          this.build();
        }
      });
    }
    menu.addEventListener("popuphidden", () => menu.remove(), { once: true });
    document.getElementById("mainPopupSet").append(menu);
    menu.openPopup(anchor, "after_end");
  },

  // Verlangt das Update neue Rechte, wird vorher gefragt wie in der Add-on-Verwaltung
  installUpdate(install) {
    const target = gBrowser.selectedBrowser;
    install.promptHandler = async ({ existingAddon, addon }) => {
      const old = existingAddon?.userPermissions;
      if (!old || Services.policies?.isAddonRequiredByPolicy(existingAddon.id)) {
        return;
      }
      const { Extension } = ChromeUtils.importESModule("resource://gre/modules/Extension.sys.mjs");
      const permissions = Extension.comparePermissions(old, addon.userPermissions);
      const consented = !existingAddon.hasDataCollectionPermissions && install.addonHasPreviousConsent;
      if (
        !permissions.origins.length &&
        !permissions.permissions.length &&
        (consented || !permissions.data_collection.length)
      ) {
        return;
      }
      await new Promise((resolve, reject) => {
        const info = { type: "update", addon, icon: addon.iconURL, install, permissions, resolve, reject };
        Services.obs.notifyObservers({ wrappedJSObject: { target, info } }, "webextension-permission-prompt");
      });
    };
    return install.install();
  },

  checkUpdate(a) {
    return new Promise(resolve => {
      a.findUpdates(
        {
          onUpdateAvailable: (addon, install) => {
            resolve(this.installUpdate(install));
          },
          onNoUpdateAvailable: () => {
            Services.prompt.alert(window, a.name || a.id, this.t("noUpdate"));
            resolve();
          },
        },
        this.AM.UPDATE_WHEN_USER_REQUESTED
      );
    });
  },

  openStore() {
    openTrustedLinkIn(Services.urlFormatter.formatURLPref("lunera.extensions.storeURL"), "tab");
  },

  async installFromFile() {
    const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
    fp.init(window.browsingContext, this.t("fromFile"), Ci.nsIFilePicker.modeOpen);
    fp.appendFilter(this.t("title"), "*.xpi;*.zip");
    fp.appendFilters(Ci.nsIFilePicker.filterAll);
    const res = await new Promise(r => fp.open(r));
    if (res !== Ci.nsIFilePicker.returnOK || !fp.file) {
      return;
    }
    const install = await this.AM.getInstallForFile(fp.file, null, { source: "file-url" });
    if (install && !install.error) {
      this.AM.installAddonFromAOM(gBrowser.selectedBrowser, document.documentURIObject, install);
    }
  },
};

window.addEventListener("load", () => gLumenExtensions.init(), { once: true });
