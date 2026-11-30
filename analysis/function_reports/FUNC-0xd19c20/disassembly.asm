// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.HttpResString
// function_id: FUNC-0xd19c20
// entry: 0xd19c20  body_end(excl): 0xd19cc8
// instructions: 48

00d19c20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19c24  0f8681000000            JBE 0x00d19cab
00d19c2a  55                      PUSH RBP
00d19c2b  4889e5                  MOV RBP,RSP
00d19c2e  4883ec18                SUB RSP,0x18
00d19c32  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19c37  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19c3c  0f1f4000                NOP dword ptr [RAX]
00d19c40  e87bd8ffff              CALL 0x00d174c0
00d19c45  84c0                    TEST AL,AL
00d19c47  7548                    JNZ 0x00d19c91
00d19c49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19c4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19c52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19c57  488d1dc9be3d00          LEA RBX,[0x10f5b27]
00d19c5e  b908000000              MOV ECX,0x8
00d19c63  ffd2                    CALL RDX
00d19c65  84c9                    TEST CL,CL
00d19c67  741e                    JZ 0x00d19c87
00d19c69  4885c0                  TEST RAX,RAX
00d19c6c  7419                    JZ 0x00d19c87
00d19c6e  488d154b082200          LEA RDX,[0xf3a4c0]
00d19c75  4839d0                  CMP RAX,RDX
00d19c78  7521                    JNZ 0x00d19c9b
00d19c7a  488b03                  MOV RAX,qword ptr [RBX]
00d19c7d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d19c81  4883c418                ADD RSP,0x18
00d19c85  5d                      POP RBP
00d19c86  c3                      RET
00d19c87  31c0                    XOR EAX,EAX
00d19c89  31db                    XOR EBX,EBX
00d19c8b  4883c418                ADD RSP,0x18
00d19c8f  5d                      POP RBP
00d19c90  c3                      RET
00d19c91  31c0                    XOR EAX,EAX
00d19c93  31db                    XOR EBX,EBX
00d19c95  4883c418                ADD RSP,0x18
00d19c99  5d                      POP RBP
00d19c9a  c3                      RET
00d19c9b  4889d3                  MOV RBX,RDX
00d19c9e  488d0d7bae2500          LEA RCX,[0xf74b20]
00d19ca5  e8965c6fff              CALL 0x0040f940
00d19cab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19cb0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19cb5  e8268175ff              CALL 0x00471de0
00d19cba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19cbf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19cc4  e957ffffff              JMP 0x00d19c20
