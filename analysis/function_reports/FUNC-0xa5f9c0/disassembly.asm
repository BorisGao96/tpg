// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).HSet
// function_id: FUNC-0xa5f9c0
// entry: 0xa5f9c0  body_end(excl): 0xa5fa54
// instructions: 36

00a5f9c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5f9c4  7649                    JBE 0x00a5fa0f
00a5f9c6  55                      PUSH RBP
00a5f9c7  4889e5                  MOV RBP,RSP
00a5f9ca  4883ec40                SUB RSP,0x40
00a5f9ce  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00a5f9d3  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00a5f9d8  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5f9dc  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5f9e0  4989f1                  MOV R9,RSI
00a5f9e3  4d89c2                  MOV R10,R8
00a5f9e6  4889ce                  MOV RSI,RCX
00a5f9e9  4989f8                  MOV R8,RDI
00a5f9ec  488d0dcd938301          LEA RCX,[0x2298dc0]
00a5f9f3  4889df                  MOV RDI,RBX
00a5f9f6  488d1dcb0e0a01          LEA RBX,[0x1b008c8]
00a5f9fd  0f1f00                  NOP dword ptr [RAX]
00a5fa00  e81b65f2ff              CALL 0x00985f20
00a5fa05  488b4048                MOV RAX,qword ptr [RAX + 0x48]
00a5fa09  4883c440                ADD RSP,0x40
00a5fa0d  5d                      POP RBP
00a5fa0e  c3                      RET
00a5fa0f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5fa14  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5fa19  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5fa1e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5fa23  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5fa28  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5fa2d  e8ae23a1ff              CALL 0x00471de0
00a5fa32  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5fa37  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5fa3c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5fa41  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5fa46  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5fa4b  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5fa50  e96bffffff              JMP 0x00a5f9c0
