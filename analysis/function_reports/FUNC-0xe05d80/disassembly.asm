// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func7
// function_id: FUNC-0xe05d80
// entry: 0xe05d80  body_end(excl): 0xe05ddd
// instructions: 21

00e05d80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e05d84  7651                    JBE 0x00e05dd7
00e05d86  55                      PUSH RBP
00e05d87  4889e5                  MOV RBP,RSP
00e05d8a  4883ec28                SUB RSP,0x28
00e05d8e  66440fd67c2420          MOVQ qword ptr [RSP + 0x20],XMM15
00e05d95  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05d9a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e05d9e  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e05da2  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e05da6  488d156bacbb00          LEA RDX,[0x19c0a18]
00e05dad  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e05db2  c644241f01              MOV byte ptr [RSP + 0x1f],0x1
00e05db7  e804110000              CALL 0x00e06ec0
00e05dbc  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05dc1  e8ba450200              CALL 0x00e2a380
00e05dc6  4883c428                ADD RSP,0x28
00e05dca  5d                      POP RBP
00e05dcb  c3                      RET
00e05dd7  e864bf66ff              CALL 0x00471d40
00e05ddc  eba2                    JMP 0x00e05d80
