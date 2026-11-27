// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListRuns.func1
// function_id: FUNC-0xe86100
// entry: 0xe86100  body_end(excl): 0xe86324
// instructions: 109

00e86100  4c8d6424d0              LEA R12,[RSP + -0x30]
00e86105  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e86109  0f86f4010000            JBE 0x00e86303
00e8610f  55                      PUSH RBP
00e86110  4889e5                  MOV RBP,RSP
00e86113  4881eca8000000          SUB RSP,0xa8
00e8611a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e86122  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e8612a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8612e  4889d9                  MOV RCX,RBX
00e86131  4889c3                  MOV RBX,RAX
00e86134  4889d0                  MOV RAX,RDX
00e86137  e804020000              CALL 0x00e86340
00e8613c  0f1f4000                NOP dword ptr [RAX]
00e86140  483dc8000000            CMP RAX,0xc8
00e86146  0f84ae010000            JZ 0x00e862fa
00e8614c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e86151  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e86156  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e8615b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e86160  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e86168  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8616f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e86177  ffd2                    CALL RDX
00e86179  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8617d  4889d8                  MOV RAX,RBX
00e86180  ffd1                    CALL RCX
00e86182  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e86187  90                      NOP
00e86188  bb0c000000              MOV EBX,0xc
00e8618d  488d05093a2700          LEA RAX,[0x10f9b9d]
00e86194  e867b18bff              CALL 0x00741300
00e86199  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e861a1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e861a6  488d0553760c00          LEA RAX,[0xf4d800]
00e861ad  e8cec158ff              CALL 0x00412380
00e861b2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e861b7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e861bf  488d0d48c12800          LEA RCX,[0x111230e]
00e861c6  488908                  MOV qword ptr [RAX],RCX
00e861c9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e861ce  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e861d6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e861db  488d057e271b00          LEA RAX,[0x1038960]
00e861e2  e8791c59ff              CALL 0x00417e60
00e861e7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e861ef  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e861f7  833de233410100          CMP dword ptr [0x022995e0],0x0
00e861fe  6690                    NOP
00e86200  7507                    JNZ 0x00e86209
00e86202  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e86207  eb14                    JMP 0x00e8621d
00e86209  e8b2da5eff              CALL 0x00473cc0
00e8620e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e86213  49890b                  MOV qword ptr [R11],RCX
00e86216  488b10                  MOV RDX,qword ptr [RAX]
00e86219  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8621d  488908                  MOV qword ptr [RAX],RCX
00e86220  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e86225  bb0a000000              MOV EBX,0xa
00e8622a  e8316f60ff              CALL 0x0048d160
00e8622f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e86234  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e86239  488b0d58c13d01          MOV RCX,qword ptr [0x02262398]
00e86240  488d0579901000          LEA RAX,[0xf8f2c0]
00e86247  4889cb                  MOV RBX,RCX
00e8624a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e8624f  e8ec0259ff              CALL 0x00416540
00e86254  488b18                  MOV RBX,qword ptr [RAX]
00e86257  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e8625b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e86264  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e8626d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e86272  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e8627a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e8627f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e86287  31c0                    XOR EAX,EAX
00e86289  488d3da079c600          LEA RDI,[0x1aedc30]
00e86290  be01000000              MOV ESI,0x1
00e86295  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e8629a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e8629f  90                      NOP
00e862a0  e87b325dff              CALL 0x00459520
00e862a5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e862ad  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e862b5  488d05e4121400          LEA RAX,[0xfc75a0]
00e862bc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e862c4  e8f79758ff              CALL 0x0040fac0
00e862c9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e862d1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e862d5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e862da  4889c7                  MOV RDI,RAX
00e862dd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e862e5  4889ca                  MOV RDX,RCX
00e862e8  488d0db1121400          LEA RCX,[0xfc75a0]
00e862ef  ffd2                    CALL RDX
00e862f1  4881c4a8000000          ADD RSP,0xa8
00e862f8  5d                      POP RBP
00e862f9  c3                      RET
00e862fa  4881c4a8000000          ADD RSP,0xa8
00e86301  5d                      POP RBP
00e86302  c3                      RET
00e86303  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e86308  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8630d  e82eba5eff              CALL 0x00471d40
00e86312  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e86317  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8631c  0f1f4000                NOP dword ptr [RAX]
00e86320  e9dbfdffff              JMP 0x00e86100
