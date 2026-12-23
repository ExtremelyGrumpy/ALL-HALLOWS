import struct, os, re

RAW = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows_raw.swf"
buf = open(RAW, "rb").read()

# collect all DoAction-ish payloads recursively, tagging their origin
def read_rect(b, pos):
    return pos + (5 + (b[pos] >> 3) * 4 + 7) // 8

def collect(b, pos, end, path):
    out = []
    while pos < end - 1:
        hdr = struct.unpack("<H", b[pos:pos+2])[0]
        code, ln = hdr >> 6, hdr & 0x3F
        pos += 2
        if ln == 0x3F:
            ln = struct.unpack("<I", b[pos:pos+4])[0]
            pos += 4
        payload = b[pos:pos+ln]
        if code == 39:
            sid = struct.unpack("<H", payload[:2])[0]
            out += collect(b, pos + 4, pos + ln, path + [f"sprite{sid}"])
        elif code in (12, 59):
            out.append((path, code, payload))
        pos += ln
    return out

start = read_rect(buf, 8) + 4
blobs = collect(buf, start, len(buf) - 2, ["main"])

def strings_of(p):
    # crude: extract printable ascii runs
    return [s.decode("ascii", "ignore") for s in re.findall(rb"[\x20-\x7e]{3,}", p)]

hits = 0
for path, code, payload in blobs:
    text = b" ".join(payload.split(b"\x00"))
    if b"hitTest" in payload or b"tracer" in payload.lower():
        hits += 1
        strs = strings_of(payload)
        joined = " | ".join(s for s in strs if len(s) > 2)
        print("###", "/".join(path), "code", code, "len", len(payload))
        print(joined[:600])
        print()
print("total blobs with hitTest/tracer:", hits, "of", len(blobs))
