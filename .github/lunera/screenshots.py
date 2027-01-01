#!/usr/bin/env python3
"""Lunera: Fensterbilder fuer die Website.

Startet den gebauten Browser mit einem frischen Demo-Profil (LUMEN_DATA_ROOT), bereitet jede Ansicht per
Marionette vor und nimmt sie auf. Auf macOS mit screencapture (Fenster mit und ohne Schatten, Popups einzeln);
zusaetzlich auf jeder Plattform eine scharfe 2x-Wiedergabe des Fensterinhalts (ohne Systemrahmen und Ampel).
Nur Python-Standardbibliothek.
"""
import atexit
import argparse
import base64
import json
import os
import shutil
import socket
import subprocess
import sys
import tempfile
import time

MAC = sys.platform == "darwin"
# Ohne macOS-Erlaubnisse: Bilder zeichnet der Browser selbst (2x), kein osascript, kein screencapture
OHNE = bool(os.environ.get("LUNERA_OHNE_RECHTE"))


def free_port():
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


W, H = 1440, 900

PAGES = {
    "en": [
        "https://en.wikipedia.org/wiki/Moon?banner=none",
        "https://en.wikinews.org/wiki/Main_Page?banner=none",
        "https://en.wikipedia.org/wiki/Aurora?banner=none",
        "https://example.org/",
    ],
    "de": [
        "https://de.wikipedia.org/wiki/Mond?banner=none",
        "https://de.wikinews.org/wiki/Hauptseite?banner=none",
        "https://de.wikipedia.org/wiki/Polarlicht?banner=none",
        "https://example.org/",
    ],
}
SPACES = {"en": [("Work", "💼"), ("Reading", "📚")], "de": [("Arbeit", "💼"), ("Lesen", "📚")]}

# Hilfen fuer jedes Skript im Chrome-Kontext
PRELUDE = r"""
const W = () => Services.wm.getMostRecentWindow("navigator:browser");
const sleep = ms => new Promise(r => setTimeout(r, ms));
const SYS = Services.scriptSecurityManager.getSystemPrincipal();
async function loaded(tab, extra = 1200) {
  const b = tab.linkedBrowser;
  for (let i = 0; i < 120; i++) {
    if (!b.webProgress?.isLoadingDocument && b.currentURI?.spec != "about:blank") break;
    await sleep(250);
  }
  await sleep(extra);
}
function settingsDoc() {
  const w = W();
  const tab = w.gBrowser.tabs.find(t => t.linkedBrowser.currentURI.spec.includes("/altui/settings.html"));
  return tab ? tab.linkedBrowser.contentDocument : null;
}
"""


class Marionette:
    def __init__(self, port, proc):
        last = None
        for _ in range(240):
            if proc.poll() is not None:
                raise RuntimeError("Browser beendet, Code %s" % proc.returncode)
            try:
                self.s = socket.create_connection(("127.0.0.1", port), timeout=180)
                break
            except OSError as e:
                last = e
                time.sleep(0.5)
        else:
            raise RuntimeError("Marionette nicht erreichbar: %s" % last)
        self.id = 0
        self._read()
        self.cmd("WebDriver:NewSession", {"capabilities": {}})
        self.cmd("Marionette:SetContext", {"value": "chrome"})
        self.cmd("WebDriver:SetTimeouts", {"script": 150000})

    def _read(self):
        buf = b""
        while b":" not in buf:
            c = self.s.recv(1)
            if not c:
                raise RuntimeError("Verbindung zu Marionette getrennt")
            buf += c
        n, rest = buf.split(b":", 1)
        n = int(n)
        while len(rest) < n:
            rest += self.s.recv(n - len(rest))
        return json.loads(rest)

    def cmd(self, name, params=None):
        self.id += 1
        data = json.dumps([0, self.id, name, params or {}]).encode()
        self.s.sendall(str(len(data)).encode() + b":" + data)
        # Nach einer Zeitueberschreitung kommen alte Antworten spaeter noch an
        r = self._read()
        while r[1] != self.id:
            r = self._read()
        if r[2]:
            raise RuntimeError("%s: %s" % (name, r[2].get("message", r[2])))
        return r[3]

    def run(self, body, *args):
        script = (
            "const done = arguments[arguments.length - 1];" + PRELUDE +
            "(async (...args) => {" + body + "})(...Array.from(arguments).slice(0, -1))"
            ".then(done, e => done({ __error: String(e) + '\\n' + (e && e.stack || '') }));"
        )
        v = self.cmd("WebDriver:ExecuteAsyncScript", {"script": script, "args": list(args)})
        v = v.get("value") if isinstance(v, dict) else v
        if isinstance(v, dict) and "__error" in v:
            raise RuntimeError(v["__error"])
        return v

    def quit(self):
        try:
            self.cmd("Marionette:Quit", {"flags": ["eForceQuit"]})
        except Exception:
            pass


WINID_SWIFT = r"""
import CoreGraphics
import Foundation
let pid = Int32(CommandLine.arguments[1])!
let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
for w in list where (w[kCGWindowOwnerPID as String] as? Int32) == pid {
  let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
  let id = w[kCGWindowNumber as String] as? Int ?? 0
  let layer = w[kCGWindowLayer as String] as? Int ?? 0
  print(id, layer, Int(b["X"] ?? 0), Int(b["Y"] ?? 0), Int(b["Width"] ?? 0), Int(b["Height"] ?? 0))
}
"""


class Shooter:
    def __init__(self, args):
        self.a = args
        self.out = os.path.abspath(args.out)
        self.work = os.path.abspath(args.work)
        self.proc = None
        self.m = None
        self.winid = None
        self.log = []
        # Am PC das Testprofil nach dem Ende sofort entfernen, der Platz auf D: ist knapp
        if sys.platform == "win32":
            atexit.register(shutil.rmtree, self.work, ignore_errors=True)
        for sub in ("", "ohne-schatten", "render-2x"):
            os.makedirs(os.path.join(self.out, sub), exist_ok=True)
        if MAC and not OHNE:
            self.winid = os.path.join(self.work, "..", "winid")
            if not os.path.exists(self.winid):
                src = os.path.join(self.work, "..", "winid.swift")
                os.makedirs(os.path.dirname(src), exist_ok=True)
                with open(src, "w") as f:
                    f.write(WINID_SWIFT)
                r = subprocess.run(["swiftc", "-O", src, "-o", self.winid], capture_output=True, text=True)
                if r.returncode:
                    print("winid: swiftc fehlgeschlagen:", r.stderr[-400:])
                    self.winid = None

    # ---------- Browser ----------
    def start(self):
        prof = os.path.join(self.work, "profil")
        data = os.path.join(self.work, "daten")
        shutil.rmtree(self.work, ignore_errors=True)
        os.makedirs(prof)
        os.makedirs(data)
        dark = 1 if self.a.scheme == "dark" else 0
        port = free_port()
        prefs = {
            "marionette.port": port,
            "lumen.onboarded": True,
            "lumen.ui.lang": self.a.lang,
            "ui.systemUsesDarkTheme": dark,
            "sidebar.verticalTabs": True,
            "browser.shell.checkDefaultBrowser": False,
            "browser.aboutConfig.showWarning": False,
            "datareporting.policy.dataSubmissionEnabled": False,
            "browser.sessionstore.resume_from_crash": False,
            "browser.startup.homepage_override.mstone": "ignore",
            "browser.tabs.warnOnClose": False,
            "browser.warnOnQuit": False,
            "browser.warnOnQuitShortcut": False,
            "ui.prefersReducedMotion": 1,
            "media.autoplay.default": 5,
            "browser.download.panel.shown": True,
            "intl.regional_prefs.use_os_locales": False,
        }
        prefs.update(getattr(self, "extra_prefs", {}))
        with open(os.path.join(prof, "user.js"), "w", encoding="utf-8") as f:
            for k, v in prefs.items():
                if v is None:  # Vorgabe von Lunera lassen
                    continue
                f.write("user_pref(%s, %s);\n" % (json.dumps(k), json.dumps(v)))
        if MAC:
            if dark:
                subprocess.run(["defaults", "write", "-g", "AppleInterfaceStyle", "Dark"])
            else:
                subprocess.run(["defaults", "delete", "-g", "AppleInterfaceStyle"], stderr=subprocess.DEVNULL)
        env = dict(os.environ, LUMEN_DATA_ROOT=data, MOZ_CRASHREPORTER_DISABLE="1")
        self.proc = subprocess.Popen(
            [self.a.bin, "-profile", prof, "-no-remote", "-new-instance", "-marionette",
             "-remote-allow-system-access"],
            env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        self.m = Marionette(port, self.proc)
        self.m.run("""
          for (let i = 0; i < 120 && !W()?.gBrowserInit?.delayedStartupFinished; i++) await sleep(250);
          await sleep(3000);
          return 1;
        """)
        if not getattr(self, "groesse_lassen", False):
            self.m.cmd("WebDriver:SetWindowRect", {"x": 60, "y": 40, "width": W, "height": H})
        time.sleep(1.5)

    def stop(self):
        if self.m:
            self.m.quit()
        if self.proc:
            try:
                self.proc.wait(20)
            except subprocess.TimeoutExpired:
                self.proc.kill()

    # ---------- Aufnahme ----------
    def windows(self):
        if not self.winid:
            return []
        r = subprocess.run([self.winid, str(self.proc.pid)], capture_output=True, text=True)
        out = []
        for line in r.stdout.split("\n"):
            p = line.split()
            if len(p) == 6:
                out.append(dict(zip(("id", "layer", "x", "y", "w", "h"), map(int, p))))
        return out

    def kann_minimieren(self):
        """Gegenprobe mit TextEdit: Kann dieser Rechner ueberhaupt Fenster minimieren? AXMinimized allein luegt, wenn das Dock nicht geht. Ergebnis gilt fuer den ganzen Lauf."""
        merk = os.path.join(tempfile.gettempdir(), "lunera-minimieren.txt")
        if os.path.exists(merk):
            return open(merk).read() == "ja"
        txt = os.path.join(tempfile.gettempdir(), "probe.txt"); open(txt, "w").write("Probe\n")
        subprocess.run(["open", "-a", "TextEdit", txt], timeout=60); time.sleep(8)
        pid = subprocess.run(["pgrep", "-x", "TextEdit"], capture_output=True, text=True).stdout.split()
        zahl = lambda: sum(l.split()[1] == "0" for l in subprocess.run([self.winid, pid[0]], capture_output=True, text=True).stdout.splitlines() if len(l.split()) == 6)
        setzen = lambda v: subprocess.run(["osascript", "-e", 'tell application "System Events" to tell process "TextEdit" to set value of attribute "AXMinimized" of window 1 to %s' % v], timeout=60, capture_output=True)
        def bis(f):
            t0 = time.time()
            while time.time() - t0 < 25 and not f():
                time.sleep(0.5)
            return f(), round(time.time() - t0, 1)
        ja, info = False, "TextEdit nicht pruefbar"
        try:
            n = zahl()
            if n:
                setzen("true"); weg = bis(lambda: zahl() < n); setzen("false"); da = bis(lambda: zahl() >= n)
                ja, info = weg[0] and da[0], "weg %s nach %s s, wieder da %s nach %s s" % (weg + da)
        except (IndexError, subprocess.TimeoutExpired) as e:
            info = str(e)
        subprocess.run(["pkill", "-x", "TextEdit"]); open(merk, "w").write("ja" if ja else "nein")
        print("GEGENPROBE Minimieren mit TextEdit:", "geht" if ja else "geht auf diesem Rechner nicht", info, flush=True)
        return ja

    def front(self):
        self.m.run("W().focus(); await sleep(300); return 1;")
        if MAC and OHNE:
            self.m.run('Cc["@mozilla.org/widget/macdocksupport;1"].getService(Ci.nsIMacDockSupport).activateApplication(true); await sleep(500); return 1;')
        elif MAC:
            subprocess.run(["osascript", "-e",
                            'tell application "System Events" to set frontmost of (first process whose unix id is %d) to true'
                            % self.proc.pid], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=30)
            time.sleep(0.8)

    def shot(self, name, popup=False, render=True):
        print("  ", name, flush=True)
        if not popup:
            self.front()
        # Hinweis auf Fernsteuerung (Roboter in der Adressleiste) gehoert nicht auf die Bilder
        self.m.run("""
          for (const w of Services.wm.getEnumerator("navigator:browser")) w.document.documentElement.removeAttribute("remotecontrol");
          await sleep(300); return 1;
        """)
        path = os.path.join(self.out, name + ".png")
        wins = self.windows()
        main = next((w for w in wins if w["layer"] == 0 and w["w"] >= 600 and w["h"] >= 400), None)
        if main:
            subprocess.run(["screencapture", "-x", "-l", str(main["id"]), path])
            subprocess.run(["screencapture", "-x", "-o", "-l", str(main["id"]),
                            os.path.join(self.out, "ohne-schatten", name + ".png")])
            if popup:
                pops = [w for w in wins if w is not main and w["w"] >= 40 and w["h"] >= 40
                        and (w["layer"] > 0 or w["w"] < 600)]
                if not pops:
                    raise RuntimeError("Popup-Fenster nicht gefunden")
                for i, p in enumerate(pops):
                    subprocess.run(["screencapture", "-x", "-l", str(p["id"]),
                                    os.path.join(self.out, "%s-popup%s.png" % (name, "" if i == 0 else i + 1))])
                if pops:
                    x0 = min([main["x"]] + [p["x"] for p in pops])
                    y0 = min([main["y"]] + [p["y"] for p in pops])
                    x1 = max([main["x"] + main["w"]] + [p["x"] + p["w"] for p in pops])
                    y1 = max([main["y"] + main["h"]] + [p["y"] + p["h"] for p in pops])
                    subprocess.run(["screencapture", "-x", "-R", "%d,%d,%d,%d" % (x0, y0, x1 - x0, y1 - y0),
                                    os.path.join(self.out, name + "-mit-popup.png")])
        elif MAC:
            print("     kein Fenster gefunden, nur 2x-Wiedergabe")
        if render or not main:
            self.render(name)

    def render(self, name):
        b64 = self.m.run("""
          const w = W();
          const bmp = await w.browsingContext.currentWindowGlobal.drawSnapshot(null, 2, "rgb(255,255,255)");
          const c = w.document.createElementNS("http://www.w3.org/1999/xhtml", "canvas");
          c.width = bmp.width; c.height = bmp.height;
          c.getContext("2d").drawImage(bmp, 0, 0);
          return c.toDataURL("image/png").split(",")[1];
        """)
        with open(os.path.join(self.out, "render-2x", name + ".png"), "wb") as f:
            f.write(base64.b64decode(b64))

    def nah(self, name, box, zoom=4, rand=24):
        """Ausschnitt des Fensters in vierfacher Aufloesung neu gezeichnet (nicht hochgerechnet). box in CSS-Pixeln: x, y, w, h."""
        b64 = self.m.run("""
          const w = W(), [b, z, r] = args, x = Math.max(0, Math.floor(b.x - r)), y = Math.max(0, Math.floor(b.y - r));
          const q = new w.DOMRect(x, y, Math.min(w.innerWidth, Math.ceil(b.x + b.w + r)) - x, Math.min(w.innerHeight, Math.ceil(b.y + b.h + r)) - y);
          const bmp = await w.browsingContext.currentWindowGlobal.drawSnapshot(q, z, "rgb(255,255,255)");
          const c = w.document.createElementNS("http://www.w3.org/1999/xhtml", "canvas"); c.width = bmp.width; c.height = bmp.height;
          c.getContext("2d").drawImage(bmp, 0, 0); return c.toDataURL("image/png").split(",")[1];
        """, box, zoom, rand)
        with open(os.path.join(self.out, name + "-%dx.png" % zoom), "wb") as f:
            f.write(base64.b64decode(b64))

    def step(self, name, fn):
        if getattr(self.a, "only", "") and name not in self.a.only.split(","):
            return
        try:
            fn()
        except Exception as e:
            msg = "%s: %s" % (name, str(e).splitlines()[0] if str(e) else e)
            print("   FEHLER", msg, flush=True)
            self.log.append(msg)

    # ---------- Ansichten ----------
    def scenes(self):
        lang = self.a.lang
        m = self.m

        def start():
            self.shot("01-startseite")
        self.step("startseite", start)

        def tabs():
            m.run("""
              const w = W(); const first = w.gBrowser.selectedTab; let keep = null;
              for (const [i, url] of args[0].entries()) {
                const t = w.gBrowser.addTab(url, { triggeringPrincipal: SYS });
                if (i == 0) keep = t;
              }
              for (const t of w.gBrowser.tabs) if (t != first) await loaded(t, 0);
              await sleep(1500);
              w.gBrowser.selectedTab = keep;
              for (const t of [...w.gBrowser.tabs]) {
                if (t != keep && t.linkedBrowser.currentURI.spec == w.BROWSER_NEW_TAB_URL) w.gBrowser.removeTab(t, { animate: false });
              }
              w.gBrowser.selectedTab = keep;
              await loaded(keep, 2500);
              return w.gBrowser.tabs.length;
            """, PAGES[lang])
            self.shot("02-tabs-seitenleiste-offen")
        self.step("tabs", tabs)

        def collapsed():
            m.run("""
              const d = W().document;
              if (d.getElementById("tabbrowser-tabs").hasAttribute("expanded")) d.getElementById("sidebar-button").doCommand();
              await sleep(1500); return 1;
            """)
            self.shot("03-seitenleiste-eingeklappt")
            m.run("""
              const d = W().document;
              if (!d.getElementById("tabbrowser-tabs").hasAttribute("expanded")) d.getElementById("sidebar-button").doCommand();
              await sleep(1500); return 1;
            """)
        self.step("eingeklappt", collapsed)

        def top():
            m.run('Services.prefs.setBoolPref("sidebar.verticalTabs", false); await sleep(2500); return 1;')
            self.shot("04-tabs-oben")
            m.run("""
              Services.prefs.setBoolPref("sidebar.verticalTabs", true); await sleep(2500);
              const d = W().document;
              if (!d.getElementById("tabbrowser-tabs").hasAttribute("expanded")) d.getElementById("sidebar-button").doCommand();
              await sleep(1500); return 1;
            """)
        self.step("tabs-oben", top)

        def newtab():
            m.run("""
              const w = W(); const t = w.gBrowser.addTab(w.BROWSER_NEW_TAB_URL, { triggeringPrincipal: SYS });
              w.gBrowser.selectedTab = t; await loaded(t, 2500); return 1;
            """)
            self.shot("05-neuer-tab")
        self.step("neuer-tab", newtab)

        def settings():
            m.run("""
              const w = W(); const t = w.gBrowser.addTab("chrome://browser/content/lumen/altui/settings.html", { triggeringPrincipal: SYS });
              w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;
            """)
            for pattern, name in (("^(Design|Appearance)$", "06-einstellungen-design"),
                                  ("Sicherheit|Security|Privacy", "07-einstellungen-datenschutz"),
                                  ("^(Leistung|Performance)$", "08-einstellungen-leistung"),
                                  ("Tastenk\u00fcrzel|shortcuts", "09-einstellungen-tastenkuerzel")):
                m.run("""
                  const d = settingsDoc(); const items = [...d.querySelectorAll(".set-nav-item:not(.lumen-acc-nav)")];
                  const item = items.find(e => new RegExp(args[0], "i").test(e.textContent.trim()));
                  if (!item) throw new Error("Bereich fehlt: " + args[0] + " in " + items.map(e => e.textContent.trim()).join(", "));
                  item.click(); await sleep(1500); return 1;
                """, pattern)
                self.shot(name)
        self.step("einstellungen", settings)

        def tint():
            for t in ("wald", "pflaume"):
                m.run("""
                  Services.prefs.setStringPref("lumen.design.tint", args[0]);
                  const w = W();
                  w.gBrowser.selectedTab = w.gBrowser.tabs.find(t => t.linkedBrowser.currentURI.spec == w.BROWSER_NEW_TAB_URL) || w.gBrowser.selectedTab;
                  await sleep(2000); return 1;
                """, t)
                self.shot("10-farbton-" + t)
            m.run('Services.prefs.clearUserPref("lumen.design.tint"); await sleep(1500); return 1;')
        self.step("farbton", tint)

        def private():
            m.run("""
              const w = W(); const n = w.OpenBrowserWindow({ private: true });
              for (let i = 0; i < 80 && !n.gBrowserInit?.delayedStartupFinished; i++) await sleep(250);
              n.resizeTo(args[0], args[1]); n.moveTo(90, 60);
              await sleep(3000); return 1;
            """, W, H)
            self.shot("11-privates-fenster")
            m.run("W().close(); await sleep(1500); return 1;")
        self.step("privat", private)

        def panel(name, open_js):
            self.front()
            m.run(open_js + "\nawait sleep(1800); return 1;")
            self.shot(name, popup=True, render=False)
            m.run("""
              for (const p of W().document.querySelectorAll("panel, menupopup"))
                if (p.state == "open" || p.state == "showing") p.hidePopup();
              await sleep(800); return 1;
            """)

        self.step("erweiterungen", lambda: panel(
            "12-erweiterungen", 'W().document.getElementById("unified-extensions-button").click();'))
        self.step("lunera-lock", lambda: panel(
            "13-lunera-lock", 'W().document.getElementById("lock_lumen_browser-browser-action").click();'))
        self.step("menue", lambda: panel(
            "14-menue", 'W().document.getElementById("PanelUI-menu-button").click();'))

        def spaces():
            m.run("""
              const w = W(); const S = w.gLumenSpaces; let last = null;
              for (const [name, icon] of args[0]) { last = S.create(name, { icon }); await sleep(30); }
              S.switchTo(last.id, { animate: false }); await sleep(800);
              let first = null;
              for (const url of args[1]) {
                const t = w.gBrowser.addTab(url, { triggeringPrincipal: SYS }); first = first || t; await loaded(t, 0);
              }
              w.gBrowser.selectedTab = first; await sleep(2500); return 1;
            """, SPACES[lang], PAGES[lang][2:])
            self.shot("15-spaces")
        self.step("spaces", spaces)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--bin", required=True)
    p.add_argument("--lang", default="en", choices=["en", "de"])
    p.add_argument("--scheme", default="light", choices=["light", "dark"])
    p.add_argument("--out", required=True)
    p.add_argument("--work", required=True)
    p.add_argument("--only", default="", help="nur diese Schritte, durch Komma getrennt")
    a = p.parse_args()
    s = Shooter(a)
    print("Aufnahmen %s/%s nach %s" % (a.lang, a.scheme, s.out), flush=True)
    try:
        s.start()
        s.scenes()
    finally:
        s.stop()
    if s.log:
        print("Fehler:\n  " + "\n  ".join(s.log))
    return 1 if s.log else 0


if __name__ == "__main__":
    sys.exit(main())
