import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128),(0x1b51120,0x1751120,31740)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
TL_PTR = 0x1b51120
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
tl_off_file = va2any(TL_PTR)
print('tl file off', hex(tl_off_file))
for i in range(10):
    off = struct.unpack_from('<i', data, tl_off_file+i*4)[0]
    d = TYPES + off
    o = va2any(d)
    if o is None:
        print(i, hex(d), 'OUT OF RANGE'); continue
    str_off = struct.unpack_from('<i', data, o+0x28)[0]
    print(i, hex(d), 'str_off', hex(str_off), repr(dec_name(NAME_BASE+str_off)))
