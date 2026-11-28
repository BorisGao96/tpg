// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessWebSearch
// function_id: FUNC-0xe92b00
// entry: 0xe92b00  body_end(excl): 0xe92b61
// instructions: 26

00e92b00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e92b04  764a                    JBE 0x00e92b50
00e92b06  55                      PUSH RBP
00e92b07  4889e5                  MOV RBP,RSP
00e92b0a  4883ec10                SUB RSP,0x10
00e92b0e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e92b13  488d05c65b1400          LEA RAX,[0xfd86e0]
00e92b1a  e861f857ff              CALL 0x00412380
00e92b1f  488d0d5a000000          LEA RCX,[0xe92b80]
00e92b26  488908                  MOV qword ptr [RAX],RCX
00e92b29  833db06a400100          CMP dword ptr [0x022995e0],0x0
00e92b30  7507                    JNZ 0x00e92b39
00e92b32  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e92b37  eb0d                    JMP 0x00e92b46
00e92b39  e862115eff              CALL 0x00473ca0
00e92b3e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e92b43  49890b                  MOV qword ptr [R11],RCX
00e92b46  48894808                MOV qword ptr [RAX + 0x8],RCX
00e92b4a  4883c410                ADD RSP,0x10
00e92b4e  5d                      POP RBP
00e92b4f  c3                      RET
00e92b50  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e92b55  e886f25dff              CALL 0x00471de0
00e92b5a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e92b5f  90                      NOP
00e92b60  eb9e                    JMP 0x00e92b00
