// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.getTraceFieldData
// function_id: FUNC-0xe5b6a0
// entry: 0xe5b6a0  body_end(excl): 0xe5b72c
// instructions: 41

00e5b6a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5b6a4  7655                    JBE 0x00e5b6fb
00e5b6a6  55                      PUSH RBP
00e5b6a7  4889e5                  MOV RBP,RSP
00e5b6aa  4883ec18                SUB RSP,0x18
00e5b6ae  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e5b6b3  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e5b6b8  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e5b6bd  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e5b6c1  4889d8                  MOV RAX,RBX
00e5b6c4  4889cb                  MOV RBX,RCX
00e5b6c7  4889f9                  MOV RCX,RDI
00e5b6ca  ffd2                    CALL RDX
00e5b6cc  84c9                    TEST CL,CL
00e5b6ce  741b                    JZ 0x00e5b6eb
00e5b6d0  488d0de9ed0d00          LEA RCX,[0xf3a4c0]
00e5b6d7  4839c8                  CMP RAX,RCX
00e5b6da  7509                    JNZ 0x00e5b6e5
00e5b6dc  488b0b                  MOV RCX,qword ptr [RBX]
00e5b6df  488b5308                MOV RDX,qword ptr [RBX + 0x8]
00e5b6e3  eb0a                    JMP 0x00e5b6ef
00e5b6e5  31d2                    XOR EDX,EDX
00e5b6e7  31c9                    XOR ECX,ECX
00e5b6e9  eb04                    JMP 0x00e5b6ef
00e5b6eb  31d2                    XOR EDX,EDX
00e5b6ed  31c9                    XOR ECX,ECX
00e5b6ef  4889c8                  MOV RAX,RCX
00e5b6f2  4889d3                  MOV RBX,RDX
00e5b6f5  4883c418                ADD RSP,0x18
00e5b6f9  5d                      POP RBP
00e5b6fa  c3                      RET
00e5b6fb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5b700  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5b705  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5b70a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e5b70f  e8cc6661ff              CALL 0x00471de0
00e5b714  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5b719  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5b71e  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5b723  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e5b728  e973ffffff              JMP 0x00e5b6a0
