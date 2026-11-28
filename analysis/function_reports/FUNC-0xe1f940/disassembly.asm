// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getSplitMessages
// function_id: FUNC-0xe1f940
// entry: 0xe1f940  body_end(excl): 0xe1ffda
// instructions: 361

00e1f940  4c8da424f8feffff        LEA R12,[RSP + -0x108]
00e1f948  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1f94c  0f8661060000            JBE 0x00e1ffb3
00e1f952  55                      PUSH RBP
00e1f953  4889e5                  MOV RBP,RSP
00e1f956  4881ec80010000          SUB RSP,0x180
00e1f95d  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e1f965  e816e6ffff              CALL 0x00e1df80
00e1f96a  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e1f96f  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e1f977  31c9                    XOR ECX,ECX
00e1f979  31d2                    XOR EDX,EDX
00e1f97b  31f6                    XOR ESI,ESI
00e1f97d  4c8d053c944701          LEA R8,[0x2298dc0]
00e1f984  4531c9                  XOR R9D,R9D
00e1f987  eb37                    JMP 0x00e1f9c0
00e1f989  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e1f991  4883c010                ADD RAX,0x10
00e1f995  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e1f99d  49ffc2                  INC R10
00e1f9a0  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e1f9a8  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e1f9ad  4989f0                  MOV R8,RSI
00e1f9b0  4c8b4c2468              MOV R9,qword ptr [RSP + 0x68]
00e1f9b5  4889d6                  MOV RSI,RDX
00e1f9b8  4889ca                  MOV RDX,RCX
00e1f9bb  4c89d1                  MOV RCX,R10
00e1f9be  6690                    NOP
00e1f9c0  4839cb                  CMP RBX,RCX
00e1f9c3  0f8e1c010000            JLE 0x00e1fae5
00e1f9c9  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e1f9d1  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e1f9d6  4889742470              MOV qword ptr [RSP + 0x70],RSI
00e1f9db  4c89842450010000        MOV qword ptr [RSP + 0x150],R8
00e1f9e3  4c894c2468              MOV qword ptr [RSP + 0x68],R9
00e1f9e8  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e1f9f0  488b18                  MOV RBX,qword ptr [RAX]
00e1f9f3  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e1f9f7  488d8424c8000000        LEA RAX,[RSP + 0xc8]
00e1f9ff  90                      NOP
00e1fa00  e87ba063ff              CALL 0x00459a80
00e1fa05  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e1fa0a  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e1fa12  4839f2                  CMP RDX,RSI
00e1fa15  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e1fa1a  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e1fa1f  490f44f8                CMOVZ RDI,R8
00e1fa23  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00e1fa28  4881fb2c010000          CMP RBX,0x12c
00e1fa2f  7e14                    JLE 0x00e1fa45
00e1fa31  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e1fa39  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e1fa3e  6690                    NOP
00e1fa40  e9b5000000              JMP 0x00e1fafa
00e1fa45  4889cf                  MOV RDI,RCX
00e1fa48  4889d9                  MOV RCX,RBX
00e1fa4b  4889c3                  MOV RBX,RAX
00e1fa4e  31c0                    XOR EAX,EAX
00e1fa50  e8cba163ff              CALL 0x00459c20
00e1fa55  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1fa5a  48ffc2                  INC RDX
00e1fa5d  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e1fa62  4839d1                  CMP RCX,RDX
00e1fa65  720a                    JC 0x00e1fa71
00e1fa67  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e1fa6f  eb42                    JMP 0x00e1fab3
00e1fa71  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e1fa79  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e1fa81  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e1fa89  4889d3                  MOV RBX,RDX
00e1fa8c  bf01000000              MOV EDI,0x1
00e1fa91  488d3528aa1100          LEA RSI,[0xf3a4c0]
00e1fa98  e8435c63ff              CALL 0x004556e0
00e1fa9d  4889c6                  MOV RSI,RAX
00e1faa0  4889da                  MOV RDX,RBX
00e1faa3  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e1faab  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1fab3  4c8d42ff                LEA R8,[RDX + -0x1]
00e1fab7  49c1e004                SHL R8,0x4
00e1fabb  4a895c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],RBX
00e1fac0  833d199b470100          CMP dword ptr [0x022995e0],0x0
00e1fac7  7410                    JZ 0x00e1fad9
00e1fac9  e8f24165ff              CALL 0x00473cc0
00e1face  498903                  MOV qword ptr [R11],RAX
00e1fad1  4e8b0c06                MOV R9,qword ptr [RSI + R8*0x1]
00e1fad5  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e1fad9  4a890406                MOV qword ptr [RSI + R8*0x1],RAX
00e1fadd  0f1f00                  NOP dword ptr [RAX]
00e1fae0  e9a4feffff              JMP 0x00e1f989
00e1fae5  4c89c0                  MOV RAX,R8
00e1fae8  4889f3                  MOV RBX,RSI
00e1faeb  4889d1                  MOV RCX,RDX
00e1faee  4c89cf                  MOV RDI,R9
00e1faf1  4881c480010000          ADD RSP,0x180
00e1faf8  5d                      POP RBP
00e1faf9  c3                      RET
00e1fafa  4c89542478              MOV qword ptr [RSP + 0x78],R10
00e1faff  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e1fb04  4c898c2450010000        MOV qword ptr [RSP + 0x150],R9
00e1fb0c  4881fb2c010000          CMP RBX,0x12c
00e1fb13  0f8eac020000            JLE 0x00e1fdc5
00e1fb19  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e1fb1e  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e1fb26  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e1fb2b  41bb2b010000            MOV R11D,0x12b
00e1fb31  e970030000              JMP 0x00e1fea6
00e1fb36  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1fb3b  48ffc2                  INC RDX
00e1fb3e  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e1fb46  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e1fb4e  488d7101                LEA RSI,[RCX + 0x1]
00e1fb52  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00e1fb5a  31c0                    XOR EAX,EAX
00e1fb5c  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e1fb64  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e1fb69  4889f1                  MOV RCX,RSI
00e1fb6c  e8afa063ff              CALL 0x00459c20
00e1fb71  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e1fb76  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e1fb7e  6690                    NOP
00e1fb80  4839d1                  CMP RCX,RDX
00e1fb83  720a                    JC 0x00e1fb8f
00e1fb85  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e1fb8d  eb42                    JMP 0x00e1fbd1
00e1fb8f  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e1fb97  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e1fb9f  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e1fba7  4889d3                  MOV RBX,RDX
00e1fbaa  bf01000000              MOV EDI,0x1
00e1fbaf  488d350aa91100          LEA RSI,[0xf3a4c0]
00e1fbb6  e8255b63ff              CALL 0x004556e0
00e1fbbb  4889c6                  MOV RSI,RAX
00e1fbbe  4889da                  MOV RDX,RBX
00e1fbc1  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e1fbc9  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1fbd1  4c8d42ff                LEA R8,[RDX + -0x1]
00e1fbd5  49c1e004                SHL R8,0x4
00e1fbd9  4a895c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],RBX
00e1fbde  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e1fbe3  4c8b942490000000        MOV R10,qword ptr [RSP + 0x90]
00e1fbeb  4d29d1                  SUB R9,R10
00e1fbee  49ffc9                  DEC R9
00e1fbf1  4d89cb                  MOV R11,R9
00e1fbf4  49f7d9                  NEG R9
00e1fbf7  4c8ba424b8000000        MOV R12,qword ptr [RSP + 0xb8]
00e1fbff  49c1e402                SHL R12,0x2
00e1fc03  49c1f93f                SAR R9,0x3f
00e1fc07  4d21cc                  AND R12,R9
00e1fc0a  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e1fc0f  4d29d1                  SUB R9,R10
00e1fc12  4c8bac2448010000        MOV R13,qword ptr [RSP + 0x148]
00e1fc1a  4d01ec                  ADD R12,R13
00e1fc1d  833dbc99470100          CMP dword ptr [0x022995e0],0x0
00e1fc24  7416                    JZ 0x00e1fc3c
00e1fc26  4c89db                  MOV RBX,R11
00e1fc29  e8924065ff              CALL 0x00473cc0
00e1fc2e  498903                  MOV qword ptr [R11],RAX
00e1fc31  4e8b2c06                MOV R13,qword ptr [RSI + R8*0x1]
00e1fc35  4d896b08                MOV qword ptr [R11 + 0x8],R13
00e1fc39  4989db                  MOV R11,RBX
00e1fc3c  4a890406                MOV qword ptr [RSI + R8*0x1],RAX
00e1fc40  498d59ff                LEA RBX,[R9 + -0x1]
00e1fc44  4981fafa000000          CMP R10,0xfa
00e1fc4b  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e1fc50  4989ca                  MOV R10,RCX
00e1fc53  4989f1                  MOV R9,RSI
00e1fc56  4989d0                  MOV R8,RDX
00e1fc59  4c89d9                  MOV RCX,R11
00e1fc5c  4c89e0                  MOV RAX,R12
00e1fc5f  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e1fc64  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e1fc6c  0f8d88feffff            JGE 0x00e1fafa
00e1fc72  4881f92c010000          CMP RCX,0x12c
00e1fc79  0f8226030000            JC 0x00e1ffa5
00e1fc7f  4c898424b0000000        MOV qword ptr [RSP + 0xb0],R8
00e1fc87  4c899424a8000000        MOV qword ptr [RSP + 0xa8],R10
00e1fc8f  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e1fc97  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e1fc9f  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e1fca7  4c898c2458010000        MOV qword ptr [RSP + 0x158],R9
00e1fcaf  4889c3                  MOV RBX,RAX
00e1fcb2  4889cf                  MOV RDI,RCX
00e1fcb5  31c0                    XOR EAX,EAX
00e1fcb7  b92c010000              MOV ECX,0x12c
00e1fcbc  0f1f4000                NOP dword ptr [RAX]
00e1fcc0  e85b9f63ff              CALL 0x00459c20
00e1fcc5  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e1fccd  48ffc2                  INC RDX
00e1fcd0  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e1fcd8  4839d1                  CMP RCX,RDX
00e1fcdb  720a                    JC 0x00e1fce7
00e1fcdd  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e1fce5  eb42                    JMP 0x00e1fd29
00e1fce7  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e1fcef  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e1fcf7  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e1fcff  4889d3                  MOV RBX,RDX
00e1fd02  bf01000000              MOV EDI,0x1
00e1fd07  488d35b2a71100          LEA RSI,[0xf3a4c0]
00e1fd0e  e8cd5963ff              CALL 0x004556e0
00e1fd13  4889c6                  MOV RSI,RAX
00e1fd16  4889da                  MOV RDX,RBX
00e1fd19  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e1fd21  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1fd29  4c8d42ff                LEA R8,[RDX + -0x1]
00e1fd2d  49c1e004                SHL R8,0x4
00e1fd31  4a895c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],RBX
00e1fd36  833da398470100          CMP dword ptr [0x022995e0],0x0
00e1fd3d  7411                    JZ 0x00e1fd50
00e1fd3f  90                      NOP
00e1fd40  e87b3f65ff              CALL 0x00473cc0
00e1fd45  498903                  MOV qword ptr [R11],RAX
00e1fd48  4e8b0c06                MOV R9,qword ptr [RSI + R8*0x1]
00e1fd4c  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e1fd50  4a890406                MOV qword ptr [RSI + R8*0x1],RAX
00e1fd54  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e1fd5c  0f1f4000                NOP dword ptr [RAX]
00e1fd60  4981f82c010000          CMP R8,0x12c
00e1fd67  0f8229020000            JC 0x00e1ff96
00e1fd6d  4c8b9c24a0000000        MOV R11,qword ptr [RSP + 0xa0]
00e1fd75  4981c3d4feffff          ADD R11,-0x12c
00e1fd7c  4d89dc                  MOV R12,R11
00e1fd7f  49f7db                  NEG R11
00e1fd82  49c1fb3f                SAR R11,0x3f
00e1fd86  4181e3b0040000          AND R11D,0x4b0
00e1fd8d  4c8bac2460010000        MOV R13,qword ptr [RSP + 0x160]
00e1fd95  4b8d042b                LEA RAX,[R11 + R13*0x1]
00e1fd99  498d98d4feffff          LEA RBX,[R8 + -0x12c]
00e1fda0  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e1fda5  4989d0                  MOV R8,RDX
00e1fda8  4989ca                  MOV R10,RCX
00e1fdab  4989f1                  MOV R9,RSI
00e1fdae  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e1fdb3  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e1fdbb  4c89e1                  MOV RCX,R12
00e1fdbe  6690                    NOP
00e1fdc0  e935fdffff              JMP 0x00e1fafa
00e1fdc5  4889cf                  MOV RDI,RCX
00e1fdc8  4889d9                  MOV RCX,RBX
00e1fdcb  4889c3                  MOV RBX,RAX
00e1fdce  31c0                    XOR EAX,EAX
00e1fdd0  e84b9e63ff              CALL 0x00459c20
00e1fdd5  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1fdda  48ffc2                  INC RDX
00e1fddd  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e1fde2  4839d1                  CMP RCX,RDX
00e1fde5  720a                    JC 0x00e1fdf1
00e1fde7  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e1fdef  eb42                    JMP 0x00e1fe33
00e1fdf1  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e1fdf9  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e1fe01  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e1fe09  4889d3                  MOV RBX,RDX
00e1fe0c  bf01000000              MOV EDI,0x1
00e1fe11  488d35a8a61100          LEA RSI,[0xf3a4c0]
00e1fe18  e8c35863ff              CALL 0x004556e0
00e1fe1d  4889c6                  MOV RSI,RAX
00e1fe20  4889da                  MOV RDX,RBX
00e1fe23  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e1fe2b  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1fe33  4c8d42ff                LEA R8,[RDX + -0x1]
00e1fe37  49c1e004                SHL R8,0x4
00e1fe3b  4a895c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],RBX
00e1fe40  833d9997470100          CMP dword ptr [0x022995e0],0x0
00e1fe47  7410                    JZ 0x00e1fe59
00e1fe49  e8723e65ff              CALL 0x00473cc0
00e1fe4e  498903                  MOV qword ptr [R11],RAX
00e1fe51  4e8b0c06                MOV R9,qword ptr [RSI + R8*0x1]
00e1fe55  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e1fe59  4a890406                MOV qword ptr [RSI + R8*0x1],RAX
00e1fe5d  0f1f00                  NOP dword ptr [RAX]
00e1fe60  e924fbffff              JMP 0x00e1f989
00e1fe65  4c8b9c2490000000        MOV R11,qword ptr [RSP + 0x90]
00e1fe6d  49ffcb                  DEC R11
00e1fe70  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e1fe78  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e1fe7d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e1fe82  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e1fe87  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e1fe8f  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e1fe94  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e1fe99  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e1fea1  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e1fea6  4981fbfa000000          CMP R11,0xfa
00e1fead  0f8cb9fdffff            JL 0x00e1fc6c
00e1feb3  4c899c2490000000        MOV qword ptr [RSP + 0x90],R11
00e1febb  4a8d0c98                LEA RCX,[RAX + R11*0x4]
00e1febf  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e1fec7  486319                  MOVSXD RBX,dword ptr [RCX]
00e1feca  488d44244c              LEA RAX,[RSP + 0x4c]
00e1fecf  e82c9f63ff              CALL 0x00459e00
00e1fed4  4883fb03                CMP RBX,0x3
00e1fed8  7515                    JNZ 0x00e1feef
00e1feda  668138efbc              CMP word ptr [RAX],0xbcef
00e1fedf  90                      NOP
00e1fee0  750d                    JNZ 0x00e1feef
00e1fee2  8078028c                CMP byte ptr [RAX + 0x2],0x8c
00e1fee6  7507                    JNZ 0x00e1feef
00e1fee8  be01000000              MOV ESI,0x1
00e1feed  eb31                    JMP 0x00e1ff20
00e1feef  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e1fef7  486319                  MOVSXD RBX,dword ptr [RCX]
00e1fefa  488d442448              LEA RAX,[RSP + 0x48]
00e1feff  90                      NOP
00e1ff00  e8fb9e63ff              CALL 0x00459e00
00e1ff05  4883fb03                CMP RBX,0x3
00e1ff09  7511                    JNZ 0x00e1ff1c
00e1ff0b  668138e380              CMP word ptr [RAX],0x80e3
00e1ff10  750a                    JNZ 0x00e1ff1c
00e1ff12  80780282                CMP byte ptr [RAX + 0x2],0x82
00e1ff16  400f94c6                SETZ SIL
00e1ff1a  eb04                    JMP 0x00e1ff20
00e1ff1c  31f6                    XOR ESI,ESI
00e1ff1e  6690                    NOP
00e1ff20  4084f6                  TEST SIL,SIL
00e1ff23  7407                    JZ 0x00e1ff2c
00e1ff25  be01000000              MOV ESI,0x1
00e1ff2a  eb2a                    JMP 0x00e1ff56
00e1ff2c  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e1ff34  486319                  MOVSXD RBX,dword ptr [RCX]
00e1ff37  488d442444              LEA RAX,[RSP + 0x44]
00e1ff3c  0f1f4000                NOP dword ptr [RAX]
00e1ff40  e8bb9e63ff              CALL 0x00459e00
00e1ff45  4883fb01                CMP RBX,0x1
00e1ff49  7509                    JNZ 0x00e1ff54
00e1ff4b  80382c                  CMP byte ptr [RAX],0x2c
00e1ff4e  400f94c6                SETZ SIL
00e1ff52  eb02                    JMP 0x00e1ff56
00e1ff54  31f6                    XOR ESI,ESI
00e1ff56  4084f6                  TEST SIL,SIL
00e1ff59  7407                    JZ 0x00e1ff62
00e1ff5b  be01000000              MOV ESI,0x1
00e1ff60  eb26                    JMP 0x00e1ff88
00e1ff62  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e1ff6a  486319                  MOVSXD RBX,dword ptr [RCX]
00e1ff6d  488d442440              LEA RAX,[RSP + 0x40]
00e1ff72  e8899e63ff              CALL 0x00459e00
00e1ff77  4883fb01                CMP RBX,0x1
00e1ff7b  7509                    JNZ 0x00e1ff86
00e1ff7d  80382e                  CMP byte ptr [RAX],0x2e
00e1ff80  400f94c6                SETZ SIL
00e1ff84  eb02                    JMP 0x00e1ff88
00e1ff86  31f6                    XOR ESI,ESI
00e1ff88  4084f6                  TEST SIL,SIL
00e1ff8b  0f84d4feffff            JZ 0x00e1fe65
00e1ff91  e9a0fbffff              JMP 0x00e1fb36
00e1ff96  b82c010000              MOV EAX,0x12c
00e1ff9b  4c89c1                  MOV RCX,R8
00e1ff9e  6690                    NOP
00e1ffa0  e87b4165ff              CALL 0x00474120
00e1ffa5  4889ca                  MOV RDX,RCX
00e1ffa8  b92c010000              MOV ECX,0x12c
00e1ffad  e82e4165ff              CALL 0x004740e0
00e1ffb3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1ffb8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1ffbd  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1ffc2  e8191e65ff              CALL 0x00471de0
00e1ffc7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1ffcc  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1ffd1  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1ffd6  e965f9ffff              JMP 0x00e1f940
