// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesOcr
// function_id: FUNC-0xe556a0
// entry: 0xe556a0  body_end(excl): 0xe55701
// instructions: 26

00e556a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e556a4  764a                    JBE 0x00e556f0
00e556a6  55                      PUSH RBP
00e556a7  4889e5                  MOV RBP,RSP
00e556aa  4883ec10                SUB RSP,0x10
00e556ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e556b3  488d0526301800          LEA RAX,[0xfd86e0]
00e556ba  e8c1cc5bff              CALL 0x00412380
00e556bf  488d0d5a000000          LEA RCX,[0xe55720]
00e556c6  488908                  MOV qword ptr [RAX],RCX
00e556c9  833d103f440100          CMP dword ptr [0x022995e0],0x0
00e556d0  7507                    JNZ 0x00e556d9
00e556d2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e556d7  eb0d                    JMP 0x00e556e6
00e556d9  e8c2e561ff              CALL 0x00473ca0
00e556de  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e556e3  49890b                  MOV qword ptr [R11],RCX
00e556e6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e556ea  4883c410                ADD RSP,0x10
00e556ee  5d                      POP RBP
00e556ef  c3                      RET
00e556f0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e556f5  e8e6c661ff              CALL 0x00471de0
00e556fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e556ff  90                      NOP
00e55700  eb9e                    JMP 0x00e556a0
