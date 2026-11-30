// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.getTimeout
// function_id: FUNC-0xd2a420
// entry: 0xd2a420  body_end(excl): 0xd2a528
// instructions: 52

00d2a420  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d2a428  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2a42c  0f86d9000000            JBE 0x00d2a50b
00d2a432  55                      PUSH RBP
00d2a433  4889e5                  MOV RBP,RSP
00d2a436  4881ec00060000          SUB RSP,0x600
00d2a43d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d2a445  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d2a44d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d2a455  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2a45e  6690                    NOP
00d2a460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a465  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a46a  e8899e74ff              CALL 0x004742f8
00d2a46f  488b6d00                MOV RBP,qword ptr [RBP]
00d2a473  e8e8ccfeff              CALL 0x00d17160
00d2a478  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d2a480  4889e6                  MOV RSI,RSP
00d2a483  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a488  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a48d  e8eea074ff              CALL 0x00474580
00d2a492  488b6d00                MOV RBP,qword ptr [RBP]
00d2a496  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d2a49e  488db42400040000        LEA RSI,[RSP + 0x400]
00d2a4a6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2a4ab  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2a4b0  e8cba074ff              CALL 0x00474580
00d2a4b5  488b6d00                MOV RBP,qword ptr [RBP]
00d2a4b9  4885c0                  TEST RAX,RAX
00d2a4bc  7407                    JZ 0x00d2a4c5
00d2a4be  bef4010000              MOV ESI,0x1f4
00d2a4c3  eb36                    JMP 0x00d2a4fb
00d2a4c5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d2a4cd  488d056c1f2600          LEA RAX,[0xf8c440]
00d2a4d4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d2a4dc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d2a4e4  e897d56eff              CALL 0x00417a80
00d2a4e9  488b10                  MOV RDX,qword ptr [RAX]
00d2a4ec  0fb6f3                  MOVZX ESI,BL
00d2a4ef  4885f6                  TEST RSI,RSI
00d2a4f2  bef4010000              MOV ESI,0x1f4
00d2a4f7  480f45f2                CMOVNZ RSI,RDX
00d2a4fb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d2a502  4881c400060000          ADD RSP,0x600
00d2a509  5d                      POP RBP
00d2a50a  c3                      RET
00d2a50b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2a510  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2a515  e8c67874ff              CALL 0x00471de0
00d2a51a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2a51f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2a524  e9f7feffff              JMP 0x00d2a420
