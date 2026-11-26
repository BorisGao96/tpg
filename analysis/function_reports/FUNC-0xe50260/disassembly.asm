// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesInPaint
// function_id: FUNC-0xe50260
// entry: 0xe50260  body_end(excl): 0xe502c1
// instructions: 26

00e50260  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e50264  764a                    JBE 0x00e502b0
00e50266  55                      PUSH RBP
00e50267  4889e5                  MOV RBP,RSP
00e5026a  4883ec10                SUB RSP,0x10
00e5026e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e50273  488d0566841800          LEA RAX,[0xfd86e0]
00e5027a  e801215cff              CALL 0x00412380
00e5027f  488d0d5a000000          LEA RCX,[0xe502e0]
00e50286  488908                  MOV qword ptr [RAX],RCX
00e50289  833d5093440100          CMP dword ptr [0x022995e0],0x0
00e50290  7507                    JNZ 0x00e50299
00e50292  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e50297  eb0d                    JMP 0x00e502a6
00e50299  e8023a62ff              CALL 0x00473ca0
00e5029e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e502a3  49890b                  MOV qword ptr [R11],RCX
00e502a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e502aa  4883c410                ADD RSP,0x10
00e502ae  5d                      POP RBP
00e502af  c3                      RET
00e502b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e502b5  e8261b62ff              CALL 0x00471de0
00e502ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e502bf  90                      NOP
00e502c0  eb9e                    JMP 0x00e50260
