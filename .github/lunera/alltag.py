#!/usr/bin/env python3
"""Alltagsmotive fuer lunera.lu: <motiv>-<hell|dunkel>-en.png und Rohclips. Nur echte, oeffentliche Seiten; nichts wird abgeschickt."""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import website  # noqa: E402

ALL = ["kacheln", "tabs", "spaces", "start", "video", "geteilt", "suche", "spaces-wechsel", "lock-funktionen", "lock-vorschlag", "farbtoene", "aussehen"]
TINTS = ["kobalt", "ozean", "wald", "salbei", "sand", "terrakotta", "rubin", "pflaume", "violett", "nacht", "sturm", "grau"]
SITE = {
    "film": "https://video.blender.org/w/23f3ef79-15dc-44c5-aa45-cf92e78a4509?start=61s",
    "bunny": "https://video.blender.org/w/6402b77c-b61f-4a06-96ca-c8420a2becf4",
    "pizza": "https://www.nutrition.gov/recipes/quick-and-easy-pizza",
    "roots": "https://www.nutrition.gov/recipes/roasted-root-vegetables",
    "map": "https://www.openstreetmap.org/?mlat=38.7101&mlon=-9.1390#map=16/38.7101/-9.1390",
    "weather": "https://www.yr.no/en/forecast/daily-table/2-2267057/Portugal/Lisbon/Lisbon",
    "login": "https://www.openstreetmap.org/login",
}
PINS = ["https://www.youtube.com/", "https://www.google.com/", "https://github.com/"]
SPACES = [("Home", "home", ["pizza", "roots"]), ("Travel", "travel", ["map", "weather"]), ("Movies", "art", ["film", "bunny"])]


class Alltag(website.Website):
    def __init__(self, args):
        super().__init__(args)
        self.extra_prefs.update({"media.autoplay.default": 0, "media.volume_scale": "0.0", "media.peerconnection.enabled": False})

    def url(self, name):
        return SITE.get(name) or super().url(name)

    def pins(self):
        """YouTube, Google und GitHub angepinnt, in jedem Space sichtbar, mit geladenen Symbolen."""
        self.m.run("""
          const w = W(), g = w.gBrowser, S = w.gLumenSpaces;
          if (!g.tabs.some(t => t.pinned)) {
            const last = g.selectedTab;
            for (const u of args[0]) {
              const t = g.addTab(u, { triggeringPrincipal: SYS }); g.pinTab(t); S.setTabSpace(t, S.ALWAYS);
              g.selectedTab = t; await loaded(t, 2500); t.linkedBrowser.browsingContext.mediaController?.pause?.();
            }
            g.selectedTab = last;
          }
          return 1;
        """, PINS)
        self.pins_ready()

    def pins_ready(self):
        r = self.m.run("""
          const tabs = () => W().gBrowser.tabs.filter(t => t.pinned);
          const look = () => tabs().map(t => { const i = t.querySelector(".tab-icon-image"), r = i.getBoundingClientRect();
            return [t.linkedBrowser.currentURI.host, (t.getAttribute("image") || i.src || "").slice(0, 40), !!i.src && i.complete && i.naturalWidth > 0 && r.width > 0, t.hasAttribute("busy")]; });
          for (let n = 0; n < 60 && !(look().length == 3 && look().every(x => x[2] && !x[3])); n++) await sleep(500);
          return look();
        """)
        if [x[0] for x in r] != ["www.youtube.com", "www.google.com", "github.com"] or not all(x[2] and "defaultFavicon" not in x[1] for x in r):
            raise RuntimeError("Angepinnte Tabs nicht bereit: %s" % r)

    def open(self, names, select=0):
        self.pins()
        super().open(names, select)

    def shot(self, name, **kw):
        self.pins_ready()
        super().shot(name, **kw)

    def screen(self, name):
        self.pins_ready()
        super().screen(name)

    def crop(self, name, to, w, h):
        """Ausschnitt oben links in Bildschirmpunkten, ohne Neuberechnung."""
        d = self.out if os.path.exists(os.path.join(self.out, name + self.suffix + ".png")) else os.path.join(self.out, "render-2x")
        src, dst = (os.path.abspath(os.path.join(d, n + self.suffix + ".png")) for n in (name, to))
        r = self.m.run("""
          const w = W(), b = await w.createImageBitmap(new w.Blob([await IOUtils.read(args[0])], { type: "image/png" })), f = b.width / w.outerWidth;
          const c = new w.OffscreenCanvas(Math.round(args[2] * f), Math.round(args[3] * f));
          c.getContext("2d").drawImage(b, 0, 0);
          await IOUtils.write(args[1], new Uint8Array(await (await c.convertToBlob({ type: "image/png" })).arrayBuffer())); return [c.width, c.height, f];
        """, src, dst, w, h)
        print("  ", to + self.suffix, r, flush=True)

    def tiles(self):
        """Angepinnte Tabs als Kacheln: ganzes Fenster, Seitenleiste nah, Hochformat."""
        self.open(["pizza", "weather", "map", "roots"])
        self.page("return [...document.querySelectorAll('main img')].filter(i => i.getBoundingClientRect().top < innerHeight && i.getBoundingClientRect().width).every(i => i.complete && i.naturalWidth);")
        self.shot("kacheln")
        self.crop("kacheln", "kacheln-nah", 360, 450)
        self.tall(lambda: self.shot("kacheln-hoch"))

    def page(self, script, tries=80, sandbox=None):
        """Skript im sichtbaren Tab, bis es etwas Wahres liefert."""
        self.content()
        try:
            for _ in range(tries):
                a = {"script": script, "args": []}
                if sandbox:
                    a["sandbox"] = sandbox
                v = self.m.cmd("WebDriver:ExecuteScript", a)
                v = v.get("value") if isinstance(v, dict) and "value" in v else v
                if v:
                    return v
                time.sleep(0.5)
            raise RuntimeError("Seite nicht bereit: %s" % script[:90])
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})

    def select(self, part):
        self.m.run("""
          const w = W(); const t = w.gBrowser.visibleTabs.find(x => x.linkedBrowser.currentURI.spec.includes(args[0]));
          w.gBrowser.selectedTab = t; await loaded(t, 1200); return 1;
        """, part)

    def map_ready(self):
        time.sleep(2)
        self.page("""
          [...document.querySelectorAll(".btn-close")].find(b => b.offsetParent)?.click();
          const t = [...document.querySelectorAll("#map img.leaflet-tile")];
          return t.length && t.every(i => i.complete && i.naturalWidth);
        """)
        time.sleep(3)
        if website.OHNE:
            # drawSnapshot beschneidet die einzelnen Kartenteile: dieselben Teile an derselben Stelle auf einer Zeichenflaeche
            self.page("""
              const m = document.querySelector("#map"), pane = m.querySelector(".leaflet-map-pane"), tiles = m.querySelector(".leaflet-tile-pane");
              document.getElementById("karte-ganz")?.remove(); tiles.style.display = "";
              const R = m.getBoundingClientRect(), P = pane.getBoundingClientRect(), c = document.createElement("canvas"), x = c.getContext("2d");
              c.id = "karte-ganz"; c.width = R.width * 2; c.height = R.height * 2;
              c.style.cssText = `position: absolute; left: ${R.x - P.x}px; top: ${R.y - P.y}px; width: ${R.width}px; height: ${R.height}px;`;
              x.scale(2, 2);
              for (const i of tiles.querySelectorAll("img.leaflet-tile")) { const r = i.getBoundingClientRect(); x.drawImage(i, r.x - R.x, r.y - R.y, r.width, r.height); }
              pane.prepend(c); tiles.style.display = "none"; return 1;
            """)
            time.sleep(1)

    def weather_ready(self):
        self.page("return document.querySelectorAll('main img, main svg').length > 10;")
        time.sleep(1)

    def play(self):
        """Film im Kinomodus der Seite, angehalten bei 1:02."""
        self.page("const v = document.querySelector('video'); return v && v.readyState > 2 && v.currentTime > 1;", 160)
        self.page("const b = document.querySelector('.vjs-theater-control'); if (!b) return 0; if (!/vjs-theater-enabled/.test(document.querySelector('.video-js').className)) b.click(); return 1;")
        self.m.run("const z = W().ZoomManager, b = W().gBrowser.selectedBrowser; z.setZoomForBrowser(b, 1.2); await sleep(1500); return 1;")
        self.page("const v = document.querySelector('video'); v.pause(); v.currentTime = 62; return 1;")
        self.page("return [...document.querySelectorAll('my-video-miniature img')].every(i => i.getBoundingClientRect().top >= innerHeight);", 10)
        self.page("const v = document.querySelector('video'); return !v.seeking && v.readyState > 1;", 160)
        time.sleep(4)

    def film(self):
        self.open(["film", "bunny", "pizza", "map"])
        self.play()
        self.m.run("const g = W().gBrowser, t = g.selectedTab; g.selectedTab = g.visibleTabs.find(x => x.linkedBrowser.currentURI.spec.includes('nutrition.gov')); await sleep(1500); g.selectedTab = t; await sleep(2500); return 1;")
        self.shot("video")

    def split(self):
        self.open(["map", "weather", "pizza"])
        self.map_ready()
        self.select("yr.no")
        self.weather_ready()
        self.m.run("""
          const g = W().gBrowser; const [a, b] = ["openstreetmap", "yr.no"].map(p => g.visibleTabs.find(t => t.linkedBrowser.currentURI.spec.includes(p)));
          g.addTabSplitView([a, b], { insertBefore: a }); g.selectedTab = a; await sleep(1500); g.reloadTab(a); await loaded(a, 3000); return 1;
        """)
        self.map_ready()
        self.shot("geteilt")
        self.m.run("for (const v of [...W().gBrowser.splitViews]) v.unsplitTabs(); await sleep(800); return 1;")

    def search(self):
        self.open(["weather", "map", "pizza", "film"])
        self.newtab()
        self.m.run("""
          const w = W(); w.gURLBar.focus(); w.gURLBar.value = ""; await sleep(300);
          w.gURLBar.search("lisbon"); await sleep(3500); return 1;
        """)
        self.shot("suche")
        self.m.run("W().gURLBar.view.close(); W().gURLBar.handleRevert(); return 1;")

    def go(self, i):
        self.m.run("W().gLumenSpaces.switchTo(W().__demoSpaces[args[0]], { animate: false }); await sleep(2500); return 1;", i)

    def spaces(self):
        self.pins()
        self.m.run("""
          const w = W(), S = w.gLumenSpaces; const ids = w.__demoSpaces || []; const old = [...w.gBrowser.tabs].filter(t => !t.pinned);
          if (!ids.length) for (const [name, icon] of args[0]) { ids.push(S.create(name, { icon }).id); await sleep(30); }
          for (const [i, [, , urls]] of args[0].entries()) {
            S.switchTo(ids[i], { animate: false }); await sleep(500);
            const blank = [...w.gBrowser.tabs].filter(t => !t.pinned && !t.hidden && !old.includes(t));
            const made = urls.map(u => w.gBrowser.addTab(u, { triggeringPrincipal: SYS }));
            for (const t of made) await loaded(t, 0);
            w.gBrowser.selectedTab = made[0]; await sleep(300);
            for (const t of blank) w.gBrowser.removeTab(t, { animate: false });
          }
          for (const t of old) if (t.isConnected) w.gBrowser.removeTab(t, { animate: false });
          w.__demoSpaces = ids; return 1;
        """, [[n, i, [SITE[u] for u in us]] for n, i, us in SPACES])
        self.go(1)
        self.map_ready()
        self.go(2)
        self.play()
        self.go(0)
        self.tidy()

    def space_views(self):
        self.spaces()
        for i, (name, _, _) in enumerate(SPACES):
            self.go(i)
            self.shot("spaces-" + name.lower())

    def full(self):
        """Ganzer Bildschirm, danach echtes Mac-Vollbild."""
        self.spaces()
        self.go(1)
        if not website.OHNE:
            self.screen("schreibtisch")
        self.m.cmd("WebDriver:FullscreenWindow")
        time.sleep(6)
        if not self.m.run("return W().fullScreen;"):
            raise RuntimeError("Vollbild nicht aktiv")
        # screencapture zeigt auf den Leihrechnern nur das alte Fenster: das Vollbild zeichnet der Browser selbst
        website.OHNE = True
        self.map_ready()
        self.screen("vollbild-reise")
        self.go(0)
        self.screen("vollbild-rezept")

    def suggest(self):
        """Feld anklicken, Lock schlaegt den Eintrag vor, Vorschlag schliessen. Es wird nichts eingetragen."""
        m = self.m
        val = lambda v: v.get("value") if isinstance(v, dict) and "value" in v else v
        panel = "return !!document.querySelector('lunera-vault-ui, lumen-lock-ui')?.openOrClosedShadowRoot?.querySelector('.panel .item');"
        try:
            self.content()
            time.sleep(1.4)
            x, y = val(m.cmd("WebDriver:ExecuteScript", {"script": "const r = document.querySelector('input[name=username]').getBoundingClientRect(); return [r.left + r.width / 2, r.top + r.height / 2];", "args": []}))
            m.cmd("WebDriver:PerformActions", {"actions": [{"type": "pointer", "id": "m", "parameters": {"pointerType": "mouse"}, "actions": [
                {"type": "pointerMove", "x": int(x), "y": int(y), "duration": 250}, {"type": "pointerDown", "button": 0}, {"type": "pointerUp", "button": 0}]}]})
            time.sleep(2.6)
            if not val(m.cmd("WebDriver:ExecuteScript", {"script": panel, "args": [], "sandbox": "system"})):
                raise RuntimeError("Lunera Lock schlaegt nichts vor")
            m.cmd("WebDriver:PerformActions", {"actions": [{"type": "key", "id": "k", "actions": [{"type": "keyDown", "value": "\ue00c"}, {"type": "keyUp", "value": "\ue00c"}]}]})
            m.cmd("WebDriver:ExecuteScript", {"script": "document.activeElement.blur()", "args": []})
            time.sleep(1.2)
            left = val(m.cmd("WebDriver:ExecuteScript", {"script": "return [...document.querySelectorAll('input[name=username], input[name=password]')].map(i => i.value).join('');", "args": []}))
            if left:
                raise RuntimeError("Felder sind nicht leer")
        finally:
            m.cmd("Marionette:SetContext", {"value": "chrome"})

    def offer(self):
        self.vault([("OpenStreetMap", "www.openstreetmap.org", website.MAIL)])
        self.open(["login", "map", "weather"])
        self.page("return !!document.querySelector('input[name=username]');")
        self.clip("lock-vorschlag", 7, self.suggest)
        self.m.run("W().resizeTo(720, 900); await sleep(2500); return 1;")
        try:
            print("      Fenster %s" % self.m.run("return [W().outerWidth, W().outerHeight];"), flush=True)
            self.clip("lock-vorschlag-hoch", 7, self.suggest)
        finally:
            self.m.run("W().resizeTo(args[0], args[1]); await sleep(1500); return 1;", website.W, website.H)

    def tall(self, fn):
        """Schmales Fenster (4:5), damit die Aufnahme auch auf dem Handy lesbar ist."""
        self.m.run("W().resizeTo(720, 900); await sleep(2500); return 1;")
        try:
            print("      Fenster %s" % self.m.run("return [W().outerWidth, W().outerHeight];"), flush=True)
            fn()
        finally:
            self.m.run("W().resizeTo(args[0], args[1]); await sleep(1500); return 1;", website.W, website.H)

    def tabs(self):
        """Dieselben Tabs seitlich und oben."""
        first = os.environ.get("TABS_SEITE", "weather")
        self.open([first] + [x for x in ("weather", "map", "pizza", "roots", "film") if x != first])
        def ready(name):
            self.m.run("const t = W().gBrowser.selectedTab; W().gBrowser.reloadTab(t); await sleep(500); await loaded(t, 2500); return 1;")
            self.map_ready() if first == "map" else self.weather_ready()
            self.shot(name)
        both = lambda name: (ready(name), self.tall(lambda: ready(name + "-hoch")))
        both("tabs-seitlich")
        try:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            both("tabs-oben")
        finally:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')

    def begin(self):
        self.open(["pizza", "weather", "map"])
        self.m.run("Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;", [
            {"url": SITE[k], "title": t} for k, t in (("pizza", "Recipes"), ("film", "Films"), ("map", "Map"), ("weather", "Weather"))])
        self.newtab()
        time.sleep(10)
        self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
        self.newtab()
        self.shot("start")

    def look(self):
        """Einstellungen, Bereich Design, dazu die Startseite in zwei Farbtoenen."""
        self.open(["pizza", "weather", "map"])
        self.m.run("""
          const w = W(); const t = w.gBrowser.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
          w.gBrowser.selectedTab = t; await loaded(t, 3000);
          const item = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => /^(Design|Appearance)$/.test(e.textContent.trim()));
          item.click(); await sleep(1500); for (const e of settingsDoc().querySelectorAll("*")) if (e.scrollTop > 100) e.scrollBy({ top: -28, behavior: "instant" });
          await sleep(600); return 1;
        """)
        self.shot("einstellungen-aussehen")
        self.tints(["salbei", "terrakotta"])

    def tints(self, names=TINTS):
        """Leere Startseite in jedem Farbton."""
        self.open(["pizza", "weather", "map"])
        self.newtab()
        try:
            for t in names:
                self.m.run("Services.prefs.setStringPref('lumen.design.tint', args[0]); await sleep(700); W().gBrowser.reload(); await sleep(2500); W().gURLBar.blur(); return 1;", t)
                self.shot("start-" + t)
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

    def scenes(self):
        website.TABS[:] = ["pizza", "map", "weather"]
        def switch():
            self.spaces()
            self.clip("spaces-wechsel", 7, self.switch_spaces)
            self.tall(lambda: self.clip("spaces-wechsel-hoch", 7, self.switch_spaces))
        for n, f in (("kacheln", self.tiles), ("tabs", self.tabs), ("video", self.film), ("start", self.begin), ("geteilt", self.split), ("suche", self.search), ("spaces-wechsel", switch), ("spaces", self.space_views), ("farbtoene", self.tints), ("aussehen", self.look),
                     ("lock-funktionen", self.lock_views), ("lock-vorschlag", self.offer), ("vollbild", self.full)):
            if n in self.motifs:
                self.step(n, f)


website.Website, website.ALL = Alltag, ALL
if __name__ == "__main__":
    sys.exit(website.main())
