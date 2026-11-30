// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.InterfaceCostInt
// function_id: FUNC-0xd18ba0
// entry: 0xd18ba0  body_end(excl): 0xd18c44
// instructions: 47

00d18ba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18ba4  0f867c000000            JBE 0x00d18c26
00d18baa  55                      PUSH RBP
00d18bab  4889e5                  MOV RBP,RSP
00d18bae  4883ec18                SUB RSP,0x18
00d18bb2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18bb7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18bbc  0f1f4000                NOP dword ptr [RAX]
00d18bc0  e8fbe8ffff              CALL 0x00d174c0
00d18bc5  84c0                    TEST AL,AL
00d18bc7  7542                    JNZ 0x00d18c0b
00d18bc9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18bce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18bd2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18bd7  488d1d61363e00          LEA RBX,[0x10fc23f]
00d18bde  b90e000000              MOV ECX,0xe
00d18be3  ffd2                    CALL RDX
00d18be5  84c9                    TEST CL,CL
00d18be7  741a                    JZ 0x00d18c03
00d18be9  4885c0                  TEST RAX,RAX
00d18bec  7415                    JZ 0x00d18c03
00d18bee  488d150b1b2200          LEA RDX,[0xf3a700]
00d18bf5  4839d0                  CMP RAX,RDX
00d18bf8  7519                    JNZ 0x00d18c13
00d18bfa  488b03                  MOV RAX,qword ptr [RBX]
00d18bfd  4883c418                ADD RSP,0x18
00d18c01  5d                      POP RBP
00d18c02  c3                      RET
00d18c03  31c0                    XOR EAX,EAX
00d18c05  4883c418                ADD RSP,0x18
00d18c09  5d                      POP RBP
00d18c0a  c3                      RET
00d18c0b  31c0                    XOR EAX,EAX
00d18c0d  4883c418                ADD RSP,0x18
00d18c11  5d                      POP RBP
00d18c12  c3                      RET
00d18c13  4889d3                  MOV RBX,RDX
00d18c16  488d0d03bf2500          LEA RCX,[0xf74b20]
00d18c1d  0f1f00                  NOP dword ptr [RAX]
00d18c20  e81b6d6fff              CALL 0x0040f940
00d18c26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18c2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18c30  e8ab9175ff              CALL 0x00471de0
00d18c35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18c3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18c3f  90                      NOP
00d18c40  e95bffffff              JMP 0x00d18ba0
