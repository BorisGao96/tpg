// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZRemRangeByRank
// function_id: FUNC-0xa5e6c0
// entry: 0xa5e6c0  body_end(excl): 0xa5e7b6
// instructions: 58

00a5e6c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e6c4  0f86b1000000            JBE 0x00a5e77b
00a5e6ca  55                      PUSH RBP
00a5e6cb  4889e5                  MOV RBP,RSP
00a5e6ce  4883ec58                SUB RSP,0x58
00a5e6d2  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00a5e6d7  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00a5e6dc  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e6e0  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e6e4  4989f8                  MOV R8,RDI
00a5e6e7  4989f1                  MOV R9,RSI
00a5e6ea  4889df                  MOV RDI,RBX
00a5e6ed  4889ce                  MOV RSI,RCX
00a5e6f0  488d1dd1210a01          LEA RBX,[0x1b008c8]
00a5e6f7  488d0dc2a68301          LEA RCX,[0x2298dc0]
00a5e6fe  6690                    NOP
00a5e700  e8db91f3ff              CALL 0x009978e0
00a5e705  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e709  4885d2                  TEST RDX,RDX
00a5e70c  7463                    JZ 0x00a5e771
00a5e70e  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5e713  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e717  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00a5e71c  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00a5e722  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00a5e727  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00a5e72c  e8ef159bff              CALL 0x0040fd20
00a5e731  488d0d88bd4d00          LEA RCX,[0xf3a4c0]
00a5e738  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5e73d  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5e742  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5e747  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00a5e74c  488d0d8a6c6b00          LEA RCX,[0x11153dd]
00a5e753  bf21000000              MOV EDI,0x21
00a5e758  488d742448              LEA RSI,[RSP + 0x48]
00a5e75d  41b801000000            MOV R8D,0x1
00a5e763  4d89c1                  MOV R9,R8
00a5e766  e8358cffff              CALL 0x00a573a0
00a5e76b  4883c458                ADD RSP,0x58
00a5e76f  5d                      POP RBP
00a5e770  c3                      RET
00a5e771  31c0                    XOR EAX,EAX
00a5e773  31db                    XOR EBX,EBX
00a5e775  4883c458                ADD RSP,0x58
00a5e779  5d                      POP RBP
00a5e77a  c3                      RET
00a5e77b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e780  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e785  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e78a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e78f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e794  e84736a1ff              CALL 0x00471de0
00a5e799  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e79e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e7a3  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e7a8  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e7ad  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e7b2  e909ffffff              JMP 0x00a5e6c0
