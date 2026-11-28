// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew
// function_id: FUNC-0xe1ffe0
// entry: 0xe1ffe0  body_end(excl): 0xe219b0
// instructions: 1195

00e1ffe0  4c8da42480f9ffff        LEA R12,[RSP + -0x680]
00e1ffe8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1ffec  0f8679190000            JBE 0x00e2196b
00e1fff2  55                      PUSH RBP
00e1fff3  4889e5                  MOV RBP,RSP
00e1fff6  4881ecf8060000          SUB RSP,0x6f8
00e1fffd  48899c2410070000        MOV qword ptr [RSP + 0x710],RBX
00e20005  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00e2000d  48898c2418070000        MOV qword ptr [RSP + 0x718],RCX
00e20015  4889842408070000        MOV qword ptr [RSP + 0x708],RAX
00e2001d  4c89842430070000        MOV qword ptr [RSP + 0x730],R8
00e20025  4889b42428070000        MOV qword ptr [RSP + 0x728],RSI
00e2002d  4889bc2420070000        MOV qword ptr [RSP + 0x720],RDI
00e20035  4889f8                  MOV RAX,RDI
00e20038  4889f3                  MOV RBX,RSI
00e2003b  4c89c1                  MOV RCX,R8
00e2003e  6690                    NOP
00e20040  e8fbf8ffff              CALL 0x00e1f940
00e20045  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e2004d  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e20055  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e2005d  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e20065  488b842420070000        MOV RAX,qword ptr [RSP + 0x720]
00e2006d  488b9c2428070000        MOV RBX,qword ptr [RSP + 0x728]
00e20075  488b8c2430070000        MOV RCX,qword ptr [RSP + 0x730]
00e2007d  0f1f00                  NOP dword ptr [RAX]
00e20080  e85be5ffff              CALL 0x00e1e5e0
00e20085  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e2008d  4889bc24c0000000        MOV qword ptr [RSP + 0xc0],RDI
00e20095  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e2009d  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e200a5  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e200ad  488d3413                LEA RSI,[RBX + RDX*0x1]
00e200b1  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00e200b9  488d05609a1e00          LEA RAX,[0x1009b20]
00e200c0  e8bb225fff              CALL 0x00412380
00e200c5  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e200cd  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e200d5  e8860466ff              CALL 0x00480560
00e200da  488d053fd92700          LEA RAX,[0x109da20]
00e200e1  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e200e9  4889d9                  MOV RCX,RBX
00e200ec  e80f5563ff              CALL 0x00455600
00e200f1  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e200f9  488d05c0a31100          LEA RAX,[0xf3a4c0]
00e20100  e87b225fff              CALL 0x00412380
00e20105  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e2010d  48c740080c000000        MOV qword ptr [RAX + 0x8],0xc
00e20115  488d1585a22d00          LEA RDX,[0x10fa3a1]
00e2011c  488910                  MOV qword ptr [RAX],RDX
00e2011f  488d05daa31100          LEA RAX,[0xf3a500]
00e20126  e855225fff              CALL 0x00412380
00e2012b  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e20133  488d05c6a31100          LEA RAX,[0xf3a500]
00e2013a  e841225fff              CALL 0x00412380
00e2013f  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e20147  c60001                  MOV byte ptr [RAX],0x1
00e2014a  31c9                    XOR ECX,ECX
00e2014c  eb2a                    JMP 0x00e20178
00e2014e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e20152  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e2015a  48894810                MOV qword ptr [RAX + 0x10],RCX
00e2015e  6690                    NOP
00e20160  e8db8362ff              CALL 0x00448540
00e20165  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e2016d  48ffc1                  INC RCX
00e20170  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e20178  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e20180  4839d1                  CMP RCX,RDX
00e20183  0f8d1f020000            JGE 0x00e203a8
00e20189  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00e20191  488d0588042800          LEA RAX,[0x10a0620]
00e20198  e8e3215fff              CALL 0x00412380
00e2019d  488d0d7c180000          LEA RCX,[0xe21a20]
00e201a4  488908                  MOV qword ptr [RAX],RCX
00e201a7  833d3294470100          CMP dword ptr [0x022995e0],0x0
00e201ae  750a                    JNZ 0x00e201ba
00e201b0  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e201b8  eb10                    JMP 0x00e201ca
00e201ba  e8e13a65ff              CALL 0x00473ca0
00e201bf  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e201c7  498913                  MOV qword ptr [R11],RDX
00e201ca  48895008                MOV qword ptr [RAX + 0x8],RDX
00e201ce  488b9c24e8010000        MOV RBX,qword ptr [RSP + 0x1e8]
00e201d6  48895810                MOV qword ptr [RAX + 0x10],RBX
00e201da  833dff93470100          CMP dword ptr [0x022995e0],0x0
00e201e1  752a                    JNZ 0x00e2020d
00e201e3  488bb42418070000        MOV RSI,qword ptr [RSP + 0x718]
00e201eb  488bbc24f8010000        MOV RDI,qword ptr [RSP + 0x1f8]
00e201f3  4c8b842408070000        MOV R8,qword ptr [RSP + 0x708]
00e201fb  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00e20203  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e2020b  eb40                    JMP 0x00e2024d
00e2020d  e80e3b65ff              CALL 0x00473d20
00e20212  488bb42418070000        MOV RSI,qword ptr [RSP + 0x718]
00e2021a  498933                  MOV qword ptr [R11],RSI
00e2021d  488bbc24f8010000        MOV RDI,qword ptr [RSP + 0x1f8]
00e20225  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e20229  4c8b842408070000        MOV R8,qword ptr [RSP + 0x708]
00e20231  4d894310                MOV qword ptr [R11 + 0x10],R8
00e20235  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00e2023d  4d894b18                MOV qword ptr [R11 + 0x18],R9
00e20241  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e20249  4d895320                MOV qword ptr [R11 + 0x20],R10
00e2024d  48897018                MOV qword ptr [RAX + 0x18],RSI
00e20251  48897820                MOV qword ptr [RAX + 0x20],RDI
00e20255  4c894028                MOV qword ptr [RAX + 0x28],R8
00e20259  4c894830                MOV qword ptr [RAX + 0x30],R9
00e2025d  4c895038                MOV qword ptr [RAX + 0x38],R10
00e20261  4c8b9c2410010000        MOV R11,qword ptr [RSP + 0x110]
00e20269  4c895840                MOV qword ptr [RAX + 0x40],R11
00e2026d  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00e20275  4c896048                MOV qword ptr [RAX + 0x48],R12
00e20279  4c8bac24c0000000        MOV R13,qword ptr [RSP + 0xc0]
00e20281  4c896850                MOV qword ptr [RAX + 0x50],R13
00e20285  4c895860                MOV qword ptr [RAX + 0x60],R11
00e20289  4c8bbc2400010000        MOV R15,qword ptr [RSP + 0x100]
00e20291  4c897868                MOV qword ptr [RAX + 0x68],R15
00e20295  833d4493470100          CMP dword ptr [0x022995e0],0x0
00e2029c  7422                    JZ 0x00e202c0
00e2029e  6690                    NOP
00e202a0  e8fb3965ff              CALL 0x00473ca0
00e202a5  4c8bbc24a8010000        MOV R15,qword ptr [RSP + 0x1a8]
00e202ad  4d893b                  MOV qword ptr [R11],R15
00e202b0  4c8b9c2410010000        MOV R11,qword ptr [RSP + 0x110]
00e202b8  4c8bbc2400010000        MOV R15,qword ptr [RSP + 0x100]
00e202c0  4c8bbc24a8010000        MOV R15,qword ptr [RSP + 0x1a8]
00e202c8  4c897858                MOV qword ptr [RAX + 0x58],R15
00e202cc  4c8bbc2420010000        MOV R15,qword ptr [RSP + 0x120]
00e202d4  4c897878                MOV qword ptr [RAX + 0x78],R15
00e202d8  4c8bbc2428010000        MOV R15,qword ptr [RSP + 0x128]
00e202e0  4c89b880000000          MOV qword ptr [RAX + 0x80],R15
00e202e7  833df292470100          CMP dword ptr [0x022995e0],0x0
00e202ee  7420                    JZ 0x00e20310
00e202f0  e8ab3965ff              CALL 0x00473ca0
00e202f5  4c8bbc24b0010000        MOV R15,qword ptr [RSP + 0x1b0]
00e202fd  4d893b                  MOV qword ptr [R11],R15
00e20300  4c8b9c2410010000        MOV R11,qword ptr [RSP + 0x110]
00e20308  4c8bbc2428010000        MOV R15,qword ptr [RSP + 0x128]
00e20310  4c8bbc24b0010000        MOV R15,qword ptr [RSP + 0x1b0]
00e20318  4c897870                MOV qword ptr [RAX + 0x70],R15
00e2031c  4c8bbc2478010000        MOV R15,qword ptr [RSP + 0x178]
00e20324  4c89b890000000          MOV qword ptr [RAX + 0x90],R15
00e2032b  4c89b898000000          MOV qword ptr [RAX + 0x98],R15
00e20332  833da792470100          CMP dword ptr [0x022995e0],0x0
00e20339  7415                    JZ 0x00e20350
00e2033b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e20340  e85b3965ff              CALL 0x00473ca0
00e20345  4c8bac24e0010000        MOV R13,qword ptr [RSP + 0x1e0]
00e2034d  4d892b                  MOV qword ptr [R11],R13
00e20350  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e20358  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00e20360  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00e20367  488d05722f1e00          LEA RAX,[0x10032e0]
00e2036e  e80d205fff              CALL 0x00412380
00e20373  488d0d46160000          LEA RCX,[0xe219c0]
00e2037a  488908                  MOV qword ptr [RAX],RCX
00e2037d  833d5c92470100          CMP dword ptr [0x022995e0],0x0
00e20384  750d                    JNZ 0x00e20393
00e20386  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e2038e  e9bbfdffff              JMP 0x00e2014e
00e20393  e8083965ff              CALL 0x00473ca0
00e20398  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e203a0  498913                  MOV qword ptr [R11],RDX
00e203a3  e9a6fdffff              JMP 0x00e2014e
00e203a8  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00e203b0  e8eb0266ff              CALL 0x004806a0
00e203b5  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00e203bd  4889ca                  MOV RDX,RCX
00e203c0  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e203c8  31c0                    XOR EAX,EAX
00e203ca  31f6                    XOR ESI,ESI
00e203cc  48c7c7ffffffff          MOV RDI,-0x1
00e203d3  49c7c0ffffffff          MOV R8,-0x1
00e203da  49c7c1ffffffff          MOV R9,-0x1
00e203e1  49c7c2ffffffff          MOV R10,-0x1
00e203e8  4531db                  XOR R11D,R11D
00e203eb  49c7c4ffffffff          MOV R12,-0x1
00e203f2  4c8dac24b0000000        LEA R13,[RSP + 0xb0]
00e203fa  49c7c7ffffffff          MOV R15,-0x1
00e20401  48c7c7ffffffff          MOV RDI,-0x1
00e20408  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00e20410  eb20                    JMP 0x00e20432
00e20412  4881c1b0000000          ADD RCX,0xb0
00e20419  48ffc6                  INC RSI
00e2041c  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e20424  4889f0                  MOV RAX,RSI
00e20427  4889fe                  MOV RSI,RDI
00e2042a  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00e20432  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00e2043a  4c89ac24a0010000        MOV qword ptr [RSP + 0x1a0],R13
00e20442  4839d8                  CMP RAX,RBX
00e20445  0f8d42030000            JGE 0x00e2078d
00e2044b  4889bc2418010000        MOV qword ptr [RSP + 0x118],RDI
00e20453  488dbc2448060000        LEA RDI,[RSP + 0x648]
00e2045b  4889ce                  MOV RSI,RCX
00e2045e  6690                    NOP
00e20460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e20465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2046a  e8374265ff              CALL 0x004746a6
00e2046f  488b6d00                MOV RBP,qword ptr [RBP]
00e20473  4883bc247006000000      CMP qword ptr [RSP + 0x670],0x0
00e2047c  7420                    JZ 0x00e2049e
00e2047e  4889c6                  MOV RSI,RAX
00e20481  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e20489  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e20491  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00e20499  e974ffffff              JMP 0x00e20412
00e2049e  488bb42458060000        MOV RSI,qword ptr [RSP + 0x658]
00e204a6  488bbc2450060000        MOV RDI,qword ptr [RSP + 0x650]
00e204ae  4883fe06                CMP RSI,0x6
00e204b2  0f859e010000            JNZ 0x00e20656
00e204b8  813f72656a65            CMP dword ptr [RDI],0x656a6572
00e204be  6690                    NOP
00e204c0  0f8590010000            JNZ 0x00e20656
00e204c6  66817f046374            CMP word ptr [RDI + 0x4],0x7463
00e204cc  0f8584010000            JNZ 0x00e20656
00e204d2  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e204da  4c899c24f8000000        MOV qword ptr [RSP + 0xf8],R11
00e204e2  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e204ea  4c89a424b8000000        MOV qword ptr [RSP + 0xb8],R12
00e204f2  4c899424d0000000        MOV qword ptr [RSP + 0xd0],R10
00e204fa  4c898c2450010000        MOV qword ptr [RSP + 0x150],R9
00e20502  4c89842408010000        MOV qword ptr [RSP + 0x108],R8
00e2050a  488b8424a8060000        MOV RAX,qword ptr [RSP + 0x6a8]
00e20512  488b9c24b0060000        MOV RBX,qword ptr [RSP + 0x6b0]
00e2051a  488d0dffd8cc00          LEA RCX,[0x1aede20]
00e20521  bf01000000              MOV EDI,0x1
00e20526  31f6                    XOR ESI,ESI
00e20528  49c7c0ffffffff          MOV R8,-0x1
00e2052f  e80c126fff              CALL 0x00511740
00e20534  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e2053c  4c8d0c1a                LEA R9,[RDX + RBX*0x1]
00e20540  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e20548  4c39c9                  CMP RCX,R9
00e2054b  720a                    JC 0x00e20557
00e2054d  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00e20555  eb4c                    JMP 0x00e205a3
00e20557  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e2055f  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e20567  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e2056f  4889df                  MOV RDI,RBX
00e20572  488d35479f1100          LEA RSI,[0xf3a4c0]
00e20579  4c89cb                  MOV RBX,R9
00e2057c  0f1f4000                NOP dword ptr [RAX]
00e20580  e85b5163ff              CALL 0x004556e0
00e20585  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e2058d  4989d9                  MOV R9,RBX
00e20590  4889c6                  MOV RSI,RAX
00e20593  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e2059b  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e205a3  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e205ab  4c898c24f0000000        MOV qword ptr [RSP + 0xf0],R9
00e205b3  4889b424a0010000        MOV qword ptr [RSP + 0x1a0],RSI
00e205bb  4929d1                  SUB R9,RDX
00e205be  4989d2                  MOV R10,RDX
00e205c1  4829ca                  SUB RDX,RCX
00e205c4  49c1e204                SHL R10,0x4
00e205c8  48c1fa3f                SAR RDX,0x3f
00e205cc  4921d2                  AND R10,RDX
00e205cf  4a8d1416                LEA RDX,[RSI + R10*0x1]
00e205d3  4889c7                  MOV RDI,RAX
00e205d6  488d05e39e1100          LEA RAX,[0xf3a4c0]
00e205dd  4989da                  MOV R10,RBX
00e205e0  4889d3                  MOV RBX,RDX
00e205e3  4c89c9                  MOV RCX,R9
00e205e6  4c89d6                  MOV RSI,R10
00e205e9  e872865fff              CALL 0x00418c60
00e205ee  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e205f6  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e205fe  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e20606  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e2060e  4c8ba424b8000000        MOV R12,qword ptr [RSP + 0xb8]
00e20616  4c8b9424d0000000        MOV R10,qword ptr [RSP + 0xd0]
00e2061e  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e20626  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e2062e  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e20636  4c8b9c2468010000        MOV R11,qword ptr [RSP + 0x168]
00e2063e  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e20646  4c8bac24a0010000        MOV R13,qword ptr [RSP + 0x1a0]
00e2064e  4989f7                  MOV R15,RSI
00e20651  e9bcfdffff              JMP 0x00e20412
00e20656  4883fe0c                CMP RSI,0xc
00e2065a  7545                    JNZ 0x00e206a1
00e2065c  48ba77686974655f616e    MOV RDX,0x6e615f6574696877
00e20666  483917                  CMP qword ptr [RDI],RDX
00e20669  752e                    JNZ 0x00e20699
00e2066b  817f0873776572          CMP dword ptr [RDI + 0x8],0x72657773
00e20672  751b                    JNZ 0x00e2068f
00e20674  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e2067c  4889c6                  MOV RSI,RAX
00e2067f  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e20687  4989f4                  MOV R12,RSI
00e2068a  e9f1000000              JMP 0x00e20780
00e2068f  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20697  eb08                    JMP 0x00e206a1
00e20699  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e206a1  4883fe0a                CMP RSI,0xa
00e206a5  7544                    JNZ 0x00e206eb
00e206a7  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00e206b1  483917                  CMP qword ptr [RDI],RDX
00e206b4  752d                    JNZ 0x00e206e3
00e206b6  66817f08656c            CMP word ptr [RDI + 0x8],0x6c65
00e206bc  751b                    JNZ 0x00e206d9
00e206be  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e206c6  4889c6                  MOV RSI,RAX
00e206c9  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e206d1  4989f2                  MOV R10,RSI
00e206d4  e9a7000000              JMP 0x00e20780
00e206d9  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e206e1  eb08                    JMP 0x00e206eb
00e206e3  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e206eb  4883fe09                CMP RSI,0x9
00e206ef  7544                    JNZ 0x00e20735
00e206f1  48ba646174615f6d6173    MOV RDX,0x73616d5f61746164
00e206fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e20700  483917                  CMP qword ptr [RDI],RDX
00e20703  7528                    JNZ 0x00e2072d
00e20705  807f086b                CMP byte ptr [RDI + 0x8],0x6b
00e20709  7518                    JNZ 0x00e20723
00e2070b  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20713  4889c6                  MOV RSI,RAX
00e20716  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e2071e  4989f1                  MOV R9,RSI
00e20721  eb5d                    JMP 0x00e20780
00e20723  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e2072b  eb08                    JMP 0x00e20735
00e2072d  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20735  4883fe07                CMP RSI,0x7
00e20739  7527                    JNZ 0x00e20762
00e2073b  813f6f627365            CMP dword ptr [RDI],0x6573626f
00e20741  751f                    JNZ 0x00e20762
00e20743  66817f047276            CMP word ptr [RDI + 0x4],0x7672
00e20749  7517                    JNZ 0x00e20762
00e2074b  807f0665                CMP byte ptr [RDI + 0x6],0x65
00e2074f  7511                    JNZ 0x00e20762
00e20751  4889c6                  MOV RSI,RAX
00e20754  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e2075c  4989f0                  MOV R8,RSI
00e2075f  90                      NOP
00e20760  eb1e                    JMP 0x00e20780
00e20762  4883fe04                CMP RSI,0x4
00e20766  750d                    JNZ 0x00e20775
00e20768  813f6e6f6e65            CMP dword ptr [RDI],0x656e6f6e
00e2076e  7505                    JNZ 0x00e20775
00e20770  4889c6                  MOV RSI,RAX
00e20773  eb0b                    JMP 0x00e20780
00e20775  4889c6                  MOV RSI,RAX
00e20778  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e20780  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e20788  e985fcffff              JMP 0x00e20412
00e2078d  4c8b9c2448010000        MOV R11,qword ptr [RSP + 0x148]
00e20795  4983fbff                CMP R11,-0x1
00e20799  7407                    JZ 0x00e207a2
00e2079b  4c89df                  MOV RDI,R11
00e2079e  6690                    NOP
00e207a0  eb44                    JMP 0x00e207e6
00e207a2  4983ffff                CMP R15,-0x1
00e207a6  7405                    JZ 0x00e207ad
00e207a8  4c89ff                  MOV RDI,R15
00e207ab  eb39                    JMP 0x00e207e6
00e207ad  4983fcff                CMP R12,-0x1
00e207b1  7405                    JZ 0x00e207b8
00e207b3  4c89e7                  MOV RDI,R12
00e207b6  eb2e                    JMP 0x00e207e6
00e207b8  4983faff                CMP R10,-0x1
00e207bc  7405                    JZ 0x00e207c3
00e207be  4c89d7                  MOV RDI,R10
00e207c1  eb23                    JMP 0x00e207e6
00e207c3  4983f9ff                CMP R9,-0x1
00e207c7  7405                    JZ 0x00e207ce
00e207c9  4c89cf                  MOV RDI,R9
00e207cc  eb18                    JMP 0x00e207e6
00e207ce  4983f8ff                CMP R8,-0x1
00e207d2  7405                    JZ 0x00e207d9
00e207d4  4c89c7                  MOV RDI,R8
00e207d7  eb0d                    JMP 0x00e207e6
00e207d9  4883ffff                CMP RDI,-0x1
00e207dd  7507                    JNZ 0x00e207e6
00e207df  48c7c7ffffffff          MOV RDI,-0x1
00e207e6  4883ffff                CMP RDI,-0x1
00e207ea  0f844a050000            JZ 0x00e20d3a
00e207f0  4889bc2440010000        MOV qword ptr [RSP + 0x140],RDI
00e207f8  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e20800  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e20808  e8b36cefff              CALL 0x00d174c0
00e2080d  84c0                    TEST AL,AL
00e2080f  0f85ff010000            JNZ 0x00e20a14
00e20815  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e2081d  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e20825  4839c8                  CMP RAX,RCX
00e20828  0f8337110000            JNC 0x00e21965
00e2082e  4869c8b0000000          IMUL RCX,RAX,0xb0
00e20835  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e2083d  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20845  488b740a40              MOV RSI,qword ptr [RDX + RCX*0x1 + 0x40]
00e2084a  488b5c0a48              MOV RBX,qword ptr [RDX + RCX*0x1 + 0x48]
00e2084f  4889f0                  MOV RAX,RSI
00e20852  e8c9f45eff              CALL 0x0040fd20
00e20857  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e2085f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e20866  488d1dc1c52d00          LEA RBX,[0x10fce2e]
00e2086d  488d3d4c9c1100          LEA RDI,[0xf3a4c0]
00e20874  4889c6                  MOV RSI,RAX
00e20877  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e2087f  b90f000000              MOV ECX,0xf
00e20884  ffd2                    CALL RDX
00e20886  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e2088e  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20896  488b440a50              MOV RAX,qword ptr [RDX + RCX*0x1 + 0x50]
00e2089b  488b5c0a58              MOV RBX,qword ptr [RDX + RCX*0x1 + 0x58]
00e208a0  e87bf45eff              CALL 0x0040fd20
00e208a5  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e208ad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e208b4  488d1d3d2c2e00          LEA RBX,[0x11034f8]
00e208bb  488d3dfe9b1100          LEA RDI,[0xf3a4c0]
00e208c2  4889c6                  MOV RSI,RAX
00e208c5  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e208cd  b914000000              MOV ECX,0x14
00e208d2  ffd2                    CALL RDX
00e208d4  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e208dc  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e208e4  488b440a60              MOV RAX,qword ptr [RDX + RCX*0x1 + 0x60]
00e208e9  488b5c0a68              MOV RBX,qword ptr [RDX + RCX*0x1 + 0x68]
00e208ee  e82df45eff              CALL 0x0040fd20
00e208f3  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e208fb  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e20902  488d1d34c52d00          LEA RBX,[0x10fce3d]
00e20909  488d3db09b1100          LEA RDI,[0xf3a4c0]
00e20910  4889c6                  MOV RSI,RAX
00e20913  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e2091b  b90f000000              MOV ECX,0xf
00e20920  ffd2                    CALL RDX
00e20922  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e2092a  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20932  488b440a70              MOV RAX,qword ptr [RDX + RCX*0x1 + 0x70]
00e20937  488b5c0a78              MOV RBX,qword ptr [RDX + RCX*0x1 + 0x78]
00e2093c  0f1f4000                NOP dword ptr [RAX]
00e20940  e8dbf35eff              CALL 0x0040fd20
00e20945  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e2094d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e20954  488d1d22b42d00          LEA RBX,[0x10fbd7d]
00e2095b  488d3d5e9b1100          LEA RDI,[0xf3a4c0]
00e20962  4889c6                  MOV RSI,RAX
00e20965  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e2096d  b90e000000              MOV ECX,0xe
00e20972  ffd2                    CALL RDX
00e20974  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e2097c  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20984  488b840a80000000        MOV RAX,qword ptr [RDX + RCX*0x1 + 0x80]
00e2098c  488b9c0a88000000        MOV RBX,qword ptr [RDX + RCX*0x1 + 0x88]
00e20994  e887f35eff              CALL 0x0040fd20
00e20999  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e209a1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e209a8  488d1dc8eb2d00          LEA RBX,[0x10ff577]
00e209af  488d3d0a9b1100          LEA RDI,[0xf3a4c0]
00e209b6  4889c6                  MOV RSI,RAX
00e209b9  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e209c1  b911000000              MOV ECX,0x11
00e209c6  ffd2                    CALL RDX
00e209c8  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e209d0  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e209d8  488b840a90000000        MOV RAX,qword ptr [RDX + RCX*0x1 + 0x90]
00e209e0  e8bbf25eff              CALL 0x0040fca0
00e209e5  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e209ed  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e209f4  488d1dc1bd2e00          LEA RBX,[0x110c7bc]
00e209fb  488d3d3e9c1100          LEA RDI,[0xf3a640]
00e20a02  4889c6                  MOV RSI,RAX
00e20a05  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e20a0d  b91b000000              MOV ECX,0x1b
00e20a12  ffd2                    CALL RDX
00e20a14  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e20a1c  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e20a24  4839c8                  CMP RAX,RCX
00e20a27  0f83330f0000            JNC 0x00e21960
00e20a2d  4869d0b0000000          IMUL RDX,RAX,0xb0
00e20a34  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e20a3c  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20a44  4d8b5c1210              MOV R11,qword ptr [R10 + RDX*0x1 + 0x10]
00e20a49  4d8b641208              MOV R12,qword ptr [R10 + RDX*0x1 + 0x8]
00e20a4e  4983fb0a                CMP R11,0xa
00e20a52  7521                    JNZ 0x00e20a75
00e20a54  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e20a5e  6690                    NOP
00e20a60  4d392c24                CMP qword ptr [R12],R13
00e20a64  751a                    JNZ 0x00e20a80
00e20a66  6641817c2408656c        CMP word ptr [R12 + 0x8],0x6c65
00e20a6e  7510                    JNZ 0x00e20a80
00e20a70  e987000000              JMP 0x00e20afc
00e20a75  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e20a7f  90                      NOP
00e20a80  4983fb06                CMP R11,0x6
00e20a84  751a                    JNZ 0x00e20aa0
00e20a86  41813c2472656a65        CMP dword ptr [R12],0x656a6572
00e20a8e  7510                    JNZ 0x00e20aa0
00e20a90  6641817c24046374        CMP word ptr [R12 + 0x4],0x7463
00e20a98  7462                    JZ 0x00e20afc
00e20a9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e20aa0  4983fb09                CMP R11,0x9
00e20aa4  751c                    JNZ 0x00e20ac2
00e20aa6  49bf646174615f6d6173    MOV R15,0x73616d5f61746164
00e20ab0  4d393c24                CMP qword ptr [R12],R15
00e20ab4  7516                    JNZ 0x00e20acc
00e20ab6  41807c24086b            CMP byte ptr [R12 + 0x8],0x6b
00e20abc  750e                    JNZ 0x00e20acc
00e20abe  6690                    NOP
00e20ac0  eb3a                    JMP 0x00e20afc
00e20ac2  49bf646174615f6d6173    MOV R15,0x73616d5f61746164
00e20acc  4983fb07                CMP R11,0x7
00e20ad0  0f859f000000            JNZ 0x00e20b75
00e20ad6  41813c246f627365        CMP dword ptr [R12],0x6573626f
00e20ade  6690                    NOP
00e20ae0  0f858f000000            JNZ 0x00e20b75
00e20ae6  6641817c24047276        CMP word ptr [R12 + 0x4],0x7672
00e20aee  0f8581000000            JNZ 0x00e20b75
00e20af4  41807c240665            CMP byte ptr [R12 + 0x6],0x65
00e20afa  7579                    JNZ 0x00e20b75
00e20afc  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e20b04  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e20b0c  e8af69efff              CALL 0x00d174c0
00e20b11  84c0                    TEST AL,AL
00e20b13  7534                    JNZ 0x00e20b49
00e20b15  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e20b1d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e20b24  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e20b2c  488d1dbda32d00          LEA RBX,[0x10faef0]
00e20b33  b90d000000              MOV ECX,0xd
00e20b38  488d3d81991100          LEA RDI,[0xf3a4c0]
00e20b3f  488d35ea34cd00          LEA RSI,[0x1af4030]
00e20b46  41ffd0                  CALL R8
00e20b49  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e20b51  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e20b59  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20b61  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e20b6b  49bf646174615f6d6173    MOV R15,0x73616d5f61746164
00e20b75  4d8b5c1210              MOV R11,qword ptr [R10 + RDX*0x1 + 0x10]
00e20b7a  4d8b641208              MOV R12,qword ptr [R10 + RDX*0x1 + 0x8]
00e20b7f  90                      NOP
00e20b80  4983fb0a                CMP R11,0xa
00e20b84  0f85d1010000            JNZ 0x00e20d5b
00e20b8a  4d392c24                CMP qword ptr [R12],R13
00e20b8e  0f85c7010000            JNZ 0x00e20d5b
00e20b94  6641817c2408656c        CMP word ptr [R12 + 0x8],0x6c65
00e20b9c  0f1f4000                NOP dword ptr [RAX]
00e20ba0  0f85b5010000            JNZ 0x00e20d5b
00e20ba6  4c8b9c2408020000        MOV R11,qword ptr [RSP + 0x208]
00e20bae  41803b00                CMP byte ptr [R11],0x0
00e20bb2  7512                    JNZ 0x00e20bc6
00e20bb4  4c8b9c2400020000        MOV R11,qword ptr [RSP + 0x200]
00e20bbc  41803b00                CMP byte ptr [R11],0x0
00e20bc0  0f855d010000            JNZ 0x00e20d23
00e20bc6  4c8b9c24f8010000        MOV R11,qword ptr [RSP + 0x1f8]
00e20bce  4d8b6308                MOV R12,qword ptr [R11 + 0x8]
00e20bd2  4d8b1b                  MOV R11,qword ptr [R11]
00e20bd5  4983fc06                CMP R12,0x6
00e20bd9  0f85a6000000            JNZ 0x00e20c85
00e20bdf  41813b72656a65          CMP dword ptr [R11],0x656a6572
00e20be6  0f8599000000            JNZ 0x00e20c85
00e20bec  6641817b046374          CMP word ptr [R11 + 0x4],0x7463
00e20bf3  0f858c000000            JNZ 0x00e20c85
00e20bf9  49c744121006000000      MOV qword ptr [R10 + RDX*0x1 + 0x10],0x6
00e20c02  833dd789470100          CMP dword ptr [0x022995e0],0x0
00e20c09  740d                    JZ 0x00e20c18
00e20c0b  498b441208              MOV RAX,qword ptr [R10 + RDX*0x1 + 0x8]
00e20c10  e88b3065ff              CALL 0x00473ca0
00e20c15  498903                  MOV qword ptr [R11],RAX
00e20c18  488d05491d2d00          LEA RAX,[0x10f2968]
00e20c1f  4989441208              MOV qword ptr [R10 + RDX*0x1 + 0x8],RAX
00e20c24  e8176af2ff              CALL 0x00d47640
00e20c29  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e20c31  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e20c39  48895c0a20              MOV qword ptr [RDX + RCX*0x1 + 0x20],RBX
00e20c3e  833d9b89470100          CMP dword ptr [0x022995e0],0x0
00e20c45  7411                    JZ 0x00e20c58
00e20c47  e8743065ff              CALL 0x00473cc0
00e20c4c  498903                  MOV qword ptr [R11],RAX
00e20c4f  4c8b540a18              MOV R10,qword ptr [RDX + RCX*0x1 + 0x18]
00e20c54  4d895308                MOV qword ptr [R11 + 0x8],R10
00e20c58  4889440a18              MOV qword ptr [RDX + RCX*0x1 + 0x18],RAX
00e20c5d  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e20c65  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e20c6d  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20c75  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e20c7f  90                      NOP
00e20c80  e99e000000              JMP 0x00e20d23
00e20c85  4983fc0c                CMP R12,0xc
00e20c89  754b                    JNZ 0x00e20cd6
00e20c8b  49bf6e6f726d616c5f6d    MOV R15,0x6d5f6c616d726f6e
00e20c95  4d393b                  CMP qword ptr [R11],R15
00e20c98  753c                    JNZ 0x00e20cd6
00e20c9a  41817b086f64656c        CMP dword ptr [R11 + 0x8],0x6c65646f
00e20ca2  7532                    JNZ 0x00e20cd6
00e20ca4  49c744121004000000      MOV qword ptr [R10 + RDX*0x1 + 0x10],0x4
00e20cad  833d2c89470100          CMP dword ptr [0x022995e0],0x0
00e20cb4  7412                    JZ 0x00e20cc8
00e20cb6  4d8b5c1208              MOV R11,qword ptr [R10 + RDX*0x1 + 0x8]
00e20cbb  4c89d8                  MOV RAX,R11
00e20cbe  6690                    NOP
00e20cc0  e8db2f65ff              CALL 0x00473ca0
00e20cc5  498903                  MOV qword ptr [R11],RAX
00e20cc8  4c8d1d90992c00          LEA R11,[0x10ea65f]
00e20ccf  4d895c1208              MOV qword ptr [R10 + RDX*0x1 + 0x8],R11
00e20cd4  eb4d                    JMP 0x00e20d23
00e20cd6  4983fc07                CMP R12,0x7
00e20cda  7547                    JNZ 0x00e20d23
00e20cdc  41813b6f627365          CMP dword ptr [R11],0x6573626f
00e20ce3  753e                    JNZ 0x00e20d23
00e20ce5  6641817b047276          CMP word ptr [R11 + 0x4],0x7672
00e20cec  7535                    JNZ 0x00e20d23
00e20cee  41807b0665              CMP byte ptr [R11 + 0x6],0x65
00e20cf3  752e                    JNZ 0x00e20d23
00e20cf5  49c744121007000000      MOV qword ptr [R10 + RDX*0x1 + 0x10],0x7
00e20cfe  833ddb88470100          CMP dword ptr [0x022995e0],0x0
00e20d05  7410                    JZ 0x00e20d17
00e20d07  4d8b5c1208              MOV R11,qword ptr [R10 + RDX*0x1 + 0x8]
00e20d0c  4c89d8                  MOV RAX,R11
00e20d0f  e88c2f65ff              CALL 0x00473ca0
00e20d14  498903                  MOV qword ptr [R11],RAX
00e20d17  4c8d1d28352d00          LEA R11,[0x10f4246]
00e20d1e  4d895c1208              MOV qword ptr [R10 + RDX*0x1 + 0x8],R11
00e20d23  4c8b9c2420070000        MOV R11,qword ptr [RSP + 0x720]
00e20d2b  4c8ba42428070000        MOV R12,qword ptr [RSP + 0x728]
00e20d33  31c0                    XOR EAX,EAX
00e20d35  e9c6090000              JMP 0x00e21700
00e20d3a  488d051e992c00          LEA RAX,[0x10ea65f]
00e20d41  bb04000000              MOV EBX,0x4
00e20d46  31c9                    XOR ECX,ECX
00e20d48  31ff                    XOR EDI,EDI
00e20d4a  31f6                    XOR ESI,ESI
00e20d4c  4989c8                  MOV R8,RCX
00e20d4f  4989f9                  MOV R9,RDI
00e20d52  4881c4f8060000          ADD RSP,0x6f8
00e20d59  5d                      POP RBP
00e20d5a  c3                      RET
00e20d5b  4d8b5c1210              MOV R11,qword ptr [R10 + RDX*0x1 + 0x10]
00e20d60  4d8b641208              MOV R12,qword ptr [R10 + RDX*0x1 + 0x8]
00e20d65  4983fb0a                CMP R11,0xa
00e20d69  0f85b8010000            JNZ 0x00e20f27
00e20d6f  4d392c24                CMP qword ptr [R12],R13
00e20d73  0f85ae010000            JNZ 0x00e20f27
00e20d79  6641817c2408656c        CMP word ptr [R12 + 0x8],0x6c65
00e20d81  0f85a0010000            JNZ 0x00e20f27
00e20d87  450fb61c12              MOVZX R11D,byte ptr [R10 + RDX*0x1]
00e20d8c  4584db                  TEST R11B,R11B
00e20d8f  0f8492010000            JZ 0x00e20f27
00e20d95  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e20d9d  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e20da5  e8369eefff              CALL 0x00d1abe0
00e20daa  440f11bc2480040000      MOVUPS xmmword ptr [RSP + 0x480],XMM15
00e20db3  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e20dbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e20dc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e20dc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e20dca  e8b33565ff              CALL 0x00474382
00e20dcf  488b6d00                MOV RBP,qword ptr [RBP]
00e20dd3  488b8c2408070000        MOV RCX,qword ptr [RSP + 0x708]
00e20ddb  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e20ddf  488bb180000000          MOV RSI,qword ptr [RCX + 0x80]
00e20de6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e20dea  4889c7                  MOV RDI,RAX
00e20ded  4889f0                  MOV RAX,RSI
00e20df0  4889de                  MOV RSI,RBX
00e20df3  488b9c24e8010000        MOV RBX,qword ptr [RSP + 0x1e8]
00e20dfb  488b8c2418070000        MOV RCX,qword ptr [RSP + 0x718]
00e20e03  ffd2                    CALL RDX
00e20e05  488b0c24                MOV RCX,qword ptr [RSP]
00e20e09  48898c2480040000        MOV qword ptr [RSP + 0x480],RCX
00e20e11  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e20e19  488d742408              LEA RSI,[RSP + 0x8]
00e20e1e  6690                    NOP
00e20e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e20e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e20e2a  e8a13865ff              CALL 0x004746d0
00e20e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e20e33  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00e20e3b  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e20e43  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e20e4b  488db42488040000        LEA RSI,[RSP + 0x488]
00e20e53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e20e5c  0f1f4000                NOP dword ptr [RAX]
00e20e60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e20e65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e20e6a  e8613865ff              CALL 0x004746d0
00e20e6f  488b6d00                MOV RBP,qword ptr [RBP]
00e20e73  4885c0                  TEST RAX,RAX
00e20e76  7415                    JZ 0x00e20e8d
00e20e78  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e20e80  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20e88  e988000000              JMP 0x00e20f15
00e20e8d  80bc245904000000        CMP byte ptr [RSP + 0x459],0x0
00e20e95  746e                    JZ 0x00e20f05
00e20e97  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e20e9f  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20ea7  49c744121006000000      MOV qword ptr [R10 + RDX*0x1 + 0x10],0x6
00e20eb0  833d2987470100          CMP dword ptr [0x022995e0],0x0
00e20eb7  7410                    JZ 0x00e20ec9
00e20eb9  4d8b5c1208              MOV R11,qword ptr [R10 + RDX*0x1 + 0x8]
00e20ebe  4c89d8                  MOV RAX,R11
00e20ec1  e8da2d65ff              CALL 0x00473ca0
00e20ec6  498903                  MOV qword ptr [R11],RAX
00e20ec9  4c8d1d981a2d00          LEA R11,[0x10f2968]
00e20ed0  4d895c1208              MOV qword ptr [R10 + RDX*0x1 + 0x8],R11
00e20ed5  49c744122030000000      MOV qword ptr [R10 + RDX*0x1 + 0x20],0x30
00e20ede  833dfb86470100          CMP dword ptr [0x022995e0],0x0
00e20ee5  7410                    JZ 0x00e20ef7
00e20ee7  4d8b5c1218              MOV R11,qword ptr [R10 + RDX*0x1 + 0x18]
00e20eec  4c89d8                  MOV RAX,R11
00e20eef  e8ac2d65ff              CALL 0x00473ca0
00e20ef4  498903                  MOV qword ptr [R11],RAX
00e20ef7  4c8d1d87723000          LEA R11,[0x1128185]
00e20efe  4d895c1218              MOV qword ptr [R10 + RDX*0x1 + 0x18],R11
00e20f03  eb10                    JMP 0x00e20f15
00e20f05  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e20f0d  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e20f15  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e20f1d  49bf646174615f6d6173    MOV R15,0x73616d5f61746164
00e20f27  4d8b5c1210              MOV R11,qword ptr [R10 + RDX*0x1 + 0x10]
00e20f2c  4d8b641208              MOV R12,qword ptr [R10 + RDX*0x1 + 0x8]
00e20f31  4983fb09                CMP R11,0x9
00e20f35  7535                    JNZ 0x00e20f6c
00e20f37  4d393c24                CMP qword ptr [R12],R15
00e20f3b  752f                    JNZ 0x00e20f6c
00e20f3d  41807c24086b            CMP byte ptr [R12 + 0x8],0x6b
00e20f43  7527                    JNZ 0x00e20f6c
00e20f45  e8961e5fff              CALL 0x00412de0
00e20f4a  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e20f52  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00e20f5a  4889ca                  MOV RDX,RCX
00e20f5d  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e20f65  31f6                    XOR ESI,ESI
00e20f67  e9f6050000              JMP 0x00e21562
00e20f6c  4d8b5c1210              MOV R11,qword ptr [R10 + RDX*0x1 + 0x10]
00e20f71  4d8b641208              MOV R12,qword ptr [R10 + RDX*0x1 + 0x8]
00e20f76  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e20f7f  90                      NOP
00e20f80  4983fb06                CMP R11,0x6
00e20f84  0f85f1000000            JNZ 0x00e2107b
00e20f8a  41813c2472656a65        CMP dword ptr [R12],0x656a6572
00e20f92  0f85e3000000            JNZ 0x00e2107b
00e20f98  6641817c24046374        CMP word ptr [R12 + 0x4],0x7463
00e20fa0  0f85d5000000            JNZ 0x00e2107b
00e20fa6  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e20fae  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e20fb6  e8656aefff              CALL 0x00d17a20
00e20fbb  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e20fc3  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e20fcb  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e20fd3  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e20fdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e20fe0  e87b6cefff              CALL 0x00d17c60
00e20fe5  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e20fed  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e20ff5  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e20ffe  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00e21007  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00e21010  488dbc2408050000        LEA RDI,[RSP + 0x508]
00e21018  488d7fd0                LEA RDI,[RDI + -0x30]
00e2101c  0f1f4000                NOP dword ptr [RAX]
00e21020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2102a  e84a3365ff              CALL 0x00474379
00e2102f  488b6d00                MOV RBP,qword ptr [RBP]
00e21033  488d8c2408050000        LEA RCX,[RSP + 0x508]
00e2103b  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e21043  e8b89563ff              CALL 0x0045a600
00e21048  8984247c020000          MOV dword ptr [RSP + 0x27c],EAX
00e2104f  488d056a941100          LEA RAX,[0xf3a4c0]
00e21056  31db                    XOR EBX,EBX
00e21058  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e21060  e89b4563ff              CALL 0x00455600
00e21065  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e2106d  31d2                    XOR EDX,EDX
00e2106f  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e21077  31f6                    XOR ESI,ESI
00e21079  eb4c                    JMP 0x00e210c7
00e2107b  498b5c1210              MOV RBX,qword ptr [R10 + RDX*0x1 + 0x10]
00e21080  498b441208              MOV RAX,qword ptr [R10 + RDX*0x1 + 0x8]
00e21085  498b4c1218              MOV RCX,qword ptr [R10 + RDX*0x1 + 0x18]
00e2108a  498b7c1220              MOV RDI,qword ptr [R10 + RDX*0x1 + 0x20]
00e2108f  498b741228              MOV RSI,qword ptr [R10 + RDX*0x1 + 0x28]
00e21094  4d8b441230              MOV R8,qword ptr [R10 + RDX*0x1 + 0x30]
00e21099  4d8b4c1238              MOV R9,qword ptr [R10 + RDX*0x1 + 0x38]
00e2109e  4881c4f8060000          ADD RSP,0x6f8
00e210a5  5d                      POP RBP
00e210a6  c3                      RET
00e210a7  4c8b8424d0010000        MOV R8,qword ptr [RSP + 0x1d0]
00e210af  4983c010                ADD R8,0x10
00e210b3  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e210bb  48ffc2                  INC RDX
00e210be  4889de                  MOV RSI,RBX
00e210c1  4889cb                  MOV RBX,RCX
00e210c4  4c89c1                  MOV RCX,R8
00e210c7  4c8b8424f0000000        MOV R8,qword ptr [RSP + 0xf0]
00e210cf  4c39c2                  CMP RDX,R8
00e210d2  0f8d21010000            JGE 0x00e211f9
00e210d8  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e210e0  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e210e8  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00e210f0  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e210f8  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e21100  488b11                  MOV RDX,qword ptr [RCX]
00e21103  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e2110b  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e2110f  4889bc24d8000000        MOV qword ptr [RSP + 0xd8],RDI
00e21117  488d0542d81600          LEA RAX,[0xf8e960]
00e2111e  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e21126  4889d1                  MOV RCX,RDX
00e21129  e852695fff              CALL 0x00417a80
00e2112e  84db                    TEST BL,BL
00e21130  741d                    JZ 0x00e2114f
00e21132  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e2113a  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e21142  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e2114a  e958ffffff              JMP 0x00e210a7
00e2114f  488d050ad81600          LEA RAX,[0xf8e960]
00e21156  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e2115e  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e21166  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e2116e  e8ed6c5fff              CALL 0x00417e60
00e21173  8400                    TEST byte ptr [RAX],AL
00e21175  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e2117d  48ffc3                  INC RBX
00e21180  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e21188  4839d9                  CMP RCX,RBX
00e2118b  720a                    JC 0x00e21197
00e2118d  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e21195  eb19                    JMP 0x00e211b0
00e21197  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e2119f  bf01000000              MOV EDI,0x1
00e211a4  488d3515931100          LEA RSI,[0xf3a4c0]
00e211ab  e8304563ff              CALL 0x004556e0
00e211b0  488d53ff                LEA RDX,[RBX + -0x1]
00e211b4  48c1e204                SHL RDX,0x4
00e211b8  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00e211c0  4c89441008              MOV qword ptr [RAX + RDX*0x1 + 0x8],R8
00e211c5  833d1484470100          CMP dword ptr [0x022995e0],0x0
00e211cc  750a                    JNZ 0x00e211d8
00e211ce  4c8b842490010000        MOV R8,qword ptr [RSP + 0x190]
00e211d6  eb18                    JMP 0x00e211f0
00e211d8  e8e32a65ff              CALL 0x00473cc0
00e211dd  4c8b842490010000        MOV R8,qword ptr [RSP + 0x190]
00e211e5  4d8903                  MOV qword ptr [R11],R8
00e211e8  4c8b0c10                MOV R9,qword ptr [RAX + RDX*0x1]
00e211ec  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e211f0  4c890410                MOV qword ptr [RAX + RDX*0x1],R8
00e211f4  e9aefeffff              JMP 0x00e210a7
00e211f9  488dbc24a0020000        LEA RDI,[RSP + 0x2a0]
00e21201  4889f1                  MOV RCX,RSI
00e21204  488d352d50ce00          LEA RSI,[0x1b06238]
00e2120b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21210  488d6c24f0              LEA RBP,[RSP + -0x10]
00e21215  e8d23465ff              CALL 0x004746ec
00e2121a  488b6d00                MOV RBP,qword ptr [RBP]
00e2121e  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e21226  48899424a0020000        MOV qword ptr [RSP + 0x2a0],RDX
00e2122e  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e21236  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e2123e  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e21246  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00e2124e  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e21256  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00e2125e  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e21266  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e2126e  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e21276  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e2127e  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00e21286  4d8b8c1098000000        MOV R9,qword ptr [R8 + RDX*0x1 + 0x98]
00e2128e  4d8b9410a0000000        MOV R10,qword ptr [R8 + RDX*0x1 + 0xa0]
00e21296  4d8b9c10a8000000        MOV R11,qword ptr [R8 + RDX*0x1 + 0xa8]
00e2129e  4c898c24e8020000        MOV qword ptr [RSP + 0x2e8],R9
00e212a6  4c899424f0020000        MOV qword ptr [RSP + 0x2f0],R10
00e212ae  4c899c24f8020000        MOV qword ptr [RSP + 0x2f8],R11
00e212b6  4c8b8c2408070000        MOV R9,qword ptr [RSP + 0x708]
00e212be  4d8b91f8000000          MOV R10,qword ptr [R9 + 0xf8]
00e212c5  498b8100010000          MOV RAX,qword ptr [R9 + 0x100]
00e212cc  4d8b5220                MOV R10,qword ptr [R10 + 0x20]
00e212d0  4889e7                  MOV RDI,RSP
00e212d3  488db424a0020000        LEA RSI,[RSP + 0x2a0]
00e212db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e212e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e212e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e212ea  e8fd3365ff              CALL 0x004746ec
00e212ef  488b6d00                MOV RBP,qword ptr [RBP]
00e212f3  488b9c24e8010000        MOV RBX,qword ptr [RSP + 0x1e8]
00e212fb  488b8c2418070000        MOV RCX,qword ptr [RSP + 0x718]
00e21303  41ffd2                  CALL R10
00e21306  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e2130e  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e21316  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e2131e  4889bc2458020000        MOV qword ptr [RSP + 0x258],RDI
00e21326  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e2132e  4c89842468020000        MOV qword ptr [RSP + 0x268],R8
00e21336  0f10842440020000        MOVUPS XMM0,xmmword ptr [RSP + 0x240]
00e2133e  0f11842410020000        MOVUPS xmmword ptr [RSP + 0x210],XMM0
00e21346  0f10842450020000        MOVUPS XMM0,xmmword ptr [RSP + 0x250]
00e2134e  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e21356  0f10842460020000        MOVUPS XMM0,xmmword ptr [RSP + 0x260]
00e2135e  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e21366  4d85c9                  TEST R9,R9
00e21369  755e                    JNZ 0x00e213c9
00e2136b  4883bc241002000000      CMP qword ptr [RSP + 0x210],0x0
00e21374  7553                    JNZ 0x00e213c9
00e21376  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e2137e  6690                    NOP
00e21380  4885d2                  TEST RDX,RDX
00e21383  7444                    JZ 0x00e213c9
00e21385  4c8b942430020000        MOV R10,qword ptr [RSP + 0x230]
00e2138d  4c8b9c2470010000        MOV R11,qword ptr [RSP + 0x170]
00e21395  4c8ba424e0010000        MOV R12,qword ptr [RSP + 0x1e0]
00e2139d  4b89541c20              MOV qword ptr [R12 + R11*0x1 + 0x20],RDX
00e213a2  833d3782470100          CMP dword ptr [0x022995e0],0x0
00e213a9  7417                    JZ 0x00e213c2
00e213ab  4c89d8                  MOV RAX,R11
00e213ae  e80d2965ff              CALL 0x00473cc0
00e213b3  4d8913                  MOV qword ptr [R11],R10
00e213b6  498b540418              MOV RDX,qword ptr [R12 + RAX*0x1 + 0x18]
00e213bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e213bf  4989c3                  MOV R11,RAX
00e213c2  4f89541c18              MOV qword ptr [R12 + R11*0x1 + 0x18],R10
00e213c7  eb10                    JMP 0x00e213d9
00e213c9  4c8b9c2470010000        MOV R11,qword ptr [RSP + 0x170]
00e213d1  4c8ba424e0010000        MOV R12,qword ptr [RSP + 0x1e0]
00e213d9  430fb6141c              MOVZX EDX,byte ptr [R12 + R11*0x1]
00e213de  6690                    NOP
00e213e0  84d2                    TEST DL,DL
00e213e2  0f8464010000            JZ 0x00e2154c
00e213e8  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e213f0  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e213f8  e8e397efff              CALL 0x00d1abe0
00e213fd  440f11bc2480040000      MOVUPS xmmword ptr [RSP + 0x480],XMM15
00e21406  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e2140e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e21417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e21420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2142a  e8532f65ff              CALL 0x00474382
00e2142f  488b6d00                MOV RBP,qword ptr [RBP]
00e21433  488b8c2408070000        MOV RCX,qword ptr [RSP + 0x708]
00e2143b  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e2143f  488b8980000000          MOV RCX,qword ptr [RCX + 0x80]
00e21446  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e2144a  4889c7                  MOV RDI,RAX
00e2144d  4889de                  MOV RSI,RBX
00e21450  4889c8                  MOV RAX,RCX
00e21453  488b9c24e8010000        MOV RBX,qword ptr [RSP + 0x1e8]
00e2145b  488b8c2418070000        MOV RCX,qword ptr [RSP + 0x718]
00e21463  ffd2                    CALL RDX
00e21465  488b0c24                MOV RCX,qword ptr [RSP]
00e21469  48898c2480040000        MOV qword ptr [RSP + 0x480],RCX
00e21471  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e21479  488d742408              LEA RSI,[RSP + 0x8]
00e2147e  6690                    NOP
00e21480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2148a  e8413265ff              CALL 0x004746d0
00e2148f  488b6d00                MOV RBP,qword ptr [RBP]
00e21493  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00e2149b  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e214a3  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e214ab  488db42488040000        LEA RSI,[RSP + 0x488]
00e214b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e214bc  0f1f4000                NOP dword ptr [RAX]
00e214c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e214c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e214ca  e8013265ff              CALL 0x004746d0
00e214cf  488b6d00                MOV RBP,qword ptr [RBP]
00e214d3  4885c0                  TEST RAX,RAX
00e214d6  7412                    JZ 0x00e214ea
00e214d8  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e214e0  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e214e8  eb5c                    JMP 0x00e21546
00e214ea  80bc24d103000000        CMP byte ptr [RSP + 0x3d1],0x0
00e214f2  7442                    JZ 0x00e21536
00e214f4  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e214fc  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e21504  49c744122030000000      MOV qword ptr [R10 + RDX*0x1 + 0x20],0x30
00e2150d  833dcc80470100          CMP dword ptr [0x022995e0],0x0
00e21514  7412                    JZ 0x00e21528
00e21516  4d8b5c1218              MOV R11,qword ptr [R10 + RDX*0x1 + 0x18]
00e2151b  4c89d8                  MOV RAX,R11
00e2151e  6690                    NOP
00e21520  e87b2765ff              CALL 0x00473ca0
00e21525  498903                  MOV qword ptr [R11],RAX
00e21528  4c8d1d566c3000          LEA R11,[0x1128185]
00e2152f  4d895c1218              MOV qword ptr [R10 + RDX*0x1 + 0x18],R11
00e21534  eb10                    JMP 0x00e21546
00e21536  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e2153e  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e21546  4989d3                  MOV R11,RDX
00e21549  4d89d4                  MOV R12,R10
00e2154c  4c89da                  MOV RDX,R11
00e2154f  4d89e2                  MOV R10,R12
00e21552  e924fbffff              JMP 0x00e2107b
00e21557  4881c1b0000000          ADD RCX,0xb0
00e2155e  498d7001                LEA RSI,[R8 + 0x1]
00e21562  4839de                  CMP RSI,RBX
00e21565  0f8d29010000            JGE 0x00e21694
00e2156b  488dbc2498050000        LEA RDI,[RSP + 0x598]
00e21573  4989f0                  MOV R8,RSI
00e21576  4889ce                  MOV RSI,RCX
00e21579  0f1f8000000000          NOP dword ptr [RAX]
00e21580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21585  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2158a  e8173165ff              CALL 0x004746a6
00e2158f  488b6d00                MOV RBP,qword ptr [RBP]
00e21593  4883bc24a805000009      CMP qword ptr [RSP + 0x5a8],0x9
00e2159c  0f1f4000                NOP dword ptr [RAX]
00e215a0  0f85df000000            JNZ 0x00e21685
00e215a6  4c8b8c24a0050000        MOV R9,qword ptr [RSP + 0x5a0]
00e215ae  49ba646174615f6d6173    MOV R10,0x73616d5f61746164
00e215b8  4d3911                  CMP qword ptr [R9],R10
00e215bb  759a                    JNZ 0x00e21557
00e215bd  418079086b              CMP byte ptr [R9 + 0x8],0x6b
00e215c2  7593                    JNZ 0x00e21557
00e215c4  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e215cc  4c89842468010000        MOV qword ptr [RSP + 0x168],R8
00e215d4  488b8c24d8050000        MOV RCX,qword ptr [RSP + 0x5d8]
00e215dc  488bbc24e0050000        MOV RDI,qword ptr [RSP + 0x5e0]
00e215e4  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00e215ec  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e215f4  488bb424e8050000        MOV RSI,qword ptr [RSP + 0x5e8]
00e215fc  4889b424c8010000        MOV qword ptr [RSP + 0x1c8],RSI
00e21604  4889c3                  MOV RBX,RAX
00e21607  488d0552ac1600          LEA RAX,[0xf8c260]
00e2160e  e84d685fff              CALL 0x00417e60
00e21613  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e2161b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e2161f  833dba7f470100          CMP dword ptr [0x022995e0],0x0
00e21626  750a                    JNZ 0x00e21632
00e21628  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e21630  eb17                    JMP 0x00e21649
00e21632  e8892665ff              CALL 0x00473cc0
00e21637  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e2163f  498913                  MOV qword ptr [R11],RDX
00e21642  4c8b00                  MOV R8,qword ptr [RAX]
00e21645  4d894308                MOV qword ptr [R11 + 0x8],R8
00e21649  488910                  MOV qword ptr [RAX],RDX
00e2164c  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e21654  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e2165c  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e21664  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e2166c  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e21674  49ba646174615f6d6173    MOV R10,0x73616d5f61746164
00e2167e  6690                    NOP
00e21680  e9d2feffff              JMP 0x00e21557
00e21685  49ba646174615f6d6173    MOV R10,0x73616d5f61746164
00e2168f  e9c3feffff              JMP 0x00e21557
00e21694  4889c3                  MOV RBX,RAX
00e21697  488d05c2ab1600          LEA RAX,[0xf8c260]
00e2169e  6690                    NOP
00e216a0  e8bb0570ff              CALL 0x00521c60
00e216a5  4889d9                  MOV RCX,RBX
00e216a8  4889c3                  MOV RBX,RAX
00e216ab  31c0                    XOR EAX,EAX
00e216ad  e84e8163ff              CALL 0x00459800
00e216b2  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e216ba  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e216c2  48895c0a20              MOV qword ptr [RDX + RCX*0x1 + 0x20],RBX
00e216c7  833d127f470100          CMP dword ptr [0x022995e0],0x0
00e216ce  7411                    JZ 0x00e216e1
00e216d0  e8eb2565ff              CALL 0x00473cc0
00e216d5  498903                  MOV qword ptr [R11],RAX
00e216d8  4c8b540a18              MOV R10,qword ptr [RDX + RCX*0x1 + 0x18]
00e216dd  4d895308                MOV qword ptr [R11 + 0x8],R10
00e216e1  4889440a18              MOV qword ptr [RDX + RCX*0x1 + 0x18],RAX
00e216e6  4889ca                  MOV RDX,RCX
00e216e9  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e216f1  e976f8ffff              JMP 0x00e20f6c
00e216f6  4983c370                ADD R11,0x70
00e216fa  48ffc0                  INC RAX
00e216fd  0f1f00                  NOP dword ptr [RAX]
00e21700  4939c4                  CMP R12,RAX
00e21703  0f8e7d000000            JLE 0x00e21786
00e21709  488dbc2400030000        LEA RDI,[RSP + 0x300]
00e21711  4c89de                  MOV RSI,R11
00e21714  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2171d  0f1f00                  NOP dword ptr [RAX]
00e21720  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21725  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2172a  e8af2f65ff              CALL 0x004746de
00e2172f  488b6d00                MOV RBP,qword ptr [RBP]
00e21733  4c8d3da6881000          LEA R15,[0xf29fe0]
00e2173a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e21740  4c39bc2410030000        CMP qword ptr [RSP + 0x310],R15
00e21748  7511                    JNZ 0x00e2175b
00e2174a  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e21752  488b33                  MOV RSI,qword ptr [RBX]
00e21755  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00e21759  eb0a                    JMP 0x00e21765
00e2175b  bb00000000              MOV EBX,0x0
00e21760  be00000000              MOV ESI,0x0
00e21765  758f                    JNZ 0x00e216f6
00e21767  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e2176f  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e21777  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e2177f  31ff                    XOR EDI,EDI
00e21781  e902010000              JMP 0x00e21888
00e21786  0f8e86000000            JLE 0x00e21812
00e2178c  49c744121006000000      MOV qword ptr [R10 + RDX*0x1 + 0x10],0x6
00e21795  833d447e470100          CMP dword ptr [0x022995e0],0x0
00e2179c  740d                    JZ 0x00e217ab
00e2179e  498b441208              MOV RAX,qword ptr [R10 + RDX*0x1 + 0x8]
00e217a3  e8f82465ff              CALL 0x00473ca0
00e217a8  498903                  MOV qword ptr [R11],RAX
00e217ab  488d05b6112d00          LEA RAX,[0x10f2968]
00e217b2  4989441208              MOV qword ptr [R10 + RDX*0x1 + 0x8],RAX
00e217b7  e8845ef2ff              CALL 0x00d47640
00e217bc  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e217c4  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e217cc  48895c0a20              MOV qword ptr [RDX + RCX*0x1 + 0x20],RBX
00e217d1  833d087e470100          CMP dword ptr [0x022995e0],0x0
00e217d8  7411                    JZ 0x00e217eb
00e217da  e8e12465ff              CALL 0x00473cc0
00e217df  498903                  MOV qword ptr [R11],RAX
00e217e2  4c8b540a18              MOV R10,qword ptr [RDX + RCX*0x1 + 0x18]
00e217e7  4d895308                MOV qword ptr [R11 + 0x8],R10
00e217eb  4889440a18              MOV qword ptr [RDX + RCX*0x1 + 0x18],RAX
00e217f0  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e217f8  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e21800  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e21808  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e21812  49bf646174615f6d6173    MOV R15,0x73616d5f61746164
00e2181c  0f1f4000                NOP dword ptr [RAX]
00e21820  e936f5ffff              JMP 0x00e20d5b
00e21825  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e2182d  4883c010                ADD RAX,0x10
00e21831  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00e21839  48ffc7                  INC RDI
00e2183c  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e21844  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e2184c  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e21854  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e2185c  4c8b9c24d0010000        MOV R11,qword ptr [RSP + 0x1d0]
00e21864  4c8ba42428070000        MOV R12,qword ptr [RSP + 0x728]
00e2186c  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e21876  4c8d3d63871000          LEA R15,[0xf29fe0]
00e2187d  4889c6                  MOV RSI,RAX
00e21880  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e21888  4839df                  CMP RDI,RBX
00e2188b  0f8d65feffff            JGE 0x00e216f6
00e21891  4c8b06                  MOV R8,qword ptr [RSI]
00e21894  4c8d0d65af1600          LEA R9,[0xf8c800]
00e2189b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e218a0  4d39c8                  CMP R8,R9
00e218a3  0f85a1000000            JNZ 0x00e2194a
00e218a9  4889b424b8010000        MOV qword ptr [RSP + 0x1b8],RSI
00e218b1  4889bc2460010000        MOV qword ptr [RSP + 0x160],RDI
00e218b9  488b5e08                MOV RBX,qword ptr [RSI + 0x8]
00e218bd  4c89c8                  MOV RAX,R9
00e218c0  488d0d7c8c2c00          LEA RCX,[0x10ea543]
00e218c7  bf04000000              MOV EDI,0x4
00e218cc  e8ef5d5fff              CALL 0x004176c0
00e218d1  488b10                  MOV RDX,qword ptr [RAX]
00e218d4  488d35e58b1100          LEA RSI,[0xf3a4c0]
00e218db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e218e0  4839f2                  CMP RDX,RSI
00e218e3  0f853cffffff            JNZ 0x00e21825
00e218e9  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e218ed  4889d0                  MOV RAX,RDX
00e218f0  488d0d2900cd00          LEA RCX,[0x1af1920]
00e218f7  e8c46f5eff              CALL 0x004088c0
00e218fc  0f1f4000                NOP dword ptr [RAX]
00e21900  84c0                    TEST AL,AL
00e21902  750c                    JNZ 0x00e21910
00e21904  488d35b58b1100          LEA RSI,[0xf3a4c0]
00e2190b  e915ffffff              JMP 0x00e21825
00e21910  4c8b9c2428070000        MOV R11,qword ptr [RSP + 0x728]
00e21918  4c8ba42468010000        MOV R12,qword ptr [RSP + 0x168]
00e21920  4d39e3                  CMP R11,R12
00e21923  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e2192b  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e21933  4c8b9424e0010000        MOV R10,qword ptr [RSP + 0x1e0]
00e2193b  49bd736166655f6d6f64    MOV R13,0x646f6d5f65666173
00e21945  e93cfeffff              JMP 0x00e21786
00e2194a  4c89c0                  MOV RAX,R8
00e2194d  4c89cb                  MOV RBX,R9
00e21950  488d0dc9311500          LEA RCX,[0xf74b20]
00e21957  e8e4df5eff              CALL 0x0040f940
00e21960  e8fb2665ff              CALL 0x00474060
00e21965  e8f62665ff              CALL 0x00474060
00e2196b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e21970  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e21975  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e2197a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e2197f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e21984  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e21989  e8520465ff              CALL 0x00471de0
00e2198e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e21993  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e21998  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e2199d  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e219a2  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e219a7  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e219ac  e92fe6ffff              JMP 0x00e1ffe0
