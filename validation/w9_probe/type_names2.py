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
def rd32(va):
    o=va2any(va); return struct.unpack_from('<i',data,o)[0]

NAME_BASE = 0xeab000  # rodata start per memory recipe
def dec_name(va):
    o = va2any(va)
    if o is None: return None
    b0 = data[o]
    if b0 & 0x80:
        nlen = struct.unpack_from('<H',data,o)[0] & 0x7fff; st=2
    else:
        nlen = b0 & 0x7f; st=1
    return data[o+st:o+st+nlen].decode('utf-8','replace')

def kind(desc_va):
    return data[va2any(desc_va)+0x19] & 0x1f

def type_name(desc_va):
    str_off = rd32(desc_va+0x28)
    return dec_name(NAME_BASE + str_off)

# rtype: size@0, ptrdata@8, hash@12, tflag@16, align@17, fieldAlign@18, kind@19, equal@0x20?? 
# Verify layout: memory says str @rtype+40 (0x28). equal would be at +0x20 then? 8+8+4+1+1+1+1(pad)=24 -> equal@0x18, gcdata@0x20, str@0x28, ptrToThis@0x2c. 
# But our earlier scan found eq value at +0x18. consistent: equal@0x18, str@0x28. good.

for label,d in [('Value-eq found desc',0xeaf658),('KeyValue-eq found desc',0xeaf660),
                ('[1] found',0xeaf670),('[2] found',0xeae0d0),('[3] found',0xeaf678),
                ('[10] found',0xeaf668)]:
    print(label, hex(d), 'kind', kind(d), 'name:', type_name(d))

# elem of each array
for d in (0xeaf670,0xeae0d0,0xeaf678,0xeaf668):
    elem = rd64(d+0x30)
    ln = rd64(d+0x40)
    print(hex(d),'-> elem',hex(elem),type_name(elem) or f'kind{kind(elem)}','len',ln)
