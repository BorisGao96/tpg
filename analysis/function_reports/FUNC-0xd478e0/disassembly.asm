// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getSoSensitiveDomain
// function_id: FUNC-0xd478e0
// entry: 0xd478e0  body_end(excl): 0xd47ab5
// instructions: 96

00d478e0  4c8da42418ffffff        LEA R12,[RSP + -0xe8]
00d478e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d478ec  0f86ba010000            JBE 0x00d47aac
00d478f2  55                      PUSH RBP
00d478f3  4889e5                  MOV RBP,RSP
00d478f6  4881ec60010000          SUB RSP,0x160
00d478fd  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00d47903  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00d47909  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00d4790f  488d7c2450              LEA RDI,[RSP + 0x50]
00d47914  488d7fd0                LEA RDI,[RDI + -0x30]
00d47918  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d47920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d47925  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4792a  e81cca72ff              CALL 0x0047434b
00d4792f  488b6d00                MOV RBP,qword ptr [RBP]
00d47933  488d442450              LEA RAX,[RSP + 0x50]
00d47938  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d4793d  0f1f00                  NOP dword ptr [RAX]
00d47940  e8bb2c71ff              CALL 0x0045a600
00d47945  8944242c                MOV dword ptr [RSP + 0x2c],EAX
00d47949  488d0510492400          LEA RAX,[0xf8c260]
00d47950  488d5c2420              LEA RBX,[RSP + 0x20]
00d47955  488d0da7303a00          LEA RCX,[0x10eaa03]
00d4795c  bf04000000              MOV EDI,0x4
00d47961  e8fa046dff              CALL 0x00417e60
00d47966  48c7400817000000        MOV qword ptr [RAX + 0x8],0x17
00d4796e  833d6b1c550100          CMP dword ptr [0x022995e0],0x0
00d47975  740b                    JZ 0x00d47982
00d47977  488b10                  MOV RDX,qword ptr [RAX]
00d4797a  e821c372ff              CALL 0x00473ca0
00d4797f  498913                  MOV qword ptr [R11],RDX
00d47982  488d15f1063c00          LEA RDX,[0x110807a]
00d47989  488910                  MOV qword ptr [RAX],RDX
00d4798c  488d05cd482400          LEA RAX,[0xf8c260]
00d47993  488d5c2420              LEA RBX,[RSP + 0x20]
00d47998  488d0d78303a00          LEA RCX,[0x10eaa17]
00d4799f  bf04000000              MOV EDI,0x4
00d479a4  e8b7046dff              CALL 0x00417e60
00d479a9  48c740081a000000        MOV qword ptr [RAX + 0x8],0x1a
00d479b1  833d281c550100          CMP dword ptr [0x022995e0],0x0
00d479b8  740e                    JZ 0x00d479c8
00d479ba  488b10                  MOV RDX,qword ptr [RAX]
00d479bd  0f1f00                  NOP dword ptr [RAX]
00d479c0  e8dbc272ff              CALL 0x00473ca0
00d479c5  498913                  MOV qword ptr [R11],RDX
00d479c8  488d1596453c00          LEA RDX,[0x110bf65]
00d479cf  488910                  MOV qword ptr [RAX],RDX
00d479d2  488d0587482400          LEA RAX,[0xf8c260]
00d479d9  488d5c2420              LEA RBX,[RSP + 0x20]
00d479de  488d0d22303a00          LEA RCX,[0x10eaa07]
00d479e5  bf04000000              MOV EDI,0x4
00d479ea  e871046dff              CALL 0x00417e60
00d479ef  48c7400819000000        MOV qword ptr [RAX + 0x8],0x19
00d479f7  833de21b550100          CMP dword ptr [0x022995e0],0x0
00d479fe  6690                    NOP
00d47a00  740b                    JZ 0x00d47a0d
00d47a02  488b10                  MOV RDX,qword ptr [RAX]
00d47a05  e896c272ff              CALL 0x00473ca0
00d47a0a  498913                  MOV qword ptr [R11],RDX
00d47a0d  488d15ae2f3c00          LEA RDX,[0x110a9c2]
00d47a14  488910                  MOV qword ptr [RAX],RDX
00d47a17  488d0542482400          LEA RAX,[0xf8c260]
00d47a1e  488d5c2420              LEA RBX,[RSP + 0x20]
00d47a23  488d0de12f3a00          LEA RCX,[0x10eaa0b]
00d47a2a  bf04000000              MOV EDI,0x4
00d47a2f  e82c046dff              CALL 0x00417e60
00d47a34  48c740081a000000        MOV qword ptr [RAX + 0x8],0x1a
00d47a3c  833d9d1b550100          CMP dword ptr [0x022995e0],0x0
00d47a43  740b                    JZ 0x00d47a50
00d47a45  488b08                  MOV RCX,qword ptr [RAX]
00d47a48  e853c272ff              CALL 0x00473ca0
00d47a4d  49890b                  MOV qword ptr [R11],RCX
00d47a50  488d0d28453c00          LEA RCX,[0x110bf7f]
00d47a57  488908                  MOV qword ptr [RAX],RCX
00d47a5a  488b0dffb65101          MOV RCX,qword ptr [0x02263160]
00d47a61  488b0500b75101          MOV RAX,qword ptr [0x02263168]
00d47a68  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00d47a6c  ffd1                    CALL RCX
00d47a6e  4889c1                  MOV RCX,RAX
00d47a71  4889df                  MOV RDI,RBX
00d47a74  488d05e5472400          LEA RAX,[0xf8c260]
00d47a7b  488d5c2420              LEA RBX,[RSP + 0x20]
00d47a80  e83bfc6cff              CALL 0x004176c0
00d47a85  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d47a89  488b00                  MOV RAX,qword ptr [RAX]
00d47a8c  4885db                  TEST RBX,RBX
00d47a8f  b917000000              MOV ECX,0x17
00d47a94  480f44d9                CMOVZ RBX,RCX
00d47a98  488d0ddb053c00          LEA RCX,[0x110807a]
00d47a9f  480f44c1                CMOVZ RAX,RCX
00d47aa3  4881c460010000          ADD RSP,0x160
00d47aaa  5d                      POP RBP
00d47aab  c3                      RET
00d47aac  e82fa372ff              CALL 0x00471de0
00d47ab1  e92afeffff              JMP 0x00d478e0
