// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Exists
// function_id: FUNC-0xa5ee40
// entry: 0xa5ee40  body_end(excl): 0xa5eec5
// instructions: 35

00a5ee40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5ee44  764e                    JBE 0x00a5ee94
00a5ee46  55                      PUSH RBP
00a5ee47  4889e5                  MOV RBP,RSP
00a5ee4a  4883ec30                SUB RSP,0x30
00a5ee4e  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00a5ee53  4885c9                  TEST RCX,RCX
00a5ee56  750b                    JNZ 0x00a5ee63
00a5ee58  b801000000              MOV EAX,0x1
00a5ee5d  4883c430                ADD RSP,0x30
00a5ee61  5d                      POP RBP
00a5ee62  c3                      RET
00a5ee63  488b10                  MOV RDX,qword ptr [RAX]
00a5ee66  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5ee6a  4889ce                  MOV RSI,RCX
00a5ee6d  4989f8                  MOV R8,RDI
00a5ee70  488d0d499f8301          LEA RCX,[0x2298dc0]
00a5ee77  4889df                  MOV RDI,RBX
00a5ee7a  488d1d471a0a01          LEA RBX,[0x1b008c8]
00a5ee81  e89accf1ff              CALL 0x0097bb20
00a5ee86  4883784800              CMP qword ptr [RAX + 0x48],0x0
00a5ee8b  0f9fc0                  SETG AL
00a5ee8e  4883c430                ADD RSP,0x30
00a5ee92  5d                      POP RBP
00a5ee93  c3                      RET
00a5ee94  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5ee99  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5ee9e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5eea3  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5eea8  e8332fa1ff              CALL 0x00471de0
00a5eead  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5eeb2  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5eeb7  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5eebc  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5eec1  e97affffff              JMP 0x00a5ee40
