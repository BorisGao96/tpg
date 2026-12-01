// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.MMApiBaseParam
// function_id: FUNC-0xd460e0
// entry: 0xd460e0  body_end(excl): 0xd46193
// instructions: 49

00d460e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d460e4  0f8689000000            JBE 0x00d46173
00d460ea  55                      PUSH RBP
00d460eb  4889e5                  MOV RBP,RSP
00d460ee  4883ec18                SUB RSP,0x18
00d460f2  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d460f6  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d460fa  756f                    JNZ 0x00d4616b
00d460fc  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d46100  48395018                CMP qword ptr [RAX + 0x18],RDX
00d46104  7565                    JNZ 0x00d4616b
00d46106  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00d4610a  48395328                CMP qword ptr [RBX + 0x28],RDX
00d4610e  755b                    JNZ 0x00d4616b
00d46110  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46115  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d4611a  488b13                  MOV RDX,qword ptr [RBX]
00d4611d  488b30                  MOV RSI,qword ptr [RAX]
00d46120  4889f0                  MOV RAX,RSI
00d46123  4889d3                  MOV RBX,RDX
00d46126  e855166cff              CALL 0x00407780
00d4612b  84c0                    TEST AL,AL
00d4612d  743c                    JZ 0x00d4616b
00d4612f  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46134  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46138  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4613d  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46141  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46145  e836166cff              CALL 0x00407780
00d4614a  84c0                    TEST AL,AL
00d4614c  741d                    JZ 0x00d4616b
00d4614e  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46153  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d46157  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d4615c  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d46160  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00d46164  e817166cff              CALL 0x00407780
00d46169  eb02                    JMP 0x00d4616d
00d4616b  31c0                    XOR EAX,EAX
00d4616d  4883c418                ADD RSP,0x18
00d46171  5d                      POP RBP
00d46172  c3                      RET
00d46173  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46178  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4617d  0f1f00                  NOP dword ptr [RAX]
00d46180  e85bbc72ff              CALL 0x00471de0
00d46185  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4618a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4618f  e94cffffff              JMP 0x00d460e0
