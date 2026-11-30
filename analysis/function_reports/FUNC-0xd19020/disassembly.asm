// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchIntentCostInt
// function_id: FUNC-0xd19020
// entry: 0xd19020  body_end(excl): 0xd190c4
// instructions: 47

00d19020  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19024  0f867c000000            JBE 0x00d190a6
00d1902a  55                      PUSH RBP
00d1902b  4889e5                  MOV RBP,RSP
00d1902e  4883ec18                SUB RSP,0x18
00d19032  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19037  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1903c  0f1f4000                NOP dword ptr [RAX]
00d19040  e87be4ffff              CALL 0x00d174c0
00d19045  84c0                    TEST AL,AL
00d19047  7542                    JNZ 0x00d1908b
00d19049  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1904e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19052  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19057  488d1d2f843f00          LEA RBX,[0x111148d]
00d1905e  b91e000000              MOV ECX,0x1e
00d19063  ffd2                    CALL RDX
00d19065  84c9                    TEST CL,CL
00d19067  741a                    JZ 0x00d19083
00d19069  4885c0                  TEST RAX,RAX
00d1906c  7415                    JZ 0x00d19083
00d1906e  488d158b162200          LEA RDX,[0xf3a700]
00d19075  4839d0                  CMP RAX,RDX
00d19078  7519                    JNZ 0x00d19093
00d1907a  488b03                  MOV RAX,qword ptr [RBX]
00d1907d  4883c418                ADD RSP,0x18
00d19081  5d                      POP RBP
00d19082  c3                      RET
00d19083  31c0                    XOR EAX,EAX
00d19085  4883c418                ADD RSP,0x18
00d19089  5d                      POP RBP
00d1908a  c3                      RET
00d1908b  31c0                    XOR EAX,EAX
00d1908d  4883c418                ADD RSP,0x18
00d19091  5d                      POP RBP
00d19092  c3                      RET
00d19093  4889d3                  MOV RBX,RDX
00d19096  488d0d83ba2500          LEA RCX,[0xf74b20]
00d1909d  0f1f00                  NOP dword ptr [RAX]
00d190a0  e89b686fff              CALL 0x0040f940
00d190a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d190ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d190b0  e82b8d75ff              CALL 0x00471de0
00d190b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d190ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d190bf  90                      NOP
00d190c0  e95bffffff              JMP 0x00d19020
