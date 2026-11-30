// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZCard
// function_id: FUNC-0xa5e5c0
// entry: 0xa5e5c0  body_end(excl): 0xa5e6bc
// instructions: 58

00a5e5c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e5c4  0f86cb000000            JBE 0x00a5e695
00a5e5ca  55                      PUSH RBP
00a5e5cb  4889e5                  MOV RBP,RSP
00a5e5ce  4883ec60                SUB RSP,0x60
00a5e5d2  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00a5e5da  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00a5e5df  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e5e3  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e5e7  4889df                  MOV RDI,RBX
00a5e5ea  4889ce                  MOV RSI,RCX
00a5e5ed  488d1dd4220a01          LEA RBX,[0x1b008c8]
00a5e5f4  488d0dc5a78301          LEA RCX,[0x2298dc0]
00a5e5fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00a5e600  e87b55f3ff              CALL 0x00993b80
00a5e605  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e609  4c8b4048                MOV R8,qword ptr [RAX + 0x48]
00a5e60d  4885d2                  TEST RDX,RDX
00a5e610  7476                    JZ 0x00a5e688
00a5e612  4c89442440              MOV qword ptr [RSP + 0x40],R8
00a5e617  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5e61c  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e620  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5e625  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00a5e62b  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00a5e630  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00a5e638  e8e3169bff              CALL 0x0040fd20
00a5e63d  488d0d7cbe4d00          LEA RCX,[0xf3a4c0]
00a5e644  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00a5e649  4889442458              MOV qword ptr [RSP + 0x58],RAX
00a5e64e  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5e653  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5e658  488d0d178c6a00          LEA RCX,[0x1107276]
00a5e65f  bf17000000              MOV EDI,0x17
00a5e664  488d742450              LEA RSI,[RSP + 0x50]
00a5e669  41b801000000            MOV R8D,0x1
00a5e66f  4d89c1                  MOV R9,R8
00a5e672  e8298dffff              CALL 0x00a573a0
00a5e677  4889d9                  MOV RCX,RBX
00a5e67a  4889c3                  MOV RBX,RAX
00a5e67d  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00a5e682  4883c460                ADD RSP,0x60
00a5e686  5d                      POP RBP
00a5e687  c3                      RET
00a5e688  4c89c0                  MOV RAX,R8
00a5e68b  31db                    XOR EBX,EBX
00a5e68d  31c9                    XOR ECX,ECX
00a5e68f  4883c460                ADD RSP,0x60
00a5e693  5d                      POP RBP
00a5e694  c3                      RET
00a5e695  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e69a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e69f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e6a4  e83737a1ff              CALL 0x00471de0
00a5e6a9  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e6ae  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e6b3  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e6b8  e903ffffff              JMP 0x00a5e5c0
