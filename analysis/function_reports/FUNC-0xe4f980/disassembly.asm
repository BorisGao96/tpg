// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSR
// function_id: FUNC-0xe4f980
// entry: 0xe4f980  body_end(excl): 0xe4f9e1
// instructions: 26

00e4f980  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4f984  764a                    JBE 0x00e4f9d0
00e4f986  55                      PUSH RBP
00e4f987  4889e5                  MOV RBP,RSP
00e4f98a  4883ec10                SUB RSP,0x10
00e4f98e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4f993  488d05468d1800          LEA RAX,[0xfd86e0]
00e4f99a  e8e1295cff              CALL 0x00412380
00e4f99f  488d0d5a000000          LEA RCX,[0xe4fa00]
00e4f9a6  488908                  MOV qword ptr [RAX],RCX
00e4f9a9  833d309c440100          CMP dword ptr [0x022995e0],0x0
00e4f9b0  7507                    JNZ 0x00e4f9b9
00e4f9b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4f9b7  eb0d                    JMP 0x00e4f9c6
00e4f9b9  e8e24262ff              CALL 0x00473ca0
00e4f9be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4f9c3  49890b                  MOV qword ptr [R11],RCX
00e4f9c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4f9ca  4883c410                ADD RSP,0x10
00e4f9ce  5d                      POP RBP
00e4f9cf  c3                      RET
00e4f9d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4f9d5  e8062462ff              CALL 0x00471de0
00e4f9da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4f9df  90                      NOP
00e4f9e0  eb9e                    JMP 0x00e4f980
