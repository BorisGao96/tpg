// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesAdsPicture
// function_id: FUNC-0xe4f080
// entry: 0xe4f080  body_end(excl): 0xe4f0e1
// instructions: 26

00e4f080  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4f084  764a                    JBE 0x00e4f0d0
00e4f086  55                      PUSH RBP
00e4f087  4889e5                  MOV RBP,RSP
00e4f08a  4883ec10                SUB RSP,0x10
00e4f08e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4f093  488d0546961800          LEA RAX,[0xfd86e0]
00e4f09a  e8e1325cff              CALL 0x00412380
00e4f09f  488d0d5a000000          LEA RCX,[0xe4f100]
00e4f0a6  488908                  MOV qword ptr [RAX],RCX
00e4f0a9  833d30a5440100          CMP dword ptr [0x022995e0],0x0
00e4f0b0  7507                    JNZ 0x00e4f0b9
00e4f0b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4f0b7  eb0d                    JMP 0x00e4f0c6
00e4f0b9  e8e24b62ff              CALL 0x00473ca0
00e4f0be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4f0c3  49890b                  MOV qword ptr [R11],RCX
00e4f0c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4f0ca  4883c410                ADD RSP,0x10
00e4f0ce  5d                      POP RBP
00e4f0cf  c3                      RET
00e4f0d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4f0d5  e8062d62ff              CALL 0x00471de0
00e4f0da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4f0df  90                      NOP
00e4f0e0  eb9e                    JMP 0x00e4f080
