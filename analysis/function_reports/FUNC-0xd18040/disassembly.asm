// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamUserPromptIdString
// function_id: FUNC-0xd18040
// entry: 0xd18040  body_end(excl): 0xd180e8
// instructions: 48

00d18040  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18044  0f8681000000            JBE 0x00d180cb
00d1804a  55                      PUSH RBP
00d1804b  4889e5                  MOV RBP,RSP
00d1804e  4883ec18                SUB RSP,0x18
00d18052  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18057  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1805c  0f1f4000                NOP dword ptr [RAX]
00d18060  e85bf4ffff              CALL 0x00d174c0
00d18065  84c0                    TEST AL,AL
00d18067  7548                    JNZ 0x00d180b1
00d18069  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1806e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18072  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18077  488d1d6f3d3e00          LEA RBX,[0x10fbded]
00d1807e  b90e000000              MOV ECX,0xe
00d18083  ffd2                    CALL RDX
00d18085  84c9                    TEST CL,CL
00d18087  741e                    JZ 0x00d180a7
00d18089  4885c0                  TEST RAX,RAX
00d1808c  7419                    JZ 0x00d180a7
00d1808e  488d152b242200          LEA RDX,[0xf3a4c0]
00d18095  4839d0                  CMP RAX,RDX
00d18098  7521                    JNZ 0x00d180bb
00d1809a  488b03                  MOV RAX,qword ptr [RBX]
00d1809d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d180a1  4883c418                ADD RSP,0x18
00d180a5  5d                      POP RBP
00d180a6  c3                      RET
00d180a7  31c0                    XOR EAX,EAX
00d180a9  31db                    XOR EBX,EBX
00d180ab  4883c418                ADD RSP,0x18
00d180af  5d                      POP RBP
00d180b0  c3                      RET
00d180b1  31c0                    XOR EAX,EAX
00d180b3  31db                    XOR EBX,EBX
00d180b5  4883c418                ADD RSP,0x18
00d180b9  5d                      POP RBP
00d180ba  c3                      RET
00d180bb  4889d3                  MOV RBX,RDX
00d180be  488d0d5bca2500          LEA RCX,[0xf74b20]
00d180c5  e876786fff              CALL 0x0040f940
00d180cb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d180d0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d180d5  e8069d75ff              CALL 0x00471de0
00d180da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d180df  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d180e4  e957ffffff              JMP 0x00d18040
