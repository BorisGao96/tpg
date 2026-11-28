// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).reportToolCallMessages
// function_id: FUNC-0xdf5d00
// entry: 0xdf5d00  body_end(excl): 0xdf613e
// instructions: 205

00df5d00  4c8da42438faffff        LEA R12,[RSP + -0x5c8]
00df5d08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df5d0c  0f86e7030000            JBE 0x00df60f9
00df5d12  55                      PUSH RBP
00df5d13  4889e5                  MOV RBP,RSP
00df5d16  4881ec40060000          SUB RSP,0x640
00df5d1d  48899c2458060000        MOV qword ptr [RSP + 0x658],RBX
00df5d25  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00df5d2d  4889bc2468060000        MOV qword ptr [RSP + 0x668],RDI
00df5d35  48ffce                  DEC RSI
00df5d38  eb06                    JMP 0x00df5d40
00df5d3a  48ffce                  DEC RSI
00df5d3d  0f1f00                  NOP dword ptr [RAX]
00df5d40  4885f6                  TEST RSI,RSI
00df5d43  7c1f                    JL 0x00df5d64
00df5d45  4c6bce70                IMUL R9,RSI,0x70
00df5d49  4e8b540f08              MOV R10,qword ptr [RDI + R9*0x1 + 0x8]
00df5d4e  4e8b0c0f                MOV R9,qword ptr [RDI + R9*0x1]
00df5d52  4983fa04                CMP R10,0x4
00df5d56  75e2                    JNZ 0x00df5d3a
00df5d58  418139746f6f6c          CMP dword ptr [R9],0x6c6f6f74
00df5d5f  90                      NOP
00df5d60  75d8                    JNZ 0x00df5d3a
00df5d62  eb07                    JMP 0x00df5d6b
00df5d64  48c7c6ffffffff          MOV RSI,-0x1
00df5d6b  4885f6                  TEST RSI,RSI
00df5d6e  0f8e65030000            JLE 0x00df60d9
00df5d74  4c8d4e01                LEA R9,[RSI + 0x1]
00df5d78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00df5d80  4d39c8                  CMP R8,R9
00df5d83  0f8264030000            JC 0x00df60ed
00df5d89  488d56ff                LEA RDX,[RSI + -0x1]
00df5d8d  4939d1                  CMP R9,RDX
00df5d90  0f824c030000            JC 0x00df60e2
00df5d96  4889842450060000        MOV qword ptr [RSP + 0x650],RAX
00df5d9e  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00df5da6  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00df5dae  4889bc2468060000        MOV qword ptr [RSP + 0x668],RDI
00df5db6  4c89842478060000        MOV qword ptr [RSP + 0x678],R8
00df5dbe  4889b42408020000        MOV qword ptr [RSP + 0x208],RSI
00df5dc6  488d05530b2600          LEA RAX,[0x1056920]
00df5dcd  e8aec561ff              CALL 0x00412380
00df5dd2  48c7404802000000        MOV qword ptr [RAX + 0x48],0x2
00df5dda  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00df5de2  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00df5dea  4829d1                  SUB RCX,RDX
00df5ded  48ffc1                  INC RCX
00df5df0  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00df5df8  48894850                MOV qword ptr [RAX + 0x50],RCX
00df5dfc  48f7d9                  NEG RCX
00df5dff  48c1f93f                SAR RCX,0x3f
00df5e03  486bd270                IMUL RDX,RDX,0x70
00df5e07  4883c290                ADD RDX,-0x70
00df5e0b  4821ca                  AND RDX,RCX
00df5e0e  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00df5e16  4801d1                  ADD RCX,RDX
00df5e19  833dc0374a0100          CMP dword ptr [0x022995e0],0x0
00df5e20  7408                    JZ 0x00df5e2a
00df5e22  e879de67ff              CALL 0x00473ca0
00df5e27  49890b                  MOV qword ptr [R11],RCX
00df5e2a  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00df5e32  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00df5e3a  48894840                MOV qword ptr [RAX + 0x40],RCX
00df5e3e  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00df5e46  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00df5e4e  e86d16f2ff              CALL 0x00d174c0
00df5e53  84c0                    TEST AL,AL
00df5e55  7535                    JNZ 0x00df5e8c
00df5e57  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00df5e5f  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00df5e66  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00df5e6e  488d1dc0ab3000          LEA RBX,[0x1100a35]
00df5e75  b912000000              MOV ECX,0x12
00df5e7a  488d3d5f021200          LEA RDI,[0xf160e0]
00df5e81  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00df5e89  41ffd0                  CALL R8
00df5e8c  488b0ded0a4501          MOV RCX,qword ptr [0x02246980]
00df5e93  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00df5e9b  488b15e60a4501          MOV RDX,qword ptr [0x02246988]
00df5ea2  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00df5eaa  488b35df0a4501          MOV RSI,qword ptr [0x02246990]
00df5eb1  4889b42418020000        MOV qword ptr [RSP + 0x218],RSI
00df5eb9  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00df5ec1  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00df5ec9  e8d241f2ff              CALL 0x00d1a0a0
00df5ece  84c0                    TEST AL,AL
00df5ed0  751d                    JNZ 0x00df5eef
00df5ed2  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00df5eda  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00df5ee2  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00df5eea  e9bd000000              JMP 0x00df5fac
00df5eef  488dbc2440040000        LEA RDI,[RSP + 0x440]
00df5ef7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df5f00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df5f05  488d6c24f0              LEA RBP,[RSP + -0x10]
00df5f0a  e8e9e367ff              CALL 0x004742f8
00df5f0f  488b6d00                MOV RBP,qword ptr [RBP]
00df5f13  e84812f2ff              CALL 0x00d17160
00df5f18  488dbc2440040000        LEA RDI,[RSP + 0x440]
00df5f20  4889e6                  MOV RSI,RSP
00df5f23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df5f28  488d6c24f0              LEA RBP,[RSP + -0x10]
00df5f2d  e84ee667ff              CALL 0x00474580
00df5f32  488b6d00                MOV RBP,qword ptr [RBP]
00df5f36  488dbc2440020000        LEA RDI,[RSP + 0x240]
00df5f3e  488db42440040000        LEA RSI,[RSP + 0x440]
00df5f46  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df5f4b  488d6c24f0              LEA RBP,[RSP + -0x10]
00df5f50  e82be667ff              CALL 0x00474580
00df5f55  488b6d00                MOV RBP,qword ptr [RBP]
00df5f59  4885c0                  TEST RAX,RAX
00df5f5c  741a                    JZ 0x00df5f78
00df5f5e  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00df5f66  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00df5f6e  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00df5f76  eb34                    JMP 0x00df5fac
00df5f78  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00df5f80  4885c9                  TEST RCX,RCX
00df5f83  7412                    JZ 0x00df5f97
00df5f85  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00df5f8d  488b9c24b0030000        MOV RBX,qword ptr [RSP + 0x3b0]
00df5f95  eb15                    JMP 0x00df5fac
00df5f97  488b1de2094501          MOV RBX,qword ptr [0x02246980]
00df5f9e  488b0de3094501          MOV RCX,qword ptr [0x02246988]
00df5fa5  488b15e4094501          MOV RDX,qword ptr [0x02246990]
00df5fac  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00df5fb4  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00df5fbc  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00df5fc4  488d05d5b42600          LEA RAX,[0x10614a0]
00df5fcb  e8b0c361ff              CALL 0x00412380
00df5fd0  488d0d69010000          LEA RCX,[0xdf6140]
00df5fd7  488908                  MOV qword ptr [RAX],RCX
00df5fda  833dff354a0100          CMP dword ptr [0x022995e0],0x0
00df5fe1  750a                    JNZ 0x00df5fed
00df5fe3  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00df5feb  eb10                    JMP 0x00df5ffd
00df5fed  e8aedc67ff              CALL 0x00473ca0
00df5ff2  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00df5ffa  49890b                  MOV qword ptr [R11],RCX
00df5ffd  48894808                MOV qword ptr [RAX + 0x8],RCX
00df6001  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00df6009  48894810                MOV qword ptr [RAX + 0x10],RCX
00df600d  833dcc354a0100          CMP dword ptr [0x022995e0],0x0
00df6014  750c                    JNZ 0x00df6022
00df6016  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00df601e  6690                    NOP
00df6020  eb10                    JMP 0x00df6032
00df6022  e879dc67ff              CALL 0x00473ca0
00df6027  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00df602f  49890b                  MOV qword ptr [R11],RCX
00df6032  48894818                MOV qword ptr [RAX + 0x18],RCX
00df6036  48c7402802000000        MOV qword ptr [RAX + 0x28],0x2
00df603e  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00df6046  48894830                MOV qword ptr [RAX + 0x30],RCX
00df604a  833d8f354a0100          CMP dword ptr [0x022995e0],0x0
00df6051  750d                    JNZ 0x00df6060
00df6053  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00df605b  eb13                    JMP 0x00df6070
00df6060  e83bdc67ff              CALL 0x00473ca0
00df6065  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00df606d  49890b                  MOV qword ptr [R11],RCX
00df6070  48894820                MOV qword ptr [RAX + 0x20],RCX
00df6074  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00df607c  48894840                MOV qword ptr [RAX + 0x40],RCX
00df6080  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00df6088  48894848                MOV qword ptr [RAX + 0x48],RCX
00df608c  833d4d354a0100          CMP dword ptr [0x022995e0],0x0
00df6093  7512                    JNZ 0x00df60a7
00df6095  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00df609d  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00df60a5  eb1c                    JMP 0x00df60c3
00df60a7  e814dc67ff              CALL 0x00473cc0
00df60ac  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00df60b4  49890b                  MOV qword ptr [R11],RCX
00df60b7  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00df60bf  49895308                MOV qword ptr [R11 + 0x8],RDX
00df60c3  48894838                MOV qword ptr [RAX + 0x38],RCX
00df60c7  48895050                MOV qword ptr [RAX + 0x50],RDX
00df60cb  e8702465ff              CALL 0x00448540
00df60d0  4881c440060000          ADD RSP,0x640
00df60d7  5d                      POP RBP
00df60d8  c3                      RET
00df60d9  4881c440060000          ADD RSP,0x640
00df60e0  5d                      POP RBP
00df60e1  c3                      RET
00df60e2  4889d0                  MOV RAX,RDX
00df60e5  4c89c9                  MOV RCX,R9
00df60e8  e833e067ff              CALL 0x00474120
00df60ed  4c89c9                  MOV RCX,R9
00df60f0  4c89c2                  MOV RDX,R8
00df60f3  e8e8df67ff              CALL 0x004740e0
00df60f9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df60fe  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df6103  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df6108  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00df610d  4889742428              MOV qword ptr [RSP + 0x28],RSI
00df6112  4c89442430              MOV qword ptr [RSP + 0x30],R8
00df6117  e8c4bc67ff              CALL 0x00471de0
00df611c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df6121  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df6126  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df612b  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00df6130  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00df6135  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00df613a  e9c1fbffff              JMP 0x00df5d00
