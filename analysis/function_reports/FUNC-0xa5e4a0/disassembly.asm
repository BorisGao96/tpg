// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZRem
// function_id: FUNC-0xa5e4a0
// entry: 0xa5e4a0  body_end(excl): 0xa5e5b4
// instructions: 62

00a5e4a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e4a4  0f86c5000000            JBE 0x00a5e56f
00a5e4aa  55                      PUSH RBP
00a5e4ab  4889e5                  MOV RBP,RSP
00a5e4ae  4883ec60                SUB RSP,0x60
00a5e4b2  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00a5e4ba  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00a5e4c2  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00a5e4c7  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e4cb  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e4cf  4989f1                  MOV R9,RSI
00a5e4d2  4d89c2                  MOV R10,R8
00a5e4d5  4889ce                  MOV RSI,RCX
00a5e4d8  4989f8                  MOV R8,RDI
00a5e4db  488d0ddea88301          LEA RCX,[0x2298dc0]
00a5e4e2  4889df                  MOV RDI,RBX
00a5e4e5  488d1ddc230a01          LEA RBX,[0x1b008c8]
00a5e4ec  e8cf91f3ff              CALL 0x009976c0
00a5e4f1  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e4f5  4885d2                  TEST RDX,RDX
00a5e4f8  746b                    JZ 0x00a5e565
00a5e4fa  4889542440              MOV qword ptr [RSP + 0x40],RDX
00a5e4ff  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e503  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5e508  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00a5e50e  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00a5e513  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00a5e51b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00a5e520  e8fb179bff              CALL 0x0040fd20
00a5e525  488d0d94bf4d00          LEA RCX,[0xf3a4c0]
00a5e52c  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00a5e531  4889442458              MOV qword ptr [RSP + 0x58],RAX
00a5e536  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00a5e53b  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00a5e540  488d0df7766a00          LEA RCX,[0x1105c3e]
00a5e547  bf16000000              MOV EDI,0x16
00a5e54c  488d742450              LEA RSI,[RSP + 0x50]
00a5e551  41b801000000            MOV R8D,0x1
00a5e557  4d89c1                  MOV R9,R8
00a5e55a  e8418effff              CALL 0x00a573a0
00a5e55f  4883c460                ADD RSP,0x60
00a5e563  5d                      POP RBP
00a5e564  c3                      RET
00a5e565  31c0                    XOR EAX,EAX
00a5e567  31db                    XOR EBX,EBX
00a5e569  4883c460                ADD RSP,0x60
00a5e56d  5d                      POP RBP
00a5e56e  c3                      RET
00a5e56f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e574  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e579  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e57e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e583  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e588  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5e58d  e84e38a1ff              CALL 0x00471de0
00a5e592  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e597  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e59c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e5a1  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e5a6  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e5ab  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5e5b0  e9ebfeffff              JMP 0x00a5e4a0
