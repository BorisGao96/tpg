// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.DatasetsParams
// function_id: FUNC-0xd1d240
// entry: 0xd1d240  body_end(excl): 0xd1d25e
// instructions: 11

00d1d240  f20f1000                MOVSD XMM0,qword ptr [RAX]
00d1d244  f20f100b                MOVSD XMM1,qword ptr [RBX]
00d1d248  660f2ec1                UCOMISD XMM0,XMM1
00d1d24c  750e                    JNZ 0x00d1d25c
00d1d24e  7a0c                    JP 0x00d1d25c
00d1d250  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1d254  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1d258  0f94c0                  SETZ AL
00d1d25b  c3                      RET
00d1d25c  31c0                    XOR EAX,EAX
00d1d25e  c3                      RET
