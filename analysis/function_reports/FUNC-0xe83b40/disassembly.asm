// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateRun.func1
// function_id: FUNC-0xe83b40
// entry: 0xe83b40  body_end(excl): 0xe83d64
// instructions: 109

00e83b40  4c8d6424d0              LEA R12,[RSP + -0x30]
00e83b45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e83b49  0f86f4010000            JBE 0x00e83d43
00e83b4f  55                      PUSH RBP
00e83b50  4889e5                  MOV RBP,RSP
00e83b53  4881eca8000000          SUB RSP,0xa8
00e83b5a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e83b62  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e83b6a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e83b6e  4889d9                  MOV RCX,RBX
00e83b71  4889c3                  MOV RBX,RAX
00e83b74  4889d0                  MOV RAX,RDX
00e83b77  e804020000              CALL 0x00e83d80
00e83b7c  0f1f4000                NOP dword ptr [RAX]
00e83b80  483dc8000000            CMP RAX,0xc8
00e83b86  0f84ae010000            JZ 0x00e83d3a
00e83b8c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e83b91  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e83b96  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e83b9b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e83ba0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e83ba8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e83baf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e83bb7  ffd2                    CALL RDX
00e83bb9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e83bbd  4889d8                  MOV RAX,RBX
00e83bc0  ffd1                    CALL RCX
00e83bc2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e83bc7  90                      NOP
00e83bc8  bb0c000000              MOV EBX,0xc
00e83bcd  488d05c95f2700          LEA RAX,[0x10f9b9d]
00e83bd4  e827d78bff              CALL 0x00741300
00e83bd9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e83be1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e83be6  488d05139c0c00          LEA RAX,[0xf4d800]
00e83bed  e88ee758ff              CALL 0x00412380
00e83bf2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e83bf7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e83bff  488d0d08e72800          LEA RCX,[0x111230e]
00e83c06  488908                  MOV qword ptr [RAX],RCX
00e83c09  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e83c0e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e83c16  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e83c1b  488d053e4d1b00          LEA RAX,[0x1038960]
00e83c22  e8394259ff              CALL 0x00417e60
00e83c27  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e83c2f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e83c37  833da259410100          CMP dword ptr [0x022995e0],0x0
00e83c3e  6690                    NOP
00e83c40  7507                    JNZ 0x00e83c49
00e83c42  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e83c47  eb14                    JMP 0x00e83c5d
00e83c49  e872005fff              CALL 0x00473cc0
00e83c4e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e83c53  49890b                  MOV qword ptr [R11],RCX
00e83c56  488b10                  MOV RDX,qword ptr [RAX]
00e83c59  49895308                MOV qword ptr [R11 + 0x8],RDX
00e83c5d  488908                  MOV qword ptr [RAX],RCX
00e83c60  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e83c65  bb0a000000              MOV EBX,0xa
00e83c6a  e8f19460ff              CALL 0x0048d160
00e83c6f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e83c74  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e83c79  488b0d18e73d01          MOV RCX,qword ptr [0x02262398]
00e83c80  488d0539b61000          LEA RAX,[0xf8f2c0]
00e83c87  4889cb                  MOV RBX,RCX
00e83c8a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e83c8f  e8ac2859ff              CALL 0x00416540
00e83c94  488b18                  MOV RBX,qword ptr [RAX]
00e83c97  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e83c9b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e83ca4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e83cad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e83cb2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e83cba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e83cbf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e83cc7  31c0                    XOR EAX,EAX
00e83cc9  488d3d609fc600          LEA RDI,[0x1aedc30]
00e83cd0  be01000000              MOV ESI,0x1
00e83cd5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e83cda  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e83cdf  90                      NOP
00e83ce0  e83b585dff              CALL 0x00459520
00e83ce5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e83ced  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e83cf5  488d05a4381400          LEA RAX,[0xfc75a0]
00e83cfc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e83d04  e8b7bd58ff              CALL 0x0040fac0
00e83d09  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e83d11  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e83d15  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e83d1a  4889c7                  MOV RDI,RAX
00e83d1d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e83d25  4889ca                  MOV RDX,RCX
00e83d28  488d0d71381400          LEA RCX,[0xfc75a0]
00e83d2f  ffd2                    CALL RDX
00e83d31  4881c4a8000000          ADD RSP,0xa8
00e83d38  5d                      POP RBP
00e83d39  c3                      RET
00e83d3a  4881c4a8000000          ADD RSP,0xa8
00e83d41  5d                      POP RBP
00e83d42  c3                      RET
00e83d43  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e83d48  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e83d4d  e8eedf5eff              CALL 0x00471d40
00e83d52  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e83d57  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e83d5c  0f1f4000                NOP dword ptr [RAX]
00e83d60  e9dbfdffff              JMP 0x00e83b40
