// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesColor
// function_id: FUNC-0xe54dc0
// entry: 0xe54dc0  body_end(excl): 0xe54e21
// instructions: 26

00e54dc0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e54dc4  764a                    JBE 0x00e54e10
00e54dc6  55                      PUSH RBP
00e54dc7  4889e5                  MOV RBP,RSP
00e54dca  4883ec10                SUB RSP,0x10
00e54dce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e54dd3  488d0506391800          LEA RAX,[0xfd86e0]
00e54dda  e8a1d55bff              CALL 0x00412380
00e54ddf  488d0d5a000000          LEA RCX,[0xe54e40]
00e54de6  488908                  MOV qword ptr [RAX],RCX
00e54de9  833df047440100          CMP dword ptr [0x022995e0],0x0
00e54df0  7507                    JNZ 0x00e54df9
00e54df2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e54df7  eb0d                    JMP 0x00e54e06
00e54df9  e8a2ee61ff              CALL 0x00473ca0
00e54dfe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e54e03  49890b                  MOV qword ptr [R11],RCX
00e54e06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e54e0a  4883c410                ADD RSP,0x10
00e54e0e  5d                      POP RBP
00e54e0f  c3                      RET
00e54e10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e54e15  e8c6cf61ff              CALL 0x00471de0
00e54e1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e54e1f  90                      NOP
00e54e20  eb9e                    JMP 0x00e54dc0
