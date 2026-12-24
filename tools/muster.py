"""Erzeugt Lunera/PatternData.swift aus den Vorlagen fuer Mosaik und Sterne (nur lesen).
Aufruf: python tools/muster.py <Ordner mit den fuenf SVG>"""
import pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = pathlib.Path(sys.argv[1])
DOTS = {"dunkel": ["#ffffff", "#dbe7ff", "#bcd3ff", "#fff0dc"], "hell": ["#1d3f7d", "#2b5299", "#41619c"]}

def mosaic():
    s = (SRC / "streifen-mosaik.svg").read_text("utf8"); out = []
    for d in re.findall(r' d="(.*?)"', s):
        cells = re.findall(r"M([\d.]+) ([\d.]+)h([\d.]+)", d)
        # Rechts vom Feld ist nie etwas zu sehen.
        out.append(" ".join(f"{int(float(x) / 10)} {int(float(y) / 10)} {round(float(g) * 10)}" for x, y, g in cells if float(x) < 1400))
    assert len(out) == 10
    return out

def sky(name, look):
    s = (SRC / f"{name}-{look}.svg").read_text("utf8"); edge = int(re.search(r'width="(\d+)"', s)[1]); out = []
    for x, y, r, f, o in re.findall(r'<circle cx="(.*?)" cy="(.*?)" r="(.*?)" fill="(.*?)"(?: fill-opacity="(.*?)")?/>', s):
        x, y = float(x), float(y)
        # Am Rand stehen Doppel fuer die Gegenseite, die App legt die Felder selbst aneinander.
        if not (0 <= x < edge and 0 <= y < edge): continue
        kind = 8 + int(f[6]) if f.startswith("url") else DOTS[look].index(f)
        out.append(f"{round(x * 10)} {round(y * 10)} {round(float(r) * 100)} {kind} {round(float(o or 1) * 100)}")
    return edge, " ".join(out), len(out)

t = "// Erzeugt von tools/muster.py, nicht von Hand aendern.\nenum PatternData {\n"
t += "  // Je Stufe: Spalte, Zeile, Groesse in Zehnteln.\n  static let mosaic: [String] = [\n" + "".join(f'    "{m}",\n' for m in mosaic()) + "  ]\n"
t += "  // Je Stern: x und y in Zehnteln, Radius in Hundertsteln, Farbe (ab 8 Leuchten), Deckkraft in Prozent.\n"
for look, name in (("dunkel", "night"), ("hell", "day")):
    a = [sky(n, look) for n in ("sterne-fein", "sterne-gross")]; print(name, [(e, n) for e, _, n in a])
    t += f"  static let {name}: [(edge: Int, dots: String)] = [\n" + "".join(f'    (edge: {e}, dots: "{d}"),\n' for e, d, _ in a) + "  ]\n"
(ROOT / "Lunera/PatternData.swift").write_text(t + "}\n", "utf8", newline="\n")
