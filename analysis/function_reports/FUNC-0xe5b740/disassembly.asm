// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.getTraceFieldDataInt
// function_id: FUNC-0xe5b740
// entry: 0xe5b740  body_end(excl): 0xe5b7c4
// instructions: 39

00e5b740  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5b744  764b                    JBE 0x00e5b791
00e5b746  55                      PUSH RBP
00e5b747  4889e5                  MOV RBP,RSP
00e5b74a  4883ec18                SUB RSP,0x18
00e5b74e  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e5b753  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e5b758  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e5b75d  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e5b761  4889d8                  MOV RAX,RBX
00e5b764  4889cb                  MOV RBX,RCX
00e5b767  4889f9                  MOV RCX,RDI
00e5b76a  ffd2                    CALL RDX
00e5b76c  84c9                    TEST CL,CL
00e5b76e  7416                    JZ 0x00e5b786
00e5b770  488d0dc9ee0d00          LEA RCX,[0xf3a640]
00e5b777  4839c8                  CMP RAX,RCX
00e5b77a  7506                    JNZ 0x00e5b782
00e5b77c  488b0b                  MOV RCX,qword ptr [RBX]
00e5b77f  90                      NOP
00e5b780  eb06                    JMP 0x00e5b788
00e5b782  31c9                    XOR ECX,ECX
00e5b784  eb02                    JMP 0x00e5b788
00e5b786  31c9                    XOR ECX,ECX
00e5b788  4889c8                  MOV RAX,RCX
00e5b78b  4883c418                ADD RSP,0x18
00e5b78f  5d                      POP RBP
00e5b790  c3                      RET
00e5b791  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5b796  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5b79b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5b7a0  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e5b7a5  e8366661ff              CALL 0x00471de0
00e5b7aa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5b7af  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5b7b4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5b7b9  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e5b7be  6690                    NOP
00e5b7c0  e97bffffff              JMP 0x00e5b740
