// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.getTimeout
// function_id: FUNC-0xd1dd20
// entry: 0xd1dd20  body_end(excl): 0xd1de28
// instructions: 52

00d1dd20  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d1dd28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1dd2c  0f86d9000000            JBE 0x00d1de0b
00d1dd32  55                      PUSH RBP
00d1dd33  4889e5                  MOV RBP,RSP
00d1dd36  4881ec00060000          SUB RSP,0x600
00d1dd3d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d1dd45  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d1dd4d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d1dd55  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1dd5e  6690                    NOP
00d1dd60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1dd65  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1dd6a  e8896575ff              CALL 0x004742f8
00d1dd6f  488b6d00                MOV RBP,qword ptr [RBP]
00d1dd73  e8e893ffff              CALL 0x00d17160
00d1dd78  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d1dd80  4889e6                  MOV RSI,RSP
00d1dd83  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1dd88  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1dd8d  e8ee6775ff              CALL 0x00474580
00d1dd92  488b6d00                MOV RBP,qword ptr [RBP]
00d1dd96  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d1dd9e  488db42400040000        LEA RSI,[RSP + 0x400]
00d1dda6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1ddab  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1ddb0  e8cb6775ff              CALL 0x00474580
00d1ddb5  488b6d00                MOV RBP,qword ptr [RBP]
00d1ddb9  4885c0                  TEST RAX,RAX
00d1ddbc  7407                    JZ 0x00d1ddc5
00d1ddbe  bef4010000              MOV ESI,0x1f4
00d1ddc3  eb36                    JMP 0x00d1ddfb
00d1ddc5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d1ddcd  488d056ce62600          LEA RAX,[0xf8c440]
00d1ddd4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d1dddc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d1dde4  e8979c6fff              CALL 0x00417a80
00d1dde9  488b10                  MOV RDX,qword ptr [RAX]
00d1ddec  0fb6f3                  MOVZX ESI,BL
00d1ddef  4885f6                  TEST RSI,RSI
00d1ddf2  bef4010000              MOV ESI,0x1f4
00d1ddf7  480f45f2                CMOVNZ RSI,RDX
00d1ddfb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d1de02  4881c400060000          ADD RSP,0x600
00d1de09  5d                      POP RBP
00d1de0a  c3                      RET
00d1de0b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1de10  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1de15  e8c63f75ff              CALL 0x00471de0
00d1de1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1de1f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1de24  e9f7feffff              JMP 0x00d1dd20
