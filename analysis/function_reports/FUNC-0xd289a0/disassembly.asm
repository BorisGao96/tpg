// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).GetFreqInfo
// function_id: FUNC-0xd289a0
// entry: 0xd289a0  body_end(excl): 0xd2969b
// instructions: 581

00d289a0  4c8da424e0feffff        LEA R12,[RSP + -0x120]
00d289a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d289ac  0f86c20c0000            JBE 0x00d29674
00d289b2  55                      PUSH RBP
00d289b3  4889e5                  MOV RBP,RSP
00d289b6  4881ec98010000          SUB RSP,0x198
00d289bd  66440fd6bc2490010000    MOVQ qword ptr [RSP + 0x190],XMM15
00d289c7  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00d289cf  48899c24f0010000        MOV qword ptr [RSP + 0x1f0],RBX
00d289d7  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d289df  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d289e4  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d289ed  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d289f6  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d289ff  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d28a08  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d28a11  488d0548953100          LEA RAX,[0x1041f60]
00d28a18  e863996eff              CALL 0x00412380
00d28a1d  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d28a25  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d28a2d  488d056c943100          LEA RAX,[0x1041ea0]
00d28a34  e887706eff              CALL 0x0040fac0
00d28a39  4889c3                  MOV RBX,RAX
00d28a3c  488d055d943100          LEA RAX,[0x1041ea0]
00d28a43  e818927fff              CALL 0x00521c60
00d28a48  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d28a50  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d28a55  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d28a5a  4889c7                  MOV RDI,RAX
00d28a5d  4889de                  MOV RSI,RBX
00d28a60  31c0                    XOR EAX,EAX
00d28a62  488d1d0f5e3d00          LEA RBX,[0x10fe878]
00d28a69  b910000000              MOV ECX,0x10
00d28a6e  e80d0a73ff              CALL 0x00459480
00d28a73  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00d28a7b  488b11                  MOV RDX,qword ptr [RCX]
00d28a7e  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d28a82  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00d28a86  4889c7                  MOV RDI,RAX
00d28a89  4889f0                  MOV RAX,RSI
00d28a8c  4989d8                  MOV R8,RBX
00d28a8f  4889fb                  MOV RBX,RDI
00d28a92  4c89c1                  MOV RCX,R8
00d28a95  ffd2                    CALL RDX
00d28a97  4885db                  TEST RBX,RBX
00d28a9a  742d                    JZ 0x00d28ac9
00d28a9c  4889d9                  MOV RCX,RBX
00d28a9f  4889c3                  MOV RBX,RAX
00d28aa2  31c0                    XOR EAX,EAX
00d28aa4  e8170f73ff              CALL 0x004599c0
00d28aa9  488d3d30c51e00          LEA RDI,[0xf14fe0]
00d28ab0  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d28ab8  e843297fff              CALL 0x0051b400
00d28abd  0f1f00                  NOP dword ptr [RAX]
00d28ac0  4885c0                  TEST RAX,RAX
00d28ac3  0f84d90a0000            JZ 0x00d295a2
00d28ac9  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d28ad1  488b9c24f0010000        MOV RBX,qword ptr [RSP + 0x1f0]
00d28ad9  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d28ae1  488d3d22493d00          LEA RDI,[0x10fd40a]
00d28ae8  be0f000000              MOV ESI,0xf
00d28aed  e8cefdffff              CALL 0x00d288c0
00d28af2  4889d9                  MOV RCX,RBX
00d28af5  488d3db6da3d00          LEA RDI,[0x11065b2]
00d28afc  be16000000              MOV ESI,0x16
00d28b01  4889c3                  MOV RBX,RAX
00d28b04  31c0                    XOR EAX,EAX
00d28b06  e8750973ff              CALL 0x00459480
00d28b0b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d28b13  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d28b18  488d05eb483d00          LEA RAX,[0x10fd40a]
00d28b1f  bb0f000000              MOV EBX,0xf
00d28b24  e877fcffff              CALL 0x00d287a0
00d28b29  488d1d90025701          LEA RBX,[0x2298dc0]
00d28b30  4889c1                  MOV RCX,RAX
00d28b33  488d05767cdd00          LEA RAX,[0x1b007b0]
00d28b3a  e8215f81ff              CALL 0x0053ea60
00d28b3f  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d28b47  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d28b4c  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d28b54  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d28b59  488d3597133c00          LEA RSI,[0x10e9ef7]
00d28b60  41b804000000            MOV R8D,0x4
00d28b66  e8d5f6fdff              CALL 0x00d08240
00d28b6b  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d28b73  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d28b78  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d28b7d  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d28b85  e836726eff              CALL 0x0040fdc0
00d28b8a  488d1d4f082000          LEA RBX,[0xf293e0]
00d28b91  4889c1                  MOV RCX,RAX
00d28b94  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d28b9c  0f1f4000                NOP dword ptr [RAX]
00d28ba0  e8dbf9fdff              CALL 0x00d08580
00d28ba5  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d28bad  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d28bb1  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d28bb5  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d28bbd  90                      NOP
00d28bbe  90                      NOP
00d28bbf  bb0c000000              MOV EBX,0xc
00d28bc4  488d05d20f3d00          LEA RAX,[0x10f9b9d]
00d28bcb  e83087a1ff              CALL 0x00741300
00d28bd0  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d28bd8  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d28be0  488d05194c2200          LEA RAX,[0xf4d800]
00d28be7  e894976eff              CALL 0x00412380
00d28bec  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d28bf4  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d28bfc  488d1585553d00          LEA RDX,[0x10fe188]
00d28c03  488910                  MOV qword ptr [RAX],RDX
00d28c06  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d28c0e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d28c16  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d28c1e  488d053bfd3000          LEA RAX,[0x1038960]
00d28c25  e836f26eff              CALL 0x00417e60
00d28c2a  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d28c32  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d28c3a  833d9f09570100          CMP dword ptr [0x022995e0],0x0
00d28c41  750a                    JNZ 0x00d28c4d
00d28c43  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d28c4b  eb17                    JMP 0x00d28c64
00d28c4d  e86eb074ff              CALL 0x00473cc0
00d28c52  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d28c5a  49890b                  MOV qword ptr [R11],RCX
00d28c5d  488b10                  MOV RDX,qword ptr [RAX]
00d28c60  49895308                MOV qword ptr [R11 + 0x8],RDX
00d28c64  488908                  MOV qword ptr [RAX],RCX
00d28c67  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d28c6f  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d28c77  e8641fffff              CALL 0x00d1abe0
00d28c7c  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d28c81  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d28c89  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d28c91  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d28c95  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d28c99  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00d28ca1  90                      NOP
00d28ca2  488d0560313d00          LEA RAX,[0x10fbe09]
00d28ca9  bb0e000000              MOV EBX,0xe
00d28cae  e84d86a1ff              CALL 0x00741300
00d28cb3  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d28cbb  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d28cc3  488d05364b2200          LEA RAX,[0xf4d800]
00d28cca  e8b1966eff              CALL 0x00412380
00d28ccf  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d28cd4  48894808                MOV qword ptr [RAX + 0x8],RCX
00d28cd8  833d0109570100          CMP dword ptr [0x022995e0],0x0
00d28cdf  90                      NOP
00d28ce0  750a                    JNZ 0x00d28cec
00d28ce2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d28cea  eb10                    JMP 0x00d28cfc
00d28cec  e8afaf74ff              CALL 0x00473ca0
00d28cf1  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d28cf9  498913                  MOV qword ptr [R11],RDX
00d28cfc  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d28d04  488910                  MOV qword ptr [RAX],RDX
00d28d07  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d28d0f  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d28d17  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d28d1f  488d053afc3000          LEA RAX,[0x1038960]
00d28d26  e835f16eff              CALL 0x00417e60
00d28d2b  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d28d33  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d28d3b  833d9e08570100          CMP dword ptr [0x022995e0],0x0
00d28d42  750a                    JNZ 0x00d28d4e
00d28d44  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d28d4c  eb17                    JMP 0x00d28d65
00d28d4e  e86daf74ff              CALL 0x00473cc0
00d28d53  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d28d5b  49890b                  MOV qword ptr [R11],RCX
00d28d5e  488b10                  MOV RDX,qword ptr [RAX]
00d28d61  49895308                MOV qword ptr [R11 + 0x8],RDX
00d28d65  488908                  MOV qword ptr [RAX],RCX
00d28d68  488b0d61995101          MOV RCX,qword ptr [0x022426d0]
00d28d6f  488b1562995101          MOV RDX,qword ptr [0x022426d8]
00d28d76  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d28d7e  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d28d82  833d5708570100          CMP dword ptr [0x022995e0],0x0
00d28d89  7410                    JZ 0x00d28d9b
00d28d8b  e830af74ff              CALL 0x00473cc0
00d28d90  498913                  MOV qword ptr [R11],RDX
00d28d93  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d28d97  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d28d9b  48895360                MOV qword ptr [RBX + 0x60],RDX
00d28d9f  90                      NOP
00d28da0  48c7437801000000        MOV qword ptr [RBX + 0x78],0x1
00d28da8  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d28db4  488d0525122b00          LEA RAX,[0xfd9fe0]
00d28dbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d28dc0  e8bb956eff              CALL 0x00412380
00d28dc5  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d28dcd  488d0decc9ffff          LEA RCX,[0xd257c0]
00d28dd4  488908                  MOV qword ptr [RAX],RCX
00d28dd7  488d0522a32c00          LEA RAX,[0xff3100]
00d28dde  6690                    NOP
00d28de0  e89b956eff              CALL 0x00412380
00d28de5  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d28dea  48894808                MOV qword ptr [RAX + 0x8],RCX
00d28dee  833deb07570100          CMP dword ptr [0x022995e0],0x0
00d28df5  750b                    JNZ 0x00d28e02
00d28df7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d28dff  90                      NOP
00d28e00  eb10                    JMP 0x00d28e12
00d28e02  e899ae74ff              CALL 0x00473ca0
00d28e07  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d28e0f  498913                  MOV qword ptr [R11],RDX
00d28e12  488910                  MOV qword ptr [RAX],RDX
00d28e15  48c740180f000000        MOV qword ptr [RAX + 0x18],0xf
00d28e1d  488d15e6453d00          LEA RDX,[0x10fd40a]
00d28e24  48895010                MOV qword ptr [RAX + 0x10],RDX
00d28e28  833db107570100          CMP dword ptr [0x022995e0],0x0
00d28e2f  750f                    JNZ 0x00d28e40
00d28e31  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d28e39  eb1d                    JMP 0x00d28e58
00d28e40  e87bae74ff              CALL 0x00473cc0
00d28e45  498903                  MOV qword ptr [R11],RAX
00d28e48  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d28e50  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d28e54  4d894308                MOV qword ptr [R11 + 0x8],R8
00d28e58  48894208                MOV qword ptr [RDX + 0x8],RAX
00d28e5c  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d28e64  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d28e6c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d28e73  4c8d4301                LEA R8,[RBX + 0x1]
00d28e77  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d28e7e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d28e85  4c39c1                  CMP RCX,R8
00d28e88  7327                    JNC 0x00d28eb1
00d28e8a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d28e92  4c89c3                  MOV RBX,R8
00d28e95  bf01000000              MOV EDI,0x1
00d28e9a  488d357fb92500          LEA RSI,[0xf84820]
00d28ea1  e83ac872ff              CALL 0x004556e0
00d28ea6  4989d8                  MOV R8,RBX
00d28ea9  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d28eb1  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d28eb9  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d28ebe  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d28ec6  4889da                  MOV RDX,RBX
00d28ec9  4829cb                  SUB RBX,RCX
00d28ecc  4929d0                  SUB R8,RDX
00d28ecf  48c1e203                SHL RDX,0x3
00d28ed3  48c1fb3f                SAR RBX,0x3f
00d28ed7  4821da                  AND RDX,RBX
00d28eda  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d28ede  488dbc24c8000000        LEA RDI,[RSP + 0xc8]
00d28ee6  be01000000              MOV ESI,0x1
00d28eeb  488d052eb92500          LEA RAX,[0xf84820]
00d28ef2  4c89c1                  MOV RCX,R8
00d28ef5  e866fd6eff              CALL 0x00418c60
00d28efa  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d28eff  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d28f07  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d28f0e  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d28f16  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d28f1d  833dbc06570100          CMP dword ptr [0x022995e0],0x0
00d28f24  750a                    JNZ 0x00d28f30
00d28f26  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d28f2e  eb1b                    JMP 0x00d28f4b
00d28f30  e88bad74ff              CALL 0x00473cc0
00d28f35  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d28f3d  49890b                  MOV qword ptr [R11],RCX
00d28f40  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d28f47  49895308                MOV qword ptr [R11 + 0x8],RDX
00d28f4b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d28f52  e80916feff              CALL 0x00d0a560
00d28f57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d28f60  4885ff                  TEST RDI,RDI
00d28f63  0f84e2010000            JZ 0x00d2914b
00d28f69  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d28f71  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d28f76  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d28f7a  4889f0                  MOV RAX,RSI
00d28f7d  ffd1                    CALL RCX
00d28f7f  488d0d024f3d00          LEA RCX,[0x10fde88]
00d28f86  bf10000000              MOV EDI,0x10
00d28f8b  e870c27eff              CALL 0x00515200
00d28f90  4885c0                  TEST RAX,RAX
00d28f93  0f8db1000000            JGE 0x00d2904a
00d28f99  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d28f9e  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d28fa2  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d28faa  ffd1                    CALL RCX
00d28fac  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d28fb4  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d28fbc  488d055d332200          LEA RAX,[0xf4c320]
00d28fc3  e8b8936eff              CALL 0x00412380
00d28fc8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d28fd0  488d0de9142100          LEA RCX,[0xf3a4c0]
00d28fd7  488908                  MOV qword ptr [RAX],RCX
00d28fda  488d15efb7dc00          LEA RDX,[0x1af47d0]
00d28fe1  48895008                MOV qword ptr [RAX + 0x8],RDX
00d28fe5  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d28fed  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d28ff5  e8266d6eff              CALL 0x0040fd20
00d28ffa  488d0dbf142100          LEA RCX,[0xf3a4c0]
00d29001  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d29009  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2900d  833dcc05570100          CMP dword ptr [0x022995e0],0x0
00d29014  7410                    JZ 0x00d29026
00d29016  e8a5ac74ff              CALL 0x00473cc0
00d2901b  498903                  MOV qword ptr [R11],RAX
00d2901e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d29022  4d894308                MOV qword ptr [R11 + 0x8],R8
00d29026  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2902a  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d29032  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d2903a  4889d1                  MOV RCX,RDX
00d2903d  bf02000000              MOV EDI,0x2
00d29042  4889fe                  MOV RSI,RDI
00d29045  e8562effff              CALL 0x00d1bea0
00d2904a  e8d1f1d2ff              CALL 0x00a58220
00d2904f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d29057  488d0522cb2d00          LEA RAX,[0x1005b80]
00d2905e  6690                    NOP
00d29060  e81b936eff              CALL 0x00412380
00d29065  48c7400826000000        MOV qword ptr [RAX + 0x8],0x26
00d2906d  488d0d50423f00          LEA RCX,[0x111d2c4]
00d29074  488908                  MOV qword ptr [RAX],RCX
00d29077  833d6205570100          CMP dword ptr [0x022995e0],0x0
00d2907e  6690                    NOP
00d29080  750a                    JNZ 0x00d2908c
00d29082  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d2908a  eb10                    JMP 0x00d2909c
00d2908c  e80fac74ff              CALL 0x00473ca0
00d29091  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d29099  49890b                  MOV qword ptr [R11],RCX
00d2909c  48894810                MOV qword ptr [RAX + 0x10],RCX
00d290a0  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d290a8  0f1001                  MOVUPS XMM0,xmmword ptr [RCX]
00d290ab  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d290b3  0f104110                MOVUPS XMM0,xmmword ptr [RCX + 0x10]
00d290b7  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d290bf  0f104120                MOVUPS XMM0,xmmword ptr [RCX + 0x20]
00d290c3  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d290cb  488d0d4ed4dc00          LEA RCX,[0x1af6520]
00d290d2  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d290da  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d290e2  48c7442438cb270000      MOV qword ptr [RSP + 0x38],0x27cb
00d290eb  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d290f0  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d290f8  488b02                  MOV RAX,qword ptr [RDX]
00d290fb  ffd0                    CALL RAX
00d290fd  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d29105  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d2910a  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d29112  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d2911a  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d29122  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2912a  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d29132  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d2913a  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d29142  4881c498010000          ADD RSP,0x198
00d29149  5d                      POP RBP
00d2914a  c3                      RET
00d2914b  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d29150  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d29155  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d2915d  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d29165  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d2916d  e8ee27ffff              CALL 0x00d1b960
00d29172  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d2917a  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d29183  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d2918c  488d0d2d132100          LEA RCX,[0xf3a4c0]
00d29193  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d2919b  488d153eb6dc00          LEA RDX,[0x1af47e0]
00d291a2  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d291aa  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d291b2  31c0                    XOR EAX,EAX
00d291b4  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d291b9  e8420673ff              CALL 0x00459800
00d291be  6690                    NOP
00d291c0  e85b6b6eff              CALL 0x0040fd20
00d291c5  488d0df4122100          LEA RCX,[0xf3a4c0]
00d291cc  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d291d4  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d291dc  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d291e4  488d9c2440010000        LEA RBX,[RSP + 0x140]
00d291ec  bf02000000              MOV EDI,0x2
00d291f1  4889f9                  MOV RCX,RDI
00d291f4  e847b7daff              CALL 0x00ad4940
00d291f9  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d29201  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d29206  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2920b  488d3dcebd1e00          LEA RDI,[0xf14fe0]
00d29212  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d2921a  e8e1217fff              CALL 0x0051b400
00d2921f  90                      NOP
00d29220  4885c0                  TEST RAX,RAX
00d29223  7524                    JNZ 0x00d29249
00d29225  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2922d  4c8b02                  MOV R8,qword ptr [RDX]
00d29230  4d85c0                  TEST R8,R8
00d29233  0f8448020000            JZ 0x00d29481
00d29239  0f1f8000000000          NOP dword ptr [RAX]
00d29240  4885c0                  TEST RAX,RAX
00d29243  0f849c000000            JZ 0x00d292e5
00d29249  488d05d0302200          LEA RAX,[0xf4c320]
00d29250  e82b916eff              CALL 0x00412380
00d29255  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d2925d  488d0d5c122100          LEA RCX,[0xf3a4c0]
00d29264  488908                  MOV qword ptr [RAX],RCX
00d29267  488d1582b5dc00          LEA RDX,[0x1af47f0]
00d2926e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d29272  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d2927a  31c0                    XOR EAX,EAX
00d2927c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d29281  e87a0573ff              CALL 0x00459800
00d29286  e8956a6eff              CALL 0x0040fd20
00d2928b  488d0d2e122100          LEA RCX,[0xf3a4c0]
00d29292  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2929a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2929e  833d3b03570100          CMP dword ptr [0x022995e0],0x0
00d292a5  7410                    JZ 0x00d292b7
00d292a7  e814aa74ff              CALL 0x00473cc0
00d292ac  498903                  MOV qword ptr [R11],RAX
00d292af  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d292b3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d292b7  48894218                MOV qword ptr [RDX + 0x18],RAX
00d292bb  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d292c3  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d292cb  4889d1                  MOV RCX,RDX
00d292ce  bf02000000              MOV EDI,0x2
00d292d3  4889fe                  MOV RSI,RDI
00d292d6  e8c52bffff              CALL 0x00d1bea0
00d292db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d292e0  e99d000000              JMP 0x00d29382
00d292e5  4d85c0                  TEST R8,R8
00d292e8  0f8494000000            JZ 0x00d29382
00d292ee  488d052b302200          LEA RAX,[0xf4c320]
00d292f5  e886906eff              CALL 0x00412380
00d292fa  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d29302  488d0db7112100          LEA RCX,[0xf3a4c0]
00d29309  488908                  MOV qword ptr [RAX],RCX
00d2930c  488d0dedb4dc00          LEA RCX,[0x1af4800]
00d29313  48894808                MOV qword ptr [RAX + 0x8],RCX
00d29317  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d2931f  488b11                  MOV RDX,qword ptr [RCX]
00d29322  4889d0                  MOV RAX,RDX
00d29325  e876696eff              CALL 0x0040fca0
00d2932a  488d0d0f132100          LEA RCX,[0xf3a640]
00d29331  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d29339  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2933d  833d9c02570100          CMP dword ptr [0x022995e0],0x0
00d29344  7410                    JZ 0x00d29356
00d29346  e875a974ff              CALL 0x00473cc0
00d2934b  498903                  MOV qword ptr [R11],RAX
00d2934e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d29352  4d894308                MOV qword ptr [R11 + 0x8],R8
00d29356  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2935a  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d29362  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d2936a  4889d1                  MOV RCX,RDX
00d2936d  bf02000000              MOV EDI,0x2
00d29372  4889fe                  MOV RSI,RDI
00d29375  e8262bffff              CALL 0x00d1bea0
00d2937a  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d29382  e899eed2ff              CALL 0x00a58220
00d29387  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d2938f  488d05eac72d00          LEA RAX,[0x1005b80]
00d29396  e8e58f6eff              CALL 0x00412380
00d2939b  48c7400826000000        MOV qword ptr [RAX + 0x8],0x26
00d293a3  488d0d1a3f3f00          LEA RCX,[0x111d2c4]
00d293aa  488908                  MOV qword ptr [RAX],RCX
00d293ad  833d2c02570100          CMP dword ptr [0x022995e0],0x0
00d293b4  750c                    JNZ 0x00d293c2
00d293b6  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d293be  6690                    NOP
00d293c0  eb10                    JMP 0x00d293d2
00d293c2  e8d9a874ff              CALL 0x00473ca0
00d293c7  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d293cf  49890b                  MOV qword ptr [R11],RCX
00d293d2  48894810                MOV qword ptr [RAX + 0x10],RCX
00d293d6  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d293de  0f1001                  MOVUPS XMM0,xmmword ptr [RCX]
00d293e1  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d293e9  0f104110                MOVUPS XMM0,xmmword ptr [RCX + 0x10]
00d293ed  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d293f5  0f104120                MOVUPS XMM0,xmmword ptr [RCX + 0x20]
00d293f9  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d29401  488d0d18d1dc00          LEA RCX,[0x1af6520]
00d29408  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d29410  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d29418  48c7442438cc270000      MOV qword ptr [RSP + 0x38],0x27cc
00d29421  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d29426  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2942e  488b02                  MOV RAX,qword ptr [RDX]
00d29431  ffd0                    CALL RAX
00d29433  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d2943b  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d29440  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d29448  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d29450  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d29458  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d29460  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d29468  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d29470  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d29478  4881c498010000          ADD RSP,0x198
00d2947f  5d                      POP RBP
00d29480  c3                      RET
00d29481  31c0                    XOR EAX,EAX
00d29483  488d1dee533d00          LEA RBX,[0x10fe878]
00d2948a  b910000000              MOV ECX,0x10
00d2948f  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d29497  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d2949c  0f1f4000                NOP dword ptr [RAX]
00d294a0  e8dbff72ff              CALL 0x00459480
00d294a5  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d294ad  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d294b5  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d294ba  31c0                    XOR EAX,EAX
00d294bc  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d294c4  e8370373ff              CALL 0x00459800
00d294c9  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00d294d1  4c8b02                  MOV R8,qword ptr [RDX]
00d294d4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d294d8  4d8b4078                MOV R8,qword ptr [R8 + 0x78]
00d294dc  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d294e4  4889c7                  MOV RDI,RAX
00d294e7  4889de                  MOV RSI,RBX
00d294ea  4889d0                  MOV RAX,RDX
00d294ed  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d294f5  4c89c2                  MOV RDX,R8
00d294f8  49b8005847f80d000000    MOV R8,0xdf8475800
00d29502  ffd2                    CALL RDX
00d29504  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d2950c  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00d2950f  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d29517  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00d2951b  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d29523  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00d29527  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d2952f  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d29538  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d29541  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d29546  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d2954e  4c8b02                  MOV R8,qword ptr [RDX]
00d29551  41ffd0                  CALL R8
00d29554  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d2955c  4c8b5c2438              MOV R11,qword ptr [RSP + 0x38]
00d29561  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00d29569  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d29571  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00d29579  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d29581  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d29589  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d29591  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d29599  4881c498010000          ADD RSP,0x198
00d295a0  5d                      POP RBP
00d295a1  c3                      RET
00d295a2  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d295aa  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00d295ad  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00d295b5  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00d295b9  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00d295c1  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00d295c5  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00d295cd  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d295d6  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d295df  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00d295e7  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00d295ef  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d295f7  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00d295ff  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d29607  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00d2960f  4531c9                  XOR R9D,R9D
00d29612  4531d2                  XOR R10D,R10D
00d29615  4531db                  XOR R11D,R11D
00d29618  4881c498010000          ADD RSP,0x198
00d2961f  5d                      POP RBP
00d29620  c3                      RET
00d29674  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d29679  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d2967e  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d29683  e8588774ff              CALL 0x00471de0
00d29688  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d2968d  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d29692  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d29697  e904f3ffff              JMP 0x00d289a0
