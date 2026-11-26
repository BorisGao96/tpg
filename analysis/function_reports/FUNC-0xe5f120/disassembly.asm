// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForNoFilter.func1
// function_id: FUNC-0xe5f120
// entry: 0xe5f120  body_end(excl): 0xe5f344
// instructions: 109

00e5f120  4c8d6424d0              LEA R12,[RSP + -0x30]
00e5f125  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5f129  0f86f4010000            JBE 0x00e5f323
00e5f12f  55                      PUSH RBP
00e5f130  4889e5                  MOV RBP,RSP
00e5f133  4881eca8000000          SUB RSP,0xa8
00e5f13a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e5f142  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e5f14a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e5f14e  4889d9                  MOV RCX,RBX
00e5f151  4889c3                  MOV RBX,RAX
00e5f154  4889d0                  MOV RAX,RDX
00e5f157  e8841a0000              CALL 0x00e60be0
00e5f15c  0f1f4000                NOP dword ptr [RAX]
00e5f160  483dc8000000            CMP RAX,0xc8
00e5f166  0f84ae010000            JZ 0x00e5f31a
00e5f16c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e5f171  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5f176  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e5f17b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e5f180  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5f188  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5f18f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e5f197  ffd2                    CALL RDX
00e5f199  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5f19d  4889d8                  MOV RAX,RBX
00e5f1a0  ffd1                    CALL RCX
00e5f1a2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e5f1a7  90                      NOP
00e5f1a8  bb0c000000              MOV EBX,0xc
00e5f1ad  488d05e9a92900          LEA RAX,[0x10f9b9d]
00e5f1b4  e847218eff              CALL 0x00741300
00e5f1b9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e5f1c1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e5f1c6  488d0533e60e00          LEA RAX,[0xf4d800]
00e5f1cd  e8ae315bff              CALL 0x00412380
00e5f1d2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e5f1d7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5f1df  488d0d28312b00          LEA RCX,[0x111230e]
00e5f1e6  488908                  MOV qword ptr [RAX],RCX
00e5f1e9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e5f1ee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e5f1f6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e5f1fb  488d055e971d00          LEA RAX,[0x1038960]
00e5f202  e8598c5bff              CALL 0x00417e60
00e5f207  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5f20f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5f217  833dc2a3430100          CMP dword ptr [0x022995e0],0x0
00e5f21e  6690                    NOP
00e5f220  7507                    JNZ 0x00e5f229
00e5f222  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e5f227  eb14                    JMP 0x00e5f23d
00e5f229  e8924a61ff              CALL 0x00473cc0
00e5f22e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e5f233  49890b                  MOV qword ptr [R11],RCX
00e5f236  488b10                  MOV RDX,qword ptr [RAX]
00e5f239  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5f23d  488908                  MOV qword ptr [RAX],RCX
00e5f240  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e5f245  bb0a000000              MOV EBX,0xa
00e5f24a  e811df62ff              CALL 0x0048d160
00e5f24f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5f254  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e5f259  488b0d38314001          MOV RCX,qword ptr [0x02262398]
00e5f260  488d0559001300          LEA RAX,[0xf8f2c0]
00e5f267  4889cb                  MOV RBX,RCX
00e5f26a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e5f26f  e8cc725bff              CALL 0x00416540
00e5f274  488b18                  MOV RBX,qword ptr [RAX]
00e5f277  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5f27b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e5f284  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e5f28d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e5f292  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e5f29a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e5f29f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e5f2a7  31c0                    XOR EAX,EAX
00e5f2a9  488d3d80e9c800          LEA RDI,[0x1aedc30]
00e5f2b0  be01000000              MOV ESI,0x1
00e5f2b5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e5f2ba  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e5f2bf  90                      NOP
00e5f2c0  e85ba25fff              CALL 0x00459520
00e5f2c5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e5f2cd  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e5f2d5  488d05c4821600          LEA RAX,[0xfc75a0]
00e5f2dc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e5f2e4  e8d7075bff              CALL 0x0040fac0
00e5f2e9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5f2f1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5f2f5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e5f2fa  4889c7                  MOV RDI,RAX
00e5f2fd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e5f305  4889ca                  MOV RDX,RCX
00e5f308  488d0d91821600          LEA RCX,[0xfc75a0]
00e5f30f  ffd2                    CALL RDX
00e5f311  4881c4a8000000          ADD RSP,0xa8
00e5f318  5d                      POP RBP
00e5f319  c3                      RET
00e5f31a  4881c4a8000000          ADD RSP,0xa8
00e5f321  5d                      POP RBP
00e5f322  c3                      RET
00e5f323  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5f328  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5f32d  e80e2a61ff              CALL 0x00471d40
00e5f332  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5f337  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5f33c  0f1f4000                NOP dword ptr [RAX]
00e5f340  e9dbfdffff              JMP 0x00e5f120
