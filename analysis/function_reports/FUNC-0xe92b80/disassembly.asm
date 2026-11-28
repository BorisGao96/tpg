// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessWebSearch.func1
// function_id: FUNC-0xe92b80
// entry: 0xe92b80  body_end(excl): 0xe92df6
// instructions: 122

00e92b80  4c8d6424c8              LEA R12,[RSP + -0x38]
00e92b85  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e92b89  0f864a020000            JBE 0x00e92dd9
00e92b8f  55                      PUSH RBP
00e92b90  4889e5                  MOV RBP,RSP
00e92b93  4881ecb0000000          SUB RSP,0xb0
00e92b9a  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e92ba2  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e92baa  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e92bae  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e92bb3  e8485764ff              CALL 0x004d8300
00e92bb8  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e92bc0  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e92bc5  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e92bca  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e92bcf  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e92bd7  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e92bdf  90                      NOP
00e92be0  e81b020000              CALL 0x00e92e00
00e92be5  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e92bea  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e92bef  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00e92bf4  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e92bf9  e8025764ff              CALL 0x004d8300
00e92bfe  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00e92c03  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00e92c08  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e92c10  e82b5064ff              CALL 0x004d7c40
00e92c15  4889c1                  MOV RCX,RAX
00e92c18  48c1f83f                SAR RAX,0x3f
00e92c1c  4889c2                  MOV RDX,RAX
00e92c1f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e92c29  4889d3                  MOV RBX,RDX
00e92c2c  48f7e9                  IMUL RCX
00e92c2f  48c1fa12                SAR RDX,0x12
00e92c33  4829da                  SUB RDX,RBX
00e92c36  4889d0                  MOV RAX,RDX
00e92c39  e862d057ff              CALL 0x0040fca0
00e92c3e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e92c46  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e92c4d  488d1dc3462700          LEA RBX,[0x1107317]
00e92c54  488d3da57a0a00          LEA RDI,[0xf3a700]
00e92c5b  4889c6                  MOV RSI,RAX
00e92c5e  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e92c66  b917000000              MOV ECX,0x17
00e92c6b  ffd2                    CALL RDX
00e92c6d  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e92c72  483dc8000000            CMP RAX,0xc8
00e92c78  0f8452010000            JZ 0x00e92dd0
00e92c7e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e92c86  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e92c8d  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e92c95  ffd2                    CALL RDX
00e92c97  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e92c9b  4889d8                  MOV RAX,RBX
00e92c9e  6690                    NOP
00e92ca0  ffd1                    CALL RCX
00e92ca2  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e92ca7  90                      NOP
00e92ca8  bb0c000000              MOV EBX,0xc
00e92cad  488d05e96e2600          LEA RAX,[0x10f9b9d]
00e92cb4  e847e68aff              CALL 0x00741300
00e92cb9  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e92cc1  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e92cc6  488d0533ab0b00          LEA RAX,[0xf4d800]
00e92ccd  e8aef657ff              CALL 0x00412380
00e92cd2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e92cd7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e92cdf  488d0d28f62700          LEA RCX,[0x111230e]
00e92ce6  488908                  MOV qword ptr [RAX],RCX
00e92ce9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e92cee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e92cf6  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e92cfb  488d055e5c1a00          LEA RAX,[0x1038960]
00e92d02  e8595158ff              CALL 0x00417e60
00e92d07  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e92d0f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e92d17  833dc268400100          CMP dword ptr [0x022995e0],0x0
00e92d1e  6690                    NOP
00e92d20  7507                    JNZ 0x00e92d29
00e92d22  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e92d27  eb14                    JMP 0x00e92d3d
00e92d29  e8920f5eff              CALL 0x00473cc0
00e92d2e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e92d33  49890b                  MOV qword ptr [R11],RCX
00e92d36  488b10                  MOV RDX,qword ptr [RAX]
00e92d39  49895308                MOV qword ptr [R11 + 0x8],RDX
00e92d3d  488908                  MOV qword ptr [RAX],RCX
00e92d40  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e92d45  bb0a000000              MOV EBX,0xa
00e92d4a  e811a45fff              CALL 0x0048d160
00e92d4f  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e92d58  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e92d61  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e92d69  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e92d71  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e92d76  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e92d7e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e92d83  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e92d8b  488d050e481300          LEA RAX,[0xfc75a0]
00e92d92  488d9c2490000000        LEA RBX,[RSP + 0x90]
00e92d9a  e821cd57ff              CALL 0x0040fac0
00e92d9f  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e92da7  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e92dab  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e92db0  4889c7                  MOV RDI,RAX
00e92db3  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e92dbb  4889ca                  MOV RDX,RCX
00e92dbe  488d0ddb471300          LEA RCX,[0xfc75a0]
00e92dc5  ffd2                    CALL RDX
00e92dc7  4881c4b0000000          ADD RSP,0xb0
00e92dce  5d                      POP RBP
00e92dcf  c3                      RET
00e92dd0  4881c4b0000000          ADD RSP,0xb0
00e92dd7  5d                      POP RBP
00e92dd8  c3                      RET
00e92dd9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e92dde  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e92de3  e858ef5dff              CALL 0x00471d40
00e92de8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e92ded  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e92df2  e989fdffff              JMP 0x00e92b80
