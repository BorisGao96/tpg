// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Set
// function_id: FUNC-0xa5df40
// entry: 0xa5df40  body_end(excl): 0xa5e087
// instructions: 70

00a5df40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5df44  0f86f7000000            JBE 0x00a5e041
00a5df4a  55                      PUSH RBP
00a5df4b  4889e5                  MOV RBP,RSP
00a5df4e  4883ec68                SUB RSP,0x68
00a5df52  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00a5df5a  4889442478              MOV qword ptr [RSP + 0x78],RAX
00a5df5f  4c89442448              MOV qword ptr [RSP + 0x48],R8
00a5df64  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00a5df6c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00a5df74  4889f8                  MOV RAX,RDI
00a5df77  4889f3                  MOV RBX,RSI
00a5df7a  e8a11d9bff              CALL 0x0040fd20
00a5df7f  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00a5df84  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00a5df88  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00a5df8c  488d1d35290a01          LEA RBX,[0x1b008c8]
00a5df93  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00a5df9b  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00a5dfa3  4c8d0516c54d00          LEA R8,[0xf3a4c0]
00a5dfaa  4989c1                  MOV R9,RAX
00a5dfad  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00a5dfb2  4889c8                  MOV RAX,RCX
00a5dfb5  488d0d04ae8301          LEA RCX,[0x2298dc0]
00a5dfbc  0f1f4000                NOP dword ptr [RAX]
00a5dfc0  e87b27f2ff              CALL 0x00980740
00a5dfc5  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00a5dfc9  4885c9                  TEST RCX,RCX
00a5dfcc  7469                    JZ 0x00a5e037
00a5dfce  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00a5dfd3  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00a5dfd7  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00a5dfdc  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00a5dfe2  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00a5dfea  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00a5dff2  e8291d9bff              CALL 0x0040fd20
00a5dff7  488d0dc2c44d00          LEA RCX,[0xf3a4c0]
00a5dffe  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00a5e003  4889442460              MOV qword ptr [RSP + 0x60],RAX
00a5e008  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00a5e00d  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00a5e012  488d0d136a6a00          LEA RCX,[0x1104a2c]
00a5e019  bf15000000              MOV EDI,0x15
00a5e01e  488d742458              LEA RSI,[RSP + 0x58]
00a5e023  41b801000000            MOV R8D,0x1
00a5e029  4d89c1                  MOV R9,R8
00a5e02c  e86f93ffff              CALL 0x00a573a0
00a5e031  4883c468                ADD RSP,0x68
00a5e035  5d                      POP RBP
00a5e036  c3                      RET
00a5e037  31c0                    XOR EAX,EAX
00a5e039  31db                    XOR EBX,EBX
00a5e03b  4883c468                ADD RSP,0x68
00a5e03f  5d                      POP RBP
00a5e040  c3                      RET
00a5e041  4889442408              MOV qword ptr [RSP + 0x8],RAX
00a5e046  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00a5e04b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00a5e050  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00a5e055  4889742428              MOV qword ptr [RSP + 0x28],RSI
00a5e05a  4c89442430              MOV qword ptr [RSP + 0x30],R8
00a5e05f  90                      NOP
00a5e060  e87b3da1ff              CALL 0x00471de0
00a5e065  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00a5e06a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00a5e06f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00a5e074  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00a5e079  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00a5e07e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00a5e083  e9b8feffff              JMP 0x00a5df40
