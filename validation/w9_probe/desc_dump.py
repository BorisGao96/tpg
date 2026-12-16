import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF = 0xeab000, 0xaab000
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
def dump(base, n, label):
    print('===', label, hex(base))
    for k in range(0, n, 8):
        print(f'  +{k:#04x}', hex(rd64(base+k)))
# The ref at 0xeaf670 for Value-eq: if equal@+0x20, desc=0xeaf650. Check sizes to find right alignment.
for cand in (0xeaf650, 0xeaf658, 0xeaf648):
    dump(cand, 0x40, f'cand Value desc {hex(cand)}')
