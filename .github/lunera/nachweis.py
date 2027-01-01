#!/usr/bin/env python3
"""nachweis.py <Resources der App> <Quellbaum> <Liste>: jede genannte Datei muss in einer der beiden omni.ja mit genau dem Inhalt des Quellstands stehen, und nirgends mit einem anderen"""
import hashlib, os, sys, zipfile
res, src, nur = sys.argv[1], sys.argv[2], open(sys.argv[3], encoding="utf-8").read().split()
# In parent/ und child/ gibt es gleiche Namen: dort zaehlt der Ordner mit
name = lambda n: "/".join(n.split("/")[-2:]) if n.split("/")[-2:-1] and n.split("/")[-2] in ("parent", "child") else n.rsplit("/", 1)[-1]
f, gut = {}, bool(nur)
for ja in ("omni.ja", "browser/omni.ja"):
    with zipfile.ZipFile(os.path.join(res, ja)) as z:
        for n in z.namelist():
            f[ja + "!" + n] = z.read(n) if name(n) in {name(x) for x in nur} else None
for n in nur:
    soll = hashlib.sha256(open(os.path.join(src, n), "rb").read()).hexdigest()
    da = {k: hashlib.sha256(v).hexdigest() for k, v in f.items() if v is not None and name(k.split("!", 1)[1]) == name(n)}
    ok = bool(da) and set(da.values()) == {soll}; gut &= ok
    print("NACHWEIS %s %s\n  Quelle %s" % ("gleich" if ok else "VERSCHIEDEN", n, soll))
    for k, h in da.items():
        print("  Paket  %s %s" % (h, k))
sys.exit(0 if gut else 1)
