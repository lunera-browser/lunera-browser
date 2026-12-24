"""Prueft, ob jeder englische Text der App in Words.swift steht und kein Eintrag uebrig ist. Aufruf: python tools/worte.py"""
import glob, io, re, sys

sys.stdout.reconfigure(encoding="utf-8")


def read(s, i):
    """Liest ab dem Anfuehrungszeichen an Stelle i. Eingesetzte Werte werden zu {0}, {1}."""
    out, n = "", 0
    i += 1
    while s[i] != '"':
        if s.startswith("\\(", i):
            depth, i = 1, i + 2
            while depth:
                if s[i] == '"':
                    _, i = read(s, i)
                    continue
                depth += {"(": 1, ")": -1}.get(s[i], 0)
                i += 1
            out += "{%d}" % n
            n += 1
        elif s[i] == "\\":
            out += s[i:i + 2]
            i += 2
        else:
            out += s[i]
            i += 1
    return out, i + 1


used = {}
for f in glob.glob("Lunera/*.swift"):
    if f.endswith("Words.swift"): continue
    s = io.open(f, encoding="utf-8").read()
    for m in re.finditer(r'(?:\.t|\bt|\.word)\(\s*(?=")', s):
        de, i = read(s, m.end())
        i = re.compile(r"\s*,\s*").match(s, i)
        if not i or s[i.end()] != '"': continue
        en, _ = read(s, i.end())
        used.setdefault(en, set()).add((de, f))
    # Namen, die als Paar dastehen: ("Blau", "Blue")
    for m in re.finditer(r'\(\s*(?=")', s):
        try:
            de, i = read(s, m.end())
            j = re.compile(r"\s*,\s*").match(s, i)
            if j and s[j.end()] == '"': used.setdefault(read(s, j.end())[0], set())
        except IndexError: pass

w = io.open("Lunera/Words.swift", encoding="utf-8").read()
keys = {}
for line in w.splitlines():
    if re.match(r'\s+"', line):
        k, i = read(line, line.index('"'))
        rest, j = [], i
        while '"' in line[j:]:
            t, j = read(line, line.index('"', j))
            rest.append(t)
        keys[k] = rest
bad = 0
for k in sorted(k for k, v in used.items() if v and k not in keys):
    bad += 1
    print("fehlt:", k, used[k])
for k, r in keys.items():
    marks = sorted(re.findall(r"\{\d\}", k))
    if len(r) != 7 or any(not t or sorted(re.findall(r"\{\d\}", t)) != marks for t in r):
        bad += 1
        print("falsch:", k, len(r))
    if k not in used: print("unbenutzt:", k)
for k, v in used.items():
    if len({d for d, _ in v}) > 1: print("zwei deutsche Fassungen:", k, {d for d, _ in v})
print(len(keys), "Texte,", bad, "Fehler")
sys.exit(bool(bad))
