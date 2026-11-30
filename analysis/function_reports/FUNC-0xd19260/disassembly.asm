// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessRetrievalCostInt
// function_id: FUNC-0xd19260
// entry: 0xd19260  body_end(excl): 0xd19304
// instructions: 47

00d19260  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19264  0f867c000000            JBE 0x00d192e6
00d1926a  55                      PUSH RBP
00d1926b  4889e5                  MOV RBP,RSP
00d1926e  4883ec18                SUB RSP,0x18
00d19272  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19277  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1927c  0f1f4000                NOP dword ptr [RAX]
00d19280  e83be2ffff              CALL 0x00d174c0
00d19285  84c0                    TEST AL,AL
00d19287  7542                    JNZ 0x00d192cb
00d19289  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1928e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19292  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19297  488d1dbeca3e00          LEA RBX,[0x1105d5c]
00d1929e  b916000000              MOV ECX,0x16
00d192a3  ffd2                    CALL RDX
00d192a5  84c9                    TEST CL,CL
00d192a7  741a                    JZ 0x00d192c3
00d192a9  4885c0                  TEST RAX,RAX
00d192ac  7415                    JZ 0x00d192c3
00d192ae  488d154b142200          LEA RDX,[0xf3a700]
00d192b5  4839d0                  CMP RAX,RDX
00d192b8  7519                    JNZ 0x00d192d3
00d192ba  488b03                  MOV RAX,qword ptr [RBX]
00d192bd  4883c418                ADD RSP,0x18
00d192c1  5d                      POP RBP
00d192c2  c3                      RET
00d192c3  31c0                    XOR EAX,EAX
00d192c5  4883c418                ADD RSP,0x18
00d192c9  5d                      POP RBP
00d192ca  c3                      RET
00d192cb  31c0                    XOR EAX,EAX
00d192cd  4883c418                ADD RSP,0x18
00d192d1  5d                      POP RBP
00d192d2  c3                      RET
00d192d3  4889d3                  MOV RBX,RDX
00d192d6  488d0d43b82500          LEA RCX,[0xf74b20]
00d192dd  0f1f00                  NOP dword ptr [RAX]
00d192e0  e85b666fff              CALL 0x0040f940
00d192e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d192eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d192f0  e8eb8a75ff              CALL 0x00471de0
00d192f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d192fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d192ff  90                      NOP
00d19300  e95bffffff              JMP 0x00d19260
