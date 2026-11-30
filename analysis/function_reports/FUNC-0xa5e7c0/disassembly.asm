// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZScore
// function_id: FUNC-0xa5e7c0
// entry: 0xa5e7c0  body_end(excl): 0xa5e8c4
// instructions: 60

00a5e7c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5e7c4  0f86bf000000            JBE 0x00a5e889
00a5e7ca  55                      PUSH RBP
00a5e7cb  4889e5                  MOV RBP,RSP
00a5e7ce  4883ec58                SUB RSP,0x58
00a5e7d2  4889bc2480000000        MOV qword ptr [RSP + 0x80],RDI
00a5e7da  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00a5e7df  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00a5e7e4  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00a5e7e8  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00a5e7ec  4989f8                  MOV R8,RDI
00a5e7ef  4989f1                  MOV R9,RSI
00a5e7f2  4889df                  MOV RDI,RBX
00a5e7f5  4889ce                  MOV RSI,RCX
00a5e7f8  488d1dc9200a01          LEA RBX,[0x1b008c8]
00a5e7ff  488d0dbaa58301          LEA RCX,[0x2298dc0]
00a5e806  e815a5f3ff              CALL 0x00998d20
00a5e80b  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00a5e80f  4885d2                  TEST RDX,RDX
00a5e812  7466                    JZ 0x00a5e87a
00a5e814  4889542438              MOV qword ptr [RSP + 0x38],RDX
00a5e819  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5e81d  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00a5e822  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00a5e828  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00a5e82d  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00a5e832  e8e9149bff              CALL 0x0040fd20
00a5e837  488d0d82bc4d00          LEA RCX,[0xf3a4c0]
00a5e83e  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00a5e843  4889442450              MOV qword ptr [RSP + 0x50],RAX
00a5e848  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00a5e84d  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00a5e852  488d0df39f6a00          LEA RCX,[0x110884c]
00a5e859  bf18000000              MOV EDI,0x18
00a5e85e  488d742448              LEA RSI,[RSP + 0x48]
00a5e863  41b801000000            MOV R8D,0x1
00a5e869  4d89c1                  MOV R9,R8
00a5e86c  e82f8bffff              CALL 0x00a573a0
00a5e871  0f57c0                  XORPS XMM0,XMM0
00a5e874  4883c458                ADD RSP,0x58
00a5e878  5d                      POP RBP
00a5e879  c3                      RET
00a5e87a  f20f104048              MOVSD XMM0,qword ptr [RAX + 0x48]
00a5e87f  31c0                    XOR EAX,EAX
00a5e881  31db                    XOR EBX,EBX
00a5e883  4883c458                ADD RSP,0x58
00a5e887  5d                      POP RBP
00a5e888  c3                      RET
00a5e889  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e88e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e893  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e898  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e89d  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e8a2  e83935a1ff              CALL 0x00471de0
00a5e8a7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e8ac  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e8b1  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e8b6  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e8bb  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e8c0  e9fbfeffff              JMP 0x00a5e7c0
