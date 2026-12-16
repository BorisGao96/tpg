import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128),(0x1b51120,0x1751120,31740)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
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

tl_off_file = va2any(0x1b51120)
off0 = struct.unpack_from('<i', data, tl_off_file)[0]
print('first typelink off', hex(off0))

d = 0xeaf660
o = va2any(d)
str_off = struct.unpack_from('<i', data, o+0x28)[0]
print('KeyValue desc 0xeaf660 str_off', hex(str_off), repr(dec_name(NAME_BASE+str_off)))
# If name decodes, str_off relative to rodata 0xeab000. Check descs around 0xeaf658-0xeaf6b0 names:
for dd in (0xeaf658,0xeaf660,0xeaf668,0xeaf670,0xeaf678,0xeaf680,0xeaf688,0xeaf690,0xeaf698,0xeaf6a0,0xeaf6a8):
    oo = va2any(dd)
    so = struct.unpack_from('<i', data, oo+0x28)[0]
    eq = struct.unpack_from('<Q', data, oo+0x18)[0]
    print(hex(dd), 'eq', hex(eq), 'name', repr(dec_name(NAME_BASE+so)))
