// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func1
// function_id: FUNC-0xe9e3a0
// entry: 0xe9e3a0  body_end(excl): 0xe9e749
// instructions: 158

00e9e3a0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00e9e3a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9e3ac  0f868d030000            JBE 0x00e9e73f
00e9e3b2  55                      PUSH RBP
00e9e3b3  4889e5                  MOV RBP,RSP
00e9e3b6  4881ec00060000          SUB RSP,0x600
00e9e3bd  66440fd6bc24f8050000    MOVQ qword ptr [RSP + 0x5f8],XMM15
00e9e3c7  c68424cf02000000        MOV byte ptr [RSP + 0x2cf],0x0
00e9e3cf  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e9e3d3  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e9e3db  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e9e3df  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e9e3e7  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e9e3eb  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00e9e3f3  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e9e3f7  4889b42400030000        MOV qword ptr [RSP + 0x300],RSI
00e9e3ff  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00e9e403  4889bc2428030000        MOV qword ptr [RSP + 0x328],RDI
00e9e40b  4c8d4708                LEA R8,[RDI + 0x8]
00e9e40f  4c89842420030000        MOV qword ptr [RSP + 0x320],R8
00e9e417  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e9e41b  4c898c2438030000        MOV qword ptr [RSP + 0x338],R9
00e9e423  4c8b5220                MOV R10,qword ptr [RDX + 0x20]
00e9e427  4c89942440030000        MOV qword ptr [RSP + 0x340],R10
00e9e42f  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00e9e433  48899424f8020000        MOV qword ptr [RSP + 0x2f8],RDX
00e9e43b  4c8d1d4618b200          LEA R11,[0x19bfc88]
00e9e442  4c899c24f8050000        MOV qword ptr [RSP + 0x5f8],R11
00e9e44a  c68424cf02000001        MOV byte ptr [RSP + 0x2cf],0x1
00e9e452  e8a99e63ff              CALL 0x004d8300
00e9e457  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e9e45f  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e9e467  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e9e46f  488d056a752200          LEA RAX,[0x10c59e0]
00e9e476  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e9e47e  6690                    NOP
00e9e480  e83b1657ff              CALL 0x0040fac0
00e9e485  4889c3                  MOV RBX,RAX
00e9e488  488d0551752200          LEA RAX,[0x10c59e0]
00e9e48f  e8cc3768ff              CALL 0x00521c60
00e9e494  488d3dc5720700          LEA RDI,[0xf15760]
00e9e49b  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e9e4a3  e858cf67ff              CALL 0x0051b400
00e9e4a8  440f11bc24a0040000      MOVUPS xmmword ptr [RSP + 0x4a0],XMM15
00e9e4b1  488dbc24a8040000        LEA RDI,[RSP + 0x4a8]
00e9e4b9  488d7fd0                LEA RDI,[RDI + -0x30]
00e9e4bd  0f1f00                  NOP dword ptr [RAX]
00e9e4c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e4c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e4ca  e8655e5dff              CALL 0x00474334
00e9e4cf  488b6d00                MOV RBP,qword ptr [RBP]
00e9e4d3  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e9e4db  488b08                  MOV RCX,qword ptr [RAX]
00e9e4de  48890c24                MOV qword ptr [RSP],RCX
00e9e4e2  488d7c2408              LEA RDI,[RSP + 0x8]
00e9e4e7  488bb42420030000        MOV RSI,qword ptr [RSP + 0x320]
00e9e4ef  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e4f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e9e500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e505  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e50a  e80b615dff              CALL 0x0047461a
00e9e50f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e513  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e9e51b  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e9e523  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00e9e52b  e8d04fffff              CALL 0x00e93500
00e9e530  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e9e538  48899424a0040000        MOV qword ptr [RSP + 0x4a0],RDX
00e9e540  488dbc24a8040000        LEA RDI,[RSP + 0x4a8]
00e9e548  488db42460010000        LEA RSI,[RSP + 0x160]
00e9e550  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e559  0f1f8000000000          NOP dword ptr [RAX]
00e9e560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e565  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e56a  e8ab605dff              CALL 0x0047461a
00e9e56f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e573  488b9424a0040000        MOV RDX,qword ptr [RSP + 0x4a0]
00e9e57b  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e9e583  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e9e58b  488db424a8040000        LEA RSI,[RSP + 0x4a8]
00e9e593  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e59c  0f1f4000                NOP dword ptr [RAX]
00e9e5a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e5a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e5aa  e86b605dff              CALL 0x0047461a
00e9e5af  488b6d00                MOV RBP,qword ptr [RBP]
00e9e5b3  833d26b03f0100          CMP dword ptr [0x022995e0],0x0
00e9e5ba  744c                    JZ 0x00e9e608
00e9e5bc  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e9e5c4  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e9e5cc  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00e9e5d4  488d0505742200          LEA RAX,[0x10c59e0]
00e9e5db  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e9e5e3  488d8c2448030000        LEA RCX,[RSP + 0x348]
00e9e5eb  e830a557ff              CALL 0x00418b20
00e9e5f0  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e9e5f8  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e9e600  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e9e608  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e9e610  4c8b842428030000        MOV R8,qword ptr [RSP + 0x328]
00e9e618  498910                  MOV qword ptr [R8],RDX
00e9e61b  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00e9e623  488db42450030000        LEA RSI,[RSP + 0x350]
00e9e62b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e630  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e635  e8e05f5dff              CALL 0x0047461a
00e9e63a  488b6d00                MOV RBP,qword ptr [RBP]
00e9e63e  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e9e646  488902                  MOV qword ptr [RDX],RAX
00e9e649  833d90af3f0100          CMP dword ptr [0x022995e0],0x0
00e9e650  7410                    JZ 0x00e9e662
00e9e652  e869565dff              CALL 0x00473cc0
00e9e657  49891b                  MOV qword ptr [R11],RBX
00e9e65a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9e65e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9e662  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e9e666  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e9e66e  48890a                  MOV qword ptr [RDX],RCX
00e9e671  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00e9e679  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e9e681  e83a8ee7ff              CALL 0x00d174c0
00e9e686  84c0                    TEST AL,AL
00e9e688  757d                    JNZ 0x00e9e707
00e9e68a  e8719c63ff              CALL 0x004d8300
00e9e68f  488bbc24e0020000        MOV RDI,qword ptr [RSP + 0x2e0]
00e9e697  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e9e69f  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e9e6a7  e8949563ff              CALL 0x004d7c40
00e9e6ac  4889c1                  MOV RCX,RAX
00e9e6af  48c1f83f                SAR RAX,0x3f
00e9e6b3  4889c2                  MOV RDX,RAX
00e9e6b6  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e9e6c0  4889d3                  MOV RBX,RDX
00e9e6c3  48f7e9                  IMUL RCX
00e9e6c6  48c1fa12                SAR RDX,0x12
00e9e6ca  4829da                  SUB RDX,RBX
00e9e6cd  4889d0                  MOV RAX,RDX
00e9e6d0  e8cb1557ff              CALL 0x0040fca0
00e9e6d5  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e9e6dd  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e9e6e4  488d1d2c8c2600          LEA RBX,[0x1107317]
00e9e6eb  488d3d0ec00900          LEA RDI,[0xf3a700]
00e9e6f2  4889c6                  MOV RSI,RAX
00e9e6f5  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e9e6fd  4889ca                  MOV RDX,RCX
00e9e700  b917000000              MOV ECX,0x17
00e9e705  ffd2                    CALL RDX
00e9e707  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e9e70f  488d1da2f1c400          LEA RBX,[0x1aed8b8]
00e9e716  e8c5bd56ff              CALL 0x0040a4e0
00e9e71b  c68424cf02000000        MOV byte ptr [RSP + 0x2cf],0x0
00e9e723  e818270000              CALL 0x00ea0e40
00e9e728  4881c400060000          ADD RSP,0x600
00e9e72f  5d                      POP RBP
00e9e730  c3                      RET
00e9e73f  90                      NOP
00e9e740  e8fb355dff              CALL 0x00471d40
00e9e745  e956fcffff              JMP 0x00e9e3a0
