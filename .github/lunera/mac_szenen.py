#!/usr/bin/env python3
"""mac_szenen.py --bin <programm> --out <ordner> --work <ordner> --szenen 1,2,... [--ende <unixzeit>] [--zip <datei>]
Aufnahmen nach notes/website-bilder-szenen.md: je Szene erst hell, dann dunkel im selben Fenster, gleicher Ausschnitt. Der Browser zeichnet selbst (drawSnapshot, 2x und mehr).
Nichts angemeldet, nichts abgeschickt. Einziger Klick auf einer Seite: "Reject all" im Einwilligungsfenster von Google. Gesperrte oder verdeckte Seiten werden durch die Ersatzseite ersetzt."""
import argparse, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import alltag, einzelbild, packen, website  # noqa: E402

# Eigene Demo-Eintraege, ohne Spotify
website.VAULT = [x for x in website.VAULT if x[0] != "Spotify"]
website.VAULT.insert(2, ("GitHub", "github.com", website.MAIL, False, True, "2026-10-21T07:50:00Z"))

SEITE = {
    "maps": "https://www.google.com/maps/@45.9936,9.2572,12.5z?hl=en", "booking": "https://www.booking.com/region/it/lake-como.html", "lonely": "https://www.lonelyplanet.com/destinations/italy",
    "seat61": "https://www.seat61.com/", "yosemite": "https://www.nps.gov/yose/index.htm", "yellowstone": "https://www.nps.gov/yell/index.htm", "alltrails": "https://www.alltrails.com/parks/us/california/yosemite-national-park",
    "natgeo": "https://www.nationalgeographic.com/", "youtube": "https://www.youtube.com/", "github": "https://github.com/python/cpython", "mdn": "https://developer.mozilla.org/en-US/", "figma": "https://www.figma.com/",
    "airbnb": "https://www.airbnb.com/", "ikea": "https://www.ikea.com/us/en/", "goodreads": "https://www.goodreads.com/", "etsy": "https://www.etsy.com/", "bbcweather": "https://www.bbc.com/weather", "nasa": "https://www.nasa.gov/",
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
        import re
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
        self.tabs("maps", ["youtube", "ikea", "github", "goodreads", "nasa", "bbcweather"], ["etsy"], True)
        self.beide("schlaf-leiste", self.leiste, 4, ganz=False)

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

    def f_seite(self):
        self.tabs("yosemite", ["alltrails", "natgeo", "youtube"], ["yellowstone", "smithsonian"])
        self.film("tabs-seitlich", 7, lambda: self.m.run("""const g = W().gBrowser, t = g.visibleTabs.filter(t => !t.pinned); g.selectedTab = t[0]; await sleep(1500);
          const n = g.addTab(W().BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS, skipAnimation: false }); g.selectedTab = n; await sleep(2300); g.selectedTab = t[0]; await sleep(1200); g.removeTab(n, { animate: true }); await sleep(1500); return 1;"""), {"x": 0, "y": 0, "w": website.W, "h": 712}, 2)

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
        self.newtab(); time.sleep(6); self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;"); self.newtab(); time.sleep(4)
        try:
            self.film("farbe-wechsel", 8, lambda: self.m.run("""const set = k => Services.prefs.setStringPref("lumen.design.tint", k); W().gURLBar.blur(); await sleep(1500);
              for (const k of ["wald", "rubin", "violett", "kobalt"]) { set(k); await sleep(1500); } return 1;"""), {"x": 0, "y": 0, "w": website.W, "h": website.H}, 2)
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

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
