/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

// Lunera: own filter rules from <profile>/lumen-filters.txt. They work in the
// parent process (http-on-modify-request, user style sheet), so they apply with
// any ad blocker (uBlock Origin or Lunera Schutz). Supported lines:
//   ! comment
//   ||example.com^         block requests to example.com and its subdomains
//   example.com            same as above
//   @@||example.com^       never block example.com (exception)
//   ##.selector            hide elements on all sites
//   example.com##.selector hide elements on example.com

import { LuneraSafety } from "chrome://browser/content/LuneraSafety.sys.mjs";

const FILE_NAME = "lumen-filters.txt";
const WARN_FILE_NAME = "lumen-warnliste.txt";
const PREF_ENABLED = "lumen.filters.enabled";
const WARN_PAGE = "chrome://browser/content/lumen-warning.html";
const WARN_OLD_HEADER = `! Lunera: Warnliste fuer verdaechtige Seiten (nur lokal, kein externer Dienst)
! Eine Domain pro Zeile, Subdomains sind eingeschlossen. Beispiel:
! betrug.example
`;
const DEFAULT_TEXT = `! Lunera: custom filter rules (apply with any ad blocker)
! ||ads.example^            blocks a domain and all its subdomains
! @@||example.com^          exempts this domain from these rules
! example.com##.banner      hides elements on one site
! ##.cookie-notice          hides elements on all sites
`;

const HOST_RE = /^[a-z0-9-]+(\.[a-z0-9-]+)+$/;

function parse(text) {
  const block = new Set();
  const allow = new Set();
  const cosmetic = [];
  const errors = [];
  const lines = String(text || "").split(/\r?\n/);
  lines.forEach((raw, i) => {
    const line = raw.trim();
    if (!line || line.startsWith("!") || line.startsWith("[")) {
      return;
    }
    const hide = line.indexOf("##");
    if (hide >= 0) {
      const domains = line.slice(0, hide).split(",").map(d => d.trim().toLowerCase()).filter(Boolean);
      const selector = line.slice(hide + 2).trim();
      if (!selector || /[{};]|\/\*/.test(selector) || !balanced(selector) || domains.some(d => !HOST_RE.test(d))) {
        errors.push(i + 1);
        return;
      }
      cosmetic.push({ domains, selector });
      return;
    }
    let target = block;
    let rule = line.toLowerCase();
    if (rule.startsWith("@@")) {
      target = allow;
      rule = rule.slice(2);
    }
    rule = rule.replace(/^\|\|/, "").replace(/\^$/, "").replace(/^\*\./, "");
    if (!HOST_RE.test(rule)) {
      errors.push(i + 1);
      return;
    }
    target.add(rule);
  });
  return { block, allow, cosmetic, errors };
}

// offene Klammer oder offenes Anfuehrungszeichen wuerde alle folgenden Regeln des Blatts verschlucken
function balanced(s) {
  let depth = 0;
  let quote = "";
  for (const ch of s) {
    if (quote) {
      if (ch === quote) {
        quote = "";
      }
    } else if (ch === '"' || ch === "'") {
      quote = ch;
    } else if (ch === "(" || ch === "[") {
      depth++;
    } else if ((ch === ")" || ch === "]") && --depth < 0) {
      return false;
    }
  }
  return !quote && depth === 0;
}

function cssFor(cosmetic) {
  const global = cosmetic.filter(c => !c.domains.length).map(c => c.selector);
  const perSite = new Map();
  for (const c of cosmetic) {
    for (const d of c.domains) {
      if (!perSite.has(d)) {
        perSite.set(d, []);
      }
      perSite.get(d).push(c.selector);
    }
  }
  // Je Selektor eine eigene Regel: in einer gemeinsamen Liste macht ein einziger ungueltiger Selektor alle wirkungslos
  const rules = list => list.map(s => `${s} { display: none !important; }`).join("\n");
  let css = "";
  if (global.length) {
    css += `@-moz-document url-prefix("http") {\n${rules(global)}\n}\n`;
  }
  for (const [domain, selectors] of perSite) {
    css += `@-moz-document domain("${domain}") {\n${rules(selectors)}\n}\n`;
  }
  return css;
}

function matches(set, host) {
  let h = host;
  while (h) {
    if (set.has(h)) {
      return true;
    }
    const dot = h.indexOf(".");
    if (dot < 0) {
      return false;
    }
    h = h.slice(dot + 1);
  }
  return false;
}

export const LumenFilters = {
  _initialized: false,
  _watching: false,
  _rules: { block: new Set(), allow: new Set(), cosmetic: [], errors: [] },
  _sheet: null,
  _stats: new Map(),
  _warn: new Set(),
  _allowOnce: new Set(),

  get path() {
    return PathUtils.join(PathUtils.profileDir, FILE_NAME);
  },

  get enabled() {
    return Services.prefs.getBoolPref(PREF_ENABLED, true);
  },

  get warnPath() {
    return PathUtils.join(PathUtils.profileDir, WARN_FILE_NAME);
  },

  async init() {
    if (this._initialized) {
      return;
    }
    this._initialized = true;
    Services.prefs.addObserver(PREF_ENABLED, this);
    await this.reload();
    await LuneraSafety.init(() => this._watchRequests());
  },

  async _readFile(path, fallback) {
    try {
      return await IOUtils.readUTF8(path);
    } catch (e) {
      if (DOMException.isInstance(e) && e.name == "NotFoundError") {
        await IOUtils.writeUTF8(path, fallback);
        return fallback;
      }
      throw e;
    }
  },

  read() {
    return this._readFile(this.path, DEFAULT_TEXT);
  },

  async readWarnList() {
    const text = (await this._readFile(this.warnPath, "")).replaceAll("\r\n", "\n");
    return text.startsWith(WARN_OLD_HEADER)
      ? text.slice(WARN_OLD_HEADER.length)
      : text;
  },

  async saveWarnList(text) {
    await IOUtils.writeUTF8(this.warnPath, String(text), { tmpPath: this.warnPath + ".tmp" });
    return this.reload();
  },

  isWarned(host) {
    return (
      LuneraSafety.enabled &&
      !!host &&
      (matches(this._warn, host) || LuneraSafety.has(host)) &&
      !matches(this._allowOnce, host)
    );
  },

  allowOnce(host) {
    this._allowOnce.add(String(host).toLowerCase());
  },

  async save(text) {
    await IOUtils.writeUTF8(this.path, String(text), { tmpPath: this.path + ".tmp" });
    return this.reload();
  },

  async reload() {
    let text = "";
    try {
      text = await this.read();
    } catch (e) {
      console.error("Lunera-Filter lesen", e);
    }
    this._rules = parse(text);
    this._applyCosmetic();
    let warnText = "";
    try {
      warnText = await this.readWarnList();
    } catch (e) {
      console.error("Lunera-Warnliste lesen", e);
    }
    const warn = parse(warnText);
    this._warn = warn.block;
    this._watchRequests();
    return {
      warn: this._warn.size,
      warnErrors: warn.errors,
      block: this._rules.block.size,
      allow: this._rules.allow.size,
      cosmetic: this._rules.cosmetic.length,
      errors: this._rules.errors,
    };
  },

  // Ohne eigene Regeln (Normalfall) laeuft bei den Anfragen gar kein Lunera-Code mit
  _watchRequests() {
    const want = this._warn.size > 0 || LuneraSafety.size > 0 || (this.enabled && this._rules.block.size > 0);
    if (want == this._watching) {
      return;
    }
    this._watching = want;
    for (const topic of ["http-on-modify-request", "browsing-context-discarded"]) {
      if (want) {
        Services.obs.addObserver(this, topic);
      } else {
        Services.obs.removeObserver(this, topic);
      }
    }
    if (!want) {
      this._stats.clear();
    }
  },

  _applyCosmetic() {
    const sss = Cc["@mozilla.org/content/style-sheet-service;1"].getService(
      Ci.nsIStyleSheetService
    );
    if (this._sheet) {
      if (sss.sheetRegistered(this._sheet, sss.USER_SHEET)) {
        sss.unregisterSheet(this._sheet, sss.USER_SHEET);
      }
      this._sheet = null;
    }
    const css = this.enabled ? cssFor(this._rules.cosmetic) : "";
    if (css) {
      this._sheet = Services.io.newURI(
        "data:text/css;charset=utf-8," + encodeURIComponent(css)
      );
      sss.loadAndRegisterSheet(this._sheet, sss.USER_SHEET);
    }
  },

  shouldBlock(host) {
    return (
      this.enabled &&
      !!host &&
      matches(this._rules.block, host) &&
      !matches(this._rules.allow, host)
    );
  },

  statsFor(browserId) {
    const s = this._stats.get(browserId);
    return { count: s ? s.count : 0, hosts: s ? [...s.hosts] : [] };
  },

  _browserId(loadInfo) {
    try {
      return BrowsingContext.get(loadInfo.browsingContextID)?.top?.browserId || 0;
    } catch (e) {
      return 0;
    }
  },

  _record(channel, host) {
    const browserId = this._browserId(channel.loadInfo);
    if (!browserId) {
      return;
    }
    let s = this._stats.get(browserId);
    if (!s) {
      s = { count: 0, hosts: new Set() };
      this._stats.set(browserId, s);
    }
    s.count++;
    s.hosts.add(host);
    Services.obs.notifyObservers(null, "lumen-filters-blocked", String(browserId));
  },

  observe(subject, topic) {
    if (topic == "nsPref:changed") {
      this._applyCosmetic();
      this._watchRequests();
      return;
    }
    if (topic == "browsing-context-discarded") {
      // Tab geschlossen: seinen Zaehler freigeben
      try {
        if (subject && !subject.parent && subject.browserId) {
          this._stats.delete(subject.browserId);
        }
      } catch (e) {}
      return;
    }
    if (topic != "http-on-modify-request") {
      return;
    }
    let channel;
    try {
      channel = subject.QueryInterface(Ci.nsIHttpChannel);
    } catch (e) {
      return;
    }
    const loadInfo = channel.loadInfo;
    const type = loadInfo?.externalContentPolicyType;
    if (
      type == Ci.nsIContentPolicy.TYPE_DOCUMENT ||
      type == Ci.nsIContentPolicy.TYPE_SUBDOCUMENT
    ) {
      let host = "";
      try {
        host = channel.URI.asciiHost.toLowerCase();
      } catch (e) {}
      if (this.isWarned(host)) {
        channel.cancel(Cr.NS_ERROR_BLOCKED_BY_POLICY);
        if (type == Ci.nsIContentPolicy.TYPE_DOCUMENT) {
          this._showWarning(loadInfo, channel.URI.spec);
        }
        return;
      }
      if (type == Ci.nsIContentPolicy.TYPE_DOCUMENT) {
        const browserId = this._browserId(loadInfo);
        if (browserId) {
          this._stats.delete(browserId);
        }
        return;
      }
    }
    if (!this._rules.block.size || !loadInfo || loadInfo.loadingPrincipal?.isSystemPrincipal) {
      return;
    }
    let host = "";
    try {
      host = channel.URI.host.toLowerCase();
    } catch (e) {
      return;
    }
    if (this.shouldBlock(host)) {
      channel.cancel(Cr.NS_ERROR_BLOCKED_BY_POLICY);
      this._record(channel, host);
    }
  },

  _showWarning(loadInfo, url) {
    const browser = BrowsingContext.get(loadInfo.browsingContextID)?.top
      ?.embedderElement;
    if (!browser) {
      return;
    }
    Services.tm.dispatchToMainThread(() => {
      browser.fixupAndLoadURIString(
        WARN_PAGE + "?u=" + encodeURIComponent(url),
        {
          triggeringPrincipal:
            Services.scriptSecurityManager.getSystemPrincipal(),
        }
      );
    });
  },

  QueryInterface: ChromeUtils.generateQI(["nsIObserver"]),
};
