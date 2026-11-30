// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsSafeBool
// function_id: FUNC-0xd1a460
// entry: 0xd1a460  body_end(excl): 0xd1a504
// instructions: 47

00d1a460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a464  0f867c000000            JBE 0x00d1a4e6
00d1a46a  55                      PUSH RBP
00d1a46b  4889e5                  MOV RBP,RSP
00d1a46e  4883ec18                SUB RSP,0x18
00d1a472  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a477  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a47c  0f1f4000                NOP dword ptr [RAX]
00d1a480  e83bd0ffff              CALL 0x00d174c0
00d1a485  84c0                    TEST AL,AL
00d1a487  7542                    JNZ 0x00d1a4cb
00d1a489  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a48e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a492  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a497  488d1d9a9d3d00          LEA RBX,[0x10f4238]
00d1a49e  b907000000              MOV ECX,0x7
00d1a4a3  ffd2                    CALL RDX
00d1a4a5  84c9                    TEST CL,CL
00d1a4a7  741a                    JZ 0x00d1a4c3
00d1a4a9  4885c0                  TEST RAX,RAX
00d1a4ac  7415                    JZ 0x00d1a4c3
00d1a4ae  488d154b002200          LEA RDX,[0xf3a500]
00d1a4b5  4839d0                  CMP RAX,RDX
00d1a4b8  7519                    JNZ 0x00d1a4d3
00d1a4ba  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a4bd  4883c418                ADD RSP,0x18
00d1a4c1  5d                      POP RBP
00d1a4c2  c3                      RET
00d1a4c3  31c0                    XOR EAX,EAX
00d1a4c5  4883c418                ADD RSP,0x18
00d1a4c9  5d                      POP RBP
00d1a4ca  c3                      RET
00d1a4cb  31c0                    XOR EAX,EAX
00d1a4cd  4883c418                ADD RSP,0x18
00d1a4d1  5d                      POP RBP
00d1a4d2  c3                      RET
00d1a4d3  4889d3                  MOV RBX,RDX
00d1a4d6  488d0d43a62500          LEA RCX,[0xf74b20]
00d1a4dd  0f1f00                  NOP dword ptr [RAX]
00d1a4e0  e85b546fff              CALL 0x0040f940
00d1a4e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a4eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a4f0  e8eb7875ff              CALL 0x00471de0
00d1a4f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a4fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a4ff  90                      NOP
00d1a500  e95bffffff              JMP 0x00d1a460
