// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PathString
// function_id: FUNC-0xd178a0
// entry: 0xd178a0  body_end(excl): 0xd17948
// instructions: 48

00d178a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d178a4  0f8681000000            JBE 0x00d1792b
00d178aa  55                      PUSH RBP
00d178ab  4889e5                  MOV RBP,RSP
00d178ae  4883ec18                SUB RSP,0x18
00d178b2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d178b7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d178bc  0f1f4000                NOP dword ptr [RAX]
00d178c0  e8fbfbffff              CALL 0x00d174c0
00d178c5  84c0                    TEST AL,AL
00d178c7  7548                    JNZ 0x00d17911
00d178c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d178ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d178d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d178d7  488d1d41263d00          LEA RBX,[0x10e9f1f]
00d178de  b904000000              MOV ECX,0x4
00d178e3  ffd2                    CALL RDX
00d178e5  84c9                    TEST CL,CL
00d178e7  741e                    JZ 0x00d17907
00d178e9  4885c0                  TEST RAX,RAX
00d178ec  7419                    JZ 0x00d17907
00d178ee  488d15cb2b2200          LEA RDX,[0xf3a4c0]
00d178f5  4839d0                  CMP RAX,RDX
00d178f8  7521                    JNZ 0x00d1791b
00d178fa  488b03                  MOV RAX,qword ptr [RBX]
00d178fd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17901  4883c418                ADD RSP,0x18
00d17905  5d                      POP RBP
00d17906  c3                      RET
00d17907  31c0                    XOR EAX,EAX
00d17909  31db                    XOR EBX,EBX
00d1790b  4883c418                ADD RSP,0x18
00d1790f  5d                      POP RBP
00d17910  c3                      RET
00d17911  31c0                    XOR EAX,EAX
00d17913  31db                    XOR EBX,EBX
00d17915  4883c418                ADD RSP,0x18
00d17919  5d                      POP RBP
00d1791a  c3                      RET
00d1791b  4889d3                  MOV RBX,RDX
00d1791e  488d0dfbd12500          LEA RCX,[0xf74b20]
00d17925  e816806fff              CALL 0x0040f940
00d1792b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17930  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17935  e8a6a475ff              CALL 0x00471de0
00d1793a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1793f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17944  e957ffffff              JMP 0x00d178a0
