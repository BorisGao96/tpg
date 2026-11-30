// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Add
// function_id: FUNC-0xd2f6e0
// entry: 0xd2f6e0  body_end(excl): 0xd2f835
// instructions: 86

00d2f6e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f6e4  0f862e010000            JBE 0x00d2f818
00d2f6ea  55                      PUSH RBP
00d2f6eb  4889e5                  MOV RBP,RSP
00d2f6ee  4883ec40                SUB RSP,0x40
00d2f6f2  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d2f6f7  48837b2000              CMP qword ptr [RBX + 0x20],0x0
00d2f6fc  7519                    JNZ 0x00d2f717
00d2f6fe  48837b3800              CMP qword ptr [RBX + 0x38],0x0
00d2f703  7512                    JNZ 0x00d2f717
00d2f705  48837b5000              CMP qword ptr [RBX + 0x50],0x0
00d2f70a  750b                    JNZ 0x00d2f717
00d2f70c  48837b6800              CMP qword ptr [RBX + 0x68],0x0
00d2f711  0f84fb000000            JZ 0x00d2f812
00d2f717  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d2f71c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d2f720  bb0a000000              MOV EBX,0xa
00d2f725  4889c8                  MOV RAX,RCX
00d2f728  e833da75ff              CALL 0x0048d160
00d2f72d  4889d9                  MOV RCX,RBX
00d2f730  4889c3                  MOV RBX,RAX
00d2f733  31c0                    XOR EAX,EAX
00d2f735  e886a272ff              CALL 0x004599c0
00d2f73a  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2f73f  48895a20                MOV qword ptr [RDX + 0x20],RBX
00d2f743  48894a28                MOV qword ptr [RDX + 0x28],RCX
00d2f747  833d929e560100          CMP dword ptr [0x022995e0],0x0
00d2f74e  7410                    JZ 0x00d2f760
00d2f750  e86b4574ff              CALL 0x00473cc0
00d2f755  498903                  MOV qword ptr [R11],RAX
00d2f758  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d2f75c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2f760  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2f764  e8978b7aff              CALL 0x004d8300
00d2f769  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2f76e  488902                  MOV qword ptr [RDX],RAX
00d2f771  48895a08                MOV qword ptr [RDX + 0x8],RBX
00d2f775  833d649e560100          CMP dword ptr [0x022995e0],0x0
00d2f77c  7412                    JZ 0x00d2f790
00d2f77e  6690                    NOP
00d2f780  e83b4574ff              CALL 0x00473cc0
00d2f785  49890b                  MOV qword ptr [R11],RCX
00d2f788  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d2f78c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2f790  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2f794  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d2f799  498b4810                MOV RCX,qword ptr [R8 + 0x10]
00d2f79d  498b5808                MOV RBX,qword ptr [R8 + 0x8]
00d2f7a1  48ffc3                  INC RBX
00d2f7a4  498b00                  MOV RAX,qword ptr [R8]
00d2f7a7  4839d9                  CMP RCX,RBX
00d2f7aa  733d                    JNC 0x00d2f7e9
00d2f7ac  bf01000000              MOV EDI,0x1
00d2f7b1  488d35281e2500          LEA RSI,[0xf815e0]
00d2f7b8  e8235f72ff              CALL 0x004556e0
00d2f7bd  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2f7c2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2f7c6  833d139e560100          CMP dword ptr [0x022995e0],0x0
00d2f7cd  740f                    JZ 0x00d2f7de
00d2f7cf  e8ec4474ff              CALL 0x00473cc0
00d2f7d4  498903                  MOV qword ptr [R11],RAX
00d2f7d7  488b0a                  MOV RCX,qword ptr [RDX]
00d2f7da  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2f7de  488902                  MOV qword ptr [RDX],RAX
00d2f7e1  4989d0                  MOV R8,RDX
00d2f7e4  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d2f7e9  49895808                MOV qword ptr [R8 + 0x8],RBX
00d2f7ed  833dec9d560100          CMP dword ptr [0x022995e0],0x0
00d2f7f4  7411                    JZ 0x00d2f807
00d2f7f6  e8c54474ff              CALL 0x00473cc0
00d2f7fb  498913                  MOV qword ptr [R11],RDX
00d2f7fe  488b4cd8f8              MOV RCX,qword ptr [RAX + RBX*0x8 + -0x8]
00d2f803  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2f807  488954d8f8              MOV qword ptr [RAX + RBX*0x8 + -0x8],RDX
00d2f80c  4883c440                ADD RSP,0x40
00d2f810  5d                      POP RBP
00d2f811  c3                      RET
00d2f812  4883c440                ADD RSP,0x40
00d2f816  5d                      POP RBP
00d2f817  c3                      RET
00d2f818  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f81d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2f822  e8b92574ff              CALL 0x00471de0
00d2f827  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f82c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2f831  e9aafeffff              JMP 0x00d2f6e0
