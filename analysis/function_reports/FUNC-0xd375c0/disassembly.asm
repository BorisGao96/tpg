// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.removeImageMarkdown
// function_id: FUNC-0xd375c0
// entry: 0xd375c0  body_end(excl): 0xd376a9
// instructions: 67

00d375c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d375c4  0f86c2000000            JBE 0x00d3768c
00d375ca  55                      PUSH RBP
00d375cb  4889e5                  MOV RBP,RSP
00d375ce  4883ec28                SUB RSP,0x28
00d375d2  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d375d7  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d375dc  488d0541623c00          LEA RAX,[0x10fd824]
00d375e3  bb0f000000              MOV EBX,0xf
00d375e8  e853418eff              CALL 0x0061b740
00d375ed  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00d375f2  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d375f7  31ff                    XOR EDI,EDI
00d375f9  31f6                    XOR ESI,ESI
00d375fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d37600  e8bb4c8eff              CALL 0x0061c2c0
00d37605  90                      NOP
00d37606  4883fb02                CMP RBX,0x2
00d3760a  7c0a                    JL 0x00d37616
00d3760c  668138215b              CMP word ptr [RAX],0x5b21
00d37611  0f94c2                  SETZ DL
00d37614  eb02                    JMP 0x00d37618
00d37616  31d2                    XOR EDX,EDX
00d37618  84d2                    TEST DL,DL
00d3761a  741e                    JZ 0x00d3763a
00d3761c  0f1f4000                NOP dword ptr [RAX]
00d37620  4883fb02                CMP RBX,0x2
00d37624  7258                    JC 0x00d3767e
00d37626  4883c3fe                ADD RBX,-0x2
00d3762a  4889da                  MOV RDX,RBX
00d3762d  48f7da                  NEG RDX
00d37630  48c1fa3f                SAR RDX,0x3f
00d37634  83e202                  AND EDX,0x2
00d37637  4801d0                  ADD RAX,RDX
00d3763a  90                      NOP
00d3763b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d37640  4885db                  TEST RBX,RBX
00d37643  7408                    JZ 0x00d3764d
00d37645  803821                  CMP byte ptr [RAX],0x21
00d37648  0f94c2                  SETZ DL
00d3764b  eb02                    JMP 0x00d3764f
00d3764d  31d2                    XOR EDX,EDX
00d3764f  84d2                    TEST DL,DL
00d37651  7419                    JZ 0x00d3766c
00d37653  4883fb01                CMP RBX,0x1
00d37657  7219                    JC 0x00d37672
00d37659  48ffcb                  DEC RBX
00d3765c  4889d9                  MOV RCX,RBX
00d3765f  48f7d9                  NEG RCX
00d37662  48c1f93f                SAR RCX,0x3f
00d37666  83e101                  AND ECX,0x1
00d37669  4801c8                  ADD RAX,RCX
00d3766c  4883c428                ADD RSP,0x28
00d37670  5d                      POP RBP
00d37671  c3                      RET
00d37672  b801000000              MOV EAX,0x1
00d37677  31c9                    XOR ECX,ECX
00d37679  e8a2ca73ff              CALL 0x00474120
00d3767e  b802000000              MOV EAX,0x2
00d37683  4889d9                  MOV RCX,RBX
00d37686  e895ca73ff              CALL 0x00474120
00d3768c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d37691  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d37696  e845a773ff              CALL 0x00471de0
00d3769b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d376a0  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d376a5  e916ffffff              JMP 0x00d375c0
