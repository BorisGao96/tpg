// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImages.func1
// function_id: FUNC-0xe65f20
// entry: 0xe65f20  body_end(excl): 0xe66144
// instructions: 109

00e65f20  4c8d6424d0              LEA R12,[RSP + -0x30]
00e65f25  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e65f29  0f86f4010000            JBE 0x00e66123
00e65f2f  55                      PUSH RBP
00e65f30  4889e5                  MOV RBP,RSP
00e65f33  4881eca8000000          SUB RSP,0xa8
00e65f3a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e65f42  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e65f4a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e65f4e  4889d9                  MOV RCX,RBX
00e65f51  4889c3                  MOV RBX,RAX
00e65f54  4889d0                  MOV RAX,RDX
00e65f57  e8a4020000              CALL 0x00e66200
00e65f5c  0f1f4000                NOP dword ptr [RAX]
00e65f60  483dc8000000            CMP RAX,0xc8
00e65f66  0f84ae010000            JZ 0x00e6611a
00e65f6c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e65f71  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e65f76  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e65f7b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e65f80  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e65f88  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e65f8f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e65f97  ffd2                    CALL RDX
00e65f99  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e65f9d  4889d8                  MOV RAX,RBX
00e65fa0  ffd1                    CALL RCX
00e65fa2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e65fa7  90                      NOP
00e65fa8  bb0c000000              MOV EBX,0xc
00e65fad  488d05e93b2900          LEA RAX,[0x10f9b9d]
00e65fb4  e847b38dff              CALL 0x00741300
00e65fb9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e65fc1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e65fc6  488d0533780e00          LEA RAX,[0xf4d800]
00e65fcd  e8aec35aff              CALL 0x00412380
00e65fd2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e65fd7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e65fdf  488d0d28c32a00          LEA RCX,[0x111230e]
00e65fe6  488908                  MOV qword ptr [RAX],RCX
00e65fe9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e65fee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e65ff6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e65ffb  488d055e291d00          LEA RAX,[0x1038960]
00e66002  e8591e5bff              CALL 0x00417e60
00e66007  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6600f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e66017  833dc235430100          CMP dword ptr [0x022995e0],0x0
00e6601e  6690                    NOP
00e66020  7507                    JNZ 0x00e66029
00e66022  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e66027  eb14                    JMP 0x00e6603d
00e66029  e892dc60ff              CALL 0x00473cc0
00e6602e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e66033  49890b                  MOV qword ptr [R11],RCX
00e66036  488b10                  MOV RDX,qword ptr [RAX]
00e66039  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6603d  488908                  MOV qword ptr [RAX],RCX
00e66040  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e66045  bb0a000000              MOV EBX,0xa
00e6604a  e8117162ff              CALL 0x0048d160
00e6604f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e66054  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e66059  488b0d38c33f01          MOV RCX,qword ptr [0x02262398]
00e66060  488d0559921200          LEA RAX,[0xf8f2c0]
00e66067  4889cb                  MOV RBX,RCX
00e6606a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6606f  e8cc045bff              CALL 0x00416540
00e66074  488b18                  MOV RBX,qword ptr [RAX]
00e66077  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6607b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e66084  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6608d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e66092  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6609a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6609f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e660a7  31c0                    XOR EAX,EAX
00e660a9  488d3d807bc800          LEA RDI,[0x1aedc30]
00e660b0  be01000000              MOV ESI,0x1
00e660b5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e660ba  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e660bf  90                      NOP
00e660c0  e85b345fff              CALL 0x00459520
00e660c5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e660cd  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e660d5  488d05c4141600          LEA RAX,[0xfc75a0]
00e660dc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e660e4  e8d7995aff              CALL 0x0040fac0
00e660e9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e660f1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e660f5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e660fa  4889c7                  MOV RDI,RAX
00e660fd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e66105  4889ca                  MOV RDX,RCX
00e66108  488d0d91141600          LEA RCX,[0xfc75a0]
00e6610f  ffd2                    CALL RDX
00e66111  4881c4a8000000          ADD RSP,0xa8
00e66118  5d                      POP RBP
00e66119  c3                      RET
00e6611a  4881c4a8000000          ADD RSP,0xa8
00e66121  5d                      POP RBP
00e66122  c3                      RET
00e66123  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e66128  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6612d  e80ebc60ff              CALL 0x00471d40
00e66132  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e66137  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6613c  0f1f4000                NOP dword ptr [RAX]
00e66140  e9dbfdffff              JMP 0x00e65f20
