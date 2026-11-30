// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/cache::app/internal/pkg/cache.redisConnect
// function_id: FUNC-0xa5dde0
// entry: 0xa5dde0  body_end(excl): 0xa5df2e
// instructions: 76

00a5dde0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00a5dde4  0f863b010000            JBE 0x00a5df25
00a5ddea  55                      PUSH RBP
00a5ddeb  4889e5                  MOV RBP,RSP
00a5ddee  4883ec38                SUB RSP,0x38
00a5ddf2  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00a5ddfa  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00a5ddff  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00a5de07  4889542420              MOV qword ptr [RSP + 0x20],RDX
00a5de0c  488d05cdd16500          LEA RAX,[0x10bafe0]
00a5de13  e868459bff              CALL 0x00412380
00a5de18  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00a5de1d  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00a5de22  48894818                MOV qword ptr [RAX + 0x18],RCX
00a5de26  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00a5de2b  4885c9                  TEST RCX,RCX
00a5de2e  bb2c010000              MOV EBX,0x12c
00a5de33  480f4fd9                CMOVG RBX,RCX
00a5de37  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00a5de3c  4885c9                  TEST RCX,RCX
00a5de3f  be58020000              MOV ESI,0x258
00a5de44  480f4ff1                CMOVG RSI,RCX
00a5de48  833d91b7830100          CMP dword ptr [0x022995e0],0x0
00a5de4f  7408                    JZ 0x00a5de59
00a5de51  e84a5ea1ff              CALL 0x00473ca0
00a5de56  498913                  MOV qword ptr [R11],RDX
00a5de59  48895010                MOV qword ptr [RAX + 0x10],RDX
00a5de5d  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00a5de62  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00a5de67  48894848                MOV qword ptr [RAX + 0x48],RCX
00a5de6b  833d6eb7830100          CMP dword ptr [0x022995e0],0x0
00a5de72  7408                    JZ 0x00a5de7c
00a5de74  e8275ea1ff              CALL 0x00473ca0
00a5de79  498913                  MOV qword ptr [R11],RDX
00a5de7c  48895040                MOV qword ptr [RAX + 0x40],RDX
00a5de80  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00a5de85  48894850                MOV qword ptr [RAX + 0x50],RCX
00a5de89  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00a5de8e  48894858                MOV qword ptr [RAX + 0x58],RCX
00a5de92  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00a5de97  48898890000000          MOV qword ptr [RAX + 0x90],RCX
00a5de9e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00a5dea6  48898898000000          MOV qword ptr [RAX + 0x98],RCX
00a5dead  4869cb40420f00          IMUL RCX,RBX,0xf4240
00a5deb4  48894870                MOV qword ptr [RAX + 0x70],RCX
00a5deb8  4869ce40420f00          IMUL RCX,RSI,0xf4240
00a5debf  48894878                MOV qword ptr [RAX + 0x78],RCX
00a5dec3  e898d5f4ff              CALL 0x009ab460
00a5dec8  4889442430              MOV qword ptr [RSP + 0x30],RAX
00a5decd  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00a5ded1  488d1df0290a01          LEA RBX,[0x1b008c8]
00a5ded8  4889c8                  MOV RAX,RCX
00a5dedb  488d0ddeae8301          LEA RCX,[0x2298dc0]
00a5dee2  e819d5f1ff              CALL 0x0097b400
00a5dee7  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00a5deeb  4885c9                  TEST RCX,RCX
00a5deee  7426                    JZ 0x00a5df16
00a5def0  488b5830                MOV RBX,qword ptr [RAX + 0x30]
00a5def4  4889c8                  MOV RAX,RCX
00a5def7  488d0d55de6900          LEA RCX,[0x10fbd53]
00a5defe  bf0e000000              MOV EDI,0xe
00a5df03  e83893ffff              CALL 0x00a57240
00a5df08  4889d9                  MOV RCX,RBX
00a5df0b  4889c3                  MOV RBX,RAX
00a5df0e  31c0                    XOR EAX,EAX
00a5df10  4883c438                ADD RSP,0x38
00a5df14  5d                      POP RBP
00a5df15  c3                      RET
00a5df16  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00a5df1b  31db                    XOR EBX,EBX
00a5df1d  31c9                    XOR ECX,ECX
00a5df1f  4883c438                ADD RSP,0x38
00a5df23  5d                      POP RBP
00a5df24  c3                      RET
00a5df25  e8b63ea1ff              CALL 0x00471de0
00a5df2a  e9b1feffff              JMP 0x00a5dde0
