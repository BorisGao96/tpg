// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesAutoRmWatermarkParam
// function_id: FUNC-0xd462c0
// entry: 0xd462c0  body_end(excl): 0xd46394
// instructions: 55

00d462c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d462c4  0f86ad000000            JBE 0x00d46377
00d462ca  55                      PUSH RBP
00d462cb  4889e5                  MOV RBP,RSP
00d462ce  4883ec18                SUB RSP,0x18
00d462d2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d462d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d462df  90                      NOP
00d462e0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d462e4  0f8585000000            JNZ 0x00d4636f
00d462ea  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d462ee  48394818                CMP qword ptr [RAX + 0x18],RCX
00d462f2  757b                    JNZ 0x00d4636f
00d462f4  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d462f9  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d462fe  488d4848                LEA RCX,[RAX + 0x48]
00d46302  488d5348                LEA RDX,[RBX + 0x48]
00d46306  4889c8                  MOV RAX,RCX
00d46309  4889d3                  MOV RBX,RDX
00d4630c  e8cffdffff              CALL 0x00d460e0
00d46311  84c0                    TEST AL,AL
00d46313  745a                    JZ 0x00d4636f
00d46315  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4631a  488b1a                  MOV RBX,qword ptr [RDX]
00d4631d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46322  488b06                  MOV RAX,qword ptr [RSI]
00d46325  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46329  e852146cff              CALL 0x00407780
00d4632e  84c0                    TEST AL,AL
00d46330  743d                    JZ 0x00d4636f
00d46332  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46337  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d4633b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46340  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46344  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46348  e833146cff              CALL 0x00407780
00d4634d  84c0                    TEST AL,AL
00d4634f  741e                    JZ 0x00d4636f
00d46351  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46356  4883c020                ADD RAX,0x20
00d4635a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d4635f  4883c320                ADD RBX,0x20
00d46363  b928000000              MOV ECX,0x28
00d46368  e813146cff              CALL 0x00407780
00d4636d  eb02                    JMP 0x00d46371
00d4636f  31c0                    XOR EAX,EAX
00d46371  4883c418                ADD RSP,0x18
00d46375  5d                      POP RBP
00d46376  c3                      RET
00d46377  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4637c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46381  e85aba72ff              CALL 0x00471de0
00d46386  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4638b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46390  e92bffffff              JMP 0x00d462c0
