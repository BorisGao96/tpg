// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForAudioSpeech
// function_id: FUNC-0xe57a20
// entry: 0xe57a20  body_end(excl): 0xe57a81
// instructions: 26

00e57a20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e57a24  764a                    JBE 0x00e57a70
00e57a26  55                      PUSH RBP
00e57a27  4889e5                  MOV RBP,RSP
00e57a2a  4883ec10                SUB RSP,0x10
00e57a2e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e57a33  488d05a60c1800          LEA RAX,[0xfd86e0]
00e57a3a  e841a95bff              CALL 0x00412380
00e57a3f  488d0d5a000000          LEA RCX,[0xe57aa0]
00e57a46  488908                  MOV qword ptr [RAX],RCX
00e57a49  833d901b440100          CMP dword ptr [0x022995e0],0x0
00e57a50  7507                    JNZ 0x00e57a59
00e57a52  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e57a57  eb0d                    JMP 0x00e57a66
00e57a59  e842c261ff              CALL 0x00473ca0
00e57a5e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e57a63  49890b                  MOV qword ptr [R11],RCX
00e57a66  48894808                MOV qword ptr [RAX + 0x8],RCX
00e57a6a  4883c410                ADD RSP,0x10
00e57a6e  5d                      POP RBP
00e57a6f  c3                      RET
00e57a70  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e57a75  e866a361ff              CALL 0x00471de0
00e57a7a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e57a7f  90                      NOP
00e57a80  eb9e                    JMP 0x00e57a20
