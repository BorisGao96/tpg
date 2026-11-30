// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).HGet
// function_id: FUNC-0xa5fa60
// entry: 0xa5fa60  body_end(excl): 0xa5faeb
// instructions: 34

00a5fa60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5fa64  764a                    JBE 0x00a5fab0
00a5fa66  55                      PUSH RBP
00a5fa67  4889e5                  MOV RBP,RSP
00a5fa6a  4883ec38                SUB RSP,0x38
00a5fa6e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00a5fa73  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00a5fa78  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5fa7c  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5fa80  4989f8                  MOV R8,RDI
00a5fa83  4989f1                  MOV R9,RSI
00a5fa86  4889df                  MOV RDI,RBX
00a5fa89  4889ce                  MOV RSI,RCX
00a5fa8c  488d1d350e0a01          LEA RBX,[0x1b008c8]
00a5fa93  488d0d26938301          LEA RCX,[0x2298dc0]
00a5fa9a  e86157f2ff              CALL 0x00985200
00a5fa9f  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00a5faa3  488b5850                MOV RBX,qword ptr [RAX + 0x50]
00a5faa7  4889d0                  MOV RAX,RDX
00a5faaa  4883c438                ADD RSP,0x38
00a5faae  5d                      POP RBP
00a5faaf  c3                      RET
00a5fab0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5fab5  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5faba  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5fabf  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5fac4  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5fac9  e81223a1ff              CALL 0x00471de0
00a5face  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5fad3  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5fad8  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5fadd  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5fae2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5fae7  e974ffffff              JMP 0x00a5fa60
