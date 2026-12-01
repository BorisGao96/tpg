// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.getTimeout
// function_id: FUNC-0xd287a0
// entry: 0xd287a0  body_end(excl): 0xd288a8
// instructions: 52

00d287a0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d287a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d287ac  0f86d9000000            JBE 0x00d2888b
00d287b2  55                      PUSH RBP
00d287b3  4889e5                  MOV RBP,RSP
00d287b6  4881ec00060000          SUB RSP,0x600
00d287bd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d287c5  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d287cd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d287d5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d287de  6690                    NOP
00d287e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d287e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d287ea  e809bb74ff              CALL 0x004742f8
00d287ef  488b6d00                MOV RBP,qword ptr [RBP]
00d287f3  e868e9feff              CALL 0x00d17160
00d287f8  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d28800  4889e6                  MOV RSI,RSP
00d28803  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d28808  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2880d  e86ebd74ff              CALL 0x00474580
00d28812  488b6d00                MOV RBP,qword ptr [RBP]
00d28816  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d2881e  488db42400040000        LEA RSI,[RSP + 0x400]
00d28826  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2882b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d28830  e84bbd74ff              CALL 0x00474580
00d28835  488b6d00                MOV RBP,qword ptr [RBP]
00d28839  4885c0                  TEST RAX,RAX
00d2883c  7407                    JZ 0x00d28845
00d2883e  bef4010000              MOV ESI,0x1f4
00d28843  eb36                    JMP 0x00d2887b
00d28845  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d2884d  488d05ec3b2600          LEA RAX,[0xf8c440]
00d28854  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d2885c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d28864  e817f26eff              CALL 0x00417a80
00d28869  488b10                  MOV RDX,qword ptr [RAX]
00d2886c  0fb6f3                  MOVZX ESI,BL
00d2886f  4885f6                  TEST RSI,RSI
00d28872  bef4010000              MOV ESI,0x1f4
00d28877  480f45f2                CMOVNZ RSI,RDX
00d2887b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d28882  4881c400060000          ADD RSP,0x600
00d28889  5d                      POP RBP
00d2888a  c3                      RET
00d2888b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d28890  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d28895  e8469574ff              CALL 0x00471de0
00d2889a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2889f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d288a4  e9f7feffff              JMP 0x00d287a0
