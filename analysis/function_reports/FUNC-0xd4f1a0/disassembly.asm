// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.init
// function_id: FUNC-0xd4f1a0
// entry: 0xd4f1a0  body_end(excl): 0xd4f2b4
// instructions: 58

00d4f1a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d4f1a4  0f8601010000            JBE 0x00d4f2ab
00d4f1aa  55                      PUSH RBP
00d4f1ab  4889e5                  MOV RBP,RSP
00d4f1ae  4883ec28                SUB RSP,0x28
00d4f1b2  e8293c6cff              CALL 0x00412de0
00d4f1b7  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d4f1bc  4889c3                  MOV RBX,RAX
00d4f1bf  488d0da96e3a00          LEA RCX,[0x10f606f]
00d4f1c6  bf08000000              MOV EDI,0x8
00d4f1cb  488d058ed02300          LEA RAX,[0xf8c260]
00d4f1d2  e8898c6cff              CALL 0x00417e60
00d4f1d7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4f1df  833dfaa3540100          CMP dword ptr [0x022995e0],0x0
00d4f1e6  740b                    JZ 0x00d4f1f3
00d4f1e8  488b10                  MOV RDX,qword ptr [RAX]
00d4f1eb  e8b04a72ff              CALL 0x00473ca0
00d4f1f0  498913                  MOV qword ptr [R11],RDX
00d4f1f3  488d15beecd900          LEA RDX,[0x1aedeb8]
00d4f1fa  488910                  MOV qword ptr [RAX],RDX
00d4f1fd  488d055cd02300          LEA RAX,[0xf8c260]
00d4f204  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d4f209  488d0d7bb93900          LEA RCX,[0x10eab8b]
00d4f210  bf04000000              MOV EDI,0x4
00d4f215  e8468c6cff              CALL 0x00417e60
00d4f21a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4f222  833db7a3540100          CMP dword ptr [0x022995e0],0x0
00d4f229  740b                    JZ 0x00d4f236
00d4f22b  488b10                  MOV RDX,qword ptr [RAX]
00d4f22e  e86d4a72ff              CALL 0x00473ca0
00d4f233  498913                  MOV qword ptr [R11],RDX
00d4f236  488d1573ebd900          LEA RDX,[0x1aeddb0]
00d4f23d  488910                  MOV qword ptr [RAX],RDX
00d4f240  488d0519d02300          LEA RAX,[0xf8c260]
00d4f247  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d4f24c  488d0d246e3a00          LEA RCX,[0x10f6077]
00d4f253  bf08000000              MOV EDI,0x8
00d4f258  e8038c6cff              CALL 0x00417e60
00d4f25d  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4f265  833d74a3540100          CMP dword ptr [0x022995e0],0x0
00d4f26c  7507                    JNZ 0x00d4f275
00d4f26e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d4f273  eb1f                    JMP 0x00d4f294
00d4f275  488b08                  MOV RCX,qword ptr [RAX]
00d4f278  e8634a72ff              CALL 0x00473ce0
00d4f27d  49890b                  MOV qword ptr [R11],RCX
00d4f280  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d4f285  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4f289  488b15b0385101          MOV RDX,qword ptr [0x02262b40]
00d4f290  49895310                MOV qword ptr [R11 + 0x10],RDX
00d4f294  488d15cdf2d900          LEA RDX,[0x1aee568]
00d4f29b  488910                  MOV qword ptr [RAX],RDX
00d4f29e  48890d9b385101          MOV qword ptr [0x02262b40],RCX
00d4f2a5  4883c428                ADD RSP,0x28
00d4f2a9  5d                      POP RBP
00d4f2aa  c3                      RET
00d4f2ab  e8302b72ff              CALL 0x00471de0
00d4f2b0  e9ebfeffff              JMP 0x00d4f1a0
