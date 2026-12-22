/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/* Lunera Konto im Browserfenster: Karte unten in der Seitenleiste (Tabs links)
 * und Konto-Knopf in der Symbolleiste (Tabs oben). Beide zeigen Profilbild und
 * Namen des Kontos, das in Lunera, Lunera Vault und dem Lunera Vault Add-in
 * gemeinsam angemeldet ist (LumenAccounts.sys.mjs, active-session.dat).
 * Anmelden selbst geschieht in den Einstellungen (Bereich Konto). */

var gLumenAccountUI = {
  SETTINGS_URL: "chrome://browser/content/lumen/altui/settings.html",
  PREFS: ["sidebar.verticalTabs", "lumen.sidebar.profileFooter", "lumen.ui.lang"],
  view: null,

  TEXT: {
    signIn: ["Anmelden", "Sign in"],
    account: ["Lunera-Konto", "Lunera account"],
    thisPc: ["Dieser PC", "This PC"],
    thisDevice: ["Dieses Gerät", "This device"],
    profile: ["Profil und Konto", "Profile and account"],
    editProfile: ["Profil bearbeiten", "Edit profile"],
    signOut: ["Abmelden", "Sign out"],
    unlock: ["Entsperren", "Unlock"],
    locked: ["Gesperrt", "Locked"],
    profiles: ["Profile verwalten", "Manage profiles"],
    notSignedIn: ["Nicht angemeldet", "Not signed in"],
    changePhoto: ["Profilbild ändern", "Change profile picture"],
    signOutHint: [
      "Meldet auch Lunera Vault und das Lunera Vault Add-in ab.",
      "Also signs out Lunera Vault and the Lunera Vault add-on.",
    ],
    signedOutHint: [
      "Ein Konto für Lunera, Lunera Vault und das Add-in.",
      "One account for Lunera, Lunera Vault and the add-on.",
    ],
  },

  t(key) {
    return lumenUiText(this.TEXT[key] || [key, key]);
  },

  get accounts() {
    if (this._accounts === undefined) {
      try {
        this._accounts = ChromeUtils.importESModule(
          "chrome://browser/content/LumenAccounts.sys.mjs"
        ).LumenAccounts;
      } catch (e) {
        console.error("Lunera Konto: Modul fehlt", e);
        this._accounts = null;
      }
    }
    return this._accounts;
  },

  init() {
    if (this.card || !this.accounts || !document.getElementById("tabbrowser-tabs")) {
      return;
    }
    this.accounts.init();

    const panel = document.createXULElement("panel");
    panel.id = "lumen-account-panel";
    panel.setAttribute("role", "dialog");
    panel.setAttribute("noautofocus", "true");
    panel.addEventListener("popupshowing", e => {
      if (e.target == panel) {
        this.buildPanel(panel);
        this.button.toggleAttribute("open", panel.anchorNode == this.button);
      }
    });
    panel.addEventListener("popuphidden", e => {
      if (e.target == panel) {
        this.button.removeAttribute("open");
      }
    });
    document.getElementById("mainPopupSet").append(panel);
    this.popup = panel;

    // Seitenleiste: Karte mit Profilbild, Name und Ort des Kontos
    const card = document.createXULElement("toolbarbutton");
    card.id = "lumen-account-card";
    card.className = "lumen-account-entry";
    card.setAttribute("skipintoolbarset", "true");
    card.append(this.makeFace(), this.makeLabels());
    card.addEventListener("command", () => this.openMenu(card));
    this.card = card;

    // Tabs oben: runder Knopf vor dem Menue
    const button = document.createXULElement("toolbarbutton");
    button.id = "lumen-account-button";
    button.className = "toolbarbutton-1 lumen-account-entry";
    button.setAttribute("skipintoolbarset", "true");
    button.setAttribute("removable", "false");
    button.append(this.makeFace());
    button.addEventListener("command", () => this.openMenu(button));
    this.button = button;

    this.place();
    this.render();

    this._observer = {
      observe: (subject, topic, data) => {
        if (topic == this.accounts.TOPIC) {
          this.render();
        } else if (data == "sidebar.verticalTabs" || data == "lumen.sidebar.profileFooter") {
          this.place();
          setTimeout(() => this.place(), 400);
        } else if (data == "lumen.ui.lang") {
          this.render();
        }
      },
    };
    Services.obs.addObserver(this._observer, this.accounts.TOPIC);
    for (const pref of this.PREFS) {
      Services.prefs.addObserver(pref, this._observer);
    }
    // Profilbild oder Anzeigename in Lunera Vault geaendert: beim Zurueckkehren ins Fenster neu lesen
    window.addEventListener("activate", () => {
      this.accounts.refresh().then(() => this.render(), () => {});
    });
    window.addEventListener(
      "unload",
      () => {
        Services.obs.removeObserver(this._observer, this.accounts.TOPIC);
        for (const pref of this.PREFS) {
          Services.prefs.removeObserver(pref, this._observer);
        }
      },
      { once: true }
    );
  },

  makeFace() {
    const face = document.createXULElement("stack");
    face.className = "lumen-account-face";
    const initial = document.createXULElement("label");
    initial.className = "lumen-account-initial";
    const img = document.createElementNS("http://www.w3.org/1999/xhtml", "img");
    img.className = "lumen-account-photo";
    img.alt = "";
    face.append(initial, img);
    return face;
  },

  makeLabels() {
    const box = document.createXULElement("vbox");
    box.className = "lumen-account-labels";
    const name = document.createXULElement("label");
    name.className = "lumen-account-name";
    name.setAttribute("crop", "end");
    const sub = document.createXULElement("label");
    sub.className = "lumen-account-sub";
    sub.setAttribute("crop", "end");
    box.append(name, sub);
    return box;
  },

  // Die Seitenleiste hat einen eigenen Profil-Fuss (sidebar-main), der das Konto zeigt
  footerShown() {
    return false;
  },

  needed() {
    return !!this.accounts?.state().signedIn || !!this._multiProfile;
  },

  async checkProfiles() {
    let multi = false;
    try {
      const { SelectableProfileService } = ChromeUtils.importESModule(
        "resource:///modules/profiles/SelectableProfileService.sys.mjs"
      );
      if (SelectableProfileService.isEnabled && SelectableProfileService.currentProfile) {
        multi = (await SelectableProfileService.getProfileCount()) > 1;
      }
    } catch (e) {}
    if (multi != !!this._multiProfile) {
      this._multiProfile = multi;
      this.place();
    }
  },

  place() {
    if (!this.card) {
      return;
    }
    // Tabs oben und Tabs links: der Konto-Knopf steht immer vor dem Menue oben rechts
    this.card.remove();
    this.card.hidden = true;
    const nav = document.getElementById("nav-bar");
    const menu = document.getElementById("PanelUI-button");
    if (menu && nav?.contains(menu)) {
      if (this.button.nextElementSibling != menu) {
        menu.before(this.button);
      }
    } else if (nav && this.button.parentNode != nav) {
      nav.append(this.button);
    }
    this.button.hidden = false;
    document.querySelector("sidebar-main")?.requestUpdate?.();
  },

  // Ort des Kontos: "Dieser PC" oder der Name des Homeservers
  where(scope) {
    if (!scope || scope == "local") {
      return this.t(AppConstants.platform == "win" ? "thisPc" : "thisDevice");
    }
    try {
      return new URL(scope).host;
    } catch (e) {
      return scope;
    }
  },

  async render() {
    const token = (this._renderToken = (this._renderToken || 0) + 1);
    this.place();
    this.checkProfiles();
    const st = this.accounts.state();
    let profile = null;
    if (st.signedIn) {
      try {
        profile = await this.accounts.profile();
      } catch (e) {
        profile = null;
      }
    }
    if (token != this._renderToken) {
      return; // inzwischen neu angestossen
    }
    const name = st.signedIn
      ? (profile && profile.displayName) || st.username
      : this.t("signIn");
    const sub = st.signedIn
      ? this.where(st.scope) + (st.locked ? " · " + this.t("locked") : "")
      : this.t("account");
    for (const el of [this.card, this.button]) {
      el.toggleAttribute("lumen-signed-in", !!st.signedIn);
      const photo = el.querySelector(".lumen-account-photo");
      const initial = el.querySelector(".lumen-account-initial");
      const pic = profile && profile.avatar && /^data:image\//.test(profile.avatar) ? profile.avatar : "";
      if (pic) {
        photo.src = pic;
      } else {
        photo.removeAttribute("src");
      }
      el.toggleAttribute("lumen-photo", !!pic);
      initial.setAttribute("value", st.signedIn ? Array.from(name.trim())[0]?.toUpperCase() || "" : "");
      if (profile && /^#[0-9a-f]{6}$/i.test(profile.color || "")) {
        el.style.setProperty("--lumen-account-color", profile.color);
      } else {
        el.style.removeProperty("--lumen-account-color");
      }
      el.setAttribute(
        "tooltiptext",
        st.signedIn ? name + " · " + sub : this.t("signIn") + " · " + this.t("signedOutHint")
      );
      el.setAttribute("aria-label", st.signedIn ? name : this.t("signIn"));
    }
    this.card.querySelector(".lumen-account-name").setAttribute("value", name);
    this.card.querySelector(".lumen-account-sub").setAttribute("value", sub);
    this.view = {
      signedIn: !!st.signedIn,
      name,
      sub,
      initial: st.signedIn ? Array.from(name.trim())[0]?.toUpperCase() || "" : "",
      photo: profile && profile.avatar && /^data:image\//.test(profile.avatar) ? profile.avatar : "",
      color: profile && /^#[0-9a-f]{6}$/i.test(profile.color || "") ? profile.color : "",
      tooltip: this.card.getAttribute("tooltiptext"),
    };
    this.place();
    Services.obs.notifyObservers(window, "lumen-account-view");
  },

  openMenu(anchor) {
    if (this.popup.state == "open" || this.popup.state == "showing") {
      this.popup.hidePopup();
      return;
    }
    const vertical = anchor != this.button;
    this.popup.openPopup(anchor, vertical ? "before_start" : "bottomright topright", 0, vertical ? -6 : 6);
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

  action(label, icon, onCommand, cls = "") {
    const b = this.html("button", "lumen-acc-action " + cls, label);
    b.type = "button";
    b.setAttribute("icon", icon);
    b.addEventListener("click", () => {
      this.popup.hidePopup();
      onCommand();
    });
    return b;
  },

  buildPanel(panel) {
    const st = this.accounts.state();
    const v = this.view || {};
    const card = this.html("div", "lumen-acc-card");
    const face = this.html(st.signedIn ? "button" : "div", "lumen-acc-face");
    if (v.color) {
      face.style.setProperty("--lumen-account-color", v.color);
    }
    face.toggleAttribute("signed-in", !!st.signedIn);
    if (v.photo) {
      const img = this.html("img");
      img.src = v.photo;
      img.alt = "";
      face.append(img);
    } else if (st.signedIn) {
      face.append(this.html("span", "lumen-acc-initial", v.initial || ""));
    }
    if (st.signedIn) {
      face.type = "button";
      face.title = this.t("changePhoto");
      face.setAttribute("aria-label", this.t("changePhoto"));
      face.append(this.html("span", "lumen-acc-edit"));
      face.addEventListener("click", () => {
        panel.hidePopup();
        this.openSettings("#profil");
      });
    }
    const name = this.html("div", "lumen-acc-name", st.signedIn ? v.name : this.t("notSignedIn"));
    const sub = this.html("div", "lumen-acc-sub", st.signedIn ? v.sub : this.t("signedOutHint"));
    const actions = this.html("div", "lumen-acc-actions");
    if (st.signedIn) {
      actions.append(this.action(this.t("editProfile"), "edit", () => this.openSettings("#profil")));
      if (st.locked) {
        actions.append(this.action(this.t("unlock"), "key", () => this.openSettings()));
      }
      actions.append(this.action(this.t("profile"), "user", () => this.openSettings()));
    } else {
      actions.append(this.action(this.t("signIn"), "user", () => this.openSettings(), "lumen-acc-primary"));
    }
    if (!PrivateBrowsingUtils.isWindowPrivate(window)) {
      actions.append(this.action(this.t("profiles"), "switchUser", () => openTrustedLinkIn("about:profiles", "tab")));
    }
    if (st.signedIn) {
      const out = this.action(this.t("signOut"), "logout", () => this.signOut(), "lumen-acc-signout");
      out.title = this.t("signOutHint");
      actions.append(this.html("hr", "lumen-acc-sep"), out);
    }
    const who = this.html("div", "lumen-acc-who");
    who.append(name, sub);
    const head = this.html("div", "lumen-acc-head");
    head.append(face, who);
    card.append(head, actions);
    panel.replaceChildren(card);
  },

  openSettings(hash = "#konto") {
    switchToTabHavingURI(this.SETTINGS_URL + hash, true, {
      ignoreFragment: "whenComparingAndReplace",
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    });
  },

  async signOut() {
    try {
      await this.accounts.signOut();
    } catch (e) {
      console.error("Lunera Konto: Abmelden", e);
    }
    this.render();
  },
};
