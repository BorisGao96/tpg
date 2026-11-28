// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func2
// function_id: FUNC-0xe063a0
// entry: 0xe063a0  body_end(excl): 0xe0676a
// instructions: 170

00e063a0  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e063a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e063ac  0f86af030000            JBE 0x00e06761
00e063b2  55                      PUSH RBP
00e063b3  4889e5                  MOV RBP,RSP
00e063b6  4881ec18060000          SUB RSP,0x618
00e063bd  66440fd6bc2410060000    MOVQ qword ptr [RSP + 0x610],XMM15
00e063c7  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e063cf  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e063d3  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e063db  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e063df  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e063e7  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e063eb  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e063f3  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e063f7  4889b42458030000        MOV qword ptr [RSP + 0x358],RSI
00e063ff  488d7b08                LEA RDI,[RBX + 0x8]
00e06403  4889bc2428030000        MOV qword ptr [RSP + 0x328],RDI
00e0640b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e0640f  4c89842438030000        MOV qword ptr [RSP + 0x338],R8
00e06417  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00e0641b  4c898c2450030000        MOV qword ptr [RSP + 0x350],R9
00e06423  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e06427  4c89942430030000        MOV qword ptr [RSP + 0x330],R10
00e0642f  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e06433  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e0643b  4c8d1daea5bb00          LEA R11,[0x19c09f0]
00e06442  4c899c2410060000        MOV qword ptr [RSP + 0x610],R11
00e0644a  c68424d702000001        MOV byte ptr [RSP + 0x2d7],0x1
00e06452  e8a91e6dff              CALL 0x004d8300
00e06457  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e0645f  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e06467  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e0646f  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e06478  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e06480  488d7fd0                LEA RDI,[RDI + -0x30]
00e06484  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06489  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0648e  e8a1de66ff              CALL 0x00474334
00e06493  488b6d00                MOV RBP,qword ptr [RBP]
00e06497  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e0649f  488b32                  MOV RSI,qword ptr [RDX]
00e064a2  48893424                MOV qword ptr [RSP],RSI
00e064a6  488d7c2408              LEA RDI,[RSP + 0x8]
00e064ab  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e064b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e064bc  0f1f4000                NOP dword ptr [RAX]
00e064c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e064c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e064ca  e84be166ff              CALL 0x0047461a
00e064cf  488b6d00                MOV RBP,qword ptr [RBP]
00e064d3  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00e064db  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e064e3  488d1d2ed4d000          LEA RBX,[0x1b13918]
00e064ea  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e064f2  e8e9c5ffff              CALL 0x00e02ae0
00e064f7  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e064ff  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e06507  4889fa                  MOV RDX,RDI
00e0650a  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e06512  4989f0                  MOV R8,RSI
00e06515  488db42460010000        LEA RSI,[RSP + 0x160]
00e0651d  0f1f00                  NOP dword ptr [RAX]
00e06520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06525  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0652a  e8ebe066ff              CALL 0x0047461a
00e0652f  488b6d00                MOV RBP,qword ptr [RBP]
00e06533  488bb42460030000        MOV RSI,qword ptr [RSP + 0x360]
00e0653b  4889b424b8040000        MOV qword ptr [RSP + 0x4b8],RSI
00e06543  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e0654b  488db42468030000        LEA RSI,[RSP + 0x368]
00e06553  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0655c  0f1f4000                NOP dword ptr [RAX]
00e06560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06565  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0656a  e8abe066ff              CALL 0x0047461a
00e0656f  488b6d00                MOV RBP,qword ptr [RBP]
00e06573  833d6630490100          CMP dword ptr [0x022995e0],0x0
00e0657a  7471                    JZ 0x00e065ed
00e0657c  4c898424e0020000        MOV qword ptr [RSP + 0x2e0],R8
00e06584  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e0658c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e06594  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e0659c  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e065a4  488d0535f42b00          LEA RAX,[0x10c59e0]
00e065ab  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e065b3  488d8c24b8040000        LEA RCX,[RSP + 0x4b8]
00e065bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e065c0  e85b2561ff              CALL 0x00418b20
00e065c5  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e065cd  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e065d5  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e065dd  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e065e5  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e065ed  4c8b8c24b8040000        MOV R9,qword ptr [RSP + 0x4b8]
00e065f5  4c8b942448030000        MOV R10,qword ptr [RSP + 0x348]
00e065fd  4d890a                  MOV qword ptr [R10],R9
00e06600  488bbc2428030000        MOV RDI,qword ptr [RSP + 0x328]
00e06608  488db424c0040000        LEA RSI,[RSP + 0x4c0]
00e06610  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e06619  0f1f8000000000          NOP dword ptr [RAX]
00e06620  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06625  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0662a  e8ebdf66ff              CALL 0x0047461a
00e0662f  488b6d00                MOV RBP,qword ptr [RBP]
00e06633  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e0663b  49895908                MOV qword ptr [R9 + 0x8],RBX
00e0663f  833d9a2f490100          CMP dword ptr [0x022995e0],0x0
00e06646  740f                    JZ 0x00e06657
00e06648  e873d666ff              CALL 0x00473cc0
00e0664d  498903                  MOV qword ptr [R11],RAX
00e06650  498b19                  MOV RBX,qword ptr [R9]
00e06653  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e06657  498901                  MOV qword ptr [R9],RAX
00e0665a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e06662  488908                  MOV qword ptr [RAX],RCX
00e06665  833d742f490100          CMP dword ptr [0x022995e0],0x0
00e0666c  7410                    JZ 0x00e0667e
00e0666e  e84dd666ff              CALL 0x00473cc0
00e06673  498913                  MOV qword ptr [R11],RDX
00e06676  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e0667a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e0667e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e06682  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e0668a  4c8901                  MOV qword ptr [RCX],R8
00e0668d  488b10                  MOV RDX,qword ptr [RAX]
00e06690  4885d2                  TEST RDX,RDX
00e06693  7433                    JZ 0x00e066c8
00e06695  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00e06699  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e066a1  48895308                MOV qword ptr [RBX + 0x8],RDX
00e066a5  833d342f490100          CMP dword ptr [0x022995e0],0x0
00e066ac  7410                    JZ 0x00e066be
00e066ae  e80dd666ff              CALL 0x00473cc0
00e066b3  498903                  MOV qword ptr [R11],RAX
00e066b6  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00e066ba  49895308                MOV qword ptr [R11 + 0x8],RDX
00e066be  48894310                MOV qword ptr [RBX + 0x10],RAX
00e066c2  488b01                  MOV RAX,qword ptr [RCX]
00e066c5  488903                  MOV qword ptr [RBX],RAX
00e066c8  e8331c6dff              CALL 0x004d8300
00e066cd  488bbc24f0020000        MOV RDI,qword ptr [RSP + 0x2f0]
00e066d5  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e066dd  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e066e5  e856156dff              CALL 0x004d7c40
00e066ea  4889c1                  MOV RCX,RAX
00e066ed  48c1f83f                SAR RAX,0x3f
00e066f1  4889c2                  MOV RDX,RAX
00e066f4  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e066fe  4889d3                  MOV RBX,RDX
00e06701  48f7e9                  IMUL RCX
00e06704  48c1fa12                SAR RDX,0x12
00e06708  4829da                  SUB RDX,RBX
00e0670b  4889d0                  MOV RAX,RDX
00e0670e  e88d9560ff              CALL 0x0040fca0
00e06713  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e0671b  488b09                  MOV RCX,qword ptr [RCX]
00e0671e  488d1d7bd52f00          LEA RBX,[0x1103ca0]
00e06725  488d3dd43f1300          LEA RDI,[0xf3a700]
00e0672c  4889c6                  MOV RSI,RAX
00e0672f  4889c8                  MOV RAX,RCX
00e06732  b914000000              MOV ECX,0x14
00e06737  e884d2d8ff              CALL 0x00b939c0
00e0673c  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e06744  e897360200              CALL 0x00e29de0
00e06749  4881c418060000          ADD RSP,0x618
00e06750  5d                      POP RBP
00e06751  c3                      RET
00e06761  e8dab566ff              CALL 0x00471d40
00e06766  e935fcffff              JMP 0x00e063a0
