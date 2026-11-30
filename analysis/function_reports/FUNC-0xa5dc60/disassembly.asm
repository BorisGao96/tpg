// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.New
// function_id: FUNC-0xa5dc60
// entry: 0xa5dc60  body_end(excl): 0xa5ddc9
// instructions: 84

00a5dc60  4c8da42458fbffff        LEA R12,[RSP + -0x4a8]
00a5dc68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5dc6c  0f864b010000            JBE 0x00a5ddbd
00a5dc72  55                      PUSH RBP
00a5dc73  4889e5                  MOV RBP,RSP
00a5dc76  4881ec20050000          SUB RSP,0x520
00a5dc7d  488b357c3a8001          MOV RSI,qword ptr [0x02261700]
00a5dc84  8406                    TEST byte ptr [RSI],AL
00a5dc86  488dbc24c0020000        LEA RDI,[RSP + 0x2c0]
00a5dc8e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00a5dc97  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00a5dca0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00a5dca5  488d6c24f0              LEA RBP,[RSP + -0x10]
00a5dcaa  e87d68a1ff              CALL 0x0047452c
00a5dcaf  488b6d00                MOV RBP,qword ptr [RBP]
00a5dcb3  4889e7                  MOV RDI,RSP
00a5dcb6  488db42458030000        LEA RSI,[RSP + 0x358]
00a5dcbe  6690                    NOP
00a5dcc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00a5dcc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00a5dcca  e82b6aa1ff              CALL 0x004746fa
00a5dccf  488b6d00                MOV RBP,qword ptr [RBP]
00a5dcd3  e808010000              CALL 0x00a5dde0
00a5dcd8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00a5dce0  4885db                  TEST RBX,RBX
00a5dce3  0f85c1000000            JNZ 0x00a5ddaa
00a5dce9  4889442458              MOV qword ptr [RSP + 0x58],RAX
00a5dcee  488b350b3a8001          MOV RSI,qword ptr [0x02261700]
00a5dcf5  8406                    TEST byte ptr [RSI],AL
00a5dcf7  488d7c2460              LEA RDI,[RSP + 0x60]
00a5dcfc  0f1f4000                NOP dword ptr [RAX]
00a5dd00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00a5dd05  488d6c24f0              LEA RBP,[RSP + -0x10]
00a5dd0a  e81d68a1ff              CALL 0x0047452c
00a5dd0f  488b6d00                MOV RBP,qword ptr [RBP]
00a5dd13  4889e7                  MOV RDI,RSP
00a5dd16  488db42448010000        LEA RSI,[RSP + 0x148]
00a5dd1e  6690                    NOP
00a5dd20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00a5dd25  488d6c24f0              LEA RBP,[RSP + -0x10]
00a5dd2a  e8cb69a1ff              CALL 0x004746fa
00a5dd2f  488b6d00                MOV RBP,qword ptr [RBP]
00a5dd33  e8a8000000              CALL 0x00a5dde0
00a5dd38  4885db                  TEST RBX,RBX
00a5dd3b  755a                    JNZ 0x00a5dd97
00a5dd3d  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5dd42  488d05b7905800          LEA RAX,[0xfe6e00]
00a5dd49  e832469bff              CALL 0x00412380
00a5dd4e  833d8bb8830100          CMP dword ptr [0x022995e0],0x0
00a5dd55  750c                    JNZ 0x00a5dd63
00a5dd57  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00a5dd5c  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00a5dd61  eb16                    JMP 0x00a5dd79
00a5dd63  e8585fa1ff              CALL 0x00473cc0
00a5dd68  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00a5dd6d  498913                  MOV qword ptr [R11],RDX
00a5dd70  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00a5dd75  49897308                MOV qword ptr [R11 + 0x8],RSI
00a5dd79  488910                  MOV qword ptr [RAX],RDX
00a5dd7c  48897008                MOV qword ptr [RAX + 0x8],RSI
00a5dd80  4889c3                  MOV RBX,RAX
00a5dd83  31c9                    XOR ECX,ECX
00a5dd85  31ff                    XOR EDI,EDI
00a5dd87  488d053a010b01          LEA RAX,[0x1b0dec8]
00a5dd8e  4881c420050000          ADD RSP,0x520
00a5dd95  5d                      POP RBP
00a5dd96  c3                      RET
00a5dd97  31c0                    XOR EAX,EAX
00a5dd99  4889cf                  MOV RDI,RCX
00a5dd9c  4889d9                  MOV RCX,RBX
00a5dd9f  31db                    XOR EBX,EBX
00a5dda1  4881c420050000          ADD RSP,0x520
00a5dda8  5d                      POP RBP
00a5dda9  c3                      RET
00a5ddaa  31c0                    XOR EAX,EAX
00a5ddac  4889cf                  MOV RDI,RCX
00a5ddaf  4889d9                  MOV RCX,RBX
00a5ddb2  31db                    XOR EBX,EBX
00a5ddb4  4881c420050000          ADD RSP,0x520
00a5ddbb  5d                      POP RBP
00a5ddbc  c3                      RET
00a5ddbd  0f1f00                  NOP dword ptr [RAX]
00a5ddc0  e81b40a1ff              CALL 0x00471de0
00a5ddc5  e996feffff              JMP 0x00a5dc60
