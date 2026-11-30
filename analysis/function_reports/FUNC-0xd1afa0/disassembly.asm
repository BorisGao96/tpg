// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ApiKeyNameString
// function_id: FUNC-0xd1afa0
// entry: 0xd1afa0  body_end(excl): 0xd1b048
// instructions: 48

00d1afa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1afa4  0f8681000000            JBE 0x00d1b02b
00d1afaa  55                      PUSH RBP
00d1afab  4889e5                  MOV RBP,RSP
00d1afae  4883ec18                SUB RSP,0x18
00d1afb2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1afb7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1afbc  0f1f4000                NOP dword ptr [RAX]
00d1afc0  e8fbc4ffff              CALL 0x00d174c0
00d1afc5  84c0                    TEST AL,AL
00d1afc7  7548                    JNZ 0x00d1b011
00d1afc9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1afce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1afd2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1afd7  488d1d6ff33d00          LEA RBX,[0x10fa34d]
00d1afde  b90c000000              MOV ECX,0xc
00d1afe3  ffd2                    CALL RDX
00d1afe5  84c9                    TEST CL,CL
00d1afe7  741e                    JZ 0x00d1b007
00d1afe9  4885c0                  TEST RAX,RAX
00d1afec  7419                    JZ 0x00d1b007
00d1afee  488d15cbf42100          LEA RDX,[0xf3a4c0]
00d1aff5  4839d0                  CMP RAX,RDX
00d1aff8  7521                    JNZ 0x00d1b01b
00d1affa  488b03                  MOV RAX,qword ptr [RBX]
00d1affd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b001  4883c418                ADD RSP,0x18
00d1b005  5d                      POP RBP
00d1b006  c3                      RET
00d1b007  31c0                    XOR EAX,EAX
00d1b009  31db                    XOR EBX,EBX
00d1b00b  4883c418                ADD RSP,0x18
00d1b00f  5d                      POP RBP
00d1b010  c3                      RET
00d1b011  31c0                    XOR EAX,EAX
00d1b013  31db                    XOR EBX,EBX
00d1b015  4883c418                ADD RSP,0x18
00d1b019  5d                      POP RBP
00d1b01a  c3                      RET
00d1b01b  4889d3                  MOV RBX,RDX
00d1b01e  488d0dfb9a2500          LEA RCX,[0xf74b20]
00d1b025  e816496fff              CALL 0x0040f940
00d1b02b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b030  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b035  e8a66d75ff              CALL 0x00471de0
00d1b03a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b03f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b044  e957ffffff              JMP 0x00d1afa0
