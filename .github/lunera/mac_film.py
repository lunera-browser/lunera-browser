#!/usr/bin/env python3
"""Bewegte Szenen fuer den Trailer: roh/film-<szene>-<seite>-<hell|dunkel>-en.<s>.mov, dazu film-zeiten.txt.
Bekannte Seiten, nichts angemeldet, nichts abgeschickt. Jede Szene hat eigene Seiten (LEAD) und eigene Tabs (TABS). Seiten aus ONLY_TAB liegen nur in der Leiste und werden nie sichtbar.
Kein Spotify, kein NASA, nichts mit Essen, keine Google-Seiten."""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import alltag  # noqa: E402
import website  # noqa: E402

ALL = ["film-start", "film-karte", "film-seiten", "film-tabs", "film-geteilt", "film-spaces", "film-dunkel", "film-suche", "film-farben", "film-vault", "film-leiste", "film-hintergrund", "film-anpinnen"]
alltag.SITE.update({
    "park": "https://www.nps.gov/yose/index.htm",
    "canyon": "https://www.nps.gov/grca/index.htm",
    "geysir": "https://www.nps.gov/yell/index.htm",
    "kyoto": "https://www.lonelyplanet.com/japan/kansai/kyoto",
    "mdn": "https://developer.mozilla.org/en-US/",
    "code": "https://github.com/python/cpython",
    "buch": "https://www.goodreads.com/",
    "como": "https://www.airbnb.com/lake-como-italy/stays",
    "zug": "https://www.seat61.com/",
    "natgeo": "https://www.nationalgeographic.com/",
    "hotel": "https://www.booking.com/",
    "ikea": "https://www.ikea.com/us/en/",
    "bbc": "https://www.bbc.com/news",
    "lego": "https://www.lego.com/en-us",
    "figma": "https://www.figma.com/",
    "netflix": "https://www.netflix.com/",
    "khan": "https://www.khanacademy.org/",
})
SPACES = [("Home", "home", ["buch", "ikea", "lego"]), ("Travel", "travel", ["kyoto", "canyon", "hotel"]), ("Work", "art", ["mdn", "code", "figma"])]
PART = {"park": "www.nps.gov/yose", "canyon": "www.nps.gov/grca", "geysir": "www.nps.gov/yell", "kyoto": "www.lonelyplanet.com", "mdn": "developer.mozilla.org", "code": "github.com/python/cpython", "buch": "www.goodreads.com", "como": "www.airbnb.com/lake-como-italy", "zug": "www.seat61.com"}
# Je Szene: sichtbare Seite, die erste brauchbare zaehlt
LEAD = {"film-start": ["park", "canyon"], "film-karte": ["geysir", "canyon"], "film-tabs": ["canyon", "park"], "film-geteilt": ["mdn", "park"], "film-dunkel": ["geysir", "park"], "film-suche": ["kyoto", "park"],
        "film-farben": ["kyoto", "buch"], "film-leiste": ["canyon", "park"], "film-hintergrund": ["geysir", "park"], "film-anpinnen": ["park", "geysir"], "film-vault": ["buch", "park"]}
# Je Szene: weitere Tabs, nie derselbe Satz
TABS = {"film-start": ["code", "ikea"], "film-karte": ["natgeo", "lego"], "film-tabs": ["buch", "bbc", "code"], "film-geteilt": ["code", "figma"], "film-dunkel": ["hotel", "code", "netflix"], "film-suche": ["zug", "ikea"],
        "film-farben": ["code", "khan"], "film-leiste": ["buch", "code", "ikea", "bbc", "hotel"], "film-hintergrund": ["lego", "buch"], "film-anpinnen": ["code", "khan", "natgeo"], "film-vault": ["code", "netflix", "hotel"]}
WORT = {"kyoto": "kyoto", "park": "yosemite"}
# Erwarteter Titel je Seite; passt er nicht (Sperre, Abfrage), springt eine Ersatzseite ein, es wird nichts umgangen
TITLE = {"park": "Yosemite", "canyon": "Grand Canyon", "geysir": "Yellowstone", "kyoto": "Kyoto", "mdn": "MDN", "buch": "Goodreads", "como": "Como", "zug": "Seat 61", "natgeo": "National Geographic", "hotel": "Booking",
         "ikea": "IKEA", "bbc": "BBC", "lego": "LEGO", "figma": "Figma", "netflix": "Netflix", "khan": "Khan Academy"}
# Ersatz in dieser Reihenfolge: gross zeigbar und nur fuer die Leiste
SPARE_BIG, SPARE_TAB = ["como", "zug"], ["netflix", "khan"]
NAME = {"park": "Yosemite", "canyon": "Grand Canyon", "geysir": "Yellowstone", "kyoto": "Lonely Planet", "mdn": "MDN", "code": "GitHub", "buch": "Goodreads", "como": "Airbnb", "zug": "Seat 61"}
ONLY_TAB = r"^https?:\/\/([^\/]*\.)?(bbc|netflix|booking|ikea|lego|figma|nationalgeographic|khanacademy)\."


class Film(alltag.Alltag):
    missing, swap = set(), {}

    def hidden(self):
        """Bricht ab, wenn eine Seite sichtbar waere, die nur als Tab vorkommen soll."""
        if self.m.run("const g = W().gBrowser, r = new RegExp(args[0]); return g.tabs.some(t => r.test(t.linkedBrowser.currentURI.spec) && (t.selected || g.selectedTab.splitview && t.splitview == g.selectedTab.splitview));", ONLY_TAB):
            raise RuntimeError("Seite waere sichtbar, die nur als Tab vorkommen soll")

    def check(self):
        """Laedt die Seiten einmal im Hintergrund und merkt sich, welche ausfallen."""
        r = self.m.run("""
          const g = W().gBrowser, made = args[0].map(([k, u, t]) => [k, t, g.addTab(u, { triggeringPrincipal: SYS })]), out = [];
          for (const [k, t, tab] of made) {
            await loaded(tab, 1500); const b = tab.linkedBrowser, title = b.contentTitle || "";
            out.push([k, new RegExp(t).test(title) && !/\\/sorry\\/|captcha/i.test(b.currentURI.spec), title.slice(0, 80)]);
          }
          for (const [, , tab] of made) g.removeTab(tab, { animate: false });
          return out;
        """, [[k, alltag.SITE[k], t] for k, t in TITLE.items()])
        for k, ok, title in r:
            print("   Seite %s: %s (%s)" % (k, "bereit" if ok else "faellt weg", title), flush=True)
            if not ok:
                self.missing.add(k)
        # Der Titel stimmt auch mit einer Abfrage ueber der Seite: solche Seiten fallen weg, angeklickt wird nichts
        for k in [k for k in PART if k != "code"]:
            if k in self.missing:
                continue
            try:
                self.open([k])
                time.sleep(8)
                state = self.page("""
                  const e = document.elementsFromPoint(innerWidth / 2, innerHeight * .35), big = n => { for (; n && n.nodeType == 1; n = n.parentElement) if (getComputedStyle(n).position == "fixed") return n.getBoundingClientRect().height > innerHeight * .3; return false; };
                  return e.some(big) ? "zu" : "frei";""")
            except Exception as e:
                state = e
            if state != "frei":
                self.missing.add(k)
                print("   %s: Abfrage ueber der Seite oder nicht pruefbar (%s), faellt weg" % (k, state), flush=True)

        # Die GitHub-Seite liegt auch vorn: keine Spuren von KI-Werkzeugen in Dateiliste oder Commits
        for repo in ("python/cpython", "godotengine/godot"):
            alltag.SITE["code"], PART["code"] = "https://github.com/" + repo, "github.com/" + repo
            try:
                self.open(["code"])
                time.sleep(4)
                state = self.page("return /claude|anthropic|copilot|\\bAGENTS\\b/i.test(document.body.innerText) ? 'zu' : 'frei';")
            except Exception as e:
                state = e
            print("   GitHub-Seite %s: %s" % (repo, state), flush=True)
            if state == "frei":
                break
        else:
            self.missing.add("code")

    def there(self, keys):
        """Die Seiten, ausgefallene durch eine feste Ersatzseite derselben Art getauscht."""
        out = []
        for k in keys:
            if k in self.missing:
                if k not in self.swap:
                    pool = SPARE_BIG if k in PART else SPARE_TAB
                    self.swap[k] = next((x for x in pool if x not in self.missing and x not in self.swap.values()), None)
                    print("   Ersatz fuer %s: %s" % (k, self.swap[k] or "keiner"), flush=True)
                k = self.swap[k]
            if k:
                out.append(k)
        return out

    def record(self, name, seconds, act):
        self.hidden()
        t = super().record(name, seconds, act)
        self.hidden()
        with open(os.path.join(self.out, "film-zeiten.txt"), "a") as f:
            f.write("%s%s Ablauf %.2f s von %d s\n" % (name, self.suffix, t, seconds))
        return t

    def ready(self, key):
        self.select(PART[key])
        look = """const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(), c = getComputedStyle(i); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight && r.right > 0 && r.left < innerWidth && c.visibility != "hidden" && c.opacity != "0"; });
          const n = v.filter(i => i.complete && i.naturalWidth).length; """
        try:
            self.page(look + "return document.readyState == 'complete' && n == v.length;", 40)
        except RuntimeError:
            print("      %s: %s" % (key, self.page(look + "return n + ' von ' + v.length + ' Bildern geladen';")), flush=True)
        self.decline(key)
        time.sleep(2)

    def decline(self, key):
        """Nationalparks: Einladung zum Newsletter unten rechts mit "No Thanks" ablehnen, sie erscheint erst nach einigen Sekunden."""
        if "nps.gov" not in PART[key]:
            return
        find = "const b = [...document.querySelectorAll('button, a')].find(e => /^no,? thanks$/i.test(e.textContent.trim()) && e.checkVisibility()); "
        try:
            self.page(find + "if (b) b.click(); return !!b;", 16)
        except RuntimeError:
            print("      %s: kein Hinweis erschienen" % key, flush=True)
            return
        time.sleep(1)
        self.page(find + "return !b;", 10)
        print("      %s: Hinweis abgelehnt" % key, flush=True)

    def wheel(self, steps):
        """Mausrad im sichtbaren Tab, Mitte der Seite: [(dy, ms)]."""
        self.content()
        try:
            v = self.m.cmd("WebDriver:ExecuteScript", {"script": "return [innerWidth, innerHeight];", "args": []})
            w, h = v.get("value") if isinstance(v, dict) and "value" in v else v
            acts = []
            for dy, ms in steps:
                acts.append({"type": "scroll", "x": int(w * 0.58), "y": int(h * 0.5), "deltaX": 0, "deltaY": dy, "duration": ms, "origin": "viewport"})
            self.m.cmd("WebDriver:PerformActions", {"actions": [{"type": "wheel", "id": "w", "actions": acts}]})
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})

    def reset(self, key):
        self.m.run("const t = W().gBrowser.selectedTab; t.linkedBrowser.fixupAndLoadURIString(args[0], { triggeringPrincipal: SYS }); await sleep(600); await loaded(t, 3000); return 1;", alltag.SITE[key])
        self.ready(key)

    def lead(self, scene):
        return next((k for k in LEAD[scene] if k not in self.missing), None) or (self.there([LEAD[scene][0]]) or ["code"])[0]

    def base(self, scene, key=None):
        """Offene Tabs: die gezeigte Seite, dazu der eigene Tab-Satz der Szene."""
        key = key or self.lead(scene)
        self.open(list(dict.fromkeys([key] + self.there(TABS[scene]))))
        self.ready(key)
        return key

    def begin(self):
        self.m.run("Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;", [
            {"url": alltag.SITE[k], "title": NAME[k]} for k in self.there(["code", "park", "buch", "kyoto"])])
        self.base("film-start")
        def act():
            self.m.run("""
              const w = W(), g = w.gBrowser, old = g.selectedTab; await sleep(1500);
              const t = g.addTab(w.BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS, skipAnimation: false });
              g.selectedTab = t; await sleep(3500); g.selectedTab = old; g.removeTab(t, { animate: true }); await sleep(1500); return 1;
            """)
        self.clip("film-start", 8, act)

    def pages(self):
        """Durch die bekannten Seiten klicken, je gut zwei Sekunden."""
        keys = self.there(["kyoto", "canyon", "code", "park"])
        self.open(keys + self.there(["bbc", "khan"]))
        for k in list(keys):
            try:
                self.ready(k)
            except Exception as e:
                keys.remove(k)
                print("   %s nicht bereit: %s" % (k, e), flush=True)
        if len(keys) < 3:
            raise RuntimeError("Zu wenige Seiten bereit: %s" % keys)
        self.select(PART[keys[0]])
        def act():
            self.m.run("""
              const g = W().gBrowser, tabs = args[0].map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
              for (const t of tabs) { g.selectedTab = t; await sleep(2200); }
              g.selectedTab = tabs[0]; await sleep(1200); return 1;
            """, [PART[k] for k in keys])
        self.clip("film-seiten", 11, act)

    def clips(self, name, seconds, act):
        key = self.base(name)
        self.clip("%s-%s" % (name, key), seconds, lambda: act(key))

    def page_move(self, key):
        time.sleep(1.2)
        self.wheel([(30, 60)] * 22)
        time.sleep(2.2)

    def clip(self, name, seconds, act):
        # Vor jedem Durchlauf dieselbe Ausgangslage, ausserhalb der gemessenen Handlung
        self.m.run('Services.prefs.setIntPref("browser.tabs.remote.tabCacheSize", 12); return 1;')
        print("  ", name + self.suffix, "(Clip)", flush=True)
        act()
        for _ in range(4):
            if name.startswith("film-karte"):
                self.reset(name.rsplit("-", 1)[1])
            time.sleep(2)
            t = self.record(name, seconds, act)
            print("      %.1f s" % t, flush=True)
            if t <= seconds + 0.5:
                return
        raise RuntimeError("Ablauf zu langsam fuer %d s" % seconds)

    def split_move(self, key):
        self.m.run("""
          const g = W().gBrowser, find = p => g.visibleTabs.find(t => t.linkedBrowser.currentURI.spec.includes(p));
          const a = find(args[0]), b = find(args[1]); g.selectedTab = a; await sleep(1500);
          g.addTabSplitView([a, b], { insertBefore: a }); g.selectedTab = a; await sleep(3500);
          for (const v of [...g.splitViews]) v.unsplitTabs(); g.selectedTab = a; await sleep(1500); return 1;
        """, PART[key], PART["code"])

    def dark(self, key):
        self.m.run("""
          await sleep(1500); Services.prefs.setIntPref("ui.systemUsesDarkTheme", 1);
          await sleep(3000); Services.prefs.setIntPref("ui.systemUsesDarkTheme", 0); await sleep(1500); return 1;
        """)

    def spaces(self):
        rows = [(n, i, self.there(us)) for n, i, us in SPACES]
        for _, _, us in rows:
            if not us or us[0] not in PART:
                raise RuntimeError("Keine zeigbare Seite fuer einen Space: %s" % rows)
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
        """, [[n, i, [alltag.SITE[u] for u in us]] for n, i, us in rows])
        for i in (1, 2, 0):
            self.go(i)
            self.ready(rows[i][2][0])
        self.clip("film-spaces", 7, self.switch_spaces)

    def typing(self):
        """Suche von der Startseite: ein Wort wird getippt, die Vorschlaege erscheinen. Es wird nichts abgeschickt."""
        key = self.base("film-suche")
        wort = WORT.get(key, "github")
        self.newtab()
        def act():
            self.m.run("""
              const u = W().gURLBar; u.view.close(); u.handleRevert(); u.blur(); await sleep(1500); u.focus(); u.value = ""; await sleep(300);
              for (const t of args[0]) { u.search(t); await sleep(150); }
              await sleep(2600); u.view.close(); u.handleRevert(); u.blur(); await sleep(1200); return 1;
            """, [wort[:i] for i in range(1, len(wort) + 1)])
        self.clip("film-suche", 8, act)

    def recolor(self):
        """Einstellungen, Bereich Appearance: vier Farben anklicken, zurueck zur Werkseinstellung."""
        self.base("film-farben")
        try:
            self.m.run("""
              const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
              g.selectedTab = t; await loaded(t, 3000);
              const n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => e.textContent.trim() == "Appearance");
              n.click(); await sleep(1500); for (const e of settingsDoc().querySelectorAll("*")) if (e.scrollTop > 100) e.scrollBy({ top: -28, behavior: "instant" });
              await sleep(600); return 1;
            """)
            card = 'const card = k => { const e = settingsDoc().querySelector(`.tint-card[data-k="${k}"]`); if (!e) throw new Error("Farbe fehlt: " + k); return e; };'
            start = self.m.run("return settingsDoc().querySelector('.tint-card.active')?.dataset.k || null;")
            if not start:
                raise RuntimeError("Keine Farbe ausgewaehlt")
            print("   Farbe ab Werk: %s" % start, flush=True)
            tones = [k for k in ("salbei", "terrakotta", "pflaume") if k != start] + [start]
            self.clip("film-farben", 8, lambda: self.m.run(card + "await sleep(1300); for (const k of args[0]) { card(k).click(); await sleep(1400); } return 1;", tones))
            for k in tones:
                self.m.run(card + "card(args[0]).click(); await sleep(1500); return 1;", k)
                self.shot("film-farben-" + ("standard" if k == start else k))
        finally:
            self.m.run('Services.prefs.clearUserPref("lumen.design.tint"); const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); await sleep(700); return 1;')

    def bar(self):
        """Seitenleiste: neuer Tab, Wechsel zu einer Seite, Leiste einklappen und wieder ausklappen."""
        self.base("film-leiste")
        self.clip("film-leiste", 10, lambda: self.m.run("""
          const w = W(), g = w.gBrowser, d = w.document, old = g.selectedTab, wide = () => d.getElementById("tabbrowser-tabs").hasAttribute("expanded"), press = () => d.getElementById("sidebar-button").doCommand();
          if (!wide()) { press(); await sleep(900); }
          await sleep(1200); const t = g.addTab(w.BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS, skipAnimation: false }); g.selectedTab = t; await sleep(1700);
          g.selectedTab = g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(args[0])); await sleep(1300); g.removeTab(t, { animate: true }); g.selectedTab = old; await sleep(1100);
          press(); await sleep(1700); if (wide()) throw new Error("Leiste klappt nicht ein"); press(); await sleep(1600); return 1;
        """, PART["code"]))

    def backdrops(self):
        """Startseite mit allen vier Hintergruenden: je ein Standbild und ein Clip, der mit der Werkseinstellung beginnt und endet."""
        self.base("film-hintergrund")
        self.newtab()
        kinds = ["sterne", "kurven", "wellen", "ruhig"]
        start = self.m.run('return Services.prefs.getDefaultBranch("").getStringPref("lumen.design.backdrop");')
        if start not in kinds:
            raise RuntimeError("Unbekannter Hintergrund ab Werk: %s" % start)
        print("   Hintergrund ab Werk: %s" % start, flush=True)
        tour = [k for k in kinds if k != start] + [start]
        try:
            for k in kinds:
                self.m.run("Services.prefs.setStringPref('lumen.design.backdrop', args[0]); await sleep(700); W().gBrowser.reload(); await sleep(2500); W().gURLBar.blur(); return 1;", k)
                self.shot("film-hintergrund-" + k)
            self.clip("film-hintergrund", 8, lambda: self.m.run("""
              const set = k => Services.prefs.setStringPref("lumen.design.backdrop", k); set(args[1]); await sleep(1500);
              for (const k of args[0]) { set(k); await sleep(1500); } return 1;
            """, tour, start))
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.backdrop'); await sleep(700); return 1;")

    def pin(self):
        """Einen offenen Tab anpinnen und wieder loesen."""
        self.base("film-anpinnen")
        self.clip("film-anpinnen", 7, lambda: self.m.run("""
          const g = W().gBrowser, t = g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(args[0]));
          await sleep(1500); g.pinTab(t); await sleep(3300); g.unpinTab(t); g.moveTabTo(t, { tabIndex: g.pinnedTabCount }); await sleep(1300); return 1;
        """, PART["code"]))

    def vault_move(self):
        """Lunera Vault mit Demo-Eintraegen (website.vault, nur im Arbeitsspeicher): drei Eintraege nacheinander oeffnen, Passwoerter bleiben verdeckt."""
        self.vault()
        self.base("film-vault")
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
        self.page("return document.querySelectorAll('[data-item]').length >= 6;")
        if not self.page("return /lunera\\s*vault/i.test(document.body.innerText + ' ' + (document.querySelector('svg.wordmark')?.getAttribute('aria-label') || ''));", 10):
            raise RuntimeError("Alter Name im Bild")
        def act():
            for i in (0, 1, 2, 0):
                self.page("const e = document.querySelectorAll('[data-item]')[%d]; e?.click(); document.activeElement?.blur(); return !!e;" % i)
                time.sleep(1.5)
        self.clip("film-vault", 9, act)

    def scenes(self):
        every = [
            ("film-leiste", self.bar),
            ("film-hintergrund", self.backdrops),
            ("film-suche", self.typing),
            ("film-farben", self.recolor),
            ("film-anpinnen", self.pin),
            ("film-dunkel", lambda: self.clips("film-dunkel", 7, self.dark)),
            ("film-start", self.begin),
            ("film-seiten", self.pages),
            ("film-tabs", lambda: self.clips("film-tabs", 7, lambda key: self.move_tabs())),
            ("film-karte", lambda: self.clips("film-karte", 7, self.page_move)),
            ("film-geteilt", lambda: self.clips("film-geteilt", 8, self.split_move)),
            ("film-spaces", self.spaces),
            ("film-vault", self.vault_move),
        ]
        self.step("seiten-pruefen", self.check)
        for n, f in every:
            if n in self.motifs or "alltag-film" in self.motifs:
                self.step(n, f)


website.Website, website.ALL = Film, ALL
if __name__ == "__main__":
    sys.exit(website.main())
