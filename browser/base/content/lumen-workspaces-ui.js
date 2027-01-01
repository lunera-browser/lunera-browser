/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/* Lunera Spaces.
 * A space has a name, an icon, a color, its own pinned tabs and (stage 2) a profile.
 * Pinned tabs marked "*" are "Immer da": they show in every space.
 * Data: pref lumen.spaces (list), lumen.space.current (default for new windows),
 * per tab the session value "lumen-space", per window the session value "lumen-space".
 * The old workspaces (lumen.workspaces, lumen.workspace.current, tab value "lumen-ws")
 * are migrated once and stay untouched for one version (rollback). */

var gLumenSpaces = {
  PREF_LIST: "lumen.spaces",
  PREF_CURRENT: "lumen.space.current",
  PREF_MIGRATED: "lumen.spaces.migrated",
  KEY: "lumen-space",
  ALWAYS: "*",
  TAB_DROP_TYPE: "application/x-moz-tabbrowser-tab",
  // gedaempfte Toene mit gleicher Helligkeit (OKLCH L 0.62)
  COLORS: [
    ["blue", "#6a88b0"],
    ["teal", "#599197"],
    ["sage", "#6c9173"],
    ["sand", "#9c8255"],
    ["clay", "#ae7764"],
    ["plum", "#9d7899"],
  ],
  // Farben bis 0.8.8: gespeicherte Spaces bekommen den naechsten ruhigen Ton, Grau die Farbe des Designs
  OLD_COLORS: {
    "#8b7cf6": "#9d7899",
    "#5b8cf0": "#6a88b0",
    "#3fc4d6": "#599197",
    "#4fd1a0": "#6c9173",
    "#f0c75c": "#9c8255",
    "#f09a5c": "#ae7764",
    "#f07c8a": "#ae7764",
    "#9aa3b5": "",
  },
  // Linien-Symbole (24x24, Strich 1.75). Gespeichert wird weiter das Emoji, damit aeltere Versionen es lesen koennen.
  ICONS: {
    home: ["🏠", '<path d="M3.5 11L12 4l8.5 7v8.5a1 1 0 0 1-1 1H15v-6H9v6H4.5a1 1 0 0 1-1-1z"/>'],
    work: ["💼", '<rect x="3.5" y="7.5" width="17" height="12" rx="2.2"/><path d="M9 7.5V6a1.5 1.5 0 0 1 1.5-1.5h3A1.5 1.5 0 0 1 15 6v1.5M3.5 12.5h17"/>'],
    code: ["💻", '<path d="M8.5 7l-5 5 5 5M15.5 7l5 5-5 5"/>'],
    book: ["📚", '<path d="M12 6.5C10.5 5 8.3 4.5 4 4.5v14c4.3 0 6.5.5 8 2 1.5-1.5 3.7-2 8-2v-14c-4.3 0-6.5.5-8 2z"/><path d="M12 6.5v14"/>'],
    news: ["📰", '<rect x="4" y="4.5" width="16" height="15" rx="2.2"/><path d="M8 9h8M8 12.5h8M8 16h5"/>'],
    cart: ["🛒", '<path d="M3.5 4.5h2l2 10.5h10l2-7.5H7"/><circle cx="9.5" cy="19" r="1.3"/><circle cx="16.5" cy="19" r="1.3"/>'],
    travel: ["✈️", '<circle cx="12" cy="12" r="8.5"/><path d="M3.5 12h17M12 3.5c2.4 2.4 3.5 5.2 3.5 8.5s-1.1 6.1-3.5 8.5c-2.4-2.4-3.5-5.2-3.5-8.5s1.1-6.1 3.5-8.5z"/>'],
    game: ["🎮", '<path d="M7.5 7.5h9a4.5 4.5 0 0 1 4.4 5.4l-.7 3.6a2.4 2.4 0 0 1-4.2 1.1l-2.3-2.6h-3.4L8 17.6a2.4 2.4 0 0 1-4.2-1.1l-.7-3.6A4.5 4.5 0 0 1 7.5 7.5z"/><path d="M8 10.5v3M6.5 12h3M15.5 11h.01M17 13h.01"/>'],
    music: ["🎵", '<path d="M9 18V5.5l10-2V16"/><circle cx="6.5" cy="18" r="2.5"/><circle cx="16.5" cy="16" r="2.5"/>'],
    art: ["🎨", '<path d="M12 3.5a8.5 8.5 0 1 0 0 17c1 0 1.6-.7 1.6-1.6 0-.4-.2-.8-.4-1.1-.3-.3-.4-.6-.4-1.1 0-.9.7-1.6 1.6-1.6h1.9c2.6 0 4.7-2.1 4.7-4.7C21 7 17 3.5 12 3.5z"/><path d="M7.5 11.5h.01M9.5 7.5h.01M14.5 7.5h.01"/>'],
    nature: ["🌿", '<path d="M5 19c0-8 5-13.5 14.5-14.5C19 14 13.5 19 5 19z"/><path d="M5 19l7.5-7.5"/>'],
    heart: ["❤️", '<path d="M12 19.5s-7.5-4.6-7.5-10A4.2 4.2 0 0 1 12 7a4.2 4.2 0 0 1 7.5 2.5c0 5.4-7.5 10-7.5 10z"/>'],
    idea: ["💡", '<path d="M9.5 17.5h5M10.5 20.5h3"/><path d="M8.6 14.3a6 6 0 1 1 6.8 0c-.6.5-.9 1.2-.9 1.9v1.3h-5v-1.3c0-.7-.3-1.4-.9-1.9z"/>'],
  },
  // weitere Emojis aus aelteren Versionen
  EMOJI_ICONS: { "🧪": "code", "⭐": "heart", "🏋": "heart", "🌍": "travel", "🌐": "travel", "📖": "book", "🎧": "music" },
  TEXT: {
    privat: ["Persönlich", "Personal"],
    space: ["Space", "Space"],
    newSpace: ["Neuer Space …", "New space …"],
    newTitle: ["Neuer Space", "New space"],
    name: ["Name", "Name"],
    namePh: ["Zum Beispiel Arbeit", "For example Work"],
    symbol: ["Symbol", "Icon"],
    noSymbol: ["Anfangsbuchstabe", "First letter"],
    profile: ["Eigenes Profil", "Own profile"],
    profileHint: ["Eigene Cookies und Anmeldungen für diesen Space.", "Separate cookies and sign-ins for this space."],
    profileFixed: ["Lässt sich nur beim Erstellen festlegen.", "Can only be set when the space is created."],
    profileNew: ["Neues Profil", "New profile"],
    profileOf: ["Profil von „{name}“ mitbenutzen", "Share the profile of “{name}”"],
    createBtn: ["Erstellen", "Create"],
    saveBtn: ["Speichern", "Save"],
    cancel: ["Abbrechen", "Cancel"],
    edit: ["Bearbeiten …", "Edit …"],
    editTitle: ["Space bearbeiten", "Edit space"],
    rename: ["Umbenennen …", "Rename …"],
    renamePrompt: ["Neuer Name für diesen Space:", "New name for this space:"],
    icon_home: ["Zuhause", "Home"],
    icon_work: ["Arbeit", "Work"],
    icon_code: ["Entwicklung", "Development"],
    icon_book: ["Lernen", "Learning"],
    icon_news: ["Nachrichten", "News"],
    icon_cart: ["Einkaufen", "Shopping"],
    icon_travel: ["Reisen", "Travel"],
    icon_game: ["Spiele", "Games"],
    icon_music: ["Musik", "Music"],
    icon_art: ["Gestalten", "Design"],
    icon_nature: ["Natur", "Nature"],
    icon_heart: ["Gesundheit", "Health"],
    icon_idea: ["Ideen", "Ideas"],
    color: ["Farbe", "Color"],
    colorDesign: ["Farbe des Designs", "Design color"],
    del: ["Space löschen …", "Delete space …"],
    delPrompt: [
      "Space „{name}“ löschen? Seine Tabs können nach „{target}“ umziehen oder geschlossen werden.",
      "Delete space “{name}”? Its tabs can move to “{target}” or be closed.",
    ],
    delLast: [
      "Space „{name}“ löschen? Lunera ist dann wieder ohne Spaces. Seine Tabs können offen bleiben oder geschlossen werden.",
      "Delete space “{name}”? Lunera goes back to having no spaces. Its tabs can stay open or be closed.",
    ],
    delProfile: [
      "Dieser Space hat ein eigenes Profil. Seine Anmeldungen und Websitedaten bleiben erhalten, solange das Häkchen nicht gesetzt ist. Mit Häkchen werden sie endgültig gelöscht; Tabs, die offen bleiben, werden dann ohne Anmeldung neu geladen, und angefangene Eingaben darin gehen verloren.",
      "This space has its own profile. Its sign-ins and website data are kept unless the box is ticked. With the box ticked they are deleted for good; tabs that stay open are then reloaded signed out, and anything you started typing in them is lost.",
    ],
    delProfileCheck: [
      "Anmeldungen und Websitedaten dieses Space löschen (nicht rückgängig zu machen)",
      "Delete this space’s sign-ins and website data (cannot be undone)",
    ],
    delKeep: ["Tabs behalten", "Keep tabs"],
    delClose: ["Tabs schließen", "Close tabs"],
    limit: ["Mehr als 20 Spaces sind nicht möglich.", "You can have up to 20 spaces."],
    siteAlways: ["Diese Website immer in diesem Space öffnen", "Always open this website in this space"],
    sites: ["Websites, die immer hier öffnen", "Websites that always open here"],
    siteRemove: ["{site} entfernen", "Remove {site}"],
    move: ["In Space verschieben", "Move to space"],
    always: ["Immer da (in allen Spaces)", "Always there (in every space)"],
    key: ["Strg+Alt+{n}", "Ctrl+Alt+{n}"],
    blue: ["Blau", "Blue"],
    teal: ["Petrol", "Teal"],
    sage: ["Salbei", "Sage"],
    sand: ["Sand", "Sand"],
    clay: ["Ton", "Clay"],
    plum: ["Pflaume", "Plum"],
  },
  _current: "",
  bar: null,
  switcher: null,

  t(key, args = {}) {
    if (key == "key" && AppConstants.platform == "macosx") {
      return ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs").LuneraKeys.label("space").replace("{n}", args.n);
    }
    let s = lumenUiText(this.TEXT[key] || [key, key]);
    for (const [k, v] of Object.entries(args)) {
      s = s.replace("{" + k + "}", v);
    }
    return s;
  },

  // ------------------------------------------------------------------ data
  list() {
    const raw = Services.prefs.getStringPref(this.PREF_LIST, "[]");
    if (raw != this._raw) {
      this._clean = JSON.stringify(this.cleanList(raw));
      this._raw = raw;
    }
    return JSON.parse(this._clean);
  },

  // Beschaedigte Angaben duerfen den Start nicht aufhalten; ein Name nur aus unsichtbaren Zeichen gilt als keiner
  cleanList(raw) {
    let list = [];
    try {
      list = JSON.parse(raw);
    } catch (e) {}
    if (!Array.isArray(list)) {
      return [];
    }
    const seen = new Set([this.ALWAYS]);
    const text = v => (typeof v == "string" ? v : "");
    return list
      .filter(s => s?.id && typeof s.id == "string" && !seen.has(s.id) && seen.add(s.id))
      .map(s => ({ ...s, name: /[\p{L}\p{N}\p{P}\p{S}]/u.test(text(s.name)) ? s.name : "", icon: text(s.icon), color: text(s.color), ...(s.sites && { sites: [s.sites].flat().filter(x => x && typeof x == "string") }) }));
  },

  // Ohne selbst angelegten Space und in Pop-up-Fenstern gibt es keine Spaces: alle Tabs sichtbar, nichts davon in der Leiste
  active() {
    return window.toolbar.visible && this.list().length > 0;
  },

  privat() {
    return { id: "privat", name: "", icon: "🏠", color: "", profile: null };
  },

  // Nur fuer neue Spaces. Wer schon mehr hat, behaelt sie alle.
  MAX: 20,

  saveList(list) {
    Services.prefs.setStringPref(this.PREF_LIST, JSON.stringify(list));
  },

  find(id) {
    return this.list().find(s => s.id == id) || null;
  },

  // Symbol eines Space als Schluessel aus ICONS; "" = Anfangsbuchstabe (auch fuer unbekannte Emojis)
  iconKey(s) {
    const v = String(s?.icon || "").replace(/\uFE0F/g, "");
    if (!v) {
      return "";
    }
    if (this.ICONS[v]) {
      return v;
    }
    for (const [key, [emoji]] of Object.entries(this.ICONS)) {
      if (emoji.replace(/\uFE0F/g, "") == v) {
        return key;
      }
    }
    return this.EMOJI_ICONS[v] || "";
  },

  CLOSE_ICON: '<path d="M6.5 6.5l11 11M17.5 6.5l-11 11"/>',

  iconSvg(key, size = 20) {
    const p = key == "close" ? this.CLOSE_ICON : this.ICONS[key]?.[1] || "";
    return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${p}</svg>`;
  },

  iconNode(key, size = 20, doc = document) {
    const svg = new DOMParser().parseFromString(this.iconSvg(key, size), "image/svg+xml").documentElement;
    return doc.importNode(svg, true);
  },

  // als Maske fuer XUL-Knoepfe und Menues: Farbe kommt aus currentColor
  iconMask(key) {
    return `url("data:image/svg+xml,${encodeURIComponent(this.iconSvg(key).replace("currentColor", "#000"))}")`;
  },

  colorOf(s) {
    const c = String(s?.color || "").toLowerCase();
    return c in this.OLD_COLORS ? this.OLD_COLORS[c] : s?.color || "";
  },

  spaceName(s) {
    return (s && s.name) || (s && s.id == "privat" ? this.t("privat") : this.t("space"));
  },

  // Old workspaces become spaces once (same id, name and color); "Ohne Arbeitsbereich" becomes "Privat".
  migrate() {
    // bis 2.3.8 gab es immer den Space "Privat": unveraendert und allein ist er kein eigener Space, er faellt weg
    if (!Services.prefs.getBoolPref("lumen.spaces.noDefault", false)) {
      Services.prefs.setBoolPref("lumen.spaces.noDefault", true);
      const l = this.list();
      if (l.length == 1 && l[0].id == "privat" && !l[0].name && (l[0].icon || "🏠") == "🏠" && !l[0].color) {
        this.saveList([]);
        Services.prefs.clearUserPref(this.PREF_CURRENT);
      }
    }
    if (Services.prefs.getBoolPref(this.PREF_MIGRATED, false)) {
      return;
    }
    let old = [];
    try {
      old = JSON.parse(Services.prefs.getStringPref("lumen.workspaces", "[]"));
    } catch (e) {}
    old = Array.isArray(old) ? old.filter(w => w && w.id) : [];
    if (!old.length) {
      Services.prefs.setBoolPref(this.PREF_MIGRATED, true);
      return; // keine alten Arbeitsbereiche: keine Spaces
    }
    const spaces = [this.privat()];
    old.forEach((w, i) => {
      spaces.push({
        id: String(w.id),
        name: w.name || "",
        icon: Object.values(this.ICONS)[(i + 1) % Object.keys(this.ICONS).length][0],
        color: w.color || "",
        profile: null,
      });
    });
    this.saveList(spaces);
    const cur = Services.prefs.getStringPref("lumen.workspace.current", "");
    Services.prefs.setStringPref(
      this.PREF_CURRENT,
      cur && spaces.some(s => s.id == cur) ? cur : "privat"
    );
    Services.prefs.setBoolPref(this.PREF_MIGRATED, true);
  },

  current() {
    const ids = this.list().map(s => s.id);
    if (!ids.length) {
      return "";
    }
    if (!ids.includes(this._current)) {
      let id = "";
      try {
        id = SessionStore.getCustomWindowValue(window, this.KEY) || "";
      } catch (e) {}
      if (!ids.includes(id)) {
        id = Services.prefs.getStringPref(this.PREF_CURRENT, "");
      }
      this._current = ids.includes(id) ? id : ids[0];
    }
    return this._current;
  },

  setCurrent(id) {
    const prev = this._current;
    this._current = id;
    if (prev != id) {
      gLuneraSpaceSettings.switchTo(prev, id);
    }
    Services.prefs.setStringPref(this.PREF_CURRENT, id);
    try {
      SessionStore.setCustomWindowValue(window, this.KEY, id);
    } catch (e) {}
  },

  // Space of a tab; "*" for "Immer da". Tabs from before the migration are resolved here.
  tabSpace(tab) {
    const ids = this.list().map(s => s.id);
    if (!ids.length) {
      return "";
    }
    const v = SessionStore.getCustomTabValue(tab, this.KEY) || "";
    if (v == this.ALWAYS) {
      return tab.pinned ? this.ALWAYS : this.current();
    }
    if (ids.includes(v)) {
      return v;
    }
    if (tab.pinned && !v) {
      return this.ALWAYS; // old pinned tabs applied everywhere
    }
    const legacy = SessionStore.getCustomTabValue(tab, "lumen-ws") || "";
    return ids.includes(legacy) ? legacy : ids[0];
  },

  setTabSpace(tab, id) {
    if (SessionStore.getCustomTabValue(tab, this.KEY) != id) {
      SessionStore.setCustomTabValue(tab, this.KEY, id);
    }
  },

  hasTabsElsewhere() {
    return this.active() && gBrowser.tabs.some(
      t =>
        (t.hidden || t.hasAttribute("lumen-space-hidden")) &&
        !t.closing &&
        ![this.ALWAYS, this.current()].includes(this.tabSpace(t))
    );
  },

  // ------------------------------------------------------------------ showing and switching
  apply() {
    if (!this.active()) {
      // keine Spaces: alle Tabs zeigen, Markierungen weg
      for (const tab of gBrowser.tabs) {
        tab.removeAttribute("lumen-space-hidden");
        tab.removeAttribute("lumen-space-pinned");
        if (tab.hidden && !tab.closing) {
          gBrowser.showTab(tab);
        }
      }
      gBrowser.tabContainer._invalidateCachedVisibleTabs();
      this.paint();
      return;
    }
    const current = this.current();
    const sel = gBrowser.selectedTab;
    const own = tab => {
      const s = this.tabSpace(tab);
      this.setTabSpace(tab, s);
      return s == current || s == this.ALWAYS;
    };
    if (!own(sel)) {
      const next = gBrowser.tabs
        .filter(t => t != sel && !t.closing && own(t))
        .sort((a, b) => (b.lastAccessed || 0) - (a.lastAccessed || 0))[0];
      if (next) {
        if (next.hidden) {
          gBrowser.showTab(next);
        }
        gBrowser.selectedTab = next;
      } else {
        this._opening = true;
        BrowserCommands.openTab();
        this._opening = false;
      }
    }
    for (const tab of gBrowser.tabs) {
      const mine = own(tab);
      if (tab.pinned) {
        // pinned tabs cannot be hidden by the tab browser: they are only hidden visually
        tab.toggleAttribute("lumen-space-hidden", !mine);
        // pinned only in this space (not "Immer da"): small mark in the space color
        tab.toggleAttribute("lumen-space-pinned", mine && this.tabSpace(tab) != this.ALWAYS);
        if (tab.hidden) {
          gBrowser.showTab(tab);
        }
      } else {
        tab.removeAttribute("lumen-space-hidden");
        if (mine && tab.hidden) {
          gBrowser.showTab(tab);
        } else if (!mine && !tab.hidden && !tab.selected) {
          gBrowser.hideTab(tab);
        }
      }
    }
    gBrowser.tabContainer._invalidateCachedVisibleTabs();
    this.paint();
  },

  switchTo(id, { animate = true } = {}) {
    const list = this.list();
    if (!list.some(s => s.id == id) || id == this.current()) {
      return;
    }
    const from = list.findIndex(s => s.id == this.current());
    const to = list.findIndex(s => s.id == id);
    this.setCurrent(id);
    const tabs = gBrowser.tabs.filter(t => !t.closing && this.tabSpace(t) == id);
    const last = tabs
      .filter(t => !t.pinned)
      .sort((a, b) => (b.lastAccessed || 0) - (a.lastAccessed || 0))[0] || tabs[0];
    if (last) {
      if (last.hidden) {
        gBrowser.showTab(last);
      }
      gBrowser.selectedTab = last;
    } else {
      this._opening = true;
      BrowserCommands.openTab();
      this._opening = false;
    }
    this.apply();
    if (animate) {
      this.animate(to > from ? 1 : -1);
    }
  },

  step(dir) {
    const list = this.list();
    const i = list.findIndex(s => s.id == this.current());
    const next = list[(i + dir + list.length) % list.length];
    if (next) {
      this.switchTo(next.id);
    }
  },

  // The tab list glides in from the side the new space lies on, the name fades over;
  // with reduced motion only a crossfade.
  animate(dir) {
    const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    const fade = [{ opacity: 0 }, { opacity: 1 }];
    const slide = [
      { opacity: 0, transform: `translateX(${dir * 45}%)` },
      { opacity: 1, transform: "none", offset: 0.7 },
      { opacity: 1, transform: "none" },
    ];
    const timing = { duration: reduce ? 140 : 240, easing: "cubic-bezier(.2,.8,.2,1)" };
    for (const el of [
      document.getElementById("tabbrowser-arrowscrollbox"),
      document.getElementById("pinned-tabs-container"),
      document.getElementById("vertical-pinned-tabs-splitter"),
    ]) {
      el?.animate(reduce ? fade : slide, timing);
    }
    this.bar?.animate(fade, timing);
  },

  // Symbol und Profil kommen nur aus der Auswahl beim Erstellen; ohne Symbol zeigt Lunera den Anfangsbuchstaben
  create(name, { icon, color, profile } = {}) {
    const list = this.list();
    const n = list.length;
    if (n >= this.MAX) {
      return null;
    }
    const space = {
      id: "s" + (Math.max(Date.now(), ...list.map(x => parseInt(String(x.id).slice(1), 36) + 1 || 0))).toString(36),
      name: name || "",
      icon: icon || "",
      color: color ?? this.COLORS[n % this.COLORS.length][1],
      profile: null,
    };
    if (profile == "new") {
      space.profile = this.newProfile(space.name);
    } else if (Number(profile) > 0) {
      space.profile = Number(profile);
    }
    if (!n) {
      // erster Space: alle offenen Tabs gehoeren ab jetzt zu ihm (angeheftete bleiben "Immer da")
      for (const win of this.windows()) {
        for (const tab of win.gBrowser.tabs) {
          win.gLumenSpaces.setTabSpace(tab, tab.pinned ? this.ALWAYS : space.id);
        }
        win.gLumenSpaces._current = space.id;
      }
      this.setCurrent(space.id);
    }
    this.saveList([...list, space]);
    return space;
  },

  update(id, changes) {
    this.saveList(this.list().map(s => (s.id == id ? { ...s, ...changes } : s)));
  },

  // Profil, das mit dem Space verschwindet: nur wenn kein anderer Space es nutzt
  ownProfile(id) {
    const list = this.list();
    const s = list.find(x => x.id == id);
    if (!s?.profile || !(s.profile > 0) || list.some(x => x.id != id && x.profile == s.profile)) {
      return 0;
    }
    const elsewhere = this.windows().some(win =>
      win.gBrowser.tabs.some(t => !t.closing && t.userContextId == s.profile && win.gLumenSpaces.tabSpace(t) != id)
    );
    return elsewhere ? 0 : s.profile;
  },

  remove(id, { closeTabs = false, dropProfile = false } = {}) {
    const list = this.list();
    const rest = list.filter(s => s.id != id);
    if (rest.length == list.length) {
      return;
    }
    const target = rest[0]?.id || "";
    const profile = dropProfile ? this.ownProfile(id) : 0;
    const profileOf = sid => rest.find(s => s.id == sid)?.profile || 0;
    for (const win of this.windows()) {
      const sp = win.gLumenSpaces;
      const gb = win.gBrowser;
      const here = sp.current() == id;
      sp._opening = true;
      try {
        const doomed = [];
        for (const tab of gb.tabs.filter(t => !t.closing)) {
          const space = sp.tabSpace(tab);
          const mine = space == id;
          if (mine && closeTabs) {
            doomed.push(tab);
            continue;
          }
          const dest = mine ? target : space;
          if (profile && tab.userContextId == profile) {
            const url = tab.linkedBrowser.currentURI.spec;
            const fresh = gb.addTab(/^https?:/i.test(url) ? url : win.BROWSER_NEW_TAB_URL, {
              userContextId: dest == this.ALWAYS ? 0 : profileOf(dest),
              triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
              tabIndex: tab._tPos + 1,
              pinned: tab.pinned,
              skipAnimation: true,
            });
            sp.setTabSpace(fresh, dest);
            if (tab.selected) {
              gb.selectedTab = fresh;
            }
            doomed.push(tab);
          } else if (mine && target) {
            sp.setTabSpace(tab, target);
          }
        }
        if (doomed.length && !gb.tabs.some(t => !t.closing && !doomed.includes(t))) {
          const fresh = gb.addTab(win.BROWSER_NEW_TAB_URL, {
            userContextId: profileOf(target),
            triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
            skipAnimation: true,
          });
          sp.setTabSpace(fresh, target);
        }
        if (doomed.some(t => t.selected)) {
          const next = gb.tabs
            .filter(t => !t.closing && !doomed.includes(t) && (!target || [target, this.ALWAYS].includes(sp.tabSpace(t)) || !here))
            .sort((x, y) => (y.lastAccessed || 0) - (x.lastAccessed || 0))[0];
          if (next) {
            if (next.hidden) {
              gb.showTab(next);
            }
            gb.selectedTab = next;
          }
        }
        for (const tab of doomed) {
          gb.removeTab(tab, { animate: false, skipPermitUnload: true });
        }
      } finally {
        sp._opening = false;
      }
      // Fenster, die im geloeschten Space stehen, ausdruecklich in den Ziel-Space wechseln: nur so werden
      // dessen Einstellungen angewendet und nicht spaeter mit denen des geloeschten ueberschrieben
      if (here && target) {
        sp.setCurrent(target);
      }
    }
    this.saveList(rest);
    if (!rest.length) {
      Services.prefs.clearUserPref(this.PREF_CURRENT);
    } else if (Services.prefs.getStringPref(this.PREF_CURRENT, "") == id) {
      Services.prefs.setStringPref(this.PREF_CURRENT, target);
    }
    if (profile) {
      try {
        ChromeUtils.importESModule("resource://gre/modules/ContextualIdentityService.sys.mjs").ContextualIdentityService.remove(profile);
      } catch (e) {
        console.error("Lunera Space Profil", e);
      }
    }
  },

  // ------------------------------------------------------------------ websites bound to a space
  siteOf(uri) {
    try {
      return /^https?$/.test(uri.scheme) ? uri.host.replace(/^www\./, "").toLowerCase() : "";
    } catch (e) {
      return "";
    }
  },

  siteSpace(site) {
    if (!site) {
      return null;
    }
    let best = null;
    for (const s of this.list()) {
      for (const x of s.sites || []) {
        if ((site == x || site.endsWith("." + x)) && (!best || x.length > best.site.length)) {
          best = { id: s.id, site: x };
        }
      }
    }
    return best;
  },

  // id null: Zuordnung loeschen
  setSite(site, id) {
    if (!site) {
      return;
    }
    this.saveList(
      this.list().map(s => {
        const sites = (s.sites || []).filter(x => x != site);
        if (s.id == id) {
          sites.push(site);
        }
        const { sites: _old, ...rest } = s;
        return sites.length ? { ...rest, sites: sites.slice(-200) } : rest;
      })
    );
  },

  routeTab(tab, uri) {
    if (!this.active() || tab.closing || PrivateBrowsingUtils.isWindowPrivate(window)) {
      return;
    }
    const hit = this.siteSpace(this.siteOf(uri));
    const from = this.tabSpace(tab);
    if (!hit || hit.id == from || from == this.ALWAYS) {
      return;
    }
    const profile = this.find(hit.id)?.profile || 0;
    let target = tab;
    if ((tab.userContextId || 0) != profile) {
      this._opening = true;
      try {
        target = gBrowser.addTab(uri.spec, {
          userContextId: profile,
          triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
          tabIndex: tab._tPos + 1,
          skipAnimation: true,
        });
        this.setTabSpace(target, hit.id);
        if (tab.selected) {
          gBrowser.selectedTab = target;
        }
        gBrowser.removeTab(tab, { animate: false, skipPermitUnload: true });
      } finally {
        this._opening = false;
      }
    } else {
      this.setTabSpace(tab, hit.id);
    }
    if (target.selected) {
      this.setCurrent(hit.id);
      this.apply();
      this.animate(1);
    } else {
      this.apply();
    }
  },

  moveTabs(tabs, id) {
    // eine geteilte Ansicht wandert immer ganz
    for (const tab of new Set(tabs.flatMap(t => t.splitview?.tabs ?? [t]))) {
      this.setTabSpace(tab, id);
    }
    this.apply();
  },

  setAlways(tabs, on) {
    for (const tab of tabs) {
      if (on) {
        if (!tab.pinned) {
          gBrowser.pinTab(tab);
        }
        this.setTabSpace(tab, this.ALWAYS);
      } else {
        this.setTabSpace(tab, this.current());
      }
    }
    this.apply();
  },

  windows() {
    return [...Services.wm.getEnumerator("navigator:browser")].filter(
      w => w.gLumenSpaces && w.gBrowser && !w.closed
    );
  },

  // ------------------------------------------------------------------ look
  paint() {
    if (!this.bar) {
      return;
    }
    const list = this.list();
    const root = document.documentElement;
    this.bar.toggleAttribute("lumen-empty", !list.length);
    this.place();
    if (!list.length) {
      root.style.removeProperty("--lumen-space-color");
      root.removeAttribute("lumen-spaces-multi");
      this.switcher.replaceChildren(this.plusButton());
      return;
    }
    const cur = list.find(s => s.id == this.current()) || list[0];
    if (this.colorOf(cur)) {
      root.style.setProperty("--lumen-space-color", this.colorOf(cur));
    } else {
      root.style.removeProperty("--lumen-space-color");
    }
    root.toggleAttribute("lumen-spaces-multi", list.length > 1);
    this.bar.setAttribute("label", this.spaceName(cur));
    const curIcon = this.iconKey(cur);
    this.bar.setAttribute("lumen-emoji", curIcon ? "" : this.badge(cur));
    this.bar.toggleAttribute("lumen-icon", !!curIcon);
    this.bar.style.setProperty("--lumen-space-icon", curIcon ? this.iconMask(curIcon) : "none");
    this.bar.setAttribute("tooltiptext", this.spaceName(cur));
    // switcher at the bottom of the vertical tab bar
    const sw = this.switcher;
    sw.replaceChildren();
    list.forEach((s, i) => {
      const b = document.createXULElement("toolbarbutton");
      b.className = "lumen-space-btn";
      const key = this.iconKey(s);
      b.setAttribute("label", key ? "" : this.badge(s));
      b.setAttribute("aria-label", this.spaceName(s));
      b.toggleAttribute("lumen-letter", !key);
      b.toggleAttribute("lumen-icon", !!key);
      if (key) {
        b.style.setProperty("--lumen-space-icon", this.iconMask(key));
      }
      b.toggleAttribute("lumen-profile", !!s.profile);
      b.setAttribute(
        "tooltiptext",
        this.spaceName(s) + (i < 9 ? "  (" + this.t("key", { n: i + 1 }) + ")" : "")
      );
      b.dataset.space = s.id;
      if (this.colorOf(s)) {
        b.style.setProperty("--lumen-space-btn-color", this.colorOf(s));
      }
      b.toggleAttribute("lumen-current", s.id == cur.id);
      b.addEventListener("command", () => this.switchTo(s.id));
      b.addEventListener("contextmenu", e => {
        e.preventDefault();
        this.openSpaceMenu(s, e.screenX, e.screenY);
      });
      b.addEventListener("dragstart", e => {
        e.dataTransfer.mozSetDataAt(this.SPACE_DROP_TYPE, s.id, 0);
        e.dataTransfer.effectAllowed = "move";
        e.stopPropagation();
      });
      b.addEventListener("dragover", e => this.onDragOver(e, b));
      b.addEventListener("dragleave", () => this.clearDrop(b));
      b.addEventListener("drop", e => this.onDrop(e, s.id, b));
      sw.append(b);
    });
    sw.append(this.plusButton());
    if (list.length > 6) {
      requestAnimationFrame(() =>
        sw.querySelector("[lumen-current]")?.scrollIntoView({ block: "nearest", behavior: "instant" })
      );
    }
  },

  plusButton() {
    const plus = document.createXULElement("toolbarbutton");
    plus.className = "lumen-space-btn lumen-space-add";
    plus.setAttribute("label", "+");
    plus.setAttribute("tooltiptext", this.t("newTitle"));
    plus.addEventListener("command", () => this.promptCreate(true, null, plus));
    return plus;
  },

  place() {
    const tabs = document.getElementById("tabbrowser-tabs");
    if (!tabs?.parentNode) {
      return;
    }
    if (this.bar.nextElementSibling != tabs) {
      tabs.parentNode.insertBefore(this.bar, tabs);
    }
    const vt = document.getElementById("vertical-tabs");
    const vertical = Services.prefs.getBoolPref("sidebar.verticalTabs", false);
    // Tabs links: der Umschalter (mindestens das Plus fuer einen neuen Space) steht immer unten
    if (vertical && vt && tabs.parentNode == vt) {
      if (this.switcher.parentNode != vt || vt.lastElementChild != this.switcher) {
        vt.append(this.switcher);
      }
      this.switcher.hidden = false;
    } else {
      this.switcher.hidden = true;
    }
  },

  // ------------------------------------------------------------------ dragging tabs onto a space
  SPACE_DROP_TYPE: "application/x-lumen-space",

  clearDrop(b) {
    b.removeAttribute("lumen-drop");
    b.removeAttribute("lumen-drop-side");
  },

  // Seite des Knopfs, auf der ein gezogener Space landet
  dropSide(e, b) {
    const r = b.getBoundingClientRect();
    const after = e.clientX > r.left + r.width / 2;
    return after != (document.documentElement.matches(":-moz-locale-dir(rtl)")) ? "after" : "before";
  },

  move(id, toId, side) {
    const list = this.list();
    const s = list.find(x => x.id == id);
    if (!s || id == toId) {
      return;
    }
    const rest = list.filter(x => x.id != id);
    const i = rest.findIndex(x => x.id == toId);
    if (i < 0) {
      return;
    }
    rest.splice(i + (side == "after" ? 1 : 0), 0, s);
    if (rest.some((x, n) => x.id != list[n].id)) {
      this.saveList(rest);
    }
  },

  onDragOver(e, b) {
    if (e.dataTransfer.types.includes(this.SPACE_DROP_TYPE)) {
      e.preventDefault();
      e.stopPropagation();
      e.dataTransfer.dropEffect = "move";
      b.setAttribute("lumen-drop-side", this.dropSide(e, b));
      return;
    }
    if (e.dataTransfer.types.includes(this.TAB_DROP_TYPE)) {
      e.preventDefault();
      e.stopPropagation();
      e.dataTransfer.dropEffect = "move";
      b.setAttribute("lumen-drop", "true");
    }
  },

  onDrop(e, id, b) {
    this.clearDrop(b);
    if (e.dataTransfer.types.includes(this.SPACE_DROP_TYPE)) {
      e.preventDefault();
      e.stopPropagation();
      this.move(e.dataTransfer.mozGetDataAt(this.SPACE_DROP_TYPE, 0), id, this.dropSide(e, b));
      return;
    }
    const tab = e.dataTransfer.mozGetDataAt(this.TAB_DROP_TYPE, 0);
    if (!tab || !gBrowser.tabs.includes(tab)) {
      return;
    }
    e.preventDefault();
    e.stopPropagation();
    this.moveTabs(tab.multiselected ? gBrowser.selectedTabs : [tab], id);
    if (!window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      this.switcher
        .querySelector(`[data-space="${CSS.escape(id)}"]`)
        ?.animate([{ scale: 1.25 }, { scale: 1 }], { duration: 260, easing: "cubic-bezier(.2,.8,.2,1)" });
    }
  },

  // ------------------------------------------------------------------ menus
  item(label, onCommand, attrs = {}) {
    const item = document.createXULElement("menuitem");
    item.setAttribute("label", label);
    for (const [k, v] of Object.entries(attrs)) {
      if (v !== false && v != null) {
        item.setAttribute(k, v === true ? "true" : v);
      }
    }
    item.addEventListener("command", onCommand);
    return item;
  },

  spaceItems(onPick, currentId, withKeys = false) {
    return this.list().map((s, i) => {
      const it = this.item(this.spaceName(s), () => onPick(s.id), {
        class: "menuitem-iconic",
        "lumen-current": s.id == currentId,
        acceltext: withKeys && i < 9 ? this.t("key", { n: i + 1 }) : null,
      });
      this.markIcon(it, this.iconKey(s));
      return it;
    });
  },

  markIcon(item, key) {
    item.toggleAttribute("lumen-space-icon", !!key);
    if (key) {
      item.style.setProperty("--lumen-space-icon", this.iconMask(key));
    }
  },

  editItems(s) {
    const out = [this.item(this.t("edit"), () => this.openEditor({ space: s })), this.item(this.t("rename"), () => this.promptRename(s))];
    out.push(document.createXULElement("menuseparator"));
    out.push(this.item(this.t("del"), () => this.confirmDelete(s)));
    return out;
  },

  dot(color) {
    const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16"><circle cx="8" cy="8" r="5" fill="${color}"/></svg>`;
    return "data:image/svg+xml," + encodeURIComponent(svg);
  },

  buildBarMenu(popup) {
    popup.replaceChildren(...this.spaceItems(id => this.switchTo(id), this.current(), true));
    popup.append(document.createXULElement("menuseparator"));
    popup.append(this.item(this.t("newSpace"), () => this.promptCreate(true)));
    popup.append(document.createXULElement("menuseparator"));
    popup.append(...this.editItems(this.find(this.current()) || this.list()[0]));
  },

  openSpaceMenu(s, x, y) {
    let popup = document.getElementById("lumen-space-context");
    if (!popup) {
      popup = document.createXULElement("menupopup");
      popup.id = "lumen-space-context";
      document.getElementById("mainPopupSet").append(popup);
    }
    popup.replaceChildren(...this.editItems(s));
    popup.openPopupAtScreen(x, y, true);
  },

  promptText(title, text, value = "") {
    const result = { value };
    const ok = Services.prompt.prompt(window, title, text, result, null, { value: false });
    const v = (result.value || "").trim();
    return ok && v ? v : null;
  },

  // Neuer Space: kleines Fenster mit Name, Symbol, Farbe und Profil. onCreated bekommt den neuen Space.
  promptCreate(switchTo, onCreated = null, anchor = null) {
    this.openEditor({
      anchor,
      done: s => {
        if (switchTo) {
          this.switchTo(s.id);
        }
        onCreated?.(s);
      },
    });
  },

  // Anfangsbuchstabe fuer Spaces ohne Symbol
  badge(s) {
    const name = this.spaceName(s).trim();
    return name ? [...name][0].toLocaleUpperCase() : "•";
  },

  // Profil eines Space (wie bei Phi): eigener Container, also eigene Cookies, Speicher und Anmeldungen
  newProfile(name) {
    try {
      const { ContextualIdentityService } = ChromeUtils.importESModule(
        "resource://gre/modules/ContextualIdentityService.sys.mjs"
      );
      const id = ContextualIdentityService.create("Lunera: " + (name || this.t("space")), "fingerprint", "purple");
      return id ? id.userContextId : null;
    } catch (e) {
      console.error("Lunera Space Profil", e);
      return null;
    }
  },

  // userContextId fuer neue Tabs im aktuellen Space (0 = normales Profil)
  profileContext() {
    if (!this.active() || PrivateBrowsingUtils.isWindowPrivate(window)) {
      return 0;
    }
    const s = this.find(this.current());
    return (s && s.profile) || 0;
  },

  openEditor({ space = null, anchor = null, done = null } = {}) {
    document.getElementById("lumen-space-editor")?.remove();
    const H = "http://www.w3.org/1999/xhtml";
    const el = (tag, cls, text) => {
      const e = document.createElementNS(H, tag);
      if (cls) {
        e.className = cls;
      }
      if (text) {
        e.textContent = text;
      }
      return e;
    };
    const editing = !!space;
    const others = this.list().filter(o => o.id != space?.id);
    const st = {
      name: space?.name || "",
      icon: space ? this.iconKey(space) : "",
      color: space ? this.colorOf(space) : this.COLORS[this.list().length % this.COLORS.length][1],
      profile: space?.profile || 0, // 0 = Standard, "new" = neues Profil, Zahl = Profil eines anderen Space
    };
    const titleText = this.t(editing ? "editTitle" : "newTitle");
    const panel = document.createXULElement("panel");
    panel.id = "lumen-space-editor";
    panel.setAttribute("type", "arrow");
    panel.setAttribute("role", "dialog");
    panel.setAttribute("aria-label", titleText);
    const box = el("div", "lsd-box");
    const title = el("h2", "lsd-title", titleText);
    title.id = "lsd-title";
    box.setAttribute("aria-labelledby", "lsd-title");

    const name = el("input", "lsd-name");
    name.type = "text";
    name.maxLength = 30;
    name.placeholder = this.t("namePh");
    name.value = st.name;
    name.setAttribute("aria-label", this.t("name"));

    // Auswahl als Radiogruppe: ein Tab-Stopp, Pfeiltasten wechseln
    const group = (cls, label, items, current, onPick, cols) => {
      const wrap = el("div", "lsd-section");
      const lab = el("div", "lsd-label", label);
      const g = el("div", cls);
      g.setAttribute("role", "radiogroup");
      g.setAttribute("aria-label", label);
      const btns = items.map(([value, make, tip]) => {
        const b = el("button", cls + "-item");
        b.type = "button";
        b.setAttribute("role", "radio");
        b.title = tip;
        b.setAttribute("aria-label", tip);
        make(b);
        b.addEventListener("click", () => select(value));
        g.append(b);
        return [value, b];
      });
      const select = (value, focus = false) => {
        for (const [v, b] of btns) {
          const on = v == value;
          b.setAttribute("aria-checked", String(on));
          b.tabIndex = on ? 0 : -1;
          if (on && focus) {
            b.focus();
          }
        }
        onPick(value);
      };
      g.addEventListener("keydown", e => {
        const step = { ArrowRight: 1, ArrowLeft: -1, ArrowDown: cols, ArrowUp: -cols }[e.key];
        if (!step) {
          return;
        }
        e.preventDefault();
        const i = btns.findIndex(([, b]) => b == e.target);
        const next = btns[Math.min(btns.length - 1, Math.max(0, i + step))];
        select(next[0], true);
      });
      wrap.append(lab, g);
      select(btns.some(([v]) => v == current) ? current : btns[0][0]);
      return { wrap, btns };
    };

    const letterOf = () => this.badge({ name: name.value.trim(), icon: "", id: "x" });
    let letterBtn = null;
    const icons = group(
      "lsd-icons",
      this.t("symbol"),
      [
        ["", b => {
          b.classList.add("lsd-letter");
          b.textContent = letterOf();
          letterBtn = b;
        }, this.t("noSymbol")],
        ...Object.keys(this.ICONS).map(key => [key, b => b.append(this.iconNode(key)), this.t("icon_" + key)]),
      ],
      st.icon,
      v => (st.icon = v),
      7
    );
    const colors = group(
      "lsd-colors",
      this.t("color"),
      [
        ["", b => b.classList.add("lsd-design"), this.t("colorDesign")],
        ...this.COLORS.map(([key, hex]) => [hex, b => b.style.setProperty("--lsd-c", hex), this.t(key)]),
      ],
      st.color,
      v => (st.color = v),
      8
    );

    // Profil: eigene Cookies und Anmeldungen. Nur beim Erstellen waehlbar, offene Tabs koennen ihr Profil nicht wechseln.
    const prof = el("div", "lsd-profile");
    const ptext = el("div", "lsd-ptext");
    const plabel = el("label", "lsd-plabel", this.t("profile"));
    plabel.id = "lsd-plabel";
    const phint = el("div", "lsd-hint", this.t("profileHint") + (editing ? " " + this.t("profileFixed") : ""));
    ptext.append(plabel, phint);
    const sw = el("button", "lsd-switch");
    sw.type = "button";
    sw.setAttribute("role", "switch");
    sw.setAttribute("aria-labelledby", "lsd-plabel");
    sw.append(el("span", "lsd-knob"));
    sw.disabled = editing;
    prof.append(ptext, sw);
    const shared = [...new Set(others.filter(o => o.profile).map(o => o.profile))];
    const select = el("select", "lsd-select");
    select.setAttribute("aria-label", this.t("profile"));
    const addOpt = (value, label) => {
      const o = el("option", null, label);
      o.value = String(value);
      select.append(o);
    };
    if (!editing) {
      addOpt("new", this.t("profileNew"));
    }
    for (const id of shared) {
      const owner = others.find(o => o.profile == id);
      addOpt(id, this.t("profileOf", { name: this.spaceName(owner) }));
    }
    if (editing && st.profile && !shared.includes(st.profile)) {
      addOpt(st.profile, this.t("profile"));
    }
    select.disabled = editing;
    const setProfile = on => {
      if (!on) {
        st.profile = 0;
      } else if (!st.profile) {
        st.profile = editing ? st.profile : select.value == "new" ? "new" : Number(select.value);
      }
      sw.setAttribute("aria-checked", String(!!on));
      select.value = String(st.profile || select.options[0]?.value || "");
      select.hidden = !on || select.options.length < 2;
    };
    sw.addEventListener("click", () => setProfile(sw.getAttribute("aria-checked") != "true"));
    select.addEventListener("change", () => {
      st.profile = select.value == "new" ? "new" : Number(select.value) || 0;
    });
    setProfile(!!st.profile);

    const actions = el("div", "lsd-actions");
    const cancel = el("button", "lsd-btn", this.t("cancel"));
    cancel.type = "button";
    const ok = el("button", "lsd-btn lsd-primary", this.t(editing ? "saveBtn" : "createBtn"));
    ok.type = "button";
    actions.append(cancel, ok);
    box.append(title, name, icons.wrap, colors.wrap, prof, select);
    if (editing && space.sites?.length) {
      const wrap = el("div", "lsd-section");
      const list = el("div", "lsd-sites");
      list.setAttribute("role", "list");
      list.setAttribute("aria-label", this.t("sites"));
      for (const site of space.sites) {
        const row = el("div", "lsd-site");
        row.setAttribute("role", "listitem");
        const x = el("button", "lsd-site-x");
        x.type = "button";
        x.title = this.t("siteRemove", { site });
        x.setAttribute("aria-label", x.title);
        x.append(this.iconNode("close", 16));
        x.addEventListener("click", () => {
          this.setSite(site, null);
          const next = row.nextElementSibling?.querySelector("button") || row.previousElementSibling?.querySelector("button") || name;
          row.remove();
          if (!list.childElementCount) {
            wrap.remove();
          }
          next.focus();
        });
        row.append(el("span", "lsd-site-name", site), x);
        list.append(row);
      }
      wrap.append(el("div", "lsd-label", this.t("sites")), list);
      box.append(wrap);
    }
    box.append(actions);
    panel.append(box);

    const full = !editing && this.list().length >= this.MAX;
    if (full) {
      const note = el("div", "lsd-hint", this.t("limit"));
      note.setAttribute("role", "status");
      actions.before(note);
    }
    const paint = () => {
      letterBtn.textContent = letterOf();
      ok.disabled = full || !name.value.trim();
    };
    name.addEventListener("input", paint);
    const submit = () => {
      const n = name.value.trim();
      if (!n || full) {
        name.focus();
        return;
      }
      panel.hidePopup();
      const icon = st.icon ? this.ICONS[st.icon][0] : "";
      if (editing) {
        const keep = this.iconKey(space) == st.icon ? space.icon : icon;
        this.update(space.id, { name: n, icon: keep, color: st.color });
        done?.(this.find(space.id));
      } else {
        const made = this.create(n, { icon, color: st.color, profile: st.profile });
        if (made) {
          done?.(made);
        }
      }
    };
    ok.addEventListener("click", submit);
    cancel.addEventListener("click", () => panel.hidePopup());
    name.addEventListener("keydown", e => {
      if (e.key == "Enter") {
        e.preventDefault();
        submit();
      }
    });
    panel.addEventListener("popupshown", () => name.focus(), { once: true });
    panel.addEventListener("popuphidden", () => panel.remove(), { once: true });
    paint();
    document.getElementById("mainPopupSet").append(panel);
    const target = anchor?.isConnected ? anchor : this.bar?.isConnected && !this.bar.hidden ? this.bar : null;
    if (target && target.getBoundingClientRect().width) {
      panel.openPopup(target, "after_start", 0, 4);
    } else {
      panel.openPopup(document.documentElement, "overlap", Math.max(0, (window.innerWidth - 360) / 2), 90);
    }
  },

  // Rename in place: the name row of the current space turns into a field.
  renameInline(s) {
    const bar = this.bar;
    const tabs = document.getElementById("tabbrowser-tabs");
    if (
      !bar?.isConnected ||
      s.id != this.current() ||
      bar.closest("#TabsToolbar") ||
      !tabs?.hasAttribute("expanded") ||
      !bar.getBoundingClientRect().width
    ) {
      return false;
    }
    document.getElementById("lumen-space-rename")?.remove();
    const XHTML = "http://www.w3.org/1999/xhtml";
    const row = document.createElementNS(XHTML, "div");
    row.id = "lumen-space-rename";
    const input = document.createElementNS(XHTML, "input");
    input.type = "text";
    input.maxLength = 60;
    input.value = s.name || this.spaceName(s);
    input.setAttribute("aria-label", this.t("rename").replace(/\s*…$/, ""));
    row.append(input);
    bar.before(row);
    bar.setAttribute("lumen-renaming", "true");
    let ready = false;
    let done = false;
    const finish = save => {
      if (done) {
        return;
      }
      done = true;
      const name = input.value.trim();
      row.remove();
      bar.removeAttribute("lumen-renaming");
      if (save && name && name != s.name) {
        this.update(s.id, { name });
      }
    };
    input.addEventListener("keydown", e => {
      e.stopPropagation();
      if (e.key == "Enter") {
        finish(true);
      } else if (e.key == "Escape") {
        finish(false);
      }
    });
    input.addEventListener("blur", () => ready && finish(true));
    setTimeout(() => {
      input.focus();
      input.select();
      ready = true;
    }, 60);
    return true;
  },

  promptRename(s) {
    if (this.renameInline(s)) {
      return;
    }
    const name = this.promptText(this.t("rename").replace(/\s*…$/, ""), this.t("renamePrompt"), s.name || this.spaceName(s));
    if (name) {
      this.update(s.id, { name });
    }
  },

  confirmDelete(s) {
    const rest = this.list().filter(x => x.id != s.id);
    let text = rest.length
      ? this.t("delPrompt", { name: this.spaceName(s), target: this.spaceName(rest[0]) })
      : this.t("delLast", { name: this.spaceName(s) });
    const own = !!this.ownProfile(s.id);
    if (own) {
      text += "\n\n" + this.t("delProfile");
    }
    const P = Services.prompt;
    const flags =
      P.BUTTON_POS_0 * P.BUTTON_TITLE_IS_STRING +
      P.BUTTON_POS_1 * P.BUTTON_TITLE_CANCEL +
      P.BUTTON_POS_2 * P.BUTTON_TITLE_IS_STRING +
      P.BUTTON_POS_1_DEFAULT;
    const check = { value: own };
    const choice = P.confirmEx(
      window,
      this.t("del").replace(/\s*…$/, ""),
      text,
      flags,
      this.t("delKeep"),
      null,
      this.t("delClose"),
      own ? this.t("delProfileCheck") : null,
      check
    );
    if (choice != 1) {
      this.remove(s.id, { closeTabs: choice == 2, dropProfile: own && check.value });
    }
  },

  startTiles() {
    try {
      const t = JSON.parse(Services.prefs.getStringPref("lumen.newtab.tiles", "[]"));
      return Array.isArray(t) ? t : [];
    } catch (e) {
      return [];
    }
  },

  initTabContextMenu() {
    const ctx = document.getElementById("tabContextMenu");
    const anchor = document.getElementById("context_moveTabOptions");
    if (!ctx || !anchor) {
      return;
    }
    const menu = document.createXULElement("menu");
    menu.id = "context_lumenMoveToSpace";
    const popup = document.createXULElement("menupopup");
    menu.append(popup);
    const always = document.createXULElement("menuitem");
    always.id = "context_lumenAlwaysThere";
    always.setAttribute("type", "checkbox");
    const create = document.createXULElement("menuitem");
    create.id = "context_lumenNewSpace";
    create.addEventListener("command", () => this.promptCreate(true));
    const bind = document.createXULElement("menuitem");
    bind.id = "context_lumenSiteSpace";
    bind.setAttribute("type", "checkbox");
    anchor.after(menu, always, bind, create);
    const start = document.createXULElement("menuitem");
    start.id = "context_lumenToStart";
    (document.getElementById("context_pinTab") || anchor).before(start);
    ctx.addEventListener("popupshowing", e => {
      if (e.target != ctx) {
        return;
      }
      const tabs = TabContextMenu.contextTabs || [TabContextMenu.contextTab];
      const page = tabs.length == 1 ? tabs[0].linkedBrowser.currentURI : null;
      const tiles = this.startTiles();
      start.hidden =
        !page ||
        !/^https?$/.test(page.scheme) ||
        PrivateBrowsingUtils.isWindowPrivate(window) ||
        tiles.some(x => x?.url == page.spec);
      start.setAttribute("label", lumenUiText(["Auf die Startseite legen", "Add to start page"]));
      start.oncommand = () => {
        const title = (tabs[0].label || "").trim().slice(0, 200);
        Services.prefs.setStringPref("lumen.newtab.tiles", JSON.stringify([...tiles, { title, url: page.spec, auto: !title }]));
      };
      // ohne Spaces: nur "Neuer Space …" anbieten
      const on = this.active();
      menu.hidden = !on;
      always.hidden = !on;
      create.hidden = on;
      create.setAttribute("label", this.t("newSpace"));
      menu.setAttribute("label", this.t("move"));
      always.setAttribute("label", this.t("always"));
      const allAlways = tabs.every(t => this.tabSpace(t) == this.ALWAYS);
      always.toggleAttribute("checked", allAlways);
      always.onclick = null;
      always.oncommand = () => this.setAlways(tabs, !allAlways);
      const site = tabs.length == 1 ? this.siteOf(tabs[0].linkedBrowser.currentURI) : "";
      const space = site ? this.tabSpace(tabs[0]) : "";
      bind.hidden = !on || !site || space == this.ALWAYS || PrivateBrowsingUtils.isWindowPrivate(window);
      if (!bind.hidden) {
        const bound = this.siteSpace(site);
        const mine = bound?.id == space && bound.site == site;
        bind.setAttribute("label", this.t("siteAlways"));
        bind.toggleAttribute("checked", mine);
        bind.oncommand = () => this.setSite(site, mine ? null : space);
      }
      popup.replaceChildren(
        ...this.spaceItems(id => this.moveTabs(tabs, id), tabs.length == 1 ? this.tabSpace(tabs[0]) : null)
      );
      popup.append(document.createXULElement("menuseparator"));
      popup.append(
        this.item(this.t("newSpace"), () => this.promptCreate(false, s => this.moveTabs(tabs, s.id)))
      );
    });
  },

  // Rechtsklick auf eine freie Stelle der Tableiste (Seitenleiste oder oben): "Neuer Space …"
  initBarContextMenu() {
    const ctx = document.getElementById("toolbar-context-menu");
    if (!ctx) {
      return;
    }
    const sep = document.createXULElement("menuseparator");
    sep.id = "toolbar-context-lumenNewSpace-sep";
    const item = this.item(this.t("newSpace"), () => this.promptCreate(true), { id: "toolbar-context-lumenNewSpace" });
    ctx.prepend(item, sep);
    ctx.addEventListener("popupshowing", e => {
      if (e.target != ctx) {
        return;
      }
      const node = ctx.triggerNode;
      const inTabs = !!node?.closest?.("#vertical-tabs, #TabsToolbar, #tabbrowser-tabs, #lumen-space-switcher");
      item.hidden = sep.hidden = !inTabs;
      item.setAttribute("label", this.t("newSpace"));
    });
  },

  // ------------------------------------------------------------------ start
  onKey(e) {
    if (!this.active()) {
      return;
    }
    if (!ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs").LuneraKeys.mods(e, "space")) {
      return;
    }
    let handled = true;
    const m = /^Digit([1-9])$/.exec(e.code);
    if (m) {
      const s = this.list()[Number(m[1]) - 1];
      if (s) {
        this.switchTo(s.id);
      }
    } else if (e.code == "ArrowLeft") {
      this.step(-1);
    } else if (e.code == "ArrowRight") {
      this.step(1);
    } else {
      handled = false;
    }
    if (handled) {
      e.preventDefault();
      e.stopPropagation();
    }
  },

  observe(subject, topic, data) {
    if (data == "sidebar.verticalTabs") {
      this.place();
      setTimeout(() => this.place(), 400);
      return;
    }
    if (data == this.PREF_CURRENT) {
      return; // each window keeps its own space
    }
    this.apply();
  },

  init() {
    if (this.bar || !document.getElementById("tabbrowser-tabs")) {
      return;
    }
    this.migrate();
    const bar = document.createXULElement("toolbarbutton");
    bar.id = "lumen-workspace-bar";
    bar.setAttribute("type", "menu");
    bar.setAttribute("skipintoolbarset", "true");
    const popup = document.createXULElement("menupopup");
    popup.id = "lumen-workspace-menu";
    popup.addEventListener("popupshowing", e => {
      if (e.target == popup) {
        this.buildBarMenu(popup);
      }
    });
    bar.append(popup);
    this.bar = bar;
    const sw = document.createXULElement("hbox");
    sw.id = "lumen-space-switcher";
    sw.setAttribute("skipintoolbarset", "true");
    this.switcher = sw;
    this.place();

    gBrowser.tabContainer.addEventListener("TabOpen", e => {
      if (!e.target.pinned) {
        // von einer Seite geoeffnet: der neue Tab gehoert in deren Space, auch wenn gerade ein anderer vorn ist
        const parent = e.detail?.openerBrowser;
        const opener = parent && gBrowser.getTabForBrowser(parent);
        const space = opener && this.tabSpace(opener);
        this.setTabSpace(e.target, space && space != this.ALWAYS ? space : this.current());
      }
    });
    gBrowser.tabContainer.addEventListener("TabPinned", e => {
      if (SessionStore.getCustomTabValue(e.target, this.KEY) != this.ALWAYS) {
        this.setTabSpace(e.target, this.current());
      }
    });
    gBrowser.tabContainer.addEventListener("TabUnpinned", e => {
      if (SessionStore.getCustomTabValue(e.target, this.KEY) == this.ALWAYS) {
        this.setTabSpace(e.target, this.current());
      }
    });
    // a tab of another space gets selected (all tabs menu, links, Ctrl+Tab): go to that space
    gBrowser.tabContainer.addEventListener("TabSelect", e => {
      if (this._opening) {
        return;
      }
      const s = this.tabSpace(e.target);
      if (s != this.ALWAYS && s != this.current()) {
        this.setCurrent(s);
        this.apply();
        this.animate(1);
      }
    });
    // wieder geoeffneter Tab: zurueck in seinen Space; gibt es den nicht mehr, bleibt er hier
    gBrowser.tabContainer.addEventListener("SSTabRestoring", e => {
      const tab = e.target;
      if (this._restoring || !this.active() || tab.closing) {
        return;
      }
      const v = SessionStore.getCustomTabValue(tab, this.KEY);
      if (v != this.ALWAYS && !this.list().some(s => s.id == v)) {
        this.setTabSpace(tab, this.current());
      } else if (v != this.ALWAYS && v != this.current() && tab.selected) {
        this.setCurrent(v);
      }
      this.apply();
    });
    window.addEventListener("SSWindowRestoring", () => {
      this._restoring = true;
    });
    window.addEventListener("SSWindowRestored", () => {
      this._restoring = false;
      this._current = "";
      if (BrowserWindowTracker.getTopWindow() == window) {
        gLuneraSpaceSettings.sync();
      }
      this.apply();
    });
    gBrowser.addTabsProgressListener({
      onLocationChange: (browser, progress, request, uri, flags) => {
        if (!progress.isTopLevel || flags & Ci.nsIWebProgressListener.LOCATION_CHANGE_SAME_DOCUMENT) {
          return;
        }
        const tab = gBrowser.getTabForBrowser(browser);
        if (tab && !this._opening && this.siteSpace(this.siteOf(uri))) {
          this.routeTab(tab, uri);
        }
      },
    });
    window.addEventListener("keydown", e => this.onKey(e), true);
    for (const p of [this.PREF_LIST, "sidebar.verticalTabs", "lumen.ui.lang"]) {
      Services.prefs.addObserver(p, this);
    }
    window.addEventListener("unload", () => {
      for (const p of [this.PREF_LIST, "sidebar.verticalTabs", "lumen.ui.lang"]) {
        Services.prefs.removeObserver(p, this);
      }
    });
    if (this.active()) {
      this.setCurrent(this.current());
    }
    this.initTabContextMenu();
    this.initBarContextMenu();
    gLuneraTabMenu.init();
    gLuneraTabSound.init();
    this.apply();
    ChromeUtils.importESModule("chrome://browser/content/LuneraSpacesBackup.sys.mjs")
      .LuneraSpacesBackup.start()
      .then(restored => {
        if (restored && !window.closed && this.active()) {
          gLuneraSpaceSettings.switchTo("", this.current());
        }
      })
      .catch(console.error);
  },
};

// Einstellungen pro Space: Darstellung, Startseite, Suche und Leistenanordnung gelten nur im aktuellen Space.
// Rechtsklick auf einen Tab: was gerade nicht geht, wird ausgeblendet, Seltenes steht unter "Mehr"
var gLuneraTabMenu = {
  RARE: ["context_selectAllTabs", "context_unloadTab", "context_closeDuplicateTabs", "context_lumenNewSpace"],

  init() {
    const ctx = document.getElementById("tabContextMenu");
    const close = document.getElementById("context_closeTab");
    if (!ctx || !close || document.getElementById("context_lumenMore")) {
      return;
    }
    const more = document.createXULElement("menu");
    more.id = "context_lumenMore";
    const popup = document.createXULElement("menupopup");
    more.append(popup);
    for (const id of this.RARE) {
      const item = document.getElementById(id);
      if (item) {
        popup.append(item);
      }
    }
    const sep = document.createXULElement("menuseparator");
    ctx.insertBefore(more, close.previousElementSibling?.localName == "menuseparator" ? close.previousElementSibling : close);
    more.after(sep);
    const off = n =>
      n.disabled ||
      (n.hasAttribute("disabled") && n.getAttribute("disabled") != "false") ||
      !!document.getElementById(n.getAttribute("command") || "")?.hasAttribute("disabled");
    const hide = n => {
      n.hidden = true;
      n.setAttribute("lumen-tidied", "true");
    };
    const tidy = box => {
      for (const n of box.children) {
        if (n.localName == "menu" && n.menupopup && !n.hidden) {
          tidy(n.menupopup);
          if (![...n.menupopup.children].some(c => !c.hidden && c.localName != "menuseparator")) {
            hide(n);
          }
        } else if (n.localName == "menuitem" && !n.hidden && off(n)) {
          hide(n);
        }
      }
      let last = null;
      let lead = true;
      for (const n of box.children) {
        if (n.hidden || getComputedStyle(n).display == "none") {
          continue;
        }
        if (n.localName == "menuseparator") {
          if (lead || last?.localName == "menuseparator") {
            hide(n);
            continue;
          }
        }
        lead = false;
        last = n;
      }
      if (last?.localName == "menuseparator") {
        hide(last);
      }
    };
    // am Dokument: laeuft erst, wenn alle anderen das Menue vorbereitet haben
    document.addEventListener("popupshowing", e => {
      if (e.target != ctx) {
        return;
      }
      more.setAttribute("label", lumenUiText(["Mehr", "More"]));
      tidy(ctx);
    });
    ctx.addEventListener("popuphidden", e => {
      if (e.target != ctx) {
        return;
      }
      for (const n of ctx.querySelectorAll("[lumen-tidied]")) {
        n.hidden = false;
        n.removeAttribute("lumen-tidied");
      }
    });
  },
};

var gLuneraTabSound = {
  init() {
    gBrowser.tabContainer.addEventListener("TabAttrModified", e => {
      if (e.detail.changed.some(a => a == "muted" || a == "soundplaying")) {
        this.name(e.target);
      }
    });
    gBrowser.tabContainer.addEventListener("TabOpen", e => this.name(e.target));
    gBrowser.tabs.forEach(t => this.name(t));
  },

  name(tab) {
    const text = tab.hasAttribute("muted")
      ? lumenUiText(["Ton wieder einschalten", "Turn sound back on"])
      : tab.hasAttribute("soundplaying")
        ? lumenUiText(["Tab stummschalten", "Mute tab"])
        : "";
    const button = tab.querySelector(".tab-audio-button");
    const overlay = tab.querySelector(".tab-icon-overlay");
    if (button) {
      if (text) {
        button.setAttribute("aria-label", text);
      } else {
        button.removeAttribute("aria-label");
      }
    }
    if (overlay) {
      overlay.setAttribute("role", text ? "button" : "presentation");
      if (text) {
        overlay.setAttribute("aria-label", text);
      } else {
        overlay.removeAttribute("aria-label");
      }
    }
  },
};

var gLuneraTranslate = {
  PREF: "browser.translations.enable",
  _loading: new WeakSet(),

  async open() {
    if (!Services.prefs.getBoolPref(this.PREF, false)) {
      const P = Services.prompt;
      const flags =
        P.BUTTON_POS_0 * P.BUTTON_TITLE_IS_STRING + P.BUTTON_POS_1 * P.BUTTON_TITLE_CANCEL + P.BUTTON_POS_1_DEFAULT;
      const choice = P.confirmEx(
        window,
        lumenUiText(["Seite übersetzen", "Translate page"]),
        lumenUiText([
          "Lunera übersetzt auf diesem Gerät, der Text der Seite wird nirgendwohin geschickt. Dafür wird je Sprache einmal ein Sprachpaket geladen, meist 20 bis 60 MB. Die genaue Größe steht vor dem Übersetzen da, vorher wird kein Sprachpaket geladen.",
          "Lunera translates on this device, the text of the page is not sent anywhere. For each language a language pack is downloaded once, usually 20 to 60 MB. The exact size is shown before translating, no language pack is downloaded earlier.",
        ]),
        flags,
        lumenUiText(["Einschalten", "Turn on"]),
        null,
        null,
        null,
        {}
      );
      if (choice != 0) {
        return;
      }
      Services.prefs.setBoolPref(this.PREF, true);
      const lang = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang;
      if (!Services.prefs.getStringPref("browser.translations.mostRecentTargetLanguages", "")) {
        Services.prefs.setStringPref("browser.translations.mostRecentTargetLanguages", lang == "zh" ? "zh-Hans" : lang);
      }
    }
    try {
      await TranslationsParent.getSupportedLanguages();
    } catch (e) {
      Services.prompt.alert(
        window,
        lumenUiText(["Seite übersetzen", "Translate page"]),
        lumenUiText([
          "Die Liste der Sprachen ließ sich nicht laden. Prüfe die Verbindung und versuche es noch einmal.",
          "The list of languages could not be loaded. Check the connection and try again.",
        ])
      );
      return;
    }
    FullPageTranslationsPanel.open(new Event("command"));
  },

  async sizeNote(from, to) {
    const box = document.getElementById("full-page-translations-panel-lang-selection");
    if (!box) {
      return;
    }
    let note = document.getElementById("lumen-translations-size");
    if (!note) {
      note = document.createXULElement("description");
      note.id = "lumen-translations-size";
      box.append(note);
    }
    const key = from + ">" + to;
    this._key = key;
    note.hidden = true;
    if (!from || !to || from == to) {
      return;
    }
    let size = 0;
    try {
      size = Number(await TranslationsParent.getExpectedTranslationDownloadSize(from, to)) || 0;
    } catch (e) {}
    if (this._key != key || !size) {
      return;
    }
    note.textContent = lumenUiText(["Sprachpaket: {size}, wird einmal geladen", "Language pack: {size}, downloaded once"]).replace(
      "{size}",
      Math.max(1, Math.round(size / 1048576)) + " MB"
    );
    note.hidden = false;
  },

  async loading(actor) {
    const browser = actor.browsingContext?.top?.embedderElement;
    if (!browser || !gBrowser.getTabForBrowser(browser)) {
      return;
    }
    const NAME = "lunera-translate-loading";
    const box = gBrowser.getNotificationBox(browser);
    const pair = () => {
      try {
        const s = actor.languageState;
        return s.isEngineReady || s.error ? null : s.requestedLanguagePair;
      } catch (e) {
        return null;
      }
    };
    const clear = () => {
      const old = box.getNotificationWithValue(NAME);
      if (old) {
        box.removeNotification(old);
      }
    };
    const { sourceLanguage: from, targetLanguage: to } = pair() || {};
    if (!from) {
      clear();
      return;
    }
    if (this._loading.has(browser)) {
      return;
    }
    this._loading.add(browser);
    try {
      const size = Number(await TranslationsParent.getExpectedTranslationDownloadSize(from, to)) || 0;
      if (size && pair() && !box.getNotificationWithValue(NAME)) {
        await box.appendNotification(NAME, {
          label: lumenUiText([
            "Sprachpaket wird geladen. Danach wird die Seite übersetzt.",
            "Downloading the language pack. The page will be translated afterwards.",
          ]),
          priority: box.PRIORITY_INFO_MEDIUM,
        });
      }
    } catch (e) {
    } finally {
      this._loading.delete(browser);
    }
    if (!pair()) {
      clear();
    }
  },
};

var gLuneraSpaceSettings = {
  PREF: "lumen.spacesettings",
  BASE: "__base",
  KEYS: [
    "lumen.design.style", "lumen.design.tint", "lumen.design.tintColor",
    "lumen.design.tone", "lumen.design.customBg1", "lumen.design.customBg2",
    "lumen.design.customAcc1", "lumen.design.customAcc2", "lumen.design.customColors",
    "lumen.design.liquid", "lumen.design.backdrop", "lumen.newtab.layout", "lumen.newtab.logo", "lumen.newtab.mode",
    "lumen.newtab.tiles", "lumen.urlbar.position", "lumen.urlbar.compact",
    "lumen.tabbar.position", "lumen.toolbar.minimal", "lumen.layout.card",
  ],
  APPLIED: "lumen.spacesettings.applied",
  _applying: false,

  applied() {
    const id = Services.prefs.getStringPref(this.APPLIED, "");
    return gLumenSpaces.list().some(s => s.id == id) ? id : "";
  },

  // Fenster kommt nach vorn: seine Einstellungen gelten, gespeichert wird unter dem zuletzt angewendeten Space
  sync() {
    if (!gLumenSpaces.active()) {
      return;
    }
    const cur = gLumenSpaces.current();
    const applied = this.applied();
    if (cur && applied && cur != applied) {
      this.switchTo(applied, cur);
      Services.prefs.setStringPref(gLumenSpaces.PREF_CURRENT, cur);
    }
  },

  read() {
    try {
      const d = JSON.parse(Services.prefs.getStringPref(this.PREF, "{}"));
      return d && typeof d == "object" ? d : {};
    } catch (e) {
      return {};
    }
  },

  write(d) {
    const ids = new Set(gLumenSpaces.list().map(x => x.id).concat(this.BASE));
    for (const k of Object.keys(d)) {
      if (!ids.has(k)) {
        delete d[k];
      }
    }
    Services.prefs.setStringPref(this.PREF, JSON.stringify(d));
  },

  get(k) {
    switch (Services.prefs.getPrefType(k)) {
      case Services.prefs.PREF_STRING: return { t: "s", v: Services.prefs.getStringPref(k) };
      case Services.prefs.PREF_INT: return { t: "i", v: Services.prefs.getIntPref(k) };
      case Services.prefs.PREF_BOOL: return { t: "b", v: Services.prefs.getBoolPref(k) };
    }
    return null;
  },

  set(k, e) {
    if (
      (k == "lumen.design.style" && e && e.v != "flat") ||
      (k == "lumen.design.backdrop" && ["baender", "sturm"].includes(e?.v))
    ) {
      e = null;
    }
    if (!e) {
      Services.prefs.clearUserPref(k);
    } else if (e.t == "s") {
      Services.prefs.setStringPref(k, e.v);
    } else if (e.t == "i") {
      Services.prefs.setIntPref(k, e.v);
    } else if (e.t == "b") {
      Services.prefs.setBoolPref(k, e.v);
    }
  },

  snapshot() {
    const o = {};
    for (const k of this.KEYS) {
      if (Services.prefs.prefHasUserValue(k)) {
        o[k] = this.get(k);
      }
    }
    return o;
  },

  switchTo(from, to) {
    if (!to || !gLumenSpaces.active()) {
      return;
    }
    const src = this.applied() || from || this.BASE;
    Services.prefs.setStringPref(this.APPLIED, to);
    if (src == to) {
      return;
    }
    const d = this.read();
    d[src] = this.snapshot();
    const target = d[to] || Object.assign({}, d[src], { "lumen.newtab.tiles": { t: "s", v: "[]" } });
    d[to] = target;
    this._applying = true;
    try {
      for (const k of this.KEYS) {
        const cur = this.get(k), want = target[k];
        if (!want ? Services.prefs.prefHasUserValue(k) : !cur || cur.v !== want.v) {
          this.set(k, want);
        }
      }
    } finally {
      this._applying = false;
    }
    this.write(d);
  },

  observe(subject, topic, k) {
    if (this._applying || !gLumenSpaces.active()) {
      return;
    }
    const id = this.applied() || gLumenSpaces._current;
    if (!id || id == gLumenSpaces.ALWAYS) {
      return;
    }
    const d = this.read();
    d[id] = Object.assign(d[id] || {}, { [k]: Services.prefs.prefHasUserValue(k) ? this.get(k) : undefined });
    this.write(d);
  },

  // Die vier eigenen Farben gehoeren erst jetzt zu den Einstellungen je Space. Bisher galten sie ueberall:
  // einmalig in jeden gespeicherten Space uebernehmen, sonst gingen sie beim naechsten Wechsel verloren.
  migrateColors() {
    const DONE = "lumen.spacesettings.colors";
    if (Services.prefs.getBoolPref(DONE, false)) {
      return;
    }
    Services.prefs.setBoolPref(DONE, true);
    const d = this.read();
    let changed = false;
    for (const k of this.KEYS.filter(x => /\.custom(Bg|Acc)[12]$/.test(x))) {
      if (!Services.prefs.prefHasUserValue(k)) {
        continue;
      }
      for (const id of Object.keys(d)) {
        if (d[id] && typeof d[id] == "object" && !d[id][k]) {
          d[id][k] = this.get(k);
          changed = true;
        }
      }
    }
    if (changed) {
      this.write(d);
    }
  },

  // Hell und Dunkel gelten fuer alle Spaces. Es bleibt der Wert, der gerade gilt, also der des zuletzt benutzten Space.
  migrateScheme() {
    const KEYS = ["lumen.design.scheme", "ui.systemUsesDarkTheme"];
    const d = this.read();
    const old = {};
    for (const [id, s] of Object.entries(d)) {
      for (const k of KEYS) {
        if (s?.[k]) {
          (old[id] ||= {})[k] = s[k];
          delete s[k];
        }
      }
    }
    if (Object.keys(old).length) {
      Services.prefs.setStringPref("lumen.spacesettings.schemeBackup", JSON.stringify(old));
      this.write(d);
    }
  },

  // Entfallene Hintergruende auch aus den gespeicherten Spaces nehmen, dort gilt dann der Standard
  migrateBackdrop() {
    const d = this.read();
    let changed = false;
    for (const s of Object.values(d)) {
      if (["baender", "sturm"].includes(s?.["lumen.design.backdrop"]?.v)) {
        delete s["lumen.design.backdrop"];
        changed = true;
      }
    }
    if (changed) {
      this.write(d);
    }
  },

  init() {
    this.migrateColors();
    this.migrateBackdrop();
    this.migrateScheme();
    for (const k of this.KEYS) {
      Services.prefs.addObserver(k, this);
    }
    window.addEventListener("activate", () => this.sync());
    window.addEventListener("unload", () => {
      for (const k of this.KEYS) {
        Services.prefs.removeObserver(k, this);
      }
    });
  },
};
window.addEventListener("load", () => gLuneraSpaceSettings.init(), { once: true });

var gLuneraDownloadRow = {
  row: null,
  items: new Set(),
  ready: false,

  build() {
    const row = document.createXULElement("hbox");
    row.id = "lumen-download-row";
    row.setAttribute("role", "button");
    row.setAttribute("tabindex", "0");
    row.setAttribute("skipintoolbarset", "true");
    row.setAttribute("overflows", "false");
    row.setAttribute("consumeanchor", "lumen-download-row");
    row.setAttribute("aria-haspopup", "dialog");
    row.hidden = true;
    const icon = document.createXULElement("hbox");
    icon.className = "lumen-download-icon";
    icon.setAttribute("consumeanchor", "lumen-download-row");
    icon.append(document.createXULElement("image"));
    const name = document.createXULElement("label");
    name.className = "lumen-download-name";
    name.setAttribute("crop", "end");
    name.setAttribute("flex", "1");
    const meta = document.createXULElement("label");
    meta.className = "lumen-download-meta";
    const folder = document.createXULElement("toolbarbutton");
    folder.className = "lumen-download-folder";
    const close = document.createXULElement("toolbarbutton");
    close.className = "lumen-download-close";
    row.append(icon, name, meta, folder, close);
    row.addEventListener("click", e => {
      if (e.button != 0) {
        return;
      }
      if (e.target.closest(".lumen-download-folder")) {
        this.finished()?.showContainingDirectory().catch(console.error);
        return;
      }
      if (e.target.closest(".lumen-download-close")) {
        this.clear(true);
        return;
      }
      DownloadsPanel.showPanel(true);
    });
    row.addEventListener("keydown", e => {
      if (e.key == "Enter" || e.key == " ") {
        e.preventDefault();
        DownloadsPanel.showPanel(true, true);
      } else if (e.key == "Delete" || e.key == "Escape") {
        this.clear(true);
      }
    });
    this.row = row;
    this.name = name;
    this.meta = meta;
    this.folder = folder;
    this.close = close;
  },

  // der eine fertige Download, den die Zeile zeigt
  finished() {
    const all = [...this.items];
    return all.length == 1 && all[0].succeeded && all[0].target?.exists !== false ? all[0] : null;
  },

  // Woran das Download-Feld haengt, solange kein eigener Knopf in der Leiste liegt
  anchor() {
    const root = document.documentElement;
    if (root.hasAttribute("customizing") || root.hasAttribute("inDOMFullscreen")) {
      return null;
    }
    const icon = this.row.querySelector(".lumen-download-icon");
    return icon.getBoundingClientRect().width > 0 ? icon : document.getElementById("PanelUI-menu-button");
  },

  // Eigener Download-Knopf in der Leiste (Anpassen): er zeigt den Stand, die Zeile bleibt weg
  toolbarButton() {
    const button = document.getElementById("downloads-button");
    const bar = button?.closest("#nav-bar, #TabsToolbar, #PersonalToolbar");
    return bar?.getBoundingClientRect().height > 0 && button.getBoundingClientRect().width > 0
      ? button
      : null;
  },

  place() {
    const sw = document.getElementById("lumen-space-switcher");
    const overlay = Services.prefs.getStringPref("sidebar.visibility", "") == "expand-on-hover";
    if (!overlay && sw?.parentNode?.getBoundingClientRect().width > 0) {
      if (sw.previousElementSibling != this.row) {
        sw.before(this.row);
      }
      return;
    }
    const bar = document.getElementById("nav-bar-customization-target");
    const next = bar.querySelector(
      ':scope > :is(#unified-extensions-button, .unified-extensions-item, [id$="-browser-action"])'
    );
    if (this.row.parentNode != bar || this.row.nextElementSibling != next) {
      bar.insertBefore(this.row, next);
    }
  },

  isPaused(download) {
    return download.canceled && download.hasPartialData;
  },

  isRunning(download) {
    return !download.stopped || (!download.succeeded && !download.error && !download.canceled);
  },

  clear(withPaused = false) {
    for (const d of this.items) {
      if (!this.isRunning(d) && (withPaused || !this.isPaused(d))) {
        this.items.delete(d);
      }
    }
    this.paint();
  },

  fileName(download) {
    const path = download.target?.path || "";
    return path.split(/[\\/]/).pop() || download.source?.url || "";
  },

  // Anteil ueber alle Dateien, null solange eine Groesse fehlt
  percent(downloads) {
    let loaded = 0;
    let total = 0;
    for (const d of downloads) {
      if (!d.succeeded && !d.hasProgress) {
        return null;
      }
      loaded += d.currentBytes;
      total += d.succeeded ? d.currentBytes : d.totalBytes;
    }
    return total ? Math.min(100, Math.floor((loaded / total) * 100)) : null;
  },

  bytes(downloads) {
    const sum = downloads.reduce((n, d) => n + d.currentBytes, 0);
    if (!sum) {
      return "…";
    }
    const units = ["B", "KB", "MB", "GB", "TB"];
    const i = Math.min(units.length - 1, Math.floor(Math.log2(sum) / 10));
    const { lang } = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings;
    const value = sum / 1024 ** i;
    return value.toLocaleString(lang, { maximumFractionDigits: i > 1 && value < 100 ? 1 : 0 }) + " " + units[i];
  },

  mark(node, state, percent) {
    if (state) {
      node.setAttribute("lunera-download", state);
      node.style.setProperty("--lunera-p", percent ?? 0);
    } else {
      node.removeAttribute("lunera-download");
      node.style.removeProperty("--lunera-p");
    }
  },

  paint() {
    const all = [...this.items];
    const button = this.toolbarButton();
    if (!all.length) {
      if (!this.row.hidden && DownloadsPanel.isPanelShowing) {
        this.mark(this.row, "idle");
        this.name.value = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.word("downloads");
        this.meta.hidden = true;
        this.folder.hidden = true;
        this.row.removeAttribute("lumen-file");
        this.row.removeAttribute("tooltiptext");
        this.row.setAttribute("aria-label", this.name.value);
      } else {
        this.row.hidden = true;
      }
      this.state = "";
      if (button) {
        this.mark(button, "");
        button.removeAttribute("aria-description");
      }
      return;
    }
    const strings = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings;
    const states = strings.downloadStates();
    const running = all.filter(d => this.isRunning(d));
    const paused = all.filter(d => this.isPaused(d));
    const failed = all.filter(d => d.error && !d.canceled);
    const open = running.length ? running : paused;
    const shown = open.length ? open : all;
    const last = shown[shown.length - 1];
    let state = "done";
    let meta = "";
    let spoken = states.stateCompleted || "Completed";
    let percent = null;
    if (open.length) {
      percent = this.percent(all.filter(d => d.succeeded || open.includes(d)));
      const amount = percent === null ? this.bytes(open) : percent + " %";
      if (running.length) {
        state = percent === null ? "unknown" : "running";
        meta = spoken = amount;
      } else {
        state = "paused";
        meta = states.statePaused || "Paused";
        spoken = meta + ", " + amount;
      }
    } else if (failed.length) {
      state = "failed";
      const blocked = failed.every(d => d.hasBlockedData || d.error.becauseBlocked);
      meta = blocked ? states.stateBlocked || "Blocked" : states.stateFailed || "Failed";
      if (all.length > 1 && !blocked) {
        meta = lumenUiText(["{n} von {all} fehlgeschlagen", "{n} of {all} failed"]).replace("{n}", failed.length).replace("{all}", all.length);
      }
      spoken = meta;
    }
    const title = strings.word("downloads");
    const name = shown.length > 1 ? (state == "failed" ? title : shown.length + " " + title) : this.fileName(last);
    const label = (shown.length > 1 ? name : title + ": " + name) + ", " + spoken;
    const phase = open.length ? "open" : state;
    if (phase != this.state && Services.focus.activeWindow == window) {
      A11yUtils.announce({ raw: label.replace(/, …$/, "") }).catch(console.error);
    }
    this.state = phase;
    if (button) {
      this.row.hidden = true;
      this.mark(button, state, percent);
      button.setAttribute("aria-description", label);
      return;
    }
    this.place();
    this.mark(this.row, state, percent);
    this.name.value = name;
    this.meta.value = meta;
    this.meta.hidden = !meta;
    const names = shown.slice(0, 10).map(d => this.fileName(d));
    if (shown.length > names.length) {
      names.push("…");
    }
    const compact = this.row.parentNode.id != "vertical-tabs" || !gBrowser.tabContainer.hasAttribute("expanded");
    if (compact) {
      names.push(spoken);
    }
    const tip = names.join("\n");
    if (compact || shown.length > 1 || tip.length > 22) {
      this.row.setAttribute("tooltiptext", tip);
    } else {
      this.row.removeAttribute("tooltiptext");
    }
    this.row.setAttribute("aria-label", label);
    this.close.setAttribute("tooltiptext", strings.word("close"));
    this.folder.hidden = !this.finished();
    this.folder.setAttribute("tooltiptext", lumenUiText(["Ordner öffnen", "Open folder"]));
    this.row.toggleAttribute("lumen-file", !this.folder.hidden);
    this.row.hidden = false;
  },

  add(download) {
    if ([...this.items].every(d => !this.isRunning(d) && !this.isPaused(d))) {
      for (const d of this.items) {
        if (d.succeeded) {
          this.items.delete(d);
        }
      }
    }
    this.items.add(download);
    this.paint();
  },

  async init() {
    if (this.row) {
      return;
    }
    this.build();
    const { Downloads } = ChromeUtils.importESModule("resource://gre/modules/Downloads.sys.mjs");
    const list = await Downloads.getList(
      PrivateBrowsingUtils.isWindowPrivate(window) ? Downloads.PRIVATE : Downloads.PUBLIC
    );
    const view = {
      onDownloadAdded: download => {
        if (this.ready || !download.stopped) {
          this.add(download);
        }
      },
      onDownloadChanged: download => {
        if (this.items.has(download)) {
          if (download.canceled && !download.hasPartialData) {
            this.items.delete(download);
          }
          this.paint();
        } else if (!download.stopped) {
          this.add(download);
        }
      },
      onDownloadRemoved: download => {
        if (this.items.delete(download)) {
          this.paint();
        }
      },
    };
    await list.addView(view);
    this.ready = true;
    const watch = new ResizeObserver(() => this.items.size && this.paint());
    watch.observe(document.getElementById("vertical-tabs"));
    gBrowser.tabContainer.addEventListener("TabSelect", () => {
      if (this.items.size && gBrowser.selectedBrowser.currentURI.spec.endsWith("library.html#downloads")) {
        this.clear();
      }
    });
    document.getElementById("mainPopupSet").addEventListener("popuphidden", e => {
      if (e.target.id == "downloadsPanel") {
        this.clear();
      }
    });
    window.addEventListener("unload", () => list.removeView(view), { once: true });
  },
};
window.addEventListener("load", () => gLuneraDownloadRow.init().catch(console.error), { once: true });
