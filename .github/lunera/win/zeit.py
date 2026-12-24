"""Setzt Zeitstempel auf einen festen alten Wert, damit ein übernommener Zwischenstand gültig bleibt."""
import os
import sys

FEST = 1577836800
n = 0
for wurzel in sys.argv[1:]:
    for ordner, namen, dateien in os.walk(wurzel):
        namen[:] = [d for d in namen if d not in (".git", "srcdirs", "_virtualenvs")]
        for datei in dateien:
            try:
                os.utime(os.path.join(ordner, datei), (FEST, FEST))
                n += 1
            except OSError as fehler:
                print("übersprungen:", fehler)
print(n, "Dateien")
