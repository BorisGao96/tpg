// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.PromptOrgTokensInt
// function_id: FUNC-0xd1a820
// entry: 0xd1a820  body_end(excl): 0xd1a8c4
// instructions: 47

00d1a820  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1a824  0f867c000000            JBE 0x00d1a8a6
00d1a82a  55                      PUSH RBP
00d1a82b  4889e5                  MOV RBP,RSP
00d1a82e  4883ec18                SUB RSP,0x18
00d1a832  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1a837  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1a83c  0f1f4000                NOP dword ptr [RAX]
00d1a840  e87bccffff              CALL 0x00d174c0
00d1a845  84c0                    TEST AL,AL
00d1a847  7542                    JNZ 0x00d1a88b
00d1a849  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a84e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a852  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a857  488d1d8a533e00          LEA RBX,[0x10ffbe8]
00d1a85e  b911000000              MOV ECX,0x11
00d1a863  ffd2                    CALL RDX
00d1a865  84c9                    TEST CL,CL
00d1a867  741a                    JZ 0x00d1a883
00d1a869  4885c0                  TEST RAX,RAX
00d1a86c  7415                    JZ 0x00d1a883
00d1a86e  488d15cbfd2100          LEA RDX,[0xf3a640]
00d1a875  4839d0                  CMP RAX,RDX
00d1a878  7519                    JNZ 0x00d1a893
00d1a87a  488b03                  MOV RAX,qword ptr [RBX]
00d1a87d  4883c418                ADD RSP,0x18
00d1a881  5d                      POP RBP
00d1a882  c3                      RET
00d1a883  31c0                    XOR EAX,EAX
00d1a885  4883c418                ADD RSP,0x18
00d1a889  5d                      POP RBP
00d1a88a  c3                      RET
00d1a88b  31c0                    XOR EAX,EAX
00d1a88d  4883c418                ADD RSP,0x18
00d1a891  5d                      POP RBP
00d1a892  c3                      RET
00d1a893  4889d3                  MOV RBX,RDX
00d1a896  488d0d83a22500          LEA RCX,[0xf74b20]
00d1a89d  0f1f00                  NOP dword ptr [RAX]
00d1a8a0  e89b506fff              CALL 0x0040f940
00d1a8a6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a8ab  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a8b0  e82b7575ff              CALL 0x00471de0
00d1a8b5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a8ba  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a8bf  90                      NOP
00d1a8c0  e95bffffff              JMP 0x00d1a820
