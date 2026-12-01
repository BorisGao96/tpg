// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetAiCloudImageResult
// function_id: FUNC-0xd4dd20
// entry: 0xd4dd20  body_end(excl): 0xd4e86c
// instructions: 554

00d4dd20  4c8da42420fcffff        LEA R12,[RSP + -0x3e0]
00d4dd28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4dd2c  0f86e80a0000            JBE 0x00d4e81a
00d4dd32  55                      PUSH RBP
00d4dd33  4889e5                  MOV RBP,RSP
00d4dd36  4881ec58040000          SUB RSP,0x458
00d4dd3d  48898c2478040000        MOV qword ptr [RSP + 0x478],RCX
00d4dd45  48899c2470040000        MOV qword ptr [RSP + 0x470],RBX
00d4dd4d  4889b42488040000        MOV qword ptr [RSP + 0x488],RSI
00d4dd55  4889bc2480040000        MOV qword ptr [RSP + 0x480],RDI
00d4dd5d  4c898c2498040000        MOV qword ptr [RSP + 0x498],R9
00d4dd65  4c89842490040000        MOV qword ptr [RSP + 0x490],R8
00d4dd6d  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d4dd76  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d4dd7f  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d4dd88  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00d4dd90  488d7fd0                LEA RDI,[RDI + -0x30]
00d4dd94  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4dd9d  0f1f00                  NOP dword ptr [RAX]
00d4dda0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4dda5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4ddaa  e89c6572ff              CALL 0x0047434b
00d4ddaf  488b6d00                MOV RBP,qword ptr [RBP]
00d4ddb3  488d9424f8010000        LEA RDX,[RSP + 0x1f8]
00d4ddbb  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d4ddc3  e838c870ff              CALL 0x0045a600
00d4ddc8  89842434010000          MOV dword ptr [RSP + 0x134],EAX
00d4ddcf  488d058ae42300          LEA RAX,[0xf8c260]
00d4ddd6  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d4ddde  488d0d4ab93a00          LEA RCX,[0x10f972f]
00d4dde5  bf0b000000              MOV EDI,0xb
00d4ddea  e871a06cff              CALL 0x00417e60
00d4ddef  48c7400818000000        MOV qword ptr [RAX + 0x8],0x18
00d4ddf7  833de2b7540100          CMP dword ptr [0x022995e0],0x0
00d4ddfe  6690                    NOP
00d4de00  740b                    JZ 0x00d4de0d
00d4de02  488b10                  MOV RDX,qword ptr [RAX]
00d4de05  e8965e72ff              CALL 0x00473ca0
00d4de0a  498913                  MOV qword ptr [R11],RDX
00d4de0d  488d15a0b73b00          LEA RDX,[0x11095b4]
00d4de14  488910                  MOV qword ptr [RAX],RDX
00d4de17  488d0542e42300          LEA RAX,[0xf8c260]
00d4de1e  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d4de26  488d0d4a103a00          LEA RCX,[0x10eee77]
00d4de2d  bf05000000              MOV EDI,0x5
00d4de32  e829a06cff              CALL 0x00417e60
00d4de37  488b942488040000        MOV RDX,qword ptr [RSP + 0x488]
00d4de3f  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4de43  833d96b7540100          CMP dword ptr [0x022995e0],0x0
00d4de4a  750a                    JNZ 0x00d4de56
00d4de4c  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00d4de54  eb17                    JMP 0x00d4de6d
00d4de56  e8655e72ff              CALL 0x00473cc0
00d4de5b  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00d4de63  49890b                  MOV qword ptr [R11],RCX
00d4de66  488b30                  MOV RSI,qword ptr [RAX]
00d4de69  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4de6d  488908                  MOV qword ptr [RAX],RCX
00d4de70  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00d4de78  488b9c2498040000        MOV RBX,qword ptr [RSP + 0x498]
00d4de80  e8fb4d7cff              CALL 0x00512c80
00d4de85  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4de8a  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4de92  488d0d39a83a00          LEA RCX,[0x10f86d2]
00d4de99  bf0a000000              MOV EDI,0xa
00d4de9e  488d05bbe32300          LEA RAX,[0xf8c260]
00d4dea5  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d4dead  e8ae9f6cff              CALL 0x00417e60
00d4deb2  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d4deb7  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4debb  833d1eb7540100          CMP dword ptr [0x022995e0],0x0
00d4dec2  750a                    JNZ 0x00d4dece
00d4dec4  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d4decc  eb17                    JMP 0x00d4dee5
00d4dece  e8ed5d72ff              CALL 0x00473cc0
00d4ded3  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d4dedb  498913                  MOV qword ptr [R11],RDX
00d4dede  4c8b08                  MOV R9,qword ptr [RAX]
00d4dee1  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d4dee5  488910                  MOV qword ptr [RAX],RDX
00d4dee8  90                      NOP
00d4dee9  90                      NOP
00d4deea  488d05bf28db00          LEA RAX,[0x1b007b0]
00d4def1  488d1dc8ae5401          LEA RBX,[0x2298dc0]
00d4def8  488d0d8be13c00          LEA RCX,[0x111c08a]
00d4deff  bf25000000              MOV EDI,0x25
00d4df04  488d35ecbf3900          LEA RSI,[0x10e9ef7]
00d4df0b  41b804000000            MOV R8D,0x4
00d4df11  e82aa3fbff              CALL 0x00d08240
00d4df16  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d4df1b  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d4df1f  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4df23  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d4df2b  90                      NOP
00d4df2c  90                      NOP
00d4df2d  bb0c000000              MOV EBX,0xc
00d4df32  488d0564bc3a00          LEA RAX,[0x10f9b9d]
00d4df39  e8c2339fff              CALL 0x00741300
00d4df3e  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4df46  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4df4b  488d05aef81f00          LEA RAX,[0xf4d800]
00d4df52  e829446cff              CALL 0x00412380
00d4df57  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4df5f  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d4df67  488d1557713c00          LEA RDX,[0x11150c5]
00d4df6e  488910                  MOV qword ptr [RAX],RDX
00d4df71  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4df79  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4df81  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d4df86  488d05d3a92e00          LEA RAX,[0x1038960]
00d4df8d  e8ce9e6cff              CALL 0x00417e60
00d4df92  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4df9a  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4dfa2  833d37b6540100          CMP dword ptr [0x022995e0],0x0
00d4dfa9  750a                    JNZ 0x00d4dfb5
00d4dfab  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4dfb3  eb17                    JMP 0x00d4dfcc
00d4dfb5  e8065d72ff              CALL 0x00473cc0
00d4dfba  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4dfc2  498913                  MOV qword ptr [R11],RDX
00d4dfc5  4c8b00                  MOV R8,qword ptr [RAX]
00d4dfc8  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4dfcc  488910                  MOV qword ptr [RAX],RDX
00d4dfcf  488d842428010000        LEA RAX,[RSP + 0x128]
00d4dfd7  488d1d27693c00          LEA RBX,[0x1114905]
00d4dfde  b920000000              MOV ECX,0x20
00d4dfe3  488d3d3b693c00          LEA RDI,[0x1114925]
00d4dfea  4889ce                  MOV RSI,RCX
00d4dfed  e88e080000              CALL 0x00d4e880
00d4dff2  488dbc2498010000        LEA RDI,[RSP + 0x198]
00d4dffa  488d7fe0                LEA RDI,[RDI + -0x20]
00d4dffe  6690                    NOP
00d4e000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4e005  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4e00a  e87c6372ff              CALL 0x0047438b
00d4e00f  488b6d00                MOV RBP,qword ptr [RBP]
00d4e013  4889c3                  MOV RBX,RAX
00d4e016  488d8c2498010000        LEA RCX,[RSP + 0x198]
00d4e01e  488d053be22300          LEA RAX,[0xf8c260]
00d4e025  e896616cff              CALL 0x004141c0
00d4e02a  eb10                    JMP 0x00d4e03c
00d4e02c  488908                  MOV qword ptr [RAX],RCX
00d4e02f  488d842498010000        LEA RAX,[RSP + 0x198]
00d4e037  e824646cff              CALL 0x00414460
00d4e03c  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d4e044  4885c9                  TEST RCX,RCX
00d4e047  0f84f8000000            JZ 0x00d4e145
00d4e04d  488b01                  MOV RAX,qword ptr [RCX]
00d4e050  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00d4e054  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d4e05c  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d4e060  4889542448              MOV qword ptr [RSP + 0x48],RDX
00d4e065  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00d4e06a  488b7e10                MOV RDI,qword ptr [RSI + 0x10]
00d4e06e  488b09                  MOV RCX,qword ptr [RCX]
00d4e071  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d4e079  90                      NOP
00d4e07a  488b7f38                MOV RDI,qword ptr [RDI + 0x38]
00d4e07e  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00d4e086  90                      NOP
00d4e087  e874329fff              CALL 0x00741300
00d4e08c  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4e094  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4e099  488d0560f71f00          LEA RAX,[0xf4d800]
00d4e0a0  e8db426cff              CALL 0x00412380
00d4e0a5  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4e0aa  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4e0ae  833d2bb5540100          CMP dword ptr [0x022995e0],0x0
00d4e0b5  750b                    JNZ 0x00d4e0c2
00d4e0b7  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4e0bf  90                      NOP
00d4e0c0  eb10                    JMP 0x00d4e0d2
00d4e0c2  e8d95b72ff              CALL 0x00473ca0
00d4e0c7  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4e0cf  498913                  MOV qword ptr [R11],RDX
00d4e0d2  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d4e0da  488910                  MOV qword ptr [RAX],RDX
00d4e0dd  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4e0e5  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4e0ed  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d4e0f2  488d0567a82e00          LEA RAX,[0x1038960]
00d4e0f9  e8629d6cff              CALL 0x00417e60
00d4e0fe  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4e106  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4e10e  833dcbb4540100          CMP dword ptr [0x022995e0],0x0
00d4e115  750e                    JNZ 0x00d4e125
00d4e117  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4e11f  90                      NOP
00d4e120  e907ffffff              JMP 0x00d4e02c
00d4e125  e8965b72ff              CALL 0x00473cc0
00d4e12a  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4e132  49890b                  MOV qword ptr [R11],RCX
00d4e135  488b10                  MOV RDX,qword ptr [RAX]
00d4e138  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4e13c  0f1f4000                NOP dword ptr [RAX]
00d4e140  e9e7feffff              JMP 0x00d4e02c
00d4e145  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00d4e14e  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4e157  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4e160  488dbc2408030000        LEA RDI,[RSP + 0x308]
00d4e168  488d7fd0                LEA RDI,[RDI + -0x30]
00d4e16c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4e171  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4e176  e8b96172ff              CALL 0x00474334
00d4e17b  488b6d00                MOV RBP,qword ptr [RBP]
00d4e17f  488d842408030000        LEA RAX,[RSP + 0x308]
00d4e187  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d4e18f  e86cc470ff              CALL 0x0045a600
00d4e194  89842404010000          MOV dword ptr [RSP + 0x104],EAX
00d4e19b  488dbc2498010000        LEA RDI,[RSP + 0x198]
00d4e1a3  488d7fe0                LEA RDI,[RDI + -0x20]
00d4e1a7  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4e1ac  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4e1b1  e8d56172ff              CALL 0x0047438b
00d4e1b6  488b6d00                MOV RBP,qword ptr [RBP]
00d4e1ba  488d059fe02300          LEA RAX,[0xf8c260]
00d4e1c1  488d9c2428010000        LEA RBX,[RSP + 0x128]
00d4e1c9  488d8c2498010000        LEA RCX,[RSP + 0x198]
00d4e1d1  e8ea5f6cff              CALL 0x004141c0
00d4e1d6  eb11                    JMP 0x00d4e1e9
00d4e1d8  48891c0a                MOV qword ptr [RDX + RCX*0x1],RBX
00d4e1dc  488d842498010000        LEA RAX,[RSP + 0x198]
00d4e1e4  e877626cff              CALL 0x00414460
00d4e1e9  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d4e1f1  4885d2                  TEST RDX,RDX
00d4e1f4  0f84e0000000            JZ 0x00d4e2da
00d4e1fa  488b0a                  MOV RCX,qword ptr [RDX]
00d4e1fd  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00d4e201  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d4e209  488b32                  MOV RSI,qword ptr [RDX]
00d4e20c  4889742478              MOV qword ptr [RSP + 0x78],RSI
00d4e211  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d4e215  4889542440              MOV qword ptr [RSP + 0x40],RDX
00d4e21a  90                      NOP
00d4e21b  488d059ec72f00          LEA RAX,[0x104a9c0]
00d4e222  488d9c24f8000000        LEA RBX,[RSP + 0xf8]
00d4e22a  e8319c6cff              CALL 0x00417e60
00d4e22f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4e233  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4e237  48ffc3                  INC RBX
00d4e23a  488b10                  MOV RDX,qword ptr [RAX]
00d4e23d  0f1f00                  NOP dword ptr [RAX]
00d4e240  4839d9                  CMP RCX,RBX
00d4e243  7350                    JNC 0x00d4e295
00d4e245  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d4e24d  4889d0                  MOV RAX,RDX
00d4e250  bf01000000              MOV EDI,0x1
00d4e255  488d3564c21e00          LEA RSI,[0xf3a4c0]
00d4e25c  0f1f4000                NOP dword ptr [RAX]
00d4e260  e87b7470ff              CALL 0x004556e0
00d4e265  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4e26d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4e271  833d68b3540100          CMP dword ptr [0x022995e0],0x0
00d4e278  740f                    JZ 0x00d4e289
00d4e27a  e8415a72ff              CALL 0x00473cc0
00d4e27f  498903                  MOV qword ptr [R11],RAX
00d4e282  488b0a                  MOV RCX,qword ptr [RDX]
00d4e285  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4e289  488902                  MOV qword ptr [RDX],RAX
00d4e28c  4889c1                  MOV RCX,RAX
00d4e28f  4889d0                  MOV RAX,RDX
00d4e292  4889ca                  MOV RDX,RCX
00d4e295  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4e299  488d4bff                LEA RCX,[RBX + -0x1]
00d4e29d  48c1e104                SHL RCX,0x4
00d4e2a1  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d4e2a6  48895c0a08              MOV qword ptr [RDX + RCX*0x1 + 0x8],RBX
00d4e2ab  833d2eb3540100          CMP dword ptr [0x022995e0],0x0
00d4e2b2  750c                    JNZ 0x00d4e2c0
00d4e2b4  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4e2b9  e91affffff              JMP 0x00d4e1d8
00d4e2c0  e8fb5972ff              CALL 0x00473cc0
00d4e2c5  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d4e2ca  49891b                  MOV qword ptr [R11],RBX
00d4e2cd  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d4e2d1  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4e2d5  e9fefeffff              JMP 0x00d4e1d8
00d4e2da  488d8424f8000000        LEA RAX,[RSP + 0xf8]
00d4e2e2  e819ff83ff              CALL 0x0058e200
00d4e2e7  e8341a6cff              CALL 0x0040fd20
00d4e2ec  488d1dcdc11e00          LEA RBX,[0xf3a4c0]
00d4e2f3  4889c1                  MOV RCX,RAX
00d4e2f6  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d4e2fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4e300  e87ba2fbff              CALL 0x00d08580
00d4e305  90                      NOP
00d4e306  48b900e40b5402000000    MOV RCX,0x2540be400
00d4e310  48894838                MOV qword ptr [RAX + 0x38],RCX
00d4e314  48894840                MOV qword ptr [RAX + 0x40],RCX
00d4e318  e843c2fbff              CALL 0x00d0a560
00d4e31d  0f1f00                  NOP dword ptr [RAX]
00d4e320  4885ff                  TEST RDI,RDI
00d4e323  0f8427010000            JZ 0x00d4e450
00d4e329  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00d4e331  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d4e336  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4e33a  4889f0                  MOV RAX,RSI
00d4e33d  ffd1                    CALL RCX
00d4e33f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4e347  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4e34c  488d052d112000          LEA RAX,[0xf4f480]
00d4e353  e828406cff              CALL 0x00412380
00d4e358  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d4e360  488d0d59c11e00          LEA RCX,[0xf3a4c0]
00d4e367  488908                  MOV qword ptr [RAX],RCX
00d4e36a  488d154f76da00          LEA RDX,[0x1af59c0]
00d4e371  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4e375  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4e37a  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00d4e382  e899196cff              CALL 0x0040fd20
00d4e387  488d0d32c11e00          LEA RCX,[0xf3a4c0]
00d4e38e  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d4e396  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4e39a  833d3fb2540100          CMP dword ptr [0x022995e0],0x0
00d4e3a1  7410                    JZ 0x00d4e3b3
00d4e3a3  e8185972ff              CALL 0x00473cc0
00d4e3a8  498903                  MOV qword ptr [R11],RAX
00d4e3ab  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4e3af  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4e3b3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4e3b7  488b842480040000        MOV RAX,qword ptr [RSP + 0x480]
00d4e3bf  488b9c2488040000        MOV RBX,qword ptr [RSP + 0x488]
00d4e3c7  e854196cff              CALL 0x0040fd20
00d4e3cc  488d0dedc01e00          LEA RCX,[0xf3a4c0]
00d4e3d3  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d4e3db  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4e3df  833dfab1540100          CMP dword ptr [0x022995e0],0x0
00d4e3e6  7410                    JZ 0x00d4e3f8
00d4e3e8  e8d35872ff              CALL 0x00473cc0
00d4e3ed  498903                  MOV qword ptr [R11],RAX
00d4e3f0  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4e3f4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4e3f8  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4e3fc  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00d4e404  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d4e40c  4889d1                  MOV RCX,RDX
00d4e40f  bf03000000              MOV EDI,0x3
00d4e414  4889fe                  MOV RSI,RDI
00d4e417  e884dafcff              CALL 0x00d1bea0
00d4e41c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d4e421  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d4e429  488d0d16ab3c00          LEA RCX,[0x1118f46]
00d4e430  bf23000000              MOV EDI,0x23
00d4e435  e8068ed0ff              CALL 0x00a57240
00d4e43a  4889d9                  MOV RCX,RBX
00d4e43d  bfd2280000              MOV EDI,0x28d2
00d4e442  4889c3                  MOV RBX,RAX
00d4e445  31c0                    XOR EAX,EAX
00d4e447  4881c458040000          ADD RSP,0x458
00d4e44e  5d                      POP RBP
00d4e44f  c3                      RET
00d4e450  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d4e455  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d4e45a  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d4e462  488d0537a82c00          LEA RAX,[0x1018ca0]
00d4e469  e8123f6cff              CALL 0x00412380
00d4e46e  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4e476  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d4e47b  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d4e480  488d3d99281d00          LEA RDI,[0xf20d20]
00d4e487  4889c6                  MOV RSI,RAX
00d4e48a  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d4e492  e869cf7cff              CALL 0x0051b400
00d4e497  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4e4a0  4885c0                  TEST RAX,RAX
00d4e4a3  0f8572020000            JNZ 0x00d4e71b
00d4e4a9  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4e4b1  48833a00                CMP qword ptr [RDX],0x0
00d4e4b5  0f8549010000            JNZ 0x00d4e604
00d4e4bb  488b7270                MOV RSI,qword ptr [RDX + 0x70]
00d4e4bf  4c8b4268                MOV R8,qword ptr [RDX + 0x68]
00d4e4c3  4883fe04                CMP RSI,0x4
00d4e4c7  7509                    JNZ 0x00d4e4d2
00d4e4c9  41813850415353          CMP dword ptr [R8],0x53534150
00d4e4d0  7419                    JZ 0x00d4e4eb
00d4e4d2  4883fe06                CMP RSI,0x6
00d4e4d6  7524                    JNZ 0x00d4e4fc
00d4e4d8  41813852455649          CMP dword ptr [R8],0x49564552
00d4e4df  90                      NOP
00d4e4e0  751a                    JNZ 0x00d4e4fc
00d4e4e2  66418178044557          CMP word ptr [R8 + 0x4],0x5745
00d4e4e9  7511                    JNZ 0x00d4e4fc
00d4e4eb  31c0                    XOR EAX,EAX
00d4e4ed  31db                    XOR EBX,EBX
00d4e4ef  31c9                    XOR ECX,ECX
00d4e4f1  31ff                    XOR EDI,EDI
00d4e4f3  4881c458040000          ADD RSP,0x458
00d4e4fa  5d                      POP RBP
00d4e4fb  c3                      RET
00d4e4fc  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00d4e504  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d4e50c  e84fd4fcff              CALL 0x00d1b960
00d4e511  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d4e519  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00d4e522  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d4e52b  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d4e534  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00d4e53d  488d0d7cbf1e00          LEA RCX,[0xf3a4c0]
00d4e544  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d4e54c  488d159d74da00          LEA RDX,[0x1af59f0]
00d4e553  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d4e55b  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4e563  488b7258                MOV RSI,qword ptr [RDX + 0x58]
00d4e567  488b5a60                MOV RBX,qword ptr [RDX + 0x60]
00d4e56b  4889f0                  MOV RAX,RSI
00d4e56e  e8ad176cff              CALL 0x0040fd20
00d4e573  488d0d46bf1e00          LEA RCX,[0xf3a4c0]
00d4e57a  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d4e582  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d4e58a  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00d4e592  488d156774da00          LEA RDX,[0x1af5a00]
00d4e599  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d4e5a1  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4e5a9  488b8298000000          MOV RAX,qword ptr [RDX + 0x98]
00d4e5b0  488b9aa0000000          MOV RBX,qword ptr [RDX + 0xa0]
00d4e5b7  e864176cff              CALL 0x0040fd20
00d4e5bc  488d0dfdbe1e00          LEA RCX,[0xf3a4c0]
00d4e5c3  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d4e5cb  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d4e5d3  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d4e5db  488d9c2458010000        LEA RBX,[RSP + 0x158]
00d4e5e3  b904000000              MOV ECX,0x4
00d4e5e8  4889cf                  MOV RDI,RCX
00d4e5eb  e85063d8ff              CALL 0x00ad4940
00d4e5f0  b801000000              MOV EAX,0x1
00d4e5f5  31db                    XOR EBX,EBX
00d4e5f7  31c9                    XOR ECX,ECX
00d4e5f9  31ff                    XOR EDI,EDI
00d4e5fb  4881c458040000          ADD RSP,0x458
00d4e602  5d                      POP RBP
00d4e603  c3                      RET
00d4e604  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00d4e60c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d4e611  488d05680e2000          LEA RAX,[0xf4f480]
00d4e618  e8633d6cff              CALL 0x00412380
00d4e61d  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d4e625  488d0d94be1e00          LEA RCX,[0xf3a4c0]
00d4e62c  488908                  MOV qword ptr [RAX],RCX
00d4e62f  488d15aa73da00          LEA RDX,[0x1af59e0]
00d4e636  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4e63a  488b9c2488040000        MOV RBX,qword ptr [RSP + 0x488]
00d4e642  488b842480040000        MOV RAX,qword ptr [RSP + 0x480]
00d4e64a  e8d1166cff              CALL 0x0040fd20
00d4e64f  488d0d6abe1e00          LEA RCX,[0xf3a4c0]
00d4e656  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d4e65e  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4e662  833d77af540100          CMP dword ptr [0x022995e0],0x0
00d4e669  7410                    JZ 0x00d4e67b
00d4e66b  e8505672ff              CALL 0x00473cc0
00d4e670  498903                  MOV qword ptr [R11],RAX
00d4e673  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4e677  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4e67b  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4e67f  31c0                    XOR EAX,EAX
00d4e681  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4e689  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d4e68e  e86db170ff              CALL 0x00459800
00d4e693  e888166cff              CALL 0x0040fd20
00d4e698  488d1521be1e00          LEA RDX,[0xf3a4c0]
00d4e69f  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4e6a7  48895120                MOV qword ptr [RCX + 0x20],RDX
00d4e6ab  833d2eaf540100          CMP dword ptr [0x022995e0],0x0
00d4e6b2  7410                    JZ 0x00d4e6c4
00d4e6b4  e8075672ff              CALL 0x00473cc0
00d4e6b9  498903                  MOV qword ptr [R11],RAX
00d4e6bc  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d4e6c0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4e6c4  48894128                MOV qword ptr [RCX + 0x28],RAX
00d4e6c8  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00d4e6d0  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d4e6d8  bf03000000              MOV EDI,0x3
00d4e6dd  4889fe                  MOV RSI,RDI
00d4e6e0  e8bbd7fcff              CALL 0x00d1bea0
00d4e6e5  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d4e6ea  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d4e6f2  488d0dfd853d00          LEA RCX,[0x1126cf6]
00d4e6f9  bf2e000000              MOV EDI,0x2e
00d4e6fe  6690                    NOP
00d4e700  e83b8bd0ff              CALL 0x00a57240
00d4e705  4889d9                  MOV RCX,RBX
00d4e708  bfd2280000              MOV EDI,0x28d2
00d4e70d  4889c3                  MOV RBX,RAX
00d4e710  31c0                    XOR EAX,EAX
00d4e712  4881c458040000          ADD RSP,0x458
00d4e719  5d                      POP RBP
00d4e71a  c3                      RET
00d4e71b  488d05fedb1f00          LEA RAX,[0xf4c320]
00d4e722  e8593c6cff              CALL 0x00412380
00d4e727  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d4e72f  488d0d8abd1e00          LEA RCX,[0xf3a4c0]
00d4e736  488908                  MOV qword ptr [RAX],RCX
00d4e739  488d159072da00          LEA RDX,[0x1af59d0]
00d4e740  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4e744  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4e74c  31c0                    XOR EAX,EAX
00d4e74e  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d4e753  e8a8b070ff              CALL 0x00459800
00d4e758  e8c3156cff              CALL 0x0040fd20
00d4e75d  488d0d5cbd1e00          LEA RCX,[0xf3a4c0]
00d4e764  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d4e76c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4e770  833d69ae540100          CMP dword ptr [0x022995e0],0x0
00d4e777  7410                    JZ 0x00d4e789
00d4e779  e8425572ff              CALL 0x00473cc0
00d4e77e  498903                  MOV qword ptr [R11],RAX
00d4e781  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d4e785  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4e789  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4e78d  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00d4e795  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d4e79d  4889d1                  MOV RCX,RDX
00d4e7a0  bf02000000              MOV EDI,0x2
00d4e7a5  4889fe                  MOV RSI,RDI
00d4e7a8  e8f3d6fcff              CALL 0x00d1bea0
00d4e7ad  e86e9ad0ff              CALL 0x00a58220
00d4e7b2  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d4e7ba  488d05bf732b00          LEA RAX,[0x1005b80]
00d4e7c1  e8ba3b6cff              CALL 0x00412380
00d4e7c6  48c740082e000000        MOV qword ptr [RAX + 0x8],0x2e
00d4e7ce  488d154f853d00          LEA RDX,[0x1126d24]
00d4e7d5  488910                  MOV qword ptr [RAX],RDX
00d4e7d8  833d01ae540100          CMP dword ptr [0x022995e0],0x0
00d4e7df  90                      NOP
00d4e7e0  750a                    JNZ 0x00d4e7ec
00d4e7e2  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d4e7ea  eb10                    JMP 0x00d4e7fc
00d4e7ec  e8af5472ff              CALL 0x00473ca0
00d4e7f1  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d4e7f9  498913                  MOV qword ptr [R11],RDX
00d4e7fc  48895010                MOV qword ptr [RAX + 0x10],RDX
00d4e800  488d1d197dda00          LEA RBX,[0x1af6520]
00d4e807  4889c1                  MOV RCX,RAX
00d4e80a  bfd3280000              MOV EDI,0x28d3
00d4e80f  31c0                    XOR EAX,EAX
00d4e811  4881c458040000          ADD RSP,0x458
00d4e818  5d                      POP RBP
00d4e819  c3                      RET
00d4e81a  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4e81f  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4e824  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4e829  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4e82e  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4e833  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4e838  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d4e83d  0f1f00                  NOP dword ptr [RAX]
00d4e840  e89b3572ff              CALL 0x00471de0
00d4e845  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4e84a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4e84f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4e854  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4e859  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4e85e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d4e863  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4e868  e9b3f4ffff              JMP 0x00d4dd20
