// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesAdsPictureParam
// function_id: FUNC-0xd461a0
// entry: 0xd461a0  body_end(excl): 0xd462b7
// instructions: 69

00d461a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d461a4  0f86f0000000            JBE 0x00d4629a
00d461aa  55                      PUSH RBP
00d461ab  4889e5                  MOV RBP,RSP
00d461ae  4883ec18                SUB RSP,0x18
00d461b2  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d461b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d461bf  90                      NOP
00d461c0  48394808                CMP qword ptr [RAX + 0x8],RCX
00d461c4  0f85c8000000            JNZ 0x00d46292
00d461ca  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d461ce  48394818                CMP qword ptr [RAX + 0x18],RCX
00d461d2  0f85ba000000            JNZ 0x00d46292
00d461d8  488b4820                MOV RCX,qword ptr [RAX + 0x20]
00d461dc  0f1f4000                NOP dword ptr [RAX]
00d461e0  48394b20                CMP qword ptr [RBX + 0x20],RCX
00d461e4  0f85a8000000            JNZ 0x00d46292
00d461ea  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00d461ee  48394b28                CMP qword ptr [RBX + 0x28],RCX
00d461f2  0f859a000000            JNZ 0x00d46292
00d461f8  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00d461fc  0f1f4000                NOP dword ptr [RAX]
00d46200  48394838                CMP qword ptr [RAX + 0x38],RCX
00d46204  0f8588000000            JNZ 0x00d46292
00d4620a  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d4620e  48394b40                CMP qword ptr [RBX + 0x40],RCX
00d46212  0f857a000000            JNZ 0x00d46292
00d46218  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4621d  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d46222  488d4848                LEA RCX,[RAX + 0x48]
00d46226  488d5348                LEA RDX,[RBX + 0x48]
00d4622a  4889c8                  MOV RAX,RCX
00d4622d  4889d3                  MOV RBX,RDX
00d46230  e8abfeffff              CALL 0x00d460e0
00d46235  84c0                    TEST AL,AL
00d46237  7459                    JZ 0x00d46292
00d46239  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4623e  488b1a                  MOV RBX,qword ptr [RDX]
00d46241  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46246  488b06                  MOV RAX,qword ptr [RSI]
00d46249  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d4624d  e82e156cff              CALL 0x00407780
00d46252  84c0                    TEST AL,AL
00d46254  743c                    JZ 0x00d46292
00d46256  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4625b  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d4625f  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d46264  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d46268  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d4626c  e80f156cff              CALL 0x00407780
00d46271  84c0                    TEST AL,AL
00d46273  741d                    JZ 0x00d46292
00d46275  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4627a  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d4627e  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d46283  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d46287  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00d4628b  e8f0146cff              CALL 0x00407780
00d46290  eb02                    JMP 0x00d46294
00d46292  31c0                    XOR EAX,EAX
00d46294  4883c418                ADD RSP,0x18
00d46298  5d                      POP RBP
00d46299  c3                      RET
00d4629a  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4629f  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d462a4  e837bb72ff              CALL 0x00471de0
00d462a9  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d462ae  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d462b3  e9e8feffff              JMP 0x00d461a0
