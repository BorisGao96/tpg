// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesOcrTable
// function_id: FUNC-0xe56860
// entry: 0xe56860  body_end(excl): 0xe568c1
// instructions: 26

00e56860  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e56864  764a                    JBE 0x00e568b0
00e56866  55                      PUSH RBP
00e56867  4889e5                  MOV RBP,RSP
00e5686a  4883ec10                SUB RSP,0x10
00e5686e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e56873  488d05661e1800          LEA RAX,[0xfd86e0]
00e5687a  e801bb5bff              CALL 0x00412380
00e5687f  488d0d5a000000          LEA RCX,[0xe568e0]
00e56886  488908                  MOV qword ptr [RAX],RCX
00e56889  833d502d440100          CMP dword ptr [0x022995e0],0x0
00e56890  7507                    JNZ 0x00e56899
00e56892  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e56897  eb0d                    JMP 0x00e568a6
00e56899  e802d461ff              CALL 0x00473ca0
00e5689e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e568a3  49890b                  MOV qword ptr [R11],RCX
00e568a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e568aa  4883c410                ADD RSP,0x10
00e568ae  5d                      POP RBP
00e568af  c3                      RET
00e568b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e568b5  e826b561ff              CALL 0x00471de0
00e568ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e568bf  90                      NOP
00e568c0  eb9e                    JMP 0x00e56860
