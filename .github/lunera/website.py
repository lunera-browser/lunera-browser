#!/usr/bin/env python3
"""Motive und Clips fuer lunera.lu: <motiv>-<hell|dunkel>-<en|de>.png und .mp4, alles mit Demo-Profil und eigenen Seiten."""
import argparse
import os
import shutil
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from demo_site import LOGIN, Site  # noqa: E402
import einzelbild
import farbton  # noqa: E402
from screenshots import H, MAC, OHNE, W, Shooter  # noqa: E402

ALL = ["start", "seite", "oben", "spaces", "lock", "farben", "spaces-wechsel", "tabs-lage", "lock-ausfuellen"]
SPACES = {
    "en": [("Reading", "book"), ("Travel", "travel"), ("Work", "work")],
    "de": [("Lesen", "book"), ("Reisen", "travel"), ("Arbeit", "work")],
}
REAL = {
    "en": {"aurora": "en.wikipedia.org/wiki/Aurora", "light": "en.wikipedia.org/wiki/Lighthouse", "lisbon": "en.wikivoyage.org/wiki/Lisbon", "bread": "en.wikibooks.org/wiki/Cookbook:Bread",
           "train": "en.wikipedia.org/wiki/Sleeper_train", "python": "docs.python.org/3/tutorial/"},
    "de": {"aurora": "de.wikipedia.org/wiki/Polarlicht", "light": "de.wikipedia.org/wiki/Leuchtturm", "lisbon": "de.wikivoyage.org/wiki/Lissabon", "bread": "de.wikibooks.org/wiki/Kochbuch",
           "train": "de.wikipedia.org/wiki/Nachtzug", "python": "docs.python.org/de/3/tutorial/"},
}
BOTH = {"map": "www.openstreetmap.org/#map=14/38.7139/-9.1394", "books": "www.gutenberg.org/", "photos": "commons.wikimedia.org/wiki/Commons:Featured_pictures",
        "data": "www.wikidata.org/wiki/Wikidata:Main_Page"}
TABS = ["aurora", "lisbon", "bread", "map", "books"]
SPACE_TABS = [["light", "books", "bread", "photos"], ["lisbon", "map", "train"], ["python", "data"]]
MAIL, WORK = "alex@example.com", "alex.work@example.com"
# Name, Seite, Benutzername, Zwei-Faktor-Code, Favorit, geaendert
VAULT = [("Amazon", "www.amazon.com", MAIL, True, True, "2026-11-18T18:42:00Z"), ("Netflix", "www.netflix.com", MAIL, False, False, "2026-09-05T19:15:00Z"),
         ("Spotify", "open.spotify.com", MAIL, False, True, "2026-10-21T07:50:00Z"), ("PayPal", "www.paypal.com", MAIL, True, False, "2026-12-03T12:08:00Z"),
         ("Booking.com", "www.booking.com", MAIL, False, False, "2026-08-14T20:31:00Z"), ("DHL", "www.dhl.de", MAIL, False, False, "2026-11-27T09:24:00Z"),
         ("Zoom", "zoom.us", WORK, True, False, "2026-10-08T08:12:00Z")]
LIBRARY = {"en": ("Demo", LOGIN, MAIL), "de": ("Demo", LOGIN, MAIL)}
NOTE = {"en": "Personal account", "de": "Privates Konto"}


ABOVE_SWIFT = r"""
import CoreGraphics
let pid = Int32(CommandLine.arguments[1])!
let own = CGWindowID(CommandLine.arguments[2])!
let list = CGWindowListCopyWindowInfo([.optionOnScreenAboveWindow, .excludeDesktopElements], own) as? [[String: Any]] ?? []
for w in list where (w[kCGWindowOwnerPID as String] as? Int32) != pid {
  let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
  if (w[kCGWindowAlpha as String] as? Double ?? 1) == 0 || (b["Y"] ?? 0) + (b["Height"] ?? 0) <= 40 { continue }
  print(w[kCGWindowOwnerName as String] as? String ?? "?", w[kCGWindowLayer as String] as? Int ?? 0, b)
}
"""


class Website(Shooter):
    def __init__(self, args):
        self.site = Site(args.lang, os.path.join(os.path.abspath(args.work), "..", "site-%s-%s" % (args.lang, args.scheme)))
        self.extra_prefs = {"ui.prefersReducedMotion": 0, "intl.accept_languages": "de,en" if args.lang == "de" else "en"}
        super().__init__(args)
        self.suffix = "-%s-%s" % ("dunkel" if args.scheme == "dark" else "hell", args.lang)

    def start(self):
        super().start()
        self.m.run("""
          Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,");
          return 1;
        """, self.site.ca)
        self.ton = farbton.anwenden(self.m)
        extra = os.path.join(os.path.dirname(os.path.abspath(__file__)), "nachtrag.css")
        if os.path.exists(extra):
            with open(extra, encoding="utf-8") as f:
                self.m.run("""
                  const sss = Cc["@mozilla.org/content/style-sheet-service;1"].getService(Ci.nsIStyleSheetService);
                  sss.loadAndRegisterSheet(Services.io.newURI("data:text/css," + encodeURIComponent(args[0])), sss.AUTHOR_SHEET); await sleep(500); return 1;
                """, f.read())

    def covered(self, win):
        """Fremde Fenster ueber dem Browser, zum Beispiel Systemmeldungen (Dock und Mauszeiger zaehlen nicht)."""
        tool = os.path.abspath(os.path.join(self.work, "..", "above"))
        if not os.path.exists(tool):
            with open(tool + ".swift", "w") as f:
                f.write(ABOVE_SWIFT)
            subprocess.run(["swiftc", tool + ".swift", "-o", tool], check=True)
        r = subprocess.run([tool, str(self.proc.pid), str(win["id"])], capture_output=True, text=True)
        return [x for x in r.stdout.splitlines() if not x.startswith(("Dock ", "Window Server ", "Notification Cent", "screencapture "))]

    def main_window(self):
        return next((w for w in self.windows() if w["layer"] == 0 and w["w"] >= 600 and w["h"] >= 400), None)

    def shot(self, name, **kw):
        print("  ", name + self.suffix, flush=True)
        self.front()
        self.m.run("""
          for (const w of Services.wm.getEnumerator("navigator:browser")) w.document.documentElement.removeAttribute("remotecontrol");
          await sleep(500); return 1;
        """)
        win = self.main_window()
        if win:
            subprocess.run(["screencapture", "-x", "-o", "-l", str(win["id"]), os.path.join(self.out, name + self.suffix + ".png")])
        else:
            self.render(name + self.suffix)

    def probe(self):
        """Erstes Bild: richtige Groesse und echter Inhalt, sonst Abbruch."""
        self.newtab()
        Website.front(self)
        self.render("probe" + self.suffix)
        r = self.m.run("""
          const w = W(), b = await w.createImageBitmap(new w.Blob([await IOUtils.read(args[0])], { type: "image/png" }));
          const c = new w.OffscreenCanvas(b.width, b.height), x = c.getContext("2d"); x.drawImage(b, 0, 0);
          const d = x.getImageData(0, 0, b.width, b.height).data, s = new Set();
          for (let i = 0; i < d.length; i += 404) s.add((d[i] >> 3 << 10) | (d[i + 1] >> 3 << 5) | (d[i + 2] >> 3));
          return [b.width, b.height, s.size];
        """, os.path.join(self.out, "render-2x", "probe" + self.suffix + ".png"))
        print("   Probebild %dx%d, %d Farben" % tuple(r), flush=True)
        if r[:2] != [2 * W, 2 * H] or r[2] < 8:
            raise SystemExit("Probebild unbrauchbar: %s" % r)

    def screen(self, name):
        """Ganzer Bildschirm. Offene Systemabfragen bleiben unberuehrt und stehen als "darueber" im Protokoll."""
        print("  ", name + self.suffix, "(ganzer Bildschirm)", flush=True)
        self.front()
        self.m.run("""
          for (const w of Services.wm.getEnumerator("navigator:browser")) w.document.documentElement.removeAttribute("remotecontrol");
          await sleep(500); return 1;
        """)
        if OHNE:
            self.render(name + self.suffix)
        if OHNE or not self.main_window():
            return
        subprocess.run(["osascript", "-e", 'tell application "System Events" to set frontmost of (first process whose unix id is %d) to true' % self.proc.pid], timeout=30)
        time.sleep(2)
        above = self.covered(self.main_window())
        if above:
            print("      darueber: %s" % "; ".join(above), flush=True)
        subprocess.run(["screencapture", "-x", "-m", os.path.join(self.out, name + self.suffix + ".png")])

    def fullscreens(self):
        def full(on):
            self.front()
            if self.main_window():
                subprocess.run(["osascript", "-e", 'tell application "System Events" to keystroke "f" using {command down, control down}'], timeout=30)
            else:
                self.m.run("W().fullScreen = args[0]; return 1;", on)
            time.sleep(6)
            r = self.m.run("return [W().fullScreen, W().outerWidth, W().screen.width];")
            print("      Vollbild %s" % r, flush=True)
            if on and self.main_window() and not (r[0] and r[1] == r[2]):
                raise RuntimeError("Vollbild nicht aktiv: %s" % r)
        self.open(TABS)
        self.screen("schreibtisch")
        full(True)
        self.screen("vollbild-seite")
        self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
        self.screen("vollbild-oben")
        self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')
        self.spaces()
        self.m.run("W().gLumenSpaces.switchTo(W().__demoSpaces[1], { animate: false }); await sleep(3000); return 1;")
        self.screen("vollbild-spaces")
        self.newtab()
        self.screen("vollbild-start")
        full(False)

    def url(self, name):
        u = "https://" + (REAL[self.a.lang].get(name) or BOTH.get(name) or name + "/")
        if "wiki" in u:
            u += "?banner=none&vectornightmode=%d" % (self.a.scheme == "dark")
        return u

    def open(self, names, select=0):
        self.m.run("""
          const w = W(); const old = [...w.gBrowser.tabs].filter(t => !t.pinned); const made = [];
          for (const u of args[0]) made.push(w.gBrowser.addTab(u, { triggeringPrincipal: SYS }));
          for (const t of made) await loaded(t, 0);
          w.gBrowser.selectedTab = made[args[1]]; await sleep(500);
          for (const t of old) w.gBrowser.removeTab(t, { animate: false });
          await loaded(made[args[1]], 2500);
          return 1;
        """, [self.url(n) for n in names], select)
        self.tidy()

    def tidy(self):
        """Prueft, ob alle Seiten da sind, und entfernt die Zusaetze ?banner und ?vectornightmode aus der Adresse."""
        self.m.run("""
          const w = W(); const tabs = [...w.gBrowser.tabs].filter(t => /^http/.test(t.linkedBrowser.currentURI.spec));
          const bad = tabs.filter(t => !t.linkedBrowser.contentTitle || /^about:/.test(t.linkedBrowser.documentURI?.spec || ""));
          if (bad.length) throw new Error("Seite nicht geladen: " + bad.map(t => t.linkedBrowser.currentURI.spec).join(", "));
          return 1;
        """)
        m = self.m
        val = lambda v: v.get("value") if isinstance(v, dict) and "value" in v else v
        m.cmd("Marionette:SetContext", {"value": "content"})
        try:
            for h in val(m.cmd("WebDriver:GetWindowHandles")):
                m.cmd("WebDriver:SwitchToWindow", {"handle": h, "focus": False})
                m.cmd("WebDriver:ExecuteScript", {"script": """
                  if (!location.search.includes("banner=none")) return;
                  document.querySelector("#vector-appearance-pinned-container .vector-pinnable-header-unpin-button")?.click();
                  for (const e of document.querySelectorAll(".mw-pulsating-dot, #siteNotice, #centralNotice")) e.remove();
                  for (const e of document.querySelectorAll("tr")) if (!e.querySelector("tr") && /Social Media/.test(e.textContent)) e.remove();
                  document.documentElement.classList.replace("vector-feature-limited-width-clientpref-1", "vector-feature-limited-width-clientpref-0");
                  document.activeElement?.blur();
                  history.replaceState(null, "", location.pathname);
                """, "args": []})
        finally:
            m.cmd("Marionette:SetContext", {"value": "chrome"})
        time.sleep(0.6)

    def newtab(self):
        self.m.run("""
          const w = W(); const t = w.gBrowser.addTab(w.BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS });
          w.gBrowser.selectedTab = t; await loaded(t, 2500);
          w.gURLBar.blur(); t.linkedBrowser.focus(); await sleep(500); return 1;
        """)

    def vault(self, extra=()):
        """Demo-Eintraege im Arbeitsspeicher: Zufallsschluessel, keine Datei, kein Master-Passwort."""
        self.m.run("""
          const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");
          const w = W(), c = w.crypto, b64 = b => w.btoa(String.fromCharCode(...new Uint8Array(b)));
          const raw = c.getRandomValues(new w.Uint8Array(32));
          const key = await c.subtle.importKey("raw", raw, "AES-GCM", false, ["encrypt"]);
          const seal = async o => {
            const iv = c.getRandomValues(new w.Uint8Array(12));
            const plain = w.Uint8Array.from(new TextEncoder().encode(JSON.stringify(o)));
            return "v1." + b64(iv) + "." + b64(await c.subtle.encrypt({ name: "AES-GCM", iv }, key, plain));
          };
          const items = {}; let n = 0;
          for (const [name, host, username, code, favorite, date] of args[0]) {
            const password = b64(c.getRandomValues(new w.Uint8Array(15)));
            items["demo" + n] = { updatedAt: date || "2026-11-02T17:20:00Z", data: await seal({
              name, url: "https://" + host, username, password, totp: code ? [...c.getRandomValues(new w.Uint8Array(32))].map(v => "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"[v % 32]).join("") : "", notes: n ? "" : args[1], favorite: !!favorite, group: "", order: n }) };
            n++;
          }
          const session = { local: true, token: "demo", user: { username: "Alex", role: "admin" }, key: b64(raw),
            meta: { salt: "demo", iterations: 600000, protectedKey: "demo" } };
          A.handoff = () => JSON.parse(JSON.stringify(session));
          A.refresh = async () => {};
          const read = A.readShared.bind(A);
          A.readShared = async () => ({ ...(await read().catch(() => ({}))), localVault: { users: { Alex: { items } } } });
          Services.obs.notifyObservers(null, A.TOPIC);
          await sleep(1500); return 1;
        """, [*VAULT, *extra], NOTE[self.a.lang])

    def lock_views(self):
        """Generator, Eintrag mit Zwei-Faktor-Code und Sperrzeit in Lunera Lock."""
        self.vault()
        self.open(TABS[:3])
        self.m.run("""
          const w = W(); const p = w.WebExtensionPolicy.getByID("lock@lumen.browser");
          const t = w.gBrowser.addTab(p.getURL("app/index.html"), { triggeringPrincipal: p.extension.principal });
          w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
        """)
        def js(script, *args):
            v = self.m.cmd("WebDriver:ExecuteScript", {"script": script, "args": list(args)})
            return v.get("value") if isinstance(v, dict) and "value" in v else v
        def wait(script, what, tries=80):
            for _ in range(tries):
                v = js(script)
                if v:
                    return v
                time.sleep(0.5)
            raise RuntimeError("Lunera Lock: %s fehlt" % what)
        def take(name, script, what):
            self.content()
            try:
                print("      %s: %s" % (name, wait(script, what)), flush=True)
                js("document.activeElement?.blur()")
                time.sleep(0.6)
            finally:
                self.m.cmd("Marionette:SetContext", {"value": "chrome"})
            self.shot(name)
        self.content()
        try:
            self.m.cmd("WebDriver:ExecuteAsyncScript", {"script": """
              const done = arguments[arguments.length - 1];
              browser.storage.local.set({ prefs: { style: "flat", tint: "sturm", lang: arguments[0] } }).then(() => { location.reload(); done(1); }, e => done(String(e)));
            """, "args": [self.a.lang]})
            time.sleep(2.5)
            wait("const e = document.querySelector('[data-item]'); e?.click(); return !!e;", "Eintrag")
        finally:
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        take("lock-tresor", "return document.querySelectorAll('[data-item]').length >= 6 && document.querySelector('.detail .totp') && 'Eintraege da';", "Tresor")
        self.m.run("W().resizeTo(720, 900); await sleep(2500); return 1;")
        try:
            self.content()
            js("const b = [...document.querySelectorAll('.detail button')].find(e => { const r = e.getBoundingClientRect(); return r.width && r.left < innerWidth / 4 && r.top < innerHeight / 4; }); b?.click();")
            self.m.cmd("Marionette:SetContext", {"value": "chrome"})
            take("lock-tresor-hoch", "const e = [...document.querySelectorAll('[data-item]')].filter(x => x.getBoundingClientRect().width); return e.length >= 6 && e.length + ' Eintraege';", "Tresor-Liste")
        finally:
            self.m.run("W().resizeTo(args[0], args[1]); await sleep(2000); return 1;", W, H)
        self.content()
        js("document.querySelectorAll('.nav .nav-item')[2].click()")
        self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        take("lock-code", """
          const t = document.body.innerText.match(/\\b\\d{3}\\s\\d{3}\\b/g) || [];
          return new Date().getSeconds() % 30 < 12 && t.length >= 2 && t.length + " Codes";
        """, "Zwei-Faktor-Code")
        self.content()
        js("document.querySelectorAll('.nav .nav-item')[3].click()")
        self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        take("lock-generator", "const t = document.querySelector('.gen-out .pw')?.textContent; return t && 'Passwort mit ' + t.length + ' Zeichen';", "Passwort")
        self.content()
        js("[...document.querySelectorAll('.nav .nav-item')].pop().click()")
        self.m.cmd("Marionette:SetContext", {"value": "chrome"})
        self.m.run("W().ZoomManager.setZoomForBrowser(W().gBrowser.selectedBrowser, 1.3); await sleep(1500); return 1;")
        take("lock-sperre", """
          const e = [...document.querySelectorAll(".set-row select")].find(x => [...x.options].map(o => o.value).join() === "1,5,15,30,60,0");
          if (!e) return null; e.closest(".set-card").scrollIntoView({ block: "end", behavior: "instant" });
          const r = e.getBoundingClientRect(); const n = e.closest(".set-card").nextElementSibling;
          return r.top > 0 && r.bottom < innerHeight && (!n || n.getBoundingClientRect().top >= innerHeight - 40) && "Auswahl steht auf " + e.selectedOptions[0].textContent;
        """, "Sperrzeit")

    def spaces(self):
        self.m.run("""
          const w = W(), S = w.gLumenSpaces; const ids = [];
          for (const [name, icon] of args[0]) { ids.push(S.create(name, { icon }).id); await sleep(30); }
          const old = [...w.gBrowser.tabs];
          for (const [i, hosts] of args[1].entries()) {
            S.switchTo(ids[i], { animate: false }); await sleep(500);
            const blank = [...w.gBrowser.tabs].filter(t => !t.hidden && !old.includes(t));
            const made = hosts.map(u => w.gBrowser.addTab(u, { triggeringPrincipal: SYS }));
            for (const t of made) await loaded(t, 0);
            w.gBrowser.selectedTab = made[0]; await sleep(300);
            for (const t of blank) w.gBrowser.removeTab(t, { animate: false });
          }
          for (const t of old) if (t.isConnected) w.gBrowser.removeTab(t, { animate: false });
          S.switchTo(ids[0], { animate: false }); await sleep(2000);
          w.__demoSpaces = ids; return 1;
        """, SPACES[self.a.lang], [[self.url(n) for n in row] for row in SPACE_TABS])
        self.tidy()

    def content(self):
        """Marionette auf den sichtbaren Tab richten (der erste Tab ist da schon geschlossen)."""
        m = self.m
        val = lambda v: v.get("value") if isinstance(v, dict) and "value" in v else v
        handles = val(m.cmd("WebDriver:GetWindowHandles"))
        m.cmd("Marionette:SetContext", {"value": "content"})
        for h in handles:
            m.cmd("WebDriver:SwitchToWindow", {"handle": h, "focus": False})
            if val(m.cmd("WebDriver:ExecuteScript", {"script": "return document.visibilityState", "args": []})) == "visible":
                return
        raise RuntimeError("Kein sichtbarer Tab")

    # ---------- Clips ----------
    def clip(self, name, seconds, act):
        print("  ", name + self.suffix, "(Clip)", flush=True)
        self.m.run('Services.prefs.setIntPref("browser.tabs.remote.tabCacheSize", 12); return 1;')
        act(); act(); time.sleep(3)
        for n in range(4):
            t = self.record(name, seconds, act)
            print("      %.1f s" % t, flush=True)
            if t <= seconds + 0.5:
                return
        raise RuntimeError("Ablauf zu langsam fuer %d s" % seconds)

    def record(self, name, seconds, act):
        self.front()
        win = self.main_window()
        rec = None
        # film-karte rollt in der Website selbst, das laeuft nicht nach der angehaltenen Uhr
        if win and not name.startswith("film-karte"):
            t = einzelbild.aufnehmen(self, win, name, seconds, act)
            if t is not None:
                return t
        if win:
            os.makedirs(os.path.join(self.out, "roh"), exist_ok=True)
            mov = os.path.join(self.out, "roh", "%s%s.%d.mov" % (name, self.suffix, seconds))
            rec = subprocess.Popen(["screencapture", "-x", "-v", "-V", str(seconds + 9),
                                    "-R%d,%d,%d,%d" % (win["x"], win["y"], win["w"], win["h"]), mov])
            time.sleep(4)
        t = time.time()
        act()
        t = time.time() - t
        if not rec:
            return t
        above = self.covered(win)
        rec.wait(60)
        if above:
            raise RuntimeError("Fremdes Fenster im Clip: %s" % "; ".join(above))
        return t

    def switch_spaces(self):
        self.m.run("""
          const S = W().gLumenSpaces, ids = W().__demoSpaces;
          for (const i of [1, 2, 0]) { await sleep(1500); S.switchTo(ids[i]); }
          await sleep(1500); return 1;
        """)

    def move_tabs(self):
        self.m.run("""
          await sleep(1584); Services.prefs.setBoolPref("sidebar.verticalTabs", false);
          await sleep(2288); Services.prefs.setBoolPref("sidebar.verticalTabs", true);
          await sleep(2112); return 1;
        """)

    def fill_login(self, ruhe=0):
        box = """
          const root = document.querySelector("lunera-vault-ui, lumen-lock-ui")?.openOrClosedShadowRoot;
          const e = arguments[0] ? root?.querySelector(arguments[0]) : document.querySelector("input[name=username]");
          if (!e) return null; const r = e.getBoundingClientRect(); return [r.left + r.width / 2, r.top + r.height / 2];
        """
        m = self.m
        try:
            self.content()
            def click(sel, tries=20, echt=True):
                for _ in range(tries):
                    v = m.cmd("WebDriver:ExecuteScript", {"script": box, "args": [sel], "sandbox": "system"})
                    v = v.get("value") if isinstance(v, dict) else v
                    if v:
                        break
                    time.sleep(0.2)
                else:
                    raise RuntimeError("Nicht gefunden: %s" % (sel or "Benutzername"))
                if not echt:
                    return
                m.cmd("WebDriver:PerformActions", {"actions": [{"type": "pointer", "id": "m", "parameters": {"pointerType": "mouse"}, "actions": [
                    {"type": "pointerMove", "x": int(v[0]), "y": int(v[1]), "duration": 250},
                    {"type": "pointerDown", "button": 0}, {"type": "pointerUp", "button": 0}]}]})
            time.sleep(1.2)
            click(None)
            time.sleep(1.4)
            if ruhe:
                click(".panel .item", 75, False); time.sleep(ruhe)
            t0 = time.time(); click(".panel .item", 75); self.ausfuellen = round(time.time() - t0 + 1.4, 1)
            time.sleep(1.8)
            v = m.cmd("WebDriver:ExecuteScript", {"script": "return [...document.querySelectorAll('input')].map(i => i.value.length)", "args": []})
            v = v.get("value") if isinstance(v, dict) else v
            if v and not any(v):
                # Der Vault nimmt einen Klick erst an, wenn die Auswahl kurz ruhig stand, und bittet sonst um einen zweiten
                print("HINWEIS Ausfuellen: erster Klick zu frueh, zweiter Klick", flush=True)
                click(".panel .item", 25); time.sleep(2.5)
                v = m.cmd("WebDriver:ExecuteScript", {"script": "return [...document.querySelectorAll('input')].map(i => i.value.length)", "args": []})
                v = v.get("value") if isinstance(v, dict) else v
            if not v or not all(v):
                raise RuntimeError("Felder nicht ausgefuellt: %s" % v)
            m.cmd("WebDriver:ExecuteScript", {"script": "document.querySelector('form').reset(); document.activeElement.blur()", "args": []})
            time.sleep(1.2)
        finally:
            m.cmd("Marionette:SetContext", {"value": "chrome"})

    # ---------- Ablauf ----------
    def scenes(self):
        want = lambda *n: any(x in self.motifs for x in n)
        self.step("vorbereiten", lambda: self.open(["aurora"]))
        if want("start"):
            def start():
                self.open(TABS[:4])
                self.newtab()
                self.shot("start")
            self.step("start", start)
        if want("seite", "oben", "tabs-lage"):
            self.step("seiten", lambda: self.open(TABS))
        if want("seite"):
            self.step("seite", lambda: self.shot("seite"))
        if want("oben"):
            def top():
                self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
                self.shot("oben")
                self.m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500); return 1;')
            self.step("oben", top)
        if want("tabs-lage"):
            self.step("tabs-lage", lambda: self.clip("tabs-lage", 7, self.move_tabs))
        if want("farben"):
            def colors():
                self.m.run("""
                  const w = W(); const t = w.gBrowser.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
                  w.gBrowser.selectedTab = t; await loaded(t, 3000);
                  const item = [...settingsDoc().querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")].find(e => /^(Design|Appearance)$/.test(e.textContent.trim()));
                  item.click(); await sleep(1500); for (const e of settingsDoc().querySelectorAll("*")) if (e.scrollTop > 100) e.scrollBy({ top: -28, behavior: "instant" });
                  await sleep(600); return 1;
                """)
                self.shot("farben")
                self.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")
            self.step("farben", colors)
        if want("lock", "lock-ausfuellen"):
            self.step("tresor", self.vault)
        if want("lock"):
            def lock():
                self.open(TABS[:3])
                self.m.run("""
                  const w = W(); const p = w.WebExtensionPolicy.getByID("lock@lumen.browser");
                  const t = w.gBrowser.addTab(p.getURL("app/index.html"), { triggeringPrincipal: p.extension.principal });
                  w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
                """)
                try:
                    self.content()
                    self.m.cmd("WebDriver:ExecuteAsyncScript", {"script": """
                      const done = arguments[arguments.length - 1];
                      browser.storage.local.set({ prefs: { style: "flat", tint: "sturm", lang: arguments[0] } }).then(() => { location.reload(); done(1); }, e => done(String(e)));
                    """, "args": [self.a.lang]})
                    time.sleep(2.5)
                    for _ in range(30):
                        v = self.m.cmd("WebDriver:ExecuteScript", {"script": "const e = document.querySelector('[data-item]'); e?.click(); return !!e;", "args": []})
                        if (v.get("value") if isinstance(v, dict) else v):
                            break
                        time.sleep(0.5)
                    else:
                        raise RuntimeError("Lunera Lock zeigt keine Eintraege")
                    time.sleep(1)
                    self.m.cmd("WebDriver:ExecuteScript", {"script": "document.activeElement?.blur()", "args": []})
                    time.sleep(0.5)
                finally:
                    self.m.cmd("Marionette:SetContext", {"value": "chrome"})
                self.shot("lock")
            self.step("lock", lock)
        if want("lock-funktionen"):
            self.step("lock-funktionen", self.lock_views)
        if want("lock-ausfuellen"):
            def fill():
                self.open(TABS[:3])
                self.vault([LIBRARY[self.a.lang]])
                self.m.run("for (const [k, v] of Object.entries(args[0])) Services.prefs[typeof v == 'number' ? 'setIntPref' : 'setStringPref'](k, v); return 1;", self.site.prefs())
                try:
                    self.m.run("""
                      const w = W(); const t = w.gBrowser.addTab(args[0], { triggeringPrincipal: SYS, tabIndex: 0 });
                      w.gBrowser.selectedTab = t; await loaded(t, 2000);
                      if (/^about:/.test(t.linkedBrowser.documentURI?.spec || "")) throw new Error("Demo-Anmeldung nicht geladen");
                      return 1;
                    """, "https://" + LOGIN + "/")
                    self.clip("lock-ausfuellen", 7, self.fill_login)
                finally:
                    self.m.run("for (const k of args[0]) Services.prefs.clearUserPref(k); return 1;", list(self.site.prefs()))
            self.step("lock-ausfuellen", fill)
        if want("vollbild"):
            self.step("vollbild", self.fullscreens)
        if want("spaces", "spaces-wechsel"):
            self.step("spaces-anlegen", self.spaces)
        if want("spaces"):
            self.step("spaces", lambda: self.shot("spaces"))
        if want("spaces-wechsel"):
            self.step("spaces-wechsel", lambda: self.clip("spaces-wechsel", 7, self.switch_spaces))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--bin", required=True)
    p.add_argument("--lang", default="en", choices=["en", "de"])
    p.add_argument("--scheme", default="light", choices=["light", "dark"])
    p.add_argument("--out", required=True)
    p.add_argument("--work", required=True)
    p.add_argument("--motive", default=os.environ.get("LUNERA_ONLY") or ",".join(ALL))
    a = p.parse_args()
    s = Website(a)
    s.motifs = a.motive.split(",")
    print("Website-Motive %s/%s, Fenster %dx%d" % (a.lang, a.scheme, W, H), flush=True)
    try:
        s.start()
        if OHNE:
            s.probe()
        s.scenes()
    finally:
        s.stop()
        s.site.close()
        for sub in ("ohne-schatten", "render-2x"):
            d = os.path.join(s.out, sub)
            if os.path.isdir(d) and not os.listdir(d):
                shutil.rmtree(d)
    if s.log:
        print("Fehler:\n  " + "\n  ".join(s.log))
    return 1 if s.log else 0


if __name__ == "__main__":
    sys.exit(main())
