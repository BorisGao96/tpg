// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.AdmQidInt
// function_id: FUNC-0xd1aa60
// entry: 0xd1aa60  body_end(excl): 0xd1ab04
// instructions: 47

00d1aa60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1aa64  0f867c000000            JBE 0x00d1aae6
00d1aa6a  55                      PUSH RBP
00d1aa6b  4889e5                  MOV RBP,RSP
00d1aa6e  4883ec18                SUB RSP,0x18
00d1aa72  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1aa77  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1aa7c  0f1f4000                NOP dword ptr [RAX]
00d1aa80  e83bcaffff              CALL 0x00d174c0
00d1aa85  84c0                    TEST AL,AL
00d1aa87  7542                    JNZ 0x00d1aacb
00d1aa89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1aa8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1aa92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1aa97  488d1d16f03c00          LEA RBX,[0x10e9ab4]
00d1aa9e  b903000000              MOV ECX,0x3
00d1aaa3  ffd2                    CALL RDX
00d1aaa5  84c9                    TEST CL,CL
00d1aaa7  741a                    JZ 0x00d1aac3
00d1aaa9  4885c0                  TEST RAX,RAX
00d1aaac  7415                    JZ 0x00d1aac3
00d1aaae  488d158bfb2100          LEA RDX,[0xf3a640]
00d1aab5  4839d0                  CMP RAX,RDX
00d1aab8  7519                    JNZ 0x00d1aad3
00d1aaba  488b03                  MOV RAX,qword ptr [RBX]
00d1aabd  4883c418                ADD RSP,0x18
00d1aac1  5d                      POP RBP
00d1aac2  c3                      RET
00d1aac3  31c0                    XOR EAX,EAX
00d1aac5  4883c418                ADD RSP,0x18
00d1aac9  5d                      POP RBP
00d1aaca  c3                      RET
00d1aacb  31c0                    XOR EAX,EAX
00d1aacd  4883c418                ADD RSP,0x18
00d1aad1  5d                      POP RBP
00d1aad2  c3                      RET
00d1aad3  4889d3                  MOV RBX,RDX
00d1aad6  488d0d43a02500          LEA RCX,[0xf74b20]
00d1aadd  0f1f00                  NOP dword ptr [RAX]
00d1aae0  e85b4e6fff              CALL 0x0040f940
00d1aae6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1aaeb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1aaf0  e8eb7275ff              CALL 0x00471de0
00d1aaf5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1aafa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1aaff  90                      NOP
00d1ab00  e95bffffff              JMP 0x00d1aa60
