// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Del.func1
// function_id: FUNC-0xa5f120
// entry: 0xa5f120  body_end(excl): 0xa5f28a
// instructions: 85

00a5f120  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5f124  0f8657010000            JBE 0x00a5f281
00a5f12a  55                      PUSH RBP
00a5f12b  4889e5                  MOV RBP,RSP
00a5f12e  4883ec48                SUB RSP,0x48
00a5f132  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f136  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00a5f13a  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00a5f13e  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00a5f142  488b7a28                MOV RDI,qword ptr [RDX + 0x28]
00a5f146  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00a5f14a  48833800                CMP qword ptr [RAX],0x0
00a5f14e  0f8427010000            JZ 0x00a5f27b
00a5f154  4889442430              MOV qword ptr [RSP + 0x30],RAX
00a5f159  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5f15e  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00a5f163  4889742420              MOV qword ptr [RSP + 0x20],RSI
00a5f168  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00a5f16d  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00a5f172  e8099affff              CALL 0x00a58b80
00a5f177  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00a5f17c  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f180  48895a08                MOV qword ptr [RDX + 0x8],RBX
00a5f184  833d55a4830100          CMP dword ptr [0x022995e0],0x0
00a5f18b  740f                    JZ 0x00a5f19c
00a5f18d  e82e4ba1ff              CALL 0x00473cc0
00a5f192  498903                  MOV qword ptr [R11],RAX
00a5f195  488b32                  MOV RSI,qword ptr [RDX]
00a5f198  49897308                MOV qword ptr [R11 + 0x8],RSI
00a5f19c  488902                  MOV qword ptr [RDX],RAX
00a5f19f  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f1a3  48c7421803000000        MOV qword ptr [RDX + 0x18],0x3
00a5f1ab  833d2ea4830100          CMP dword ptr [0x022995e0],0x0
00a5f1b2  740c                    JZ 0x00a5f1c0
00a5f1b4  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00a5f1b8  e8e34aa1ff              CALL 0x00473ca0
00a5f1bd  498933                  MOV qword ptr [R11],RSI
00a5f1c0  488d3576a76800          LEA RSI,[0x10e993d]
00a5f1c7  48897210                MOV qword ptr [RDX + 0x10],RSI
00a5f1cb  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f1cf  488b742418              MOV RSI,qword ptr [RSP + 0x18]
00a5f1d4  48897228                MOV qword ptr [RDX + 0x28],RSI
00a5f1d8  833d01a4830100          CMP dword ptr [0x022995e0],0x0
00a5f1df  90                      NOP
00a5f1e0  7507                    JNZ 0x00a5f1e9
00a5f1e2  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f1e7  eb15                    JMP 0x00a5f1fe
00a5f1e9  e8d24aa1ff              CALL 0x00473cc0
00a5f1ee  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f1f3  498933                  MOV qword ptr [R11],RSI
00a5f1f6  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00a5f1fa  49897b08                MOV qword ptr [R11 + 0x8],RDI
00a5f1fe  48897220                MOV qword ptr [RDX + 0x20],RSI
00a5f202  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00a5f207  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00a5f20c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00a5f211  e80a8ca7ff              CALL 0x004d7e20
00a5f216  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00a5f21b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00a5f21f  4889c7                  MOV RDI,RAX
00a5f222  48c1f83f                SAR RAX,0x3f
00a5f226  4889c1                  MOV RCX,RAX
00a5f229  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00a5f233  4889d3                  MOV RBX,RDX
00a5f236  48f7ef                  IMUL RDI
00a5f239  48c1fa1c                SAR RDX,0x1c
00a5f23d  4829ca                  SUB RDX,RCX
00a5f240  4c69c200ca9a3b          IMUL R8,RDX,0x3b9aca00
00a5f247  4c29c7                  SUB RDI,R8
00a5f24a  0f57c0                  XORPS XMM0,XMM0
00a5f24d  f2480f2ac2              CVTSI2SD XMM0,RDX
00a5f252  0f57c9                  XORPS XMM1,XMM1
00a5f255  f2480f2acf              CVTSI2SD XMM1,RDI
00a5f25a  f20f1015261c0901        MOVSD XMM2,qword ptr [0x01af0e88]
00a5f262  f20f5eca                DIVSD XMM1,XMM2
00a5f266  f20f58c1                ADDSD XMM0,XMM1
00a5f26a  f20f114648              MOVSD qword ptr [RSI + 0x48],XMM0
00a5f26f  488b03                  MOV RAX,qword ptr [RBX]
00a5f272  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00a5f276  e8c5e0ffff              CALL 0x00a5d340
00a5f27b  4883c448                ADD RSP,0x48
00a5f27f  5d                      POP RBP
00a5f280  c3                      RET
00a5f281  e8ba2aa1ff              CALL 0x00471d40
00a5f286  e995feffff              JMP 0x00a5f120
