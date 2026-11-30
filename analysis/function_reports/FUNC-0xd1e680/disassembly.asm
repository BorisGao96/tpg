// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.ContextKeyInfo
// function_id: FUNC-0xd1e680
// entry: 0xd1e680  body_end(excl): 0xd1e716
// instructions: 48

00d1e680  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1e684  7673                    JBE 0x00d1e6f9
00d1e686  55                      PUSH RBP
00d1e687  4889e5                  MOV RBP,RSP
00d1e68a  4883ec18                SUB RSP,0x18
00d1e68e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1e693  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1e698  e8238effff              CALL 0x00d174c0
00d1e69d  0f1f00                  NOP dword ptr [RAX]
00d1e6a0  84c0                    TEST AL,AL
00d1e6a2  754d                    JNZ 0x00d1e6f1
00d1e6a4  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1e6a9  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1e6ad  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1e6b2  488d1d66743d00          LEA RBX,[0x10f5b1f]
00d1e6b9  b908000000              MOV ECX,0x8
00d1e6be  6690                    NOP
00d1e6c0  ffd2                    CALL RDX
00d1e6c2  84c9                    TEST CL,CL
00d1e6c4  7423                    JZ 0x00d1e6e9
00d1e6c6  4885c0                  TEST RAX,RAX
00d1e6c9  741e                    JZ 0x00d1e6e9
00d1e6cb  488d0dce7c1f00          LEA RCX,[0xf163a0]
00d1e6d2  4839c8                  CMP RAX,RCX
00d1e6d5  750a                    JNZ 0x00d1e6e1
00d1e6d7  4889d8                  MOV RAX,RBX
00d1e6da  4883c418                ADD RSP,0x18
00d1e6de  5d                      POP RBP
00d1e6df  90                      NOP
00d1e6e0  c3                      RET
00d1e6e1  31c0                    XOR EAX,EAX
00d1e6e3  4883c418                ADD RSP,0x18
00d1e6e7  5d                      POP RBP
00d1e6e8  c3                      RET
00d1e6e9  31c0                    XOR EAX,EAX
00d1e6eb  4883c418                ADD RSP,0x18
00d1e6ef  5d                      POP RBP
00d1e6f0  c3                      RET
00d1e6f1  31c0                    XOR EAX,EAX
00d1e6f3  4883c418                ADD RSP,0x18
00d1e6f7  5d                      POP RBP
00d1e6f8  c3                      RET
00d1e6f9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1e6fe  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1e703  e8d83675ff              CALL 0x00471de0
00d1e708  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1e70d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1e712  e969ffffff              JMP 0x00d1e680
