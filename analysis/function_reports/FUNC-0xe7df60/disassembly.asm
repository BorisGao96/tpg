// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSimpleDraw
// function_id: FUNC-0xe7df60
// entry: 0xe7df60  body_end(excl): 0xe7dfc1
// instructions: 26

00e7df60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7df64  764a                    JBE 0x00e7dfb0
00e7df66  55                      PUSH RBP
00e7df67  4889e5                  MOV RBP,RSP
00e7df6a  4883ec10                SUB RSP,0x10
00e7df6e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7df73  488d0566a71500          LEA RAX,[0xfd86e0]
00e7df7a  e8014459ff              CALL 0x00412380
00e7df7f  488d0d5a000000          LEA RCX,[0xe7dfe0]
00e7df86  488908                  MOV qword ptr [RAX],RCX
00e7df89  833d50b6410100          CMP dword ptr [0x022995e0],0x0
00e7df90  7507                    JNZ 0x00e7df99
00e7df92  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7df97  eb0d                    JMP 0x00e7dfa6
00e7df99  e8025d5fff              CALL 0x00473ca0
00e7df9e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7dfa3  49890b                  MOV qword ptr [R11],RCX
00e7dfa6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7dfaa  4883c410                ADD RSP,0x10
00e7dfae  5d                      POP RBP
00e7dfaf  c3                      RET
00e7dfb0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7dfb5  e8263e5fff              CALL 0x00471de0
00e7dfba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7dfbf  90                      NOP
00e7dfc0  eb9e                    JMP 0x00e7df60
