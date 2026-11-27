// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesColor.func1
// function_id: FUNC-0xe7d4e0
// entry: 0xe7d4e0  body_end(excl): 0xe7d704
// instructions: 109

00e7d4e0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7d4e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7d4e9  0f86f4010000            JBE 0x00e7d6e3
00e7d4ef  55                      PUSH RBP
00e7d4f0  4889e5                  MOV RBP,RSP
00e7d4f3  4881eca8000000          SUB RSP,0xa8
00e7d4fa  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7d502  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7d50a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7d50e  4889d9                  MOV RCX,RBX
00e7d511  4889c3                  MOV RBX,RAX
00e7d514  4889d0                  MOV RAX,RDX
00e7d517  e86488ffff              CALL 0x00e75d80
00e7d51c  0f1f4000                NOP dword ptr [RAX]
00e7d520  483dc8000000            CMP RAX,0xc8
00e7d526  0f84ae010000            JZ 0x00e7d6da
00e7d52c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7d531  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7d536  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7d53b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7d540  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7d548  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7d54f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7d557  ffd2                    CALL RDX
00e7d559  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7d55d  4889d8                  MOV RAX,RBX
00e7d560  ffd1                    CALL RCX
00e7d562  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7d567  90                      NOP
00e7d568  bb0c000000              MOV EBX,0xc
00e7d56d  488d0529c62700          LEA RAX,[0x10f9b9d]
00e7d574  e8873d8cff              CALL 0x00741300
00e7d579  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7d581  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7d586  488d0573020d00          LEA RAX,[0xf4d800]
00e7d58d  e8ee4d59ff              CALL 0x00412380
00e7d592  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7d597  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7d59f  488d0d684d2900          LEA RCX,[0x111230e]
00e7d5a6  488908                  MOV qword ptr [RAX],RCX
00e7d5a9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7d5ae  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7d5b6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7d5bb  488d059eb31b00          LEA RAX,[0x1038960]
00e7d5c2  e899a859ff              CALL 0x00417e60
00e7d5c7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7d5cf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7d5d7  833d02c0410100          CMP dword ptr [0x022995e0],0x0
00e7d5de  6690                    NOP
00e7d5e0  7507                    JNZ 0x00e7d5e9
00e7d5e2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7d5e7  eb14                    JMP 0x00e7d5fd
00e7d5e9  e8d2665fff              CALL 0x00473cc0
00e7d5ee  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7d5f3  49890b                  MOV qword ptr [R11],RCX
00e7d5f6  488b10                  MOV RDX,qword ptr [RAX]
00e7d5f9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7d5fd  488908                  MOV qword ptr [RAX],RCX
00e7d600  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7d605  bb0a000000              MOV EBX,0xa
00e7d60a  e851fb60ff              CALL 0x0048d160
00e7d60f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7d614  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7d619  488b0d784d3e01          MOV RCX,qword ptr [0x02262398]
00e7d620  488d05991c1100          LEA RAX,[0xf8f2c0]
00e7d627  4889cb                  MOV RBX,RCX
00e7d62a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7d62f  e80c8f59ff              CALL 0x00416540
00e7d634  488b18                  MOV RBX,qword ptr [RAX]
00e7d637  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7d63b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7d644  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7d64d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7d652  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7d65a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7d65f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7d667  31c0                    XOR EAX,EAX
00e7d669  488d3dc005c700          LEA RDI,[0x1aedc30]
00e7d670  be01000000              MOV ESI,0x1
00e7d675  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7d67a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7d67f  90                      NOP
00e7d680  e89bbe5dff              CALL 0x00459520
00e7d685  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7d68d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7d695  488d05049f1400          LEA RAX,[0xfc75a0]
00e7d69c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7d6a4  e8172459ff              CALL 0x0040fac0
00e7d6a9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7d6b1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7d6b5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7d6ba  4889c7                  MOV RDI,RAX
00e7d6bd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7d6c5  4889ca                  MOV RDX,RCX
00e7d6c8  488d0dd19e1400          LEA RCX,[0xfc75a0]
00e7d6cf  ffd2                    CALL RDX
00e7d6d1  4881c4a8000000          ADD RSP,0xa8
00e7d6d8  5d                      POP RBP
00e7d6d9  c3                      RET
00e7d6da  4881c4a8000000          ADD RSP,0xa8
00e7d6e1  5d                      POP RBP
00e7d6e2  c3                      RET
00e7d6e3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d6e8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7d6ed  e84e465fff              CALL 0x00471d40
00e7d6f2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d6f7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7d6fc  0f1f4000                NOP dword ptr [RAX]
00e7d700  e9dbfdffff              JMP 0x00e7d4e0
