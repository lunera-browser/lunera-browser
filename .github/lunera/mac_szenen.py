#!/usr/bin/env python3
"""mac_szenen.py --bin <programm> --out <ordner> --work <ordner> --szenen 1,2,... [--ende <unixzeit>] [--zip <datei>]
Aufnahmen nach notes/website-bilder-szenen.md: je Szene erst hell, dann dunkel im selben Fenster, gleicher Ausschnitt. Der Browser zeichnet selbst (drawSnapshot, 2x und mehr).
Nichts angemeldet, nichts abgeschickt. Einziger Klick auf einer Seite: "Reject all" im Einwilligungsfenster von Google. Gesperrte oder verdeckte Seiten werden durch die Ersatzseite ersetzt."""
import argparse, json, os, re, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import alltag, einzelbild, packen, website  # noqa: E402

# Eigene Demo-Eintraege, ohne Spotify
website.VAULT = [x for x in website.VAULT if x[0] != "Spotify"]
website.VAULT.insert(2, ("GitHub", "github.com", website.MAIL, False, True, "2026-10-21T07:50:00Z"))

SEITE = {
    "maps": "https://www.google.com/maps/@45.9936,9.2572,12.5z?hl=en", "booking": "https://www.booking.com/region/it/lake-como.html", "lonely": "https://www.lonelyplanet.com/destinations/italy",
    "seat61": "https://www.seat61.com/", "yosemite": "https://www.nps.gov/yose/index.htm", "yellowstone": "https://www.nps.gov/yell/index.htm", "alltrails": "https://www.alltrails.com/parks/us/california/yosemite-national-park",
    "natgeo": "https://www.nationalgeographic.com/", "youtube": "https://www.youtube.com/", "github": "https://github.com/python/cpython", "mdn": "https://developer.mozilla.org/en-US/", "figma": "https://www.figma.com/",
    "airbnb": "https://www.airbnb.com/", "ikea": "https://www.ikea.com/us/en/", "goodreads": "https://www.goodreads.com/", "etsy": "https://www.etsy.com/", "duolingo": "https://www.duolingo.com/", "nasa": "https://www.nasa.gov/",
    "lego": "https://www.lego.com/en-us", "kyoto": "https://www.lonelyplanet.com/destinations/japan/kansai/kyoto", "bandcamp": "https://bandcamp.com/", "smithsonian": "https://www.smithsonianmag.com/", "khan": "https://www.khanacademy.org/",
}
ERSATZ = ["smithsonian", "bandcamp", "khan", "kyoto", "etsy"]
KACHELN = [("https://www.youtube.com/", "YouTube"), ("https://www.google.com/maps", "Google Maps"), ("https://github.com/", "GitHub"), ("https://www.ikea.com/", "IKEA"), ("https://www.reddit.com/", "Reddit")]
RAEUME = [("Work", "work", ["github", "mdn", "figma"]), ("Travel", "travel", ["maps", "airbnb"]), ("Home", "home", ["ikea", "goodreads"])]
SPERRE = r"captcha|verify you are human|access denied|unusual traffic|just a moment|are you a robot|not a robot|verification required|temporarily restricted|blocked by network|attention required|page not found|error 40\d"
FARBE = {"hell": 0, "dunkel": 1}
VAULT_KASTEN = {"x": 248, "y": 0, "w": website.W - 248, "h": 640}

BLICK = """
const hit = n => { for (; n && n.nodeType == 1; n = n.parentElement) { const c = getComputedStyle(n), r = n.getBoundingClientRect(); if ((c.position == "fixed" || n.localName == "dialog") && r.height > 40 && r.top > 60 && (r.height > innerHeight * .15 || /cookie|consent|privacy|subscribe|sign up/i.test(n.innerText))) return (n.innerText || n.localName).trim().slice(0, 90) || n.localName; } return null; };
const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight; }), t = document.body?.innerText || "";
return { titel: document.title.slice(0, 90), darueber: [.12, .3, .45].flatMap(x => [.25, .5, .75, 1].map(f => f * TIEF).map(y => hit(document.elementFromPoint(innerWidth * x, innerHeight * y)))).find(Boolean) || "",
  sperre: new RegExp(%s, "i").test(document.title + " " + t.slice(0, 1200)), bilder: v.filter(i => i.complete && i.naturalWidth).length + "/" + v.length, zeichen: t.length };""" % json.dumps(SPERRE)


class Szenen(alltag.Alltag):
    def __init__(self, a):
        super().__init__(a)
        # Bewegungen rechnet der Hauptprozess, sonst fehlen sie in den gezeichneten Einzelbildern
        self.extra_prefs.update({"intl.accept_languages": "en-US, en", "media.autoplay.default": 0, "media.block-autoplay-until-in-foreground": False, "layers.offmainthreadcomposition.async-animations": False, "browser.tabs.remote.tabCacheSize": 12, "geo.enabled": False})
        self.suffix, self.farbe, self.weg, self.vergeben = "-hell-en", "hell", {}, set()

    def url(self, name):
        return SEITE.get(name, name)

    def tidy(self):
        pass

    def content(self):
        """Der Tab, der im vorderen Fenster gewaehlt ist, auch im privaten Fenster."""
        h = self.m.run("""let id; for (const [u, n] of [["chrome://remote/content/shared/NavigableManager.sys.mjs", "NavigableManager"], ["chrome://remote/content/shared/TabManager.sys.mjs", "TabManager"]])
          try { id ||= ChromeUtils.importESModule(u)[n].getIdForBrowser(W().gBrowser.selectedBrowser); } catch (e) {} return id || null;""")
        if not h:
            return super().content()
        self.m.cmd("Marionette:SetContext", {"value": "content"})
        self.m.cmd("WebDriver:SwitchToWindow", {"handle": h, "focus": False})

    def pins(self):
        pass

    pins_ready = pins

    def open(self, names, select=0):
        website.Website.open(self, names, select)
        self.loesen()

    def shot(self, name, **kw):
        website.Website.shot(self, name, **kw)

    # ---------- Bild ----------
    def malen(self, pfad, box=None, zoom=2):
        self.m.run("""
          const w = W(), [p, b, z] = args, q = b ? new w.DOMRect(b.x, b.y, b.w, b.h) : null;
          const bmp = await w.browsingContext.currentWindowGlobal.drawSnapshot(q, z, "rgb(255,255,255)");
          const c = new w.OffscreenCanvas(bmp.width, bmp.height); c.getContext("2d").drawImage(bmp, 0, 0); bmp.close();
          await IOUtils.write(p, new Uint8Array(await (await c.convertToBlob({ type: "image/png" })).arrayBuffer())); return [c.width, c.height];
        """, pfad, box, zoom)

    def schema(self, f):
        self.farbe, self.suffix = f, "-%s-en" % f
        self.m.run("W().gLumenAppMenu.setTheme(args[0]); await sleep(2500); return 1;", "dark" if f == "dunkel" else "light")

    def ruhe(self):
        self.front()
        self.m.run("""for (const w of Services.wm.getEnumerator("navigator:browser")) w.document.documentElement.removeAttribute("remotecontrol");
          W().gURLBar.view?.close?.(); W().gURLBar.blur(); W().gBrowser.selectedBrowser.focus();
          // Mauszeiger auf die leere Leiste, damit nichts hervorgehoben ist
          """ + einzelbild.ZEIGER + """ await sleep(1200); return 1;""")

    def beide(self, name, box=None, zoom=2, ganz=True, vorher=None):
        """Dieselbe Ansicht hell und dunkel. box: Funktion oder Kasten in CSS-Pixeln, einmal gemessen und fuer beide benutzt."""
        kasten = None
        for f in ("hell", "dunkel"):
            self.schema(f)
            if vorher:
                vorher()
            self.ruhe()
            if box and not kasten:
                kasten = box() if callable(box) else box
            if ganz:
                self.shot(name)
                r = os.path.join(self.out, "render-2x", name + self.suffix + ".png")
                if os.path.exists(r):
                    os.replace(r, os.path.join(self.out, name + self.suffix + ".png"))
            if kasten:
                self.malen(os.path.join(self.out, "%s%s%s-%dx.png" % (name, "-ausschnitt" if ganz else "", self.suffix, zoom)), kasten, zoom)
        self.schema("hell")
        if kasten:
            self.kaesten[name] = dict(kasten, zoom=zoom)
        print("      %s fertig, %s" % (name, kasten or "ganzes Fenster"), flush=True)

    # ---------- Seiten ----------
    def schau(self, key, tief=.62):
        """Laedt die Seite im sichtbaren Tab fertig und sagt, was gegen sie spricht (leer: nichts)."""
        self.m.run("await loaded(W().gBrowser.selectedTab, 1500); return 1;")
        wo = self.m.run("return W().gBrowser.selectedBrowser.currentURI.spec;")
        if "consent.google." in wo:
            ja = self.page("""const b = [...document.querySelectorAll("button")].find(b => /^reject all$/i.test(b.innerText.trim())); b?.click(); return b ? "abgelehnt" : "ohne Knopf";""", 6)
            print("      Einwilligung bei Google: %s" % ja, flush=True)
            if ja != "abgelehnt":
                return "Einwilligung"
            self.m.run("await sleep(1500); await loaded(W().gBrowser.selectedTab, 3000); return 1;")
        if "/sorry/" in wo or wo.startswith("about:"):
            return "gesperrt"
        try:
            self.page("""const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight; });
              return document.readyState == "complete" && v.every(i => i.complete);""", 16)
        except RuntimeError:
            pass
        time.sleep(4 if key == "maps" else 2.5)
        b = self.page(BLICK.replace("TIEF", str(tief)), 4)
        print("      %s: %s" % (key, json.dumps(b, ensure_ascii=False)), flush=True)
        if b["sperre"] or b["zeichen"] < 40 and key != "maps":
            return "gesperrt"
        return "" if key == "maps" else b["darueber"]

    def tabs(self, vorn, hinten=(), ersatz=(), nur_leiste=False, tief=.62):
        """vorn sichtbar, dahinter die anderen. Faellt vorn aus, kommt die naechste Seite aus ersatz."""
        hinten = [k for k in hinten if self.weg.get(k) != "gesperrt"]
        for k in [vorn, *ersatz]:
            if k in self.weg or k in hinten:
                continue
            self.open([k, *hinten])
            grund = self.schau(k, tief)
            if not grund or nur_leiste and grund not in ("gesperrt", "Einwilligung"):
                self.pruefe_hinten(hinten)
                self.belegt = k
                return k
            self.weg[k] = grund
            print("      %s faellt weg: %s" % (k, grund), flush=True)
        raise RuntimeError("Keine Seite ohne Sperre: %s" % [vorn, *ersatz])

    def pruefe_hinten(self, hinten):
        """Tabs im Hintergrund zeigen nur Name und Symbol: ohne brauchbaren Namen durch eine Ersatzseite tauschen."""
        def liste():
            return self.m.run("""const g = W().gBrowser; return g.visibleTabs.map(t => [t.linkedBrowser.currentURI.spec, t.label, !!t.getAttribute("image"), t.selected]);""")
        for i, (u, name, bild, vorn) in enumerate(liste()):
            if vorn or u.startswith("about:") or not re.search(SPERRE + r"|^www\.|^https?:|^$|robot|blocked|^[\w.-]+\.(com|org)", name, re.I):
                continue
            frei = next((k for k in ERSATZ if k not in self.weg and k not in hinten and k not in self.vergeben), None)
            print("      Tab %s heisst %r, Ersatz %s" % (u[:60], name, frei), flush=True)
            if frei:
                self.vergeben.add(frei)
                self.m.run("const g = W().gBrowser, t = g.visibleTabs[args[0]]; t.linkedBrowser.fixupAndLoadURIString(args[1], { triggeringPrincipal: SYS }); await sleep(800); await loaded(t, 2000); return 1;", i, SEITE[frei])
        print("      Tabs: %s" % [x[1][:40] for x in liste()], flush=True)

    def leiste(self, breit=268):
        """Seitenleiste vom ersten Tab bis unter den letzten, gerade Pixel."""
        return self.m.run("""
          const w = W(), g = w.gBrowser, r = g.visibleTabs.map(t => t.getBoundingClientRect()).filter(r => r.width && r.height), s = { left: 0, width: g.selectedBrowser.getBoundingClientRect().left };
          const y = Math.max(0, Math.floor(Math.min(...r.map(x => x.top)) - 8)), u = Math.ceil(Math.max(...r.map(x => x.bottom)) + 44);
          return { x: Math.round(s.left), y, w: Math.round(s.width / 2) * 2, h: Math.ceil((u - y) / 2) * 2 };
        """)

    def kopf(self):
        return self.m.run("const w = W(), r = w.gBrowser.selectedBrowser.getBoundingClientRect(); return { x: 0, y: 0, w: w.innerWidth, h: Math.floor(r.top) };")

    def oben(self, an):
        self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", !args[0]); await sleep(2500); return 1;', an)

    # ---------- Szenen ----------
    def s1(self):
        self.loesen()
        ab = self.m.run('const d = Services.prefs.getDefaultBranch(""); return [d.getStringPref("lumen.design.tint"), d.getStringPref("lumen.design.backdrop")];')
        print("   Farbe ab Werk: %s\n   Hintergrund ab Werk: %s" % tuple(ab), flush=True)
        self.open(["maps", "youtube", "github"])
        self.schau("maps")
        self.pruefe_hinten([])
        for n in range(2):
            self.newtab(); time.sleep(6)
            if not n:
                self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
        r = self.m.run("const d = W().gBrowser.selectedBrowser.contentDocument; return d ? [...d.images].filter(i => i.checkVisibility()).map(i => [i.alt || i.src.slice(0, 40), i.naturalWidth]) : [];")
        print("      Symbole der Kacheln: %s" % r, flush=True)
        self.beide("start")

    def f_designs(self):
        """Startseite wie Szene 1 in allen zwoelf Farben, erst alle hell, dann alle dunkel. Zwischen den Bildern aendert sich nur die Farbe."""
        TOENE = (os.environ.get("LUNERA_TOENE") or "kobalt,ozean,wald,salbei,sand,terrakotta,rubin,pflaume,violett,nacht,sturm,grau").split(",")
        self.open(["maps", "youtube", "github"])
        self.schau("maps"); self.pruefe_hinten([])
        for n in range(2):
            self.newtab(); time.sleep(6)
            if not n:
                self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
        lage = """
          const w = W(), g = w.gBrowser, b = g.selectedBrowser, d = b.contentDocument, k = e => { const r = e.getBoundingClientRect(); return [r.x, r.y, r.width, r.height].map(x => Math.round(x * 100) / 100).join(" "); };
          return { ton: Services.prefs.getStringPref("lumen.design.tint"), vorn: Services.focus.activeWindow == w, fenster: [w.innerWidth, w.innerHeight].join(" "), seite: k(b), suche: [d.getElementById("q").value, d.activeElement?.id || "", k(d.getElementById("q"))].join("|"),
            tabs: g.visibleTabs.map(t => t.label + " " + k(t)).join(" | "), kacheln: [...d.images].filter(i => i.checkVisibility()).map(i => i.naturalWidth + " " + k(i)).join(" | "),
            offen: [...w.document.querySelectorAll("panel, menupopup")].filter(p => ["open", "showing"].includes(p.state)).map(p => p.id).join(" "),
            laeuft: [w.document, d].flatMap(x => x.getAnimations()).filter(a => a.playState == "running" && isFinite(a.effect?.getComputedTiming().endTime)).length };"""
        soll = None
        try:
            for f in ("hell", "dunkel"):
                self.schema(f)
                # Seiten im Hintergrund wechseln ihr Symbol erst beim Ansehen
                self.m.run("const g = W().gBrowser, v = g.selectedTab; for (const t of g.visibleTabs) { g.selectedTab = t; await sleep(1500); } g.selectedTab = v; await sleep(1000); return 1;")
                for ton in TOENE:
                    self.m.run("Services.prefs.setStringPref('lumen.design.tint', args[0]); await sleep(2500); return 1;", ton)
                    self.ruhe()
                    for _ in range(10):
                        r = self.m.run(lage)
                        if not r["laeuft"]:
                            break
                        time.sleep(1)
                    fest = {k: r[k] for k in ("fenster", "seite", "suche", "tabs", "kacheln")}
                    soll = soll or fest
                    schlecht = [k for k in fest if fest[k] != soll[k]] + [k for k, x in (("Farbton", r["ton"] != ton), ("Fenster nicht vorn", not r["vorn"]), ("offen " + r["offen"], r["offen"]), ("Uebergang", r["laeuft"])) if x]
                    self.shot("start-" + ton)
                    p = os.path.join(self.out, "render-2x", "start-" + ton + self.suffix + ".png")
                    if os.path.exists(p):
                        os.replace(p, os.path.join(self.out, "start-" + ton + self.suffix + ".png"))
                    print("      %s %s: %s" % (ton, f, "gleich" if not schlecht else "ABWEICHUNG " + json.dumps({"was": schlecht, "ist": r}, ensure_ascii=False)), flush=True)
            print("      Lage: %s" % json.dumps(soll, ensure_ascii=False), flush=True)
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

    def tippen(self, text):
        """Echten Text ins Suchfeld der Startseite tippen, danach sind die Vorschlaege zu."""
        r = self.m.run("""const b = W().gBrowser.selectedBrowser, d = b.contentDocument, q = d?.getElementById("q"); if (!q) throw new Error("Suchfeld fehlt");
          b.focus(); q.focus(); q.select(); for (const z of args[0]) { d.execCommand("insertText", false, z); await sleep(60); } await sleep(700); q.blur(); await sleep(600);
          const x = d.getElementById("nt-suggest"); return [q.value, !!x && x.getClientRects().length > 0, d.body.innerText.replace(/\\s+/g, " ").slice(0, 200)];""", text)
        print("      Startseite: %s" % r, flush=True)
        if r[0] != text or r[1] or re.search(r"duckduckgo|google|bing|startpage|ecosia|qwant|brave", r[2], re.I):
            raise RuntimeError("Suchfeld nicht wie gewuenscht: %s" % r)

    def f_suche(self):
        """Startseite als ganzes Fenster mit getipptem Text, ohne Namen einer Suchmaschine."""
        P = "Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;"
        ohne = [("https://www.youtube.com/", "YouTube"), ("https://www.goodreads.com/", "Goodreads"), ("https://github.com/", "GitHub"), ("https://www.ikea.com/", "IKEA"), ("https://www.reddit.com/", "Reddit")]
        self.m.run(P, [{"url": u, "title": t} for u, t in ohne])
        try:
            self.open(["smithsonian", "lonely", "airbnb"]); self.pruefe_hinten([])
            for n in range(2):
                self.newtab(); time.sleep(6)
                if not n:
                    self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
            self.beide("start-suche", vorher=lambda: self.tippen("weekend in lisbon"))
        finally:
            self.m.run(P, [{"url": u, "title": t} for u, t in KACHELN])

    def s2(self):
        try:
            self.tabs("maps", ["booking", "lonely", "seat61"], ["kyoto"])
            self.oben(True)
            self.beide("tabs-oben", {"x": 0, "y": 0, "w": 720, "h": 640}, 4)
        finally:
            self.oben(False)

    def s3(self):
        self.tabs("yosemite", ["alltrails", "natgeo", "youtube"], ["yellowstone", "smithsonian"])
        self.beide("tabs-seitlich", {"x": 0, "y": 0, "w": website.W, "h": 712}, 3)

    def s6(self):
        """Alle Tabs wach. NASA an vorletzter Stelle, nie vorn."""
        self.tabs("maps", ["youtube", "ikea", "github", "goodreads", "nasa", "duolingo"], ["etsy"], True)
        self.beide("schlaf-leiste", self.leiste, 4, ganz=False)
        self.schlafen()
        # Gleicher Kasten wie bei den wachen Tabs, damit beide Bilder uebereinander passen
        self.beide("schlaf-leiste-zu", {k: v for k, v in self.kaesten["schlaf-leiste"].items() if k != "zoom"}, 4, ganz=False)

    def schlafen(self):
        """Hintergrund-Tabs wie nach langer Pause: LuneraPerf.check legt sie schlafen. Was wach bleibt (etwa wegen Formulareingaben), schlaeft wie ueber das Tab-Menue."""
        r = self.m.run("""
          const w = W(), g = w.gBrowser, { LuneraPerf } = ChromeUtils.importESModule("chrome://browser/content/LuneraPerf.sys.mjs"), P = "lunera.tabsleep.enabled";
          const hinten = () => g.visibleTabs.filter(t => !t.selected && !t.pinned), offen = () => hinten().filter(t => !t.hasAttribute("discarded"));
          Services.prefs.setBoolPref(P, true);
          for (const t of hinten()) t.updateLastAccessed(Date.now() - 3 * 3600000);
          const n = await LuneraPerf.check(); Services.prefs.clearUserPref(P);
          const rest = offen(); if (rest.length) { await g.explicitUnloadTabs(rest); }
          await sleep(1500);
          return { von_selbst: n, von_hand: rest.map(t => t.label), wach: offen().map(t => t.label), ohne_symbol: hinten().filter(t => !t.getAttribute("image")).map(t => t.label) };""")
        print("      Schlafen: %s" % json.dumps(r, ensure_ascii=False), flush=True)
        if r["wach"]:
            raise RuntimeError("Tabs noch wach: %s" % r["wach"])

    def s4(self):
        self.tabs("ikea", ["etsy"], ["bandcamp", "smithsonian"], True)
        self.m.run("""
          const w = W(), g = w.gBrowser, S = w.gLumenSpaces, last = g.selectedTab;
          for (const u of args[0]) { const t = g.addTab(u, { triggeringPrincipal: SYS }); g.pinTab(t); S.setTabSpace(t, S.ALWAYS); await loaded(t, 1500); }
          g.selectedTab = last; await sleep(1000); return 1;
        """, [SEITE["youtube"], "https://www.google.com/maps?hl=en", SEITE["github"]])
        # Seiten im Hintergrund wechseln ihr Symbol erst beim Ansehen auf hell oder dunkel
        self.beide("angeheftet", self.leiste, 4, ganz=False, vorher=lambda: self.m.run("const g = W().gBrowser, v = g.selectedTab; for (const t of g.tabs.filter(t => t.pinned)) { g.selectedTab = t; await sleep(1500); } g.selectedTab = v; await sleep(500); return 1;"))

    def loesen(self):
        self.m.run("const g = W().gBrowser; for (const t of g.tabs.filter(t => t.pinned)) g.removeTab(t, { animate: false }); await sleep(500); return 1;")

    def s5(self):
        self.loesen()
        reihen = [[n, i, [self.url(k) for k in ks]] for n, i, ks in RAEUME]
        self.m.run("""
          const w = W(), S = w.gLumenSpaces, g = w.gBrowser, ids = [], old = [...g.tabs];
          for (const [name, icon] of args[0]) { ids.push(S.create(name, { icon }).id); await sleep(30); }
          for (const [i, [, , urls]] of args[0].entries()) {
            S.switchTo(ids[i], { animate: false }); await sleep(500);
            const blank = g.tabs.filter(t => !t.hidden && !old.includes(t)), made = urls.map(u => g.addTab(u, { triggeringPrincipal: SYS }));
            for (const t of made) await loaded(t, 0);
            g.selectedTab = made[0]; await sleep(300); for (const t of blank) g.removeTab(t, { animate: false });
          }
          for (const t of old) if (t.isConnected) g.removeTab(t, { animate: false });
          w.__demoSpaces = ids; return 1;
        """, reihen)
        self.raeume = True
        kasten = None
        for i in (1, 2, 0):
            self.raum(i); self.schau(RAEUME[i][2][0]); self.pruefe_hinten([])
        for i, (name, _, _) in enumerate(RAEUME):
            self.raum(i)
            kasten = kasten or self.raumkasten()
            self.beide("spaces-" + name.lower(), kasten, 4, ganz=False)
        self.raum(0)

    def raumkasten(self):
        k = self.leiste()
        return dict(k, h=max(k["h"], 290) + 90, y=max(0, k["y"] - 40))

    def raum(self, i):
        self.m.run("W().gLumenSpaces.switchTo(W().__demoSpaces[args[0]], { animate: false }); await sleep(1500); return 1;", i)

    def s10(self):
        self.m.run("""
          const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS }); g.selectedTab = t; await loaded(t, 3000);
          const n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => e.textContent.trim() == "Data"); if (!n) throw new Error("Bereich Data fehlt"); n.click(); await sleep(1500); return 1;
        """)
        def zeilen(namen):
            return self.m.run("""
              const d = settingsDoc(), all = [...d.querySelectorAll(".srow")].filter(e => e.getClientRects().length), rs = args[0].map(x => all.find(e => e.querySelector("b")?.textContent.trim() == x));
              if (rs.includes(undefined)) throw new Error("Zeile fehlt, da sind: " + all.map(e => e.querySelector("b")?.textContent.trim()).join(", "));
              rs[0].scrollIntoView({ block: "center", behavior: "instant" }); await sleep(800);
              const b = W().gBrowser.selectedBrowser.getBoundingClientRect(), q = rs.map(r => r.getBoundingClientRect()), x = Math.floor(b.left + q[0].left - 20), y = Math.floor(b.top + q[0].top - 12);
              return { x, y, w: Math.ceil((q[0].width + 40) / 2) * 2, h: Math.ceil((q.at(-1).bottom - q[0].top + 24) / 2) * 2 };
            """, namen)
        try:
            self.beide("import-export", lambda: zeilen(["Import from another browser", "Export data"]), 4, ganz=False)
            self.beide("import-zeile", lambda: zeilen(["Import from another browser"]), 4, ganz=False)
            self.beide("export-zeile", lambda: zeilen(["Export data"]), 4, ganz=False)
        finally:
            self.m.run('const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); return 1;')

    def s11(self):
        """Farbauswahl der Einstellungen in drei Spalten: zwoelf Farben, ohne "Custom". Nur die Fensterbreite aendert sich."""
        alt = self.m.run("return [W().outerWidth, W().outerHeight];")
        self.m.run("""
          const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS }); g.selectedTab = t; await loaded(t, 3000);
          const da = () => [...settingsDoc().querySelectorAll(".tint-grid")].some(e => e.getClientRects().length), n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")];
          for (const e of n) { if (da()) break; e.click(); await sleep(900); }
          if (!da()) throw new Error("Farbton nicht gefunden, Bereiche: " + n.map(e => e.textContent.trim()).join(", ")); return 1;
        """)
        messen = """
          const d = settingsDoc(), r = [...d.querySelectorAll(".tint-grid")].find(e => e.getClientRects().length), k = [...r.querySelectorAll(".tint-card")].slice(0, 12);
          if (args[0]) { k[0].scrollIntoView({ block: "start", behavior: "instant" }); r.getBoundingClientRect(); d.activeElement?.blur(); k[5].scrollIntoView({ block: "center", behavior: "instant" }); await sleep(900); }
          const b = W().gBrowser.selectedBrowser.getBoundingClientRect(), q = k.map(e => e.getBoundingClientRect()), g = r.getBoundingClientRect();
          return { fenster: W().outerWidth, raster: g.width, spalten: d.defaultView.getComputedStyle(r).gridTemplateColumns.split(" ").length, namen: k.map(e => e.textContent.trim()), aktiv: [...r.querySelectorAll(".active")].map(e => e.dataset.k),
            oben: q[0].top, unten: q[11].bottom, hoch: b.height, box: { x: Math.floor(b.left + g.left - 12), y: Math.floor(b.top + q[0].top - 12), w: Math.ceil((g.width + 24) / 2) * 2, h: Math.ceil((q[11].bottom - q[0].top + 24) / 2) * 2 } };
        """
        try:
            gut = {}
            for b in list(range(500, 1000, 20)):
                self.m.run("W().resizeTo(args[0], args[1]); await sleep(700); return 1;", b, 900)
                r = self.m.run(messen, False); print("      Fenster %s (gewuenscht %s): Raster %.1f, %s Spalten" % (r["fenster"], b, r["raster"], r["spalten"]), flush=True)
                if r["spalten"] == 3:
                    gut.setdefault(round(r["raster"], 1), b)
            if not gut:
                raise RuntimeError("Keine Breite mit drei Spalten")
            b = gut[min(gut)]; print("      gewaehlt: Fenster %s, Raster %s" % (b, min(gut)), flush=True)
            self.m.run("W().resizeTo(args[0], args[1]); await sleep(1200); return 1;", b, 900)
            stand = []
            def vor():
                # Die Kacheln zeichnen ihre Vorschau beim Oeffnen: nach dem Umschalten von aussen neu laden
                self.m.run("""
                  const t = W().gBrowser.selectedTab; t.linkedBrowser.reload(); await sleep(500); await loaded(t, 3000);
                  const da = () => [...settingsDoc().querySelectorAll(".tint-grid")].some(e => e.getClientRects().length);
                  for (const e of settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")) { if (da()) break; e.click(); await sleep(900); }
                  if (!da()) throw new Error("Farbton nach dem Neuladen nicht gefunden"); return 1;
                """)
                r = self.m.run(messen, True); print("      %s: %s" % (self.farbe, r), flush=True); stand.append(r["box"])
                if r["spalten"] != 3 or r["aktiv"] != ["kobalt"] or r["namen"][0] != "Cobalt" or r["namen"][11] not in ("Gray", "Grey") or r["oben"] < 12 or r["unten"] + 12 > r["hoch"]:
                    raise RuntimeError("Raster nicht wie bestellt")
            self.beide("farbwahl-drei", lambda: stand[0], 4, ganz=False, vorher=vor)
            if stand[0] != stand[1]:
                raise RuntimeError("Hell und dunkel liegen verschieden: %s" % stand)
        finally:
            self.m.run('const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); W().resizeTo(args[0], args[1]); await sleep(1000); return 1;', *alt)

    def s7(self):
        """Zahl am Werbeblocker: nur eine echte Zahl zaehlt."""
        for k in ("smithsonian", "natgeo", "lonely", "etsy", "goodreads"):
            self.open([k]); time.sleep(6)
            z = self.m.run("""return [...W().document.querySelectorAll("#nav-bar .unified-extensions-item, #nav-bar toolbarbutton")].map(b => [b.id, b.getAttribute("badge") || b.querySelector(".toolbarbutton-badge")?.textContent || ""]).filter(x => /^\\d/.test(x[1]));""")
            print("      %s: Zahl %s" % (k, z), flush=True)
            if z:
                break
        else:
            raise RuntimeError("Keine Zahl am Werbeblocker")
        self.beide("werbeblocker-leiste", self.kopf, 4, ganz=False)
        self.beide("werbeblocker-symbol", lambda: self.m.run("""const w = W(), r = w.document.getElementById("ublock0_raymondhill_net-BAP").getBoundingClientRect(), h = Math.floor(w.gBrowser.selectedBrowser.getBoundingClientRect().top);
          return { x: Math.max(0, Math.round(r.left) - 48), y: 0, w: Math.min(260, Math.floor((w.innerWidth - Math.max(0, Math.round(r.left) - 48)) / 2) * 2), h };"""), 8, ganz=False)

    def s8(self):
        self.m.run("""const w = W(), n = w.OpenBrowserWindow({ private: true }); for (let i = 0; i < 80 && !(n.gBrowserInit?.delayedStartupFinished && W() == n); i++) await sleep(250); n.resizeTo(args[0], args[1]); await sleep(1500);
          if (!n.PrivateBrowsingUtils.isWindowPrivate(W())) throw new Error("Kein privates Fenster vorn"); return 1;""", website.W, website.H)
        try:
            self.tabs("ikea", [], ["etsy", "goodreads"], tief=.9)
            self.beide("privat", {"x": 0, "y": 0, "w": website.W, "h": 712}, 3)
        finally:
            self.m.run("const w = W(); if (w.PrivateBrowsingUtils.isWindowPrivate(w)) Services.tm.dispatchToMainThread(() => w.close()); return 1;")
            time.sleep(2)

    def tresor(self):
        """Lunera Vault mit Demo-Eintraegen, nur im Arbeitsspeicher. Eigene Tabs: Booking.com und Goodreads."""
        self.vault()
        self.open(["booking", "goodreads"]); self.pruefe_hinten([])
        self.m.run("""
          const w = W(), p = w.WebExtensionPolicy.getByID("lock@lumen.browser");
          const t = w.gBrowser.addTab(p.getURL("app/index.html"), { triggeringPrincipal: p.extension.principal });
          w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        self.content()
        try:
            self.m.cmd("WebDriver:ExecuteAsyncScript", {"script": """
              const done = arguments[arguments.length - 1];
              browser.storage.local.set({ prefs: { style: "flat", tint: "kobalt", lang: "en" } }).then(() => done(1), e => done(String(e)));""", "args": []})
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        self.eintrag()

    def eintrag(self):
        """Seite neu laden, damit sie hell oder dunkel uebernimmt, dann den ersten Eintrag oeffnen."""
        self.m.run("const b = W().gBrowser.selectedBrowser; b.reload(); await sleep(800); await loaded(W().gBrowser.selectedTab, 2000); return 1;")
        self.page("return document.querySelectorAll('[data-item]').length >= 6;")
        if not self.page("return /lunera\\s*vault/i.test(document.body.innerText + ' ' + (document.querySelector('svg.wordmark')?.getAttribute('aria-label') || ''));", 10) or self.page("return /spotify/i.test(document.body.innerText) ? 'ja' : 'nein';") == "ja":
            raise RuntimeError("Falscher Name im Vault")
        self.page("const e = document.querySelector('[data-item]'); e?.click(); return !!e;")
        self.page("document.activeElement?.blur(); return !!document.querySelector('.detail .totp');")
        time.sleep(1)
        self.page("document.activeElement?.blur(); return 1;")

    def f_vault(self):
        self.tresor()
        self.beide("vault", VAULT_KASTEN, 4, vorher=self.eintrag)
        # Der Schluessel in der Leiste, ab 0.9.5 ohne eigenes Zeichen
        self.beide("vault-schluessel", lambda: self.m.run("""const w = W(), b = w.document.getElementById("lock_lumen_browser-BAP"), r = b?.getBoundingClientRect(); if (!r?.width) throw new Error("Schluessel fehlt in der Leiste");
          const x = Math.max(0, Math.round(r.left) - 112); return { x, y: 0, w: Math.min(260, Math.floor((w.innerWidth - x) / 2) * 2), h: Math.floor(w.gBrowser.selectedBrowser.getBoundingClientRect().top) };"""), 8, ganz=False, vorher=self.eintrag)

    def f_vaultfilm(self):
        self.tresor()

        def act():
            for i in (0, 1, 2, 0):
                self.page("const e = document.querySelectorAll('[data-item]')[%d]; e?.click(); document.activeElement?.blur(); return !!e;" % i)
                # Die Filmuhr sieht nur die Oberflaeche: nach jedem Klick in der Seite ein neues Foto verlangen
                self.m.ruhig = 0
                time.sleep(1.6)
        self.film("vault-wechsel", 8, act, VAULT_KASTEN, 3, self.eintrag)

    # ---------- Filme ----------
    def film(self, name, sekunden, handlung, box, zoom, vor=None):
        k = box() if callable(box) else box
        einzelbild.Uhr.foto = lambda u: (self.malen_mit(u.m, os.path.join(u.ordner, "%05d.png" % len(u.bilder)), k, zoom), u.bilder.append([os.path.join(u.ordner, "%05d.png" % len(u.bilder)), 0]))
        for f in ("hell", "dunkel"):
            if self.a.ende and time.time() > self.a.ende - 75:
                raise RuntimeError("Zeit ist um, %s %s fehlt" % (name, f))
            self.schema(f); self.ruhe()
            if vor:
                vor()
            handlung(); time.sleep(1.5)
            t = time.time(); self.malen(os.path.join(self.work, "probe.png"), k, zoom); t = time.time() - t
            einzelbild.FPS = 60 if t < .13 else 30
            d = einzelbild.aufnehmen(self, None, name, sekunden, handlung)
            if d is None:
                raise RuntimeError("ffmpeg fehlt")
            print("      %s %s: %.1f s, %d Bilder je Sekunde, %.2f s je Foto" % (name, f, d, einzelbild.FPS, t), flush=True)
        self.kaesten["film-" + name] = dict(k, zoom=zoom)
        self.schema("hell")

    def malen_mit(self, m, pfad, k, zoom):
        alt, self.m = self.m, m
        try:
            self.malen(pfad, k, zoom)
        finally:
            self.m = alt

    def f_spaces(self):
        if not getattr(self, "raeume", False):
            self.s5()
        self.film("spaces-wechsel", 7, self.switch_spaces, self.raumkasten, 4, lambda: self.raum(0))

    SPENDE = """
      const alle = (r, o = []) => { for (const e of r.querySelectorAll("*")) { o.push(e); if (e.shadowRoot) alle(e.shadowRoot, o); } return o; };
      const da = alle(document).filter(e => { const c = getComputedStyle(e), r = e.getBoundingClientRect(); return c.position == "fixed" && c.visibility != "hidden" && +c.opacity > 0 && r.width > 60 && r.height > 60 && r.bottom > 40 && r.top < innerHeight && r.top > 60; }).filter(e => {
        const r = e.getBoundingClientRect(), m = (a, b, g) => (Math.max(0, a) + Math.min(g, b)) / 2, p = document.elementFromPoint(m(r.left, r.right, innerWidth), m(r.top, r.bottom, innerHeight)); return p && (e.contains(p) || e.getRootNode().host == p); });
      const text = e => (e.innerText || e.shadowRoot?.textContent || e.title || e.localName).replace(/\\s+/g, " ").trim().slice(0, 120);
      %s"""

    def spende(self, warten):
        """Das Hinweisfenster der Parkstiftung kommt erst nach einer Weile: abwarten und mit "No Thanks" ablehnen. Bleibt danach etwas ueber der Seite liegen, gilt die Seite nicht."""
        ende = time.time() + warten
        while True:
            r = self.page(self.SPENDE % """const k = alle(document).find(e => /^(no,? thanks)$/i.test((e.innerText || "").trim()) && e.matches("button, a, [role=button]") && e.getClientRects().length);
              if (da.length && k) { k.click(); document.activeElement?.blur(); } return { da: da.map(text), abgelehnt: !!(da.length && k) };""", 6)
            if r["da"]:
                print("      Hinweisfenster: %s" % json.dumps(r, ensure_ascii=False), flush=True)
            if r["abgelehnt"] or time.time() > ende:
                break
            time.sleep(1)
        time.sleep(2)
        self.ohne_spende()

    def ohne_spende(self):
        r = self.page(self.SPENDE % "return { da: da.map(text) };", 6)
        print("      Ueber der Seite: %s" % (r["da"] or "nichts"), flush=True)
        if r["da"]:
            raise RuntimeError("Hinweisfenster im Bild: %s" % r["da"])

    def f_seite(self):
        self.tabs("yosemite", ["alltrails", "natgeo", "youtube"], ["yellowstone", "smithsonian"])
        self.spende(45)
        self.film("tabs-seitlich", 7, lambda: self.m.run("""const g = W().gBrowser, t = g.visibleTabs.filter(t => !t.pinned); g.selectedTab = t[0]; await sleep(1500);
          const n = g.addTab(W().BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS, skipAnimation: false }); g.selectedTab = n; await sleep(2300); g.selectedTab = t[0]; await sleep(1200); g.removeTab(n, { animate: true }); await sleep(1500); return 1;"""), {"x": 0, "y": 0, "w": website.W, "h": 712}, 2, self.ohne_spende)
        self.ohne_spende()

    def f_oben(self):
        try:
            self.tabs("maps", ["booking", "lonely", "seat61"], ["kyoto"])
            self.film("tabs-oben", 7, self.umzug, {"x": 0, "y": 0, "w": 720, "h": 640}, 3)
        finally:
            self.oben(False)

    def umzug(self):
        self.m.run("""await sleep(1300); Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2800); Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2300); return 1;""")

    def f_anheften(self):
        self.loesen()
        self.tabs("ikea", ["etsy", "youtube"], ["bandcamp", "smithsonian"], True)
        self.film("kacheln", 7, lambda: self.m.run("""const g = W().gBrowser, t = g.visibleTabs.filter(t => !t.pinned).at(-1); await sleep(1500); g.pinTab(t); await sleep(3300); g.unpinTab(t); g.moveTabTo(t, { tabIndex: g.tabs.length - 1 }); await sleep(1500); return 1;"""),
                  lambda: {**self.leiste(), "h": 240}, 4)

    def f_farbe(self):
        self.open(["goodreads", "natgeo", "seat61"]); self.pruefe_hinten([])
        self.newtab(); time.sleep(6); self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;"); self.newtab(); time.sleep(4); self.m.run("const q = W().gBrowser.selectedBrowser.contentDocument.getElementById('q'); q.value = 'train to paris'; q.blur(); return 1;")
        try:
            self.film("farbe-wechsel", 8, lambda: self.m.run("""const set = k => Services.prefs.setStringPref("lumen.design.tint", k); W().gURLBar.blur(); await sleep(1500);
              for (const k of ["wald", "rubin", "violett", "kobalt"]) { set(k); await sleep(1500); } return 1;"""), {"x": 0, "y": 0, "w": website.W, "h": website.H}, 2)
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

    def f_eigene(self):
        """Einstellungen, eigene Farbe: ruhig ueber das Farbfeld ziehen, an zwei Stellen halten, zurueck zum Anfang. Kleines Fenster in 3x: nah genug fuers Handy, Leiste und Flaeche bleiben im Bild. Der gezeichnete Mauszeiger folgt genau den Stellen, an denen das Farbfeld bedient wird."""
        self.open(["goodreads", "natgeo", "seat61"]); self.pruefe_hinten([])
        # Stellen im Farbfeld, Anteil von links und oben
        START, HALTE = [.6085, .30], [[.334, .36], [.178, .30]]
        alt = self.m.run("return [W().outerWidth, W().outerHeight];")
        zu = """for (const t of W().gBrowser.tabs.filter(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html"))) W().gBrowser.removeTab(t, { animate: false });"""
        def vor():
            r = self.m.run(zu + """
              const P = Services.prefs, g = W().gBrowser; P.setStringPref("lumen.design.customColors", "#4f7fd6"); P.setStringPref("lumen.design.tint", "farben"); await sleep(600);
              const t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS }); g.selectedTab = t; await loaded(t, 3000);
              const feld = () => [...settingsDoc().querySelectorAll(".custom-box .lumen-cp-field")].find(e => e.getClientRects().length);
              for (const e of settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")) { if (feld()) break; e.click(); await sleep(900); }
              const d = settingsDoc(), v = d.defaultView, f = feld(); if (!f) throw new Error("Farbfeld fehlt");
              // Unterkante des Farbwaehlers knapp ueber dem Fensterrand, der Umschalter Hell/Dunkel (Mond) liegt dann ueber dem Bild
              const box = f.closest(".custom-box"); let s = box.parentElement; while (s && !(s.scrollHeight > s.clientHeight + 4 && /auto|scroll/.test(v.getComputedStyle(s).overflowY))) s = s.parentElement;
              s = s || d.scrollingElement; s.scrollBy({ top: box.getBoundingClientRect().bottom + 16 - v.innerHeight, behavior: "instant" }); await sleep(900);
              d.activeElement?.blur();
              const N = "http://www.w3.org/1999/xhtml", z = d.createElementNS(N, "div"); z.id = "probe-zeiger"; z.style.cssText = "position:fixed;left:0;top:0;width:0;height:0;z-index:2147483647;pointer-events:none";
              const S = "http://www.w3.org/2000/svg", bild = (n, w, h, x, y, wege) => { const e = d.createElementNS(S, "svg"); e.setAttribute("viewBox", "0 0 " + w + " " + h); e.dataset.n = n; e.style.cssText = `position:absolute;left:${-x}px;top:${-y}px;width:${w}px;height:${h}px;overflow:visible`;
                for (const [p, a] of wege) { const q = d.createElementNS(S, "path"); q.setAttribute("d", p); for (const k in a) q.setAttribute(k, a[k]); e.append(q); } z.append(e); };
              bild("pfeil", 14, 20, 1, 1, [["M1 1V16.2L4.6 12.9L7 18.4L9.6 17.3L7.2 11.9H12Z", { fill: "#000", stroke: "#fff", "stroke-width": 1.3, "stroke-linejoin": "round" }]]);
              bild("kreuz", 20, 20, 10, 10, [["M10 1V19M1 10H19", { stroke: "#fff", "stroke-width": 3, fill: "none" }], ["M10 2V18M2 10H18", { stroke: "#000", "stroke-width": 1.2, fill: "none" }]]);
              d.documentElement.append(z);
              const r = f.getBoundingClientRect(), p = [r.left + args[0][0] * r.width, r.top + args[0][1] * r.height];
              f.dispatchEvent(new v.PointerEvent("pointerdown", { clientX: p[0], clientY: p[1], bubbles: true })); await sleep(1500);
              v.__zeiger = (x, y) => { z.style.transform = `translate(${x}px, ${y}px)`; const k = x >= r.left && x <= r.right && y >= r.top && y <= r.bottom ? "kreuz" : "pfeil"; for (const e of z.children) e.style.display = e.dataset.n == k ? "" : "none"; };
              v.__ruhe = [r.left + r.width * .74, r.top - 64]; v.__zeiger(...v.__ruhe); await sleep(500);
              const da = [...d.querySelectorAll("b, .ap-h, .sec-title")].filter(e => { const q = e.getBoundingClientRect(); return q.width && q.bottom > 0 && q.top < v.innerHeight; }).map(e => e.textContent.trim());
              return { feld: [r.left, r.top, r.width, r.height].map(Math.round), fenster: [v.innerWidth, v.innerHeight], unten: Math.round(box.getBoundingClientRect().bottom), farbe: P.getStringPref("lumen.design.customColors"), gesamt: [W().innerWidth, W().innerHeight], sichtbar: da,
                umschalter: [...d.querySelectorAll(".ap-win, .ap-bgp")].filter(e => { const q = e.getBoundingClientRect(); return q.width && q.bottom > 0 && q.top < v.innerHeight; }).length };""", START)
            print("      %s: %s" % (self.farbe, json.dumps(r, ensure_ascii=False)), flush=True)
            if r["umschalter"] or r["gesamt"] != [960, 600]:
                raise RuntimeError("Umschalter oder Hintergrundkacheln im Bild oder falsche Groesse")
        def ziehen():
            r = self.m.run("""
              const [start, halte, fps] = args, d = settingsDoc(), v = d.defaultView, f = [...d.querySelectorAll(".custom-box .lumen-cp-field")].find(e => e.getClientRects().length), r = f.getBoundingClientRect();
              const ort = a => [r.left + a[0] * r.width, r.top + a[1] * r.height], sanft = t => t * t * t * (t * (6 * t - 15) + 10), farben = [];
              const weg = async (a, b, ms, druck) => { const n = Math.round(ms * fps / 1000); for (let i = 1; i <= n; i++) { const k = i == n ? 1 : sanft(i / n), x = i == n ? b[0] : a[0] + (b[0] - a[0]) * k, y = i == n ? b[1] : a[1] + (b[1] - a[1]) * k; v.__zeiger(x, y);
                if (druck) f.dispatchEvent(new v.PointerEvent("pointerdown", { clientX: x, clientY: y, bubbles: true })); await sleep(1000 / fps); } };
              const P = () => Services.prefs.getStringPref("lumen.design.customColors");
              farben.push(P()); await sleep(500); await weg(v.__ruhe, ort(start), 700, false); await sleep(150);
              let von = ort(start); for (const h of [...halte, start]) { await weg(von, ort(h), 1000, true); von = ort(h); await sleep(800); farben.push(P()); }
              await weg(von, v.__ruhe, 700, false); await sleep(350); return farben;""", START, HALTE, 30)
            print("      Farben: %s" % r, flush=True)
            if len(set(r)) != 3 or r[0] != r[-1]:
                raise RuntimeError("Farben folgen nicht oder Anfang und Ende sind verschieden: %s" % r)
        try:
            self.m.run("W().resizeTo(args[0] + W().outerWidth - W().innerWidth, args[1] + W().outerHeight - W().innerHeight); await sleep(1500); return 1;", 960, 600)
            self.film("farbe-eigene", 8, ziehen, {"x": 0, "y": 0, "w": 960, "h": 600}, 3, vor)
        finally:
            self.m.run("W().resizeTo(args[0], args[1]); await sleep(800); return 1;", *alt)
            self.m.run(zu + """for (const k of ["tint", "customColors", "customBg1", "customBg2"]) Services.prefs.clearUserPref("lumen.design." + k); await sleep(700); return 1;""")

    # ---------- Ablauf ----------
    def packen(self):
        with open(os.path.join(self.out, "ausschnitte.json"), "w") as f:
            json.dump(self.kaesten, f, indent=1)
        if not self.a.zip:
            return
        packen.packen(self.out, self.a.zip)

    def scenes(self):
        p = os.path.join(self.out, "ausschnitte.json")
        self.kaesten = json.load(open(p)) if os.path.exists(p) else {}
        self.loesen()
        self.m.run("Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;", [{"url": u, "title": t} for u, t in KACHELN])
        for n in self.a.szenen.split(","):
            if self.a.ende and time.time() > self.a.ende - 60:
                self.log.append("%s: Zeit ist um" % n); print("   %s: Zeit ist um" % n, flush=True); continue
            t = time.time(); print("%s Szene %s" % (time.strftime("%T"), n), flush=True)
            self.step("Szene " + n, getattr(self, ("s" if n.isdigit() else "f_") + n))
            try:
                self.schema("hell")
            except Exception as e:
                print("   %s" % e, flush=True)
            self.packen(); print("   Szene %s: %.0f s" % (n, time.time() - t), flush=True)


def main():
    p = argparse.ArgumentParser()
    for x in ("bin", "out", "work", "szenen"):
        p.add_argument("--" + x, required=True)
    p.add_argument("--ende", type=float, default=0); p.add_argument("--zip", default="")
    a = p.parse_args(); a.lang, a.scheme = "en", "light"
    s = Szenen(a)
    try:
        s.start(); s.scenes()
    finally:
        s.stop(); s.site.close()
        for sub in ("ohne-schatten", "render-2x"):
            d = os.path.join(s.out, sub)
            if os.path.isdir(d) and not os.listdir(d):
                os.rmdir(d)
    if s.log:
        print("Fehler:\n  " + "\n  ".join(s.log))
    return 1 if s.log else 0


if __name__ == "__main__":
    sys.exit(main())
