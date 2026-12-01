// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/vector_model_repo::app/internal/web/repository/api_repo/vector_model_repo.getTimeout
// function_id: FUNC-0xd56660
// entry: 0xd56660  body_end(excl): 0xd56768
// instructions: 52

00d56660  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d56668  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d5666c  0f86d9000000            JBE 0x00d5674b
00d56672  55                      PUSH RBP
00d56673  4889e5                  MOV RBP,RSP
00d56676  4881ec00060000          SUB RSP,0x600
00d5667d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d56685  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d5668d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d56695  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d5669e  6690                    NOP
00d566a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d566a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d566aa  e849dc71ff              CALL 0x004742f8
00d566af  488b6d00                MOV RBP,qword ptr [RBP]
00d566b3  e8a80afcff              CALL 0x00d17160
00d566b8  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d566c0  4889e6                  MOV RSI,RSP
00d566c3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d566c8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d566cd  e8aede71ff              CALL 0x00474580
00d566d2  488b6d00                MOV RBP,qword ptr [RBP]
00d566d6  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d566de  488db42400040000        LEA RSI,[RSP + 0x400]
00d566e6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d566eb  488d6c24f0              LEA RBP,[RSP + -0x10]
00d566f0  e88bde71ff              CALL 0x00474580
00d566f5  488b6d00                MOV RBP,qword ptr [RBP]
00d566f9  4885c0                  TEST RAX,RAX
00d566fc  7407                    JZ 0x00d56705
00d566fe  bef4010000              MOV ESI,0x1f4
00d56703  eb36                    JMP 0x00d5673b
00d56705  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d5670d  488d052c5d2300          LEA RAX,[0xf8c440]
00d56714  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d5671c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d56724  e857136cff              CALL 0x00417a80
00d56729  488b10                  MOV RDX,qword ptr [RAX]
00d5672c  0fb6f3                  MOVZX ESI,BL
00d5672f  4885f6                  TEST RSI,RSI
00d56732  bef4010000              MOV ESI,0x1f4
00d56737  480f45f2                CMOVNZ RSI,RDX
00d5673b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d56742  4881c400060000          ADD RSP,0x600
00d56749  5d                      POP RBP
00d5674a  c3                      RET
00d5674b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d56750  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d56755  e886b671ff              CALL 0x00471de0
00d5675a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d5675f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d56764  e9f7feffff              JMP 0x00d56660
