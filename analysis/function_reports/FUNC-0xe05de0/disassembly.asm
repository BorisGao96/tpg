// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func6
// function_id: FUNC-0xe05de0
// entry: 0xe05de0  body_end(excl): 0xe05e3d
// instructions: 21

00e05de0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e05de4  7651                    JBE 0x00e05e37
00e05de6  55                      PUSH RBP
00e05de7  4889e5                  MOV RBP,RSP
00e05dea  4883ec28                SUB RSP,0x28
00e05dee  66440fd67c2420          MOVQ qword ptr [RSP + 0x20],XMM15
00e05df5  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05dfa  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e05dfe  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e05e02  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e05e06  488d1503acbb00          LEA RDX,[0x19c0a10]
00e05e0d  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e05e12  c644241f01              MOV byte ptr [RSP + 0x1f],0x1
00e05e17  e8a4100000              CALL 0x00e06ec0
00e05e1c  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05e21  e83a440200              CALL 0x00e2a260
00e05e26  4883c428                ADD RSP,0x28
00e05e2a  5d                      POP RBP
00e05e2b  c3                      RET
00e05e37  e804bf66ff              CALL 0x00471d40
00e05e3c  eba2                    JMP 0x00e05de0
