// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesAutoRmWatermark
// function_id: FUNC-0xe55f80
// entry: 0xe55f80  body_end(excl): 0xe55fe1
// instructions: 26

00e55f80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e55f84  764a                    JBE 0x00e55fd0
00e55f86  55                      PUSH RBP
00e55f87  4889e5                  MOV RBP,RSP
00e55f8a  4883ec10                SUB RSP,0x10
00e55f8e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e55f93  488d0546271800          LEA RAX,[0xfd86e0]
00e55f9a  e8e1c35bff              CALL 0x00412380
00e55f9f  488d0d5a000000          LEA RCX,[0xe56000]
00e55fa6  488908                  MOV qword ptr [RAX],RCX
00e55fa9  833d3036440100          CMP dword ptr [0x022995e0],0x0
00e55fb0  7507                    JNZ 0x00e55fb9
00e55fb2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e55fb7  eb0d                    JMP 0x00e55fc6
00e55fb9  e8e2dc61ff              CALL 0x00473ca0
00e55fbe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e55fc3  49890b                  MOV qword ptr [R11],RCX
00e55fc6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e55fca  4883c410                ADD RSP,0x10
00e55fce  5d                      POP RBP
00e55fcf  c3                      RET
00e55fd0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e55fd5  e806be61ff              CALL 0x00471de0
00e55fda  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e55fdf  90                      NOP
00e55fe0  eb9e                    JMP 0x00e55f80
