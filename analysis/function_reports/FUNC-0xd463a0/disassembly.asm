// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesChangeBgParam
// function_id: FUNC-0xd463a0
// entry: 0xd463a0  body_end(excl): 0xd464ac
// instructions: 70

00d463a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d463a4  0f86e5000000            JBE 0x00d4648f
00d463aa  55                      PUSH RBP
00d463ab  4889e5                  MOV RBP,RSP
00d463ae  4883ec18                SUB RSP,0x18
00d463b2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d463b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d463bf  90                      NOP
00d463c0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d463c4  0f85bd000000            JNZ 0x00d46487
00d463ca  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d463ce  48394818                CMP qword ptr [RAX + 0x18],RCX
00d463d2  0f85af000000            JNZ 0x00d46487
00d463d8  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d463dc  0f1f4000                NOP dword ptr [RAX]
00d463e0  48394828                CMP qword ptr [RAX + 0x28],RCX
00d463e4  0f859d000000            JNZ 0x00d46487
00d463ea  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d463ef  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d463f4  488d4868                LEA RCX,[RAX + 0x68]
00d463f8  488d5368                LEA RDX,[RBX + 0x68]
00d463fc  4889c8                  MOV RAX,RCX
00d463ff  4889d3                  MOV RBX,RDX
00d46402  e8d9fcffff              CALL 0x00d460e0
00d46407  84c0                    TEST AL,AL
00d46409  747c                    JZ 0x00d46487
00d4640b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46410  488b1a                  MOV RBX,qword ptr [RDX]
00d46413  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46418  488b06                  MOV RAX,qword ptr [RSI]
00d4641b  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d4641f  90                      NOP
00d46420  e85b136cff              CALL 0x00407780
00d46425  84c0                    TEST AL,AL
00d46427  745e                    JZ 0x00d46487
00d46429  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4642e  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46432  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46437  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d4643b  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d4643f  90                      NOP
00d46440  e83b136cff              CALL 0x00407780
00d46445  84c0                    TEST AL,AL
00d46447  743e                    JZ 0x00d46487
00d46449  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4644e  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d46452  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46457  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d4645b  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d4645f  90                      NOP
00d46460  e81b136cff              CALL 0x00407780
00d46465  84c0                    TEST AL,AL
00d46467  741e                    JZ 0x00d46487
00d46469  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d4646e  4883c030                ADD RAX,0x30
00d46472  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d46477  4883c330                ADD RBX,0x30
00d4647b  b938000000              MOV ECX,0x38
00d46480  e8fb126cff              CALL 0x00407780
00d46485  eb02                    JMP 0x00d46489
00d46487  31c0                    XOR EAX,EAX
00d46489  4883c418                ADD RSP,0x18
00d4648d  5d                      POP RBP
00d4648e  c3                      RET
00d4648f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46494  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46499  e842b972ff              CALL 0x00471de0
00d4649e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d464a3  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d464a8  e9f3feffff              JMP 0x00d463a0
