"""vergleich.py <a/omni.ja> <b/omni.ja>: nennt alle Dateien, die sich im Inhalt unterscheiden."""
import struct, sys, zlib


def lies(ja):
    raw = open(ja, "rb").read()
    end = raw.rindex(b"PK\x05\x06")
    count, size, pos = struct.unpack("<HII", raw[end + 10:end + 20])
    files = {}
    for _ in range(count):
        meth, = struct.unpack("<H", raw[pos + 10:pos + 12])
        csize, usize, nl, xl, cl = struct.unpack("<IIHHH", raw[pos + 20:pos + 34])
        off, = struct.unpack("<I", raw[pos + 42:pos + 46])
        name = raw[pos + 46:pos + 46 + nl].decode()
        ln, lx = struct.unpack("<HH", raw[off + 26:off + 30])
        data = raw[off + 30 + ln + lx:off + 30 + ln + lx + csize]
        files[name] = zlib.decompress(data, -15) if meth == 8 else data
        assert len(files[name]) == usize, name
        pos += 46 + nl + xl + cl
    return files


a, b = lies(sys.argv[1]), lies(sys.argv[2])
for n in sorted(a.keys() | b.keys()):
    if a.get(n) != b.get(n):
        print("  verschieden:", n, "" if n in a and n in b else "(nur in einer)")
print("%d und %d Dateien verglichen" % (len(a), len(b)))
