// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSamAutoMask.func1
// function_id: FUNC-0xe6a540
// entry: 0xe6a540  body_end(excl): 0xe6a764
// instructions: 109

00e6a540  4c8d6424d0              LEA R12,[RSP + -0x30]
00e6a545  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6a549  0f86f4010000            JBE 0x00e6a743
00e6a54f  55                      PUSH RBP
00e6a550  4889e5                  MOV RBP,RSP
00e6a553  4881eca8000000          SUB RSP,0xa8
00e6a55a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e6a562  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6a56a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6a56e  4889d9                  MOV RCX,RBX
00e6a571  4889c3                  MOV RBX,RAX
00e6a574  4889d0                  MOV RAX,RDX
00e6a577  e8249f0000              CALL 0x00e744a0
00e6a57c  0f1f4000                NOP dword ptr [RAX]
00e6a580  483dc8000000            CMP RAX,0xc8
00e6a586  0f84ae010000            JZ 0x00e6a73a
00e6a58c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e6a591  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e6a596  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e6a59b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e6a5a0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a5a8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6a5af  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a5b7  ffd2                    CALL RDX
00e6a5b9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6a5bd  4889d8                  MOV RAX,RBX
00e6a5c0  ffd1                    CALL RCX
00e6a5c2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e6a5c7  90                      NOP
00e6a5c8  bb0c000000              MOV EBX,0xc
00e6a5cd  488d05c9f52800          LEA RAX,[0x10f9b9d]
00e6a5d4  e8276d8dff              CALL 0x00741300
00e6a5d9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e6a5e1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e6a5e6  488d0513320e00          LEA RAX,[0xf4d800]
00e6a5ed  e88e7d5aff              CALL 0x00412380
00e6a5f2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e6a5f7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6a5ff  488d0d087d2a00          LEA RCX,[0x111230e]
00e6a606  488908                  MOV qword ptr [RAX],RCX
00e6a609  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6a60e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e6a616  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6a61b  488d053ee31c00          LEA RAX,[0x1038960]
00e6a622  e839d85aff              CALL 0x00417e60
00e6a627  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6a62f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e6a637  833da2ef420100          CMP dword ptr [0x022995e0],0x0
00e6a63e  6690                    NOP
00e6a640  7507                    JNZ 0x00e6a649
00e6a642  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a647  eb14                    JMP 0x00e6a65d
00e6a649  e8729660ff              CALL 0x00473cc0
00e6a64e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e6a653  49890b                  MOV qword ptr [R11],RCX
00e6a656  488b10                  MOV RDX,qword ptr [RAX]
00e6a659  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6a65d  488908                  MOV qword ptr [RAX],RCX
00e6a660  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e6a665  bb0a000000              MOV EBX,0xa
00e6a66a  e8f12a62ff              CALL 0x0048d160
00e6a66f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e6a674  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e6a679  488b0d187d3f01          MOV RCX,qword ptr [0x02262398]
00e6a680  488d05394c1200          LEA RAX,[0xf8f2c0]
00e6a687  4889cb                  MOV RBX,RCX
00e6a68a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e6a68f  e8acbe5aff              CALL 0x00416540
00e6a694  488b18                  MOV RBX,qword ptr [RAX]
00e6a697  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e6a69b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e6a6a4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6a6ad  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e6a6b2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6a6ba  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6a6bf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e6a6c7  31c0                    XOR EAX,EAX
00e6a6c9  488d3d6035c800          LEA RDI,[0x1aedc30]
00e6a6d0  be01000000              MOV ESI,0x1
00e6a6d5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6a6da  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6a6df  90                      NOP
00e6a6e0  e83bee5eff              CALL 0x00459520
00e6a6e5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6a6ed  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e6a6f5  488d05a4ce1500          LEA RAX,[0xfc75a0]
00e6a6fc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e6a704  e8b7535aff              CALL 0x0040fac0
00e6a709  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6a711  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e6a715  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6a71a  4889c7                  MOV RDI,RAX
00e6a71d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e6a725  4889ca                  MOV RDX,RCX
00e6a728  488d0d71ce1500          LEA RCX,[0xfc75a0]
00e6a72f  ffd2                    CALL RDX
00e6a731  4881c4a8000000          ADD RSP,0xa8
00e6a738  5d                      POP RBP
00e6a739  c3                      RET
00e6a73a  4881c4a8000000          ADD RSP,0xa8
00e6a741  5d                      POP RBP
00e6a742  c3                      RET
00e6a743  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6a748  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6a74d  e8ee7560ff              CALL 0x00471d40
00e6a752  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6a757  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6a75c  0f1f4000                NOP dword ptr [RAX]
00e6a760  e9dbfdffff              JMP 0x00e6a540
