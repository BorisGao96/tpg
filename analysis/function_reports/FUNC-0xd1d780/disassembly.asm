// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ReportUseParam
// function_id: FUNC-0xd1d780
// entry: 0xd1d780  body_end(excl): 0xd1d7f0
// instructions: 32

00d1d780  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d784  764f                    JBE 0x00d1d7d5
00d1d786  55                      PUSH RBP
00d1d787  4889e5                  MOV RBP,RSP
00d1d78a  4883ec18                SUB RSP,0x18
00d1d78e  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d1d792  48395330                CMP qword ptr [RBX + 0x30],RDX
00d1d796  7518                    JNZ 0x00d1d7b0
00d1d798  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1d79d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1d7a2  b928000000              MOV ECX,0x28
00d1d7a7  e8d49f6eff              CALL 0x00407780
00d1d7ac  84c0                    TEST AL,AL
00d1d7ae  7504                    JNZ 0x00d1d7b4
00d1d7b0  31c0                    XOR EAX,EAX
00d1d7b2  eb1b                    JMP 0x00d1d7cf
00d1d7b4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d7b9  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00d1d7bd  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1d7c2  488b4228                MOV RAX,qword ptr [RDX + 0x28]
00d1d7c6  488b4a30                MOV RCX,qword ptr [RDX + 0x30]
00d1d7ca  e8b19f6eff              CALL 0x00407780
00d1d7cf  4883c418                ADD RSP,0x18
00d1d7d3  5d                      POP RBP
00d1d7d4  c3                      RET
00d1d7d5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d7da  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d7df  90                      NOP
00d1d7e0  e8fb4575ff              CALL 0x00471de0
00d1d7e5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d7ea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d7ef  eb8f                    JMP 0x00d1d780
