import os
# Scan original ELF rodata for rtype descriptors whose eq/alg equal-slot points at our eq funcs,
# and identify the [N]KeyValue array descriptors.
import struct

path = os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app')
RODATA_VA, RODATA_OFF, RODATA_SZ = 0xeab000, 0xaab000, 13259824

data = open(path, 'rb').read()
ro = data[RODATA_OFF:RODATA_OFF+RODATA_SZ]

def va2off(va):
    if RODATA_VA <= va < RODATA_VA+RODATA_SZ:
        return RODATA_OFF + (va - RODATA_VA)
    return None

def rd64(va):
    o = va2off(va)
    if o is None: return None
    return struct.unpack_from('<Q', data, o)[0]

eq_targets = {0xbe80e0:'Value', 0xbe8180:'KeyValue', 0xbea620:'[1]', 0xbea660:'[2]',
              0xbea700:'[3]', 0xbea7a0:'[4]', 0xbea840:'[5]', 0xbea8e0:'[6]',
              0xbea980:'[7]', 0xbeaa20:'[8]', 0xbeaac0:'[9]', 0xbea580:'[10]'}

# Go 1.21 abi type: size(0) ptrdata(8) hash(12) tflag(16) align(17) fieldAlign(18) kind(19)
# equal(20? no - 8-byte aligned: at +0x20 after ... layout: size 0x8, ptrdata 0x8, hash 0x4, tflag 1, align 1, fieldalign 1, kind 1 = 0x18, then equal fn ptr at 0x18? Actually Go 1.21 rtype: size uintptr(8), ptrdata uintptr(8), hash uint32, tflag, align, fieldAlign, kind (=0x18 bytes so far), equal func ptr at +0x20, gcdata +0x28, str nameOff int32 +0x30, ptrToThis typeOff int32 +0x34
# eq slot at +0x20? Let me verify: standard abi.Type: Size, PtrData uintptr, Hash uint32, TFlag, Align, FieldAlign, Kind uint8 -> 0x18 bytes, Equal func(...) bool at 0x18?? It's 8-aligned: 0x18 is already 8-aligned. Equal at +0x18, GCData +0x20, Str +0x28, PtrToThis +0x2c. Total 0x30.
# Wait Go 1.17+: type struct { size uintptr; ptrdata uintptr; hash uint32; tflag tflag; align uint8; fieldAlign uint8; kind uint8; equal func; gcdata *byte; str nameOff; ptrToThis typeOff } = 8+8+4+1+1+1+(pad4)+8+8+4+4 = 48 = 0x30. Equal at offset 0x18.
# Array type: arraytype { rtype; elem *rtype; slice *rtype; len uintptr } - elem at +0x30, len at +0x40.

# scan every 8 bytes in rodata for equal==target
found = {}
for target, label in eq_targets.items():
    pat = struct.pack('<Q', target)
    pos = 0
    while True:
        i = ro.find(pat, pos)
        if i < 0: break
        pos = i + 1
        if i % 8: continue
        va = RODATA_VA + i - 0x18  # equal at +0x18
        desc_va = va
        # sanity: kind byte at +0x19 should be a plausible kind (array=23? in Go: Bool=1..Array=17? kinds: Invalid 0 Bool 1 Int 2 ... Array 17 Chan 18 Func 19 Interface 20 Map 21 Ptr 22 Slice 23 String 24 Struct 25 UnsafePointer 26)
        kind = ro[i - 0x18 + 0x19 + 0x18 - 0x18]  # messy; compute directly
        kind = ro[i + 0x19 - 0x18] if i >= 0x18 else 0
        # elem & len for array types
        elem = rd64(desc_va + 0x30)
        ln = rd64(desc_va + 0x40)
        found.setdefault(target, []).append((hex(desc_va), kind, hex(elem) if elem else None, ln))

for t, lst in found.items():
    print(eq_targets[t], t)
    for f in lst:
        print('   desc', f)
