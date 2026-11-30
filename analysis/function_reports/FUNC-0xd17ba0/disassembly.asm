// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.AppNameString
// function_id: FUNC-0xd17ba0
// entry: 0xd17ba0  body_end(excl): 0xd17c48
// instructions: 48

00d17ba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17ba4  0f8681000000            JBE 0x00d17c2b
00d17baa  55                      PUSH RBP
00d17bab  4889e5                  MOV RBP,RSP
00d17bae  4883ec18                SUB RSP,0x18
00d17bb2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17bb7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17bbc  0f1f4000                NOP dword ptr [RAX]
00d17bc0  e8fbf8ffff              CALL 0x00d174c0
00d17bc5  84c0                    TEST AL,AL
00d17bc7  7548                    JNZ 0x00d17c11
00d17bc9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17bce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17bd2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17bd7  488d1d69da3d00          LEA RBX,[0x10f5647]
00d17bde  b908000000              MOV ECX,0x8
00d17be3  ffd2                    CALL RDX
00d17be5  84c9                    TEST CL,CL
00d17be7  741e                    JZ 0x00d17c07
00d17be9  4885c0                  TEST RAX,RAX
00d17bec  7419                    JZ 0x00d17c07
00d17bee  488d15cb282200          LEA RDX,[0xf3a4c0]
00d17bf5  4839d0                  CMP RAX,RDX
00d17bf8  7521                    JNZ 0x00d17c1b
00d17bfa  488b03                  MOV RAX,qword ptr [RBX]
00d17bfd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17c01  4883c418                ADD RSP,0x18
00d17c05  5d                      POP RBP
00d17c06  c3                      RET
00d17c07  31c0                    XOR EAX,EAX
00d17c09  31db                    XOR EBX,EBX
00d17c0b  4883c418                ADD RSP,0x18
00d17c0f  5d                      POP RBP
00d17c10  c3                      RET
00d17c11  31c0                    XOR EAX,EAX
00d17c13  31db                    XOR EBX,EBX
00d17c15  4883c418                ADD RSP,0x18
00d17c19  5d                      POP RBP
00d17c1a  c3                      RET
00d17c1b  4889d3                  MOV RBX,RDX
00d17c1e  488d0dfbce2500          LEA RCX,[0xf74b20]
00d17c25  e8167d6fff              CALL 0x0040f940
00d17c2b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17c30  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17c35  e8a6a175ff              CALL 0x00471de0
00d17c3a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17c3f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17c44  e957ffffff              JMP 0x00d17ba0
