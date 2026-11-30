// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools
// function_id: FUNC-0xdf1720
// entry: 0xdf1720  body_end(excl): 0xdf17b8
// instructions: 36

00df1720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00df1724  766b                    JBE 0x00df1791
00df1726  55                      PUSH RBP
00df1727  4889e5                  MOV RBP,RSP
00df172a  4883ec10                SUB RSP,0x10
00df172e  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00df1733  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00df1738  4889442420              MOV qword ptr [RSP + 0x20],RAX
00df173d  488d051c621e00          LEA RAX,[0xfd7960]
00df1744  e8370c62ff              CALL 0x00412380
00df1749  488d0d70000000          LEA RCX,[0xdf17c0]
00df1750  488908                  MOV qword ptr [RAX],RCX
00df1753  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df1758  48894810                MOV qword ptr [RAX + 0x10],RCX
00df175c  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00df1761  48894818                MOV qword ptr [RAX + 0x18],RCX
00df1765  833d747e4a0100          CMP dword ptr [0x022995e0],0x0
00df176c  7507                    JNZ 0x00df1775
00df176e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00df1773  eb0d                    JMP 0x00df1782
00df1775  e8262568ff              CALL 0x00473ca0
00df177a  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00df177f  49890b                  MOV qword ptr [R11],RCX
00df1782  48894808                MOV qword ptr [RAX + 0x8],RCX
00df1786  e8b56d65ff              CALL 0x00448540
00df178b  4883c410                ADD RSP,0x10
00df178f  5d                      POP RBP
00df1790  c3                      RET
00df1791  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df1796  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df179b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df17a0  e83b0668ff              CALL 0x00471de0
00df17a5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df17aa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df17af  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df17b4  e967ffffff              JMP 0x00df1720
