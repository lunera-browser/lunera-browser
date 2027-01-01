#!/usr/bin/env python3
"""Lesezeichen, Berechtigungen und Download-Anzeige bei sichtbarer und verborgener Leiste; auf dem Mac zuerst
Start aus einem frischen Profil und Sprache der Menueleiste vom ersten Augenblick an."""
import platform
import argparse, http.server, os, plistlib, shutil, subprocess, sys, threading, time
from screenshots import Shooter

MAC = sys.platform == "darwin"
p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "de", "light"
fehler = []


def ok(name, v, info=""):
    if not v:
        fehler.append(name)
    print("OK    " if v else "FEHLER", name, info, flush=True)


def teil(name, f, *x):
    try:
        return f(*x)
    except Exception as e:
        ok(name, False, str(e)[:300])


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=30)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def bild(n):
    if MAC:
        subprocess.run(["screencapture", "-x", os.path.join(a.out, n + ".png")], timeout=30)


def taste(code, mods=""):
    osa('tell application "System Events" to key code %d%s' % (code, " using {%s}" % mods if mods else "")); time.sleep(1.5)


# ---------- Start und Menueleiste ----------
MENUE = {"de": ("Datei", "Bearbeiten", "Ansicht"), "en": ("File", "Edit", "View")}


def menuestart(name, lang, prefs, args):
    """Echter Start ohne Fernsteuerung; liest die Menueleiste, sobald sie da ist, und danach weiter."""
    prof, data = os.path.join(a.work, name, "profil"), os.path.join(a.work, name, "daten")
    shutil.rmtree(os.path.join(a.work, name), ignore_errors=True); os.makedirs(prof); os.makedirs(data)
    if prefs:
        open(os.path.join(prof, "user.js"), "w").write("".join('user_pref("%s", "%s");\n' % kv for kv in prefs.items()))
    pr = subprocess.Popen([a.bin, "-profile", prof, "-no-remote", "-new-instance"] + args, env=dict(os.environ, LUMEN_DATA_ROOT=data, MOZ_CRASHREPORTER_DISABLE="1"), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    t0, folge, fenster = time.time(), [], None
    try:
        while time.time() - t0 < 45 and pr.poll() is None:
            r = osa('tell application "System Events" to tell (first process whose unix id is %d) to get {count of windows, name of menu bar items of menu bar 1}' % pr.pid)
            if "error" not in r and "," in r:
                n, m = r.split(",", 1); m = m.strip()
                if not folge or folge[-1][1] != m:
                    folge.append((round(time.time() - t0, 1), m))
                if fenster is None and n.strip().isdigit() and int(n) > 0:
                    fenster = round(time.time() - t0, 1)
            if fenster and time.time() - t0 > fenster + 8:
                break
            time.sleep(0.2)
        bild("start-" + name)
        ok(name + ": laeuft und zeigt ein Fenster", pr.poll() is None and fenster, "Fenster nach %s s, Code %s" % (fenster, pr.poll()))
        fremd = [f for f in folge if any(w in f[1].split(", ") for w in MENUE["en" if lang == "de" else "de"])]
        ok(name + ": Menueleiste am Ende richtig", folge and all(w in folge[-1][1].split(", ") for w in MENUE[lang]), folge)
        ok(name + ": nie in der falschen Sprache", folge and not fremd, fremd)
        u = osa('tell application "System Events" to tell (first process whose unix id is %d) to get name of menu items of menu 1 of menu bar item 3 of menu bar 1' % pr.pid)
        print("       Menue 3:", u[:300])
    finally:
        pr.terminate()
        try:
            pr.wait(20)
        except subprocess.TimeoutExpired:
            pr.kill()
        time.sleep(2)


# ---------- Ansichten ----------
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        if "datei" in self.path:
            self.send_header("Content-Type", "application/octet-stream"); self.send_header("Content-Disposition", 'attachment; filename="bericht-%s.bin"' % self.path.split("=")[-1]); self.send_header("Content-Length", "600000"); self.end_headers()
            try:
                for _ in range(12):
                    self.wfile.write(b"0" * 50000); self.wfile.flush(); time.sleep(1)
            except OSError:
                pass
            return
        self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(b"<!doctype html><meta charset=utf-8><title>Testseite</title><p>Test</p>")

    def log_message(self, *_):
        pass


LAGE = """const w = W(), e = w.document.getElementById(args[0]); if (!e || (args[1] && e.state != "open")) return null;
  const r = args[1] ? e.getOuterScreenRect() : e.getBoundingClientRect(), x = args[1] ? r.x - w.screenX : r.x, y = args[1] ? r.y - w.screenY : r.y;
  return { x: Math.round(x), y: Math.round(y), b: Math.round(r.width), h: Math.round(r.height), in: r.width > 0 && r.height > 0 && x > -20 && y > -20 && x + r.width < w.outerWidth + 20 && y < w.outerHeight, bei: e.parentNode?.id };"""
MERKER = """const { PlacesUtils: P } = ChromeUtils.importESModule('resource://gre/modules/PlacesUtils.sys.mjs');
  const b = await P.bookmarks.fetch({ url: args[0] }); return b ? [b.title, b.parentGuid] : null;"""
STELLEN = """const w = W(), S = w.SidebarController; Services.prefs.setBoolPref("sidebar.verticalTabs", args[0]); await sleep(2500);
  S._state.launcherVisible = args[1]; if (args[1]) S._state.launcherExpanded = true; await sleep(1200);
  return [w.document.getElementById("vertical-tabs").getBoundingClientRect().width, S._state.launcherVisible];"""


def ansicht(name, seitlich, sichtbar):
    r = s.m.run(STELLEN, seitlich, sichtbar)
    ok(name + ": Ansicht eingestellt", (r[0] > 0) == (seitlich and sichtbar), r)
    url = s.m.run("const w = W(); const t = w.gBrowser.addTrustedTab(args[0]); w.gBrowser.selectedTab = t; await loaded(t, 800); return w.gBrowser.currentURI.spec;", URL + "?seite=" + name)
    s.front(); teil(name + ": Lesezeichen", lesezeichen, name, url)
    s.front(); teil(name + ": Berechtigung", berechtigung, name)
    if platform.machine() == "x86_64" and platform.mac_ver()[0].startswith("26"):
        print("       %s: Download ausgelassen, der Symboldienst dieses Rechners antwortet nicht" % name)
    else:
        s.front(); teil(name + ": Download", download, name)
    s.m.run("W().gBrowser.removeCurrentTab(); await sleep(500); return 1;")


def lesezeichen(name, url):
    vorher = s.m.run(MERKER, url)
    if MAC:
        taste(2, "command down"); time.sleep(1)
    else:
        s.m.run("W().document.getElementById('Browser:AddBookmarkAs').doCommand(); await sleep(2000); return 1;")
    r = s.m.run(LAGE, "editBookmarkPanel", True)
    ok(name + ": Lesezeichen-Fenster offen und im Fenster", r and r["in"], r); bild(name + "-lesezeichen")
    if MAC:
        taste(36)
    else:
        s.m.run("W().document.getElementById('editBookmarkPanelDoneButton').click(); return 1;")
    time.sleep(2); r = s.m.run(MERKER, url); ok(name + ": Lesezeichen gespeichert", vorher is None and r, r)


def berechtigung(name):
    s.m.run("Services.perms.removeFromPrincipal(W().gBrowser.contentPrincipal, 'geo'); const b = W().gBrowser.selectedBrowser; b.browsingContext.loadURI(Services.io.newURI('javascript:void navigator.geolocation.getCurrentPosition(()=>{},()=>{})'), { triggeringPrincipal: b.contentPrincipal }); await sleep(3000); return 1;")
    r = s.m.run(LAGE, "notification-popup", True); ok(name + ": Berechtigungs-Frage offen und im Fenster", r and r["in"], r); bild(name + "-frage")
    if r and (r["x"] < 0 or r["y"] < 0):
        print("HINWEIS", name + ": Berechtigungs-Frage sitzt in der Fensterecke, auf dem Mac ueber den Fensterknoepfen", s.m.run("const w = W(), b = w.document.querySelector('.titlebar-buttonbox-container'); if (!b) return null; const r = b.getBoundingClientRect(); return [r.x, r.y, r.width, r.height];"))
    s.m.run("const w = W(); w.PopupNotifications.panel.hidePopup(); await sleep(800); Services.perms.addFromPrincipal(w.gBrowser.contentPrincipal, 'geo', Services.perms.ALLOW_ACTION); w.gPermissionPanel.openPopup(new w.MouseEvent('click')); await sleep(2000); return 1;")
    r = s.m.run(LAGE, "permission-popup", True); ok(name + ": Berechtigungs-Fenster offen und im Fenster", r and r["in"], r); bild(name + "-berechtigungen")
    s.m.run("W().document.getElementById('permission-popup')?.hidePopup(); await sleep(500); return 1;")


def download(name):
    s.m.run("const b = W().gBrowser.selectedBrowser; b.browsingContext.loadURI(Services.io.newURI(args[0]), { triggeringPrincipal: b.contentPrincipal }); await sleep(5000); return 1;", URL + "datei?name=" + name)
    r = s.m.run(LAGE, "lumen-download-row", False); ok(name + ": Download-Anzeige sichtbar", r and r["in"], r); bild(name + "-download")
    time.sleep(10); r = s.m.run(LAGE, "lumen-download-row", False); ok(name + ": Anzeige nach dem Ende noch da", r and r["in"], r)
    s.m.run("W().gLuneraDownloadRow.clear?.(); await sleep(500); return 1;")


a.out, a.work = os.path.abspath(a.out), os.path.abspath(a.work)
os.makedirs(a.out, exist_ok=True); os.makedirs(a.work, exist_ok=True)
if MAC:
    v = plistlib.load(open(os.path.join(os.path.dirname(os.path.dirname(a.bin)), "Info.plist"), "rb")); print("Version", v.get("CFBundleShortVersionString"))
    if tuple(int(x) for x in v["CFBundleShortVersionString"].split(".")[:3]) >= (0, 9, 1):
        # Wie auf einem deutschen Mac: Systemsprache selbst umstellen, nicht nur per Startargument
        alt = subprocess.run(["defaults", "read", "-g", "AppleLanguages"], capture_output=True, text=True).stdout.strip()
        subprocess.run(["defaults", "write", "-g", "AppleLanguages", "-array", "de-DE", "en-US"])
        teil("allererster Start, Mac auf Deutsch", menuestart, "erster-de", "de", {}, [])
        subprocess.run(["defaults", "write", "-g", "AppleLanguages", alt or '("en-US")'])
        teil("allererster Start, Mac auf Englisch", menuestart, "erster-en", "en", {}, [])
    else:
        teil("frisch, ab Werk englisch", menuestart, "frisch", "en", {}, ["-AppleLanguages", "(de)"])
    teil("Einstellung deutsch", menuestart, "gewaehlt-de", "de", {"lumen.ui.lang": "de"}, [])
    teil("Einstellung englisch, System deutsch", menuestart, "gewaehlt-en", "en", {"lumen.ui.lang": "en"}, ["-AppleLanguages", "(de)"])
srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), H)
threading.Thread(target=srv.serve_forever, daemon=True).start()
URL = "http://localhost:%d/" % srv.server_port
w = a.work; a.work = os.path.join(w, "ansichten"); ziel = os.path.join(w, "downloads"); os.makedirs(ziel, exist_ok=True)
s = Shooter(a); s.extra_prefs = {"browser.download.folderList": 2, "browser.download.dir": ziel, "browser.download.useDownloadDir": True, "network.proxy.type": 0}
try:
    s.start()
    s.m.cmd("WebDriver:SetWindowRect", {"x": 60, "y": 60, "width": 1280, "height": 820})
    for n, seitlich, sichtbar in (("sichtbar", True, True), ("verborgen", True, False), ("oben", False, True), ("oben-verborgen", False, False)):
        teil(n, ansicht, n, seitlich, sichtbar)
finally:
    s.stop()
print("Fehler:", len(fehler), fehler)
