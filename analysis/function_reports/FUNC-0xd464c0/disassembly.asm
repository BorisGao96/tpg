// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesColorParam
// function_id: FUNC-0xd464c0
// entry: 0xd464c0  body_end(excl): 0xd46594
// instructions: 55

00d464c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d464c4  0f86ad000000            JBE 0x00d46577
00d464ca  55                      PUSH RBP
00d464cb  4889e5                  MOV RBP,RSP
00d464ce  4883ec18                SUB RSP,0x18
00d464d2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d464d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d464df  90                      NOP
00d464e0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d464e4  0f8585000000            JNZ 0x00d4656f
00d464ea  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d464ee  48394818                CMP qword ptr [RAX + 0x18],RCX
00d464f2  757b                    JNZ 0x00d4656f
00d464f4  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d464f9  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d464fe  488d4858                LEA RCX,[RAX + 0x58]
00d46502  488d5358                LEA RDX,[RBX + 0x58]
00d46506  4889c8                  MOV RAX,RCX
00d46509  4889d3                  MOV RBX,RDX
00d4650c  e8cffbffff              CALL 0x00d460e0
00d46511  84c0                    TEST AL,AL
00d46513  745a                    JZ 0x00d4656f
00d46515  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4651a  488b1a                  MOV RBX,qword ptr [RDX]
00d4651d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46522  488b06                  MOV RAX,qword ptr [RSI]
00d46525  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d46529  e852126cff              CALL 0x00407780
00d4652e  84c0                    TEST AL,AL
00d46530  743d                    JZ 0x00d4656f
00d46532  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d46537  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d4653b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46540  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46544  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d46548  e833126cff              CALL 0x00407780
00d4654d  84c0                    TEST AL,AL
00d4654f  741e                    JZ 0x00d4656f
00d46551  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d46556  4883c020                ADD RAX,0x20
00d4655a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d4655f  4883c320                ADD RBX,0x20
00d46563  b938000000              MOV ECX,0x38
00d46568  e813126cff              CALL 0x00407780
00d4656d  eb02                    JMP 0x00d46571
00d4656f  31c0                    XOR EAX,EAX
00d46571  4883c418                ADD RSP,0x18
00d46575  5d                      POP RBP
00d46576  c3                      RET
00d46577  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4657c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d46581  e85ab872ff              CALL 0x00471de0
00d46586  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4658b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d46590  e92bffffff              JMP 0x00d464c0
