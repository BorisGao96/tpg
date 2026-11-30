// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Close
// function_id: FUNC-0xa5fb80
// entry: 0xa5fb80  body_end(excl): 0xa5fc54
// instructions: 57

00a5fb80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5fb84  0f86b7000000            JBE 0x00a5fc41
00a5fb8a  55                      PUSH RBP
00a5fb8b  4889e5                  MOV RBP,RSP
00a5fb8e  4883ec58                SUB RSP,0x58
00a5fb92  4889442468              MOV qword ptr [RSP + 0x68],RAX
00a5fb97  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00a5fb9b  488b09                  MOV RCX,qword ptr [RCX]
00a5fb9e  4889c8                  MOV RAX,RCX
00a5fba1  e89aabf4ff              CALL 0x009aa740
00a5fba6  4889442428              MOV qword ptr [RSP + 0x28],RAX
00a5fbab  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00a5fbb0  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00a5fbb5  488b09                  MOV RCX,qword ptr [RCX]
00a5fbb8  488b09                  MOV RCX,qword ptr [RCX]
00a5fbbb  4889c8                  MOV RAX,RCX
00a5fbbe  6690                    NOP
00a5fbc0  e87babf4ff              CALL 0x009aa740
00a5fbc5  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00a5fbca  4885c9                  TEST RCX,RCX
00a5fbcd  7508                    JNZ 0x00a5fbd7
00a5fbcf  4885c0                  TEST RAX,RAX
00a5fbd2  7463                    JZ 0x00a5fc37
00a5fbd4  4885c9                  TEST RCX,RCX
00a5fbd7  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00a5fbdd  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00a5fbe3  7406                    JZ 0x00a5fbeb
00a5fbe5  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00a5fbe9  eb03                    JMP 0x00a5fbee
00a5fbeb  4889ca                  MOV RDX,RCX
00a5fbee  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5fbf3  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00a5fbf8  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5fbfd  0f1f00                  NOP dword ptr [RAX]
00a5fc00  4885c0                  TEST RAX,RAX
00a5fc03  7404                    JZ 0x00a5fc09
00a5fc05  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00a5fc09  4889442448              MOV qword ptr [RSP + 0x48],RAX
00a5fc0e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00a5fc13  488d059c226a00          LEA RAX,[0x1101eb6]
00a5fc1a  bb13000000              MOV EBX,0x13
00a5fc1f  488d4c2438              LEA RCX,[RSP + 0x38]
00a5fc24  bf02000000              MOV EDI,0x2
00a5fc29  4889fe                  MOV RSI,RDI
00a5fc2c  e86f71ffff              CALL 0x00a56da0
00a5fc31  4883c458                ADD RSP,0x58
00a5fc35  5d                      POP RBP
00a5fc36  c3                      RET
00a5fc37  31c0                    XOR EAX,EAX
00a5fc39  31db                    XOR EBX,EBX
00a5fc3b  4883c458                ADD RSP,0x58
00a5fc3f  5d                      POP RBP
00a5fc40  c3                      RET
00a5fc41  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5fc46  e89521a1ff              CALL 0x00471de0
00a5fc4b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5fc50  e92bffffff              JMP 0x00a5fb80
