// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.getTimeout
// function_id: FUNC-0xd25fe0
// entry: 0xd25fe0  body_end(excl): 0xd260e8
// instructions: 52

00d25fe0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d25fe8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d25fec  0f86d9000000            JBE 0x00d260cb
00d25ff2  55                      PUSH RBP
00d25ff3  4889e5                  MOV RBP,RSP
00d25ff6  4881ec00060000          SUB RSP,0x600
00d25ffd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d26005  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d2600d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d26015  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2601e  6690                    NOP
00d26020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d26025  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2602a  e8c9e274ff              CALL 0x004742f8
00d2602f  488b6d00                MOV RBP,qword ptr [RBP]
00d26033  e82811ffff              CALL 0x00d17160
00d26038  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d26040  4889e6                  MOV RSI,RSP
00d26043  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d26048  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2604d  e82ee574ff              CALL 0x00474580
00d26052  488b6d00                MOV RBP,qword ptr [RBP]
00d26056  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d2605e  488db42400040000        LEA RSI,[RSP + 0x400]
00d26066  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2606b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d26070  e80be574ff              CALL 0x00474580
00d26075  488b6d00                MOV RBP,qword ptr [RBP]
00d26079  4885c0                  TEST RAX,RAX
00d2607c  7407                    JZ 0x00d26085
00d2607e  bef4010000              MOV ESI,0x1f4
00d26083  eb36                    JMP 0x00d260bb
00d26085  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d2608d  488d05ac632600          LEA RAX,[0xf8c440]
00d26094  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d2609c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d260a4  e8d7196fff              CALL 0x00417a80
00d260a9  488b10                  MOV RDX,qword ptr [RAX]
00d260ac  0fb6f3                  MOVZX ESI,BL
00d260af  4885f6                  TEST RSI,RSI
00d260b2  bef4010000              MOV ESI,0x1f4
00d260b7  480f45f2                CMOVNZ RSI,RDX
00d260bb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d260c2  4881c400060000          ADD RSP,0x600
00d260c9  5d                      POP RBP
00d260ca  c3                      RET
00d260cb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d260d0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d260d5  e806bd74ff              CALL 0x00471de0
00d260da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d260df  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d260e4  e9f7feffff              JMP 0x00d25fe0
