// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.LocationString
// function_id: FUNC-0xd17c60
// entry: 0xd17c60  body_end(excl): 0xd17d08
// instructions: 48

00d17c60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17c64  0f8681000000            JBE 0x00d17ceb
00d17c6a  55                      PUSH RBP
00d17c6b  4889e5                  MOV RBP,RSP
00d17c6e  4883ec18                SUB RSP,0x18
00d17c72  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17c77  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d17c7c  0f1f4000                NOP dword ptr [RAX]
00d17c80  e83bf8ffff              CALL 0x00d174c0
00d17c85  84c0                    TEST AL,AL
00d17c87  7548                    JNZ 0x00d17cd1
00d17c89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17c8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17c92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17c97  488d1dc1d73d00          LEA RBX,[0x10f545f]
00d17c9e  b908000000              MOV ECX,0x8
00d17ca3  ffd2                    CALL RDX
00d17ca5  84c9                    TEST CL,CL
00d17ca7  741e                    JZ 0x00d17cc7
00d17ca9  4885c0                  TEST RAX,RAX
00d17cac  7419                    JZ 0x00d17cc7
00d17cae  488d150b282200          LEA RDX,[0xf3a4c0]
00d17cb5  4839d0                  CMP RAX,RDX
00d17cb8  7521                    JNZ 0x00d17cdb
00d17cba  488b03                  MOV RAX,qword ptr [RBX]
00d17cbd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17cc1  4883c418                ADD RSP,0x18
00d17cc5  5d                      POP RBP
00d17cc6  c3                      RET
00d17cc7  31c0                    XOR EAX,EAX
00d17cc9  31db                    XOR EBX,EBX
00d17ccb  4883c418                ADD RSP,0x18
00d17ccf  5d                      POP RBP
00d17cd0  c3                      RET
00d17cd1  31c0                    XOR EAX,EAX
00d17cd3  31db                    XOR EBX,EBX
00d17cd5  4883c418                ADD RSP,0x18
00d17cd9  5d                      POP RBP
00d17cda  c3                      RET
00d17cdb  4889d3                  MOV RBX,RDX
00d17cde  488d0d3bce2500          LEA RCX,[0xf74b20]
00d17ce5  e8567c6fff              CALL 0x0040f940
00d17ceb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17cf0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17cf5  e8e6a075ff              CALL 0x00471de0
00d17cfa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d17cff  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17d04  e957ffffff              JMP 0x00d17c60
