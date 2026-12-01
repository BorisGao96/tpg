// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::type:.eq.app/internal/web/service/chat_service/entity.SecurityTraceStruct
// function_id: FUNC-0xd32580
// entry: 0xd32580  body_end(excl): 0xd325d5
// instructions: 26

00d32580  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d32584  7635                    JBE 0x00d325bb
00d32586  55                      PUSH RBP
00d32587  4889e5                  MOV RBP,RSP
00d3258a  4883ec18                SUB RSP,0x18
00d3258e  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d32592  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d32596  751b                    JNZ 0x00d325b3
00d32598  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d3259c  0f1f4000                NOP dword ptr [RAX]
00d325a0  48395310                CMP qword ptr [RBX + 0x10],RDX
00d325a4  750d                    JNZ 0x00d325b3
00d325a6  488b1b                  MOV RBX,qword ptr [RBX]
00d325a9  488b00                  MOV RAX,qword ptr [RAX]
00d325ac  e8cf516dff              CALL 0x00407780
00d325b1  eb02                    JMP 0x00d325b5
00d325b3  31c0                    XOR EAX,EAX
00d325b5  4883c418                ADD RSP,0x18
00d325b9  5d                      POP RBP
00d325ba  c3                      RET
00d325bb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d325c0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d325c5  e816f873ff              CALL 0x00471de0
00d325ca  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d325cf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d325d4  ebaa                    JMP 0x00d32580
