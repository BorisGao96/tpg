// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.HttpReqString
// function_id: FUNC-0xd19ce0
// entry: 0xd19ce0  body_end(excl): 0xd19d88
// instructions: 48

00d19ce0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19ce4  0f8681000000            JBE 0x00d19d6b
00d19cea  55                      PUSH RBP
00d19ceb  4889e5                  MOV RBP,RSP
00d19cee  4883ec18                SUB RSP,0x18
00d19cf2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19cf7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19cfc  0f1f4000                NOP dword ptr [RAX]
00d19d00  e8bbd7ffff              CALL 0x00d174c0
00d19d05  84c0                    TEST AL,AL
00d19d07  7548                    JNZ 0x00d19d51
00d19d09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19d0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19d12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19d17  488d1d21b93d00          LEA RBX,[0x10f563f]
00d19d1e  b908000000              MOV ECX,0x8
00d19d23  ffd2                    CALL RDX
00d19d25  84c9                    TEST CL,CL
00d19d27  741e                    JZ 0x00d19d47
00d19d29  4885c0                  TEST RAX,RAX
00d19d2c  7419                    JZ 0x00d19d47
00d19d2e  488d158b072200          LEA RDX,[0xf3a4c0]
00d19d35  4839d0                  CMP RAX,RDX
00d19d38  7521                    JNZ 0x00d19d5b
00d19d3a  488b03                  MOV RAX,qword ptr [RBX]
00d19d3d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d19d41  4883c418                ADD RSP,0x18
00d19d45  5d                      POP RBP
00d19d46  c3                      RET
00d19d47  31c0                    XOR EAX,EAX
00d19d49  31db                    XOR EBX,EBX
00d19d4b  4883c418                ADD RSP,0x18
00d19d4f  5d                      POP RBP
00d19d50  c3                      RET
00d19d51  31c0                    XOR EAX,EAX
00d19d53  31db                    XOR EBX,EBX
00d19d55  4883c418                ADD RSP,0x18
00d19d59  5d                      POP RBP
00d19d5a  c3                      RET
00d19d5b  4889d3                  MOV RBX,RDX
00d19d5e  488d0dbbad2500          LEA RCX,[0xf74b20]
00d19d65  e8d65b6fff              CALL 0x0040f940
00d19d6b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19d70  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19d75  e8668075ff              CALL 0x00471de0
00d19d7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19d7f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19d84  e957ffffff              JMP 0x00d19ce0
