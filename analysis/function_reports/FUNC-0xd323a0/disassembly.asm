// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.normalizeSecurityAction
// function_id: FUNC-0xd323a0
// entry: 0xd323a0  body_end(excl): 0xd323dd
// instructions: 17

00d323a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d323a4  761d                    JBE 0x00d323c3
00d323a6  55                      PUSH RBP
00d323a7  4889e5                  MOV RBP,RSP
00d323aa  4883ec10                SUB RSP,0x10
00d323ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d323b3  e8c8237eff              CALL 0x00514780
00d323b8  e8c3087eff              CALL 0x00512c80
00d323bd  4883c410                ADD RSP,0x10
00d323c1  5d                      POP RBP
00d323c2  c3                      RET
00d323c3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d323c8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d323cd  e80efa73ff              CALL 0x00471de0
00d323d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d323d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d323dc  ebc2                    JMP 0x00d323a0
