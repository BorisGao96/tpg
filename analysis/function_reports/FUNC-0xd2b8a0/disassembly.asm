// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/llm_model_repo::app/internal/web/repository/api_repo/llm_model_repo.getTimeout
// function_id: FUNC-0xd2b8a0
// entry: 0xd2b8a0  body_end(excl): 0xd2b9a8
// instructions: 52

00d2b8a0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d2b8a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2b8ac  0f86d9000000            JBE 0x00d2b98b
00d2b8b2  55                      PUSH RBP
00d2b8b3  4889e5                  MOV RBP,RSP
00d2b8b6  4881ec00060000          SUB RSP,0x600
00d2b8bd  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d2b8c5  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00d2b8cd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d2b8d5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2b8de  6690                    NOP
00d2b8e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2b8e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2b8ea  e8098a74ff              CALL 0x004742f8
00d2b8ef  488b6d00                MOV RBP,qword ptr [RBP]
00d2b8f3  e868b8feff              CALL 0x00d17160
00d2b8f8  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d2b900  4889e6                  MOV RSI,RSP
00d2b903  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2b908  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2b90d  e86e8c74ff              CALL 0x00474580
00d2b912  488b6d00                MOV RBP,qword ptr [RBP]
00d2b916  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d2b91e  488db42400040000        LEA RSI,[RSP + 0x400]
00d2b926  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2b92b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2b930  e84b8c74ff              CALL 0x00474580
00d2b935  488b6d00                MOV RBP,qword ptr [RBP]
00d2b939  4885c0                  TEST RAX,RAX
00d2b93c  7407                    JZ 0x00d2b945
00d2b93e  be20a10700              MOV ESI,0x7a120
00d2b943  eb36                    JMP 0x00d2b97b
00d2b945  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d2b94d  488d05ec0a2600          LEA RAX,[0xf8c440]
00d2b954  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d2b95c  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00d2b964  e817c16eff              CALL 0x00417a80
00d2b969  488b10                  MOV RDX,qword ptr [RAX]
00d2b96c  0fb6f3                  MOVZX ESI,BL
00d2b96f  4885f6                  TEST RSI,RSI
00d2b972  be20a10700              MOV ESI,0x7a120
00d2b977  480f45f2                CMOVNZ RSI,RDX
00d2b97b  4869c640420f00          IMUL RAX,RSI,0xf4240
00d2b982  4881c400060000          ADD RSP,0x600
00d2b989  5d                      POP RBP
00d2b98a  c3                      RET
00d2b98b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2b990  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2b995  e8466474ff              CALL 0x00471de0
00d2b99a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2b99f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2b9a4  e9f7feffff              JMP 0x00d2b8a0
