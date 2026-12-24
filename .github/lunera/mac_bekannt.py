#!/usr/bin/env python3
"""Standbilder und Spaces-Clip fuer lunera.lu mit den bekannten Websites aus dem Trailer (mac_film.py), je hell und dunkel.
Neben mac_film.py, alltag.py und website.py legen, Aufruf wie dort: --lang en --scheme light|dark --motive bekannt
Ergebnis wie bei alltag.py: start, tabs-seitlich, tabs-oben, kacheln, vault (je auch -hoch), geteilt, spaces-wechsel (auch -hoch); dazu die Clips tabs-seitlich, tabs-oben, kacheln (auch -hoch).
Nichts angemeldet, nichts abgeschickt. Gross nur NASA, National Geographic, GitHub, Spotify; alles andere nur als Tab."""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mac_film  # noqa: E402
import website  # noqa: E402

Film, SITE = mac_film.Film, mac_film.alltag.SITE
# Die eigene GitHub-Seite nennt einen anderen Browser; auf der Website darf das nicht zu sehen sein
SITE["code"], mac_film.PART["code"] = "https://github.com/nasa/openmct", "github.com/nasa/openmct"
SITE["nasagov"], mac_film.PART["nasagov"] = "https://www.nasa.gov/", "www.nasa.gov"
ALL = ["start", "tabs", "farben", "kacheln", "geteilt", "vault", "spaces-wechsel", "klein", "clip-seite", "clip-oben", "clip-kacheln"]


class Bekannt(Film):
    zu = set()

    def shot(self, name, **kw):
        self.hidden()
        Film.shot(self, name, **kw)

    def check(self):
        """Dazu: Seiten mit einer Datenschutzabfrage nie gross zeigen, nur als Tab. Es wird nichts angeklickt."""
        Film.check(self)
        for k in ("natgeo", "spotify", "airbnb", "ikea"):
            if k in self.missing:
                continue
            Film.open(self, [k])
            time.sleep(8)
            if self.page("""
              const hit = n => { for (; n && n.nodeType == 1; n = n.parentElement) if (getComputedStyle(n).position == "fixed" && n.getBoundingClientRect().height > innerHeight * .15 && (n.localName == "iframe" || n.querySelector("iframe") || /cookie|privacy|privatsph|consent/i.test(n.innerText))) return true; return false; };
              return [.35, .6, .8, .95].some(y => document.elementsFromPoint(innerWidth / 2, innerHeight * y).some(hit)) ? "zu" : "frei";""") == "zu":
                self.zu.add(k)
                print("   %s: Abfrage ueber der Seite, nur als Tab" % k, flush=True)

    def gross(self, *keys):
        return next((k for k in keys if k not in self.missing and k not in self.zu), None)

    def media(self):
        travel, art = self.gross("natgeo", "nasa"), self.gross("spotify", "airbnb", "ikea", "nasagov")
        mac_film.SPACES = [("Home", "home", ["code", "bbc", "amazon", "reddit"]), ("Travel", "travel", [travel] + [k for k in ("nasa", "natgeo") if k != travel]),
                           ("Media", "art", [art] + [k for k in ("spotify", "netflix") if k != art])]
        self.spaces()

    def ready(self, key):
        """Nur sichtbare Bilder zaehlen; nach 20 s geht es auch mit einzelnen fehlenden weiter."""
        self.select(mac_film.PART[key])
        look = """const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(), c = getComputedStyle(i); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight && r.right > 0 && r.left < innerWidth && c.visibility != "hidden" && c.opacity != "0"; });
          const n = v.filter(i => i.complete && i.naturalWidth).length; """
        try:
            self.page(look + "return document.readyState == 'complete' && n == v.length;", 40)
        except RuntimeError:
            print("      %s: %s" % (key, self.page(look + "return n + ' von ' + v.length + ' Bildern geladen';")), flush=True)
        time.sleep(2)

    def open(self, names, select=0):
        Film.open(self, list(dict.fromkeys(names)), select)

    def first(self, *keys):
        k = self.gross(*keys) or "code"
        self.base(k)
        return k

    def shortcuts(self):
        self.m.run("Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;", [
            {"url": SITE[k], "title": mac_film.NAME[k]} for k in self.there(["natgeo", "spotify", "nasa", "code"])])

    def begin(self):
        """Startseite vorn, die bekannten Seiten als Tabs in der Leiste."""
        self.shortcuts()
        self.first("nasa", "natgeo")
        for _ in range(2):
            self.newtab()
            time.sleep(8)
            if not _:
                self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
        self.shot("start")
        self.tall(lambda: self.shot("start-hoch"))

    def colors(self):
        """Einstellungen Aussehen, die bekannten Seiten als Tabs daneben."""
        self.first("nasa", "natgeo")
        try:
            self.m.run("""
              const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
              g.selectedTab = t; await loaded(t, 3000);
              const n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => e.textContent.trim() == "Appearance");
              n.click(); await sleep(1500); for (const e of settingsDoc().querySelectorAll("*")) if (e.scrollTop > 100) e.scrollBy({ top: -28, behavior: "instant" });
              await sleep(600); return 1;
            """)
            self.shot("farben")
        finally:
            self.m.run('const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); return 1;')

    def tabs(self):
        k = self.first("nasa", "natgeo")
        both = lambda n: (self.reset(k), self.shot(n), self.tall(lambda: (self.reset(k), self.shot(n + "-hoch"))))
        both("tabs-seitlich")
        try:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            both("tabs-oben")
        finally:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')

    def tiles(self):
        k = self.first("natgeo", "spotify", "code")
        self.reset(k)
        self.shot("kacheln")
        self.tall(lambda: (self.reset(k), self.shot("kacheln-hoch")))

    def split(self):
        k = self.first("nasa", "natgeo")
        self.m.run("""
          const g = W().gBrowser, [a, b] = args.map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
          g.addTabSplitView([a, b], { insertBefore: a }); g.selectedTab = a; await sleep(3500); return 1;
        """, mac_film.PART[k], mac_film.PART["code"])
        try:
            self.shot("geteilt")
        finally:
            self.m.run("for (const v of [...W().gBrowser.splitViews]) v.unsplitTabs(); await sleep(800); return 1;")

    def lock(self):
        """Lunera Vault mit offenem Eintrag, ganzes Fenster. Demo-Eintraege nur im Arbeitsspeicher (website.vault)."""
        self.vault()
        self.first("nasa", "natgeo")
        self.m.run("""
          const w = W(), p = w.WebExtensionPolicy.getByID("lock@lumen.browser");
          const t = w.gBrowser.addTab(p.getURL("app/index.html"), { triggeringPrincipal: p.extension.principal });
          w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        self.content()
        try:
            self.m.cmd("WebDriver:ExecuteAsyncScript", {"script": """
              const done = arguments[arguments.length - 1];
              browser.storage.local.set({ prefs: { style: "flat", tint: "sturm", lang: "en" } }).then(() => { location.reload(); done(1); }, e => done(String(e)));""", "args": []})
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        time.sleep(2.5)
        self.page("const e = document.querySelector('[data-item]'); e?.click(); return !!e;")
        done = "document.activeElement?.blur(); return document.querySelectorAll('[data-item]').length >= 6 && !!document.querySelector('.detail .totp');"
        self.page(done)
        if not self.page("return /lunera\\s*vault/i.test(document.body.innerText);", 10):
            raise RuntimeError("Alter Name im Bild")
        self.shot("vault")
        self.tall(lambda: self.shot("vault-hoch"))

    def clip(self, name, seconds, act):
        name = "spaces-wechsel" if name == "film-spaces" else name
        Film.clip(self, name, seconds, act)
        self.tall(lambda: Film.clip(self, name + "-hoch", seconds, act))

    def three(self):
        """Offene Tabs wie in den Bildern; drei gross zeigbare Seiten geladen, die erste vorn."""
        keys = [k for k in ("nasa", "code", "natgeo", "spotify", "airbnb", "ikea", "nasagov") if k not in self.missing and k not in self.zu][:3]
        self.open(keys + self.there(["bbc", "netflix", "amazon"]))
        for k in keys[1:] + keys[:1]:
            self.ready(k)
        return [mac_film.PART[k] for k in keys]

    def move_side(self):
        """Tabs an der Seite: vorn die Startseite, dann zwei Seiten, zurueck zur Startseite."""
        self.shortcuts()
        parts = self.three()
        self.newtab()
        time.sleep(3)
        self.clip("tabs-seitlich", 7, lambda: self.m.run("""
          const w = W(), g = w.gBrowser, home = g.visibleTabs.find(t => t.linkedBrowser.currentURI.spec == w.BROWSER_NEW_TAB_URL);
          if (!home) throw new Error("Startseite fehlt");
          const tabs = args[0].slice(0, 2).map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
          g.selectedTab = home; await sleep(1500); for (const t of [...tabs, home]) { g.selectedTab = t; await sleep(1700); } return 1;
        """, parts))

    def move_top(self):
        """Tabs oben: zweite Seite, neuer Tab mit Startseite, wieder zu."""
        parts = self.three()
        try:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            self.clip("tabs-oben", 7, lambda: self.m.run("""
              const w = W(), g = w.gBrowser, [a, b] = args[0].map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
              await sleep(1200); g.selectedTab = b; await sleep(1600);
              const t = g.addTab(w.BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS, skipAnimation: false }); g.selectedTab = t; await sleep(1800);
              g.selectedTab = a; g.removeTab(t, { animate: true }); await sleep(1500); return 1;
            """, parts))
        finally:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')

    def move_pin(self):
        """Einen Tab anpinnen: er wird zur Kachel, danach wieder loesen."""
        parts = self.three()
        self.clip("kacheln", 7, lambda: self.m.run("""
          const g = W().gBrowser, t = g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(args[0]));
          await sleep(1500); g.pinTab(t); await sleep(3300); g.unpinTab(t); g.moveTabTo(t, { tabIndex: g.pinnedTabCount }); await sleep(1300); return 1;
        """, parts[0]))

    def small(self):
        """Einstellungen fuer kleine Ausschnitte: Werbeblocker und schlafende Tabs, Werkseinstellung, nichts wird umgestellt.
        Die Lage der Zeilen (CSS-Pixel im Fenster) steht in ausschnitte-<hell|dunkel>-en.json, geschnitten wird spaeter am PC."""
        self.m.run("""
          const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
          g.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        boxes = {}
        try:
            for name, nav, rows in (("klein-werbung", "Ads and trackers", ["Ad blocker"]), ("klein-schlaf", "Performance", ["Save memory", "Sleep after"])):
                self.m.run("""
                  const n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => e.textContent.trim() == args[0]);
                  if (!n) throw new Error("Bereich fehlt: " + args[0]);
                  n.click(); await sleep(1500); return 1;
                """, nav)
                boxes[name] = self.m.run("""
                  const w = W(), d = settingsDoc(), all = [...d.querySelectorAll(".srow")];
                  const rs = args[0].map(x => { const r = all.find(e => !e.hidden && e.querySelector("b")?.textContent.trim() == x); if (!r) throw new Error("Zeile fehlt: " + x); return r; });
                  rs[0].scrollIntoView({ block: "center", behavior: "instant" }); await sleep(800);
                  const b = w.gBrowser.selectedBrowser.getBoundingClientRect(), q = rs.map(r => r.getBoundingClientRect());
                  const y = Math.min(...q.map(r => r.top)), u = Math.max(...q.map(r => r.bottom));
                  return { x: b.left + q[0].left, y: b.top + y, w: q[0].width, h: u - y, text: rs.map(r => r.innerText) };
                """, rows)
                self.shot(name)
        finally:
            with open(os.path.join(self.out, "ausschnitte%s.json" % self.suffix), "w", encoding="utf-8") as f:
                json.dump(boxes, f, ensure_ascii=False, indent=1)
            self.m.run('const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); return 1;')

    def scenes(self):
        self.step("seiten-pruefen", self.check)
        for n, f in (("start", self.begin), ("tabs", self.tabs), ("farben", self.colors), ("kacheln", self.tiles), ("geteilt", self.split), ("vault", self.lock), ("spaces-wechsel", self.media),
                     ("klein", self.small), ("clip-seite", self.move_side), ("clip-oben", self.move_top), ("clip-kacheln", self.move_pin)):
            if n in self.motifs or "bekannt" in self.motifs:
                self.step(n, f)


website.Website, website.ALL = Bekannt, ALL
if __name__ == "__main__":
    sys.exit(website.main())
