// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/browser_result_repo::type:.eq.app/internal/web/repository/api_repo/browser_result_repo.TrimParam·1
// function_id: FUNC-0xe436c0
// entry: 0xe436c0  body_end(excl): 0xe4374c
// instructions: 40

00e436c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e436c4  7669                    JBE 0x00e4372f
00e436c6  55                      PUSH RBP
00e436c7  4889e5                  MOV RBP,RSP
00e436ca  4883ec18                SUB RSP,0x18
00e436ce  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e436d2  48394b08                CMP qword ptr [RBX + 0x8],RCX
00e436d6  754f                    JNZ 0x00e43727
00e436d8  488b5018                MOV RDX,qword ptr [RAX + 0x18]
00e436dc  0f1f4000                NOP dword ptr [RAX]
00e436e0  48395318                CMP qword ptr [RBX + 0x18],RDX
00e436e4  7541                    JNZ 0x00e43727
00e436e6  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e436eb  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e436f0  488b13                  MOV RDX,qword ptr [RBX]
00e436f3  488b30                  MOV RSI,qword ptr [RAX]
00e436f6  4889f0                  MOV RAX,RSI
00e436f9  4889d3                  MOV RBX,RDX
00e436fc  0f1f4000                NOP dword ptr [RAX]
00e43700  e87b405cff              CALL 0x00407780
00e43705  84c0                    TEST AL,AL
00e43707  741e                    JZ 0x00e43727
00e43709  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00e4370e  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e43712  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00e43717  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e4371b  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e4371f  90                      NOP
00e43720  e85b405cff              CALL 0x00407780
00e43725  eb02                    JMP 0x00e43729
00e43727  31c0                    XOR EAX,EAX
00e43729  4883c418                ADD RSP,0x18
00e4372d  5d                      POP RBP
00e4372e  c3                      RET
00e4372f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e43734  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e43739  e8a2e662ff              CALL 0x00471de0
00e4373e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e43743  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e43748  e973ffffff              JMP 0x00e436c0
