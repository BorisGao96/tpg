// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZAdd
// function_id: FUNC-0xa5e360
// entry: 0xa5e360  body_end(excl): 0xa5e487
// instructions: 66

00a5e360  4c8d6424f8              LEA R12,[RSP + -0x8]
00a5e365  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00a5e369  0f86d2000000            JBE 0x00a5e441
00a5e36f  55                      PUSH RBP
00a5e370  4889e5                  MOV RBP,RSP
00a5e373  4883c480                ADD RSP,-0x80
00a5e377  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00a5e37f  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00a5e387  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00a5e38f  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e393  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e397  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00a5e39c  440f117c2410            MOVUPS xmmword ptr [RSP + 0x10],XMM15
00a5e3a2  4989f1                  MOV R9,RSI
00a5e3a5  4d89c2                  MOV R10,R8
00a5e3a8  4889ce                  MOV RSI,RCX
00a5e3ab  4989f8                  MOV R8,RDI
00a5e3ae  488d0d0baa8301          LEA RCX,[0x2298dc0]
00a5e3b5  4889df                  MOV RDI,RBX
00a5e3b8  488d1d09250a01          LEA RBX,[0x1b008c8]
00a5e3bf  90                      NOP
00a5e3c0  e81b4ef3ff              CALL 0x009931e0
00a5e3c5  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e3c9  4885d2                  TEST RDX,RDX
00a5e3cc  7469                    JZ 0x00a5e437
00a5e3ce  4889542460              MOV qword ptr [RSP + 0x60],RDX
00a5e3d3  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e3d7  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00a5e3dc  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00a5e3e2  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00a5e3ea  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00a5e3f2  e829199bff              CALL 0x0040fd20
00a5e3f7  488d0dc2c04d00          LEA RCX,[0xf3a4c0]
00a5e3fe  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00a5e403  4889442478              MOV qword ptr [RSP + 0x78],RAX
00a5e408  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00a5e40d  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00a5e412  488d0d0f786a00          LEA RCX,[0x1105c28]
00a5e419  bf16000000              MOV EDI,0x16
00a5e41e  488d742470              LEA RSI,[RSP + 0x70]
00a5e423  41b801000000            MOV R8D,0x1
00a5e429  4d89c1                  MOV R9,R8
00a5e42c  e86f8fffff              CALL 0x00a573a0
00a5e431  4883ec80                SUB RSP,-0x80
00a5e435  5d                      POP RBP
00a5e436  c3                      RET
00a5e437  31c0                    XOR EAX,EAX
00a5e439  31db                    XOR EBX,EBX
00a5e43b  4883ec80                SUB RSP,-0x80
00a5e43f  5d                      POP RBP
00a5e440  c3                      RET
00a5e441  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e446  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e44b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e450  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e455  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e45a  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5e45f  90                      NOP
00a5e460  e87b39a1ff              CALL 0x00471de0
00a5e465  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e46a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e46f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e474  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e479  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e47e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5e483  e9d8feffff              JMP 0x00a5e360
