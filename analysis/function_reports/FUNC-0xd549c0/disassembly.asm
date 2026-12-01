// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.getTimeout
// function_id: FUNC-0xd549c0
// entry: 0xd549c0  body_end(excl): 0xd54ac8
// instructions: 52

00d549c0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d549c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d549cc  0f86d9000000            JBE 0x00d54aab
00d549d2  55                      PUSH RBP
00d549d3  4889e5                  MOV RBP,RSP
00d549d6  4881ec00060000          SUB RSP,0x600
00d549dd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d549e5  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d549ed  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d549f5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d549fe  6690                    NOP
00d54a00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54a05  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54a0a  e8e9f871ff              CALL 0x004742f8
00d54a0f  488b6d00                MOV RBP,qword ptr [RBP]
00d54a13  e84827fcff              CALL 0x00d17160
00d54a18  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d54a20  4889e6                  MOV RSI,RSP
00d54a23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54a28  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54a2d  e84efb71ff              CALL 0x00474580
00d54a32  488b6d00                MOV RBP,qword ptr [RBP]
00d54a36  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d54a3e  488db42400040000        LEA RSI,[RSP + 0x400]
00d54a46  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54a4b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54a50  e82bfb71ff              CALL 0x00474580
00d54a55  488b6d00                MOV RBP,qword ptr [RBP]
00d54a59  4885c0                  TEST RAX,RAX
00d54a5c  7407                    JZ 0x00d54a65
00d54a5e  bef4010000              MOV ESI,0x1f4
00d54a63  eb36                    JMP 0x00d54a9b
00d54a65  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d54a6d  488d05cc792300          LEA RAX,[0xf8c440]
00d54a74  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d54a7c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d54a84  e8f72f6cff              CALL 0x00417a80
00d54a89  488b10                  MOV RDX,qword ptr [RAX]
00d54a8c  0fb6f3                  MOVZX ESI,BL
00d54a8f  4885f6                  TEST RSI,RSI
00d54a92  bef4010000              MOV ESI,0x1f4
00d54a97  480f45f2                CMOVNZ RSI,RDX
00d54a9b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d54aa2  4881c400060000          ADD RSP,0x600
00d54aa9  5d                      POP RBP
00d54aaa  c3                      RET
00d54aab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d54ab0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d54ab5  e826d371ff              CALL 0x00471de0
00d54aba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d54abf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d54ac4  e9f7feffff              JMP 0x00d549c0
