// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelRedirectForEvaluate
// function_id: FUNC-0xe5df60
// entry: 0xe5df60  body_end(excl): 0xe5dfc1
// instructions: 26

00e5df60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e5df64  764a                    JBE 0x00e5dfb0
00e5df66  55                      PUSH RBP
00e5df67  4889e5                  MOV RBP,RSP
00e5df6a  4883ec10                SUB RSP,0x10
00e5df6e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e5df73  488d0566a71700          LEA RAX,[0xfd86e0]
00e5df7a  e801445bff              CALL 0x00412380
00e5df7f  488d0d5a000000          LEA RCX,[0xe5dfe0]
00e5df86  488908                  MOV qword ptr [RAX],RCX
00e5df89  833d50b6430100          CMP dword ptr [0x022995e0],0x0
00e5df90  7507                    JNZ 0x00e5df99
00e5df92  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5df97  eb0d                    JMP 0x00e5dfa6
00e5df99  e8025d61ff              CALL 0x00473ca0
00e5df9e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e5dfa3  49890b                  MOV qword ptr [R11],RCX
00e5dfa6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5dfaa  4883c410                ADD RSP,0x10
00e5dfae  5d                      POP RBP
00e5dfaf  c3                      RET
00e5dfb0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5dfb5  e8263e61ff              CALL 0x00471de0
00e5dfba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5dfbf  90                      NOP
00e5dfc0  eb9e                    JMP 0x00e5df60
