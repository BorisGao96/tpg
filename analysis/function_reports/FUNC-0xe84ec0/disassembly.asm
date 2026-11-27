// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateThreadAndRun
// function_id: FUNC-0xe84ec0
// entry: 0xe84ec0  body_end(excl): 0xe84f21
// instructions: 26

00e84ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e84ec4  764a                    JBE 0x00e84f10
00e84ec6  55                      PUSH RBP
00e84ec7  4889e5                  MOV RBP,RSP
00e84eca  4883ec10                SUB RSP,0x10
00e84ece  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e84ed3  488d0506381500          LEA RAX,[0xfd86e0]
00e84eda  e8a1d458ff              CALL 0x00412380
00e84edf  488d0d5a000000          LEA RCX,[0xe84f40]
00e84ee6  488908                  MOV qword ptr [RAX],RCX
00e84ee9  833df046410100          CMP dword ptr [0x022995e0],0x0
00e84ef0  7507                    JNZ 0x00e84ef9
00e84ef2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e84ef7  eb0d                    JMP 0x00e84f06
00e84ef9  e8a2ed5eff              CALL 0x00473ca0
00e84efe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e84f03  49890b                  MOV qword ptr [R11],RCX
00e84f06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e84f0a  4883c410                ADD RSP,0x10
00e84f0e  5d                      POP RBP
00e84f0f  c3                      RET
00e84f10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e84f15  e8c6ce5eff              CALL 0x00471de0
00e84f1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e84f1f  90                      NOP
00e84f20  eb9e                    JMP 0x00e84ec0
