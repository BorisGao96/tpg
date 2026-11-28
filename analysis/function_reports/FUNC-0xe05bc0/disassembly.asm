// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func9
// function_id: FUNC-0xe05bc0
// entry: 0xe05bc0  body_end(excl): 0xe05c1d
// instructions: 21

00e05bc0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e05bc4  7651                    JBE 0x00e05c17
00e05bc6  55                      PUSH RBP
00e05bc7  4889e5                  MOV RBP,RSP
00e05bca  4883ec28                SUB RSP,0x28
00e05bce  66440fd67c2420          MOVQ qword ptr [RSP + 0x20],XMM15
00e05bd5  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05bda  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e05bde  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e05be2  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e05be6  488d153baebb00          LEA RDX,[0x19c0a28]
00e05bed  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e05bf2  c644241f01              MOV byte ptr [RSP + 0x1f],0x1
00e05bf7  e8c4120000              CALL 0x00e06ec0
00e05bfc  c644241f00              MOV byte ptr [RSP + 0x1f],0x0
00e05c01  e8ba490200              CALL 0x00e2a5c0
00e05c06  4883c428                ADD RSP,0x28
00e05c0a  5d                      POP RBP
00e05c0b  c3                      RET
00e05c17  e824c166ff              CALL 0x00471d40
00e05c1c  eba2                    JMP 0x00e05bc0
