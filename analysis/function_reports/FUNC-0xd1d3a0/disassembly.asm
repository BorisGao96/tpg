// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsData
// function_id: FUNC-0xd1d3a0
// entry: 0xd1d3a0  body_end(excl): 0xd1d433
// instructions: 40

00d1d3a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d3a4  766d                    JBE 0x00d1d413
00d1d3a6  55                      PUSH RBP
00d1d3a7  4889e5                  MOV RBP,RSP
00d1d3aa  4883ec10                SUB RSP,0x10
00d1d3ae  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d1d3b3  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d1d3b8  e823ffffff              CALL 0x00d1d2e0
00d1d3bd  0f1f00                  NOP dword ptr [RAX]
00d1d3c0  84c0                    TEST AL,AL
00d1d3c2  7425                    JZ 0x00d1d3e9
00d1d3c4  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d1d3c9  488d4850                LEA RCX,[RAX + 0x50]
00d1d3cd  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d1d3d2  488d5350                LEA RDX,[RBX + 0x50]
00d1d3d6  4889c8                  MOV RAX,RCX
00d1d3d9  4889d3                  MOV RBX,RDX
00d1d3dc  0f1f4000                NOP dword ptr [RAX]
00d1d3e0  e8fbfeffff              CALL 0x00d1d2e0
00d1d3e5  84c0                    TEST AL,AL
00d1d3e7  7508                    JNZ 0x00d1d3f1
00d1d3e9  31c0                    XOR EAX,EAX
00d1d3eb  4883c410                ADD RSP,0x10
00d1d3ef  5d                      POP RBP
00d1d3f0  c3                      RET
00d1d3f1  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d1d3f6  4805a0000000            ADD RAX,0xa0
00d1d3fc  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d1d401  4881c3a0000000          ADD RBX,0xa0
00d1d408  e8d3feffff              CALL 0x00d1d2e0
00d1d40d  4883c410                ADD RSP,0x10
00d1d411  5d                      POP RBP
00d1d412  c3                      RET
00d1d413  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d418  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d41d  0f1f00                  NOP dword ptr [RAX]
00d1d420  e8bb4975ff              CALL 0x00471de0
00d1d425  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d42a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d42f  e96cffffff              JMP 0x00d1d3a0
