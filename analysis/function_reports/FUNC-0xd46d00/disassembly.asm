// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesOcrTableParam
// function_id: FUNC-0xd46d00
// entry: 0xd46d00  body_end(excl): 0xd46dec
// instructions: 62

00d46d00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46d04  0f86c5000000            JBE 0x00d46dcf
00d46d0a  55                      PUSH RBP
00d46d0b  4889e5                  MOV RBP,RSP
00d46d0e  4883ec18                SUB RSP,0x18
00d46d12  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46d16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46d1f  90                      NOP
00d46d20  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46d24  0f859d000000            JNZ 0x00d46dc7
00d46d2a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46d2e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46d32  0f858f000000            JNZ 0x00d46dc7
00d46d38  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d46d3c  0f1f4000                NOP dword ptr [RAX]
00d46d40  48394b20                CMP qword ptr [RBX + 0x20],RCX
00d46d44  0f857d000000            JNZ 0x00d46dc7
00d46d4a  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00d46d4e  48394b28                CMP qword ptr [RBX + 0x28],RCX
00d46d52  7573                    JNZ 0x00d46dc7
00d46d54  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00d46d58  48394b30                CMP qword ptr [RBX + 0x30],RCX
00d46d5c  7569                    JNZ 0x00d46dc7
00d46d5e  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d46d62  48394b38                CMP qword ptr [RBX + 0x38],RCX
00d46d66  755f                    JNZ 0x00d46dc7
00d46d68  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46d6d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46d72  488d4840                LEA RCX,[RAX + 0x40]
00d46d76  488d5340                LEA RDX,[RBX + 0x40]
00d46d7a  4889c8                  MOV RAX,RCX
00d46d7d  4889d3                  MOV RBX,RDX
00d46d80  e85bf3ffff              CALL 0x00d460e0
00d46d85  84c0                    TEST AL,AL
00d46d87  743e                    JZ 0x00d46dc7
00d46d89  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46d8e  488b1a                  MOV RBX,qword ptr [RDX]
00d46d91  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46d96  488b06                  MOV RAX,qword ptr [RSI]
00d46d99  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46d9d  0f1f00                  NOP dword ptr [RAX]
00d46da0  e8db096cff              CALL 0x00407780
00d46da5  84c0                    TEST AL,AL
00d46da7  741e                    JZ 0x00d46dc7
00d46da9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46dae  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46db2  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d46db7  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d46dbb  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d46dbf  90                      NOP
00d46dc0  e8bb096cff              CALL 0x00407780
00d46dc5  eb02                    JMP 0x00d46dc9
00d46dc7  31c0                    XOR EAX,EAX
00d46dc9  4883c418                ADD RSP,0x18
00d46dcd  5d                      POP RBP
00d46dce  c3                      RET
00d46dcf  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46dd4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46dd9  e802b072ff              CALL 0x00471de0
00d46dde  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46de3  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46de8  e913ffffff              JMP 0x00d46d00
