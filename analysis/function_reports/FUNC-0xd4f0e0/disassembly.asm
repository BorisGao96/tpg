// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.hashMacSha1
// function_id: FUNC-0xd4f0e0
// entry: 0xd4f0e0  body_end(excl): 0xd4f19b
// instructions: 46

00d4f0e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d4f0e4  7670                    JBE 0x00d4f156
00d4f0e6  55                      PUSH RBP
00d4f0e7  4889e5                  MOV RBP,RSP
00d4f0ea  4883ec30                SUB RSP,0x30
00d4f0ee  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d4f0f3  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d4f0f8  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d4f0fd  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d4f102  488d053f12c700          LEA RAX,[0x19c0348]
00d4f109  4889fb                  MOV RBX,RDI
00d4f10c  4889f1                  MOV RCX,RSI
00d4f10f  4c89c7                  MOV RDI,R8
00d4f112  e8695899ff              CALL 0x006e4980
00d4f117  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d4f11c  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d4f121  488b5038                MOV RDX,qword ptr [RAX + 0x38]
00d4f125  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4f12a  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d4f12f  4889d8                  MOV RAX,RBX
00d4f132  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d4f137  ffd2                    CALL RDX
00d4f139  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d4f13e  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00d4f142  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d4f147  31db                    XOR EBX,EBX
00d4f149  31c9                    XOR ECX,ECX
00d4f14b  4889cf                  MOV RDI,RCX
00d4f14e  ffd2                    CALL RDX
00d4f150  4883c430                ADD RSP,0x30
00d4f154  5d                      POP RBP
00d4f155  c3                      RET
00d4f156  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4f15b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4f160  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4f165  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4f16a  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4f16f  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4f174  e8672c72ff              CALL 0x00471de0
00d4f179  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4f17e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4f183  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4f188  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4f18d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4f192  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d4f197  e944ffffff              JMP 0x00d4f0e0
