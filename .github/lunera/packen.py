#!/usr/bin/env python3
"""packen.py <ordner> <zip>: alles Fertige in genau ein Zip, hoechstens 150 MB, dazu uebersicht.html mit allen Bildern und Filmen."""
import html, os, sys, zipfile

GRENZE = 145 * 1000 * 1000


def packen(ordner, ziel):
    alle = sorted(os.path.relpath(os.path.join(d, x), ordner).replace(os.sep, "/") for d, _, fs in os.walk(ordner) for x in fs if x != "uebersicht.html")
    gross = {f: os.path.getsize(os.path.join(ordner, f)) for f in alle}
    # Passt nicht alles hinein, fallen zuerst die groessten Filme weg, dann die groessten Bilder
    weg, summe = [], sum(gross.values())
    for f in sorted(alle, key=lambda f: (not f.endswith(".mp4"), -gross[f])):
        if summe <= GRENZE:
            break
        weg.append(f); summe -= gross[f]
    dabei = [f for f in alle if f not in weg]
    e = html.escape
    karte = lambda f: '<figure><a href="%s">%s</a><figcaption>%s<br>%.1f MB</figcaption></figure>' % (
        e(f), '<video src="%s" controls muted preload="metadata"></video>' % e(f) if f.endswith(".mp4") else '<img src="%s" loading="lazy" alt="">' % e(f), e(f), gross[f] / 1e6)
    teil = lambda t, l: "<h2>%s (%d)</h2><main>%s</main>" % (t, len(l), "".join(map(karte, l))) if l else ""
    seite = """<!doctype html><html lang="de"><meta charset="utf-8"><title>Lunera Aufnahmen</title><style>body{font:14px system-ui;margin:24px;background:#fff;color:#111}main{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:24px}
figure{margin:0}img,video{max-width:100%%;max-height:320px;outline:1px solid #ccc}figcaption{margin-top:8px;font-variant-numeric:tabular-nums;overflow-wrap:anywhere}h1{font-size:22px}h2{font-size:18px;margin-top:32px}</style>
<h1>Lunera Aufnahmen</h1>%s%s%s</html>""" % ("<p>Zu gross, nicht im Zip: %s</p>" % e(", ".join(weg)) if weg else "",
        teil("Bilder", [f for f in dabei if f.endswith(".png") and "standbild" not in f]), teil("Filme", [f for f in dabei if f.endswith(".mp4")]))
    with zipfile.ZipFile(ziel + ".neu", "w", zipfile.ZIP_STORED) as z:
        for f in dabei:
            z.write(os.path.join(ordner, f), f)
        z.writestr("uebersicht.html", seite)
    os.replace(ziel + ".neu", ziel)
    return os.path.getsize(ziel), weg


if __name__ == "__main__":
    n, weg = packen(*sys.argv[1:3])
    print("Zip %.1f MB%s" % (n / 1e6, ", nicht dabei: " + ", ".join(weg) if weg else ""))
