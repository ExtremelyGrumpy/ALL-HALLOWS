import struct, os

SWF = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\allhallows_raw.swf"
OUTDIR = r"C:\Users\Anthony\Documents\Default Project\rev_allhallows\scripts"
os.makedirs(OUTDIR, exist_ok=True)

buf = open(SWF, "rb").read()

def read_rect(b, pos):
    nbits = b[pos] >> 3
    return pos + (5 + nbits * 4 + 7) // 8

def iter_tags(b, pos, end, depth=0, sprite_id=0):
    """Yield (tag_code, payload_start, length, depth, sprite_id)."""
    while pos < end - 1:
        hdr = struct.unpack("<H", b[pos:pos+2])[0]
        code, length = hdr >> 6, hdr & 0x3F
        pos += 2
        if length == 0x3F:
            length = struct.unpack("<I", b[pos:pos+4])[0]
            pos += 4
        yield code, pos, length, depth, sprite_id
        if code == 39:  # DefineSprite -> recurse
            sid = struct.unpack("<H", b[pos:pos+2])[0]
            # sprite header: id(2) framecount(2) then tags
            yield from iter_tags(b, pos + 4, pos + length, depth + 1, sid)
        pos += length

def read_actions(b, pos, end):
    """Parse AVM1 action records; yield (offset_in_payload, code, length, payload)."""
    while pos < end:
        code = b[pos]
        pos += 1
        if code >= 0x80:
            length = struct.unpack("<H", b[pos:pos+2])[0]
            pos += 2
        else:
            length = 0
        yield code, b[pos:pos+length]
        pos += length

pos = read_rect(buf, 8) + 4
main_end = len(buf) - 2
doaction_n = 0
sprite_scripts = {}

for code, start, length, depth, sid in iter_tags(buf, pos, main_end):
    payload = buf[start:start+length]
    if code == 12:  # DoAction
        doaction_n += 1
        name = f"DoAction_main_{doaction_n:02d}_frame_{doaction_n}.txt"
        with open(os.path.join(OUTDIR, name), "wb") as f:
            f.write(payload)
        print("DoAction main", doaction_n, "len", length)
    elif code == 59:  # DoInitAction
        sid2 = struct.unpack("<H", payload[:2])[0]
        with open(os.path.join(OUTDIR, f"DoInitAction_sprite_{sid2}.txt"), "wb") as f:
            f.write(payload[2:])
        print("DoInitAction sprite", sid2, "len", length - 2)
    elif code == 34 and depth == 0:  # DefineButton2 may contain actions
        # char id(2), flags(2), then optional ActionOffset etc. - actions at end when flags&1
        flags = struct.unpack("<H", payload[2:4])[0]
        if flags & 1:
            # walk button records to find action offset
            p = 4
            while True:
                rb = payload[p]
                if rb == 0:
                    p += 1
                    break
                # state flags(1) charid(2) depth(2) matrix(variable) ... easier: skip via char id + depth + matrix+colorvector
                p += 1 + 2 + 2
                # parse matrix
                nbits = (payload[p] >> 3) + (payload[p] >> 3)  # rough, may be off
                # Matrix: HasScale bit, HasRotate bit, then NTranslateBits
                bits = payload[p]
                has_scale = (bits >> 7) & 1
                has_rotate = (bits >> 6) & 1
                # need bit reader - fall back to brute force scan for end marker
                break
            # brute force: action offset field precedes actions; scan from end
            # last 2 bytes before end: ActionOffset; actions end with ActionEnd 0x00
            # find ActionEnd by scanning backwards for 0x00 after condition
            # simpler: parse forward with a proper bit reader
            class BR:
                def __init__(s, data, p): s.d, s.p, s.bit = data, p, 0
                def ub(s, n):
                    v = 0
                    for _ in range(n):
                        v = (v << 1) | ((s.d[s.p] >> (7 - s.bit)) & 1)
                        s.bit += 1
                        if s.bit == 8: s.bit, s.p = 0, s.p + 1
                    return v
            br = BR(payload, p)
            while True:
                st = br.ub(8)
                if st == 0: break
                br.ub(16); br.ub(16)  # charid, depth
                has_scale = br.ub(1); has_rotate = br.ub(1); nt = br.ub(1)
                # Matrix
                if has_scale: br.ub(16)
                if has_rotate: br.ub(16)
                br.ub(5 + 0)  # NTranslateBits marker
                tb = br.ub(0) if False else 0
                # hmm: NTranslateBits is 5 bits read
                # re-read properly:
                pass
            # Fallback brute force: assume actions are the trailing region.
            # ActionOffset is 2 bytes right before first action record; find by scanning
            # for a u16 equal to remaining length. Try every alignment.
            found = False
            for ap in range(4, len(payload) - 2):
                aoff = struct.unpack("<H", payload[ap:ap+2])[0]
                if ap + 2 + aoff == len(payload) - 1:  # actions end with single 0x00
                    acts = payload[ap+2:]
                    n = sum(1 for c, d in read_actions(payload, ap+2, len(payload)))
                    if n > 0:
                        with open(os.path.join(OUTDIR, f"ButtonActions_char_{struct.unpack('<H', payload[:2])[0]}.txt"), "wb") as f:
                            f.write(acts)
                        print("Button2 char", struct.unpack("<H", payload[:2])[0], "actions", n)
                        found = True
                    break
            if not found:
                print("Button2 char", struct.unpack("<H", payload[:2])[0], "no actions found")

print("done")
