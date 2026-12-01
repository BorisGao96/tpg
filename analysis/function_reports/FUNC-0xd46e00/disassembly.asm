// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesPanoramaGenParam
// function_id: FUNC-0xd46e00
// entry: 0xd46e00  body_end(excl): 0xd46eba
// instructions: 51

00d46e00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46e04  0f8693000000            JBE 0x00d46e9d
00d46e0a  55                      PUSH RBP
00d46e0b  4889e5                  MOV RBP,RSP
00d46e0e  4883ec18                SUB RSP,0x18
00d46e12  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46e16  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46e1a  7579                    JNZ 0x00d46e95
00d46e1c  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46e20  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46e24  756f                    JNZ 0x00d46e95
00d46e26  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d46e2a  48394b20                CMP qword ptr [RBX + 0x20],RCX
00d46e2e  7565                    JNZ 0x00d46e95
00d46e30  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00d46e34  48394b28                CMP qword ptr [RBX + 0x28],RCX
00d46e38  755b                    JNZ 0x00d46e95
00d46e3a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46e3f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46e44  488d4830                LEA RCX,[RAX + 0x30]
00d46e48  488d5330                LEA RDX,[RBX + 0x30]
00d46e4c  4889c8                  MOV RAX,RCX
00d46e4f  4889d3                  MOV RBX,RDX
00d46e52  e889f2ffff              CALL 0x00d460e0
00d46e57  84c0                    TEST AL,AL
00d46e59  743a                    JZ 0x00d46e95
00d46e5b  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46e60  488b1a                  MOV RBX,qword ptr [RDX]
00d46e63  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46e68  488b06                  MOV RAX,qword ptr [RSI]
00d46e6b  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46e6f  e80c096cff              CALL 0x00407780
00d46e74  84c0                    TEST AL,AL
00d46e76  741d                    JZ 0x00d46e95
00d46e78  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46e7d  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46e81  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d46e86  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d46e8a  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d46e8e  e8ed086cff              CALL 0x00407780
00d46e93  eb02                    JMP 0x00d46e97
00d46e95  31c0                    XOR EAX,EAX
00d46e97  4883c418                ADD RSP,0x18
00d46e9b  5d                      POP RBP
00d46e9c  c3                      RET
00d46e9d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46ea2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46ea7  e834af72ff              CALL 0x00471de0
00d46eac  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46eb1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46eb6  e945ffffff              JMP 0x00d46e00
