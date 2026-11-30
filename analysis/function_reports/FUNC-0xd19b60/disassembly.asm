// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelIntervalCostInt
// function_id: FUNC-0xd19b60
// entry: 0xd19b60  body_end(excl): 0xd19c04
// instructions: 47

00d19b60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19b64  0f867c000000            JBE 0x00d19be6
00d19b6a  55                      PUSH RBP
00d19b6b  4889e5                  MOV RBP,RSP
00d19b6e  4883ec18                SUB RSP,0x18
00d19b72  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19b77  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19b7c  0f1f4000                NOP dword ptr [RAX]
00d19b80  e83bd9ffff              CALL 0x00d174c0
00d19b85  84c0                    TEST AL,AL
00d19b87  7542                    JNZ 0x00d19bcb
00d19b89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19b8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19b92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19b97  488d1dc78b3e00          LEA RBX,[0x1102765]
00d19b9e  b913000000              MOV ECX,0x13
00d19ba3  ffd2                    CALL RDX
00d19ba5  84c9                    TEST CL,CL
00d19ba7  741a                    JZ 0x00d19bc3
00d19ba9  4885c0                  TEST RAX,RAX
00d19bac  7415                    JZ 0x00d19bc3
00d19bae  488d154b0b2200          LEA RDX,[0xf3a700]
00d19bb5  4839d0                  CMP RAX,RDX
00d19bb8  7519                    JNZ 0x00d19bd3
00d19bba  488b03                  MOV RAX,qword ptr [RBX]
00d19bbd  4883c418                ADD RSP,0x18
00d19bc1  5d                      POP RBP
00d19bc2  c3                      RET
00d19bc3  31c0                    XOR EAX,EAX
00d19bc5  4883c418                ADD RSP,0x18
00d19bc9  5d                      POP RBP
00d19bca  c3                      RET
00d19bcb  31c0                    XOR EAX,EAX
00d19bcd  4883c418                ADD RSP,0x18
00d19bd1  5d                      POP RBP
00d19bd2  c3                      RET
00d19bd3  4889d3                  MOV RBX,RDX
00d19bd6  488d0d43af2500          LEA RCX,[0xf74b20]
00d19bdd  0f1f00                  NOP dword ptr [RAX]
00d19be0  e85b5d6fff              CALL 0x0040f940
00d19be6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19beb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19bf0  e8eb8175ff              CALL 0x00471de0
00d19bf5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19bfa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19bff  90                      NOP
00d19c00  e95bffffff              JMP 0x00d19b60
