// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CompletionReplyRstSourceString
// function_id: FUNC-0xd185a0
// entry: 0xd185a0  body_end(excl): 0xd18648
// instructions: 48

00d185a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d185a4  0f8681000000            JBE 0x00d1862b
00d185aa  55                      PUSH RBP
00d185ab  4889e5                  MOV RBP,RSP
00d185ae  4883ec18                SUB RSP,0x18
00d185b2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d185b7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d185bc  0f1f4000                NOP dword ptr [RAX]
00d185c0  e8fbeeffff              CALL 0x00d174c0
00d185c5  84c0                    TEST AL,AL
00d185c7  7548                    JNZ 0x00d18611
00d185c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d185ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d185d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d185d7  488d1d7a613e00          LEA RBX,[0x10fe758]
00d185de  b910000000              MOV ECX,0x10
00d185e3  ffd2                    CALL RDX
00d185e5  84c9                    TEST CL,CL
00d185e7  741e                    JZ 0x00d18607
00d185e9  4885c0                  TEST RAX,RAX
00d185ec  7419                    JZ 0x00d18607
00d185ee  488d15cb1e2200          LEA RDX,[0xf3a4c0]
00d185f5  4839d0                  CMP RAX,RDX
00d185f8  7521                    JNZ 0x00d1861b
00d185fa  488b03                  MOV RAX,qword ptr [RBX]
00d185fd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d18601  4883c418                ADD RSP,0x18
00d18605  5d                      POP RBP
00d18606  c3                      RET
00d18607  31c0                    XOR EAX,EAX
00d18609  31db                    XOR EBX,EBX
00d1860b  4883c418                ADD RSP,0x18
00d1860f  5d                      POP RBP
00d18610  c3                      RET
00d18611  31c0                    XOR EAX,EAX
00d18613  31db                    XOR EBX,EBX
00d18615  4883c418                ADD RSP,0x18
00d18619  5d                      POP RBP
00d1861a  c3                      RET
00d1861b  4889d3                  MOV RBX,RDX
00d1861e  488d0dfbc42500          LEA RCX,[0xf74b20]
00d18625  e816736fff              CALL 0x0040f940
00d1862b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18630  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18635  e8a69775ff              CALL 0x00471de0
00d1863a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1863f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18644  e957ffffff              JMP 0x00d185a0
