import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF = 0xeab000, 0xaab000
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
def dec_name(va):
    o = RO_OFF+(va-RO_VA)
    b0=data[o]
    if b0&0x80:
        nlen=struct.unpack_from('<H',data,o)[0]&0x7fff; st=2
    else:
        nlen=b0&0x7f; st=1
    return data[o+st:o+st+nlen].decode('utf-8','replace')
# array desc 0x10064e0: size 0x40 = 2*0x20 (KeyValue size 0x20) ✓
# layout: arraytype = {rtype 0x30? no: rtype is 0x30 in go1.21? Let's verify: str@0x28 → str_off 0xda1200002c8c5?? misaligned.
# read name via str at +0x28 didn't work. try +0x24? dump bytes 0x10-0x30 raw:
o = RO_OFF+(0x10064e0-RO_VA)
print(data[o:o+0x50].hex())
# also try reading name string via 0x1006540 (field at +0x38)
print('name@0x1006540?', dec_name(0x1006540) if 0x1006540>RO_VA else '-')
