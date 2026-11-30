// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZIncrBy
// function_id: FUNC-0xa5e8e0
// entry: 0xa5e8e0  body_end(excl): 0xa5e9f7
// instructions: 63

00a5e8e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e8e4  0f86c6000000            JBE 0x00a5e9b0
00a5e8ea  55                      PUSH RBP
00a5e8eb  4889e5                  MOV RBP,RSP
00a5e8ee  4883ec60                SUB RSP,0x60
00a5e8f2  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00a5e8fa  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00a5e902  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00a5e907  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e90b  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e90f  4989f8                  MOV R8,RDI
00a5e912  4989f1                  MOV R9,RSI
00a5e915  4889df                  MOV RDI,RBX
00a5e918  4889ce                  MOV RSI,RCX
00a5e91b  488d1da61f0a01          LEA RBX,[0x1b008c8]
00a5e922  488d0d97a48301          LEA RCX,[0x2298dc0]
00a5e929  e81258f3ff              CALL 0x00994140
00a5e92e  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e932  4885d2                  TEST RDX,RDX
00a5e935  746a                    JZ 0x00a5e9a1
00a5e937  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5e93c  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e940  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5e945  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00a5e94b  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00a5e950  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00a5e958  e8c3139bff              CALL 0x0040fd20
00a5e95d  488d0d5cbb4d00          LEA RCX,[0xf3a4c0]
00a5e964  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00a5e969  4889442458              MOV qword ptr [RSP + 0x58],RAX
00a5e96e  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00a5e973  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5e978  488d0dc9b26a00          LEA RCX,[0x1109c48]
00a5e97f  bf19000000              MOV EDI,0x19
00a5e984  488d742450              LEA RSI,[RSP + 0x50]
00a5e989  41b801000000            MOV R8D,0x1
00a5e98f  4d89c1                  MOV R9,R8
00a5e992  e8098affff              CALL 0x00a573a0
00a5e997  0f57c0                  XORPS XMM0,XMM0
00a5e99a  4883c460                ADD RSP,0x60
00a5e99e  5d                      POP RBP
00a5e99f  90                      NOP
00a5e9a0  c3                      RET
00a5e9a1  f20f104048              MOVSD XMM0,qword ptr [RAX + 0x48]
00a5e9a6  31c0                    XOR EAX,EAX
00a5e9a8  31db                    XOR EBX,EBX
00a5e9aa  4883c460                ADD RSP,0x60
00a5e9ae  5d                      POP RBP
00a5e9af  c3                      RET
00a5e9b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e9b5  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e9ba  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e9bf  f20f11442420            MOVSD qword ptr [RSP + 0x20],XMM0
00a5e9c5  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00a5e9ca  4889742430              MOV qword ptr [RSP + 0x30],RSI
00a5e9cf  e80c34a1ff              CALL 0x00471de0
00a5e9d4  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e9d9  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e9de  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e9e3  f20f10442420            MOVSD XMM0,qword ptr [RSP + 0x20]
00a5e9e9  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00a5e9ee  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00a5e9f3  e9e8feffff              JMP 0x00a5e8e0
