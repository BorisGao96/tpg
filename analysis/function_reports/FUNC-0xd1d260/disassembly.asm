// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoRateLimit
// function_id: FUNC-0xd1d260
// entry: 0xd1d260  body_end(excl): 0xd1d2c1
// instructions: 30

00d1d260  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d264  763f                    JBE 0x00d1d2a5
00d1d266  55                      PUSH RBP
00d1d267  4889e5                  MOV RBP,RSP
00d1d26a  4883ec18                SUB RSP,0x18
00d1d26e  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1d272  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1d276  7525                    JNZ 0x00d1d29d
00d1d278  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d1d27c  0f1f4000                NOP dword ptr [RAX]
00d1d280  48395310                CMP qword ptr [RBX + 0x10],RDX
00d1d284  7517                    JNZ 0x00d1d29d
00d1d286  488b5018                MOV RDX,qword ptr [RAX + 0x18]
00d1d28a  48395318                CMP qword ptr [RBX + 0x18],RDX
00d1d28e  750d                    JNZ 0x00d1d29d
00d1d290  488b1b                  MOV RBX,qword ptr [RBX]
00d1d293  488b00                  MOV RAX,qword ptr [RAX]
00d1d296  e8e5a46eff              CALL 0x00407780
00d1d29b  eb02                    JMP 0x00d1d29f
00d1d29d  31c0                    XOR EAX,EAX
00d1d29f  4883c418                ADD RSP,0x18
00d1d2a3  5d                      POP RBP
00d1d2a4  c3                      RET
00d1d2a5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d2aa  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d2af  e82c4b75ff              CALL 0x00471de0
00d1d2b4  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d2b9  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d2be  6690                    NOP
00d1d2c0  eb9e                    JMP 0x00d1d260
