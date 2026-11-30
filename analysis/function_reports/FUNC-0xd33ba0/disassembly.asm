// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.hostsFirstDialContext
// function_id: FUNC-0xd33ba0
// entry: 0xd33ba0  body_end(excl): 0xd33d70
// instructions: 93

00d33ba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d33ba4  0f8681010000            JBE 0x00d33d2b
00d33baa  55                      PUSH RBP
00d33bab  4889e5                  MOV RBP,RSP
00d33bae  4883ec68                SUB RSP,0x68
00d33bb2  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00d33bba  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d33bc2  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d33bca  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d33bcf  4c898424a0000000        MOV qword ptr [RSP + 0xa0],R8
00d33bd7  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d33bdf  4889f0                  MOV RAX,RSI
00d33be2  4c89c3                  MOV RBX,R8
00d33be5  e836da83ff              CALL 0x00571620
00d33bea  4885f6                  TEST RSI,RSI
00d33bed  0f85f8000000            JNZ 0x00d33ceb
00d33bf3  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d33bf8  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00d33bfd  0f1f00                  NOP dword ptr [RAX]
00d33c00  e87b010000              CALL 0x00d33d80
00d33c05  4885db                  TEST RBX,RBX
00d33c08  7515                    JNZ 0x00d33c1f
00d33c0a  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d33c12  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d33c1a  e98f000000              JMP 0x00d33cae
00d33c1f  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d33c24  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d33c29  48890424                MOV qword ptr [RSP],RAX
00d33c2d  48895c2408              MOV qword ptr [RSP + 0x8],RBX
00d33c32  c64424103a              MOV byte ptr [RSP + 0x10],0x3a
00d33c37  e844406dff              CALL 0x00407c80
00d33c3c  450f57ff                XORPS XMM15,XMM15
00d33c40  644c8b3425f8ffffff      MOV R14,qword ptr FS:[-0x8]
00d33c49  48837c241800            CMP qword ptr [RSP + 0x18],0x0
00d33c4f  7c36                    JL 0x00d33c87
00d33c51  31c0                    XOR EAX,EAX
00d33c53  488d1d0ea0db00          LEA RBX,[0x1aedc68]
00d33c5a  b901000000              MOV ECX,0x1
00d33c5f  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d33c64  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d33c69  4c8d05cf513b00          LEA R8,[0x10e8e3f]
00d33c70  41b902000000            MOV R9D,0x2
00d33c76  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00d33c7b  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d33c80  e85b5972ff              CALL 0x004595e0
00d33c85  eb27                    JMP 0x00d33cae
00d33c87  31c0                    XOR EAX,EAX
00d33c89  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d33c8e  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d33c93  488d3d969fdb00          LEA RDI,[0x1aedc30]
00d33c9a  be01000000              MOV ESI,0x1
00d33c9f  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d33ca4  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00d33ca9  e8725872ff              CALL 0x00459520
00d33cae  488b15b3e45001          MOV RDX,qword ptr [0x02242168]
00d33cb5  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d33cbd  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d33cc5  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00d33ccd  4989c0                  MOV R8,RAX
00d33cd0  4989d9                  MOV R9,RBX
00d33cd3  4889d0                  MOV RAX,RDX
00d33cd6  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d33cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d33ce0  e85ba582ff              CALL 0x0055e240
00d33ce5  4883c468                ADD RSP,0x68
00d33ce9  5d                      POP RBP
00d33cea  c3                      RET
00d33ceb  488b0576e45001          MOV RAX,qword ptr [0x02242168]
00d33cf2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d33cf7  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d33cff  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00d33d07  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00d33d0f  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00d33d17  4c8b8c24a0000000        MOV R9,qword ptr [RSP + 0xa0]
00d33d1f  90                      NOP
00d33d20  e81ba582ff              CALL 0x0055e240
00d33d25  4883c468                ADD RSP,0x68
00d33d29  5d                      POP RBP
00d33d2a  c3                      RET
00d33d2b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d33d30  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d33d35  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d33d3a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d33d3f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d33d44  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d33d49  e892e073ff              CALL 0x00471de0
00d33d4e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d33d53  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d33d58  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d33d5d  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d33d62  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33d67  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d33d6c  e92ffeffff              JMP 0x00d33ba0
