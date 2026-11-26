// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesDocument
// function_id: FUNC-0xe4dec0
// entry: 0xe4dec0  body_end(excl): 0xe4df21
// instructions: 26

00e4dec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4dec4  764a                    JBE 0x00e4df10
00e4dec6  55                      PUSH RBP
00e4dec7  4889e5                  MOV RBP,RSP
00e4deca  4883ec10                SUB RSP,0x10
00e4dece  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4ded3  488d0506a81800          LEA RAX,[0xfd86e0]
00e4deda  e8a1445cff              CALL 0x00412380
00e4dedf  488d0d5a000000          LEA RCX,[0xe4df40]
00e4dee6  488908                  MOV qword ptr [RAX],RCX
00e4dee9  833df0b6440100          CMP dword ptr [0x022995e0],0x0
00e4def0  7507                    JNZ 0x00e4def9
00e4def2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4def7  eb0d                    JMP 0x00e4df06
00e4def9  e8a25d62ff              CALL 0x00473ca0
00e4defe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4df03  49890b                  MOV qword ptr [R11],RCX
00e4df06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4df0a  4883c410                ADD RSP,0x10
00e4df0e  5d                      POP RBP
00e4df0f  c3                      RET
00e4df10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4df15  e8c63e62ff              CALL 0x00471de0
00e4df1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4df1f  90                      NOP
00e4df20  eb9e                    JMP 0x00e4dec0
