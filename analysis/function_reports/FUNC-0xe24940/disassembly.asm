// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerCommon
// function_id: FUNC-0xe24940
// entry: 0xe24940  body_end(excl): 0xe253ef
// instructions: 479

00e24940  4c8da424c8f7ffff        LEA R12,[RSP + -0x838]
00e24948  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2494c  0f86620a0000            JBE 0x00e253b4
00e24952  55                      PUSH RBP
00e24953  4889e5                  MOV RBP,RSP
00e24956  4881ecb0080000          SUB RSP,0x8b0
00e2495d  48898424c0080000        MOV qword ptr [RSP + 0x8c0],RAX
00e24965  4889b424e0080000        MOV qword ptr [RSP + 0x8e0],RSI
00e2496d  4889bc24d8080000        MOV qword ptr [RSP + 0x8d8],RDI
00e24975  48898c24d0080000        MOV qword ptr [RSP + 0x8d0],RCX
00e2497d  48899c24c8080000        MOV qword ptr [RSP + 0x8c8],RBX
00e24985  488d05748e1200          LEA RAX,[0xf4d800]
00e2498c  e8efd95eff              CALL 0x00412380
00e24991  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e24999  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e249a1  488d0d07a92c00          LEA RCX,[0x10ef2af]
00e249a8  488908                  MOV qword ptr [RAX],RCX
00e249ab  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e249b3  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e249bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e249c0  e8db56efff              CALL 0x00d1a0a0
00e249c5  84c0                    TEST AL,AL
00e249c7  751c                    JNZ 0x00e249e5
00e249c9  41bc01000000            MOV R12D,0x1
00e249cf  ba01000000              MOV EDX,0x1
00e249d4  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e249dc  0f1f4000                NOP dword ptr [RAX]
00e249e0  e940010000              JMP 0x00e24b25
00e249e5  488dbc24b0060000        LEA RDI,[RSP + 0x6b0]
00e249ed  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e249f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e249ff  90                      NOP
00e24a00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24a05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24a0a  e8e9f864ff              CALL 0x004742f8
00e24a0f  488b6d00                MOV RBP,qword ptr [RBP]
00e24a13  e84827efff              CALL 0x00d17160
00e24a18  488dbc24b0060000        LEA RDI,[RSP + 0x6b0]
00e24a20  4889e6                  MOV RSI,RSP
00e24a23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24a28  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24a2d  e84efb64ff              CALL 0x00474580
00e24a32  488b6d00                MOV RBP,qword ptr [RBP]
00e24a36  488dbc24b0040000        LEA RDI,[RSP + 0x4b0]
00e24a3e  488db424b0060000        LEA RSI,[RSP + 0x6b0]
00e24a46  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24a4b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24a50  e82bfb64ff              CALL 0x00474580
00e24a55  488b6d00                MOV RBP,qword ptr [RBP]
00e24a59  4885c0                  TEST RAX,RAX
00e24a5c  7418                    JZ 0x00e24a76
00e24a5e  41bc01000000            MOV R12D,0x1
00e24a64  ba01000000              MOV EDX,0x1
00e24a69  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e24a71  e9af000000              JMP 0x00e24b25
00e24a76  488b9c2410060000        MOV RBX,qword ptr [RSP + 0x610]
00e24a7e  488d05db7a1600          LEA RAX,[0xf8c560]
00e24a85  488d0de2de2c00          LEA RCX,[0x10f296e]
00e24a8c  bf06000000              MOV EDI,0x6
00e24a91  e8ea2f5fff              CALL 0x00417a80
00e24a96  84db                    TEST BL,BL
00e24a98  7417                    JZ 0x00e24ab1
00e24a9a  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e24a9e  6690                    NOP
00e24aa0  4885d2                  TEST RDX,RDX
00e24aa3  740c                    JZ 0x00e24ab1
00e24aa5  4c8b18                  MOV R11,qword ptr [RAX]
00e24aa8  4c8b6010                MOV R12,qword ptr [RAX + 0x10]
00e24aac  4c89d8                  MOV RAX,R11
00e24aaf  eb74                    JMP 0x00e24b25
00e24ab1  b96f757470              MOV ECX,0x7074756f
00e24ab6  81f96f757470            CMP ECX,0x7074756f
00e24abc  752b                    JNZ 0x00e24ae9
00e24abe  488d053b8d1200          LEA RAX,[0xf4d800]
00e24ac5  e8b6d85eff              CALL 0x00412380
00e24aca  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e24ad2  488d0dd6a72c00          LEA RCX,[0x10ef2af]
00e24ad9  488908                  MOV qword ptr [RAX],RCX
00e24adc  41bc01000000            MOV R12D,0x1
00e24ae2  ba01000000              MOV EDX,0x1
00e24ae7  eb3c                    JMP 0x00e24b25
00e24ae9  488d05708d1200          LEA RAX,[0xf4d860]
00e24af0  e88bd85eff              CALL 0x00412380
00e24af5  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e24afd  488d0daba72c00          LEA RCX,[0x10ef2af]
00e24b04  488908                  MOV qword ptr [RAX],RCX
00e24b07  48c7401806000000        MOV qword ptr [RAX + 0x18],0x6
00e24b0f  488d0d2ede2c00          LEA RCX,[0x10f2944]
00e24b16  48894810                MOV qword ptr [RAX + 0x10],RCX
00e24b1a  41bc02000000            MOV R12D,0x2
00e24b20  ba02000000              MOV EDX,0x2
00e24b25  440f11bc24d8030000      MOVUPS xmmword ptr [RSP + 0x3d8],XMM15
00e24b2e  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e24b36  488d7fd0                LEA RDI,[RDI + -0x30]
00e24b3a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e24b40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24b45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24b4a  e813f864ff              CALL 0x00474362
00e24b4f  488b6d00                MOV RBP,qword ptr [RBP]
00e24b53  4c8b9c24c0080000        MOV R11,qword ptr [RSP + 0x8c0]
00e24b5b  4d8b6b38                MOV R13,qword ptr [R11 + 0x38]
00e24b5f  4d8b5b40                MOV R11,qword ptr [R11 + 0x40]
00e24b63  4d8b6d30                MOV R13,qword ptr [R13 + 0x30]
00e24b67  4c8d3dcf242d00          LEA R15,[0x10f703d]
00e24b6e  4c893c24                MOV qword ptr [RSP],R15
00e24b72  48c744240809000000      MOV qword ptr [RSP + 0x8],0x9
00e24b7b  488b9c24c8080000        MOV RBX,qword ptr [RSP + 0x8c8]
00e24b83  488b8c24d0080000        MOV RCX,qword ptr [RSP + 0x8d0]
00e24b8b  488bbc24d8080000        MOV RDI,qword ptr [RSP + 0x8d8]
00e24b93  488bb424e0080000        MOV RSI,qword ptr [RSP + 0x8e0]
00e24b9b  4989c0                  MOV R8,RAX
00e24b9e  4989d1                  MOV R9,RDX
00e24ba1  4d89e2                  MOV R10,R12
00e24ba4  4c89d8                  MOV RAX,R11
00e24ba7  41ffd5                  CALL R13
00e24baa  488b542410              MOV RDX,qword ptr [RSP + 0x10]
00e24baf  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e24bb7  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e24bbf  488d742418              LEA RSI,[RSP + 0x18]
00e24bc4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24bc9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24bce  e8b7fa64ff              CALL 0x0047468a
00e24bd3  488b6d00                MOV RBP,qword ptr [RBP]
00e24bd7  488b9424d8030000        MOV RDX,qword ptr [RSP + 0x3d8]
00e24bdf  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e24be7  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e24bef  488db424e0030000        LEA RSI,[RSP + 0x3e0]
00e24bf7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e24c00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e24c05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e24c0a  e87bfa64ff              CALL 0x0047468a
00e24c0f  488b6d00                MOV RBP,qword ptr [RBP]
00e24c13  4885c0                  TEST RAX,RAX
00e24c16  0f857e070000            JNZ 0x00e2539a
00e24c1c  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e24c24  4c8b942468030000        MOV R10,qword ptr [RSP + 0x368]
00e24c2c  4883fa06                CMP RDX,0x6
00e24c30  7530                    JNZ 0x00e24c62
00e24c32  41813a52454a45          CMP dword ptr [R10],0x454a4552
00e24c39  750f                    JNZ 0x00e24c4a
00e24c3b  6641817a044354          CMP word ptr [R10 + 0x4],0x5443
00e24c42  746e                    JZ 0x00e24cb2
00e24c44  4883fa06                CMP RDX,0x6
00e24c48  eb04                    JMP 0x00e24c4e
00e24c4a  4883fa06                CMP RDX,0x6
00e24c4e  7512                    JNZ 0x00e24c62
00e24c50  41813a52455649          CMP dword ptr [R10],0x49564552
00e24c57  7509                    JNZ 0x00e24c62
00e24c59  6641817a044557          CMP word ptr [R10 + 0x4],0x5745
00e24c60  7450                    JZ 0x00e24cb2
00e24c62  4883fa08                CMP RDX,0x8
00e24c66  7511                    JNZ 0x00e24c79
00e24c68  49bb444154414d41534b    MOV R11,0x4b53414d41544144
00e24c72  4d391a                  CMP qword ptr [R10],R11
00e24c75  743b                    JZ 0x00e24cb2
00e24c77  eb0a                    JMP 0x00e24c83
00e24c79  49bb444154414d41534b    MOV R11,0x4b53414d41544144
00e24c83  4883fa07                CMP RDX,0x7
00e24c87  0f85f4060000            JNZ 0x00e25381
00e24c8d  41813a4f425345          CMP dword ptr [R10],0x4553424f
00e24c94  0f85e7060000            JNZ 0x00e25381
00e24c9a  6641817a045256          CMP word ptr [R10 + 0x4],0x5652
00e24ca1  0f85da060000            JNZ 0x00e25381
00e24ca7  41807a0645              CMP byte ptr [R10 + 0x6],0x45
00e24cac  0f85cf060000            JNZ 0x00e25381
00e24cb2  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e24cba  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e24cc2  e8f927efff              CALL 0x00d174c0
00e24cc7  84c0                    TEST AL,AL
00e24cc9  0f85c6010000            JNZ 0x00e24e95
00e24ccf  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24cd7  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24cde  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24ce6  488d1d03622d00          LEA RBX,[0x10faef0]
00e24ced  b90d000000              MOV ECX,0xd
00e24cf2  488d3dc7571100          LEA RDI,[0xf3a4c0]
00e24cf9  488d3540f3cc00          LEA RSI,[0x1af4040]
00e24d00  41ffd0                  CALL R8
00e24d03  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00e24d0b  488b9c24a0030000        MOV RBX,qword ptr [RSP + 0x3a0]
00e24d13  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00e24d1b  488d3dfe90cc00          LEA RDI,[0x1aede20]
00e24d22  be01000000              MOV ESI,0x1
00e24d27  e814d26eff              CALL 0x00511f40
00e24d2c  e8efaf5eff              CALL 0x0040fd20
00e24d31  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24d39  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24d40  488d1d36702d00          LEA RBX,[0x10fbd7d]
00e24d47  b90e000000              MOV ECX,0xe
00e24d4c  488d3d6d571100          LEA RDI,[0xf3a4c0]
00e24d53  4889c6                  MOV RSI,RAX
00e24d56  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24d5e  6690                    NOP
00e24d60  41ffd0                  CALL R8
00e24d63  488b8424d8080000        MOV RAX,qword ptr [RSP + 0x8d8]
00e24d6b  488b9c24e0080000        MOV RBX,qword ptr [RSP + 0x8e0]
00e24d73  e8a8af5eff              CALL 0x0040fd20
00e24d78  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24d80  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24d87  488d1da0802d00          LEA RBX,[0x10fce2e]
00e24d8e  b90f000000              MOV ECX,0xf
00e24d93  488d3d26571100          LEA RDI,[0xf3a4c0]
00e24d9a  4889c6                  MOV RSI,RAX
00e24d9d  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24da5  41ffd0                  CALL R8
00e24da8  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00e24db0  488b9c24b8030000        MOV RBX,qword ptr [RSP + 0x3b8]
00e24db8  e863af5eff              CALL 0x0040fd20
00e24dbd  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24dc5  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24dcc  488d1d25e72d00          LEA RBX,[0x11034f8]
00e24dd3  b914000000              MOV ECX,0x14
00e24dd8  488d3de1561100          LEA RDI,[0xf3a4c0]
00e24ddf  4889c6                  MOV RSI,RAX
00e24de2  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24dea  41ffd0                  CALL R8
00e24ded  488b842480030000        MOV RAX,qword ptr [RSP + 0x380]
00e24df5  488b9c2488030000        MOV RBX,qword ptr [RSP + 0x388]
00e24dfd  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e24e05  488d3d1490cc00          LEA RDI,[0x1aede20]
00e24e0c  be01000000              MOV ESI,0x1
00e24e11  e82ad16eff              CALL 0x00511f40
00e24e16  e805af5eff              CALL 0x0040fd20
00e24e1b  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24e23  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24e2a  488d1d0c802d00          LEA RBX,[0x10fce3d]
00e24e31  b90f000000              MOV ECX,0xf
00e24e36  488d3d83561100          LEA RDI,[0xf3a4c0]
00e24e3d  4889c6                  MOV RSI,RAX
00e24e40  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24e48  41ffd0                  CALL R8
00e24e4b  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e24e53  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e24e5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e24e60  e8bbae5eff              CALL 0x0040fd20
00e24e65  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00e24e6d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e24e74  488d1dfca62d00          LEA RBX,[0x10ff577]
00e24e7b  b911000000              MOV ECX,0x11
00e24e80  488d3d39561100          LEA RDI,[0xf3a4c0]
00e24e87  4889c6                  MOV RSI,RAX
00e24e8a  488b8424d0080000        MOV RAX,qword ptr [RSP + 0x8d0]
00e24e92  41ffd0                  CALL R8
00e24e95  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e24e9d  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e24ea5  e8b66aefff              CALL 0x00d1b960
00e24eaa  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e24eb2  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e24eba  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e24ec2  e8592eefff              CALL 0x00d17d20
00e24ec7  440f11bc24e0020000      MOVUPS xmmword ptr [RSP + 0x2e0],XMM15
00e24ed0  440f11bc24f0020000      MOVUPS xmmword ptr [RSP + 0x2f0],XMM15
00e24ed9  488d0de0551100          LEA RCX,[0xf3a4c0]
00e24ee0  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e24ee8  488d1561f1cc00          LEA RDX,[0x1af4050]
00e24eef  48899424e8020000        MOV qword ptr [RSP + 0x2e8],RDX
00e24ef7  e824ae5eff              CALL 0x0040fd20
00e24efc  488d0dbd551100          LEA RCX,[0xf3a4c0]
00e24f03  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e24f0b  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e24f13  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e24f1b  488d9c24e0020000        LEA RBX,[RSP + 0x2e0]
00e24f23  bf02000000              MOV EDI,0x2
00e24f28  4889f9                  MOV RCX,RDI
00e24f2b  e890f8caff              CALL 0x00ad47c0
00e24f30  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e24f38  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e24f40  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e24f48  e89335efff              CALL 0x00d184e0
00e24f4d  440f11bc24c0020000      MOVUPS xmmword ptr [RSP + 0x2c0],XMM15
00e24f56  440f11bc24d0020000      MOVUPS xmmword ptr [RSP + 0x2d0],XMM15
00e24f5f  488d0d5a551100          LEA RCX,[0xf3a4c0]
00e24f66  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e24f6e  488d15ebf0cc00          LEA RDX,[0x1af4060]
00e24f75  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e24f7d  0f1f00                  NOP dword ptr [RAX]
00e24f80  e89bad5eff              CALL 0x0040fd20
00e24f85  488d0d34551100          LEA RCX,[0xf3a4c0]
00e24f8c  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e24f94  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00e24f9c  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e24fa4  488d9c24c0020000        LEA RBX,[RSP + 0x2c0]
00e24fac  bf02000000              MOV EDI,0x2
00e24fb1  4889f9                  MOV RCX,RDI
00e24fb4  e807f8caff              CALL 0x00ad47c0
00e24fb9  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e24fc1  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e24fc9  488d0d205f2d00          LEA RCX,[0x10faef0]
00e24fd0  bf0d000000              MOV EDI,0xd
00e24fd5  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e24fdd  0f1f00                  NOP dword ptr [RAX]
00e24fe0  e89b40ffff              CALL 0x00e19080
00e24fe5  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00e24fee  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00e24ff7  488d0dc2541100          LEA RCX,[0xf3a4c0]
00e24ffe  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e25006  488d1563f0cc00          LEA RDX,[0x1af4070]
00e2500d  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e25015  e806ad5eff              CALL 0x0040fd20
00e2501a  488d0d9f541100          LEA RCX,[0xf3a4c0]
00e25021  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e25029  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e25031  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e25039  488d9c24a0020000        LEA RBX,[RSP + 0x2a0]
00e25041  bf02000000              MOV EDI,0x2
00e25046  4889f9                  MOV RCX,RDI
00e25049  e872f7caff              CALL 0x00ad47c0
00e2504e  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e25056  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e2505e  488d0d186d2d00          LEA RCX,[0x10fbd7d]
00e25065  bf0e000000              MOV EDI,0xe
00e2506a  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e25072  e80940ffff              CALL 0x00e19080
00e25077  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00e25080  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00e25089  488d0d30541100          LEA RCX,[0xf3a4c0]
00e25090  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e25098  488d15e1efcc00          LEA RDX,[0x1af4080]
00e2509f  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e250a7  e874ac5eff              CALL 0x0040fd20
00e250ac  488d0d0d541100          LEA RCX,[0xf3a4c0]
00e250b3  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e250bb  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00e250c3  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e250cb  488d9c2480020000        LEA RBX,[RSP + 0x280]
00e250d3  bf02000000              MOV EDI,0x2
00e250d8  4889f9                  MOV RCX,RDI
00e250db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e250e0  e8dbf6caff              CALL 0x00ad47c0
00e250e5  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e250ed  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e250f5  488d0d327d2d00          LEA RCX,[0x10fce2e]
00e250fc  bf0f000000              MOV EDI,0xf
00e25101  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e25109  e8723fffff              CALL 0x00e19080
00e2510e  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e25117  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e25120  488d0d99531100          LEA RCX,[0xf3a4c0]
00e25127  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e2512f  488d155aefcc00          LEA RDX,[0x1af4090]
00e25136  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e2513e  6690                    NOP
00e25140  e8dbab5eff              CALL 0x0040fd20
00e25145  488d0d74531100          LEA RCX,[0xf3a4c0]
00e2514c  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e25154  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e2515c  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e25164  488d9c2460020000        LEA RBX,[RSP + 0x260]
00e2516c  bf02000000              MOV EDI,0x2
00e25171  4889f9                  MOV RCX,RDI
00e25174  e847f6caff              CALL 0x00ad47c0
00e25179  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e25181  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e25189  488d0d93b82d00          LEA RCX,[0x1100a23]
00e25190  bf12000000              MOV EDI,0x12
00e25195  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e2519d  0f1f00                  NOP dword ptr [RAX]
00e251a0  e8db3effff              CALL 0x00e19080
00e251a5  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e251ae  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e251b7  488d0d02531100          LEA RCX,[0xf3a4c0]
00e251be  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e251c6  488d15d3eecc00          LEA RDX,[0x1af40a0]
00e251cd  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e251d5  e846ab5eff              CALL 0x0040fd20
00e251da  488d0ddf521100          LEA RCX,[0xf3a4c0]
00e251e1  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e251e9  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e251f1  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e251f9  488d9c2440020000        LEA RBX,[RSP + 0x240]
00e25201  bf02000000              MOV EDI,0x2
00e25206  4889f9                  MOV RCX,RDI
00e25209  e8b2f5caff              CALL 0x00ad47c0
00e2520e  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e25216  488b9c24d0080000        MOV RBX,qword ptr [RSP + 0x8d0]
00e2521e  488d0d187c2d00          LEA RCX,[0x10fce3d]
00e25225  bf0f000000              MOV EDI,0xf
00e2522a  488b8424c8080000        MOV RAX,qword ptr [RSP + 0x8c8]
00e25232  e8493effff              CALL 0x00e19080
00e25237  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e25240  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e25249  488d0d70521100          LEA RCX,[0xf3a4c0]
00e25250  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e25258  488d1551eecc00          LEA RDX,[0x1af40b0]
00e2525f  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e25267  e8b4aa5eff              CALL 0x0040fd20
00e2526c  488d0d4d521100          LEA RCX,[0xf3a4c0]
00e25273  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e2527b  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e25283  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e2528b  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e25293  bf02000000              MOV EDI,0x2
00e25298  4889f9                  MOV RCX,RDI
00e2529b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e252a0  e81bf5caff              CALL 0x00ad47c0
00e252a5  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e252ae  488d0d0b521100          LEA RCX,[0xf3a4c0]
00e252b5  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e252bd  488d0dfcedcc00          LEA RCX,[0x1af40c0]
00e252c4  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e252cc  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e252d4  b901000000              MOV ECX,0x1
00e252d9  4889cf                  MOV RDI,RCX
00e252dc  0f1f4000                NOP dword ptr [RAX]
00e252e0  e85bf6caff              CALL 0x00ad4940
00e252e5  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e252ed  488b942468030000        MOV RDX,qword ptr [RSP + 0x368]
00e252f5  4883f906                CMP RCX,0x6
00e252f9  7548                    JNZ 0x00e25343
00e252fb  813a52454a45            CMP dword ptr [RDX],0x454a4552
00e25301  750e                    JNZ 0x00e25311
00e25303  66817a044354            CMP word ptr [RDX + 0x4],0x5443
00e25309  741c                    JZ 0x00e25327
00e2530b  4883f906                CMP RCX,0x6
00e2530f  eb04                    JMP 0x00e25315
00e25311  4883f906                CMP RCX,0x6
00e25315  752c                    JNZ 0x00e25343
00e25317  813a52455649            CMP dword ptr [RDX],0x49564552
00e2531d  7524                    JNZ 0x00e25343
00e2531f  66817a044557            CMP word ptr [RDX + 0x4],0x5745
00e25325  751c                    JNZ 0x00e25343
00e25327  b801000000              MOV EAX,0x1
00e2532c  31db                    XOR EBX,EBX
00e2532e  31c9                    XOR ECX,ECX
00e25330  31ff                    XOR EDI,EDI
00e25332  31f6                    XOR ESI,ESI
00e25334  4989c8                  MOV R8,RCX
00e25337  4989f9                  MOV R9,RDI
00e2533a  4881c4b0080000          ADD RSP,0x8b0
00e25341  5d                      POP RBP
00e25342  c3                      RET
00e25343  4883f908                CMP RCX,0x8
00e25347  7538                    JNZ 0x00e25381
00e25349  49ba444154414d41534b    MOV R10,0x4b53414d41544144
00e25353  4c3912                  CMP qword ptr [RDX],R10
00e25356  7529                    JNZ 0x00e25381
00e25358  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00e25360  488bbc24b8030000        MOV RDI,qword ptr [RSP + 0x3b8]
00e25368  31c0                    XOR EAX,EAX
00e2536a  bb01000000              MOV EBX,0x1
00e2536f  31f6                    XOR ESI,ESI
00e25371  4531c0                  XOR R8D,R8D
00e25374  4531c9                  XOR R9D,R9D
00e25377  4881c4b0080000          ADD RSP,0x8b0
00e2537e  5d                      POP RBP
00e2537f  90                      NOP
00e25380  c3                      RET
00e25381  31c0                    XOR EAX,EAX
00e25383  89c3                    MOV EBX,EAX
00e25385  31c9                    XOR ECX,ECX
00e25387  31ff                    XOR EDI,EDI
00e25389  31f6                    XOR ESI,ESI
00e2538b  4989c8                  MOV R8,RCX
00e2538e  4989f9                  MOV R9,RDI
00e25391  4881c4b0080000          ADD RSP,0x8b0
00e25398  5d                      POP RBP
00e25399  c3                      RET
00e2539a  31ff                    XOR EDI,EDI
00e2539c  4889c6                  MOV RSI,RAX
00e2539f  4989d8                  MOV R8,RBX
00e253a2  4989c9                  MOV R9,RCX
00e253a5  31c0                    XOR EAX,EAX
00e253a7  89c3                    MOV EBX,EAX
00e253a9  31c9                    XOR ECX,ECX
00e253ab  4881c4b0080000          ADD RSP,0x8b0
00e253b2  5d                      POP RBP
00e253b3  c3                      RET
00e253b4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e253b9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e253be  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e253c3  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e253c8  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e253cd  e80eca64ff              CALL 0x00471de0
00e253d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e253d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e253dc  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e253e1  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e253e6  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e253eb  e950f5ffff              JMP 0x00e24940
