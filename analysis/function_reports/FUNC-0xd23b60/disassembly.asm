// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelRoute
// function_id: FUNC-0xd23b60
// entry: 0xd23b60  body_end(excl): 0xd23bf6
// instructions: 48

00d23b60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d23b64  7673                    JBE 0x00d23bd9
00d23b66  55                      PUSH RBP
00d23b67  4889e5                  MOV RBP,RSP
00d23b6a  4883ec18                SUB RSP,0x18
00d23b6e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d23b73  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d23b78  e84339ffff              CALL 0x00d174c0
00d23b7d  0f1f00                  NOP dword ptr [RAX]
00d23b80  84c0                    TEST AL,AL
00d23b82  754d                    JNZ 0x00d23bd1
00d23b84  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d23b89  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d23b8d  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d23b92  488d1d4a573d00          LEA RBX,[0x10f92e3]
00d23b99  b90b000000              MOV ECX,0xb
00d23b9e  6690                    NOP
00d23ba0  ffd2                    CALL RDX
00d23ba2  84c9                    TEST CL,CL
00d23ba4  7423                    JZ 0x00d23bc9
00d23ba6  4885c0                  TEST RAX,RAX
00d23ba9  741e                    JZ 0x00d23bc9
00d23bab  488d0d2e291f00          LEA RCX,[0xf164e0]
00d23bb2  4839c8                  CMP RAX,RCX
00d23bb5  750a                    JNZ 0x00d23bc1
00d23bb7  4889d8                  MOV RAX,RBX
00d23bba  4883c418                ADD RSP,0x18
00d23bbe  5d                      POP RBP
00d23bbf  90                      NOP
00d23bc0  c3                      RET
00d23bc1  31c0                    XOR EAX,EAX
00d23bc3  4883c418                ADD RSP,0x18
00d23bc7  5d                      POP RBP
00d23bc8  c3                      RET
00d23bc9  31c0                    XOR EAX,EAX
00d23bcb  4883c418                ADD RSP,0x18
00d23bcf  5d                      POP RBP
00d23bd0  c3                      RET
00d23bd1  31c0                    XOR EAX,EAX
00d23bd3  4883c418                ADD RSP,0x18
00d23bd7  5d                      POP RBP
00d23bd8  c3                      RET
00d23bd9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d23bde  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d23be3  e8f8e174ff              CALL 0x00471de0
00d23be8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d23bed  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d23bf2  e969ffffff              JMP 0x00d23b60
