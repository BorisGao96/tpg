// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.GetRandomSensitiveAnswerReply
// function_id: FUNC-0xd47640
// entry: 0xd47640  body_end(excl): 0xd47744
// instructions: 55

00d47640  4c8da42468faffff        LEA R12,[RSP + -0x598]
00d47648  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4764c  0f86e7000000            JBE 0x00d47739
00d47652  55                      PUSH RBP
00d47653  4889e5                  MOV RBP,RSP
00d47656  4881ec10060000          SUB RSP,0x610
00d4765d  488dbc2410040000        LEA RDI,[RSP + 0x410]
00d47665  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4766a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4766f  e884cc72ff              CALL 0x004742f8
00d47674  488b6d00                MOV RBP,qword ptr [RBP]
00d47678  e8e3fafcff              CALL 0x00d17160
00d4767d  488dbc2410040000        LEA RDI,[RSP + 0x410]
00d47685  4889e6                  MOV RSI,RSP
00d47688  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4768d  488d6c24f0              LEA RBP,[RSP + -0x10]
00d47692  e8e9ce72ff              CALL 0x00474580
00d47697  488b6d00                MOV RBP,qword ptr [RBP]
00d4769b  488dbc2410020000        LEA RDI,[RSP + 0x210]
00d476a3  488db42410040000        LEA RSI,[RSP + 0x410]
00d476ab  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d476b0  488d6c24f0              LEA RBP,[RSP + -0x10]
00d476b5  e8c6ce72ff              CALL 0x00474580
00d476ba  488b6d00                MOV RBP,qword ptr [RBP]
00d476be  6690                    NOP
00d476c0  4885c0                  TEST RAX,RAX
00d476c3  7515                    JNZ 0x00d476da
00d476c5  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00d476cd  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00d476d5  4885c0                  TEST RAX,RAX
00d476d8  7515                    JNZ 0x00d476ef
00d476da  488d05a5323f00          LEA RAX,[0x113a986]
00d476e1  bb8d000000              MOV EBX,0x8d
00d476e6  4881c410060000          ADD RSP,0x610
00d476ed  5d                      POP RBP
00d476ee  c3                      RET
00d476ef  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d476f7  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00d476ff  90                      NOP
00d47700  e81ba592ff              CALL 0x00671c20
00d47705  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d4770d  4839c8                  CMP RAX,RCX
00d47710  7321                    JNC 0x00d47733
00d47712  48c1e004                SHL RAX,0x4
00d47716  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4771e  488b1401                MOV RDX,qword ptr [RCX + RAX*0x1]
00d47722  488b5c0108              MOV RBX,qword ptr [RCX + RAX*0x1 + 0x8]
00d47727  4889d0                  MOV RAX,RDX
00d4772a  4881c410060000          ADD RSP,0x610
00d47731  5d                      POP RBP
00d47732  c3                      RET
00d47733  e828c972ff              CALL 0x00474060
00d47739  e8a2a672ff              CALL 0x00471de0
00d4773e  6690                    NOP
00d47740  e9fbfeffff              JMP 0x00d47640
