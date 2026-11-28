// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessWebSearchAndRetrieval
// function_id: FUNC-0xe9d0c0
// entry: 0xe9d0c0  body_end(excl): 0xe9d121
// instructions: 26

00e9d0c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e9d0c4  764a                    JBE 0x00e9d110
00e9d0c6  55                      PUSH RBP
00e9d0c7  4889e5                  MOV RBP,RSP
00e9d0ca  4883ec10                SUB RSP,0x10
00e9d0ce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e9d0d3  488d0506b61300          LEA RAX,[0xfd86e0]
00e9d0da  e8a15257ff              CALL 0x00412380
00e9d0df  488d0d5a000000          LEA RCX,[0xe9d140]
00e9d0e6  488908                  MOV qword ptr [RAX],RCX
00e9d0e9  833df0c43f0100          CMP dword ptr [0x022995e0],0x0
00e9d0f0  7507                    JNZ 0x00e9d0f9
00e9d0f2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e9d0f7  eb0d                    JMP 0x00e9d106
00e9d0f9  e8a26b5dff              CALL 0x00473ca0
00e9d0fe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e9d103  49890b                  MOV qword ptr [R11],RCX
00e9d106  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9d10a  4883c410                ADD RSP,0x10
00e9d10e  5d                      POP RBP
00e9d10f  c3                      RET
00e9d110  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9d115  e8c64c5dff              CALL 0x00471de0
00e9d11a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9d11f  90                      NOP
00e9d120  eb9e                    JMP 0x00e9d0c0
