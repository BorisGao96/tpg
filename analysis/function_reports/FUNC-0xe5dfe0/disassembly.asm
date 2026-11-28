// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelRedirectForEvaluate.func1
// function_id: FUNC-0xe5dfe0
// entry: 0xe5dfe0  body_end(excl): 0xe5e2a4
// instructions: 135

00e5dfe0  4c8d642488              LEA R12,[RSP + -0x78]
00e5dfe5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5dfe9  0f8697020000            JBE 0x00e5e286
00e5dfef  55                      PUSH RBP
00e5dff0  4889e5                  MOV RBP,RSP
00e5dff3  4881ecf0000000          SUB RSP,0xf0
00e5dffa  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5e002  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e5e00a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5e00e  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5e013  e8e8a267ff              CALL 0x004d8300
00e5e018  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e5e01d  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e5e022  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e5e02a  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e5e02f  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e5e037  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5e03f  90                      NOP
00e5e040  e87b020000              CALL 0x00e5e2c0
00e5e045  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e5e04a  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e5e04f  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e5e054  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00e5e059  e8a2a267ff              CALL 0x004d8300
00e5e05e  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e5e063  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00e5e068  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e5e070  e8cb9b67ff              CALL 0x004d7c40
00e5e075  4889c1                  MOV RCX,RAX
00e5e078  48c1f83f                SAR RAX,0x3f
00e5e07c  4889c2                  MOV RDX,RAX
00e5e07f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e5e089  4889d3                  MOV RBX,RDX
00e5e08c  48f7e9                  IMUL RCX
00e5e08f  48c1fa12                SAR RDX,0x12
00e5e093  4829da                  SUB RDX,RBX
00e5e096  4889d0                  MOV RAX,RDX
00e5e099  e8021c5bff              CALL 0x0040fca0
00e5e09e  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e5e0a6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5e0ad  488d1d4e3e2a00          LEA RBX,[0x1101f02]
00e5e0b4  488d3d45c60d00          LEA RDI,[0xf3a700]
00e5e0bb  4889c6                  MOV RSI,RAX
00e5e0be  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5e0c6  b913000000              MOV ECX,0x13
00e5e0cb  ffd2                    CALL RDX
00e5e0cd  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e5e0d2  483dc8000000            CMP RAX,0xc8
00e5e0d8  0f849f010000            JZ 0x00e5e27d
00e5e0de  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e5e0e6  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5e0ed  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5e0f5  ffd2                    CALL RDX
00e5e0f7  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5e0fb  4889d8                  MOV RAX,RBX
00e5e0fe  6690                    NOP
00e5e100  ffd1                    CALL RCX
00e5e102  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e5e107  90                      NOP
00e5e108  bb0c000000              MOV EBX,0xc
00e5e10d  488d0589ba2900          LEA RAX,[0x10f9b9d]
00e5e114  e8e7318eff              CALL 0x00741300
00e5e119  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e5e121  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5e126  488d05d3f60e00          LEA RAX,[0xf4d800]
00e5e12d  e84e425bff              CALL 0x00412380
00e5e132  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e5e13a  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5e142  488d0dc5412b00          LEA RCX,[0x111230e]
00e5e149  488908                  MOV qword ptr [RAX],RCX
00e5e14c  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5e151  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e5e159  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00e5e15e  488d05fba71d00          LEA RAX,[0x1038960]
00e5e165  e8f69c5bff              CALL 0x00417e60
00e5e16a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5e172  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5e17a  833d5fb4430100          CMP dword ptr [0x022995e0],0x0
00e5e181  750a                    JNZ 0x00e5e18d
00e5e183  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e5e18b  eb17                    JMP 0x00e5e1a4
00e5e18d  e82e5b61ff              CALL 0x00473cc0
00e5e192  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e5e19a  498913                  MOV qword ptr [R11],RDX
00e5e19d  488b30                  MOV RSI,qword ptr [RAX]
00e5e1a0  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5e1a4  488910                  MOV qword ptr [RAX],RDX
00e5e1a7  488b1dea414001          MOV RBX,qword ptr [0x02262398]
00e5e1ae  488d050b111300          LEA RAX,[0xf8f2c0]
00e5e1b5  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e5e1ba  e881835bff              CALL 0x00416540
00e5e1bf  488b18                  MOV RBX,qword ptr [RAX]
00e5e1c2  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5e1c6  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e5e1cf  488dbc24a0000000        LEA RDI,[RSP + 0xa0]
00e5e1d7  488d7fd0                LEA RDI,[RDI + -0x30]
00e5e1db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5e1e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5e1e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5e1ea  e8a16161ff              CALL 0x00474390
00e5e1ef  488b6d00                MOV RBP,qword ptr [RBP]
00e5e1f3  488d1506432900          LEA RDX,[0x10f2500]
00e5e1fa  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e5e202  48c78424d800000006000000  MOV qword ptr [RSP + 0xd8],0x6
00e5e20e  31c0                    XOR EAX,EAX
00e5e210  488d3d19fac800          LEA RDI,[0x1aedc30]
00e5e217  be01000000              MOV ESI,0x1
00e5e21c  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e5e221  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e5e226  e8f5b25fff              CALL 0x00459520
00e5e22b  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5e233  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e5e23b  488d05fe7e1f00          LEA RAX,[0x1056140]
00e5e242  488d9c2498000000        LEA RBX,[RSP + 0x98]
00e5e24a  e871185bff              CALL 0x0040fac0
00e5e24f  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5e257  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e5e25b  bbc8000000              MOV EBX,0xc8
00e5e260  488d0dd97e1f00          LEA RCX,[0x1056140]
00e5e267  4889c7                  MOV RDI,RAX
00e5e26a  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5e272  ffd2                    CALL RDX
00e5e274  4881c4f0000000          ADD RSP,0xf0
00e5e27b  5d                      POP RBP
00e5e27c  c3                      RET
00e5e27d  4881c4f0000000          ADD RSP,0xf0
00e5e284  5d                      POP RBP
00e5e285  c3                      RET
00e5e286  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5e28b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5e290  e8ab3a61ff              CALL 0x00471d40
00e5e295  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5e29a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5e29f  90                      NOP
00e5e2a0  e93bfdffff              JMP 0x00e5dfe0
