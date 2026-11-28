// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func2
// function_id: FUNC-0xe11b40
// entry: 0xe11b40  body_end(excl): 0xe11f0a
// instructions: 170

00e11b40  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e11b48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e11b4c  0f86af030000            JBE 0x00e11f01
00e11b52  55                      PUSH RBP
00e11b53  4889e5                  MOV RBP,RSP
00e11b56  4881ec18060000          SUB RSP,0x618
00e11b5d  66440fd6bc2410060000    MOVQ qword ptr [RSP + 0x610],XMM15
00e11b67  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e11b6f  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e11b73  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e11b7b  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e11b7f  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e11b87  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e11b8b  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e11b93  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e11b97  4889b42458030000        MOV qword ptr [RSP + 0x358],RSI
00e11b9f  488d7b08                LEA RDI,[RBX + 0x8]
00e11ba3  4889bc2428030000        MOV qword ptr [RSP + 0x328],RDI
00e11bab  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e11baf  4c89842438030000        MOV qword ptr [RSP + 0x338],R8
00e11bb7  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00e11bbb  4c898c2450030000        MOV qword ptr [RSP + 0x350],R9
00e11bc3  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e11bc7  4c89942430030000        MOV qword ptr [RSP + 0x330],R10
00e11bcf  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e11bd3  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e11bdb  4c8d1df6edba00          LEA R11,[0x19c09d8]
00e11be2  4c899c2410060000        MOV qword ptr [RSP + 0x610],R11
00e11bea  c68424d702000001        MOV byte ptr [RSP + 0x2d7],0x1
00e11bf2  e809676cff              CALL 0x004d8300
00e11bf7  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e11bff  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e11c07  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e11c0f  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e11c18  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e11c20  488d7fd0                LEA RDI,[RDI + -0x30]
00e11c24  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11c29  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11c2e  e8012766ff              CALL 0x00474334
00e11c33  488b6d00                MOV RBP,qword ptr [RBP]
00e11c37  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e11c3f  488b32                  MOV RSI,qword ptr [RDX]
00e11c42  48893424                MOV qword ptr [RSP],RSI
00e11c46  488d7c2408              LEA RDI,[RSP + 0x8]
00e11c4b  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e11c53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11c5c  0f1f4000                NOP dword ptr [RAX]
00e11c60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11c65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11c6a  e8ab2966ff              CALL 0x0047461a
00e11c6f  488b6d00                MOV RBP,qword ptr [RBP]
00e11c73  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00e11c7b  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e11c83  488d1d8e1cd000          LEA RBX,[0x1b13918]
00e11c8a  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e11c92  e8490effff              CALL 0x00e02ae0
00e11c97  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e11c9f  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e11ca7  4889fa                  MOV RDX,RDI
00e11caa  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e11cb2  4989f0                  MOV R8,RSI
00e11cb5  488db42460010000        LEA RSI,[RSP + 0x160]
00e11cbd  0f1f00                  NOP dword ptr [RAX]
00e11cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11cca  e84b2966ff              CALL 0x0047461a
00e11ccf  488b6d00                MOV RBP,qword ptr [RBP]
00e11cd3  488bb42460030000        MOV RSI,qword ptr [RSP + 0x360]
00e11cdb  4889b424b8040000        MOV qword ptr [RSP + 0x4b8],RSI
00e11ce3  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e11ceb  488db42468030000        LEA RSI,[RSP + 0x368]
00e11cf3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11cfc  0f1f4000                NOP dword ptr [RAX]
00e11d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11d0a  e80b2966ff              CALL 0x0047461a
00e11d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e11d13  833dc678480100          CMP dword ptr [0x022995e0],0x0
00e11d1a  7471                    JZ 0x00e11d8d
00e11d1c  4c898424e0020000        MOV qword ptr [RSP + 0x2e0],R8
00e11d24  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e11d2c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e11d34  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e11d3c  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e11d44  488d05953c2b00          LEA RAX,[0x10c59e0]
00e11d4b  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e11d53  488d8c24b8040000        LEA RCX,[RSP + 0x4b8]
00e11d5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e11d60  e8bb6d60ff              CALL 0x00418b20
00e11d65  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e11d6d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e11d75  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e11d7d  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e11d85  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e11d8d  4c8b8c24b8040000        MOV R9,qword ptr [RSP + 0x4b8]
00e11d95  4c8b942448030000        MOV R10,qword ptr [RSP + 0x348]
00e11d9d  4d890a                  MOV qword ptr [R10],R9
00e11da0  488bbc2428030000        MOV RDI,qword ptr [RSP + 0x328]
00e11da8  488db424c0040000        LEA RSI,[RSP + 0x4c0]
00e11db0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11db9  0f1f8000000000          NOP dword ptr [RAX]
00e11dc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11dc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e11dca  e84b2866ff              CALL 0x0047461a
00e11dcf  488b6d00                MOV RBP,qword ptr [RBP]
00e11dd3  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e11ddb  49895908                MOV qword ptr [R9 + 0x8],RBX
00e11ddf  833dfa77480100          CMP dword ptr [0x022995e0],0x0
00e11de6  740f                    JZ 0x00e11df7
00e11de8  e8d31e66ff              CALL 0x00473cc0
00e11ded  498903                  MOV qword ptr [R11],RAX
00e11df0  498b19                  MOV RBX,qword ptr [R9]
00e11df3  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e11df7  498901                  MOV qword ptr [R9],RAX
00e11dfa  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e11e02  488908                  MOV qword ptr [RAX],RCX
00e11e05  833dd477480100          CMP dword ptr [0x022995e0],0x0
00e11e0c  7410                    JZ 0x00e11e1e
00e11e0e  e8ad1e66ff              CALL 0x00473cc0
00e11e13  498913                  MOV qword ptr [R11],RDX
00e11e16  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e11e1a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e11e1e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e11e22  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e11e2a  4c8901                  MOV qword ptr [RCX],R8
00e11e2d  488b10                  MOV RDX,qword ptr [RAX]
00e11e30  4885d2                  TEST RDX,RDX
00e11e33  7433                    JZ 0x00e11e68
00e11e35  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00e11e39  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e11e41  48895308                MOV qword ptr [RBX + 0x8],RDX
00e11e45  833d9477480100          CMP dword ptr [0x022995e0],0x0
00e11e4c  7410                    JZ 0x00e11e5e
00e11e4e  e86d1e66ff              CALL 0x00473cc0
00e11e53  498903                  MOV qword ptr [R11],RAX
00e11e56  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00e11e5a  49895308                MOV qword ptr [R11 + 0x8],RDX
00e11e5e  48894310                MOV qword ptr [RBX + 0x10],RAX
00e11e62  488b01                  MOV RAX,qword ptr [RCX]
00e11e65  488903                  MOV qword ptr [RBX],RAX
00e11e68  e893646cff              CALL 0x004d8300
00e11e6d  488bbc24f0020000        MOV RDI,qword ptr [RSP + 0x2f0]
00e11e75  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e11e7d  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e11e85  e8b65d6cff              CALL 0x004d7c40
00e11e8a  4889c1                  MOV RCX,RAX
00e11e8d  48c1f83f                SAR RAX,0x3f
00e11e91  4889c2                  MOV RDX,RAX
00e11e94  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e11e9e  4889d3                  MOV RBX,RDX
00e11ea1  48f7e9                  IMUL RCX
00e11ea4  48c1fa12                SAR RDX,0x12
00e11ea8  4829da                  SUB RDX,RBX
00e11eab  4889d0                  MOV RAX,RDX
00e11eae  e8eddd5fff              CALL 0x0040fca0
00e11eb3  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e11ebb  488b09                  MOV RCX,qword ptr [RCX]
00e11ebe  488d1ddb1d2f00          LEA RBX,[0x1103ca0]
00e11ec5  488d3d34881200          LEA RDI,[0xf3a700]
00e11ecc  4889c6                  MOV RSI,RAX
00e11ecf  4889c8                  MOV RAX,RCX
00e11ed2  b914000000              MOV ECX,0x14
00e11ed7  e8e41ad8ff              CALL 0x00b939c0
00e11edc  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e11ee4  e8977b0100              CALL 0x00e29a80
00e11ee9  4881c418060000          ADD RSP,0x618
00e11ef0  5d                      POP RBP
00e11ef1  c3                      RET
00e11f01  e83afe65ff              CALL 0x00471d40
00e11f06  e935fcffff              JMP 0x00e11b40
