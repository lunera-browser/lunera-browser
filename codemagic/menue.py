#!/usr/bin/env python3
"""Fenster hell und dunkel vom Browser selbst gezeichnet (Schloss in der Leiste), dazu die berechneten Werte des Hauptmenues. Das Systemglas ist so nicht zu sehen."""
import argparse
import os
import re
import sys

L = os.path.join(os.getcwd(), ".github", "lunera")
sys.path.insert(0, L)
from screenshots import Shooter  # noqa: E402

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang = "en"
q = open(os.path.join(L, "mac_glas.py"), encoding="utf-8").read()
offen = re.search(r'^APPMENUE = "(.*?)"$', q, re.M).group(1)
farben = re.search(r'^FARBEN = """(.*?)"""', q, re.M | re.S).group(1)
gut = True
for a.scheme in ("light", "dark"):
    s = Shooter(a)
    try:
        s.start(); s.front(); s.render("fenster-" + a.scheme)
        r = s.m.run(offen); v = s.m.run(farben); print("Menue", a.scheme, r, v, flush=True)
        gut = gut and r == "open" and v["material"] != "none"
        s.m.run("W().document.getElementById('appMenu-popup').hidePopup(); await sleep(400); return 1;")
    finally:
        s.stop()
sys.exit(0 if gut else 1)
