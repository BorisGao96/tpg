// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelCostInt
// function_id: FUNC-0xd19aa0
// entry: 0xd19aa0  body_end(excl): 0xd19b44
// instructions: 47

00d19aa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19aa4  0f867c000000            JBE 0x00d19b26
00d19aaa  55                      PUSH RBP
00d19aab  4889e5                  MOV RBP,RSP
00d19aae  4883ec18                SUB RSP,0x18
00d19ab2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19ab7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19abc  0f1f4000                NOP dword ptr [RAX]
00d19ac0  e8fbd9ffff              CALL 0x00d174c0
00d19ac5  84c0                    TEST AL,AL
00d19ac7  7542                    JNZ 0x00d19b0b
00d19ac9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19ace  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19ad2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19ad7  488d1d30e73d00          LEA RBX,[0x10f820e]
00d19ade  b90a000000              MOV ECX,0xa
00d19ae3  ffd2                    CALL RDX
00d19ae5  84c9                    TEST CL,CL
00d19ae7  741a                    JZ 0x00d19b03
00d19ae9  4885c0                  TEST RAX,RAX
00d19aec  7415                    JZ 0x00d19b03
00d19aee  488d150b0c2200          LEA RDX,[0xf3a700]
00d19af5  4839d0                  CMP RAX,RDX
00d19af8  7519                    JNZ 0x00d19b13
00d19afa  488b03                  MOV RAX,qword ptr [RBX]
00d19afd  4883c418                ADD RSP,0x18
00d19b01  5d                      POP RBP
00d19b02  c3                      RET
00d19b03  31c0                    XOR EAX,EAX
00d19b05  4883c418                ADD RSP,0x18
00d19b09  5d                      POP RBP
00d19b0a  c3                      RET
00d19b0b  31c0                    XOR EAX,EAX
00d19b0d  4883c418                ADD RSP,0x18
00d19b11  5d                      POP RBP
00d19b12  c3                      RET
00d19b13  4889d3                  MOV RBX,RDX
00d19b16  488d0d03b02500          LEA RCX,[0xf74b20]
00d19b1d  0f1f00                  NOP dword ptr [RAX]
00d19b20  e81b5e6fff              CALL 0x0040f940
00d19b26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19b2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19b30  e8ab8275ff              CALL 0x00471de0
00d19b35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19b3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19b3f  90                      NOP
00d19b40  e95bffffff              JMP 0x00d19aa0
