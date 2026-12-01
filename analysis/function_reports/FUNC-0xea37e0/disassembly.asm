// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: type:.eq.struct_{_Code_int_"json:\"code\"";_Timestamp_string_"json:\"timestamp\"";_Msg_string_"json:\"msg\""_}
// function_id: FUNC-0xea37e0
// entry: 0xea37e0  body_end(excl): 0xea3873
// instructions: 41

00ea37e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea37e4  7670                    JBE 0x00ea3856
00ea37e6  55                      PUSH RBP
00ea37e7  4889e5                  MOV RBP,RSP
00ea37ea  4883ec18                SUB RSP,0x18
00ea37ee  488b10                  MOV RDX,qword ptr [RAX]
00ea37f1  483913                  CMP qword ptr [RBX],RDX
00ea37f4  7558                    JNZ 0x00ea384e
00ea37f6  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00ea37fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00ea3800  48394b10                CMP qword ptr [RBX + 0x10],RCX
00ea3804  7548                    JNZ 0x00ea384e
00ea3806  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00ea380a  48395320                CMP qword ptr [RBX + 0x20],RDX
00ea380e  753e                    JNZ 0x00ea384e
00ea3810  4889442428              MOV qword ptr [RSP + 0x28],RAX
00ea3815  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00ea381a  488b5308                MOV RDX,qword ptr [RBX + 0x8]
00ea381e  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00ea3822  4889f0                  MOV RAX,RSI
00ea3825  4889d3                  MOV RBX,RDX
00ea3828  e8533f56ff              CALL 0x00407780
00ea382d  84c0                    TEST AL,AL
00ea382f  741d                    JZ 0x00ea384e
00ea3831  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00ea3836  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00ea383a  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00ea383f  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00ea3843  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00ea3847  e8343f56ff              CALL 0x00407780
00ea384c  eb02                    JMP 0x00ea3850
00ea384e  31c0                    XOR EAX,EAX
00ea3850  4883c418                ADD RSP,0x18
00ea3854  5d                      POP RBP
00ea3855  c3                      RET
00ea3856  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea385b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea3860  e87be55cff              CALL 0x00471de0
00ea3865  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea386a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea386f  e96cffffff              JMP 0x00ea37e0
