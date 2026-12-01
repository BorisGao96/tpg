// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::type:.eq.app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
// function_id: FUNC-0xd1d440
// entry: 0xd1d440  body_end(excl): 0xd1d5e4
// instructions: 99

00d1d440  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1d444  0f8679010000            JBE 0x00d1d5c3
00d1d44a  55                      PUSH RBP
00d1d44b  4889e5                  MOV RBP,RSP
00d1d44e  4883ec18                SUB RSP,0x18
00d1d452  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d1d456  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d1d45f  90                      NOP
00d1d460  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d1d464  0f8551010000            JNZ 0x00d1d5bb
00d1d46a  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d1d46e  48395018                CMP qword ptr [RAX + 0x18],RDX
00d1d472  0f8543010000            JNZ 0x00d1d5bb
00d1d478  488b5350                MOV RDX,qword ptr [RBX + 0x50]
00d1d47c  0f1f4000                NOP dword ptr [RAX]
00d1d480  48395050                CMP qword ptr [RAX + 0x50],RDX
00d1d484  0f8531010000            JNZ 0x00d1d5bb
00d1d48a  488b5360                MOV RDX,qword ptr [RBX + 0x60]
00d1d48e  48395060                CMP qword ptr [RAX + 0x60],RDX
00d1d492  0f8523010000            JNZ 0x00d1d5bb
00d1d498  488b5070                MOV RDX,qword ptr [RAX + 0x70]
00d1d49c  0f1f4000                NOP dword ptr [RAX]
00d1d4a0  48395370                CMP qword ptr [RBX + 0x70],RDX
00d1d4a4  0f8511010000            JNZ 0x00d1d5bb
00d1d4aa  488b9380000000          MOV RDX,qword ptr [RBX + 0x80]
00d1d4b1  48399080000000          CMP qword ptr [RAX + 0x80],RDX
00d1d4b8  0f85fd000000            JNZ 0x00d1d5bb
00d1d4be  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d1d4c5  48399388000000          CMP qword ptr [RBX + 0x88],RDX
00d1d4cc  0f85e9000000            JNZ 0x00d1d5bb
00d1d4d2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1d4d7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1d4dc  488b13                  MOV RDX,qword ptr [RBX]
00d1d4df  488b30                  MOV RSI,qword ptr [RAX]
00d1d4e2  4889f0                  MOV RAX,RSI
00d1d4e5  4889d3                  MOV RBX,RDX
00d1d4e8  e893a26eff              CALL 0x00407780
00d1d4ed  84c0                    TEST AL,AL
00d1d4ef  0f84c6000000            JZ 0x00d1d5bb
00d1d4f5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d4fa  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d1d4fe  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1d503  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d1d507  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d1d50b  e870a26eff              CALL 0x00407780
00d1d510  84c0                    TEST AL,AL
00d1d512  0f84a3000000            JZ 0x00d1d5bb
00d1d518  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d1d51d  488d5020                LEA RDX,[RAX + 0x20]
00d1d521  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1d526  488d7320                LEA RSI,[RBX + 0x20]
00d1d52a  b928000000              MOV ECX,0x28
00d1d52f  4889d0                  MOV RAX,RDX
00d1d532  4889f3                  MOV RBX,RSI
00d1d535  e846a26eff              CALL 0x00407780
00d1d53a  84c0                    TEST AL,AL
00d1d53c  747d                    JZ 0x00d1d5bb
00d1d53e  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d543  488b5a48                MOV RBX,qword ptr [RDX + 0x48]
00d1d547  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1d54c  488b4648                MOV RAX,qword ptr [RSI + 0x48]
00d1d550  488b4e50                MOV RCX,qword ptr [RSI + 0x50]
00d1d554  e827a26eff              CALL 0x00407780
00d1d559  84c0                    TEST AL,AL
00d1d55b  745e                    JZ 0x00d1d5bb
00d1d55d  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d562  488b5a58                MOV RBX,qword ptr [RDX + 0x58]
00d1d566  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1d56b  488b4658                MOV RAX,qword ptr [RSI + 0x58]
00d1d56f  488b4e60                MOV RCX,qword ptr [RSI + 0x60]
00d1d573  e808a26eff              CALL 0x00407780
00d1d578  84c0                    TEST AL,AL
00d1d57a  743f                    JZ 0x00d1d5bb
00d1d57c  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d581  488b5a68                MOV RBX,qword ptr [RDX + 0x68]
00d1d585  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1d58a  488b4668                MOV RAX,qword ptr [RSI + 0x68]
00d1d58e  488b4e70                MOV RCX,qword ptr [RSI + 0x70]
00d1d592  e8e9a16eff              CALL 0x00407780
00d1d597  84c0                    TEST AL,AL
00d1d599  7420                    JZ 0x00d1d5bb
00d1d59b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d1d5a0  488b5a78                MOV RBX,qword ptr [RDX + 0x78]
00d1d5a4  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1d5a9  488b4278                MOV RAX,qword ptr [RDX + 0x78]
00d1d5ad  488b8a80000000          MOV RCX,qword ptr [RDX + 0x80]
00d1d5b4  e8c7a16eff              CALL 0x00407780
00d1d5b9  eb02                    JMP 0x00d1d5bd
00d1d5bb  31c0                    XOR EAX,EAX
00d1d5bd  4883c418                ADD RSP,0x18
00d1d5c1  5d                      POP RBP
00d1d5c2  c3                      RET
00d1d5c3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d5c8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1d5cd  e80e4875ff              CALL 0x00471de0
00d1d5d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d5d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1d5dc  0f1f4000                NOP dword ptr [RAX]
00d1d5e0  e95bfeffff              JMP 0x00d1d440
