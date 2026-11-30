// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).HGetAll
// function_id: FUNC-0xa5fb00
// entry: 0xa5fb00  body_end(excl): 0xa5fb61
// instructions: 25

00a5fb00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5fb04  7637                    JBE 0x00a5fb3d
00a5fb06  55                      PUSH RBP
00a5fb07  4889e5                  MOV RBP,RSP
00a5fb0a  4883ec28                SUB RSP,0x28
00a5fb0e  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00a5fb13  488b10                  MOV RDX,qword ptr [RAX]
00a5fb16  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5fb1a  4889df                  MOV RDI,RBX
00a5fb1d  4889ce                  MOV RSI,RCX
00a5fb20  488d1da10d0a01          LEA RBX,[0x1b008c8]
00a5fb27  488d0d92928301          LEA RCX,[0x2298dc0]
00a5fb2e  e88d58f2ff              CALL 0x009853c0
00a5fb33  488b4048                MOV RAX,qword ptr [RAX + 0x48]
00a5fb37  4883c428                ADD RSP,0x28
00a5fb3b  5d                      POP RBP
00a5fb3c  c3                      RET
00a5fb3d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5fb42  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5fb47  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5fb4c  e88f22a1ff              CALL 0x00471de0
00a5fb51  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5fb56  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5fb5b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5fb60  eb9e                    JMP 0x00a5fb00
