// Lunera: Befehle der Einstellungsseite, die in Chromium Lunera das Programm erledigt hat, hier mit Gecko Mitteln.
//  clear-data      Browserdaten loeschen (Sanitizer)
//  import-sources  andere Browser auf diesem Geraet (MigrationUtils), dazu Lesezeichen Datei (HTML)
//  import          nur Favoriten (Einfuehrung), import-all: Favoriten, Verlauf, Startseiten Verknuepfungen
//  is-default / set-default  Standardbrowser (ShellService)
//  save-file       Lunera-Favoriten.html und Lunera-Verlauf.csv aus den echten Lesezeichen und dem Verlauf
// Ohne Gecko (reine Vorschau im normalen Browser) bleibt alles wie vorher.
const Prefs = typeof Services !== "undefined" ? Services.prefs : null;
const EN = () => {
  const w = window.browsingContext?.topChromeWindow;
  return w?.lumenUiGerman ? !w.lumenUiGerman() : ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang !== "de";
};
const mod = url => ChromeUtils.importESModule(url);
const MU = () => mod("resource:///modules/MigrationUtils.sys.mjs").MigrationUtils;
const Places = () => mod("resource://gre/modules/PlacesUtils.sys.mjs").PlacesUtils;
const chromeWin = () => { try { return window.browsingContext.topChromeWindow; } catch { return null; } };

// ---------------------------------------------------------------- Browserdaten loeschen
async function clearData(pick) {
  const { Sanitizer } = mod("resource:///modules/Sanitizer.sys.mjs");
  const items = [];
  if (pick.history) items.push("history");
  if (pick.cookies) items.push("cookiesAndStorage");
  if (pick.cache) items.push("cache");
  if (pick.autofill) items.push("formdata");
  const span = { hour: Sanitizer.TIMESPAN_HOUR, today: Sanitizer.TIMESPAN_TODAY }[pick.range];
  const range = pick.range === "week" ? [(Date.now() - 7 * 86400000) * 1000, Date.now() * 1000] : span ? Sanitizer.getClearRange(span) : null;
  if (items.length) await Sanitizer.sanitize(items, range ? { ignoreTimespan: false, range } : { ignoreTimespan: true });
  // Suchverlauf gehoert zum Verlauf, die uebrigen Formulareingaben nur zu „Formulardaten“
  if (pick.history && !pick.autofill && !range) {
    const { FormHistory } = mod("resource://gre/modules/FormHistory.sys.mjs");
    await FormHistory.update({ op: "remove", fieldname: "searchbar-history" });
  }
  return true;
}

// ---------------------------------------------------------------- Import
const NAMES = {
  chrome: "Google Chrome", "chrome-beta": "Chrome Beta", "chrome-dev": "Chrome Dev", canary: "Chrome Canary", chromium: "Chromium",
  "chromium-edge": "Microsoft Edge", "chromium-edge-beta": "Microsoft Edge Beta", edge: "Microsoft Edge (alt)", brave: "Brave",
  opera: "Opera", "opera-gx": "Opera GX", vivaldi: "Vivaldi", "chromium-360se": "360 Secure Browser",
  duckduckgo: "DuckDuckGo", "chromium-edge-dev": "Microsoft Edge Dev", "chromium-edge-canary": "Microsoft Edge Canary", helium: "Helium", yandex: "Yandex Browser",
  thorium: "Thorium", supermium: "Supermium", comet: "Comet", arc: "Arc", "avast-secure": "Avast Secure Browser", cent: "Cent Browser",
  dia: "Dia", phi: "Phi", "opera-air": "Opera Air", "brave-beta": "Brave Beta", "brave-nightly": "Brave Nightly", whale: "Naver Whale",
  coccoc: "Cốc Cốc", "avg-secure": "AVG Secure Browser", ccleaner: "CCleaner Browser", slimjet: "Slimjet", iridium: "Iridium",
  safari: "Safari", "mozilla-firefox": "Firefox", zen: "Zen Browser", librewolf: "LibreWolf", waterfox: "Waterfox", floorp: "Floorp",
};
// "edge" ist das alte Edge (bis 2020), es meldet sich auf jedem Windows, auch ohne Daten.
// "firefox" sind andere Lunera Profile und geht nur beim Profil-Neustart; echtes Firefox kommt ueber "mozilla-firefox".
const MAC = typeof Services !== "undefined" && Services.appinfo.OS === "Darwin";
const SKIP = new Set(["internal-testing", "firefox-selectable-profile", "ie", "edge", "firefox", ...(MAC ? [] : ["safari"])]);

// Browser ohne gefundene Daten: ihre Lesezeichen kommen aus der Datei, die jeder Browser exportieren kann
const BRAND = { chrome: "chrome", "chromium-edge": "edge", "mozilla-firefox": "firefox", opera: "opera", "opera-gx": "operagx", brave: "brave", vivaldi: "vivaldi", chromium: "chromium" };
const OTHERS = ["chrome", "chromium-edge", "mozilla-firefox", "opera", "opera-gx", "opera-air", "brave", "vivaldi", "arc", "dia", "duckduckgo", "zen", "comet", "helium", "phi",
  "chromium", "librewolf", "waterfox", "floorp", "yandex", "whale", "coccoc", "avast-secure", "avg-secure", "ccleaner", "cent", "slimjet", "iridium", "thorium", "supermium"];

// Logo der Quelle: Programmsymbol des installierten Browsers (Windows-Browsereintrag), sonst das Markenbild aus migration/brands
const FIREFOX_FAMILY = new Set(["mozilla-firefox", "zen", "librewolf", "waterfox", "floorp"]);
let installedBrowsers = null;
function readInstalledBrowsers() {
  const out = [];
  const reg = Ci.nsIWindowsRegKey;
  const spots = [[reg.ROOT_KEY_CURRENT_USER, 0], [reg.ROOT_KEY_LOCAL_MACHINE, reg.WOW64_64], [reg.ROOT_KEY_LOCAL_MACHINE, reg.WOW64_32]];
  for (const [root, wow] of spots) {
    const key = Cc["@mozilla.org/windows-registry-key;1"].createInstance(reg);
    try {
      key.open(root, "SOFTWARE\\Clients\\StartMenuInternet", reg.ACCESS_READ | wow);
      for (let i = 0; i < key.childCount; i++) {
        const name = key.getChildName(i);
        try {
          const icon = key.openChild(name + "\\DefaultIcon", reg.ACCESS_READ | wow);
          const exe = icon.readStringValue("").replace(/,-?\d+$/, "").replace(/^"|"$/g, "");
          icon.close();
          if (exe && !/\\lumen\.exe$/i.test(exe)) out.push({ name: name.toLowerCase(), exe });
        } catch { /* Eintrag ohne Symbol */ }
      }
    } catch { /* Zweig fehlt */ } finally { try { key.close(); } catch { /* egal */ } }
  }
  return out;
}
function sourceIcon(key, migrator) {
  if (Services.appinfo.OS === "WINNT") {
    installedBrowsers ??= readInstalledBrowsers();
    const word = key === "chromium-edge" || key.startsWith("chromium-edge-") ? "edge" : key.replace(/^(chromium|mozilla)-/, "").split("-")[0];
    const hit = installedBrowsers.find(b => b.name.includes(word) || b.exe.toLowerCase().includes("\\" + word));
    if (hit) return "moz-icon://file:///" + hit.exe.replace(/\\/g, "/") + "?size=32";
  }
  const img = migrator?.constructor?.brandImage || "";
  if (FIREFOX_FAMILY.has(key)) return key === "mozilla-firefox" ? "chrome://browser/content/migration/brands/firefox.png" : null;
  if (!img.startsWith("chrome://browser/content/migration/brands/")) return null;
  if (img.endsWith("/chromium.png") && key !== "chromium") return null;
  return img;
}

async function importSources() {
  const out = [];
  const found = new Set();
  const mu = MU();
  for (const key of mu.availableMigratorKeys) {
    if (SKIP.has(key)) continue;
    try {
      const m = await mu.getMigrator(key);
      if (!m) continue;
      found.add(key);
      const profiles = (await m.getSourceProfiles()) || [null];
      for (const p of profiles.length ? profiles : [null]) {
        const multi = profiles.length > 1 && p;
        out.push({ id: key + (multi ? "|" + p.id : ""), name: (NAMES[key] || key) + (multi ? " (" + (p.name || p.id) + ")" : ""), icon: sourceIcon(key, m) });
      }
    } catch (e) { console.error("Lunera Import Quelle", key, e); }
  }
  out.push({ id: "html", name: EN() ? "Bookmarks file (HTML)" : "Lesezeichen Datei (HTML)" });
  for (const key of OTHERS) {
    if (!found.has(key)) out.push({ id: "other|" + key, name: NAMES[key], icon: BRAND[key] ? "chrome://browser/content/migration/brands/" + BRAND[key] + ".png" : null, other: true });
  }
  return out;
}

async function pickFile(title, filters, save, defaultName) {
  const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
  fp.init(window.browsingContext, title, save ? Ci.nsIFilePicker.modeSave : Ci.nsIFilePicker.modeOpen);
  for (const [label, mask] of filters) fp.appendFilter(label, mask);
  if (!save) fp.appendFilters(Ci.nsIFilePicker.filterAll);
  if (defaultName) fp.defaultString = defaultName;
  const res = await new Promise(r => fp.open(r));
  if ((res !== Ci.nsIFilePicker.returnOK && res !== Ci.nsIFilePicker.returnReplace) || !fp.file) return null;
  return fp.file.path;
}

async function bookmarkCount() {
  const rows = await Places().withConnectionWrapper("Lunera Import", db =>
    db.execute("SELECT COUNT(*) AS n FROM moz_bookmarks WHERE type = 1"));
  return rows[0].getResultByName("n");
}
async function historyCount() {
  const rows = await Places().withConnectionWrapper("Lunera Import", db =>
    db.execute("SELECT COUNT(*) AS n FROM moz_historyvisits"));
  return rows[0].getResultByName("n");
}

async function importHtml(name) {
  const path = await pickFile((EN() ? "Choose bookmarks file" : "Lesezeichen Datei wählen") + (name ? " (" + name + ")" : ""), [[EN() ? "Bookmarks" : "Lesezeichen", "*.html;*.htm"]]);
  if (!path) return null;
  const { BookmarkHTMLUtils } = mod("resource://gre/modules/BookmarkHTMLUtils.sys.mjs");
  const before = await bookmarkCount();
  await BookmarkHTMLUtils.importFromFile(path, { replace: false });
  return { counts: { bookmarks: Math.max(0, (await bookmarkCount()) - before), history: 0, searches: 0, shortcuts: 0 } };
}

// Startseiten Verknuepfungen aus der Datei "Top Sites" eines Chromium Browsers (Kopie lesen, das Original bleibt unberuehrt)
async function chromeTopSites(migrator, profileId) {
  if (typeof migrator._getChromeUserDataPathIfExists !== "function") return [];
  const base = await migrator._getChromeUserDataPathIfExists();
  if (!base) return [];
  const src = PathUtils.join(base, profileId || "Default", "Top Sites");
  if (!(await IOUtils.exists(src))) return [];
  const tmp = PathUtils.join(PathUtils.tempDir, "lumen-topsites-" + Math.random().toString(36).slice(2) + ".sqlite");
  const { Sqlite } = mod("resource://gre/modules/Sqlite.sys.mjs");
  let db = null;
  try {
    await IOUtils.copy(src, tmp);
    db = await Sqlite.openConnection({ path: tmp, readOnly: true });
    const rows = await db.execute("SELECT url, title FROM top_sites ORDER BY url_rank LIMIT 24");
    return rows.map(r => ({ url: r.getResultByName("url"), title: r.getResultByName("title") || "" })).filter(x => /^https?:/i.test(x.url));
  } catch (e) {
    console.error("Lunera Top Sites", e);
    return [];
  } finally {
    if (db) await db.close().catch(() => {});
    await IOUtils.remove(tmp, { ignoreAbsent: true }).catch(() => {});
  }
}

function addShortcuts(list) {
  let tiles = [];
  try { tiles = JSON.parse(Prefs.getStringPref("lumen.newtab.tiles", "[]")) || []; } catch { tiles = []; }
  const have = new Set(tiles.map(t => t.url));
  let n = 0;
  for (const it of list) {
    if (tiles.length >= 24) break;
    if (have.has(it.url)) continue;
    tiles.push({ title: it.title ? String(it.title).slice(0, 60) : "", url: it.url, auto: !it.title });
    have.add(it.url);
    n++;
  }
  if (n) Prefs.setStringPref("lumen.newtab.tiles", JSON.stringify(tiles));
  return n;
}

async function importFrom(id, want) {
  if (id === "html") return importHtml();
  const [key, profileId] = String(id).split("|");
  if (key === "other") return importHtml(NAMES[profileId]);
  const mu = MU();
  const m = await mu.getMigrator(key);
  if (!m) throw new Error(EN() ? "This browser was not found." : "Dieser Browser wurde nicht gefunden.");
  if (MAC && !(await m.hasPermissions())) {
    if (key === "safari") {
      const { translate } = await import("./i18n-browser.js");
      Services.prompt.alert(chromeWin(), "Safari", translate("Wähle im nächsten Fenster den Ordner „Safari“ und klicke auf „Öffnen“."));
    }
    if (!(await m.getPermissions(chromeWin()))) return null;
  }
  const profiles = (await m.getSourceProfiles()) || [];
  const profile = profiles.find(p => p.id === profileId) || profiles[0] || null;
  const T = mu.resourceTypes;
  const avail = await m.getMigrateData(profile);
  let items = 0;
  if (want.bookmarks) items |= T.BOOKMARKS;
  if (want.history) items |= T.HISTORY;
  items &= avail;
  const counts = { bookmarks: 0, history: 0, searches: 0, shortcuts: 0 };
  if (items) {
    const b0 = await bookmarkCount(), h0 = await historyCount();
    await m.migrate(items, null, profile);
    counts.bookmarks = Math.max(0, (await bookmarkCount()) - b0);
    counts.history = Math.max(0, (await historyCount()) - h0);
  }
  if (want.shortcuts) counts.shortcuts = addShortcuts(await chromeTopSites(m, profile && profile.id));
  return { counts };
}

// ---------------------------------------------------------------- Standardbrowser
const Shell = () => mod("moz-src:///browser/components/shell/ShellService.sys.mjs").ShellService;
function isDefault() {
  try { return !!Shell().isDefaultBrowser(false, false); } catch { return false; }
}
function setDefault() {
  try { Shell().setDefaultBrowser(false); } catch (e) { console.error("Lunera Standardbrowser", e); }
  return true;
}

// ---------------------------------------------------------------- Export der echten Lesezeichen und des Verlaufs
async function exportBookmarks(name) {
  const path = await pickFile(EN() ? "Export favorites" : "Lesezeichen exportieren", [[EN() ? "Bookmarks" : "Lesezeichen", "*.html"]], true, name);
  if (!path) return false;
  const { BookmarkHTMLUtils } = mod("resource://gre/modules/BookmarkHTMLUtils.sys.mjs");
  await BookmarkHTMLUtils.exportToFile(path);
  return true;
}
async function exportHistory(name) {
  const path = await pickFile(EN() ? "Export history" : "Verlauf exportieren", [["CSV", "*.csv"]], true, name);
  if (!path) return false;
  const rows = await Places().withConnectionWrapper("Lunera Export", db => db.execute(
    "SELECT v.visit_date AS t, p.title AS title, p.url AS url FROM moz_historyvisits v JOIN moz_places p ON p.id = v.place_id ORDER BY v.visit_date DESC LIMIT 100000"));
  // Seitentitel stammen von Websites: Werte, die Excel als Formel lesen wuerde (= + - @ Tab CR), mit ' entschaerfen
  const q = v => { let s = String(v == null ? "" : v); if (/^[=+\-@\t\r]/.test(s)) s = "'" + s; return '"' + s.replace(/"/g, '""') + '"'; };
  const loc = EN() ? "en-GB" : "de-DE";
  const head = EN() ? "Time;Title;Address" : "Zeit;Titel;Adresse";
  const lines = rows.map(r => [new Date(r.getResultByName("t") / 1000).toLocaleString(loc), r.getResultByName("title"), r.getResultByName("url")].map(q).join(";"));
  await IOUtils.writeUTF8(path, "﻿" + head + "\n" + lines.join("\n"));
  return true;
}

// ---------------------------------------------------------------- Einfuehrung und Symbolleiste
window.__lumenCustomize = () => {
  const w = chromeWin();
  if (w && w.gCustomizeMode) w.gCustomizeMode.enter();
};
// Updates: Zustand des Update-Dienstes; gesucht wird ohne Herunterladen, geladen erst auf Knopfdruck
window.__lumenUpdate = (() => {
  const { LuneraVersion } = ChromeUtils.importESModule("chrome://browser/content/LuneraVersion.sys.mjs");
  if (LuneraVersion.used) {
    return {
      state: () => LuneraVersion.state,
      newer: () => LuneraVersion.newer,
      onChange: f => {
        const off = LuneraVersion.onChange(f);
        window.addEventListener("unload", off);
      },
      check: () => LuneraVersion.check(),
      openPage: () => LuneraVersion.openPage(chromeWin()),
    };
  }
  let up = null, last = "idle";
  const fns = new Set();
  const map = () => {
    const { AppUpdater } = ChromeUtils.importESModule("resource://gre/modules/AppUpdater.sys.mjs");
    const S = AppUpdater.STATUS;
    switch (up.status) {
      case S.NEVER_CHECKED: return "idle";
      case S.CHECKING: return "checking";
      case S.NO_UPDATES_FOUND: return "current";
      case S.DOWNLOAD_AND_INSTALL: return "available";
      case S.DOWNLOADING: case S.STAGING: return "loading";
      case S.READY_FOR_RESTART: return "ready";
      case S.DOWNLOAD_FAILED: case S.INTERNAL_ERROR: case S.CHECKING_FAILED: return "error";
      default: return "off";
    }
  };
  const tell = s => { last = s; fns.forEach(f => { try { f(s); } catch (e) { console.error(e); } }); };
  const updater = () => {
    if (!up) {
      const { AppUpdater } = ChromeUtils.importESModule("resource://gre/modules/AppUpdater.sys.mjs");
      up = new AppUpdater();
      up.addListener(() => tell(map()));
      window.addEventListener("unload", () => up.stop());
    }
    return up;
  };
  try {
    Cc["@mozilla.org/updates/update-manager;1"].getService(Ci.nsIUpdateManager).getReadyUpdate()
      .then(u => { if (u && last === "idle") tell("ready"); }).catch(() => {});
  } catch (e) { /* ohne Update-Dienst */ }
  return {
    state: () => last,
    onChange: f => fns.add(f),
    check: () => { try { tell("checking"); updater().check({ checkOnly: true }).catch(() => tell("error")); } catch (e) { console.error(e); tell("off"); } },
    download: () => { if (up) up.allowUpdateDownload(); },
    restart: () => {
      const cancel = Cc["@mozilla.org/supports-PRBool;1"].createInstance(Ci.nsISupportsPRBool);
      Services.obs.notifyObservers(cancel, "quit-application-requested", "restart");
      if (!cancel.data) Services.startup.quit(Ci.nsIAppStartup.eAttemptQuit | Ci.nsIAppStartup.eRestart);
    },
  };
})();
// Standardgroesse fuer Webseiten (globaler Wert von browser.content.full-zoom), in Prozent
window.__lumenZoom = {
  get: async () => Math.round((await mod("resource:///modules/ZoomUI.sys.mjs").ZoomUI.getGlobalValue()) * 100),
  set: pct => new Promise((resolve, reject) => {
    const z = Math.min(200, Math.max(80, Number(pct) || 100)) / 100;
    Cc["@mozilla.org/content-pref/service;1"].getService(Ci.nsIContentPrefService2)
      .setGlobal("browser.content.full-zoom", z, Cu.createLoadContext(), { handleCompletion: resolve, handleError: reject });
  }),
};
// Speicherort fuer Downloads: gewaehlter Ordner oder der Download-Ordner des Systems
window.__lumenDownloads = {
  dir: async () => {
    if (Services.prefs.getIntPref("browser.download.folderList", 1) === 2) {
      try { return Services.prefs.getComplexValue("browser.download.dir", Ci.nsIFile).path; } catch { /* Systemordner */ }
    }
    return mod("resource://gre/modules/Downloads.sys.mjs").Downloads.getSystemDownloadsDirectory();
  },
  pick: async title => {
    const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
    fp.init(window.browsingContext, title, Ci.nsIFilePicker.modeGetFolder);
    try { fp.displayDirectory = await IOUtils.getDirectory(await window.__lumenDownloads.dir()); } catch { /* Ordner fehlt */ }
    const res = await new Promise(r => fp.open(r));
    if (res !== Ci.nsIFilePicker.returnOK || !fp.file) return null;
    Services.prefs.setComplexValue("browser.download.dir", Ci.nsIFile, fp.file);
    Services.prefs.setIntPref("browser.download.folderList", 2);
    return fp.file.path;
  },
  ask: () => !Services.prefs.getBoolPref("browser.download.useDownloadDir", true),
  setAsk: v => Services.prefs.setBoolPref("browser.download.useDownloadDir", !v),
};
// Problem melden: nur Version und System, nichts aus dem Profil. Gesendet wird hier nichts.
window.__lumenReport = {
  address: "support@lunera.lu",
  info: version => {
    const sys = Services.sysinfo, app = Services.appinfo;
    const get = k => { try { return String(sys.getProperty(k)); } catch { return ""; } };
    const build = Number(get("build")) || 0;
    const os = app.OS === "WINNT"
      ? "Windows " + (build >= 22000 ? "11" : "10") + " (" + get("version") + "." + build + ")"
      : [get("name"), get("version")].filter(Boolean).join(" ");
    return "Lunera Browser " + version + " (Gecko " + app.platformVersion + ")\n" + os + ", " + app.XPCOMABI.split("-")[0];
  },
  open: text => {
    const uri = Services.io.newURI("mailto:support@lunera.lu?subject=" + encodeURIComponent("Lunera Browser: Problem") + "&body=" + encodeURIComponent(text));
    Cc["@mozilla.org/uriloader/external-protocol-service;1"].getService(Ci.nsIExternalProtocolService).loadURI(uri);
  },
};
// Seite in einem neuen Tab oeffnen (Lizenzen)
window.__lumenOpenPage = url => {
  const w = chromeWin();
  if (w && w.gBrowser) {
    w.gBrowser.selectedTab = w.gBrowser.addTab(url, {
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    });
  }
};
// Tatsaechliche Belegung aus dem Fenster, auch nach eigenen Aenderungen in about:keyboard
// Lunera Vault ist eine Erweiterung: das Kuerzel steht in ihrem eigenen <keyset>, in privaten Fenstern fehlt es
const VAULT_KEY = "Ctrl+Shift+L";
const vaultKey = () => {
  const { LuneraKeys } = ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs");
  const set = [...Services.wm.getEnumerator("navigator:browser")].map(w => w.document.getElementById("ext-keyset-id-lock_lumen_browser")).find(Boolean);
  return set ? LuneraKeys.ofElement(set.querySelector("key")) : VAULT_KEY;
};
window.__lumenKeyCombo = id => {
  const { LuneraKeys } = ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs");
  if (id === "vault") return vaultKey();
  return LuneraKeys.KEYS[id] || LuneraKeys.ofElement(chromeWin()?.document.getElementById(id));
};
// Standard eines geaenderten Kuerzels in derselben Schreibweise; null, wenn es nicht geaendert wurde
window.__lumenKeyDefault = id => {
  if (id === "vault") return vaultKey() === VAULT_KEY ? null : VAULT_KEY;
  const { LuneraKeys } = ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs");
  const d = mod("moz-src:///browser/components/customkeys/CustomKeys.sys.mjs").CustomKeys.getDefaultKey(id);
  return d ? LuneraKeys.ofElement({ getAttribute: n => d[n] || null }) : null;
};
// Tastenkuerzel selbst belegen: Gecko bringt dafuer about:keyboard mit
window.__lumenKeyboard = () => {
  const w = chromeWin();
  if (w && w.gBrowser) {
    w.gBrowser.selectedTab = w.gBrowser.addTab("about:keyboard", {
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    });
  }
};

if (Prefs) {
  const prev = window.__filmMock;
  window.__filmMock = (c, a) => {
    a = a || {};
    switch (c) {
      case "clear-data": return clearData(a);
      case "import-sources": return importSources();
      case "import": return importFrom(a.src, { bookmarks: true });
      case "import-all": return importFrom(a.src, a.want || { bookmarks: true, history: true, shortcuts: true });
      case "is-default": return isDefault();
      case "set-default": return setDefault();
      case "save-file":
        if (a.name === "Lunera-Favoriten.html") return exportBookmarks(a.name);
        if (a.name === "Lunera-Verlauf.csv") return exportHistory(a.name);
        break;
      case "kv-set":
        if (a.key === "onboarded") { Prefs.setBoolPref("lumen.onboarded", true); return 1; }
        break;
      case "kv-get":
        if (a.key === "onboarded") return { s: "ok", v: JSON.stringify(Prefs.getBoolPref("lumen.onboarded", false)) };
        break;
    }
    return prev ? prev(c, a) : undefined;
  };

  // Import aus Bibliothek oder Menue: settings.html#import (openPreferences in utilityOverlay.js)
  const openImportFromHash = async () => {
    if (location.hash !== "#import") return;
    history.replaceState(null, "", location.pathname);
    const P = await new Promise(r => {
      const t = setInterval(() => { if (window.__lumenPreview && window.__lumenPreview.openImport && document.querySelector(".set-sec-h")) { clearInterval(t); r(window.__lumenPreview); } }, 50);
    });
    P.openImport();
  };
  window.addEventListener("hashchange", openImportFromHash);
  openImportFromHash();

  // Browserdaten loeschen aus Bibliothek, Menue oder Tastenkuerzel: settings.html#loeschen (Sanitizer.showUI)
  const openClearFromHash = async () => {
    if (location.hash !== "#loeschen") return;
    history.replaceState(null, "", location.pathname);
    const P = await new Promise(r => {
      const t = setInterval(() => { if (window.__lumenPreview && window.__lumenPreview.openClearData && document.querySelector(".set-sec-h")) { clearInterval(t); r(window.__lumenPreview); } }, 50);
    });
    P.openClearData();
  };
  window.addEventListener("hashchange", openClearFromHash);
  openClearFromHash();

  // Bereich direkt oeffnen (@extensions, @privacy ...): erster vorhandener Name gilt
  const SECTION = {
    "#erweiterungen": ["Erweiterungen"], "#werbeblocker": ["Werbung und Tracker", "Werbeblocker"], "#design": ["Design"],
    "#datenschutz": ["Sicherheit und Datenschutz"], "#sprache": ["Sprache", "Über"], "#startseite": ["Startseite"],
    "#suche": ["Suche"], "#vpn": ["VPN"], "#leistung": ["Bedienung"], "#tasten": ["Bedienung"], "#erweitert": ["Erweitert"], "#ueber": ["Über"], "#aufbau": ["Aufbau"],
  };
  const ROW = { "#leistung": "set-perf", "#tasten": "set-keys" };
  let stopSection = () => {};
  const openSectionFromHash = async () => {
    const keys = SECTION[location.hash];
    if (!keys) return;
    const row = ROW[location.hash];
    stopSection();
    history.replaceState(null, "", location.pathname);
    const { translate } = await import("./i18n-browser.js");
    const find = () => {
      const items = [...document.querySelectorAll(".set-nav-item")];
      return keys.map(k => items.find(e => [k, translate(k)].includes(e.textContent.trim()))).find(Boolean);
    };
    // Die Seite wird beim Oeffnen mehrmals neu aufgebaut: den Bereich so lange ansteuern, bis er stehen bleibt oder jemand bedient
    let steady = 0, tries = 0, last = null, timer = 0;
    const stop = stopSection = () => {
      clearInterval(timer);
      for (const type of ["wheel", "pointerdown", "keydown"]) window.removeEventListener(type, stop, true);
    };
    for (const type of ["wheel", "pointerdown", "keydown"]) window.addEventListener(type, stop, true);
    timer = setInterval(() => {
      if (++tries > 100) { stop(); return; }
      const nav = find();
      if (!nav) return;
      if (nav === last && nav.classList.contains("active")) {
        if (row) document.getElementById(row)?.scrollIntoView({ block: "center", behavior: "instant" });
        if (++steady > 12) stop();
        return;
      }
      last = nav;
      steady = 0;
      nav.click();
    }, 100);
  };
  window.addEventListener("hashchange", openSectionFromHash);
  openSectionFromHash();

  // Einfuehrung: settings.html#welcome (beim ersten Start von browser-init.js geoeffnet)
  const again = location.hash === "#welcome-again";
  if (location.hash === "#welcome" && !chromeWin()?.document.documentElement.hasAttribute("lumen-welcome")) {
    // abgebrochene Einfuehrung aus der letzten Sitzung: Startseite statt Einstellungen
    location.replace("chrome://browser/content/lumen/altui/newtab.html");
  } else if (again || location.hash === "#welcome") {
    const P = await new Promise(r => {
      const t = setInterval(() => { if (window.__lumenPreview && window.__lumenPreview.openWelcome && document.querySelector(".set-sec-h")) { clearInterval(t); r(window.__lumenPreview); } }, 50);
    });
    if (again) history.replaceState(null, "", location.pathname);
    else window.docShell.windowDraggingAllowed = true;
    P.openWelcome();
    // Erster Start: danach die Startseite. Aus den Einstellungen aufgerufen: zurueck zu den Einstellungen
    const watch = new MutationObserver(() => {
      if (document.querySelector(".panel.welcome")) return;
      watch.disconnect();
      if (!again) window.docShell.windowDraggingAllowed = false;
      if (again) P.openSettings(); else chromeWin().gBrowserInit.lumenFinishWelcome(window.browsingContext.embedderElement);
    });
    setTimeout(() => watch.observe(document.body, { childList: true, subtree: true }), 300);
  }
}
