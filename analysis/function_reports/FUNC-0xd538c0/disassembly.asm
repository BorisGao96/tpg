// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1
// function_id: FUNC-0xd538c0
// entry: 0xd538c0  body_end(excl): 0xd5407a
// instructions: 365

00d538c0  4c8da42438ffffff        LEA R12,[RSP + -0xc8]
00d538c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d538cc  0f869f070000            JBE 0x00d54071
00d538d2  55                      PUSH RBP
00d538d3  4889e5                  MOV RBP,RSP
00d538d6  4881ec40010000          SUB RSP,0x140
00d538dd  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d538e6  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d538eb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d538ef  4869ce00ca9a3b          IMUL RCX,RSI,0x3b9aca00
00d538f6  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d538fa  4889742440              MOV qword ptr [RSP + 0x40],RSI
00d538ff  488b7a30                MOV RDI,qword ptr [RDX + 0x30]
00d53903  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00d53908  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d5390c  4c89442458              MOV qword ptr [RSP + 0x58],R8
00d53911  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00d53915  4c898c24b0000000        MOV qword ptr [RSP + 0xb0],R9
00d5391d  4c8b5220                MOV R10,qword ptr [RDX + 0x20]
00d53921  4c89942490000000        MOV qword ptr [RSP + 0x90],R10
00d53929  4c8b5a48                MOV R11,qword ptr [RDX + 0x48]
00d5392d  4c899c24f0000000        MOV qword ptr [RSP + 0xf0],R11
00d53935  4c8b6238                MOV R12,qword ptr [RDX + 0x38]
00d53939  4c89642450              MOV qword ptr [RSP + 0x50],R12
00d5393e  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00d53942  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d5394a  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00d53953  488d0556ceda00          LEA RAX,[0x1b007b0]
00d5395a  488d1d5f545401          LEA RBX,[0x2298dc0]
00d53961  e8fab07eff              CALL 0x0053ea60
00d53966  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d5396e  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d53973  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d5397b  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00d53980  488d3570653900          LEA RSI,[0x10e9ef7]
00d53987  41b804000000            MOV R8D,0x4
00d5398d  e8ae48fbff              CALL 0x00d08240
00d53992  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d5399a  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d5399f  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d539a4  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d539ac  e80fc46bff              CALL 0x0040fdc0
00d539b1  488d1d285a1d00          LEA RBX,[0xf293e0]
00d539b8  4889c1                  MOV RCX,RAX
00d539bb  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00d539c3  e8b84bfbff              CALL 0x00d08580
00d539c8  488b1501ed4e01          MOV RDX,qword ptr [0x022426d0]
00d539cf  488b3502ed4e01          MOV RSI,qword ptr [0x022426d8]
00d539d6  48895058                MOV qword ptr [RAX + 0x58],RDX
00d539da  833dff5b540100          CMP dword ptr [0x022995e0],0x0
00d539e1  7410                    JZ 0x00d539f3
00d539e3  e8d80272ff              CALL 0x00473cc0
00d539e8  498933                  MOV qword ptr [R11],RSI
00d539eb  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d539ef  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d539f3  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d539f8  48897060                MOV qword ptr [RAX + 0x60],RSI
00d539fc  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d53a00  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d53a04  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d53a0c  90                      NOP
00d53a0d  90                      NOP
00d53a0e  bb0c000000              MOV EBX,0xc
00d53a13  488d0583613a00          LEA RAX,[0x10f9b9d]
00d53a1a  e8e1d89eff              CALL 0x00741300
00d53a1f  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d53a27  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d53a2c  488d05cd9d1f00          LEA RAX,[0xf4d800]
00d53a33  e848e96bff              CALL 0x00412380
00d53a38  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d53a40  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d53a48  488d0d39a73a00          LEA RCX,[0x10fe188]
00d53a4f  488908                  MOV qword ptr [RAX],RCX
00d53a52  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d53a5a  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d53a62  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d53a67  488d05f24e2e00          LEA RAX,[0x1038960]
00d53a6e  e8ed436cff              CALL 0x00417e60
00d53a73  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d53a7b  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d53a83  833d565b540100          CMP dword ptr [0x022995e0],0x0
00d53a8a  750a                    JNZ 0x00d53a96
00d53a8c  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d53a94  eb17                    JMP 0x00d53aad
00d53a96  e8250272ff              CALL 0x00473cc0
00d53a9b  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d53aa3  49890b                  MOV qword ptr [R11],RCX
00d53aa6  488b10                  MOV RDX,qword ptr [RAX]
00d53aa9  49895308                MOV qword ptr [R11 + 0x8],RDX
00d53aad  488908                  MOV qword ptr [RAX],RCX
00d53ab0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d53ab5  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d53abd  0f1f00                  NOP dword ptr [RAX]
00d53ac0  e85b3cfcff              CALL 0x00d17720
00d53ac5  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d53aca  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d53ad2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d53ad7  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d53adb  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d53adf  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d53ae7  90                      NOP
00d53ae8  488d05f85f3900          LEA RAX,[0x10e9ae7]
00d53aef  bb03000000              MOV EBX,0x3
00d53af4  e807d89eff              CALL 0x00741300
00d53af9  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d53b01  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d53b06  488d05f39c1f00          LEA RAX,[0xf4d800]
00d53b0d  e86ee86bff              CALL 0x00412380
00d53b12  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d53b17  48894808                MOV qword ptr [RAX + 0x8],RCX
00d53b1b  833dbe5a540100          CMP dword ptr [0x022995e0],0x0
00d53b22  750a                    JNZ 0x00d53b2e
00d53b24  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d53b2c  eb10                    JMP 0x00d53b3e
00d53b2e  e86d0172ff              CALL 0x00473ca0
00d53b33  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d53b3b  498913                  MOV qword ptr [R11],RDX
00d53b3e  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d53b46  488910                  MOV qword ptr [RAX],RDX
00d53b49  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d53b51  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d53b59  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d53b5e  488d05fb4d2e00          LEA RAX,[0x1038960]
00d53b65  e8f6426cff              CALL 0x00417e60
00d53b6a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d53b72  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d53b7a  833d5f5a540100          CMP dword ptr [0x022995e0],0x0
00d53b81  750a                    JNZ 0x00d53b8d
00d53b83  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d53b8b  eb17                    JMP 0x00d53ba4
00d53b8d  e82e0172ff              CALL 0x00473cc0
00d53b92  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d53b9a  49890b                  MOV qword ptr [R11],RCX
00d53b9d  488b10                  MOV RDX,qword ptr [RAX]
00d53ba0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d53ba4  488908                  MOV qword ptr [RAX],RCX
00d53ba7  48c78424b800000000000000  MOV qword ptr [RSP + 0xb8],0x0
00d53bb3  488d0526642800          LEA RAX,[0xfd9fe0]
00d53bba  e8c1e76bff              CALL 0x00412380
00d53bbf  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d53bc7  488d0df21bfdff          LEA RCX,[0xd257c0]
00d53bce  488908                  MOV qword ptr [RAX],RCX
00d53bd1  488d0528f52900          LEA RAX,[0xff3100]
00d53bd8  e8a3e76bff              CALL 0x00412380
00d53bdd  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d53be2  48894808                MOV qword ptr [RAX + 0x8],RCX
00d53be6  833df359540100          CMP dword ptr [0x022995e0],0x0
00d53bed  750a                    JNZ 0x00d53bf9
00d53bef  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d53bf7  eb10                    JMP 0x00d53c09
00d53bf9  e8a20072ff              CALL 0x00473ca0
00d53bfe  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d53c06  498913                  MOV qword ptr [R11],RDX
00d53c09  488910                  MOV qword ptr [RAX],RDX
00d53c0c  48c7401813000000        MOV qword ptr [RAX + 0x18],0x13
00d53c14  488d1508ec3a00          LEA RDX,[0x1102823]
00d53c1b  48895010                MOV qword ptr [RAX + 0x10],RDX
00d53c1f  833dba59540100          CMP dword ptr [0x022995e0],0x0
00d53c26  750a                    JNZ 0x00d53c32
00d53c28  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d53c30  eb18                    JMP 0x00d53c4a
00d53c32  e8890072ff              CALL 0x00473cc0
00d53c37  498903                  MOV qword ptr [R11],RAX
00d53c3a  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d53c42  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d53c46  4d894308                MOV qword ptr [R11 + 0x8],R8
00d53c4a  48894208                MOV qword ptr [RDX + 0x8],RAX
00d53c4e  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00d53c56  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d53c5b  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d53c62  4c8d4301                LEA R8,[RBX + 0x1]
00d53c66  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d53c6d  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d53c74  4c39c1                  CMP RCX,R8
00d53c77  7321                    JNC 0x00d53c9a
00d53c79  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d53c7e  4c89c3                  MOV RBX,R8
00d53c81  bf01000000              MOV EDI,0x1
00d53c86  488d35930b2300          LEA RSI,[0xf84820]
00d53c8d  e84e1a70ff              CALL 0x004556e0
00d53c92  4989d8                  MOV R8,RBX
00d53c95  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d53c9a  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d53c9f  4c89442460              MOV qword ptr [RSP + 0x60],R8
00d53ca4  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d53cac  4889da                  MOV RDX,RBX
00d53caf  4829cb                  SUB RBX,RCX
00d53cb2  4929d0                  SUB R8,RDX
00d53cb5  48c1e203                SHL RDX,0x3
00d53cb9  48c1fb3f                SAR RBX,0x3f
00d53cbd  4821da                  AND RDX,RBX
00d53cc0  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d53cc4  488dbc24b8000000        LEA RDI,[RSP + 0xb8]
00d53ccc  be01000000              MOV ESI,0x1
00d53cd1  488d05480b2300          LEA RAX,[0xf84820]
00d53cd8  4c89c1                  MOV RCX,R8
00d53cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d53ce0  e87b4f6cff              CALL 0x00418c60
00d53ce5  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d53cea  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d53cef  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d53cf6  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d53cfb  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d53d02  833dd758540100          CMP dword ptr [0x022995e0],0x0
00d53d09  750a                    JNZ 0x00d53d15
00d53d0b  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d53d13  eb1b                    JMP 0x00d53d30
00d53d15  e8a6ff71ff              CALL 0x00473cc0
00d53d1a  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d53d22  49890b                  MOV qword ptr [R11],RCX
00d53d25  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d53d2c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d53d30  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d53d37  e8e45bfbff              CALL 0x00d09920
00d53d3c  0f1f4000                NOP dword ptr [RAX]
00d53d40  4885db                  TEST RBX,RBX
00d53d43  0f85cf020000            JNZ 0x00d54018
00d53d49  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d53d4d  4885d2                  TEST RDX,RDX
00d53d50  0f8437020000            JZ 0x00d53f8d
00d53d56  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d53d5b  488b7048                MOV RSI,qword ptr [RAX + 0x48]
00d53d5f  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d53d67  0f8588010000            JNZ 0x00d53ef5
00d53d6d  8402                    TEST byte ptr [RDX],AL
00d53d6f  48c784241801000000000000  MOV qword ptr [RSP + 0x118],0x0
00d53d7b  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d53d84  488d3df5020000          LEA RDI,[0xd54080]
00d53d8b  4889bc2418010000        MOV qword ptr [RSP + 0x118],RDI
00d53d93  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00d53d9b  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00d53da3  488d942418010000        LEA RDX,[RSP + 0x118]
00d53dab  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00d53db3  c644243703              MOV byte ptr [RSP + 0x37],0x3
00d53db8  488b5038                MOV RDX,qword ptr [RAX + 0x38]
00d53dbc  488d1d0e603a00          LEA RBX,[0x10f9dd1]
00d53dc3  b90c000000              MOV ECX,0xc
00d53dc8  4889d0                  MOV RAX,RDX
00d53dcb  e8f0ad9eff              CALL 0x0073ebc0
00d53dd0  e84bbf6bff              CALL 0x0040fd20
00d53dd5  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d53dda  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00d53de1  488d1de95f3a00          LEA RBX,[0x10f9dd1]
00d53de8  b90c000000              MOV ECX,0xc
00d53ded  488d3dcc661e00          LEA RDI,[0xf3a4c0]
00d53df4  4889c6                  MOV RSI,RAX
00d53df7  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d53dff  90                      NOP
00d53e00  ffd2                    CALL RDX
00d53e02  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d53e07  488b5a40                MOV RBX,qword ptr [RDX + 0x40]
00d53e0b  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00d53e0f  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d53e17  488d05821c2500          LEA RAX,[0xfa5aa0]
00d53e1e  6690                    NOP
00d53e20  e85bc06bff              CALL 0x0040fe80
00d53e25  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d53e2d  e8eedc72ff              CALL 0x00481b20
00d53e32  4885ff                  TEST RDI,RDI
00d53e35  7571                    JNZ 0x00d53ea8
00d53e37  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00d53e3f  48895e08                MOV qword ptr [RSI + 0x8],RBX
00d53e43  48894e10                MOV qword ptr [RSI + 0x10],RCX
00d53e47  833d9257540100          CMP dword ptr [0x022995e0],0x0
00d53e4e  740f                    JZ 0x00d53e5f
00d53e50  e86bfe71ff              CALL 0x00473cc0
00d53e55  498903                  MOV qword ptr [R11],RAX
00d53e58  488b0e                  MOV RCX,qword ptr [RSI]
00d53e5b  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d53e5f  488906                  MOV qword ptr [RSI],RAX
00d53e62  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00d53e6b  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d53e70  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d53e78  488b02                  MOV RAX,qword ptr [RDX]
00d53e7b  ffd0                    CALL RAX
00d53e7d  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d53e82  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d53e8a  488b02                  MOV RAX,qword ptr [RDX]
00d53e8d  ffd0                    CALL RAX
00d53e8f  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d53e97  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d53e9f  4881c440010000          ADD RSP,0x140
00d53ea6  5d                      POP RBP
00d53ea7  c3                      RET
00d53ea8  4889bc24f8000000        MOV qword ptr [RSP + 0xf8],RDI
00d53eb0  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d53eb8  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d53ebd  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d53ec5  488b02                  MOV RAX,qword ptr [RDX]
00d53ec8  ffd0                    CALL RAX
00d53eca  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d53ecf  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d53ed7  488b02                  MOV RAX,qword ptr [RDX]
00d53eda  ffd0                    CALL RAX
00d53edc  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d53ee4  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d53eec  4881c440010000          ADD RSP,0x140
00d53ef3  5d                      POP RBP
00d53ef4  c3                      RET
00d53ef5  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d53ef9  4889f0                  MOV RAX,RSI
00d53efc  ffd1                    CALL RCX
00d53efe  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d53f03  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d53f07  e85427a6ff              CALL 0x007b6660
00d53f0c  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d53f15  e806be6bff              CALL 0x0040fd20
00d53f1a  488d0d9f651e00          LEA RCX,[0xf3a4c0]
00d53f21  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d53f29  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d53f31  488d05ed113b00          LEA RAX,[0x1105125]
00d53f38  bb15000000              MOV EBX,0x15
00d53f3d  488d8c2408010000        LEA RCX,[RSP + 0x108]
00d53f45  bf01000000              MOV EDI,0x1
00d53f4a  4889fe                  MOV RSI,RDI
00d53f4d  e8ae937aff              CALL 0x004fd300
00d53f52  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d53f5a  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d53f62  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d53f67  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d53f6f  488b0a                  MOV RCX,qword ptr [RDX]
00d53f72  ffd1                    CALL RCX
00d53f74  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d53f7c  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d53f84  4881c440010000          ADD RSP,0x140
00d53f8b  5d                      POP RBP
00d53f8c  c3                      RET
00d53f8d  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00d53f91  e8ca26a6ff              CALL 0x007b6660
00d53f96  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d53f9f  90                      NOP
00d53fa0  e87bbd6bff              CALL 0x0040fd20
00d53fa5  488d0d14651e00          LEA RCX,[0xf3a4c0]
00d53fac  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d53fb4  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d53fbc  488d0582743a00          LEA RAX,[0x10fb445]
00d53fc3  bb0d000000              MOV EBX,0xd
00d53fc8  488d8c2408010000        LEA RCX,[RSP + 0x108]
00d53fd0  bf01000000              MOV EDI,0x1
00d53fd5  4889fe                  MOV RSI,RDI
00d53fd8  e823937aff              CALL 0x004fd300
00d53fdd  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d53fe5  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d53fed  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d53ff2  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d53ffa  488b0a                  MOV RCX,qword ptr [RDX]
00d53ffd  ffd1                    CALL RCX
00d53fff  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d54007  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d5400f  4881c440010000          ADD RSP,0x140
00d54016  5d                      POP RBP
00d54017  c3                      RET
00d54018  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00d54020  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d54028  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d5402d  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d54035  488b02                  MOV RAX,qword ptr [RDX]
00d54038  ffd0                    CALL RAX
00d5403a  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d54042  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d5404a  4881c440010000          ADD RSP,0x140
00d54051  5d                      POP RBP
00d54052  c3                      RET
00d54071  e8cadc71ff              CALL 0x00471d40
00d54076  e945f8ffff              JMP 0x00d538c0
