// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesAutoRmWatermark.func1
// function_id: FUNC-0xe7da60
// entry: 0xe7da60  body_end(excl): 0xe7dc84
// instructions: 109

00e7da60  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7da65  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7da69  0f86f4010000            JBE 0x00e7dc63
00e7da6f  55                      PUSH RBP
00e7da70  4889e5                  MOV RBP,RSP
00e7da73  4881eca8000000          SUB RSP,0xa8
00e7da7a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7da82  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7da8a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7da8e  4889d9                  MOV RCX,RBX
00e7da91  4889c3                  MOV RBX,RAX
00e7da94  4889d0                  MOV RAX,RDX
00e7da97  e864a0ffff              CALL 0x00e77b00
00e7da9c  0f1f4000                NOP dword ptr [RAX]
00e7daa0  483dc8000000            CMP RAX,0xc8
00e7daa6  0f84ae010000            JZ 0x00e7dc5a
00e7daac  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7dab1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7dab6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7dabb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7dac0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7dac8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7dacf  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7dad7  ffd2                    CALL RDX
00e7dad9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7dadd  4889d8                  MOV RAX,RBX
00e7dae0  ffd1                    CALL RCX
00e7dae2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7dae7  90                      NOP
00e7dae8  bb0c000000              MOV EBX,0xc
00e7daed  488d05a9c02700          LEA RAX,[0x10f9b9d]
00e7daf4  e807388cff              CALL 0x00741300
00e7daf9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7db01  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7db06  488d05f3fc0c00          LEA RAX,[0xf4d800]
00e7db0d  e86e4859ff              CALL 0x00412380
00e7db12  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7db17  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7db1f  488d0de8472900          LEA RCX,[0x111230e]
00e7db26  488908                  MOV qword ptr [RAX],RCX
00e7db29  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7db2e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7db36  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7db3b  488d051eae1b00          LEA RAX,[0x1038960]
00e7db42  e819a359ff              CALL 0x00417e60
00e7db47  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7db4f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7db57  833d82ba410100          CMP dword ptr [0x022995e0],0x0
00e7db5e  6690                    NOP
00e7db60  7507                    JNZ 0x00e7db69
00e7db62  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7db67  eb14                    JMP 0x00e7db7d
00e7db69  e852615fff              CALL 0x00473cc0
00e7db6e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7db73  49890b                  MOV qword ptr [R11],RCX
00e7db76  488b10                  MOV RDX,qword ptr [RAX]
00e7db79  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7db7d  488908                  MOV qword ptr [RAX],RCX
00e7db80  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7db85  bb0a000000              MOV EBX,0xa
00e7db8a  e8d1f560ff              CALL 0x0048d160
00e7db8f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7db94  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7db99  488b0df8473e01          MOV RCX,qword ptr [0x02262398]
00e7dba0  488d0519171100          LEA RAX,[0xf8f2c0]
00e7dba7  4889cb                  MOV RBX,RCX
00e7dbaa  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7dbaf  e88c8959ff              CALL 0x00416540
00e7dbb4  488b18                  MOV RBX,qword ptr [RAX]
00e7dbb7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7dbbb  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7dbc4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7dbcd  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7dbd2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7dbda  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7dbdf  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7dbe7  31c0                    XOR EAX,EAX
00e7dbe9  488d3d4000c700          LEA RDI,[0x1aedc30]
00e7dbf0  be01000000              MOV ESI,0x1
00e7dbf5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7dbfa  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7dbff  90                      NOP
00e7dc00  e81bb95dff              CALL 0x00459520
00e7dc05  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7dc0d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7dc15  488d0584991400          LEA RAX,[0xfc75a0]
00e7dc1c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7dc24  e8971e59ff              CALL 0x0040fac0
00e7dc29  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7dc31  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7dc35  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7dc3a  4889c7                  MOV RDI,RAX
00e7dc3d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7dc45  4889ca                  MOV RDX,RCX
00e7dc48  488d0d51991400          LEA RCX,[0xfc75a0]
00e7dc4f  ffd2                    CALL RDX
00e7dc51  4881c4a8000000          ADD RSP,0xa8
00e7dc58  5d                      POP RBP
00e7dc59  c3                      RET
00e7dc5a  4881c4a8000000          ADD RSP,0xa8
00e7dc61  5d                      POP RBP
00e7dc62  c3                      RET
00e7dc63  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7dc68  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7dc6d  e8ce405fff              CALL 0x00471d40
00e7dc72  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7dc77  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7dc7c  0f1f4000                NOP dword ptr [RAX]
00e7dc80  e9dbfdffff              JMP 0x00e7da60
