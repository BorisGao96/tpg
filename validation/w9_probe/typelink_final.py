import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128),(0x1b51120,0x1751120,31740)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
# moduledata: textsectmap at 280? Layout per go1.21 runtime/type.go moduledata:
# 280..328 textsectmap[3] (each 24B? no, textsect = {vaddr u64, end u64, baseoffset u64} = 24B each; 3 = 72B)
# Observed: 280 0x1aefbc0? that doesn't look like textsect. Let's align with observed values:
# 336=1, 344=1 -> buildVersion? No: pattern "1,1" at 336/344 could be textsectmap[0]={401000? no}.
# Simpler: typelinks slice = {0x1b51120, 7935, 7935} seen at 352/360/368. itablinks {0x1b58d20,1430,1430} at 376/384/392.
TL_PTR, TL_LEN = 0x1b51120, 7935
TYPES = 0x21fa0e0
NAME_BASE = 0xeab000
def dec_name(va):
    o = va2any(va)
    if o is None: return None
    b0 = data[o]
    if b0 & 0x80:
        nlen = struct.unpack_from('<H',data,o)[0] & 0x7fff; st=2
    else:
        nlen = b0 & 0x7f; st=1
    return data[o+st:o+st+nlen].decode('utf-8','replace')
def equal(d):
    o=va2any(d); return struct.unpack_from('<Q',data,o+0x18)[0]
def kind(d):
    return data[va2any(d)+0x19] & 0x1f
def tname(d):
    o = va2any(d)
    str_off = struct.unpack_from('<i', data, o+0x28)[0]
    return dec_name(NAME_BASE+str_off)

tl_off_file = va2any(TL_PTR)
hits=[]
for i in range(TL_LEN):
    off = struct.unpack_from('<i', data, tl_off_file+i*4)[0]
    d = TYPES + off
    try:
        n = tname(d)
    except Exception:
        n = None
    if n and 'otel' in n:
        hits.append((d,kind(d),equal(d),n))
print(len(hits),'otel-typed typelinks')
for d,k,eq,n in sorted(hits):
    print(hex(d),'kind',k,'eq',hex(eq) if eq else '-','|',n)
