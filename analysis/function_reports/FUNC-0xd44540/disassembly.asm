// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.getTimeout
// function_id: FUNC-0xd44540
// entry: 0xd44540  body_end(excl): 0xd44648
// instructions: 52

00d44540  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d44548  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4454c  0f86d9000000            JBE 0x00d4462b
00d44552  55                      PUSH RBP
00d44553  4889e5                  MOV RBP,RSP
00d44556  4881ec00060000          SUB RSP,0x600
00d4455d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d44565  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d4456d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d44575  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4457e  6690                    NOP
00d44580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d44585  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4458a  e869fd72ff              CALL 0x004742f8
00d4458f  488b6d00                MOV RBP,qword ptr [RBP]
00d44593  e8c82bfdff              CALL 0x00d17160
00d44598  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d445a0  4889e6                  MOV RSI,RSP
00d445a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d445a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d445ad  e8ceff72ff              CALL 0x00474580
00d445b2  488b6d00                MOV RBP,qword ptr [RBP]
00d445b6  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d445be  488db42400040000        LEA RSI,[RSP + 0x400]
00d445c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d445cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00d445d0  e8abff72ff              CALL 0x00474580
00d445d5  488b6d00                MOV RBP,qword ptr [RBP]
00d445d9  4885c0                  TEST RAX,RAX
00d445dc  7407                    JZ 0x00d445e5
00d445de  bef4010000              MOV ESI,0x1f4
00d445e3  eb36                    JMP 0x00d4461b
00d445e5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d445ed  488d054c7e2400          LEA RAX,[0xf8c440]
00d445f4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d445fc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d44604  e877346dff              CALL 0x00417a80
00d44609  488b10                  MOV RDX,qword ptr [RAX]
00d4460c  0fb6f3                  MOVZX ESI,BL
00d4460f  4885f6                  TEST RSI,RSI
00d44612  bef4010000              MOV ESI,0x1f4
00d44617  480f45f2                CMOVNZ RSI,RDX
00d4461b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d44622  4881c400060000          ADD RSP,0x600
00d44629  5d                      POP RBP
00d4462a  c3                      RET
00d4462b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d44630  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d44635  e8a6d772ff              CALL 0x00471de0
00d4463a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4463f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d44644  e9f7feffff              JMP 0x00d44540
