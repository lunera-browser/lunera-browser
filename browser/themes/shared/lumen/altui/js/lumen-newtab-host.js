// Lunera: Verbindung der bisherigen Startseite (newtab.js) mit dem Gecko-Build.
// Ersetzt die WebView2-Bruecke (window.chrome.webview) durch Gecko-Prefs.
(function () {
  const TINTS = {
    kobalt: [219, 52], ozean: [188, 78], wald: [154, 62], salbei: [88, 46], sand: [42, 66], terrakotta: [18, 66], rubin: [350, 62], pflaume: [316, 52], violett: [268, 58], nacht: [242, 46], sturm: [208, 20], grau: [0, 0],
  };
  const hexTint = hex => {
    const m = /^#?([0-9a-f]{6})$/i.exec(String(hex || ""));
    if (!m) return TINTS.nacht;
    const n = parseInt(m[1], 16), r = (n >> 16 & 255) / 255, g = (n >> 8 & 255) / 255, b = (n & 255) / 255;
    const mx = Math.max(r, g, b), mn = Math.min(r, g, b), d = mx - mn, l = (mx + mn) / 2;
    let h = 0;
    if (d) h = mx === r ? ((g - b) / d) % 6 : mx === g ? (b - r) / d + 2 : (r - g) / d + 4;
    const s = d ? d / (1 - Math.abs(2 * l - 1)) : 0;
    return [Math.round((h * 60 + 360) % 360), Math.round(Math.min(60, s * 100))];
  };
  const P = typeof Services !== "undefined" ? Services.prefs : null;
  const getStr = (k, d) => { try { return P ? P.getStringPref(k, d) : d; } catch { return d; } };
  const getBool = (k, d) => { try { return P ? P.getBoolPref(k, d) : d; } catch { return d; } };
  const listeners = [];
  // Nur Verknuepfungen auf http(s): javascript:, file: oder data: haetten auf der Startseite nichts verloren
  const webUrl = u => /^https?:\/\//i.test(String(u || ""));
  const tiles = () => { try { const t = JSON.parse(getStr("lumen.newtab.tiles", "[]")); return Array.isArray(t) ? t.filter(x => x && webUrl(x.url)) : []; } catch { return []; } };
  // Verknuepfungen: Adresse vervollstaendigen, Name und Symbol aus der Seite laden (Symbole in einer Datei im Profil, nicht in den Prefs)
  const normUrl = u => { u = String(u || "").trim(); return /^[a-z][a-z0-9+.-]*:\/\//i.test(u) ? u : "https://" + u; };
  let icons = {};
  const iconFile = () => { try { return PathUtils.join(PathUtils.profileDir, "lumen-newtab-icons.json"); } catch { return null; } };
  const saveIcons = () => {
    const f = iconFile();
    if (!f) return;
    // Auch die Symbole der anderen Spaces behalten, sonst werden sie nach jedem Wechsel neu aus dem Netz geholt
    const d = spaceStore();
    const all = tiles().concat(...Object.keys(d).map(id => spaceTiles(d, id)));
    const keep = Object.fromEntries(all.filter(t => t.url in icons).map(t => [t.url, icons[t.url]]));
    keep.__v = icons.__v;
    icons = keep;
    IOUtils.writeJSON(f, keep, { tmpPath: f + ".tmp" }).catch(console.error);
  };
  const iconsLoaded = (async () => { const f = iconFile(); if (f) { try { icons = await IOUtils.readJSON(f); } catch { icons = {}; } } })();
  // Die Seite selbst darf per CSP nichts von aussen laden: Abruf ohne Cookies ueber eine eigene Sandbox
  // Adressen im eigenen Netz nur, wenn die Verknuepfung selbst dorthin zeigt. Sonst koennte eine Website ueber
  // Symbol- oder Manifest-Links den Router oder andere Geraete im Heimnetz abfragen lassen.
  const localHost = h => {
    h = String(h || "").toLowerCase().replace(/^\[|\]$/g, "");
    if (!h.includes(".") && !h.includes(":")) return true;
    if (h === "localhost" || /\.(local|lan|home\.arpa|internal|localhost)$/.test(h)) return true;
    const m = /^(\d+)\.(\d+)\.\d+\.\d+$/.exec(h);
    if (m) { const a = +m[1], b = +m[2]; return a === 0 || a === 10 || a === 127 || (a === 172 && b >= 16 && b <= 31) || (a === 192 && b === 168) || (a === 169 && b === 254) || (a === 100 && b >= 64 && b <= 127); }
    return h === "::1" || h === "::" || /^f[cd][0-9a-f]{2}:/.test(h) || /^fe[89ab][0-9a-f]:/.test(h);
  };
  const hostOfUrl = u => { try { return new URL(u).hostname; } catch { return ""; } };
  let sandbox = null;
  const siteFetch = (url, tileUrl) => {
    if (!/^https?:/i.test(url)) return Promise.reject(new Error("nur http(s)"));
    if (localHost(hostOfUrl(url)) && !localHost(hostOfUrl(tileUrl || url))) return Promise.reject(new Error("Heimnetz"));
    sandbox = sandbox || Cu.Sandbox(Services.scriptSecurityManager.getSystemPrincipal(), { wantGlobalProperties: ["fetch"] });
    return sandbox.fetch(url, { credentials: "omit", cache: "no-store" });
  };
  const timed = (ms, p) => Promise.race([p, new Promise((_, rej) => setTimeout(() => rej(new Error("timeout")), ms))]);
  // Symbol in der groessten vorhandenen Aufloesung speichern (hoechstens 192 px, kleinere bleiben so gross wie sie sind)
  const ICON_MAX = 192, ICON_VER = 2;
  const blobIcon = async blob => {
    if (!blob || !blob.size || blob.size > 1024 * 1024) return null;
    if (/svg/.test(blob.type)) {
      if (blob.size > 48 * 1024) return null;
      const d = await new Promise(r => { const fr = new FileReader(); fr.onload = () => r(fr.result); fr.onerror = () => r(null); fr.readAsDataURL(blob); });
      return d ? { data: d, size: 512 } : null;
    }
    const bmp = await createImageBitmap(blob);
    const nat = Math.max(bmp.width, bmp.height);
    if (!nat) return null;
    const size = Math.min(ICON_MAX, nat), c = document.createElement("canvas");
    c.width = c.height = size;
    const g = c.getContext("2d");
    g.imageSmoothingQuality = "high";
    const sc = size / nat;
    g.drawImage(bmp, (size - bmp.width * sc) / 2, (size - bmp.height * sc) / 2, bmp.width * sc, bmp.height * sc);
    return { data: c.toDataURL("image/png"), size: nat };
  };
  const iconData = async (href, tileUrl) => {
    const res = await timed(8000, siteFetch(href, tileUrl));
    if (!res.ok) return null;
    return blobIcon(await res.blob());
  };
  // Symbol aus der Symboldatenbank des Browsers (schon besuchte Seiten), groesste Aufloesung
  const placesIcon = async url => {
    try {
      const { PlacesUtils } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");
      const fav = await PlacesUtils.favicons.getFaviconForPage(Services.io.newURI(url), ICON_MAX);
      if (!fav || !fav.rawData || !fav.rawData.length) return null;
      return await blobIcon(new Blob([new Uint8Array(fav.rawData)], { type: fav.mimeType || "image/png" }));
    } catch { return null; }
  };
  const sizeOf = s => Math.max(0, ...String(s || "").toLowerCase().split(/\s+/).map(x => x === "any" ? 512 : parseInt(x.split("x")[0], 10) || 0));
  const pageInfo = async url => {
    const res = await timed(10000, siteFetch(url));
    const html = (await res.text()).slice(0, 400000);
    const doc = new DOMParser().parseFromString(html, "text/html");
    const meta = sel => (doc.querySelector(sel)?.getAttribute("content") || "").trim();
    const title = meta('meta[property="og:site_name"]') || meta('meta[name="application-name"]') || (doc.title || "").trim();
    const base = res.url || url;
    const abs = h => { try { return new URL(h, base).href; } catch { return null; } };
    const cands = [...doc.querySelectorAll('link[rel~="icon"], link[rel="apple-touch-icon"], link[rel="apple-touch-icon-precomposed"], link[rel="mask-icon"]')]
      .filter(l => !/mask-icon/.test(l.rel))
      .map(l => ({ href: abs(l.getAttribute("href")), size: sizeOf(l.getAttribute("sizes")) || (/apple/.test(l.rel) ? 180 : /svg/.test(l.getAttribute("type") || l.getAttribute("href") || "") ? 512 : 16) }));
    // Web App Manifest: dort stehen meist die groessten Symbole (192, 512)
    const man = doc.querySelector('link[rel="manifest"]');
    if (man && abs(man.getAttribute("href"))) {
      try {
        const mres = await timed(6000, siteFetch(abs(man.getAttribute("href")), url));
        const mj = JSON.parse((await mres.text()).slice(0, 200000));
        for (const ic of Array.isArray(mj.icons) ? mj.icons : []) {
          if (!ic || !ic.src || /monochrome/.test(ic.purpose || "")) continue;
          let h = null; try { h = new URL(ic.src, mres.url || abs(man.getAttribute("href"))).href; } catch { /* ungueltig */ }
          if (h) cands.push({ href: h, size: sizeOf(ic.sizes) || 192 });
        }
      } catch { /* kein Manifest */ }
    }
    cands.push({ href: abs("/favicon.ico"), size: 16 });
    const seen = new Set();
    const links = cands.filter(c => c.href && /^https?:/.test(c.href) && !seen.has(c.href) && seen.add(c.href)).sort((a, b) => b.size - a.size);
    return { title: title.slice(0, 60), links };
  };
  const enrich = async url => {
    await iconsLoaded;
    let info = null;
    try { info = await pageInfo(url); } catch { /* Seite nicht erreichbar: Symbol aus der Datenbank oder Buchstabe */ }
    let best = await placesIcon(url);
    if (info) {
      // groesstes Symbol zuerst; ein kleines aus der Datenbank wird nur durch ein groesseres ersetzt
      for (const l of info.links) {
        if (best && best.size >= l.size) break;
        try { const d = await iconData(l.href, url); if (d && (!best || d.size > best.size)) { best = d; if (d.size >= ICON_MAX) break; } } catch { /* naechster Kandidat */ }
      }
      if (info.title) {
        const t = tiles();
        const x = t.find(y => y.url === url && y.auto);
        if (x) { x.title = info.title; saveTiles(t); }
      }
    }
    icons[url] = best ? best.data : (icons[url] || "");
    saveIcons();
    send();
  };
  iconsLoaded.then(() => {
    const t = tiles();
    let fixed = false;
    for (const x of t) { const u = normUrl(x.url); if (u !== x.url) { x.url = u; fixed = true; } }
    if (fixed) saveTiles(t);
    // aeltere Symbole waren auf 64 px verkleinert: einmal in voller Aufloesung neu holen
    const redo = icons.__v !== ICON_VER;
    icons.__v = ICON_VER;
    for (const x of t) if (redo || !(x.url in icons)) enrich(x.url);
  });
  const spaceStore = () => { try { const d = JSON.parse(getStr("lumen.spacesettings", "{}")); return d && typeof d === "object" ? d : {}; } catch { return {}; } };
  const spaceTiles = (d, id) => { try { const e = d[id] && d[id]["lumen.newtab.tiles"]; const t = e ? JSON.parse(e.v) : []; return Array.isArray(t) ? t.filter(x => x && webUrl(x.url)) : []; } catch { return []; } };
  const otherSpaces = () => {
    let list = [];
    try { list = JSON.parse(getStr("lumen.spaces", "[]")); } catch { /* keine Spaces */ }
    if (!Array.isArray(list)) return [];
    const cur = getStr("lumen.space.current", ""), d = spaceStore();
    return list.filter(s => s && s.id && s.id !== cur && s.id !== "*")
      .map(s => ({ id: s.id, name: String(s.name || "").slice(0, 40), count: spaceTiles(d, s.id).length }))
      .filter(s => s.count > 0);
  };
  let lastDel = null;
  const saveTiles = t => { try { P && P.setStringPref("lumen.newtab.tiles", JSON.stringify(t)); } catch { /* ohne Prefs nur fuer diese Seite */ } };
  // Suche mit der in den Einstellungen gewaehlten Suchmaschine (Standardsuchmaschine von Gecko)
  const defEngine = () => {
    try { return ChromeUtils.importESModule("moz-src:///toolkit/components/search/SearchService.sys.mjs").SearchService.defaultEngine || null; }
    catch { return null; }
  };
  // Adressen erkennen wie in der Adressleiste, auch IP-Adressen, Rechnernamen mit Port und about:
  const address = q => {
    if (/^\s*(javascript|data|blob|view-source):/i.test(q)) return null;
    try {
      const F = Ci.nsIURIFixup;
      const info = Services.uriFixup.getFixupURIInfo(q, F.FIXUP_FLAG_FIX_SCHEME_TYPOS | F.FIXUP_FLAG_ALLOW_KEYWORD_LOOKUP);
      return info.keywordAsSent ? null : info.preferredURI?.spec;
    } catch { return null; }
  };
  const target = q => {
    const url = address(q);
    if (url) return !/^\s*https?:/i.test(q) && /^http:\/\/[^/:]+\.[a-z][^/.:]+[/:]/i.test(url) ? url.replace("http:", "https:") : url;
    try { const e = defEngine(); if (e) return e.getSubmission(q).uri.spec; } catch { /* Rueckfall */ }
    return "https://duckduckgo.com/?q=" + encodeURIComponent(q);
  };
  const uiLang = () => ChromeUtils.importESModule("chrome://browser/content/LuneraStrings.sys.mjs").LuneraStrings.lang;
  // Wie das Fenster, nicht wie die Vorgabe fuer Webseiten
  const darkQuery = w => w.matchMedia("(prefers-color-scheme: dark)");
  const data = () => {
    const dark = darkQuery(chromeWin() || window).matches;
    const key = getStr("lumen.design.tint", "kobalt");
    const tint = key === "farben" ? hexTint(getStr("lumen.design.customColors", "").split(",")[0] || getStr("lumen.design.customBg1", "")) : TINTS[key] || TINTS.kobalt;
    let name = "";
    let priv = false;
    try {
      const w = chromeWin(), v = w && w.gLumenAccountUI && w.gLumenAccountUI.view;
      priv = !!w && ChromeUtils.importESModule("resource://gre/modules/PrivateBrowsingUtils.sys.mjs").PrivateBrowsingUtils.isWindowPrivate(w);
      // Nur der Name des Lunera-Kontos, nie der Windows-Benutzername
      name = v && v.signedIn && !priv ? v.name || "" : "";
    } catch { /* kein Name */ }
    return {
      type: "init", lang: uiLang(), name, engine: defEngine()?.name || "DuckDuckGo", tiles: tiles().map(t => ({ ...t, fav: icons[t.url] || undefined })),
      mode: dark ? "dark" : "light", flat: true,
      th: tint[0], ts: tint[1], minimal: true, showLogo: getBool("lumen.newtab.logo", true),
      ntLayout: getStr("lumen.newtab.layout", "full"),
      spaces: otherSpaces(),
      private: priv,
    };
  };
  // Stil Pur: aufgeloeste Farben der Browser-Oberflaeche uebernehmen, damit Seite und Seitenleiste gleich sind
  const LP = ["bg", "surface", "surface-strong", "field", "field-focus", "edge", "hover", "text", "text-2", "text-3", "accent", "link", "primary", "on-primary", "focus"];
  const chromeVars = () => {
    const w = chromeWin();
    if (!w) return "";
    const box = w.document.createElement("div");
    const probes = LP.map(k => { const p = w.document.createElement("span"); p.style.color = `var(--lumen-${k})`; box.append(p); return p; });
    w.document.documentElement.append(box);
    let out = LP.map((k, i) => `--lp-${k}: ${w.getComputedStyle(probes[i]).color};`).join(" ");
    box.remove();
    // Logo der Startseite in denselben Farben wie das Logo der Oberflaeche (folgt Farbe, Hell und Dunkel sofort)
    try { const c = w.gLumenDesign && w.gLumenDesign.logoColors(); if (c) out += ` --logo-1: ${c[0]}; --logo-2: ${c[1]}; --logo-3: ${c[2]};`; } catch { /* Standardfarben */ }
    return out;
  };
  const sky = () => { try { chromeWin()?.gLuneraStartPage?.sky(document); } catch { /* Seite ohne Fenster */ } };
  const send = async () => {
    sky();
    await iconsLoaded;
    const d = data();
    try { d.vars = chromeVars(); document.documentElement.classList.toggle("lumen-chrome-colors", !!d.vars); } catch { /* alte Formel der Seite */ }
    listeners.forEach(fn => fn({ data: d }));
    sky();
  };
  const chromeWin = () => { try { return window.browsingContext.topChromeWindow; } catch { return null; } };
  sky();
  window.addEventListener("resize", sky);
  document.addEventListener("visibilitychange", sky);
  const isPrivate = () => { try { const w = chromeWin(); return !!w && ChromeUtils.importESModule("resource://gre/modules/PrivateBrowsingUtils.sys.mjs").PrivateBrowsingUtils.isWindowPrivate(w); } catch { return false; } };
  document.documentElement.classList.toggle("lunera-privat", isPrivate());
  const lumenPages = () => ChromeUtils.importESModule("moz-src:///browser/components/urlbar/UrlbarProviderLumenPages.sys.mjs").LumenPages;
  const command = q => { try { const w = chromeWin(), L = lumenPages(), page = L.lookup(q); return !!(w && page && L.open(w, page)); } catch { return false; } };
  let query = null;
  const stopQuery = () => { if (query) { try { query.manager.cancelQuery(query.context); } catch { /* schon fertig */ } query = null; } };
  const suggestIcon = r => {
    const i = r.payload.icon;
    if (typeof i == "string" && /^(chrome:\/\/browser\/|data:image\/|page-icon:)/.test(i)) return i;
    return r.payload.url && /^https?:/i.test(r.payload.url) ? "page-icon:" + r.payload.url : "";
  };
  const suggestRows = (ctx, typed) => {
    const { UrlbarUtils } = ChromeUtils.importESModule("moz-src:///browser/components/urlbar/UrlbarUtils.sys.mjs");
    const T = UrlbarUtils.RESULT_TYPE, rows = [], seen = new Set();
    for (const r of ctx.results) {
      const p = r.payload || {};
      let row = null;
      if (r.providerName.startsWith("UrlbarProviderLumen")) row = { kind: "command", title: p.title, sub: p.url, value: p.url, icon: p.icon };
      else if (r.heuristic) continue;
      else if (r.type == T.SEARCH && p.suggestion) row = { kind: "search", title: p.suggestion, value: p.suggestion };
      else if (r.type == T.TAB_SWITCH && p.url) row = { kind: "tab", title: p.title || p.url, sub: p.url, value: p.url, icon: suggestIcon(r) };
      else if (r.type == T.URL && p.url) row = { kind: r.source == UrlbarUtils.RESULT_SOURCE.BOOKMARKS ? "bookmark" : "url", title: p.title || p.url, sub: p.url, value: p.url, icon: suggestIcon(r) };
      if (!row || seen.has(row.kind + row.value) || row.value == typed) continue;
      seen.add(row.kind + row.value);
      rows.push(row);
      if (rows.length == 6) break;
    }
    return rows;
  };
  const suggest = async m => {
    stopQuery();
    const q = String(m.q || "").trim(), w = chromeWin();
    const reply = rows => listeners.forEach(fn => fn({ data: { type: "suggest", id: m.id, rows } }));
    if (!q || !w || !w.gBrowser) { reply([]); return; }
    try {
      const { UrlbarQueryContext } = ChromeUtils.importESModule("moz-src:///browser/components/urlbar/UrlbarUtils.sys.mjs");
      const { ProvidersManager } = ChromeUtils.importESModule("moz-src:///browser/components/urlbar/UrlbarProvidersManager.sys.mjs");
      const manager = ProvidersManager.getInstanceForSap("urlbar");
      const context = new UrlbarQueryContext({
        allowAutofill: false, isPrivate: isPrivate(), maxResults: 10, sapName: "urlbar", searchString: q,
        userContextId: parseInt(w.gBrowser.selectedBrowser.getAttribute("usercontextid") || 0),
      });
      const mine = query = { manager, context };
      await manager.startQuery(context, { receiveResults: ctx => { if (query === mine) reply(suggestRows(ctx, q)); } });
      if (query === mine && !context.results.length) reply([]);
    } catch (e) { console.error(e); reply([]); }
  };
  const pick = m => {
    const w = chromeWin();
    if (!w) return;
    if (m.kind == "command") { command(m.value); return; }
    if (m.kind == "tab") { w.switchToTabHavingURI(m.value, true, { adoptIntoActiveWindow: false }); return; }
    go({ q: m.value, newTab: m.newTab });
  };
  const go = m => {
    if (!m.newTab && command(m.q)) return;
    const url = target(m.q); const w = chromeWin();
    if (m.newTab && w) w.openTrustedLinkIn(url, "tab"); else location.assign(url);
  };
  const handlers = {
    ready: send,
    go,
    suggest,
    "suggest-stop": stopQuery,
    pick,
    "focus-omni": () => { const w = chromeWin(); if (w && w.gURLBar) w.gURLBar.focus(); },
    "fav-add": m => {
      if (isPrivate()) return;
      const url = normUrl(m.url);
      if (!webUrl(url)) return;
      const t = tiles().filter(x => x.url !== url);
      t.push({ title: m.title || "", url, auto: !m.title });
      saveTiles(t); send(); enrich(url);
    },
    "fav-edit": m => {
      if (isPrivate()) return;
      const url = normUrl(m.url);
      if (!webUrl(url)) return;
      const t = tiles().filter(x => x.url === m.old || x.url !== url)
        .map(x => x.url === m.old ? { title: m.title || "", url, auto: !m.title } : x);
      saveTiles(t);
      if (url !== m.old) delete icons[m.old];
      send(); enrich(url);
    },
    "fav-import": m => {
      if (isPrivate()) return;
      const have = new Set(tiles().map(x => x.url));
      const add = spaceTiles(spaceStore(), m.id).filter(x => !have.has(x.url));
      if (add.length) saveTiles(tiles().concat(add));
      send();
    },
    "fav-del": m => {
      if (isPrivate()) return;
      const t = tiles(), i = t.findIndex(x => x.url === m.url);
      if (i < 0) return;
      lastDel = { tile: t[i], at: i };
      t.splice(i, 1);
      saveTiles(t); send();
    },
    "fav-undo": () => {
      if (isPrivate() || !lastDel) return;
      const t = tiles(), d = lastDel;
      lastDel = null;
      if (t.some(x => x.url === d.tile.url)) return;
      t.splice(Math.min(d.at, t.length), 0, d.tile);
      saveTiles(t); send();
    },
    "fav-move": m => { if (isPrivate()) return; const t = tiles(); const i = t.findIndex(x => x.url === m.url); if (i >= 0) { const [x] = t.splice(i, 1); t.splice(m.to, 0, x); saveTiles(t); send(); } },
  };
  window.chrome = window.chrome || {};
  window.chrome.webview = {
    postMessage(m) { const h = m && handlers[m.type]; if (h) setTimeout(() => h(m), 0); },
    addEventListener(type, fn) { if (type === "message") listeners.push(fn); },
  };
  // Hell/Dunkel und Design live uebernehmen, auch wenn die Seite schon offen ist (kurz warten, bis die Oberflaeche umgefaerbt ist)
  let resendTimer = 0;
  const resend = () => { clearTimeout(resendTimer); resendTimer = setTimeout(send, 150); };
  // eigener Tab: gilt auch nach dem Verschieben in ein anderes Fenster
  const darkQueries = [chromeWin() || window, window].map(darkQuery);
  darkQueries.forEach(q => q.addEventListener("change", resend));
  window.addEventListener("unload", () => darkQueries.forEach(q => q.removeEventListener("change", resend)), { once: true });
  if (P) {
    const branches = ["ui.systemUsesDarkTheme", "lumen.design.", "lumen.newtab.", "lumen.ui.lang", "lumen.urlbar.position", "sidebar.position_start"];
    const obs = { observe: resend };
    branches.forEach(b => P.addObserver(b, obs));
    try { Services.obs.addObserver(obs, "browser-search-engine-modified"); } catch { /* ohne Beobachter */ }
    const accObs = { observe: w => { if (w === chromeWin()) resend(); } };
    try { Services.obs.addObserver(accObs, "lumen-account-view"); } catch { /* ohne Beobachter */ }
    window.addEventListener("unload", () => {
      try { Services.obs.removeObserver(obs, "browser-search-engine-modified"); } catch { /* egal */ }
      try { Services.obs.removeObserver(accObs, "lumen-account-view"); } catch { /* egal */ }
      branches.forEach(b => P.removeObserver(b, obs));
    });
  }
})();
