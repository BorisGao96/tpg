// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
// function_id: FUNC-0xd1d680
// entry: 0xd1d680  body_end(excl): 0xd1d70c
// instructions: 40

00d1d680  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d684  7669                    JBE 0x00d1d6ef
00d1d686  55                      PUSH RBP
00d1d687  4889e5                  MOV RBP,RSP
00d1d68a  4883ec18                SUB RSP,0x18
00d1d68e  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1d692  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1d696  754f                    JNZ 0x00d1d6e7
00d1d698  488b5018                MOV RDX,qword ptr [RAX + 0x18]
00d1d69c  0f1f4000                NOP dword ptr [RAX]
00d1d6a0  48395318                CMP qword ptr [RBX + 0x18],RDX
00d1d6a4  7541                    JNZ 0x00d1d6e7
00d1d6a6  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1d6ab  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1d6b0  488b13                  MOV RDX,qword ptr [RBX]
00d1d6b3  488b30                  MOV RSI,qword ptr [RAX]
00d1d6b6  4889f0                  MOV RAX,RSI
00d1d6b9  4889d3                  MOV RBX,RDX
00d1d6bc  0f1f4000                NOP dword ptr [RAX]
00d1d6c0  e8bba06eff              CALL 0x00407780
00d1d6c5  84c0                    TEST AL,AL
00d1d6c7  741e                    JZ 0x00d1d6e7
00d1d6c9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d6ce  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d1d6d2  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1d6d7  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d1d6db  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d1d6df  90                      NOP
00d1d6e0  e89ba06eff              CALL 0x00407780
00d1d6e5  eb02                    JMP 0x00d1d6e9
00d1d6e7  31c0                    XOR EAX,EAX
00d1d6e9  4883c418                ADD RSP,0x18
00d1d6ed  5d                      POP RBP
00d1d6ee  c3                      RET
00d1d6ef  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d6f4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d6f9  e8e24675ff              CALL 0x00471de0
00d1d6fe  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d703  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d708  e973ffffff              JMP 0x00d1d680
