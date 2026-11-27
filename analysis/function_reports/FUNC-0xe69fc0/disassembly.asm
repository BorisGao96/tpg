// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesExtractImageFeature.func1
// function_id: FUNC-0xe69fc0
// entry: 0xe69fc0  body_end(excl): 0xe6a1e4
// instructions: 109

00e69fc0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e69fc5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e69fc9  0f86f4010000            JBE 0x00e6a1c3
00e69fcf  55                      PUSH RBP
00e69fd0  4889e5                  MOV RBP,RSP
00e69fd3  4881eca8000000          SUB RSP,0xa8
00e69fda  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e69fe2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e69fea  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e69fee  4889d9                  MOV RCX,RBX
00e69ff1  4889c3                  MOV RBX,RAX
00e69ff4  4889d0                  MOV RAX,RDX
00e69ff7  e8448c0000              CALL 0x00e72c40
00e69ffc  0f1f4000                NOP dword ptr [RAX]
00e6a000  483dc8000000            CMP RAX,0xc8
00e6a006  0f84ae010000            JZ 0x00e6a1ba
00e6a00c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e6a011  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e6a016  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6a01b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e6a020  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a028  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6a02f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a037  ffd2                    CALL RDX
00e6a039  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6a03d  4889d8                  MOV RAX,RBX
00e6a040  ffd1                    CALL RCX
00e6a042  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e6a047  90                      NOP
00e6a048  bb0c000000              MOV EBX,0xc
00e6a04d  488d0549fb2800          LEA RAX,[0x10f9b9d]
00e6a054  e8a7728dff              CALL 0x00741300
00e6a059  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e6a061  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e6a066  488d0593370e00          LEA RAX,[0xf4d800]
00e6a06d  e80e835aff              CALL 0x00412380
00e6a072  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e6a077  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6a07f  488d0d88822a00          LEA RCX,[0x111230e]
00e6a086  488908                  MOV qword ptr [RAX],RCX
00e6a089  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6a08e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e6a096  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6a09b  488d05bee81c00          LEA RAX,[0x1038960]
00e6a0a2  e8b9dd5aff              CALL 0x00417e60
00e6a0a7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6a0af  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e6a0b7  833d22f5420100          CMP dword ptr [0x022995e0],0x0
00e6a0be  6690                    NOP
00e6a0c0  7507                    JNZ 0x00e6a0c9
00e6a0c2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a0c7  eb14                    JMP 0x00e6a0dd
00e6a0c9  e8f29b60ff              CALL 0x00473cc0
00e6a0ce  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a0d3  49890b                  MOV qword ptr [R11],RCX
00e6a0d6  488b10                  MOV RDX,qword ptr [RAX]
00e6a0d9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6a0dd  488908                  MOV qword ptr [RAX],RCX
00e6a0e0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e6a0e5  bb0a000000              MOV EBX,0xa
00e6a0ea  e8713062ff              CALL 0x0048d160
00e6a0ef  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e6a0f4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e6a0f9  488b0d98823f01          MOV RCX,qword ptr [0x02262398]
00e6a100  488d05b9511200          LEA RAX,[0xf8f2c0]
00e6a107  4889cb                  MOV RBX,RCX
00e6a10a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6a10f  e82cc45aff              CALL 0x00416540
00e6a114  488b18                  MOV RBX,qword ptr [RAX]
00e6a117  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6a11b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e6a124  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6a12d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e6a132  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6a13a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6a13f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e6a147  31c0                    XOR EAX,EAX
00e6a149  488d3de03ac800          LEA RDI,[0x1aedc30]
00e6a150  be01000000              MOV ESI,0x1
00e6a155  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6a15a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6a15f  90                      NOP
00e6a160  e8bbf35eff              CALL 0x00459520
00e6a165  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6a16d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e6a175  488d0524d41500          LEA RAX,[0xfc75a0]
00e6a17c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e6a184  e837595aff              CALL 0x0040fac0
00e6a189  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a191  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e6a195  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6a19a  4889c7                  MOV RDI,RAX
00e6a19d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a1a5  4889ca                  MOV RDX,RCX
00e6a1a8  488d0df1d31500          LEA RCX,[0xfc75a0]
00e6a1af  ffd2                    CALL RDX
00e6a1b1  4881c4a8000000          ADD RSP,0xa8
00e6a1b8  5d                      POP RBP
00e6a1b9  c3                      RET
00e6a1ba  4881c4a8000000          ADD RSP,0xa8
00e6a1c1  5d                      POP RBP
00e6a1c2  c3                      RET
00e6a1c3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6a1c8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6a1cd  e86e7b60ff              CALL 0x00471d40
00e6a1d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6a1d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6a1dc  0f1f4000                NOP dword ptr [RAX]
00e6a1e0  e9dbfdffff              JMP 0x00e69fc0
