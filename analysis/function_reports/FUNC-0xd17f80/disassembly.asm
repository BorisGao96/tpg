// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamSystemPromptIdString
// function_id: FUNC-0xd17f80
// entry: 0xd17f80  body_end(excl): 0xd18028
// instructions: 48

00d17f80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17f84  0f8681000000            JBE 0x00d1800b
00d17f8a  55                      PUSH RBP
00d17f8b  4889e5                  MOV RBP,RSP
00d17f8e  4883ec18                SUB RSP,0x18
00d17f92  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17f97  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17f9c  0f1f4000                NOP dword ptr [RAX]
00d17fa0  e81bf5ffff              CALL 0x00d174c0
00d17fa5  84c0                    TEST AL,AL
00d17fa7  7548                    JNZ 0x00d17ff1
00d17fa9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17fae  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17fb2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17fb7  488d1d1a623e00          LEA RBX,[0x10fe1d8]
00d17fbe  b910000000              MOV ECX,0x10
00d17fc3  ffd2                    CALL RDX
00d17fc5  84c9                    TEST CL,CL
00d17fc7  741e                    JZ 0x00d17fe7
00d17fc9  4885c0                  TEST RAX,RAX
00d17fcc  7419                    JZ 0x00d17fe7
00d17fce  488d15eb242200          LEA RDX,[0xf3a4c0]
00d17fd5  4839d0                  CMP RAX,RDX
00d17fd8  7521                    JNZ 0x00d17ffb
00d17fda  488b03                  MOV RAX,qword ptr [RBX]
00d17fdd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17fe1  4883c418                ADD RSP,0x18
00d17fe5  5d                      POP RBP
00d17fe6  c3                      RET
00d17fe7  31c0                    XOR EAX,EAX
00d17fe9  31db                    XOR EBX,EBX
00d17feb  4883c418                ADD RSP,0x18
00d17fef  5d                      POP RBP
00d17ff0  c3                      RET
00d17ff1  31c0                    XOR EAX,EAX
00d17ff3  31db                    XOR EBX,EBX
00d17ff5  4883c418                ADD RSP,0x18
00d17ff9  5d                      POP RBP
00d17ffa  c3                      RET
00d17ffb  4889d3                  MOV RBX,RDX
00d17ffe  488d0d1bcb2500          LEA RCX,[0xf74b20]
00d18005  e836796fff              CALL 0x0040f940
00d1800b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18010  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18015  e8c69d75ff              CALL 0x00471de0
00d1801a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1801f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18024  e957ffffff              JMP 0x00d17f80
