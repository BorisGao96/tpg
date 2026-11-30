// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Get
// function_id: FUNC-0xa5e220
// entry: 0xa5e220  body_end(excl): 0xa5e34d
// instructions: 71

00a5e220  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e224  0f86fc000000            JBE 0x00a5e326
00a5e22a  55                      PUSH RBP
00a5e22b  4889e5                  MOV RBP,RSP
00a5e22e  4883ec68                SUB RSP,0x68
00a5e232  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00a5e23a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00a5e242  488b10                  MOV RDX,qword ptr [RAX]
00a5e245  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e249  4889df                  MOV RDI,RBX
00a5e24c  4889ce                  MOV RSI,RCX
00a5e24f  488d1d72260a01          LEA RBX,[0x1b008c8]
00a5e256  488d0d63ab8301          LEA RCX,[0x2298dc0]
00a5e25d  0f1f00                  NOP dword ptr [RAX]
00a5e260  e8db10f2ff              CALL 0x0097f340
00a5e265  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e269  4c8b4048                MOV R8,qword ptr [RAX + 0x48]
00a5e26d  488b5850                MOV RBX,qword ptr [RAX + 0x50]
00a5e271  4885d2                  TEST RDX,RDX
00a5e274  743d                    JZ 0x00a5e2b3
00a5e276  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5e27b  4c89442450              MOV qword ptr [RSP + 0x50],R8
00a5e280  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00a5e285  488b5830                MOV RBX,qword ptr [RAX + 0x30]
00a5e289  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00a5e28e  4889d0                  MOV RAX,RDX
00a5e291  488d0d88940901          LEA RCX,[0x1af7720]
00a5e298  488d3d71360901          LEA RDI,[0x1af1910]
00a5e29f  90                      NOP
00a5e2a0  e89be4a1ff              CALL 0x0047c740
00a5e2a5  84c0                    TEST AL,AL
00a5e2a7  7418                    JZ 0x00a5e2c1
00a5e2a9  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00a5e2ae  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00a5e2b3  4c89c0                  MOV RAX,R8
00a5e2b6  31c9                    XOR ECX,ECX
00a5e2b8  31ff                    XOR EDI,EDI
00a5e2ba  4883c468                ADD RSP,0x68
00a5e2be  5d                      POP RBP
00a5e2bf  90                      NOP
00a5e2c0  c3                      RET
00a5e2c1  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00a5e2c7  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00a5e2cf  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00a5e2d7  e8441a9bff              CALL 0x0040fd20
00a5e2dc  488d0dddc14d00          LEA RCX,[0xf3a4c0]
00a5e2e3  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00a5e2e8  4889442460              MOV qword ptr [RSP + 0x60],RAX
00a5e2ed  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5e2f2  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5e2f7  488d0d43676a00          LEA RCX,[0x1104a41]
00a5e2fe  bf15000000              MOV EDI,0x15
00a5e303  488d742458              LEA RSI,[RSP + 0x58]
00a5e308  41b801000000            MOV R8D,0x1
00a5e30e  4d89c1                  MOV R9,R8
00a5e311  e88a90ffff              CALL 0x00a573a0
00a5e316  4889c1                  MOV RCX,RAX
00a5e319  4889df                  MOV RDI,RBX
00a5e31c  31c0                    XOR EAX,EAX
00a5e31e  31db                    XOR EBX,EBX
00a5e320  4883c468                ADD RSP,0x68
00a5e324  5d                      POP RBP
00a5e325  c3                      RET
00a5e326  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e32b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e330  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e335  e8a63aa1ff              CALL 0x00471de0
00a5e33a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e33f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e344  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e349  e9d2feffff              JMP 0x00a5e220
