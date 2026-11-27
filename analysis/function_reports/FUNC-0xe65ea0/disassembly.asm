// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImages
// function_id: FUNC-0xe65ea0
// entry: 0xe65ea0  body_end(excl): 0xe65f01
// instructions: 26

00e65ea0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e65ea4  764a                    JBE 0x00e65ef0
00e65ea6  55                      PUSH RBP
00e65ea7  4889e5                  MOV RBP,RSP
00e65eaa  4883ec10                SUB RSP,0x10
00e65eae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e65eb3  488d0526281700          LEA RAX,[0xfd86e0]
00e65eba  e8c1c45aff              CALL 0x00412380
00e65ebf  488d0d5a000000          LEA RCX,[0xe65f20]
00e65ec6  488908                  MOV qword ptr [RAX],RCX
00e65ec9  833d1037430100          CMP dword ptr [0x022995e0],0x0
00e65ed0  7507                    JNZ 0x00e65ed9
00e65ed2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e65ed7  eb0d                    JMP 0x00e65ee6
00e65ed9  e8c2dd60ff              CALL 0x00473ca0
00e65ede  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e65ee3  49890b                  MOV qword ptr [R11],RCX
00e65ee6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e65eea  4883c410                ADD RSP,0x10
00e65eee  5d                      POP RBP
00e65eef  c3                      RET
00e65ef0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e65ef5  e8e6be60ff              CALL 0x00471de0
00e65efa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e65eff  90                      NOP
00e65f00  eb9e                    JMP 0x00e65ea0
