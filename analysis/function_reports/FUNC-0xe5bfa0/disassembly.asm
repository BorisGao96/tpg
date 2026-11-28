// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelDispatch
// function_id: FUNC-0xe5bfa0
// entry: 0xe5bfa0  body_end(excl): 0xe5c001
// instructions: 26

00e5bfa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5bfa4  764a                    JBE 0x00e5bff0
00e5bfa6  55                      PUSH RBP
00e5bfa7  4889e5                  MOV RBP,RSP
00e5bfaa  4883ec10                SUB RSP,0x10
00e5bfae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5bfb3  488d0526c71700          LEA RAX,[0xfd86e0]
00e5bfba  e8c1635bff              CALL 0x00412380
00e5bfbf  488d0d5a000000          LEA RCX,[0xe5c020]
00e5bfc6  488908                  MOV qword ptr [RAX],RCX
00e5bfc9  833d10d6430100          CMP dword ptr [0x022995e0],0x0
00e5bfd0  7507                    JNZ 0x00e5bfd9
00e5bfd2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5bfd7  eb0d                    JMP 0x00e5bfe6
00e5bfd9  e8c27c61ff              CALL 0x00473ca0
00e5bfde  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5bfe3  49890b                  MOV qword ptr [R11],RCX
00e5bfe6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5bfea  4883c410                ADD RSP,0x10
00e5bfee  5d                      POP RBP
00e5bfef  c3                      RET
00e5bff0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5bff5  e8e65d61ff              CALL 0x00471de0
00e5bffa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5bfff  90                      NOP
00e5c000  eb9e                    JMP 0x00e5bfa0
