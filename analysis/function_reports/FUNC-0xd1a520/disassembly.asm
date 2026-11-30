// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PromptTokensInt
// function_id: FUNC-0xd1a520
// entry: 0xd1a520  body_end(excl): 0xd1a5c4
// instructions: 47

00d1a520  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a524  0f867c000000            JBE 0x00d1a5a6
00d1a52a  55                      PUSH RBP
00d1a52b  4889e5                  MOV RBP,RSP
00d1a52e  4883ec18                SUB RSP,0x18
00d1a532  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a537  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a53c  0f1f4000                NOP dword ptr [RAX]
00d1a540  e87bcfffff              CALL 0x00d174c0
00d1a545  84c0                    TEST AL,AL
00d1a547  7542                    JNZ 0x00d1a58b
00d1a549  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a54e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a552  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a557  488d1d78093e00          LEA RBX,[0x10faed6]
00d1a55e  b90d000000              MOV ECX,0xd
00d1a563  ffd2                    CALL RDX
00d1a565  84c9                    TEST CL,CL
00d1a567  741a                    JZ 0x00d1a583
00d1a569  4885c0                  TEST RAX,RAX
00d1a56c  7415                    JZ 0x00d1a583
00d1a56e  488d15cb002200          LEA RDX,[0xf3a640]
00d1a575  4839d0                  CMP RAX,RDX
00d1a578  7519                    JNZ 0x00d1a593
00d1a57a  488b03                  MOV RAX,qword ptr [RBX]
00d1a57d  4883c418                ADD RSP,0x18
00d1a581  5d                      POP RBP
00d1a582  c3                      RET
00d1a583  31c0                    XOR EAX,EAX
00d1a585  4883c418                ADD RSP,0x18
00d1a589  5d                      POP RBP
00d1a58a  c3                      RET
00d1a58b  31c0                    XOR EAX,EAX
00d1a58d  4883c418                ADD RSP,0x18
00d1a591  5d                      POP RBP
00d1a592  c3                      RET
00d1a593  4889d3                  MOV RBX,RDX
00d1a596  488d0d83a52500          LEA RCX,[0xf74b20]
00d1a59d  0f1f00                  NOP dword ptr [RAX]
00d1a5a0  e89b536fff              CALL 0x0040f940
00d1a5a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a5ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a5b0  e82b7875ff              CALL 0x00471de0
00d1a5b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a5ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a5bf  90                      NOP
00d1a5c0  e95bffffff              JMP 0x00d1a520
