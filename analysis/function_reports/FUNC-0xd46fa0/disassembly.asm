// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesSamAutoMaskParam
// function_id: FUNC-0xd46fa0
// entry: 0xd46fa0  body_end(excl): 0xd470da
// instructions: 78

00d46fa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46fa4  0f8613010000            JBE 0x00d470bd
00d46faa  55                      PUSH RBP
00d46fab  4889e5                  MOV RBP,RSP
00d46fae  4883ec18                SUB RSP,0x18
00d46fb2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46fb6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46fbf  90                      NOP
00d46fc0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46fc4  0f85eb000000            JNZ 0x00d470b5
00d46fca  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46fce  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46fd2  0f85dd000000            JNZ 0x00d470b5
00d46fd8  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00d46fdc  0f1f4000                NOP dword ptr [RAX]
00d46fe0  48394b28                CMP qword ptr [RBX + 0x28],RCX
00d46fe4  0f85cb000000            JNZ 0x00d470b5
00d46fea  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00d46fee  48394838                CMP qword ptr [RAX + 0x38],RCX
00d46ff2  0f85bd000000            JNZ 0x00d470b5
00d46ff8  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46ffd  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d47002  488d4870                LEA RCX,[RAX + 0x70]
00d47006  488d5370                LEA RDX,[RBX + 0x70]
00d4700a  4889c8                  MOV RAX,RCX
00d4700d  4889d3                  MOV RBX,RDX
00d47010  e8cbf0ffff              CALL 0x00d460e0
00d47015  84c0                    TEST AL,AL
00d47017  0f8498000000            JZ 0x00d470b5
00d4701d  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d47022  488b1a                  MOV RBX,qword ptr [RDX]
00d47025  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4702a  488b06                  MOV RAX,qword ptr [RSI]
00d4702d  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d47031  e84a076cff              CALL 0x00407780
00d47036  84c0                    TEST AL,AL
00d47038  747b                    JZ 0x00d470b5
00d4703a  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4703f  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d47043  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47048  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d4704c  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d47050  e82b076cff              CALL 0x00407780
00d47055  84c0                    TEST AL,AL
00d47057  745c                    JZ 0x00d470b5
00d47059  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4705e  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d47062  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47067  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d4706b  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d4706f  e80c076cff              CALL 0x00407780
00d47074  84c0                    TEST AL,AL
00d47076  743d                    JZ 0x00d470b5
00d47078  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4707d  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d47081  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47086  488b4630                MOV RAX,qword ptr [RSI + 0x30]
00d4708a  488b4e38                MOV RCX,qword ptr [RSI + 0x38]
00d4708e  e8ed066cff              CALL 0x00407780
00d47093  84c0                    TEST AL,AL
00d47095  741e                    JZ 0x00d470b5
00d47097  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d4709c  4883c040                ADD RAX,0x40
00d470a0  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d470a5  4883c340                ADD RBX,0x40
00d470a9  b930000000              MOV ECX,0x30
00d470ae  e8cd066cff              CALL 0x00407780
00d470b3  eb02                    JMP 0x00d470b7
00d470b5  31c0                    XOR EAX,EAX
00d470b7  4883c418                ADD RSP,0x18
00d470bb  5d                      POP RBP
00d470bc  c3                      RET
00d470bd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d470c2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d470c7  e814ad72ff              CALL 0x00471de0
00d470cc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d470d1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d470d6  e9c5feffff              JMP 0x00d46fa0
