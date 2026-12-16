import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
NOPTR_VA, NOPTR_OFF = 0x21fa0e0, 0x1dfa0e0
MD = 0x2206900
def rd(off): return struct.unpack_from('<Q', data, NOPTR_OFF + (MD+off-NOPTR_VA))[0]
# runtime.moduledata go1.21 layout:
# pclntable [3]ptr: 0,8,16 ; ftab [3]: 24,32,40 ; findfunctab 48 ; minpc 56 ; maxpc 64
# text 72, etext 80, noptrdata 88, enoptrdata 96, data 104, edata 112,
# bss 120, ebss 128, noptrbss 136, enoptrbss 144, covctrs 152, ecovctrs 160,
# end 168, gcdata 176, gcbss 184, types 192, etypes 200, rodata 208, gofunc 216
for off in range(0, 240, 8):
    print(off, hex(rd(off)))
