// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamUserPromptTplParamString
// function_id: FUNC-0xd18280
// entry: 0xd18280  body_end(excl): 0xd18328
// instructions: 48

00d18280  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18284  0f8681000000            JBE 0x00d1830b
00d1828a  55                      PUSH RBP
00d1828b  4889e5                  MOV RBP,RSP
00d1828e  4883ec18                SUB RSP,0x18
00d18292  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18297  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1829c  0f1f4000                NOP dword ptr [RAX]
00d182a0  e81bf2ffff              CALL 0x00d174c0
00d182a5  84c0                    TEST AL,AL
00d182a7  7548                    JNZ 0x00d182f1
00d182a9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d182ae  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d182b2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d182b7  488d1d01c83e00          LEA RBX,[0x1104abf]
00d182be  b915000000              MOV ECX,0x15
00d182c3  ffd2                    CALL RDX
00d182c5  84c9                    TEST CL,CL
00d182c7  741e                    JZ 0x00d182e7
00d182c9  4885c0                  TEST RAX,RAX
00d182cc  7419                    JZ 0x00d182e7
00d182ce  488d15eb212200          LEA RDX,[0xf3a4c0]
00d182d5  4839d0                  CMP RAX,RDX
00d182d8  7521                    JNZ 0x00d182fb
00d182da  488b03                  MOV RAX,qword ptr [RBX]
00d182dd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d182e1  4883c418                ADD RSP,0x18
00d182e5  5d                      POP RBP
00d182e6  c3                      RET
00d182e7  31c0                    XOR EAX,EAX
00d182e9  31db                    XOR EBX,EBX
00d182eb  4883c418                ADD RSP,0x18
00d182ef  5d                      POP RBP
00d182f0  c3                      RET
00d182f1  31c0                    XOR EAX,EAX
00d182f3  31db                    XOR EBX,EBX
00d182f5  4883c418                ADD RSP,0x18
00d182f9  5d                      POP RBP
00d182fa  c3                      RET
00d182fb  4889d3                  MOV RBX,RDX
00d182fe  488d0d1bc82500          LEA RCX,[0xf74b20]
00d18305  e836766fff              CALL 0x0040f940
00d1830b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18310  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18315  e8c69a75ff              CALL 0x00471de0
00d1831a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1831f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18324  e957ffffff              JMP 0x00d18280
