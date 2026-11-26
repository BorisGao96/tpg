// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesBoxTextGen
// function_id: FUNC-0xe4d5e0
// entry: 0xe4d5e0  body_end(excl): 0xe4d641
// instructions: 26

00e4d5e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e4d5e4  764a                    JBE 0x00e4d630
00e4d5e6  55                      PUSH RBP
00e4d5e7  4889e5                  MOV RBP,RSP
00e4d5ea  4883ec10                SUB RSP,0x10
00e4d5ee  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e4d5f3  488d05e6b01800          LEA RAX,[0xfd86e0]
00e4d5fa  e8814d5cff              CALL 0x00412380
00e4d5ff  488d0d5a000000          LEA RCX,[0xe4d660]
00e4d606  488908                  MOV qword ptr [RAX],RCX
00e4d609  833dd0bf440100          CMP dword ptr [0x022995e0],0x0
00e4d610  7507                    JNZ 0x00e4d619
00e4d612  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4d617  eb0d                    JMP 0x00e4d626
00e4d619  e8826662ff              CALL 0x00473ca0
00e4d61e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e4d623  49890b                  MOV qword ptr [R11],RCX
00e4d626  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4d62a  4883c410                ADD RSP,0x10
00e4d62e  5d                      POP RBP
00e4d62f  c3                      RET
00e4d630  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4d635  e8a64762ff              CALL 0x00471de0
00e4d63a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4d63f  90                      NOP
00e4d640  eb9e                    JMP 0x00e4d5e0
