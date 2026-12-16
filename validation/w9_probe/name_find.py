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

# name strings located: '*[2]attribute.KeyValue' at file 0xadf2dd -> VA = 0xeab000 + (0xadf2dd-0xaab000) = ?
def off2va(off):
    return 0xeab000 + (off - 0xaab000)
names = {}
for s,off in [('Value',None)]:
    pass
# find offsets of the plain name strings too
import re
# locate '*[2]attribute.KeyValue'
for pat in [b'*[2]attribute.KeyValue', b'*[1]attribute.KeyValue', b'*[3]attribute.KeyValue',
            b'attribute.KeyValue', b'attribute.Value', b'attribute.Set', b'[2]attribute.KeyValue']:
    i = data.find(pat, 0xaab000, 0xaab000+13259824)
    while i>=0:
        # name struct = [flag][len] preceding? The rtype str points to the name struct whose first byte is flag, then varint len, then the string. So string starts at flag+1+ (1 or 2).
        # check preceding byte for len match
        L = len(pat)
        # try single-byte varint len at i-1
        if data[i-1] == L:
            va = off2va(i-2)
            print(pat.decode(), 'name-struct VA', hex(va), 'flag', data[i-2])
        i = data.find(pat, i+1, 0xaab000+13259824)
