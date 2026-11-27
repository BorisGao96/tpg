// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSamClickMatting.func1
// function_id: FUNC-0xe6a280
// entry: 0xe6a280  body_end(excl): 0xe6a4a4
// instructions: 109

00e6a280  4c8d6424d0              LEA R12,[RSP + -0x30]
00e6a285  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6a289  0f86f4010000            JBE 0x00e6a483
00e6a28f  55                      PUSH RBP
00e6a290  4889e5                  MOV RBP,RSP
00e6a293  4881eca8000000          SUB RSP,0xa8
00e6a29a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e6a2a2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6a2aa  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6a2ae  4889d9                  MOV RCX,RBX
00e6a2b1  4889c3                  MOV RBX,RAX
00e6a2b4  4889d0                  MOV RAX,RDX
00e6a2b7  e8e4920000              CALL 0x00e735a0
00e6a2bc  0f1f4000                NOP dword ptr [RAX]
00e6a2c0  483dc8000000            CMP RAX,0xc8
00e6a2c6  0f84ae010000            JZ 0x00e6a47a
00e6a2cc  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e6a2d1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e6a2d6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6a2db  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e6a2e0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a2e8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6a2ef  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a2f7  ffd2                    CALL RDX
00e6a2f9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6a2fd  4889d8                  MOV RAX,RBX
00e6a300  ffd1                    CALL RCX
00e6a302  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e6a307  90                      NOP
00e6a308  bb0c000000              MOV EBX,0xc
00e6a30d  488d0589f82800          LEA RAX,[0x10f9b9d]
00e6a314  e8e76f8dff              CALL 0x00741300
00e6a319  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e6a321  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e6a326  488d05d3340e00          LEA RAX,[0xf4d800]
00e6a32d  e84e805aff              CALL 0x00412380
00e6a332  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e6a337  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6a33f  488d0dc87f2a00          LEA RCX,[0x111230e]
00e6a346  488908                  MOV qword ptr [RAX],RCX
00e6a349  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6a34e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e6a356  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6a35b  488d05fee51c00          LEA RAX,[0x1038960]
00e6a362  e8f9da5aff              CALL 0x00417e60
00e6a367  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6a36f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e6a377  833d62f2420100          CMP dword ptr [0x022995e0],0x0
00e6a37e  6690                    NOP
00e6a380  7507                    JNZ 0x00e6a389
00e6a382  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a387  eb14                    JMP 0x00e6a39d
00e6a389  e8329960ff              CALL 0x00473cc0
00e6a38e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a393  49890b                  MOV qword ptr [R11],RCX
00e6a396  488b10                  MOV RDX,qword ptr [RAX]
00e6a399  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6a39d  488908                  MOV qword ptr [RAX],RCX
00e6a3a0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e6a3a5  bb0a000000              MOV EBX,0xa
00e6a3aa  e8b12d62ff              CALL 0x0048d160
00e6a3af  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e6a3b4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e6a3b9  488b0dd87f3f01          MOV RCX,qword ptr [0x02262398]
00e6a3c0  488d05f94e1200          LEA RAX,[0xf8f2c0]
00e6a3c7  4889cb                  MOV RBX,RCX
00e6a3ca  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6a3cf  e86cc15aff              CALL 0x00416540
00e6a3d4  488b18                  MOV RBX,qword ptr [RAX]
00e6a3d7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6a3db  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e6a3e4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6a3ed  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e6a3f2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6a3fa  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6a3ff  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e6a407  31c0                    XOR EAX,EAX
00e6a409  488d3d2038c800          LEA RDI,[0x1aedc30]
00e6a410  be01000000              MOV ESI,0x1
00e6a415  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6a41a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6a41f  90                      NOP
00e6a420  e8fbf05eff              CALL 0x00459520
00e6a425  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6a42d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e6a435  488d0564d11500          LEA RAX,[0xfc75a0]
00e6a43c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e6a444  e877565aff              CALL 0x0040fac0
00e6a449  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a451  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e6a455  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6a45a  4889c7                  MOV RDI,RAX
00e6a45d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a465  4889ca                  MOV RDX,RCX
00e6a468  488d0d31d11500          LEA RCX,[0xfc75a0]
00e6a46f  ffd2                    CALL RDX
00e6a471  4881c4a8000000          ADD RSP,0xa8
00e6a478  5d                      POP RBP
00e6a479  c3                      RET
00e6a47a  4881c4a8000000          ADD RSP,0xa8
00e6a481  5d                      POP RBP
00e6a482  c3                      RET
00e6a483  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6a488  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6a48d  e8ae7860ff              CALL 0x00471d40
00e6a492  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6a497  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6a49c  0f1f4000                NOP dword ptr [RAX]
00e6a4a0  e9dbfdffff              JMP 0x00e6a280
