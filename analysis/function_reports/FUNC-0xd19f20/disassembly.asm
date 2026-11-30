// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsSafetyModelPromptOversizedBool
// function_id: FUNC-0xd19f20
// entry: 0xd19f20  body_end(excl): 0xd19fc4
// instructions: 47

00d19f20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19f24  0f867c000000            JBE 0x00d19fa6
00d19f2a  55                      PUSH RBP
00d19f2b  4889e5                  MOV RBP,RSP
00d19f2e  4883ec18                SUB RSP,0x18
00d19f32  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19f37  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19f3c  0f1f4000                NOP dword ptr [RAX]
00d19f40  e87bd5ffff              CALL 0x00d174c0
00d19f45  84c0                    TEST AL,AL
00d19f47  7542                    JNZ 0x00d19f8b
00d19f49  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19f4e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19f52  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19f57  488d1da7a03f00          LEA RBX,[0x1114005]
00d19f5e  b920000000              MOV ECX,0x20
00d19f63  ffd2                    CALL RDX
00d19f65  84c9                    TEST CL,CL
00d19f67  741a                    JZ 0x00d19f83
00d19f69  4885c0                  TEST RAX,RAX
00d19f6c  7415                    JZ 0x00d19f83
00d19f6e  488d158b052200          LEA RDX,[0xf3a500]
00d19f75  4839d0                  CMP RAX,RDX
00d19f78  7519                    JNZ 0x00d19f93
00d19f7a  0fb603                  MOVZX EAX,byte ptr [RBX]
00d19f7d  4883c418                ADD RSP,0x18
00d19f81  5d                      POP RBP
00d19f82  c3                      RET
00d19f83  31c0                    XOR EAX,EAX
00d19f85  4883c418                ADD RSP,0x18
00d19f89  5d                      POP RBP
00d19f8a  c3                      RET
00d19f8b  31c0                    XOR EAX,EAX
00d19f8d  4883c418                ADD RSP,0x18
00d19f91  5d                      POP RBP
00d19f92  c3                      RET
00d19f93  4889d3                  MOV RBX,RDX
00d19f96  488d0d83ab2500          LEA RCX,[0xf74b20]
00d19f9d  0f1f00                  NOP dword ptr [RAX]
00d19fa0  e89b596fff              CALL 0x0040f940
00d19fa6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19fab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19fb0  e82b7e75ff              CALL 0x00471de0
00d19fb5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19fba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19fbf  90                      NOP
00d19fc0  e95bffffff              JMP 0x00d19f20
