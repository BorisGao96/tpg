import os
# Resolve the type names of the found descriptors via typelink and name offsets.
import struct

data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
RODATA_VA, RODATA_OFF, RODATA_SZ = 0xeab000, 0xaab000, 13259824
TYPELINK_VA, TYPELINK_OFF, TYPELINK_SZ = 0x1b51120, 0x1751120, 31740
BASE = 0x401000  # moduledata base for type offsets (types base = first typelink target usually)

def va2off(va):
    if RODATA_VA <= va < RODATA_VA+RODATA_SZ: return RODATA_OFF+(va-RODATA_VA)
    return None

def rd64(va):
    o=va2off(va)
    return struct.unpack_from('<Q',data,o)[0] if o is not None else None

def rd32(va):
    o=va2off(va)
    return struct.unpack_from('<I',data,o)[0] if o is not None else None

def type_name(desc_va):
    # str is nameOff int32 relative to base (= first moduledata types address; use min typelink target as proxy? use 0x401000+? try relative to types base)
    # Go nameOff is relative to the start of the type section (moduledata.types). We don't have moduledata handy; try base candidates.
    str_off = rd32(desc_va + 0x28)
    if str_off is None or str_off > 1<<30: return None
    # heuristic base: find base such that name at base+str_off looks like a name (varint len prefix)
    for base in (0xeab000,):
        va = base + str_off
        o = va2off(va)
        if o is None: continue
        # name: 1-byte or 2-byte varint length then bytes (Go 1.21: if flag bit 3 set, 2-byte)
        b = data[o]
        nlen = b & 0x7f if not (b & 0x80) else struct.unpack_from('<H', data, o)[0] & 0x7fff
        name = data[o+1:o+1+nlen]
        try: return name.decode()
        except: return repr(name)

typelinks=[]
for i in range(0, TYPELINK_SZ, 4):
    off = struct.unpack_from('<i', data, TYPELINK_OFF+i)[0]
    typelinks.append(0xeab000 + off)  # typelink entries are offsets from types base; types base likely = rodata start region... verify below

# Actually typelink entries are int32 offsets relative to moduledata.types. Let's read a known descriptor to calibrate:
# we know desc 0xeaf660 is KeyValue (kind 24 struct). Check name via several bases.
for base in (0xeab000, 0xeae000, 0x401000):
    print('base', hex(base), 'KeyValue name:', type_name.__wrapped__ if False else '')
    def tn(desc_va, b=base):
        str_off = rd32(desc_va + 0x28)
        if str_off is None or str_off > 1<<30: return None
        va = b + str_off
        o = va2off(va)
        if o is None: return None
        b0 = data[o]
        if b0 & 0x80:
            nlen = struct.unpack_from('<H',data,o)[0] & 0x7fff
            st = 2
        else:
            nlen = b0 & 0x7f; st = 1
        return data[o+st:o+st+nlen].decode('utf-8','replace')
    print('  0xeaf660 ->', tn(0xeaf660))
    print('  0xeaf658 ->', tn(0xeaf658))
    print('  0xeae0d0 ->', tn(0xeae0d0))
    print('  0xeaf670 ->', tn(0xeaf670))
    print('  0xeaf678 ->', tn(0xeaf678))
