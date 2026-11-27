// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSamAutoMask
// function_id: FUNC-0xe6a4c0
// entry: 0xe6a4c0  body_end(excl): 0xe6a521
// instructions: 26

00e6a4c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e6a4c4  764a                    JBE 0x00e6a510
00e6a4c6  55                      PUSH RBP
00e6a4c7  4889e5                  MOV RBP,RSP
00e6a4ca  4883ec10                SUB RSP,0x10
00e6a4ce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e6a4d3  488d0506e21600          LEA RAX,[0xfd86e0]
00e6a4da  e8a17e5aff              CALL 0x00412380
00e6a4df  488d0d5a000000          LEA RCX,[0xe6a540]
00e6a4e6  488908                  MOV qword ptr [RAX],RCX
00e6a4e9  833df0f0420100          CMP dword ptr [0x022995e0],0x0
00e6a4f0  7507                    JNZ 0x00e6a4f9
00e6a4f2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e6a4f7  eb0d                    JMP 0x00e6a506
00e6a4f9  e8a29760ff              CALL 0x00473ca0
00e6a4fe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e6a503  49890b                  MOV qword ptr [R11],RCX
00e6a506  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6a50a  4883c410                ADD RSP,0x10
00e6a50e  5d                      POP RBP
00e6a50f  c3                      RET
00e6a510  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6a515  e8c67860ff              CALL 0x00471de0
00e6a51a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6a51f  90                      NOP
00e6a520  eb9e                    JMP 0x00e6a4c0
