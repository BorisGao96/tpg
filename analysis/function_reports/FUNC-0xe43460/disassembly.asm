// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.DoZlibUnCompress
// function_id: FUNC-0xe43460
// entry: 0xe43460  body_end(excl): 0xe435a4
// instructions: 79

00e43460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e43464  0f8611010000            JBE 0x00e4357b
00e4346a  55                      PUSH RBP
00e4346b  4889e5                  MOV RBP,RSP
00e4346e  4883ec50                SUB RSP,0x50
00e43472  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e43477  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4347c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e43481  90                      NOP
00e43482  488d0517741c00          LEA RAX,[0x100a8a0]
00e43489  e8f2ee5cff              CALL 0x00412380
00e4348e  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e43493  48894808                MOV qword ptr [RAX + 0x8],RCX
00e43497  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4349c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e434a0  833d3961450100          CMP dword ptr [0x022995e0],0x0
00e434a7  7507                    JNZ 0x00e434b0
00e434a9  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e434ae  eb0d                    JMP 0x00e434bd
00e434b0  e8eb0763ff              CALL 0x00473ca0
00e434b5  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e434ba  49890b                  MOV qword ptr [R11],RCX
00e434bd  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e434c2  488908                  MOV qword ptr [RAX],RCX
00e434c5  48c7401800000000        MOV qword ptr [RAX + 0x18],0x0
00e434cd  48c74020ffffffff        MOV qword ptr [RAX + 0x20],-0x1
00e434d5  488d0504731c00          LEA RAX,[0x100a7e0]
00e434dc  0f1f4000                NOP dword ptr [RAX]
00e434e0  e89bee5cff              CALL 0x00412380
00e434e5  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e434ea  90                      NOP
00e434eb  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e434f0  31c9                    XOR ECX,ECX
00e434f2  31ff                    XOR EDI,EDI
00e434f4  4889fe                  MOV RSI,RDI
00e434f7  488d058235cb00          LEA RAX,[0x1af6a80]
00e434fe  6690                    NOP
00e43500  e8fbe278ff              CALL 0x005d1800
00e43505  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4350a  4889c1                  MOV RCX,RAX
00e4350d  488d058c251600          LEA RAX,[0xfa5aa0]
00e43514  4889cb                  MOV RBX,RCX
00e43517  e864c95cff              CALL 0x0040fe80
00e4351c  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e43521  4889c1                  MOV RCX,RAX
00e43524  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e43529  31f6                    XOR ESI,ESI
00e4352b  4531c0                  XOR R8D,R8D
00e4352e  4d89c1                  MOV R9,R8
00e43531  488d052839cb00          LEA RAX,[0x1af6e60]
00e43538  e843dc63ff              CALL 0x00481180
00e4353d  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e43542  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e43546  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00e4354a  4839c3                  CMP RBX,RAX
00e4354d  7223                    JC 0x00e43572
00e4354f  488b11                  MOV RDX,qword ptr [RCX]
00e43552  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e43556  4829c1                  SUB RCX,RAX
00e43559  4829c3                  SUB RBX,RAX
00e4355c  4889ce                  MOV RSI,RCX
00e4355f  48f7de                  NEG RSI
00e43562  48c1fe3f                SAR RSI,0x3f
00e43566  4821f0                  AND RAX,RSI
00e43569  4801d0                  ADD RAX,RDX
00e4356c  4883c450                ADD RSP,0x50
00e43570  5d                      POP RBP
00e43571  c3                      RET
00e43572  4889d9                  MOV RCX,RBX
00e43575  e8a60b63ff              CALL 0x00474120
00e4357b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e43580  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e43585  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e4358a  e851e862ff              CALL 0x00471de0
00e4358f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e43594  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e43599  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e4359e  6690                    NOP
00e435a0  e9bbfeffff              JMP 0x00e43460
