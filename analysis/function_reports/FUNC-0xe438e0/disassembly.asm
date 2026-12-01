// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/location_info_repo::app/internal/web/repository/api_repo/location_info_repo.getTimeout
// function_id: FUNC-0xe438e0
// entry: 0xe438e0  body_end(excl): 0xe439e8
// instructions: 52

00e438e0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00e438e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e438ec  0f86d9000000            JBE 0x00e439cb
00e438f2  55                      PUSH RBP
00e438f3  4889e5                  MOV RBP,RSP
00e438f6  4881ec00060000          SUB RSP,0x600
00e438fd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00e43905  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00e4390d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e43915  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4391e  6690                    NOP
00e43920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e43925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4392a  e8c90963ff              CALL 0x004742f8
00e4392f  488b6d00                MOV RBP,qword ptr [RBP]
00e43933  e82838edff              CALL 0x00d17160
00e43938  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e43940  4889e6                  MOV RSI,RSP
00e43943  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e43948  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4394d  e82e0c63ff              CALL 0x00474580
00e43952  488b6d00                MOV RBP,qword ptr [RBP]
00e43956  488dbc2400020000        LEA RDI,[RSP + 0x200]
00e4395e  488db42400040000        LEA RSI,[RSP + 0x400]
00e43966  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4396b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e43970  e80b0c63ff              CALL 0x00474580
00e43975  488b6d00                MOV RBP,qword ptr [RBP]
00e43979  4885c0                  TEST RAX,RAX
00e4397c  7407                    JZ 0x00e43985
00e4397e  bef4010000              MOV ESI,0x1f4
00e43983  eb36                    JMP 0x00e439bb
00e43985  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e4398d  488d05ac8a1400          LEA RAX,[0xf8c440]
00e43994  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00e4399c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00e439a4  e8d7405dff              CALL 0x00417a80
00e439a9  488b10                  MOV RDX,qword ptr [RAX]
00e439ac  0fb6f3                  MOVZX ESI,BL
00e439af  4885f6                  TEST RSI,RSI
00e439b2  bef4010000              MOV ESI,0x1f4
00e439b7  480f45f2                CMOVNZ RSI,RDX
00e439bb  4869c640420f00          IMUL RAX,RSI,0xf4240
00e439c2  4881c400060000          ADD RSP,0x600
00e439c9  5d                      POP RBP
00e439ca  c3                      RET
00e439cb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e439d0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e439d5  e806e462ff              CALL 0x00471de0
00e439da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e439df  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e439e4  e9f7feffff              JMP 0x00e438e0
