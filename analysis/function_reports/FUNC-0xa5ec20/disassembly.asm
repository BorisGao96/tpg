// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).TTL
// function_id: FUNC-0xa5ec20
// entry: 0xa5ec20  body_end(excl): 0xa5ed0d
// instructions: 56

00a5ec20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5ec24  0f86bc000000            JBE 0x00a5ece6
00a5ec2a  55                      PUSH RBP
00a5ec2b  4889e5                  MOV RBP,RSP
00a5ec2e  4883ec58                SUB RSP,0x58
00a5ec32  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00a5ec37  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00a5ec3c  488b10                  MOV RDX,qword ptr [RAX]
00a5ec3f  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5ec43  4889df                  MOV RDI,RBX
00a5ec46  4889ce                  MOV RSI,RCX
00a5ec49  488d1d781c0a01          LEA RBX,[0x1b008c8]
00a5ec50  488d0d69a18301          LEA RCX,[0x2298dc0]
00a5ec57  e8e4fef1ff              CALL 0x0097eb40
00a5ec5c  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5ec60  4885d2                  TEST RDX,RDX
00a5ec63  7473                    JZ 0x00a5ecd8
00a5ec65  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5ec6a  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5ec6e  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00a5ec73  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00a5ec79  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00a5ec7e  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00a5ec83  e898109bff              CALL 0x0040fd20
00a5ec88  488d0d31b84d00          LEA RCX,[0xf3a4c0]
00a5ec8f  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5ec94  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5ec99  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5ec9e  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00a5eca3  488d0d975d6a00          LEA RCX,[0x1104a41]
00a5ecaa  bf15000000              MOV EDI,0x15
00a5ecaf  488d742448              LEA RSI,[RSP + 0x48]
00a5ecb4  41b801000000            MOV R8D,0x1
00a5ecba  4d89c1                  MOV R9,R8
00a5ecbd  0f1f00                  NOP dword ptr [RAX]
00a5ecc0  e8db86ffff              CALL 0x00a573a0
00a5ecc5  4889d9                  MOV RCX,RBX
00a5ecc8  4889c3                  MOV RBX,RAX
00a5eccb  48c7c0ffffffff          MOV RAX,-0x1
00a5ecd2  4883c458                ADD RSP,0x58
00a5ecd6  5d                      POP RBP
00a5ecd7  c3                      RET
00a5ecd8  488b4048                MOV RAX,qword ptr [RAX + 0x48]
00a5ecdc  31db                    XOR EBX,EBX
00a5ecde  31c9                    XOR ECX,ECX
00a5ece0  4883c458                ADD RSP,0x58
00a5ece4  5d                      POP RBP
00a5ece5  c3                      RET
00a5ece6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5eceb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5ecf0  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5ecf5  e8e630a1ff              CALL 0x00471de0
00a5ecfa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5ecff  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5ed04  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5ed09  e912ffffff              JMP 0x00a5ec20
