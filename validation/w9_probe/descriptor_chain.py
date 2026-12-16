import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
def rd64(va):
    o=va2any(va); return struct.unpack_from('<Q',data,o)[0]
def rd32s(va):
    o=va2any(va); return struct.unpack_from('<i',data,o)[0]
NAME_BASE=0xeab000
def dec_name(va):
    o = va2any(va)
    if o is None: return None
    b0=data[o]
    if b0&0x80:
        nlen=struct.unpack_from('<H',data,o)[0]&0x7fff; st=2
    else:
        nlen=b0&0x7f; st=1
    return data[o+st:o+st+nlen].decode('utf-8','replace')

# The cluster 0xeaf658..0xeaf6a8: str_off at +0x28 read as 0xbea620 for 0xeaf660 — that's an eq func addr! 
# Layout mismatch: my offset for 'str' is wrong. Real go1.21 abi.Type:
# size 0, ptrdata 8, hash 12, tflag 16, align 17, fieldAlign 18, kind 19, equal 20? no...
# equal must be pointer-aligned. If equal is at +0x20 (we found eq at +0x18 though...). 
# Let's just dump raw 64-byte window of the KeyValue desc:
d=0xeaf660
o=va2any(d)
raw=data[o:o+0x50]
print('raw:', raw.hex())
print('size', hex(struct.unpack_from('<Q',raw,0)[0]))
print('ptrdata', hex(struct.unpack_from('<Q',raw,8)[0]))
print('hash', hex(struct.unpack_from('<I',raw,12)[0]))
print('tflag/align/fieldAlign/kind', raw[16],raw[17],raw[18],hex(raw[19]))
print('word@0x18', hex(struct.unpack_from('<Q',raw,0x18)[0]))
print('word@0x20', hex(struct.unpack_from('<Q',raw,0x20)[0]))
print('word@0x28', hex(struct.unpack_from('<Q',raw,0x28)[0]))
print('word@0x30', hex(struct.unpack_from('<Q',raw,0x30)[0]))
print('word@0x38', hex(struct.unpack_from('<Q',raw,0x38)[0]))
print('word@0x40', hex(struct.unpack_from('<Q',raw,0x40)[0]))
print('word@0x48', hex(struct.unpack_from('<Q',raw,0x48)[0]))
