import zlib, struct

SRC = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows.swf"
DST = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows_raw.swf"

data = open(SRC, "rb").read()
sig, ver, flen = data[:3], data[3], struct.unpack("<I", data[4:8])[0]
print("sig:", sig, "version:", ver, "declared uncompressed length:", flen)

body = zlib.decompress(data[8:])
out = b"FWS" + data[3:8] + body
open(DST, "wb").write(out)
print("decompressed bytes:", len(out), "(expected", flen, ")")

# --- walk the tag stream (header contains a variable-length RECT, parse it) ---
def read_rect(buf, pos):
    nbits = buf[pos] >> 3
    total_bits = 5 + nbits * 4
    return pos + (total_bits + 7) // 8

pos = read_rect(out, 8)
frame_rate = struct.unpack("<H", out[pos:pos+2])[0] / 256
frame_count = struct.unpack("<H", out[pos+2:pos+4])[0]
pos += 4
print(f"stage fps={frame_rate} frames={frame_count}")
counts = {}
while pos < len(out) - 2:
    hdr = struct.unpack("<H", out[pos:pos+2])[0]
    code, length = hdr >> 6, hdr & 0x3F
    pos += 2
    if length == 0x3F:
        length = struct.unpack("<I", out[pos:pos+4])[0]
        pos += 4
    counts[code] = counts.get(code, 0) + 1
    if code == 0:
        break
    pos += length
print("reached end cleanly:", pos <= len(out) - 2, "at", pos, "of", len(out))

names = {0:"End",1:"ShowFrame",2:"DefineShape",4:"PlaceObject",9:"SetBackgroundColor",10:"DefineFont",11:"DefineText",
         12:"DoAction",14:"DefineSound",18:"SoundStreamHead",19:"SoundStreamBlock",20:"DefineBitsLossless",21:"DefineBitsJPEG",
         22:"DefineShape2",26:"PlaceObject2",28:"RemoveObject2",32:"DefineShape3",33:"DefineText2",34:"DefineButton2",
         35:"DefineBitsJPEG2",36:"DefineBitsLossless2",37:"DefineEditText",39:"DefineSprite",41:"ProductInfo",
         43:"FrameLabel",45:"SoundStreamHead2",46:"DefineMorphShape",48:"DefineFont2",56:"ExportAssets",57:"ImportAssets",
         58:"EnableDebugger",59:"DoInitAction",65:"ScriptLimits",69:"FileAttributes",76:"SymbolClass",82:"DoABC",
         86:"DefineSceneAndFrameLabelData",87:"DefineBinaryData",88:"DefineButtonSound"}
print("\ntag code : total payload bytes (count)")
for code, size in sorted(counts.items(), key=lambda kv: -kv[1]):
    print(f"{code:4d} {names.get(code,'?'):>28s} : {size:8d}")
