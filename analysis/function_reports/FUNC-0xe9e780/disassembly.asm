// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).Whitelist
// function_id: FUNC-0xe9e780
// entry: 0xe9e780  body_end(excl): 0xe9e7e1
// instructions: 26

00e9e780  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e9e784  764a                    JBE 0x00e9e7d0
00e9e786  55                      PUSH RBP
00e9e787  4889e5                  MOV RBP,RSP
00e9e78a  4883ec10                SUB RSP,0x10
00e9e78e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e9e793  488d05469f1300          LEA RAX,[0xfd86e0]
00e9e79a  e8e13b57ff              CALL 0x00412380
00e9e79f  488d0d5a000000          LEA RCX,[0xe9e800]
00e9e7a6  488908                  MOV qword ptr [RAX],RCX
00e9e7a9  833d30ae3f0100          CMP dword ptr [0x022995e0],0x0
00e9e7b0  7507                    JNZ 0x00e9e7b9
00e9e7b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e9e7b7  eb0d                    JMP 0x00e9e7c6
00e9e7b9  e8e2545dff              CALL 0x00473ca0
00e9e7be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e9e7c3  49890b                  MOV qword ptr [R11],RCX
00e9e7c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9e7ca  4883c410                ADD RSP,0x10
00e9e7ce  5d                      POP RBP
00e9e7cf  c3                      RET
00e9e7d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9e7d5  e806365dff              CALL 0x00471de0
00e9e7da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9e7df  90                      NOP
00e9e7e0  eb9e                    JMP 0x00e9e780
