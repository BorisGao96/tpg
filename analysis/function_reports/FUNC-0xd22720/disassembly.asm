// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelConfig
// function_id: FUNC-0xd22720
// entry: 0xd22720  body_end(excl): 0xd227b6
// instructions: 48

00d22720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d22724  7673                    JBE 0x00d22799
00d22726  55                      PUSH RBP
00d22727  4889e5                  MOV RBP,RSP
00d2272a  4883ec18                SUB RSP,0x18
00d2272e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d22733  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d22738  e8834dffff              CALL 0x00d174c0
00d2273d  0f1f00                  NOP dword ptr [RAX]
00d22740  84c0                    TEST AL,AL
00d22742  754d                    JNZ 0x00d22791
00d22744  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d22749  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d2274d  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d22752  488d1de87b3d00          LEA RBX,[0x10fa341]
00d22759  b90c000000              MOV ECX,0xc
00d2275e  6690                    NOP
00d22760  ffd2                    CALL RDX
00d22762  84c9                    TEST CL,CL
00d22764  7423                    JZ 0x00d22789
00d22766  4885c0                  TEST RAX,RAX
00d22769  741e                    JZ 0x00d22789
00d2276b  488d0d2e3d1f00          LEA RCX,[0xf164a0]
00d22772  4839c8                  CMP RAX,RCX
00d22775  750a                    JNZ 0x00d22781
00d22777  4889d8                  MOV RAX,RBX
00d2277a  4883c418                ADD RSP,0x18
00d2277e  5d                      POP RBP
00d2277f  90                      NOP
00d22780  c3                      RET
00d22781  31c0                    XOR EAX,EAX
00d22783  4883c418                ADD RSP,0x18
00d22787  5d                      POP RBP
00d22788  c3                      RET
00d22789  31c0                    XOR EAX,EAX
00d2278b  4883c418                ADD RSP,0x18
00d2278f  5d                      POP RBP
00d22790  c3                      RET
00d22791  31c0                    XOR EAX,EAX
00d22793  4883c418                ADD RSP,0x18
00d22797  5d                      POP RBP
00d22798  c3                      RET
00d22799  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2279e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d227a3  e838f674ff              CALL 0x00471de0
00d227a8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d227ad  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d227b2  e969ffffff              JMP 0x00d22720
