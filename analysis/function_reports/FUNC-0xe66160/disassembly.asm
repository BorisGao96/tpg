// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForFiles
// function_id: FUNC-0xe66160
// entry: 0xe66160  body_end(excl): 0xe661c1
// instructions: 26

00e66160  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e66164  764a                    JBE 0x00e661b0
00e66166  55                      PUSH RBP
00e66167  4889e5                  MOV RBP,RSP
00e6616a  4883ec10                SUB RSP,0x10
00e6616e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e66173  488d0566251700          LEA RAX,[0xfd86e0]
00e6617a  e801c25aff              CALL 0x00412380
00e6617f  488d0d5a000000          LEA RCX,[0xe661e0]
00e66186  488908                  MOV qword ptr [RAX],RCX
00e66189  833d5034430100          CMP dword ptr [0x022995e0],0x0
00e66190  7507                    JNZ 0x00e66199
00e66192  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e66197  eb0d                    JMP 0x00e661a6
00e66199  e802db60ff              CALL 0x00473ca0
00e6619e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e661a3  49890b                  MOV qword ptr [R11],RCX
00e661a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e661aa  4883c410                ADD RSP,0x10
00e661ae  5d                      POP RBP
00e661af  c3                      RET
00e661b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e661b5  e826bc60ff              CALL 0x00471de0
00e661ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e661bf  90                      NOP
00e661c0  eb9e                    JMP 0x00e66160
