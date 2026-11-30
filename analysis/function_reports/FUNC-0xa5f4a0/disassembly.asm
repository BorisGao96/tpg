// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Incr.func1
// function_id: FUNC-0xa5f4a0
// entry: 0xa5f4a0  body_end(excl): 0xa5f60a
// instructions: 85

00a5f4a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5f4a4  0f8657010000            JBE 0x00a5f601
00a5f4aa  55                      PUSH RBP
00a5f4ab  4889e5                  MOV RBP,RSP
00a5f4ae  4883ec48                SUB RSP,0x48
00a5f4b2  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f4b6  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00a5f4ba  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00a5f4be  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00a5f4c2  488b7a28                MOV RDI,qword ptr [RDX + 0x28]
00a5f4c6  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00a5f4ca  48833800                CMP qword ptr [RAX],0x0
00a5f4ce  0f8427010000            JZ 0x00a5f5fb
00a5f4d4  4889442430              MOV qword ptr [RSP + 0x30],RAX
00a5f4d9  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5f4de  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00a5f4e3  4889742420              MOV qword ptr [RSP + 0x20],RSI
00a5f4e8  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00a5f4ed  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00a5f4f2  e88996ffff              CALL 0x00a58b80
00a5f4f7  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00a5f4fc  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f500  48895a08                MOV qword ptr [RDX + 0x8],RBX
00a5f504  833dd5a0830100          CMP dword ptr [0x022995e0],0x0
00a5f50b  740f                    JZ 0x00a5f51c
00a5f50d  e8ae47a1ff              CALL 0x00473cc0
00a5f512  498903                  MOV qword ptr [R11],RAX
00a5f515  488b32                  MOV RSI,qword ptr [RDX]
00a5f518  49897308                MOV qword ptr [R11 + 0x8],RSI
00a5f51c  488902                  MOV qword ptr [RDX],RAX
00a5f51f  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f523  48c7421804000000        MOV qword ptr [RDX + 0x18],0x4
00a5f52b  833daea0830100          CMP dword ptr [0x022995e0],0x0
00a5f532  740c                    JZ 0x00a5f540
00a5f534  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00a5f538  e86347a1ff              CALL 0x00473ca0
00a5f53d  498933                  MOV qword ptr [R11],RSI
00a5f540  488d35f8af6800          LEA RSI,[0x10ea53f]
00a5f547  48897210                MOV qword ptr [RDX + 0x10],RSI
00a5f54b  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5f54f  488b742418              MOV RSI,qword ptr [RSP + 0x18]
00a5f554  48897228                MOV qword ptr [RDX + 0x28],RSI
00a5f558  833d81a0830100          CMP dword ptr [0x022995e0],0x0
00a5f55f  90                      NOP
00a5f560  7507                    JNZ 0x00a5f569
00a5f562  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f567  eb15                    JMP 0x00a5f57e
00a5f569  e85247a1ff              CALL 0x00473cc0
00a5f56e  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00a5f573  498933                  MOV qword ptr [R11],RSI
00a5f576  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00a5f57a  49897b08                MOV qword ptr [R11 + 0x8],RDI
00a5f57e  48897220                MOV qword ptr [RDX + 0x20],RSI
00a5f582  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00a5f587  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00a5f58c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00a5f591  e88a88a7ff              CALL 0x004d7e20
00a5f596  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00a5f59b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00a5f59f  4889c7                  MOV RDI,RAX
00a5f5a2  48c1f83f                SAR RAX,0x3f
00a5f5a6  4889c1                  MOV RCX,RAX
00a5f5a9  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00a5f5b3  4889d3                  MOV RBX,RDX
00a5f5b6  48f7ef                  IMUL RDI
00a5f5b9  48c1fa1c                SAR RDX,0x1c
00a5f5bd  4829ca                  SUB RDX,RCX
00a5f5c0  4c69c200ca9a3b          IMUL R8,RDX,0x3b9aca00
00a5f5c7  4c29c7                  SUB RDI,R8
00a5f5ca  0f57c0                  XORPS XMM0,XMM0
00a5f5cd  f2480f2ac2              CVTSI2SD XMM0,RDX
00a5f5d2  0f57c9                  XORPS XMM1,XMM1
00a5f5d5  f2480f2acf              CVTSI2SD XMM1,RDI
00a5f5da  f20f1015a6180901        MOVSD XMM2,qword ptr [0x01af0e88]
00a5f5e2  f20f5eca                DIVSD XMM1,XMM2
00a5f5e6  f20f58c1                ADDSD XMM0,XMM1
00a5f5ea  f20f114648              MOVSD qword ptr [RSI + 0x48],XMM0
00a5f5ef  488b03                  MOV RAX,qword ptr [RBX]
00a5f5f2  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00a5f5f6  e845ddffff              CALL 0x00a5d340
00a5f5fb  4883c448                ADD RSP,0x48
00a5f5ff  5d                      POP RBP
00a5f600  c3                      RET
00a5f601  e83a27a1ff              CALL 0x00471d40
00a5f606  e995feffff              JMP 0x00a5f4a0
