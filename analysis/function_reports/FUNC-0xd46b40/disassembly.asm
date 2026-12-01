// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesInferParam
// function_id: FUNC-0xd46b40
// entry: 0xd46b40  body_end(excl): 0xd46c14
// instructions: 55

00d46b40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d46b44  0f86ad000000            JBE 0x00d46bf7
00d46b4a  55                      PUSH RBP
00d46b4b  4889e5                  MOV RBP,RSP
00d46b4e  4883ec18                SUB RSP,0x18
00d46b52  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d46b56  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d46b5f  90                      NOP
00d46b60  48394808                CMP qword ptr [RAX + 0x8],RCX
00d46b64  0f8585000000            JNZ 0x00d46bef
00d46b6a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d46b6e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d46b72  757b                    JNZ 0x00d46bef
00d46b74  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d46b79  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46b7e  488d4870                LEA RCX,[RAX + 0x70]
00d46b82  488d5370                LEA RDX,[RBX + 0x70]
00d46b86  4889c8                  MOV RAX,RCX
00d46b89  4889d3                  MOV RBX,RDX
00d46b8c  e84ff5ffff              CALL 0x00d460e0
00d46b91  84c0                    TEST AL,AL
00d46b93  745a                    JZ 0x00d46bef
00d46b95  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46b9a  488b1a                  MOV RBX,qword ptr [RDX]
00d46b9d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46ba2  488b06                  MOV RAX,qword ptr [RSI]
00d46ba5  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46ba9  e8d20b6cff              CALL 0x00407780
00d46bae  84c0                    TEST AL,AL
00d46bb0  743d                    JZ 0x00d46bef
00d46bb2  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46bb7  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d46bbb  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46bc0  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46bc4  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46bc8  e8b30b6cff              CALL 0x00407780
00d46bcd  84c0                    TEST AL,AL
00d46bcf  741e                    JZ 0x00d46bef
00d46bd1  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46bd6  4883c020                ADD RAX,0x20
00d46bda  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d46bdf  4883c320                ADD RBX,0x20
00d46be3  b950000000              MOV ECX,0x50
00d46be8  e8930b6cff              CALL 0x00407780
00d46bed  eb02                    JMP 0x00d46bf1
00d46bef  31c0                    XOR EAX,EAX
00d46bf1  4883c418                ADD RSP,0x18
00d46bf5  5d                      POP RBP
00d46bf6  c3                      RET
00d46bf7  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d46bfc  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46c01  e8dab172ff              CALL 0x00471de0
00d46c06  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d46c0b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46c10  e92bffffff              JMP 0x00d46b40
