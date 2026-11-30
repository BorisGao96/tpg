// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.DecodeB64
// function_id: FUNC-0xe435c0
// entry: 0xe435c0  body_end(excl): 0xe436a4
// instructions: 53

00e435c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e435c4  0f86b8000000            JBE 0x00e43682
00e435ca  55                      PUSH RBP
00e435cb  4889e5                  MOV RBP,RSP
00e435ce  4883ec68                SUB RSP,0x68
00e435d2  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e435da  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e435df  488b15e2e64101          MOV RDX,qword ptr [0x02261cc8]
00e435e6  83ba40010000ff          CMP dword ptr [RDX + 0x140],-0x1
00e435ed  751c                    JNZ 0x00e4360b
00e435ef  488d145b                LEA RDX,[RBX + RBX*0x2]
00e435f3  4889d6                  MOV RSI,RDX
00e435f6  48d1e2                  SHL RDX,0x1
00e435f9  48c1fa3f                SAR RDX,0x3f
00e435fd  48c1ea3d                SHR RDX,0x3d
00e43601  488d1472                LEA RDX,[RDX + RSI*0x2]
00e43605  48c1fa03                SAR RDX,0x3
00e43609  eb08                    JMP 0x00e43613
00e4360b  48c1eb02                SHR RBX,0x2
00e4360f  488d145b                LEA RDX,[RBX + RBX*0x2]
00e43613  4889542438              MOV qword ptr [RSP + 0x38],RDX
00e43618  488d05e1710f00          LEA RAX,[0xf3a800]
00e4361f  4889d3                  MOV RBX,RDX
00e43622  4889d9                  MOV RCX,RBX
00e43625  e8d61f61ff              CALL 0x00455600
00e4362a  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e4362f  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e43634  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e4363c  488d442440              LEA RAX,[RSP + 0x40]
00e43641  e87a6361ff              CALL 0x004599c0
00e43646  488b157be64101          MOV RDX,qword ptr [0x02261cc8]
00e4364d  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e43652  4889c6                  MOV RSI,RAX
00e43655  4989d8                  MOV R8,RBX
00e43658  4989c9                  MOV R9,RCX
00e4365b  4889d0                  MOV RAX,RDX
00e4365e  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e43663  4889f9                  MOV RCX,RDI
00e43666  e8d58a67ff              CALL 0x004bc140
00e4366b  31c0                    XOR EAX,EAX
00e4366d  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e43672  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e43677  e8846161ff              CALL 0x00459800
00e4367c  4883c468                ADD RSP,0x68
00e43680  5d                      POP RBP
00e43681  c3                      RET
00e43682  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e43687  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4368c  e84fe762ff              CALL 0x00471de0
00e43691  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e43696  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4369b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e436a0  e91bffffff              JMP 0x00e435c0
