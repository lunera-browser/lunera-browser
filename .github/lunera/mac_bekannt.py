#!/usr/bin/env python3
"""Standbilder und Spaces-Clip fuer lunera.lu mit den bekannten Websites aus dem Trailer (mac_film.py), je hell und dunkel.
Neben mac_film.py, alltag.py und website.py legen, Aufruf wie dort: --lang en --scheme light|dark --motive bekannt
Ergebnis wie bei alltag.py: start, tabs-seitlich, tabs-oben, kacheln, vault (je auch -hoch), geteilt, klein-werbung, klein-schlaf, klein-umzug, ton-<farbe>, dazu die Clips spaces-wechsel, tabs-seitlich, tabs-oben, kacheln, farbe-wechsel, vault-wechsel.
Nichts angemeldet, nichts abgeschickt. Jede Aufnahme zeigt eine andere Alltagsseite, NASA kommt nicht vor (BIG, LEISTE, LISTE-0.9.4.md)."""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mac_film  # noqa: E402
import website  # noqa: E402

Film, SITE = mac_film.Film, mac_film.alltag.SITE
SITE.update({"yosemite": "https://www.nps.gov/yose/index.htm", "duolingo": "https://www.duolingo.com/", "met": "https://www.metmuseum.org/", "strava": "https://www.strava.com/", "code": "https://github.com/python/cpython"})
mac_film.PART.update({"yosemite": "www.nps.gov/yose", "duolingo": "www.duolingo.com", "met": "www.metmuseum.org", "strava": "www.strava.com", "code": "github.com/python/cpython"})
mac_film.NAME.update({"yosemite": "Yosemite", "duolingo": "Duolingo", "met": "The Met", "strava": "Strava", "amazon": "Amazon"})
mac_film.TITLE.update({"yosemite": "Yosemite", "duolingo": "Duolingo", "met": "Metropolitan Museum|The Met", "strava": "Strava", "code": "cpython"})
# Gross zeigbar, wenn keine Abfrage darueber liegt; alles andere nur als Tab. LEISTE: offene Tabs in fester Reihenfolge
BIG = ["spotify", "yosemite", "duolingo", "met", "strava", "airbnb", "ikea"]
LEISTE = ["spotify", "yosemite", "duolingo", "airbnb", "bbc", "netflix", "amazon", "code"]
ALL = ["start", "tabs", "farben", "kacheln", "geteilt", "vault", "spaces-wechsel", "klein", "toene", "clip-seite", "clip-oben", "clip-kacheln", "clip-farbe", "clip-vault"]


# Kandidaten fuer abwechslungsreiche Bilder; geprueft wird nur, was ohne Klick erscheint
PROBE = {
    "lego": "https://www.lego.com/en-us", "etsy": "https://www.etsy.com/", "nintendo": "https://www.nintendo.com/us/", "imdb": "https://www.imdb.com/", "ted": "https://www.ted.com/talks",
    "duolingo": "https://www.duolingo.com/", "khan": "https://www.khanacademy.org/", "coursera": "https://www.coursera.org/", "goodreads": "https://www.goodreads.com/", "pinterest": "https://www.pinterest.com/ideas/",
    "unsplash": "https://unsplash.com/", "met": "https://www.metmuseum.org/", "smithsonian": "https://www.smithsonianmag.com/", "strava": "https://www.strava.com/", "airbnb": "https://www.airbnb.com/",
    "ikea": "https://www.ikea.com/us/en/", "spotify": "https://open.spotify.com/", "steam": "https://store.steampowered.com/", "booking": "https://www.booking.com/", "lonelyplanet": "https://www.lonelyplanet.com/",
    "behance": "https://www.behance.net/", "patagonia": "https://www.patagonia.com/home/", "applemusic": "https://music.apple.com/us/new", "eventbrite": "https://www.eventbrite.com/", "yosemite": "https://www.nps.gov/yose/index.htm",
}


class Bekannt(Film):
    zu = set()

    def shot(self, name, **kw):
        self.hidden()
        Film.shot(self, name, **kw)

    def check(self):
        """Laedt jede Seite einmal. Falscher Titel oder Sperre: faellt weg. Abfrage oder Hinweis ueber der Seite: nur als Tab. Es wird nichts angeklickt."""
        r = self.m.run("""
          const g = W().gBrowser, made = args[0].map(([k, u, t]) => [k, t, g.addTab(u, { triggeringPrincipal: SYS })]), out = [];
          for (const [k, t, tab] of made) {
            await loaded(tab, 1500); const b = tab.linkedBrowser, title = b.contentTitle || "";
            out.push([k, new RegExp(t).test(title) && !/\\/sorry\\/|captcha/i.test(b.currentURI.spec), title.slice(0, 80)]);
          }
          for (const [, , tab] of made) g.removeTab(tab, { animate: false });
          return out;
        """, [[k, SITE[k], mac_film.TITLE[k]] for k in dict.fromkeys(BIG + LEISTE)])
        for k, ok, title in r:
            print("   Seite %s: %s (%s)" % (k, "bereit" if ok else "faellt weg", title), flush=True)
            if not ok:
                self.missing.add(k)
        for k in BIG:
            if k in self.missing:
                continue
            try:
                self.open([k])
                time.sleep(8)
                state = self.page("""
                  const hit = n => { for (; n && n.nodeType == 1; n = n.parentElement) { const r = n.getBoundingClientRect(); if (getComputedStyle(n).position == "fixed" && (r.height > innerHeight * .15 || r.height > 40 && /cookie|consent/i.test(n.innerText))) return true; } return false; };
                  if ([.12, .5, .88].some(x => [.35, .6, .8, .95].some(y => document.elementsFromPoint(innerWidth * x, innerHeight * y).some(hit)))) return "Abfrage";
                  const top = [...document.querySelectorAll("body *")].some(e => !e.children.length && /holiday|christmas|december 2[45]|will be closed/i.test(e.textContent) && (q => q.width > 0 && q.top >= 0 && q.top < innerHeight * .3)(e.getBoundingClientRect()));
                  return top ? "Hinweis oben" : "frei";""")
            except Exception as e:
                state = "nicht pruefbar: %s" % str(e)[:120]
            print("   %s: %s" % (k, state), flush=True)
            if state != "frei":
                self.zu.add(k)

    def tall(self, fn):
        """Hochformat steht nicht mehr auf der Website."""

    def nahbild(self, fn):
        """Fenster gleich gross, Oberflaeche in 3x statt 2x: 960x600 CSS-Pixel auf 2880x1800, damit schmale Ausschnitte genug Pixel haben."""
        normal = lambda: self.m.run('Services.prefs.clearUserPref("layout.css.devPixelsPerPx"); await sleep(1500); W().resizeTo(args[0], args[1]); await sleep(1500); return 1;', website.W, website.H)
        self.m.run('Services.prefs.setStringPref("layout.css.devPixelsPerPx", "3.0"); await sleep(2500); return 1;')
        try:
            self.m.run("const w = W(); if (w.outerWidth != 960 || w.outerHeight != 600) { w.resizeTo(960, 600); await sleep(1500); } return 1;")
            r = self.m.run("const w = W(); return [w.devicePixelRatio, w.outerWidth, w.outerHeight, w.innerWidth];")
            win = self.main_window()
            print("      Nahbild: %s, Fenster %s" % (r, win and (win["w"], win["h"])), flush=True)
            print("      Seitenleiste: %s" % self.m.run("return [...W().document.querySelectorAll('#sidebar-main, #tabbrowser-tabs')].map(e => [e.id, Math.round(e.getBoundingClientRect().width)]);"), flush=True)
            if r[0] != 3 or not win or (win["w"], win["h"]) != (website.W, website.H):
                print("      Nahbild geht nicht, Aufnahme wie sonst in 2x", flush=True)
                normal()
            fn()
        finally:
            normal()

    def gross(self, *keys):
        return next((k for k in keys if k not in self.missing and k not in self.zu), None)

    def media(self):
        home, travel, art = self.gross("ikea", "strava", "met"), self.gross("yosemite", "met", "strava"), self.gross("spotify", "duolingo", "airbnb", "met", "strava")
        ok = lambda front, *rest: list(dict.fromkeys([front or self.gross(*BIG)] + [k for k in rest if k not in self.missing]))
        mac_film.SPACES = [("Home", "home", ok(home, "ikea", "code", "bbc", "amazon")), ("Travel", "travel", ok(travel, "airbnb")), ("Media", "art", ok(art, "netflix"))]
        print("   Spaces: %s" % mac_film.SPACES, flush=True)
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
        k = self.gross(*keys) or self.gross(*BIG)
        if not k:
            raise RuntimeError("Keine Seite ohne Abfrage")
        self.base(k)
        return k

    def base(self, key):
        """Die offenen Tabs in fester Reihenfolge, die gezeigte Seite vorn."""
        tabs = [k for k in LEISTE if k not in self.missing]
        self.open(tabs if key in tabs else [key] + tabs)
        self.ready(key)

    def shortcuts(self):
        self.m.run("Services.prefs.setStringPref('lumen.newtab.tiles', JSON.stringify(args[0])); return 1;", [
            {"url": SITE[k], "title": mac_film.NAME[k]} for k in [x for x in ("spotify", "duolingo", "airbnb", "code", "amazon") if x not in self.missing][:4]])

    def start_tab(self):
        """Startseite vorn; erst beim zweiten Oeffnen zeigen die Verknuepfungen sicher ihre Logos."""
        for _ in range(2):
            self.newtab()
            time.sleep(8)
            if not _:
                self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")

    def tones(self):
        """Dieselbe Startseite in jedem Farbton, den die Einstellungen anbieten: ton-<farbe>."""
        self.shortcuts()
        self.first("spotify", "duolingo")
        keys = self.m.run("""
          const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
          g.selectedTab = t; await loaded(t, 3000);
          const k = [...new Set([...settingsDoc().querySelectorAll(".tint-card[data-k]")].map(e => e.dataset.k))].filter(k => !["farben", "eigene"].includes(k));
          g.removeTab(t); await sleep(500); return k;
        """)
        print("   Farbtoene: %s" % ", ".join(keys), flush=True)
        if len(keys) < 11:
            raise RuntimeError("Nur %d Farbtoene gefunden" % len(keys))
        self.start_tab()
        try:
            for k in keys:
                self.m.run("Services.prefs.setStringPref('lumen.design.tint', args[0]); await sleep(700); W().gBrowser.reload(); await sleep(3500); W().gURLBar.blur(); return 1;", k)
                self.shot("ton-" + k)
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

    def begin(self):
        """Startseite vorn, die bekannten Seiten als Tabs in der Leiste."""
        self.shortcuts()
        self.first("spotify", "duolingo")
        self.start_tab()
        self.shot("start")
        self.tall(lambda: self.shot("start-hoch"))

    def colors(self):
        """Einstellungen Aussehen, die bekannten Seiten als Tabs daneben."""
        self.first("spotify", "duolingo")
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
        k = self.first("spotify", "duolingo")
        both = lambda n, k: (self.reset(k), self.shot(n))
        both("tabs-seitlich", k)
        self.nah("tabs-seitlich" + self.suffix, {"x": 2, "y": 148, "w": 268, "h": 258})
        # Nur die Leiste: endet genau dort, wo die Webseite beginnt
        b = self.m.run("const w = W(), r = w.gBrowser.selectedBrowser.getBoundingClientRect(); return { top: Math.floor(r.top), w: w.innerWidth };")
        print("      Leiste: %s" % b, flush=True)
        if not 24 <= b["top"] <= 90:
            raise RuntimeError("Leiste nicht gefunden: %s" % b)
        self.nah("leiste" + self.suffix, {"x": b["w"] - 334, "y": 0, "w": 334, "h": b["top"]}, rand=0)
        self.nah("leiste-ganz" + self.suffix, {"x": 0, "y": 0, "w": b["w"], "h": b["top"]}, rand=0)
        try:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            both("tabs-oben", self.first("duolingo", "strava", "yosemite"))
        finally:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')

    def tiles(self):
        k = self.first("duolingo", "spotify")
        self.reset(k)
        self.shot("kacheln")
        self.tall(lambda: (self.reset(k), self.shot("kacheln-hoch")))

    def split(self):
        k = self.first("spotify", "duolingo")
        if "code" in self.missing:
            raise RuntimeError("GitHub-Seite nicht zeigbar")
        self.m.run("""
          const g = W().gBrowser, [a, b] = args.map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
          g.addTabSplitView([a, b], { insertBefore: a }); g.selectedTab = a; await sleep(3500); return 1;
        """, mac_film.PART[k], mac_film.PART["code"])
        try:
            self.shot("geteilt")
        finally:
            self.m.run("for (const v of [...W().gBrowser.splitViews]) v.unsplitTabs(); await sleep(800); return 1;")

    def vault_tab(self):
        """Lunera Vault oeffnen, in der Farbe des Browsers. Demo-Eintraege nur im Arbeitsspeicher (website.vault)."""
        self.vault()
        self.first("spotify", "duolingo")
        self.m.run("""
          const w = W(), p = w.WebExtensionPolicy.getByID("lock@lumen.browser");
          const t = w.gBrowser.addTab(p.getURL("app/index.html"), { triggeringPrincipal: p.extension.principal });
          w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        tint = self.m.run('return Services.prefs.getStringPref("lumen.design.tint", "");')
        self.content()
        try:
            self.m.cmd("WebDriver:ExecuteAsyncScript", {"script": """
              const done = arguments[arguments.length - 1];
              browser.storage.local.set({ prefs: { style: "flat", tint: arguments[0], lang: "en" } }).then(() => { location.reload(); done(1); }, e => done(String(e)));""", "args": [tint]})
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        time.sleep(2.5)
        self.page("return document.querySelectorAll('[data-item]').length >= 6;")
        if not self.page("return /lunera\\s*vault/i.test(document.body.innerText + ' ' + (document.querySelector('svg.wordmark')?.getAttribute('aria-label') || ''));", 10):
            raise RuntimeError("Alter Name im Bild")

    def lock(self):
        """Lunera Vault mit offenem Eintrag, ganzes Fenster."""
        self.vault_tab()
        self.page("const e = document.querySelector('[data-item]'); e?.click(); return !!e;")
        done = "document.activeElement?.blur(); return document.querySelectorAll('[data-item]').length >= 6 && !!document.querySelector('.detail .totp');"
        self.page(done)
        self.shot("vault")
        self.tall(lambda: self.shot("vault-hoch"))

    def clip(self, name, seconds, act):
        name = "spaces-wechsel" if name == "film-spaces" else name
        Film.clip(self, name, seconds, act)

    def pick(self, *keys):
        """Die ersten zwei zeigbaren Seiten geladen, die erste vorn, alle Tabs offen."""
        keys = [k for k in keys if k not in self.missing and k not in self.zu][:2]
        if len(keys) < 2:
            raise RuntimeError("Zu wenige Seiten ohne Abfrage: %s" % keys)
        print("   Seiten: %s" % keys, flush=True)
        tabs = [k for k in LEISTE if k not in self.missing]
        self.open([k for k in keys if k not in tabs] + tabs)
        for k in keys[::-1]:
            self.ready(k)
        return [mac_film.PART[k] for k in keys]

    def move_side(self):
        """Tabs an der Seite: vorn die Startseite, dann zwei Seiten, zurueck zur Startseite."""
        self.shortcuts()
        parts = self.pick("yosemite", "spotify", "met")
        self.start_tab()
        self.clip("tabs-seitlich", 7, lambda: self.m.run("""
          const w = W(), g = w.gBrowser, home = g.visibleTabs.find(t => t.linkedBrowser.currentURI.spec == w.BROWSER_NEW_TAB_URL);
          if (!home) throw new Error("Startseite fehlt");
          const tabs = args[0].slice(0, 2).map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
          g.selectedTab = home; await sleep(1500); for (const t of [...tabs, home]) { g.selectedTab = t; await sleep(1700); } return 1;
        """, parts))

    def move_top(self):
        """Tabs oben: zweite Seite und wieder zurueck."""
        parts = self.pick("duolingo", "met", "strava", "yosemite")
        try:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            self.clip("tabs-oben", 7, lambda: self.m.run("""
              const w = W(), g = w.gBrowser, [a, b] = args[0].slice(0, 2).map(p => g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(p)));
              await sleep(1200); g.selectedTab = b; await sleep(2600);
              g.selectedTab = a; await sleep(2600); return 1;
            """, parts))
        finally:
            self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')

    def move_pin(self):
        """Einen Tab anpinnen: er wird zur Kachel, danach wieder loesen."""
        parts = self.pick("duolingo", "spotify", "yosemite")
        self.clip("kacheln", 7, lambda: self.m.run("""
          const g = W().gBrowser, t = g.visibleTabs.find(t => !t.pinned && t.linkedBrowser.currentURI.spec.includes(args[0]));
          await sleep(1500); g.pinTab(t); await sleep(3300); g.unpinTab(t); g.moveTabTo(t, { tabIndex: g.pinnedTabCount }); await sleep(1300); return 1;
        """, parts[0]))

    def survey(self):
        """Seitenprobe: jeden Kandidaten einmal laden und zeigen, wie er ohne Klick aussieht. seitenprobe.json nennt Titel, Adresse und Abfragen."""
        out = {}
        for k, u in PROBE.items():
            try:
                self.m.run("const g = W().gBrowser, t = g.addTab(args[0], { triggeringPrincipal: SYS }); g.selectedTab = t; await loaded(t, 9000); return 1;", u)
                out[k] = self.page("""
                  const hit = n => { for (; n && n.nodeType == 1; n = n.parentElement) { const c = getComputedStyle(n), r = n.getBoundingClientRect(); if ((c.position == "fixed" || n.localName == "dialog") && r.height > innerHeight * .12 && r.top > 90) return (n.innerText || n.localName).trim().slice(0, 120) || n.localName; } return null; };
                  const v = [...document.images].filter(i => { const r = i.getBoundingClientRect(); return r.width > 40 && r.height > 40 && r.bottom > 0 && r.top < innerHeight; }), t = document.body?.innerText || "";
                  return { titel: document.title.slice(0, 100), adresse: location.href.split("?")[0], darueber: [...new Set([.15, .5, .85].flatMap(x => [.35, .6, .8, .95].map(y => document.elementsFromPoint(innerWidth * x, innerHeight * y).map(hit).find(Boolean))).filter(Boolean))],
                    sperre: /captcha|verify you are human|access denied|unusual traffic|just a moment|robot/i.test(document.title + t.slice(0, 1500)), bilder: v.filter(i => i.complete && i.naturalWidth).length + "/" + v.length, zeichen: t.length };""")
                Film.shot(self, "seite-" + k)
            except Exception as e:
                out[k] = {"fehler": str(e)[:200]}
            print("   %s: %s" % (k, json.dumps(out[k], ensure_ascii=False)), flush=True)
            self.m.run("const g = W().gBrowser; if (g.tabs.length > 1) g.removeCurrentTab(); await sleep(400); return 1;")
        with open(os.path.join(self.out, "seitenprobe.json"), "w", encoding="utf-8") as f:
            json.dump(out, f, ensure_ascii=False, indent=1)

    def move_tone(self):
        """Startseite wechselt die Farbe: vier Farben, am Ende wieder die Werkseinstellung."""
        self.shortcuts()
        self.first("spotify", "duolingo")
        self.start_tab()
        start = self.m.run('return Services.prefs.getDefaultBranch("").getStringPref("lumen.design.tint");')
        tour = [k for k in ("wald", "rubin", "violett", "ozean") if k != start][:3] + [start]
        try:
            self.clip("farbe-wechsel", 8, lambda: self.m.run("""
              const set = k => Services.prefs.setStringPref("lumen.design.tint", k); W().gURLBar.blur(); await sleep(1500);
              for (const k of args[0]) { set(k); await sleep(1500); } return 1;
            """, tour))
        finally:
            self.m.run("Services.prefs.clearUserPref('lumen.design.tint'); await sleep(700); return 1;")

    def move_vault(self):
        """Lunera Vault: drei Eintraege nacheinander oeffnen, zurueck zum ersten. Passwoerter bleiben verdeckt, keine fremde Anmeldeseite."""
        self.vault_tab()

        def act():
            for i in (0, 1, 2, 0):
                self.page("const e = document.querySelectorAll('[data-item]')[%d]; e?.click(); document.activeElement?.blur(); return !!e;" % i)
                time.sleep(1.6)
        self.clip("vault-wechsel", 8, act)

    def small(self):
        """Einstellungen fuer kleine Ausschnitte: Werbeblocker, schlafende Tabs und Umzug (nur die Zeile, keine fremden Logos), Werkseinstellung, nichts wird umgestellt.
        Die Lage der Zeilen (CSS-Pixel im Fenster) steht in ausschnitte-<hell|dunkel>-en.json, geschnitten wird spaeter am PC."""
        self.m.run("""
          const g = W().gBrowser, t = g.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
          g.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        boxes = {}
        try:
            for name, nav, rows in (("klein-werbung", "Ads and trackers", ["Block ads"]), ("klein-schlaf", "Controls", ["Save memory", "Sleep after"]),
                                    ("klein-umzug", "Data", ["Import from another browser"])):
                self.m.run("""
                  const n = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => e.textContent.trim() == args[0]);
                  if (!n) throw new Error("Bereich fehlt: " + args[0]);
                  n.click(); await sleep(1500); return 1;
                """, nav)
                boxes[name] = self.m.run("""
                  const w = W(), d = settingsDoc(), all = [...d.querySelectorAll(".srow")];
                  const rs = args[0].map(x => { const r = all.find(e => e.getClientRects().length && e.querySelector("b")?.textContent.trim() == x); if (!r && x == args[0][0]) throw new Error("Zeile fehlt: " + x); return r; }).filter(Boolean);
                  rs[0].scrollIntoView({ block: "center", behavior: "instant" }); await sleep(800);
                  const b = w.gBrowser.selectedBrowser.getBoundingClientRect(), q = rs.map(r => r.getBoundingClientRect());
                  const y = Math.min(...q.map(r => r.top)), u = Math.max(...q.map(r => r.bottom));
                  return { x: b.left + q[0].left, y: b.top + y, w: q[0].width, h: u - y, text: rs.map(r => r.innerText) };
                """, rows)
                self.shot(name)
                self.nah(name + self.suffix, boxes[name])
        finally:
            with open(os.path.join(self.out, "ausschnitte%s.json" % self.suffix), "w", encoding="utf-8") as f:
                json.dump(boxes, f, ensure_ascii=False, indent=1)
            self.m.run('const g = W().gBrowser, t = g.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html")); if (t) g.removeTab(t); return 1;')

    def scenes(self):
        if "seitenprobe" in self.motifs:
            self.step("seitenprobe", self.survey)
            if not set(self.motifs) - {"seitenprobe", "nurhell"}:
                return
        self.step("seiten-pruefen", self.check)
        for n, f in (("start", self.begin), ("tabs", self.tabs), ("farben", self.colors), ("kacheln", self.tiles), ("geteilt", self.split), ("vault", self.lock), ("spaces-wechsel", lambda: self.nahbild(self.media)),
                     ("klein", self.small), ("toene", self.tones), ("clip-seite", self.move_side), ("clip-oben", self.move_top), ("clip-kacheln", lambda: self.nahbild(self.move_pin)),
                     ("clip-farbe", self.move_tone), ("clip-vault", self.move_vault)):
            if n in self.motifs or "bekannt" in self.motifs:
                self.step(n, f)


website.Website, website.ALL = Bekannt, ALL
if __name__ == "__main__":
    sys.exit(website.main())
