// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesSimpleDraw.func1
// function_id: FUNC-0xe7dfe0
// entry: 0xe7dfe0  body_end(excl): 0xe7e204
// instructions: 109

00e7dfe0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7dfe5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7dfe9  0f86f4010000            JBE 0x00e7e1e3
00e7dfef  55                      PUSH RBP
00e7dff0  4889e5                  MOV RBP,RSP
00e7dff3  4881eca8000000          SUB RSP,0xa8
00e7dffa  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7e002  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7e00a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7e00e  4889d9                  MOV RCX,RBX
00e7e011  4889c3                  MOV RBX,RAX
00e7e014  4889d0                  MOV RAX,RDX
00e7e017  e8e4b6ffff              CALL 0x00e79700
00e7e01c  0f1f4000                NOP dword ptr [RAX]
00e7e020  483dc8000000            CMP RAX,0xc8
00e7e026  0f84ae010000            JZ 0x00e7e1da
00e7e02c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7e031  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7e036  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7e03b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7e040  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7e048  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7e04f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7e057  ffd2                    CALL RDX
00e7e059  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7e05d  4889d8                  MOV RAX,RBX
00e7e060  ffd1                    CALL RCX
00e7e062  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7e067  90                      NOP
00e7e068  bb0c000000              MOV EBX,0xc
00e7e06d  488d0529bb2700          LEA RAX,[0x10f9b9d]
00e7e074  e887328cff              CALL 0x00741300
00e7e079  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7e081  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7e086  488d0573f70c00          LEA RAX,[0xf4d800]
00e7e08d  e8ee4259ff              CALL 0x00412380
00e7e092  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7e097  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7e09f  488d0d68422900          LEA RCX,[0x111230e]
00e7e0a6  488908                  MOV qword ptr [RAX],RCX
00e7e0a9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7e0ae  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7e0b6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7e0bb  488d059ea81b00          LEA RAX,[0x1038960]
00e7e0c2  e8999d59ff              CALL 0x00417e60
00e7e0c7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7e0cf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7e0d7  833d02b5410100          CMP dword ptr [0x022995e0],0x0
00e7e0de  6690                    NOP
00e7e0e0  7507                    JNZ 0x00e7e0e9
00e7e0e2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7e0e7  eb14                    JMP 0x00e7e0fd
00e7e0e9  e8d25b5fff              CALL 0x00473cc0
00e7e0ee  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7e0f3  49890b                  MOV qword ptr [R11],RCX
00e7e0f6  488b10                  MOV RDX,qword ptr [RAX]
00e7e0f9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7e0fd  488908                  MOV qword ptr [RAX],RCX
00e7e100  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7e105  bb0a000000              MOV EBX,0xa
00e7e10a  e851f060ff              CALL 0x0048d160
00e7e10f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7e114  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7e119  488b0d78423e01          MOV RCX,qword ptr [0x02262398]
00e7e120  488d0599111100          LEA RAX,[0xf8f2c0]
00e7e127  4889cb                  MOV RBX,RCX
00e7e12a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7e12f  e80c8459ff              CALL 0x00416540
00e7e134  488b18                  MOV RBX,qword ptr [RAX]
00e7e137  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7e13b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7e144  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7e14d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7e152  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7e15a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7e15f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7e167  31c0                    XOR EAX,EAX
00e7e169  488d3dc0fac600          LEA RDI,[0x1aedc30]
00e7e170  be01000000              MOV ESI,0x1
00e7e175  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7e17a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7e17f  90                      NOP
00e7e180  e89bb35dff              CALL 0x00459520
00e7e185  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7e18d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7e195  488d0504941400          LEA RAX,[0xfc75a0]
00e7e19c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7e1a4  e8171959ff              CALL 0x0040fac0
00e7e1a9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7e1b1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7e1b5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7e1ba  4889c7                  MOV RDI,RAX
00e7e1bd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7e1c5  4889ca                  MOV RDX,RCX
00e7e1c8  488d0dd1931400          LEA RCX,[0xfc75a0]
00e7e1cf  ffd2                    CALL RDX
00e7e1d1  4881c4a8000000          ADD RSP,0xa8
00e7e1d8  5d                      POP RBP
00e7e1d9  c3                      RET
00e7e1da  4881c4a8000000          ADD RSP,0xa8
00e7e1e1  5d                      POP RBP
00e7e1e2  c3                      RET
00e7e1e3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7e1e8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7e1ed  e84e3b5fff              CALL 0x00471d40
00e7e1f2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7e1f7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7e1fc  0f1f4000                NOP dword ptr [RAX]
00e7e200  e9dbfdffff              JMP 0x00e7dfe0
