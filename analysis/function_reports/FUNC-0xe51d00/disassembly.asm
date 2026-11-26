// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSamClickMatting
// function_id: FUNC-0xe51d00
// entry: 0xe51d00  body_end(excl): 0xe51d61
// instructions: 26

00e51d00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e51d04  764a                    JBE 0x00e51d50
00e51d06  55                      PUSH RBP
00e51d07  4889e5                  MOV RBP,RSP
00e51d0a  4883ec10                SUB RSP,0x10
00e51d0e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e51d13  488d05c6691800          LEA RAX,[0xfd86e0]
00e51d1a  e861065cff              CALL 0x00412380
00e51d1f  488d0d5a000000          LEA RCX,[0xe51d80]
00e51d26  488908                  MOV qword ptr [RAX],RCX
00e51d29  833db078440100          CMP dword ptr [0x022995e0],0x0
00e51d30  7507                    JNZ 0x00e51d39
00e51d32  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e51d37  eb0d                    JMP 0x00e51d46
00e51d39  e8621f62ff              CALL 0x00473ca0
00e51d3e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e51d43  49890b                  MOV qword ptr [R11],RCX
00e51d46  48894808                MOV qword ptr [RAX + 0x8],RCX
00e51d4a  4883c410                ADD RSP,0x10
00e51d4e  5d                      POP RBP
00e51d4f  c3                      RET
00e51d50  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e51d55  e8860062ff              CALL 0x00471de0
00e51d5a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e51d5f  90                      NOP
00e51d60  eb9e                    JMP 0x00e51d00
