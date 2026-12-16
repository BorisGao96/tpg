import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
MOD = 0x2206900
def rd64(va): return struct.unpack_from('<Q', data, va - 0x21fa0e0 + 0x1dfa0e0)[0]
def rd32(va): return struct.unpack_from('<I', data, va - 0x21fa0e0 + 0x1dfa0e0)[0]
# moduledata layout: pclntable[0]=pclntab ptr, files, findfunctab, minpc, maxpc, text, etext, ...
# types is moduledata.types = pclntable[6]? layout: pclntable slice(3 ptrs), ftab slice(3), findfunctab ptr, minpc, maxpc, text, etext, noptrdata, enoptrdata, data, edata, bss, ebss, noptrbss, enoptrbss, covctrs, ecovctrs, end, gcdata, gcbss, types, etypes, rodata, gofunc, ...
# offsets: 0 pclntab, 8,16 (slice), 24 ftab ptr,32,40, 48 findfunctab, 56 minpc, 64 maxpc, 72 text, 80 etext, 88 noptrdata,96 enoptrdata,104 data,112 edata,120 bss,128 ebss,136 noptrbss,144 enoptrbss,152 covctrs,160 ecovctrs,168 end,176 gcdata,184 gcbss,192 types,200 etypes,208 rodata,216 gofunc
types_base = rd64(MOD + 192)
etypes = rd64(MOD + 200)
rodata = rd64(MOD + 208)
gofunc = rd64(MOD + 216)
print('types', hex(types_base), 'etypes', hex(etypes), 'rodata', hex(rodata), 'gofunc', hex(gofunc))

def va2any(va):
    # map VA to file offset via section mapping
    secs = [(0x401000,0x1000,11179505),(0xeab000,0xaab000,13259824),(0x21fa0e0,0x1dfa0e0,292450),(0x2241760,0x1e41760,130960),(0x1b5b9e0,0x175b9e0,6933128)]
    for v,o,s in secs:
        if v<=va<v+s: return o+(va-v)
    return None

def type_name(desc_va):
    str_off = struct.unpack_from('<i', data, va2any(desc_va)+0x28)[0]
    va = types_base + str_off
    o = va2any(va)
    if o is None: return None
    b0 = data[o]
    if b0 & 0x80:
        nlen = struct.unpack_from('<H',data,o)[0] & 0x7fff; st=2
    else:
        nlen = b0 & 0x7f; st=1
    return data[o+st:o+st+nlen].decode('utf-8','replace')

for d in (0xeaf658,0xeaf660,0xeaf668,0xeaf670,0xeaf678,0xeae0d0):
    kind = rd32(d+0x18) >> 24 if False else data[va2any(d)+0x19]
    print(hex(d), 'kind', kind, 'name:', type_name(d))
# also resolve the elem pointers of [1]/[2]/[3]
for d in (0xeaf670,0xeae0d0,0xeaf678):
    elem = rd64(d+0x30)
    print(hex(d), 'elem desc', hex(elem), 'elem name:', type_name(elem))
