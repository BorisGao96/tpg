// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.VarsDataStruct
// function_id: FUNC-0xd1d720
// entry: 0xd1d720  body_end(excl): 0xd1d777
// instructions: 26

00d1d720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d724  7637                    JBE 0x00d1d75d
00d1d726  55                      PUSH RBP
00d1d727  4889e5                  MOV RBP,RSP
00d1d72a  4883ec18                SUB RSP,0x18
00d1d72e  488b10                  MOV RDX,qword ptr [RAX]
00d1d731  483913                  CMP qword ptr [RBX],RDX
00d1d734  751f                    JNZ 0x00d1d755
00d1d736  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1d73a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d1d740  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d1d744  750f                    JNZ 0x00d1d755
00d1d746  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1d74a  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d1d74e  e82da06eff              CALL 0x00407780
00d1d753  eb02                    JMP 0x00d1d757
00d1d755  31c0                    XOR EAX,EAX
00d1d757  4883c418                ADD RSP,0x18
00d1d75b  5d                      POP RBP
00d1d75c  c3                      RET
00d1d75d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d762  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d767  e8744675ff              CALL 0x00471de0
00d1d76c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d771  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d776  eba8                    JMP 0x00d1d720
