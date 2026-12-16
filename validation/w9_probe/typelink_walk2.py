import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128),(0x1b51120,0x1751120,31740)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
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
def type_name(desc_va):
    o = va2any(desc_va)
    if o is None: return None
    str_off = struct.unpack_from('<i', data, o+0x28)[0]
    if abs(str_off) > 0x4000000: return None
    return dec_name(NAME_BASE + str_off)
def equal(desc_va):
    o=va2any(desc_va)
    return struct.unpack_from('<Q', data, o+0x18)[0]

TL_OFF, TL_SZ = 0x1751120, 31740
count=0
hits=[]
for i in range(0, TL_SZ, 4):
    off = struct.unpack_from('<i', data, TL_OFF+i)[0]
    d = TYPES + off
    n = type_name(d)
    count+=1
    if n and ('attribute' in n or n.startswith('[1]') or n.startswith('[2]') or n.startswith('[3]')):
        hits.append((d, n, equal(d)))
print('total typelinks', count)
for d,n,eq in sorted(hits):
    if 'attribute' in n or 'otel' in n:
        print(hex(d), hex(eq) if eq else '-', n)
