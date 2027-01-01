#!/usr/bin/env python3
"""Korrekturen aus dem Alltagstest, die auf dem Mac anders laufen koennen: letzter Tab eines Space (F37),
Rueckfragen bei minimiertem Fenster (F49, F50), Cmd+Alt+R startet nicht neu (F71)."""
import argparse, http.server, os, subprocess, sys, threading, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "en", "light"
a.out, a.work = os.path.abspath(a.out), os.path.abspath(a.work)
fehler = []


def ok(name, v, info=""):
    if not v:
        fehler.append(name)
    print("OK    " if v else "FEHLER", name, info, flush=True)


def teil(name, f):
    try:
        f()
    except Exception as e:
        ok(name, False, str(e)[:300])


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=30)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def app(t):
    return osa('tell application "System Events" to tell (first process whose unix id is %d) to %s' % (s.proc.pid, t))


def taste(code, mods=""):
    app("set frontmost to true"); time.sleep(0.5)
    osa('tell application "System Events" to key code %d%s' % (code, " using {%s}" % mods if mods else ""))


def bild(n):
    subprocess.run(["screencapture", "-x", os.path.join(a.out, n + ".png")], timeout=30)


def klein():
    """Von aussen gelesen: eine Abfrage ueber die Fernsteuerung wuerde die offene Rueckfrage schliessen."""
    return app('get value of attribute "AXMinimized" of windows')


class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "application/octet-stream"); self.send_header("Content-Disposition", 'attachment; filename="bericht.bin"'); self.send_header("Content-Length", "9000000"); self.end_headers()
        try:
            for _ in range(180):
                self.wfile.write(b"0" * 50000); self.wfile.flush(); time.sleep(1)
        except OSError:
            pass

    def log_message(self, *_):
        pass


def letzter_tab():
    r = s.m.run("""const w = W(), S = w.gLumenSpaces, g = w.gBrowser; if (!S.list().length) S.create("Home"); await sleep(1200);
      const alt = S.current(), neu = S.create("Work").id; S.switchTo(neu, { animate: false }); await sleep(1500);
      const da = g.visibleTabs.filter(t => !t.pinned); for (const t of da.slice(1)) g.removeTab(t, { animate: false }); await sleep(600);
      return { alt, neu, jetzt: S.current(), sichtbar: g.visibleTabs.length, alle: g.tabs.length };""")
    ok("F37: Space mit genau einem Tab", r["jetzt"] == r["neu"] and r["sichtbar"] == 1 and r["alle"] > 1, r)
    taste(13, "command down"); time.sleep(3); bild("letzter-tab")
    n = s.m.run("const l = [...Services.wm.getEnumerator('navigator:browser')].filter(w => !w.closed); const g = l[0]?.gBrowser; return { fenster: l.length, tabs: g?.tabs.length, sichtbar: g?.visibleTabs.length };")
    ok("F37: Fenster bleibt nach Cmd+W offen", n["fenster"] == 1 and n["sichtbar"] >= 1 and s.proc.poll() is None, n)


def neustart():
    taste(15, "command down, option down"); time.sleep(6)
    ok("F71: Cmd+Alt+R startet nicht neu", s.proc.poll() is None and s.m.run("return !W().document.getElementById('key_quickRestart');"))


def minimiert(name):
    s.m.run("W().minimize(); await sleep(2500); return 1;")
    v = klein(); ok(name + ": Fenster ist minimiert", v == "true", v)


def rueckfrage():
    minimiert("F50")
    s.m.run("const w = W(); w.setTimeout(() => Services.prompt.alert(w, 'Test', 'Test'), 1500); return 1;")
    time.sleep(6); v = klein(); bild("rueckfrage")
    ok("F50: Rueckfrage holt das Fenster zurueck, kein zweites Fenster", v == "false", v)
    taste(53); time.sleep(2)
    s.m.run("if (W().windowState == 2) W().restore(); await sleep(1500); return 1;")


def beenden(ablegen=True):
    s.m.run("const b = W().gBrowser.selectedBrowser; b.browsingContext.loadURI(Services.io.newURI(args[0]), { triggeringPrincipal: SYS }); await sleep(5000); return 1;", URL)
    # Die Fernsteuerung unterdrueckt die Rueckfrage (Marionette.sys.mjs). Der juengste Beobachter kommt zuerst dran, deshalb hilft nur Abmelden
    n = s.m.run("const t = 'before-cancel-download-prompt', l = [...Services.obs.enumerateObservers(t)]; for (const o of l) Services.obs.removeObserver(o, t); return [l.length, [...Services.obs.enumerateObservers(t)].length];")
    ok("F49: Fernsteuerung haelt die Rueckfrage nicht mehr zurueck", n[1] == 0, n)
    n = s.m.run("const { Downloads: D } = ChromeUtils.importESModule('resource://gre/modules/Downloads.sys.mjs'); return (await (await D.getList(D.ALL)).getAll()).filter(d => !d.stopped).length;")
    ok("F49: Download laeuft", n == 1, n)
    if ablegen:
        minimiert("F49")
    # Ueber das Programmmenue: ein minimiertes Fenster nimmt keine Tasten an
    r = app("click last menu item of menu 1 of menu bar item 2 of menu bar 1"); time.sleep(6); v = klein(); bild("beenden")
    ok("F49: Frage im Browserfenster, Fenster wieder da", s.proc.poll() is None and v == "false", (r, v))
    taste(53); time.sleep(3)
    ok("F49: Abbrechen laesst Lunera offen", s.proc.poll() is None)


ziel = os.path.join(a.work, "..", "alltag-downloads"); os.makedirs(ziel, exist_ok=True)
srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), H); srv.daemon_threads = True
threading.Thread(target=srv.serve_forever, daemon=True).start()
URL = "http://localhost:%d/datei" % srv.server_port
s = Shooter(a); s.extra_prefs = {"browser.download.folderList": 2, "browser.download.dir": os.path.abspath(ziel), "browser.download.useDownloadDir": True, "network.proxy.type": 0}
try:
    s.start()
    for n, f in (("F37", letzter_tab), ("F71", neustart), ("F50", rueckfrage), ("F49", beenden)):
        if n in ("F50", "F49") and not s.kann_minimieren():
            print("HINWEIS", n, "mit abgelegtem Fenster hier nicht pruefbar, siehe Gegenprobe")
            if n == "F49":
                teil(n, lambda: beenden(False))
            continue
        teil(n, f)
finally:
    s.stop()
print("Fehler:", len(fehler), fehler)
sys.exit(1 if fehler else 0)
