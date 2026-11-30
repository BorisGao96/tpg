// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ExpireAt
// function_id: FUNC-0xa5eda0
// entry: 0xa5eda0  body_end(excl): 0xa5ee34
// instructions: 36

00a5eda0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5eda4  7649                    JBE 0x00a5edef
00a5eda6  55                      PUSH RBP
00a5eda7  4889e5                  MOV RBP,RSP
00a5edaa  4883ec40                SUB RSP,0x40
00a5edae  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00a5edb3  4c89442478              MOV qword ptr [RSP + 0x78],R8
00a5edb8  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5edbc  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5edc0  4989f1                  MOV R9,RSI
00a5edc3  4d89c2                  MOV R10,R8
00a5edc6  4889ce                  MOV RSI,RCX
00a5edc9  4989f8                  MOV R8,RDI
00a5edcc  488d0ded9f8301          LEA RCX,[0x2298dc0]
00a5edd3  4889df                  MOV RDI,RBX
00a5edd6  488d1deb1a0a01          LEA RBX,[0x1b008c8]
00a5eddd  0f1f00                  NOP dword ptr [RAX]
00a5ede0  e83bd4f1ff              CALL 0x0097c220
00a5ede5  0fb64048                MOVZX EAX,byte ptr [RAX + 0x48]
00a5ede9  4883c440                ADD RSP,0x40
00a5eded  5d                      POP RBP
00a5edee  c3                      RET
00a5edef  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5edf4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5edf9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5edfe  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5ee03  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5ee08  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5ee0d  e8ce2fa1ff              CALL 0x00471de0
00a5ee12  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5ee17  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5ee1c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5ee21  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5ee26  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5ee2b  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5ee30  e96bffffff              JMP 0x00a5eda0
