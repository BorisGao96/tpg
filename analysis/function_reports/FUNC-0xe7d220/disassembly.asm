// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesChangeBg.func1
// function_id: FUNC-0xe7d220
// entry: 0xe7d220  body_end(excl): 0xe7d444
// instructions: 109

00e7d220  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7d225  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7d229  0f86f4010000            JBE 0x00e7d423
00e7d22f  55                      PUSH RBP
00e7d230  4889e5                  MOV RBP,RSP
00e7d233  4881eca8000000          SUB RSP,0xa8
00e7d23a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7d242  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7d24a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7d24e  4889d9                  MOV RCX,RBX
00e7d251  4889c3                  MOV RBX,RAX
00e7d254  4889d0                  MOV RAX,RDX
00e7d257  e8047dffff              CALL 0x00e74f60
00e7d25c  0f1f4000                NOP dword ptr [RAX]
00e7d260  483dc8000000            CMP RAX,0xc8
00e7d266  0f84ae010000            JZ 0x00e7d41a
00e7d26c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7d271  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7d276  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7d27b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7d280  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7d288  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7d28f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7d297  ffd2                    CALL RDX
00e7d299  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7d29d  4889d8                  MOV RAX,RBX
00e7d2a0  ffd1                    CALL RCX
00e7d2a2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7d2a7  90                      NOP
00e7d2a8  bb0c000000              MOV EBX,0xc
00e7d2ad  488d05e9c82700          LEA RAX,[0x10f9b9d]
00e7d2b4  e847408cff              CALL 0x00741300
00e7d2b9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7d2c1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7d2c6  488d0533050d00          LEA RAX,[0xf4d800]
00e7d2cd  e8ae5059ff              CALL 0x00412380
00e7d2d2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7d2d7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7d2df  488d0d28502900          LEA RCX,[0x111230e]
00e7d2e6  488908                  MOV qword ptr [RAX],RCX
00e7d2e9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7d2ee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7d2f6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7d2fb  488d055eb61b00          LEA RAX,[0x1038960]
00e7d302  e859ab59ff              CALL 0x00417e60
00e7d307  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7d30f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7d317  833dc2c2410100          CMP dword ptr [0x022995e0],0x0
00e7d31e  6690                    NOP
00e7d320  7507                    JNZ 0x00e7d329
00e7d322  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7d327  eb14                    JMP 0x00e7d33d
00e7d329  e892695fff              CALL 0x00473cc0
00e7d32e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7d333  49890b                  MOV qword ptr [R11],RCX
00e7d336  488b10                  MOV RDX,qword ptr [RAX]
00e7d339  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7d33d  488908                  MOV qword ptr [RAX],RCX
00e7d340  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7d345  bb0a000000              MOV EBX,0xa
00e7d34a  e811fe60ff              CALL 0x0048d160
00e7d34f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7d354  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7d359  488b0d38503e01          MOV RCX,qword ptr [0x02262398]
00e7d360  488d05591f1100          LEA RAX,[0xf8f2c0]
00e7d367  4889cb                  MOV RBX,RCX
00e7d36a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7d36f  e8cc9159ff              CALL 0x00416540
00e7d374  488b18                  MOV RBX,qword ptr [RAX]
00e7d377  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7d37b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7d384  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7d38d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7d392  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7d39a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7d39f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7d3a7  31c0                    XOR EAX,EAX
00e7d3a9  488d3d8008c700          LEA RDI,[0x1aedc30]
00e7d3b0  be01000000              MOV ESI,0x1
00e7d3b5  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7d3ba  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7d3bf  90                      NOP
00e7d3c0  e85bc15dff              CALL 0x00459520
00e7d3c5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7d3cd  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7d3d5  488d05c4a11400          LEA RAX,[0xfc75a0]
00e7d3dc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7d3e4  e8d72659ff              CALL 0x0040fac0
00e7d3e9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7d3f1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7d3f5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7d3fa  4889c7                  MOV RDI,RAX
00e7d3fd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7d405  4889ca                  MOV RDX,RCX
00e7d408  488d0d91a11400          LEA RCX,[0xfc75a0]
00e7d40f  ffd2                    CALL RDX
00e7d411  4881c4a8000000          ADD RSP,0xa8
00e7d418  5d                      POP RBP
00e7d419  c3                      RET
00e7d41a  4881c4a8000000          ADD RSP,0xa8
00e7d421  5d                      POP RBP
00e7d422  c3                      RET
00e7d423  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d428  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7d42d  e80e495fff              CALL 0x00471d40
00e7d432  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d437  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7d43c  0f1f4000                NOP dword ptr [RAX]
00e7d440  e9dbfdffff              JMP 0x00e7d220
