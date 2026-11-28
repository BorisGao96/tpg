// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessWebSearchAndRetrieval.func1
// function_id: FUNC-0xe9d140
// entry: 0xe9d140  body_end(excl): 0xe9d493
// instructions: 153

00e9d140  4c8d642490              LEA R12,[RSP + -0x70]
00e9d145  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9d149  0f8625030000            JBE 0x00e9d474
00e9d14f  55                      PUSH RBP
00e9d150  4889e5                  MOV RBP,RSP
00e9d153  4881ece8000000          SUB RSP,0xe8
00e9d15a  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9d162  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e9d16a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e9d16e  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e9d176  e885b163ff              CALL 0x004d8300
00e9d17b  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e9d180  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e9d185  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e9d18d  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e9d195  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e9d19d  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e9d1a5  e8f6020000              CALL 0x00e9d4a0
00e9d1aa  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e9d1af  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00e9d1b4  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e9d1b9  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e9d1c1  e83ab163ff              CALL 0x004d8300
00e9d1c6  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e9d1cb  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00e9d1d0  4c8b8424b0000000        MOV R8,qword ptr [RSP + 0xb0]
00e9d1d8  e863aa63ff              CALL 0x004d7c40
00e9d1dd  4889c1                  MOV RCX,RAX
00e9d1e0  48c1f83f                SAR RAX,0x3f
00e9d1e4  4889c2                  MOV RDX,RAX
00e9d1e7  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e9d1f1  4889d3                  MOV RBX,RDX
00e9d1f4  48f7e9                  IMUL RCX
00e9d1f7  48c1fa12                SAR RDX,0x12
00e9d1fb  4829da                  SUB RDX,RBX
00e9d1fe  4889d0                  MOV RAX,RDX
00e9d201  e89a2a57ff              CALL 0x0040fca0
00e9d206  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e9d20e  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9d215  488d1db3e02700          LEA RBX,[0x111b2cf]
00e9d21c  488d3dddd40900          LEA RDI,[0xf3a700]
00e9d223  4889c6                  MOV RSI,RAX
00e9d226  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e9d22e  b925000000              MOV ECX,0x25
00e9d233  ffd2                    CALL RDX
00e9d235  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e9d23a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e9d240  483dc8000000            CMP RAX,0xc8
00e9d246  0f841f020000            JZ 0x00e9d46b
00e9d24c  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e9d254  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9d25b  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e9d263  ffd2                    CALL RDX
00e9d265  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9d269  4889d8                  MOV RAX,RBX
00e9d26c  ffd1                    CALL RCX
00e9d26e  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e9d276  90                      NOP
00e9d277  bb0c000000              MOV EBX,0xc
00e9d27c  488d051ac92500          LEA RAX,[0x10f9b9d]
00e9d283  e878408aff              CALL 0x00741300
00e9d288  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e9d290  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e9d295  488d0564050b00          LEA RAX,[0xf4d800]
00e9d29c  0f1f4000                NOP dword ptr [RAX]
00e9d2a0  e8db5057ff              CALL 0x00412380
00e9d2a5  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e9d2ad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9d2b5  488d0d52502700          LEA RCX,[0x111230e]
00e9d2bc  488908                  MOV qword ptr [RAX],RCX
00e9d2bf  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e9d2c7  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e9d2cf  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e9d2d4  488d0585b61900          LEA RAX,[0x1038960]
00e9d2db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9d2e0  e87bab57ff              CALL 0x00417e60
00e9d2e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9d2ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9d2f5  833de4c23f0100          CMP dword ptr [0x022995e0],0x0
00e9d2fc  750a                    JNZ 0x00e9d308
00e9d2fe  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e9d306  eb17                    JMP 0x00e9d31f
00e9d308  e8b3695dff              CALL 0x00473cc0
00e9d30d  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e9d315  49890b                  MOV qword ptr [R11],RCX
00e9d318  488b10                  MOV RDX,qword ptr [RAX]
00e9d31b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9d31f  488908                  MOV qword ptr [RAX],RCX
00e9d322  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e9d327  bb0a000000              MOV EBX,0xa
00e9d32c  e82ffe5eff              CALL 0x0048d160
00e9d331  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e9d33a  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e9d343  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e9d34b  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e9d353  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e9d35b  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e9d363  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9d368  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e9d370  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e9d378  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e9d380  e8dbe5e7ff              CALL 0x00d1b960
00e9d385  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e9d38d  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e9d395  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e9d39d  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e9d3a5  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e9d3ad  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e9d3b5  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9d3ba  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e9d3bf  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e9d3c7  e8d4befbff              CALL 0x00e592a0
00e9d3cc  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e9d3d5  e8462957ff              CALL 0x0040fd20
00e9d3da  488d0ddfd00900          LEA RCX,[0xf3a4c0]
00e9d3e1  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e9d3e9  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e9d3f1  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9d3f6  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9d3ff  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e9d407  31db                    XOR EBX,EBX
00e9d409  31c9                    XOR ECX,ECX
00e9d40b  31ff                    XOR EDI,EDI
00e9d40d  488db424b8000000        LEA RSI,[RSP + 0xb8]
00e9d415  41b801000000            MOV R8D,0x1
00e9d41b  4d89c1                  MOV R9,R8
00e9d41e  6690                    NOP
00e9d420  e89b84c3ff              CALL 0x00ad58c0
00e9d425  488d0574a11200          LEA RAX,[0xfc75a0]
00e9d42c  488d9c24c8000000        LEA RBX,[RSP + 0xc8]
00e9d434  e8872657ff              CALL 0x0040fac0
00e9d439  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e9d441  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9d445  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e9d44a  4889c7                  MOV RDI,RAX
00e9d44d  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e9d455  4889ca                  MOV RDX,RCX
00e9d458  488d0d41a11200          LEA RCX,[0xfc75a0]
00e9d45f  90                      NOP
00e9d460  ffd2                    CALL RDX
00e9d462  4881c4e8000000          ADD RSP,0xe8
00e9d469  5d                      POP RBP
00e9d46a  c3                      RET
00e9d46b  4881c4e8000000          ADD RSP,0xe8
00e9d472  5d                      POP RBP
00e9d473  c3                      RET
00e9d474  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9d479  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e9d47e  6690                    NOP
00e9d480  e8bb485dff              CALL 0x00471d40
00e9d485  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9d48a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e9d48f  e9acfcffff              JMP 0x00e9d140
