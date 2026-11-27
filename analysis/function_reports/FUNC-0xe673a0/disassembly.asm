// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesStyleTransfer.func1
// function_id: FUNC-0xe673a0
// entry: 0xe673a0  body_end(excl): 0xe675c4
// instructions: 109

00e673a0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e673a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e673a9  0f86f4010000            JBE 0x00e675a3
00e673af  55                      PUSH RBP
00e673b0  4889e5                  MOV RBP,RSP
00e673b3  4881eca8000000          SUB RSP,0xa8
00e673ba  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e673c2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e673ca  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e673ce  4889d9                  MOV RCX,RBX
00e673d1  4889c3                  MOV RBX,RAX
00e673d4  4889d0                  MOV RAX,RDX
00e673d7  e804020000              CALL 0x00e675e0
00e673dc  0f1f4000                NOP dword ptr [RAX]
00e673e0  483dc8000000            CMP RAX,0xc8
00e673e6  0f84ae010000            JZ 0x00e6759a
00e673ec  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e673f1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e673f6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e673fb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e67400  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e67408  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e6740f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e67417  ffd2                    CALL RDX
00e67419  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e6741d  4889d8                  MOV RAX,RBX
00e67420  ffd1                    CALL RCX
00e67422  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e67427  90                      NOP
00e67428  bb0c000000              MOV EBX,0xc
00e6742d  488d0569272900          LEA RAX,[0x10f9b9d]
00e67434  e8c79e8dff              CALL 0x00741300
00e67439  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e67441  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e67446  488d05b3630e00          LEA RAX,[0xf4d800]
00e6744d  e82eaf5aff              CALL 0x00412380
00e67452  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e67457  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6745f  488d0da8ae2a00          LEA RCX,[0x111230e]
00e67466  488908                  MOV qword ptr [RAX],RCX
00e67469  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6746e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e67476  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6747b  488d05de141d00          LEA RAX,[0x1038960]
00e67482  e8d9095bff              CALL 0x00417e60
00e67487  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6748f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e67497  833d4221430100          CMP dword ptr [0x022995e0],0x0
00e6749e  6690                    NOP
00e674a0  7507                    JNZ 0x00e674a9
00e674a2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e674a7  eb14                    JMP 0x00e674bd
00e674a9  e812c860ff              CALL 0x00473cc0
00e674ae  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e674b3  49890b                  MOV qword ptr [R11],RCX
00e674b6  488b10                  MOV RDX,qword ptr [RAX]
00e674b9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e674bd  488908                  MOV qword ptr [RAX],RCX
00e674c0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e674c5  bb0a000000              MOV EBX,0xa
00e674ca  e8915c62ff              CALL 0x0048d160
00e674cf  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e674d4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e674d9  488b0db8ae3f01          MOV RCX,qword ptr [0x02262398]
00e674e0  488d05d97d1200          LEA RAX,[0xf8f2c0]
00e674e7  4889cb                  MOV RBX,RCX
00e674ea  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e674ef  e84cf05aff              CALL 0x00416540
00e674f4  488b18                  MOV RBX,qword ptr [RAX]
00e674f7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e674fb  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e67504  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e6750d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e67512  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e6751a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e6751f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e67527  31c0                    XOR EAX,EAX
00e67529  488d3d0067c800          LEA RDI,[0x1aedc30]
00e67530  be01000000              MOV ESI,0x1
00e67535  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6753a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6753f  90                      NOP
00e67540  e8db1f5fff              CALL 0x00459520
00e67545  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6754d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e67555  488d0544001600          LEA RAX,[0xfc75a0]
00e6755c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e67564  e857855aff              CALL 0x0040fac0
00e67569  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e67571  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e67575  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6757a  4889c7                  MOV RDI,RAX
00e6757d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e67585  4889ca                  MOV RDX,RCX
00e67588  488d0d11001600          LEA RCX,[0xfc75a0]
00e6758f  ffd2                    CALL RDX
00e67591  4881c4a8000000          ADD RSP,0xa8
00e67598  5d                      POP RBP
00e67599  c3                      RET
00e6759a  4881c4a8000000          ADD RSP,0xa8
00e675a1  5d                      POP RBP
00e675a2  c3                      RET
00e675a3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e675a8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e675ad  e88ea760ff              CALL 0x00471d40
00e675b2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e675b7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e675bc  0f1f4000                NOP dword ptr [RAX]
00e675c0  e9dbfdffff              JMP 0x00e673a0
