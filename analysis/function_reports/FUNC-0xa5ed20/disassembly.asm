// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Expire
// function_id: FUNC-0xa5ed20
// entry: 0xa5ed20  body_end(excl): 0xa5ed9a
// instructions: 31

00a5ed20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5ed24  7641                    JBE 0x00a5ed67
00a5ed26  55                      PUSH RBP
00a5ed27  4889e5                  MOV RBP,RSP
00a5ed2a  4883ec40                SUB RSP,0x40
00a5ed2e  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00a5ed33  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5ed37  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5ed3b  4889ce                  MOV RSI,RCX
00a5ed3e  4989f8                  MOV R8,RDI
00a5ed41  4531c9                  XOR R9D,R9D
00a5ed44  4531d2                  XOR R10D,R10D
00a5ed47  488d0d72a08301          LEA RCX,[0x2298dc0]
00a5ed4e  4889df                  MOV RDI,RBX
00a5ed51  488d1d701b0a01          LEA RBX,[0x1b008c8]
00a5ed58  e863d2f1ff              CALL 0x0097bfc0
00a5ed5d  0fb64048                MOVZX EAX,byte ptr [RAX + 0x48]
00a5ed61  4883c440                ADD RSP,0x40
00a5ed65  5d                      POP RBP
00a5ed66  c3                      RET
00a5ed67  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5ed6c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5ed71  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5ed76  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5ed7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00a5ed80  e85b30a1ff              CALL 0x00471de0
00a5ed85  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5ed8a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5ed8f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5ed94  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5ed99  eb85                    JMP 0x00a5ed20
