// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.buildPlatformURL
// function_id: FUNC-0xdf4ac0
// entry: 0xdf4ac0  body_end(excl): 0xdf4c9b
// instructions: 100

00df4ac0  4c8d6424c0              LEA R12,[RSP + -0x40]
00df4ac5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df4ac9  0f86b9010000            JBE 0x00df4c88
00df4acf  55                      PUSH RBP
00df4ad0  4889e5                  MOV RBP,RSP
00df4ad3  4881ecb8000000          SUB RSP,0xb8
00df4ada  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00df4ae0  4885c0                  TEST RAX,RAX
00df4ae3  0f8492010000            JZ 0x00df4c7b
00df4ae9  4883b8d000000000        CMP qword ptr [RAX + 0xd0],0x0
00df4af1  753e                    JNZ 0x00df4b31
00df4af3  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00df4afb  488b5038                MOV RDX,qword ptr [RAX + 0x38]
00df4aff  488d1d15b13000          LEA RBX,[0x10ffc1b]
00df4b06  b911000000              MOV ECX,0x11
00df4b0b  4889d0                  MOV RAX,RDX
00df4b0e  e8ada094ff              CALL 0x0073ebc0
00df4b13  488d0dfa652f00          LEA RCX,[0x10eb114]
00df4b1a  bf05000000              MOV EDI,0x5
00df4b1f  90                      NOP
00df4b20  e85b0472ff              CALL 0x00514f80
00df4b25  84c0                    TEST AL,AL
00df4b27  7416                    JZ 0x00df4b3f
00df4b29  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00df4b31  b905000000              MOV ECX,0x5
00df4b36  488d15d7652f00          LEA RDX,[0x10eb114]
00df4b3d  eb14                    JMP 0x00df4b53
00df4b3f  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00df4b47  b904000000              MOV ECX,0x4
00df4b4c  488d15d8532f00          LEA RDX,[0x10e9f2b]
00df4b53  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00df4b58  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00df4b60  488bb0b0000000          MOV RSI,qword ptr [RAX + 0xb0]
00df4b67  488b98b8000000          MOV RBX,qword ptr [RAX + 0xb8]
00df4b6e  4889f0                  MOV RAX,RSI
00df4b71  e8aaca77ff              CALL 0x00571620
00df4b76  4885f6                  TEST RSI,RSI
00df4b79  750f                    JNZ 0x00df4b8a
00df4b7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df4b80  4885db                  TEST RBX,RBX
00df4b83  7405                    JZ 0x00df4b8a
00df4b85  4885ff                  TEST RDI,RDI
00df4b88  750d                    JNZ 0x00df4b97
00df4b8a  31c0                    XOR EAX,EAX
00df4b8c  31db                    XOR EBX,EBX
00df4b8e  4881c4b8000000          ADD RSP,0xb8
00df4b95  5d                      POP RBP
00df4b96  c3                      RET
00df4b97  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00df4b9f  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00df4ba7  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00df4bac  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00df4bb1  48890424                MOV qword ptr [RSP],RAX
00df4bb5  48895c2408              MOV qword ptr [RSP + 0x8],RBX
00df4bba  c64424103a              MOV byte ptr [RSP + 0x10],0x3a
00df4bbf  90                      NOP
00df4bc0  e8bb3061ff              CALL 0x00407c80
00df4bc5  450f57ff                XORPS XMM15,XMM15
00df4bc9  644c8b3425f8ffffff      MOV R14,qword ptr FS:[-0x8]
00df4bd2  48837c241800            CMP qword ptr [RSP + 0x18],0x0
00df4bd8  7c42                    JL 0x00df4c1c
00df4bda  488d842480000000        LEA RAX,[RSP + 0x80]
00df4be2  488d1d7f90cf00          LEA RBX,[0x1aedc68]
00df4be9  b901000000              MOV ECX,0x1
00df4bee  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00df4bf6  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00df4bfb  4c8d053d422f00          LEA R8,[0x10e8e3f]
00df4c02  41b902000000            MOV R9D,0x2
00df4c08  4c8b9424a8000000        MOV R10,qword ptr [RSP + 0xa8]
00df4c10  4c8b5c2450              MOV R11,qword ptr [RSP + 0x50]
00df4c15  e8c64966ff              CALL 0x004595e0
00df4c1a  eb30                    JMP 0x00df4c4c
00df4c1c  488d442460              LEA RAX,[RSP + 0x60]
00df4c21  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00df4c29  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df4c2e  488d3dfb8fcf00          LEA RDI,[0x1aedc30]
00df4c35  be01000000              MOV ESI,0x1
00df4c3a  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00df4c42  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00df4c47  e8d44866ff              CALL 0x00459520
00df4c4c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00df4c51  488d3d27472f00          LEA RDI,[0x10e937f]
00df4c58  be03000000              MOV ESI,0x3
00df4c5d  4989c0                  MOV R8,RAX
00df4c60  4989d9                  MOV R9,RBX
00df4c63  31c0                    XOR EAX,EAX
00df4c65  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df4c6d  e8ae4866ff              CALL 0x00459520
00df4c72  4881c4b8000000          ADD RSP,0xb8
00df4c79  5d                      POP RBP
00df4c7a  c3                      RET
00df4c7b  31c0                    XOR EAX,EAX
00df4c7d  31db                    XOR EBX,EBX
00df4c7f  4881c4b8000000          ADD RSP,0xb8
00df4c86  5d                      POP RBP
00df4c87  c3                      RET
00df4c88  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df4c8d  e84ed167ff              CALL 0x00471de0
00df4c92  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df4c97  e924feffff              JMP 0x00df4ac0
