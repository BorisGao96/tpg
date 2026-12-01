// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/push_to_pingce_repo::app/internal/web/repository/api_repo/push_to_pingce_repo.getTimeout
// function_id: FUNC-0xd42540
// entry: 0xd42540  body_end(excl): 0xd42648
// instructions: 52

00d42540  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d42548  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4254c  0f86d9000000            JBE 0x00d4262b
00d42552  55                      PUSH RBP
00d42553  4889e5                  MOV RBP,RSP
00d42556  4881ec00060000          SUB RSP,0x600
00d4255d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d42565  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d4256d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d42575  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4257e  6690                    NOP
00d42580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d42585  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4258a  e8691d73ff              CALL 0x004742f8
00d4258f  488b6d00                MOV RBP,qword ptr [RBP]
00d42593  e8c84bfdff              CALL 0x00d17160
00d42598  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d425a0  4889e6                  MOV RSI,RSP
00d425a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d425a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d425ad  e8ce1f73ff              CALL 0x00474580
00d425b2  488b6d00                MOV RBP,qword ptr [RBP]
00d425b6  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d425be  488db42400040000        LEA RSI,[RSP + 0x400]
00d425c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d425cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00d425d0  e8ab1f73ff              CALL 0x00474580
00d425d5  488b6d00                MOV RBP,qword ptr [RBP]
00d425d9  4885c0                  TEST RAX,RAX
00d425dc  7407                    JZ 0x00d425e5
00d425de  bef4010000              MOV ESI,0x1f4
00d425e3  eb36                    JMP 0x00d4261b
00d425e5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d425ed  488d054c9e2400          LEA RAX,[0xf8c440]
00d425f4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d425fc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d42604  e877546dff              CALL 0x00417a80
00d42609  488b10                  MOV RDX,qword ptr [RAX]
00d4260c  0fb6f3                  MOVZX ESI,BL
00d4260f  4885f6                  TEST RSI,RSI
00d42612  bef4010000              MOV ESI,0x1f4
00d42617  480f45f2                CMOVNZ RSI,RDX
00d4261b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d42622  4881c400060000          ADD RSP,0x600
00d42629  5d                      POP RBP
00d4262a  c3                      RET
00d4262b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d42630  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d42635  e8a6f772ff              CALL 0x00471de0
00d4263a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4263f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d42644  e9f7feffff              JMP 0x00d42540
