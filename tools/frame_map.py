import struct

RAW = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows_raw.swf"
buf = open(RAW, "rb").read()

def read_rect(b, pos):
    return pos + (5 + (b[pos] >> 3) * 4 + 7) // 8

# main timeline only, track frame counter through ShowFrame
pos = read_rect(buf, 8) + 4
end = len(buf) - 2
frame = 1
labels = {}
exports = {}
while pos < end - 1:
    hdr = struct.unpack("<H", buf[pos:pos+2])[0]
    code, ln = hdr >> 6, hdr & 0x3F
    pos += 2
    if ln == 0x3F:
        ln = struct.unpack("<I", buf[pos:pos+4])[0]
        pos += 4
    p = buf[pos:pos+ln]
    if code == 43:  # FrameLabel
        name = p.rstrip(b"\x00").decode("latin1")
        labels[frame] = name
    elif code == 56:  # ExportAssets
        cnt = struct.unpack("<H", p[:2])[0]
        for i in range(cnt):
            cid = struct.unpack("<H", p[2+i*2:4+i*2])[0]
            s = p[2+cnt*2+i*2:]
            name = s.split(b"\x00")[0].decode("latin1")
            exports[cid] = name
    elif code == 1:
        frame += 1
    elif code == 0:
        break
    pos += ln

print("FRAME LABELS (main timeline):")
for f, n in sorted(labels.items()):
    print(f"  frame {f:3d}  ->  {n}")

print("\nEXPORTED SYMBOLS (ExportAssets):")
for cid, n in sorted(exports.items()):
    print(f"  char {cid:4d}  =  {n}")
