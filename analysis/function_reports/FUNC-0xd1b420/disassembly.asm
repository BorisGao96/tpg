// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiQidString
// function_id: FUNC-0xd1b420
// entry: 0xd1b420  body_end(excl): 0xd1b4c8
// instructions: 48

00d1b420  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b424  0f8681000000            JBE 0x00d1b4ab
00d1b42a  55                      PUSH RBP
00d1b42b  4889e5                  MOV RBP,RSP
00d1b42e  4883ec18                SUB RSP,0x18
00d1b432  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b437  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b43c  0f1f4000                NOP dword ptr [RAX]
00d1b440  e87bc0ffff              CALL 0x00d174c0
00d1b445  84c0                    TEST AL,AL
00d1b447  7548                    JNZ 0x00d1b491
00d1b449  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b44e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b452  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b457  488d1dcecd3d00          LEA RBX,[0x10f822c]
00d1b45e  b90a000000              MOV ECX,0xa
00d1b463  ffd2                    CALL RDX
00d1b465  84c9                    TEST CL,CL
00d1b467  741e                    JZ 0x00d1b487
00d1b469  4885c0                  TEST RAX,RAX
00d1b46c  7419                    JZ 0x00d1b487
00d1b46e  488d154bf02100          LEA RDX,[0xf3a4c0]
00d1b475  4839d0                  CMP RAX,RDX
00d1b478  7521                    JNZ 0x00d1b49b
00d1b47a  488b03                  MOV RAX,qword ptr [RBX]
00d1b47d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b481  4883c418                ADD RSP,0x18
00d1b485  5d                      POP RBP
00d1b486  c3                      RET
00d1b487  31c0                    XOR EAX,EAX
00d1b489  31db                    XOR EBX,EBX
00d1b48b  4883c418                ADD RSP,0x18
00d1b48f  5d                      POP RBP
00d1b490  c3                      RET
00d1b491  31c0                    XOR EAX,EAX
00d1b493  31db                    XOR EBX,EBX
00d1b495  4883c418                ADD RSP,0x18
00d1b499  5d                      POP RBP
00d1b49a  c3                      RET
00d1b49b  4889d3                  MOV RBX,RDX
00d1b49e  488d0d7b962500          LEA RCX,[0xf74b20]
00d1b4a5  e896446fff              CALL 0x0040f940
00d1b4ab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b4b0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b4b5  e8266975ff              CALL 0x00471de0
00d1b4ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b4bf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b4c4  e957ffffff              JMP 0x00d1b420
