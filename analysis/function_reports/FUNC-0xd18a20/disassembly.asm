// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.InitTime
// function_id: FUNC-0xd18a20
// entry: 0xd18a20  body_end(excl): 0xd18ad3
// instructions: 49

00d18a20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18a24  0f868a000000            JBE 0x00d18ab4
00d18a2a  55                      PUSH RBP
00d18a2b  4889e5                  MOV RBP,RSP
00d18a2e  4883ec18                SUB RSP,0x18
00d18a32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18a37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18a3c  0f1f4000                NOP dword ptr [RAX]
00d18a40  e87beaffff              CALL 0x00d174c0
00d18a45  84c0                    TEST AL,AL
00d18a47  7550                    JNZ 0x00d18a99
00d18a49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d18a4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18a52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18a57  488d1d4cdf3d00          LEA RBX,[0x10f69aa]
00d18a5e  b909000000              MOV ECX,0x9
00d18a63  ffd2                    CALL RDX
00d18a65  84c9                    TEST CL,CL
00d18a67  7425                    JZ 0x00d18a8e
00d18a69  4885c0                  TEST RAX,RAX
00d18a6c  7420                    JZ 0x00d18a8e
00d18a6e  488d152bf23a00          LEA RDX,[0x10c7ca0]
00d18a75  4839d0                  CMP RAX,RDX
00d18a78  752a                    JNZ 0x00d18aa4
00d18a7a  488b03                  MOV RAX,qword ptr [RBX]
00d18a7d  488b5308                MOV RDX,qword ptr [RBX + 0x8]
00d18a81  488b4b10                MOV RCX,qword ptr [RBX + 0x10]
00d18a85  4889d3                  MOV RBX,RDX
00d18a88  4883c418                ADD RSP,0x18
00d18a8c  5d                      POP RBP
00d18a8d  c3                      RET
00d18a8e  e86df87bff              CALL 0x004d8300
00d18a93  4883c418                ADD RSP,0x18
00d18a97  5d                      POP RBP
00d18a98  c3                      RET
00d18a99  e862f87bff              CALL 0x004d8300
00d18a9e  4883c418                ADD RSP,0x18
00d18aa2  5d                      POP RBP
00d18aa3  c3                      RET
00d18aa4  4889d3                  MOV RBX,RDX
00d18aa7  488d0d72c02500          LEA RCX,[0xf74b20]
00d18aae  e88d6e6fff              CALL 0x0040f940
00d18ab4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18ab9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18abe  6690                    NOP
00d18ac0  e81b9375ff              CALL 0x00471de0
00d18ac5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d18aca  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18acf  e94cffffff              JMP 0x00d18a20
