// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiTextSensiCostInt
// function_id: FUNC-0xd1b5a0
// entry: 0xd1b5a0  body_end(excl): 0xd1b644
// instructions: 47

00d1b5a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b5a4  0f867c000000            JBE 0x00d1b626
00d1b5aa  55                      PUSH RBP
00d1b5ab  4889e5                  MOV RBP,RSP
00d1b5ae  4883ec18                SUB RSP,0x18
00d1b5b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b5b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b5bc  0f1f4000                NOP dword ptr [RAX]
00d1b5c0  e8fbbeffff              CALL 0x00d174c0
00d1b5c5  84c0                    TEST AL,AL
00d1b5c7  7542                    JNZ 0x00d1b60b
00d1b5c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b5ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b5d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b5d7  488d1db6ae3e00          LEA RBX,[0x1106494]
00d1b5de  b916000000              MOV ECX,0x16
00d1b5e3  ffd2                    CALL RDX
00d1b5e5  84c9                    TEST CL,CL
00d1b5e7  741a                    JZ 0x00d1b603
00d1b5e9  4885c0                  TEST RAX,RAX
00d1b5ec  7415                    JZ 0x00d1b603
00d1b5ee  488d150bf12100          LEA RDX,[0xf3a700]
00d1b5f5  4839d0                  CMP RAX,RDX
00d1b5f8  7519                    JNZ 0x00d1b613
00d1b5fa  488b03                  MOV RAX,qword ptr [RBX]
00d1b5fd  4883c418                ADD RSP,0x18
00d1b601  5d                      POP RBP
00d1b602  c3                      RET
00d1b603  31c0                    XOR EAX,EAX
00d1b605  4883c418                ADD RSP,0x18
00d1b609  5d                      POP RBP
00d1b60a  c3                      RET
00d1b60b  31c0                    XOR EAX,EAX
00d1b60d  4883c418                ADD RSP,0x18
00d1b611  5d                      POP RBP
00d1b612  c3                      RET
00d1b613  4889d3                  MOV RBX,RDX
00d1b616  488d0d03952500          LEA RCX,[0xf74b20]
00d1b61d  0f1f00                  NOP dword ptr [RAX]
00d1b620  e81b436fff              CALL 0x0040f940
00d1b626  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b62b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b630  e8ab6775ff              CALL 0x00471de0
00d1b635  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b63a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b63f  90                      NOP
00d1b640  e95bffffff              JMP 0x00d1b5a0
