#!/usr/bin/env python3
"""Dialog "Seite speichern" auf dem Mac. Gegenprobe: eine leere fremde App oeffnet denselben Dialog von Apple. Haengt auch sie, liegt es am Rechner.
sichern.py --bin <lumen> --out <ordner> --work <ordner>. Braucht keine macOS-Erlaubnis."""
import argparse
import os
import re
import subprocess
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from screenshots import Shooter  # noqa: E402

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args()
a.lang, a.scheme = "en", "light"
os.makedirs(a.out, exist_ok=True)
FREMD = r"""
import AppKit
let app = NSApplication.shared; app.setActivationPolicy(.regular)
DispatchQueue.main.async {
  let t = Date(); let p = NSSavePanel(); p.nameFieldStringValue = "probe.html"
  print("Dialog gebaut nach", Date().timeIntervalSince(t)); fflush(stdout)
  p.begin { _ in exit(0) }
  print("Dialog gerufen nach", Date().timeIntervalSince(t)); fflush(stdout)
}
app.run()
"""
FENSTER = r"""
import CoreGraphics
import Foundation
for w in CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? [] {
  let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
  if (b["Width"] ?? 0) > 200, (b["Height"] ?? 0) > 100, (w[kCGWindowLayer as String] as? Int ?? 0) < 25 { print(w[kCGWindowNumber as String] ?? 0, w[kCGWindowOwnerName as String] ?? "", Int(b["Width"]!), Int(b["Height"]!)) }
}
"""


def lauf(*x, t=60):
    try:
        r = subprocess.run(x, capture_output=True, text=True, timeout=t)
        return (r.stdout + r.stderr).strip()
    except (subprocess.TimeoutExpired, OSError) as e:
        return "nicht ausgefuehrt: %s" % e


def bauen(name, quelle):
    ziel = os.path.join(a.out, name)
    with open(ziel + ".swift", "w") as f:
        f.write(quelle)
    r = lauf("swiftc", ziel + ".swift", "-o", ziel, t=180)
    if not os.path.exists(ziel):
        print("NEIN %s nicht gebaut: %s" % (name, r[-300:]))
        sys.exit(1)
    return ziel


def stapel(pid, name):
    t = lauf("/usr/bin/sample", str(pid), "2", t=60)
    with open(os.path.join(a.out, name + "-stapel.txt"), "w") as f:
        f.write(re.sub(r"/Users/[^/\s]+", "/Users/x", t))
    return {k: t.count(k) for k in ("ISIconManager", "NSSavePanel", "nsFilePicker", "ModalLoop", "mach_msg")}


def neu(vorher):
    return [z for z in lauf(wer).splitlines() if z not in vorher]


wer, fremd = bauen("fenster", FENSTER), bauen("fremd", FREMD)
print("System:", lauf("sw_vers", "-productVersion"), lauf("uname", "-m"), flush=True)
v = lauf(wer).splitlines()
q = subprocess.Popen([fremd], stdout=subprocess.PIPE, text=True)
time.sleep(12)
f = neu(v)
print("STAND fremde App: Fenster %s, %s" % (f or "keins", stapel(q.pid, "fremd")))
q.kill()
aus = q.communicate()[0].strip().replace("\n", "; ")
fremd_gut = bool(f) and "gerufen" in aus
print("       ", aus, flush=True)

s = Shooter(a)
gut = False
try:
    s.start()
    s.m.run("const t = W().gBrowser.addTrustedTab(args[0]); W().gBrowser.selectedTab = t; await loaded(t, 1500); return 1;", "data:text/html,<title>Probe</title><p>Probe")
    v = lauf(wer).splitlines()
    s.m.run("W().setTimeout(() => W().document.getElementById('Browser:SavePage').doCommand(), 500); return 1;")
    time.sleep(12)
    f = neu(v)
    print("STAND Lunera: Fenster %s, %s" % (f or "keins", stapel(s.proc.pid, "lunera")))
    wort = []
    d = threading.Thread(target=lambda: wort.append(s.m.run("return 1;")), daemon=True)
    d.start()
    d.join(15)
    print("        Lunera antwortet dabei:", bool(wort), flush=True)
    gut = bool(f)
finally:
    if s.proc:
        s.proc.kill()
if gut:
    print("ok Seite speichern: Dialog ist offen")
elif not fremd_gut:
    print("NICHT GEPRUEFT Seite speichern: auch die fremde App bekommt auf diesem Rechner keinen Dialog")
else:
    print("NEIN Seite speichern: fremde App bekommt den Dialog, Lunera nicht")
sys.stdout.flush()
os._exit(0 if gut or not fremd_gut else 1)
