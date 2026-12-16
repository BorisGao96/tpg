import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF = 0xeab000, 0xaab000
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
# ptrtype: rtype at 0..0x30, elem at +0x30 = 0x10064e0? that's in text? no, 0x10064e0 > rodata. hmm.
# Actually ptr descriptor: {rtype; elem *rtype}. elem = 0x10064e0 seems wrong (outside rodata 0xeab000-0x1b4f430?). rodata spans 0xeab000..0x1b4f430. 0x10064e0 IS within rodata. OK!
elem = 0x10064e0
size = rd64(elem)
print('elem desc', hex(elem), 'size', hex(size), 'equal', hex(rd64(elem+0x18)))
# dump elem descriptor - should be [2]attribute.KeyValue arraytype
for k in range(0,0x50,8):
    print(f'  +{k:#04x}', hex(rd64(elem+k)))
