#!/usr/bin/env python3
"""Mac: jedes Kuerzel mit echten Tastendruecken ausloesen, mit amerikanischer und deutscher Belegung,
auf einer Webseite, in einem Textfeld der Seite und in der Adressleiste. Befehle der <key>-Elemente werden
nur aufgezeichnet und angehalten; Lunera-eigene und fest eingebaute Kuerzel laufen wirklich."""
import argparse, http.server, json, os, subprocess, threading, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "out", "work", "layout"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "en", "light"
DE = a.layout == "de"
fehler = []
zeilen = []

HELFER = r"""
import Carbon
import CoreGraphics
import Foundation
let v = CommandLine.arguments
func lay(_ id: String) -> Bool {
  let l = TISCreateInputSourceList([kTISPropertyInputSourceID as String: id] as CFDictionary, true).takeRetainedValue() as! [TISInputSource]
  guard let s = l.first else { return false }
  TISEnableInputSource(s)
  return TISSelectInputSource(s) == noErr
}
if v[1] == "layout" { print(lay(v[2])) }
if v[1] == "zieh" || v[1] == "klick" {
  let f = v[2] == "cmd" ? CGEventFlags.maskCommand : v[2] == "ctrl" ? CGEventFlags.maskControl : CGEventFlags()
  let q = CGPoint(x: Double(v[3])!, y: Double(v[4])!)
  func m(_ t: CGEventType, _ p: CGPoint) { let e = CGEvent(mouseEventSource: nil, mouseType: t, mouseCursorPosition: p, mouseButton: .left)!; e.flags = f; e.post(tap: .cghidEventTap); usleep(60000) }
  m(.mouseMoved, q); m(.leftMouseDown, q)
  if v[1] == "zieh" { for i in 1...8 { m(.leftMouseDragged, CGPoint(x: q.x + Double(i * 10), y: q.y + Double(i * 5))) } ; m(.leftMouseUp, CGPoint(x: q.x + 80, y: q.y + 40)) } else { m(.leftMouseUp, q) }
}
"""
# Tastencodes der Tasten nach ihrer Lage (US-Beschriftung)
CODE = dict(zip("asdfhgzxcv", (0, 1, 2, 3, 4, 5, 6, 7, 8, 9)))
CODE.update({"b": 11, "q": 12, "w": 13, "e": 14, "r": 15, "y": 16, "t": 17, "1": 18, "2": 19, "3": 20, "4": 21, "6": 22, "5": 23, "=": 24, "9": 25, "7": 26, "-": 27, "8": 28, "0": 29,
             "]": 30, "o": 31, "u": 32, "[": 33, "i": 34, "p": 35, "l": 37, "j": 38, "k": 40, ",": 43, "/": 44, "n": 45, "m": 46, ".": 47,
             "Tab": 48, "Backspace": 51, "Escape": 53, "Home": 115, "PageUp": 116, "PageDown": 121, "Left": 123, "Right": 124})
CODE.update({"F%d" % (i + 1): c for i, c in enumerate((122, 120, 99, 118, 96, 97, 98, 100, 101, 109, 103, 111))})
MODS = {"Ctrl": "command", "Control": "control", "Alt": "option", "Shift": "shift"}


def ok(name, v, info=""):
    if not v:
        fehler.append(name)
    zeilen.append({"name": name, "ok": bool(v), "info": str(info)})
    print("OK    " if v else "FEHLER", name, info, flush=True)


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=30)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def druck(combo):
    """Druckt die Kombination so, wie sie auf der gewaehlten Tastatur liegt; False, wenn es das Zeichen dort nicht gibt"""
    teile = combo.split("+")
    k = {"Plus": "+", "Minus": "-", "Comma": ",", "Period": "."}.get(teile[-1], teile[-1])
    k = k.lower() if len(k) == 1 else k
    mods = [MODS[t] for t in teile[:-1]]
    if DE:
        if k in "[]":
            return False
        k = {"y": "z", "z": "y", "-": "/", "+": "]"}.get(k, k)
    elif k == "+":
        k = "="
        mods.append("shift")
    u = " using {%s}" % ", ".join(m + " down" for m in mods) if mods else ""
    r = osa('tell application "System Events" to key code %d%s' % (CODE[k], u))
    if r:
        print("   ", combo, r)
    time.sleep(0.35)
    return True


class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        b = b"<!doctype html><meta charset=utf-8><title>Test</title><body style='height:300vh'><p>Test</p><textarea id=t rows=5 cols=60></textarea>"
        self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(b)

    def log_message(self, *_):
        pass


srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), H)
threading.Thread(target=srv.serve_forever, daemon=True).start()
URL = "http://127.0.0.1:%d/" % srv.server_port
s = Shooter(a)
SPOT = "return W().document.documentElement.hasAttribute('lunera-spotlight');"


def inhalt(js):
    s.m.cmd("Marionette:SetContext", {"value": "content"})
    try:
        r = s.m.cmd("WebDriver:ExecuteScript", {"script": js, "args": []})
        return r.get("value") if isinstance(r, dict) else r
    finally:
        s.m.cmd("Marionette:SetContext", {"value": "chrome"})


def fokus(wo):
    if wo == "Adressleiste":
        s.m.run("W().gURLBar.focus(); W().gURLBar.value = 'abc'; return 1;")
        return
    s.m.run("W().gBrowser.selectedBrowser.focus(); return 1;")
    inhalt("document.activeElement.blur(); return 1;" if wo == "Seite" else "const t = document.getElementById('t'); t.value = 'abc'; t.focus(); t.setSelectionRange(3, 3); return 1;")


try:
    os.makedirs(a.work, exist_ok=True)
    s.start()
    hw = os.path.join(os.path.dirname(s.work), "helfer")
    if not os.path.exists(hw):
        open(hw + ".swift", "w").write(HELFER)
        print(subprocess.run(["swiftc", "-O", hw + ".swift", "-o", hw], capture_output=True, text=True).stderr[-300:])
    print("Belegung:", subprocess.run([hw, "layout", "com.apple.keylayout." + ("German" if DE else "US")], capture_output=True, text=True).stdout.strip())
    s.m.run("const w = W(); const t = w.gBrowser.addTrustedTab(args[0]); w.gBrowser.selectedTab = t; await loaded(t, 500); return 1;", URL)
    s.m.cmd("WebDriver:SwitchToWindow", {"handle": s.m.run("const { NavigableManager: N } = ChromeUtils.importESModule('chrome://remote/content/shared/NavigableManager.sys.mjs'); return N.getIdForBrowser(W().gBrowser.selectedBrowser);"), "focus": True})
    s.front()

    # 1. alle <key>-Elemente: Befehl aufzeichnen und anhalten
    keys = s.m.run("""
      const w = W(), { LuneraKeys: L } = ChromeUtils.importESModule("chrome://browser/content/LuneraKeys.sys.mjs");
      w.__tasten = [];
      w.addEventListener("command", e => { w.__tasten.push(e.target.id, e.sourceEvent?.target?.id, e.target.getAttribute?.("key")); e.stopImmediatePropagation(); e.preventDefault(); }, true);
      return [...w.document.querySelectorAll("#mainKeyset > key[id], #devtoolsKeyset > key[id]")]
        .filter(k => k.getAttribute("internal") != "true" && k.getAttribute("disabled") != "true")
        .map(k => ({ id: k.id, cmd: k.getAttribute("command"), combo: L.ofElement(k), aus: w.document.getElementById(k.getAttribute("command") || "")?.getAttribute("disabled") == "true" })).filter(k => k.combo);""")
    belegt = {}
    for k in keys:
        belegt.setdefault("+".join(sorted(k["combo"].split("+"))), []).append(k["id"])
    print("mehrfach belegt:", [v for v in belegt.values() if len(v) > 1])
    system = {"Ctrl+Q", "Ctrl+H", "Ctrl+M", "Ctrl+Alt+H", "Control+Ctrl+Q", "Ctrl+Shift+3", "Ctrl+Shift+4", "Ctrl+Shift+5", "Ctrl+Space", "Control+Ctrl+Space", "Ctrl+Tab", "Ctrl+Shift+Q"}
    eigen = s.m.run("return ChromeUtils.importESModule('chrome://browser/content/LuneraKeys.sys.mjs').LuneraKeys.KEYS;")
    alle = [k["combo"] for k in keys] + list(eigen.values())
    ok("kein Kuerzel auf einer Systemtaste", not [c for c in alle if c in system], [c for c in alle if c in system])
    ok("eigene Kuerzel sonst frei", not [c for c in eigen.values() if "+".join(sorted(c.replace("{n}", "1").split("+"))) in belegt], eigen)
    ohne = []
    for wo in ("Seite", "Textfeld", "Adressleiste"):
        fokus(wo)
        for k in keys:
            c = k["combo"]
            letzte = c.split("+")[-1]
            # F11 gehoert macOS (Schreibtisch zeigen)
            if letzte == "F11" or letzte not in CODE and letzte.lower() not in CODE and letzte not in ("Plus", "Minus", "Comma", "Period"):
                print("nicht gedrueckt:", c, k["id"])
                continue
            # im Textfeld gehoeren diese Tasten dem Text
            if wo != "Seite" and k["id"] in ("goBackKb", "goForwardKb", "goHome", "key_sanitize_mac", "key_stop", "key_aboutProcesses"):
                continue
            s.m.run("W().__tasten.length = 0; return 1;")
            if not druck(c):
                ohne.append(c); continue
            r = s.m.run("return W().__tasten.filter(Boolean);")
            if k["aus"] and not r:
                print("Befehl hier gesperrt:", wo, c, k["id"]); continue
            ok("%s %s %s" % (wo, c, k["id"]), k["id"] in r or (k["cmd"] and k["cmd"] in r), r)
        if wo == "Textfeld":
            ok("Textfeld unveraendert", inhalt("return document.getElementById('t').value;") == "abc", inhalt("return document.getElementById('t').value;"))
    print("auf dieser Tastatur nicht erreichbar:", sorted(set(ohne)))

    # 2. ⌥ erzeugt weiter Zeichen
    fokus("Textfeld"); time.sleep(1)
    inhalt("""window.__ev = []; for (const n of ["keydown", "keypress", "input"]) window.addEventListener(n, e => window.__ev.push(n + ":" + (e.key || e.data) + (e.altKey ? "+alt" : "") + (e.defaultPrevented ? "!" : "")), true); return 1;""")
    LAGE = "const t = document.getElementById('t'); return [t.value, document.activeElement?.id, document.hasFocus(), (window.__ev || []).join(' ')];"
    osa('tell application "System Events" to key code 7'); time.sleep(0.5); l = inhalt(LAGE)
    ok("Gegenprobe: x kommt im Textfeld an", l and l[0] == "abcx", l)
    fokus("Textfeld"); time.sleep(0.5)
    for t in ([37, 23, 26] if DE else [19, 23, 26]):
        osa('tell application "System Events" to key code %d using {option down}' % t); time.sleep(0.3)
    v = inhalt("return document.getElementById('t').value;")
    ok("⌥ schreibt Zeichen", v == ("abc@[|" if DE else "abc™∞¶"), [v, inhalt(LAGE)])
finally:
    s.stop()

# 3. neuer Start ohne Aufzeichnung: Lunera-eigene, fest eingebaute und Systemkuerzel wirklich ausfuehren
s = Shooter(a)
try:
    s.start()
    s.m.run("const w = W(); for (let i = 0; i < 2; i++) { const t = w.gBrowser.addTrustedTab(args[0]); w.gBrowser.selectedTab = t; await loaded(t, 300); } return 1;", URL)
    s.m.cmd("WebDriver:SwitchToWindow", {"handle": s.m.run("const { NavigableManager: N } = ChromeUtils.importESModule('chrome://remote/content/shared/NavigableManager.sys.mjs'); return N.getIdForBrowser(W().gBrowser.selectedBrowser);"), "focus": True})
    s.front()
    for wo in ("Seite", "Textfeld", "Adressleiste"):
        fokus(wo)
        druck("Ctrl+Shift+K"); time.sleep(0.8); ok(wo + ": Suchfeld auf", s.m.run(SPOT))
        if wo == "Seite":
            subprocess.run(["screencapture", "-x", os.path.join(s.out, "suchfeld-%s.png" % a.layout)])
        druck("Ctrl+Shift+K"); time.sleep(0.8); ok(wo + ": Suchfeld zu", not s.m.run(SPOT))
        fokus(wo); druck("Control+Q"); time.sleep(0.5); ok(wo + ": Control Q bleibt frei", not s.m.run(SPOT))
    for wo in ("Seite", "Textfeld", "Adressleiste"):
        fokus(wo); n = s.m.run("return W().gBrowser.tabs.length;"); druck("Ctrl+Shift+L"); time.sleep(2)
        r = s.m.run("return [W().gBrowser.tabs.length, W().gBrowser.currentURI.spec, [...W().document.querySelectorAll('panel')].filter(p => p.state == 'open').map(p => p.id)];")
        ok(wo + ": Vault oeffnet", r[2] or r[0] > n or r[1].startswith("moz-extension:"), r)
        if wo == "Seite":
            subprocess.run(["screencapture", "-x", os.path.join(s.out, "vault-%s.png" % a.layout)])
        druck("Escape")
        if r[0] > n or r[1].startswith("moz-extension:"):
            s.m.run("const w = W(); if (w.gBrowser.tabs.length > args[0]) w.gBrowser.removeTab(w.gBrowser.selectedTab); await sleep(500); return 1;", n)
    s.m.run("const g = W().gLumenSpaces; W().__sp = []; g.active = () => true; g.list = () => [{ id: '1' }, { id: '2' }, { id: '3' }]; g.switchTo = x => W().__sp.push(x); g.step = x => W().__sp.push('schritt' + x); return 1;")
    for wo in ("Seite", "Textfeld", "Adressleiste"):
        fokus(wo)
        for c, soll in (("Control+Ctrl+1", "1"), ("Control+Ctrl+3", "3"), ("Control+Ctrl+Left", "schritt-1"), ("Control+Ctrl+Right", "schritt1"), ("Control+Alt+1", None)):
            s.m.run("W().__sp.length = 0; return 1;"); druck(c); r = s.m.run("return W().__sp;")
            ok("%s: Space %s" % (wo, c), r == ([soll] if soll else []), r)
        if wo == "Textfeld":
            v = inhalt("return document.getElementById('t').value;"); ok("Space-Tasten schreiben nichts", v == "abc", [v])
    TAB = "return W().gBrowser.tabContainer.selectedIndex;"
    s.m.run("W().gBrowser.selectedTab = W().gBrowser.tabs[1]; await sleep(500); return 1;"); s.front()
    for c, soll in (("Control+Tab", 2), ("Control+Shift+Tab", 1), ("Ctrl+Alt+Right", 2), ("Ctrl+Alt+Left", 1)):
        druck(c); time.sleep(0.4); r = s.m.run(TAB); ok("Tab " + c, r == soll, r)
    druck("Control+Shift+PageDown"); time.sleep(0.4); r = s.m.run(TAB); ok("Tab verschieben", r == 2, r)
    # Fenster mit gedrueckter Befehlstaste ziehen, Control-Klick bleibt das Kontextmenue
    POS = "const w = W(); return [w.screenX, w.screenY, w.outerWidth, w.outerHeight, w.mozInnerScreenX, w.mozInnerScreenY];"
    v = s.m.run(POS); x, y = v[0] + v[2] * 0.6, v[1] + v[3] * 0.8
    subprocess.run([hw, "zieh", "cmd", str(x), str(y)]); time.sleep(1); n = s.m.run(POS)
    ok("Befehlstaste zieht das Fenster", abs(n[0] - v[0] - 80) < 25 and abs(n[1] - v[1] - 40) < 25, (v[:2], n[:2]))
    subprocess.run([hw, "klick", "ctrl", str(n[0] + v[2] * 0.6), str(n[1] + v[3] * 0.8)]); time.sleep(1)
    ok("Control-Klick oeffnet das Kontextmenue", s.m.run("return W().document.getElementById('contentAreaContextMenu').state;") in ("open", "showing")); druck("Escape"); druck("Escape")
    s.front(); druck("Control+Ctrl+F"); time.sleep(4); ok("Vollbild an", s.m.run("return W().fullScreen;")); druck("Control+Ctrl+F"); time.sleep(4); ok("Vollbild aus", not s.m.run("return W().fullScreen;"))
    SICHT = 'tell application "System Events" to get visible of (first process whose unix id is %d)' % s.proc.pid
    druck("Ctrl+M"); time.sleep(2); ok("Befehl M legt ab", s.m.run("return W().windowState == W().STATE_MINIMIZED;")); s.m.run("W().restore(); return 1;"); time.sleep(2)
    s.front(); druck("Ctrl+H"); time.sleep(2); r = osa(SICHT); ok("Befehl H blendet aus", r == "false", r); s.front(); time.sleep(1)
    druck("Ctrl+Comma"); time.sleep(3); ok("Befehl Komma oeffnet die Einstellungen", "settings.html" in s.m.run("return W().gBrowser.currentURI.spec;"))
    s.front(); druck("Ctrl+Q"); time.sleep(8); ok("Befehl Q beendet", s.proc.poll() is not None)
finally:
    s.stop()
    subprocess.run([hw, "layout", "com.apple.keylayout.US"])
json.dump(zeilen, open(os.path.join(a.out, "tasten-%s.json" % a.layout), "w"), ensure_ascii=False, indent=1)
print("Fehler:", len(fehler), fehler)
