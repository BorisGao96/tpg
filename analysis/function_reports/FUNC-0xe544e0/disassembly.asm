// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesChangeBg
// function_id: FUNC-0xe544e0
// entry: 0xe544e0  body_end(excl): 0xe54541
// instructions: 26

00e544e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e544e4  764a                    JBE 0x00e54530
00e544e6  55                      PUSH RBP
00e544e7  4889e5                  MOV RBP,RSP
00e544ea  4883ec10                SUB RSP,0x10
00e544ee  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e544f3  488d05e6411800          LEA RAX,[0xfd86e0]
00e544fa  e881de5bff              CALL 0x00412380
00e544ff  488d0d5a000000          LEA RCX,[0xe54560]
00e54506  488908                  MOV qword ptr [RAX],RCX
00e54509  833dd050440100          CMP dword ptr [0x022995e0],0x0
00e54510  7507                    JNZ 0x00e54519
00e54512  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e54517  eb0d                    JMP 0x00e54526
00e54519  e882f761ff              CALL 0x00473ca0
00e5451e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e54523  49890b                  MOV qword ptr [R11],RCX
00e54526  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5452a  4883c410                ADD RSP,0x10
00e5452e  5d                      POP RBP
00e5452f  c3                      RET
00e54530  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e54535  e8a6d861ff              CALL 0x00471de0
00e5453a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5453f  90                      NOP
00e54540  eb9e                    JMP 0x00e544e0
