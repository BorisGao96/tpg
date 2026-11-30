// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CompletionsParamNInt
// function_id: FUNC-0xd188a0
// entry: 0xd188a0  body_end(excl): 0xd18944
// instructions: 47

00d188a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d188a4  0f867c000000            JBE 0x00d18926
00d188aa  55                      PUSH RBP
00d188ab  4889e5                  MOV RBP,RSP
00d188ae  4883ec18                SUB RSP,0x18
00d188b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d188b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d188bc  0f1f4000                NOP dword ptr [RAX]
00d188c0  e8fbebffff              CALL 0x00d174c0
00d188c5  84c0                    TEST AL,AL
00d188c7  7542                    JNZ 0x00d1890b
00d188c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d188ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d188d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d188d7  488d1d4a963e00          LEA RBX,[0x1101f28]
00d188de  b913000000              MOV ECX,0x13
00d188e3  ffd2                    CALL RDX
00d188e5  84c9                    TEST CL,CL
00d188e7  741a                    JZ 0x00d18903
00d188e9  4885c0                  TEST RAX,RAX
00d188ec  7415                    JZ 0x00d18903
00d188ee  488d154b1d2200          LEA RDX,[0xf3a640]
00d188f5  4839d0                  CMP RAX,RDX
00d188f8  7519                    JNZ 0x00d18913
00d188fa  488b03                  MOV RAX,qword ptr [RBX]
00d188fd  4883c418                ADD RSP,0x18
00d18901  5d                      POP RBP
00d18902  c3                      RET
00d18903  31c0                    XOR EAX,EAX
00d18905  4883c418                ADD RSP,0x18
00d18909  5d                      POP RBP
00d1890a  c3                      RET
00d1890b  31c0                    XOR EAX,EAX
00d1890d  4883c418                ADD RSP,0x18
00d18911  5d                      POP RBP
00d18912  c3                      RET
00d18913  4889d3                  MOV RBX,RDX
00d18916  488d0d03c22500          LEA RCX,[0xf74b20]
00d1891d  0f1f00                  NOP dword ptr [RAX]
00d18920  e81b706fff              CALL 0x0040f940
00d18926  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1892b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18930  e8ab9475ff              CALL 0x00471de0
00d18935  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1893a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1893f  90                      NOP
00d18940  e95bffffff              JMP 0x00d188a0
