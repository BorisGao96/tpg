// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.ImagesText2ImgParam
// function_id: FUNC-0xd47320
// entry: 0xd47320  body_end(excl): 0xd47495
// instructions: 90

00d47320  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d47324  0f864e010000            JBE 0x00d47478
00d4732a  55                      PUSH RBP
00d4732b  4889e5                  MOV RBP,RSP
00d4732e  4883ec18                SUB RSP,0x18
00d47332  488b4b08                MOV RCX,qword ptr [RBX + 0x8]
00d47336  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4733f  90                      NOP
00d47340  48394808                CMP qword ptr [RAX + 0x8],RCX
00d47344  0f8526010000            JNZ 0x00d47470
00d4734a  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00d4734e  48394818                CMP qword ptr [RAX + 0x18],RCX
00d47352  0f8518010000            JNZ 0x00d47470
00d47358  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00d4735c  0f1f4000                NOP dword ptr [RAX]
00d47360  48394828                CMP qword ptr [RAX + 0x28],RCX
00d47364  0f8506010000            JNZ 0x00d47470
00d4736a  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00d4736e  48394838                CMP qword ptr [RAX + 0x38],RCX
00d47372  0f85f8000000            JNZ 0x00d47470
00d47378  488b4b48                MOV RCX,qword ptr [RBX + 0x48]
00d4737c  0f1f4000                NOP dword ptr [RAX]
00d47380  48394848                CMP qword ptr [RAX + 0x48],RCX
00d47384  0f85e6000000            JNZ 0x00d47470
00d4738a  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d4738f  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d47394  488d8898000000          LEA RCX,[RAX + 0x98]
00d4739b  488d9398000000          LEA RDX,[RBX + 0x98]
00d473a2  4889c8                  MOV RAX,RCX
00d473a5  4889d3                  MOV RBX,RDX
00d473a8  e833edffff              CALL 0x00d460e0
00d473ad  84c0                    TEST AL,AL
00d473af  0f84bb000000            JZ 0x00d47470
00d473b5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d473ba  488b1a                  MOV RBX,qword ptr [RDX]
00d473bd  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d473c2  488b06                  MOV RAX,qword ptr [RSI]
00d473c5  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d473c9  e8b2036cff              CALL 0x00407780
00d473ce  84c0                    TEST AL,AL
00d473d0  0f849a000000            JZ 0x00d47470
00d473d6  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d473db  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d473df  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d473e4  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d473e8  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d473ec  e88f036cff              CALL 0x00407780
00d473f1  84c0                    TEST AL,AL
00d473f3  747b                    JZ 0x00d47470
00d473f5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d473fa  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d473fe  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47403  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d47407  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d4740b  e870036cff              CALL 0x00407780
00d47410  84c0                    TEST AL,AL
00d47412  745c                    JZ 0x00d47470
00d47414  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d47419  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d4741d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47422  488b4630                MOV RAX,qword ptr [RSI + 0x30]
00d47426  488b4e38                MOV RCX,qword ptr [RSI + 0x38]
00d4742a  e851036cff              CALL 0x00407780
00d4742f  84c0                    TEST AL,AL
00d47431  743d                    JZ 0x00d47470
00d47433  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d47438  488b5a40                MOV RBX,qword ptr [RDX + 0x40]
00d4743c  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d47441  488b4640                MOV RAX,qword ptr [RSI + 0x40]
00d47445  488b4e48                MOV RCX,qword ptr [RSI + 0x48]
00d47449  e832036cff              CALL 0x00407780
00d4744e  84c0                    TEST AL,AL
00d47450  741e                    JZ 0x00d47470
00d47452  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d47457  4883c050                ADD RAX,0x50
00d4745b  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d47460  4883c350                ADD RBX,0x50
00d47464  b948000000              MOV ECX,0x48
00d47469  e812036cff              CALL 0x00407780
00d4746e  eb02                    JMP 0x00d47472
00d47470  31c0                    XOR EAX,EAX
00d47472  4883c418                ADD RSP,0x18
00d47476  5d                      POP RBP
00d47477  c3                      RET
00d47478  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4747d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d47482  e859a972ff              CALL 0x00471de0
00d47487  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4748c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d47491  e98afeffff              JMP 0x00d47320
