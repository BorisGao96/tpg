// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZRangeWithScores
// function_id: FUNC-0xa5ea00
// entry: 0xa5ea00  body_end(excl): 0xa5ec0a
// instructions: 95

00a5ea00  4c8d6424a0              LEA R12,[RSP + -0x60]
00a5ea05  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5ea09  0f86c0010000            JBE 0x00a5ebcf
00a5ea0f  55                      PUSH RBP
00a5ea10  4889e5                  MOV RBP,RSP
00a5ea13  4881ecd8000000          SUB RSP,0xd8
00a5ea1a  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00a5ea22  4889742468              MOV qword ptr [RSP + 0x68],RSI
00a5ea27  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00a5ea2f  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5ea33  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00a5ea37  4889542478              MOV qword ptr [RSP + 0x78],RDX
00a5ea3c  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00a5ea45  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00a5ea4e  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00a5ea57  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00a5ea60  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00a5ea69  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00a5ea71  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00a5ea79  4889f8                  MOV RAX,RDI
00a5ea7c  0f1f4000                NOP dword ptr [RAX]
00a5ea80  e81b129bff              CALL 0x0040fca0
00a5ea85  488d0d74bc4d00          LEA RCX,[0xf3a700]
00a5ea8c  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00a5ea94  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00a5ea9c  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00a5eaa1  e8fa119bff              CALL 0x0040fca0
00a5eaa6  488d0d53bc4d00          LEA RCX,[0xf3a700]
00a5eaad  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00a5eab5  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00a5eabd  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00a5eac5  48890c24                MOV qword ptr [RSP],RCX
00a5eac9  0f10842498000000        MOVUPS XMM0,xmmword ptr [RSP + 0x98]
00a5ead1  0f11442408              MOVUPS xmmword ptr [RSP + 0x8],XMM0
00a5ead6  0f108424a8000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa8]
00a5eade  0f11442418              MOVUPS xmmword ptr [RSP + 0x18],XMM0
00a5eae3  0f108424b8000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb8]
00a5eaeb  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00a5eaf0  0f108424c8000000        MOVUPS XMM0,xmmword ptr [RSP + 0xc8]
00a5eaf8  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00a5eafd  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00a5eb02  488d1dbf1d0a01          LEA RBX,[0x1b008c8]
00a5eb09  488d0db0a28301          LEA RCX,[0x2298dc0]
00a5eb10  e82b7af3ff              CALL 0x00996540
00a5eb15  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00a5eb19  0f1f8000000000          NOP dword ptr [RAX]
00a5eb20  4885c9                  TEST RCX,RCX
00a5eb23  0f848a000000            JZ 0x00a5ebb3
00a5eb29  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00a5eb2e  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5eb32  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00a5eb37  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00a5eb40  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00a5eb48  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00a5eb50  e8cb119bff              CALL 0x0040fd20
00a5eb55  488d0d64b94d00          LEA RCX,[0xf3a4c0]
00a5eb5c  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00a5eb64  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00a5eb6c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00a5eb71  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00a5eb76  488d0dcbb06a00          LEA RCX,[0x1109c48]
00a5eb7d  bf19000000              MOV EDI,0x19
00a5eb82  488db42480000000        LEA RSI,[RSP + 0x80]
00a5eb8a  41b801000000            MOV R8D,0x1
00a5eb90  4d89c1                  MOV R9,R8
00a5eb93  e80888ffff              CALL 0x00a573a0
00a5eb98  31c9                    XOR ECX,ECX
00a5eb9a  4889c7                  MOV RDI,RAX
00a5eb9d  4889de                  MOV RSI,RBX
00a5eba0  488d0519a28301          LEA RAX,[0x2298dc0]
00a5eba7  4889cb                  MOV RBX,RCX
00a5ebaa  4881c4d8000000          ADD RSP,0xd8
00a5ebb1  5d                      POP RBP
00a5ebb2  c3                      RET
00a5ebb3  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00a5ebb7  488b5850                MOV RBX,qword ptr [RAX + 0x50]
00a5ebbb  488b4858                MOV RCX,qword ptr [RAX + 0x58]
00a5ebbf  4889d0                  MOV RAX,RDX
00a5ebc2  31ff                    XOR EDI,EDI
00a5ebc4  31f6                    XOR ESI,ESI
00a5ebc6  4881c4d8000000          ADD RSP,0xd8
00a5ebcd  5d                      POP RBP
00a5ebce  c3                      RET
00a5ebcf  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5ebd4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5ebd9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5ebde  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5ebe3  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5ebe8  e8f331a1ff              CALL 0x00471de0
00a5ebed  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5ebf2  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5ebf7  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5ebfc  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5ec01  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5ec06  e9f5fdffff              JMP 0x00a5ea00
