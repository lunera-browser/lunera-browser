// Lunera: verbindet den Bereich "Werbeblocker" der Einstellungsseite mit den beiden eingebauten Werbeblockern.
//  Oeffentliche Ausgabe: mitgeliefertes uBlock Origin, Lunera Schutz gibt es nur in der privaten Ausgabe.
//  Welcher Werbeblocker (private Ausgabe): Pref lumen.adblock.engine ("lumen" = Lunera Schutz, "ext:<id>" = selbst
//    installierter Werbeblocker); browser-init.js schaltet sofort genau einen davon ein.
//  Einstellungen von Lunera Schutz (Staerke, Schalter, Regeln je Website): Prefs lumen.shield.*; die Erweiterung
//    lumen-shield@lumen.browser liest sie ueber ihre eingebaute Bruecke (experiments/parent.js) und merkt Aenderungen sofort.
//  Schutzbericht: Daten und Speichern fragt die Seite ueber das Thema "lumen-shield-request" bei der Erweiterung an.
const Prefs = typeof Services !== "undefined" ? Services.prefs : null;
const BOOLS = ["ads", "trackers", "yt", "cosmetic", "auto"];
const MODES = ["off", "mild", "normal", "strict"];

const readJson = name => {
  try {
    const v = JSON.parse(Prefs.getStringPref("lumen.shield." + name, "{}"));
    return v && typeof v === "object" && !Array.isArray(v) ? v : {};
  } catch { return {}; }
};

function readShield() {
  const mode = Prefs.getStringPref("lumen.shield.mode", "normal");
  const c = { mode: MODES.includes(mode) ? mode : "normal", sites: readJson("sites"), autoSites: readJson("autoSites") };
  for (const k of BOOLS) c[k] = Prefs.getBoolPref("lumen.shield." + k, true);
  return c;
}

function writeShield(c) {
  if (!c || typeof c !== "object") return;
  if (MODES.includes(c.mode)) Prefs.setStringPref("lumen.shield.mode", c.mode);
  for (const k of BOOLS) Prefs.setBoolPref("lumen.shield." + k, c[k] !== false);
  const sites = {};
  for (const [h, m] of Object.entries(c.sites || {})) if (MODES.includes(m)) sites[h] = m;
  Prefs.setStringPref("lumen.shield.sites", JSON.stringify(sites));
  Prefs.setStringPref("lumen.shield.autoSites", JSON.stringify(c.autoSites || {}));
}

// Anfrage an Lunera Schutz; null, wenn die Erweiterung gerade nicht laeuft
function ask(kind, data) {
  return new Promise((resolve, reject) => {
    const m = { kind, data: data == null ? null : JSON.parse(JSON.stringify(data)), resolve, reject, handled: false };
    Services.obs.notifyObservers({ wrappedJSObject: m }, "lumen-shield-request");
    if (!m.handled) resolve(null);
  });
}

// Erkannte Werbeblocker: selbst installierte (uBlock Origin, AdGuard, Adblock Plus, AdBlock, Ghostery und
// aehnliche). Logo der Erweiterung in der groessten Aufloesung als data: URL.
const SHIELD_ID = "lumen-shield@lumen.browser";
const UBO_ID = "uBlock0@raymondhill.net";
const BLOCKER_IDS = new Set([UBO_ID, "uBOLite@raymondhill.net", "adguardadblocker@adguard.com",
  "{d10d0bf8-f5b5-c8b4-a8b2-2b3a1b5e7c37}", "jid1-NIfFY2CA8fy1tg@jetpack", "firefox@ghostery.com", "adblockultimate@adblockultimate.net"]);
const BLOCKER_NAME = /\b(u\s?block|adguard|ad\s?block|adblocker|ghostery|ad\s?blocker)\b/i;
const iconCache = new Map();
let iconSandbox = null;
async function addonIcon(addon) {
  const icons = addon.icons || {};
  const sizes = Object.keys(icons).map(Number).filter(n => n > 0).sort((a, b) => b - a);
  const url = sizes.length ? icons[sizes[0]] : addon.iconURL;
  if (!url) return null;
  if (iconCache.has(url)) return iconCache.get(url);
  let data = null;
  try {
    // die Seite darf per CSP nichts laden: Abruf ueber eine eigene Sandbox (Logo liegt im Programm oder Profil)
    iconSandbox = iconSandbox || Cu.Sandbox(Services.scriptSecurityManager.getSystemPrincipal(), { wantGlobalProperties: ["fetch"] });
    const blob = await (await iconSandbox.fetch(url)).blob();
    data = await new Promise(r => { const fr = new FileReader(); fr.onload = () => r(fr.result); fr.onerror = () => r(null); fr.readAsDataURL(blob); });
  } catch { data = null; }
  iconCache.set(url, data);
  return data;
}
window.__lumenAddonIcon = addonIcon;
const AM = () => ChromeUtils.importESModule("resource://gre/modules/AddonManager.sys.mjs").AddonManager;
async function blockers() {
  const all = await AM().getAddonsByTypes(["extension"]);
  return all.filter(a => a.id !== SHIELD_ID && (BLOCKER_IDS.has(a.id) || BLOCKER_NAME.test(a.name || "")));
}
async function engineState() {
  let saved = Prefs.getStringPref("lumen.adblock.engine", "lumen");
  const list = await blockers();
  const idOf = a => "ext:" + a.id;
  // angeboten: selbst installierte nur wenn eingeschaltet oder gewaehlt
  const shown = list.filter(a => a.isActive || idOf(a) === saved);
  const options = [{ id: "lumen", name: "Lunera" }];
  for (const a of shown) options.push({ id: idOf(a), name: a.name, icon: await addonIcon(a) });
  if (!options.some(o => o.id === saved)) saved = "lumen";
  const alsoActive = list.filter(a => a.isActive && idOf(a) !== saved).map(a => a.name);
  return { available: true, active: saved, saved, options, alsoActive };
}

const EN = () => {
  const w = window.browsingContext?.topChromeWindow;
  return w?.lumenUiGerman ? !w.lumenUiGerman() : ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang !== "de";
};
const uboFile = () => {
  const f = Services.dirsvc.get("XREAppDist", Ci.nsIFile);
  f.append("extensions");
  f.append(UBO_ID + ".xpi");
  return f;
};
const uboCanInstall = () => { try { return uboFile().exists(); } catch { return false; } };
const uboState = () => AM().getAddonByID(UBO_ID).then(x => ({ installed: !!x, on: !!(x && x.isActive), canInstall: uboCanInstall() }));
async function uboInstall() {
  const fail = () => new Error(EN() ? "The ad blocker could not be installed." : "Der Werbeblocker konnte nicht installiert werden.");
  if (!uboCanInstall()) throw fail();
  const install = await AM().getInstallForFile(uboFile(), null, { source: "distribution" });
  if (!install || install.error) throw fail();
  try { await install.install(); } catch { throw fail(); }
  return uboState();
}
async function installFromFile() {
  const fp = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
  fp.init(window.browsingContext, EN() ? "Install extension from file" : "Erweiterung aus Datei installieren", Ci.nsIFilePicker.modeOpen);
  fp.appendFilter(EN() ? "Extensions" : "Erweiterungen", "*.xpi;*.zip");
  fp.appendFilters(Ci.nsIFilePicker.filterAll);
  const res = await new Promise(r => fp.open(r));
  if (res !== Ci.nsIFilePicker.returnOK || !fp.file) return null;
  const fail = () => new Error(EN() ? "The extension could not be installed." : "Die Erweiterung konnte nicht installiert werden.");
  const install = await AM().getInstallForFile(fp.file, null, { source: "file-url" });
  if (!install || install.error) throw fail();
  const browser = window.browsingContext.top.embedderElement;
  const done = new Promise((resolve, reject) => {
    install.addListener({
      onInstallEnded: (i, addon) => resolve(addon ? addon.name : i.name),
      onInstallCancelled: () => resolve(null),
      onInstallFailed: () => reject(fail()),
      onDownloadFailed: () => reject(fail()),
    });
  });
  AM().installAddonFromAOM(browser, document.documentURIObject, install);
  return done;
}

if (Prefs) {
  window.__lumenShieldSave = writeShield;
  const prev = window.__filmMock;
  window.__filmMock = (c, a) => {
    if (c === "shield-engine") {
      if (a && typeof a.set === "string" && (a.set === "lumen" || a.set.startsWith("ext:"))) {
        Prefs.setStringPref("lumen.adblock.engine", a.set);
        if (!Prefs.getBoolPref("lumen.adblock.enabled", true)) Prefs.setBoolPref("lumen.adblock.enabled", true);
        // kurz warten, bis browser-init.js die Erweiterungen umgeschaltet hat
        return new Promise(r => setTimeout(r, 400)).then(engineState);
      }
      return engineState();
    }
    // Einstellungen > Erweiterungen: installierte Erweiterungen mit echtem Logo (Puzzleteil nur ohne Logo)
    if (c === "ext-list") {
      return AM().getAddonsByTypes(["extension"]).then(all => Promise.all(all
        .filter(x => !x.isBuiltin && !x.isSystem && !x.hidden && x.id !== SHIELD_ID)
        .sort((x, y) => String(x.name).localeCompare(String(y.name)))
        .map(async x => ({ id: x.id, name: x.name, enabled: x.isActive, bundled: x.id === UBO_ID, icon: await addonIcon(x) }))));
    }
    if (c === "ext-remove" && a && a.ext) {
      return AM().getAddonByID(a.ext).then(x => (x ? x.uninstall().then(() => true) : false));
    }
    if (c === "ext-toggle" && a && a.ext) {
      return AM().getAddonByID(a.ext).then(x => (x ? (a.on ? x.enable() : x.disable()).then(() => true) : false));
    }
    // Uebersicht der Erweiterungen (Seite about:addons, in Lunera "Erweiterungen" genannt)
    if (c === "ext-manage") {
      const w = window.browsingContext.topChromeWindow;
      if (w && w.BrowserAddonUI) w.BrowserAddonUI.openAddonsMgr("addons://list/extension");
      return true;
    }
    // Erweiterung aus einer Datei (.xpi) installieren; Lunera fragt wie gewohnt nach den Berechtigungen
    if (c === "ext-store") {
      window.browsingContext.topChromeWindow.gLumenExtensions.openStore();
      return true;
    }
    if (c === "ext-install-file") return installFromFile();
    // Mitgeliefertes uBlock Origin: echter Zustand und Ein/Aus ueber die Erweiterungsverwaltung
    if (c === "ubo-state") return uboState();
    if (c === "ubo-install") return uboInstall();
    if (c === "ubo-set") {
      return AM().getAddonByID(UBO_ID).then(x => (x ? (a && a.on ? x.enable() : x.disable()) : null)).then(uboState);
    }
    // Tracker-Listen in uBlock Origin an- oder abwaehlen
    if (c === "ubo-trackers") {
      return ChromeUtils.importESModule("chrome://browser/content/LuneraTrackers.sys.mjs").LuneraTrackers.set(!!(a && a.on));
    }
    // Einstellungen des mitgelieferten uBlock Origin in einem neuen Tab
    if (c === "ubo-options") {
      return AM().getAddonByID(UBO_ID).then(x => {
        const w = window.browsingContext.topChromeWindow;
        if (!x || !x.isActive || !x.optionsURL || !w) return false;
        w.openTrustedLinkIn(x.optionsURL, "tab");
        return true;
      });
    }
    if (c === "shield-report") return ask("report");
    if (c === "save-file" && a && /^Lunera-Schutzbericht/.test(String(a.name || ""))) {
      return ask("save", { name: a.name, content: a.content }).then(v => !!v);
    }
    return prev ? prev(c, a) : undefined;
  };
  // Werbeblocker installiert, entfernt, ein- oder ausgeschaltet: Auswahl neu zeigen
  let engTimer = 0;
  const refresh = () => { clearTimeout(engTimer); engTimer = setTimeout(() => engineState().then(r => window.__lumenEngineView && window.__lumenEngineView(r)).catch(console.error), 300); };
  const uboRefresh = () => uboState().then(r => window.__lumenUboView && window.__lumenUboView(r)).catch(console.error);
  const both = x => { refresh(); if (!x || x.id === UBO_ID) uboRefresh(); if (window.__lumenExtView) window.__lumenExtView(); };
  const listener = { onInstalled: both, onUninstalled: both, onEnabled: both, onDisabled: both };
  AM().addAddonListener(listener);
  window.addEventListener("unload", () => AM().removeAddonListener(listener));
  const engObs = { observe: refresh };
  Prefs.addObserver("lumen.adblock.engine", engObs);
  window.addEventListener("unload", () => Prefs.removeObserver("lumen.adblock.engine", engObs));
  const P = window.__lumenPreview || await new Promise(r => {
    const t = setInterval(() => { if (window.__lumenPreview) { clearInterval(t); r(window.__lumenPreview); } }, 10);
  });
  const open = P.openSettings;
  P.openSettings = (...args) => {
    // die Werte aus den Prefs, bevor der Bereich "Werbeblocker" gebaut wird
    try { P.S.settings.shield = readShield(); } catch (e) { console.error("Lunera Schutz Einstellungen lesen", e); }
    return open(...args);
  };
  // Regel inzwischen ueber das Schild oder den Hinweis gesetzt: Stand der offenen Seite nachziehen,
  // sonst schreibt der naechste Schalter hier den alten Stand zurueck
  const shieldObs = { observe: () => { try { if (P.S.settings.shield) Object.assign(P.S.settings.shield, readShield()); } catch (e) { console.error(e); } } };
  Prefs.addObserver("lumen.shield.", shieldObs);
  window.addEventListener("unload", () => Prefs.removeObserver("lumen.shield.", shieldObs));
  // lumen-settings-shell.js wartet darauf: ohne diese Uebernahme zeigt der Bereich Vorgaben und ueberschreibt die Prefs
  window.__lumenShieldBridge = true;
}
