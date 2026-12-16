import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF, RO_SZ = 0xeab000, 0xaab000, 13259824
def rd64(va):
    return struct.unpack_from('<Q', data, RO_OFF + (va-RO_VA))[0]

eq_targets = {0xbe80e0:'Value',0xbe8180:'KeyValue',0xbea620:'[1]',0xbea660:'[2]',0xbea700:'[3]',
              0xbea7a0:'[4]',0xbea840:'[5]',0xbea8e0:'[6]',0xbea980:'[7]',0xbeaa20:'[8]',
              0xbeaac0:'[9]',0xbea580:'[10]'}
# print every rodata occurrence with context
for target,label in eq_targets.items():
    pat = struct.pack('<Q',target)
    pos=0
    while True:
        i = data.find(pat, RO_OFF+pos, RO_OFF+RO_SZ)
        if i<0: break
        pos = i-RO_OFF+1
        va = RO_VA + (i-RO_OFF)
        before = data[i-0x20:i]
        after = data[i+8:i+0x10]
        print(label, 'ref VA', hex(va), 'prev8', before[-8:].hex(), 'next8', after.hex())
