import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
def va2any(va):
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128),(0x1b51120,0x1751120,31740)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None
TL_PTR = 0x1b51120
# types base for typelink offsets: entries gave 0x227f9e0 = TYPES + 0x85900. So offsets are relative to... 0x227f9e0-TYPES=0x85900. Hmm types 0x21fa0e0 + 0x85900. but types end at 0x2241742. So types base for offsets is not 0x21fa0e0.
# Try base = 0x21fa0e0? gave out of .rodata... The actual type descs seem to be at 0x227xxxx (in .bss? no, .bss starts 0x2261700 - but these are runtime-generated types? No - static types.
# Wait: maybe I misread moduledata. types @192 = 0x21fa0e0 was my assumption from an earlier run where rd(192) returned 0x21fa0e0. And md3 dump shows 192->0x21fa0e0, 200->0x2241742, 208->0x2241760(rodata). And gofunc 216 -> 0x22616f0.
# But typelink entries pointing to 0x227f9e0 etc are beyond etypes... unless offsets are relative to types=0x21fa0e0 AND descs beyond etypes exist (unlikely).
# Alternative: typelink offsets relative to rodata base 0x2241760: 0x227f9e0-0x2241760=0x3E280 < 13259824. Types in rodata beyond 'etypes'? etypes=0x2241742 is .noptrdata end. Hmm but Go puts static type descriptors in .rodata... but rodata per moduledata = 0x2241760? That's .data start actually.
# Confusion. Empirical: entry0 off = 0x85900? compute actual first entry value:
tl_off_file = va2any(TL_PTR)
off0 = struct.unpack_from('<i', data, tl_off_file)[0]
print('first typelink off', hex(off0), 'target', hex(TYPES+off0))
# try to find base such that TYPES+off is wrong but base+off in rodata near other known descs (0xeaf660 KeyValue known!)
# known desc KeyValue 0xeaf660 with name decode via NAME_BASE worked? test:
d = 0xeaf660
o = va2any(d)
str_off = struct.unpack_from('<i', data, o+0x28)[0]
print('KeyValue str_off', hex(str_off), repr(dec_name(NAME_BASE+str_off)))
