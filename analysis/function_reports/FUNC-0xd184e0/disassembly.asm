// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.CompletionReplyRstString
// function_id: FUNC-0xd184e0
// entry: 0xd184e0  body_end(excl): 0xd18588
// instructions: 48

00d184e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d184e4  0f8681000000            JBE 0x00d1856b
00d184ea  55                      PUSH RBP
00d184eb  4889e5                  MOV RBP,RSP
00d184ee  4883ec18                SUB RSP,0x18
00d184f2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d184f7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d184fc  0f1f4000                NOP dword ptr [RAX]
00d18500  e8bbefffff              CALL 0x00d174c0
00d18505  84c0                    TEST AL,AL
00d18507  7548                    JNZ 0x00d18551
00d18509  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1850e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d18512  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d18517  488d1d29e43d00          LEA RBX,[0x10f6947]
00d1851e  b909000000              MOV ECX,0x9
00d18523  ffd2                    CALL RDX
00d18525  84c9                    TEST CL,CL
00d18527  741e                    JZ 0x00d18547
00d18529  4885c0                  TEST RAX,RAX
00d1852c  7419                    JZ 0x00d18547
00d1852e  488d158b1f2200          LEA RDX,[0xf3a4c0]
00d18535  4839d0                  CMP RAX,RDX
00d18538  7521                    JNZ 0x00d1855b
00d1853a  488b03                  MOV RAX,qword ptr [RBX]
00d1853d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d18541  4883c418                ADD RSP,0x18
00d18545  5d                      POP RBP
00d18546  c3                      RET
00d18547  31c0                    XOR EAX,EAX
00d18549  31db                    XOR EBX,EBX
00d1854b  4883c418                ADD RSP,0x18
00d1854f  5d                      POP RBP
00d18550  c3                      RET
00d18551  31c0                    XOR EAX,EAX
00d18553  31db                    XOR EBX,EBX
00d18555  4883c418                ADD RSP,0x18
00d18559  5d                      POP RBP
00d1855a  c3                      RET
00d1855b  4889d3                  MOV RBX,RDX
00d1855e  488d0dbbc52500          LEA RCX,[0xf74b20]
00d18565  e8d6736fff              CALL 0x0040f940
00d1856b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d18570  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d18575  e8669875ff              CALL 0x00471de0
00d1857a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1857f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d18584  e957ffffff              JMP 0x00d184e0
