// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamSystemPromptTplParamString
// function_id: FUNC-0xd181c0
// entry: 0xd181c0  body_end(excl): 0xd18268
// instructions: 48

00d181c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d181c4  0f8681000000            JBE 0x00d1824b
00d181ca  55                      PUSH RBP
00d181cb  4889e5                  MOV RBP,RSP
00d181ce  4883ec18                SUB RSP,0x18
00d181d2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d181d7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d181dc  0f1f4000                NOP dword ptr [RAX]
00d181e0  e8dbf2ffff              CALL 0x00d174c0
00d181e5  84c0                    TEST AL,AL
00d181e7  7548                    JNZ 0x00d18231
00d181e9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d181ee  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d181f2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d181f7  488d1debf03e00          LEA RBX,[0x11072e9]
00d181fe  b917000000              MOV ECX,0x17
00d18203  ffd2                    CALL RDX
00d18205  84c9                    TEST CL,CL
00d18207  741e                    JZ 0x00d18227
00d18209  4885c0                  TEST RAX,RAX
00d1820c  7419                    JZ 0x00d18227
00d1820e  488d15ab222200          LEA RDX,[0xf3a4c0]
00d18215  4839d0                  CMP RAX,RDX
00d18218  7521                    JNZ 0x00d1823b
00d1821a  488b03                  MOV RAX,qword ptr [RBX]
00d1821d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d18221  4883c418                ADD RSP,0x18
00d18225  5d                      POP RBP
00d18226  c3                      RET
00d18227  31c0                    XOR EAX,EAX
00d18229  31db                    XOR EBX,EBX
00d1822b  4883c418                ADD RSP,0x18
00d1822f  5d                      POP RBP
00d18230  c3                      RET
00d18231  31c0                    XOR EAX,EAX
00d18233  31db                    XOR EBX,EBX
00d18235  4883c418                ADD RSP,0x18
00d18239  5d                      POP RBP
00d1823a  c3                      RET
00d1823b  4889d3                  MOV RBX,RDX
00d1823e  488d0ddbc82500          LEA RCX,[0xf74b20]
00d18245  e8f6766fff              CALL 0x0040f940
00d1824b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18250  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18255  e8869b75ff              CALL 0x00471de0
00d1825a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1825f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18264  e957ffffff              JMP 0x00d181c0
