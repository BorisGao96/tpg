// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchAndRetrievalCostInt
// function_id: FUNC-0xd19320
// entry: 0xd19320  body_end(excl): 0xd193c4
// instructions: 47

00d19320  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19324  0f867c000000            JBE 0x00d193a6
00d1932a  55                      PUSH RBP
00d1932b  4889e5                  MOV RBP,RSP
00d1932e  4883ec18                SUB RSP,0x18
00d19332  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19337  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1933c  0f1f4000                NOP dword ptr [RAX]
00d19340  e87be1ffff              CALL 0x00d174c0
00d19345  84c0                    TEST AL,AL
00d19347  7542                    JNZ 0x00d1938b
00d19349  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1934e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19352  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19357  488d1d711f4000          LEA RBX,[0x111b2cf]
00d1935e  b925000000              MOV ECX,0x25
00d19363  ffd2                    CALL RDX
00d19365  84c9                    TEST CL,CL
00d19367  741a                    JZ 0x00d19383
00d19369  4885c0                  TEST RAX,RAX
00d1936c  7415                    JZ 0x00d19383
00d1936e  488d158b132200          LEA RDX,[0xf3a700]
00d19375  4839d0                  CMP RAX,RDX
00d19378  7519                    JNZ 0x00d19393
00d1937a  488b03                  MOV RAX,qword ptr [RBX]
00d1937d  4883c418                ADD RSP,0x18
00d19381  5d                      POP RBP
00d19382  c3                      RET
00d19383  31c0                    XOR EAX,EAX
00d19385  4883c418                ADD RSP,0x18
00d19389  5d                      POP RBP
00d1938a  c3                      RET
00d1938b  31c0                    XOR EAX,EAX
00d1938d  4883c418                ADD RSP,0x18
00d19391  5d                      POP RBP
00d19392  c3                      RET
00d19393  4889d3                  MOV RBX,RDX
00d19396  488d0d83b72500          LEA RCX,[0xf74b20]
00d1939d  0f1f00                  NOP dword ptr [RAX]
00d193a0  e89b656fff              CALL 0x0040f940
00d193a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d193ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d193b0  e82b8a75ff              CALL 0x00471de0
00d193b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d193ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d193bf  90                      NOP
00d193c0  e95bffffff              JMP 0x00d19320
