// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Clear
// function_id: FUNC-0xd2f840
// entry: 0xd2f840  body_end(excl): 0xd2f881
// instructions: 18

00d2f840  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f844  762b                    JBE 0x00d2f871
00d2f846  55                      PUSH RBP
00d2f847  4889e5                  MOV RBP,RSP
00d2f84a  440f117808              MOVUPS xmmword ptr [RAX + 0x8],XMM15
00d2f84f  833d8a9d560100          CMP dword ptr [0x022995e0],0x0
00d2f856  7410                    JZ 0x00d2f868
00d2f858  488b08                  MOV RCX,qword ptr [RAX]
00d2f85b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2f860  e83b4474ff              CALL 0x00473ca0
00d2f865  49890b                  MOV qword ptr [R11],RCX
00d2f868  48c70000000000          MOV qword ptr [RAX],0x0
00d2f86f  5d                      POP RBP
00d2f870  c3                      RET
00d2f871  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f876  e8652574ff              CALL 0x00471de0
00d2f87b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f880  ebbe                    JMP 0x00d2f840
