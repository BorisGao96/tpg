// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main.func4
// function_id: FUNC-0xea9c20
// entry: 0xea9c20  body_end(excl): 0xea9d97
// instructions: 77

00ea9c20  4c8d6424b8              LEA R12,[RSP + -0x48]
00ea9c25  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea9c29  0f865f010000            JBE 0x00ea9d8e
00ea9c2f  55                      PUSH RBP
00ea9c30  4889e5                  MOV RBP,RSP
00ea9c33  4881ecc0000000          SUB RSP,0xc0
00ea9c3a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea9c3e  488b5920                MOV RBX,qword ptr [RCX + 0x20]
00ea9c42  4885db                  TEST RBX,RBX
00ea9c45  0f843a010000            JZ 0x00ea9d85
00ea9c4b  488b4128                MOV RAX,qword ptr [RCX + 0x28]
00ea9c4f  488b4b20                MOV RCX,qword ptr [RBX + 0x20]
00ea9c53  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00ea9c57  4889542430              MOV qword ptr [RSP + 0x30],RDX
00ea9c5c  ffd1                    CALL RCX
00ea9c5e  6690                    NOP
00ea9c60  4885c0                  TEST RAX,RAX
00ea9c63  0f84fe000000            JZ 0x00ea9d67
00ea9c69  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00ea9c6f  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00ea9c75  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00ea9c7b  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00ea9c81  488d0d50142400          LEA RCX,[0x10eb0d8]
00ea9c88  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00ea9c8d  48c744244805000000      MOV qword ptr [RSP + 0x48],0x5
00ea9c96  c64424501a              MOV byte ptr [RSP + 0x50],0x1a
00ea9c9b  7404                    JZ 0x00ea9ca1
00ea9c9d  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00ea9ca1  4889442470              MOV qword ptr [RSP + 0x70],RAX
00ea9ca6  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00ea9cab  0f10442440              MOVUPS XMM0,xmmword ptr [RSP + 0x40]
00ea9cb0  0f11842480000000        MOVUPS xmmword ptr [RSP + 0x80],XMM0
00ea9cb8  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00ea9cbd  0f11842490000000        MOVUPS xmmword ptr [RSP + 0x90],XMM0
00ea9cc5  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00ea9cca  0f118424a0000000        MOVUPS xmmword ptr [RSP + 0xa0],XMM0
00ea9cd2  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00ea9cd7  0f118424b0000000        MOVUPS xmmword ptr [RSP + 0xb0],XMM0
00ea9cdf  488d057a1f0a00          LEA RAX,[0xf4bc60]
00ea9ce6  e8958656ff              CALL 0x00412380
00ea9ceb  833deef83e0100          CMP dword ptr [0x022995e0],0x0
00ea9cf2  7421                    JZ 0x00ea9d15
00ea9cf4  4889442438              MOV qword ptr [RSP + 0x38],RAX
00ea9cf9  4889c3                  MOV RBX,RAX
00ea9cfc  488d8c2480000000        LEA RCX,[RSP + 0x80]
00ea9d04  488d05153a1c00          LEA RAX,[0x106d720]
00ea9d0b  e810ee56ff              CALL 0x00418b20
00ea9d10  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00ea9d15  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00ea9d1d  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00ea9d20  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00ea9d28  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00ea9d2c  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00ea9d34  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00ea9d38  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00ea9d40  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00ea9d44  488d1d402e2500          LEA RBX,[0x10fcb8b]
00ea9d4b  b90f000000              MOV ECX,0xf
00ea9d50  4889c7                  MOV RDI,RAX
00ea9d53  be01000000              MOV ESI,0x1
00ea9d58  4989f0                  MOV R8,RSI
00ea9d5b  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00ea9d60  e8fb84c2ff              CALL 0x00ad2260
00ea9d65  eb1e                    JMP 0x00ea9d85
00ea9d67  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00ea9d6c  488d1dd97d2500          LEA RBX,[0x1101b4c]
00ea9d73  b913000000              MOV ECX,0x13
00ea9d78  31ff                    XOR EDI,EDI
00ea9d7a  31f6                    XOR ESI,ESI
00ea9d7c  4989f0                  MOV R8,RSI
00ea9d7f  90                      NOP
00ea9d80  e89b83c2ff              CALL 0x00ad2120
00ea9d85  4881c4c0000000          ADD RSP,0xc0
00ea9d8c  5d                      POP RBP
00ea9d8d  c3                      RET
00ea9d8e  e8ad7f5cff              CALL 0x00471d40
00ea9d93  e988feffff              JMP 0x00ea9c20
