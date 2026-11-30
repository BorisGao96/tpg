// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1
// function_id: FUNC-0xd50ba0
// entry: 0xd50ba0  body_end(excl): 0xd51b1a
// instructions: 733

00d50ba0  4c8da42450fdffff        LEA R12,[RSP + -0x2b0]
00d50ba8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d50bac  0f86550f0000            JBE 0x00d51b07
00d50bb2  55                      PUSH RBP
00d50bb3  4889e5                  MOV RBP,RSP
00d50bb6  4881ec28030000          SUB RSP,0x328
00d50bbd  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d50bc5  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d50bc9  4889b42480000000        MOV qword ptr [RSP + 0x80],RSI
00d50bd1  488b7a10                MOV RDI,qword ptr [RDX + 0x10]
00d50bd5  4889bc24d8000000        MOV qword ptr [RSP + 0xd8],RDI
00d50bdd  488b5878                MOV RBX,qword ptr [RAX + 0x78]
00d50be1  488b8880000000          MOV RCX,qword ptr [RAX + 0x80]
00d50be8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d50bec  4c898424d0000000        MOV qword ptr [RSP + 0xd0],R8
00d50bf4  4c8b4a20                MOV R9,qword ptr [RDX + 0x20]
00d50bf8  4c894c2470              MOV qword ptr [RSP + 0x70],R9
00d50bfd  4c8b5240                MOV R10,qword ptr [RDX + 0x40]
00d50c01  4c899424e0000000        MOV qword ptr [RSP + 0xe0],R10
00d50c09  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00d50c0d  4c899c2438010000        MOV qword ptr [RSP + 0x138],R11
00d50c15  4c8b6250                MOV R12,qword ptr [RDX + 0x50]
00d50c19  4c89a42420010000        MOV qword ptr [RSP + 0x120],R12
00d50c21  4c8b6a58                MOV R13,qword ptr [RDX + 0x58]
00d50c25  4c896c2478              MOV qword ptr [RSP + 0x78],R13
00d50c2a  4c8b7a68                MOV R15,qword ptr [RDX + 0x68]
00d50c2e  4c897c2450              MOV qword ptr [RSP + 0x50],R15
00d50c33  4c8b7a70                MOV R15,qword ptr [RDX + 0x70]
00d50c37  4c89bc2428010000        MOV qword ptr [RSP + 0x128],R15
00d50c3f  4c8bba80000000          MOV R15,qword ptr [RDX + 0x80]
00d50c46  4c89bc24a8000000        MOV qword ptr [RSP + 0xa8],R15
00d50c4e  4c8b7a30                MOV R15,qword ptr [RDX + 0x30]
00d50c52  4c89bc2430010000        MOV qword ptr [RSP + 0x130],R15
00d50c5a  4c8b6a60                MOV R13,qword ptr [RDX + 0x60]
00d50c5e  4c89ac24a0000000        MOV qword ptr [RSP + 0xa0],R13
00d50c66  4c8b6a38                MOV R13,qword ptr [RDX + 0x38]
00d50c6a  4c89ac2408010000        MOV qword ptr [RSP + 0x108],R13
00d50c72  4c8b5248                MOV R10,qword ptr [RDX + 0x48]
00d50c76  4c89942488000000        MOV qword ptr [RSP + 0x88],R10
00d50c7e  4c8b5278                MOV R10,qword ptr [RDX + 0x78]
00d50c82  4c899424c0000000        MOV qword ptr [RSP + 0xc0],R10
00d50c8a  488b9288000000          MOV RDX,qword ptr [RDX + 0x88]
00d50c91  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00d50c99  31c0                    XOR EAX,EAX
00d50c9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d50ca0  e85b8b70ff              CALL 0x00459800
00d50ca5  e876f06bff              CALL 0x0040fd20
00d50caa  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d50cb2  488bb270010000          MOV RSI,qword ptr [RDX + 0x170]
00d50cb9  488d1d11913a00          LEA RBX,[0x10f9dd1]
00d50cc0  b90c000000              MOV ECX,0xc
00d50cc5  488d3df4971e00          LEA RDI,[0xf3a4c0]
00d50ccc  4989c0                  MOV R8,RAX
00d50ccf  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d50cd7  4989f1                  MOV R9,RSI
00d50cda  4c89c6                  MOV RSI,R8
00d50cdd  0f1f00                  NOP dword ptr [RAX]
00d50ce0  41ffd1                  CALL R9
00d50ce3  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d50ceb  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d50cef  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d50cf3  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00d50cf7  e8244973ff              CALL 0x00485620
00d50cfc  0f1f4000                NOP dword ptr [RAX]
00d50d00  84c0                    TEST AL,AL
00d50d02  0f85a0000000            JNZ 0x00d50da8
00d50d08  488b05a1165101          MOV RAX,qword ptr [0x022623b0]
00d50d0f  90                      NOP
00d50d10  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00d50d19  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00d50d22  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00d50d2b  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00d50d34  f20f100d3c01da00        MOVSD XMM1,qword ptr [0x01af0e78]
00d50d3c  f20f118c2408020000      MOVSD qword ptr [RSP + 0x208],XMM1
00d50d45  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d50d4d  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d50d55  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d50d5a  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00d50d62  488d3dc2a63a00          LEA RDI,[0x10fb42b]
00d50d69  4889bc2420020000        MOV qword ptr [RSP + 0x220],RDI
00d50d71  48c78424280200000d000000  MOV qword ptr [RSP + 0x228],0xd
00d50d7d  f20f10842408020000      MOVSD XMM0,qword ptr [RSP + 0x208]
00d50d86  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00d50d8e  4c8b8c2438020000        MOV R9,qword ptr [RSP + 0x238]
00d50d96  4c8b942440020000        MOV R10,qword ptr [RSP + 0x240]
00d50d9e  be0d000000              MOV ESI,0xd
00d50da3  e8988bfaff              CALL 0x00cf9940
00d50da8  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d50db0  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d50db4  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00d50db8  31c0                    XOR EAX,EAX
00d50dba  e8418a70ff              CALL 0x00459800
00d50dbf  488d0d399c3900          LEA RCX,[0x10ea9ff]
00d50dc6  bf04000000              MOV EDI,0x4
00d50dcb  488d3526cbd900          LEA RSI,[0x1aed8f8]
00d50dd2  41b801000000            MOV R8D,0x1
00d50dd8  49c7c1ffffffff          MOV R9,-0x1
00d50ddf  90                      NOP
00d50de0  e89b3b7cff              CALL 0x00514980
00d50de5  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d50ded  803a00                  CMP byte ptr [RDX],0x0
00d50df0  7426                    JZ 0x00d50e18
00d50df2  90                      NOP
00d50df3  488d0dfecbd900          LEA RCX,[0x1aed9f8]
00d50dfa  bf01000000              MOV EDI,0x1
00d50dff  488d355b8b3900          LEA RSI,[0x10e9961]
00d50e06  41b803000000            MOV R8D,0x3
00d50e0c  49c7c1ffffffff          MOV R9,-0x1
00d50e13  e8683b7cff              CALL 0x00514980
00d50e18  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d50e1d  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d50e25  4889c1                  MOV RCX,RAX
00d50e28  4889df                  MOV RDI,RBX
00d50e2b  488d0560c53a00          LEA RAX,[0x10fd392]
00d50e32  bb0f000000              MOV EBX,0xf
00d50e37  e8c4b38cff              CALL 0x0061c200
00d50e3c  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d50e44  8802                    MOV byte ptr [RDX],AL
00d50e46  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d50e4b  4883f906                CMP RCX,0x6
00d50e4f  7d04                    JGE 0x00d50e55
00d50e51  31c0                    XOR EAX,EAX
00d50e53  eb1e                    JMP 0x00d50e73
00d50e55  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00d50e5d  488d1d3a1b3a00          LEA RBX,[0x10f299e]
00d50e64  b906000000              MOV ECX,0x6
00d50e69  e812696bff              CALL 0x00407780
00d50e6e  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d50e73  84c0                    TEST AL,AL
00d50e75  7432                    JZ 0x00d50ea9
00d50e77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d50e80  4883f906                CMP RCX,0x6
00d50e84  0f82720c0000            JC 0x00d51afc
00d50e8a  488d59fa                LEA RBX,[RCX + -0x6]
00d50e8e  4889d9                  MOV RCX,RBX
00d50e91  48f7d9                  NEG RCX
00d50e94  48c1f93f                SAR RCX,0x3f
00d50e98  83e106                  AND ECX,0x6
00d50e9b  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d50ea3  488d040a                LEA RAX,[RDX + RCX*0x1]
00d50ea7  eb0b                    JMP 0x00d50eb4
00d50ea9  4889cb                  MOV RBX,RCX
00d50eac  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00d50eb4  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d50eb9  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d50ec1  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d50ec9  803900                  CMP byte ptr [RCX],0x0
00d50ecc  0f84b5020000            JZ 0x00d51187
00d50ed2  e8297478ff              CALL 0x004d8300
00d50ed7  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d50edf  488b3a                  MOV RDI,qword ptr [RDX]
00d50ee2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d50ee6  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d50eea  e8516d78ff              CALL 0x004d7c40
00d50eef  4889c1                  MOV RCX,RAX
00d50ef2  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d50efc  48f7e9                  IMUL RCX
00d50eff  48c1fa12                SAR RDX,0x12
00d50f03  48c1f93f                SAR RCX,0x3f
00d50f07  4829ca                  SUB RDX,RCX
00d50f0a  4889d0                  MOV RAX,RDX
00d50f0d  e88eed6bff              CALL 0x0040fca0
00d50f12  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d50f1a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d50f21  488d1dec403b00          LEA RBX,[0x1105014]
00d50f28  488d3dd1971e00          LEA RDI,[0xf3a700]
00d50f2f  4889c6                  MOV RSI,RAX
00d50f32  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d50f3a  b915000000              MOV ECX,0x15
00d50f3f  90                      NOP
00d50f40  ffd2                    CALL RDX
00d50f42  e8b97378ff              CALL 0x004d8300
00d50f47  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d50f4f  488b3a                  MOV RDI,qword ptr [RDX]
00d50f52  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d50f56  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d50f5a  e8e16c78ff              CALL 0x004d7c40
00d50f5f  488b0d4a145101          MOV RCX,qword ptr [0x022623b0]
00d50f66  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00d50f6f  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00d50f78  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00d50f81  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00d50f8a  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00d50f92  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d50f9a  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00d50fa2  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d50fa7  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00d50faf  488d35a2603a00          LEA RSI,[0x10f7058]
00d50fb6  4889b424e8010000        MOV qword ptr [RSP + 0x1e8],RSI
00d50fbe  48c78424f001000009000000  MOV qword ptr [RSP + 0x1f0],0x9
00d50fca  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00d50fd2  4c898c24f8010000        MOV qword ptr [RSP + 0x1f8],R9
00d50fda  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00d50fe2  4c89942400020000        MOV qword ptr [RSP + 0x200],R10
00d50fea  488b9c24d0010000        MOV RBX,qword ptr [RSP + 0x1d0]
00d50ff2  488bbc24d8010000        MOV RDI,qword ptr [RSP + 0x1d8]
00d50ffa  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00d51002  4889c8                  MOV RAX,RCX
00d51005  4889f9                  MOV RCX,RDI
00d51008  4c89c7                  MOV RDI,R8
00d5100b  41b809000000            MOV R8D,0x9
00d51011  e84a8cfaff              CALL 0x00cf9c60
00d51016  e8e57278ff              CALL 0x004d8300
00d5101b  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d51023  488b3a                  MOV RDI,qword ptr [RDX]
00d51026  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d5102a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d5102e  e80d6c78ff              CALL 0x004d7c40
00d51033  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d5103b  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d51043  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d5104b  e8d094fcff              CALL 0x00d1a520
00d51050  4889c1                  MOV RCX,RAX
00d51053  48b89eefa7c64b378941    MOV RAX,0x4189374bc6a7ef9e
00d5105d  48f7e9                  IMUL RCX
00d51060  48c1fa08                SAR RDX,0x8
00d51064  48c1f93f                SAR RCX,0x3f
00d51068  4829ca                  SUB RDX,RCX
00d5106b  488d4201                LEA RAX,[RDX + 0x1]
00d5106f  4885c0                  TEST RAX,RAX
00d51072  0f847f0a0000            JZ 0x00d51af7
00d51078  4889c1                  MOV RCX,RAX
00d5107b  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d51083  4883f9ff                CMP RCX,-0x1
00d51087  7507                    JNZ 0x00d51090
00d51089  48f7d8                  NEG RAX
00d5108c  31d2                    XOR EDX,EDX
00d5108e  eb05                    JMP 0x00d51095
00d51090  4899                    CQO
00d51092  48f7f9                  IDIV RCX
00d51095  488b1514135101          MOV RDX,qword ptr [0x022623b0]
00d5109c  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d510a5  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00d510ae  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00d510b7  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00d510c0  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d510c8  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00d510d0  4c899c24a0010000        MOV qword ptr [RSP + 0x1a0],R11
00d510d8  4c8b642470              MOV R12,qword ptr [RSP + 0x70]
00d510dd  4c89a424a8010000        MOV qword ptr [RSP + 0x1a8],R12
00d510e5  488d354cd73a00          LEA RSI,[0x10fe838]
00d510ec  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00d510f4  48c78424b801000010000000  MOV qword ptr [RSP + 0x1b8],0x10
00d51100  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00d51108  4c898c24c0010000        MOV qword ptr [RSP + 0x1c0],R9
00d51110  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00d51118  4c899424c8010000        MOV qword ptr [RSP + 0x1c8],R10
00d51120  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00d51128  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d51130  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d51138  4889d0                  MOV RAX,RDX
00d5113b  41b810000000            MOV R8D,0x10
00d51141  e81a8bfaff              CALL 0x00cf9c60
00d51146  e8b57178ff              CALL 0x004d8300
00d5114b  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d51153  488902                  MOV qword ptr [RDX],RAX
00d51156  48895a08                MOV qword ptr [RDX + 0x8],RBX
00d5115a  833d7f84540100          CMP dword ptr [0x022995e0],0x0
00d51161  7410                    JZ 0x00d51173
00d51163  e8582b72ff              CALL 0x00473cc0
00d51168  49890b                  MOV qword ptr [R11],RCX
00d5116b  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00d5116f  49897308                MOV qword ptr [R11 + 0x8],RSI
00d51173  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d51177  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d5117f  c60100                  MOV byte ptr [RCX],0x0
00d51182  e98f010000              JMP 0x00d51316
00d51187  e8747178ff              CALL 0x004d8300
00d5118c  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d51194  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d51198  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d5119c  488b3a                  MOV RDI,qword ptr [RDX]
00d5119f  90                      NOP
00d511a0  e89b6a78ff              CALL 0x004d7c40
00d511a5  4889c1                  MOV RCX,RAX
00d511a8  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d511b2  48f7e9                  IMUL RCX
00d511b5  48c1fa12                SAR RDX,0x12
00d511b9  48c1f93f                SAR RCX,0x3f
00d511bd  4829ca                  SUB RDX,RCX
00d511c0  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d511c8  483910                  CMP qword ptr [RAX],RDX
00d511cb  7d43                    JGE 0x00d51210
00d511cd  e82e7178ff              CALL 0x004d8300
00d511d2  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d511da  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d511de  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d511e2  488b3a                  MOV RDI,qword ptr [RDX]
00d511e5  e8566a78ff              CALL 0x004d7c40
00d511ea  4889c1                  MOV RCX,RAX
00d511ed  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d511f7  48f7e9                  IMUL RCX
00d511fa  48c1fa12                SAR RDX,0x12
00d511fe  48c1f93f                SAR RCX,0x3f
00d51202  4829ca                  SUB RDX,RCX
00d51205  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d5120d  488910                  MOV qword ptr [RAX],RDX
00d51210  e8eb7078ff              CALL 0x004d8300
00d51215  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d5121d  488b3a                  MOV RDI,qword ptr [RDX]
00d51220  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d51224  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d51228  e8136a78ff              CALL 0x004d7c40
00d5122d  488b0d7c115101          MOV RCX,qword ptr [0x022623b0]
00d51234  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d5123d  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d51246  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d5124f  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00d51258  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d51260  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d51268  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d51270  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d51275  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d5127d  488d35dd5d3a00          LEA RSI,[0x10f7061]
00d51284  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00d5128c  48c784248001000009000000  MOV qword ptr [RSP + 0x180],0x9
00d51298  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00d512a0  4c898c2488010000        MOV qword ptr [RSP + 0x188],R9
00d512a8  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00d512b0  4c89942490010000        MOV qword ptr [RSP + 0x190],R10
00d512b8  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d512c0  488bbc2468010000        MOV RDI,qword ptr [RSP + 0x168]
00d512c8  4c8b842470010000        MOV R8,qword ptr [RSP + 0x170]
00d512d0  4889c8                  MOV RAX,RCX
00d512d3  4889f9                  MOV RCX,RDI
00d512d6  4c89c7                  MOV RDI,R8
00d512d9  41b809000000            MOV R8D,0x9
00d512df  90                      NOP
00d512e0  e87b89faff              CALL 0x00cf9c60
00d512e5  e8167078ff              CALL 0x004d8300
00d512ea  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d512f2  488902                  MOV qword ptr [RDX],RAX
00d512f5  48895a08                MOV qword ptr [RDX + 0x8],RBX
00d512f9  833de082540100          CMP dword ptr [0x022995e0],0x0
00d51300  7410                    JZ 0x00d51312
00d51302  e8b92972ff              CALL 0x00473cc0
00d51307  49890b                  MOV qword ptr [R11],RCX
00d5130a  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00d5130e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d51312  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d51316  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d5131e  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d51326  e83566fcff              CALL 0x00d17960
00d5132b  488dbc2488020000        LEA RDI,[RSP + 0x288]
00d51333  488d7fe0                LEA RDI,[RDI + -0x20]
00d51337  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d51340  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d51345  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5134a  e8253072ff              CALL 0x00474374
00d5134f  488b6d00                MOV RBP,qword ptr [RBP]
00d51353  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d5135b  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00d51363  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d51368  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00d51370  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d51378  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00d51380  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d51385  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00d5138d  488d058cac2000          LEA RAX,[0xf5c020]
00d51394  e8e70f6cff              CALL 0x00412380
00d51399  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d513a1  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d513a6  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d513ae  e86de96bff              CALL 0x0040fd20
00d513b3  488d0d06911e00          LEA RCX,[0xf3a4c0]
00d513ba  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d513c2  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d513c6  833d1382540100          CMP dword ptr [0x022995e0],0x0
00d513cd  7410                    JZ 0x00d513df
00d513cf  e8ec2872ff              CALL 0x00473cc0
00d513d4  498903                  MOV qword ptr [R11],RAX
00d513d7  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d513db  49897308                MOV qword ptr [R11 + 0x8],RSI
00d513df  48894218                MOV qword ptr [RDX + 0x18],RAX
00d513e3  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d513eb  48c784249002000001000000  MOV qword ptr [RSP + 0x290],0x1
00d513f7  48c784249802000001000000  MOV qword ptr [RSP + 0x298],0x1
00d51403  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d5140b  807a3800                CMP byte ptr [RDX + 0x38],0x0
00d5140f  0f842e030000            JZ 0x00d51743
00d51415  488d0584643400          LEA RAX,[0x10978a0]
00d5141c  0f1f4000                NOP dword ptr [RAX]
00d51420  e85b0f6cff              CALL 0x00412380
00d51425  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d5142d  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00d51435  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d51439  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00d5143d  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00d51441  488d3d58421c00          LEA RDI,[0xf156a0]
00d51448  4989c0                  MOV R8,RAX
00d5144b  4889d0                  MOV RAX,RDX
00d5144e  4889f1                  MOV RCX,RSI
00d51451  4c89c6                  MOV RSI,R8
00d51454  e8a79f7cff              CALL 0x0051b400
00d51459  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d51461  488b9188000000          MOV RDX,qword ptr [RCX + 0x88]
00d51468  48399198000000          CMP qword ptr [RCX + 0x98],RDX
00d5146f  7e07                    JLE 0x00d51478
00d51471  48899198000000          MOV qword ptr [RCX + 0x98],RDX
00d51478  4883790800              CMP qword ptr [RCX + 0x8],0x0
00d5147d  750e                    JNZ 0x00d5148d
00d5147f  488d353a901e00          LEA RSI,[0xf3a4c0]
00d51486  b801000000              MOV EAX,0x1
00d5148b  eb3b                    JMP 0x00d514c8
00d5148d  488b11                  MOV RDX,qword ptr [RCX]
00d51490  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00d51494  488d3525901e00          LEA RSI,[0xf3a4c0]
00d5149b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d514a0  4839f0                  CMP RAX,RSI
00d514a3  7404                    JZ 0x00d514a9
00d514a5  31c0                    XOR EAX,EAX
00d514a7  eb1f                    JMP 0x00d514c8
00d514a9  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00d514ad  488d0ddcffd900          LEA RCX,[0x1af1490]
00d514b4  e807746bff              CALL 0x004088c0
00d514b9  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d514c1  488d35f88f1e00          LEA RSI,[0xf3a4c0]
00d514c8  84c0                    TEST AL,AL
00d514ca  0f84fe000000            JZ 0x00d515ce
00d514d0  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d514d9  488d0d80060000          LEA RCX,[0xd51b60]
00d514e0  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d514e8  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d514f0  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d514f8  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d51500  8b08                    MOV ECX,dword ptr [RAX]
00d51502  85c9                    TEST ECX,ECX
00d51504  7514                    JNZ 0x00d5151a
00d51506  488d9c2450010000        LEA RBX,[RSP + 0x150]
00d5150e  e86ddb72ff              CALL 0x0047f080
00d51513  488d35a68f1e00          LEA RSI,[0xf3a4c0]
00d5151a  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d51522  803900                  CMP byte ptr [RCX],0x0
00d51525  0f849a000000            JZ 0x00d515c5
00d5152b  488d05eead1f00          LEA RAX,[0xf4c320]
00d51532  e8490e6cff              CALL 0x00412380
00d51537  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d5153f  488d0d7a8f1e00          LEA RCX,[0xf3a4c0]
00d51546  488908                  MOV qword ptr [RAX],RCX
00d51549  488d15f02dda00          LEA RDX,[0x1af4340]
00d51550  48895008                MOV qword ptr [RAX + 0x8],RDX
00d51554  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d5155c  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d51560  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d51564  31c0                    XOR EAX,EAX
00d51566  4889d1                  MOV RCX,RDX
00d51569  e8928270ff              CALL 0x00459800
00d5156e  e8ade76bff              CALL 0x0040fd20
00d51573  488d0d468f1e00          LEA RCX,[0xf3a4c0]
00d5157a  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d51582  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d51586  833d5380540100          CMP dword ptr [0x022995e0],0x0
00d5158d  7410                    JZ 0x00d5159f
00d5158f  e82c2772ff              CALL 0x00473cc0
00d51594  498903                  MOV qword ptr [R11],RAX
00d51597  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d5159b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d5159f  48894218                MOV qword ptr [RDX + 0x18],RAX
00d515a3  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d515ab  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d515b3  4889d1                  MOV RCX,RDX
00d515b6  bf02000000              MOV EDI,0x2
00d515bb  4889fe                  MOV RSI,RDI
00d515be  6690                    NOP
00d515c0  e8dba8fcff              CALL 0x00d1bea0
00d515c5  4881c428030000          ADD RSP,0x328
00d515cc  5d                      POP RBP
00d515cd  c3                      RET
00d515ce  4883790800              CMP qword ptr [RCX + 0x8],0x0
00d515d3  0f8614050000            JBE 0x00d51aed
00d515d9  4883bc249002000000      CMP qword ptr [RSP + 0x290],0x0
00d515e2  0f86fb040000            JBE 0x00d51ae3
00d515e8  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d515f0  488b19                  MOV RBX,qword ptr [RCX]
00d515f3  488b7310                MOV RSI,qword ptr [RBX + 0x10]
00d515f7  488b5b18                MOV RBX,qword ptr [RBX + 0x18]
00d515fb  48897210                MOV qword ptr [RDX + 0x10],RSI
00d515ff  833dda7f540100          CMP dword ptr [0x022995e0],0x0
00d51606  7410                    JZ 0x00d51618
00d51608  e8b32672ff              CALL 0x00473cc0
00d5160d  49891b                  MOV qword ptr [R11],RBX
00d51610  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d51614  49897308                MOV qword ptr [R11 + 0x8],RSI
00d51618  48895a18                MOV qword ptr [RDX + 0x18],RBX
00d5161c  488b8188000000          MOV RAX,qword ptr [RCX + 0x88]
00d51623  4885c0                  TEST RAX,RAX
00d51626  7e3c                    JLE 0x00d51664
00d51628  e873e66bff              CALL 0x0040fca0
00d5162d  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d51635  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d5163c  488d1d93983a00          LEA RBX,[0x10faed6]
00d51643  488d3df68f1e00          LEA RDI,[0xf3a640]
00d5164a  4889c6                  MOV RSI,RAX
00d5164d  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d51655  b90d000000              MOV ECX,0xd
00d5165a  ffd2                    CALL RDX
00d5165c  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d51664  488b8190000000          MOV RAX,qword ptr [RCX + 0x90]
00d5166b  4885c0                  TEST RAX,RAX
00d5166e  7e3c                    JLE 0x00d516ac
00d51670  e82be66bff              CALL 0x0040fca0
00d51675  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d5167d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d51684  488d1d0edf3a00          LEA RBX,[0x10ff599]
00d5168b  488d3dae8f1e00          LEA RDI,[0xf3a640]
00d51692  4889c6                  MOV RSI,RAX
00d51695  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d5169d  b911000000              MOV ECX,0x11
00d516a2  ffd2                    CALL RDX
00d516a4  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d516ac  488b9188000000          MOV RDX,qword ptr [RCX + 0x88]
00d516b3  4885d2                  TEST RDX,RDX
00d516b6  7e4d                    JLE 0x00d51705
00d516b8  488b9990000000          MOV RBX,qword ptr [RCX + 0x90]
00d516bf  90                      NOP
00d516c0  4885db                  TEST RBX,RBX
00d516c3  7e40                    JLE 0x00d51705
00d516c5  488d041a                LEA RAX,[RDX + RBX*0x1]
00d516c9  e8d2e56bff              CALL 0x0040fca0
00d516ce  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d516d6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d516dd  488d1d8d863a00          LEA RBX,[0x10f9d71]
00d516e4  488d3d558f1e00          LEA RDI,[0xf3a640]
00d516eb  4889c6                  MOV RSI,RAX
00d516ee  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d516f6  b90c000000              MOV ECX,0xc
00d516fb  ffd2                    CALL RDX
00d516fd  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d51705  488b8198000000          MOV RAX,qword ptr [RCX + 0x98]
00d5170c  e88fe56bff              CALL 0x0040fca0
00d51711  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d51719  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00d51720  488d1d7c633b00          LEA RBX,[0x1107aa3]
00d51727  488d3d128f1e00          LEA RDI,[0xf3a640]
00d5172e  4889c6                  MOV RSI,RAX
00d51731  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d51739  4889ca                  MOV RDX,RCX
00d5173c  b917000000              MOV ECX,0x17
00d51741  ffd2                    CALL RDX
00d51743  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d51748  4883fa13                CMP RDX,0x13
00d5174c  7d04                    JGE 0x00d51752
00d5174e  31c0                    XOR EAX,EAX
00d51750  eb1e                    JMP 0x00d51770
00d51752  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d5175a  488d1ded073b00          LEA RBX,[0x1101f4e]
00d51761  b913000000              MOV ECX,0x13
00d51766  e815606bff              CALL 0x00407780
00d5176b  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d51770  84c0                    TEST AL,AL
00d51772  7407                    JZ 0x00d5177b
00d51774  b801000000              MOV EAX,0x1
00d51779  eb2f                    JMP 0x00d517aa
00d5177b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d51780  4883fa15                CMP RDX,0x15
00d51784  7d04                    JGE 0x00d5178a
00d51786  31c0                    XOR EAX,EAX
00d51788  eb20                    JMP 0x00d517aa
00d5178a  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d51792  488d1dd2323b00          LEA RBX,[0x1104a6b]
00d51799  b915000000              MOV ECX,0x15
00d5179e  6690                    NOP
00d517a0  e8db5f6bff              CALL 0x00407780
00d517a5  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d517aa  84c0                    TEST AL,AL
00d517ac  7407                    JZ 0x00d517b5
00d517ae  b801000000              MOV EAX,0x1
00d517b3  eb2b                    JMP 0x00d517e0
00d517b5  4883fa16                CMP RDX,0x16
00d517b9  7d04                    JGE 0x00d517bf
00d517bb  31c0                    XOR EAX,EAX
00d517bd  eb21                    JMP 0x00d517e0
00d517bf  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d517c7  488d1dc8443b00          LEA RBX,[0x1105c96]
00d517ce  b916000000              MOV ECX,0x16
00d517d3  e8a85f6bff              CALL 0x00407780
00d517d8  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d517dd  0f1f00                  NOP dword ptr [RAX]
00d517e0  84c0                    TEST AL,AL
00d517e2  7407                    JZ 0x00d517eb
00d517e4  b801000000              MOV EAX,0x1
00d517e9  eb28                    JMP 0x00d51813
00d517eb  4883fa13                CMP RDX,0x13
00d517ef  7d04                    JGE 0x00d517f5
00d517f1  31c0                    XOR EAX,EAX
00d517f3  eb1e                    JMP 0x00d51813
00d517f5  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d517fd  488d1df90f3b00          LEA RBX,[0x11027fd]
00d51804  b913000000              MOV ECX,0x13
00d51809  e8725f6bff              CALL 0x00407780
00d5180e  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d51813  84c0                    TEST AL,AL
00d51815  7407                    JZ 0x00d5181e
00d51817  b801000000              MOV EAX,0x1
00d5181c  eb27                    JMP 0x00d51845
00d5181e  6690                    NOP
00d51820  4883fa13                CMP RDX,0x13
00d51824  7d04                    JGE 0x00d5182a
00d51826  31c0                    XOR EAX,EAX
00d51828  eb1b                    JMP 0x00d51845
00d5182a  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d51832  488d1dd70f3b00          LEA RBX,[0x1102810]
00d51839  b913000000              MOV ECX,0x13
00d5183e  6690                    NOP
00d51840  e83b5f6bff              CALL 0x00407780
00d51845  84c0                    TEST AL,AL
00d51847  0f848d000000            JZ 0x00d518da
00d5184d  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d51855  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00d51859  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00d5185d  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00d51861  e83a9b7dff              CALL 0x0052b3a0
00d51866  84c0                    TEST AL,AL
00d51868  7470                    JZ 0x00d518da
00d5186a  488d052f603400          LEA RAX,[0x10978a0]
00d51871  e80a0b6cff              CALL 0x00412380
00d51876  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d5187e  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00d51886  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d5188a  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00d5188e  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00d51892  488d3d073e1c00          LEA RDI,[0xf156a0]
00d51899  4889c6                  MOV RSI,RAX
00d5189c  4889d0                  MOV RAX,RDX
00d5189f  90                      NOP
00d518a0  e85b9b7cff              CALL 0x0051b400
00d518a5  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d518ad  488b11                  MOV RDX,qword ptr [RCX]
00d518b0  4885d2                  TEST RDX,RDX
00d518b3  7425                    JZ 0x00d518da
00d518b5  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d518b9  4885f6                  TEST RSI,RSI
00d518bc  741c                    JZ 0x00d518da
00d518be  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d518c2  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d518ca  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00d518d2  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00d518da  488d05bf5f3400          LEA RAX,[0x10978a0]
00d518e1  488d9c2488020000        LEA RBX,[RSP + 0x288]
00d518e9  e8d2e16bff              CALL 0x0040fac0
00d518ee  4889c3                  MOV RBX,RAX
00d518f1  488d05a85f3400          LEA RAX,[0x10978a0]
00d518f8  e863037dff              CALL 0x00521c60
00d518fd  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d51905  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d5190a  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d5190f  488d05aa622000          LEA RAX,[0xf57bc0]
00d51916  e8650a6cff              CALL 0x00412380
00d5191b  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d51923  c7006d657373            MOV dword ptr [RAX],0x7373656d
00d51929  c7400373616765          MOV dword ptr [RAX + 0x3],0x65676173
00d51930  488d05e9463100          LEA RAX,[0x1066020]
00d51937  e8440a6cff              CALL 0x00412380
00d5193c  48c7405007000000        MOV qword ptr [RAX + 0x50],0x7
00d51944  48c7405807000000        MOV qword ptr [RAX + 0x58],0x7
00d5194c  833d8d7c540100          CMP dword ptr [0x022995e0],0x0
00d51953  750b                    JNZ 0x00d51960
00d51955  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d5195d  eb11                    JMP 0x00d51970
00d51960  e83b2372ff              CALL 0x00473ca0
00d51965  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d5196d  49890b                  MOV qword ptr [R11],RCX
00d51970  48894848                MOV qword ptr [RAX + 0x48],RCX
00d51974  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d51979  48894838                MOV qword ptr [RAX + 0x38],RCX
00d5197d  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d51982  48894840                MOV qword ptr [RAX + 0x40],RCX
00d51986  833d537c540100          CMP dword ptr [0x022995e0],0x0
00d5198d  750a                    JNZ 0x00d51999
00d5198f  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d51997  eb10                    JMP 0x00d519a9
00d51999  e8022372ff              CALL 0x00473ca0
00d5199e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d519a6  49890b                  MOV qword ptr [R11],RCX
00d519a9  48894830                MOV qword ptr [RAX + 0x30],RCX
00d519ad  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d519b5  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d519bd  488d9c24e8000000        LEA RBX,[RSP + 0xe8]
00d519c5  e8168b6bff              CALL 0x0040a4e0
00d519ca  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d519d3  488d0d46010000          LEA RCX,[0xd51b20]
00d519da  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d519e2  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00d519ea  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00d519f2  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d519fa  8b08                    MOV ECX,dword ptr [RAX]
00d519fc  0f1f4000                NOP dword ptr [RAX]
00d51a00  85c9                    TEST ECX,ECX
00d51a02  750d                    JNZ 0x00d51a11
00d51a04  488d9c2440010000        LEA RBX,[RSP + 0x140]
00d51a0c  e86fd672ff              CALL 0x0047f080
00d51a11  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00d51a19  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00d51a21  488b0588095101          MOV RAX,qword ptr [0x022623b0]
00d51a28  0f100d9104db00          MOVUPS XMM1,xmmword ptr [0x01b01ec0]
00d51a2f  0f118c2448020000        MOVUPS xmmword ptr [RSP + 0x248],XMM1
00d51a37  0f100d9204db00          MOVUPS XMM1,xmmword ptr [0x01b01ed0]
00d51a3e  0f118c2458020000        MOVUPS xmmword ptr [RSP + 0x258],XMM1
00d51a46  0f100d9304db00          MOVUPS XMM1,xmmword ptr [0x01b01ee0]
00d51a4d  0f118c2468020000        MOVUPS xmmword ptr [RSP + 0x268],XMM1
00d51a55  0f100d9404db00          MOVUPS XMM1,xmmword ptr [0x01b01ef0]
00d51a5c  0f118c2478020000        MOVUPS xmmword ptr [RSP + 0x278],XMM1
00d51a64  f20f100d0cf4d900        MOVSD XMM1,qword ptr [0x01af0e78]
00d51a6c  f20f118c2448020000      MOVSD qword ptr [RSP + 0x248],XMM1
00d51a75  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00d51a7d  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00d51a85  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00d51a8d  4c89842470020000        MOV qword ptr [RSP + 0x270],R8
00d51a95  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00d51a9d  4c898c2478020000        MOV qword ptr [RSP + 0x278],R9
00d51aa5  48c784248002000000000000  MOV qword ptr [RSP + 0x280],0x0
00d51ab1  f20f10842448020000      MOVSD XMM0,qword ptr [RSP + 0x248]
00d51aba  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d51ac2  488bbc2460020000        MOV RDI,qword ptr [RSP + 0x260]
00d51aca  488bb42468020000        MOV RSI,qword ptr [RSP + 0x268]
00d51ad2  4531d2                  XOR R10D,R10D
00d51ad5  e8667efaff              CALL 0x00cf9940
00d51ada  4881c428030000          ADD RSP,0x328
00d51ae1  5d                      POP RBP
00d51ae2  c3                      RET
00d51ae3  31c0                    XOR EAX,EAX
00d51ae5  4889c1                  MOV RCX,RAX
00d51ae8  e8732572ff              CALL 0x00474060
00d51aed  31c0                    XOR EAX,EAX
00d51aef  4889c1                  MOV RCX,RAX
00d51af2  e8692572ff              CALL 0x00474060
00d51af7  e8a49b6eff              CALL 0x0043b6a0
00d51afc  b806000000              MOV EAX,0x6
00d51b01  e81a2672ff              CALL 0x00474120
00d51b07  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d51b0c  e82f0272ff              CALL 0x00471d40
00d51b11  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d51b16  e985f0ffff              JMP 0x00d50ba0
