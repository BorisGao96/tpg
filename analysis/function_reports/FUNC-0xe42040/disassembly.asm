// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.getTimeout
// function_id: FUNC-0xe42040
// entry: 0xe42040  body_end(excl): 0xe42148
// instructions: 52

00e42040  4c8da42478faffff        LEA R12,[RSP + -0x588]
00e42048  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4204c  0f86d9000000            JBE 0x00e4212b
00e42052  55                      PUSH RBP
00e42053  4889e5                  MOV RBP,RSP
00e42056  4881ec00060000          SUB RSP,0x600
00e4205d  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00e42065  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00e4206d  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e42075  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4207e  6690                    NOP
00e42080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e42085  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4208a  e8692263ff              CALL 0x004742f8
00e4208f  488b6d00                MOV RBP,qword ptr [RBP]
00e42093  e8c850edff              CALL 0x00d17160
00e42098  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e420a0  4889e6                  MOV RSI,RSP
00e420a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e420a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e420ad  e8ce2463ff              CALL 0x00474580
00e420b2  488b6d00                MOV RBP,qword ptr [RBP]
00e420b6  488dbc2400020000        LEA RDI,[RSP + 0x200]
00e420be  488db42400040000        LEA RSI,[RSP + 0x400]
00e420c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e420cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e420d0  e8ab2463ff              CALL 0x00474580
00e420d5  488b6d00                MOV RBP,qword ptr [RBP]
00e420d9  4885c0                  TEST RAX,RAX
00e420dc  7407                    JZ 0x00e420e5
00e420de  bee8030000              MOV ESI,0x3e8
00e420e3  eb36                    JMP 0x00e4211b
00e420e5  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e420ed  488d054ca31400          LEA RAX,[0xf8c440]
00e420f4  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00e420fc  488bbc2418060000        MOV RDI,qword ptr [RSP + 0x618]
00e42104  e877595dff              CALL 0x00417a80
00e42109  488b10                  MOV RDX,qword ptr [RAX]
00e4210c  0fb6f3                  MOVZX ESI,BL
00e4210f  4885f6                  TEST RSI,RSI
00e42112  bee8030000              MOV ESI,0x3e8
00e42117  480f45f2                CMOVNZ RSI,RDX
00e4211b  4869c640420f00          IMUL RAX,RSI,0xf4240
00e42122  4881c400060000          ADD RSP,0x600
00e42129  5d                      POP RBP
00e4212a  c3                      RET
00e4212b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e42130  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e42135  e8a6fc62ff              CALL 0x00471de0
00e4213a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4213f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e42144  e9f7feffff              JMP 0x00e42040
