// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ApiKeyShortString
// function_id: FUNC-0xd1ad60
// entry: 0xd1ad60  body_end(excl): 0xd1ae18
// instructions: 53

00d1ad60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1ad64  0f8691000000            JBE 0x00d1adfb
00d1ad6a  55                      PUSH RBP
00d1ad6b  4889e5                  MOV RBP,RSP
00d1ad6e  4883ec18                SUB RSP,0x18
00d1ad72  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1ad77  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1ad7c  0f1f4000                NOP dword ptr [RAX]
00d1ad80  e83bc7ffff              CALL 0x00d174c0
00d1ad85  84c0                    TEST AL,AL
00d1ad87  7558                    JNZ 0x00d1ade1
00d1ad89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1ad8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1ad92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1ad97  488d1d458f3d00          LEA RBX,[0x10f3ce3]
00d1ad9e  b907000000              MOV ECX,0x7
00d1ada3  ffd2                    CALL RDX
00d1ada5  84c9                    TEST CL,CL
00d1ada7  742e                    JZ 0x00d1add7
00d1ada9  4885c0                  TEST RAX,RAX
00d1adac  7429                    JZ 0x00d1add7
00d1adae  488d150bf72100          LEA RDX,[0xf3a4c0]
00d1adb5  4839d0                  CMP RAX,RDX
00d1adb8  7531                    JNZ 0x00d1adeb
00d1adba  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d1adbe  6690                    NOP
00d1adc0  4883f910                CMP RCX,0x10
00d1adc4  7e05                    JLE 0x00d1adcb
00d1adc6  b910000000              MOV ECX,0x10
00d1adcb  488b03                  MOV RAX,qword ptr [RBX]
00d1adce  4889cb                  MOV RBX,RCX
00d1add1  4883c418                ADD RSP,0x18
00d1add5  5d                      POP RBP
00d1add6  c3                      RET
00d1add7  31c0                    XOR EAX,EAX
00d1add9  31db                    XOR EBX,EBX
00d1addb  4883c418                ADD RSP,0x18
00d1addf  5d                      POP RBP
00d1ade0  c3                      RET
00d1ade1  31c0                    XOR EAX,EAX
00d1ade3  31db                    XOR EBX,EBX
00d1ade5  4883c418                ADD RSP,0x18
00d1ade9  5d                      POP RBP
00d1adea  c3                      RET
00d1adeb  4889d3                  MOV RBX,RDX
00d1adee  488d0d2b9d2500          LEA RCX,[0xf74b20]
00d1adf5  e8464b6fff              CALL 0x0040f940
00d1adfb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1ae00  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1ae05  e8d66f75ff              CALL 0x00471de0
00d1ae0a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1ae0f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1ae14  e947ffffff              JMP 0x00d1ad60
