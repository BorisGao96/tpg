// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/pot_api_repo::app/internal/web/repository/api_repo/pot_api_repo.getDomain
// function_id: FUNC-0xd41760
// entry: 0xd41760  body_end(excl): 0xd418d0
// instructions: 75

00d41760  4c8da42470faffff        LEA R12,[RSP + -0x590]
00d41768  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4176c  0f862d010000            JBE 0x00d4189f
00d41772  55                      PUSH RBP
00d41773  4889e5                  MOV RBP,RSP
00d41776  4881ec08060000          SUB RSP,0x608
00d4177d  4889842418060000        MOV qword ptr [RSP + 0x618],RAX
00d41785  48899c2420060000        MOV qword ptr [RSP + 0x620],RBX
00d4178d  4889bc2430060000        MOV qword ptr [RSP + 0x630],RDI
00d41795  48898c2428060000        MOV qword ptr [RSP + 0x628],RCX
00d4179d  0f1f00                  NOP dword ptr [RAX]
00d417a0  e8fb88fdff              CALL 0x00d1a0a0
00d417a5  84c0                    TEST AL,AL
00d417a7  0f849c000000            JZ 0x00d41849
00d417ad  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d417b5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d417be  6690                    NOP
00d417c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d417c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d417ca  e8292b73ff              CALL 0x004742f8
00d417cf  488b6d00                MOV RBP,qword ptr [RBP]
00d417d3  e88859fdff              CALL 0x00d17160
00d417d8  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d417e0  4889e6                  MOV RSI,RSP
00d417e3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d417e8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d417ed  e88e2d73ff              CALL 0x00474580
00d417f2  488b6d00                MOV RBP,qword ptr [RBP]
00d417f6  488dbc2408020000        LEA RDI,[RSP + 0x208]
00d417fe  488db42408040000        LEA RSI,[RSP + 0x408]
00d41806  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4180b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d41810  e86b2d73ff              CALL 0x00474580
00d41815  488b6d00                MOV RBP,qword ptr [RBP]
00d41819  4885c0                  TEST RAX,RAX
00d4181c  752b                    JNZ 0x00d41849
00d4181e  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00d41826  488d0593ad2400          LEA RAX,[0xf8c5c0]
00d4182d  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00d41835  488bbc2430060000        MOV RDI,qword ptr [RSP + 0x630]
00d4183d  0f1f00                  NOP dword ptr [RAX]
00d41840  e83b626dff              CALL 0x00417a80
00d41845  84db                    TEST BL,BL
00d41847  750d                    JNZ 0x00d41856
00d41849  31c0                    XOR EAX,EAX
00d4184b  31db                    XOR EBX,EBX
00d4184d  4881c408060000          ADD RSP,0x608
00d41854  5d                      POP RBP
00d41855  c3                      RET
00d41856  488b08                  MOV RCX,qword ptr [RAX]
00d41859  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00d41861  488b15f8185201          MOV RDX,qword ptr [0x02263160]
00d41868  488b05f9185201          MOV RAX,qword ptr [0x02263168]
00d4186f  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00d41873  ffd2                    CALL RDX
00d41875  4889c1                  MOV RCX,RAX
00d41878  4889df                  MOV RDI,RBX
00d4187b  488d05dea92400          LEA RAX,[0xf8c260]
00d41882  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00d4188a  e8315e6dff              CALL 0x004176c0
00d4188f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d41893  488b00                  MOV RAX,qword ptr [RAX]
00d41896  4881c408060000          ADD RSP,0x608
00d4189d  5d                      POP RBP
00d4189e  c3                      RET
00d4189f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d418a4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d418a9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d418ae  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d418b3  e8280573ff              CALL 0x00471de0
00d418b8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d418bd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d418c2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d418c7  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d418cc  e98ffeffff              JMP 0x00d41760
