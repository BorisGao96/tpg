// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResult
// function_id: FUNC-0xe968e0
// entry: 0xe968e0  body_end(excl): 0xe97ca4
// instructions: 1009

00e968e0  4c8da42420feffff        LEA R12,[RSP + -0x1e0]
00e968e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e968ec  0f8674130000            JBE 0x00e97c66
00e968f2  55                      PUSH RBP
00e968f3  4889e5                  MOV RBP,RSP
00e968f6  4881ec58020000          SUB RSP,0x258
00e968fd  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00e96905  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e9690d  48899c24c8030000        MOV qword ptr [RSP + 0x3c8],RBX
00e96915  488d05447f1e00          LEA RAX,[0x107e860]
00e9691c  0f1f4000                NOP dword ptr [RAX]
00e96920  e85bba57ff              CALL 0x00412380
00e96925  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e9692d  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e96935  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00e9693d  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e96945  31db                    XOR EBX,EBX
00e96947  31f6                    XOR ESI,ESI
00e96949  31ff                    XOR EDI,EDI
00e9694b  4531c0                  XOR R8D,R8D
00e9694e  4c8d4c2440              LEA R9,[RSP + 0x40]
00e96953  4531d2                  XOR R10D,R10D
00e96956  eb0d                    JMP 0x00e96965
00e96958  4883c170                ADD RCX,0x70
00e9695c  48ffc3                  INC RBX
00e9695f  4c89e6                  MOV RSI,R12
00e96962  4c89df                  MOV RDI,R11
00e96965  4889bc24a8000000        MOV qword ptr [RSP + 0xa8],RDI
00e9696d  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e96972  4839d3                  CMP RBX,RDX
00e96975  0f8d0c020000            JGE 0x00e96b87
00e9697b  4989fb                  MOV R11,RDI
00e9697e  488dbc24e8010000        LEA RDI,[RSP + 0x1e8]
00e96986  4989f4                  MOV R12,RSI
00e96989  4889ce                  MOV RSI,RCX
00e9698c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e96991  488d6c24f0              LEA RBP,[RSP + -0x10]
00e96996  e843dd5dff              CALL 0x004746de
00e9699b  488b6d00                MOV RBP,qword ptr [RBP]
00e9699f  4c8bac24f0010000        MOV R13,qword ptr [RSP + 0x1f0]
00e969a7  4c8bbc24e8010000        MOV R15,qword ptr [RSP + 0x1e8]
00e969af  4983fd06                CMP R13,0x6
00e969b3  751e                    JNZ 0x00e969d3
00e969b5  41813f73797374          CMP dword ptr [R15],0x74737973
00e969bc  7515                    JNZ 0x00e969d3
00e969be  6641817f04656d          CMP word ptr [R15 + 0x4],0x6d65
00e969c5  750c                    JNZ 0x00e969d3
00e969c7  49bd617373697374616e    MOV R13,0x6e61747369737361
00e969d1  eb85                    JMP 0x00e96958
00e969d3  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e969db  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e969e3  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e969e8  4c89542470              MOV qword ptr [RSP + 0x70],R10
00e969ed  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e969f5  4983fd04                CMP R13,0x4
00e969f9  0f85a6000000            JNZ 0x00e96aa5
00e969ff  41813f75736572          CMP dword ptr [R15],0x72657375
00e96a06  0f8599000000            JNZ 0x00e96aa5
00e96a0c  4c8b9c24f8010000        MOV R11,qword ptr [RSP + 0x1f8]
00e96a14  4d85db                  TEST R11,R11
00e96a17  7477                    JZ 0x00e96a90
00e96a19  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e96a1d  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00e96a25  4181fcb8cd7807          CMP R12D,0x778cdb8
00e96a2c  7440                    JZ 0x00e96a6e
00e96a2e  4181fc76de990d          CMP R12D,0xd99de76
00e96a35  752e                    JNZ 0x00e96a65
00e96a37  4c8d25a2350900          LEA R12,[0xf29fe0]
00e96a3e  6690                    NOP
00e96a40  4d39e3                  CMP R11,R12
00e96a43  7552                    JNZ 0x00e96a97
00e96a45  4d8b5d00                MOV R11,qword ptr [R13]
00e96a49  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00e96a4d  4c89ac2490000000        MOV qword ptr [RSP + 0x90],R13
00e96a55  31f6                    XOR ESI,ESI
00e96a57  31ff                    XOR EDI,EDI
00e96a59  4531ff                  XOR R15D,R15D
00e96a5c  0f1f4000                NOP dword ptr [RAX]
00e96a60  e9bb0f0000              JMP 0x00e97a20
00e96a65  4c8d2574350900          LEA R12,[0xf29fe0]
00e96a6c  eb29                    JMP 0x00e96a97
00e96a6e  4c8d254b3a0a00          LEA R12,[0xf3a4c0]
00e96a75  4d39e3                  CMP R11,R12
00e96a78  750d                    JNZ 0x00e96a87
00e96a7a  4d8b5d08                MOV R11,qword ptr [R13 + 0x8]
00e96a7e  4d8b6d00                MOV R13,qword ptr [R13]
00e96a82  e9210f0000              JMP 0x00e979a8
00e96a87  4c8d2552350900          LEA R12,[0xf29fe0]
00e96a8e  eb07                    JMP 0x00e96a97
00e96a90  4c8d2549350900          LEA R12,[0xf29fe0]
00e96a97  4531db                  XOR R11D,R11D
00e96a9a  4531ed                  XOR R13D,R13D
00e96a9d  0f1f00                  NOP dword ptr [RAX]
00e96aa0  e9030f0000              JMP 0x00e979a8
00e96aa5  4983fd09                CMP R13,0x9
00e96aa9  0f85c9000000            JNZ 0x00e96b78
00e96aaf  49bd617373697374616e    MOV R13,0x6e61747369737361
00e96ab9  0f1f8000000000          NOP dword ptr [RAX]
00e96ac0  4d392f                  CMP qword ptr [R15],R13
00e96ac3  0f858ffeffff            JNZ 0x00e96958
00e96ac9  41807f0874              CMP byte ptr [R15 + 0x8],0x74
00e96ace  0f8584feffff            JNZ 0x00e96958
00e96ad4  4c8bbc24f8010000        MOV R15,qword ptr [RSP + 0x1f8]
00e96adc  0f1f4000                NOP dword ptr [RAX]
00e96ae0  4d85ff                  TEST R15,R15
00e96ae3  0f847e000000            JZ 0x00e96b67
00e96ae9  418b7710                MOV ESI,dword ptr [R15 + 0x10]
00e96aed  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00e96af5  81feb8cd7807            CMP ESI,0x778cdb8
00e96afb  7449                    JZ 0x00e96b46
00e96afd  0f1f00                  NOP dword ptr [RAX]
00e96b00  81fe76de990d            CMP ESI,0xd99de76
00e96b06  7535                    JNZ 0x00e96b3d
00e96b08  4c8d2dd1340900          LEA R13,[0xf29fe0]
00e96b0f  4d39ef                  CMP R15,R13
00e96b12  755a                    JNZ 0x00e96b6e
00e96b14  4c8b3f                  MOV R15,qword ptr [RDI]
00e96b17  488b7708                MOV RSI,qword ptr [RDI + 0x8]
00e96b1b  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00e96b23  31ff                    XOR EDI,EDI
00e96b25  31ff                    XOR EDI,EDI
00e96b27  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00e96b2c  31ff                    XOR EDI,EDI
00e96b2e  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e96b36  31ff                    XOR EDI,EDI
00e96b38  e9110c0000              JMP 0x00e9774e
00e96b3d  4c8d2d9c340900          LEA R13,[0xf29fe0]
00e96b44  eb28                    JMP 0x00e96b6e
00e96b46  4c8d2d73390a00          LEA R13,[0xf3a4c0]
00e96b4d  4d39ef                  CMP R15,R13
00e96b50  750c                    JNZ 0x00e96b5e
00e96b52  4c8b7f08                MOV R15,qword ptr [RDI + 0x8]
00e96b56  488b37                  MOV RSI,qword ptr [RDI]
00e96b59  e9fd0a0000              JMP 0x00e9765b
00e96b5e  4c8d2d7b340900          LEA R13,[0xf29fe0]
00e96b65  eb07                    JMP 0x00e96b6e
00e96b67  4c8d2d72340900          LEA R13,[0xf29fe0]
00e96b6e  4531ff                  XOR R15D,R15D
00e96b71  31f6                    XOR ESI,ESI
00e96b73  e9e30a0000              JMP 0x00e9765b
00e96b78  49bd617373697374616e    MOV R13,0x6e61747369737361
00e96b82  e9d1fdffff              JMP 0x00e96958
00e96b87  4885f6                  TEST RSI,RSI
00e96b8a  746a                    JZ 0x00e96bf6
00e96b8c  498d5a01                LEA RBX,[R10 + 0x1]
00e96b90  4939d8                  CMP R8,RBX
00e96b93  7332                    JNC 0x00e96bc7
00e96b95  4c89c8                  MOV RAX,R9
00e96b98  4c89c1                  MOV RCX,R8
00e96b9b  bf01000000              MOV EDI,0x1
00e96ba0  488d3519390a00          LEA RSI,[0xf3a4c0]
00e96ba7  e834eb5bff              CALL 0x004556e0
00e96bac  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e96bb1  488bbc24a8000000        MOV RDI,qword ptr [RSP + 0xa8]
00e96bb9  4989c1                  MOV R9,RAX
00e96bbc  4989c8                  MOV R8,RCX
00e96bbf  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e96bc7  488d53ff                LEA RDX,[RBX + -0x1]
00e96bcb  48c1e204                SHL RDX,0x4
00e96bcf  4989741108              MOV qword ptr [R9 + RDX*0x1 + 0x8],RSI
00e96bd4  833d052a400100          CMP dword ptr [0x022995e0],0x0
00e96bdb  7413                    JZ 0x00e96bf0
00e96bdd  0f1f00                  NOP dword ptr [RAX]
00e96be0  e8dbd05dff              CALL 0x00473cc0
00e96be5  49893b                  MOV qword ptr [R11],RDI
00e96be8  4d8b1411                MOV R10,qword ptr [R9 + RDX*0x1]
00e96bec  4d895308                MOV qword ptr [R11 + 0x8],R10
00e96bf0  49893c11                MOV qword ptr [R9 + RDX*0x1],RDI
00e96bf4  eb03                    JMP 0x00e96bf9
00e96bf6  4c89d3                  MOV RBX,R10
00e96bf9  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e96bfe  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e96c03  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e96c0b  4c89c8                  MOV RAX,R9
00e96c0e  4c89c1                  MOV RCX,R8
00e96c11  488d3de06cc500          LEA RDI,[0x1aed8f8]
00e96c18  be01000000              MOV ESI,0x1
00e96c1d  0f1f00                  NOP dword ptr [RAX]
00e96c20  e81bb367ff              CALL 0x00511f40
00e96c25  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e96c2d  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e96c32  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e96c37  eb56                    JMP 0x00e96c8f
00e96c39  48ffc9                  DEC RCX
00e96c3c  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e96c41  498d58ff                LEA RBX,[R8 + -0x1]
00e96c45  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e96c4a  4989c8                  MOV R8,RCX
00e96c4d  49f7d8                  NEG R8
00e96c50  49c1f83f                SAR R8,0x3f
00e96c54  4183e010                AND R8D,0x10
00e96c58  4a8d0402                LEA RAX,[RDX + R8*0x1]
00e96c5c  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e96c64  488d3d8d6cc500          LEA RDI,[0x1aed8f8]
00e96c6b  be01000000              MOV ESI,0x1
00e96c70  e8cbb267ff              CALL 0x00511f40
00e96c75  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e96c7d  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e96c82  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00e96c87  4d89c8                  MOV R8,R9
00e96c8a  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e96c8f  4983f801                CMP R8,0x1
00e96c93  7f04                    JG 0x00e96c99
00e96c95  31c0                    XOR EAX,EAX
00e96c97  eb34                    JMP 0x00e96ccd
00e96c99  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e96c9e  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e96ca3  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e96cab  e870225dff              CALL 0x00468f20
00e96cb0  483d581b0000            CMP RAX,0x1b58
00e96cb6  0f9fc1                  SETG CL
00e96cb9  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e96cc1  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e96cc6  89c8                    MOV EAX,ECX
00e96cc8  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e96ccd  84c0                    TEST AL,AL
00e96ccf  7414                    JZ 0x00e96ce5
00e96cd1  4983f801                CMP R8,0x1
00e96cd5  0f835effffff            JNC 0x00e96c39
00e96cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e96ce0  e96a090000              JMP 0x00e9764f
00e96ce5  4889d0                  MOV RAX,RDX
00e96ce8  4c89c3                  MOV RBX,R8
00e96ceb  488d3d066cc500          LEA RDI,[0x1aed8f8]
00e96cf2  be01000000              MOV ESI,0x1
00e96cf7  e844b267ff              CALL 0x00511f40
00e96cfc  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e96d05  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e96d0e  488d155fb22600          LEA RDX,[0x1101f74]
00e96d15  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e96d1d  48c784243801000013000000  MOV qword ptr [RSP + 0x138],0x13
00e96d29  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e96d31  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e96d39  488d05a0021500          LEA RAX,[0xfe6fe0]
00e96d40  488d9c2430010000        LEA RBX,[RSP + 0x130]
00e96d48  e8738d57ff              CALL 0x0040fac0
00e96d4d  4889c3                  MOV RBX,RAX
00e96d50  488d0589021500          LEA RAX,[0xfe6fe0]
00e96d57  e804af68ff              CALL 0x00521c60
00e96d5c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e96d64  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e96d69  488d05f0b30b00          LEA RAX,[0xf52160]
00e96d70  e80bb657ff              CALL 0x00412380
00e96d75  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e96d7d  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e96d85  488d15c7372500          LEA RDX,[0x10ea553]
00e96d8c  488910                  MOV qword ptr [RAX],RDX
00e96d8f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e96d97  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e96d9c  31c0                    XOR EAX,EAX
00e96d9e  6690                    NOP
00e96da0  e85b2a5cff              CALL 0x00459800
00e96da5  e8768f57ff              CALL 0x0040fd20
00e96daa  488d150f370a00          LEA RDX,[0xf3a4c0]
00e96db1  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e96db9  49895010                MOV qword ptr [R8 + 0x10],RDX
00e96dbd  833d1c28400100          CMP dword ptr [0x022995e0],0x0
00e96dc4  7410                    JZ 0x00e96dd6
00e96dc6  e8f5ce5dff              CALL 0x00473cc0
00e96dcb  498903                  MOV qword ptr [R11],RAX
00e96dce  498b7018                MOV RSI,qword ptr [R8 + 0x18]
00e96dd2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e96dd6  49894018                MOV qword ptr [R8 + 0x18],RAX
00e96dda  4c89c0                  MOV RAX,R8
00e96ddd  bb01000000              MOV EBX,0x1
00e96de2  4889d9                  MOV RCX,RBX
00e96de5  e8d68f57ff              CALL 0x0040fdc0
00e96dea  4889c3                  MOV RBX,RAX
00e96ded  488d05ac180900          LEA RAX,[0xf286a0]
00e96df4  e867ae68ff              CALL 0x00521c60
00e96df9  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e96e02  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e96e0b  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e96e14  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e96e1d  488d1563b12600          LEA RDX,[0x1101f87]
00e96e24  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e96e2c  48c784245801000013000000  MOV qword ptr [RSP + 0x158],0x13
00e96e38  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e96e40  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e96e48  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e96e50  48c784248001000000020000  MOV qword ptr [RSP + 0x180],0x200
00e96e5c  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e96e64  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e96e6c  e84f06e8ff              CALL 0x00d174c0
00e96e71  84c0                    TEST AL,AL
00e96e73  7534                    JNZ 0x00e96ea9
00e96e75  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e96e7d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e96e84  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e96e8c  488d1deded2600          LEA RBX,[0x1105c80]
00e96e93  b916000000              MOV ECX,0x16
00e96e98  488d3d21360a00          LEA RDI,[0xf3a4c0]
00e96e9f  488d35caacc500          LEA RSI,[0x1af1b70]
00e96ea6  41ffd0                  CALL R8
00e96ea9  488d05b0771a00          LEA RAX,[0x103e660]
00e96eb0  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e96eb8  e8038c57ff              CALL 0x0040fac0
00e96ebd  4889c3                  MOV RBX,RAX
00e96ec0  488d0599771a00          LEA RAX,[0x103e660]
00e96ec7  e894ad68ff              CALL 0x00521c60
00e96ecc  4885ff                  TEST RDI,RDI
00e96ecf  0f84c0000000            JZ 0x00e96f95
00e96ed5  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e96ed9  4889f0                  MOV RAX,RSI
00e96edc  ffd1                    CALL RCX
00e96ede  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e96ee6  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e96eee  488d052b540b00          LEA RAX,[0xf4c320]
00e96ef5  e886b457ff              CALL 0x00412380
00e96efa  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e96f02  488d0db7350a00          LEA RCX,[0xf3a4c0]
00e96f09  488908                  MOV qword ptr [RAX],RCX
00e96f0c  488d156dacc500          LEA RDX,[0x1af1b80]
00e96f13  48895008                MOV qword ptr [RAX + 0x8],RDX
00e96f17  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e96f1f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e96f27  e8f48d57ff              CALL 0x0040fd20
00e96f2c  488d0d8d350a00          LEA RCX,[0xf3a4c0]
00e96f33  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e96f3b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e96f3f  833d9a26400100          CMP dword ptr [0x022995e0],0x0
00e96f46  7410                    JZ 0x00e96f58
00e96f48  e873cd5dff              CALL 0x00473cc0
00e96f4d  498903                  MOV qword ptr [R11],RAX
00e96f50  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e96f54  4d894308                MOV qword ptr [R11 + 0x8],R8
00e96f58  48894218                MOV qword ptr [RDX + 0x18],RAX
00e96f5c  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e96f64  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e96f6c  4889d1                  MOV RCX,RDX
00e96f6f  bf02000000              MOV EDI,0x2
00e96f74  4889fe                  MOV RSI,RDI
00e96f77  e8244fe8ff              CALL 0x00d1bea0
00e96f7c  488d05e1292500          LEA RAX,[0x10e9964]
00e96f83  bb03000000              MOV EBX,0x3
00e96f88  31c9                    XOR ECX,ECX
00e96f8a  31ff                    XOR EDI,EDI
00e96f8c  4881c458020000          ADD RSP,0x258
00e96f93  5d                      POP RBP
00e96f94  c3                      RET
00e96f95  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00e96f9d  4c8b9298000000          MOV R10,qword ptr [RDX + 0x98]
00e96fa4  488b92a0000000          MOV RDX,qword ptr [RDX + 0xa0]
00e96fab  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e96faf  4889c7                  MOV RDI,RAX
00e96fb2  4889de                  MOV RSI,RBX
00e96fb5  4989c8                  MOV R8,RCX
00e96fb8  4531c9                  XOR R9D,R9D
00e96fbb  4889d0                  MOV RAX,RDX
00e96fbe  488b9c24c8030000        MOV RBX,qword ptr [RSP + 0x3c8]
00e96fc6  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e96fce  41ffd2                  CALL R10
00e96fd1  4885ff                  TEST RDI,RDI
00e96fd4  0f8544020000            JNZ 0x00e9721e
00e96fda  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e96fdf  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e96fe7  488d3d32e60700          LEA RDI,[0xf15620]
00e96fee  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e96ff6  e8054468ff              CALL 0x0051b400
00e96ffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e97000  4885c0                  TEST RAX,RAX
00e97003  0f856a010000            JNZ 0x00e97173
00e97009  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e97011  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e97016  0f84a9000000            JZ 0x00e970c5
00e9701c  488d053d161400          LEA RAX,[0xfd8660]
00e97023  e858b357ff              CALL 0x00412380
00e97028  48c70000000000          MOV qword ptr [RAX],0x0
00e9702f  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00e97037  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e9703f  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e97044  0f86fb050000            JBE 0x00e97645
00e9704a  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e97052  488b11                  MOV RDX,qword ptr [RCX]
00e97055  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e97059  4d85c0                  TEST R8,R8
00e9705c  7459                    JZ 0x00e970b7
00e9705e  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e97062  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e97066  4181f9b8cd7807          CMP R9D,0x778cdb8
00e9706d  7430                    JZ 0x00e9709f
00e9706f  4181f976de990d          CMP R9D,0xd99de76
00e97076  753f                    JNZ 0x00e970b7
00e97078  4c8d0d612f0900          LEA R9,[0xf29fe0]
00e9707f  90                      NOP
00e97080  4d39c8                  CMP R8,R9
00e97083  7532                    JNZ 0x00e970b7
00e97085  4c8b02                  MOV R8,qword ptr [RDX]
00e97088  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9708c  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e97094  31c9                    XOR ECX,ECX
00e97096  31db                    XOR EBX,EBX
00e97098  31f6                    XOR ESI,ESI
00e9709a  e9b0030000              JMP 0x00e9744f
00e9709f  488d351a340a00          LEA RSI,[0xf3a4c0]
00e970a6  4939f0                  CMP R8,RSI
00e970a9  750c                    JNZ 0x00e970b7
00e970ab  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e970af  488b12                  MOV RDX,qword ptr [RDX]
00e970b2  e980010000              JMP 0x00e97237
00e970b7  31ff                    XOR EDI,EDI
00e970b9  31d2                    XOR EDX,EDX
00e970bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e970c0  e972010000              JMP 0x00e97237
00e970c5  488d0554520b00          LEA RAX,[0xf4c320]
00e970cc  e8afb257ff              CALL 0x00412380
00e970d1  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e970d9  488d0de0330a00          LEA RCX,[0xf3a4c0]
00e970e0  488908                  MOV qword ptr [RAX],RCX
00e970e3  488d15d6aac500          LEA RDX,[0x1af1bc0]
00e970ea  48895008                MOV qword ptr [RAX + 0x8],RDX
00e970ee  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e970f6  31c0                    XOR EAX,EAX
00e970f8  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e970fd  0f1f00                  NOP dword ptr [RAX]
00e97100  e8fb265cff              CALL 0x00459800
00e97105  e8168c57ff              CALL 0x0040fd20
00e9710a  488d0daf330a00          LEA RCX,[0xf3a4c0]
00e97111  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e97119  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9711d  833dbc24400100          CMP dword ptr [0x022995e0],0x0
00e97124  7410                    JZ 0x00e97136
00e97126  e895cb5dff              CALL 0x00473cc0
00e9712b  498903                  MOV qword ptr [R11],RAX
00e9712e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e97132  4d894308                MOV qword ptr [R11 + 0x8],R8
00e97136  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9713a  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e97142  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e9714a  4889d1                  MOV RCX,RDX
00e9714d  bf02000000              MOV EDI,0x2
00e97152  4889fe                  MOV RSI,RDI
00e97155  e8464de8ff              CALL 0x00d1bea0
00e9715a  488d0503282500          LEA RAX,[0x10e9964]
00e97161  bb03000000              MOV EBX,0x3
00e97166  31c9                    XOR ECX,ECX
00e97168  31ff                    XOR EDI,EDI
00e9716a  4881c458020000          ADD RSP,0x258
00e97171  5d                      POP RBP
00e97172  c3                      RET
00e97173  488d05a6510b00          LEA RAX,[0xf4c320]
00e9717a  e801b257ff              CALL 0x00412380
00e9717f  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e97187  488d0d32330a00          LEA RCX,[0xf3a4c0]
00e9718e  488908                  MOV qword ptr [RAX],RCX
00e97191  488d15f8a9c500          LEA RDX,[0x1af1b90]
00e97198  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9719c  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e971a4  31c0                    XOR EAX,EAX
00e971a6  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e971ab  e850265cff              CALL 0x00459800
00e971b0  e86b8b57ff              CALL 0x0040fd20
00e971b5  488d0d04330a00          LEA RCX,[0xf3a4c0]
00e971bc  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e971c4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e971c8  833d1124400100          CMP dword ptr [0x022995e0],0x0
00e971cf  7410                    JZ 0x00e971e1
00e971d1  e8eaca5dff              CALL 0x00473cc0
00e971d6  498903                  MOV qword ptr [R11],RAX
00e971d9  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e971dd  4d894308                MOV qword ptr [R11 + 0x8],R8
00e971e1  48894218                MOV qword ptr [RDX + 0x18],RAX
00e971e5  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e971ed  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e971f5  4889d1                  MOV RCX,RDX
00e971f8  bf02000000              MOV EDI,0x2
00e971fd  4889fe                  MOV RSI,RDI
00e97200  e89b4ce8ff              CALL 0x00d1bea0
00e97205  488d0558272500          LEA RAX,[0x10e9964]
00e9720c  bb03000000              MOV EBX,0x3
00e97211  31c9                    XOR ECX,ECX
00e97213  31ff                    XOR EDI,EDI
00e97215  4881c458020000          ADD RSP,0x258
00e9721c  5d                      POP RBP
00e9721d  c3                      RET
00e9721e  488d053f272500          LEA RAX,[0x10e9964]
00e97225  bb03000000              MOV EBX,0x3
00e9722a  31c9                    XOR ECX,ECX
00e9722c  31ff                    XOR EDI,EDI
00e9722e  4881c458020000          ADD RSP,0x258
00e97235  5d                      POP RBP
00e97236  c3                      RET
00e97237  31c0                    XOR EAX,EAX
00e97239  4889d3                  MOV RBX,RDX
00e9723c  4889f9                  MOV RCX,RDI
00e9723f  90                      NOP
00e97240  e87b275cff              CALL 0x004599c0
00e97245  488d3dd4150900          LEA RDI,[0xf28820]
00e9724c  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00e97254  e8a74168ff              CALL 0x0051b400
00e97259  0f1f8000000000          NOP dword ptr [RAX]
00e97260  4885c0                  TEST RAX,RAX
00e97263  0f84ab000000            JZ 0x00e97314
00e97269  488d05b0500b00          LEA RAX,[0xf4c320]
00e97270  e80bb157ff              CALL 0x00412380
00e97275  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9727d  488d0d3c320a00          LEA RCX,[0xf3a4c0]
00e97284  488908                  MOV qword ptr [RAX],RCX
00e97287  488d1512a9c500          LEA RDX,[0x1af1ba0]
00e9728e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e97292  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9729a  31c0                    XOR EAX,EAX
00e9729c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e972a1  e85a255cff              CALL 0x00459800
00e972a6  e8758a57ff              CALL 0x0040fd20
00e972ab  488d0d0e320a00          LEA RCX,[0xf3a4c0]
00e972b2  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e972ba  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e972be  833d1b23400100          CMP dword ptr [0x022995e0],0x0
00e972c5  7410                    JZ 0x00e972d7
00e972c7  e8f4c95dff              CALL 0x00473cc0
00e972cc  498903                  MOV qword ptr [R11],RAX
00e972cf  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e972d3  4d894308                MOV qword ptr [R11 + 0x8],R8
00e972d7  48894218                MOV qword ptr [RDX + 0x18],RAX
00e972db  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e972e3  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e972eb  4889d1                  MOV RCX,RDX
00e972ee  bf02000000              MOV EDI,0x2
00e972f3  4889fe                  MOV RSI,RDI
00e972f6  e8a54be8ff              CALL 0x00d1bea0
00e972fb  488d0562262500          LEA RAX,[0x10e9964]
00e97302  bb03000000              MOV EBX,0x3
00e97307  31c9                    XOR ECX,ECX
00e97309  31ff                    XOR EDI,EDI
00e9730b  4881c458020000          ADD RSP,0x258
00e97312  5d                      POP RBP
00e97313  c3                      RET
00e97314  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e9731c  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e97324  e89701e8ff              CALL 0x00d174c0
00e97329  84c0                    TEST AL,AL
00e9732b  740a                    JZ 0x00e97337
00e9732d  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e97335  eb53                    JMP 0x00e9738a
00e97337  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9733f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e97343  4885db                  TEST RBX,RBX
00e97346  7442                    JZ 0x00e9738a
00e97348  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e9734c  e8cf8957ff              CALL 0x0040fd20
00e97351  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e97359  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e97360  488d1dc6af2700          LEA RBX,[0x111232d]
00e97367  488d3d52310a00          LEA RDI,[0xf3a4c0]
00e9736e  4889c6                  MOV RSI,RAX
00e97371  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e97379  b91f000000              MOV ECX,0x1f
00e9737e  6690                    NOP
00e97380  ffd2                    CALL RDX
00e97382  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9738a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9738e  4885f6                  TEST RSI,RSI
00e97391  0f8494000000            JZ 0x00e9742b
00e97397  4883fe08                CMP RSI,0x8
00e9739b  7c16                    JL 0x00e973b3
00e9739d  488b32                  MOV RSI,qword ptr [RDX]
00e973a0  49b87be6909ce7b4a27d    MOV R8,0x7da2b4e79c90e67b
00e973aa  4c3906                  CMP qword ptr [RSI],R8
00e973ad  400f94c6                SETZ SIL
00e973b1  eb02                    JMP 0x00e973b5
00e973b3  31f6                    XOR ESI,ESI
00e973b5  4084f6                  TEST SIL,SIL
00e973b8  7471                    JZ 0x00e9742b
00e973ba  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e973c2  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e973ca  e8f100e8ff              CALL 0x00d174c0
00e973cf  84c0                    TEST AL,AL
00e973d1  7533                    JNZ 0x00e97406
00e973d3  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e973db  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e973e2  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e973ea  488d1d8fe82600          LEA RBX,[0x1105c80]
00e973f1  b916000000              MOV ECX,0x16
00e973f6  488d3dc3300a00          LEA RDI,[0xf3a4c0]
00e973fd  488d35aca7c500          LEA RSI,[0x1af1bb0]
00e97404  ffd2                    CALL RDX
00e97406  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9740e  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e97412  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e97416  488d051fb12500          LEA RAX,[0x10f253c]
00e9741d  bb06000000              MOV EBX,0x6
00e97422  4881c458020000          ADD RSP,0x258
00e97429  5d                      POP RBP
00e9742a  c3                      RET
00e9742b  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e9742f  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e97433  488d052a252500          LEA RAX,[0x10e9964]
00e9743a  bb03000000              MOV EBX,0x3
00e9743f  4881c458020000          ADD RSP,0x258
00e97446  5d                      POP RBP
00e97447  c3                      RET
00e97448  4983c010                ADD R8,0x10
00e9744c  48ffc1                  INC RCX
00e9744f  4839d1                  CMP RCX,RDX
00e97452  0f8d19010000            JGE 0x00e97571
00e97458  4d8b08                  MOV R9,qword ptr [R8]
00e9745b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e97460  4d85c9                  TEST R9,R9
00e97463  0f84fc000000            JZ 0x00e97565
00e97469  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e97471  4c89842418010000        MOV qword ptr [RSP + 0x118],R8
00e97479  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e9747d  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e97481  4181fab8cd7807          CMP R10D,0x778cdb8
00e97488  755e                    JNZ 0x00e974e8
00e9748a  4c8d152f300a00          LEA R10,[0xf3a4c0]
00e97491  4d39d1                  CMP R9,R10
00e97494  7546                    JNZ 0x00e974dc
00e97496  498b3b                  MOV RDI,qword ptr [R11]
00e97499  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e9749d  31c0                    XOR EAX,EAX
00e9749f  4889d9                  MOV RCX,RBX
00e974a2  4889f3                  MOV RBX,RSI
00e974a5  4889d6                  MOV RSI,RDX
00e974a8  e8d31f5cff              CALL 0x00459480
00e974ad  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e974b5  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e974bd  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e974c5  4c8d1534530f00          LEA R10,[0xf8c800]
00e974cc  4889c6                  MOV RSI,RAX
00e974cf  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e974d7  e96cffffff              JMP 0x00e97448
00e974dc  4c8d151d530f00          LEA R10,[0xf8c800]
00e974e3  e960ffffff              JMP 0x00e97448
00e974e8  4181faa495a138          CMP R10D,0x38a195a4
00e974ef  7566                    JNZ 0x00e97557
00e974f1  4c8d1508530f00          LEA R10,[0xf8c800]
00e974f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e97500  4d39d1                  CMP R9,R10
00e97503  0f853fffffff            JNZ 0x00e97448
00e97509  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e9750e  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00e97516  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e9751e  488d7fe0                LEA RDI,[RDI + -0x20]
00e97522  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e97527  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9752c  e85ace5dff              CALL 0x0047438b
00e97531  488b6d00                MOV RBP,qword ptr [RBP]
00e97535  4c89d0                  MOV RAX,R10
00e97538  4c89db                  MOV RBX,R11
00e9753b  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e97543  e878cc57ff              CALL 0x004141c0
00e97548  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e9754d  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e97555  eb52                    JMP 0x00e975a9
00e97557  4c8d15a2520f00          LEA R10,[0xf8c800]
00e9755e  6690                    NOP
00e97560  e9e3feffff              JMP 0x00e97448
00e97565  4c8d1594520f00          LEA R10,[0xf8c800]
00e9756c  e9d7feffff              JMP 0x00e97448
00e97571  4889df                  MOV RDI,RBX
00e97574  4889f2                  MOV RDX,RSI
00e97577  e9bbfcffff              JMP 0x00e97237
00e9757c  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e97584  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e9758c  488d842488010000        LEA RAX,[RSP + 0x188]
00e97594  e8c7ce57ff              CALL 0x00414460
00e97599  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e975a1  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e975a9  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e975b2  745e                    JZ 0x00e97612
00e975b4  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e975bc  4c8b02                  MOV R8,qword ptr [RDX]
00e975bf  90                      NOP
00e975c0  4d85c0                  TEST R8,R8
00e975c3  7442                    JZ 0x00e97607
00e975c5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e975cd  7526                    JNZ 0x00e975f5
00e975cf  4c8d0dea2e0a00          LEA R9,[0xf3a4c0]
00e975d6  4d39c8                  CMP R8,R9
00e975d9  7521                    JNZ 0x00e975fc
00e975db  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e975df  488b3a                  MOV RDI,qword ptr [RDX]
00e975e2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e975e6  4889cb                  MOV RBX,RCX
00e975e9  4889c1                  MOV RCX,RAX
00e975ec  31c0                    XOR EAX,EAX
00e975ee  e88d1e5cff              CALL 0x00459480
00e975f3  eb87                    JMP 0x00e9757c
00e975f5  4c8d0dc42e0a00          LEA R9,[0xf3a4c0]
00e975fc  4889c3                  MOV RBX,RAX
00e975ff  4889c8                  MOV RAX,RCX
00e97602  e975ffffff              JMP 0x00e9757c
00e97607  4889c3                  MOV RBX,RAX
00e9760a  4889c8                  MOV RAX,RCX
00e9760d  e96affffff              JMP 0x00e9757c
00e97612  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e9761a  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e97622  4c8d15d7510f00          LEA R10,[0xf8c800]
00e97629  4889c3                  MOV RBX,RAX
00e9762c  4889ce                  MOV RSI,RCX
00e9762f  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e97637  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e9763f  90                      NOP
00e97640  e903feffff              JMP 0x00e97448
00e97645  31c0                    XOR EAX,EAX
00e97647  4889c1                  MOV RCX,RAX
00e9764a  e811ca5dff              CALL 0x00474060
00e9764f  b801000000              MOV EAX,0x1
00e97654  31c9                    XOR ECX,ECX
00e97656  e8c5ca5dff              CALL 0x00474120
00e9765b  31c0                    XOR EAX,EAX
00e9765d  4c89db                  MOV RBX,R11
00e97660  4c89e1                  MOV RCX,R12
00e97663  488d3d4de02500          LEA RDI,[0x10f56b7]
00e9766a  4989f0                  MOV R8,RSI
00e9766d  4d89f9                  MOV R9,R15
00e97670  be08000000              MOV ESI,0x8
00e97675  e8a61e5cff              CALL 0x00459520
00e9767a  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e9767f  48ffc2                  INC RDX
00e97682  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e97687  4839d1                  CMP RCX,RDX
00e9768a  720a                    JC 0x00e97696
00e9768c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e97694  eb3c                    JMP 0x00e976d2
00e97696  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e9769b  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e976a3  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e976ab  4889d3                  MOV RBX,RDX
00e976ae  bf01000000              MOV EDI,0x1
00e976b3  488d35062e0a00          LEA RSI,[0xf3a4c0]
00e976ba  e821e05bff              CALL 0x004556e0
00e976bf  4889c6                  MOV RSI,RAX
00e976c2  4889da                  MOV RDX,RBX
00e976c5  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e976cd  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e976d2  4c8d52ff                LEA R10,[RDX + -0x1]
00e976d6  49c1e204                SHL R10,0x4
00e976da  4a895c1608              MOV qword ptr [RSI + R10*0x1 + 0x8],RBX
00e976df  833dfa1e400100          CMP dword ptr [0x022995e0],0x0
00e976e6  7410                    JZ 0x00e976f8
00e976e8  e8d3c55dff              CALL 0x00473cc0
00e976ed  498903                  MOV qword ptr [R11],RAX
00e976f0  4e8b2416                MOV R12,qword ptr [RSI + R10*0x1]
00e976f4  4d896308                MOV qword ptr [R11 + 0x8],R12
00e976f8  4a890416                MOV qword ptr [RSI + R10*0x1],RAX
00e976fc  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e97704  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e9770c  49bd617373697374616e    MOV R13,0x6e61747369737361
00e97716  4531e4                  XOR R12D,R12D
00e97719  4531db                  XOR R11D,R11D
00e9771c  4989c8                  MOV R8,RCX
00e9771f  4989d2                  MOV R10,RDX
00e97722  4989f1                  MOV R9,RSI
00e97725  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e9772d  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e97735  e91ef2ffff              JMP 0x00e96958
00e9773a  4983c710                ADD R15,0x10
00e9773e  48ffc7                  INC RDI
00e97741  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e97746  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e9774e  4839f7                  CMP RDI,RSI
00e97751  0f8d47010000            JGE 0x00e9789e
00e97757  498b07                  MOV RAX,qword ptr [R15]
00e9775a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e97760  4885c0                  TEST RAX,RAX
00e97763  0f842b010000            JZ 0x00e97894
00e97769  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00e97771  4c89bc24e0000000        MOV qword ptr [RSP + 0xe0],R15
00e97779  448b6810                MOV R13D,dword ptr [RAX + 0x10]
00e9777d  498b5708                MOV RDX,qword ptr [R15 + 0x8]
00e97781  4181fdb8cd7807          CMP R13D,0x778cdb8
00e97788  0f859a000000            JNZ 0x00e97828
00e9778e  4c8d2d2b2d0a00          LEA R13,[0xf3a4c0]
00e97795  4c39e8                  CMP RAX,R13
00e97798  0f8581000000            JNZ 0x00e9781f
00e9779e  488b3a                  MOV RDI,qword ptr [RDX]
00e977a1  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e977a5  31c0                    XOR EAX,EAX
00e977a7  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e977af  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e977b4  e8c71c5cff              CALL 0x00459480
00e977b9  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e977c1  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e977c9  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e977d1  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e977d9  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e977de  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e977e6  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e977eb  4c8b9c24a8000000        MOV R11,qword ptr [RSP + 0xa8]
00e977f3  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e977f8  4c8d2de1270900          LEA R13,[0xf29fe0]
00e977ff  4c8bbc24e0000000        MOV R15,qword ptr [RSP + 0xe0]
00e97807  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e9780f  4889d8                  MOV RAX,RBX
00e97812  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e9781a  e91bffffff              JMP 0x00e9773a
00e9781f  4c8d2dda4f0f00          LEA R13,[0xf8c800]
00e97826  eb5d                    JMP 0x00e97885
00e97828  4181fda495a138          CMP R13D,0x38a195a4
00e9782f  754d                    JNZ 0x00e9787e
00e97831  4c8d2dc84f0f00          LEA R13,[0xf8c800]
00e97838  4c39e8                  CMP RAX,R13
00e9783b  7548                    JNZ 0x00e97885
00e9783d  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e97845  488d7fe0                LEA RDI,[RDI + -0x20]
00e97849  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9784e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e97853  e833cb5dff              CALL 0x0047438b
00e97858  488b6d00                MOV RBP,qword ptr [RBP]
00e9785c  4c89e8                  MOV RAX,R13
00e9785f  4889d3                  MOV RBX,RDX
00e97862  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e9786a  e851c957ff              CALL 0x004141c0
00e9786f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e97874  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9787c  eb59                    JMP 0x00e978d7
00e9787e  4c8d2d7b4f0f00          LEA R13,[0xf8c800]
00e97885  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e9788d  4c8d2d4c270900          LEA R13,[0xf29fe0]
00e97894  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e97899  e99cfeffff              JMP 0x00e9773a
00e9789e  4c8b7c2460              MOV R15,qword ptr [RSP + 0x60]
00e978a3  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e978ab  e9abfdffff              JMP 0x00e9765b
00e978b0  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e978b5  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e978bd  488d842488010000        LEA RAX,[RSP + 0x188]
00e978c5  e896cb57ff              CALL 0x00414460
00e978ca  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e978cf  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e978d7  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e978e0  7463                    JZ 0x00e97945
00e978e2  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e978ea  4c8b02                  MOV R8,qword ptr [RDX]
00e978ed  4d85c0                  TEST R8,R8
00e978f0  7447                    JZ 0x00e97939
00e978f2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e978fa  752b                    JNZ 0x00e97927
00e978fc  4c8d0dbd2b0a00          LEA R9,[0xf3a4c0]
00e97903  4d39c8                  CMP R8,R9
00e97906  7526                    JNZ 0x00e9792e
00e97908  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9790c  488b3a                  MOV RDI,qword ptr [RDX]
00e9790f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e97913  4889cb                  MOV RBX,RCX
00e97916  4889c1                  MOV RCX,RAX
00e97919  31c0                    XOR EAX,EAX
00e9791b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e97920  e85b1b5cff              CALL 0x00459480
00e97925  eb89                    JMP 0x00e978b0
00e97927  4c8d0d922b0a00          LEA R9,[0xf3a4c0]
00e9792e  4889c3                  MOV RBX,RAX
00e97931  4889c8                  MOV RAX,RCX
00e97934  e977ffffff              JMP 0x00e978b0
00e97939  4889c3                  MOV RBX,RAX
00e9793c  4889c8                  MOV RAX,RCX
00e9793f  90                      NOP
00e97940  e96bffffff              JMP 0x00e978b0
00e97945  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e9794d  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e97955  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e9795d  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e97965  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e9796a  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e97972  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e97977  4c8b9c24a8000000        MOV R11,qword ptr [RSP + 0xa8]
00e9797f  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e97984  4c8d2d55260900          LEA R13,[0xf29fe0]
00e9798b  4c8bbc24e0000000        MOV R15,qword ptr [RSP + 0xe0]
00e97993  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e9799b  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e979a3  e992fdffff              JMP 0x00e9773a
00e979a8  31c0                    XOR EAX,EAX
00e979aa  488d1d97ab2500          LEA RBX,[0x10f2548]
00e979b1  b906000000              MOV ECX,0x6
00e979b6  4c89ef                  MOV RDI,R13
00e979b9  4c89de                  MOV RSI,R11
00e979bc  0f1f4000                NOP dword ptr [RAX]
00e979c0  e8bb1a5cff              CALL 0x00459480
00e979c5  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e979cd  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e979d5  49bd617373697374616e    MOV R13,0x6e61747369737361
00e979df  4989dc                  MOV R12,RBX
00e979e2  4989c3                  MOV R11,RAX
00e979e5  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e979ea  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e979ef  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e979f7  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e979ff  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e97a07  e94cefffff              JMP 0x00e96958
00e97a0c  4983c310                ADD R11,0x10
00e97a10  48ffc6                  INC RSI
00e97a13  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e97a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e97a20  4c39ee                  CMP RSI,R13
00e97a23  0f8d47010000            JGE 0x00e97b70
00e97a29  498b03                  MOV RAX,qword ptr [R11]
00e97a2c  4885c0                  TEST RAX,RAX
00e97a2f  74db                    JZ 0x00e97a0c
00e97a31  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00e97a39  4c899c24e0000000        MOV qword ptr [RSP + 0xe0],R11
00e97a41  448b6010                MOV R12D,dword ptr [RAX + 0x10]
00e97a45  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e97a49  4181fcb8cd7807          CMP R12D,0x778cdb8
00e97a50  0f858a000000            JNZ 0x00e97ae0
00e97a56  4c8d25632a0a00          LEA R12,[0xf3a4c0]
00e97a5d  0f1f00                  NOP dword ptr [RAX]
00e97a60  4c39e0                  CMP RAX,R12
00e97a63  756b                    JNZ 0x00e97ad0
00e97a65  4c8b02                  MOV R8,qword ptr [RDX]
00e97a68  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e97a6c  31c0                    XOR EAX,EAX
00e97a6e  4c89fb                  MOV RBX,R15
00e97a71  4889f9                  MOV RCX,RDI
00e97a74  4c89c7                  MOV RDI,R8
00e97a77  e8041a5cff              CALL 0x00459480
00e97a7c  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e97a84  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e97a8c  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e97a94  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e97a99  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e97aa1  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e97aa6  4c8b9c24e0000000        MOV R11,qword ptr [RSP + 0xe0]
00e97aae  4c8d252b250900          LEA R12,[0xf29fe0]
00e97ab5  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00e97abd  4889df                  MOV RDI,RBX
00e97ac0  4989c7                  MOV R15,RAX
00e97ac3  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e97acb  e93cffffff              JMP 0x00e97a0c
00e97ad0  4c8d25294d0f00          LEA R12,[0xf8c800]
00e97ad7  e980000000              JMP 0x00e97b5c
00e97ae0  4181fca495a138          CMP R12D,0x38a195a4
00e97ae7  756c                    JNZ 0x00e97b55
00e97ae9  4c8d25104d0f00          LEA R12,[0xf8c800]
00e97af0  4c39e0                  CMP RAX,R12
00e97af3  7567                    JNZ 0x00e97b5c
00e97af5  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00e97afa  4c89bc24d0000000        MOV qword ptr [RSP + 0xd0],R15
00e97b02  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e97b0a  488d7fe0                LEA RDI,[RDI + -0x20]
00e97b0e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e97b17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e97b20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e97b25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e97b2a  e85cc85dff              CALL 0x0047438b
00e97b2f  488b6d00                MOV RBP,qword ptr [RBP]
00e97b33  4c89e0                  MOV RAX,R12
00e97b36  4889d3                  MOV RBX,RDX
00e97b39  488d8c2488010000        LEA RCX,[RSP + 0x188]
00e97b41  e87ac657ff              CALL 0x004141c0
00e97b46  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e97b4b  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e97b53  eb53                    JMP 0x00e97ba8
00e97b55  4c8d25a44c0f00          LEA R12,[0xf8c800]
00e97b5c  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e97b64  4c8d2575240900          LEA R12,[0xf29fe0]
00e97b6b  e99cfeffff              JMP 0x00e97a0c
00e97b70  4989fb                  MOV R11,RDI
00e97b73  4d89fd                  MOV R13,R15
00e97b76  e92dfeffff              JMP 0x00e979a8
00e97b7b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e97b83  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e97b8b  488d842488010000        LEA RAX,[RSP + 0x188]
00e97b93  e8c8c857ff              CALL 0x00414460
00e97b98  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e97ba0  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e97ba8  4883bc248801000000      CMP qword ptr [RSP + 0x188],0x0
00e97bb1  745f                    JZ 0x00e97c12
00e97bb3  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e97bbb  4c8b02                  MOV R8,qword ptr [RDX]
00e97bbe  6690                    NOP
00e97bc0  4d85c0                  TEST R8,R8
00e97bc3  7442                    JZ 0x00e97c07
00e97bc5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e97bcd  7526                    JNZ 0x00e97bf5
00e97bcf  4c8d0dea280a00          LEA R9,[0xf3a4c0]
00e97bd6  4d39c8                  CMP R8,R9
00e97bd9  7521                    JNZ 0x00e97bfc
00e97bdb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e97bdf  488b3a                  MOV RDI,qword ptr [RDX]
00e97be2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e97be6  4889cb                  MOV RBX,RCX
00e97be9  4889c1                  MOV RCX,RAX
00e97bec  31c0                    XOR EAX,EAX
00e97bee  e88d185cff              CALL 0x00459480
00e97bf3  eb86                    JMP 0x00e97b7b
00e97bf5  4c8d0dc4280a00          LEA R9,[0xf3a4c0]
00e97bfc  4889c3                  MOV RBX,RAX
00e97bff  4889c8                  MOV RAX,RCX
00e97c02  e974ffffff              JMP 0x00e97b7b
00e97c07  4889c3                  MOV RBX,RAX
00e97c0a  4889c8                  MOV RAX,RCX
00e97c0d  e969ffffff              JMP 0x00e97b7b
00e97c12  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e97c1a  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e97c22  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e97c2a  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e97c2f  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e97c37  4c8b542470              MOV R10,qword ptr [RSP + 0x70]
00e97c3c  4c8b9c24e0000000        MOV R11,qword ptr [RSP + 0xe0]
00e97c44  4c8d2595230900          LEA R12,[0xf29fe0]
00e97c4b  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00e97c53  4889c7                  MOV RDI,RAX
00e97c56  4989cf                  MOV R15,RCX
00e97c59  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e97c61  e9a6fdffff              JMP 0x00e97a0c
00e97c66  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e97c6e  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e97c76  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e97c7e  6690                    NOP
00e97c80  e85ba15dff              CALL 0x00471de0
00e97c85  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e97c8d  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e97c95  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e97c9d  0f1f00                  NOP dword ptr [RAX]
00e97ca0  e93becffff              JMP 0x00e968e0
