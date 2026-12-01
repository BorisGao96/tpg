// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getUniSensitiveDomain
// function_id: FUNC-0xd47760
// entry: 0xd47760  body_end(excl): 0xd478d0
// instructions: 75

00d47760  4c8da42470faffff        LEA R12,[RSP + -0x590]
00d47768  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4776c  0f862d010000            JBE 0x00d4789f
00d47772  55                      PUSH RBP
00d47773  4889e5                  MOV RBP,RSP
00d47776  4881ec08060000          SUB RSP,0x608
00d4777d  4889842418060000        MOV qword ptr [RSP + 0x618],RAX
00d47785  48899c2420060000        MOV qword ptr [RSP + 0x620],RBX
00d4778d  4889bc2430060000        MOV qword ptr [RSP + 0x630],RDI
00d47795  48898c2428060000        MOV qword ptr [RSP + 0x628],RCX
00d4779d  0f1f00                  NOP dword ptr [RAX]
00d477a0  e8fb28fdff              CALL 0x00d1a0a0
00d477a5  84c0                    TEST AL,AL
00d477a7  0f849c000000            JZ 0x00d47849
00d477ad  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d477b5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d477be  6690                    NOP
00d477c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d477c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d477ca  e829cb72ff              CALL 0x004742f8
00d477cf  488b6d00                MOV RBP,qword ptr [RBP]
00d477d3  e888f9fcff              CALL 0x00d17160
00d477d8  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d477e0  4889e6                  MOV RSI,RSP
00d477e3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d477e8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d477ed  e88ecd72ff              CALL 0x00474580
00d477f2  488b6d00                MOV RBP,qword ptr [RBP]
00d477f6  488dbc2408020000        LEA RDI,[RSP + 0x208]
00d477fe  488db42408040000        LEA RSI,[RSP + 0x408]
00d47806  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4780b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d47810  e86bcd72ff              CALL 0x00474580
00d47815  488b6d00                MOV RBP,qword ptr [RBP]
00d47819  4885c0                  TEST RAX,RAX
00d4781c  752b                    JNZ 0x00d47849
00d4781e  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00d47826  488d05934d2400          LEA RAX,[0xf8c5c0]
00d4782d  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00d47835  488bbc2430060000        MOV RDI,qword ptr [RSP + 0x630]
00d4783d  0f1f00                  NOP dword ptr [RAX]
00d47840  e83b026dff              CALL 0x00417a80
00d47845  84db                    TEST BL,BL
00d47847  750d                    JNZ 0x00d47856
00d47849  31c0                    XOR EAX,EAX
00d4784b  31db                    XOR EBX,EBX
00d4784d  4881c408060000          ADD RSP,0x608
00d47854  5d                      POP RBP
00d47855  c3                      RET
00d47856  488b08                  MOV RCX,qword ptr [RAX]
00d47859  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00d47861  488b15f8b85101          MOV RDX,qword ptr [0x02263160]
00d47868  488b05f9b85101          MOV RAX,qword ptr [0x02263168]
00d4786f  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d47873  ffd2                    CALL RDX
00d47875  4889c1                  MOV RCX,RAX
00d47878  4889df                  MOV RDI,RBX
00d4787b  488d05de492400          LEA RAX,[0xf8c260]
00d47882  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00d4788a  e831fe6cff              CALL 0x004176c0
00d4788f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47893  488b00                  MOV RAX,qword ptr [RAX]
00d47896  4881c408060000          ADD RSP,0x608
00d4789d  5d                      POP RBP
00d4789e  c3                      RET
00d4789f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d478a4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d478a9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d478ae  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d478b3  e828a572ff              CALL 0x00471de0
00d478b8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d478bd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d478c2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d478c7  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d478cc  e98ffeffff              JMP 0x00d47760
