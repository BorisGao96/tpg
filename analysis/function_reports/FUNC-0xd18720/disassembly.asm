// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelUsageFloat
// function_id: FUNC-0xd18720
// entry: 0xd18720  body_end(excl): 0xd187c4
// instructions: 46

00d18720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18724  0f867c000000            JBE 0x00d187a6
00d1872a  55                      PUSH RBP
00d1872b  4889e5                  MOV RBP,RSP
00d1872e  4883ec18                SUB RSP,0x18
00d18732  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18737  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1873c  0f1f4000                NOP dword ptr [RAX]
00d18740  e87bedffff              CALL 0x00d174c0
00d18745  84c0                    TEST AL,AL
00d18747  7544                    JNZ 0x00d1878d
00d18749  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1874e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18752  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18757  488d1d640b3e00          LEA RBX,[0x10f92c2]
00d1875e  b90b000000              MOV ECX,0xb
00d18763  ffd2                    CALL RDX
00d18765  84c9                    TEST CL,CL
00d18767  741b                    JZ 0x00d18784
00d18769  4885c0                  TEST RAX,RAX
00d1876c  7416                    JZ 0x00d18784
00d1876e  488d158b1e2200          LEA RDX,[0xf3a600]
00d18775  4839d0                  CMP RAX,RDX
00d18778  751c                    JNZ 0x00d18796
00d1877a  f20f1003                MOVSD XMM0,qword ptr [RBX]
00d1877e  4883c418                ADD RSP,0x18
00d18782  5d                      POP RBP
00d18783  c3                      RET
00d18784  0f57c0                  XORPS XMM0,XMM0
00d18787  4883c418                ADD RSP,0x18
00d1878b  5d                      POP RBP
00d1878c  c3                      RET
00d1878d  0f57c0                  XORPS XMM0,XMM0
00d18790  4883c418                ADD RSP,0x18
00d18794  5d                      POP RBP
00d18795  c3                      RET
00d18796  4889d3                  MOV RBX,RDX
00d18799  488d0d80c32500          LEA RCX,[0xf74b20]
00d187a0  e89b716fff              CALL 0x0040f940
00d187a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d187ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d187b0  e82b9675ff              CALL 0x00471de0
00d187b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d187ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d187bf  90                      NOP
00d187c0  e95bffffff              JMP 0x00d18720
