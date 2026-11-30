// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).TryPublish
// function_id: FUNC-0xd31040
// entry: 0xd31040  body_end(excl): 0xd310e9
// instructions: 46

00d31040  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31044  7672                    JBE 0x00d310b8
00d31046  55                      PUSH RBP
00d31047  4889e5                  MOV RBP,RSP
00d3104a  4883ec38                SUB RSP,0x38
00d3104e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d31053  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d31058  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3105d  0f1f00                  NOP dword ptr [RAX]
00d31060  e89b000000              CALL 0x00d31100
00d31065  4885c0                  TEST RAX,RAX
00d31068  7446                    JZ 0x00d310b0
00d3106a  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3106e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d31073  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d31078  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d3107d  0f1f00                  NOP dword ptr [RAX]
00d31080  e8fb010000              CALL 0x00d31280
00d31085  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d3108a  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d3108f  488d5c2430              LEA RBX,[RSP + 0x30]
00d31094  e887aa6dff              CALL 0x0040bb20
00d31099  84c0                    TEST AL,AL
00d3109b  740b                    JZ 0x00d310a8
00d3109d  b801000000              MOV EAX,0x1
00d310a2  4883c438                ADD RSP,0x38
00d310a6  5d                      POP RBP
00d310a7  c3                      RET
00d310a8  31c0                    XOR EAX,EAX
00d310aa  4883c438                ADD RSP,0x38
00d310ae  5d                      POP RBP
00d310af  c3                      RET
00d310b0  31c0                    XOR EAX,EAX
00d310b2  4883c438                ADD RSP,0x38
00d310b6  5d                      POP RBP
00d310b7  c3                      RET
00d310b8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d310bd  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d310c2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d310c7  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d310cc  e80f0d74ff              CALL 0x00471de0
00d310d1  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d310d6  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d310db  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d310e0  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d310e5  e956ffffff              JMP 0x00d31040
