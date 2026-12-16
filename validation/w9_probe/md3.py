import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
NOPTR_VA, NOPTR_OFF = 0x21fa0e0, 0x1dfa0e0
MD = 0x2206900
def rd(off): return struct.unpack_from('<Q', data, NOPTR_OFF + (MD+off-NOPTR_VA))[0]
# continue dump: 240..400
for off in range(240, 420, 8):
    v = rd(off)
    print(off, hex(v), v if v < 0x10000 else '')
