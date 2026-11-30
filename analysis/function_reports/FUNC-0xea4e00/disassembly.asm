// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router::app/internal/router.NewHTTPServer
// function_id: FUNC-0xea4e00
// entry: 0xea4e00  body_end(excl): 0xea540e
// instructions: 291

00ea4e00  4c8da42408fcffff        LEA R12,[RSP + -0x3f8]
00ea4e08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea4e0c  0f86e7050000            JBE 0x00ea53f9
00ea4e12  55                      PUSH RBP
00ea4e13  4889e5                  MOV RBP,RSP
00ea4e16  4881ec70040000          SUB RSP,0x470
00ea4e1d  0f1f00                  NOP dword ptr [RAX]
00ea4e20  4885c0                  TEST RAX,RAX
00ea4e23  7561                    JNZ 0x00ea4e86
00ea4e25  e8f633bbff              CALL 0x00a58220
00ea4e2a  4889442468              MOV qword ptr [RSP + 0x68],RAX
00ea4e2f  488d054a0d1600          LEA RAX,[0x1005b80]
00ea4e36  e845d556ff              CALL 0x00412380
00ea4e3b  48c740080f000000        MOV qword ptr [RAX + 0x8],0xf
00ea4e43  488d0d507d2500          LEA RCX,[0x10fcb9a]
00ea4e4a  488908                  MOV qword ptr [RAX],RCX
00ea4e4d  833d8c473f0100          CMP dword ptr [0x022995e0],0x0
00ea4e54  750a                    JNZ 0x00ea4e60
00ea4e56  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00ea4e5b  eb10                    JMP 0x00ea4e6d
00ea4e60  e83bee5cff              CALL 0x00473ca0
00ea4e65  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00ea4e6a  498913                  MOV qword ptr [R11],RDX
00ea4e6d  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea4e71  488d1da816c500          LEA RBX,[0x1af6520]
00ea4e78  4889c1                  MOV RCX,RAX
00ea4e7b  31c0                    XOR EAX,EAX
00ea4e7d  4881c470040000          ADD RSP,0x470
00ea4e84  5d                      POP RBP
00ea4e85  c3                      RET
00ea4e86  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00ea4e8e  488d058b071c00          LEA RAX,[0x1065620]
00ea4e95  e8e6d456ff              CALL 0x00412380
00ea4e9a  833d3f473f0100          CMP dword ptr [0x022995e0],0x0
00ea4ea1  750a                    JNZ 0x00ea4ead
00ea4ea3  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00ea4eab  eb10                    JMP 0x00ea4ebd
00ea4ead  e8eeed5cff              CALL 0x00473ca0
00ea4eb2  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00ea4eba  49890b                  MOV qword ptr [R11],RCX
00ea4ebd  4889442438              MOV qword ptr [RSP + 0x38],RAX
00ea4ec2  48894810                MOV qword ptr [RAX + 0x10],RCX
00ea4ec6  e815df56ff              CALL 0x00412de0
00ea4ecb  4889442460              MOV qword ptr [RSP + 0x60],RAX
00ea4ed0  488d05c9081f00          LEA RAX,[0x10957a0]
00ea4ed7  e8a4d456ff              CALL 0x00412380
00ea4edc  48c7401000040000        MOV qword ptr [RAX + 0x10],0x400
00ea4ee4  c6401a00                MOV byte ptr [RAX + 0x1a],0x0
00ea4ee8  c6401b01                MOV byte ptr [RAX + 0x1b],0x1
00ea4eec  833ded463f0100          CMP dword ptr [0x022995e0],0x0
00ea4ef3  750b                    JNZ 0x00ea4f00
00ea4ef5  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00ea4efa  eb11                    JMP 0x00ea4f0d
00ea4f00  e89bed5cff              CALL 0x00473ca0
00ea4f05  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00ea4f0a  49890b                  MOV qword ptr [R11],RCX
00ea4f0d  4889442430              MOV qword ptr [RSP + 0x30],RAX
00ea4f12  48894830                MOV qword ptr [RAX + 0x30],RCX
00ea4f16  e8c5de56ff              CALL 0x00412de0
00ea4f1b  833dbe463f0100          CMP dword ptr [0x022995e0],0x0
00ea4f22  750c                    JNZ 0x00ea4f30
00ea4f24  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea4f29  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea4f2e  eb25                    JMP 0x00ea4f55
00ea4f30  e8cbed5cff              CALL 0x00473d00
00ea4f35  498903                  MOV qword ptr [R11],RAX
00ea4f38  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea4f3d  488b11                  MOV RDX,qword ptr [RCX]
00ea4f40  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea4f44  49894b10                MOV qword ptr [R11 + 0x10],RCX
00ea4f48  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea4f4d  488b5a48                MOV RBX,qword ptr [RDX + 0x48]
00ea4f51  49895b18                MOV qword ptr [R11 + 0x18],RBX
00ea4f55  488901                  MOV qword ptr [RCX],RAX
00ea4f58  48894a48                MOV qword ptr [RDX + 0x48],RCX
00ea4f5c  c6411a01                MOV byte ptr [RCX + 0x1a],0x1
00ea4f60  488b4248                MOV RAX,qword ptr [RDX + 0x48]
00ea4f64  c6401901                MOV byte ptr [RAX + 0x19],0x1
00ea4f68  488b4248                MOV RAX,qword ptr [RDX + 0x48]
00ea4f6c  c6401b00                MOV byte ptr [RAX + 0x1b],0x0
00ea4f70  e8eb8cbbff              CALL 0x00a5dc60
00ea4f75  4885c9                  TEST RCX,RCX
00ea4f78  0f843a010000            JZ 0x00ea50b8
00ea4f7e  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00ea4f83  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea4f88  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00ea4f91  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00ea4f9a  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00ea4fa3  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00ea4fac  488d1525612400          LEA RDX,[0x10eb0d8]
00ea4fb3  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00ea4fbb  48c784248800000005000000  MOV qword ptr [RSP + 0x88],0x5
00ea4fc7  c68424900000001a        MOV byte ptr [RSP + 0x90],0x1a
00ea4fcf  7404                    JZ 0x00ea4fd5
00ea4fd1  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00ea4fd5  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00ea4fdd  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00ea4fe5  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00ea4fed  0f118424c0000000        MOVUPS xmmword ptr [RSP + 0xc0],XMM0
00ea4ff5  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00ea4ffd  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00ea5005  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00ea500d  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00ea5015  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00ea501d  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00ea5025  488d05346c0a00          LEA RAX,[0xf4bc60]
00ea502c  e84fd356ff              CALL 0x00412380
00ea5031  833da8453f0100          CMP dword ptr [0x022995e0],0x0
00ea5038  7421                    JZ 0x00ea505b
00ea503a  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea503f  4889c3                  MOV RBX,RAX
00ea5042  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00ea504a  488d05cf861c00          LEA RAX,[0x106d720]
00ea5051  e8ca3a57ff              CALL 0x00418b20
00ea5056  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00ea505b  0f108424c0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xc0]
00ea5063  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00ea5066  0f108424d0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xd0]
00ea506e  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00ea5072  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00ea507a  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00ea507e  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00ea5086  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00ea508a  488d1d465b2500          LEA RBX,[0x10fabd7]
00ea5091  b90d000000              MOV ECX,0xd
00ea5096  4889c7                  MOV RDI,RAX
00ea5099  be01000000              MOV ESI,0x1
00ea509e  4989f0                  MOV R8,RSI
00ea50a1  488b842480040000        MOV RAX,qword ptr [RSP + 0x480]
00ea50a9  e892d3c2ff              CALL 0x00ad2440
00ea50ae  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00ea50b3  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00ea50b8  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea50bd  48894228                MOV qword ptr [RDX + 0x28],RAX
00ea50c1  833d18453f0100          CMP dword ptr [0x022995e0],0x0
00ea50c8  7410                    JZ 0x00ea50da
00ea50ca  e8f1eb5cff              CALL 0x00473cc0
00ea50cf  49891b                  MOV qword ptr [R11],RBX
00ea50d2  4c8b4230                MOV R8,qword ptr [RDX + 0x30]
00ea50d6  4d894308                MOV qword ptr [R11 + 0x8],R8
00ea50da  48895a30                MOV qword ptr [RDX + 0x30],RBX
00ea50de  488b351bc63b01          MOV RSI,qword ptr [0x02261700]
00ea50e5  8406                    TEST byte ptr [RSI],AL
00ea50e7  488dbc2410020000        LEA RDI,[RSP + 0x210]
00ea50ef  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea50f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00ea5100  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea5105  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea510a  e81df45cff              CALL 0x0047452c
00ea510f  488b6d00                MOV RBP,qword ptr [RBP]
00ea5113  4c8b842460030000        MOV R8,qword ptr [RSP + 0x360]
00ea511b  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00ea5123  488dbc2408010000        LEA RDI,[RSP + 0x108]
00ea512b  488db42468030000        LEA RSI,[RSP + 0x368]
00ea5133  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea513c  0f1f4000                NOP dword ptr [RAX]
00ea5140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea5145  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea514a  e8abf55cff              CALL 0x004746fa
00ea514f  488b6d00                MOV RBP,qword ptr [RBP]
00ea5153  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00ea515c  488dbc2460010000        LEA RDI,[RSP + 0x160]
00ea5164  488d7fd0                LEA RDI,[RDI + -0x30]
00ea5168  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea516d  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea5172  e819f25cff              CALL 0x00474390
00ea5177  488b6d00                MOV RBP,qword ptr [RBP]
00ea517b  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00ea5183  4c8b8c2408010000        MOV R9,qword ptr [RSP + 0x108]
00ea518b  4c89842458010000        MOV qword ptr [RSP + 0x158],R8
00ea5193  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00ea519b  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00ea51a3  4c8b8c2418010000        MOV R9,qword ptr [RSP + 0x118]
00ea51ab  4c8b942420010000        MOV R10,qword ptr [RSP + 0x120]
00ea51b3  4c89842468010000        MOV qword ptr [RSP + 0x168],R8
00ea51bb  4c898c2470010000        MOV qword ptr [RSP + 0x170],R9
00ea51c3  4c89942478010000        MOV qword ptr [RSP + 0x178],R10
00ea51cb  4c8b842428010000        MOV R8,qword ptr [RSP + 0x128]
00ea51d3  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00ea51db  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00ea51e3  4c89842480010000        MOV qword ptr [RSP + 0x180],R8
00ea51eb  4c898c2488010000        MOV qword ptr [RSP + 0x188],R9
00ea51f3  4c89942490010000        MOV qword ptr [RSP + 0x190],R10
00ea51fb  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00ea5203  4c8b8c2448010000        MOV R9,qword ptr [RSP + 0x148]
00ea520b  4c89842498010000        MOV qword ptr [RSP + 0x198],R8
00ea5213  4c898c24a0010000        MOV qword ptr [RSP + 0x1a0],R9
00ea521b  4c8b842450010000        MOV R8,qword ptr [RSP + 0x150]
00ea5223  4c898424a8010000        MOV qword ptr [RSP + 0x1a8],R8
00ea522b  90                      NOP
00ea522c  488dbc24b0010000        LEA RDI,[RSP + 0x1b0]
00ea5234  488d7fe0                LEA RDI,[RDI + -0x20]
00ea5238  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00ea5240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea5245  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea524a  e83cf15cff              CALL 0x0047438b
00ea524f  488b6d00                MOV RBP,qword ptr [RBP]
00ea5253  4c8d05c6020000          LEA R8,[0xea5520]
00ea525a  4c898424b0010000        MOV qword ptr [RSP + 0x1b0],R8
00ea5262  4c8b842458010000        MOV R8,qword ptr [RSP + 0x158]
00ea526a  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00ea5272  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00ea527a  488db42460010000        LEA RSI,[RSP + 0x160]
00ea5282  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea5287  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea528c  e869f45cff              CALL 0x004746fa
00ea5291  488b6d00                MOV RBP,qword ptr [RBP]
00ea5295  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00ea529b  4c8d056ea0b100          LEA R8,[0x19bf310]
00ea52a2  4c89442470              MOV qword ptr [RSP + 0x70],R8
00ea52a7  4c8d8424b0010000        LEA R8,[RSP + 0x1b0]
00ea52af  4c89442478              MOV qword ptr [RSP + 0x78],R8
00ea52b4  488b842480040000        MOV RAX,qword ptr [RSP + 0x480]
00ea52bc  488d5c2470              LEA RBX,[RSP + 0x70]
00ea52c1  b902000000              MOV ECX,0x2
00ea52c6  4889cf                  MOV RDI,RCX
00ea52c9  e892a7e6ff              CALL 0x00d0fa60
00ea52ce  4885c9                  TEST RCX,RCX
00ea52d1  0f8510010000            JNZ 0x00ea53e7
00ea52d7  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea52dc  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea52e1  488902                  MOV qword ptr [RDX],RAX
00ea52e4  833df5423f0100          CMP dword ptr [0x022995e0],0x0
00ea52eb  7410                    JZ 0x00ea52fd
00ea52ed  e8cee95cff              CALL 0x00473cc0
00ea52f2  49891b                  MOV qword ptr [R11],RBX
00ea52f5  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00ea52f9  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea52fd  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00ea5302  48895a08                MOV qword ptr [RDX + 0x8],RBX
00ea5306  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00ea530a  488b4a30                MOV RCX,qword ptr [RDX + 0x30]
00ea530e  488b842480040000        MOV RAX,qword ptr [RSP + 0x480]
00ea5316  4889f3                  MOV RBX,RSI
00ea5319  e8c2afffff              CALL 0x00ea02e0
00ea531e  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea5323  48894238                MOV qword ptr [RDX + 0x38],RAX
00ea5327  833db2423f0100          CMP dword ptr [0x022995e0],0x0
00ea532e  7410                    JZ 0x00ea5340
00ea5330  e88be95cff              CALL 0x00473cc0
00ea5335  49891b                  MOV qword ptr [R11],RBX
00ea5338  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00ea533c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00ea5340  48895a40                MOV qword ptr [RDX + 0x40],RBX
00ea5344  488d05b5c41500          LEA RAX,[0x1001800]
00ea534b  e830d056ff              CALL 0x00412380
00ea5350  488d0dc9000000          LEA RCX,[0xea5420]
00ea5357  488908                  MOV qword ptr [RAX],RCX
00ea535a  833d7f423f0100          CMP dword ptr [0x022995e0],0x0
00ea5361  750f                    JNZ 0x00ea5372
00ea5363  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00ea536b  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea5370  eb19                    JMP 0x00ea538b
00ea5372  e849e95cff              CALL 0x00473cc0
00ea5377  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00ea537f  49890b                  MOV qword ptr [R11],RCX
00ea5382  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00ea5387  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea538b  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea538f  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea5393  e8a8315aff              CALL 0x00448540
00ea5398  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00ea539d  0f1f00                  NOP dword ptr [RAX]
00ea53a0  e81b020000              CALL 0x00ea55c0
00ea53a5  488d05f4271600          LEA RAX,[0x1007ba0]
00ea53ac  e8cfcf56ff              CALL 0x00412380
00ea53b1  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00ea53b6  488908                  MOV qword ptr [RAX],RCX
00ea53b9  833d20423f0100          CMP dword ptr [0x022995e0],0x0
00ea53c0  7507                    JNZ 0x00ea53c9
00ea53c2  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00ea53c7  eb0d                    JMP 0x00ea53d6
00ea53c9  e8d2e85cff              CALL 0x00473ca0
00ea53ce  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00ea53d3  498913                  MOV qword ptr [R11],RDX
00ea53d6  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea53da  31db                    XOR EBX,EBX
00ea53dc  31c9                    XOR ECX,ECX
00ea53de  4881c470040000          ADD RSP,0x470
00ea53e5  5d                      POP RBP
00ea53e6  c3                      RET
00ea53e7  7404                    JZ 0x00ea53ed
00ea53e9  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00ea53ed  4889c8                  MOV RAX,RCX
00ea53f0  4889fb                  MOV RBX,RDI
00ea53f3  e8c87759ff              CALL 0x0043cbc0
00ea53f9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea53fe  6690                    NOP
00ea5400  e8dbc95cff              CALL 0x00471de0
00ea5405  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea540a  e9f1f9ffff              JMP 0x00ea4e00
