// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesDoodleParam
// function_id: FUNC-0xd466e0
// entry: 0xd466e0  body_end(excl): 0xd4680c
// instructions: 76

00d466e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d466e4  0f8605010000            JBE 0x00d467ef
00d466ea  55                      PUSH RBP
00d466eb  4889e5                  MOV RBP,RSP
00d466ee  4883ec18                SUB RSP,0x18
00d466f2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d466f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d466ff  90                      NOP
00d46700  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46704  0f85dd000000            JNZ 0x00d467e7
00d4670a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d4670e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46712  0f85cf000000            JNZ 0x00d467e7
00d46718  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d4671c  0f1f4000                NOP dword ptr [RAX]
00d46720  48394828                CMP qword ptr [RAX + 0x28],RCX
00d46724  0f85bd000000            JNZ 0x00d467e7
00d4672a  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d4672e  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d46732  0f85af000000            JNZ 0x00d467e7
00d46738  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d4673c  0f1f4000                NOP dword ptr [RAX]
00d46740  48394b38                CMP qword ptr [RBX + 0x38],RCX
00d46744  0f859d000000            JNZ 0x00d467e7
00d4674a  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d4674e  48394b40                CMP qword ptr [RBX + 0x40],RCX
00d46752  0f858f000000            JNZ 0x00d467e7
00d46758  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d4675c  0f1f4000                NOP dword ptr [RAX]
00d46760  48394b48                CMP qword ptr [RBX + 0x48],RCX
00d46764  0f857d000000            JNZ 0x00d467e7
00d4676a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4676f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46774  488d4850                LEA RCX,[RAX + 0x50]
00d46778  488d5350                LEA RDX,[RBX + 0x50]
00d4677c  4889c8                  MOV RAX,RCX
00d4677f  4889d3                  MOV RBX,RDX
00d46782  e859f9ffff              CALL 0x00d460e0
00d46787  84c0                    TEST AL,AL
00d46789  745c                    JZ 0x00d467e7
00d4678b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46790  488b1a                  MOV RBX,qword ptr [RDX]
00d46793  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46798  488b06                  MOV RAX,qword ptr [RSI]
00d4679b  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d4679f  90                      NOP
00d467a0  e8db0f6cff              CALL 0x00407780
00d467a5  84c0                    TEST AL,AL
00d467a7  743e                    JZ 0x00d467e7
00d467a9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d467ae  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d467b2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d467b7  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d467bb  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d467bf  90                      NOP
00d467c0  e8bb0f6cff              CALL 0x00407780
00d467c5  84c0                    TEST AL,AL
00d467c7  741e                    JZ 0x00d467e7
00d467c9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d467ce  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d467d2  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d467d7  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d467db  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00d467df  90                      NOP
00d467e0  e89b0f6cff              CALL 0x00407780
00d467e5  eb02                    JMP 0x00d467e9
00d467e7  31c0                    XOR EAX,EAX
00d467e9  4883c418                ADD RSP,0x18
00d467ed  5d                      POP RBP
00d467ee  c3                      RET
00d467ef  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d467f4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d467f9  e8e2b572ff              CALL 0x00471de0
00d467fe  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46803  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46808  e9d3feffff              JMP 0x00d466e0
