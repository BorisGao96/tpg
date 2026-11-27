// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesPanoramaGen.func1
// function_id: FUNC-0xe689c0
// entry: 0xe689c0  body_end(excl): 0xe68be4
// instructions: 109

00e689c0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e689c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e689c9  0f86f4010000            JBE 0x00e68bc3
00e689cf  55                      PUSH RBP
00e689d0  4889e5                  MOV RBP,RSP
00e689d3  4881eca8000000          SUB RSP,0xa8
00e689da  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e689e2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e689ea  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e689ee  4889d9                  MOV RCX,RBX
00e689f1  4889c3                  MOV RBX,RAX
00e689f4  4889d0                  MOV RAX,RDX
00e689f7  e8a42d0000              CALL 0x00e6b7a0
00e689fc  0f1f4000                NOP dword ptr [RAX]
00e68a00  483dc8000000            CMP RAX,0xc8
00e68a06  0f84ae010000            JZ 0x00e68bba
00e68a0c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e68a11  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e68a16  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e68a1b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e68a20  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68a28  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e68a2f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68a37  ffd2                    CALL RDX
00e68a39  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e68a3d  4889d8                  MOV RAX,RBX
00e68a40  ffd1                    CALL RCX
00e68a42  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e68a47  90                      NOP
00e68a48  bb0c000000              MOV EBX,0xc
00e68a4d  488d0549112900          LEA RAX,[0x10f9b9d]
00e68a54  e8a7888dff              CALL 0x00741300
00e68a59  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e68a61  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e68a66  488d05934d0e00          LEA RAX,[0xf4d800]
00e68a6d  e80e995aff              CALL 0x00412380
00e68a72  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e68a77  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e68a7f  488d0d88982a00          LEA RCX,[0x111230e]
00e68a86  488908                  MOV qword ptr [RAX],RCX
00e68a89  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e68a8e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e68a96  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e68a9b  488d05befe1c00          LEA RAX,[0x1038960]
00e68aa2  e8b9f35aff              CALL 0x00417e60
00e68aa7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e68aaf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e68ab7  833d220b430100          CMP dword ptr [0x022995e0],0x0
00e68abe  6690                    NOP
00e68ac0  7507                    JNZ 0x00e68ac9
00e68ac2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68ac7  eb14                    JMP 0x00e68add
00e68ac9  e8f2b160ff              CALL 0x00473cc0
00e68ace  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68ad3  49890b                  MOV qword ptr [R11],RCX
00e68ad6  488b10                  MOV RDX,qword ptr [RAX]
00e68ad9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e68add  488908                  MOV qword ptr [RAX],RCX
00e68ae0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e68ae5  bb0a000000              MOV EBX,0xa
00e68aea  e8714662ff              CALL 0x0048d160
00e68aef  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e68af4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e68af9  488b0d98983f01          MOV RCX,qword ptr [0x02262398]
00e68b00  488d05b9671200          LEA RAX,[0xf8f2c0]
00e68b07  4889cb                  MOV RBX,RCX
00e68b0a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e68b0f  e82cda5aff              CALL 0x00416540
00e68b14  488b18                  MOV RBX,qword ptr [RAX]
00e68b17  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e68b1b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e68b24  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e68b2d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e68b32  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e68b3a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e68b3f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e68b47  31c0                    XOR EAX,EAX
00e68b49  488d3de050c800          LEA RDI,[0x1aedc30]
00e68b50  be01000000              MOV ESI,0x1
00e68b55  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e68b5a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e68b5f  90                      NOP
00e68b60  e8bb095fff              CALL 0x00459520
00e68b65  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e68b6d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e68b75  488d0524ea1500          LEA RAX,[0xfc75a0]
00e68b7c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e68b84  e8376f5aff              CALL 0x0040fac0
00e68b89  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68b91  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e68b95  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e68b9a  4889c7                  MOV RDI,RAX
00e68b9d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68ba5  4889ca                  MOV RDX,RCX
00e68ba8  488d0df1e91500          LEA RCX,[0xfc75a0]
00e68baf  ffd2                    CALL RDX
00e68bb1  4881c4a8000000          ADD RSP,0xa8
00e68bb8  5d                      POP RBP
00e68bb9  c3                      RET
00e68bba  4881c4a8000000          ADD RSP,0xa8
00e68bc1  5d                      POP RBP
00e68bc2  c3                      RET
00e68bc3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68bc8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e68bcd  e86e9160ff              CALL 0x00471d40
00e68bd2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e68bd7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e68bdc  0f1f4000                NOP dword ptr [RAX]
00e68be0  e9dbfdffff              JMP 0x00e689c0
