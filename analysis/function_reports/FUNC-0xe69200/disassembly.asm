// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesIDPicture.func1
// function_id: FUNC-0xe69200
// entry: 0xe69200  body_end(excl): 0xe69424
// instructions: 109

00e69200  4c8d6424d0              LEA R12,[RSP + -0x30]
00e69205  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e69209  0f86f4010000            JBE 0x00e69403
00e6920f  55                      PUSH RBP
00e69210  4889e5                  MOV RBP,RSP
00e69213  4881eca8000000          SUB RSP,0xa8
00e6921a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e69222  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6922a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6922e  4889d9                  MOV RCX,RBX
00e69231  4889c3                  MOV RBX,RAX
00e69234  4889d0                  MOV RAX,RDX
00e69237  e804520000              CALL 0x00e6e440
00e6923c  0f1f4000                NOP dword ptr [RAX]
00e69240  483dc8000000            CMP RAX,0xc8
00e69246  0f84ae010000            JZ 0x00e693fa
00e6924c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e69251  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e69256  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6925b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e69260  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69268  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6926f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69277  ffd2                    CALL RDX
00e69279  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6927d  4889d8                  MOV RAX,RBX
00e69280  ffd1                    CALL RCX
00e69282  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e69287  90                      NOP
00e69288  bb0c000000              MOV EBX,0xc
00e6928d  488d0509092900          LEA RAX,[0x10f9b9d]
00e69294  e867808dff              CALL 0x00741300
00e69299  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e692a1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e692a6  488d0553450e00          LEA RAX,[0xf4d800]
00e692ad  e8ce905aff              CALL 0x00412380
00e692b2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e692b7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e692bf  488d0d48902a00          LEA RCX,[0x111230e]
00e692c6  488908                  MOV qword ptr [RAX],RCX
00e692c9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e692ce  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e692d6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e692db  488d057ef61c00          LEA RAX,[0x1038960]
00e692e2  e879eb5aff              CALL 0x00417e60
00e692e7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e692ef  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e692f7  833de202430100          CMP dword ptr [0x022995e0],0x0
00e692fe  6690                    NOP
00e69300  7507                    JNZ 0x00e69309
00e69302  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69307  eb14                    JMP 0x00e6931d
00e69309  e8b2a960ff              CALL 0x00473cc0
00e6930e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69313  49890b                  MOV qword ptr [R11],RCX
00e69316  488b10                  MOV RDX,qword ptr [RAX]
00e69319  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6931d  488908                  MOV qword ptr [RAX],RCX
00e69320  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e69325  bb0a000000              MOV EBX,0xa
00e6932a  e8313e62ff              CALL 0x0048d160
00e6932f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e69334  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e69339  488b0d58903f01          MOV RCX,qword ptr [0x02262398]
00e69340  488d05795f1200          LEA RAX,[0xf8f2c0]
00e69347  4889cb                  MOV RBX,RCX
00e6934a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6934f  e8ecd15aff              CALL 0x00416540
00e69354  488b18                  MOV RBX,qword ptr [RAX]
00e69357  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6935b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e69364  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6936d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e69372  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6937a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6937f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e69387  31c0                    XOR EAX,EAX
00e69389  488d3da048c800          LEA RDI,[0x1aedc30]
00e69390  be01000000              MOV ESI,0x1
00e69395  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6939a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6939f  90                      NOP
00e693a0  e87b015fff              CALL 0x00459520
00e693a5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e693ad  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e693b5  488d05e4e11500          LEA RAX,[0xfc75a0]
00e693bc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e693c4  e8f7665aff              CALL 0x0040fac0
00e693c9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e693d1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e693d5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e693da  4889c7                  MOV RDI,RAX
00e693dd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e693e5  4889ca                  MOV RDX,RCX
00e693e8  488d0db1e11500          LEA RCX,[0xfc75a0]
00e693ef  ffd2                    CALL RDX
00e693f1  4881c4a8000000          ADD RSP,0xa8
00e693f8  5d                      POP RBP
00e693f9  c3                      RET
00e693fa  4881c4a8000000          ADD RSP,0xa8
00e69401  5d                      POP RBP
00e69402  c3                      RET
00e69403  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69408  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6940d  e82e8960ff              CALL 0x00471d40
00e69412  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69417  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6941c  0f1f4000                NOP dword ptr [RAX]
00e69420  e9dbfdffff              JMP 0x00e69200
