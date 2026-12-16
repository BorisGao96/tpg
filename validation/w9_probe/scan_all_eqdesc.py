import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RO_VA, RO_OFF, RO_SZ = 0xeab000, 0xaab000, 13259824
def rd64(va):
    return struct.unpack_from('<Q', data, RO_OFF + (va-RO_VA))[0]

eq_targets = {0xbe80e0:'Value',0xbe8180:'KeyValue',0xbea620:'[1]',0xbea660:'[2]',0xbea700:'[3]',
              0xbea7a0:'[4]',0xbea840:'[5]',0xbea8e0:'[6]',0xbea980:'[7]',0xbeaa20:'[8]',
              0xbeaac0:'[9]',0xbea580:'[10]'}
# scan rodata for eq pointer at candidate offset +0x18 or +0x20 — just print both contexts
for target,label in eq_targets.items():
    pat = struct.pack('<Q',target)
    pos=0
    while True:
        i = data.find(pat, RO_OFF+pos, RO_OFF+RO_SZ)
        if i<0: break
        pos = i-RO_OFF+1
        va = RO_VA + (i-RO_OFF)
        # candidate desc start = va-0x18 (equal@0x18). Read size@desc (8 bytes) and check plausibility (small)
        desc = va-0x18
        try:
            size = rd64(desc)
        except Exception:
            continue
        if size < 0x10000 and size > 0:
            kind = data[RO_OFF + (desc-RO_VA) + 0x19]
            # for array (kind 17): elem @desc+0x30? try; len @desc+0x40?
            extra=''
            if kind==17:
                elem = rd64(desc+0x30)
                ln = rd64(desc+0x40)
                extra = f' elem={hex(elem)} len={ln}'
            print(label, 'desc', hex(desc), 'size', hex(size), 'kind', kind, extra)
