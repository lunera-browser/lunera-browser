/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

/**
 * Lunera: interne Seiten und Befehle unter kurzen @-Namen (@settings, @vault, ...).
 * Die Adressleiste zeigt den Namen der Seite in der Sprache der Oberflaeche.
 * LumenPages ordnet Adressen und Namen einander zu, der Provider bietet die
 * Namen in der Adressleiste an.
 */

import {
  UrlbarProvider,
  UrlbarUtils,
} from "moz-src:///browser/components/urlbar/UrlbarUtils.sys.mjs";

const lazy = {};

ChromeUtils.defineESModuleGetters(lazy, {
  AboutNewTab: "resource:///modules/AboutNewTab.sys.mjs",
  BrowserWindowTracker: "resource:///modules/BrowserWindowTracker.sys.mjs",
  PrivateBrowsingUtils: "resource://gre/modules/PrivateBrowsingUtils.sys.mjs",
  SessionWindowUI: "resource:///modules/sessionstore/SessionWindowUI.sys.mjs",
  UrlbarResult: "chrome://browser/content/urlbar/UrlbarResult.mjs",
});

const SETTINGS = "chrome://browser/content/lumen/altui/settings.html";
const NEWTAB = "chrome://browser/content/lumen/altui/newtab.html";
const LIBRARY = "chrome://browser/content/lumen/altui/library.html";
const PLACES = "chrome://browser/content/places/places.xhtml";
const DOWNLOADS_VIEW =
  "chrome://browser/content/downloads/contentAreaDownloadsView.xhtml";
const LOCK_ID = "lock@lumen.browser";
const SHIELD_ID = "lumen-shield@lumen.browser";
const ICON = "chrome://browser/skin/lumen/lumen-mark-mono.svg";
const ICONS = "chrome://browser/skin/lumen/icons/";
const PAGE_ICONS = {
  settings: "settings",
  vault: "vault",
  history: "history",
  bookmarks: "bookmark",
  downloads: "download",
  extensions: "blocks",
  account: "user",
  help: "command",
  design: "palette",
  privacy: "shield",
  adblock: "shieldCheck",
  language: "translate",
  startpage: "home",
  search: "search",
  vpn: "vpn",
  performance: "bolt",
  keys: "keyboard",
  about: "info",
  profiles: "switchUser",
  newtab: "plus",
  welcome: "sparkle",
  private: "incognito",
  spaces: "layers",
  reopen: "reload",
  copy: "copy",
  screenshot: "camera",
  print: "print",
  mute: "mute",
  dark: "moon",
  light: "sun",
  fullscreen: "expand",
  import: "upload",
  clear: "broom",
  restart: "power",
};

const HELP = "chrome://browser/content/lumen-shortcuts.html";
const LANGS = ["de", "en", "nl", "fr", "es", "ja", "pl", "zh", "cs"];

function openSpaces(win) {
  const spaces = win.gLumenSpaces;
  if (!spaces?.list().length) {
    spaces?.promptCreate(true);
    return;
  }
  const doc = win.document;
  doc.getElementById("lumen-space-shortcut")?.remove();
  const popup = doc.createXULElement("menupopup");
  popup.id = "lumen-space-shortcut";
  doc.getElementById("mainPopupSet").append(popup);
  spaces.buildBarMenu(popup);
  popup.openPopup(win.gURLBar, "after_start");
}

function takeScreenshot(win) {
  Services.obs.notifyObservers(win, "menuitem-screenshot", "Shortcut");
}

function printPage(win) {
  win.PrintUtils.startPrintWindow(
    win.gBrowser.selectedBrowser.browsingContext
  );
}

function copyAddress(win) {
  const spec = Services.io.createExposableURI(win.gBrowser.currentURI).spec;
  Cc["@mozilla.org/widget/clipboardhelper;1"]
    .getService(Ci.nsIClipboardHelper)
    .copyString(LumenPages.displayName(spec) ?? spec);
  const shown = el => el?.getBoundingClientRect().width > 0;
  const anchor = [
    win.gURLBar.querySelector(".urlbar-input-container"),
    win.gBrowser.selectedTab,
  ].find(shown);
  if (anchor) {
    win.ConfirmationHint.show(anchor, "lumen-address-copied");
  }
}

function toggleMute(win) {
  const tabs = win.gBrowser.tabs.filter(tab => tab.linkedPanel);
  const mute = tabs.some(tab => !tab.linkedBrowser.audioMuted);
  for (const tab of tabs) {
    if (tab.linkedBrowser.audioMuted != mute) {
      tab.toggleMuteAudio();
    }
  }
}

const RESTART = {
  de: "Lunera jetzt neu starten? Offene Tabs kommen zurück, private Fenster werden geschlossen.",
  en: "Restart Lunera now? Open tabs come back, private windows are closed.",
  nl: "Lunera nu opnieuw starten? Open tabbladen komen terug, privévensters worden gesloten.",
  fr: "Redémarrer Lunera maintenant ? Les onglets ouverts reviennent, les fenêtres privées sont fermées.",
  es: "¿Reiniciar Lunera ahora? Las pestañas abiertas vuelven, las ventanas privadas se cierran.",
  ja: "Lunera を今すぐ再起動しますか？開いているタブは復元され、プライベートウィンドウは閉じます。",
  pl: "Uruchomić Lunera ponownie? Otwarte karty wrócą, okna prywatne zostaną zamknięte.",
  zh: "现在重新启动 Lunera 吗？打开的标签页会恢复，隐私窗口将关闭。",
  cs: "Restartovat Lunera? Otevřené panely se obnoví, anonymní okna se zavřou.",
};

function restart(win) {
  if (!Services.prompt.confirm(win, "Lunera", RESTART[LumenPages.lang])) {
    return;
  }
  const cancel = Cc["@mozilla.org/supports-PRBool;1"].createInstance(
    Ci.nsISupportsPRBool
  );
  Services.obs.notifyObservers(cancel, "quit-application-requested", "restart");
  if (!cancel.data) {
    Services.startup.quit(
      Ci.nsIAppStartup.eAttemptQuit | Ci.nsIAppStartup.eRestart
    );
  }
}

/* labels: in der Reihenfolge von LANGS */
const PAGES = [
  {
    name: "settings",
    group: "page",
    keys: ["einstellungen", "preferences"],
    url: () => SETTINGS,
    labels: [
      "Einstellungen",
      "Settings",
      "Instellingen",
      "Paramètres",
      "Ajustes",
      "設定",
      "Ustawienia",
      "设置",
      "Nastavení",
    ],
  },
  {
    name: "vault",
    former: "lock",
    group: "page",
    keys: ["lock", "passwoerter", "passwords", "logins", "anmeldungen"],
    extension: LOCK_ID,
    path: "app/index.html?mode=tab",
    labels: [
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
      "Lunera Vault",
    ],
  },
  {
    name: "history",
    group: "page",
    keys: ["verlauf"],
    url: () => LIBRARY + "#history",
    labels: [
      "Verlauf",
      "History",
      "Geschiedenis",
      "Historique",
      "Historial",
      "履歴",
      "Historia",
      "历史记录",
      "Historie",
    ],
  },
  {
    name: "bookmarks",
    group: "page",
    keys: ["lesezeichen", "favoriten"],
    url: () => LIBRARY + "#bookmarks",
    labels: [
      "Lesezeichen",
      "Bookmarks",
      "Bladwijzers",
      "Favoris",
      "Marcadores",
      "ブックマーク",
      "Zakładki",
      "书签",
      "Záložky",
    ],
  },
  {
    name: "downloads",
    group: "page",
    keys: [],
    url: () => LIBRARY + "#downloads",
    labels: [
      "Downloads",
      "Downloads",
      "Downloads",
      "Téléchargements",
      "Descargas",
      "ダウンロード",
      "Pobrane",
      "下载",
      "Stažené soubory",
    ],
  },
  {
    name: "extensions",
    group: "section",
    keys: ["erweiterungen", "addons"],
    url: () => SETTINGS + "#erweiterungen",
    labels: [
      "Erweiterungen",
      "Extensions",
      "Extensies",
      "Extensions",
      "Extensiones",
      "拡張機能",
      "Rozszerzenia",
      "扩展",
      "Rozšíření",
    ],
  },
  {
    name: "account",
    group: "section",
    keys: ["konto"],
    url: () => SETTINGS + "#konto",
    labels: [
      "Konto",
      "Account",
      "Account",
      "Compte",
      "Cuenta",
      "アカウント",
      "Konto",
      "账户",
      "Účet",
    ],
  },
  {
    name: "help",
    group: "page",
    keys: ["hilfe"],
    url: () => HELP,
    labels: [
      "Befehle",
      "Commands",
      "Opdrachten",
      "Commandes",
      "Comandos",
      "コマンド",
      "Polecenia",
      "命令",
      "Příkazy",
    ],
  },
  {
    name: "design",
    group: "section",
    keys: ["aussehen", "theme"],
    url: () => SETTINGS + "#design",
    labels: [
      "Design",
      "Appearance",
      "Uiterlijk",
      "Apparence",
      "Apariencia",
      "外観",
      "Wygląd",
      "外观",
      "Vzhled",
    ],
  },
  {
    name: "privacy",
    group: "section",
    keys: ["datenschutz", "sicherheit", "security"],
    url: () => SETTINGS + "#datenschutz",
    labels: [
      "Sicherheit und Datenschutz",
      "Security and privacy",
      "Beveiliging en privacy",
      "Sécurité et confidentialité",
      "Seguridad y privacidad",
      "セキュリティとプライバシー",
      "Bezpieczeństwo i prywatność",
      "安全与隐私",
      "Zabezpečení a soukromí",
    ],
  },
  {
    name: "adblock",
    group: "section",
    keys: ["werbeblocker", "shield", "schutz"],
    url: () => SETTINGS + "#werbeblocker",
    labels: [
      "Werbeblocker",
      "Ad blocker",
      "Adblocker",
      "Bloqueur de publicités",
      "Bloqueador de anuncios",
      "広告ブロッカー",
      "Blokowanie reklam",
      "广告拦截",
      "Blokování reklam",
    ],
  },
  {
    name: "language",
    group: "section",
    keys: ["sprache"],
    url: () => SETTINGS + "#sprache",
    labels: [
      "Sprache",
      "Language",
      "Taal",
      "Langue",
      "Idioma",
      "言語",
      "Język",
      "语言",
      "Jazyk",
    ],
  },
  {
    name: "startpage",
    group: "section",
    keys: ["startseite"],
    url: () => SETTINGS + "#startseite",
    labels: [
      "Startseite anpassen",
      "Customize start page",
      "Startpagina aanpassen",
      "Personnaliser la page d’accueil",
      "Personalizar la página de inicio",
      "スタートページの設定",
      "Dostosuj stronę startową",
      "自定义起始页",
      "Upravit úvodní stránku",
    ],
  },
  {
    name: "search",
    group: "section",
    keys: ["suche", "suchmaschine"],
    url: () => SETTINGS + "#suche",
    labels: [
      "Suchmaschine",
      "Search engine",
      "Zoekmachine",
      "Moteur de recherche",
      "Buscador",
      "検索エンジン",
      "Wyszukiwarka",
      "搜索引擎",
      "Vyhledávač",
    ],
  },
  {
    name: "vpn",
    group: "section",
    keys: [],
    pref: "lunera.private.edition",
    url: () => SETTINGS + "#vpn",
    labels: [
      "VPN",
      "VPN",
      "VPN",
      "VPN",
      "VPN",
      "VPN",
      "VPN",
      "VPN",
      "VPN",
    ],
  },
  {
    name: "performance",
    group: "section",
    keys: ["leistung"],
    url: () => SETTINGS + "#leistung",
    labels: [
      "Leistung",
      "Performance",
      "Prestaties",
      "Performances",
      "Rendimiento",
      "パフォーマンス",
      "Wydajność",
      "性能",
      "Výkon",
    ],
  },
  {
    name: "keys",
    group: "section",
    keys: ["tasten", "tastenkuerzel"],
    url: () => SETTINGS + "#tasten",
    labels: [
      "Tastenkürzel",
      "Keyboard shortcuts",
      "Sneltoetsen",
      "Raccourcis clavier",
      "Atajos de teclado",
      "キーボードショートカット",
      "Skróty klawiszowe",
      "键盘快捷键",
      "Klávesové zkratky",
    ],
  },
  {
    name: "about",
    group: "section",
    keys: ["ueber", "version"],
    url: () => SETTINGS + "#ueber",
    labels: [
      "Über Lunera",
      "About Lunera",
      "Over Lunera",
      "À propos de Lunera",
      "Acerca de Lunera",
      "Lunera について",
      "O Lunera",
      "关于 Lunera",
      "O Lunera",
    ],
  },
  {
    name: "profiles",
    group: "page",
    keys: ["profile"],
    url: () => "about:profiles",
    labels: [
      "Profile",
      "Profiles",
      "Profielen",
      "Profils",
      "Perfiles",
      "プロファイル",
      "Profile",
      "配置文件",
      "Profily",
    ],
  },
  {
    name: "newtab",
    group: "page",
    keys: ["neuertab", "start", "home"],
    url: () => lazy.AboutNewTab.newTabURL,
    labels: [
      "Neuer Tab",
      "New tab",
      "Nieuw tabblad",
      "Nouvel onglet",
      "Nueva pestaña",
      "新しいタブ",
      "Nowa karta",
      "新标签页",
      "Nový panel",
    ],
  },
  {
    name: "welcome",
    group: "page",
    keys: ["einfuehrung", "willkommen"],
    url: () => SETTINGS + "#welcome",
    labels: [
      "Einführung",
      "Introduction",
      "Introductie",
      "Introduction",
      "Introducción",
      "はじめに",
      "Wprowadzenie",
      "入门介绍",
      "Úvod",
    ],
  },
  {
    name: "private",
    group: "command",
    keys: ["privat", "inkognito", "incognito"],
    open: win => win.OpenBrowserWindow({ private: true }),
    labels: [
      "Neues privates Fenster",
      "New private window",
      "Nieuw privévenster",
      "Nouvelle fenêtre privée",
      "Nueva ventana privada",
      "新しいプライベートウィンドウ",
      "Nowe okno prywatne",
      "新建隐私窗口",
      "Nové anonymní okno",
    ],
  },
  {
    name: "spaces",
    group: "command",
    keys: [],
    open: openSpaces,
    labels: [
      "Spaces wechseln",
      "Switch spaces",
      "Spaces wisselen",
      "Changer d’espace",
      "Cambiar de espacio",
      "スペースを切り替え",
      "Przełącz przestrzeń",
      "切换空间",
      "Přepnout prostor",
    ],
  },
  {
    name: "reopen",
    group: "command",
    keys: ["wiederherstellen"],
    open: win => lazy.SessionWindowUI.undoCloseTab(win),
    labels: [
      "Geschlossenen Tab wieder öffnen",
      "Reopen closed tab",
      "Gesloten tabblad heropenen",
      "Rouvrir l’onglet fermé",
      "Reabrir la pestaña cerrada",
      "閉じたタブを開き直す",
      "Przywróć zamkniętą kartę",
      "重新打开关闭的标签页",
      "Znovu otevřít zavřený panel",
    ],
  },
  {
    name: "copy",
    group: "command",
    keys: ["kopieren"],
    open: copyAddress,
    labels: [
      "Adresse der Seite kopieren",
      "Copy page address",
      "Adres van de pagina kopiëren",
      "Copier l’adresse de la page",
      "Copiar la dirección de la página",
      "ページのアドレスをコピー",
      "Kopiuj adres strony",
      "复制页面地址",
      "Kopírovat adresu stránky",
    ],
  },
  {
    name: "screenshot",
    group: "command",
    keys: ["bildschirmfoto"],
    open: takeScreenshot,
    labels: [
      "Bildschirmfoto aufnehmen",
      "Take a screenshot",
      "Schermafbeelding maken",
      "Faire une capture d’écran",
      "Hacer una captura de pantalla",
      "スクリーンショットを撮る",
      "Zrób zrzut ekranu",
      "截图",
      "Pořídit snímek obrazovky",
    ],
  },
  {
    name: "print",
    group: "command",
    keys: ["drucken"],
    open: printPage,
    labels: [
      "Seite drucken",
      "Print page",
      "Pagina afdrukken",
      "Imprimer la page",
      "Imprimir la página",
      "ページを印刷",
      "Drukuj stronę",
      "打印页面",
      "Vytisknout stránku",
    ],
  },
  {
    name: "mute",
    group: "command",
    keys: ["stumm"],
    open: toggleMute,
    labels: [
      "Alle Tabs stumm oder wieder laut",
      "Mute or unmute all tabs",
      "Alle tabbladen dempen of dempen opheffen",
      "Couper ou rétablir le son des onglets",
      "Silenciar o activar el sonido de las pestañas",
      "すべてのタブのミュートを切り替え",
      "Wycisz lub włącz dźwięk kart",
      "静音或取消静音所有标签页",
      "Ztlumit nebo zapnout zvuk panelů",
    ],
  },
  {
    name: "dark",
    group: "command",
    keys: ["dunkel"],
    open: win => win.gLumenAppMenu.setTheme("dark"),
    labels: [
      "Dunkles Design",
      "Dark design",
      "Donker uiterlijk",
      "Apparence sombre",
      "Apariencia oscura",
      "ダーク表示",
      "Ciemny wygląd",
      "深色外观",
      "Tmavý vzhled",
    ],
  },
  {
    name: "light",
    group: "command",
    keys: ["hell"],
    open: win => win.gLumenAppMenu.setTheme("light"),
    labels: [
      "Helles Design",
      "Light design",
      "Licht uiterlijk",
      "Apparence claire",
      "Apariencia clara",
      "ライト表示",
      "Jasny wygląd",
      "浅色外观",
      "Světlý vzhled",
    ],
  },
  {
    name: "fullscreen",
    group: "command",
    keys: ["vollbild"],
    open: win => win.BrowserCommands.fullScreen(),
    labels: [
      "Vollbild",
      "Full screen",
      "Volledig scherm",
      "Plein écran",
      "Pantalla completa",
      "全画面表示",
      "Pełny ekran",
      "全屏",
      "Celá obrazovka",
    ],
  },
  {
    name: "import",
    group: "command",
    keys: ["importieren"],
    url: () => SETTINGS + "#import",
    labels: [
      "Aus anderem Browser importieren",
      "Import from another browser",
      "Importeren uit een andere browser",
      "Importer depuis un autre navigateur",
      "Importar desde otro navegador",
      "別のブラウザーからインポート",
      "Importuj z innej przeglądarki",
      "从其他浏览器导入",
      "Importovat z jiného prohlížeče",
    ],
  },
  {
    name: "clear",
    group: "command",
    keys: ["loeschen"],
    open: win => win.document.getElementById("Tools:Sanitize").doCommand(),
    labels: [
      "Browserdaten löschen …",
      "Clear browsing data …",
      "Browsergegevens wissen …",
      "Effacer les données de navigation …",
      "Borrar datos de navegación …",
      "閲覧データを消去 …",
      "Wyczyść dane przeglądania …",
      "清除浏览数据 …",
      "Vymazat data prohlížení …",
    ],
  },
  {
    name: "restart",
    group: "command",
    keys: ["neustart"],
    open: restart,
    labels: [
      "Lunera neu starten …",
      "Restart Lunera …",
      "Lunera opnieuw starten …",
      "Redémarrer Lunera …",
      "Reiniciar Lunera …",
      "Lunera を再起動 …",
      "Uruchom Lunera ponownie …",
      "重新启动 Lunera …",
      "Restartovat Lunera …",
    ],
  },
];

function fold(text) {
  return text
    .toLowerCase()
    .replace(/ä/g, "ae")
    .replace(/ö/g, "oe")
    .replace(/ü/g, "ue")
    .replace(/ß/g, "ss");
}

function extensionPolicy(id) {
  const policy = WebExtensionPolicy.getByID(id);
  return policy?.active ? policy : null;
}

export const LumenPages = {
  ICON,

  /** Sprache der Oberflaeche; "auto" folgt wie ueberall der Sprache des Systems. */
  get lang() {
    return ChromeUtils.importESModule(
      "chrome://browser/content/LuneraStrings.sys.mjs"
    ).LuneraStrings.lang;
  },

  available(page) {
    return (
      (!page.extension || !!extensionPolicy(page.extension)) &&
      (!page.pref || Services.prefs.getBoolPref(page.pref, false))
    );
  },

  pages() {
    return PAGES.filter(page => this.available(page));
  },

  label(page) {
    return page.labels[LANGS.indexOf(this.lang)];
  },

  icon(page) {
    const name = PAGE_ICONS[page?.name];
    return name ? ICONS + name + ".svg" : ICON;
  },

  byName(name) {
    return PAGES.find(page => page.name == name) ?? null;
  },

  /**
   * The page whose name or alias equals the input, e.g. "@vault" or "@Verlauf".
   *
   * @param {string} input
   */
  lookup(input) {
    const text = fold(String(input ?? "").trim());
    if (!/^@[a-z]+$/.test(text)) {
      return null;
    }
    const key = text.slice(1);
    return (
      this.pages().find(page => page.name == key || page.keys.includes(key)) ??
      null
    );
  },

  /**
   * Pages matching a typed prefix ("@" alone matches all), best match first.
   *
   * @param {string} input
   */
  matches(input) {
    const text = fold(String(input ?? "").trim());
    if (!/^@[a-z]*$/.test(text)) {
      return [];
    }
    const key = text.slice(1);
    const score = page => {
      if (page.name == key || page.keys.includes(key)) {
        return 0;
      }
      if (page.name.startsWith(key) || page.former?.startsWith(key)) {
        return 1;
      }
      return page.keys.some(k => k.startsWith(key)) ? 2 : -1;
    };
    return this.pages()
      .map((page, index) => ({ page, index, score: score(page) }))
      .filter(entry => entry.score >= 0)
      .sort((a, b) => a.score - b.score || a.index - b.index)
      .map(entry => entry.page);
  },

  /**
   * The one page or command a plainly typed word stands for, or null.
   *
   * @param {string} input
   */
  suggest(input) {
    const text = fold(String(input ?? "").trim());
    const min = /^[\x00-\x7f]*$/.test(text) ? 3 : 2;
    if (text.length < min || /^@|[./:\\]/.test(text)) {
      return null;
    }
    const score = page => {
      const label = fold(this.label(page));
      if (label.startsWith(text)) {
        return 0;
      }
      if (page.name.startsWith(text) || page.keys.some(k => k.startsWith(text))) {
        return 1;
      }
      return label.split(/\s+/).some(word => word.startsWith(text)) ? 2 : -1;
    };
    return (
      this.pages()
        .map((page, index) => ({ page, index, score: score(page) }))
        .filter(entry => entry.score >= 0)
        .sort((a, b) => a.score - b.score || a.index - b.index)[0]?.page ?? null
    );
  },

  /**
   * Whether a restrict keyword such as "history" collides with a page name.
   *
   * @param {string} keyword
   */
  isReserved(keyword) {
    return !!this.lookup("@" + keyword);
  },

  url(page) {
    if (page.extension) {
      return extensionPolicy(page.extension)?.getURL(page.path) ?? null;
    }
    return page.url?.() ?? null;
  },

  /**
   * The page shown at a given address, or null for ordinary addresses.
   *
   * @param {string} spec
   */
  pageForURL(spec) {
    if (!spec || typeof spec != "string") {
      return null;
    }
    const lower = spec.toLowerCase();
    const base = lower.split(/[?#]/)[0];
    const hash = lower.includes("#") ? lower.slice(lower.indexOf("#") + 1) : "";
    if (base == SETTINGS) {
      return this.byName("settings");
    }
    if (base == HELP) {
      return this.byName("help");
    }
    if (base == NEWTAB) {
      return this.byName("newtab");
    }
    if (base == LIBRARY) {
      return this.byName(
        ["bookmarks", "downloads"].includes(hash) ? hash : "history"
      );
    }
    if (base == PLACES) {
      if (hash == "history") {
        return this.byName("history");
      }
      return this.byName(hash == "downloads" ? "downloads" : "bookmarks");
    }
    if (base == DOWNLOADS_VIEW) {
      return this.byName("downloads");
    }
    if (base.startsWith("about:")) {
      const about = {
        "about:preferences": "settings",
        "about:settings": "settings",
        "about:addons": "settings",
        "about:downloads": "downloads",
        "about:profiles": "profiles",
      }[base];
      return about ? this.byName(about) : null;
    }
    if (base.startsWith("moz-extension://")) {
      const host = base.slice("moz-extension://".length).split("/")[0];
      const id = WebExtensionPolicy.getByHostname(host)?.id;
      if (id == LOCK_ID) {
        return this.byName("vault");
      }
      if (id == SHIELD_ID) {
        return this.byName("adblock");
      }
    }
    return null;
  },

  /**
   * Tab title of an internal page in the UI language, or null when the page
   * keeps its own title.
   *
   * @param {string} spec
   */
  tabTitle(spec) {
    const page = this.pageForURL(spec);
    return !page || page.name == "vault" || page.name == "newtab"
      ? null
      : this.label(page);
  },

  /**
   * Name of the internal page shown at an address, or null.
   *
   * @param {string} spec
   */
  pageName(spec) {
    return this.pageForURL(spec)?.name ?? null;
  },

  /**
   * "@name" for an internal address, or null.
   *
   * @param {string} spec
   */
  displayName(spec) {
    const page = this.pageForURL(spec);
    return page ? "@" + page.name : null;
  },

  /**
   * Name of the extension behind a moz-extension address that has no @-name.
   *
   * @param {string} spec
   */
  extensionName(spec) {
    if (typeof spec != "string" || !spec.startsWith("moz-extension://")) {
      return null;
    }
    const host = spec.slice("moz-extension://".length).split(/[/?#]/)[0];
    return WebExtensionPolicy.getByHostname(host)?.name || null;
  },

  /**
   * Opens a page, reusing a tab that already shows it.
   *
   * @param {Window} win
   * @param {object} page
   */
  open(win, page) {
    if (page.open) {
      page.open(win);
      return true;
    }
    const url = this.url(page);
    if (!url) {
      return false;
    }
    const params = {
      ignoreFragment: url.startsWith(SETTINGS) && page.name != "welcome"
        ? "whenComparingAndReplace"
        : false,
      ignoreQueryString: !!page.extension,
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    };
    let target = win;
    if (
      page.extension &&
      lazy.PrivateBrowsingUtils.isWindowPrivate(win) &&
      !extensionPolicy(page.extension)?.privateBrowsingAllowed
    ) {
      target = lazy.BrowserWindowTracker.getTopWindow({ private: false });
      if (!target) {
        win.openTrustedLinkIn(url, "window", { ...params, private: false });
        return true;
      }
      target.focus();
    }
    target.switchToTabHavingURI(url, true, params);
    return true;
  },
};

/**
 * Offers the @-names while the user types "@...".
 */
export class UrlbarProviderLumenPages extends UrlbarProvider {
  /**
   * @returns {Values<typeof UrlbarUtils.PROVIDER_TYPE>}
   */
  get type() {
    return UrlbarUtils.PROVIDER_TYPE.HEURISTIC;
  }

  getPriority() {
    return 1;
  }

  async isActive(queryContext) {
    if (
      queryContext.searchMode ||
      queryContext.restrictSource
    ) {
      return false;
    }
    const text = queryContext.trimmedSearchString;
    return (
      text.startsWith("@") &&
      !/\s/.test(text) &&
      LumenPages.matches(text).length > 0
    );
  }

  async startQuery(queryContext, addCallback) {
    const text = queryContext.trimmedSearchString;
    const pages = LumenPages.matches(text);
    pages.forEach((page, index) => {
      addCallback(
        this,
        new lazy.UrlbarResult({
          type: UrlbarUtils.RESULT_TYPE.URL,
          source: UrlbarUtils.RESULT_SOURCE.OTHER_LOCAL,
          heuristic: index == 0 && text.length > 1,
          hideRowLabel: true,
          payload: {
            url: "@" + page.name,
            title: LumenPages.label(page),
            icon: LumenPages.icon(page),
          },
          highlights: {
            url: UrlbarUtils.HIGHLIGHT.TYPED,
          },
        })
      );
    });
  }
}

/**
 * Offers the one matching page or command while the user types a plain word.
 */
export class UrlbarProviderLumenCommands extends UrlbarProvider {
  /**
   * @returns {Values<typeof UrlbarUtils.PROVIDER_TYPE>}
   */
  get type() {
    return UrlbarUtils.PROVIDER_TYPE.PROFILE;
  }

  async isActive(queryContext) {
    return (
      !queryContext.searchMode &&
      !queryContext.restrictSource &&
      !!LumenPages.suggest(queryContext.trimmedSearchString)
    );
  }

  async startQuery(queryContext, addCallback) {
    const page = LumenPages.suggest(queryContext.trimmedSearchString);
    if (!page) {
      return;
    }
    addCallback(
      this,
      new lazy.UrlbarResult({
        type: UrlbarUtils.RESULT_TYPE.URL,
        source: UrlbarUtils.RESULT_SOURCE.OTHER_LOCAL,
        suggestedIndex: 1,
        hideRowLabel: true,
        payload: {
          url: "@" + page.name,
          title: LumenPages.label(page),
          icon: LumenPages.icon(page),
        },
      })
    );
  }
}
