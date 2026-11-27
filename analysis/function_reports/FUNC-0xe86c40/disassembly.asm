// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForProxyModelPermission.func1
// function_id: FUNC-0xe86c40
// entry: 0xe86c40  body_end(excl): 0xe86e64
// instructions: 109

00e86c40  4c8d6424d0              LEA R12,[RSP + -0x30]
00e86c45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e86c49  0f86f4010000            JBE 0x00e86e43
00e86c4f  55                      PUSH RBP
00e86c50  4889e5                  MOV RBP,RSP
00e86c53  4881eca8000000          SUB RSP,0xa8
00e86c5a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e86c62  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e86c6a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e86c6e  4889d9                  MOV RCX,RBX
00e86c71  4889c3                  MOV RBX,RAX
00e86c74  4889d0                  MOV RAX,RDX
00e86c77  e804020000              CALL 0x00e86e80
00e86c7c  0f1f4000                NOP dword ptr [RAX]
00e86c80  483dc8000000            CMP RAX,0xc8
00e86c86  0f84ae010000            JZ 0x00e86e3a
00e86c8c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e86c91  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e86c96  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e86c9b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e86ca0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e86ca8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e86caf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e86cb7  ffd2                    CALL RDX
00e86cb9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e86cbd  4889d8                  MOV RAX,RBX
00e86cc0  ffd1                    CALL RCX
00e86cc2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e86cc7  90                      NOP
00e86cc8  bb0c000000              MOV EBX,0xc
00e86ccd  488d05c92e2700          LEA RAX,[0x10f9b9d]
00e86cd4  e827a68bff              CALL 0x00741300
00e86cd9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e86ce1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e86ce6  488d05136b0c00          LEA RAX,[0xf4d800]
00e86ced  e88eb658ff              CALL 0x00412380
00e86cf2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e86cf7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e86cff  488d0d08b62800          LEA RCX,[0x111230e]
00e86d06  488908                  MOV qword ptr [RAX],RCX
00e86d09  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e86d0e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e86d16  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e86d1b  488d053e1c1b00          LEA RAX,[0x1038960]
00e86d22  e8391159ff              CALL 0x00417e60
00e86d27  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e86d2f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e86d37  833da228410100          CMP dword ptr [0x022995e0],0x0
00e86d3e  6690                    NOP
00e86d40  7507                    JNZ 0x00e86d49
00e86d42  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e86d47  eb14                    JMP 0x00e86d5d
00e86d49  e872cf5eff              CALL 0x00473cc0
00e86d4e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e86d53  49890b                  MOV qword ptr [R11],RCX
00e86d56  488b10                  MOV RDX,qword ptr [RAX]
00e86d59  49895308                MOV qword ptr [R11 + 0x8],RDX
00e86d5d  488908                  MOV qword ptr [RAX],RCX
00e86d60  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e86d65  bb0a000000              MOV EBX,0xa
00e86d6a  e8f16360ff              CALL 0x0048d160
00e86d6f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e86d74  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e86d79  488b0d18b63d01          MOV RCX,qword ptr [0x02262398]
00e86d80  488d0539851000          LEA RAX,[0xf8f2c0]
00e86d87  4889cb                  MOV RBX,RCX
00e86d8a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e86d8f  e8acf758ff              CALL 0x00416540
00e86d94  488b18                  MOV RBX,qword ptr [RAX]
00e86d97  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e86d9b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e86da4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e86dad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e86db2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e86dba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e86dbf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e86dc7  31c0                    XOR EAX,EAX
00e86dc9  488d3d606ec600          LEA RDI,[0x1aedc30]
00e86dd0  be01000000              MOV ESI,0x1
00e86dd5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e86dda  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e86ddf  90                      NOP
00e86de0  e83b275dff              CALL 0x00459520
00e86de5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e86ded  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e86df5  488d05a4071400          LEA RAX,[0xfc75a0]
00e86dfc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e86e04  e8b78c58ff              CALL 0x0040fac0
00e86e09  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e86e11  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e86e15  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e86e1a  4889c7                  MOV RDI,RAX
00e86e1d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e86e25  4889ca                  MOV RDX,RCX
00e86e28  488d0d71071400          LEA RCX,[0xfc75a0]
00e86e2f  ffd2                    CALL RDX
00e86e31  4881c4a8000000          ADD RSP,0xa8
00e86e38  5d                      POP RBP
00e86e39  c3                      RET
00e86e3a  4881c4a8000000          ADD RSP,0xa8
00e86e41  5d                      POP RBP
00e86e42  c3                      RET
00e86e43  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e86e48  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e86e4d  e8eeae5eff              CALL 0x00471d40
00e86e52  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e86e57  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e86e5c  0f1f4000                NOP dword ptr [RAX]
00e86e60  e9dbfdffff              JMP 0x00e86c40
