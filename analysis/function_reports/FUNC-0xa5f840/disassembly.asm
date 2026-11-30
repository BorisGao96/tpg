// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).IncrBy.func1
// function_id: FUNC-0xa5f840
// entry: 0xa5f840  body_end(excl): 0xa5f9aa
// instructions: 85

00a5f840  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5f844  0f8657010000            JBE 0x00a5f9a1
00a5f84a  55                      PUSH RBP
00a5f84b  4889e5                  MOV RBP,RSP
00a5f84e  4883ec48                SUB RSP,0x48
00a5f852  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f856  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00a5f85a  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00a5f85e  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00a5f862  488b7a28                MOV RDI,qword ptr [RDX + 0x28]
00a5f866  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00a5f86a  48833800                CMP qword ptr [RAX],0x0
00a5f86e  0f8427010000            JZ 0x00a5f99b
00a5f874  4889442430              MOV qword ptr [RSP + 0x30],RAX
00a5f879  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5f87e  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00a5f883  4889742420              MOV qword ptr [RSP + 0x20],RSI
00a5f888  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00a5f88d  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00a5f892  e8e992ffff              CALL 0x00a58b80
00a5f897  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00a5f89c  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f8a0  48895a08                MOV qword ptr [RDX + 0x8],RBX
00a5f8a4  833d359d830100          CMP dword ptr [0x022995e0],0x0
00a5f8ab  740f                    JZ 0x00a5f8bc
00a5f8ad  e80e44a1ff              CALL 0x00473cc0
00a5f8b2  498903                  MOV qword ptr [R11],RAX
00a5f8b5  488b32                  MOV RSI,qword ptr [RDX]
00a5f8b8  49897308                MOV qword ptr [R11 + 0x8],RSI
00a5f8bc  488902                  MOV qword ptr [RDX],RAX
00a5f8bf  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f8c3  48c7421806000000        MOV qword ptr [RDX + 0x18],0x6
00a5f8cb  833d0e9d830100          CMP dword ptr [0x022995e0],0x0
00a5f8d2  740c                    JZ 0x00a5f8e0
00a5f8d4  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00a5f8d8  e8c343a1ff              CALL 0x00473ca0
00a5f8dd  498933                  MOV qword ptr [R11],RSI
00a5f8e0  488d35072c6900          LEA RSI,[0x10f24ee]
00a5f8e7  48897210                MOV qword ptr [RDX + 0x10],RSI
00a5f8eb  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f8ef  488b742418              MOV RSI,qword ptr [RSP + 0x18]
00a5f8f4  48897228                MOV qword ptr [RDX + 0x28],RSI
00a5f8f8  833de19c830100          CMP dword ptr [0x022995e0],0x0
00a5f8ff  90                      NOP
00a5f900  7507                    JNZ 0x00a5f909
00a5f902  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f907  eb15                    JMP 0x00a5f91e
00a5f909  e8b243a1ff              CALL 0x00473cc0
00a5f90e  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f913  498933                  MOV qword ptr [R11],RSI
00a5f916  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00a5f91a  49897b08                MOV qword ptr [R11 + 0x8],RDI
00a5f91e  48897220                MOV qword ptr [RDX + 0x20],RSI
00a5f922  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00a5f927  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00a5f92c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00a5f931  e8ea84a7ff              CALL 0x004d7e20
00a5f936  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00a5f93b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00a5f93f  4889c7                  MOV RDI,RAX
00a5f942  48c1f83f                SAR RAX,0x3f
00a5f946  4889c1                  MOV RCX,RAX
00a5f949  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00a5f953  4889d3                  MOV RBX,RDX
00a5f956  48f7ef                  IMUL RDI
00a5f959  48c1fa1c                SAR RDX,0x1c
00a5f95d  4829ca                  SUB RDX,RCX
00a5f960  4c69c200ca9a3b          IMUL R8,RDX,0x3b9aca00
00a5f967  4c29c7                  SUB RDI,R8
00a5f96a  0f57c0                  XORPS XMM0,XMM0
00a5f96d  f2480f2ac2              CVTSI2SD XMM0,RDX
00a5f972  0f57c9                  XORPS XMM1,XMM1
00a5f975  f2480f2acf              CVTSI2SD XMM1,RDI
00a5f97a  f20f101506150901        MOVSD XMM2,qword ptr [0x01af0e88]
00a5f982  f20f5eca                DIVSD XMM1,XMM2
00a5f986  f20f58c1                ADDSD XMM0,XMM1
00a5f98a  f20f114648              MOVSD qword ptr [RSI + 0x48],XMM0
00a5f98f  488b03                  MOV RAX,qword ptr [RBX]
00a5f992  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00a5f996  e8a5d9ffff              CALL 0x00a5d340
00a5f99b  4883c448                ADD RSP,0x48
00a5f99f  5d                      POP RBP
00a5f9a0  c3                      RET
00a5f9a1  e89a23a1ff              CALL 0x00471d40
00a5f9a6  e995feffff              JMP 0x00a5f840
