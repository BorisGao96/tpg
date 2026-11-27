// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesInPaint.func1
// function_id: FUNC-0xe69a40
// entry: 0xe69a40  body_end(excl): 0xe69c64
// instructions: 109

00e69a40  4c8d6424d0              LEA R12,[RSP + -0x30]
00e69a45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e69a49  0f86f4010000            JBE 0x00e69c43
00e69a4f  55                      PUSH RBP
00e69a50  4889e5                  MOV RBP,RSP
00e69a53  4881eca8000000          SUB RSP,0xa8
00e69a5a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e69a62  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e69a6a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e69a6e  4889d9                  MOV RCX,RBX
00e69a71  4889c3                  MOV RBX,RAX
00e69a74  4889d0                  MOV RAX,RDX
00e69a77  e8e4740000              CALL 0x00e70f60
00e69a7c  0f1f4000                NOP dword ptr [RAX]
00e69a80  483dc8000000            CMP RAX,0xc8
00e69a86  0f84ae010000            JZ 0x00e69c3a
00e69a8c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e69a91  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e69a96  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e69a9b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e69aa0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69aa8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e69aaf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69ab7  ffd2                    CALL RDX
00e69ab9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e69abd  4889d8                  MOV RAX,RBX
00e69ac0  ffd1                    CALL RCX
00e69ac2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e69ac7  90                      NOP
00e69ac8  bb0c000000              MOV EBX,0xc
00e69acd  488d05c9002900          LEA RAX,[0x10f9b9d]
00e69ad4  e827788dff              CALL 0x00741300
00e69ad9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e69ae1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e69ae6  488d05133d0e00          LEA RAX,[0xf4d800]
00e69aed  e88e885aff              CALL 0x00412380
00e69af2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e69af7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e69aff  488d0d08882a00          LEA RCX,[0x111230e]
00e69b06  488908                  MOV qword ptr [RAX],RCX
00e69b09  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e69b0e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e69b16  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e69b1b  488d053eee1c00          LEA RAX,[0x1038960]
00e69b22  e839e35aff              CALL 0x00417e60
00e69b27  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e69b2f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e69b37  833da2fa420100          CMP dword ptr [0x022995e0],0x0
00e69b3e  6690                    NOP
00e69b40  7507                    JNZ 0x00e69b49
00e69b42  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69b47  eb14                    JMP 0x00e69b5d
00e69b49  e872a160ff              CALL 0x00473cc0
00e69b4e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69b53  49890b                  MOV qword ptr [R11],RCX
00e69b56  488b10                  MOV RDX,qword ptr [RAX]
00e69b59  49895308                MOV qword ptr [R11 + 0x8],RDX
00e69b5d  488908                  MOV qword ptr [RAX],RCX
00e69b60  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e69b65  bb0a000000              MOV EBX,0xa
00e69b6a  e8f13562ff              CALL 0x0048d160
00e69b6f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e69b74  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e69b79  488b0d18883f01          MOV RCX,qword ptr [0x02262398]
00e69b80  488d0539571200          LEA RAX,[0xf8f2c0]
00e69b87  4889cb                  MOV RBX,RCX
00e69b8a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e69b8f  e8acc95aff              CALL 0x00416540
00e69b94  488b18                  MOV RBX,qword ptr [RAX]
00e69b97  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e69b9b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e69ba4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e69bad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e69bb2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e69bba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e69bbf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e69bc7  31c0                    XOR EAX,EAX
00e69bc9  488d3d6040c800          LEA RDI,[0x1aedc30]
00e69bd0  be01000000              MOV ESI,0x1
00e69bd5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e69bda  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e69bdf  90                      NOP
00e69be0  e83bf95eff              CALL 0x00459520
00e69be5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e69bed  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e69bf5  488d05a4d91500          LEA RAX,[0xfc75a0]
00e69bfc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e69c04  e8b75e5aff              CALL 0x0040fac0
00e69c09  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69c11  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e69c15  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e69c1a  4889c7                  MOV RDI,RAX
00e69c1d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69c25  4889ca                  MOV RDX,RCX
00e69c28  488d0d71d91500          LEA RCX,[0xfc75a0]
00e69c2f  ffd2                    CALL RDX
00e69c31  4881c4a8000000          ADD RSP,0xa8
00e69c38  5d                      POP RBP
00e69c39  c3                      RET
00e69c3a  4881c4a8000000          ADD RSP,0xa8
00e69c41  5d                      POP RBP
00e69c42  c3                      RET
00e69c43  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69c48  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e69c4d  e8ee8060ff              CALL 0x00471d40
00e69c52  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69c57  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e69c5c  0f1f4000                NOP dword ptr [RAX]
00e69c60  e9dbfdffff              JMP 0x00e69a40
