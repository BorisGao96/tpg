// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
// function_id: FUNC-0xd1d600
// entry: 0xd1d600  body_end(excl): 0xd1d661
// instructions: 29

00d1d600  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d604  7641                    JBE 0x00d1d647
00d1d606  55                      PUSH RBP
00d1d607  4889e5                  MOV RBP,RSP
00d1d60a  4883ec18                SUB RSP,0x18
00d1d60e  488b10                  MOV RDX,qword ptr [RAX]
00d1d611  483913                  CMP qword ptr [RBX],RDX
00d1d614  7529                    JNZ 0x00d1d63f
00d1d616  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1d61a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d1d620  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d1d624  7519                    JNZ 0x00d1d63f
00d1d626  488b5018                MOV RDX,qword ptr [RAX + 0x18]
00d1d62a  48395318                CMP qword ptr [RBX + 0x18],RDX
00d1d62e  750f                    JNZ 0x00d1d63f
00d1d630  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1d634  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d1d638  e843a16eff              CALL 0x00407780
00d1d63d  eb02                    JMP 0x00d1d641
00d1d63f  31c0                    XOR EAX,EAX
00d1d641  4883c418                ADD RSP,0x18
00d1d645  5d                      POP RBP
00d1d646  c3                      RET
00d1d647  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d64c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d651  e88a4775ff              CALL 0x00471de0
00d1d656  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d65b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d660  eb9e                    JMP 0x00d1d600
