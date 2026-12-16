import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
# moduledata is in .noptrdata/.data; find by searching for a pointer to pclntab 0x1b5b9e0 followed by plausible fields
# simpler: search .noptrdata for the value 0x1b5b9e0
NOPTR_VA, NOPTR_OFF, NOPTR_SZ = 0x21fa0e0, 0x1dfa0e0, 292450
DATA_VA, DATA_OFF, DATA_SZ = 0x2241760, 0x1e41760, 130960
for va, off, sz in ((NOPTR_VA,NOPTR_OFF,NOPTR_SZ),(DATA_VA,DATA_OFF,DATA_SZ)):
    pat = struct.pack('<Q', 0x1b5b9e0)
    pos = 0
    while True:
        i = data.find(pat, off+pos, off+sz)
        if i < 0: break
        pos = i - off + 1
        print('moduledata candidate at VA', hex(va + i - off))
