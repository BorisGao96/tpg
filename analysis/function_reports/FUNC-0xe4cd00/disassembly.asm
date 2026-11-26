// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesPanoramaGen
// function_id: FUNC-0xe4cd00
// entry: 0xe4cd00  body_end(excl): 0xe4cd61
// instructions: 26

00e4cd00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4cd04  764a                    JBE 0x00e4cd50
00e4cd06  55                      PUSH RBP
00e4cd07  4889e5                  MOV RBP,RSP
00e4cd0a  4883ec10                SUB RSP,0x10
00e4cd0e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4cd13  488d05c6b91800          LEA RAX,[0xfd86e0]
00e4cd1a  e861565cff              CALL 0x00412380
00e4cd1f  488d0d5a000000          LEA RCX,[0xe4cd80]
00e4cd26  488908                  MOV qword ptr [RAX],RCX
00e4cd29  833db0c8440100          CMP dword ptr [0x022995e0],0x0
00e4cd30  7507                    JNZ 0x00e4cd39
00e4cd32  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4cd37  eb0d                    JMP 0x00e4cd46
00e4cd39  e8626f62ff              CALL 0x00473ca0
00e4cd3e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4cd43  49890b                  MOV qword ptr [R11],RCX
00e4cd46  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4cd4a  4883c410                ADD RSP,0x10
00e4cd4e  5d                      POP RBP
00e4cd4f  c3                      RET
00e4cd50  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4cd55  e8865062ff              CALL 0x00471de0
00e4cd5a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4cd5f  90                      NOP
00e4cd60  eb9e                    JMP 0x00e4cd00
