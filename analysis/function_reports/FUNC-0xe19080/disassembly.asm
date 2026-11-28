// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getTraceFieldData
// function_id: FUNC-0xe19080
// entry: 0xe19080  body_end(excl): 0xe1910c
// instructions: 41

00e19080  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e19084  7655                    JBE 0x00e190db
00e19086  55                      PUSH RBP
00e19087  4889e5                  MOV RBP,RSP
00e1908a  4883ec18                SUB RSP,0x18
00e1908e  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e19093  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e19098  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e1909d  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e190a1  4889d8                  MOV RAX,RBX
00e190a4  4889cb                  MOV RBX,RCX
00e190a7  4889f9                  MOV RCX,RDI
00e190aa  ffd2                    CALL RDX
00e190ac  84c9                    TEST CL,CL
00e190ae  741b                    JZ 0x00e190cb
00e190b0  488d0d09141200          LEA RCX,[0xf3a4c0]
00e190b7  4839c8                  CMP RAX,RCX
00e190ba  7509                    JNZ 0x00e190c5
00e190bc  488b0b                  MOV RCX,qword ptr [RBX]
00e190bf  488b5308                MOV RDX,qword ptr [RBX + 0x8]
00e190c3  eb0a                    JMP 0x00e190cf
00e190c5  31d2                    XOR EDX,EDX
00e190c7  31c9                    XOR ECX,ECX
00e190c9  eb04                    JMP 0x00e190cf
00e190cb  31d2                    XOR EDX,EDX
00e190cd  31c9                    XOR ECX,ECX
00e190cf  4889c8                  MOV RAX,RCX
00e190d2  4889d3                  MOV RBX,RDX
00e190d5  4883c418                ADD RSP,0x18
00e190d9  5d                      POP RBP
00e190da  c3                      RET
00e190db  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e190e0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e190e5  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e190ea  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e190ef  e8ec8c65ff              CALL 0x00471de0
00e190f4  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e190f9  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e190fe  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e19103  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e19108  e973ffffff              JMP 0x00e19080
