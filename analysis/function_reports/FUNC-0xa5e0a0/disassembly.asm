// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).SetNX
// function_id: FUNC-0xa5e0a0
// entry: 0xa5e0a0  body_end(excl): 0xa5e1ed
// instructions: 70

00a5e0a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e0a4  0f86fe000000            JBE 0x00a5e1a8
00a5e0aa  55                      PUSH RBP
00a5e0ab  4889e5                  MOV RBP,RSP
00a5e0ae  4883ec70                SUB RSP,0x70
00a5e0b2  4889bc2498000000        MOV qword ptr [RSP + 0x98],RDI
00a5e0ba  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00a5e0c2  4c89442450              MOV qword ptr [RSP + 0x50],R8
00a5e0c7  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00a5e0cf  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00a5e0d7  4889f8                  MOV RAX,RDI
00a5e0da  4889f3                  MOV RBX,RSI
00a5e0dd  0f1f00                  NOP dword ptr [RAX]
00a5e0e0  e83b1c9bff              CALL 0x0040fd20
00a5e0e5  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00a5e0ed  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00a5e0f1  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00a5e0f5  488d1dcc270a01          LEA RBX,[0x1b008c8]
00a5e0fc  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00a5e104  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00a5e10c  4c8d05adc34d00          LEA R8,[0xf3a4c0]
00a5e113  4989c1                  MOV R9,RAX
00a5e116  4c8b542450              MOV R10,qword ptr [RSP + 0x50]
00a5e11b  4889c8                  MOV RAX,RCX
00a5e11e  488d0d9bac8301          LEA RCX,[0x2298dc0]
00a5e125  e87632f2ff              CALL 0x009813a0
00a5e12a  488b5828                MOV RBX,qword ptr [RAX + 0x28]
00a5e12e  0fb64848                MOVZX ECX,byte ptr [RAX + 0x48]
00a5e132  488b4030                MOV RAX,qword ptr [RAX + 0x30]
00a5e136  4885db                  TEST RBX,RBX
00a5e139  745f                    JZ 0x00a5e19a
00a5e13b  884c2447                MOV byte ptr [RSP + 0x47],CL
00a5e13f  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00a5e144  4889442458              MOV qword ptr [RSP + 0x58],RAX
00a5e149  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00a5e14d  ffd1                    CALL RCX
00a5e14f  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00a5e155  e8c61b9bff              CALL 0x0040fd20
00a5e15a  488d0d5fc34d00          LEA RCX,[0xf3a4c0]
00a5e161  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00a5e166  4889442468              MOV qword ptr [RSP + 0x68],RAX
00a5e16b  488b1dfe398001          MOV RBX,qword ptr [0x02261b70]
00a5e172  488d0567840901          LEA RAX,[0x1af65e0]
00a5e179  488d4c2460              LEA RCX,[RSP + 0x60]
00a5e17e  bf01000000              MOV EDI,0x1
00a5e183  4889fe                  MOV RSI,RDI
00a5e186  e85525aaff              CALL 0x005006e0
00a5e18b  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00a5e190  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00a5e195  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5e19a  4889c2                  MOV RDX,RAX
00a5e19d  89c8                    MOV EAX,ECX
00a5e19f  4889d1                  MOV RCX,RDX
00a5e1a2  4883c470                ADD RSP,0x70
00a5e1a6  5d                      POP RBP
00a5e1a7  c3                      RET
00a5e1a8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e1ad  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e1b2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e1b7  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e1bc  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e1c1  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5e1c6  e8153ca1ff              CALL 0x00471de0
00a5e1cb  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e1d0  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e1d5  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e1da  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e1df  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e1e4  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5e1e9  e9b2feffff              JMP 0x00a5e0a0
