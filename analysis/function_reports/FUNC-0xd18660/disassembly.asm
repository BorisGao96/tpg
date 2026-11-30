// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.DemoteLevelInt
// function_id: FUNC-0xd18660
// entry: 0xd18660  body_end(excl): 0xd18704
// instructions: 47

00d18660  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d18664  0f867c000000            JBE 0x00d186e6
00d1866a  55                      PUSH RBP
00d1866b  4889e5                  MOV RBP,RSP
00d1866e  4883ec18                SUB RSP,0x18
00d18672  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d18677  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1867c  0f1f4000                NOP dword ptr [RAX]
00d18680  e83beeffff              CALL 0x00d174c0
00d18685  84c0                    TEST AL,AL
00d18687  7542                    JNZ 0x00d186cb
00d18689  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1868e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18692  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18697  488d1d971c3e00          LEA RBX,[0x10fa335]
00d1869e  b90c000000              MOV ECX,0xc
00d186a3  ffd2                    CALL RDX
00d186a5  84c9                    TEST CL,CL
00d186a7  741a                    JZ 0x00d186c3
00d186a9  4885c0                  TEST RAX,RAX
00d186ac  7415                    JZ 0x00d186c3
00d186ae  488d158b1f2200          LEA RDX,[0xf3a640]
00d186b5  4839d0                  CMP RAX,RDX
00d186b8  7519                    JNZ 0x00d186d3
00d186ba  488b03                  MOV RAX,qword ptr [RBX]
00d186bd  4883c418                ADD RSP,0x18
00d186c1  5d                      POP RBP
00d186c2  c3                      RET
00d186c3  31c0                    XOR EAX,EAX
00d186c5  4883c418                ADD RSP,0x18
00d186c9  5d                      POP RBP
00d186ca  c3                      RET
00d186cb  31c0                    XOR EAX,EAX
00d186cd  4883c418                ADD RSP,0x18
00d186d1  5d                      POP RBP
00d186d2  c3                      RET
00d186d3  4889d3                  MOV RBX,RDX
00d186d6  488d0d43c42500          LEA RCX,[0xf74b20]
00d186dd  0f1f00                  NOP dword ptr [RAX]
00d186e0  e85b726fff              CALL 0x0040f940
00d186e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d186eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d186f0  e8eb9675ff              CALL 0x00471de0
00d186f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d186fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d186ff  90                      NOP
00d18700  e95bffffff              JMP 0x00d18660
