// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ReportUseResponse
// function_id: FUNC-0xd1d800
// entry: 0xd1d800  body_end(excl): 0xd1d857
// instructions: 26

00d1d800  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d804  7637                    JBE 0x00d1d83d
00d1d806  55                      PUSH RBP
00d1d807  4889e5                  MOV RBP,RSP
00d1d80a  4883ec18                SUB RSP,0x18
00d1d80e  488b10                  MOV RDX,qword ptr [RAX]
00d1d811  483913                  CMP qword ptr [RBX],RDX
00d1d814  751f                    JNZ 0x00d1d835
00d1d816  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1d81a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d1d820  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d1d824  750f                    JNZ 0x00d1d835
00d1d826  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1d82a  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d1d82e  e84d9f6eff              CALL 0x00407780
00d1d833  eb02                    JMP 0x00d1d837
00d1d835  31c0                    XOR EAX,EAX
00d1d837  4883c418                ADD RSP,0x18
00d1d83b  5d                      POP RBP
00d1d83c  c3                      RET
00d1d83d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d842  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d847  e8944575ff              CALL 0x00471de0
00d1d84c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d851  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d856  eba8                    JMP 0x00d1d800
