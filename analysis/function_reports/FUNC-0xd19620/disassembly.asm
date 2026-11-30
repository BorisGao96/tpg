// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelDispatchCostInt
// function_id: FUNC-0xd19620
// entry: 0xd19620  body_end(excl): 0xd196c4
// instructions: 47

00d19620  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19624  0f867c000000            JBE 0x00d196a6
00d1962a  55                      PUSH RBP
00d1962b  4889e5                  MOV RBP,RSP
00d1962e  4883ec18                SUB RSP,0x18
00d19632  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19637  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1963c  0f1f4000                NOP dword ptr [RAX]
00d19640  e87bdeffff              CALL 0x00d174c0
00d19645  84c0                    TEST AL,AL
00d19647  7542                    JNZ 0x00d1968b
00d19649  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1964e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19652  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19657  488d1d91883e00          LEA RBX,[0x1101eef]
00d1965e  b913000000              MOV ECX,0x13
00d19663  ffd2                    CALL RDX
00d19665  84c9                    TEST CL,CL
00d19667  741a                    JZ 0x00d19683
00d19669  4885c0                  TEST RAX,RAX
00d1966c  7415                    JZ 0x00d19683
00d1966e  488d158b102200          LEA RDX,[0xf3a700]
00d19675  4839d0                  CMP RAX,RDX
00d19678  7519                    JNZ 0x00d19693
00d1967a  488b03                  MOV RAX,qword ptr [RBX]
00d1967d  4883c418                ADD RSP,0x18
00d19681  5d                      POP RBP
00d19682  c3                      RET
00d19683  31c0                    XOR EAX,EAX
00d19685  4883c418                ADD RSP,0x18
00d19689  5d                      POP RBP
00d1968a  c3                      RET
00d1968b  31c0                    XOR EAX,EAX
00d1968d  4883c418                ADD RSP,0x18
00d19691  5d                      POP RBP
00d19692  c3                      RET
00d19693  4889d3                  MOV RBX,RDX
00d19696  488d0d83b42500          LEA RCX,[0xf74b20]
00d1969d  0f1f00                  NOP dword ptr [RAX]
00d196a0  e89b626fff              CALL 0x0040f940
00d196a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d196ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d196b0  e82b8775ff              CALL 0x00471de0
00d196b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d196ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d196bf  90                      NOP
00d196c0  e95bffffff              JMP 0x00d19620
