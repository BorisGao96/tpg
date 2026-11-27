// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesBoxTextGen.func1
// function_id: FUNC-0xe68c80
// entry: 0xe68c80  body_end(excl): 0xe68ea4
// instructions: 109

00e68c80  4c8d6424d0              LEA R12,[RSP + -0x30]
00e68c85  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e68c89  0f86f4010000            JBE 0x00e68e83
00e68c8f  55                      PUSH RBP
00e68c90  4889e5                  MOV RBP,RSP
00e68c93  4881eca8000000          SUB RSP,0xa8
00e68c9a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e68ca2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e68caa  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e68cae  4889d9                  MOV RCX,RBX
00e68cb1  4889c3                  MOV RBX,RAX
00e68cb4  4889d0                  MOV RAX,RDX
00e68cb7  e8c4390000              CALL 0x00e6c680
00e68cbc  0f1f4000                NOP dword ptr [RAX]
00e68cc0  483dc8000000            CMP RAX,0xc8
00e68cc6  0f84ae010000            JZ 0x00e68e7a
00e68ccc  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e68cd1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e68cd6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e68cdb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e68ce0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68ce8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e68cef  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68cf7  ffd2                    CALL RDX
00e68cf9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e68cfd  4889d8                  MOV RAX,RBX
00e68d00  ffd1                    CALL RCX
00e68d02  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e68d07  90                      NOP
00e68d08  bb0c000000              MOV EBX,0xc
00e68d0d  488d05890e2900          LEA RAX,[0x10f9b9d]
00e68d14  e8e7858dff              CALL 0x00741300
00e68d19  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e68d21  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e68d26  488d05d34a0e00          LEA RAX,[0xf4d800]
00e68d2d  e84e965aff              CALL 0x00412380
00e68d32  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e68d37  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e68d3f  488d0dc8952a00          LEA RCX,[0x111230e]
00e68d46  488908                  MOV qword ptr [RAX],RCX
00e68d49  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e68d4e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e68d56  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e68d5b  488d05fefb1c00          LEA RAX,[0x1038960]
00e68d62  e8f9f05aff              CALL 0x00417e60
00e68d67  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e68d6f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e68d77  833d6208430100          CMP dword ptr [0x022995e0],0x0
00e68d7e  6690                    NOP
00e68d80  7507                    JNZ 0x00e68d89
00e68d82  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68d87  eb14                    JMP 0x00e68d9d
00e68d89  e832af60ff              CALL 0x00473cc0
00e68d8e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e68d93  49890b                  MOV qword ptr [R11],RCX
00e68d96  488b10                  MOV RDX,qword ptr [RAX]
00e68d99  49895308                MOV qword ptr [R11 + 0x8],RDX
00e68d9d  488908                  MOV qword ptr [RAX],RCX
00e68da0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e68da5  bb0a000000              MOV EBX,0xa
00e68daa  e8b14362ff              CALL 0x0048d160
00e68daf  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e68db4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e68db9  488b0dd8953f01          MOV RCX,qword ptr [0x02262398]
00e68dc0  488d05f9641200          LEA RAX,[0xf8f2c0]
00e68dc7  4889cb                  MOV RBX,RCX
00e68dca  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e68dcf  e86cd75aff              CALL 0x00416540
00e68dd4  488b18                  MOV RBX,qword ptr [RAX]
00e68dd7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e68ddb  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e68de4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e68ded  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e68df2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e68dfa  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e68dff  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e68e07  31c0                    XOR EAX,EAX
00e68e09  488d3d204ec800          LEA RDI,[0x1aedc30]
00e68e10  be01000000              MOV ESI,0x1
00e68e15  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e68e1a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e68e1f  90                      NOP
00e68e20  e8fb065fff              CALL 0x00459520
00e68e25  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e68e2d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e68e35  488d0564e71500          LEA RAX,[0xfc75a0]
00e68e3c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e68e44  e8776c5aff              CALL 0x0040fac0
00e68e49  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e68e51  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e68e55  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e68e5a  4889c7                  MOV RDI,RAX
00e68e5d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e68e65  4889ca                  MOV RDX,RCX
00e68e68  488d0d31e71500          LEA RCX,[0xfc75a0]
00e68e6f  ffd2                    CALL RDX
00e68e71  4881c4a8000000          ADD RSP,0xa8
00e68e78  5d                      POP RBP
00e68e79  c3                      RET
00e68e7a  4881c4a8000000          ADD RSP,0xa8
00e68e81  5d                      POP RBP
00e68e82  c3                      RET
00e68e83  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68e88  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e68e8d  e8ae8e60ff              CALL 0x00471d40
00e68e92  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e68e97  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e68e9c  0f1f4000                NOP dword ptr [RAX]
00e68ea0  e9dbfdffff              JMP 0x00e68c80
