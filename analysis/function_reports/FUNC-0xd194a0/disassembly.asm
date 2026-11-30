// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelRedirectCostInt
// function_id: FUNC-0xd194a0
// entry: 0xd194a0  body_end(excl): 0xd19544
// instructions: 47

00d194a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d194a4  0f867c000000            JBE 0x00d19526
00d194aa  55                      PUSH RBP
00d194ab  4889e5                  MOV RBP,RSP
00d194ae  4883ec18                SUB RSP,0x18
00d194b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d194b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d194bc  0f1f4000                NOP dword ptr [RAX]
00d194c0  e8fbdfffff              CALL 0x00d174c0
00d194c5  84c0                    TEST AL,AL
00d194c7  7542                    JNZ 0x00d1950b
00d194c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d194ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d194d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d194d7  488d1d248a3e00          LEA RBX,[0x1101f02]
00d194de  b913000000              MOV ECX,0x13
00d194e3  ffd2                    CALL RDX
00d194e5  84c9                    TEST CL,CL
00d194e7  741a                    JZ 0x00d19503
00d194e9  4885c0                  TEST RAX,RAX
00d194ec  7415                    JZ 0x00d19503
00d194ee  488d150b122200          LEA RDX,[0xf3a700]
00d194f5  4839d0                  CMP RAX,RDX
00d194f8  7519                    JNZ 0x00d19513
00d194fa  488b03                  MOV RAX,qword ptr [RBX]
00d194fd  4883c418                ADD RSP,0x18
00d19501  5d                      POP RBP
00d19502  c3                      RET
00d19503  31c0                    XOR EAX,EAX
00d19505  4883c418                ADD RSP,0x18
00d19509  5d                      POP RBP
00d1950a  c3                      RET
00d1950b  31c0                    XOR EAX,EAX
00d1950d  4883c418                ADD RSP,0x18
00d19511  5d                      POP RBP
00d19512  c3                      RET
00d19513  4889d3                  MOV RBX,RDX
00d19516  488d0d03b62500          LEA RCX,[0xf74b20]
00d1951d  0f1f00                  NOP dword ptr [RAX]
00d19520  e81b646fff              CALL 0x0040f940
00d19526  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1952b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19530  e8ab8875ff              CALL 0x00471de0
00d19535  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1953a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1953f  90                      NOP
00d19540  e95bffffff              JMP 0x00d194a0
