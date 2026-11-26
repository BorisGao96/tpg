// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesInfer
// function_id: FUNC-0xe50b40
// entry: 0xe50b40  body_end(excl): 0xe50ba1
// instructions: 26

00e50b40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e50b44  764a                    JBE 0x00e50b90
00e50b46  55                      PUSH RBP
00e50b47  4889e5                  MOV RBP,RSP
00e50b4a  4883ec10                SUB RSP,0x10
00e50b4e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e50b53  488d05867b1800          LEA RAX,[0xfd86e0]
00e50b5a  e821185cff              CALL 0x00412380
00e50b5f  488d0d5a000000          LEA RCX,[0xe50bc0]
00e50b66  488908                  MOV qword ptr [RAX],RCX
00e50b69  833d708a440100          CMP dword ptr [0x022995e0],0x0
00e50b70  7507                    JNZ 0x00e50b79
00e50b72  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e50b77  eb0d                    JMP 0x00e50b86
00e50b79  e8223162ff              CALL 0x00473ca0
00e50b7e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e50b83  49890b                  MOV qword ptr [R11],RCX
00e50b86  48894808                MOV qword ptr [RAX + 0x8],RCX
00e50b8a  4883c410                ADD RSP,0x10
00e50b8e  5d                      POP RBP
00e50b8f  c3                      RET
00e50b90  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e50b95  e8461262ff              CALL 0x00471de0
00e50b9a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e50b9f  90                      NOP
00e50ba0  eb9e                    JMP 0x00e50b40
