// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewClient
// function_id: FUNC-0xd2cfa0
// entry: 0xd2cfa0  body_end(excl): 0xd2d134
// instructions: 90

00d2cfa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2cfa4  0f864f010000            JBE 0x00d2d0f9
00d2cfaa  55                      PUSH RBP
00d2cfab  4889e5                  MOV RBP,RSP
00d2cfae  4883ec30                SUB RSP,0x30
00d2cfb2  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d2cfb7  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d2cfbc  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d2cfc1  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d2cfc6  e8155e6eff              CALL 0x00412de0
00d2cfcb  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d2cfd0  e80b5e6eff              CALL 0x00412de0
00d2cfd5  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d2cfda  488d055f243800          LEA RAX,[0x10af440]
00d2cfe1  e89a536eff              CALL 0x00412380
00d2cfe6  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d2cfeb  48894868                MOV qword ptr [RAX + 0x68],RCX
00d2cfef  833deac5560100          CMP dword ptr [0x022995e0],0x0
00d2cff6  7508                    JNZ 0x00d2d000
00d2cff8  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d2cffd  eb0e                    JMP 0x00d2d00d
00d2d000  e89b6c74ff              CALL 0x00473ca0
00d2d005  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d2d00a  49890b                  MOV qword ptr [R11],RCX
00d2d00d  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d2d012  48894860                MOV qword ptr [RAX + 0x60],RCX
00d2d016  488d0503113100          LEA RAX,[0x103e120]
00d2d01d  0f1f00                  NOP dword ptr [RAX]
00d2d020  e85b536eff              CALL 0x00412380
00d2d025  833db4c5560100          CMP dword ptr [0x022995e0],0x0
00d2d02c  7512                    JNZ 0x00d2d040
00d2d02e  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2d033  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d2d038  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d2d03d  eb38                    JMP 0x00d2d077
00d2d040  e8fb6c74ff              CALL 0x00473d40
00d2d045  498903                  MOV qword ptr [R11],RAX
00d2d048  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2d04d  488b5958                MOV RBX,qword ptr [RCX + 0x58]
00d2d051  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d2d055  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d2d05a  49895b10                MOV qword ptr [R11 + 0x10],RBX
00d2d05e  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00d2d062  49897318                MOV qword ptr [R11 + 0x18],RSI
00d2d066  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d2d06b  49897320                MOV qword ptr [R11 + 0x20],RSI
00d2d06f  488b7938                MOV RDI,qword ptr [RCX + 0x38]
00d2d073  49897b28                MOV qword ptr [R11 + 0x28],RDI
00d2d077  48894158                MOV qword ptr [RCX + 0x58],RAX
00d2d07b  48895940                MOV qword ptr [RCX + 0x40],RBX
00d2d07f  48897138                MOV qword ptr [RCX + 0x38],RSI
00d2d083  48c7818000000000000040  MOV qword ptr [RCX + 0x80],0x40000000
00d2d08e  48c781a800000003000000  MOV qword ptr [RCX + 0xa8],0x3
00d2d099  833d40c5560100          CMP dword ptr [0x022995e0],0x0
00d2d0a0  740f                    JZ 0x00d2d0b1
00d2d0a2  488b99a0000000          MOV RBX,qword ptr [RCX + 0xa0]
00d2d0a9  e8f26b74ff              CALL 0x00473ca0
00d2d0ae  49891b                  MOV qword ptr [R11],RBX
00d2d0b1  488d1dacc23b00          LEA RBX,[0x10e9364]
00d2d0b8  488999a0000000          MOV qword ptr [RCX + 0xa0],RBX
00d2d0bf  31c0                    XOR EAX,EAX
00d2d0c1  eb23                    JMP 0x00d2d0e6
00d2d0c3  4889442410              MOV qword ptr [RSP + 0x10],RAX
00d2d0c8  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d2d0cd  488b14c3                MOV RDX,qword ptr [RBX + RAX*0x8]
00d2d0d1  488b32                  MOV RSI,qword ptr [RDX]
00d2d0d4  4889c8                  MOV RAX,RCX
00d2d0d7  ffd6                    CALL RSI
00d2d0d9  488b442410              MOV RAX,qword ptr [RSP + 0x10]
00d2d0de  48ffc0                  INC RAX
00d2d0e1  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2d0e6  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d2d0eb  4839c3                  CMP RBX,RAX
00d2d0ee  7fd3                    JG 0x00d2d0c3
00d2d0f0  4889c8                  MOV RAX,RCX
00d2d0f3  4883c430                ADD RSP,0x30
00d2d0f7  5d                      POP RBP
00d2d0f8  c3                      RET
00d2d0f9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2d0fe  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2d103  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2d108  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2d10d  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d2d112  e8c94c74ff              CALL 0x00471de0
00d2d117  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2d11c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2d121  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2d126  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2d12b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d2d130  e96bfeffff              JMP 0x00d2cfa0
