// Lunera: verbindet die Schalter der Einstellungsseite (S.settings) mit den Gecko-Prefs.
// Beim Oeffnen werden die Werte aus den Prefs gelesen, jede Aenderung wird sofort in die Prefs geschrieben.
import { translate } from "./i18n-browser.js";
const Prefs = typeof Services !== "undefined" ? Services.prefs : null;

const bool = pref => ({
  read: () => Prefs.getBoolPref(pref),
  write: v => Prefs.setBoolPref(pref, v !== false),
});
const str = pref => ({
  read: () => Prefs.getStringPref(pref),
  write: v => Prefs.setStringPref(pref, String(v)),
});
const ADDR_TO_PREF = { top: "top", bottom: "bottom", side: "sidebar" };
const ADDR_FROM_PREF = { top: "top", bottom: "bottom", sidebar: "side" };
const NT_LAYOUTS = ["full", "empty", "shortcuts", "search"];
const CUSTOM = { bg1: "lumen.design.customBg1", bg2: "lumen.design.customBg2", acc1: "lumen.design.customAcc1", acc2: "lumen.design.customAcc2" };

function applySleep() {
  const wait = Prefs.getBoolPref("lumen.perf.saveMem", false) ? 5 : Prefs.getIntPref("lumen.perf.sleepMin", 0);
  Prefs.setBoolPref("browser.tabs.unloadOnLowMemory", wait > 0);
  if (wait > 0) Prefs.setIntPref("browser.tabs.min_inactive_duration_before_unload", wait * 60000);
  // Speicher sparen: weniger Seiten im Zwischenspeicher, kleinerer Bildspeicher, weniger Inhaltsprozesse, kein Vorwaermen
  const save = Prefs.getBoolPref("lumen.perf.saveMem", false);
  const SAVE = [["browser.sessionhistory.max_total_viewers", 2, -1], ["browser.cache.memory.capacity", 65536, -1], ["dom.ipc.processCount", 4, 8], ["fission.webContentIsolationStrategy", 2, 1], ["dom.ipc.processPrelaunch.fission.number", 1, 3]];
  for (const [p, on, off] of SAVE) Prefs.setIntPref(p, save ? on : off);
  Prefs.setBoolPref("browser.tabs.remote.warmup.enabled", !save);
}

// Suchmaschine: dieselbe Auswahl wie in Chromium Lunera, gespeichert als Standardsuchmaschine von Gecko
const ENGINE_DEFS = {
  ddg: ["DuckDuckGo", "https://duckduckgo.com/?q={searchTerms}"],
  google: ["Google", "https://www.google.com/search?q={searchTerms}"],
  bing: ["Bing", "https://www.bing.com/search?q={searchTerms}"],
  startpage: ["Startpage", "https://www.startpage.com/do/search?q={searchTerms}"],
  ecosia: ["Ecosia", "https://www.ecosia.org/search?q={searchTerms}"],
  brave: ["Brave Search", "https://search.brave.com/search?q={searchTerms}"],
  qwant: ["Qwant", "https://www.qwant.com/?q={searchTerms}"],
  kagi: ["Kagi", "https://kagi.com/search?q={searchTerms}"],
  yahoo: ["Yahoo", "https://search.yahoo.com/search?p={searchTerms}"],
  yandex: ["Yandex", "https://yandex.com/search/?text={searchTerms}"],
  wikipedia: ["Wikipedia", "https://www.wikipedia.org/search-redirect.php?family=wikipedia&search={searchTerms}"],
};
const engineKeyOf = name => {
  const n = String(name || "").toLowerCase();
  for (const [k, [label]] of Object.entries(ENGINE_DEFS)) {
    if (n === label.toLowerCase() || n.startsWith(label.toLowerCase().split(" ")[0])) return k;
  }
  return undefined;
};
const Search = () => ChromeUtils.importESModule("moz-src:///toolkit/components/search/SearchService.sys.mjs").SearchService;
const customEngine = () => ({ name: Prefs.getStringPref("lumen.search.customName", ""), url: Prefs.getStringPref("lumen.search.customUrl", "") });
async function saveCustomEngine({ name, url }) {
  name = String(name || "").trim().slice(0, 40);
  url = String(url || "").trim();
  if (!name) throw new Error("Bitte einen Namen eingeben.");
  let ok = false;
  try { ok = /^https?:$/.test(new URL(url).protocol) && url.includes("%s"); } catch { ok = false; }
  if (!ok) throw new Error("Die Adresse muss mit https:// beginnen und %s enthalten.");
  const S = Search();
  await S.init();
  const old = customEngine();
  const taken = S.getEngineByName(name);
  if (taken && name !== old.name) throw new Error("Diesen Namen gibt es schon.");
  const prev = old.name ? S.getEngineByName(old.name) : null;
  if (prev) await S.removeEngine(prev, S.CHANGE_REASON.USER);
  const engine = await S.addUserEngine({ name, url: url.replaceAll("%s", "{searchTerms}"), alias: "" });
  await S.setDefault(engine, S.CHANGE_REASON.USER);
  Prefs.setStringPref("lumen.search.customName", name);
  Prefs.setStringPref("lumen.search.customUrl", url);
  Prefs.setStringPref("lumen.search.engine", "custom");
}
if (Prefs) window.__lumenCustomEngine = { get: customEngine, set: saveCustomEngine };
async function setEngine(key) {
  if (key === "custom") {
    const c = customEngine();
    const S = Search();
    await S.init();
    const engine = c.name ? S.getEngineByName(c.name) : null;
    if (engine) { await S.setDefault(engine, S.CHANGE_REASON.USER); Prefs.setStringPref("lumen.search.engine", "custom"); }
    return;
  }
  const def = ENGINE_DEFS[key];
  if (!def) return;
  const S = Search();
  await S.init();
  const first = def[0].toLowerCase().split(" ")[0];
  let engine = (await S.getEngines()).find(e => engineKeyOf(e.name) === key || e.name.toLowerCase().startsWith(first));
  if (!engine) engine = await S.addUserEngine({ name: def[0], url: def[1], alias: "" });
  if (engine) await S.setDefault(engine, S.CHANGE_REASON.USER);
  Prefs.setStringPref("lumen.search.engine", key);
}

// Beim Beenden loeschen: nur die drei gewaehlten Arten. Ohne den Merker stellt Gecko beim Beenden
// die alten Vorgaben wieder her (alles an) und wuerde mehr loeschen als gewaehlt.
const SHUT = "privacy.clearOnShutdown_v2.";
const shutGuard = () => {
  Prefs.setBoolPref("privacy.sanitize.clearOnShutdown.hasMigratedToNewPrefs3", true);
  Prefs.setBoolPref(SHUT + "formdata", false);
  Prefs.setBoolPref(SHUT + "siteSettings", false);
  Prefs.setBoolPref(SHUT + "historyFormDataAndDownloads", false);
};
const shut = name => ({
  read: () => Prefs.getBoolPref(SHUT + name, false),
  write: v => { shutGuard(); Prefs.setBoolPref(SHUT + name, v === true); },
});

// Adressen verschluesselt nachschlagen (DNS ueber HTTPS), ab Werk aus. Modus 2: antwortet der Anbieter nicht,
// fragt Gecko wie sonst das Netz; die Seite zeigt das an. Ist das VPN an, bleibt dessen Wert (5) stehen und
// der Wunsch wird nur in dessen Sicherung eingetragen, damit er nach dem Ausschalten des VPN gilt.
const DNS_ON = "lumen.dns.secure", DNS_WHO = "lumen.dns.provider", TRR_MODE = "network.trr.mode";
const DNS_PROVIDERS = [
  { id: "quad9", name: "Quad9", uri: "https://dns.quad9.net/dns-query" },
  { id: "mullvad", name: "Mullvad", uri: "https://dns.mullvad.net/dns-query" },
  { id: "cloudflare", name: "Cloudflare", uri: "https://mozilla.cloudflare-dns.com/dns-query" },
];
const vpnOn = () => Prefs.getBoolPref("lunera.private.vpn.enabled", false) && Prefs.prefHasUserValue("lunera.private.vpn.savedProxy");
const dnsGet = () => {
  const id = Prefs.getStringPref(DNS_WHO, "quad9");
  return { on: Prefs.getBoolPref(DNS_ON, false), provider: DNS_PROVIDERS.some(p => p.id === id) ? id : "quad9" };
};
function dnsApply() {
  const { on, provider } = dnsGet();
  if (on) Prefs.setStringPref("network.trr.uri", DNS_PROVIDERS.find(p => p.id === provider).uri);
  else Prefs.clearUserPref("network.trr.uri");
  if (vpnOn()) {
    try {
      const saved = JSON.parse(Prefs.getStringPref("lunera.private.vpn.savedProxy", "{}")) || {};
      saved[TRR_MODE] = on ? 2 : null;
      Prefs.setStringPref("lunera.private.vpn.savedProxy", JSON.stringify(saved));
    } catch (e) { console.error(e); }
    return;
  }
  if (on) Prefs.setIntPref(TRR_MODE, 2);
  else Prefs.clearUserPref(TRR_MODE);
}
window.__lumenDns = {
  providers: DNS_PROVIDERS.map(p => ({ id: p.id, name: p.name })),
  get: dnsGet,
  set: ({ on, provider }) => {
    if (typeof on === "boolean") Prefs.setBoolPref(DNS_ON, on);
    if (DNS_PROVIDERS.some(p => p.id === provider)) Prefs.setStringPref(DNS_WHO, provider);
    dnsApply();
  },
  state: () => {
    if (vpnOn()) return "vpn";
    const D = Ci.nsIDNSService, s = Services.dns.currentTrrConfirmationState;
    return s === D.CONFIRM_OK ? "ok" : s === D.CONFIRM_FAILED || s === D.CONFIRM_TRYING_FAILED ? "failed" : "trying";
  },
};

const MAP = {
  shutClear: {
    read: () => Prefs.getBoolPref("privacy.sanitize.sanitizeOnShutdown", false),
    write: v => { shutGuard(); Prefs.setBoolPref("privacy.sanitize.sanitizeOnShutdown", v === true); },
  },
  shutChosen: {
    read: () => Prefs.getBoolPref("lumen.shutclear.chosen", false),
    write: v => Prefs.setBoolPref("lumen.shutclear.chosen", v === true),
  },
  shutHistory: shut("browsingHistoryAndDownloads"),
  shutCookies: shut("cookiesAndStorage"),
  shutCache: shut("cache"),
  engine: {
    read: () => {
      try {
        const name = Search().defaultEngine?.name;
        if (name && name === customEngine().name) return "custom";
        return engineKeyOf(name) || Prefs.getStringPref("lumen.search.engine", "ddg");
      }
      catch { return Prefs.getStringPref("lumen.search.engine", "ddg"); }
    },
    write: v => { setEngine(String(v)).catch(e => console.error("Lunera Suchmaschine", e)); },
  },
  linkPreview: bool("lumen.linkpreview.enabled"),
  ctrlDrag: bool("lumen.window.ctrlDrag"),
  dragAnywhere: bool("lumen.window.dragAnywhere"),
  spotlight: bool("lumen.spotlight.enabled"),
  minimal: bool("lumen.toolbar.minimal"),
  sideLogo: bool("lumen.brand.visible"),
  adblock: bool("lumen.adblock.enabled"),
  suggest: bool("browser.search.suggest.enabled"),
  tabPreview: bool("browser.tabs.hoverPreview.enabled"),
  ctrlTabRecent: bool("browser.ctrlTab.sortByRecentlyUsed"),
  translatePages: {
    read: () => Prefs.getBoolPref("browser.translations.enable", false),
    write: v => {
      Prefs.setBoolPref("browser.translations.enable", v === true);
      if (v === true && !Prefs.getStringPref("browser.translations.mostRecentTargetLanguages", "")) {
        const lang = ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang;
        Prefs.setStringPref("browser.translations.mostRecentTargetLanguages", lang === "zh" ? "zh-Hans" : lang);
      }
    },
  },
  // Bild-im-Bild ist ab Werk aus; der Schalter braucht beide Prefs, sonst passiert beim Tabwechsel nichts
  autoPip: {
    read: () => Prefs.getBoolPref("media.videocontrols.picture-in-picture.enabled", false) &&
      Prefs.getBoolPref("media.videocontrols.picture-in-picture.enable-when-switching-tabs.enabled", false),
    write: v => {
      if (v !== false) Prefs.setBoolPref("media.videocontrols.picture-in-picture.enabled", true);
      Prefs.setBoolPref("media.videocontrols.picture-in-picture.enable-when-switching-tabs.enabled", v !== false);
    },
  },
  pageCard: bool("lumen.layout.card"),
  mica: bool("widget.windows.mica"),
  bgTabs: bool("browser.tabs.loadInBackground"),
  httpsOnly: bool("dom.security.https_only_mode"),
  style: str("lumen.design.style"),
  backdrop: str("lumen.design.backdrop"),
  tint: str("lumen.design.tint"),
  tintColor: str("lumen.design.tintColor"),
  scheme: str("lumen.design.scheme"),
  tabsPos: str("lumen.tabbar.position"),
  // Seitenleiste als Overlay: schmal, klappt beim Darueberfahren ueber der Seite auf (Gecko expand-on-hover)
  sideOverlay: {
    read: () => Prefs.getStringPref("sidebar.visibility", "always-show") === "expand-on-hover",
    write: v => Prefs.setStringPref("sidebar.visibility", v ? "expand-on-hover" : "always-show"),
  },
  ntLayout: {
    read: () => {
      const v = Prefs.getStringPref("lumen.newtab.layout");
      return NT_LAYOUTS.includes(v) ? v : undefined;
    },
    write: v => Prefs.setStringPref("lumen.newtab.layout", String(v)),
  },
  layout: {
    read: () => (Prefs.getBoolPref("sidebar.verticalTabs") ? "vertical" : "horizontal"),
    write: v => Prefs.setBoolPref("sidebar.verticalTabs", v !== "horizontal"),
  },
  addrPos: {
    read: () => ADDR_FROM_PREF[Prefs.getStringPref("lumen.urlbar.position")] || "top",
    write: v => {
      Prefs.setStringPref("lumen.urlbar.position", ADDR_TO_PREF[v] || "top");
    },
  },
  fullUrl: {
    read: () => !Prefs.getBoolPref("lumen.urlbar.compact"),
    write: v => Prefs.setBoolPref("lumen.urlbar.compact", !v),
  },
  bookmarksBar: {
    read: () => Prefs.getStringPref("browser.toolbars.bookmarks.visibility") === "always",
    write: v => Prefs.setStringPref("browser.toolbars.bookmarks.visibility", v ? "always" : "never"),
  },
  startup: {
    read: () => (Prefs.getIntPref("browser.startup.page") === 3 ? "restore" : "newtab"),
    write: v => Prefs.setIntPref("browser.startup.page", v === "restore" ? 3 : 1),
  },
  webScheme: {
    read: () => ({ 0: "dark", 1: "light" })[Prefs.getIntPref("layout.css.prefers-color-scheme.content-override")] || "lumen",
    write: v => Prefs.setIntPref("layout.css.prefers-color-scheme.content-override", v === "dark" ? 0 : v === "light" ? 1 : 3),
  },
  theme: {
    read: () => {
      if (!Prefs.prefHasUserValue("ui.systemUsesDarkTheme")) return "system";
      if (Prefs.getIntPref("ui.systemUsesDarkTheme") === 1) return "dark";
      return "light";
    },
    write: v => {
      if (v === "system") Prefs.clearUserPref("ui.systemUsesDarkTheme");
      else Prefs.setIntPref("ui.systemUsesDarkTheme", v === "dark" ? 1 : 0);
      Prefs.setStringPref("lumen.design.tone", "");
    },
  },
  reduceMotion: {
    read: () => Prefs.getIntPref("ui.prefersReducedMotion", 0) === 1,
    write: v => (v ? Prefs.setIntPref("ui.prefersReducedMotion", 1) : Prefs.clearUserPref("ui.prefersReducedMotion")),
  },
  smartscreen: bool("lumen.safety.enabled"),
  // Streng/Ausgewogen: Tracker ueberall blockieren. Einfach: nur in privaten Fenstern (Gecko Standard). Aus: nirgends.
  tracking: {
    read: () => {
      if (Prefs.getBoolPref("privacy.trackingprotection.enabled")) {
        return Prefs.getStringPref("lumen.privacy.tracking", "strict") === "balanced" ? "balanced" : "strict";
      }
      return Prefs.getBoolPref("privacy.trackingprotection.pbmode.enabled") ? "basic" : "none";
    },
    write: v => {
      Prefs.setBoolPref("privacy.trackingprotection.enabled", v === "strict" || v === "balanced");
      Prefs.setBoolPref("privacy.trackingprotection.pbmode.enabled", v !== "none");
      Prefs.setBoolPref("privacy.trackingprotection.socialtracking.enabled", v === "strict");
      Prefs.setStringPref("lumen.privacy.tracking", String(v));
    },
  },
  showLogo: bool("lumen.newtab.logo"),
  gestures: bool("lumen.gestures.enabled"),
  ntMode: {
    read: () => (Prefs.getStringPref("lumen.newtab.mode", "lumen") === "engine" ? "engine" : "lumen"),
    // AboutNewTab.sys.mjs beobachtet lumen.newtab.mode und setzt die Adresse neuer Tabs.
    write: v => Prefs.setStringPref("lumen.newtab.mode", v === "engine" ? "engine" : "lumen"),
  },
  saveMem: {
    read: () => Prefs.getBoolPref("lumen.perf.saveMem", false),
    write: v => { Prefs.setBoolPref("lumen.perf.saveMem", v === true); applySleep(); },
  },
  // Nie, 30 Minuten oder 2 Stunden; 15 und 60 Minuten aus frueheren Versionen werden 30 und 120
  tabSleep: {
    read: () => Prefs.getBoolPref("lunera.tabsleep.enabled", false),
    write: v => Prefs.setBoolPref("lunera.tabsleep.enabled", v === true),
  },
  tabSleepMin: {
    read: () => Prefs.getIntPref("lunera.tabsleep.minutes", 30),
    write: v => Prefs.setIntPref("lunera.tabsleep.minutes", Number(v) >= 60 ? 120 : 30),
  },
  tabSleepKeep: {
    read: () => Prefs.getIntPref("lunera.tabsleep.keepMinutes", 0),
    write: v => Prefs.setIntPref("lunera.tabsleep.keepMinutes", Number(v) >= 60 ? 120 : Number(v) > 0 ? 30 : 0),
  },
  brightness: {
    read: () => Prefs.getIntPref("lunera.light.brightness", 100),
    write: v => Prefs.setIntPref("lunera.light.brightness", Math.min(100, Math.max(40, Number(v) || 100))),
  },
  nightWarmth: {
    read: () => Prefs.getIntPref("lunera.light.warmth", 50),
    write: v => Prefs.setIntPref("lunera.light.warmth", Math.min(100, Math.max(10, Number(v) || 50))),
  },
  night: str("lunera.light.night"),
  nightFrom: str("lunera.light.from"),
  nightTo: str("lunera.light.to"),
  tabSleepFreed: {
    read: () => Prefs.getIntPref("lunera.tabsleep.freedMB", 0),
    write: () => {},
  },
  preloadHover: {
    read: () => Prefs.getBoolPref("lunera.preload.hover", false),
    write: v => Prefs.setBoolPref("lunera.preload.hover", v === true),
  },
  sleepMin: {
    read: () => Prefs.getIntPref("lumen.perf.sleepMin", 0),
    write: v => { Prefs.setIntPref("lumen.perf.sleepMin", Number(v) || 0); applySleep(); },
  },
  dnd: {
    read: () => Prefs.getIntPref("permissions.default.desktop-notification", 0) === 2,
    write: v => Prefs.setIntPref("permissions.default.desktop-notification", v ? 2 : 0),
  },
  custom: {
    read: () => {
      const out = Object.fromEntries(Object.entries(CUSTOM).map(([k, p]) => [k, Prefs.getStringPref(p)]));
      const list = Prefs.getStringPref("lumen.design.customColors", "").split(",").filter(c => /^#[0-9a-f]{6}$/i.test(c)).slice(0, 4);
      out.colors = list.length ? list : [out.bg1];
      return out;
    },
    write: v => {
      if (v && Array.isArray(v.colors)) {
        const list = v.colors.filter(c => /^#[0-9a-f]{6}$/i.test(c)).slice(0, 4);
        if (list.length) Prefs.setStringPref("lumen.design.customColors", list.join(","));
      }
      for (const [k, p] of Object.entries(CUSTOM)) {
        if (v && typeof v[k] === "string") Prefs.setStringPref(p, v[k]);
      }
    },
  },
};

function readInto(settings) {
  // Liquid Glass gibt es nur noch fest am Umschalter Erscheinungsbild: frueher gesetztes lumen.design.liquid einmalig verwerfen
  try { if (Prefs && Prefs.prefHasUserValue("lumen.design.liquid")) Prefs.clearUserPref("lumen.design.liquid"); } catch (e) { /* egal */ }
  // Animationen folgen nur noch der Systemeinstellung: frueher gesetzten Schalter einmalig verwerfen
  try { if (Prefs && Prefs.prefHasUserValue("ui.prefersReducedMotion")) Prefs.clearUserPref("ui.prefersReducedMotion"); } catch (e) { /* egal */ }
  for (const [key, m] of Object.entries(MAP)) {
    try {
      const v = m.read();
      if (v !== undefined) settings[key] = v;
    } catch (e) { console.error("Lunera-Einstellung lesen", key, e); }
  }
}

function bridged(settings) {
  return new Proxy(settings, {
    set(target, key, value) {
      target[key] = value;
      const m = MAP[key];
      if (m) {
        try { m.write(value); } catch (e) { console.error("Lunera-Einstellung schreiben", key, e); }
      }
      return true;
    },
  });
}

// Zusaetzliche Lunera-Bereiche: Berechtigungen je Website, Spaces.
const make = (tag, props = {}, ...kids) => {
  const n = document.createElement(tag);
  Object.assign(n, props);
  n.append(...kids);
  return n;
};

const PERM_TYPES = { camera: "Kamera", microphone: "Mikrofon", geo: "Standort", "desktop-notification": "Benachrichtigungen" };

function permRow() {
  const list = make("div", { className: "lumen-perm-list", style: "width:100%;margin-top:8px" });
  const render = () => {
    const items = Services.perms.all
      .filter(p => p.type in PERM_TYPES && /^https?:/.test(p.principal.origin))
      .sort((a, b) => a.principal.host.localeCompare(b.principal.host) || a.type.localeCompare(b.type));
    list.replaceChildren(...(items.length ? items.map(p => {
      const sel = make("select", { className: "input" },
        make("option", { value: "1", textContent: "Erlauben" }),
        make("option", { value: "2", textContent: "Blockieren" }));
      sel.value = String(p.capability === Services.perms.ALLOW_ACTION ? 1 : 2);
      sel.addEventListener("change", () => {
        Services.perms.addFromPrincipal(p.principal, p.type, Number(sel.value));
        render();
      });
      const del = make("button", { className: "btn btn-sm", type: "button", textContent: "Entfernen", title: "Lunera fragt beim nächsten Mal wieder" });
      del.addEventListener("click", () => { Services.perms.removeFromPrincipal(p.principal, p.type); render(); });
      return make("div", { className: "lumen-perm", style: "display:flex;align-items:center;gap:10px;padding:6px 0;border-top:1px solid var(--lp-edge, var(--glass-edge))" },
        make("b", { textContent: p.principal.host, style: "flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap" }),
        make("span", { textContent: PERM_TYPES[p.type], style: "color:var(--text-2);min-width:130px" }),
        sel, del);
    }) : [make("div", { className: "hint", textContent: "Keine gespeicherten Berechtigungen." })]));
  };
  render();
  const obs = { observe: () => render() };
  Services.obs.addObserver(obs, "perm-changed");
  window.addEventListener("unload", () => Services.obs.removeObserver(obs, "perm-changed"));
  return make("div", { className: "srow srow-stack lumen-perm-row" },
    make("div", { className: "txt" }, make("b", { textContent: "Berechtigungen" }),
      make("span", { textContent: "Kamera, Mikrofon, Standort, Benachrichtigungen." })),
    list);
}

const browserWindows = () => [...Services.wm.getEnumerator("navigator:browser")].filter(w => w.gLumenSpaces && !w.closed);

// Spaces (Lunera Spaces in lumen-workspaces-ui.js): Liste mit Symbol und Tabzahl. Feste Texte uebersetzt die Seite selbst.
function wsRow() {
  const list = make("div", { className: "lumen-ws-list", style: "width:100%;margin-top:8px" });
  const en = () => {
    const w = window.browsingContext?.topChromeWindow;
    return w?.lumenUiGerman ? !w.lumenUiGerman() : ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang !== "de";
  };
  const spaces = () => {
    const w = browserWindows()[0];
    if (w) return w.gLumenSpaces.list();
    let items = [];
    try { items = JSON.parse(Prefs.getStringPref("lumen.spaces", "[]")); } catch (e) {}
    return Array.isArray(items) ? items.filter(s => s && s.id) : [];
  };
  const nameOf = s => s.name || (s.id === "privat" ? (en() ? "Personal" : "Persönlich") : "Space");
  const tabCount = id => browserWindows().reduce((n, w) =>
    n + w.gBrowser.tabs.filter(t => w.gLumenSpaces.tabSpace(t) === id).length, 0);
  const remove = async (s, all) => {
    const rest = all.filter(x => x.id !== s.id);
    const n = tabCount(s.id);
    const title = (en() ? "Delete space “%s”?" : "Space „%s“ löschen?").replace("%s", () => nameOf(s));
    const text = !rest.length
      ? (en() ? "Its tabs stay open and Lunera goes back to having no spaces." : "Seine Tabs bleiben offen, Lunera ist dann wieder ohne Spaces.")
      : en()
      ? (n === 0 ? "It has no tabs." : `Its ${n === 1 ? "tab stays" : n + " tabs stay"} open and move${n === 1 ? "s" : ""} to “${nameOf(rest[0])}”.`)
      : (n === 0 ? "Er enthält keine Tabs." : `${n === 1 ? "Sein Tab bleibt" : "Seine " + n + " Tabs bleiben"} offen und ${n === 1 ? "wandert" : "wandern"} nach „${nameOf(rest[0])}“.`);
    const P = window.__lumenPreview;
    const ok = P && P.askDialog
      ? await P.askDialog(title, text, en() ? "Delete" : "Löschen", en() ? "Cancel" : "Abbrechen", "trash")
      : window.confirm(title + "\n\n" + text);
    if (!ok) return;
    const wins = browserWindows();
    if (wins.length) {
      wins[0].gLumenSpaces.remove(s.id);
    } else {
      Prefs.setStringPref("lumen.spaces", JSON.stringify(rest));
    }
  };
  // Neuer Space: im Browserfenster anlegen (beim ersten bekommen alle offenen Tabs diesen Space)
  const add = () => {
    const top = window.browsingContext?.topChromeWindow;
    const w = top && top.gLumenSpaces ? top : browserWindows()[0];
    if (w) w.gLumenSpaces.promptCreate(false);
  };
  // Symbol in der Farbe des Space, sonst der Anfangsbuchstabe
  const iconOf = s => {
    const w = browserWindows()[0];
    const key = w ? w.gLumenSpaces.iconKey(s) : "";
    const span = make("span", { style: `width:22px;display:flex;justify-content:center;flex:none;font-weight:600;color:${key ? w.gLumenSpaces.colorOf(s) || "var(--accent, var(--text-2))" : "var(--text)"}` });
    if (key) span.append(w.gLumenSpaces.iconNode(key, 18, document));
    else span.textContent = w ? w.gLumenSpaces.badge(s) : "•";
    return span;
  };
  const addBtn = make("button", { className: "btn btn-sm", type: "button", textContent: "Neuer Space …" });
  addBtn.addEventListener("click", add);
  const render = () => {
    const items = spaces();
    if (!items.length) {
      list.replaceChildren(make("div", { className: "hint", style: "padding:6px 0",
        textContent: "Keine Spaces." }), addBtn);
      return;
    }
    list.replaceChildren(...items.map(s => {
      const n = tabCount(s.id);
      const del = make("button", { className: "btn btn-sm", type: "button", textContent: "Löschen" });
      del.addEventListener("click", () => remove(s, items));
      return make("div", { className: "lumen-ws", style: "display:flex;align-items:center;gap:10px;padding:6px 0;border-top:1px solid var(--lp-edge, var(--glass-edge))" },
        iconOf(s),
        make("b", { textContent: nameOf(s), style: "flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap" }),
        make("span", { textContent: n === 1 ? "1 Tab" : `${n} Tabs`, style: "color:var(--text-2);min-width:70px" }),
        del);
    }));
    list.append(make("div", { style: "padding-top:8px" }, addBtn));
  };
  render();
  const obs = { observe: () => render() };
  Prefs.addObserver("lumen.spaces", obs);
  window.addEventListener("unload", () => Prefs.removeObserver("lumen.spaces", obs));
  return make("div", { className: "srow srow-stack lumen-ws-row" },
    make("div", { className: "txt" }, make("b", { textContent: "Spaces" }),
      make("span", { textContent: "Getrennte Bereiche mit eigenen Tabs. Wechseln mit Strg+Alt+1 bis 9." })),
    list);
}

const sectionCard = name => {
  const h = [...document.querySelectorAll(".set-sec-h")].find(x => { const t = x.textContent.trim(); return t === name || t === translate(name); });
  return h ? h.closest(".set-sec")?.querySelector(".set-card") : null;
};

function placeLumenRows() {
  const tabs = sectionCard("Tabs");
  if (tabs && !tabs.querySelector(".lumen-ws-row")) tabs.append(wsRow());
  const sec = sectionCard("Sicherheit und Datenschutz");
  // Eigene Filterregeln und Warnliste haben kein Eingabefeld mehr;
  // gespeicherte Regeln gelten weiter (LumenFilters.sys.mjs).
  if (!sec || sec.querySelector(".lumen-perm-row")) return;
  sec.append(permRow());
}

if (Prefs) {
  new MutationObserver(placeLumenRows).observe(document.documentElement, { childList: true, subtree: true });
  const P = window.__lumenPreview || await new Promise(r => {
    const t = setInterval(() => { if (window.__lumenPreview) { clearInterval(t); r(window.__lumenPreview); } }, 10);
  });
  const open = P.openSettings;
  // The old page replaces S.settings later (late loads, merges): every new object
  // gets the pref values and the write-through proxy again.
  let current = null, raw = null;
  const adopt = value => {
    const settings = value && typeof value === "object" ? value : {};
    readInto(settings);
    raw = settings;
    current = bridged(settings);
  };
  // Design oder Aufbau ausserhalb dieser Seite geaendert (Menue, anderes Fenster, Space): Werte neu lesen und Auswahl nachziehen
  const LOOK = ["theme", "tint", "backdrop", "custom", "layout", "tabsPos", "addrPos", "minimal", "fullUrl", "ntMode", "ntLayout"];
  const lookOf = s => JSON.stringify(LOOK.map(k => k === "custom" ? [...Object.keys(CUSTOM), "colors"].map(c => s.custom?.[c]) : s[k]));
  let lookTimer = 0;
  const syncLook = () => {
    if (!raw) return;
    const old = lookOf(raw);
    for (const k of LOOK) {
      const v = MAP[k].read();
      if (v !== undefined) raw[k] = v;
    }
    if (lookOf(raw) !== old) window.__lumenLook?.();
  };
  const lookObs = { observe: () => { clearTimeout(lookTimer); lookTimer = setTimeout(syncLook, 50); } };
  const LOOK_PREFS = ["ui.systemUsesDarkTheme", "lumen.design.", "lumen.newtab.", "lumen.urlbar.", "lumen.tabbar.position", "lumen.toolbar.minimal", "sidebar.verticalTabs"];
  LOOK_PREFS.forEach(p => Prefs.addObserver(p, lookObs));
  window.addEventListener("unload", () => LOOK_PREFS.forEach(p => Prefs.removeObserver(p, lookObs)), { once: true });
  P.openSettings = (...args) => {
    // Settings come from the prefs here, so the old "data not loaded" warning never applies.
    for (const name of ["settings", "bookmarks", "shortcuts", "history", "searches", "favicons", "downloads", "session"]) {
      P.S.loaded[name] = true;
    }
    if (!current) {
      adopt(P.S.settings);
      Object.defineProperty(P.S, "settings", {
        configurable: true,
        enumerable: true,
        get: () => current,
        set: adopt,
      });
    }
    return open(...args);
  };
  window.__lumenSettingsBridge = true;
}
