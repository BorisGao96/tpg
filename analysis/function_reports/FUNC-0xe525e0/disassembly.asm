// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesSamAutoMask
// function_id: FUNC-0xe525e0
// entry: 0xe525e0  body_end(excl): 0xe52641
// instructions: 26

00e525e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e525e4  764a                    JBE 0x00e52630
00e525e6  55                      PUSH RBP
00e525e7  4889e5                  MOV RBP,RSP
00e525ea  4883ec10                SUB RSP,0x10
00e525ee  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e525f3  488d05e6601800          LEA RAX,[0xfd86e0]
00e525fa  e881fd5bff              CALL 0x00412380
00e525ff  488d0d5a000000          LEA RCX,[0xe52660]
00e52606  488908                  MOV qword ptr [RAX],RCX
00e52609  833dd06f440100          CMP dword ptr [0x022995e0],0x0
00e52610  7507                    JNZ 0x00e52619
00e52612  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e52617  eb0d                    JMP 0x00e52626
00e52619  e8821662ff              CALL 0x00473ca0
00e5261e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e52623  49890b                  MOV qword ptr [R11],RCX
00e52626  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5262a  4883c410                ADD RSP,0x10
00e5262e  5d                      POP RBP
00e5262f  c3                      RET
00e52630  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e52635  e8a6f761ff              CALL 0x00471de0
00e5263a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5263f  90                      NOP
00e52640  eb9e                    JMP 0x00e525e0
