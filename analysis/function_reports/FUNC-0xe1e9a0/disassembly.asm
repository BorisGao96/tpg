// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.trimMessagesImgBase64
// function_id: FUNC-0xe1e9a0
// entry: 0xe1e9a0  body_end(excl): 0xe1f338
// instructions: 516

00e1e9a0  4c8da424e8feffff        LEA R12,[RSP + -0x118]
00e1e9a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1e9ac  0f865c090000            JBE 0x00e1f30e
00e1e9b2  55                      PUSH RBP
00e1e9b3  4889e5                  MOV RBP,RSP
00e1e9b6  4881ec90010000          SUB RSP,0x190
00e1e9bd  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e1e9c5  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e1e9cd  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00e1e9d5  4889c2                  MOV RDX,RAX
00e1e9d8  31f6                    XOR ESI,ESI
00e1e9da  eb08                    JMP 0x00e1e9e4
00e1e9dc  4883c270                ADD RDX,0x70
00e1e9e0  498d7001                LEA RSI,[R8 + 0x1]
00e1e9e4  4839f3                  CMP RBX,RSI
00e1e9e7  0f8ed8000000            JLE 0x00e1eac5
00e1e9ed  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e1e9f5  4989f0                  MOV R8,RSI
00e1e9f8  4889d6                  MOV RSI,RDX
00e1e9fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1ea00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1ea05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1ea0a  e8cf5c65ff              CALL 0x004746de
00e1ea0f  488b6d00                MOV RBP,qword ptr [RBP]
00e1ea13  4c8b8c2430010000        MOV R9,qword ptr [RSP + 0x130]
00e1ea1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1ea20  4d85c9                  TEST R9,R9
00e1ea23  0f848f000000            JZ 0x00e1eab8
00e1ea29  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e1ea2d  4181fab8cd7807          CMP R10D,0x778cdb8
00e1ea34  7518                    JNZ 0x00e1ea4e
00e1ea36  4c8d1583ba1100          LEA R10,[0xf3a4c0]
00e1ea3d  0f1f00                  NOP dword ptr [RAX]
00e1ea40  4d39d1                  CMP R9,R10
00e1ea43  7497                    JZ 0x00e1e9dc
00e1ea45  4c8d1594b51000          LEA R10,[0xf29fe0]
00e1ea4c  eb5e                    JMP 0x00e1eaac
00e1ea4e  4181fa76de990d          CMP R10D,0xd99de76
00e1ea55  754e                    JNZ 0x00e1eaa5
00e1ea57  4c8d1582b51000          LEA R10,[0xf29fe0]
00e1ea5e  6690                    NOP
00e1ea60  4d39d1                  CMP R9,R10
00e1ea63  7547                    JNZ 0x00e1eaac
00e1ea65  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e1ea6a  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e1ea72  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e1ea7a  4c8b0e                  MOV R9,qword ptr [RSI]
00e1ea7d  4c898c2490000000        MOV qword ptr [RSP + 0x90],R9
00e1ea85  4c8b5e08                MOV R11,qword ptr [RSI + 0x8]
00e1ea89  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00e1ea8e  488b7610                MOV RSI,qword ptr [RSI + 0x10]
00e1ea92  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e1ea97  4d89cc                  MOV R12,R9
00e1ea9a  31ff                    XOR EDI,EDI
00e1ea9c  0f1f4000                NOP dword ptr [RAX]
00e1eaa0  e97c000000              JMP 0x00e1eb21
00e1eaa5  4c8d1534b51000          LEA R10,[0xf29fe0]
00e1eaac  4c8d150dba1100          LEA R10,[0xf3a4c0]
00e1eab3  e924ffffff              JMP 0x00e1e9dc
00e1eab8  4c8d1501ba1100          LEA R10,[0xf3a4c0]
00e1eabf  90                      NOP
00e1eac0  e917ffffff              JMP 0x00e1e9dc
00e1eac5  4881c490010000          ADD RSP,0x190
00e1eacc  5d                      POP RBP
00e1eacd  c3                      RET
00e1eace  4c894c1008              MOV qword ptr [RAX + RDX*0x1 + 0x8],R9
00e1ead3  4c8b8c24b0000000        MOV R9,qword ptr [RSP + 0xb0]
00e1eadb  4983c110                ADD R9,0x10
00e1eadf  498d7801                LEA RDI,[R8 + 0x1]
00e1eae3  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00e1eae8  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e1eaf0  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e1eaf8  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e1eb00  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e1eb08  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e1eb0d  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e1eb12  4c8d15c7b41000          LEA R10,[0xf29fe0]
00e1eb19  4c8ba42490000000        MOV R12,qword ptr [RSP + 0x90]
00e1eb21  4c39df                  CMP RDI,R11
00e1eb24  0f8d83030000            JGE 0x00e1eead
00e1eb2a  4d8b29                  MOV R13,qword ptr [R9]
00e1eb2d  4c8d3dccdc1600          LEA R15,[0xf8c800]
00e1eb34  4d39fd                  CMP R13,R15
00e1eb37  0f85be070000            JNZ 0x00e1f2fb
00e1eb3d  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00e1eb42  4c898c24b0000000        MOV qword ptr [RSP + 0xb0],R9
00e1eb4a  498b5908                MOV RBX,qword ptr [R9 + 0x8]
00e1eb4e  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e1eb56  4c89f8                  MOV RAX,R15
00e1eb59  488d0de3b92c00          LEA RCX,[0x10ea543]
00e1eb60  bf04000000              MOV EDI,0x4
00e1eb65  e8568b5fff              CALL 0x004176c0
00e1eb6a  488b10                  MOV RDX,qword ptr [RAX]
00e1eb6d  488d354cb91100          LEA RSI,[0xf3a4c0]
00e1eb74  4839f2                  CMP RDX,RSI
00e1eb77  0f85dc020000            JNZ 0x00e1ee59
00e1eb7d  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e1eb81  4889d0                  MOV RAX,RDX
00e1eb84  488d0d952dcd00          LEA RCX,[0x1af1920]
00e1eb8b  e8309d5eff              CALL 0x004088c0
00e1eb90  84c0                    TEST AL,AL
00e1eb92  7511                    JNZ 0x00e1eba5
00e1eb94  488d3525b91100          LEA RSI,[0xf3a4c0]
00e1eb9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1eba0  e9b4020000              JMP 0x00e1ee59
00e1eba5  488d0554dc1600          LEA RAX,[0xf8c800]
00e1ebac  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1ebb4  488d0d717d2d00          LEA RCX,[0x10f692c]
00e1ebbb  bf09000000              MOV EDI,0x9
00e1ebc0  e8fb8a5fff              CALL 0x004176c0
00e1ebc5  488d1d34dc1600          LEA RBX,[0xf8c800]
00e1ebcc  483918                  CMP qword ptr [RAX],RBX
00e1ebcf  7506                    JNZ 0x00e1ebd7
00e1ebd1  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e1ebd5  eb05                    JMP 0x00e1ebdc
00e1ebd7  ba00000000              MOV EDX,0x0
00e1ebdc  0f1f4000                NOP dword ptr [RAX]
00e1ebe0  0f856c020000            JNZ 0x00e1ee52
00e1ebe6  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e1ebee  4889d8                  MOV RAX,RBX
00e1ebf1  4889d3                  MOV RBX,RDX
00e1ebf4  488d0d03ad2c00          LEA RCX,[0x10e98fe]
00e1ebfb  bf03000000              MOV EDI,0x3
00e1ec00  e8bb8a5fff              CALL 0x004176c0
00e1ec05  488b10                  MOV RDX,qword ptr [RAX]
00e1ec08  4885d2                  TEST RDX,RDX
00e1ec0b  746a                    JZ 0x00e1ec77
00e1ec0d  448b4210                MOV R8D,dword ptr [RDX + 0x10]
00e1ec11  4c8b4808                MOV R9,qword ptr [RAX + 0x8]
00e1ec15  4181f8b8cd7807          CMP R8D,0x778cdb8
00e1ec1c  7437                    JZ 0x00e1ec55
00e1ec1e  6690                    NOP
00e1ec20  4181f876de990d          CMP R8D,0xd99de76
00e1ec27  7523                    JNZ 0x00e1ec4c
00e1ec29  4c8d05b0b31000          LEA R8,[0xf29fe0]
00e1ec30  4c39c2                  CMP RDX,R8
00e1ec33  7549                    JNZ 0x00e1ec7e
00e1ec35  498b11                  MOV RDX,qword ptr [R9]
00e1ec38  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e1ec3c  4c894c2468              MOV qword ptr [RSP + 0x68],R9
00e1ec41  31c0                    XOR EAX,EAX
00e1ec43  31c9                    XOR ECX,ECX
00e1ec45  31db                    XOR EBX,EBX
00e1ec47  e9d4040000              JMP 0x00e1f120
00e1ec4c  4c8d058db31000          LEA R8,[0xf29fe0]
00e1ec53  eb29                    JMP 0x00e1ec7e
00e1ec55  488d3564b81100          LEA RSI,[0xf3a4c0]
00e1ec5c  0f1f4000                NOP dword ptr [RAX]
00e1ec60  4839f2                  CMP RDX,RSI
00e1ec63  7509                    JNZ 0x00e1ec6e
00e1ec65  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00e1ec69  4d8b01                  MOV R8,qword ptr [R9]
00e1ec6c  eb15                    JMP 0x00e1ec83
00e1ec6e  4c8d056bb31000          LEA R8,[0xf29fe0]
00e1ec75  eb07                    JMP 0x00e1ec7e
00e1ec77  4c8d0562b31000          LEA R8,[0xf29fe0]
00e1ec7e  31d2                    XOR EDX,EDX
00e1ec80  4531c0                  XOR R8D,R8D
00e1ec83  4c89c0                  MOV RAX,R8
00e1ec86  4889d3                  MOV RBX,RDX
00e1ec89  488d0d5aa02d00          LEA RCX,[0x10f8cea]
00e1ec90  bf0b000000              MOV EDI,0xb
00e1ec95  e866656fff              CALL 0x00515200
00e1ec9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e1eca0  4885c0                  TEST RAX,RAX
00e1eca3  0f8ca2010000            JL 0x00e1ee4b
00e1eca9  488d0550db1600          LEA RAX,[0xf8c800]
00e1ecb0  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e1ecb8  488d0d3fac2c00          LEA RCX,[0x10e98fe]
00e1ecbf  bf03000000              MOV EDI,0x3
00e1ecc4  e8f7895fff              CALL 0x004176c0
00e1ecc9  488b10                  MOV RDX,qword ptr [RAX]
00e1eccc  4885d2                  TEST RDX,RDX
00e1eccf  746b                    JZ 0x00e1ed3c
00e1ecd1  448b4a10                MOV R9D,dword ptr [RDX + 0x10]
00e1ecd5  4c8b5008                MOV R10,qword ptr [RAX + 0x8]
00e1ecd9  0f1f8000000000          NOP dword ptr [RAX]
00e1ece0  4181f9b8cd7807          CMP R9D,0x778cdb8
00e1ece7  7435                    JZ 0x00e1ed1e
00e1ece9  4181f976de990d          CMP R9D,0xd99de76
00e1ecf0  7523                    JNZ 0x00e1ed15
00e1ecf2  4c8d0de7b21000          LEA R9,[0xf29fe0]
00e1ecf9  4c39ca                  CMP RDX,R9
00e1ecfc  7545                    JNZ 0x00e1ed43
00e1ecfe  498b12                  MOV RDX,qword ptr [R10]
00e1ed01  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e1ed05  4c89542468              MOV qword ptr [RSP + 0x68],R10
00e1ed0a  31c0                    XOR EAX,EAX
00e1ed0c  31c9                    XOR ECX,ECX
00e1ed0e  31db                    XOR EBX,EBX
00e1ed10  e917020000              JMP 0x00e1ef2c
00e1ed15  4c8d0dc4b21000          LEA R9,[0xf29fe0]
00e1ed1c  eb25                    JMP 0x00e1ed43
00e1ed1e  4c8d0d9bb71100          LEA R9,[0xf3a4c0]
00e1ed25  4c39ca                  CMP RDX,R9
00e1ed28  7509                    JNZ 0x00e1ed33
00e1ed2a  498b5208                MOV RDX,qword ptr [R10 + 0x8]
00e1ed2e  4d8b12                  MOV R10,qword ptr [R10]
00e1ed31  eb15                    JMP 0x00e1ed48
00e1ed33  4c8d0da6b21000          LEA R9,[0xf29fe0]
00e1ed3a  eb07                    JMP 0x00e1ed43
00e1ed3c  4c8d0d9db21000          LEA R9,[0xf29fe0]
00e1ed43  31d2                    XOR EDX,EDX
00e1ed45  4531d2                  XOR R10D,R10D
00e1ed48  4c89d0                  MOV RAX,R10
00e1ed4b  4889d3                  MOV RBX,RDX
00e1ed4e  488d0de2682d00          LEA RCX,[0x10f5637]
00e1ed55  bf08000000              MOV EDI,0x8
00e1ed5a  31f6                    XOR ESI,ESI
00e1ed5c  49c7c0ffffffff          MOV R8,-0x1
00e1ed63  e8d8296fff              CALL 0x00511740
00e1ed68  4883fb02                CMP RBX,0x2
00e1ed6c  0f85d9000000            JNZ 0x00e1ee4b
00e1ed72  488b18                  MOV RBX,qword ptr [RAX]
00e1ed75  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e1ed79  31c0                    XOR EAX,EAX
00e1ed7b  488d3db5682d00          LEA RDI,[0x10f5637]
00e1ed82  be08000000              MOV ESI,0x8
00e1ed87  e8f4a663ff              CALL 0x00459480
00e1ed8c  e88f0f5fff              CALL 0x0040fd20
00e1ed91  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e1ed99  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e1eda1  488d0d56ab2c00          LEA RCX,[0x10e98fe]
00e1eda8  bf03000000              MOV EDI,0x3
00e1edad  488d054cda1600          LEA RAX,[0xf8c800]
00e1edb4  e8a7905fff              CALL 0x00417e60
00e1edb9  488d1500b71100          LEA RDX,[0xf3a4c0]
00e1edc0  488910                  MOV qword ptr [RAX],RDX
00e1edc3  833d16a8470100          CMP dword ptr [0x022995e0],0x0
00e1edca  750a                    JNZ 0x00e1edd6
00e1edcc  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e1edd4  eb18                    JMP 0x00e1edee
00e1edd6  e8e54e65ff              CALL 0x00473cc0
00e1eddb  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e1ede3  498933                  MOV qword ptr [R11],RSI
00e1ede6  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e1edea  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1edee  48897008                MOV qword ptr [RAX + 0x8],RSI
00e1edf2  488d0507da1600          LEA RAX,[0xf8c800]
00e1edf9  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1ee01  488d0d247b2d00          LEA RCX,[0x10f692c]
00e1ee08  bf09000000              MOV EDI,0x9
00e1ee0d  e84e905fff              CALL 0x00417e60
00e1ee12  488d1de7d91600          LEA RBX,[0xf8c800]
00e1ee19  488918                  MOV qword ptr [RAX],RBX
00e1ee1c  833dbda7470100          CMP dword ptr [0x022995e0],0x0
00e1ee23  750a                    JNZ 0x00e1ee2f
00e1ee25  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1ee2d  eb18                    JMP 0x00e1ee47
00e1ee2f  e88c4e65ff              CALL 0x00473cc0
00e1ee34  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1ee3c  498913                  MOV qword ptr [R11],RDX
00e1ee3f  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e1ee43  49897308                MOV qword ptr [R11 + 0x8],RSI
00e1ee47  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1ee4b  488d1daed91600          LEA RBX,[0xf8c800]
00e1ee52  488d3567b61100          LEA RSI,[0xf3a4c0]
00e1ee59  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00e1ee5e  4989d0                  MOV R8,RDX
00e1ee61  48c1e204                SHL RDX,0x4
00e1ee65  488d1d94d91600          LEA RBX,[0xf8c800]
00e1ee6c  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e1ee74  48891c10                MOV qword ptr [RAX + RDX*0x1],RBX
00e1ee78  833d61a7470100          CMP dword ptr [0x022995e0],0x0
00e1ee7f  90                      NOP
00e1ee80  750d                    JNZ 0x00e1ee8f
00e1ee82  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e1ee8a  e93ffcffff              JMP 0x00e1eace
00e1ee8f  e82c4e65ff              CALL 0x00473cc0
00e1ee94  4c8b8c24a8000000        MOV R9,qword ptr [RSP + 0xa8]
00e1ee9c  4d890b                  MOV qword ptr [R11],R9
00e1ee9f  4c8b541008              MOV R10,qword ptr [RAX + RDX*0x1 + 0x8]
00e1eea4  4d895308                MOV qword ptr [R11 + 0x8],R10
00e1eea8  e921fcffff              JMP 0x00e1eace
00e1eead  4c89e0                  MOV RAX,R12
00e1eeb0  4c89db                  MOV RBX,R11
00e1eeb3  4889f1                  MOV RCX,RSI
00e1eeb6  e8050f5fff              CALL 0x0040fdc0
00e1eebb  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e1eec0  486bf270                IMUL RSI,RDX,0x70
00e1eec4  488d3d15b11000          LEA RDI,[0xf29fe0]
00e1eecb  4c8b8424a0010000        MOV R8,qword ptr [RSP + 0x1a0]
00e1eed3  49897c3010              MOV qword ptr [R8 + RSI*0x1 + 0x10],RDI
00e1eed8  833d01a7470100          CMP dword ptr [0x022995e0],0x0
00e1eedf  90                      NOP
00e1eee0  7411                    JZ 0x00e1eef3
00e1eee2  e8d94d65ff              CALL 0x00473cc0
00e1eee7  498903                  MOV qword ptr [R11],RAX
00e1eeea  4d8b4c3018              MOV R9,qword ptr [R8 + RSI*0x1 + 0x18]
00e1eeef  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e1eef3  4989443018              MOV qword ptr [R8 + RSI*0x1 + 0x18],RAX
00e1eef8  4c89c0                  MOV RAX,R8
00e1eefb  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e1ef03  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e1ef0b  4989d0                  MOV R8,RDX
00e1ef0e  4c8d15abb51100          LEA R10,[0xf3a4c0]
00e1ef15  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e1ef1d  0f1f00                  NOP dword ptr [RAX]
00e1ef20  e9b7faffff              JMP 0x00e1e9dc
00e1ef25  4883c210                ADD RDX,0x10
00e1ef29  48ffc0                  INC RAX
00e1ef2c  4c39d0                  CMP RAX,R10
00e1ef2f  0f8d15010000            JGE 0x00e1f04a
00e1ef35  4c8b1a                  MOV R11,qword ptr [RDX]
00e1ef38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1ef40  4d85db                  TEST R11,R11
00e1ef43  0f84f5000000            JZ 0x00e1f03e
00e1ef49  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e1ef4e  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e1ef56  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e1ef5a  4c8b6a08                MOV R13,qword ptr [RDX + 0x8]
00e1ef5e  6690                    NOP
00e1ef60  4181fcb8cd7807          CMP R12D,0x778cdb8
00e1ef67  7557                    JNZ 0x00e1efc0
00e1ef69  4c8d2550b51100          LEA R12,[0xf3a4c0]
00e1ef70  4d39e3                  CMP R11,R12
00e1ef73  753b                    JNZ 0x00e1efb0
00e1ef75  498b7d00                MOV RDI,qword ptr [R13]
00e1ef79  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e1ef7d  31c0                    XOR EAX,EAX
00e1ef7f  90                      NOP
00e1ef80  e8fba463ff              CALL 0x00459480
00e1ef85  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1ef8d  4c8d0d4cb01000          LEA R9,[0xf29fe0]
00e1ef94  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00e1ef99  4c8d2560d81600          LEA R12,[0xf8c800]
00e1efa0  4889d9                  MOV RCX,RBX
00e1efa3  4889c3                  MOV RBX,RAX
00e1efa6  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1efab  e975ffffff              JMP 0x00e1ef25
00e1efb0  4c8d2549d81600          LEA R12,[0xf8c800]
00e1efb7  e969ffffff              JMP 0x00e1ef25
00e1efc0  4181fca495a138          CMP R12D,0x38a195a4
00e1efc7  7569                    JNZ 0x00e1f032
00e1efc9  4c8d2530d81600          LEA R12,[0xf8c800]
00e1efd0  4d39e3                  CMP R11,R12
00e1efd3  0f854cffffff            JNZ 0x00e1ef25
00e1efd9  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e1efde  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e1efe3  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e1efeb  488d7fe0                LEA RDI,[RDI + -0x20]
00e1efef  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1eff8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1f000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1f005  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1f00a  e87c5365ff              CALL 0x0047438b
00e1f00f  488b6d00                MOV RBP,qword ptr [RBP]
00e1f013  4c89e0                  MOV RAX,R12
00e1f016  4c89eb                  MOV RBX,R13
00e1f019  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e1f021  e89a515fff              CALL 0x004141c0
00e1f026  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e1f02b  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e1f030  eb4a                    JMP 0x00e1f07c
00e1f032  4c8d25c7d71600          LEA R12,[0xf8c800]
00e1f039  e9e7feffff              JMP 0x00e1ef25
00e1f03e  4c8d25bbd71600          LEA R12,[0xf8c800]
00e1f045  e9dbfeffff              JMP 0x00e1ef25
00e1f04a  4889ca                  MOV RDX,RCX
00e1f04d  4989da                  MOV R10,RBX
00e1f050  e9f3fcffff              JMP 0x00e1ed48
00e1f055  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e1f05a  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e1f062  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e1f06a  e8f1535fff              CALL 0x00414460
00e1f06f  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e1f074  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e1f07c  4883bc24c000000000      CMP qword ptr [RSP + 0xc0],0x0
00e1f085  745e                    JZ 0x00e1f0e5
00e1f087  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e1f08f  4c8b02                  MOV R8,qword ptr [RDX]
00e1f092  4d85c0                  TEST R8,R8
00e1f095  7443                    JZ 0x00e1f0da
00e1f097  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1f09f  90                      NOP
00e1f0a0  7526                    JNZ 0x00e1f0c8
00e1f0a2  4c8d0d17b41100          LEA R9,[0xf3a4c0]
00e1f0a9  4d39c8                  CMP R8,R9
00e1f0ac  7521                    JNZ 0x00e1f0cf
00e1f0ae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1f0b2  488b3a                  MOV RDI,qword ptr [RDX]
00e1f0b5  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1f0b9  4889cb                  MOV RBX,RCX
00e1f0bc  4889c1                  MOV RCX,RAX
00e1f0bf  31c0                    XOR EAX,EAX
00e1f0c1  e8baa363ff              CALL 0x00459480
00e1f0c6  eb8d                    JMP 0x00e1f055
00e1f0c8  4c8d0df1b31100          LEA R9,[0xf3a4c0]
00e1f0cf  4889c3                  MOV RBX,RAX
00e1f0d2  4889c8                  MOV RAX,RCX
00e1f0d5  e97bffffff              JMP 0x00e1f055
00e1f0da  4889c3                  MOV RBX,RAX
00e1f0dd  4889c8                  MOV RAX,RCX
00e1f0e0  e970ffffff              JMP 0x00e1f055
00e1f0e5  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1f0ed  4c8d0decae1000          LEA R9,[0xf29fe0]
00e1f0f4  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00e1f0f9  4c8d2500d71600          LEA R12,[0xf8c800]
00e1f100  4889cb                  MOV RBX,RCX
00e1f103  4889c1                  MOV RCX,RAX
00e1f106  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1f10b  e915feffff              JMP 0x00e1ef25
00e1f110  4883c210                ADD RDX,0x10
00e1f114  48ffc0                  INC RAX
00e1f117  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1f120  4c39c8                  CMP RAX,R9
00e1f123  0f8d08010000            JGE 0x00e1f231
00e1f129  4c8b12                  MOV R10,qword ptr [RDX]
00e1f12c  4d85d2                  TEST R10,R10
00e1f12f  0f84f0000000            JZ 0x00e1f225
00e1f135  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e1f13a  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e1f142  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1f146  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e1f14a  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1f151  7553                    JNZ 0x00e1f1a6
00e1f153  4c8d1d66b31100          LEA R11,[0xf3a4c0]
00e1f15a  4d39da                  CMP R10,R11
00e1f15d  753b                    JNZ 0x00e1f19a
00e1f15f  498b3c24                MOV RDI,qword ptr [R12]
00e1f163  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e1f168  31c0                    XOR EAX,EAX
00e1f16a  e811a363ff              CALL 0x00459480
00e1f16f  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1f177  4c8d0562ae1000          LEA R8,[0xf29fe0]
00e1f17e  4c8b4c2468              MOV R9,qword ptr [RSP + 0x68]
00e1f183  4c8d1d76d61600          LEA R11,[0xf8c800]
00e1f18a  4889d9                  MOV RCX,RBX
00e1f18d  4889c3                  MOV RBX,RAX
00e1f190  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1f195  e976ffffff              JMP 0x00e1f110
00e1f19a  4c8d1d5fd61600          LEA R11,[0xf8c800]
00e1f1a1  e96affffff              JMP 0x00e1f110
00e1f1a6  4181fba495a138          CMP R11D,0x38a195a4
00e1f1ad  7566                    JNZ 0x00e1f215
00e1f1af  4c8d1d4ad61600          LEA R11,[0xf8c800]
00e1f1b6  4d39da                  CMP R10,R11
00e1f1b9  0f8551ffffff            JNZ 0x00e1f110
00e1f1bf  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e1f1c4  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e1f1cc  488dbc24c0000000        LEA RDI,[RSP + 0xc0]
00e1f1d4  488d7fe0                LEA RDI,[RDI + -0x20]
00e1f1d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1f1e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1f1e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1f1ea  e89c5165ff              CALL 0x0047438b
00e1f1ef  488b6d00                MOV RBP,qword ptr [RBP]
00e1f1f3  4c89d8                  MOV RAX,R11
00e1f1f6  4c89e3                  MOV RBX,R12
00e1f1f9  488d8c24c0000000        LEA RCX,[RSP + 0xc0]
00e1f201  e8ba4f5fff              CALL 0x004141c0
00e1f206  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e1f20b  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e1f213  eb4e                    JMP 0x00e1f263
00e1f215  4c8d1de4d51600          LEA R11,[0xf8c800]
00e1f21c  0f1f4000                NOP dword ptr [RAX]
00e1f220  e9ebfeffff              JMP 0x00e1f110
00e1f225  4c8d1dd4d51600          LEA R11,[0xf8c800]
00e1f22c  e9dffeffff              JMP 0x00e1f110
00e1f231  4889ca                  MOV RDX,RCX
00e1f234  4989d8                  MOV R8,RBX
00e1f237  e947faffff              JMP 0x00e1ec83
00e1f23c  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e1f241  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e1f249  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00e1f251  e80a525fff              CALL 0x00414460
00e1f256  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e1f25b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e1f263  4883bc24c000000000      CMP qword ptr [RSP + 0xc0],0x0
00e1f26c  7462                    JZ 0x00e1f2d0
00e1f26e  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e1f276  4c8b02                  MOV R8,qword ptr [RDX]
00e1f279  4d85c0                  TEST R8,R8
00e1f27c  7447                    JZ 0x00e1f2c5
00e1f27e  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1f286  7526                    JNZ 0x00e1f2ae
00e1f288  4c8d0d31b21100          LEA R9,[0xf3a4c0]
00e1f28f  4d39c8                  CMP R8,R9
00e1f292  7521                    JNZ 0x00e1f2b5
00e1f294  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1f298  488b3a                  MOV RDI,qword ptr [RDX]
00e1f29b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1f29f  4889cb                  MOV RBX,RCX
00e1f2a2  4889c1                  MOV RCX,RAX
00e1f2a5  31c0                    XOR EAX,EAX
00e1f2a7  e8d4a163ff              CALL 0x00459480
00e1f2ac  eb8e                    JMP 0x00e1f23c
00e1f2ae  4c8d0d0bb21100          LEA R9,[0xf3a4c0]
00e1f2b5  4889c3                  MOV RBX,RAX
00e1f2b8  4889c8                  MOV RAX,RCX
00e1f2bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1f2c0  e977ffffff              JMP 0x00e1f23c
00e1f2c5  4889c3                  MOV RBX,RAX
00e1f2c8  4889c8                  MOV RAX,RCX
00e1f2cb  e96cffffff              JMP 0x00e1f23c
00e1f2d0  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1f2d8  4c8d0501ad1000          LEA R8,[0xf29fe0]
00e1f2df  4c8b4c2468              MOV R9,qword ptr [RSP + 0x68]
00e1f2e4  4c8d1d15d51600          LEA R11,[0xf8c800]
00e1f2eb  4889cb                  MOV RBX,RCX
00e1f2ee  4889c1                  MOV RCX,RAX
00e1f2f1  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e1f2f6  e915feffff              JMP 0x00e1f110
00e1f2fb  4c89e8                  MOV RAX,R13
00e1f2fe  4c89fb                  MOV RBX,R15
00e1f301  488d0d18581500          LEA RCX,[0xf74b20]
00e1f308  e833065fff              CALL 0x0040f940
00e1f30e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1f313  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1f318  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1f31d  0f1f00                  NOP dword ptr [RAX]
00e1f320  e8bb2a65ff              CALL 0x00471de0
00e1f325  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1f32a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1f32f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1f334  e967f6ffff              JMP 0x00e1e9a0
