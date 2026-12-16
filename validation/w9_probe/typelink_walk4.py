import os
import struct
data = open(os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'),'rb').read()
# typelink offsets are relative to types base. But maybe they're relative to something else.
# Try: interpret entries as offsets from rodata start (common non-PIE layout: types live in rodata? no).
# Instead read moduledata.typelinks ptr + len directly to find where entries point.
# moduledata VA found: 0x2206900. Layout guess worked for pclntable[0]. typelinks slice offset in runtime.moduledata:
# ... gcdata, gcbss, types, etypes, rodata, gofunc, textsectmap[3], buildVersion, modulename, modules, typelinks slice, itablinks slice, ...
# after gofunc (216): textsectmap 3*16=48 -> 264, buildVersion 264, modulename 272, modules 280, typelinks 288 (ptr,len,cap)
NOPTR_OFF = 0x1dfa0e0
def rd(off): return struct.unpack_from('<Q', data, NOPTR_OFF + off - 0x21fa0e0)[0]
base = 0x2206900 - 0x21fa0e0
md = base
print('pclntab', hex(rd(md)))
print('types', hex(rd(md+192)), 'etypes', hex(rd(md+200)), 'rodata', hex(rd(md+208)), 'gofunc', hex(rd(md+216)))
print('textsectmap', hex(rd(md+224)), hex(rd(md+232)), hex(rd(md+240)))
print('buildVersion', hex(rd(md+264)), 'modulename', hex(rd(md+272)))
print('typelinks', hex(rd(md+288)), rd(md+296), rd(md+304))
print('itablinks', hex(rd(md+312)), rd(md+320), rd(md+328))
