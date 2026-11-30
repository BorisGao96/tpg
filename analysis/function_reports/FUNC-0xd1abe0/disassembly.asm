// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.AisgApiKeyString
// function_id: FUNC-0xd1abe0
// entry: 0xd1abe0  body_end(excl): 0xd1ac88
// instructions: 48

00d1abe0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1abe4  0f8681000000            JBE 0x00d1ac6b
00d1abea  55                      PUSH RBP
00d1abeb  4889e5                  MOV RBP,RSP
00d1abee  4883ec18                SUB RSP,0x18
00d1abf2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1abf7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1abfc  0f1f4000                NOP dword ptr [RAX]
00d1ac00  e8bbc8ffff              CALL 0x00d174c0
00d1ac05  84c0                    TEST AL,AL
00d1ac07  7548                    JNZ 0x00d1ac51
00d1ac09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1ac0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1ac12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1ac17  488d1da7f13d00          LEA RBX,[0x10f9dc5]
00d1ac1e  b90c000000              MOV ECX,0xc
00d1ac23  ffd2                    CALL RDX
00d1ac25  84c9                    TEST CL,CL
00d1ac27  741e                    JZ 0x00d1ac47
00d1ac29  4885c0                  TEST RAX,RAX
00d1ac2c  7419                    JZ 0x00d1ac47
00d1ac2e  488d158bf82100          LEA RDX,[0xf3a4c0]
00d1ac35  4839d0                  CMP RAX,RDX
00d1ac38  7521                    JNZ 0x00d1ac5b
00d1ac3a  488b03                  MOV RAX,qword ptr [RBX]
00d1ac3d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1ac41  4883c418                ADD RSP,0x18
00d1ac45  5d                      POP RBP
00d1ac46  c3                      RET
00d1ac47  31c0                    XOR EAX,EAX
00d1ac49  31db                    XOR EBX,EBX
00d1ac4b  4883c418                ADD RSP,0x18
00d1ac4f  5d                      POP RBP
00d1ac50  c3                      RET
00d1ac51  31c0                    XOR EAX,EAX
00d1ac53  31db                    XOR EBX,EBX
00d1ac55  4883c418                ADD RSP,0x18
00d1ac59  5d                      POP RBP
00d1ac5a  c3                      RET
00d1ac5b  4889d3                  MOV RBX,RDX
00d1ac5e  488d0dbb9e2500          LEA RCX,[0xf74b20]
00d1ac65  e8d64c6fff              CALL 0x0040f940
00d1ac6b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1ac70  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1ac75  e8667175ff              CALL 0x00471de0
00d1ac7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1ac7f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1ac84  e957ffffff              JMP 0x00d1abe0
