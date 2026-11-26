// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForProxy
// function_id: FUNC-0xe52ec0
// entry: 0xe52ec0  body_end(excl): 0xe52f21
// instructions: 26

00e52ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e52ec4  764a                    JBE 0x00e52f10
00e52ec6  55                      PUSH RBP
00e52ec7  4889e5                  MOV RBP,RSP
00e52eca  4883ec10                SUB RSP,0x10
00e52ece  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e52ed3  488d0506581800          LEA RAX,[0xfd86e0]
00e52eda  e8a1f45bff              CALL 0x00412380
00e52edf  488d0d5a000000          LEA RCX,[0xe52f40]
00e52ee6  488908                  MOV qword ptr [RAX],RCX
00e52ee9  833df066440100          CMP dword ptr [0x022995e0],0x0
00e52ef0  7507                    JNZ 0x00e52ef9
00e52ef2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e52ef7  eb0d                    JMP 0x00e52f06
00e52ef9  e8a20d62ff              CALL 0x00473ca0
00e52efe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e52f03  49890b                  MOV qword ptr [R11],RCX
00e52f06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e52f0a  4883c410                ADD RSP,0x10
00e52f0e  5d                      POP RBP
00e52f0f  c3                      RET
00e52f10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e52f15  e8c6ee61ff              CALL 0x00471de0
00e52f1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e52f1f  90                      NOP
00e52f20  eb9e                    JMP 0x00e52ec0
