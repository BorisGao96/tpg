// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamUserString
// function_id: FUNC-0xd18420
// entry: 0xd18420  body_end(excl): 0xd184c8
// instructions: 48

00d18420  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18424  0f8681000000            JBE 0x00d184ab
00d1842a  55                      PUSH RBP
00d1842b  4889e5                  MOV RBP,RSP
00d1842e  4883ec18                SUB RSP,0x18
00d18432  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d18437  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1843c  0f1f4000                NOP dword ptr [RAX]
00d18440  e87bf0ffff              CALL 0x00d174c0
00d18445  84c0                    TEST AL,AL
00d18447  7548                    JNZ 0x00d18491
00d18449  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1844e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18452  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18457  488d1df5203d00          LEA RBX,[0x10ea553]
00d1845e  b904000000              MOV ECX,0x4
00d18463  ffd2                    CALL RDX
00d18465  84c9                    TEST CL,CL
00d18467  741e                    JZ 0x00d18487
00d18469  4885c0                  TEST RAX,RAX
00d1846c  7419                    JZ 0x00d18487
00d1846e  488d154b202200          LEA RDX,[0xf3a4c0]
00d18475  4839d0                  CMP RAX,RDX
00d18478  7521                    JNZ 0x00d1849b
00d1847a  488b03                  MOV RAX,qword ptr [RBX]
00d1847d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d18481  4883c418                ADD RSP,0x18
00d18485  5d                      POP RBP
00d18486  c3                      RET
00d18487  31c0                    XOR EAX,EAX
00d18489  31db                    XOR EBX,EBX
00d1848b  4883c418                ADD RSP,0x18
00d1848f  5d                      POP RBP
00d18490  c3                      RET
00d18491  31c0                    XOR EAX,EAX
00d18493  31db                    XOR EBX,EBX
00d18495  4883c418                ADD RSP,0x18
00d18499  5d                      POP RBP
00d1849a  c3                      RET
00d1849b  4889d3                  MOV RBX,RDX
00d1849e  488d0d7bc62500          LEA RCX,[0xf74b20]
00d184a5  e896746fff              CALL 0x0040f940
00d184ab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d184b0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d184b5  e8269975ff              CALL 0x00471de0
00d184ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d184bf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d184c4  e957ffffff              JMP 0x00d18420
