// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Del
// function_id: FUNC-0xa5eee0
// entry: 0xa5eee0  body_end(excl): 0xa5f118
// instructions: 104

00a5eee0  4c8d6424c8              LEA R12,[RSP + -0x38]
00a5eee5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5eee9  0f86e4010000            JBE 0x00a5f0d3
00a5eeef  55                      PUSH RBP
00a5eef0  4889e5                  MOV RBP,RSP
00a5eef3  4881ecb0000000          SUB RSP,0xb0
00a5eefa  66440fd6bc24a8000000    MOVQ qword ptr [RSP + 0xa8],XMM15
00a5ef04  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00a5ef0c  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00a5ef14  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00a5ef1c  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00a5ef24  4889bc24d8000000        MOV qword ptr [RSP + 0xd8],RDI
00a5ef2c  c644243700              MOV byte ptr [RSP + 0x37],0x0
00a5ef31  c644243600              MOV byte ptr [RSP + 0x36],0x0
00a5ef36  e8c593a7ff              CALL 0x004d8300
00a5ef3b  4889442448              MOV qword ptr [RSP + 0x48],RAX
00a5ef40  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00a5ef45  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00a5ef4a  90                      NOP
00a5ef4b  488d050e7e5800          LEA RAX,[0xfe6d60]
00a5ef52  e829349bff              CALL 0x00412380
00a5ef57  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5ef5c  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00a5ef62  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00a5ef68  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00a5ef71  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00a5ef7a  488d0d9f010000          LEA RCX,[0xa5f120]
00a5ef81  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00a5ef86  4889442478              MOV qword ptr [RSP + 0x78],RAX
00a5ef8b  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00a5ef93  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00a5ef9b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00a5efa3  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00a5efab  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5efb0  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00a5efb8  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00a5efbd  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00a5efc5  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00a5efca  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00a5efd2  488d5c2470              LEA RBX,[RSP + 0x70]
00a5efd7  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00a5efdf  c644243701              MOV byte ptr [RSP + 0x37],0x1
00a5efe4  31db                    XOR EBX,EBX
00a5efe6  eb33                    JMP 0x00a5f01b
00a5efe8  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00a5efed  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00a5eff5  488b14d9                MOV RDX,qword ptr [RCX + RBX*0x8]
00a5eff9  488b32                  MOV RSI,qword ptr [RDX]
00a5effc  ffd6                    CALL RSI
00a5effe  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00a5f003  48ffc3                  INC RBX
00a5f006  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00a5f00b  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00a5f013  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00a5f01b  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00a5f023  4939d9                  CMP R9,RBX
00a5f026  7fc0                    JG 0x00a5efe8
00a5f028  4885c9                  TEST RCX,RCX
00a5f02b  7525                    JNZ 0x00a5f052
00a5f02d  c644243601              MOV byte ptr [RSP + 0x36],0x1
00a5f032  c644243700              MOV byte ptr [RSP + 0x37],0x0
00a5f037  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00a5f03f  488b02                  MOV RAX,qword ptr [RDX]
00a5f042  ffd0                    CALL RAX
00a5f044  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00a5f049  4881c4b0000000          ADD RSP,0xb0
00a5f050  5d                      POP RBP
00a5f051  c3                      RET
00a5f052  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00a5f058  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00a5f05d  4889542460              MOV qword ptr [RSP + 0x60],RDX
00a5f062  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00a5f06a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00a5f06e  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f072  488d1d4f180a01          LEA RBX,[0x1b008c8]
00a5f079  488d0d409d8301          LEA RCX,[0x2298dc0]
00a5f080  488d7c2460              LEA RDI,[RSP + 0x60]
00a5f085  be01000000              MOV ESI,0x1
00a5f08a  4989f0                  MOV R8,RSI
00a5f08d  e8cec4f1ff              CALL 0x0097b560
00a5f092  4883784800              CMP qword ptr [RAX + 0x48],0x0
00a5f097  0f9f442436              SETG byte ptr [RSP + 0x36]
00a5f09c  c644243700              MOV byte ptr [RSP + 0x37],0x0
00a5f0a1  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00a5f0a9  4c8b0a                  MOV R9,qword ptr [RDX]
00a5f0ac  41ffd1                  CALL R9
00a5f0af  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00a5f0b4  4881c4b0000000          ADD RSP,0xb0
00a5f0bb  5d                      POP RBP
00a5f0bc  c3                      RET
00a5f0d3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5f0d8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5f0dd  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5f0e2  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5f0e7  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5f0ec  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5f0f1  e8ea2ca1ff              CALL 0x00471de0
00a5f0f6  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5f0fb  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5f100  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5f105  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5f10a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5f10f  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5f114  e9c7fdffff              JMP 0x00a5eee0
