// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateAssistant.func1
// function_id: FUNC-0xe7e2a0
// entry: 0xe7e2a0  body_end(excl): 0xe7e4c4
// instructions: 109

00e7e2a0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7e2a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7e2a9  0f86f4010000            JBE 0x00e7e4a3
00e7e2af  55                      PUSH RBP
00e7e2b0  4889e5                  MOV RBP,RSP
00e7e2b3  4881eca8000000          SUB RSP,0xa8
00e7e2ba  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7e2c2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7e2ca  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7e2ce  4889d9                  MOV RCX,RBX
00e7e2d1  4889c3                  MOV RBX,RAX
00e7e2d4  4889d0                  MOV RAX,RDX
00e7e2d7  e804020000              CALL 0x00e7e4e0
00e7e2dc  0f1f4000                NOP dword ptr [RAX]
00e7e2e0  483dc8000000            CMP RAX,0xc8
00e7e2e6  0f84ae010000            JZ 0x00e7e49a
00e7e2ec  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7e2f1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7e2f6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7e2fb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7e300  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7e308  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7e30f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7e317  ffd2                    CALL RDX
00e7e319  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7e31d  4889d8                  MOV RAX,RBX
00e7e320  ffd1                    CALL RCX
00e7e322  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7e327  90                      NOP
00e7e328  bb0c000000              MOV EBX,0xc
00e7e32d  488d0569b82700          LEA RAX,[0x10f9b9d]
00e7e334  e8c72f8cff              CALL 0x00741300
00e7e339  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7e341  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7e346  488d05b3f40c00          LEA RAX,[0xf4d800]
00e7e34d  e82e4059ff              CALL 0x00412380
00e7e352  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7e357  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7e35f  488d0da83f2900          LEA RCX,[0x111230e]
00e7e366  488908                  MOV qword ptr [RAX],RCX
00e7e369  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7e36e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7e376  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7e37b  488d05dea51b00          LEA RAX,[0x1038960]
00e7e382  e8d99a59ff              CALL 0x00417e60
00e7e387  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7e38f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7e397  833d42b2410100          CMP dword ptr [0x022995e0],0x0
00e7e39e  6690                    NOP
00e7e3a0  7507                    JNZ 0x00e7e3a9
00e7e3a2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7e3a7  eb14                    JMP 0x00e7e3bd
00e7e3a9  e812595fff              CALL 0x00473cc0
00e7e3ae  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7e3b3  49890b                  MOV qword ptr [R11],RCX
00e7e3b6  488b10                  MOV RDX,qword ptr [RAX]
00e7e3b9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7e3bd  488908                  MOV qword ptr [RAX],RCX
00e7e3c0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7e3c5  bb0a000000              MOV EBX,0xa
00e7e3ca  e891ed60ff              CALL 0x0048d160
00e7e3cf  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7e3d4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7e3d9  488b0db83f3e01          MOV RCX,qword ptr [0x02262398]
00e7e3e0  488d05d90e1100          LEA RAX,[0xf8f2c0]
00e7e3e7  4889cb                  MOV RBX,RCX
00e7e3ea  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7e3ef  e84c8159ff              CALL 0x00416540
00e7e3f4  488b18                  MOV RBX,qword ptr [RAX]
00e7e3f7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7e3fb  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7e404  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7e40d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7e412  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7e41a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7e41f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7e427  31c0                    XOR EAX,EAX
00e7e429  488d3d00f8c600          LEA RDI,[0x1aedc30]
00e7e430  be01000000              MOV ESI,0x1
00e7e435  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7e43a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7e43f  90                      NOP
00e7e440  e8dbb05dff              CALL 0x00459520
00e7e445  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7e44d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7e455  488d0544911400          LEA RAX,[0xfc75a0]
00e7e45c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7e464  e8571659ff              CALL 0x0040fac0
00e7e469  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7e471  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7e475  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7e47a  4889c7                  MOV RDI,RAX
00e7e47d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7e485  4889ca                  MOV RDX,RCX
00e7e488  488d0d11911400          LEA RCX,[0xfc75a0]
00e7e48f  ffd2                    CALL RDX
00e7e491  4881c4a8000000          ADD RSP,0xa8
00e7e498  5d                      POP RBP
00e7e499  c3                      RET
00e7e49a  4881c4a8000000          ADD RSP,0xa8
00e7e4a1  5d                      POP RBP
00e7e4a2  c3                      RET
00e7e4a3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7e4a8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7e4ad  e88e385fff              CALL 0x00471d40
00e7e4b2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7e4b7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7e4bc  0f1f4000                NOP dword ptr [RAX]
00e7e4c0  e9dbfdffff              JMP 0x00e7e2a0
