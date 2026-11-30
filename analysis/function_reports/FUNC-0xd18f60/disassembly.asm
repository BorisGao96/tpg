// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchCostInt
// function_id: FUNC-0xd18f60
// entry: 0xd18f60  body_end(excl): 0xd19004
// instructions: 47

00d18f60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18f64  0f867c000000            JBE 0x00d18fe6
00d18f6a  55                      PUSH RBP
00d18f6b  4889e5                  MOV RBP,RSP
00d18f6e  4883ec18                SUB RSP,0x18
00d18f72  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18f77  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18f7c  0f1f4000                NOP dword ptr [RAX]
00d18f80  e83be5ffff              CALL 0x00d174c0
00d18f85  84c0                    TEST AL,AL
00d18f87  7542                    JNZ 0x00d18fcb
00d18f89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18f8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18f92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18f97  488d1d79e33e00          LEA RBX,[0x1107317]
00d18f9e  b917000000              MOV ECX,0x17
00d18fa3  ffd2                    CALL RDX
00d18fa5  84c9                    TEST CL,CL
00d18fa7  741a                    JZ 0x00d18fc3
00d18fa9  4885c0                  TEST RAX,RAX
00d18fac  7415                    JZ 0x00d18fc3
00d18fae  488d154b172200          LEA RDX,[0xf3a700]
00d18fb5  4839d0                  CMP RAX,RDX
00d18fb8  7519                    JNZ 0x00d18fd3
00d18fba  488b03                  MOV RAX,qword ptr [RBX]
00d18fbd  4883c418                ADD RSP,0x18
00d18fc1  5d                      POP RBP
00d18fc2  c3                      RET
00d18fc3  31c0                    XOR EAX,EAX
00d18fc5  4883c418                ADD RSP,0x18
00d18fc9  5d                      POP RBP
00d18fca  c3                      RET
00d18fcb  31c0                    XOR EAX,EAX
00d18fcd  4883c418                ADD RSP,0x18
00d18fd1  5d                      POP RBP
00d18fd2  c3                      RET
00d18fd3  4889d3                  MOV RBX,RDX
00d18fd6  488d0d43bb2500          LEA RCX,[0xf74b20]
00d18fdd  0f1f00                  NOP dword ptr [RAX]
00d18fe0  e85b696fff              CALL 0x0040f940
00d18fe6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18feb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18ff0  e8eb8d75ff              CALL 0x00471de0
00d18ff5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18ffa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18fff  90                      NOP
00d19000  e95bffffff              JMP 0x00d18f60
