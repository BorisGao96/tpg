// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getTraceFieldDataInt
// function_id: FUNC-0xe19120
// entry: 0xe19120  body_end(excl): 0xe191a4
// instructions: 39

00e19120  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e19124  764b                    JBE 0x00e19171
00e19126  55                      PUSH RBP
00e19127  4889e5                  MOV RBP,RSP
00e1912a  4883ec18                SUB RSP,0x18
00e1912e  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e19133  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e19138  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e1913d  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e19141  4889d8                  MOV RAX,RBX
00e19144  4889cb                  MOV RBX,RCX
00e19147  4889f9                  MOV RCX,RDI
00e1914a  ffd2                    CALL RDX
00e1914c  84c9                    TEST CL,CL
00e1914e  7416                    JZ 0x00e19166
00e19150  488d0de9141200          LEA RCX,[0xf3a640]
00e19157  4839c8                  CMP RAX,RCX
00e1915a  7506                    JNZ 0x00e19162
00e1915c  488b0b                  MOV RCX,qword ptr [RBX]
00e1915f  90                      NOP
00e19160  eb06                    JMP 0x00e19168
00e19162  31c9                    XOR ECX,ECX
00e19164  eb02                    JMP 0x00e19168
00e19166  31c9                    XOR ECX,ECX
00e19168  4889c8                  MOV RAX,RCX
00e1916b  4883c418                ADD RSP,0x18
00e1916f  5d                      POP RBP
00e19170  c3                      RET
00e19171  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e19176  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1917b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e19180  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e19185  e8568c65ff              CALL 0x00471de0
00e1918a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1918f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e19194  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e19199  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e1919e  6690                    NOP
00e191a0  e97bffffff              JMP 0x00e19120
