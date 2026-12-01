// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/location_info_repo::app/internal/web/repository/api_repo/location_info_repo.(*repo).GetResult
// function_id: FUNC-0xe43a00
// entry: 0xe43a00  body_end(excl): 0xe44144
// instructions: 323

00e43a00  4c8da42470ffffff        LEA R12,[RSP + -0x90]
00e43a08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e43a0c  0f86f7060000            JBE 0x00e44109
00e43a12  55                      PUSH RBP
00e43a13  4889e5                  MOV RBP,RSP
00e43a16  4881ec08010000          SUB RSP,0x108
00e43a1d  66440fd6bc2400010000    MOVQ qword ptr [RSP + 0x100],XMM15
00e43a27  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e43a2f  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e43a37  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00e43a3f  4889bc2430010000        MOV qword ptr [RSP + 0x130],RDI
00e43a47  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e43a4c  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e43a55  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e43a5e  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e43a67  e854feffff              CALL 0x00e438c0
00e43a6c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e43a74  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e43a7c  b906000000              MOV ECX,0x6
00e43a81  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e43a89  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00e43a91  e84a7674ff              CALL 0x0058b0e0
00e43a96  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e43a9e  488d3d87552c00          LEA RDI,[0x110902c]
00e43aa5  be18000000              MOV ESI,0x18
00e43aaa  4c8d055e6f2a00          LEA R8,[0x10eaa0f]
00e43ab1  41b904000000            MOV R9D,0x4
00e43ab7  4989c2                  MOV R10,RAX
00e43aba  4989db                  MOV R11,RBX
00e43abd  31c0                    XOR EAX,EAX
00e43abf  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e43ac7  e8145b61ff              CALL 0x004595e0
00e43acc  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e43ad1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e43ad9  488d05a6792b00          LEA RAX,[0x10fb486]
00e43ae0  bb0d000000              MOV EBX,0xd
00e43ae5  e8f6fdffff              CALL 0x00e438e0
00e43aea  488d1dcf524501          LEA RBX,[0x2298dc0]
00e43af1  4889c1                  MOV RCX,RAX
00e43af4  488d05b5cccb00          LEA RAX,[0x1b007b0]
00e43afb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e43b00  e85baf6fff              CALL 0x0053ea60
00e43b05  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e43b0d  c644244f01              MOV byte ptr [RSP + 0x4f],0x1
00e43b12  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e43b1a  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e43b1f  488d353e582a00          LEA RSI,[0x10e9364]
00e43b26  41b803000000            MOV R8D,0x3
00e43b2c  e80f47ecff              CALL 0x00d08240
00e43b31  90                      NOP
00e43b32  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00e43b3a  488b0d8feb3f01          MOV RCX,qword ptr [0x022426d0]
00e43b41  488b1590eb3f01          MOV RDX,qword ptr [0x022426d8]
00e43b48  48894858                MOV qword ptr [RAX + 0x58],RCX
00e43b4c  833d8d5a450100          CMP dword ptr [0x022995e0],0x0
00e43b53  7410                    JZ 0x00e43b65
00e43b55  e8660163ff              CALL 0x00473cc0
00e43b5a  498913                  MOV qword ptr [R11],RDX
00e43b5d  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00e43b61  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e43b65  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e43b6d  48895060                MOV qword ptr [RAX + 0x60],RDX
00e43b71  48c78424d000000000000000  MOV qword ptr [RSP + 0xd0],0x0
00e43b7d  488d055c641900          LEA RAX,[0xfd9fe0]
00e43b84  e8f7e75cff              CALL 0x00412380
00e43b89  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e43b91  488d0d281ceeff          LEA RCX,[0xd257c0]
00e43b98  488908                  MOV qword ptr [RAX],RCX
00e43b9b  488d055ef51a00          LEA RAX,[0xff3100]
00e43ba2  e8d9e75cff              CALL 0x00412380
00e43ba7  48c7400818000000        MOV qword ptr [RAX + 0x8],0x18
00e43baf  488d0d76542c00          LEA RCX,[0x110902c]
00e43bb6  488908                  MOV qword ptr [RAX],RCX
00e43bb9  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00e43bc1  488d0dbe782b00          LEA RCX,[0x10fb486]
00e43bc8  48894810                MOV qword ptr [RAX + 0x10],RCX
00e43bcc  833d0d5a450100          CMP dword ptr [0x022995e0],0x0
00e43bd3  750b                    JNZ 0x00e43be0
00e43bd5  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e43bdd  eb19                    JMP 0x00e43bf8
00e43be0  e8db0063ff              CALL 0x00473cc0
00e43be5  498903                  MOV qword ptr [R11],RAX
00e43be8  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e43bf0  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e43bf4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e43bf8  48894208                MOV qword ptr [RDX + 0x8],RAX
00e43bfc  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e43c04  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e43c0c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00e43c13  4c8d4301                LEA R8,[RBX + 0x1]
00e43c17  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00e43c1e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00e43c25  4c39c1                  CMP RCX,R8
00e43c28  7327                    JNC 0x00e43c51
00e43c2a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e43c32  4c89c3                  MOV RBX,R8
00e43c35  bf01000000              MOV EDI,0x1
00e43c3a  488d35df0b1400          LEA RSI,[0xf84820]
00e43c41  e89a1a61ff              CALL 0x004556e0
00e43c46  4989d8                  MOV R8,RBX
00e43c49  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e43c51  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00e43c59  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e43c61  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e43c66  4929d8                  SUB R8,RBX
00e43c69  4989d9                  MOV R9,RBX
00e43c6c  4829cb                  SUB RBX,RCX
00e43c6f  49c1e103                SHL R9,0x3
00e43c73  48c1fb3f                SAR RBX,0x3f
00e43c77  4921d9                  AND R9,RBX
00e43c7a  4a8d1c08                LEA RBX,[RAX + R9*0x1]
00e43c7e  488dbc24d0000000        LEA RDI,[RSP + 0xd0]
00e43c86  be01000000              MOV ESI,0x1
00e43c8b  488d058e0b1400          LEA RAX,[0xf84820]
00e43c92  4c89c1                  MOV RCX,R8
00e43c95  e8c64f5dff              CALL 0x00418c60
00e43c9a  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e43c9f  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e43ca7  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00e43cae  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e43cb6  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00e43cbd  833d1c59450100          CMP dword ptr [0x022995e0],0x0
00e43cc4  750a                    JNZ 0x00e43cd0
00e43cc6  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e43cce  eb1b                    JMP 0x00e43ceb
00e43cd0  e8ebff62ff              CALL 0x00473cc0
00e43cd5  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e43cdd  49890b                  MOV qword ptr [R11],RCX
00e43ce0  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00e43ce7  49895308                MOV qword ptr [R11 + 0x8],RDX
00e43ceb  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00e43cf2  e86968ecff              CALL 0x00d0a560
00e43cf7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e43d00  4885ff                  TEST RDI,RDI
00e43d03  0f8478010000            JZ 0x00e43e81
00e43d09  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00e43d11  48897c2470              MOV qword ptr [RSP + 0x70],RDI
00e43d16  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e43d1a  4889f0                  MOV RAX,RSI
00e43d1d  ffd1                    CALL RCX
00e43d1f  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e43d27  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e43d2f  488d054ab71000          LEA RAX,[0xf4f480]
00e43d36  e845e65cff              CALL 0x00412380
00e43d3b  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e43d43  488d0d76670f00          LEA RCX,[0xf3a4c0]
00e43d4a  488908                  MOV qword ptr [RAX],RCX
00e43d4d  488d156c0bcb00          LEA RDX,[0x1af48c0]
00e43d54  48895008                MOV qword ptr [RAX + 0x8],RDX
00e43d58  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e43d60  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e43d68  e8b3bf5cff              CALL 0x0040fd20
00e43d6d  488d0d4c670f00          LEA RCX,[0xf3a4c0]
00e43d74  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e43d7c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e43d80  833d5958450100          CMP dword ptr [0x022995e0],0x0
00e43d87  7410                    JZ 0x00e43d99
00e43d89  e832ff62ff              CALL 0x00473cc0
00e43d8e  498903                  MOV qword ptr [R11],RAX
00e43d91  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e43d95  49897308                MOV qword ptr [R11 + 0x8],RSI
00e43d99  48894218                MOV qword ptr [RDX + 0x18],RAX
00e43d9d  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e43da5  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e43daa  e871bf5cff              CALL 0x0040fd20
00e43daf  488d0d0a670f00          LEA RCX,[0xf3a4c0]
00e43db6  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e43dbe  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e43dc2  833d1758450100          CMP dword ptr [0x022995e0],0x0
00e43dc9  7410                    JZ 0x00e43ddb
00e43dcb  e8f0fe62ff              CALL 0x00473cc0
00e43dd0  498903                  MOV qword ptr [R11],RAX
00e43dd3  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e43dd7  4d894308                MOV qword ptr [R11 + 0x8],R8
00e43ddb  48894228                MOV qword ptr [RDX + 0x28],RAX
00e43ddf  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e43de7  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e43def  4889d1                  MOV RCX,RDX
00e43df2  bf03000000              MOV EDI,0x3
00e43df7  4889fe                  MOV RSI,RDI
00e43dfa  e8a180edff              CALL 0x00d1bea0
00e43dff  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e43e04  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e43e0c  488d0d42932c00          LEA RCX,[0x110d155]
00e43e13  bf1b000000              MOV EDI,0x1b
00e43e18  e82334c1ff              CALL 0x00a57240
00e43e1d  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e43e26  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e43e2e  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e43e36  48c744245089270000      MOV qword ptr [RSP + 0x50],0x2789
00e43e3f  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e43e44  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e43e4c  4c8b02                  MOV R8,qword ptr [RDX]
00e43e4f  41ffd0                  CALL R8
00e43e52  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e43e57  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e43e5f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e43e67  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00e43e6f  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e43e77  4881c408010000          ADD RSP,0x108
00e43e7e  5d                      POP RBP
00e43e7f  90                      NOP
00e43e80  c3                      RET
00e43e81  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e43e86  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e43e8e  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e43e93  488d05861f1d00          LEA RAX,[0x1015e20]
00e43e9a  e8e1e45cff              CALL 0x00412380
00e43e9f  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e43ea7  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e43eac  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e43eb1  488d3d28a00d00          LEA RDI,[0xf1dee0]
00e43eb8  4889c6                  MOV RSI,RAX
00e43ebb  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e43ec3  e838756dff              CALL 0x0051b400
00e43ec8  4885c0                  TEST RAX,RAX
00e43ecb  0f8483010000            JZ 0x00e44054
00e43ed1  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e43ed9  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e43ede  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e43ee2  4889d8                  MOV RAX,RBX
00e43ee5  ffd1                    CALL RCX
00e43ee7  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e43eef  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e43ef7  488d0582b51000          LEA RAX,[0xf4f480]
00e43efe  6690                    NOP
00e43f00  e87be45cff              CALL 0x00412380
00e43f05  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e43f0d  488d0dac650f00          LEA RCX,[0xf3a4c0]
00e43f14  488908                  MOV qword ptr [RAX],RCX
00e43f17  488d15b209cb00          LEA RDX,[0x1af48d0]
00e43f1e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e43f22  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e43f2a  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e43f32  e8e9bd5cff              CALL 0x0040fd20
00e43f37  488d0d82650f00          LEA RCX,[0xf3a4c0]
00e43f3e  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e43f46  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e43f4a  833d8f56450100          CMP dword ptr [0x022995e0],0x0
00e43f51  7410                    JZ 0x00e43f63
00e43f53  e868fd62ff              CALL 0x00473cc0
00e43f58  498903                  MOV qword ptr [R11],RAX
00e43f5b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e43f5f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e43f63  48894218                MOV qword ptr [RDX + 0x18],RAX
00e43f67  31c0                    XOR EAX,EAX
00e43f69  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e43f71  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e43f76  e8855861ff              CALL 0x00459800
00e43f7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e43f80  e89bbd5cff              CALL 0x0040fd20
00e43f85  488d1534650f00          LEA RDX,[0xf3a4c0]
00e43f8c  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e43f94  48895120                MOV qword ptr [RCX + 0x20],RDX
00e43f98  833d4156450100          CMP dword ptr [0x022995e0],0x0
00e43f9f  90                      NOP
00e43fa0  7410                    JZ 0x00e43fb2
00e43fa2  e819fd62ff              CALL 0x00473cc0
00e43fa7  498903                  MOV qword ptr [R11],RAX
00e43faa  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e43fae  49895308                MOV qword ptr [R11 + 0x8],RDX
00e43fb2  48894128                MOV qword ptr [RCX + 0x28],RAX
00e43fb6  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e43fbe  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e43fc6  bf03000000              MOV EDI,0x3
00e43fcb  4889fe                  MOV RSI,RDI
00e43fce  e8cd7eedff              CALL 0x00d1bea0
00e43fd3  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e43fd8  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e43fe0  488d0d03932d00          LEA RCX,[0x111d2ea]
00e43fe7  bf26000000              MOV EDI,0x26
00e43fec  e84f32c1ff              CALL 0x00a57240
00e43ff1  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e43ffa  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e44002  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e4400a  48c74424508a270000      MOV qword ptr [RSP + 0x50],0x278a
00e44013  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e44018  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e44020  4c8b02                  MOV R8,qword ptr [RDX]
00e44023  41ffd0                  CALL R8
00e44026  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e4402b  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e44033  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4403b  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00e44043  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e4404b  4881c408010000          ADD RSP,0x108
00e44052  5d                      POP RBP
00e44053  c3                      RET
00e44054  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e4405c  488b5a38                MOV RBX,qword ptr [RDX + 0x38]
00e44060  488b4a40                MOV RCX,qword ptr [RDX + 0x40]
00e44064  488b7a28                MOV RDI,qword ptr [RDX + 0x28]
00e44068  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00e4406c  31c0                    XOR EAX,EAX
00e4406e  e80d5461ff              CALL 0x00459480
00e44073  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4407b  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e44083  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e4408c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e44095  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e4409a  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e440a2  4c8b02                  MOV R8,qword ptr [RDX]
00e440a5  41ffd0                  CALL R8
00e440a8  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e440ad  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e440b5  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e440bd  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e440c5  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00e440cd  4881c408010000          ADD RSP,0x108
00e440d4  5d                      POP RBP
00e440d5  c3                      RET
00e44109  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4410e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e44113  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e44118  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e4411d  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e44122  e8b9dc62ff              CALL 0x00471de0
00e44127  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4412c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e44131  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e44136  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e4413b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e44140  e9bbf8ffff              JMP 0x00e43a00
