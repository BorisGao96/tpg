// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func1
// function_id: FUNC-0xe06780
// entry: 0xe06780  body_end(excl): 0xe06b4a
// instructions: 170

00e06780  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e06788  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e0678c  0f86af030000            JBE 0x00e06b41
00e06792  55                      PUSH RBP
00e06793  4889e5                  MOV RBP,RSP
00e06796  4881ec18060000          SUB RSP,0x618
00e0679d  66440fd6bc2410060000    MOVQ qword ptr [RSP + 0x610],XMM15
00e067a7  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e067af  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e067b3  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e067bb  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e067bf  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e067c7  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e067cb  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e067d3  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e067d7  4889b42458030000        MOV qword ptr [RSP + 0x358],RSI
00e067df  488d7b08                LEA RDI,[RBX + 0x8]
00e067e3  4889bc2428030000        MOV qword ptr [RSP + 0x328],RDI
00e067eb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e067ef  4c89842438030000        MOV qword ptr [RSP + 0x338],R8
00e067f7  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00e067fb  4c898c2450030000        MOV qword ptr [RSP + 0x350],R9
00e06803  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e06807  4c89942430030000        MOV qword ptr [RSP + 0x330],R10
00e0680f  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e06813  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e0681b  4c8d1dc6a1bb00          LEA R11,[0x19c09e8]
00e06822  4c899c2410060000        MOV qword ptr [RSP + 0x610],R11
00e0682a  c68424d702000001        MOV byte ptr [RSP + 0x2d7],0x1
00e06832  e8c91a6dff              CALL 0x004d8300
00e06837  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e0683f  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e06847  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e0684f  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e06858  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e06860  488d7fd0                LEA RDI,[RDI + -0x30]
00e06864  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06869  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0686e  e8c1da66ff              CALL 0x00474334
00e06873  488b6d00                MOV RBP,qword ptr [RBP]
00e06877  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e0687f  488b32                  MOV RSI,qword ptr [RDX]
00e06882  48893424                MOV qword ptr [RSP],RSI
00e06886  488d7c2408              LEA RDI,[RSP + 0x8]
00e0688b  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e06893  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0689c  0f1f4000                NOP dword ptr [RAX]
00e068a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e068a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e068aa  e86bdd66ff              CALL 0x0047461a
00e068af  488b6d00                MOV RBP,qword ptr [RBP]
00e068b3  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00e068bb  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e068c3  488d1d4ed0d000          LEA RBX,[0x1b13918]
00e068ca  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e068d2  e8c9b4ffff              CALL 0x00e01da0
00e068d7  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e068df  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e068e7  4889fa                  MOV RDX,RDI
00e068ea  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e068f2  4989f0                  MOV R8,RSI
00e068f5  488db42460010000        LEA RSI,[RSP + 0x160]
00e068fd  0f1f00                  NOP dword ptr [RAX]
00e06900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0690a  e80bdd66ff              CALL 0x0047461a
00e0690f  488b6d00                MOV RBP,qword ptr [RBP]
00e06913  488bb42460030000        MOV RSI,qword ptr [RSP + 0x360]
00e0691b  4889b424b8040000        MOV qword ptr [RSP + 0x4b8],RSI
00e06923  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e0692b  488db42468030000        LEA RSI,[RSP + 0x368]
00e06933  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0693c  0f1f4000                NOP dword ptr [RAX]
00e06940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0694a  e8cbdc66ff              CALL 0x0047461a
00e0694f  488b6d00                MOV RBP,qword ptr [RBP]
00e06953  833d862c490100          CMP dword ptr [0x022995e0],0x0
00e0695a  7471                    JZ 0x00e069cd
00e0695c  4c898424e0020000        MOV qword ptr [RSP + 0x2e0],R8
00e06964  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e0696c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e06974  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e0697c  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e06984  488d0555f02b00          LEA RAX,[0x10c59e0]
00e0698b  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e06993  488d8c24b8040000        LEA RCX,[RSP + 0x4b8]
00e0699b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e069a0  e87b2161ff              CALL 0x00418b20
00e069a5  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e069ad  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e069b5  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e069bd  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e069c5  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e069cd  4c8b8c24b8040000        MOV R9,qword ptr [RSP + 0x4b8]
00e069d5  4c8b942448030000        MOV R10,qword ptr [RSP + 0x348]
00e069dd  4d890a                  MOV qword ptr [R10],R9
00e069e0  488bbc2428030000        MOV RDI,qword ptr [RSP + 0x328]
00e069e8  488db424c0040000        LEA RSI,[RSP + 0x4c0]
00e069f0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e069f9  0f1f8000000000          NOP dword ptr [RAX]
00e06a00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e06a05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e06a0a  e80bdc66ff              CALL 0x0047461a
00e06a0f  488b6d00                MOV RBP,qword ptr [RBP]
00e06a13  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e06a1b  49895908                MOV qword ptr [R9 + 0x8],RBX
00e06a1f  833dba2b490100          CMP dword ptr [0x022995e0],0x0
00e06a26  740f                    JZ 0x00e06a37
00e06a28  e893d266ff              CALL 0x00473cc0
00e06a2d  498903                  MOV qword ptr [R11],RAX
00e06a30  498b19                  MOV RBX,qword ptr [R9]
00e06a33  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e06a37  498901                  MOV qword ptr [R9],RAX
00e06a3a  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e06a42  488908                  MOV qword ptr [RAX],RCX
00e06a45  833d942b490100          CMP dword ptr [0x022995e0],0x0
00e06a4c  7410                    JZ 0x00e06a5e
00e06a4e  e86dd266ff              CALL 0x00473cc0
00e06a53  498913                  MOV qword ptr [R11],RDX
00e06a56  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e06a5a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e06a5e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e06a62  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e06a6a  4c8901                  MOV qword ptr [RCX],R8
00e06a6d  488b10                  MOV RDX,qword ptr [RAX]
00e06a70  4885d2                  TEST RDX,RDX
00e06a73  7433                    JZ 0x00e06aa8
00e06a75  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00e06a79  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e06a81  48895308                MOV qword ptr [RBX + 0x8],RDX
00e06a85  833d542b490100          CMP dword ptr [0x022995e0],0x0
00e06a8c  7410                    JZ 0x00e06a9e
00e06a8e  e82dd266ff              CALL 0x00473cc0
00e06a93  498903                  MOV qword ptr [R11],RAX
00e06a96  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00e06a9a  49895308                MOV qword ptr [R11 + 0x8],RDX
00e06a9e  48894310                MOV qword ptr [RBX + 0x10],RAX
00e06aa2  488b01                  MOV RAX,qword ptr [RCX]
00e06aa5  488903                  MOV qword ptr [RBX],RAX
00e06aa8  e853186dff              CALL 0x004d8300
00e06aad  488bbc24f0020000        MOV RDI,qword ptr [RSP + 0x2f0]
00e06ab5  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e06abd  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e06ac5  e876116dff              CALL 0x004d7c40
00e06aca  4889c1                  MOV RCX,RAX
00e06acd  48c1f83f                SAR RAX,0x3f
00e06ad1  4889c2                  MOV RDX,RAX
00e06ad4  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e06ade  4889d3                  MOV RBX,RDX
00e06ae1  48f7e9                  IMUL RCX
00e06ae4  48c1fa12                SAR RDX,0x12
00e06ae8  4829da                  SUB RDX,RBX
00e06aeb  4889d0                  MOV RAX,RDX
00e06aee  e8ad9160ff              CALL 0x0040fca0
00e06af3  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e06afb  488b09                  MOV RCX,qword ptr [RCX]
00e06afe  488d1dd3272f00          LEA RBX,[0x10f92d8]
00e06b05  488d3df43b1300          LEA RDI,[0xf3a700]
00e06b0c  4889c6                  MOV RSI,RAX
00e06b0f  4889c8                  MOV RAX,RCX
00e06b12  b90b000000              MOV ECX,0xb
00e06b17  e8a4ced8ff              CALL 0x00b939c0
00e06b1c  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e06b24  e897310200              CALL 0x00e29cc0
00e06b29  4881c418060000          ADD RSP,0x618
00e06b30  5d                      POP RBP
00e06b31  c3                      RET
00e06b41  e8fab166ff              CALL 0x00471d40
00e06b46  e935fcffff              JMP 0x00e06780
