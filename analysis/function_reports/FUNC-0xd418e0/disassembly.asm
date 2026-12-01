// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/pot_api_repo::app/internal/web/repository/api_repo/pot_api_repo.getTimeout
// function_id: FUNC-0xd418e0
// entry: 0xd418e0  body_end(excl): 0xd419e8
// instructions: 52

00d418e0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d418e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d418ec  0f86d9000000            JBE 0x00d419cb
00d418f2  55                      PUSH RBP
00d418f3  4889e5                  MOV RBP,RSP
00d418f6  4881ec00060000          SUB RSP,0x600
00d418fd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d41905  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d4190d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d41915  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4191e  6690                    NOP
00d41920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d41925  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4192a  e8c92973ff              CALL 0x004742f8
00d4192f  488b6d00                MOV RBP,qword ptr [RBP]
00d41933  e82858fdff              CALL 0x00d17160
00d41938  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d41940  4889e6                  MOV RSI,RSP
00d41943  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d41948  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4194d  e82e2c73ff              CALL 0x00474580
00d41952  488b6d00                MOV RBP,qword ptr [RBP]
00d41956  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d4195e  488db42400040000        LEA RSI,[RSP + 0x400]
00d41966  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4196b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d41970  e80b2c73ff              CALL 0x00474580
00d41975  488b6d00                MOV RBP,qword ptr [RBP]
00d41979  4885c0                  TEST RAX,RAX
00d4197c  7407                    JZ 0x00d41985
00d4197e  bef4010000              MOV ESI,0x1f4
00d41983  eb36                    JMP 0x00d419bb
00d41985  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d4198d  488d05acaa2400          LEA RAX,[0xf8c440]
00d41994  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d4199c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d419a4  e8d7606dff              CALL 0x00417a80
00d419a9  488b10                  MOV RDX,qword ptr [RAX]
00d419ac  0fb6f3                  MOVZX ESI,BL
00d419af  4885f6                  TEST RSI,RSI
00d419b2  bef4010000              MOV ESI,0x1f4
00d419b7  480f45f2                CMOVNZ RSI,RDX
00d419bb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d419c2  4881c400060000          ADD RSP,0x600
00d419c9  5d                      POP RBP
00d419ca  c3                      RET
00d419cb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d419d0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d419d5  e8060473ff              CALL 0x00471de0
00d419da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d419df  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d419e4  e9f7feffff              JMP 0x00d418e0
