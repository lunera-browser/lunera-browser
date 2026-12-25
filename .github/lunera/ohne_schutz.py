#!/usr/bin/env python3
"""ohne_schutz.py <app-ordner> [streng]: sucht die nur private Erweiterung lumen-shield im Paket. streng: Fund bricht ab"""
import os, sys, zipfile
# Kennzeichnende Dateien der Erweiterung, falls sie einmal unter anderem Namen liegt. Die Bruecke der Einstellungsseite (altui/js/lumen-shield-bridge.js) gehoert zum Werbeblocker
def treffer(n):
    n = n.replace(os.sep, "/").lower()
    return "/lumen-shield/" in "/" + n or n.endswith("youtube-adblock.js") or n.endswith("lumen-shield.js") or "lumen-shield@" in n

funde, archive, dateien = [], 0, 0
for d, _, fs in os.walk(sys.argv[1]):
    for f in fs:
        p = os.path.join(d, f); r = os.path.relpath(p, sys.argv[1]); dateien += 1
        if treffer(r):
            funde.append(r)
        if f.endswith((".ja", ".xpi")):
            with zipfile.ZipFile(p) as z:
                archive += 1
                for n in z.namelist():
                    # uBlock Origin darf eigene Dateien beliebig nennen
                    if treffer(n) and not f.endswith(".xpi"):
                        funde.append(r + "!" + n)
                    if f == "omni.ja" and n.endswith("built_in_addons.json") and b"lumen-shield" in z.read(n):
                        funde.append(r + "!" + n)
print("lumen-shield im Paket: %d Funde in %d Dateien und %d Archiven" % (len(funde), dateien, archive))
print("\n".join("  " + x for x in funde[:30]))
if archive < 2:
    print("Zu wenige Archive gefunden, Pruefung zaehlt nicht"); sys.exit(1)
sys.exit(1 if funde and "streng" in sys.argv[2:] else 0)
