// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.RealOrgIdInt
// function_id: FUNC-0xd1aee0
// entry: 0xd1aee0  body_end(excl): 0xd1af84
// instructions: 47

00d1aee0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1aee4  0f867c000000            JBE 0x00d1af66
00d1aeea  55                      PUSH RBP
00d1aeeb  4889e5                  MOV RBP,RSP
00d1aeee  4883ec18                SUB RSP,0x18
00d1aef2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1aef7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1aefc  0f1f4000                NOP dword ptr [RAX]
00d1af00  e8bbc5ffff              CALL 0x00d174c0
00d1af05  84c0                    TEST AL,AL
00d1af07  7542                    JNZ 0x00d1af4b
00d1af09  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1af0e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1af12  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1af17  488d1d11ac3d00          LEA RBX,[0x10f5b2f]
00d1af1e  b908000000              MOV ECX,0x8
00d1af23  ffd2                    CALL RDX
00d1af25  84c9                    TEST CL,CL
00d1af27  741a                    JZ 0x00d1af43
00d1af29  4885c0                  TEST RAX,RAX
00d1af2c  7415                    JZ 0x00d1af43
00d1af2e  488d150bf72100          LEA RDX,[0xf3a640]
00d1af35  4839d0                  CMP RAX,RDX
00d1af38  7519                    JNZ 0x00d1af53
00d1af3a  488b03                  MOV RAX,qword ptr [RBX]
00d1af3d  4883c418                ADD RSP,0x18
00d1af41  5d                      POP RBP
00d1af42  c3                      RET
00d1af43  31c0                    XOR EAX,EAX
00d1af45  4883c418                ADD RSP,0x18
00d1af49  5d                      POP RBP
00d1af4a  c3                      RET
00d1af4b  31c0                    XOR EAX,EAX
00d1af4d  4883c418                ADD RSP,0x18
00d1af51  5d                      POP RBP
00d1af52  c3                      RET
00d1af53  4889d3                  MOV RBX,RDX
00d1af56  488d0dc39b2500          LEA RCX,[0xf74b20]
00d1af5d  0f1f00                  NOP dword ptr [RAX]
00d1af60  e8db496fff              CALL 0x0040f940
00d1af66  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1af6b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1af70  e86b6e75ff              CALL 0x00471de0
00d1af75  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1af7a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1af7f  90                      NOP
00d1af80  e95bffffff              JMP 0x00d1aee0
