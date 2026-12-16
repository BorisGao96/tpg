import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF = 0xeab000, 0xaab000
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
def dump(base,n,label):
    print('===',label,hex(base))
    for k in range(0,n,8):
        print(f'  +{k:#04x}', hex(rd64(base+k)))
dump(0xf52940, 0x50, 'desc 0xf52940')
# ptr descriptor layout: ptrtype = { rtype(0x30); elem *rtype @0x30 }
