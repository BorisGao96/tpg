// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateThreadAndRun.func1
// function_id: FUNC-0xe84f40
// entry: 0xe84f40  body_end(excl): 0xe85164
// instructions: 109

00e84f40  4c8d6424d0              LEA R12,[RSP + -0x30]
00e84f45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e84f49  0f86f4010000            JBE 0x00e85143
00e84f4f  55                      PUSH RBP
00e84f50  4889e5                  MOV RBP,RSP
00e84f53  4881eca8000000          SUB RSP,0xa8
00e84f5a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e84f62  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e84f6a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e84f6e  4889d9                  MOV RCX,RBX
00e84f71  4889c3                  MOV RBX,RAX
00e84f74  4889d0                  MOV RAX,RDX
00e84f77  e804020000              CALL 0x00e85180
00e84f7c  0f1f4000                NOP dword ptr [RAX]
00e84f80  483dc8000000            CMP RAX,0xc8
00e84f86  0f84ae010000            JZ 0x00e8513a
00e84f8c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e84f91  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e84f96  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e84f9b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e84fa0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e84fa8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e84faf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e84fb7  ffd2                    CALL RDX
00e84fb9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e84fbd  4889d8                  MOV RAX,RBX
00e84fc0  ffd1                    CALL RCX
00e84fc2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e84fc7  90                      NOP
00e84fc8  bb0c000000              MOV EBX,0xc
00e84fcd  488d05c94b2700          LEA RAX,[0x10f9b9d]
00e84fd4  e827c38bff              CALL 0x00741300
00e84fd9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e84fe1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e84fe6  488d0513880c00          LEA RAX,[0xf4d800]
00e84fed  e88ed358ff              CALL 0x00412380
00e84ff2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e84ff7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e84fff  488d0d08d32800          LEA RCX,[0x111230e]
00e85006  488908                  MOV qword ptr [RAX],RCX
00e85009  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e8500e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e85016  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e8501b  488d053e391b00          LEA RAX,[0x1038960]
00e85022  e8392e59ff              CALL 0x00417e60
00e85027  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8502f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e85037  833da245410100          CMP dword ptr [0x022995e0],0x0
00e8503e  6690                    NOP
00e85040  7507                    JNZ 0x00e85049
00e85042  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e85047  eb14                    JMP 0x00e8505d
00e85049  e872ec5eff              CALL 0x00473cc0
00e8504e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e85053  49890b                  MOV qword ptr [R11],RCX
00e85056  488b10                  MOV RDX,qword ptr [RAX]
00e85059  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8505d  488908                  MOV qword ptr [RAX],RCX
00e85060  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e85065  bb0a000000              MOV EBX,0xa
00e8506a  e8f18060ff              CALL 0x0048d160
00e8506f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e85074  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e85079  488b0d18d33d01          MOV RCX,qword ptr [0x02262398]
00e85080  488d0539a21000          LEA RAX,[0xf8f2c0]
00e85087  4889cb                  MOV RBX,RCX
00e8508a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e8508f  e8ac1459ff              CALL 0x00416540
00e85094  488b18                  MOV RBX,qword ptr [RAX]
00e85097  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e8509b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e850a4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e850ad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e850b2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e850ba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e850bf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e850c7  31c0                    XOR EAX,EAX
00e850c9  488d3d608bc600          LEA RDI,[0x1aedc30]
00e850d0  be01000000              MOV ESI,0x1
00e850d5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e850da  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e850df  90                      NOP
00e850e0  e83b445dff              CALL 0x00459520
00e850e5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e850ed  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e850f5  488d05a4241400          LEA RAX,[0xfc75a0]
00e850fc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e85104  e8b7a958ff              CALL 0x0040fac0
00e85109  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e85111  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e85115  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8511a  4889c7                  MOV RDI,RAX
00e8511d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e85125  4889ca                  MOV RDX,RCX
00e85128  488d0d71241400          LEA RCX,[0xfc75a0]
00e8512f  ffd2                    CALL RDX
00e85131  4881c4a8000000          ADD RSP,0xa8
00e85138  5d                      POP RBP
00e85139  c3                      RET
00e8513a  4881c4a8000000          ADD RSP,0xa8
00e85141  5d                      POP RBP
00e85142  c3                      RET
00e85143  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e85148  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8514d  e8eecb5eff              CALL 0x00471d40
00e85152  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e85157  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8515c  0f1f4000                NOP dword ptr [RAX]
00e85160  e9dbfdffff              JMP 0x00e84f40
