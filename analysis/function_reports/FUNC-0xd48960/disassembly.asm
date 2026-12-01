// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildPassthrough
// function_id: FUNC-0xd48960
// entry: 0xd48960  body_end(excl): 0xd48abe
// instructions: 90

00d48960  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d48964  0f8623010000            JBE 0x00d48a8d
00d4896a  55                      PUSH RBP
00d4896b  4889e5                  MOV RBP,RSP
00d4896e  4883ec28                SUB RSP,0x28
00d48972  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d48977  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00d4897c  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d48981  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d48986  4885db                  TEST RBX,RBX
00d48989  750f                    JNZ 0x00d4899a
00d4898b  4885ff                  TEST RDI,RDI
00d4898e  750a                    JNZ 0x00d4899a
00d48990  31c0                    XOR EAX,EAX
00d48992  31db                    XOR EBX,EBX
00d48994  4883c428                ADD RSP,0x28
00d48998  5d                      POP RBP
00d48999  c3                      RET
00d4899a  e841a46cff              CALL 0x00412de0
00d4899f  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d489a4  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d489a9  4885c9                  TEST RCX,RCX
00d489ac  7450                    JZ 0x00d489fe
00d489ae  4889c3                  MOV RBX,RAX
00d489b1  488d0d10fd3a00          LEA RCX,[0x10f86c8]
00d489b8  bf0a000000              MOV EDI,0xa
00d489bd  488d059c382400          LEA RAX,[0xf8c260]
00d489c4  e897f46cff              CALL 0x00417e60
00d489c9  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d489ce  48895008                MOV qword ptr [RAX + 0x8],RDX
00d489d2  833d070c550100          CMP dword ptr [0x022995e0],0x0
00d489d9  7507                    JNZ 0x00d489e2
00d489db  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d489e0  eb14                    JMP 0x00d489f6
00d489e2  e8d9b272ff              CALL 0x00473cc0
00d489e7  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d489ec  498913                  MOV qword ptr [R11],RDX
00d489ef  488b30                  MOV RSI,qword ptr [RAX]
00d489f2  49897308                MOV qword ptr [R11 + 0x8],RSI
00d489f6  488910                  MOV qword ptr [RAX],RDX
00d489f9  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d489fe  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d48a03  4885d2                  TEST RDX,RDX
00d48a06  7454                    JZ 0x00d48a5c
00d48a08  4889c3                  MOV RBX,RAX
00d48a0b  488d0d9bbc3a00          LEA RCX,[0x10f46ad]
00d48a12  bf07000000              MOV EDI,0x7
00d48a17  488d0542382400          LEA RAX,[0xf8c260]
00d48a1e  6690                    NOP
00d48a20  e83bf46cff              CALL 0x00417e60
00d48a25  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d48a2a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d48a2e  833dab0b550100          CMP dword ptr [0x022995e0],0x0
00d48a35  7509                    JNZ 0x00d48a40
00d48a37  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d48a3c  eb16                    JMP 0x00d48a54
00d48a40  e87bb272ff              CALL 0x00473cc0
00d48a45  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d48a4a  49890b                  MOV qword ptr [R11],RCX
00d48a4d  488b10                  MOV RDX,qword ptr [RAX]
00d48a50  49895308                MOV qword ptr [R11 + 0x8],RDX
00d48a54  488908                  MOV qword ptr [RAX],RCX
00d48a57  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00d48a5c  4889c3                  MOV RBX,RAX
00d48a5f  488d05fa372400          LEA RAX,[0xf8c260]
00d48a66  e8f5917dff              CALL 0x00521c60
00d48a6b  4885ff                  TEST RDI,RDI
00d48a6e  740a                    JZ 0x00d48a7a
00d48a70  31c0                    XOR EAX,EAX
00d48a72  31db                    XOR EBX,EBX
00d48a74  4883c428                ADD RSP,0x28
00d48a78  5d                      POP RBP
00d48a79  c3                      RET
00d48a7a  4889d9                  MOV RCX,RBX
00d48a7d  4889c3                  MOV RBX,RAX
00d48a80  31c0                    XOR EAX,EAX
00d48a82  e8790d71ff              CALL 0x00459800
00d48a87  4883c428                ADD RSP,0x28
00d48a8b  5d                      POP RBP
00d48a8c  c3                      RET
00d48a8d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d48a92  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d48a97  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d48a9c  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d48aa1  e83a9372ff              CALL 0x00471de0
00d48aa6  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d48aab  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d48ab0  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d48ab5  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d48aba  e9a1feffff              JMP 0x00d48960
