// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func8
// function_id: FUNC-0xe05c20
// entry: 0xe05c20  body_end(excl): 0xe05d69
// instructions: 63

00e05c20  4c8da424c8feffff        LEA R12,[RSP + -0x138]
00e05c28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e05c2c  0f862a010000            JBE 0x00e05d5c
00e05c32  55                      PUSH RBP
00e05c33  4889e5                  MOV RBP,RSP
00e05c36  4881ecb0010000          SUB RSP,0x1b0
00e05c3d  66440fd6bc24a8010000    MOVQ qword ptr [RSP + 0x1a8],XMM15
00e05c47  c684248f01000000        MOV byte ptr [RSP + 0x18f],0x0
00e05c4f  4c8b4a38                MOV R9,qword ptr [RDX + 0x38]
00e05c53  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00e05c57  4c89942498010000        MOV qword ptr [RSP + 0x198],R10
00e05c5f  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00e05c63  4c8d5e08                LEA R11,[RSI + 0x8]
00e05c67  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00e05c6b  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00e05c6f  4c8b6228                MOV R12,qword ptr [RDX + 0x28]
00e05c73  4c8b4240                MOV R8,qword ptr [RDX + 0x40]
00e05c77  4c8b6a10                MOV R13,qword ptr [RDX + 0x10]
00e05c7b  4c89ac24a0010000        MOV qword ptr [RSP + 0x1a0],R13
00e05c83  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00e05c87  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e05c8f  4c8d3d8aadbb00          LEA R15,[0x19c0a20]
00e05c96  4c89bc24a8010000        MOV qword ptr [RSP + 0x1a8],R15
00e05c9e  c684248f01000001        MOV byte ptr [RSP + 0x18f],0x1
00e05ca6  4c8b3e                  MOV R15,qword ptr [RSI]
00e05ca9  4c893c24                MOV qword ptr [RSP],R15
00e05cad  488d7c2408              LEA RDI,[RSP + 0x8]
00e05cb2  4c89de                  MOV RSI,R11
00e05cb5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e05cbe  6690                    NOP
00e05cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e05cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e05cca  e84be966ff              CALL 0x0047461a
00e05ccf  488b6d00                MOV RBP,qword ptr [RBP]
00e05cd3  488d1d3edcd000          LEA RBX,[0x1b13918]
00e05cda  4c89e7                  MOV RDI,R12
00e05cdd  4c89ce                  MOV RSI,R9
00e05ce0  e8fbd7ffff              CALL 0x00e034e0
00e05ce5  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e05ced  488902                  MOV qword ptr [RDX],RAX
00e05cf0  833de938490100          CMP dword ptr [0x022995e0],0x0
00e05cf7  7410                    JZ 0x00e05d09
00e05cf9  e8c2df66ff              CALL 0x00473cc0
00e05cfe  49891b                  MOV qword ptr [R11],RBX
00e05d01  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e05d05  49897308                MOV qword ptr [R11 + 0x8],RSI
00e05d09  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e05d0d  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00e05d15  48890e                  MOV qword ptr [RSI],RCX
00e05d18  48833a00                CMP qword ptr [RDX],0x0
00e05d1c  7415                    JZ 0x00e05d33
00e05d1e  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e05d26  488d9c248f010000        LEA RBX,[RSP + 0x18f]
00e05d2e  e8ad4760ff              CALL 0x0040a4e0
00e05d33  c684248f01000000        MOV byte ptr [RSP + 0x18f],0x0
00e05d3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e05d40  e85b470200              CALL 0x00e2a4a0
00e05d45  4881c4b0010000          ADD RSP,0x1b0
00e05d4c  5d                      POP RBP
00e05d4d  c3                      RET
00e05d5c  0f1f4000                NOP dword ptr [RAX]
00e05d60  e8dbbf66ff              CALL 0x00471d40
00e05d65  e9b6feffff              JMP 0x00e05c20
