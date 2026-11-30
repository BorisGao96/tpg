// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ResponseDatasetsInfoString
// function_id: FUNC-0xd17ec0
// entry: 0xd17ec0  body_end(excl): 0xd17f68
// instructions: 48

00d17ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17ec4  0f8681000000            JBE 0x00d17f4b
00d17eca  55                      PUSH RBP
00d17ecb  4889e5                  MOV RBP,RSP
00d17ece  4883ec18                SUB RSP,0x18
00d17ed2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17ed7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17edc  0f1f4000                NOP dword ptr [RAX]
00d17ee0  e8dbf5ffff              CALL 0x00d174c0
00d17ee5  84c0                    TEST AL,AL
00d17ee7  7548                    JNZ 0x00d17f31
00d17ee9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17eee  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17ef2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17ef7  488d1db1d73d00          LEA RBX,[0x10f56af]
00d17efe  b908000000              MOV ECX,0x8
00d17f03  ffd2                    CALL RDX
00d17f05  84c9                    TEST CL,CL
00d17f07  741e                    JZ 0x00d17f27
00d17f09  4885c0                  TEST RAX,RAX
00d17f0c  7419                    JZ 0x00d17f27
00d17f0e  488d15ab252200          LEA RDX,[0xf3a4c0]
00d17f15  4839d0                  CMP RAX,RDX
00d17f18  7521                    JNZ 0x00d17f3b
00d17f1a  488b03                  MOV RAX,qword ptr [RBX]
00d17f1d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17f21  4883c418                ADD RSP,0x18
00d17f25  5d                      POP RBP
00d17f26  c3                      RET
00d17f27  31c0                    XOR EAX,EAX
00d17f29  31db                    XOR EBX,EBX
00d17f2b  4883c418                ADD RSP,0x18
00d17f2f  5d                      POP RBP
00d17f30  c3                      RET
00d17f31  31c0                    XOR EAX,EAX
00d17f33  31db                    XOR EBX,EBX
00d17f35  4883c418                ADD RSP,0x18
00d17f39  5d                      POP RBP
00d17f3a  c3                      RET
00d17f3b  4889d3                  MOV RBX,RDX
00d17f3e  488d0ddbcb2500          LEA RCX,[0xf74b20]
00d17f45  e8f6796fff              CALL 0x0040f940
00d17f4b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17f50  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17f55  e8869e75ff              CALL 0x00471de0
00d17f5a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17f5f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17f64  e957ffffff              JMP 0x00d17ec0
