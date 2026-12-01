// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_tokenize_repo::app/internal/web/repository/api_repo/openai_tokenize_repo.getTimeout
// function_id: FUNC-0xd40ae0
// entry: 0xd40ae0  body_end(excl): 0xd40be8
// instructions: 52

00d40ae0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d40ae8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d40aec  0f86d9000000            JBE 0x00d40bcb
00d40af2  55                      PUSH RBP
00d40af3  4889e5                  MOV RBP,RSP
00d40af6  4881ec00060000          SUB RSP,0x600
00d40afd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d40b05  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d40b0d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d40b15  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d40b1e  6690                    NOP
00d40b20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d40b25  488d6c24f0              LEA RBP,[RSP + -0x10]
00d40b2a  e8c93773ff              CALL 0x004742f8
00d40b2f  488b6d00                MOV RBP,qword ptr [RBP]
00d40b33  e82866fdff              CALL 0x00d17160
00d40b38  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d40b40  4889e6                  MOV RSI,RSP
00d40b43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d40b48  488d6c24f0              LEA RBP,[RSP + -0x10]
00d40b4d  e82e3a73ff              CALL 0x00474580
00d40b52  488b6d00                MOV RBP,qword ptr [RBP]
00d40b56  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d40b5e  488db42400040000        LEA RSI,[RSP + 0x400]
00d40b66  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d40b6b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d40b70  e80b3a73ff              CALL 0x00474580
00d40b75  488b6d00                MOV RBP,qword ptr [RBP]
00d40b79  4885c0                  TEST RAX,RAX
00d40b7c  7407                    JZ 0x00d40b85
00d40b7e  bef4010000              MOV ESI,0x1f4
00d40b83  eb36                    JMP 0x00d40bbb
00d40b85  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d40b8d  488d05acb82400          LEA RAX,[0xf8c440]
00d40b94  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d40b9c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d40ba4  e8d76e6dff              CALL 0x00417a80
00d40ba9  488b10                  MOV RDX,qword ptr [RAX]
00d40bac  0fb6f3                  MOVZX ESI,BL
00d40baf  4885f6                  TEST RSI,RSI
00d40bb2  bef4010000              MOV ESI,0x1f4
00d40bb7  480f45f2                CMOVNZ RSI,RDX
00d40bbb  4869c640420f00          IMUL RAX,RSI,0xf4240
00d40bc2  4881c400060000          ADD RSP,0x600
00d40bc9  5d                      POP RBP
00d40bca  c3                      RET
00d40bcb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d40bd0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d40bd5  e8061273ff              CALL 0x00471de0
00d40bda  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d40bdf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d40be4  e9f7feffff              JMP 0x00d40ae0
