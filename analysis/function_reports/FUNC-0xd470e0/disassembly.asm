// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesSimpleDrawParam
// function_id: FUNC-0xd470e0
// entry: 0xd470e0  body_end(excl): 0xd471fa
// instructions: 71

00d470e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d470e4  0f86f3000000            JBE 0x00d471dd
00d470ea  55                      PUSH RBP
00d470eb  4889e5                  MOV RBP,RSP
00d470ee  4883ec18                SUB RSP,0x18
00d470f2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d470f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d470ff  90                      NOP
00d47100  48394808                CMP qword ptr [RAX + 0x8],RCX
00d47104  0f85cb000000            JNZ 0x00d471d5
00d4710a  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4710e  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d47112  0f85bd000000            JNZ 0x00d471d5
00d47118  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d4711c  0f1f4000                NOP dword ptr [RAX]
00d47120  48394b18                CMP qword ptr [RBX + 0x18],RCX
00d47124  0f85ab000000            JNZ 0x00d471d5
00d4712a  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d4712e  48394b20                CMP qword ptr [RBX + 0x20],RCX
00d47132  0f859d000000            JNZ 0x00d471d5
00d47138  488b4b30                MOV RCX,qword ptr [RBX + 0x30]
00d4713c  0f1f4000                NOP dword ptr [RAX]
00d47140  48394830                CMP qword ptr [RAX + 0x30],RCX
00d47144  0f858b000000            JNZ 0x00d471d5
00d4714a  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d4714e  48394b38                CMP qword ptr [RBX + 0x38],RCX
00d47152  0f857d000000            JNZ 0x00d471d5
00d47158  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d4715c  0f1f4000                NOP dword ptr [RAX]
00d47160  48394b40                CMP qword ptr [RBX + 0x40],RCX
00d47164  756f                    JNZ 0x00d471d5
00d47166  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d4716a  48394b48                CMP qword ptr [RBX + 0x48],RCX
00d4716e  7565                    JNZ 0x00d471d5
00d47170  488b4850                MOV RCX,qword ptr [RAX + 0x50]
00d47174  48394b50                CMP qword ptr [RBX + 0x50],RCX
00d47178  755b                    JNZ 0x00d471d5
00d4717a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4717f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d47184  488d4858                LEA RCX,[RAX + 0x58]
00d47188  488d5358                LEA RDX,[RBX + 0x58]
00d4718c  4889c8                  MOV RAX,RCX
00d4718f  4889d3                  MOV RBX,RDX
00d47192  e849efffff              CALL 0x00d460e0
00d47197  84c0                    TEST AL,AL
00d47199  743a                    JZ 0x00d471d5
00d4719b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d471a0  488b1a                  MOV RBX,qword ptr [RDX]
00d471a3  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d471a8  488b06                  MOV RAX,qword ptr [RSI]
00d471ab  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d471af  e8cc056cff              CALL 0x00407780
00d471b4  84c0                    TEST AL,AL
00d471b6  741d                    JZ 0x00d471d5
00d471b8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d471bd  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00d471c1  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d471c6  488b4228                MOV RAX,qword ptr [RDX + 0x28]
00d471ca  488b4a30                MOV RCX,qword ptr [RDX + 0x30]
00d471ce  e8ad056cff              CALL 0x00407780
00d471d3  eb02                    JMP 0x00d471d7
00d471d5  31c0                    XOR EAX,EAX
00d471d7  4883c418                ADD RSP,0x18
00d471db  5d                      POP RBP
00d471dc  c3                      RET
00d471dd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d471e2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d471e7  e8f4ab72ff              CALL 0x00471de0
00d471ec  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d471f1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d471f6  e9e5feffff              JMP 0x00d470e0
