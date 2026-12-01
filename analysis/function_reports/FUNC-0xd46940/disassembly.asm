// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesIDPictureParam
// function_id: FUNC-0xd46940
// entry: 0xd46940  body_end(excl): 0xd46a1e
// instructions: 55

00d46940  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46944  0f86b7000000            JBE 0x00d46a01
00d4694a  55                      PUSH RBP
00d4694b  4889e5                  MOV RBP,RSP
00d4694e  4883ec18                SUB RSP,0x18
00d46952  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46956  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4695f  90                      NOP
00d46960  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46964  0f858f000000            JNZ 0x00d469f9
00d4696a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d4696e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46972  0f8581000000            JNZ 0x00d469f9
00d46978  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4697d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46982  488d8880000000          LEA RCX,[RAX + 0x80]
00d46989  488d9380000000          LEA RDX,[RBX + 0x80]
00d46990  4889c8                  MOV RAX,RCX
00d46993  4889d3                  MOV RBX,RDX
00d46996  e845f7ffff              CALL 0x00d460e0
00d4699b  84c0                    TEST AL,AL
00d4699d  745a                    JZ 0x00d469f9
00d4699f  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d469a4  488b1a                  MOV RBX,qword ptr [RDX]
00d469a7  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d469ac  488b06                  MOV RAX,qword ptr [RSI]
00d469af  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d469b3  e8c80d6cff              CALL 0x00407780
00d469b8  84c0                    TEST AL,AL
00d469ba  743d                    JZ 0x00d469f9
00d469bc  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d469c1  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d469c5  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d469ca  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d469ce  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d469d2  e8a90d6cff              CALL 0x00407780
00d469d7  84c0                    TEST AL,AL
00d469d9  741e                    JZ 0x00d469f9
00d469db  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d469e0  4883c020                ADD RAX,0x20
00d469e4  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d469e9  4883c320                ADD RBX,0x20
00d469ed  b960000000              MOV ECX,0x60
00d469f2  e8890d6cff              CALL 0x00407780
00d469f7  eb02                    JMP 0x00d469fb
00d469f9  31c0                    XOR EAX,EAX
00d469fb  4883c418                ADD RSP,0x18
00d469ff  5d                      POP RBP
00d46a00  c3                      RET
00d46a01  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46a06  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46a0b  e8d0b372ff              CALL 0x00471de0
00d46a10  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46a15  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46a1a  e921ffffff              JMP 0x00d46940
