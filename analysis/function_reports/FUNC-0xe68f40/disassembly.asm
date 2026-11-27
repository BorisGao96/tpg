// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesDocument.func1
// function_id: FUNC-0xe68f40
// entry: 0xe68f40  body_end(excl): 0xe69164
// instructions: 109

00e68f40  4c8d6424d0              LEA R12,[RSP + -0x30]
00e68f45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e68f49  0f86f4010000            JBE 0x00e69143
00e68f4f  55                      PUSH RBP
00e68f50  4889e5                  MOV RBP,RSP
00e68f53  4881eca8000000          SUB RSP,0xa8
00e68f5a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e68f62  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e68f6a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e68f6e  4889d9                  MOV RCX,RBX
00e68f71  4889c3                  MOV RBX,RAX
00e68f74  4889d0                  MOV RAX,RDX
00e68f77  e8a4460000              CALL 0x00e6d620
00e68f7c  0f1f4000                NOP dword ptr [RAX]
00e68f80  483dc8000000            CMP RAX,0xc8
00e68f86  0f84ae010000            JZ 0x00e6913a
00e68f8c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e68f91  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e68f96  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e68f9b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e68fa0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68fa8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e68faf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68fb7  ffd2                    CALL RDX
00e68fb9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e68fbd  4889d8                  MOV RAX,RBX
00e68fc0  ffd1                    CALL RCX
00e68fc2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e68fc7  90                      NOP
00e68fc8  bb0c000000              MOV EBX,0xc
00e68fcd  488d05c90b2900          LEA RAX,[0x10f9b9d]
00e68fd4  e827838dff              CALL 0x00741300
00e68fd9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e68fe1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e68fe6  488d0513480e00          LEA RAX,[0xf4d800]
00e68fed  e88e935aff              CALL 0x00412380
00e68ff2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e68ff7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e68fff  488d0d08932a00          LEA RCX,[0x111230e]
00e69006  488908                  MOV qword ptr [RAX],RCX
00e69009  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6900e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e69016  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6901b  488d053ef91c00          LEA RAX,[0x1038960]
00e69022  e839ee5aff              CALL 0x00417e60
00e69027  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6902f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e69037  833da205430100          CMP dword ptr [0x022995e0],0x0
00e6903e  6690                    NOP
00e69040  7507                    JNZ 0x00e69049
00e69042  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69047  eb14                    JMP 0x00e6905d
00e69049  e872ac60ff              CALL 0x00473cc0
00e6904e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69053  49890b                  MOV qword ptr [R11],RCX
00e69056  488b10                  MOV RDX,qword ptr [RAX]
00e69059  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6905d  488908                  MOV qword ptr [RAX],RCX
00e69060  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e69065  bb0a000000              MOV EBX,0xa
00e6906a  e8f14062ff              CALL 0x0048d160
00e6906f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e69074  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e69079  488b0d18933f01          MOV RCX,qword ptr [0x02262398]
00e69080  488d0539621200          LEA RAX,[0xf8f2c0]
00e69087  4889cb                  MOV RBX,RCX
00e6908a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6908f  e8acd45aff              CALL 0x00416540
00e69094  488b18                  MOV RBX,qword ptr [RAX]
00e69097  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6909b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e690a4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e690ad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e690b2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e690ba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e690bf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e690c7  31c0                    XOR EAX,EAX
00e690c9  488d3d604bc800          LEA RDI,[0x1aedc30]
00e690d0  be01000000              MOV ESI,0x1
00e690d5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e690da  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e690df  90                      NOP
00e690e0  e83b045fff              CALL 0x00459520
00e690e5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e690ed  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e690f5  488d05a4e41500          LEA RAX,[0xfc75a0]
00e690fc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e69104  e8b7695aff              CALL 0x0040fac0
00e69109  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69111  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e69115  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6911a  4889c7                  MOV RDI,RAX
00e6911d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69125  4889ca                  MOV RDX,RCX
00e69128  488d0d71e41500          LEA RCX,[0xfc75a0]
00e6912f  ffd2                    CALL RDX
00e69131  4881c4a8000000          ADD RSP,0xa8
00e69138  5d                      POP RBP
00e69139  c3                      RET
00e6913a  4881c4a8000000          ADD RSP,0xa8
00e69141  5d                      POP RBP
00e69142  c3                      RET
00e69143  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69148  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6914d  e8ee8b60ff              CALL 0x00471d40
00e69152  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69157  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6915c  0f1f4000                NOP dword ptr [RAX]
00e69160  e9dbfdffff              JMP 0x00e68f40
