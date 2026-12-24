"""Erzeugt Lunera/IconData.swift und das App-Symbol aus den Symbolen des Desktop-Browsers (nur lesen).
Die Zeichen der Spaces stehen hier in SPACES.
Aufruf: python tools/symbole.py <Ordner icons> [Vorschau.png], nur das App-Symbol: python tools/symbole.py --symbol"""
import math, re, sys, pathlib
import xml.etree.ElementTree as ET
from PIL import Image, ImageDraw

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAMES = "back forward reload x tabs plus dots settings bookmark star history globe lock trash edit check home layers shield external upload copy info chevronRight broom warn search monitor palette translate contrast sidebar".split()

# Symbole, die nur die Fassungen fuer das Handy haben.
EXTRA = {"mask": '<path fill="none" d="M4 10H20M7 10L9 5H15L17 10M10.5 15H13.5"/><circle fill="none" cx="8" cy="15.5" r="2.5"/><circle fill="none" cx="16" cy="15.5" r="2.5"/>',
         "download": '<path fill="none" d="M12 4V15M8 11L12 15L16 11M5 19.5H19"/>',
         "print": '<path fill="none" d="M7 8.500V4H17V8.500"/><path fill="none" d="M7 17H6.200A2.700 2.700 0 0 1 3.500 14.300V11.200A2.700 2.700 0 0 1 6.200 8.500H17.800A2.700 2.700 0 0 1 20.500 11.200V14.300A2.700 2.700 0 0 1 17.800 17H17"/><path fill="none" d="M7 14H17V20.500H7Z"/>',
         "sound": '<path fill="none" d="M11.500 5.500L7.500 9H5A1.500 1.500 0 0 0 3.500 10.500V13.500A1.500 1.500 0 0 0 5 15H7.500L11.500 18.500Z"/><path fill="none" d="M15 9.200C16.600 10.800 16.600 13.200 15 14.800M17.700 6.500C20.800 9.600 20.800 14.400 17.700 17.500"/>',
         # Platz fuer die Zahl der Tabs, deshalb groesser als sheets.
         "tabs": '<rect fill="none" x="2.250" y="6.750" width="15" height="14.500" rx="3.750"/><path fill="none" d="M7.500 3h10.500a3.750 3.750 0 0 1 3.750 3.750v9"/>',
         "sheets": '<rect fill="none" x="3.5" y="7.5" width="13" height="13" rx="3.500"/><path fill="none" d="M8 3.750h8.750a3.500 3.500 0 0 1 3.500 3.500V16"/>'}

# Linie in der Schriftfarbe, Teile mit fill="c" in der Farbe des Space.
SPACES = {
    "home": '<path fill="c" d="M9.300 20.500v-4.800a2.700 2.700 0 0 1 5.400 0v4.800Z"/><path d="M4 11.300c0-.8.300-1.500.9-2l5.200-4.700a2.800 2.800 0 0 1 3.800 0l5.200 4.700c.6.5.9 1.200.9 2v6.400a2.800 2.800 0 0 1-2.800 2.800H6.800A2.800 2.800 0 0 1 4 17.700Z"/>',
    "work": '<path fill="c" d="M3.500 13h17v3.800a3.200 3.200 0 0 1-3.200 3.200H6.700a3.200 3.200 0 0 1-3.200-3.200Z"/><path d="M6.700 7.500h10.600a3.200 3.200 0 0 1 3.200 3.200v6.100a3.200 3.200 0 0 1-3.200 3.200H6.700a3.200 3.200 0 0 1-3.200-3.200v-6.100a3.200 3.200 0 0 1 3.200-3.200ZM8.700 7.500V6.600A2.600 2.600 0 0 1 11.300 4h1.400a2.600 2.600 0 0 1 2.600 2.600v.9"/>',
    "code": '<path fill="c" d="M12.240 5.690A1.300 1.300 0 0 1 14.760 6.310L11.760 18.310A1.300 1.300 0 0 1 9.240 17.690Z"/><path d="M7.5 7.5 3 12l4.5 4.5M16.5 7.500 21 12l-4.500 4.500"/>',
    "book": '<path fill="c" d="M12 6.800c1.500-1.500 3.700-2 8-2v13.700c-4.300 0-6.500.5-8 2Z"/><path d="M12 6.800c-1.500-1.500-3.700-2-8-2v13.700c4.300 0 6.500.5 8 2 1.500-1.500 3.700-2 8-2V4.800c-4.300 0-6.500.5-8 2ZM12 6.800v13.700"/>',
    "news": '<rect fill="c" x="6.800" y="7.800" width="4.800" height="4.800" rx="1.300"/><rect x="3.500" y="4.500" width="17" height="15" rx="3.200"/><path d="M14.500 8.600h2.700M14.500 11.800h2.700M7 16h10.200"/>',
    "cart": '<path fill="c" d="M4.900 15h14.200l.4 2.600a2.600 2.600 0 0 1-2.600 2.900H7.100a2.600 2.600 0 0 1-2.600-2.900Z"/><path d="M7.700 8.500h8.600a2.200 2.200 0 0 1 2.200 1.900l1 7.200a2.600 2.600 0 0 1-2.600 2.900H7.100a2.600 2.600 0 0 1-2.600-2.900l1-7.200a2.200 2.200 0 0 1 2.200-1.900ZM8.700 11.300V6.800a3.300 3.300 0 0 1 6.600 0v4.500"/>',
    "travel": '<circle cx="12" cy="12" r="8.5"/><path fill="c" d="M15.13 8.08A0.6 0.6 0 0 1 15.92 8.87L13.85 13.36A1 1 0 0 1 13.36 13.85L8.87 15.92A0.6 0.6 0 0 1 8.08 15.13L10.15 10.64A1 1 0 0 1 10.64 10.15Z"/>',
    "game": '<circle fill="c" cx="16.200" cy="12.500" r="1.900"/><path d="M7.600 7.500h8.800a4.600 4.600 0 0 1 4.500 3.800l.7 4a2.700 2.700 0 0 1-4.700 2.200L15.200 15.500H8.800l-1.700 2a2.700 2.700 0 0 1-4.700-2.200l.7-4a4.600 4.600 0 0 1 4.500-3.800ZM8.200 10.300v4M6.200 12.300h4"/>',
    "music": '<circle fill="c" cx="6.500" cy="17.800" r="2.900"/><circle fill="c" cx="16.500" cy="15.800" r="2.900"/><path d="M9.400 17.800V7.400a2 2 0 0 1 1.600-2l6.800-1.300a1.300 1.300 0 0 1 1.600 1.300v10.400"/>',
    "art": '<circle fill="c" cx="7.800" cy="12" r="1.600"/><circle fill="c" cx="10.300" cy="7.900" r="1.600"/><circle fill="c" cx="15" cy="8.200" r="1.600"/><path d="M12 3.500a8.500 8.500 0 0 0 0 17c1.200 0 1.900-.8 1.900-1.800 0-1.300-1-1.600-1-2.700 0-1 .8-1.700 1.800-1.700h2.200a3.600 3.600 0 0 0 3.600-3.700c0-4-3.800-7.100-8.500-7.100Z"/>',
    "nature": '<path fill="c" d="M5 19 19.500 4.500c.2 9-4.500 14.500-11 14.500Z"/><path d="M5 19c-1-8.500 4-14.300 14.500-14.500C19.700 15 14 20 5 19ZM3.500 20.500 13.500 10.500"/>',
    "heart": '<path fill="c" d="M12 7.400c2-3.500 7.700-2.500 7.700 2.400 0 4.200-4.200 7.500-7.700 9.900Z"/><path d="M12 7.400c-2-3.500-7.700-2.500-7.700 2.400 0 4.200 4.200 7.500 7.700 9.900 3.500-2.400 7.700-5.700 7.700-9.900 0-4.900-5.700-5.900-7.700-2.400Z"/>',
    "idea": '<path fill="c" d="M9.300 16.500h5.400v1.700a2.700 2.700 0 0 1-5.400 0Z"/><path d="M9.300 16.500c0-1-.5-1.700-1.200-2.400a6 6 0 1 1 7.800 0c-.7.700-1.200 1.400-1.200 2.400ZM9.300 16.500v1.700a2.700 2.700 0 0 0 5.400 0v-1.700"/>',
}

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
        if g.get("fill"): fill = {"none": "S", "c": "C"}.get(g["fill"], "F")
        n = lambda k: float(g.get(k, 0))
        s = {"path": lambda: path(g["d"]), "circle": lambda: circle(n("cx"), n("cy"), n("r")),
             "rect": lambda: rect(n("x"), n("y"), n("width"), n("height"), n("rx"))}.get(tag)
        if s: out.append((fill, [(c[0], *[v * m[0] + m[1 + j % 2] for j, v in enumerate(c[1:])]) for c in s()]))
        for k in e: walk(k, m, fill)
    vb = [float(v) for v in root.get("viewBox").split()]
    walk(root, (24 / vb[2], 0, 0), "S")
    return out

def fmt(sh): return "|".join(f + " " + " ".join(c[0] + "".join(" " + f"{v:.2f}".rstrip("0").rstrip(".") for v in c[1:]) for c in p) for f, p in sh)

def flat(p, steps=12):
    lines, cur = [], []
    for c in p:
        if c[0] == "M": cur = [c[1:]]; lines.append(cur)
        elif c[0] == "L": cur.append(c[1:])
        elif c[0] == "Z": cur.append(cur[0])
        else:
            a = cur[-1]
            for k in range(1, steps + 1):
                t = k / steps; w = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t ** 3)
                pts = (a, c[1:3], c[3:5], c[5:7]); cur.append(tuple(sum(w[q] * pts[q][z] for q in range(4)) for z in (0, 1)))
    return lines

def stroke(d, p, k, ox, oy, w, col, steps=12):
    for l in flat(p, steps):
        q = [(x * k + ox, y * k + oy) for x, y in l]; d.line(q, fill=col, width=round(w), joint="curve")
        for x, y in q: d.ellipse((x - w / 2, y - w / 2, x + w / 2, y + w / 2), fill=col)

def icon():
    n = 4096; im = Image.new("RGB", (n, n), "#1C59D6"); s = n / 100
    # Viele kurze Stuecke, sonst sieht man im grossen Symbol Ecken im Bogen.
    stroke(ImageDraw.Draw(im), path("M30,15 V48 A34,34 0 0 0 64,82 H84"), s * .72, n * .14, n * .14, 17 * s * .72, "#FFFFFF", 240)
    p = ROOT / "Lunera/Assets.xcassets/AppIcon.appiconset"; p.mkdir(parents=True, exist_ok=True)
    im.resize((1024, 1024), Image.LANCZOS).save(p / "icon.png")

if __name__ == "__main__":
    if sys.argv[1] == "--symbol": icon(); sys.exit()
    src = pathlib.Path(sys.argv[1])
    icons = {n: shapes((src / f"{n}.svg").read_text("utf8")) for n in NAMES}
    icons |= {n: shapes(f'<svg viewBox="0 0 24 24">{b}</svg>') for n, b in EXTRA.items()}
    space = {k: shapes(f'<svg viewBox="0 0 24 24">{b}</svg>') for k, b in SPACES.items()}
    out = "// Erzeugt von tools/symbole.py, nicht von Hand aendern.\nenum IconData {\n  static let ui: [String: String] = [\n"
    out += "".join(f'    "{k}": "{fmt(v)}",\n' for k, v in icons.items()) + "  ]\n  static let space: [String: String] = [\n"
    out += "".join(f'    "{k}": "{fmt(v)}",\n' for k, v in space.items()) + "  ]\n  static let spaceOrder = [" + ", ".join(f'"{k}"' for k in space) + "]\n}\n"
    (ROOT / "Lunera/IconData.swift").write_text(out, "utf8", newline="\n")
    al = [*icons.items(), *space.items()]; sheet = Image.new("RGB", (900, 560), "#12171c"); d = ImageDraw.Draw(sheet)
    for i, (n, sh) in enumerate(al):
        x, y = i % 10 * 88 + 14, i // 10 * 105 + 10
        for f, p in sh: stroke(d, p, 2.5, x, y, 4.4, "#e6eaed")
        d.text((x, y + 68), n, fill="#97a3ad")
    if len(sys.argv) > 2: sheet.save(sys.argv[2])
    icon()
    print(len(icons), "Symbole,", len(space), "Space-Symbole")
