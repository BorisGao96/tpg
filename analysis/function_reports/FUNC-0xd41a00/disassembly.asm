// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/pot_api_repo::app/internal/web/repository/api_repo/pot_api_repo.(*repo).GetResult
// function_id: FUNC-0xd41a00
// entry: 0xd41a00  body_end(excl): 0xd424bc
// instructions: 479

00d41a00  4c8da424b8feffff        LEA R12,[RSP + -0x148]
00d41a08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d41a0c  0f866f0a0000            JBE 0x00d42481
00d41a12  55                      PUSH RBP
00d41a13  4889e5                  MOV RBP,RSP
00d41a16  4881ecc0010000          SUB RSP,0x1c0
00d41a1d  66440fd6bc24b8010000    MOVQ qword ptr [RSP + 0x1b8],XMM15
00d41a27  4889b424f0010000        MOV qword ptr [RSP + 0x1f0],RSI
00d41a2f  4889bc24e8010000        MOV qword ptr [RSP + 0x1e8],RDI
00d41a37  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00d41a3f  48899c24d8010000        MOV qword ptr [RSP + 0x1d8],RBX
00d41a47  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d41a4c  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d41a55  48c784245001000000000000  MOV qword ptr [RSP + 0x150],0x0
00d41a61  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d41a6a  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d41a73  4889bc2430010000        MOV qword ptr [RSP + 0x130],RDI
00d41a7b  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00d41a83  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d41a8b  4889f3                  MOV RBX,RSI
00d41a8e  e88de26cff              CALL 0x0040fd20
00d41a93  4889c3                  MOV RBX,RAX
00d41a96  488d0503e42800          LEA RAX,[0xfcfea0]
00d41a9d  0f1f00                  NOP dword ptr [RAX]
00d41aa0  e8bb017eff              CALL 0x00521c60
00d41aa5  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d41aad  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d41ab2  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d41ab7  bf07000000              MOV EDI,0x7
00d41abc  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d41ac4  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d41acc  488d0dbe2b3b00          LEA RCX,[0x10f4691]
00d41ad3  e888fcffff              CALL 0x00d41760
00d41ad8  4889d9                  MOV RCX,RBX
00d41adb  488d3dd26b3b00          LEA RDI,[0x10f86b4]
00d41ae2  be0a000000              MOV ESI,0xa
00d41ae7  4889c3                  MOV RBX,RAX
00d41aea  31c0                    XOR EAX,EAX
00d41aec  e88f7971ff              CALL 0x00459480
00d41af1  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d41af9  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d41afe  488d058c2b3b00          LEA RAX,[0x10f4691]
00d41b05  bb07000000              MOV EBX,0x7
00d41b0a  e8d1fdffff              CALL 0x00d418e0
00d41b0f  488d1daa725501          LEA RBX,[0x2298dc0]
00d41b16  4889c1                  MOV RCX,RAX
00d41b19  488d0590ecdb00          LEA RAX,[0x1b007b0]
00d41b20  e83bcf7fff              CALL 0x0053ea60
00d41b25  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00d41b2d  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d41b32  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d41b3a  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d41b3f  488d35b1833a00          LEA RSI,[0x10e9ef7]
00d41b46  41b804000000            MOV R8D,0x4
00d41b4c  e8ef66fcff              CALL 0x00d08240
00d41b51  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d41b59  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d41b5d  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d41b61  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d41b69  90                      NOP
00d41b6a  90                      NOP
00d41b6b  bb0c000000              MOV EBX,0xc
00d41b70  488d0526803b00          LEA RAX,[0x10f9b9d]
00d41b77  e884f79fff              CALL 0x00741300
00d41b7c  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d41b84  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d41b8c  488d056dbc2000          LEA RAX,[0xf4d800]
00d41b93  e8e8076dff              CALL 0x00412380
00d41b98  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d41ba0  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d41ba8  488d0dd9c53b00          LEA RCX,[0x10fe188]
00d41baf  488908                  MOV qword ptr [RAX],RCX
00d41bb2  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d41bba  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00d41bc2  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00d41bca  488d058f6d2f00          LEA RAX,[0x1038960]
00d41bd1  e88a626dff              CALL 0x00417e60
00d41bd6  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d41bde  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d41be6  833df379550100          CMP dword ptr [0x022995e0],0x0
00d41bed  750a                    JNZ 0x00d41bf9
00d41bef  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d41bf7  eb17                    JMP 0x00d41c10
00d41bf9  e8c22073ff              CALL 0x00473cc0
00d41bfe  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d41c06  498913                  MOV qword ptr [R11],RDX
00d41c09  488b30                  MOV RSI,qword ptr [RAX]
00d41c0c  49897308                MOV qword ptr [R11 + 0x8],RSI
00d41c10  488910                  MOV qword ptr [RAX],RDX
00d41c13  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d41c1b  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00d41c20  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d41c25  e896e16cff              CALL 0x0040fdc0
00d41c2a  488d1daf771e00          LEA RBX,[0xf293e0]
00d41c31  4889c1                  MOV RCX,RAX
00d41c34  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d41c3c  0f1f4000                NOP dword ptr [RAX]
00d41c40  e83b69fcff              CALL 0x00d08580
00d41c45  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d41c4d  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d41c59  488d0580832900          LEA RAX,[0xfd9fe0]
00d41c60  e81b076dff              CALL 0x00412380
00d41c65  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d41c6d  488d154c3bfeff          LEA RDX,[0xd257c0]
00d41c74  488910                  MOV qword ptr [RAX],RDX
00d41c77  488d0582142b00          LEA RAX,[0xff3100]
00d41c7e  6690                    NOP
00d41c80  e8fb066dff              CALL 0x00412380
00d41c85  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d41c8a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d41c8e  833d4b79550100          CMP dword ptr [0x022995e0],0x0
00d41c95  750b                    JNZ 0x00d41ca2
00d41c97  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d41c9f  90                      NOP
00d41ca0  eb10                    JMP 0x00d41cb2
00d41ca2  e8f91f73ff              CALL 0x00473ca0
00d41ca7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d41caf  498913                  MOV qword ptr [R11],RDX
00d41cb2  488910                  MOV qword ptr [RAX],RDX
00d41cb5  48c7401807000000        MOV qword ptr [RAX + 0x18],0x7
00d41cbd  488d15cd293b00          LEA RDX,[0x10f4691]
00d41cc4  48895010                MOV qword ptr [RAX + 0x10],RDX
00d41cc8  833d1179550100          CMP dword ptr [0x022995e0],0x0
00d41ccf  750f                    JNZ 0x00d41ce0
00d41cd1  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d41cd9  eb1d                    JMP 0x00d41cf8
00d41ce0  e8db1f73ff              CALL 0x00473cc0
00d41ce5  498903                  MOV qword ptr [R11],RAX
00d41ce8  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d41cf0  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d41cf4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d41cf8  48894208                MOV qword ptr [RDX + 0x8],RAX
00d41cfc  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d41d04  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d41d0c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d41d13  4c8d4301                LEA R8,[RBX + 0x1]
00d41d17  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d41d1e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d41d25  4c39c1                  CMP RCX,R8
00d41d28  7327                    JNC 0x00d41d51
00d41d2a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d41d32  4c89c3                  MOV RBX,R8
00d41d35  bf01000000              MOV EDI,0x1
00d41d3a  488d35df2a2400          LEA RSI,[0xf84820]
00d41d41  e89a3971ff              CALL 0x004556e0
00d41d46  4989d8                  MOV R8,RBX
00d41d49  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d41d51  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d41d59  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d41d5e  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d41d66  4929d8                  SUB R8,RBX
00d41d69  4989d9                  MOV R9,RBX
00d41d6c  4829cb                  SUB RBX,RCX
00d41d6f  49c1e103                SHL R9,0x3
00d41d73  48c1fb3f                SAR RBX,0x3f
00d41d77  4921d9                  AND R9,RBX
00d41d7a  4a8d1c08                LEA RBX,[RAX + R9*0x1]
00d41d7e  488dbc24c8000000        LEA RDI,[RSP + 0xc8]
00d41d86  be01000000              MOV ESI,0x1
00d41d8b  488d058e2a2400          LEA RAX,[0xf84820]
00d41d92  4c89c1                  MOV RCX,R8
00d41d95  e8c66e6dff              CALL 0x00418c60
00d41d9a  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d41d9f  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d41da7  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d41dae  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d41db6  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d41dbd  833d1c78550100          CMP dword ptr [0x022995e0],0x0
00d41dc4  750a                    JNZ 0x00d41dd0
00d41dc6  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d41dce  eb1b                    JMP 0x00d41deb
00d41dd0  e8eb1e73ff              CALL 0x00473cc0
00d41dd5  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00d41ddd  49890b                  MOV qword ptr [R11],RCX
00d41de0  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d41de7  49895308                MOV qword ptr [R11 + 0x8],RDX
00d41deb  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d41df2  e86987fcff              CALL 0x00d0a560
00d41df7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d41e00  4885ff                  TEST RDI,RDI
00d41e03  0f84bf010000            JZ 0x00d41fc8
00d41e09  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d41e11  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d41e16  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d41e1a  4889f0                  MOV RAX,RSI
00d41e1d  ffd1                    CALL RCX
00d41e1f  488d0d62c03b00          LEA RCX,[0x10fde88]
00d41e26  bf10000000              MOV EDI,0x10
00d41e2b  e8d0337dff              CALL 0x00515200
00d41e30  4885c0                  TEST RAX,RAX
00d41e33  0f8dfb000000            JGE 0x00d41f34
00d41e39  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d41e3e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d41e42  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d41e4a  ffd2                    CALL RDX
00d41e4c  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d41e54  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d41e5c  488d051dd62000          LEA RAX,[0xf4f480]
00d41e63  e818056dff              CALL 0x00412380
00d41e68  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d41e70  488d0d49861f00          LEA RCX,[0xf3a4c0]
00d41e77  488908                  MOV qword ptr [RAX],RCX
00d41e7a  488d15df39db00          LEA RDX,[0x1af5860]
00d41e81  48895008                MOV qword ptr [RAX + 0x8],RDX
00d41e85  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d41e8d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d41e95  e886de6cff              CALL 0x0040fd20
00d41e9a  488d0d1f861f00          LEA RCX,[0xf3a4c0]
00d41ea1  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d41ea9  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d41ead  833d2c77550100          CMP dword ptr [0x022995e0],0x0
00d41eb4  7410                    JZ 0x00d41ec6
00d41eb6  e8051e73ff              CALL 0x00473cc0
00d41ebb  498903                  MOV qword ptr [R11],RAX
00d41ebe  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d41ec2  49897308                MOV qword ptr [R11 + 0x8],RSI
00d41ec6  48894218                MOV qword ptr [RDX + 0x18],RAX
00d41eca  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d41ed2  488b9c24f0010000        MOV RBX,qword ptr [RSP + 0x1f0]
00d41eda  e841de6cff              CALL 0x0040fd20
00d41edf  488d0dda851f00          LEA RCX,[0xf3a4c0]
00d41ee6  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d41eee  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d41ef2  833de776550100          CMP dword ptr [0x022995e0],0x0
00d41ef9  7415                    JZ 0x00d41f10
00d41efb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d41f00  e8bb1d73ff              CALL 0x00473cc0
00d41f05  498903                  MOV qword ptr [R11],RAX
00d41f08  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d41f0c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d41f10  48894228                MOV qword ptr [RDX + 0x28],RAX
00d41f14  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d41f1c  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d41f24  4889d1                  MOV RCX,RDX
00d41f27  bf03000000              MOV EDI,0x3
00d41f2c  4889fe                  MOV RSI,RDI
00d41f2f  e86c9ffdff              CALL 0x00d1bea0
00d41f34  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d41f39  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d41f41  488d0dc6773b00          LEA RCX,[0x10f970e]
00d41f48  bf0b000000              MOV EDI,0xb
00d41f4d  e8ee52d1ff              CALL 0x00a57240
00d41f52  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d41f5e  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d41f67  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d41f6f  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00d41f77  48c7442438cb270000      MOV qword ptr [RSP + 0x38],0x27cb
00d41f80  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d41f85  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d41f8d  488b32                  MOV RSI,qword ptr [RDX]
00d41f90  ffd6                    CALL RSI
00d41f92  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d41f97  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d41f9f  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d41fa7  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d41faf  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d41fb7  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d41fbf  4881c4c0010000          ADD RSP,0x1c0
00d41fc6  5d                      POP RBP
00d41fc7  c3                      RET
00d41fc8  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d41fd0  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d41fd5  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d41fda  488d057fa22400          LEA RAX,[0xf8c260]
00d41fe1  e89a036dff              CALL 0x00412380
00d41fe6  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d41fee  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00d41ff3  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d41ff8  488d3d21441e00          LEA RDI,[0xf26420]
00d41fff  4889c6                  MOV RSI,RAX
00d42002  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d4200a  e8f1937dff              CALL 0x0051b400
00d4200f  4885c0                  TEST RAX,RAX
00d42012  0f85b9010000            JNZ 0x00d421d1
00d42018  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d42020  488b1a                  MOV RBX,qword ptr [RDX]
00d42023  4885db                  TEST RBX,RBX
00d42026  7405                    JZ 0x00d4202d
00d42028  488b13                  MOV RDX,qword ptr [RBX]
00d4202b  eb02                    JMP 0x00d4202f
00d4202d  31d2                    XOR EDX,EDX
00d4202f  4885d2                  TEST RDX,RDX
00d42032  7438                    JZ 0x00d4206c
00d42034  488dbc2458010000        LEA RDI,[RSP + 0x158]
00d4203c  488d7fe0                LEA RDI,[RDI + -0x20]
00d42040  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d42045  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4204a  e83c2373ff              CALL 0x0047438b
00d4204f  488b6d00                MOV RBP,qword ptr [RBP]
00d42053  488d0506a22400          LEA RAX,[0xf8c260]
00d4205a  488d8c2458010000        LEA RCX,[RSP + 0x158]
00d42062  e859216dff              CALL 0x004141c0
00d42067  e95a030000              JMP 0x00d423c6
00d4206c  488d05ada22000          LEA RAX,[0xf4c320]
00d42073  e808036dff              CALL 0x00412380
00d42078  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d42080  488d0d39841f00          LEA RCX,[0xf3a4c0]
00d42087  488908                  MOV qword ptr [RAX],RCX
00d4208a  488d15ef37db00          LEA RDX,[0x1af5880]
00d42091  48895008                MOV qword ptr [RAX + 0x8],RDX
00d42095  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4209d  31c0                    XOR EAX,EAX
00d4209f  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d420a4  e8577771ff              CALL 0x00459800
00d420a9  e872dc6cff              CALL 0x0040fd20
00d420ae  488d0d0b841f00          LEA RCX,[0xf3a4c0]
00d420b5  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d420bd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d420c1  833d1875550100          CMP dword ptr [0x022995e0],0x0
00d420c8  7410                    JZ 0x00d420da
00d420ca  e8f11b73ff              CALL 0x00473cc0
00d420cf  498903                  MOV qword ptr [R11],RAX
00d420d2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d420d6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d420da  48894218                MOV qword ptr [RDX + 0x18],RAX
00d420de  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d420e6  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d420ee  4889d1                  MOV RCX,RDX
00d420f1  bf02000000              MOV EDI,0x2
00d420f6  4889fe                  MOV RSI,RDI
00d420f9  e8a29dfdff              CALL 0x00d1bea0
00d420fe  6690                    NOP
00d42100  e81b61d1ff              CALL 0x00a58220
00d42105  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4210d  488d056c3a2c00          LEA RAX,[0x1005b80]
00d42114  e867026dff              CALL 0x00412380
00d42119  48c7400816000000        MOV qword ptr [RAX + 0x8],0x16
00d42121  488d1544493c00          LEA RDX,[0x1106a6c]
00d42128  488910                  MOV qword ptr [RAX],RDX
00d4212b  833dae74550100          CMP dword ptr [0x022995e0],0x0
00d42132  750c                    JNZ 0x00d42140
00d42134  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d4213c  eb12                    JMP 0x00d42150
00d42140  e85b1b73ff              CALL 0x00473ca0
00d42145  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d4214d  49890b                  MOV qword ptr [R11],RCX
00d42150  48894810                MOV qword ptr [RAX + 0x10],RCX
00d42154  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d4215d  48c784245001000000000000  MOV qword ptr [RSP + 0x150],0x0
00d42169  488d0db043db00          LEA RCX,[0x1af6520]
00d42170  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d42178  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d42180  48c7442438cc270000      MOV qword ptr [RSP + 0x38],0x27cc
00d42189  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4218e  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d42196  488b02                  MOV RAX,qword ptr [RDX]
00d42199  ffd0                    CALL RAX
00d4219b  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d421a0  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d421a8  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d421b0  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d421b8  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d421c0  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d421c8  4881c4c0010000          ADD RSP,0x1c0
00d421cf  5d                      POP RBP
00d421d0  c3                      RET
00d421d1  488d0548a12000          LEA RAX,[0xf4c320]
00d421d8  e8a3016dff              CALL 0x00412380
00d421dd  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d421e5  488d0dd4821f00          LEA RCX,[0xf3a4c0]
00d421ec  488908                  MOV qword ptr [RAX],RCX
00d421ef  488d157a36db00          LEA RDX,[0x1af5870]
00d421f6  48895008                MOV qword ptr [RAX + 0x8],RDX
00d421fa  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d42202  31c0                    XOR EAX,EAX
00d42204  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d42209  e8f27571ff              CALL 0x00459800
00d4220e  e80ddb6cff              CALL 0x0040fd20
00d42213  488d0da6821f00          LEA RCX,[0xf3a4c0]
00d4221a  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d42222  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d42226  833db373550100          CMP dword ptr [0x022995e0],0x0
00d4222d  7410                    JZ 0x00d4223f
00d4222f  e88c1a73ff              CALL 0x00473cc0
00d42234  498903                  MOV qword ptr [R11],RAX
00d42237  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d4223b  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4223f  48894218                MOV qword ptr [RDX + 0x18],RAX
00d42243  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00d4224b  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d42253  4889d1                  MOV RCX,RDX
00d42256  bf02000000              MOV EDI,0x2
00d4225b  4889fe                  MOV RSI,RDI
00d4225e  6690                    NOP
00d42260  e83b9cfdff              CALL 0x00d1bea0
00d42265  e8b65fd1ff              CALL 0x00a58220
00d4226a  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d42272  488d0507392c00          LEA RAX,[0x1005b80]
00d42279  e802016dff              CALL 0x00412380
00d4227e  48c740081a000000        MOV qword ptr [RAX + 0x8],0x1a
00d42286  488d15be9c3c00          LEA RDX,[0x110bf4b]
00d4228d  488910                  MOV qword ptr [RAX],RDX
00d42290  833d4973550100          CMP dword ptr [0x022995e0],0x0
00d42297  750a                    JNZ 0x00d422a3
00d42299  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d422a1  eb10                    JMP 0x00d422b3
00d422a3  e8f81973ff              CALL 0x00473ca0
00d422a8  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d422b0  49890b                  MOV qword ptr [R11],RCX
00d422b3  48894810                MOV qword ptr [RAX + 0x10],RCX
00d422b7  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d422c0  48c784245001000000000000  MOV qword ptr [RSP + 0x150],0x0
00d422cc  488d0d4d42db00          LEA RCX,[0x1af6520]
00d422d3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d422db  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d422e3  48c7442438cc270000      MOV qword ptr [RSP + 0x38],0x27cc
00d422ec  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d422f1  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d422f9  488b02                  MOV RAX,qword ptr [RDX]
00d422fc  ffd0                    CALL RAX
00d422fe  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d42303  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4230b  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d42313  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d4231b  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d42323  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d4232b  4881c4c0010000          ADD RSP,0x1c0
00d42332  5d                      POP RBP
00d42333  c3                      RET
00d42334  488b11                  MOV RDX,qword ptr [RCX]
00d42337  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d4233f  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d42343  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d42348  488bb42460010000        MOV RSI,qword ptr [RSP + 0x160]
00d42350  488b06                  MOV RAX,qword ptr [RSI]
00d42353  488b5e08                MOV RBX,qword ptr [RSI + 0x8]
00d42357  e8c4d96cff              CALL 0x0040fd20
00d4235c  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d42364  488d1d80863a00          LEA RBX,[0x10ea9eb]
00d4236b  b904000000              MOV ECX,0x4
00d42370  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00d42378  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d4237d  31c0                    XOR EAX,EAX
00d4237f  90                      NOP
00d42380  e8fb7071ff              CALL 0x00459480
00d42385  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00d4238d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d42394  488d3d25811f00          LEA RDI,[0xf3a4c0]
00d4239b  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00d423a3  4989c0                  MOV R8,RAX
00d423a6  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00d423ae  4989d9                  MOV R9,RBX
00d423b1  4c89c3                  MOV RBX,R8
00d423b4  4c89c9                  MOV RCX,R9
00d423b7  ffd2                    CALL RDX
00d423b9  488d842458010000        LEA RAX,[RSP + 0x158]
00d423c1  e89a206dff              CALL 0x00414460
00d423c6  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d423ce  4885c9                  TEST RCX,RCX
00d423d1  0f855dffffff            JNZ 0x00d42334
00d423d7  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d423e3  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d423ec  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d423f5  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d423fe  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d42403  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d4240b  488b02                  MOV RAX,qword ptr [RDX]
00d4240e  ffd0                    CALL RAX
00d42410  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d42415  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4241d  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d42425  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d4242d  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d42435  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d4243d  4881c4c0010000          ADD RSP,0x1c0
00d42444  5d                      POP RBP
00d42445  c3                      RET
00d42481  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d42486  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4248b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d42490  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d42495  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4249a  e841f972ff              CALL 0x00471de0
00d4249f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d424a4  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d424a9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d424ae  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d424b3  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d424b8  e943f5ffff              JMP 0x00d41a00
