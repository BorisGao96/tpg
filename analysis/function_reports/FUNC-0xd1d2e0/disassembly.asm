// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsDataDetail
// function_id: FUNC-0xd1d2e0
// entry: 0xd1d2e0  body_end(excl): 0xd1d383
// instructions: 47

00d1d2e0  488b08                  MOV RCX,qword ptr [RAX]
00d1d2e3  48390b                  CMP qword ptr [RBX],RCX
00d1d2e6  0f8595000000            JNZ 0x00d1d381
00d1d2ec  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1d2f0  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1d2f4  0f8587000000            JNZ 0x00d1d381
00d1d2fa  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1d2fe  6690                    NOP
00d1d300  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d1d304  757b                    JNZ 0x00d1d381
00d1d306  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d1d30a  48394b18                CMP qword ptr [RBX + 0x18],RCX
00d1d30e  7571                    JNZ 0x00d1d381
00d1d310  f20f104020              MOVSD XMM0,qword ptr [RAX + 0x20]
00d1d315  f20f104b20              MOVSD XMM1,qword ptr [RBX + 0x20]
00d1d31a  660f2ec8                UCOMISD XMM1,XMM0
00d1d31e  6690                    NOP
00d1d320  755f                    JNZ 0x00d1d381
00d1d322  7a5d                    JP 0x00d1d381
00d1d324  f20f104028              MOVSD XMM0,qword ptr [RAX + 0x28]
00d1d329  f20f104b28              MOVSD XMM1,qword ptr [RBX + 0x28]
00d1d32e  660f2ec8                UCOMISD XMM1,XMM0
00d1d332  754d                    JNZ 0x00d1d381
00d1d334  7a4b                    JP 0x00d1d381
00d1d336  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d1d33a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d1d340  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d1d344  753b                    JNZ 0x00d1d381
00d1d346  f20f104038              MOVSD XMM0,qword ptr [RAX + 0x38]
00d1d34b  f20f104b38              MOVSD XMM1,qword ptr [RBX + 0x38]
00d1d350  660f2ec8                UCOMISD XMM1,XMM0
00d1d354  752b                    JNZ 0x00d1d381
00d1d356  7a29                    JP 0x00d1d381
00d1d358  f20f104040              MOVSD XMM0,qword ptr [RAX + 0x40]
00d1d35d  f20f104b40              MOVSD XMM1,qword ptr [RBX + 0x40]
00d1d362  660f2ec8                UCOMISD XMM1,XMM0
00d1d366  7519                    JNZ 0x00d1d381
00d1d368  7a17                    JP 0x00d1d381
00d1d36a  f20f104048              MOVSD XMM0,qword ptr [RAX + 0x48]
00d1d36f  f20f104b48              MOVSD XMM1,qword ptr [RBX + 0x48]
00d1d374  660f2ec8                UCOMISD XMM1,XMM0
00d1d378  0f94c0                  SETZ AL
00d1d37b  0f9bc1                  SETNP CL
00d1d37e  21c8                    AND EAX,ECX
00d1d380  c3                      RET
00d1d381  31c0                    XOR EAX,EAX
00d1d383  c3                      RET
