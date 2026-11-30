// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ApiKeyActionString
// function_id: FUNC-0xd1b060
// entry: 0xd1b060  body_end(excl): 0xd1b108
// instructions: 48

00d1b060  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b064  0f8681000000            JBE 0x00d1b0eb
00d1b06a  55                      PUSH RBP
00d1b06b  4889e5                  MOV RBP,RSP
00d1b06e  4883ec18                SUB RSP,0x18
00d1b072  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b077  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b07c  0f1f4000                NOP dword ptr [RAX]
00d1b080  e83bc4ffff              CALL 0x00d174c0
00d1b085  84c0                    TEST AL,AL
00d1b087  7548                    JNZ 0x00d1b0d1
00d1b089  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b08e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b092  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b097  488d1daf113e00          LEA RBX,[0x10fc24d]
00d1b09e  b90e000000              MOV ECX,0xe
00d1b0a3  ffd2                    CALL RDX
00d1b0a5  84c9                    TEST CL,CL
00d1b0a7  741e                    JZ 0x00d1b0c7
00d1b0a9  4885c0                  TEST RAX,RAX
00d1b0ac  7419                    JZ 0x00d1b0c7
00d1b0ae  488d150bf42100          LEA RDX,[0xf3a4c0]
00d1b0b5  4839d0                  CMP RAX,RDX
00d1b0b8  7521                    JNZ 0x00d1b0db
00d1b0ba  488b03                  MOV RAX,qword ptr [RBX]
00d1b0bd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b0c1  4883c418                ADD RSP,0x18
00d1b0c5  5d                      POP RBP
00d1b0c6  c3                      RET
00d1b0c7  31c0                    XOR EAX,EAX
00d1b0c9  31db                    XOR EBX,EBX
00d1b0cb  4883c418                ADD RSP,0x18
00d1b0cf  5d                      POP RBP
00d1b0d0  c3                      RET
00d1b0d1  31c0                    XOR EAX,EAX
00d1b0d3  31db                    XOR EBX,EBX
00d1b0d5  4883c418                ADD RSP,0x18
00d1b0d9  5d                      POP RBP
00d1b0da  c3                      RET
00d1b0db  4889d3                  MOV RBX,RDX
00d1b0de  488d0d3b9a2500          LEA RCX,[0xf74b20]
00d1b0e5  e856486fff              CALL 0x0040f940
00d1b0eb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b0f0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b0f5  e8e66c75ff              CALL 0x00471de0
00d1b0fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b0ff  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b104  e957ffffff              JMP 0x00d1b060
