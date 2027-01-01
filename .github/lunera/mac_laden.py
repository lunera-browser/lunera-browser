#!/usr/bin/env python3
"""Erster Download nach frischem Start, mehrere Fassungen und Zielordner im Wechsel auf demselben Rechner. Klickt in keine Abfrage von macOS."""
import argparse
import os
import shutil
import subprocess
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from screenshots import MAC, Shooter  # noqa: E402
from verify import Check  # noqa: E402

LADEN = """
  const { Downloads } = ChromeUtils.importESModule("resource://gre/modules/Downloads.sys.mjs");
  const w = W(), P = w.DownloadsPanel, list = await Downloads.getList(Downloads.ALL), los = Date.now(), t = () => Math.round((Date.now() - los) / 100) / 10;
  const zeit = {}, luecken = []; let letzte = Date.now();
  const takt = w.setInterval(() => { const n = Date.now(); if (n - letzte > 1500) luecken.push([Math.round((letzte - los) / 100) / 10, Math.round((n - letzte) / 100) / 10]); letzte = n; }, 200);
  const sicht = { onDownloadAdded() { zeit.angelegt ??= t(); }, onDownloadChanged(d) { zeit.geaendert ??= t(); if (d.succeeded) zeit.fertig ??= t(); if (d.error) zeit.fehler = d.error.message; } };
  await list.addView(sicht);
  w.gBrowser.selectedTab = w.gBrowser.addTab(args[0], { triggeringPrincipal: SYS });
  for (let i = 0; i < 320; i++) { await sleep(250); if (P.isPanelShowing) zeit.feld ??= t(); if ((zeit.fertig || zeit.fehler) && (zeit.feld || t() - (zeit.fertig || 0) > 10)) break; }
  await sleep(4000);
  let bild = 0; for (let i = 0; i < 20; i++) { const a = Date.now(); await Promise.race([new Promise(x => w.requestAnimationFrame(x)), sleep(3000)]); bild = Math.max(bild, Date.now() - a); }
  w.clearInterval(takt); await list.removeView(sicht);
  const d = (await list.getAll())[0];
  return { zeit, luecken, bild, ziel: d?.target.path || "", symbol: w.document.querySelector("#downloadsListBox .downloadTypeIcon")?.getAttribute("src") || "" };"""


def durchgang(a, nr, name, bin_, ordner):
    p = argparse.Namespace(bin=bin_, lang="en", scheme="light", out=os.path.join(a.out, "%d-%s-%s" % (nr, name, ordner)), work=os.path.join(a.work, str(nr), "p"), only="", video="")
    print("\n== %s Durchgang %d: %s, Ziel %s, Last %.0f" % (time.strftime("%T"), nr, name, ordner, os.getloadavg()[0]), flush=True)
    c = Check(p)
    if ordner == "Downloads":
        c.extra_prefs.update({"browser.download.dir": None, "browser.download.folderList": 1})
    von = time.strftime("%Y-%m-%d %H:%M:%S")
    r, fehler, t = None, "", time.time()
    ende = threading.Event()
    try:
        Shooter.start(c)
        c.m.cmd("WebDriver:SetTimeouts", {"script": 230000})
        c.m.s.settimeout(240)
        c.front()
        if name == "ohnedock":
            # Wie der Vorschlag: kein Fortschritt am Dock-Symbol, sonst dieselbe Fassung
            c.m.run("""const { DownloadsTaskbar: D } = ChromeUtils.importESModule("moz-src:///browser/components/downloads/DownloadsTaskbar.sys.mjs");
              D.registerIndicator = async () => {}; D.resetBetweenTests(); return 1;""")
        wache = c.wache("laden")
        # Bildschirm nach 20 und 60 Sekunden: zeigt, ob macOS auf eine Antwort wartet
        threading.Thread(target=lambda: [ende.wait(s) or subprocess.run(["screencapture", "-x", os.path.join(p.out, "schirm-%d.png" % s)], timeout=60) for s in (20, 40)], daemon=True).start()
        try:
            r = c.m.run(LADEN, "https://www.gutenberg.org/ebooks/11.epub3.images")
        finally:
            wache.set()
            ende.set()
    except Exception as e:
        fehler = (str(e).splitlines() or [repr(e)])[0]
        # Kommt Lunera von allein zurueck?
        try:
            c.m.s.settimeout(120)
            c.m.run("return 1;")
            fehler += ", danach wieder erreichbar nach %d s" % (time.time() - t)
        except Exception:
            fehler += ", bleibt haengen"
    subprocess.run(["screencapture", "-x", os.path.join(p.out, "schirm-ende.png")], timeout=60)
    if r and not fehler:
        c.stop()
    if c.proc and c.proc.poll() is None:
        c.proc.kill()
    c.site.close()
    log = subprocess.run(["log", "show", "--start", von, "--style", "compact", "--predicate", '(process == "tccd" OR process == "UserNotificationCenter") AND (eventMessage CONTAINS[c] "lunera" OR eventMessage CONTAINS[c] "lumen")'], capture_output=True, text=True).stdout
    with open(os.path.join(p.out, "tccd.txt"), "w") as f:
        f.write(log)
    dialog = [z for z in log.splitlines() if "PROMPT" in z.upper() or "SystemPolicyDownloads" in z]
    print("Zugriffsabfrage im Systemprotokoll: %d Zeilen%s" % (len(dialog), "".join("\n   " + z[:260] for z in dialog[:6])), flush=True)
    if r and r["ziel"] and os.path.exists(r["ziel"]):
        os.remove(r["ziel"])
    shutil.rmtree(os.path.join(a.work, str(nr)), ignore_errors=True)
    lang = max([x[1] for x in r["luecken"]] or [0]) if r else 999
    gut = bool(r) and not fehler and lang < 10 and r["bild"] < 3000 and "fertig" in r["zeit"]
    if name != "alt":
        gut = gut and "feld" in r["zeit"] and "lunera-file.svg" in r["symbol"]
    print("%-4s Durchgang %d %s/%s: %s" % ("ok" if gut else "NEIN", nr, name, ordner, r or fehler), flush=True)
    return gut


def main():
    q = argparse.ArgumentParser()
    q.add_argument("--neu", required=True)
    q.add_argument("--alt", required=True)
    q.add_argument("--zuerst", default="neu")
    q.add_argument("--dock", action="store_true")
    q.add_argument("--out", required=True)
    q.add_argument("--work", required=True)
    a = q.parse_args()
    a.out, a.work = os.path.abspath(a.out), os.path.abspath(a.work)
    paar = ["neu", "alt"] if a.zuerst == "neu" else ["alt", "neu"]
    folge = [(n, o) for o in ("eigener", "Downloads", "eigener") for n in paar]
    a.ohnedock = a.neu
    if a.dock:
        folge = [(n, "eigener") for n in ("ohnedock", "neu", "ohnedock", "neu", "ohnedock")]
    erg, los = [], time.time()
    for i, (n, o) in enumerate(folge, 1):
        if time.time() - los > 2100:
            print("NICHT GEPRUEFT Durchgang %d %s/%s: keine Zeit mehr" % (i, n, o), flush=True)
            erg.append((n, False))
            continue
        try:
            erg.append((n, durchgang(a, i, n, getattr(a, n), o)))
        except Exception as e:
            print("NEIN Durchgang %d %s/%s: Pruefung brach ab: %r" % (i, n, o, e), flush=True)
            erg.append((n, False))
    for n in sorted({m for m, _ in erg}):
        print("%s: %d von %d ohne Haenger" % (n, sum(g for m, g in erg if m == n), sum(m == n for m, _ in erg)), flush=True)
    return 0 if all(g for m, g in erg if m == ("ohnedock" if a.dock else "neu")) else 1


if __name__ == "__main__":
    sys.exit(main())
