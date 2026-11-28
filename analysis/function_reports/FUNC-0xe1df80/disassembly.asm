// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getMultiModalText
// function_id: FUNC-0xe1df80
// entry: 0xe1df80  body_end(excl): 0xe1e5c4
// instructions: 334

00e1df80  4c8da424c0feffff        LEA R12,[RSP + -0x140]
00e1df88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1df8c  0f8606060000            JBE 0x00e1e598
00e1df92  55                      PUSH RBP
00e1df93  4889e5                  MOV RBP,RSP
00e1df96  4881ecb8010000          SUB RSP,0x1b8
00e1df9d  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e1dfa5  48899c24d0010000        MOV qword ptr [RSP + 0x1d0],RBX
00e1dfad  31c9                    XOR ECX,ECX
00e1dfaf  31d2                    XOR EDX,EDX
00e1dfb1  31f6                    XOR ESI,ESI
00e1dfb3  488d3d06ae4701          LEA RDI,[0x2298dc0]
00e1dfba  4531c0                  XOR R8D,R8D
00e1dfbd  eb0d                    JMP 0x00e1dfcc
00e1dfbf  4883c070                ADD RAX,0x70
00e1dfc3  48ffc1                  INC RCX
00e1dfc6  4c89d6                  MOV RSI,R10
00e1dfc9  4c89cf                  MOV RDI,R9
00e1dfcc  4839cb                  CMP RBX,RCX
00e1dfcf  0f8e76010000            JLE 0x00e1e14b
00e1dfd5  4989f9                  MOV R9,RDI
00e1dfd8  488dbc2448010000        LEA RDI,[RSP + 0x148]
00e1dfe0  4989f2                  MOV R10,RSI
00e1dfe3  4889c6                  MOV RSI,RAX
00e1dfe6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1dfeb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1dff0  e8e96665ff              CALL 0x004746de
00e1dff5  488b6d00                MOV RBP,qword ptr [RBP]
00e1dff9  4c8d5bff                LEA R11,[RBX + -0x1]
00e1dffd  4c8ba42458010000        MOV R12,qword ptr [RSP + 0x158]
00e1e005  4c39d9                  CMP RCX,R11
00e1e008  4d0f44c2                CMOVZ R8,R10
00e1e00c  4d85e4                  TEST R12,R12
00e1e00f  0f842a010000            JZ 0x00e1e13f
00e1e015  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e1e01a  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e1e022  4c89442458              MOV qword ptr [RSP + 0x58],R8
00e1e027  458b5c2410              MOV R11D,dword ptr [R12 + 0x10]
00e1e02c  4c8bac2460010000        MOV R13,qword ptr [RSP + 0x160]
00e1e034  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1e03d  0f1f00                  NOP dword ptr [RAX]
00e1e040  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1e047  0f85b3000000            JNZ 0x00e1e100
00e1e04d  488d356cc41100          LEA RSI,[0xf3a4c0]
00e1e054  4939f4                  CMP R12,RSI
00e1e057  0f8596000000            JNZ 0x00e1e0f3
00e1e05d  49ffc2                  INC R10
00e1e060  4d8b5d08                MOV R11,qword ptr [R13 + 0x8]
00e1e064  4d8b6500                MOV R12,qword ptr [R13]
00e1e068  4c39d2                  CMP RDX,R10
00e1e06b  7357                    JNC 0x00e1e0c4
00e1e06d  4c89a424c0000000        MOV qword ptr [RSP + 0xc0],R12
00e1e075  4c895c2468              MOV qword ptr [RSP + 0x68],R11
00e1e07a  4c89c8                  MOV RAX,R9
00e1e07d  4c89d3                  MOV RBX,R10
00e1e080  4889d1                  MOV RCX,RDX
00e1e083  bf01000000              MOV EDI,0x1
00e1e088  e8537663ff              CALL 0x004556e0
00e1e08d  488d352cc41100          LEA RSI,[0xf3a4c0]
00e1e094  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e1e099  4c8b5c2468              MOV R11,qword ptr [RSP + 0x68]
00e1e09e  4c8ba424c0000000        MOV R12,qword ptr [RSP + 0xc0]
00e1e0a6  4989c1                  MOV R9,RAX
00e1e0a9  4989da                  MOV R10,RBX
00e1e0ac  4889ca                  MOV RDX,RCX
00e1e0af  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e1e0b7  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e1e0bc  488b9c24d0010000        MOV RBX,qword ptr [RSP + 0x1d0]
00e1e0c4  4d8d6aff                LEA R13,[R10 + -0x1]
00e1e0c8  49c1e504                SHL R13,0x4
00e1e0cc  4f895c2908              MOV qword ptr [R9 + R13*0x1 + 0x8],R11
00e1e0d1  833d08b5470100          CMP dword ptr [0x022995e0],0x0
00e1e0d8  7410                    JZ 0x00e1e0ea
00e1e0da  e8e15b65ff              CALL 0x00473cc0
00e1e0df  4d8923                  MOV qword ptr [R11],R12
00e1e0e2  4f8b3c29                MOV R15,qword ptr [R9 + R13*0x1]
00e1e0e6  4d897b08                MOV qword ptr [R11 + 0x8],R15
00e1e0ea  4f892429                MOV qword ptr [R9 + R13*0x1],R12
00e1e0ee  e9ccfeffff              JMP 0x00e1dfbf
00e1e0f3  4c8d1de6be1000          LEA R11,[0xf29fe0]
00e1e0fa  eb37                    JMP 0x00e1e133
00e1e100  4181fb76de990d          CMP R11D,0xd99de76
00e1e107  7523                    JNZ 0x00e1e12c
00e1e109  4c8d1dd0be1000          LEA R11,[0xf29fe0]
00e1e110  4d39dc                  CMP R12,R11
00e1e113  751e                    JNZ 0x00e1e133
00e1e115  4d8b6500                MOV R12,qword ptr [R13]
00e1e119  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00e1e11d  4c89ac2498000000        MOV qword ptr [RSP + 0x98],R13
00e1e125  31f6                    XOR ESI,ESI
00e1e127  e981000000              JMP 0x00e1e1ad
00e1e12c  4c8d1dadbe1000          LEA R11,[0xf29fe0]
00e1e133  488d3586c31100          LEA RSI,[0xf3a4c0]
00e1e13a  e980feffff              JMP 0x00e1dfbf
00e1e13f  488d357ac31100          LEA RSI,[0xf3a4c0]
00e1e146  e974feffff              JMP 0x00e1dfbf
00e1e14b  4889f8                  MOV RAX,RDI
00e1e14e  4889f3                  MOV RBX,RSI
00e1e151  4889d1                  MOV RCX,RDX
00e1e154  4c89c7                  MOV RDI,R8
00e1e157  4881c4b8010000          ADD RSP,0x1b8
00e1e15e  5d                      POP RBP
00e1e15f  90                      NOP
00e1e160  c3                      RET
00e1e161  4c8ba424d8000000        MOV R12,qword ptr [RSP + 0xd8]
00e1e169  4983c410                ADD R12,0x10
00e1e16d  4c8bbc2490000000        MOV R15,qword ptr [RSP + 0x90]
00e1e175  49ffc7                  INC R15
00e1e178  4c8bac2498000000        MOV R13,qword ptr [RSP + 0x98]
00e1e180  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e1e185  4c8d1d54be1000          LEA R11,[0xf29fe0]
00e1e18c  4c89fe                  MOV RSI,R15
00e1e18f  4889ca                  MOV RDX,RCX
00e1e192  4989c1                  MOV R9,RAX
00e1e195  4989da                  MOV R10,RBX
00e1e198  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e1e1a0  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e1e1a5  488b9c24d0010000        MOV RBX,qword ptr [RSP + 0x1d0]
00e1e1ad  4c39ee                  CMP RSI,R13
00e1e1b0  0f8ddb010000            JGE 0x00e1e391
00e1e1b6  4d8b3c24                MOV R15,qword ptr [R12]
00e1e1ba  4c8d1d3fe61600          LEA R11,[0xf8c800]
00e1e1c1  4d39df                  CMP R15,R11
00e1e1c4  0f85bb030000            JNZ 0x00e1e585
00e1e1ca  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00e1e1d2  4c89a424d8000000        MOV qword ptr [RSP + 0xd8],R12
00e1e1da  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e1e1df  4c89542448              MOV qword ptr [RSP + 0x48],R10
00e1e1e4  4c898c24b0000000        MOV qword ptr [RSP + 0xb0],R9
00e1e1ec  498b5c2408              MOV RBX,qword ptr [R12 + 0x8]
00e1e1f1  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e1e1f9  4c89d8                  MOV RAX,R11
00e1e1fc  488d0d40c32c00          LEA RCX,[0x10ea543]
00e1e203  bf04000000              MOV EDI,0x4
00e1e208  e8b3945fff              CALL 0x004176c0
00e1e20d  488b10                  MOV RDX,qword ptr [RAX]
00e1e210  488d35a9c21100          LEA RSI,[0xf3a4c0]
00e1e217  4839f2                  CMP RDX,RSI
00e1e21a  7417                    JZ 0x00e1e233
00e1e21c  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e221  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e1e226  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e1e22e  e92effffff              JMP 0x00e1e161
00e1e233  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e1e237  4889d0                  MOV RAX,RDX
00e1e23a  488d0d9f38cd00          LEA RCX,[0x1af1ae0]
00e1e241  e87aa65eff              CALL 0x004088c0
00e1e246  84c0                    TEST AL,AL
00e1e248  751e                    JNZ 0x00e1e268
00e1e24a  488d356fc21100          LEA RSI,[0xf3a4c0]
00e1e251  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e256  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e1e25b  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e1e263  e9f9feffff              JMP 0x00e1e161
00e1e268  488d0591e51600          LEA RAX,[0xf8c800]
00e1e26f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1e277  488d0de1c22c00          LEA RCX,[0x10ea55f]
00e1e27e  bf04000000              MOV EDI,0x4
00e1e283  e838945fff              CALL 0x004176c0
00e1e288  488b10                  MOV RDX,qword ptr [RAX]
00e1e28b  4885d2                  TEST RDX,RDX
00e1e28e  746f                    JZ 0x00e1e2ff
00e1e290  448b4210                MOV R8D,dword ptr [RDX + 0x10]
00e1e294  4c8b4808                MOV R9,qword ptr [RAX + 0x8]
00e1e298  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1e2a0  4181f8b8cd7807          CMP R8D,0x778cdb8
00e1e2a7  751e                    JNZ 0x00e1e2c7
00e1e2a9  488d3510c21100          LEA RSI,[0xf3a4c0]
00e1e2b0  4839f2                  CMP RDX,RSI
00e1e2b3  7509                    JNZ 0x00e1e2be
00e1e2b5  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00e1e2b9  4d8b01                  MOV R8,qword ptr [R9]
00e1e2bc  eb54                    JMP 0x00e1e312
00e1e2be  4c8d051bbd1000          LEA R8,[0xf29fe0]
00e1e2c5  eb3f                    JMP 0x00e1e306
00e1e2c7  4181f876de990d          CMP R8D,0xd99de76
00e1e2ce  7526                    JNZ 0x00e1e2f6
00e1e2d0  4c8d0509bd1000          LEA R8,[0xf29fe0]
00e1e2d7  4c39c2                  CMP RDX,R8
00e1e2da  752a                    JNZ 0x00e1e306
00e1e2dc  498b11                  MOV RDX,qword ptr [R9]
00e1e2df  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e1e2e3  4c898c2488000000        MOV qword ptr [RSP + 0x88],R9
00e1e2eb  31c0                    XOR EAX,EAX
00e1e2ed  31c9                    XOR ECX,ECX
00e1e2ef  31db                    XOR EBX,EBX
00e1e2f1  e9ae000000              JMP 0x00e1e3a4
00e1e2f6  4c8d05e3bc1000          LEA R8,[0xf29fe0]
00e1e2fd  eb07                    JMP 0x00e1e306
00e1e2ff  4c8d05dabc1000          LEA R8,[0xf29fe0]
00e1e306  488d35b3c11100          LEA RSI,[0xf3a4c0]
00e1e30d  4531c0                  XOR R8D,R8D
00e1e310  31d2                    XOR EDX,EDX
00e1e312  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e1e317  48ffc3                  INC RBX
00e1e31a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e1e31f  90                      NOP
00e1e320  4839d9                  CMP RCX,RBX
00e1e323  720a                    JC 0x00e1e32f
00e1e325  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e1e32d  eb33                    JMP 0x00e1e362
00e1e32f  4889542440              MOV qword ptr [RSP + 0x40],RDX
00e1e334  4c898424a0000000        MOV qword ptr [RSP + 0xa0],R8
00e1e33c  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e1e344  bf01000000              MOV EDI,0x1
00e1e349  e8927363ff              CALL 0x004556e0
00e1e34e  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e1e353  488d3566c11100          LEA RSI,[0xf3a4c0]
00e1e35a  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00e1e362  4c8d4bff                LEA R9,[RBX + -0x1]
00e1e366  49c1e104                SHL R9,0x4
00e1e36a  4a89540808              MOV qword ptr [RAX + R9*0x1 + 0x8],RDX
00e1e36f  833d6ab2470100          CMP dword ptr [0x022995e0],0x0
00e1e376  7410                    JZ 0x00e1e388
00e1e378  e8435965ff              CALL 0x00473cc0
00e1e37d  4d8903                  MOV qword ptr [R11],R8
00e1e380  4a8b1408                MOV RDX,qword ptr [RAX + R9*0x1]
00e1e384  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1e388  4e890408                MOV qword ptr [RAX + R9*0x1],R8
00e1e38c  e9d0fdffff              JMP 0x00e1e161
00e1e391  488d3528c11100          LEA RSI,[0xf3a4c0]
00e1e398  e922fcffff              JMP 0x00e1dfbf
00e1e39d  4883c210                ADD RDX,0x10
00e1e3a1  48ffc0                  INC RAX
00e1e3a4  4c39c8                  CMP RAX,R9
00e1e3a7  0f8d05010000            JGE 0x00e1e4b2
00e1e3ad  4c8b12                  MOV R10,qword ptr [RDX]
00e1e3b0  4d85d2                  TEST R10,R10
00e1e3b3  0f84ed000000            JZ 0x00e1e4a6
00e1e3b9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e1e3c1  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e1e3c9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1e3cd  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e1e3d1  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1e3d8  7559                    JNZ 0x00e1e433
00e1e3da  488d35dfc01100          LEA RSI,[0xf3a4c0]
00e1e3e1  4939f2                  CMP R10,RSI
00e1e3e4  7541                    JNZ 0x00e1e427
00e1e3e6  498b3c24                MOV RDI,qword ptr [R12]
00e1e3ea  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e1e3ef  31c0                    XOR EAX,EAX
00e1e3f1  e88ab063ff              CALL 0x00459480
00e1e3f6  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e1e3fe  4c8d05dbbb1000          LEA R8,[0xf29fe0]
00e1e405  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e1e40d  4c8d1dece31600          LEA R11,[0xf8c800]
00e1e414  4889d9                  MOV RCX,RBX
00e1e417  4889c3                  MOV RBX,RAX
00e1e41a  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e422  e976ffffff              JMP 0x00e1e39d
00e1e427  4c8d1dd2e31600          LEA R11,[0xf8c800]
00e1e42e  e96affffff              JMP 0x00e1e39d
00e1e433  4181fba495a138          CMP R11D,0x38a195a4
00e1e43a  755e                    JNZ 0x00e1e49a
00e1e43c  4c8d1dbde31600          LEA R11,[0xf8c800]
00e1e443  4d39da                  CMP R10,R11
00e1e446  0f8551ffffff            JNZ 0x00e1e39d
00e1e44c  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e1e451  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e1e459  488dbc24e8000000        LEA RDI,[RSP + 0xe8]
00e1e461  488d7fe0                LEA RDI,[RDI + -0x20]
00e1e465  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1e46a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1e46f  e8175f65ff              CALL 0x0047438b
00e1e474  488b6d00                MOV RBP,qword ptr [RBP]
00e1e478  4c89d8                  MOV RAX,R11
00e1e47b  4c89e3                  MOV RBX,R12
00e1e47e  488d8c24e8000000        LEA RCX,[RSP + 0xe8]
00e1e486  e8355d5fff              CALL 0x004141c0
00e1e48b  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1e490  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e1e498  eb52                    JMP 0x00e1e4ec
00e1e49a  4c8d1d5fe31600          LEA R11,[0xf8c800]
00e1e4a1  e9f7feffff              JMP 0x00e1e39d
00e1e4a6  4c8d1d53e31600          LEA R11,[0xf8c800]
00e1e4ad  e9ebfeffff              JMP 0x00e1e39d
00e1e4b2  488d3507c01100          LEA RSI,[0xf3a4c0]
00e1e4b9  4989d8                  MOV R8,RBX
00e1e4bc  4889ca                  MOV RDX,RCX
00e1e4bf  90                      NOP
00e1e4c0  e94dfeffff              JMP 0x00e1e312
00e1e4c5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e1e4ca  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e1e4d2  488d8424e8000000        LEA RAX,[RSP + 0xe8]
00e1e4da  e8815f5fff              CALL 0x00414460
00e1e4df  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e1e4e4  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e1e4ec  4883bc24e800000000      CMP qword ptr [RSP + 0xe8],0x0
00e1e4f5  745d                    JZ 0x00e1e554
00e1e4f7  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e1e4ff  4c8b02                  MOV R8,qword ptr [RDX]
00e1e502  4d85c0                  TEST R8,R8
00e1e505  7442                    JZ 0x00e1e549
00e1e507  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1e50f  7526                    JNZ 0x00e1e537
00e1e511  4c8d0da8bf1100          LEA R9,[0xf3a4c0]
00e1e518  4d39c8                  CMP R8,R9
00e1e51b  7521                    JNZ 0x00e1e53e
00e1e51d  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1e521  488b3a                  MOV RDI,qword ptr [RDX]
00e1e524  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1e528  4889cb                  MOV RBX,RCX
00e1e52b  4889c1                  MOV RCX,RAX
00e1e52e  31c0                    XOR EAX,EAX
00e1e530  e84baf63ff              CALL 0x00459480
00e1e535  eb8e                    JMP 0x00e1e4c5
00e1e537  4c8d0d82bf1100          LEA R9,[0xf3a4c0]
00e1e53e  4889c3                  MOV RBX,RAX
00e1e541  4889c8                  MOV RAX,RCX
00e1e544  e97cffffff              JMP 0x00e1e4c5
00e1e549  4889c3                  MOV RBX,RAX
00e1e54c  4889c8                  MOV RAX,RCX
00e1e54f  e971ffffff              JMP 0x00e1e4c5
00e1e554  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e1e55c  4c8d057dba1000          LEA R8,[0xf29fe0]
00e1e563  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e1e56b  4c8d1d8ee21600          LEA R11,[0xf8c800]
00e1e572  4889cb                  MOV RBX,RCX
00e1e575  4889c1                  MOV RCX,RAX
00e1e578  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1e580  e918feffff              JMP 0x00e1e39d
00e1e585  4c89f8                  MOV RAX,R15
00e1e588  4c89db                  MOV RBX,R11
00e1e58b  488d0d8e651500          LEA RCX,[0xf74b20]
00e1e592  e8a9135fff              CALL 0x0040f940
00e1e598  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1e59d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1e5a2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1e5a7  e8343865ff              CALL 0x00471de0
00e1e5ac  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1e5b1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1e5b6  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1e5bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1e5c0  e9bbf9ffff              JMP 0x00e1df80
