// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResultNotStream
// function_id: FUNC-0xd376c0
// entry: 0xd376c0  body_end(excl): 0xd3ae27
// instructions: 2444

00d376c0  4c8da424e0f0ffff        LEA R12,[RSP + -0xf20]
00d376c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d376cc  0f86fc360000            JBE 0x00d3adce
00d376d2  55                      PUSH RBP
00d376d3  4889e5                  MOV RBP,RSP
00d376d6  4881ec980f0000          SUB RSP,0xf98
00d376dd  4c898c24d80f0000        MOV qword ptr [RSP + 0xfd8],R9
00d376e5  4c899424e00f0000        MOV qword ptr [RSP + 0xfe0],R10
00d376ed  48899c24b00f0000        MOV qword ptr [RSP + 0xfb0],RBX
00d376f5  48898c24b80f0000        MOV qword ptr [RSP + 0xfb8],RCX
00d376fd  4889bc24c00f0000        MOV qword ptr [RSP + 0xfc0],RDI
00d37705  4889b424c80f0000        MOV qword ptr [RSP + 0xfc8],RSI
00d3770d  4c898424d00f0000        MOV qword ptr [RSP + 0xfd0],R8
00d37715  48c784248806000000000000  MOV qword ptr [RSP + 0x688],0x0
00d37721  440f11bc2490060000      MOVUPS xmmword ptr [RSP + 0x690],XMM15
00d3772a  440f11bc2468060000      MOVUPS xmmword ptr [RSP + 0x668],XMM15
00d37733  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3773f  90                      NOP
00d37740  4883fe1f                CMP RSI,0x1f
00d37744  7411                    JZ 0x00d37757
00d37746  ba0c000000              MOV EDX,0xc
00d3774b  4c8d1deb2f3c00          LEA R11,[0x10fa73d]
00d37752  e98a000000              JMP 0x00d377e1
00d37757  4889842440060000        MOV qword ptr [RSP + 0x640],RAX
00d3775f  4889f8                  MOV RAX,RDI
00d37762  488d1dabb23d00          LEA RBX,[0x1112a14]
00d37769  b91f000000              MOV ECX,0x1f
00d3776e  e80d006dff              CALL 0x00407780
00d37773  84c0                    TEST AL,AL
00d37775  7436                    JZ 0x00d377ad
00d37777  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00d3777f  488b8c24b80f0000        MOV RCX,qword ptr [RSP + 0xfb8]
00d37787  488b9c24b00f0000        MOV RBX,qword ptr [RSP + 0xfb0]
00d3778f  488bb424c80f0000        MOV RSI,qword ptr [RSP + 0xfc8]
00d37797  488bbc24c00f0000        MOV RDI,qword ptr [RSP + 0xfc0]
00d3779f  ba08000000              MOV EDX,0x8
00d377a4  4c8d1dcce33b00          LEA R11,[0x10f5b77]
00d377ab  eb34                    JMP 0x00d377e1
00d377ad  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00d377b5  488b8c24b80f0000        MOV RCX,qword ptr [RSP + 0xfb8]
00d377bd  488b9c24b00f0000        MOV RBX,qword ptr [RSP + 0xfb0]
00d377c5  488bb424c80f0000        MOV RSI,qword ptr [RSP + 0xfc8]
00d377cd  488bbc24c00f0000        MOV RDI,qword ptr [RSP + 0xfc0]
00d377d5  ba0c000000              MOV EDX,0xc
00d377da  4c8d1d5c2f3c00          LEA R11,[0x10fa73d]
00d377e1  4989f8                  MOV R8,RDI
00d377e4  4989f1                  MOV R9,RSI
00d377e7  4c89df                  MOV RDI,R11
00d377ea  4889d6                  MOV RSI,RDX
00d377ed  e84ec7ffff              CALL 0x00d33f40
00d377f2  4885db                  TEST RBX,RBX
00d377f5  0f84760b0000            JZ 0x00d38371
00d377fb  48899c2420030000        MOV qword ptr [RSP + 0x320],RBX
00d37803  4889842450050000        MOV qword ptr [RSP + 0x550],RAX
00d3780b  e810856dff              CALL 0x0040fd20
00d37810  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d37818  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d3781f  488d1d0bca3b00          LEA RBX,[0x10f4231]
00d37826  488d3d932c2000          LEA RDI,[0xf3a4c0]
00d3782d  4889c6                  MOV RSI,RAX
00d37830  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d37838  b907000000              MOV ECX,0x7
00d3783d  ffd2                    CALL RDX
00d3783f  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d37847  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3784f  e80c41feff              CALL 0x00d1b960
00d37854  4889842438060000        MOV qword ptr [RSP + 0x638],RAX
00d3785c  440f11bc24b8060000      MOVUPS xmmword ptr [RSP + 0x6b8],XMM15
00d37865  440f11bc24c8060000      MOVUPS xmmword ptr [RSP + 0x6c8],XMM15
00d3786e  488d0d4b2c2000          LEA RCX,[0xf3a4c0]
00d37875  48898c24b8060000        MOV qword ptr [RSP + 0x6b8],RCX
00d3787d  488d154cdddb00          LEA RDX,[0x1af55d0]
00d37884  48899424c0060000        MOV qword ptr [RSP + 0x6c0],RDX
00d3788c  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00d37894  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00d3789c  0f1f4000                NOP dword ptr [RAX]
00d378a0  e87b846dff              CALL 0x0040fd20
00d378a5  488d0d142c2000          LEA RCX,[0xf3a4c0]
00d378ac  48898c24c8060000        MOV qword ptr [RSP + 0x6c8],RCX
00d378b4  48898424d0060000        MOV qword ptr [RSP + 0x6d0],RAX
00d378bc  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00d378c4  488d9c24b8060000        LEA RBX,[RSP + 0x6b8]
00d378cc  bf02000000              MOV EDI,0x2
00d378d1  4889f9                  MOV RCX,RDI
00d378d4  e867d0d9ff              CALL 0x00ad4940
00d378d9  e8220a7aff              CALL 0x004d8300
00d378de  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00d378e6  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00d378ee  48898c2430060000        MOV qword ptr [RSP + 0x630],RCX
00d378f6  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d378fe  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d37906  e85534feff              CALL 0x00d1ad60
00d3790b  4889842448050000        MOV qword ptr [RSP + 0x548],RAX
00d37913  48899c2418030000        MOV qword ptr [RSP + 0x318],RBX
00d3791b  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d37923  488b9c24c80f0000        MOV RBX,qword ptr [RSP + 0xfc8]
00d3792b  e8f0836dff              CALL 0x0040fd20
00d37930  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d37938  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d3793f  488d1ddc083c00          LEA RBX,[0x10f8222]
00d37946  488d3d732b2000          LEA RDI,[0xf3a4c0]
00d3794d  4889c6                  MOV RSI,RAX
00d37950  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d37958  b90a000000              MOV ECX,0xa
00d3795d  ffd2                    CALL RDX
00d3795f  488dbc24980d0000        LEA RDI,[RSP + 0xd98]
00d37967  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3796c  488d6c24f0              LEA RBP,[RSP + -0x10]
00d37971  e882c973ff              CALL 0x004742f8
00d37976  488b6d00                MOV RBP,qword ptr [RBP]
00d3797a  e8e1f7fdff              CALL 0x00d17160
00d3797f  488dbc24980d0000        LEA RDI,[RSP + 0xd98]
00d37987  4889e6                  MOV RSI,RSP
00d3798a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3798f  488d6c24f0              LEA RBP,[RSP + -0x10]
00d37994  e8e7cb73ff              CALL 0x00474580
00d37999  488b6d00                MOV RBP,qword ptr [RBP]
00d3799d  488dbc24980b0000        LEA RDI,[RSP + 0xb98]
00d379a5  488db424980d0000        LEA RSI,[RSP + 0xd98]
00d379ad  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d379b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d379bf  90                      NOP
00d379c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d379c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d379ca  e8b1cb73ff              CALL 0x00474580
00d379cf  488b6d00                MOV RBP,qword ptr [RBP]
00d379d3  4885c0                  TEST RAX,RAX
00d379d6  740f                    JZ 0x00d379e7
00d379d8  4531c0                  XOR R8D,R8D
00d379db  ba58020000              MOV EDX,0x258
00d379e0  4531c9                  XOR R9D,R9D
00d379e3  31f6                    XOR ESI,ESI
00d379e5  eb60                    JMP 0x00d37a47
00d379e7  488b9c24900c0000        MOV RBX,qword ptr [RSP + 0xc90]
00d379ef  488d054a4a2500          LEA RAX,[0xf8c440]
00d379f6  488d0da1b63d00          LEA RCX,[0x111309e]
00d379fd  bf1f000000              MOV EDI,0x1f
00d37a02  e879006eff              CALL 0x00417a80
00d37a07  84db                    TEST BL,BL
00d37a09  7408                    JZ 0x00d37a13
00d37a0b  488b10                  MOV RDX,qword ptr [RAX]
00d37a0e  4885d2                  TEST RDX,RDX
00d37a11  7f05                    JG 0x00d37a18
00d37a13  ba58020000              MOV EDX,0x258
00d37a18  488bb424400d0000        MOV RSI,qword ptr [RSP + 0xd40]
00d37a20  488bbc24380d0000        MOV RDI,qword ptr [RSP + 0xd38]
00d37a28  440fb68424490d0000      MOVZX R8D,byte ptr [RSP + 0xd49]
00d37a31  4885f6                  TEST RSI,RSI
00d37a34  41b900000000            MOV R9D,0x0
00d37a3a  4c0f45ce                CMOVNZ R9,RSI
00d37a3e  be00000000              MOV ESI,0x0
00d37a43  480f45f7                CMOVNZ RSI,RDI
00d37a47  4889b42468040000        MOV qword ptr [RSP + 0x468],RSI
00d37a4f  4c898c2460020000        MOV qword ptr [RSP + 0x260],R9
00d37a57  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00d37a5f  90                      NOP
00d37a60  4584c0                  TEST R8B,R8B
00d37a63  0f84f6000000            JZ 0x00d37b5f
00d37a69  488bbc24c80f0000        MOV RDI,qword ptr [RSP + 0xfc8]
00d37a71  4883ff1f                CMP RDI,0x1f
00d37a75  7404                    JZ 0x00d37a7b
00d37a77  31c0                    XOR EAX,EAX
00d37a79  eb39                    JMP 0x00d37ab4
00d37a7b  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d37a83  488d1d8aaf3d00          LEA RBX,[0x1112a14]
00d37a8a  b91f000000              MOV ECX,0x1f
00d37a8f  e8ecfc6cff              CALL 0x00407780
00d37a94  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d37a9c  488bb42468040000        MOV RSI,qword ptr [RSP + 0x468]
00d37aa4  488bbc24c80f0000        MOV RDI,qword ptr [RSP + 0xfc8]
00d37aac  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00d37ab4  84c0                    TEST AL,AL
00d37ab6  751d                    JNZ 0x00d37ad5
00d37ab8  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00d37ac0  488b8424d00f0000        MOV RAX,qword ptr [RSP + 0xfd0]
00d37ac8  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00d37ad0  e9a2000000              JMP 0x00d37b77
00d37ad5  488d0524083800          LEA RAX,[0x10b8300]
00d37adc  0f1f4000                NOP dword ptr [RAX]
00d37ae0  e89ba86dff              CALL 0x00412380
00d37ae5  4889842458060000        MOV qword ptr [RSP + 0x658],RAX
00d37aed  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00d37af5  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00d37afd  488d3ddcd91d00          LEA RDI,[0xf154e0]
00d37b04  4889c6                  MOV RSI,RAX
00d37b07  488b8424d00f0000        MOV RAX,qword ptr [RSP + 0xfd0]
00d37b0f  e8ec387eff              CALL 0x0051b400
00d37b14  488b9c2458060000        MOV RBX,qword ptr [RSP + 0x658]
00d37b1c  48c743080e000000        MOV qword ptr [RBX + 0x8],0xe
00d37b24  833db51a560100          CMP dword ptr [0x022995e0],0x0
00d37b2b  740b                    JZ 0x00d37b38
00d37b2d  488b0b                  MOV RCX,qword ptr [RBX]
00d37b30  e86bc173ff              CALL 0x00473ca0
00d37b35  49890b                  MOV qword ptr [R11],RCX
00d37b38  488d0d524b3c00          LEA RCX,[0x10fc691]
00d37b3f  48890b                  MOV qword ptr [RBX],RCX
00d37b42  488d05b7073800          LEA RAX,[0x10b8300]
00d37b49  e8727f6dff              CALL 0x0040fac0
00d37b4e  4889c3                  MOV RBX,RAX
00d37b51  488d05a8073800          LEA RAX,[0x10b8300]
00d37b58  e803a17eff              CALL 0x00521c60
00d37b5d  eb18                    JMP 0x00d37b77
00d37b5f  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00d37b67  488b8424d00f0000        MOV RAX,qword ptr [RSP + 0xfd0]
00d37b6f  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00d37b77  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00d37b7f  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00d37b87  4889842428060000        MOV qword ptr [RSP + 0x628],RAX
00d37b8f  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d37b97  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d37b9f  90                      NOP
00d37ba0  e8bb3dfeff              CALL 0x00d1b960
00d37ba5  4889842438060000        MOV qword ptr [RSP + 0x638],RAX
00d37bad  440f11bc24b8060000      MOVUPS xmmword ptr [RSP + 0x6b8],XMM15
00d37bb6  440f11bc24c8060000      MOVUPS xmmword ptr [RSP + 0x6c8],XMM15
00d37bbf  488d0dfa282000          LEA RCX,[0xf3a4c0]
00d37bc6  48898c24b8060000        MOV qword ptr [RSP + 0x6b8],RCX
00d37bce  488d157bd9db00          LEA RDX,[0x1af5550]
00d37bd5  48899424c0060000        MOV qword ptr [RSP + 0x6c0],RDX
00d37bdd  488b9c2428060000        MOV RBX,qword ptr [RSP + 0x628]
00d37be5  31c0                    XOR EAX,EAX
00d37be7  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00d37bef  e80c1c72ff              CALL 0x00459800
00d37bf4  e827816dff              CALL 0x0040fd20
00d37bf9  488d0dc0282000          LEA RCX,[0xf3a4c0]
00d37c00  48898c24c8060000        MOV qword ptr [RSP + 0x6c8],RCX
00d37c08  48898424d0060000        MOV qword ptr [RSP + 0x6d0],RAX
00d37c10  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00d37c18  488d9c24b8060000        LEA RBX,[RSP + 0x6b8]
00d37c20  bf02000000              MOV EDI,0x2
00d37c25  4889f9                  MOV RCX,RDI
00d37c28  e813cdd9ff              CALL 0x00ad4940
00d37c2d  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00d37c35  4869c900ca9a3b          IMUL RCX,RCX,0x3b9aca00
00d37c3c  488d056d8bdc00          LEA RAX,[0x1b007b0]
00d37c43  488d1d76115601          LEA RBX,[0x2298dc0]
00d37c4a  e8116e80ff              CALL 0x0053ea60
00d37c4f  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d37c57  48899c2430050000        MOV qword ptr [RSP + 0x530],RBX
00d37c5f  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00d37c67  488d8424d0030000        LEA RAX,[RSP + 0x3d0]
00d37c6f  e8ec3b70ff              CALL 0x0043b860
00d37c74  85c0                    TEST EAX,EAX
00d37c76  0f85b7060000            JNZ 0x00d38333
00d37c7c  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d37c84  488b9c2430050000        MOV RBX,qword ptr [RSP + 0x530]
00d37c8c  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00d37c94  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00d37c9c  488d3554223b00          LEA RSI,[0x10e9ef7]
00d37ca3  41b804000000            MOV R8D,0x4
00d37ca9  e89205fdff              CALL 0x00d08240
00d37cae  4889842418060000        MOV qword ptr [RSP + 0x618],RAX
00d37cb6  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d37cbe  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00d37cc6  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00d37cce  e8ed806dff              CALL 0x0040fdc0
00d37cd3  488d1d06171f00          LEA RBX,[0xf293e0]
00d37cda  4889c1                  MOV RCX,RAX
00d37cdd  488b842418060000        MOV RAX,qword ptr [RSP + 0x618]
00d37ce5  e89608fdff              CALL 0x00d08580
00d37cea  488b1547ae5201          MOV RDX,qword ptr [0x02262b38]
00d37cf1  4c8d0d08f5db00          LEA R9,[0x1af7200]
00d37cf8  4c894858                MOV qword ptr [RAX + 0x58],R9
00d37cfc  833ddd18560100          CMP dword ptr [0x022995e0],0x0
00d37d03  7410                    JZ 0x00d37d15
00d37d05  e8b6bf73ff              CALL 0x00473cc0
00d37d0a  498913                  MOV qword ptr [R11],RDX
00d37d0d  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d37d11  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d37d15  4889842440050000        MOV qword ptr [RSP + 0x540],RAX
00d37d1d  48895060                MOV qword ptr [RAX + 0x60],RDX
00d37d21  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d37d25  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d37d29  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00d37d31  90                      NOP
00d37d32  90                      NOP
00d37d33  bb0c000000              MOV EBX,0xc
00d37d38  488d055e1e3c00          LEA RAX,[0x10f9b9d]
00d37d3f  90                      NOP
00d37d40  e8bb95a0ff              CALL 0x00741300
00d37d45  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d37d4d  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d37d55  488d05a45a2100          LEA RAX,[0xf4d800]
00d37d5c  0f1f4000                NOP dword ptr [RAX]
00d37d60  e81ba66dff              CALL 0x00412380
00d37d65  4889842410060000        MOV qword ptr [RSP + 0x610],RAX
00d37d6d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d37d75  488d0d0c643c00          LEA RCX,[0x10fe188]
00d37d7c  488908                  MOV qword ptr [RAX],RCX
00d37d7f  488b9c2410050000        MOV RBX,qword ptr [RSP + 0x510]
00d37d87  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d37d8f  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d37d97  488d05c20b3000          LEA RAX,[0x1038960]
00d37d9e  6690                    NOP
00d37da0  e8bb006eff              CALL 0x00417e60
00d37da5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d37dad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d37db5  833d2418560100          CMP dword ptr [0x022995e0],0x0
00d37dbc  750a                    JNZ 0x00d37dc8
00d37dbe  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d37dc6  eb17                    JMP 0x00d37ddf
00d37dc8  e8f3be73ff              CALL 0x00473cc0
00d37dcd  488b8c2410060000        MOV RCX,qword ptr [RSP + 0x610]
00d37dd5  49890b                  MOV qword ptr [R11],RCX
00d37dd8  488b10                  MOV RDX,qword ptr [RAX]
00d37ddb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d37ddf  488908                  MOV qword ptr [RAX],RCX
00d37de2  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d37dea  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d37df2  e8292dfeff              CALL 0x00d1ab20
00d37df7  b907000000              MOV ECX,0x7
00d37dfc  4889c7                  MOV RDI,RAX
00d37dff  4889de                  MOV RSI,RBX
00d37e02  31c0                    XOR EAX,EAX
00d37e04  488d1dd1be3b00          LEA RBX,[0x10f3cdc]
00d37e0b  e8701672ff              CALL 0x00459480
00d37e10  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d37e18  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00d37e20  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00d37e28  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d37e2c  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d37e30  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00d37e38  90                      NOP
00d37e39  488d05a42d3c00          LEA RAX,[0x10fabe4]
00d37e40  bb0d000000              MOV EBX,0xd
00d37e45  e8b694a0ff              CALL 0x00741300
00d37e4a  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d37e52  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d37e5a  488d059f592100          LEA RAX,[0xf4d800]
00d37e61  e81aa56dff              CALL 0x00412380
00d37e66  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00d37e6e  48894808                MOV qword ptr [RAX + 0x8],RCX
00d37e72  833d6717560100          CMP dword ptr [0x022995e0],0x0
00d37e79  750a                    JNZ 0x00d37e85
00d37e7b  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00d37e83  eb10                    JMP 0x00d37e95
00d37e85  e816be73ff              CALL 0x00473ca0
00d37e8a  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00d37e92  498913                  MOV qword ptr [R11],RDX
00d37e95  4889842408060000        MOV qword ptr [RSP + 0x608],RAX
00d37e9d  488910                  MOV qword ptr [RAX],RDX
00d37ea0  488b9c2408050000        MOV RBX,qword ptr [RSP + 0x508]
00d37ea8  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d37eb0  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d37eb8  488d05a10a3000          LEA RAX,[0x1038960]
00d37ebf  90                      NOP
00d37ec0  e89bff6dff              CALL 0x00417e60
00d37ec5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d37ecd  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d37ed5  833d0417560100          CMP dword ptr [0x022995e0],0x0
00d37edc  750a                    JNZ 0x00d37ee8
00d37ede  488b8c2408060000        MOV RCX,qword ptr [RSP + 0x608]
00d37ee6  eb17                    JMP 0x00d37eff
00d37ee8  e8d3bd73ff              CALL 0x00473cc0
00d37eed  488b8c2408060000        MOV RCX,qword ptr [RSP + 0x608]
00d37ef5  49890b                  MOV qword ptr [R11],RCX
00d37ef8  488b10                  MOV RDX,qword ptr [RAX]
00d37efb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d37eff  488908                  MOV qword ptr [RAX],RCX
00d37f02  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d37f0a  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d37f12  e8c92ffeff              CALL 0x00d1aee0
00d37f17  bb0a000000              MOV EBX,0xa
00d37f1c  0f1f4000                NOP dword ptr [RAX]
00d37f20  e83b5275ff              CALL 0x0048d160
00d37f25  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d37f2d  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00d37f35  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00d37f3d  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d37f41  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d37f45  4889942400050000        MOV qword ptr [RSP + 0x500],RDX
00d37f4d  90                      NOP
00d37f4e  488d05b7a03c00          LEA RAX,[0x110200c]
00d37f55  bb13000000              MOV EBX,0x13
00d37f5a  e8a193a0ff              CALL 0x00741300
00d37f5f  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d37f67  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d37f6f  488d058a582100          LEA RAX,[0xf4d800]
00d37f76  e805a46dff              CALL 0x00412380
00d37f7b  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d37f83  48894808                MOV qword ptr [RAX + 0x8],RCX
00d37f87  833d5216560100          CMP dword ptr [0x022995e0],0x0
00d37f8e  750a                    JNZ 0x00d37f9a
00d37f90  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00d37f98  eb10                    JMP 0x00d37faa
00d37f9a  e801bd73ff              CALL 0x00473ca0
00d37f9f  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00d37fa7  498913                  MOV qword ptr [R11],RDX
00d37faa  4889842400060000        MOV qword ptr [RSP + 0x600],RAX
00d37fb2  488910                  MOV qword ptr [RAX],RDX
00d37fb5  488b9c2400050000        MOV RBX,qword ptr [RSP + 0x500]
00d37fbd  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d37fc5  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d37fcd  488d058c093000          LEA RAX,[0x1038960]
00d37fd4  e887fe6dff              CALL 0x00417e60
00d37fd9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d37fe1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d37fe9  833df015560100          CMP dword ptr [0x022995e0],0x0
00d37ff0  750e                    JNZ 0x00d38000
00d37ff2  488b8c2400060000        MOV RCX,qword ptr [RSP + 0x600]
00d37ffa  eb1b                    JMP 0x00d38017
00d38000  e8bbbc73ff              CALL 0x00473cc0
00d38005  488b8c2400060000        MOV RCX,qword ptr [RSP + 0x600]
00d3800d  49890b                  MOV qword ptr [R11],RCX
00d38010  488b10                  MOV RDX,qword ptr [RAX]
00d38013  49895308                MOV qword ptr [R11 + 0x8],RDX
00d38017  488908                  MOV qword ptr [RAX],RCX
00d3801a  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d38022  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3802a  e8f1f6fdff              CALL 0x00d17720
00d3802f  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d38037  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d3803f  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00d38047  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d3804b  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d3804f  48899424f8040000        MOV qword ptr [RSP + 0x4f8],RDX
00d38057  90                      NOP
00d38058  488d05ea263c00          LEA RAX,[0x10fa749]
00d3805f  bb0c000000              MOV EBX,0xc
00d38064  e89792a0ff              CALL 0x00741300
00d38069  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d38071  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d38079  488d0580572100          LEA RAX,[0xf4d800]
00d38080  e8fba26dff              CALL 0x00412380
00d38085  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d3808d  48894808                MOV qword ptr [RAX + 0x8],RCX
00d38091  833d4815560100          CMP dword ptr [0x022995e0],0x0
00d38098  750a                    JNZ 0x00d380a4
00d3809a  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00d380a2  eb10                    JMP 0x00d380b4
00d380a4  e8f7bb73ff              CALL 0x00473ca0
00d380a9  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00d380b1  498913                  MOV qword ptr [R11],RDX
00d380b4  48898424f8050000        MOV qword ptr [RSP + 0x5f8],RAX
00d380bc  488910                  MOV qword ptr [RAX],RDX
00d380bf  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00d380c7  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d380cf  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d380d7  488d0582083000          LEA RAX,[0x1038960]
00d380de  6690                    NOP
00d380e0  e87bfd6dff              CALL 0x00417e60
00d380e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d380ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d380f5  833de414560100          CMP dword ptr [0x022995e0],0x0
00d380fc  750a                    JNZ 0x00d38108
00d380fe  488b8c24f8050000        MOV RCX,qword ptr [RSP + 0x5f8]
00d38106  eb17                    JMP 0x00d3811f
00d38108  e8b3bb73ff              CALL 0x00473cc0
00d3810d  488b8c24f8050000        MOV RCX,qword ptr [RSP + 0x5f8]
00d38115  49890b                  MOV qword ptr [R11],RCX
00d38118  488b10                  MOV RDX,qword ptr [RAX]
00d3811b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3811f  488908                  MOV qword ptr [RAX],RCX
00d38122  48c784244806000000000000  MOV qword ptr [RSP + 0x648],0x0
00d3812e  488d05ab1e2a00          LEA RAX,[0xfd9fe0]
00d38135  e846a26dff              CALL 0x00412380
00d3813a  48898424f0050000        MOV qword ptr [RSP + 0x5f0],RAX
00d38142  488d0d77d6feff          LEA RCX,[0xd257c0]
00d38149  488908                  MOV qword ptr [RAX],RCX
00d3814c  488d05adaf2b00          LEA RAX,[0xff3100]
00d38153  e828a26dff              CALL 0x00412380
00d38158  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00d38160  48894808                MOV qword ptr [RAX + 0x8],RCX
00d38164  833d7514560100          CMP dword ptr [0x022995e0],0x0
00d3816b  750a                    JNZ 0x00d38177
00d3816d  488b942450050000        MOV RDX,qword ptr [RSP + 0x550]
00d38175  eb10                    JMP 0x00d38187
00d38177  e824bb73ff              CALL 0x00473ca0
00d3817c  488b942450050000        MOV RDX,qword ptr [RSP + 0x550]
00d38184  498913                  MOV qword ptr [R11],RDX
00d38187  488910                  MOV qword ptr [RAX],RDX
00d3818a  48c7401811000000        MOV qword ptr [RAX + 0x18],0x11
00d38192  488d1516803c00          LEA RDX,[0x11001af]
00d38199  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3819d  833d3c14560100          CMP dword ptr [0x022995e0],0x0
00d381a4  750a                    JNZ 0x00d381b0
00d381a6  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00d381ae  eb18                    JMP 0x00d381c8
00d381b0  e80bbb73ff              CALL 0x00473cc0
00d381b5  498903                  MOV qword ptr [R11],RAX
00d381b8  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00d381c0  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d381c4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d381c8  48894208                MOV qword ptr [RDX + 0x8],RAX
00d381cc  4889942448060000        MOV qword ptr [RSP + 0x648],RDX
00d381d4  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d381dc  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d381e3  4c8d4301                LEA R8,[RBX + 0x1]
00d381e7  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d381ee  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d381f5  4c39c1                  CMP RCX,R8
00d381f8  7327                    JNC 0x00d38221
00d381fa  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d38202  4c89c3                  MOV RBX,R8
00d38205  bf01000000              MOV EDI,0x1
00d3820a  488d350fc62400          LEA RSI,[0xf84820]
00d38211  e8cad471ff              CALL 0x004556e0
00d38216  4989d8                  MOV R8,RBX
00d38219  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d38221  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00d38229  4c89842448030000        MOV qword ptr [RSP + 0x348],R8
00d38231  48898424e8050000        MOV qword ptr [RSP + 0x5e8],RAX
00d38239  4889da                  MOV RDX,RBX
00d3823c  4829cb                  SUB RBX,RCX
00d3823f  4929d0                  SUB R8,RDX
00d38242  48c1e203                SHL RDX,0x3
00d38246  48c1fb3f                SAR RBX,0x3f
00d3824a  4821da                  AND RDX,RBX
00d3824d  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d38251  488dbc2448060000        LEA RDI,[RSP + 0x648]
00d38259  be01000000              MOV ESI,0x1
00d3825e  488d05bbc52400          LEA RAX,[0xf84820]
00d38265  4c89c1                  MOV RCX,R8
00d38268  e8f3096eff              CALL 0x00418c60
00d3826d  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00d38275  4c8b842440050000        MOV R8,qword ptr [RSP + 0x540]
00d3827d  49899090000000          MOV qword ptr [R8 + 0x90],RDX
00d38284  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00d3828c  49899098000000          MOV qword ptr [R8 + 0x98],RDX
00d38293  833d4613560100          CMP dword ptr [0x022995e0],0x0
00d3829a  750a                    JNZ 0x00d382a6
00d3829c  488b8c24e8050000        MOV RCX,qword ptr [RSP + 0x5e8]
00d382a4  eb1b                    JMP 0x00d382c1
00d382a6  e815ba73ff              CALL 0x00473cc0
00d382ab  488b8c24e8050000        MOV RCX,qword ptr [RSP + 0x5e8]
00d382b3  49890b                  MOV qword ptr [R11],RCX
00d382b6  498b9088000000          MOV RDX,qword ptr [R8 + 0x88]
00d382bd  49895308                MOV qword ptr [R11 + 0x8],RDX
00d382c1  49898888000000          MOV qword ptr [R8 + 0x88],RCX
00d382c8  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d382d0  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00d382d7  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d382df  90                      NOP
00d382e0  ffd2                    CALL RDX
00d382e2  4885c0                  TEST RAX,RAX
00d382e5  7507                    JNZ 0x00d382ee
00d382e7  31c0                    XOR EAX,EAX
00d382e9  e917050000              JMP 0x00d38805
00d382ee  4889842418050000        MOV qword ptr [RSP + 0x518],RAX
00d382f6  488dbc2420080000        LEA RDI,[RSP + 0x820]
00d382fe  488d7fe0                LEA RDI,[RDI + -0x20]
00d38302  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d38307  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3830c  e87ac073ff              CALL 0x0047438b
00d38311  488b6d00                MOV RBP,qword ptr [RBP]
00d38315  4889c3                  MOV RBX,RAX
00d38318  488d8c2420080000        LEA RCX,[RSP + 0x820]
00d38320  488d05d9d23400          LEA RAX,[0x1085600]
00d38327  e894be6dff              CALL 0x004141c0
00d3832c  31c0                    XOR EAX,EAX
00d3832e  e938020000              JMP 0x00d3856b
00d38333  e8083b70ff              CALL 0x0043be40
00d38338  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d38340  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d38348  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d38350  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d38358  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d38360  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d38368  4881c4980f0000          ADD RSP,0xf98
00d3836f  5d                      POP RBP
00d38370  c3                      RET
00d38371  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d38379  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d38381  e8da29feff              CALL 0x00d1ad60
00d38386  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d3838e  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d38396  488d05e3702100          LEA RAX,[0xf4f480]
00d3839d  0f1f00                  NOP dword ptr [RAX]
00d383a0  e8db9f6dff              CALL 0x00412380
00d383a5  48898424e0050000        MOV qword ptr [RSP + 0x5e0],RAX
00d383ad  488d0d0c212000          LEA RCX,[0xf3a4c0]
00d383b4  488908                  MOV qword ptr [RAX],RCX
00d383b7  488d1582d1db00          LEA RDX,[0x1af5540]
00d383be  48895008                MOV qword ptr [RAX + 0x8],RDX
00d383c2  488b9c24c80f0000        MOV RBX,qword ptr [RSP + 0xfc8]
00d383ca  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d383d2  e849796dff              CALL 0x0040fd20
00d383d7  488d0de2202000          LEA RCX,[0xf3a4c0]
00d383de  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00d383e6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d383ea  833def11560100          CMP dword ptr [0x022995e0],0x0
00d383f1  7410                    JZ 0x00d38403
00d383f3  e8c8b873ff              CALL 0x00473cc0
00d383f8  498903                  MOV qword ptr [R11],RAX
00d383fb  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d383ff  49897308                MOV qword ptr [R11 + 0x8],RSI
00d38403  48894218                MOV qword ptr [RDX + 0x18],RAX
00d38407  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d3840f  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d38417  e804796dff              CALL 0x0040fd20
00d3841c  488d0d9d202000          LEA RCX,[0xf3a4c0]
00d38423  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00d3842b  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d3842f  833daa11560100          CMP dword ptr [0x022995e0],0x0
00d38436  7410                    JZ 0x00d38448
00d38438  e883b873ff              CALL 0x00473cc0
00d3843d  498903                  MOV qword ptr [R11],RAX
00d38440  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d38444  4d894308                MOV qword ptr [R11 + 0x8],R8
00d38448  48894228                MOV qword ptr [RDX + 0x28],RAX
00d3844c  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d38454  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3845c  4889d1                  MOV RCX,RDX
00d3845f  bf03000000              MOV EDI,0x3
00d38464  4889fe                  MOV RSI,RDI
00d38467  e8343afeff              CALL 0x00d1bea0
00d3846c  e8affdd1ff              CALL 0x00a58220
00d38471  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d38479  488d0500d72c00          LEA RAX,[0x1005b80]
00d38480  e8fb9e6dff              CALL 0x00412380
00d38485  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d3848d  488d1503df3d00          LEA RDX,[0x1116397]
00d38494  488910                  MOV qword ptr [RAX],RDX
00d38497  833d4211560100          CMP dword ptr [0x022995e0],0x0
00d3849e  6690                    NOP
00d384a0  750a                    JNZ 0x00d384ac
00d384a2  488b8c24d8050000        MOV RCX,qword ptr [RSP + 0x5d8]
00d384aa  eb10                    JMP 0x00d384bc
00d384ac  e8efb773ff              CALL 0x00473ca0
00d384b1  488b8c24d8050000        MOV RCX,qword ptr [RSP + 0x5d8]
00d384b9  49890b                  MOV qword ptr [R11],RCX
00d384bc  48894810                MOV qword ptr [RAX + 0x10],RCX
00d384c0  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d384c9  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d384d5  488d0d44e0db00          LEA RCX,[0x1af6520]
00d384dc  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d384e4  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d384ec  48c784240002000094270000  MOV qword ptr [RSP + 0x200],0x2794
00d384f8  e8433970ff              CALL 0x0043be40
00d384fd  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d38505  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d3850d  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d38515  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d3851d  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d38525  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d3852d  4881c4980f0000          ADD RSP,0xf98
00d38534  5d                      POP RBP
00d38535  c3                      RET
00d38536  488b8c2428080000        MOV RCX,qword ptr [RSP + 0x828]
00d3853e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d38542  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d3854a  488d842420080000        LEA RAX,[RSP + 0x820]
00d38552  e809bf6dff              CALL 0x00414460
00d38557  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00d3855f  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d38567  488d040a                LEA RAX,[RDX + RCX*0x1]
00d3856b  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d38573  4883bc242008000000      CMP qword ptr [RSP + 0x820],0x0
00d3857c  75b8                    JNZ 0x00d38536
00d3857e  4889c3                  MOV RBX,RAX
00d38581  4889d9                  MOV RCX,RBX
00d38584  488d05351f2000          LEA RAX,[0xf3a4c0]
00d3858b  e870d071ff              CALL 0x00455600
00d38590  48898424d0050000        MOV qword ptr [RSP + 0x5d0],RAX
00d38598  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00d385a0  488b1a                  MOV RBX,qword ptr [RDX]
00d385a3  440f11bc24d8060000      MOVUPS xmmword ptr [RSP + 0x6d8],XMM15
00d385ac  440f11bc24e8060000      MOVUPS xmmword ptr [RSP + 0x6e8],XMM15
00d385b5  440f11bc24f8060000      MOVUPS xmmword ptr [RSP + 0x6f8],XMM15
00d385be  6690                    NOP
00d385c0  4883fb08                CMP RBX,0x8
00d385c4  7f3d                    JG 0x00d38603
00d385c6  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00d385ce  488d7fd0                LEA RDI,[RDI + -0x30]
00d385d2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d385db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d385e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d385e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d385ea  e845bd73ff              CALL 0x00474334
00d385ef  488b6d00                MOV RBP,qword ptr [RBP]
00d385f3  488db424480a0000        LEA RSI,[RSP + 0xa48]
00d385fb  4889b424e8060000        MOV qword ptr [RSP + 0x6e8],RSI
00d38603  488d05f6cf3400          LEA RAX,[0x1085600]
00d3860a  488d8c24d8060000        LEA RCX,[RSP + 0x6d8]
00d38612  e849a86dff              CALL 0x00412e60
00d38617  48898424c8050000        MOV qword ptr [RSP + 0x5c8],RAX
00d3861f  488dbc2420080000        LEA RDI,[RSP + 0x820]
00d38627  488d7fe0                LEA RDI,[RDI + -0x20]
00d3862b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d38630  488d6c24f0              LEA RBP,[RSP + -0x10]
00d38635  e851bd73ff              CALL 0x0047438b
00d3863a  488b6d00                MOV RBP,qword ptr [RBP]
00d3863e  488b9c2418050000        MOV RBX,qword ptr [RSP + 0x518]
00d38646  488d8c2420080000        LEA RCX,[RSP + 0x820]
00d3864e  488d05abcf3400          LEA RAX,[0x1085600]
00d38655  e866bb6dff              CALL 0x004141c0
00d3865a  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d38662  488b8c24d0050000        MOV RCX,qword ptr [RSP + 0x5d0]
00d3866a  eb2d                    JMP 0x00d38699
00d3866c  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d38674  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00d3867c  488d842420080000        LEA RAX,[RSP + 0x820]
00d38684  e8d7bd6dff              CALL 0x00414460
00d38689  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00d38691  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00d38699  488b942420080000        MOV RDX,qword ptr [RSP + 0x820]
00d386a1  4885d2                  TEST RDX,RDX
00d386a4  0f8453010000            JZ 0x00d387fd
00d386aa  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d386b2  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00d386ba  4c8b842428080000        MOV R8,qword ptr [RSP + 0x828]
00d386c2  498b38                  MOV RDI,qword ptr [R8]
00d386c5  4c8b0a                  MOV R9,qword ptr [RDX]
00d386c8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d386cc  4885ff                  TEST RDI,RDI
00d386cf  0f84d9000000            JZ 0x00d387ae
00d386d5  4c898c24c8040000        MOV qword ptr [RSP + 0x4c8],R9
00d386dd  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00d386e5  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00d386e9  4889cb                  MOV RBX,RCX
00d386ec  4889c1                  MOV RCX,RAX
00d386ef  488d05ca1d2000          LEA RAX,[0xf3a4c0]
00d386f6  e865056eff              CALL 0x00418c60
00d386fb  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00d38703  4839d8                  CMP RAX,RBX
00d38706  0f87b9260000            JA 0x00d3adc5
00d3870c  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d38714  488d05e5ce3400          LEA RAX,[0x1085600]
00d3871b  488b9c24c8050000        MOV RBX,qword ptr [RSP + 0x5c8]
00d38723  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00d3872b  488bbc24c8020000        MOV RDI,qword ptr [RSP + 0x2c8]
00d38733  e828f76dff              CALL 0x00417e60
00d38738  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d38740  48895008                MOV qword ptr [RAX + 0x8],RDX
00d38744  48895010                MOV qword ptr [RAX + 0x10],RDX
00d38748  833d910e560100          CMP dword ptr [0x022995e0],0x0
00d3874f  7515                    JNZ 0x00d38766
00d38751  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d38759  4839ca                  CMP RDX,RCX
00d3875c  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00d38764  eb22                    JMP 0x00d38788
00d38766  e855b573ff              CALL 0x00473cc0
00d3876b  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00d38773  49891b                  MOV qword ptr [R11],RBX
00d38776  488b30                  MOV RSI,qword ptr [RAX]
00d38779  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3877d  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d38785  4839ca                  CMP RDX,RCX
00d38788  488918                  MOV qword ptr [RAX],RBX
00d3878b  0f8727260000            JA 0x00d3adb8
00d38791  4829d1                  SUB RCX,RDX
00d38794  4889c8                  MOV RAX,RCX
00d38797  48f7d9                  NEG RCX
00d3879a  48c1e204                SHL RDX,0x4
00d3879e  48c1f93f                SAR RCX,0x3f
00d387a2  4821ca                  AND RDX,RCX
00d387a5  488d0c13                LEA RCX,[RBX + RDX*0x1]
00d387a9  e9befeffff              JMP 0x00d3866c
00d387ae  488d054bce3400          LEA RAX,[0x1085600]
00d387b5  488b9c24c8050000        MOV RBX,qword ptr [RSP + 0x5c8]
00d387bd  4c89c9                  MOV RCX,R9
00d387c0  4889d7                  MOV RDI,RDX
00d387c3  e898f66dff              CALL 0x00417e60
00d387c8  440f117808              MOVUPS xmmword ptr [RAX + 0x8],XMM15
00d387cd  833d0c0e560100          CMP dword ptr [0x022995e0],0x0
00d387d4  740b                    JZ 0x00d387e1
00d387d6  488b08                  MOV RCX,qword ptr [RAX]
00d387d9  e8c2b473ff              CALL 0x00473ca0
00d387de  49890b                  MOV qword ptr [R11],RCX
00d387e1  48c70000000000          MOV qword ptr [RAX],0x0
00d387e8  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00d387f0  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00d387f8  e96ffeffff              JMP 0x00d3866c
00d387fd  488b8424c8050000        MOV RAX,qword ptr [RSP + 0x5c8]
00d38805  488dbc2420080000        LEA RDI,[RSP + 0x820]
00d3880d  488d7fe0                LEA RDI,[RDI + -0x20]
00d38811  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3881a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d38820  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d38825  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3882a  e85cbb73ff              CALL 0x0047438b
00d3882f  488b6d00                MOV RBP,qword ptr [RBP]
00d38833  4889c3                  MOV RBX,RAX
00d38836  488d8c2420080000        LEA RCX,[RSP + 0x820]
00d3883e  488d05bbcd3400          LEA RAX,[0x1085600]
00d38845  e876b96dff              CALL 0x004141c0
00d3884a  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d38852  eb1c                    JMP 0x00d38870
00d38854  488d842420080000        LEA RAX,[RSP + 0x820]
00d3885c  0f1f4000                NOP dword ptr [RAX]
00d38860  e8fbbb6dff              CALL 0x00414460
00d38865  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00d3886d  4889ca                  MOV RDX,RCX
00d38870  488bb42420080000        MOV RSI,qword ptr [RSP + 0x820]
00d38878  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d38880  4885f6                  TEST RSI,RSI
00d38883  0f84e2010000            JZ 0x00d38a6b
00d38889  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d3888d  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00d38895  488bbc2428080000        MOV RDI,qword ptr [RSP + 0x828]
00d3889d  488b06                  MOV RAX,qword ptr [RSI]
00d388a0  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00d388a8  488b37                  MOV RSI,qword ptr [RDI]
00d388ab  4889b42458040000        MOV qword ptr [RSP + 0x458],RSI
00d388b3  488b7f08                MOV RDI,qword ptr [RDI + 0x8]
00d388b7  4883f90c                CMP RCX,0xc
00d388bb  7d05                    JGE 0x00d388c2
00d388bd  31db                    XOR EBX,EBX
00d388bf  90                      NOP
00d388c0  eb43                    JMP 0x00d38905
00d388c2  4889bc2440030000        MOV qword ptr [RSP + 0x340],RDI
00d388ca  488d1d841e3c00          LEA RBX,[0x10fa755]
00d388d1  b90c000000              MOV ECX,0xc
00d388d6  e8a5ee6cff              CALL 0x00407780
00d388db  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00d388e3  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d388eb  488bb42458040000        MOV RSI,qword ptr [RSP + 0x458]
00d388f3  488bbc2440030000        MOV RDI,qword ptr [RSP + 0x340]
00d388fb  89c3                    MOV EBX,EAX
00d388fd  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00d38905  84db                    TEST BL,BL
00d38907  0f8447ffffff            JZ 0x00d38854
00d3890d  4885ff                  TEST RDI,RDI
00d38910  0f843effffff            JZ 0x00d38854
00d38916  4883f90c                CMP RCX,0xc
00d3891a  7d06                    JGE 0x00d38922
00d3891c  31db                    XOR EBX,EBX
00d3891e  6690                    NOP
00d38920  eb33                    JMP 0x00d38955
00d38922  488d1d2c1e3c00          LEA RBX,[0x10fa755]
00d38929  b90c000000              MOV ECX,0xc
00d3892e  e84dee6cff              CALL 0x00407780
00d38933  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00d3893b  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d38943  488bb42458040000        MOV RSI,qword ptr [RSP + 0x458]
00d3894b  89c3                    MOV EBX,EAX
00d3894d  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00d38955  84db                    TEST BL,BL
00d38957  7425                    JZ 0x00d3897e
00d38959  0f1f8000000000          NOP dword ptr [RAX]
00d38960  4883f90c                CMP RCX,0xc
00d38964  0f8244240000            JC 0x00d3adae
00d3896a  4883c1f4                ADD RCX,-0xc
00d3896e  4889cf                  MOV RDI,RCX
00d38971  48f7df                  NEG RDI
00d38974  48c1ff3f                SAR RDI,0x3f
00d38978  83e70c                  AND EDI,0xc
00d3897b  4801f8                  ADD RAX,RDI
00d3897e  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00d38982  4889bc2438020000        MOV qword ptr [RSP + 0x238],RDI
00d3898a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d3898e  488b36                  MOV RSI,qword ptr [RSI]
00d38991  4889b42440040000        MOV qword ptr [RSP + 0x440],RSI
00d38999  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d3899d  4c898424f0040000        MOV qword ptr [RSP + 0x4f0],R8
00d389a5  90                      NOP
00d389a6  4889cb                  MOV RBX,RCX
00d389a9  e85289a0ff              CALL 0x00741300
00d389ae  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d389b6  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d389be  488d053b4e2100          LEA RAX,[0xf4d800]
00d389c5  e8b6996dff              CALL 0x00412380
00d389ca  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d389d2  48894808                MOV qword ptr [RAX + 0x8],RCX
00d389d6  833d030c560100          CMP dword ptr [0x022995e0],0x0
00d389dd  750a                    JNZ 0x00d389e9
00d389df  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00d389e7  eb10                    JMP 0x00d389f9
00d389e9  e8b2b273ff              CALL 0x00473ca0
00d389ee  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00d389f6  498913                  MOV qword ptr [R11],RDX
00d389f9  48898424c0050000        MOV qword ptr [RSP + 0x5c0],RAX
00d38a01  488910                  MOV qword ptr [RAX],RDX
00d38a04  488b9c24f0040000        MOV RBX,qword ptr [RSP + 0x4f0]
00d38a0c  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d38a14  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d38a1c  488d053dff2f00          LEA RAX,[0x1038960]
00d38a23  e838f46dff              CALL 0x00417e60
00d38a28  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d38a30  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d38a38  833da10b560100          CMP dword ptr [0x022995e0],0x0
00d38a3f  90                      NOP
00d38a40  750a                    JNZ 0x00d38a4c
00d38a42  488b8c24c0050000        MOV RCX,qword ptr [RSP + 0x5c0]
00d38a4a  eb17                    JMP 0x00d38a63
00d38a4c  e86fb273ff              CALL 0x00473cc0
00d38a51  488b8c24c0050000        MOV RCX,qword ptr [RSP + 0x5c0]
00d38a59  49890b                  MOV qword ptr [R11],RCX
00d38a5c  488b10                  MOV RDX,qword ptr [RAX]
00d38a5f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d38a63  488908                  MOV qword ptr [RAX],RCX
00d38a66  e9e9fdffff              JMP 0x00d38854
00d38a6b  488bb424c80f0000        MOV RSI,qword ptr [RSP + 0xfc8]
00d38a73  4883fe1f                CMP RSI,0x1f
00d38a77  0f8557010000            JNZ 0x00d38bd4
00d38a7d  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d38a85  488d1d889f3d00          LEA RBX,[0x1112a14]
00d38a8c  b91f000000              MOV ECX,0x1f
00d38a91  e8eaec6cff              CALL 0x00407780
00d38a96  84c0                    TEST AL,AL
00d38a98  0f842e010000            JZ 0x00d38bcc
00d38a9e  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00d38aa6  4885f6                  TEST RSI,RSI
00d38aa9  0f8413010000            JZ 0x00d38bc2
00d38aaf  31c0                    XOR EAX,EAX
00d38ab1  488d1d24b23b00          LEA RBX,[0x10f3cdc]
00d38ab8  b907000000              MOV ECX,0x7
00d38abd  488bbc2468040000        MOV RDI,qword ptr [RSP + 0x468]
00d38ac5  e8b60972ff              CALL 0x00459480
00d38aca  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00d38ad2  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d38ada  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d38ae2  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d38ae6  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d38aea  4c898424e8040000        MOV qword ptr [RSP + 0x4e8],R8
00d38af2  90                      NOP
00d38af3  488d05ea203c00          LEA RAX,[0x10fabe4]
00d38afa  bb0d000000              MOV EBX,0xd
00d38aff  90                      NOP
00d38b00  e8fb87a0ff              CALL 0x00741300
00d38b05  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d38b0d  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d38b15  488d05e44c2100          LEA RAX,[0xf4d800]
00d38b1c  0f1f4000                NOP dword ptr [RAX]
00d38b20  e85b986dff              CALL 0x00412380
00d38b25  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00d38b2d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d38b31  833da80a560100          CMP dword ptr [0x022995e0],0x0
00d38b38  750a                    JNZ 0x00d38b44
00d38b3a  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00d38b42  eb10                    JMP 0x00d38b54
00d38b44  e857b173ff              CALL 0x00473ca0
00d38b49  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00d38b51  498913                  MOV qword ptr [R11],RDX
00d38b54  48898424b8050000        MOV qword ptr [RSP + 0x5b8],RAX
00d38b5c  488910                  MOV qword ptr [RAX],RDX
00d38b5f  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00d38b67  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d38b6f  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00d38b77  488d05e2fd2f00          LEA RAX,[0x1038960]
00d38b7e  6690                    NOP
00d38b80  e8dbf26dff              CALL 0x00417e60
00d38b85  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d38b8d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d38b95  833d440a560100          CMP dword ptr [0x022995e0],0x0
00d38b9c  750a                    JNZ 0x00d38ba8
00d38b9e  488b8c24b8050000        MOV RCX,qword ptr [RSP + 0x5b8]
00d38ba6  eb17                    JMP 0x00d38bbf
00d38ba8  e813b173ff              CALL 0x00473cc0
00d38bad  488b8c24b8050000        MOV RCX,qword ptr [RSP + 0x5b8]
00d38bb5  49890b                  MOV qword ptr [R11],RCX
00d38bb8  488b10                  MOV RDX,qword ptr [RAX]
00d38bbb  49895308                MOV qword ptr [R11 + 0x8],RDX
00d38bbf  488908                  MOV qword ptr [RAX],RCX
00d38bc2  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d38bca  eb08                    JMP 0x00d38bd4
00d38bcc  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00d38bd4  90                      NOP
00d38bd5  4889d0                  MOV RAX,RDX
00d38bd8  e8430dfdff              CALL 0x00d09920
00d38bdd  0f1f00                  NOP dword ptr [RAX]
00d38be0  4885db                  TEST RBX,RBX
00d38be3  0f8555110000            JNZ 0x00d39d3e
00d38be9  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d38bed  4885c9                  TEST RCX,RCX
00d38bf0  0f843c100000            JZ 0x00d39c32
00d38bf6  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00d38bfe  8401                    TEST byte ptr [RCX],AL
00d38c00  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00d38c04  48c78424a006000000000000  MOV qword ptr [RSP + 0x6a0],0x0
00d38c10  440f11bc24a8060000      MOVUPS xmmword ptr [RSP + 0x6a8],XMM15
00d38c19  488d1d20220000          LEA RBX,[0xd3ae40]
00d38c20  48899c24a0060000        MOV qword ptr [RSP + 0x6a0],RBX
00d38c28  48898c24a8060000        MOV qword ptr [RSP + 0x6a8],RCX
00d38c30  48899424b0060000        MOV qword ptr [RSP + 0x6b0],RDX
00d38c38  488d8c24a0060000        LEA RCX,[RSP + 0x6a0]
00d38c40  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d38c48  488d842488030000        LEA RAX,[RSP + 0x388]
00d38c50  e80b2c70ff              CALL 0x0043b860
00d38c55  85c0                    TEST EAX,EAX
00d38c57  0f85970f0000            JNZ 0x00d39bf4
00d38c5d  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00d38c65  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00d38c69  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d38c6d  4889942478040000        MOV qword ptr [RSP + 0x478],RDX
00d38c75  488d0524ce2600          LEA RAX,[0xfa5aa0]
00d38c7c  0f1f4000                NOP dword ptr [RAX]
00d38c80  e8fb716dff              CALL 0x0040fe80
00d38c85  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d38c8d  e88e8e74ff              CALL 0x00481b20
00d38c92  4885ff                  TEST RDI,RDI
00d38c95  0f84a3010000            JZ 0x00d38e3e
00d38c9b  4889b42420050000        MOV qword ptr [RSP + 0x520],RSI
00d38ca3  4889bc24f0020000        MOV qword ptr [RSP + 0x2f0],RDI
00d38cab  488d056e362100          LEA RAX,[0xf4c320]
00d38cb2  e8c9966dff              CALL 0x00412380
00d38cb7  48898424b0050000        MOV qword ptr [RSP + 0x5b0],RAX
00d38cbf  488d0dfa172000          LEA RCX,[0xf3a4c0]
00d38cc6  488908                  MOV qword ptr [RAX],RCX
00d38cc9  488d0d30c9db00          LEA RCX,[0x1af5600]
00d38cd0  48894808                MOV qword ptr [RAX + 0x8],RCX
00d38cd4  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00d38cdc  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d38ce0  4889c8                  MOV RAX,RCX
00d38ce3  e8b86f6dff              CALL 0x0040fca0
00d38ce8  488d0d51192000          LEA RCX,[0xf3a640]
00d38cef  488b9424b0050000        MOV RDX,qword ptr [RSP + 0x5b0]
00d38cf7  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d38cfb  833dde08560100          CMP dword ptr [0x022995e0],0x0
00d38d02  7410                    JZ 0x00d38d14
00d38d04  e8b7af73ff              CALL 0x00473cc0
00d38d09  498903                  MOV qword ptr [R11],RAX
00d38d0c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d38d10  4d894308                MOV qword ptr [R11 + 0x8],R8
00d38d14  48894218                MOV qword ptr [RDX + 0x18],RAX
00d38d18  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d38d20  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d38d28  4889d1                  MOV RCX,RDX
00d38d2b  bf02000000              MOV EDI,0x2
00d38d30  4889fe                  MOV RSI,RDI
00d38d33  e86831feff              CALL 0x00d1bea0
00d38d38  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d38d40  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d38d44  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d38d4c  ffd2                    CALL RDX
00d38d4e  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00d38d56  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00d38d5e  6690                    NOP
00d38d60  e8bbf4d1ff              CALL 0x00a58220
00d38d65  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d38d6d  488d050cce2c00          LEA RAX,[0x1005b80]
00d38d74  e807966dff              CALL 0x00412380
00d38d79  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d38d81  48895008                MOV qword ptr [RAX + 0x8],RDX
00d38d85  833d5408560100          CMP dword ptr [0x022995e0],0x0
00d38d8c  7514                    JNZ 0x00d38da2
00d38d8e  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00d38d96  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d38d9e  6690                    NOP
00d38da0  eb1c                    JMP 0x00d38dbe
00d38da2  e819af73ff              CALL 0x00473cc0
00d38da7  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00d38daf  49890b                  MOV qword ptr [R11],RCX
00d38db2  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d38dba  49895308                MOV qword ptr [R11 + 0x8],RDX
00d38dbe  488908                  MOV qword ptr [RAX],RCX
00d38dc1  48895010                MOV qword ptr [RAX + 0x10],RDX
00d38dc5  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d38dce  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d38dda  488d0d3fd7db00          LEA RCX,[0x1af6520]
00d38de1  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d38de9  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d38df1  48c784240002000094270000  MOV qword ptr [RSP + 0x200],0x2794
00d38dfd  0f1f00                  NOP dword ptr [RAX]
00d38e00  e83b3070ff              CALL 0x0043be40
00d38e05  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d38e0d  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d38e15  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d38e1d  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d38e25  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d38e2d  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d38e35  4881c4980f0000          ADD RSP,0xf98
00d38e3c  5d                      POP RBP
00d38e3d  c3                      RET
00d38e3e  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d38e46  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00d38e4e  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00d38e56  e8a5f479ff              CALL 0x004d8300
00d38e5b  488bbc2460030000        MOV RDI,qword ptr [RSP + 0x360]
00d38e63  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d38e6b  4c8b842430060000        MOV R8,qword ptr [RSP + 0x630]
00d38e73  e8c8ed79ff              CALL 0x004d7c40
00d38e78  4889c1                  MOV RCX,RAX
00d38e7b  48c1f83f                SAR RAX,0x3f
00d38e7f  4889c2                  MOV RDX,RAX
00d38e82  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d38e8c  4889d3                  MOV RBX,RDX
00d38e8f  48f7e9                  IMUL RCX
00d38e92  48c1fa12                SAR RDX,0x12
00d38e96  4829da                  SUB RDX,RBX
00d38e99  4889d0                  MOV RAX,RDX
00d38e9c  0f1f4000                NOP dword ptr [RAX]
00d38ea0  e8fb6d6dff              CALL 0x0040fca0
00d38ea5  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d38ead  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d38eb4  488d1d53f33b00          LEA RBX,[0x10f820e]
00d38ebb  488d3d3e182000          LEA RDI,[0xf3a700]
00d38ec2  4889c6                  MOV RSI,RAX
00d38ec5  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d38ecd  b90a000000              MOV ECX,0xa
00d38ed2  ffd2                    CALL RDX
00d38ed4  e827f479ff              CALL 0x004d8300
00d38ed9  488bbc2460030000        MOV RDI,qword ptr [RSP + 0x360]
00d38ee1  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d38ee9  4c8b842430060000        MOV R8,qword ptr [RSP + 0x630]
00d38ef1  e84aed79ff              CALL 0x004d7c40
00d38ef6  488b0db3945201          MOV RCX,qword ptr [0x022623b0]
00d38efd  440f11bc2408070000      MOVUPS xmmword ptr [RSP + 0x708],XMM15
00d38f06  440f11bc2410070000      MOVUPS xmmword ptr [RSP + 0x710],XMM15
00d38f0f  440f11bc2420070000      MOVUPS xmmword ptr [RSP + 0x720],XMM15
00d38f18  440f11bc2430070000      MOVUPS xmmword ptr [RSP + 0x730],XMM15
00d38f21  4889842408070000        MOV qword ptr [RSP + 0x708],RAX
00d38f29  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d38f31  4889842410070000        MOV qword ptr [RSP + 0x710],RAX
00d38f39  488b9424c80f0000        MOV RDX,qword ptr [RSP + 0xfc8]
00d38f41  4889942418070000        MOV qword ptr [RSP + 0x718],RDX
00d38f49  488d3551333c00          LEA RSI,[0x10fc2a1]
00d38f50  4889b42420070000        MOV qword ptr [RSP + 0x720],RSI
00d38f58  48c78424280700000e000000  MOV qword ptr [RSP + 0x728],0xe
00d38f64  4c8b8c2448050000        MOV R9,qword ptr [RSP + 0x548]
00d38f6c  4c898c2430070000        MOV qword ptr [RSP + 0x730],R9
00d38f74  4c8b942418030000        MOV R10,qword ptr [RSP + 0x318]
00d38f7c  4c89942438070000        MOV qword ptr [RSP + 0x738],R10
00d38f84  488b9c2408070000        MOV RBX,qword ptr [RSP + 0x708]
00d38f8c  488bbc2410070000        MOV RDI,qword ptr [RSP + 0x710]
00d38f94  4c8b842418070000        MOV R8,qword ptr [RSP + 0x718]
00d38f9c  4889c8                  MOV RAX,RCX
00d38f9f  4889f9                  MOV RCX,RDI
00d38fa2  4c89c7                  MOV RDI,R8
00d38fa5  41b80e000000            MOV R8D,0xe
00d38fab  e8b00cfcff              CALL 0x00cf9c60
00d38fb0  488d05a9583400          LEA RAX,[0x107e860]
00d38fb7  e8c4936dff              CALL 0x00412380
00d38fbc  4889842450060000        MOV qword ptr [RSP + 0x650],RAX
00d38fc4  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d38fcc  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d38fd4  488d3d45c61d00          LEA RDI,[0xf15620]
00d38fdb  4889c6                  MOV RSI,RAX
00d38fde  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00d38fe6  e815247eff              CALL 0x0051b400
00d38feb  4885c0                  TEST RAX,RAX
00d38fee  0f856a0a0000            JNZ 0x00d39a5e
00d38ff4  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00d38ffc  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00d39000  4d85db                  TEST R11,R11
00d39003  7418                    JZ 0x00d3901d
00d39005  4c899c2450030000        MOV qword ptr [RSP + 0x350],R11
00d3900d  4c8b22                  MOV R12,qword ptr [RDX]
00d39010  31c0                    XOR EAX,EAX
00d39012  31c9                    XOR ECX,ECX
00d39014  31db                    XOR EBX,EBX
00d39016  31f6                    XOR ESI,ESI
00d39018  e9e9110000              JMP 0x00d3a206
00d3901d  488d057ce52800          LEA RAX,[0xfc75a0]
00d39024  e857936dff              CALL 0x00412380
00d39029  4889842460060000        MOV qword ptr [RSP + 0x660],RAX
00d39031  48c70000000000          MOV qword ptr [RAX],0x0
00d39038  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00d39040  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d39048  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d39050  488d3d09c51d00          LEA RDI,[0xf15560]
00d39057  4889c6                  MOV RSI,RAX
00d3905a  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00d39062  e899237eff              CALL 0x0051b400
00d39067  4885c0                  TEST RAX,RAX
00d3906a  0f84f5010000            JZ 0x00d39265
00d39070  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d39074  4889d8                  MOV RAX,RBX
00d39077  ffd1                    CALL RCX
00d39079  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d39081  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d39089  488d05f0632100          LEA RAX,[0xf4f480]
00d39090  e8eb926dff              CALL 0x00412380
00d39095  48898424a8050000        MOV qword ptr [RSP + 0x5a8],RAX
00d3909d  488d0d1c142000          LEA RCX,[0xf3a4c0]
00d390a4  488908                  MOV qword ptr [RAX],RCX
00d390a7  488d1562c5db00          LEA RDX,[0x1af5610]
00d390ae  48895008                MOV qword ptr [RAX + 0x8],RDX
00d390b2  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d390ba  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d390c2  e8596c6dff              CALL 0x0040fd20
00d390c7  488d0df2132000          LEA RCX,[0xf3a4c0]
00d390ce  488b9424a8050000        MOV RDX,qword ptr [RSP + 0x5a8]
00d390d6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d390da  833dff04560100          CMP dword ptr [0x022995e0],0x0
00d390e1  7410                    JZ 0x00d390f3
00d390e3  e8d8ab73ff              CALL 0x00473cc0
00d390e8  498903                  MOV qword ptr [R11],RAX
00d390eb  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d390ef  49897308                MOV qword ptr [R11 + 0x8],RSI
00d390f3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d390f7  31c0                    XOR EAX,EAX
00d390f9  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d39101  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d39109  e8f20672ff              CALL 0x00459800
00d3910e  e80d6c6dff              CALL 0x0040fd20
00d39113  488d15a6132000          LEA RDX,[0xf3a4c0]
00d3911a  488b8c24a8050000        MOV RCX,qword ptr [RSP + 0x5a8]
00d39122  48895120                MOV qword ptr [RCX + 0x20],RDX
00d39126  833db304560100          CMP dword ptr [0x022995e0],0x0
00d3912d  7410                    JZ 0x00d3913f
00d3912f  e88cab73ff              CALL 0x00473cc0
00d39134  498903                  MOV qword ptr [R11],RAX
00d39137  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d3913b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3913f  48894128                MOV qword ptr [RCX + 0x28],RAX
00d39143  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3914b  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d39153  bf03000000              MOV EDI,0x3
00d39158  4889fe                  MOV RSI,RDI
00d3915b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d39160  e83b2dfeff              CALL 0x00d1bea0
00d39165  31c0                    XOR EAX,EAX
00d39167  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d3916f  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d39177  e8840672ff              CALL 0x00459800
00d3917c  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00d39184  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00d3918c  e88ff0d1ff              CALL 0x00a58220
00d39191  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d39199  488d05e0c92c00          LEA RAX,[0x1005b80]
00d391a0  e8db916dff              CALL 0x00412380
00d391a5  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d391ad  48895008                MOV qword ptr [RAX + 0x8],RDX
00d391b1  833d2804560100          CMP dword ptr [0x022995e0],0x0
00d391b8  7512                    JNZ 0x00d391cc
00d391ba  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00d391c2  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d391ca  eb1c                    JMP 0x00d391e8
00d391cc  e8efaa73ff              CALL 0x00473cc0
00d391d1  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00d391d9  49890b                  MOV qword ptr [R11],RCX
00d391dc  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d391e4  49895308                MOV qword ptr [R11 + 0x8],RDX
00d391e8  488908                  MOV qword ptr [RAX],RCX
00d391eb  48895010                MOV qword ptr [RAX + 0x10],RDX
00d391ef  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d391f8  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d39204  488d0d15d3db00          LEA RCX,[0x1af6520]
00d3920b  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39213  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d3921b  48c784240002000096270000  MOV qword ptr [RSP + 0x200],0x2796
00d39227  e8142c70ff              CALL 0x0043be40
00d3922c  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39234  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d3923c  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39244  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d3924c  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39254  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d3925c  4881c4980f0000          ADD RSP,0xf98
00d39263  5d                      POP RBP
00d39264  c3                      RET
00d39265  b8ad010000              MOV EAX,0x1ad
00d3926a  bb0a000000              MOV EBX,0xa
00d3926f  e8ec3e75ff              CALL 0x0048d160
00d39274  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00d3927c  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d39280  4839d3                  CMP RBX,RDX
00d39283  7521                    JNZ 0x00d392a6
00d39285  488b31                  MOV RSI,qword ptr [RCX]
00d39288  4889c3                  MOV RBX,RAX
00d3928b  4889f0                  MOV RAX,RSI
00d3928e  4889d1                  MOV RCX,RDX
00d39291  e8eae46cff              CALL 0x00407780
00d39296  84c0                    TEST AL,AL
00d39298  0f85e0050000            JNZ 0x00d3987e
00d3929e  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00d392a6  488379080e              CMP qword ptr [RCX + 0x8],0xe
00d392ab  0f850d020000            JNZ 0x00d394be
00d392b1  488b11                  MOV RDX,qword ptr [RCX]
00d392b4  49b8636f6e74656e745f    MOV R8,0x5f746e65746e6f63
00d392be  6690                    NOP
00d392c0  4c3902                  CMP qword ptr [RDX],R8
00d392c3  0f85f5010000            JNZ 0x00d394be
00d392c9  817a0866696c74          CMP dword ptr [RDX + 0x8],0x746c6966
00d392d0  0f85e8010000            JNZ 0x00d394be
00d392d6  66817a0c6572            CMP word ptr [RDX + 0xc],0x7265
00d392dc  0f1f4000                NOP dword ptr [RAX]
00d392e0  0f85d8010000            JNZ 0x00d394be
00d392e6  488b9424b00f0000        MOV RDX,qword ptr [RSP + 0xfb0]
00d392ee  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d392f5  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d392fd  488d1d14ef3b00          LEA RBX,[0x10f8218]
00d39304  b90a000000              MOV ECX,0xa
00d39309  488d3df0112000          LEA RDI,[0xf3a500]
00d39310  488d35b1974d01          LEA RSI,[0x2212ac8]
00d39317  41ffd0                  CALL R8
00d3931a  488d05dffb3d00          LEA RAX,[0x1118f00]
00d39321  bb23000000              MOV EBX,0x23
00d39326  31c9                    XOR ECX,ECX
00d39328  31ff                    XOR EDI,EDI
00d3932a  4889fe                  MOV RSI,RDI
00d3932d  e88e6e7cff              CALL 0x005001c0
00d39332  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d3933a  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d39342  488d05f7342100          LEA RAX,[0xf4c840]
00d39349  e832906dff              CALL 0x00412380
00d3934e  48898424a0050000        MOV qword ptr [RSP + 0x5a0],RAX
00d39356  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d3935e  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d39366  e8b5696dff              CALL 0x0040fd20
00d3936b  488d154e112000          LEA RDX,[0xf3a4c0]
00d39372  488b8c24a0050000        MOV RCX,qword ptr [RSP + 0x5a0]
00d3937a  488911                  MOV qword ptr [RCX],RDX
00d3937d  833d5c02560100          CMP dword ptr [0x022995e0],0x0
00d39384  7410                    JZ 0x00d39396
00d39386  e835a973ff              CALL 0x00473cc0
00d3938b  498903                  MOV qword ptr [R11],RAX
00d3938e  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d39392  49895308                MOV qword ptr [R11 + 0x8],RDX
00d39396  48894108                MOV qword ptr [RCX + 0x8],RAX
00d3939a  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d393a2  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d393aa  bf01000000              MOV EDI,0x1
00d393af  4889fe                  MOV RSI,RDI
00d393b2  e8e92afeff              CALL 0x00d1bea0
00d393b7  31c0                    XOR EAX,EAX
00d393b9  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d393c1  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d393c9  e8320472ff              CALL 0x00459800
00d393ce  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00d393d6  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d393de  6690                    NOP
00d393e0  e83beed1ff              CALL 0x00a58220
00d393e5  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d393ed  488d058cc72c00          LEA RAX,[0x1005b80]
00d393f4  e8878f6dff              CALL 0x00412380
00d393f9  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00d39401  48895008                MOV qword ptr [RAX + 0x8],RDX
00d39405  833dd401560100          CMP dword ptr [0x022995e0],0x0
00d3940c  7514                    JNZ 0x00d39422
00d3940e  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00d39416  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d3941e  6690                    NOP
00d39420  eb1c                    JMP 0x00d3943e
00d39422  e899a873ff              CALL 0x00473cc0
00d39427  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00d3942f  49890b                  MOV qword ptr [R11],RCX
00d39432  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d3943a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3943e  488908                  MOV qword ptr [RAX],RCX
00d39441  48895010                MOV qword ptr [RAX + 0x10],RDX
00d39445  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d3944e  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d3945a  488d0dbfd0db00          LEA RCX,[0x1af6520]
00d39461  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39469  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d39471  48c784240002000098270000  MOV qword ptr [RSP + 0x200],0x2798
00d3947d  0f1f00                  NOP dword ptr [RAX]
00d39480  e8bb2970ff              CALL 0x0043be40
00d39485  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d3948d  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39495  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d3949d  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d394a5  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d394ad  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d394b5  4881c4980f0000          ADD RSP,0xf98
00d394bc  5d                      POP RBP
00d394bd  c3                      RET
00d394be  4883791800              CMP qword ptr [RCX + 0x18],0x0
00d394c3  0f841c020000            JZ 0x00d396e5
00d394c9  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00d394d1  488b4238                MOV RAX,qword ptr [RDX + 0x38]
00d394d5  488d1dcef13b00          LEA RBX,[0x10f86aa]
00d394dc  b90a000000              MOV ECX,0xa
00d394e1  e8da56a0ff              CALL 0x0073ebc0
00d394e6  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00d394ee  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d394f6  488d05835f2100          LEA RAX,[0xf4f480]
00d394fd  0f1f00                  NOP dword ptr [RAX]
00d39500  e87b8e6dff              CALL 0x00412380
00d39505  4889842498050000        MOV qword ptr [RSP + 0x598],RAX
00d3950d  488d15ac0f2000          LEA RDX,[0xf3a4c0]
00d39514  488910                  MOV qword ptr [RAX],RDX
00d39517  488d3502c1db00          LEA RSI,[0x1af5620]
00d3951e  48897008                MOV qword ptr [RAX + 0x8],RSI
00d39522  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d3952a  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d39532  31c0                    XOR EAX,EAX
00d39534  e8c70272ff              CALL 0x00459800
00d39539  e8e2676dff              CALL 0x0040fd20
00d3953e  488d157b0f2000          LEA RDX,[0xf3a4c0]
00d39545  488bb42498050000        MOV RSI,qword ptr [RSP + 0x598]
00d3954d  48895610                MOV qword ptr [RSI + 0x10],RDX
00d39551  833d8800560100          CMP dword ptr [0x022995e0],0x0
00d39558  7410                    JZ 0x00d3956a
00d3955a  e861a773ff              CALL 0x00473cc0
00d3955f  498903                  MOV qword ptr [R11],RAX
00d39562  4c8b4618                MOV R8,qword ptr [RSI + 0x18]
00d39566  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3956a  48894618                MOV qword ptr [RSI + 0x18],RAX
00d3956e  31c0                    XOR EAX,EAX
00d39570  488d1d6ede3b00          LEA RBX,[0x10f73e5]
00d39577  b909000000              MOV ECX,0x9
00d3957c  488bbc2418040000        MOV RDI,qword ptr [RSP + 0x418]
00d39584  488bb42408020000        MOV RSI,qword ptr [RSP + 0x208]
00d3958c  e8effe71ff              CALL 0x00459480
00d39591  e88a676dff              CALL 0x0040fd20
00d39596  488d15230f2000          LEA RDX,[0xf3a4c0]
00d3959d  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00d395a5  48895120                MOV qword ptr [RCX + 0x20],RDX
00d395a9  833d3000560100          CMP dword ptr [0x022995e0],0x0
00d395b0  7410                    JZ 0x00d395c2
00d395b2  e809a773ff              CALL 0x00473cc0
00d395b7  498903                  MOV qword ptr [R11],RAX
00d395ba  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d395be  49895308                MOV qword ptr [R11 + 0x8],RDX
00d395c2  48894128                MOV qword ptr [RCX + 0x28],RAX
00d395c6  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d395ce  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d395d6  bf03000000              MOV EDI,0x3
00d395db  4889fe                  MOV RSI,RDI
00d395de  6690                    NOP
00d395e0  e8bb28feff              CALL 0x00d1bea0
00d395e5  31c0                    XOR EAX,EAX
00d395e7  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d395ef  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d395f7  e8040272ff              CALL 0x00459800
00d395fc  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00d39604  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00d3960c  e80fecd1ff              CALL 0x00a58220
00d39611  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d39619  488d0560c52c00          LEA RAX,[0x1005b80]
00d39620  e85b8d6dff              CALL 0x00412380
00d39625  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d3962d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d39631  833da8ff550100          CMP dword ptr [0x022995e0],0x0
00d39638  7512                    JNZ 0x00d3964c
00d3963a  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00d39642  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d3964a  eb1c                    JMP 0x00d39668
00d3964c  e86fa673ff              CALL 0x00473cc0
00d39651  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00d39659  49890b                  MOV qword ptr [R11],RCX
00d3965c  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d39664  49895308                MOV qword ptr [R11 + 0x8],RDX
00d39668  488908                  MOV qword ptr [RAX],RCX
00d3966b  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3966f  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d39678  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d39684  488d0d95cedb00          LEA RCX,[0x1af6520]
00d3968b  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39693  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d3969b  48c784240002000099270000  MOV qword ptr [RSP + 0x200],0x2799
00d396a7  e8942770ff              CALL 0x0043be40
00d396ac  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d396b4  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d396bc  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d396c4  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d396cc  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d396d4  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d396dc  4881c4980f0000          ADD RSP,0xf98
00d396e3  5d                      POP RBP
00d396e4  c3                      RET
00d396e5  488d05342c2100          LEA RAX,[0xf4c320]
00d396ec  e88f8c6dff              CALL 0x00412380
00d396f1  4889842490050000        MOV qword ptr [RSP + 0x590],RAX
00d396f9  488d0dc00d2000          LEA RCX,[0xf3a4c0]
00d39700  488908                  MOV qword ptr [RAX],RCX
00d39703  488d1526bfdb00          LEA RDX,[0x1af5630]
00d3970a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3970e  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d39716  31c0                    XOR EAX,EAX
00d39718  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d39720  e8db0072ff              CALL 0x00459800
00d39725  e8f6656dff              CALL 0x0040fd20
00d3972a  488d0d8f0d2000          LEA RCX,[0xf3a4c0]
00d39731  488b942490050000        MOV RDX,qword ptr [RSP + 0x590]
00d39739  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3973d  833d9cfe550100          CMP dword ptr [0x022995e0],0x0
00d39744  7410                    JZ 0x00d39756
00d39746  e875a573ff              CALL 0x00473cc0
00d3974b  498903                  MOV qword ptr [R11],RAX
00d3974e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d39752  4d894308                MOV qword ptr [R11 + 0x8],R8
00d39756  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3975a  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d39762  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3976a  4889d1                  MOV RCX,RDX
00d3976d  bf02000000              MOV EDI,0x2
00d39772  4889fe                  MOV RSI,RDI
00d39775  e82627feff              CALL 0x00d1bea0
00d3977a  31c0                    XOR EAX,EAX
00d3977c  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d39784  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d3978c  e86f0072ff              CALL 0x00459800
00d39791  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00d39799  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00d397a1  e87aead1ff              CALL 0x00a58220
00d397a6  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d397ae  488d05cbc32c00          LEA RAX,[0x1005b80]
00d397b5  e8c68b6dff              CALL 0x00412380
00d397ba  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d397c2  48895008                MOV qword ptr [RAX + 0x8],RDX
00d397c6  833d13fe550100          CMP dword ptr [0x022995e0],0x0
00d397cd  7513                    JNZ 0x00d397e2
00d397cf  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00d397d7  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d397df  90                      NOP
00d397e0  eb1c                    JMP 0x00d397fe
00d397e2  e8d9a473ff              CALL 0x00473cc0
00d397e7  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00d397ef  49890b                  MOV qword ptr [R11],RCX
00d397f2  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d397fa  49895308                MOV qword ptr [R11 + 0x8],RDX
00d397fe  488908                  MOV qword ptr [RAX],RCX
00d39801  48895010                MOV qword ptr [RAX + 0x10],RDX
00d39805  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d3980e  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d3981a  488d0dffccdb00          LEA RCX,[0x1af6520]
00d39821  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39829  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d39831  48c784240002000097270000  MOV qword ptr [RSP + 0x200],0x2797
00d3983d  0f1f00                  NOP dword ptr [RAX]
00d39840  e8fb2570ff              CALL 0x0043be40
00d39845  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d3984d  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39855  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d3985d  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39865  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d3986d  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39875  4881c4980f0000          ADD RSP,0xf98
00d3987c  5d                      POP RBP
00d3987d  c3                      RET
00d3987e  440f11bc2478060000      MOVUPS xmmword ptr [RSP + 0x678],XMM15
00d39887  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d3988f  488b9c24c80f0000        MOV RBX,qword ptr [RSP + 0xfc8]
00d39897  e884646dff              CALL 0x0040fd20
00d3989c  488d0d1d0c2000          LEA RCX,[0xf3a4c0]
00d398a3  48898c2478060000        MOV qword ptr [RSP + 0x678],RCX
00d398ab  4889842480060000        MOV qword ptr [RSP + 0x680],RAX
00d398b3  488d05adfa3b00          LEA RAX,[0x10f9367]
00d398ba  bb0b000000              MOV EBX,0xb
00d398bf  bf01000000              MOV EDI,0x1
00d398c4  4889fe                  MOV RSI,RDI
00d398c7  488d8c2478060000        LEA RCX,[RSP + 0x678]
00d398cf  e8ec687cff              CALL 0x005001c0
00d398d4  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d398dc  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d398e4  488d05552f2100          LEA RAX,[0xf4c840]
00d398eb  e8908a6dff              CALL 0x00412380
00d398f0  4889842488050000        MOV qword ptr [RSP + 0x588],RAX
00d398f8  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d39900  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d39908  e813646dff              CALL 0x0040fd20
00d3990d  488d0dac0b2000          LEA RCX,[0xf3a4c0]
00d39914  488b942488050000        MOV RDX,qword ptr [RSP + 0x588]
00d3991c  48890a                  MOV qword ptr [RDX],RCX
00d3991f  833dbafc550100          CMP dword ptr [0x022995e0],0x0
00d39926  7410                    JZ 0x00d39938
00d39928  e893a373ff              CALL 0x00473cc0
00d3992d  498903                  MOV qword ptr [R11],RAX
00d39930  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d39934  4d894308                MOV qword ptr [R11 + 0x8],R8
00d39938  48894208                MOV qword ptr [RDX + 0x8],RAX
00d3993c  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d39944  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3994c  4889d1                  MOV RCX,RDX
00d3994f  bf01000000              MOV EDI,0x1
00d39954  4889fe                  MOV RSI,RDI
00d39957  e84425feff              CALL 0x00d1bea0
00d3995c  31c0                    XOR EAX,EAX
00d3995e  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d39966  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d3996e  e88dfe71ff              CALL 0x00459800
00d39973  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00d3997b  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00d39983  e898e8d1ff              CALL 0x00a58220
00d39988  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d39990  488d05e9c12c00          LEA RAX,[0x1005b80]
00d39997  e8e4896dff              CALL 0x00412380
00d3999c  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00d399a4  48895008                MOV qword ptr [RAX + 0x8],RDX
00d399a8  833d31fc550100          CMP dword ptr [0x022995e0],0x0
00d399af  7512                    JNZ 0x00d399c3
00d399b1  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00d399b9  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d399c1  eb1c                    JMP 0x00d399df
00d399c3  e8f8a273ff              CALL 0x00473cc0
00d399c8  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00d399d0  49890b                  MOV qword ptr [R11],RCX
00d399d3  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d399db  49895308                MOV qword ptr [R11 + 0x8],RDX
00d399df  488908                  MOV qword ptr [RAX],RCX
00d399e2  48895010                MOV qword ptr [RAX + 0x10],RDX
00d399e6  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d399ef  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d399fb  488d0d1ecbdb00          LEA RCX,[0x1af6520]
00d39a02  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39a0a  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d39a12  48c784240002000095270000  MOV qword ptr [RSP + 0x200],0x2795
00d39a1e  6690                    NOP
00d39a20  e81b2470ff              CALL 0x0043be40
00d39a25  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39a2d  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39a35  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39a3d  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39a45  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39a4d  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39a55  4881c4980f0000          ADD RSP,0xf98
00d39a5c  5d                      POP RBP
00d39a5d  c3                      RET
00d39a5e  48899c2420050000        MOV qword ptr [RSP + 0x520],RBX
00d39a66  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d39a6e  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d39a72  4889d8                  MOV RAX,RBX
00d39a75  ffd1                    CALL RCX
00d39a77  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d39a7f  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d39a87  488d05f2592100          LEA RAX,[0xf4f480]
00d39a8e  e8ed886dff              CALL 0x00412380
00d39a93  4889842480050000        MOV qword ptr [RSP + 0x580],RAX
00d39a9b  488d0d1e0a2000          LEA RCX,[0xf3a4c0]
00d39aa2  488908                  MOV qword ptr [RAX],RCX
00d39aa5  488d1564bbdb00          LEA RDX,[0x1af5610]
00d39aac  48895008                MOV qword ptr [RAX + 0x8],RDX
00d39ab0  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d39ab8  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d39ac0  e85b626dff              CALL 0x0040fd20
00d39ac5  488d0df4092000          LEA RCX,[0xf3a4c0]
00d39acc  488b942480050000        MOV RDX,qword ptr [RSP + 0x580]
00d39ad4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d39ad8  833d01fb550100          CMP dword ptr [0x022995e0],0x0
00d39adf  90                      NOP
00d39ae0  7410                    JZ 0x00d39af2
00d39ae2  e8d9a173ff              CALL 0x00473cc0
00d39ae7  498903                  MOV qword ptr [R11],RAX
00d39aea  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d39aee  49897308                MOV qword ptr [R11 + 0x8],RSI
00d39af2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d39af6  31c0                    XOR EAX,EAX
00d39af8  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00d39b00  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d39b08  e8f3fc71ff              CALL 0x00459800
00d39b0d  e80e626dff              CALL 0x0040fd20
00d39b12  488d15a7092000          LEA RDX,[0xf3a4c0]
00d39b19  488b8c2480050000        MOV RCX,qword ptr [RSP + 0x580]
00d39b21  48895120                MOV qword ptr [RCX + 0x20],RDX
00d39b25  833db4fa550100          CMP dword ptr [0x022995e0],0x0
00d39b2c  7410                    JZ 0x00d39b3e
00d39b2e  e88da173ff              CALL 0x00473cc0
00d39b33  498903                  MOV qword ptr [R11],RAX
00d39b36  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d39b3a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d39b3e  48894128                MOV qword ptr [RCX + 0x28],RAX
00d39b42  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d39b4a  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d39b52  bf03000000              MOV EDI,0x3
00d39b57  4889fe                  MOV RSI,RDI
00d39b5a  e84123feff              CALL 0x00d1bea0
00d39b5f  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d39b67  488b9c2420050000        MOV RBX,qword ptr [RSP + 0x520]
00d39b6f  488d0d79663e00          LEA RCX,[0x11201ef]
00d39b76  bf28000000              MOV EDI,0x28
00d39b7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d39b80  e8bbd6d1ff              CALL 0x00a57240
00d39b85  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d39b8e  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d39b9a  4889842468060000        MOV qword ptr [RSP + 0x668],RAX
00d39ba2  48899c2470060000        MOV qword ptr [RSP + 0x670],RBX
00d39baa  48c784240002000096270000  MOV qword ptr [RSP + 0x200],0x2796
00d39bb6  e8852270ff              CALL 0x0043be40
00d39bbb  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39bc3  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39bcb  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39bd3  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39bdb  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39be3  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39beb  4881c4980f0000          ADD RSP,0xf98
00d39bf2  5d                      POP RBP
00d39bf3  c3                      RET
00d39bf4  e8472270ff              CALL 0x0043be40
00d39bf9  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39c01  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39c09  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39c11  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39c19  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39c21  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39c29  4881c4980f0000          ADD RSP,0xf98
00d39c30  5d                      POP RBP
00d39c31  c3                      RET
00d39c32  488d05072c2100          LEA RAX,[0xf4c840]
00d39c39  e842876dff              CALL 0x00412380
00d39c3e  488d0d7b082000          LEA RCX,[0xf3a4c0]
00d39c45  488908                  MOV qword ptr [RAX],RCX
00d39c48  488d0da1b9db00          LEA RCX,[0x1af55f0]
00d39c4f  48894808                MOV qword ptr [RAX + 0x8],RCX
00d39c53  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d39c5b  4889c1                  MOV RCX,RAX
00d39c5e  bf01000000              MOV EDI,0x1
00d39c63  4889fe                  MOV RSI,RDI
00d39c66  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d39c6e  e82d22feff              CALL 0x00d1bea0
00d39c73  e8a8e5d1ff              CALL 0x00a58220
00d39c78  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d39c80  488d05f9be2c00          LEA RAX,[0x1005b80]
00d39c87  e8f4866dff              CALL 0x00412380
00d39c8c  48c740081a000000        MOV qword ptr [RAX + 0x8],0x1a
00d39c94  488d0d96223d00          LEA RCX,[0x110bf31]
00d39c9b  488908                  MOV qword ptr [RAX],RCX
00d39c9e  833d3bf9550100          CMP dword ptr [0x022995e0],0x0
00d39ca5  750a                    JNZ 0x00d39cb1
00d39ca7  488b8c24d8050000        MOV RCX,qword ptr [RSP + 0x5d8]
00d39caf  eb10                    JMP 0x00d39cc1
00d39cb1  e8ea9f73ff              CALL 0x00473ca0
00d39cb6  488b8c24d8050000        MOV RCX,qword ptr [RSP + 0x5d8]
00d39cbe  49890b                  MOV qword ptr [R11],RCX
00d39cc1  48894810                MOV qword ptr [RAX + 0x10],RCX
00d39cc5  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d39cce  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d39cda  488d0d3fc8db00          LEA RCX,[0x1af6520]
00d39ce1  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39ce9  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d39cf1  48c784240002000094270000  MOV qword ptr [RSP + 0x200],0x2794
00d39cfd  0f1f00                  NOP dword ptr [RAX]
00d39d00  e83b2170ff              CALL 0x0043be40
00d39d05  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39d0d  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39d15  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39d1d  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39d25  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39d2d  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39d35  4881c4980f0000          ADD RSP,0xf98
00d39d3c  5d                      POP RBP
00d39d3d  c3                      RET
00d39d3e  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00d39d46  48898c2420050000        MOV qword ptr [RSP + 0x520],RCX
00d39d4e  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d39d52  4889c8                  MOV RAX,RCX
00d39d55  ffd2                    CALL RDX
00d39d57  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00d39d5f  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d39d67  b8ad010000              MOV EAX,0x1ad
00d39d6c  e8efc8a7ff              CALL 0x007b6660
00d39d71  4889c1                  MOV RCX,RAX
00d39d74  4889df                  MOV RDI,RBX
00d39d77  488b842470040000        MOV RAX,qword ptr [RSP + 0x470]
00d39d7f  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d39d87  e874b47dff              CALL 0x00515200
00d39d8c  4885c0                  TEST RAX,RAX
00d39d8f  0f8c49020000            JL 0x00d39fde
00d39d95  440f11bc2478060000      MOVUPS xmmword ptr [RSP + 0x678],XMM15
00d39d9e  488b8424c00f0000        MOV RAX,qword ptr [RSP + 0xfc0]
00d39da6  488b9c24c80f0000        MOV RBX,qword ptr [RSP + 0xfc8]
00d39dae  e86d5f6dff              CALL 0x0040fd20
00d39db3  488d0d06072000          LEA RCX,[0xf3a4c0]
00d39dba  48898c2478060000        MOV qword ptr [RSP + 0x678],RCX
00d39dc2  4889842480060000        MOV qword ptr [RSP + 0x680],RAX
00d39dca  488d0596f53b00          LEA RAX,[0x10f9367]
00d39dd1  bb0b000000              MOV EBX,0xb
00d39dd6  bf01000000              MOV EDI,0x1
00d39ddb  4889fe                  MOV RSI,RDI
00d39dde  488d8c2478060000        LEA RCX,[RSP + 0x678]
00d39de6  e8d5637cff              CALL 0x005001c0
00d39deb  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d39df3  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d39dfb  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d39e03  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d39e07  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d39e0f  ffd2                    CALL RDX
00d39e11  4889842478050000        MOV qword ptr [RSP + 0x578],RAX
00d39e19  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00d39e21  488d05f8242100          LEA RAX,[0xf4c320]
00d39e28  e853856dff              CALL 0x00412380
00d39e2d  4889842470050000        MOV qword ptr [RSP + 0x570],RAX
00d39e35  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d39e3d  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d39e45  e8d65e6dff              CALL 0x0040fd20
00d39e4a  488d0d6f062000          LEA RCX,[0xf3a4c0]
00d39e51  488b942470050000        MOV RDX,qword ptr [RSP + 0x570]
00d39e59  48890a                  MOV qword ptr [RDX],RCX
00d39e5c  833d7df7550100          CMP dword ptr [0x022995e0],0x0
00d39e63  7410                    JZ 0x00d39e75
00d39e65  e8569e73ff              CALL 0x00473cc0
00d39e6a  498903                  MOV qword ptr [R11],RAX
00d39e6d  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d39e71  49897308                MOV qword ptr [R11 + 0x8],RSI
00d39e75  48894208                MOV qword ptr [RDX + 0x8],RAX
00d39e79  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00d39e81  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d39e89  e8925e6dff              CALL 0x0040fd20
00d39e8e  488d0d2b062000          LEA RCX,[0xf3a4c0]
00d39e95  488b942470050000        MOV RDX,qword ptr [RSP + 0x570]
00d39e9d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d39ea1  833d38f7550100          CMP dword ptr [0x022995e0],0x0
00d39ea8  7410                    JZ 0x00d39eba
00d39eaa  e8119e73ff              CALL 0x00473cc0
00d39eaf  498903                  MOV qword ptr [R11],RAX
00d39eb2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d39eb6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d39eba  48894218                MOV qword ptr [RDX + 0x18],RAX
00d39ebe  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d39ec6  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d39ece  4889d1                  MOV RCX,RDX
00d39ed1  bf02000000              MOV EDI,0x2
00d39ed6  4889fe                  MOV RSI,RDI
00d39ed9  e8c21ffeff              CALL 0x00d1bea0
00d39ede  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d39ee6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d39eea  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d39ef2  ffd2                    CALL RDX
00d39ef4  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00d39efc  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00d39f04  e817e3d1ff              CALL 0x00a58220
00d39f09  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d39f11  488d0568bc2c00          LEA RAX,[0x1005b80]
00d39f18  e863846dff              CALL 0x00412380
00d39f1d  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00d39f25  48895008                MOV qword ptr [RAX + 0x8],RDX
00d39f29  833db0f6550100          CMP dword ptr [0x022995e0],0x0
00d39f30  7512                    JNZ 0x00d39f44
00d39f32  488b8c24b8040000        MOV RCX,qword ptr [RSP + 0x4b8]
00d39f3a  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d39f42  eb1c                    JMP 0x00d39f60
00d39f44  e8779d73ff              CALL 0x00473cc0
00d39f49  488b8c24b8040000        MOV RCX,qword ptr [RSP + 0x4b8]
00d39f51  49890b                  MOV qword ptr [R11],RCX
00d39f54  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d39f5c  49895308                MOV qword ptr [R11 + 0x8],RDX
00d39f60  488908                  MOV qword ptr [RAX],RCX
00d39f63  48895010                MOV qword ptr [RAX + 0x10],RDX
00d39f67  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d39f70  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d39f7c  488d0d9dc5db00          LEA RCX,[0x1af6520]
00d39f83  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d39f8b  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d39f93  48c784240002000095270000  MOV qword ptr [RSP + 0x200],0x2795
00d39f9f  90                      NOP
00d39fa0  e89b1e70ff              CALL 0x0043be40
00d39fa5  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d39fad  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d39fb5  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d39fbd  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d39fc5  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d39fcd  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d39fd5  4881c4980f0000          ADD RSP,0xf98
00d39fdc  5d                      POP RBP
00d39fdd  c3                      RET
00d39fde  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d39fe6  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d39fea  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d39ff2  ffd2                    CALL RDX
00d39ff4  488d0d8d3e3c00          LEA RCX,[0x10fde88]
00d39ffb  bf10000000              MOV EDI,0x10
00d3a000  e8fbb17dff              CALL 0x00515200
00d3a005  4885c0                  TEST RAX,RAX
00d3a008  0f8db9000000            JGE 0x00d3a0c7
00d3a00e  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d3a016  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d3a01a  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d3a022  ffd2                    CALL RDX
00d3a024  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d3a02c  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00d3a034  488d05e5222100          LEA RAX,[0xf4c320]
00d3a03b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3a040  e83b836dff              CALL 0x00412380
00d3a045  4889842468050000        MOV qword ptr [RSP + 0x568],RAX
00d3a04d  488d0d6c042000          LEA RCX,[0xf3a4c0]
00d3a054  488908                  MOV qword ptr [RAX],RCX
00d3a057  488d1582b5db00          LEA RDX,[0x1af55e0]
00d3a05e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3a062  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d3a06a  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00d3a072  e8a95c6dff              CALL 0x0040fd20
00d3a077  488d0d42042000          LEA RCX,[0xf3a4c0]
00d3a07e  488b942468050000        MOV RDX,qword ptr [RSP + 0x568]
00d3a086  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3a08a  833d4ff5550100          CMP dword ptr [0x022995e0],0x0
00d3a091  7410                    JZ 0x00d3a0a3
00d3a093  e8289c73ff              CALL 0x00473cc0
00d3a098  498903                  MOV qword ptr [R11],RAX
00d3a09b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3a09f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3a0a3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3a0a7  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a0af  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a0b7  4889d1                  MOV RCX,RDX
00d3a0ba  bf02000000              MOV EDI,0x2
00d3a0bf  4889fe                  MOV RSI,RDI
00d3a0c2  e8d91dfeff              CALL 0x00d1bea0
00d3a0c7  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d3a0cf  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d3a0d3  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00d3a0db  ffd1                    CALL RCX
00d3a0dd  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00d3a0e5  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00d3a0ed  e82ee1d1ff              CALL 0x00a58220
00d3a0f2  48898424d8050000        MOV qword ptr [RSP + 0x5d8],RAX
00d3a0fa  488d057fba2c00          LEA RAX,[0x1005b80]
00d3a101  e87a826dff              CALL 0x00412380
00d3a106  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d3a10e  48894808                MOV qword ptr [RAX + 0x8],RCX
00d3a112  833dc7f4550100          CMP dword ptr [0x022995e0],0x0
00d3a119  7512                    JNZ 0x00d3a12d
00d3a11b  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00d3a123  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d3a12b  eb1c                    JMP 0x00d3a149
00d3a12d  e88e9b73ff              CALL 0x00473cc0
00d3a132  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00d3a13a  49890b                  MOV qword ptr [R11],RCX
00d3a13d  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00d3a145  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3a149  488908                  MOV qword ptr [RAX],RCX
00d3a14c  48895010                MOV qword ptr [RAX + 0x10],RDX
00d3a150  440f11bc2488060000      MOVUPS xmmword ptr [RSP + 0x688],XMM15
00d3a159  48c784249806000000000000  MOV qword ptr [RSP + 0x698],0x0
00d3a165  488d0db4c3db00          LEA RCX,[0x1af6520]
00d3a16c  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00d3a174  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00d3a17c  48c784240002000094270000  MOV qword ptr [RSP + 0x200],0x2794
00d3a188  e8b31c70ff              CALL 0x0043be40
00d3a18d  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d3a195  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d3a19d  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d3a1a5  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d3a1ad  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d3a1b5  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d3a1bd  4881c4980f0000          ADD RSP,0xf98
00d3a1c4  5d                      POP RBP
00d3a1c5  c3                      RET
00d3a1c6  4c8ba424d0050000        MOV R12,qword ptr [RSP + 0x5d0]
00d3a1ce  4981c490000000          ADD R12,0x90
00d3a1d5  4c8bac2448030000        MOV R13,qword ptr [RSP + 0x348]
00d3a1dd  49ffc5                  INC R13
00d3a1e0  4c8bbc2450030000        MOV R15,qword ptr [RSP + 0x350]
00d3a1e8  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00d3a1f0  4d89fb                  MOV R11,R15
00d3a1f3  4c89e8                  MOV RAX,R13
00d3a1f6  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00d3a1fe  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00d3a206  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00d3a20e  4889b42408030000        MOV qword ptr [RSP + 0x308],RSI
00d3a216  48899c2438050000        MOV qword ptr [RSP + 0x538],RBX
00d3a21e  6690                    NOP
00d3a220  4c39d8                  CMP RAX,R11
00d3a223  0f8dab030000            JGE 0x00d3a5d4
00d3a229  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d3a231  4c89a424d0050000        MOV qword ptr [RSP + 0x5d0],R12
00d3a239  488dbc2480080000        LEA RDI,[RSP + 0x880]
00d3a241  4989f0                  MOV R8,RSI
00d3a244  4c89e6                  MOV RSI,R12
00d3a247  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3a24c  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3a251  e86ca473ff              CALL 0x004746c2
00d3a256  488b6d00                MOV RBP,qword ptr [RBP]
00d3a25a  4c8b8c2490080000        MOV R9,qword ptr [RSP + 0x890]
00d3a262  4d85c9                  TEST R9,R9
00d3a265  7472                    JZ 0x00d3a2d9
00d3a267  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00d3a26b  4c8bac2498080000        MOV R13,qword ptr [RSP + 0x898]
00d3a273  4181fab8cd7807          CMP R10D,0x778cdb8
00d3a27a  743e                    JZ 0x00d3a2ba
00d3a27c  0f1f4000                NOP dword ptr [RAX]
00d3a280  4181fa76de990d          CMP R10D,0xd99de76
00d3a287  7528                    JNZ 0x00d3a2b1
00d3a289  4c8d1550fd1e00          LEA R10,[0xf29fe0]
00d3a290  4d39d1                  CMP R9,R10
00d3a293  754b                    JNZ 0x00d3a2e0
00d3a295  4d8b4d00                MOV R9,qword ptr [R13]
00d3a299  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00d3a29d  4c89ac2438030000        MOV qword ptr [RSP + 0x338],R13
00d3a2a5  31f6                    XOR ESI,ESI
00d3a2a7  31ff                    XOR EDI,EDI
00d3a2a9  4531ff                  XOR R15D,R15D
00d3a2ac  e9c3080000              JMP 0x00d3ab74
00d3a2b1  4c8d1528fd1e00          LEA R10,[0xf29fe0]
00d3a2b8  eb26                    JMP 0x00d3a2e0
00d3a2ba  488d35ff012000          LEA RSI,[0xf3a4c0]
00d3a2c1  4939f1                  CMP R9,RSI
00d3a2c4  750a                    JNZ 0x00d3a2d0
00d3a2c6  498b7d08                MOV RDI,qword ptr [R13 + 0x8]
00d3a2ca  4d8b4d00                MOV R9,qword ptr [R13]
00d3a2ce  eb15                    JMP 0x00d3a2e5
00d3a2d0  4c8d1509fd1e00          LEA R10,[0xf29fe0]
00d3a2d7  eb07                    JMP 0x00d3a2e0
00d3a2d9  4c8d1500fd1e00          LEA R10,[0xf29fe0]
00d3a2e0  31ff                    XOR EDI,EDI
00d3a2e2  4531c9                  XOR R9D,R9D
00d3a2e5  4c89c8                  MOV RAX,R9
00d3a2e8  4889fb                  MOV RBX,RDI
00d3a2eb  e8d0d2ffff              CALL 0x00d375c0
00d3a2f0  488dbc2410090000        LEA RDI,[RSP + 0x910]
00d3a2f8  488d7fd0                LEA RDI,[RDI + -0x30]
00d3a2fc  0f1f4000                NOP dword ptr [RAX]
00d3a300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3a305  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3a30a  e86aa073ff              CALL 0x00474379
00d3a30f  488b6d00                MOV RBP,qword ptr [RBP]
00d3a313  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00d3a31b  48ffc1                  INC RCX
00d3a31e  48898c2438030000        MOV qword ptr [RSP + 0x338],RCX
00d3a326  488b942480080000        MOV RDX,qword ptr [RSP + 0x880]
00d3a32e  488bb42488080000        MOV RSI,qword ptr [RSP + 0x888]
00d3a336  4889942410090000        MOV qword ptr [RSP + 0x910],RDX
00d3a33e  4889b42418090000        MOV qword ptr [RSP + 0x918],RSI
00d3a346  488b9424a0080000        MOV RDX,qword ptr [RSP + 0x8a0]
00d3a34e  488bb424a8080000        MOV RSI,qword ptr [RSP + 0x8a8]
00d3a356  4889942430090000        MOV qword ptr [RSP + 0x930],RDX
00d3a35e  4889b42438090000        MOV qword ptr [RSP + 0x938],RSI
00d3a366  e8b5596dff              CALL 0x0040fd20
00d3a36b  488d0d4e012000          LEA RCX,[0xf3a4c0]
00d3a372  48898c2420090000        MOV qword ptr [RSP + 0x920],RCX
00d3a37a  4889842428090000        MOV qword ptr [RSP + 0x928],RAX
00d3a382  488b9424b0080000        MOV RDX,qword ptr [RSP + 0x8b0]
00d3a38a  488bb424b8080000        MOV RSI,qword ptr [RSP + 0x8b8]
00d3a392  488bbc24c0080000        MOV RDI,qword ptr [RSP + 0x8c0]
00d3a39a  4889942440090000        MOV qword ptr [RSP + 0x940],RDX
00d3a3a2  4889b42448090000        MOV qword ptr [RSP + 0x948],RSI
00d3a3aa  4889bc2450090000        MOV qword ptr [RSP + 0x950],RDI
00d3a3b2  488b9424c8080000        MOV RDX,qword ptr [RSP + 0x8c8]
00d3a3ba  488bb424d0080000        MOV RSI,qword ptr [RSP + 0x8d0]
00d3a3c2  488bbc24d8080000        MOV RDI,qword ptr [RSP + 0x8d8]
00d3a3ca  4889942458090000        MOV qword ptr [RSP + 0x958],RDX
00d3a3d2  4889b42460090000        MOV qword ptr [RSP + 0x960],RSI
00d3a3da  4889bc2468090000        MOV qword ptr [RSP + 0x968],RDI
00d3a3e2  488b9424e0080000        MOV RDX,qword ptr [RSP + 0x8e0]
00d3a3ea  488bb424e8080000        MOV RSI,qword ptr [RSP + 0x8e8]
00d3a3f2  4889942470090000        MOV qword ptr [RSP + 0x970],RDX
00d3a3fa  4889b42478090000        MOV qword ptr [RSP + 0x978],RSI
00d3a402  488b9424f0080000        MOV RDX,qword ptr [RSP + 0x8f0]
00d3a40a  4889942480090000        MOV qword ptr [RSP + 0x980],RDX
00d3a412  488b9424f8080000        MOV RDX,qword ptr [RSP + 0x8f8]
00d3a41a  488bb42400090000        MOV RSI,qword ptr [RSP + 0x900]
00d3a422  488bbc2408090000        MOV RDI,qword ptr [RSP + 0x908]
00d3a42a  4889942488090000        MOV qword ptr [RSP + 0x988],RDX
00d3a432  4889b42490090000        MOV qword ptr [RSP + 0x990],RSI
00d3a43a  4889bc2498090000        MOV qword ptr [RSP + 0x998],RDI
00d3a442  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d3a44a  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d3a452  4839da                  CMP RDX,RBX
00d3a455  720d                    JC 0x00d3a464
00d3a457  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00d3a45f  4889d1                  MOV RCX,RDX
00d3a462  eb21                    JMP 0x00d3a485
00d3a464  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00d3a46c  4889d1                  MOV RCX,RDX
00d3a46f  bf01000000              MOV EDI,0x1
00d3a474  488d35a57e3000          LEA RSI,[0x1042320]
00d3a47b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3a480  e85bb271ff              CALL 0x004556e0
00d3a485  4889842438050000        MOV qword ptr [RSP + 0x538],RAX
00d3a48d  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00d3a495  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00d3a49d  488d14db                LEA RDX,[RBX + RBX*0x8]
00d3a4a1  48c1e204                SHL RDX,0x4
00d3a4a5  488d3c02                LEA RDI,[RDX + RAX*0x1]
00d3a4a9  488dbf70ffffff          LEA RDI,[RDI + -0x90]
00d3a4b0  833d29f1550100          CMP dword ptr [0x022995e0],0x0
00d3a4b7  743f                    JZ 0x00d3a4f8
00d3a4b9  4889bc2460050000        MOV qword ptr [RSP + 0x560],RDI
00d3a4c1  488d05587e3000          LEA RAX,[0x1042320]
00d3a4c8  4889fb                  MOV RBX,RDI
00d3a4cb  488d8c2410090000        LEA RCX,[RSP + 0x910]
00d3a4d3  e848e66dff              CALL 0x00418b20
00d3a4d8  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00d3a4e0  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d3a4e8  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00d3a4f0  488bbc2460050000        MOV RDI,qword ptr [RSP + 0x560]
00d3a4f8  488db42410090000        LEA RSI,[RSP + 0x910]
00d3a500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3a505  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3a50a  e8b3a173ff              CALL 0x004746c2
00d3a50f  488b6d00                MOV RBP,qword ptr [RBP]
00d3a513  4883bc24e80800000e      CMP qword ptr [RSP + 0x8e8],0xe
00d3a51c  0f1f4000                NOP dword ptr [RAX]
00d3a520  0f859f000000            JNZ 0x00d3a5c5
00d3a526  488b9424e0080000        MOV RDX,qword ptr [RSP + 0x8e0]
00d3a52e  49bb636f6e74656e745f    MOV R11,0x5f746e65746e6f63
00d3a538  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d3a540  4c391a                  CMP qword ptr [RDX],R11
00d3a543  0f857dfcffff            JNZ 0x00d3a1c6
00d3a549  817a0866696c74          CMP dword ptr [RDX + 0x8],0x746c6966
00d3a550  0f8570fcffff            JNZ 0x00d3a1c6
00d3a556  66817a0c6572            CMP word ptr [RDX + 0xc],0x7265
00d3a55c  0f1f4000                NOP dword ptr [RAX]
00d3a560  0f8560fcffff            JNZ 0x00d3a1c6
00d3a566  488b9424b00f0000        MOV RDX,qword ptr [RSP + 0xfb0]
00d3a56e  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d3a575  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d3a57d  488d1d94dc3b00          LEA RBX,[0x10f8218]
00d3a584  b90a000000              MOV ECX,0xa
00d3a589  488d3d70ff1f00          LEA RDI,[0xf3a500]
00d3a590  488d3531854d01          LEA RSI,[0x2212ac8]
00d3a597  41ffd0                  CALL R8
00d3a59a  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00d3a5a2  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d3a5aa  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00d3a5b2  49bb636f6e74656e745f    MOV R11,0x5f746e65746e6f63
00d3a5bc  0f1f4000                NOP dword ptr [RAX]
00d3a5c0  e901fcffff              JMP 0x00d3a1c6
00d3a5c5  49bb636f6e74656e745f    MOV R11,0x5f746e65746e6f63
00d3a5cf  e9f2fbffff              JMP 0x00d3a1c6
00d3a5d4  4c8b5a58                MOV R11,qword ptr [RDX + 0x58]
00d3a5d8  488b05d17d5201          MOV RAX,qword ptr [0x022623b0]
00d3a5df  0f57c9                  XORPS XMM1,XMM1
00d3a5e2  f2490f2acb              CVTSI2SD XMM1,R11
00d3a5e7  0f10151279dc00          MOVUPS XMM2,xmmword ptr [0x01b01f00]
00d3a5ee  0f11942480070000        MOVUPS xmmword ptr [RSP + 0x780],XMM2
00d3a5f6  0f10151379dc00          MOVUPS XMM2,xmmword ptr [0x01b01f10]
00d3a5fd  0f11942490070000        MOVUPS xmmword ptr [RSP + 0x790],XMM2
00d3a605  0f10151479dc00          MOVUPS XMM2,xmmword ptr [0x01b01f20]
00d3a60c  0f119424a0070000        MOVUPS xmmword ptr [RSP + 0x7a0],XMM2
00d3a614  0f10151579dc00          MOVUPS XMM2,xmmword ptr [0x01b01f30]
00d3a61b  0f119424b0070000        MOVUPS xmmword ptr [RSP + 0x7b0],XMM2
00d3a623  f20f118c2480070000      MOVSD qword ptr [RSP + 0x780],XMM1
00d3a62c  4c8b9c24c00f0000        MOV R11,qword ptr [RSP + 0xfc0]
00d3a634  4c899c2488070000        MOV qword ptr [RSP + 0x788],R11
00d3a63c  488b8c24c80f0000        MOV RCX,qword ptr [RSP + 0xfc8]
00d3a644  48898c2490070000        MOV qword ptr [RSP + 0x790],RCX
00d3a64c  4c8b842448050000        MOV R8,qword ptr [RSP + 0x548]
00d3a654  4c898424a8070000        MOV qword ptr [RSP + 0x7a8],R8
00d3a65c  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00d3a664  4c898c24b0070000        MOV qword ptr [RSP + 0x7b0],R9
00d3a66c  48c78424b807000001000000  MOV qword ptr [RSP + 0x7b8],0x1
00d3a678  f20f10842480070000      MOVSD XMM0,qword ptr [RSP + 0x780]
00d3a681  488b9c2488070000        MOV RBX,qword ptr [RSP + 0x788]
00d3a689  488bbc2498070000        MOV RDI,qword ptr [RSP + 0x798]
00d3a691  488bb424a0070000        MOV RSI,qword ptr [RSP + 0x7a0]
00d3a699  41ba01000000            MOV R10D,0x1
00d3a69f  90                      NOP
00d3a6a0  e89bf2fbff              CALL 0x00cf9940
00d3a6a5  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00d3a6ad  4c8b5a50                MOV R11,qword ptr [RDX + 0x50]
00d3a6b1  488b05f87c5201          MOV RAX,qword ptr [0x022623b0]
00d3a6b8  0f57c9                  XORPS XMM1,XMM1
00d3a6bb  f2490f2acb              CVTSI2SD XMM1,R11
00d3a6c0  0f10153978dc00          MOVUPS XMM2,xmmword ptr [0x01b01f00]
00d3a6c7  0f11942440070000        MOVUPS xmmword ptr [RSP + 0x740],XMM2
00d3a6cf  0f10153a78dc00          MOVUPS XMM2,xmmword ptr [0x01b01f10]
00d3a6d6  0f11942450070000        MOVUPS xmmword ptr [RSP + 0x750],XMM2
00d3a6de  0f10153b78dc00          MOVUPS XMM2,xmmword ptr [0x01b01f20]
00d3a6e5  0f11942460070000        MOVUPS xmmword ptr [RSP + 0x760],XMM2
00d3a6ed  0f10153c78dc00          MOVUPS XMM2,xmmword ptr [0x01b01f30]
00d3a6f4  0f11942470070000        MOVUPS xmmword ptr [RSP + 0x770],XMM2
00d3a6fc  f20f118c2440070000      MOVSD qword ptr [RSP + 0x740],XMM1
00d3a705  4c8b9c24c00f0000        MOV R11,qword ptr [RSP + 0xfc0]
00d3a70d  4c899c2448070000        MOV qword ptr [RSP + 0x748],R11
00d3a715  488b8c24c80f0000        MOV RCX,qword ptr [RSP + 0xfc8]
00d3a71d  48898c2450070000        MOV qword ptr [RSP + 0x750],RCX
00d3a725  4c8b842448050000        MOV R8,qword ptr [RSP + 0x548]
00d3a72d  4c89842468070000        MOV qword ptr [RSP + 0x768],R8
00d3a735  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00d3a73d  4c898c2470070000        MOV qword ptr [RSP + 0x770],R9
00d3a745  48c784247807000000000000  MOV qword ptr [RSP + 0x778],0x0
00d3a751  f20f10842440070000      MOVSD XMM0,qword ptr [RSP + 0x740]
00d3a75a  488b9c2448070000        MOV RBX,qword ptr [RSP + 0x748]
00d3a762  488bbc2458070000        MOV RDI,qword ptr [RSP + 0x758]
00d3a76a  488bb42460070000        MOV RSI,qword ptr [RSP + 0x760]
00d3a772  4531d2                  XOR R10D,R10D
00d3a775  e8c6f1fbff              CALL 0x00cf9940
00d3a77a  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a782  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a78a  e851d6fdff              CALL 0x00d17de0
00d3a78f  4885db                  TEST RBX,RBX
00d3a792  7508                    JNZ 0x00d3a79c
00d3a794  31c9                    XOR ECX,ECX
00d3a796  31db                    XOR EBX,EBX
00d3a798  31c0                    XOR EAX,EAX
00d3a79a  eb5c                    JMP 0x00d3a7f8
00d3a79c  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a7a4  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a7ac  e82fd6fdff              CALL 0x00d17de0
00d3a7b1  4889d9                  MOV RCX,RBX
00d3a7b4  4889c3                  MOV RBX,RAX
00d3a7b7  488d842468030000        LEA RAX,[RSP + 0x368]
00d3a7bf  90                      NOP
00d3a7c0  e8fbf171ff              CALL 0x004599c0
00d3a7c5  e8d60b7fff              CALL 0x0052b3a0
00d3a7ca  84c0                    TEST AL,AL
00d3a7cc  7508                    JNZ 0x00d3a7d6
00d3a7ce  31c9                    XOR ECX,ECX
00d3a7d0  31db                    XOR EBX,EBX
00d3a7d2  31c0                    XOR EAX,EAX
00d3a7d4  eb22                    JMP 0x00d3a7f8
00d3a7d6  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a7de  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a7e6  e8f5d5fdff              CALL 0x00d17de0
00d3a7eb  4889d9                  MOV RCX,RBX
00d3a7ee  4889c3                  MOV RBX,RAX
00d3a7f1  31c0                    XOR EAX,EAX
00d3a7f3  e8c8f171ff              CALL 0x004599c0
00d3a7f8  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00d3a800  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d3a808  48898424d8040000        MOV qword ptr [RSP + 0x4d8],RAX
00d3a810  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a818  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a820  e89bd6fdff              CALL 0x00d17ec0
00d3a825  4885db                  TEST RBX,RBX
00d3a828  7508                    JNZ 0x00d3a832
00d3a82a  31c9                    XOR ECX,ECX
00d3a82c  31db                    XOR EBX,EBX
00d3a82e  31c0                    XOR EAX,EAX
00d3a830  eb22                    JMP 0x00d3a854
00d3a832  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a83a  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a842  e879d6fdff              CALL 0x00d17ec0
00d3a847  4889d9                  MOV RCX,RBX
00d3a84a  4889c3                  MOV RBX,RAX
00d3a84d  31c0                    XOR EAX,EAX
00d3a84f  e86cf171ff              CALL 0x004599c0
00d3a854  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00d3a85c  48899c24f8020000        MOV qword ptr [RSP + 0x2f8],RBX
00d3a864  4889842428050000        MOV qword ptr [RSP + 0x528],RAX
00d3a86c  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a874  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a87c  0f1f4000                NOP dword ptr [RAX]
00d3a880  e89bcefdff              CALL 0x00d17720
00d3a885  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00d3a88d  4c8b4928                MOV R9,qword ptr [RCX + 0x28]
00d3a891  4d85c9                  TEST R9,R9
00d3a894  7423                    JZ 0x00d3a8b9
00d3a896  4c8b4120                MOV R8,qword ptr [RCX + 0x20]
00d3a89a  488d3d7f35db00          LEA RDI,[0x1aede20]
00d3a8a1  be01000000              MOV ESI,0x1
00d3a8a6  4889c2                  MOV RDX,RAX
00d3a8a9  31c0                    XOR EAX,EAX
00d3a8ab  4989da                  MOV R10,RBX
00d3a8ae  4889d3                  MOV RBX,RDX
00d3a8b1  4c89d1                  MOV RCX,R10
00d3a8b4  e867ec71ff              CALL 0x00459520
00d3a8b9  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00d3a8c1  48898424e0040000        MOV qword ptr [RSP + 0x4e0],RAX
00d3a8c9  488b8424b00f0000        MOV RAX,qword ptr [RSP + 0xfb0]
00d3a8d1  488b9c24b80f0000        MOV RBX,qword ptr [RSP + 0xfb8]
00d3a8d9  e882d0fdff              CALL 0x00d17960
00d3a8de  440f11bc24a0090000      MOVUPS xmmword ptr [RSP + 0x9a0],XMM15
00d3a8e7  488dbc24a8090000        LEA RDI,[RSP + 0x9a8]
00d3a8ef  488d7fe0                LEA RDI,[RDI + -0x20]
00d3a8f3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3a8fc  0f1f4000                NOP dword ptr [RAX]
00d3a900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3a905  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3a90a  e8659a73ff              CALL 0x00474374
00d3a90f  488b6d00                MOV RBP,qword ptr [RBP]
00d3a913  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00d3a91b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d3a91f  48899424b8090000        MOV qword ptr [RSP + 0x9b8],RDX
00d3a927  488b9424e0040000        MOV RDX,qword ptr [RSP + 0x4e0]
00d3a92f  48899424c0090000        MOV qword ptr [RSP + 0x9c0],RDX
00d3a937  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00d3a93f  48899424c8090000        MOV qword ptr [RSP + 0x9c8],RDX
00d3a947  48898424d0090000        MOV qword ptr [RSP + 0x9d0],RAX
00d3a94f  48899c24d8090000        MOV qword ptr [RSP + 0x9d8],RBX
00d3a957  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00d3a95f  48899424a0090000        MOV qword ptr [RSP + 0x9a0],RDX
00d3a967  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d3a96f  48899424a8090000        MOV qword ptr [RSP + 0x9a8],RDX
00d3a977  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d3a97f  48899424b0090000        MOV qword ptr [RSP + 0x9b0],RDX
00d3a987  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d3a98b  48899424f0090000        MOV qword ptr [RSP + 0x9f0],RDX
00d3a993  488b5158                MOV RDX,qword ptr [RCX + 0x58]
00d3a997  48899424f8090000        MOV qword ptr [RSP + 0x9f8],RDX
00d3a99f  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d3a9a3  48899424000a0000        MOV qword ptr [RSP + 0xa00],RDX
00d3a9ab  488b9424d8040000        MOV RDX,qword ptr [RSP + 0x4d8]
00d3a9b3  48899424180a0000        MOV qword ptr [RSP + 0xa18],RDX
00d3a9bb  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00d3a9c3  48899424200a0000        MOV qword ptr [RSP + 0xa20],RDX
00d3a9cb  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00d3a9d3  48899424280a0000        MOV qword ptr [RSP + 0xa28],RDX
00d3a9db  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00d3a9e3  48899424300a0000        MOV qword ptr [RSP + 0xa30],RDX
00d3a9eb  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d3a9f3  48899424380a0000        MOV qword ptr [RSP + 0xa38],RDX
00d3a9fb  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00d3aa03  48899424400a0000        MOV qword ptr [RSP + 0xa40],RDX
00d3aa0b  488b4158                MOV RAX,qword ptr [RCX + 0x58]
00d3aa0f  4885c0                  TEST RAX,RAX
00d3aa12  7e3c                    JLE 0x00d3aa50
00d3aa14  e887526dff              CALL 0x0040fca0
00d3aa19  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d3aa21  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d3aa28  488d1da7043c00          LEA RBX,[0x10faed6]
00d3aa2f  488d3d0afc1f00          LEA RDI,[0xf3a640]
00d3aa36  4889c6                  MOV RSI,RAX
00d3aa39  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d3aa41  b90d000000              MOV ECX,0xd
00d3aa46  ffd2                    CALL RDX
00d3aa48  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00d3aa50  488b4150                MOV RAX,qword ptr [RCX + 0x50]
00d3aa54  4885c0                  TEST RAX,RAX
00d3aa57  7e3c                    JLE 0x00d3aa95
00d3aa59  e842526dff              CALL 0x0040fca0
00d3aa5e  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d3aa66  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d3aa6d  488d1d254b3c00          LEA RBX,[0x10ff599]
00d3aa74  488d3dc5fb1f00          LEA RDI,[0xf3a640]
00d3aa7b  4889c6                  MOV RSI,RAX
00d3aa7e  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d3aa86  b911000000              MOV ECX,0x11
00d3aa8b  ffd2                    CALL RDX
00d3aa8d  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00d3aa95  488b4160                MOV RAX,qword ptr [RCX + 0x60]
00d3aa99  4885c0                  TEST RAX,RAX
00d3aa9c  7e39                    JLE 0x00d3aad7
00d3aa9e  6690                    NOP
00d3aaa0  e8fb516dff              CALL 0x0040fca0
00d3aaa5  488b8c24b00f0000        MOV RCX,qword ptr [RSP + 0xfb0]
00d3aaad  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00d3aab4  488d1db6f23b00          LEA RBX,[0x10f9d71]
00d3aabb  488d3d7efb1f00          LEA RDI,[0xf3a640]
00d3aac2  4889c6                  MOV RSI,RAX
00d3aac5  488b8424b80f0000        MOV RAX,qword ptr [RSP + 0xfb8]
00d3aacd  4889ca                  MOV RDX,RCX
00d3aad0  b90c000000              MOV ECX,0xc
00d3aad5  ffd2                    CALL RDX
00d3aad7  488d05823d3400          LEA RAX,[0x107e860]
00d3aade  488d9c24a0090000        LEA RBX,[RSP + 0x9a0]
00d3aae6  e8d54f6dff              CALL 0x0040fac0
00d3aaeb  4889c3                  MOV RBX,RAX
00d3aaee  488d056b3d3400          LEA RAX,[0x107e860]
00d3aaf5  e866717eff              CALL 0x00521c60
00d3aafa  4889842488060000        MOV qword ptr [RSP + 0x688],RAX
00d3ab02  48899c2490060000        MOV qword ptr [RSP + 0x690],RBX
00d3ab0a  48898c2498060000        MOV qword ptr [RSP + 0x698],RCX
00d3ab12  440f11bc2468060000      MOVUPS xmmword ptr [RSP + 0x668],XMM15
00d3ab1b  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3ab27  e8141370ff              CALL 0x0043be40
00d3ab2c  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00d3ab34  488bbc2468060000        MOV RDI,qword ptr [RSP + 0x668]
00d3ab3c  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00d3ab44  488b9c2490060000        MOV RBX,qword ptr [RSP + 0x690]
00d3ab4c  488bb42470060000        MOV RSI,qword ptr [RSP + 0x670]
00d3ab54  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00d3ab5c  4881c4980f0000          ADD RSP,0xf98
00d3ab63  5d                      POP RBP
00d3ab64  c3                      RET
00d3ab65  4983c110                ADD R9,0x10
00d3ab69  48ffc6                  INC RSI
00d3ab6c  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00d3ab74  4c39ee                  CMP RSI,R13
00d3ab77  0f8d3a010000            JGE 0x00d3acb7
00d3ab7d  498b11                  MOV RDX,qword ptr [R9]
00d3ab80  4885d2                  TEST RDX,RDX
00d3ab83  74e0                    JZ 0x00d3ab65
00d3ab85  4889b42430030000        MOV qword ptr [RSP + 0x330],RSI
00d3ab8d  4c898c2458050000        MOV qword ptr [RSP + 0x558],R9
00d3ab95  448b5210                MOV R10D,dword ptr [RDX + 0x10]
00d3ab99  4d8b5908                MOV R11,qword ptr [R9 + 0x8]
00d3ab9d  0f1f00                  NOP dword ptr [RAX]
00d3aba0  4181fab8cd7807          CMP R10D,0x778cdb8
00d3aba7  0f8586000000            JNZ 0x00d3ac33
00d3abad  4c8d150cf91f00          LEA R10,[0xf3a4c0]
00d3abb4  4c39d2                  CMP RDX,R10
00d3abb7  7571                    JNZ 0x00d3ac2a
00d3abb9  498b13                  MOV RDX,qword ptr [R11]
00d3abbc  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00d3abc0  31c0                    XOR EAX,EAX
00d3abc2  4c89fb                  MOV RBX,R15
00d3abc5  4889f9                  MOV RCX,RDI
00d3abc8  4889d7                  MOV RDI,RDX
00d3abcb  e8b0e871ff              CALL 0x00459480
00d3abd0  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d3abd8  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d3abe0  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00d3abe8  4c8b8c2458050000        MOV R9,qword ptr [RSP + 0x558]
00d3abf0  4c8d15e9f31e00          LEA R10,[0xf29fe0]
00d3abf7  4c8b9c2450030000        MOV R11,qword ptr [RSP + 0x350]
00d3abff  4c8ba424d0050000        MOV R12,qword ptr [RSP + 0x5d0]
00d3ac07  4c8bac2438030000        MOV R13,qword ptr [RSP + 0x338]
00d3ac0f  4889df                  MOV RDI,RBX
00d3ac12  4989c7                  MOV R15,RAX
00d3ac15  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00d3ac1d  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00d3ac25  e93bffffff              JMP 0x00d3ab65
00d3ac2a  4c8d15cf1b2500          LEA R10,[0xf8c800]
00d3ac31  eb70                    JMP 0x00d3aca3
00d3ac33  4181faa495a138          CMP R10D,0x38a195a4
00d3ac3a  7560                    JNZ 0x00d3ac9c
00d3ac3c  4c8d15bd1b2500          LEA R10,[0xf8c800]
00d3ac43  4c39d2                  CMP RDX,R10
00d3ac46  755b                    JNZ 0x00d3aca3
00d3ac48  4889bc24d0020000        MOV qword ptr [RSP + 0x2d0],RDI
00d3ac50  4c89bc24d0040000        MOV qword ptr [RSP + 0x4d0],R15
00d3ac58  488dbc24c0070000        LEA RDI,[RSP + 0x7c0]
00d3ac60  488d7fe0                LEA RDI,[RDI + -0x20]
00d3ac64  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3ac69  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3ac6e  e8189773ff              CALL 0x0047438b
00d3ac73  488b6d00                MOV RBP,qword ptr [RBP]
00d3ac77  4c89d0                  MOV RAX,R10
00d3ac7a  4c89db                  MOV RBX,R11
00d3ac7d  488d8c24c0070000        LEA RCX,[RSP + 0x7c0]
00d3ac85  e836956dff              CALL 0x004141c0
00d3ac8a  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00d3ac92  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00d3ac9a  eb50                    JMP 0x00d3acec
00d3ac9c  4c8d155d1b2500          LEA R10,[0xf8c800]
00d3aca3  4c8d1536f31e00          LEA R10,[0xf29fe0]
00d3acaa  4c8b9c2450030000        MOV R11,qword ptr [RSP + 0x350]
00d3acb2  e9aefeffff              JMP 0x00d3ab65
00d3acb7  4d89f9                  MOV R9,R15
00d3acba  e926f6ffff              JMP 0x00d3a2e5
00d3acbf  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00d3acc7  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00d3accf  488d8424c0070000        LEA RAX,[RSP + 0x7c0]
00d3acd7  e884976dff              CALL 0x00414460
00d3acdc  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d3ace4  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00d3acec  4883bc24c007000000      CMP qword ptr [RSP + 0x7c0],0x0
00d3acf5  745d                    JZ 0x00d3ad54
00d3acf7  488b9424c8070000        MOV RDX,qword ptr [RSP + 0x7c8]
00d3acff  4c8b02                  MOV R8,qword ptr [RDX]
00d3ad02  4d85c0                  TEST R8,R8
00d3ad05  7442                    JZ 0x00d3ad49
00d3ad07  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00d3ad0f  7526                    JNZ 0x00d3ad37
00d3ad11  4c8d0da8f71f00          LEA R9,[0xf3a4c0]
00d3ad18  4d39c8                  CMP R8,R9
00d3ad1b  7521                    JNZ 0x00d3ad3e
00d3ad1d  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d3ad21  488b3a                  MOV RDI,qword ptr [RDX]
00d3ad24  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d3ad28  4889cb                  MOV RBX,RCX
00d3ad2b  4889c1                  MOV RCX,RAX
00d3ad2e  31c0                    XOR EAX,EAX
00d3ad30  e84be771ff              CALL 0x00459480
00d3ad35  eb88                    JMP 0x00d3acbf
00d3ad37  4c8d0d82f71f00          LEA R9,[0xf3a4c0]
00d3ad3e  4889c3                  MOV RBX,RAX
00d3ad41  4889c8                  MOV RAX,RCX
00d3ad44  e976ffffff              JMP 0x00d3acbf
00d3ad49  4889c3                  MOV RBX,RAX
00d3ad4c  4889c8                  MOV RAX,RCX
00d3ad4f  e96bffffff              JMP 0x00d3acbf
00d3ad54  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00d3ad5c  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00d3ad64  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00d3ad6c  4c8b8c2458050000        MOV R9,qword ptr [RSP + 0x558]
00d3ad74  4c8d1565f21e00          LEA R10,[0xf29fe0]
00d3ad7b  4c8b9c2450030000        MOV R11,qword ptr [RSP + 0x350]
00d3ad83  4c8ba424d0050000        MOV R12,qword ptr [RSP + 0x5d0]
00d3ad8b  4c8bac2438030000        MOV R13,qword ptr [RSP + 0x338]
00d3ad93  4889c7                  MOV RDI,RAX
00d3ad96  4989cf                  MOV R15,RCX
00d3ad99  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00d3ada1  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d3ada9  e9b7fdffff              JMP 0x00d3ab65
00d3adae  b80c000000              MOV EAX,0xc
00d3adb3  e8689373ff              CALL 0x00474120
00d3adb8  4889d0                  MOV RAX,RDX
00d3adbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3adc0  e85b9373ff              CALL 0x00474120
00d3adc5  4889c2                  MOV RDX,RAX
00d3adc8  e8d39373ff              CALL 0x004741a0
00d3adce  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3add3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3add8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3addd  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3ade2  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3ade7  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d3adec  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d3adf1  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d3adf6  e8e56f73ff              CALL 0x00471de0
00d3adfb  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3ae00  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3ae05  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3ae0a  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3ae0f  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3ae14  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d3ae19  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d3ae1e  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d3ae23  e998c8ffff              JMP 0x00d376c0
