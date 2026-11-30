// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).startReadLoop
// function_id: FUNC-0xd2d980
// entry: 0xd2d980  body_end(excl): 0xd2da64
// instructions: 53

00d2d980  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2d984  0f86bb000000            JBE 0x00d2da45
00d2d98a  55                      PUSH RBP
00d2d98b  4889e5                  MOV RBP,RSP
00d2d98e  4883ec20                SUB RSP,0x20
00d2d992  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d2d997  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d2d99c  488d059d162100          LEA RAX,[0xf3f040]
00d2d9a3  31db                    XOR EBX,EBX
00d2d9a5  e856c96dff              CALL 0x0040a300
00d2d9aa  4889442410              MOV qword ptr [RSP + 0x10],RAX
00d2d9af  31db                    XOR EBX,EBX
00d2d9b1  488d0588072100          LEA RAX,[0xf3e140]
00d2d9b8  e843c96dff              CALL 0x0040a300
00d2d9bd  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d2d9c2  488d05d7083200          LEA RAX,[0x104e2a0]
00d2d9c9  e8b2496eff              CALL 0x00412380
00d2d9ce  488d0dab000000          LEA RCX,[0xd2da80]
00d2d9d5  488908                  MOV qword ptr [RAX],RCX
00d2d9d8  833d01bc560100          CMP dword ptr [0x022995e0],0x0
00d2d9df  90                      NOP
00d2d9e0  7516                    JNZ 0x00d2d9f8
00d2d9e2  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d2d9e7  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d2d9ec  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2d9f1  488b742418              MOV RSI,qword ptr [RSP + 0x18]
00d2d9f6  eb28                    JMP 0x00d2da20
00d2d9f8  e8036374ff              CALL 0x00473d00
00d2d9fd  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d2da02  49890b                  MOV qword ptr [R11],RCX
00d2da05  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d2da0a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2da0e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2da13  49895b10                MOV qword ptr [R11 + 0x10],RBX
00d2da17  488b742418              MOV RSI,qword ptr [RSP + 0x18]
00d2da1c  49897318                MOV qword ptr [R11 + 0x18],RSI
00d2da20  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2da24  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2da28  48895818                MOV qword ptr [RAX + 0x18],RBX
00d2da2c  48897020                MOV qword ptr [RAX + 0x20],RSI
00d2da30  e80bab71ff              CALL 0x00448540
00d2da35  488b442410              MOV RAX,qword ptr [RSP + 0x10]
00d2da3a  488b5c2418              MOV RBX,qword ptr [RSP + 0x18]
00d2da3f  4883c420                ADD RSP,0x20
00d2da43  5d                      POP RBP
00d2da44  c3                      RET
00d2da45  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2da4a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2da4f  e88c4374ff              CALL 0x00471de0
00d2da54  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2da59  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2da5e  6690                    NOP
00d2da60  e91bffffff              JMP 0x00d2d980
