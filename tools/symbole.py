"""Erzeugt Lunera/IconData.swift und das App-Symbol aus den Symbolen des Desktop-Browsers (nur lesen).
Aufruf: python tools/symbole.py <Ordner icons> <workspaces-ui.js> [Vorschau.png]"""
import math, re, sys, pathlib
import xml.etree.ElementTree as ET
from PIL import Image, ImageDraw

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAMES = "back forward reload x tabs plus dots settings bookmark star history globe lock trash edit check home layers shield external upload copy info chevronRight broom warn search monitor palette translate contrast sidebar".split()

# Symbole, die nur die Fassungen fuer das Handy haben.
EXTRA = {"mask": '<path fill="none" d="M4 10H20M7 10L9 5H15L17 10M10.5 15H13.5"/><circle fill="none" cx="8" cy="15.5" r="2.5"/><circle fill="none" cx="16" cy="15.5" r="2.5"/>',
         "download": '<path fill="none" d="M12 4V15M8 11L12 15L16 11M5 19.5H19"/>'}

def tokens(d):
    i, out, cmd, n = 0, [], None, 0
    num = re.compile(r"[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?")
    while i < len(d):
        c = d[i]
        if c in " ,\n\t": i += 1; continue
        if c.isalpha(): out.append(c); cmd = c; n = 0; i += 1; continue
        if cmd in "aA" and n % 7 in (3, 4): out.append(float(c)); i += 1; n += 1; continue
        m = num.match(d, i); out.append(float(m.group())); i = m.end(); n += 1
    return out

def arc(x1, y1, rx, ry, phi, fa, fs, x2, y2):
    if (x1, y1) == (x2, y2): return []
    if not rx or not ry: return [("L", x2, y2)]
    p = math.radians(phi); c, s = math.cos(p), math.sin(p)
    dx, dy = (x1 - x2) / 2, (y1 - y2) / 2
    a, b = c * dx + s * dy, -s * dx + c * dy
    lam = a * a / rx ** 2 + b * b / ry ** 2
    if lam > 1: rx *= math.sqrt(lam); ry *= math.sqrt(lam)
    q = max(0, (rx * ry) ** 2 - (rx * b) ** 2 - (ry * a) ** 2) / ((rx * b) ** 2 + (ry * a) ** 2)
    k = math.sqrt(q) * (-1 if fa == fs else 1)
    cx, cy = k * rx * b / ry, -k * ry * a / rx
    X, Y = c * cx - s * cy + (x1 + x2) / 2, s * cx + c * cy + (y1 + y2) / 2
    t1 = math.atan2((b - cy) / ry, (a - cx) / rx); t2 = math.atan2((-b - cy) / ry, (-a - cx) / rx)
    dt = t2 - t1
    if fs and dt < 0: dt += 2 * math.pi
    if not fs and dt > 0: dt -= 2 * math.pi
    n = max(1, math.ceil(abs(dt) / (math.pi / 2) - 1e-9)); h = dt / n; f = 4 / 3 * math.tan(h / 4)
    out = []
    pt = lambda u, v: (c * rx * u - s * ry * v + X, s * rx * u + c * ry * v + Y)
    for i in range(n):
        u, v = t1 + i * h, t1 + (i + 1) * h
        out.append(("C", *pt(math.cos(u) - f * math.sin(u), math.sin(u) + f * math.cos(u)),
                    *pt(math.cos(v) + f * math.sin(v), math.sin(v) - f * math.cos(v)), *pt(math.cos(v), math.sin(v))))
    return out

def path(d):
    t = tokens(d); i = 0; x = y = sx = sy = 0; cmd = None; last = None; out = []
    def take(n):
        nonlocal i
        v = t[i:i + n]; i += n; return v
    while i < len(t):
        if isinstance(t[i], str): cmd = t[i]; i += 1
        r = cmd.islower(); u = cmd.upper(); ox, oy = (x, y) if r else (0, 0)
        if u == "Z": out.append(("Z",)); x, y = sx, sy; last = None; continue
        if u == "M":
            a = take(2); x, y = a[0] + ox, a[1] + oy; sx, sy = x, y; out.append(("M", x, y)); cmd = "l" if r else "L"; last = None
        elif u == "L": a = take(2); x, y = a[0] + ox, a[1] + oy; out.append(("L", x, y)); last = None
        elif u == "H": x = take(1)[0] + ox; out.append(("L", x, y)); last = None
        elif u == "V": y = take(1)[0] + oy; out.append(("L", x, y)); last = None
        elif u in "CS":
            if u == "C": a = take(6); c1 = (a[0] + ox, a[1] + oy); a = a[2:]
            else: a = take(4); c1 = (2 * x - last[0], 2 * y - last[1]) if last else (x, y)
            last = (a[0] + ox, a[1] + oy); x, y = a[2] + ox, a[3] + oy; out.append(("C", *c1, *last, x, y))
        elif u == "A":
            a = take(7); nx, ny = a[5] + ox, a[6] + oy; out += arc(x, y, a[0], a[1], a[2], a[3], a[4], nx, ny); x, y = nx, ny; last = None
        else: raise SystemExit("Unbekannt: " + cmd)
    return out

def circle(cx, cy, r): return path(f"M{cx-r} {cy}A{r} {r} 0 0 1 {cx+r} {cy}A{r} {r} 0 0 1 {cx-r} {cy}Z")
def rect(x, y, w, h, r): return path(f"M{x+r} {y}H{x+w-r}A{r} {r} 0 0 1 {x+w} {y+r}V{y+h-r}A{r} {r} 0 0 1 {x+w-r} {y+h}H{x+r}A{r} {r} 0 0 1 {x} {y+h-r}V{y+r}A{r} {r} 0 0 1 {x+r} {y}Z")

def shapes(svg):
    root = ET.fromstring(svg); out = []
    def walk(e, m, fill):
        tr = e.get("transform")
        if tr:
            for f, a in re.findall(r"(\w+)\(([^)]*)\)", tr):
                v = [float(k) for k in re.split(r"[ ,]+", a.strip())]
                if f == "translate": m = (m[0], m[1] + m[0] * v[0], m[2] + m[0] * v[1])
                elif f == "scale": m = (m[0] * v[0], m[1], m[2])
                else: raise SystemExit(f)
        g = {k: e.get(k) for k in e.keys()}; tag = e.tag.split("}")[-1]
        if g.get("fill"): fill = g["fill"] != "none"
        n = lambda k: float(g.get(k, 0))
        s = {"path": lambda: path(g["d"]), "circle": lambda: circle(n("cx"), n("cy"), n("r")),
             "rect": lambda: rect(n("x"), n("y"), n("width"), n("height"), n("rx"))}.get(tag)
        if s: out.append((fill, [(c[0], *[v * m[0] + m[1 + j % 2] for j, v in enumerate(c[1:])]) for c in s()]))
        for k in e: walk(k, m, fill)
    vb = [float(v) for v in root.get("viewBox").split()]
    walk(root, (24 / vb[2], 0, 0), False)
    return out

def fmt(sh): return "|".join(("F " if f else "S ") + " ".join(c[0] + "".join(" " + f"{v:.2f}".rstrip("0").rstrip(".") for v in c[1:]) for c in p) for f, p in sh)

def flat(p):
    lines, cur = [], []
    for c in p:
        if c[0] == "M": cur = [c[1:]]; lines.append(cur)
        elif c[0] == "L": cur.append(c[1:])
        elif c[0] == "Z": cur.append(cur[0])
        else:
            a = cur[-1]
            for k in range(1, 13):
                t = k / 12; w = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t ** 3)
                pts = (a, c[1:3], c[3:5], c[5:7]); cur.append(tuple(sum(w[q] * pts[q][z] for q in range(4)) for z in (0, 1)))
    return lines

def stroke(d, p, k, ox, oy, w, col):
    for l in flat(p):
        q = [(x * k + ox, y * k + oy) for x, y in l]; d.line(q, fill=col, width=round(w), joint="curve")
        for x, y in q: d.ellipse((x - w / 2, y - w / 2, x + w / 2, y + w / 2), fill=col)

if __name__ == "__main__":
    src, js = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]).read_text("utf8")
    icons = {n: shapes((src / f"{n}.svg").read_text("utf8")) for n in NAMES}
    icons |= {n: shapes(f'<svg viewBox="0 0 24 24">{b}</svg>') for n, b in EXTRA.items()}
    block = js[js.index("  ICONS: {"):js.index("EMOJI_ICONS")]
    space = {k: shapes(f'<svg viewBox="0 0 24 24">{b}</svg>') for k, b in re.findall(r"^\s+(\w+): \[\"[^\"]+\", '([^']+)'\]", block, re.M)}
    out = "// Erzeugt von tools/symbole.py, nicht von Hand aendern.\nenum IconData {\n  static let ui: [String: String] = [\n"
    out += "".join(f'    "{k}": "{fmt(v)}",\n' for k, v in icons.items()) + "  ]\n  static let space: [String: String] = [\n"
    out += "".join(f'    "{k}": "{fmt(v)}",\n' for k, v in space.items()) + "  ]\n  static let spaceOrder = [" + ", ".join(f'"{k}"' for k in space) + "]\n}\n"
    (ROOT / "Lunera/IconData.swift").write_text(out, "utf8", newline="\n")
    al = [*icons.items(), *space.items()]; sheet = Image.new("RGB", (900, 560), "#12171c"); d = ImageDraw.Draw(sheet)
    for i, (n, sh) in enumerate(al):
        x, y = i % 10 * 88 + 14, i // 10 * 105 + 10
        for f, p in sh: stroke(d, p, 2.5, x, y, 4.4, "#e6eaed")
        d.text((x, y + 68), n, fill="#97a3ad")
    if len(sys.argv) > 3: sheet.save(sys.argv[3])
    n = 4096; im = Image.new("RGB", (n, n), "#14181B"); s = n / 100
    stroke(ImageDraw.Draw(im), path("M30,15 V48 A34,34 0 0 0 64,82 H84"), s * .72, n * .14, n * .14, 17 * s * .72, "#B9C3CA")
    p = ROOT / "Lunera/Assets.xcassets/AppIcon.appiconset"; p.mkdir(parents=True, exist_ok=True)
    im.resize((1024, 1024), Image.LANCZOS).save(p / "icon.png")
    print(len(icons), "Symbole,", len(space), "Space-Symbole")
