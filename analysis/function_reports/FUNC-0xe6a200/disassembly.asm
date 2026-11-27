// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSamClickMatting
// function_id: FUNC-0xe6a200
// entry: 0xe6a200  body_end(excl): 0xe6a261
// instructions: 26

00e6a200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e6a204  764a                    JBE 0x00e6a250
00e6a206  55                      PUSH RBP
00e6a207  4889e5                  MOV RBP,RSP
00e6a20a  4883ec10                SUB RSP,0x10
00e6a20e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e6a213  488d05c6e41600          LEA RAX,[0xfd86e0]
00e6a21a  e861815aff              CALL 0x00412380
00e6a21f  488d0d5a000000          LEA RCX,[0xe6a280]
00e6a226  488908                  MOV qword ptr [RAX],RCX
00e6a229  833db0f3420100          CMP dword ptr [0x022995e0],0x0
00e6a230  7507                    JNZ 0x00e6a239
00e6a232  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e6a237  eb0d                    JMP 0x00e6a246
00e6a239  e8629a60ff              CALL 0x00473ca0
00e6a23e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e6a243  49890b                  MOV qword ptr [R11],RCX
00e6a246  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6a24a  4883c410                ADD RSP,0x10
00e6a24e  5d                      POP RBP
00e6a24f  c3                      RET
00e6a250  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6a255  e8867b60ff              CALL 0x00471de0
00e6a25a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6a25f  90                      NOP
00e6a260  eb9e                    JMP 0x00e6a200
