// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).request
// function_id: FUNC-0xd2ddc0
// entry: 0xd2ddc0  body_end(excl): 0xd2e593
// instructions: 394

00d2ddc0  4c8da42428ffffff        LEA R12,[RSP + -0xd8]
00d2ddc8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2ddcc  0f8686070000            JBE 0x00d2e558
00d2ddd2  55                      PUSH RBP
00d2ddd3  4889e5                  MOV RBP,RSP
00d2ddd6  4881ec50010000          SUB RSP,0x150
00d2dddd  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00d2dde5  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d2dded  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00d2ddf5  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00d2ddfd  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00d2de05  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d2de0d  488b5060                MOV RDX,qword ptr [RAX + 0x60]
00d2de11  4c8b98a0000000          MOV R11,qword ptr [RAX + 0xa0]
00d2de18  4c8ba0a8000000          MOV R12,qword ptr [RAX + 0xa8]
00d2de1f  4c8b4068                MOV R8,qword ptr [RAX + 0x68]
00d2de23  4c8b9098000000          MOV R10,qword ptr [RAX + 0x98]
00d2de2a  4c8d0d6f8cdc00          LEA R9,[0x1af6aa0]
00d2de31  488d057829dd00          LEA RAX,[0x1b007b0]
00d2de38  488d1d81af5601          LEA RBX,[0x2298dc0]
00d2de3f  4c89d9                  MOV RCX,R11
00d2de42  4c89e7                  MOV RDI,R12
00d2de45  4889d6                  MOV RSI,RDX
00d2de48  e8332ba7ff              CALL 0x007a0980
00d2de4d  4885db                  TEST RBX,RBX
00d2de50  0f85b8050000            JNZ 0x00d2e40e
00d2de56  90                      NOP
00d2de57  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2de5f  90                      NOP
00d2de60  4885c9                  TEST RCX,RCX
00d2de63  0f84db060000            JZ 0x00d2e544
00d2de69  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d2de6e  488d050bb33800          LEA RAX,[0x10b9180]
00d2de75  e806456eff              CALL 0x00412380
00d2de7a  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d2de7f  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d2de84  8406                    TEST byte ptr [RSI],AL
00d2de86  833d53b7560100          CMP dword ptr [0x022995e0],0x0
00d2de8d  7420                    JZ 0x00d2deaf
00d2de8f  4889c3                  MOV RBX,RAX
00d2de92  4889f1                  MOV RCX,RSI
00d2de95  488d05e4b23800          LEA RAX,[0x10b9180]
00d2de9c  0f1f4000                NOP dword ptr [RAX]
00d2dea0  e87bac6eff              CALL 0x00418b20
00d2dea5  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d2deaa  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d2deaf  488b0e                  MOV RCX,qword ptr [RSI]
00d2deb2  488908                  MOV qword ptr [RAX],RCX
00d2deb5  4883c608                ADD RSI,0x8
00d2deb9  488d7808                LEA RDI,[RAX + 0x8]
00d2debd  0f1f00                  NOP dword ptr [RAX]
00d2dec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2dec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2deca  e89f6774ff              CALL 0x0047466e
00d2decf  488b6d00                MOV RBP,qword ptr [RBP]
00d2ded3  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2dedb  488988e8000000          MOV qword ptr [RAX + 0xe8],RCX
00d2dee2  833df7b6560100          CMP dword ptr [0x022995e0],0x0
00d2dee9  750a                    JNZ 0x00d2def5
00d2deeb  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2def3  eb1b                    JMP 0x00d2df10
00d2def5  e8c65d74ff              CALL 0x00473cc0
00d2defa  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2df02  49890b                  MOV qword ptr [R11],RCX
00d2df05  488b90f0000000          MOV RDX,qword ptr [RAX + 0xf0]
00d2df0c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2df10  488988f0000000          MOV qword ptr [RAX + 0xf0],RCX
00d2df17  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d2df1f  90                      NOP
00d2df20  4885c9                  TEST RCX,RCX
00d2df23  0f840e010000            JZ 0x00d2e037
00d2df29  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d2df2d  4889c8                  MOV RAX,RCX
00d2df30  e8cb1486ff              CALL 0x0058f400
00d2df35  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d2df3a  90                      NOP
00d2df3b  4889c3                  MOV RBX,RAX
00d2df3e  488d0dad203c00          LEA RCX,[0x10efff2]
00d2df45  bf06000000              MOV EDI,0x6
00d2df4a  488d056fca3100          LEA RAX,[0x104a9c0]
00d2df51  e80a9f6eff              CALL 0x00417e60
00d2df56  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d2df5a  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d2df5e  48ffc3                  INC RBX
00d2df61  488b10                  MOV RDX,qword ptr [RAX]
00d2df64  4839d9                  CMP RCX,RBX
00d2df67  734c                    JNC 0x00d2dfb5
00d2df69  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d2df71  4889d0                  MOV RAX,RDX
00d2df74  bf01000000              MOV EDI,0x1
00d2df79  488d3540c52000          LEA RSI,[0xf3a4c0]
00d2df80  e85b7772ff              CALL 0x004556e0
00d2df85  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d2df8d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2df91  833d48b6560100          CMP dword ptr [0x022995e0],0x0
00d2df98  740f                    JZ 0x00d2dfa9
00d2df9a  e8215d74ff              CALL 0x00473cc0
00d2df9f  498903                  MOV qword ptr [R11],RAX
00d2dfa2  488b0a                  MOV RCX,qword ptr [RDX]
00d2dfa5  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2dfa9  488902                  MOV qword ptr [RDX],RAX
00d2dfac  4889c1                  MOV RCX,RAX
00d2dfaf  4889d0                  MOV RAX,RDX
00d2dfb2  4889ca                  MOV RDX,RCX
00d2dfb5  48895808                MOV qword ptr [RAX + 0x8],RBX
00d2dfb9  488d4bff                LEA RCX,[RBX + -0x1]
00d2dfbd  48c1e104                SHL RCX,0x4
00d2dfc1  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d2dfc9  48895c0a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RBX
00d2dfce  833d0bb6560100          CMP dword ptr [0x022995e0],0x0
00d2dfd5  750b                    JNZ 0x00d2dfe2
00d2dfd7  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d2dfdf  90                      NOP
00d2dfe0  eb18                    JMP 0x00d2dffa
00d2dfe2  e8d95c74ff              CALL 0x00473cc0
00d2dfe7  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d2dfef  49891b                  MOV qword ptr [R11],RBX
00d2dff2  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d2dff6  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2dffa  48891c0a                MOV qword ptr [RDX + RCX*0x1],RBX
00d2dffe  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d2e003  e8f80186ff              CALL 0x0058e200
00d2e008  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d2e00d  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d2e011  48895a68                MOV qword ptr [RDX + 0x68],RBX
00d2e015  833dc4b5560100          CMP dword ptr [0x022995e0],0x0
00d2e01c  7412                    JZ 0x00d2e030
00d2e01e  6690                    NOP
00d2e020  e89b5c74ff              CALL 0x00473cc0
00d2e025  498903                  MOV qword ptr [R11],RAX
00d2e028  488b7260                MOV RSI,qword ptr [RDX + 0x60]
00d2e02c  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2e030  48894260                MOV qword ptr [RDX + 0x60],RAX
00d2e034  4889c8                  MOV RAX,RCX
00d2e037  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d2e03b  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d2e043  90                      NOP
00d2e044  bb0d000000              MOV EBX,0xd
00d2e049  488d0571cc3c00          LEA RAX,[0x10facc1]
00d2e050  e8ab32a1ff              CALL 0x00741300
00d2e055  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2e05d  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2e062  488d0597f72100          LEA RAX,[0xf4d800]
00d2e069  e812436eff              CALL 0x00412380
00d2e06e  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d2e076  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d2e07e  488d0d22743c00          LEA RCX,[0x10f54a7]
00d2e085  488908                  MOV qword ptr [RAX],RCX
00d2e088  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d2e090  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2e098  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d2e09d  488d05bca83000          LEA RAX,[0x1038960]
00d2e0a4  e8b79d6eff              CALL 0x00417e60
00d2e0a9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2e0b1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2e0b9  833d20b5560100          CMP dword ptr [0x022995e0],0x0
00d2e0c0  750a                    JNZ 0x00d2e0cc
00d2e0c2  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d2e0ca  eb17                    JMP 0x00d2e0e3
00d2e0cc  e8ef5b74ff              CALL 0x00473cc0
00d2e0d1  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d2e0d9  49890b                  MOV qword ptr [R11],RCX
00d2e0dc  488b10                  MOV RDX,qword ptr [RAX]
00d2e0df  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2e0e3  488908                  MOV qword ptr [RAX],RCX
00d2e0e6  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d2e0eb  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d2e0ef  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00d2e0f7  90                      NOP
00d2e0f8  488d055b443c00          LEA RAX,[0x10f255a]
00d2e0ff  bb06000000              MOV EBX,0x6
00d2e104  e8f731a1ff              CALL 0x00741300
00d2e109  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2e111  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2e116  488d05e3f62100          LEA RAX,[0xf4d800]
00d2e11d  0f1f00                  NOP dword ptr [RAX]
00d2e120  e85b426eff              CALL 0x00412380
00d2e125  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d2e12d  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d2e135  488d0d90143d00          LEA RCX,[0x10ff5cc]
00d2e13c  488908                  MOV qword ptr [RAX],RCX
00d2e13f  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d2e147  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2e14f  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d2e154  488d0505a83000          LEA RAX,[0x1038960]
00d2e15b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2e160  e8fb9c6eff              CALL 0x00417e60
00d2e165  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2e16d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2e175  833d64b4560100          CMP dword ptr [0x022995e0],0x0
00d2e17c  750a                    JNZ 0x00d2e188
00d2e17e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2e186  eb17                    JMP 0x00d2e19f
00d2e188  e8335b74ff              CALL 0x00473cc0
00d2e18d  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d2e195  49890b                  MOV qword ptr [R11],RCX
00d2e198  488b10                  MOV RDX,qword ptr [RAX]
00d2e19b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2e19f  488908                  MOV qword ptr [RAX],RCX
00d2e1a2  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d2e1a7  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d2e1ab  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d2e1b3  90                      NOP
00d2e1b4  488d0583983c00          LEA RAX,[0x10f7a3e]
00d2e1bb  bb0a000000              MOV EBX,0xa
00d2e1c0  e83b31a1ff              CALL 0x00741300
00d2e1c5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2e1cd  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2e1d2  488d0527f62100          LEA RAX,[0xf4d800]
00d2e1d9  e8a2416eff              CALL 0x00412380
00d2e1de  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d2e1e6  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d2e1ee  488d0de9983c00          LEA RCX,[0x10f7ade]
00d2e1f5  488908                  MOV qword ptr [RAX],RCX
00d2e1f8  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d2e200  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2e208  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d2e20d  488d054ca73000          LEA RAX,[0x1038960]
00d2e214  e8479c6eff              CALL 0x00417e60
00d2e219  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2e221  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2e229  833db0b3560100          CMP dword ptr [0x022995e0],0x0
00d2e230  750e                    JNZ 0x00d2e240
00d2e232  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d2e23a  eb1b                    JMP 0x00d2e257
00d2e240  e87b5a74ff              CALL 0x00473cc0
00d2e245  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d2e24d  498913                  MOV qword ptr [R11],RDX
00d2e250  488b30                  MOV RSI,qword ptr [RAX]
00d2e253  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2e257  488910                  MOV qword ptr [RAX],RDX
00d2e25a  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d2e263  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d2e26b  488b7270                MOV RSI,qword ptr [RDX + 0x70]
00d2e26f  4885f6                  TEST RSI,RSI
00d2e272  7427                    JZ 0x00d2e29b
00d2e274  4c8d0553ab5601          LEA R8,[0x2298dce]
00d2e27b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2e280  4c39c6                  CMP RSI,R8
00d2e283  7416                    JZ 0x00d2e29b
00d2e285  4c8b4278                MOV R8,qword ptr [RDX + 0x78]
00d2e289  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00d2e291  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00d2e299  eb09                    JMP 0x00d2e2a4
00d2e29b  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d2e2a4  488d3535b11f00          LEA RSI,[0xf293e0]
00d2e2ab  4839b424e0000000        CMP qword ptr [RSP + 0xe0],RSI
00d2e2b3  7511                    JNZ 0x00d2e2c6
00d2e2b5  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00d2e2bd  4c8b06                  MOV R8,qword ptr [RSI]
00d2e2c0  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00d2e2c4  eb0b                    JMP 0x00d2e2d1
00d2e2c6  41b800000000            MOV R8D,0x0
00d2e2cc  be00000000              MOV ESI,0x0
00d2e2d1  0f85fe000000            JNZ 0x00d2e3d5
00d2e2d7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2e2e0  4d85c0                  TEST R8,R8
00d2e2e3  0f84ec000000            JZ 0x00d2e3d5
00d2e2e9  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d2e2ee  488b7a38                MOV RDI,qword ptr [RDX + 0x38]
00d2e2f2  4889bc2480000000        MOV qword ptr [RSP + 0x80],RDI
00d2e2fa  31c0                    XOR EAX,EAX
00d2e2fc  4c89c3                  MOV RBX,R8
00d2e2ff  4889f1                  MOV RCX,RSI
00d2e302  e8f9b472ff              CALL 0x00459800
00d2e307  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d2e30c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d2e311  90                      NOP
00d2e312  488d0559cc3c00          LEA RAX,[0x10faf72]
00d2e319  bb0d000000              MOV EBX,0xd
00d2e31e  6690                    NOP
00d2e320  e8db2fa1ff              CALL 0x00741300
00d2e325  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2e32d  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2e332  488d05c7f42100          LEA RAX,[0xf4d800]
00d2e339  e842406eff              CALL 0x00412380
00d2e33e  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d2e343  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2e347  833d92b2560100          CMP dword ptr [0x022995e0],0x0
00d2e34e  7507                    JNZ 0x00d2e357
00d2e350  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d2e355  eb0d                    JMP 0x00d2e364
00d2e357  e8445974ff              CALL 0x00473ca0
00d2e35c  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d2e361  498913                  MOV qword ptr [R11],RDX
00d2e364  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d2e36c  488910                  MOV qword ptr [RAX],RDX
00d2e36f  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d2e377  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2e37f  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d2e384  488d05d5a53000          LEA RAX,[0x1038960]
00d2e38b  e8d09a6eff              CALL 0x00417e60
00d2e390  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2e398  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2e3a0  833d39b2560100          CMP dword ptr [0x022995e0],0x0
00d2e3a7  750a                    JNZ 0x00d2e3b3
00d2e3a9  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2e3b1  eb17                    JMP 0x00d2e3ca
00d2e3b3  e8085974ff              CALL 0x00473cc0
00d2e3b8  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2e3c0  498913                  MOV qword ptr [R11],RDX
00d2e3c3  488b30                  MOV RSI,qword ptr [RAX]
00d2e3c6  49897308                MOV qword ptr [R11 + 0x8],RSI
00d2e3ca  488910                  MOV qword ptr [RAX],RDX
00d2e3cd  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d2e3d5  488b5a40                MOV RBX,qword ptr [RDX + 0x40]
00d2e3d9  488dbc24f0000000        LEA RDI,[RSP + 0xf0]
00d2e3e1  488d7fe0                LEA RDI,[RDI + -0x20]
00d2e3e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2e3ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2e3ef  e8975f74ff              CALL 0x0047438b
00d2e3f4  488b6d00                MOV RBP,qword ptr [RBP]
00d2e3f8  488d0561de2500          LEA RAX,[0xf8c260]
00d2e3ff  488d8c24f0000000        LEA RCX,[RSP + 0xf0]
00d2e407  e8b45d6eff              CALL 0x004141c0
00d2e40c  eb1b                    JMP 0x00d2e429
00d2e40e  31c0                    XOR EAX,EAX
00d2e410  4881c450010000          ADD RSP,0x150
00d2e417  5d                      POP RBP
00d2e418  c3                      RET
00d2e419  488908                  MOV qword ptr [RAX],RCX
00d2e41c  488d8424f0000000        LEA RAX,[RSP + 0xf0]
00d2e424  e837606eff              CALL 0x00414460
00d2e429  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d2e431  4885c9                  TEST RCX,RCX
00d2e434  0f84eb000000            JZ 0x00d2e525
00d2e43a  488b01                  MOV RAX,qword ptr [RCX]
00d2e43d  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00d2e441  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d2e449  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d2e44d  4889542448              MOV qword ptr [RSP + 0x48],RDX
00d2e452  488b09                  MOV RCX,qword ptr [RCX]
00d2e455  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d2e45a  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00d2e45f  488b7e38                MOV RDI,qword ptr [RSI + 0x38]
00d2e463  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00d2e46b  90                      NOP
00d2e46c  e88f2ea1ff              CALL 0x00741300
00d2e471  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2e479  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2e47e  488d057bf32100          LEA RAX,[0xf4d800]
00d2e485  e8f63e6eff              CALL 0x00412380
00d2e48a  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d2e48f  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2e493  833d46b1560100          CMP dword ptr [0x022995e0],0x0
00d2e49a  7507                    JNZ 0x00d2e4a3
00d2e49c  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d2e4a1  eb0d                    JMP 0x00d2e4b0
00d2e4a3  e8f85774ff              CALL 0x00473ca0
00d2e4a8  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d2e4ad  498913                  MOV qword ptr [R11],RDX
00d2e4b0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d2e4b8  488910                  MOV qword ptr [RAX],RDX
00d2e4bb  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d2e4c3  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d2e4cb  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00d2e4d0  488d0589a43000          LEA RAX,[0x1038960]
00d2e4d7  e884996eff              CALL 0x00417e60
00d2e4dc  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2e4e4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2e4ec  833dedb0560100          CMP dword ptr [0x022995e0],0x0
00d2e4f3  7510                    JNZ 0x00d2e505
00d2e4f5  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d2e4fd  0f1f00                  NOP dword ptr [RAX]
00d2e500  e914ffffff              JMP 0x00d2e419
00d2e505  e8b65774ff              CALL 0x00473cc0
00d2e50a  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00d2e512  49890b                  MOV qword ptr [R11],RCX
00d2e515  488b10                  MOV RDX,qword ptr [RAX]
00d2e518  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2e51c  0f1f4000                NOP dword ptr [RAX]
00d2e520  e9f4feffff              JMP 0x00d2e419
00d2e525  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d2e52d  488b4158                MOV RAX,qword ptr [RCX + 0x58]
00d2e531  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d2e536  e82534a3ff              CALL 0x00761960
00d2e53b  4881c450010000          ADD RSP,0x150
00d2e542  5d                      POP RBP
00d2e543  c3                      RET
00d2e544  488d0575bf2000          LEA RAX,[0xf3a4c0]
00d2e54b  488d1dce2fdc00          LEA RBX,[0x1af1520]
00d2e552  e869e670ff              CALL 0x0043cbc0
00d2e558  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2e55d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2e562  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2e567  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2e56c  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d2e571  e86a3874ff              CALL 0x00471de0
00d2e576  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2e57b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2e580  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2e585  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2e58a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d2e58f  e92cf8ffff              JMP 0x00d2ddc0
