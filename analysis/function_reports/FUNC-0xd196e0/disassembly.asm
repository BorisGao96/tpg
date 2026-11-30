// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PreReportCostInt
// function_id: FUNC-0xd196e0
// entry: 0xd196e0  body_end(excl): 0xd19784
// instructions: 47

00d196e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d196e4  0f867c000000            JBE 0x00d19766
00d196ea  55                      PUSH RBP
00d196eb  4889e5                  MOV RBP,RSP
00d196ee  4883ec18                SUB RSP,0x18
00d196f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d196f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d196fc  0f1f4000                NOP dword ptr [RAX]
00d19700  e8bbddffff              CALL 0x00d174c0
00d19705  84c0                    TEST AL,AL
00d19707  7542                    JNZ 0x00d1974b
00d19709  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1970e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19712  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19717  488d1dde3b3e00          LEA RBX,[0x10fd2fc]
00d1971e  b90f000000              MOV ECX,0xf
00d19723  ffd2                    CALL RDX
00d19725  84c9                    TEST CL,CL
00d19727  741a                    JZ 0x00d19743
00d19729  4885c0                  TEST RAX,RAX
00d1972c  7415                    JZ 0x00d19743
00d1972e  488d15cb0f2200          LEA RDX,[0xf3a700]
00d19735  4839d0                  CMP RAX,RDX
00d19738  7519                    JNZ 0x00d19753
00d1973a  488b03                  MOV RAX,qword ptr [RBX]
00d1973d  4883c418                ADD RSP,0x18
00d19741  5d                      POP RBP
00d19742  c3                      RET
00d19743  31c0                    XOR EAX,EAX
00d19745  4883c418                ADD RSP,0x18
00d19749  5d                      POP RBP
00d1974a  c3                      RET
00d1974b  31c0                    XOR EAX,EAX
00d1974d  4883c418                ADD RSP,0x18
00d19751  5d                      POP RBP
00d19752  c3                      RET
00d19753  4889d3                  MOV RBX,RDX
00d19756  488d0dc3b32500          LEA RCX,[0xf74b20]
00d1975d  0f1f00                  NOP dword ptr [RAX]
00d19760  e8db616fff              CALL 0x0040f940
00d19766  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1976b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19770  e86b8675ff              CALL 0x00471de0
00d19775  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1977a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1977f  90                      NOP
00d19780  e95bffffff              JMP 0x00d196e0
