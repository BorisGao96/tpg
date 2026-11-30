// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiModelCostInt
// function_id: FUNC-0xd1b720
// entry: 0xd1b720  body_end(excl): 0xd1b7c4
// instructions: 47

00d1b720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b724  0f867c000000            JBE 0x00d1b7a6
00d1b72a  55                      PUSH RBP
00d1b72b  4889e5                  MOV RBP,RSP
00d1b72e  4883ec18                SUB RSP,0x18
00d1b732  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b737  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b73c  0f1f4000                NOP dword ptr [RAX]
00d1b740  e87bbdffff              CALL 0x00d174c0
00d1b745  84c0                    TEST AL,AL
00d1b747  7542                    JNZ 0x00d1b78b
00d1b749  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b74e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b752  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b757  488d1d9b443e00          LEA RBX,[0x10ffbf9]
00d1b75e  b911000000              MOV ECX,0x11
00d1b763  ffd2                    CALL RDX
00d1b765  84c9                    TEST CL,CL
00d1b767  741a                    JZ 0x00d1b783
00d1b769  4885c0                  TEST RAX,RAX
00d1b76c  7415                    JZ 0x00d1b783
00d1b76e  488d158bef2100          LEA RDX,[0xf3a700]
00d1b775  4839d0                  CMP RAX,RDX
00d1b778  7519                    JNZ 0x00d1b793
00d1b77a  488b03                  MOV RAX,qword ptr [RBX]
00d1b77d  4883c418                ADD RSP,0x18
00d1b781  5d                      POP RBP
00d1b782  c3                      RET
00d1b783  31c0                    XOR EAX,EAX
00d1b785  4883c418                ADD RSP,0x18
00d1b789  5d                      POP RBP
00d1b78a  c3                      RET
00d1b78b  31c0                    XOR EAX,EAX
00d1b78d  4883c418                ADD RSP,0x18
00d1b791  5d                      POP RBP
00d1b792  c3                      RET
00d1b793  4889d3                  MOV RBX,RDX
00d1b796  488d0d83932500          LEA RCX,[0xf74b20]
00d1b79d  0f1f00                  NOP dword ptr [RAX]
00d1b7a0  e89b416fff              CALL 0x0040f940
00d1b7a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b7ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b7b0  e82b6675ff              CALL 0x00471de0
00d1b7b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b7ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b7bf  90                      NOP
00d1b7c0  e95bffffff              JMP 0x00d1b720
