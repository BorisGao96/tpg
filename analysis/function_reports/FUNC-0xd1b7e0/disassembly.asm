// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiDoProcessCostInt
// function_id: FUNC-0xd1b7e0
// entry: 0xd1b7e0  body_end(excl): 0xd1b884
// instructions: 47

00d1b7e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b7e4  0f867c000000            JBE 0x00d1b866
00d1b7ea  55                      PUSH RBP
00d1b7eb  4889e5                  MOV RBP,RSP
00d1b7ee  4883ec18                SUB RSP,0x18
00d1b7f2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b7f7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b7fc  0f1f4000                NOP dword ptr [RAX]
00d1b800  e8bbbcffff              CALL 0x00d174c0
00d1b805  84c0                    TEST AL,AL
00d1b807  7542                    JNZ 0x00d1b84b
00d1b809  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b80e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b812  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b817  488d1d20983e00          LEA RBX,[0x110503e]
00d1b81e  b915000000              MOV ECX,0x15
00d1b823  ffd2                    CALL RDX
00d1b825  84c9                    TEST CL,CL
00d1b827  741a                    JZ 0x00d1b843
00d1b829  4885c0                  TEST RAX,RAX
00d1b82c  7415                    JZ 0x00d1b843
00d1b82e  488d15cbee2100          LEA RDX,[0xf3a700]
00d1b835  4839d0                  CMP RAX,RDX
00d1b838  7519                    JNZ 0x00d1b853
00d1b83a  488b03                  MOV RAX,qword ptr [RBX]
00d1b83d  4883c418                ADD RSP,0x18
00d1b841  5d                      POP RBP
00d1b842  c3                      RET
00d1b843  31c0                    XOR EAX,EAX
00d1b845  4883c418                ADD RSP,0x18
00d1b849  5d                      POP RBP
00d1b84a  c3                      RET
00d1b84b  31c0                    XOR EAX,EAX
00d1b84d  4883c418                ADD RSP,0x18
00d1b851  5d                      POP RBP
00d1b852  c3                      RET
00d1b853  4889d3                  MOV RBX,RDX
00d1b856  488d0dc3922500          LEA RCX,[0xf74b20]
00d1b85d  0f1f00                  NOP dword ptr [RAX]
00d1b860  e8db406fff              CALL 0x0040f940
00d1b866  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b86b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b870  e86b6575ff              CALL 0x00471de0
00d1b875  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b87a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b87f  90                      NOP
00d1b880  e95bffffff              JMP 0x00d1b7e0
