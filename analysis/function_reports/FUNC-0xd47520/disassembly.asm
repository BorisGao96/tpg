// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getTimeout
// function_id: FUNC-0xd47520
// entry: 0xd47520  body_end(excl): 0xd47628
// instructions: 52

00d47520  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d47528  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4752c  0f86d9000000            JBE 0x00d4760b
00d47532  55                      PUSH RBP
00d47533  4889e5                  MOV RBP,RSP
00d47536  4881ec00060000          SUB RSP,0x600
00d4753d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d47545  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d4754d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d47555  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4755e  6690                    NOP
00d47560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d47565  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4756a  e889cd72ff              CALL 0x004742f8
00d4756f  488b6d00                MOV RBP,qword ptr [RBP]
00d47573  e8e8fbfcff              CALL 0x00d17160
00d47578  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d47580  4889e6                  MOV RSI,RSP
00d47583  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d47588  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4758d  e8eecf72ff              CALL 0x00474580
00d47592  488b6d00                MOV RBP,qword ptr [RBP]
00d47596  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d4759e  488db42400040000        LEA RSI,[RSP + 0x400]
00d475a6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d475ab  488d6c24f0              LEA RBP,[RSP + -0x10]
00d475b0  e8cbcf72ff              CALL 0x00474580
00d475b5  488b6d00                MOV RBP,qword ptr [RBP]
00d475b9  4885c0                  TEST RAX,RAX
00d475bc  7407                    JZ 0x00d475c5
00d475be  bef4010000              MOV ESI,0x1f4
00d475c3  eb36                    JMP 0x00d475fb
00d475c5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d475cd  488d056c4e2400          LEA RAX,[0xf8c440]
00d475d4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d475dc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d475e4  e897046dff              CALL 0x00417a80
00d475e9  488b10                  MOV RDX,qword ptr [RAX]
00d475ec  0fb6f3                  MOVZX ESI,BL
00d475ef  4885f6                  TEST RSI,RSI
00d475f2  bef4010000              MOV ESI,0x1f4
00d475f7  480f45f2                CMOVNZ RSI,RDX
00d475fb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d47602  4881c400060000          ADD RSP,0x600
00d47609  5d                      POP RBP
00d4760a  c3                      RET
00d4760b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d47610  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d47615  e8c6a772ff              CALL 0x00471de0
00d4761a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4761f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d47624  e9f7feffff              JMP 0x00d47520
