// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesDocument
// function_id: FUNC-0xe68ec0
// entry: 0xe68ec0  body_end(excl): 0xe68f21
// instructions: 26

00e68ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e68ec4  764a                    JBE 0x00e68f10
00e68ec6  55                      PUSH RBP
00e68ec7  4889e5                  MOV RBP,RSP
00e68eca  4883ec10                SUB RSP,0x10
00e68ece  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e68ed3  488d0506f81600          LEA RAX,[0xfd86e0]
00e68eda  e8a1945aff              CALL 0x00412380
00e68edf  488d0d5a000000          LEA RCX,[0xe68f40]
00e68ee6  488908                  MOV qword ptr [RAX],RCX
00e68ee9  833df006430100          CMP dword ptr [0x022995e0],0x0
00e68ef0  7507                    JNZ 0x00e68ef9
00e68ef2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68ef7  eb0d                    JMP 0x00e68f06
00e68ef9  e8a2ad60ff              CALL 0x00473ca0
00e68efe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e68f03  49890b                  MOV qword ptr [R11],RCX
00e68f06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e68f0a  4883c410                ADD RSP,0x10
00e68f0e  5d                      POP RBP
00e68f0f  c3                      RET
00e68f10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e68f15  e8c68e60ff              CALL 0x00471de0
00e68f1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e68f1f  90                      NOP
00e68f20  eb9e                    JMP 0x00e68ec0
