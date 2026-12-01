// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesOcrParam
// function_id: FUNC-0xd46c20
// entry: 0xd46c20  body_end(excl): 0xd46cf4
// instructions: 55

00d46c20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46c24  0f86ad000000            JBE 0x00d46cd7
00d46c2a  55                      PUSH RBP
00d46c2b  4889e5                  MOV RBP,RSP
00d46c2e  4883ec18                SUB RSP,0x18
00d46c32  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46c36  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46c3f  90                      NOP
00d46c40  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46c44  0f8585000000            JNZ 0x00d46ccf
00d46c4a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46c4e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46c52  757b                    JNZ 0x00d46ccf
00d46c54  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46c59  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46c5e  488d4848                LEA RCX,[RAX + 0x48]
00d46c62  488d5348                LEA RDX,[RBX + 0x48]
00d46c66  4889c8                  MOV RAX,RCX
00d46c69  4889d3                  MOV RBX,RDX
00d46c6c  e86ff4ffff              CALL 0x00d460e0
00d46c71  84c0                    TEST AL,AL
00d46c73  745a                    JZ 0x00d46ccf
00d46c75  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46c7a  488b1a                  MOV RBX,qword ptr [RDX]
00d46c7d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46c82  488b06                  MOV RAX,qword ptr [RSI]
00d46c85  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46c89  e8f20a6cff              CALL 0x00407780
00d46c8e  84c0                    TEST AL,AL
00d46c90  743d                    JZ 0x00d46ccf
00d46c92  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46c97  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46c9b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46ca0  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46ca4  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46ca8  e8d30a6cff              CALL 0x00407780
00d46cad  84c0                    TEST AL,AL
00d46caf  741e                    JZ 0x00d46ccf
00d46cb1  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46cb6  4883c020                ADD RAX,0x20
00d46cba  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d46cbf  4883c320                ADD RBX,0x20
00d46cc3  b928000000              MOV ECX,0x28
00d46cc8  e8b30a6cff              CALL 0x00407780
00d46ccd  eb02                    JMP 0x00d46cd1
00d46ccf  31c0                    XOR EAX,EAX
00d46cd1  4883c418                ADD RSP,0x18
00d46cd5  5d                      POP RBP
00d46cd6  c3                      RET
00d46cd7  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46cdc  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46ce1  e8fab072ff              CALL 0x00471de0
00d46ce6  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46ceb  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46cf0  e92bffffff              JMP 0x00d46c20
