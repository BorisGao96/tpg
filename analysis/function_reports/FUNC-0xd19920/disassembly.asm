// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.SensitiveInputCostInt
// function_id: FUNC-0xd19920
// entry: 0xd19920  body_end(excl): 0xd199c4
// instructions: 47

00d19920  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19924  0f867c000000            JBE 0x00d199a6
00d1992a  55                      PUSH RBP
00d1992b  4889e5                  MOV RBP,RSP
00d1992e  4883ec18                SUB RSP,0x18
00d19932  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19937  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1993c  0f1f4000                NOP dword ptr [RAX]
00d19940  e87bdbffff              CALL 0x00d174c0
00d19945  84c0                    TEST AL,AL
00d19947  7542                    JNZ 0x00d1998b
00d19949  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1994e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19952  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19957  488d1d42a33e00          LEA RBX,[0x1103ca0]
00d1995e  b914000000              MOV ECX,0x14
00d19963  ffd2                    CALL RDX
00d19965  84c9                    TEST CL,CL
00d19967  741a                    JZ 0x00d19983
00d19969  4885c0                  TEST RAX,RAX
00d1996c  7415                    JZ 0x00d19983
00d1996e  488d158b0d2200          LEA RDX,[0xf3a700]
00d19975  4839d0                  CMP RAX,RDX
00d19978  7519                    JNZ 0x00d19993
00d1997a  488b03                  MOV RAX,qword ptr [RBX]
00d1997d  4883c418                ADD RSP,0x18
00d19981  5d                      POP RBP
00d19982  c3                      RET
00d19983  31c0                    XOR EAX,EAX
00d19985  4883c418                ADD RSP,0x18
00d19989  5d                      POP RBP
00d1998a  c3                      RET
00d1998b  31c0                    XOR EAX,EAX
00d1998d  4883c418                ADD RSP,0x18
00d19991  5d                      POP RBP
00d19992  c3                      RET
00d19993  4889d3                  MOV RBX,RDX
00d19996  488d0d83b12500          LEA RCX,[0xf74b20]
00d1999d  0f1f00                  NOP dword ptr [RAX]
00d199a0  e89b5f6fff              CALL 0x0040f940
00d199a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d199ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d199b0  e82b8475ff              CALL 0x00471de0
00d199b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d199ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d199bf  90                      NOP
00d199c0  e95bffffff              JMP 0x00d19920
