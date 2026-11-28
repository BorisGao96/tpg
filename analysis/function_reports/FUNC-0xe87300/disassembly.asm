// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessBrowser
// function_id: FUNC-0xe87300
// entry: 0xe87300  body_end(excl): 0xe87361
// instructions: 26

00e87300  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e87304  764a                    JBE 0x00e87350
00e87306  55                      PUSH RBP
00e87307  4889e5                  MOV RBP,RSP
00e8730a  4883ec10                SUB RSP,0x10
00e8730e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e87313  488d05c6131500          LEA RAX,[0xfd86e0]
00e8731a  e861b058ff              CALL 0x00412380
00e8731f  488d0d5a000000          LEA RCX,[0xe87380]
00e87326  488908                  MOV qword ptr [RAX],RCX
00e87329  833db022410100          CMP dword ptr [0x022995e0],0x0
00e87330  7507                    JNZ 0x00e87339
00e87332  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e87337  eb0d                    JMP 0x00e87346
00e87339  e862c95eff              CALL 0x00473ca0
00e8733e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e87343  49890b                  MOV qword ptr [R11],RCX
00e87346  48894808                MOV qword ptr [RAX + 0x8],RCX
00e8734a  4883c410                ADD RSP,0x10
00e8734e  5d                      POP RBP
00e8734f  c3                      RET
00e87350  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e87355  e886aa5eff              CALL 0x00471de0
00e8735a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8735f  90                      NOP
00e87360  eb9e                    JMP 0x00e87300
