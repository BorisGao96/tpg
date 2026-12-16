import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF, RO_SZ = 0xeab000, 0xaab000, 13259824
def rd64(va): return struct.unpack_from('<Q', data, RO_OFF+(va-RO_VA))[0]
def off2va(off): return RO_VA + (off-RO_OFF)

# Find array descs by name strings "[2]attribute.KeyValue" etc (short package form).
# Also try to find the ARRAY desc whose len field == N and size == N*0x20, whose name-struct near.
for pat in [b'[2]attribute.KeyValue', b'[1]attribute.KeyValue', b'[3]attribute.KeyValue',
            b'attribute.KeyValue', b'attribute.Value', b'attribute.Set']:
    i = data.find(pat, RO_OFF, RO_OFF+RO_SZ)
    while i>=0:
        L=len(pat)
        if i>=2 and data[i-1]==L and (data[i-2]&0x80)==0:
            va = off2va(i-2)
            flag=data[i-2]
            print(pat.decode(), 'name-struct VA', hex(va), 'flag', hex(flag))
        i = data.find(pat, i+1, RO_OFF+RO_SZ)
