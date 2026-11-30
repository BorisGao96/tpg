// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsThirdRiskBool
// function_id: FUNC-0xd1a160
// entry: 0xd1a160  body_end(excl): 0xd1a204
// instructions: 47

00d1a160  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a164  0f867c000000            JBE 0x00d1a1e6
00d1a16a  55                      PUSH RBP
00d1a16b  4889e5                  MOV RBP,RSP
00d1a16e  4883ec18                SUB RSP,0x18
00d1a172  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a177  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a17c  0f1f4000                NOP dword ptr [RAX]
00d1a180  e83bd3ffff              CALL 0x00d174c0
00d1a185  84c0                    TEST AL,AL
00d1a187  7542                    JNZ 0x00d1a1cb
00d1a189  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a18e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a192  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a197  488d1d7ae03d00          LEA RBX,[0x10f8218]
00d1a19e  b90a000000              MOV ECX,0xa
00d1a1a3  ffd2                    CALL RDX
00d1a1a5  84c9                    TEST CL,CL
00d1a1a7  741a                    JZ 0x00d1a1c3
00d1a1a9  4885c0                  TEST RAX,RAX
00d1a1ac  7415                    JZ 0x00d1a1c3
00d1a1ae  488d154b032200          LEA RDX,[0xf3a500]
00d1a1b5  4839d0                  CMP RAX,RDX
00d1a1b8  7519                    JNZ 0x00d1a1d3
00d1a1ba  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a1bd  4883c418                ADD RSP,0x18
00d1a1c1  5d                      POP RBP
00d1a1c2  c3                      RET
00d1a1c3  31c0                    XOR EAX,EAX
00d1a1c5  4883c418                ADD RSP,0x18
00d1a1c9  5d                      POP RBP
00d1a1ca  c3                      RET
00d1a1cb  31c0                    XOR EAX,EAX
00d1a1cd  4883c418                ADD RSP,0x18
00d1a1d1  5d                      POP RBP
00d1a1d2  c3                      RET
00d1a1d3  4889d3                  MOV RBX,RDX
00d1a1d6  488d0d43a92500          LEA RCX,[0xf74b20]
00d1a1dd  0f1f00                  NOP dword ptr [RAX]
00d1a1e0  e85b576fff              CALL 0x0040f940
00d1a1e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a1eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a1f0  e8eb7b75ff              CALL 0x00471de0
00d1a1f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a1fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a1ff  90                      NOP
00d1a200  e95bffffff              JMP 0x00d1a160
