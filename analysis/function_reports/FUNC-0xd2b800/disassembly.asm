// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::type:.eq.app/internal/web/repository/api_repo/gpu_usage_api_repo.repo
// function_id: FUNC-0xd2b800
// entry: 0xd2b800  body_end(excl): 0xd2b884
// instructions: 39

00d2b800  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2b804  7660                    JBE 0x00d2b866
00d2b806  55                      PUSH RBP
00d2b807  4889e5                  MOV RBP,RSP
00d2b80a  4883ec18                SUB RSP,0x18
00d2b80e  488b10                  MOV RDX,qword ptr [RAX]
00d2b811  483913                  CMP qword ptr [RBX],RDX
00d2b814  7548                    JNZ 0x00d2b85e
00d2b816  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d2b81b  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d2b820  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00d2b824  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d2b828  4889d0                  MOV RAX,RDX
00d2b82b  4889f3                  MOV RBX,RSI
00d2b82e  e84dd16dff              CALL 0x00408980
00d2b833  84c0                    TEST AL,AL
00d2b835  7427                    JZ 0x00d2b85e
00d2b837  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d2b83c  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d2b840  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d2b845  48394610                CMP qword ptr [RSI + 0x10],RAX
00d2b849  7404                    JZ 0x00d2b84f
00d2b84b  31c0                    XOR EAX,EAX
00d2b84d  eb11                    JMP 0x00d2b860
00d2b84f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d2b853  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d2b857  e824d16dff              CALL 0x00408980
00d2b85c  eb02                    JMP 0x00d2b860
00d2b85e  31c0                    XOR EAX,EAX
00d2b860  4883c418                ADD RSP,0x18
00d2b864  5d                      POP RBP
00d2b865  c3                      RET
00d2b866  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2b86b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2b870  e86b6574ff              CALL 0x00471de0
00d2b875  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2b87a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2b87f  90                      NOP
00d2b880  e97bffffff              JMP 0x00d2b800
