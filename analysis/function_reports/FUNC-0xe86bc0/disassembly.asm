// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForProxyModelPermission
// function_id: FUNC-0xe86bc0
// entry: 0xe86bc0  body_end(excl): 0xe86c21
// instructions: 26

00e86bc0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e86bc4  764a                    JBE 0x00e86c10
00e86bc6  55                      PUSH RBP
00e86bc7  4889e5                  MOV RBP,RSP
00e86bca  4883ec10                SUB RSP,0x10
00e86bce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e86bd3  488d05061b1500          LEA RAX,[0xfd86e0]
00e86bda  e8a1b758ff              CALL 0x00412380
00e86bdf  488d0d5a000000          LEA RCX,[0xe86c40]
00e86be6  488908                  MOV qword ptr [RAX],RCX
00e86be9  833df029410100          CMP dword ptr [0x022995e0],0x0
00e86bf0  7507                    JNZ 0x00e86bf9
00e86bf2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e86bf7  eb0d                    JMP 0x00e86c06
00e86bf9  e8a2d05eff              CALL 0x00473ca0
00e86bfe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e86c03  49890b                  MOV qword ptr [R11],RCX
00e86c06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e86c0a  4883c410                ADD RSP,0x10
00e86c0e  5d                      POP RBP
00e86c0f  c3                      RET
00e86c10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e86c15  e8c6b15eff              CALL 0x00471de0
00e86c1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e86c1f  90                      NOP
00e86c20  eb9e                    JMP 0x00e86bc0
