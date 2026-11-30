// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.AdmPreReportUsePidInt
// function_id: FUNC-0xd1a9a0
// entry: 0xd1a9a0  body_end(excl): 0xd1aa44
// instructions: 47

00d1a9a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a9a4  0f867c000000            JBE 0x00d1aa26
00d1a9aa  55                      PUSH RBP
00d1a9ab  4889e5                  MOV RBP,RSP
00d1a9ae  4883ec18                SUB RSP,0x18
00d1a9b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a9b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a9bc  0f1f4000                NOP dword ptr [RAX]
00d1a9c0  e8fbcaffff              CALL 0x00d174c0
00d1a9c5  84c0                    TEST AL,AL
00d1a9c7  7542                    JNZ 0x00d1aa0b
00d1a9c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a9ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a9d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a9d7  488d1dceb23e00          LEA RBX,[0x1105cac]
00d1a9de  b916000000              MOV ECX,0x16
00d1a9e3  ffd2                    CALL RDX
00d1a9e5  84c9                    TEST CL,CL
00d1a9e7  741a                    JZ 0x00d1aa03
00d1a9e9  4885c0                  TEST RAX,RAX
00d1a9ec  7415                    JZ 0x00d1aa03
00d1a9ee  488d154bfc2100          LEA RDX,[0xf3a640]
00d1a9f5  4839d0                  CMP RAX,RDX
00d1a9f8  7519                    JNZ 0x00d1aa13
00d1a9fa  488b03                  MOV RAX,qword ptr [RBX]
00d1a9fd  4883c418                ADD RSP,0x18
00d1aa01  5d                      POP RBP
00d1aa02  c3                      RET
00d1aa03  31c0                    XOR EAX,EAX
00d1aa05  4883c418                ADD RSP,0x18
00d1aa09  5d                      POP RBP
00d1aa0a  c3                      RET
00d1aa0b  31c0                    XOR EAX,EAX
00d1aa0d  4883c418                ADD RSP,0x18
00d1aa11  5d                      POP RBP
00d1aa12  c3                      RET
00d1aa13  4889d3                  MOV RBX,RDX
00d1aa16  488d0d03a12500          LEA RCX,[0xf74b20]
00d1aa1d  0f1f00                  NOP dword ptr [RAX]
00d1aa20  e81b4f6fff              CALL 0x0040f940
00d1aa26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1aa2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1aa30  e8ab7375ff              CALL 0x00471de0
00d1aa35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1aa3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1aa3f  90                      NOP
00d1aa40  e95bffffff              JMP 0x00d1a9a0
