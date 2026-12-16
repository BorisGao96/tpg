import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF, RO_SZ = 0xeab000, 0xaab000, 13259824
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
str_off = 0xedf2db - 0xeab000
pat = struct.pack('<i', str_off)
pos = 0
while True:
    i = data.find(pat, RO_OFF+pos, RO_OFF+RO_SZ)
    if i<0: break
    pos = i-RO_OFF+1
    if i % 4: continue
    desc = RO_VA + (i-RO_OFF) - 0x28
    size = rd64(desc)
    kind = data[RO_OFF+(desc-RO_VA)+0x19] & 0x1f
    if 0 < size < 0x10000:
        print('candidate desc for *[2]KeyValue:', hex(desc), 'size', hex(size), 'kind', kind)
