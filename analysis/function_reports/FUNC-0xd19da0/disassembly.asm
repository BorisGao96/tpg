// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.DstUrlString
// function_id: FUNC-0xd19da0
// entry: 0xd19da0  body_end(excl): 0xd19e48
// instructions: 48

00d19da0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19da4  0f8681000000            JBE 0x00d19e2b
00d19daa  55                      PUSH RBP
00d19dab  4889e5                  MOV RBP,RSP
00d19dae  4883ec18                SUB RSP,0x18
00d19db2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19db7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19dbc  0f1f4000                NOP dword ptr [RAX]
00d19dc0  e8fbd6ffff              CALL 0x00d174c0
00d19dc5  84c0                    TEST AL,AL
00d19dc7  7548                    JNZ 0x00d19e11
00d19dc9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19dce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19dd2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19dd7  488d1d53a43d00          LEA RBX,[0x10f4231]
00d19dde  b907000000              MOV ECX,0x7
00d19de3  ffd2                    CALL RDX
00d19de5  84c9                    TEST CL,CL
00d19de7  741e                    JZ 0x00d19e07
00d19de9  4885c0                  TEST RAX,RAX
00d19dec  7419                    JZ 0x00d19e07
00d19dee  488d15cb062200          LEA RDX,[0xf3a4c0]
00d19df5  4839d0                  CMP RAX,RDX
00d19df8  7521                    JNZ 0x00d19e1b
00d19dfa  488b03                  MOV RAX,qword ptr [RBX]
00d19dfd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d19e01  4883c418                ADD RSP,0x18
00d19e05  5d                      POP RBP
00d19e06  c3                      RET
00d19e07  31c0                    XOR EAX,EAX
00d19e09  31db                    XOR EBX,EBX
00d19e0b  4883c418                ADD RSP,0x18
00d19e0f  5d                      POP RBP
00d19e10  c3                      RET
00d19e11  31c0                    XOR EAX,EAX
00d19e13  31db                    XOR EBX,EBX
00d19e15  4883c418                ADD RSP,0x18
00d19e19  5d                      POP RBP
00d19e1a  c3                      RET
00d19e1b  4889d3                  MOV RBX,RDX
00d19e1e  488d0dfbac2500          LEA RCX,[0xf74b20]
00d19e25  e8165b6fff              CALL 0x0040f940
00d19e2b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19e30  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19e35  e8a67f75ff              CALL 0x00471de0
00d19e3a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19e3f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19e44  e957ffffff              JMP 0x00d19da0
