// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream
// function_id: FUNC-0xe108e0
// entry: 0xe108e0  body_end(excl): 0xe118eb
// instructions: 785

00e108e0  4c8da42418feffff        LEA R12,[RSP + -0x1e8]
00e108e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e108ec  0f86c00f0000            JBE 0x00e118b2
00e108f2  55                      PUSH RBP
00e108f3  4889e5                  MOV RBP,RSP
00e108f6  4881ec60020000          SUB RSP,0x260
00e108fd  48899c24d0030000        MOV qword ptr [RSP + 0x3d0],RBX
00e10905  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00e1090d  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e10915  488d05c4502b00          LEA RAX,[0x10c59e0]
00e1091c  0f1f4000                NOP dword ptr [RAX]
00e10920  e85b1a60ff              CALL 0x00412380
00e10925  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e1092d  833dac8c480100          CMP dword ptr [0x022995e0],0x0
00e10934  741f                    JZ 0x00e10955
00e10936  4889c3                  MOV RBX,RAX
00e10939  488d8c2470020000        LEA RCX,[RSP + 0x270]
00e10941  488d0598502b00          LEA RAX,[0x10c59e0]
00e10948  e8d38160ff              CALL 0x00418b20
00e1094d  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e10955  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e1095d  488908                  MOV qword ptr [RAX],RCX
00e10960  488d7808                LEA RDI,[RAX + 0x8]
00e10964  4889bc24e8010000        MOV qword ptr [RSP + 0x1e8],RDI
00e1096c  488db42478020000        LEA RSI,[RSP + 0x278]
00e10974  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1097d  0f1f00                  NOP dword ptr [RAX]
00e10980  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e10985  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1098a  e88b3c66ff              CALL 0x0047461a
00e1098f  488b6d00                MOV RBP,qword ptr [RBP]
00e10993  488d0586e02200          LEA RAX,[0x103ea20]
00e1099a  e8e11960ff              CALL 0x00412380
00e1099f  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e109a7  488d05b2db1d00          LEA RAX,[0xfee560]
00e109ae  e8cd1960ff              CALL 0x00412380
00e109b3  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e109bb  440f117808              MOVUPS xmmword ptr [RAX + 0x8],XMM15
00e109c0  488d05f99a1200          LEA RAX,[0xf3a4c0]
00e109c7  e8b41960ff              CALL 0x00412380
00e109cc  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e109d4  48c70000000000          MOV qword ptr [RAX],0x0
00e109db  488d05de9a1200          LEA RAX,[0xf3a4c0]
00e109e2  e8991960ff              CALL 0x00412380
00e109e7  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e109ef  48c70000000000          MOV qword ptr [RAX],0x0
00e109f6  488d05235f1900          LEA RAX,[0xfa6920]
00e109fd  0f1f00                  NOP dword ptr [RAX]
00e10a00  e87b1960ff              CALL 0x00412380
00e10a05  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e10a0d  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e10a11  488d05085f1900          LEA RAX,[0xfa6920]
00e10a18  e8631960ff              CALL 0x00412380
00e10a1d  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e10a25  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e10a29  488d05f05e1900          LEA RAX,[0xfa6920]
00e10a30  e84b1960ff              CALL 0x00412380
00e10a35  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e10a3d  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e10a41  488d05f89b1200          LEA RAX,[0xf3a640]
00e10a48  e8331960ff              CALL 0x00412380
00e10a4d  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e10a55  488d05e49b1200          LEA RAX,[0xf3a640]
00e10a5c  0f1f4000                NOP dword ptr [RAX]
00e10a60  e81b1960ff              CALL 0x00412380
00e10a65  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e10a6d  488d05cc9b1200          LEA RAX,[0xf3a640]
00e10a74  e8071960ff              CALL 0x00412380
00e10a79  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e10a81  488d0538041700          LEA RAX,[0xf80ec0]
00e10a88  e8f31860ff              CALL 0x00412380
00e10a8d  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e10a95  48c70000000000          MOV qword ptr [RAX],0x0
00e10a9c  0f1f4000                NOP dword ptr [RAX]
00e10aa0  e85b786cff              CALL 0x004d8300
00e10aa5  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e10aad  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e10ab5  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e10abd  488b9424d0030000        MOV RDX,qword ptr [RSP + 0x3d0]
00e10ac5  4c8b4250                MOV R8,qword ptr [RDX + 0x50]
00e10ac9  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e10ad1  41ffd0                  CALL R8
00e10ad4  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e10adc  488d1d352ed000          LEA RBX,[0x1b13918]
00e10ae3  4889c1                  MOV RCX,RAX
00e10ae6  488bbc2448020000        MOV RDI,qword ptr [RSP + 0x248]
00e10aee  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e10af6  e8e5e7feff              CALL 0x00dff2e0
00e10afb  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00e10b03  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e10b0b  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e10b13  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00e10b1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e10b20  e8db776cff              CALL 0x004d8300
00e10b25  488bbc24b8010000        MOV RDI,qword ptr [RSP + 0x1b8]
00e10b2d  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e10b35  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00e10b3d  0f1f00                  NOP dword ptr [RAX]
00e10b40  e8fb706cff              CALL 0x004d7c40
00e10b45  4889c1                  MOV RCX,RAX
00e10b48  48c1f83f                SAR RAX,0x3f
00e10b4c  4889c2                  MOV RDX,RAX
00e10b4f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e10b59  4889d3                  MOV RBX,RDX
00e10b5c  48f7e9                  IMUL RCX
00e10b5f  48c1fa12                SAR RDX,0x12
00e10b63  4829da                  SUB RDX,RBX
00e10b66  4889d0                  MOV RAX,RDX
00e10b69  e832f15fff              CALL 0x0040fca0
00e10b6e  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e10b76  488b11                  MOV RDX,qword ptr [RCX]
00e10b79  488d1d7cc72e00          LEA RBX,[0x10fd2fc]
00e10b80  488d3d799b1200          LEA RDI,[0xf3a700]
00e10b87  4889c6                  MOV RSI,RAX
00e10b8a  4889d0                  MOV RAX,RDX
00e10b8d  b90f000000              MOV ECX,0xf
00e10b92  e8292ed8ff              CALL 0x00b939c0
00e10b97  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e10b9f  90                      NOP
00e10ba0  4885c9                  TEST RCX,RCX
00e10ba3  0f849e000000            JZ 0x00e10c47
00e10ba9  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e10bb1  488908                  MOV qword ptr [RAX],RCX
00e10bb4  e86776c4ff              CALL 0x00a58220
00e10bb9  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e10bc1  488d05b84f1f00          LEA RAX,[0x1005b80]
00e10bc8  e8b31760ff              CALL 0x00412380
00e10bcd  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e10bd5  48894808                MOV qword ptr [RAX + 0x8],RCX
00e10bd9  833d008a480100          CMP dword ptr [0x022995e0],0x0
00e10be0  7512                    JNZ 0x00e10bf4
00e10be2  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e10bea  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e10bf2  eb1c                    JMP 0x00e10c10
00e10bf4  e8c73066ff              CALL 0x00473cc0
00e10bf9  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e10c01  498913                  MOV qword ptr [R11],RDX
00e10c04  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e10c0c  49897308                MOV qword ptr [R11 + 0x8],RSI
00e10c10  488910                  MOV qword ptr [RAX],RDX
00e10c13  48897010                MOV qword ptr [RAX + 0x10],RSI
00e10c17  488d150259ce00          LEA RDX,[0x1af6520]
00e10c1e  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e10c26  48895608                MOV qword ptr [RSI + 0x8],RDX
00e10c2a  833daf89480100          CMP dword ptr [0x022995e0],0x0
00e10c31  7410                    JZ 0x00e10c43
00e10c33  e8883066ff              CALL 0x00473cc0
00e10c38  498903                  MOV qword ptr [R11],RAX
00e10c3b  488b5610                MOV RDX,qword ptr [RSI + 0x10]
00e10c3f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e10c43  48894610                MOV qword ptr [RSI + 0x10],RAX
00e10c47  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e10c4f  488d1d6a981200          LEA RBX,[0xf3a4c0]
00e10c56  488d0d3332ce00          LEA RCX,[0x1af3e90]
00e10c5d  0f1f00                  NOP dword ptr [RAX]
00e10c60  e8bbc566ff              CALL 0x0047d220
00e10c65  888c2496010000          MOV byte ptr [RSP + 0x196],CL
00e10c6c  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e10c74  488d1d45981200          LEA RBX,[0xf3a4c0]
00e10c7b  488d0dfe31ce00          LEA RCX,[0x1af3e80]
00e10c82  e899c566ff              CALL 0x0047d220
00e10c87  0fb6942496010000        MOVZX EDX,byte ptr [RSP + 0x196]
00e10c8f  84d2                    TEST DL,DL
00e10c91  0f8437010000            JZ 0x00e10dce
00e10c97  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e10c9f  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e10ca7  e81468f0ff              CALL 0x00d174c0
00e10cac  84c0                    TEST AL,AL
00e10cae  0f85f7000000            JNZ 0x00e10dab
00e10cb4  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00e10cbc  bb0a000000              MOV EBX,0xa
00e10cc1  e89ac467ff              CALL 0x0048d160
00e10cc6  e855f05fff              CALL 0x0040fd20
00e10ccb  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e10cd3  488b11                  MOV RDX,qword ptr [RCX]
00e10cd6  488d1d1bf32d00          LEA RBX,[0x10efff8]
00e10cdd  488d3ddc971200          LEA RDI,[0xf3a4c0]
00e10ce4  4889c6                  MOV RSI,RAX
00e10ce7  4889d0                  MOV RAX,RDX
00e10cea  b906000000              MOV ECX,0x6
00e10cef  e8cc2cd8ff              CALL 0x00b939c0
00e10cf4  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e10cfc  0f1f4000                NOP dword ptr [RAX]
00e10d00  e89bef5fff              CALL 0x0040fca0
00e10d05  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e10d0d  488b11                  MOV RDX,qword ptr [RCX]
00e10d10  488d1dd25c2e00          LEA RBX,[0x10f69e9]
00e10d17  488d3d22991200          LEA RDI,[0xf3a640]
00e10d1e  4889c6                  MOV RSI,RAX
00e10d21  4889d0                  MOV RAX,RDX
00e10d24  b909000000              MOV ECX,0x9
00e10d29  e8922cd8ff              CALL 0x00b939c0
00e10d2e  488d05e32bd000          LEA RAX,[0x1b13918]
00e10d35  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e10d3d  0f1f00                  NOP dword ptr [RAX]
00e10d40  e81bacf0ff              CALL 0x00d1b960
00e10d45  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e10d4d  488d1dc42bd000          LEA RBX,[0x1b13918]
00e10d54  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e10d5c  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e10d64  e817860000              CALL 0x00e19380
00e10d69  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e10d72  e8a9ef5fff              CALL 0x0040fd20
00e10d77  488d0d42971200          LEA RCX,[0xf3a4c0]
00e10d7e  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e10d86  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e10d8e  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e10d96  488d9c2450020000        LEA RBX,[RSP + 0x250]
00e10d9e  b901000000              MOV ECX,0x1
00e10da3  4889cf                  MOV RDI,RCX
00e10da6  e8953bccff              CALL 0x00ad4940
00e10dab  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e10db3  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e10db7  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e10dbb  4c8b02                  MOV R8,qword ptr [RDX]
00e10dbe  31c0                    XOR EAX,EAX
00e10dc0  31db                    XOR EBX,EBX
00e10dc2  4889d9                  MOV RCX,RBX
00e10dc5  4881c460020000          ADD RSP,0x260
00e10dcc  5d                      POP RBP
00e10dcd  c3                      RET
00e10dce  888c2495010000          MOV byte ptr [RSP + 0x195],CL
00e10dd5  488d05e4372700          LEA RAX,[0x10845c0]
00e10ddc  0f1f4000                NOP dword ptr [RAX]
00e10de0  e89b1560ff              CALL 0x00412380
00e10de5  488d0d34110000          LEA RCX,[0xe11f20]
00e10dec  488908                  MOV qword ptr [RAX],RCX
00e10def  833dea87480100          CMP dword ptr [0x022995e0],0x0
00e10df6  7542                    JNZ 0x00e10e3a
00e10df8  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e10e00  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e10e08  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e10e10  488bb42418020000        MOV RSI,qword ptr [RSP + 0x218]
00e10e18  488bbc24c8030000        MOV RDI,qword ptr [RSP + 0x3c8]
00e10e20  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00e10e28  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e10e30  4c8b942440020000        MOV R10,qword ptr [RSP + 0x240]
00e10e38  eb64                    JMP 0x00e10e9e
00e10e3a  e8412f66ff              CALL 0x00473d80
00e10e3f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e10e47  49890b                  MOV qword ptr [R11],RCX
00e10e4a  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e10e52  49895308                MOV qword ptr [R11 + 0x8],RDX
00e10e56  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e10e5e  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e10e62  488bb42418020000        MOV RSI,qword ptr [RSP + 0x218]
00e10e6a  49897318                MOV qword ptr [R11 + 0x18],RSI
00e10e6e  488bbc24c8030000        MOV RDI,qword ptr [RSP + 0x3c8]
00e10e76  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e10e7a  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00e10e82  4d894328                MOV qword ptr [R11 + 0x28],R8
00e10e86  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e10e8e  4d894b30                MOV qword ptr [R11 + 0x30],R9
00e10e92  4c8b942440020000        MOV R10,qword ptr [RSP + 0x240]
00e10e9a  4d895338                MOV qword ptr [R11 + 0x38],R10
00e10e9e  48894808                MOV qword ptr [RAX + 0x8],RCX
00e10ea2  48895010                MOV qword ptr [RAX + 0x10],RDX
00e10ea6  48895818                MOV qword ptr [RAX + 0x18],RBX
00e10eaa  48897020                MOV qword ptr [RAX + 0x20],RSI
00e10eae  48897828                MOV qword ptr [RAX + 0x28],RDI
00e10eb2  4c894030                MOV qword ptr [RAX + 0x30],R8
00e10eb6  4c894838                MOV qword ptr [RAX + 0x38],R9
00e10eba  4c895040                MOV qword ptr [RAX + 0x40],R10
00e10ebe  6690                    NOP
00e10ec0  e87b7663ff              CALL 0x00448540
00e10ec5  488d05f4362700          LEA RAX,[0x10845c0]
00e10ecc  e8af1460ff              CALL 0x00412380
00e10ed1  488d0d680c0000          LEA RCX,[0xe11b40]
00e10ed8  488908                  MOV qword ptr [RAX],RCX
00e10edb  833dfe86480100          CMP dword ptr [0x022995e0],0x0
00e10ee2  7542                    JNZ 0x00e10f26
00e10ee4  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e10eec  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00e10ef4  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e10efc  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e10f04  488bbc24c8030000        MOV RDI,qword ptr [RSP + 0x3c8]
00e10f0c  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00e10f14  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e10f1c  4c8b942440020000        MOV R10,qword ptr [RSP + 0x240]
00e10f24  eb64                    JMP 0x00e10f8a
00e10f26  e8552e66ff              CALL 0x00473d80
00e10f2b  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e10f33  49890b                  MOV qword ptr [R11],RCX
00e10f36  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00e10f3e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e10f42  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e10f4a  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e10f4e  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e10f56  49897318                MOV qword ptr [R11 + 0x18],RSI
00e10f5a  488bbc24c8030000        MOV RDI,qword ptr [RSP + 0x3c8]
00e10f62  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e10f66  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00e10f6e  4d894328                MOV qword ptr [R11 + 0x28],R8
00e10f72  4c8b8c2448020000        MOV R9,qword ptr [RSP + 0x248]
00e10f7a  4d894b30                MOV qword ptr [R11 + 0x30],R9
00e10f7e  4c8b942440020000        MOV R10,qword ptr [RSP + 0x240]
00e10f86  4d895338                MOV qword ptr [R11 + 0x38],R10
00e10f8a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e10f8e  48895010                MOV qword ptr [RAX + 0x10],RDX
00e10f92  48895818                MOV qword ptr [RAX + 0x18],RBX
00e10f96  48897020                MOV qword ptr [RAX + 0x20],RSI
00e10f9a  48897828                MOV qword ptr [RAX + 0x28],RDI
00e10f9e  4c894030                MOV qword ptr [RAX + 0x30],R8
00e10fa2  4c894838                MOV qword ptr [RAX + 0x38],R9
00e10fa6  4c895040                MOV qword ptr [RAX + 0x40],R10
00e10faa  e8917563ff              CALL 0x00448540
00e10faf  488d05cab12700          LEA RAX,[0x108c180]
00e10fb6  e8c51360ff              CALL 0x00412380
00e10fbb  488d0d3e090000          LEA RCX,[0xe11900]
00e10fc2  488908                  MOV qword ptr [RAX],RCX
00e10fc5  833d1486480100          CMP dword ptr [0x022995e0],0x0
00e10fcc  750a                    JNZ 0x00e10fd8
00e10fce  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e10fd6  eb10                    JMP 0x00e10fe8
00e10fd8  e8c32c66ff              CALL 0x00473ca0
00e10fdd  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e10fe5  49890b                  MOV qword ptr [R11],RCX
00e10fe8  48894808                MOV qword ptr [RAX + 0x8],RCX
00e10fec  0fb6942495010000        MOVZX EDX,byte ptr [RSP + 0x195]
00e10ff4  885010                  MOV byte ptr [RAX + 0x10],DL
00e10ff7  833de285480100          CMP dword ptr [0x022995e0],0x0
00e10ffe  6690                    NOP
00e11000  753e                    JNZ 0x00e11040
00e11002  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e1100a  488bb42410020000        MOV RSI,qword ptr [RSP + 0x210]
00e11012  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e1101a  4c8b8424c8030000        MOV R8,qword ptr [RSP + 0x3c8]
00e11022  4c8b8c24c8010000        MOV R9,qword ptr [RSP + 0x1c8]
00e1102a  4c8b942438020000        MOV R10,qword ptr [RSP + 0x238]
00e11032  4c8ba42440020000        MOV R12,qword ptr [RSP + 0x240]
00e1103a  eb5c                    JMP 0x00e11098
00e11040  e81b2d66ff              CALL 0x00473d60
00e11045  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e1104d  49891b                  MOV qword ptr [R11],RBX
00e11050  488bb42410020000        MOV RSI,qword ptr [RSP + 0x210]
00e11058  49897308                MOV qword ptr [R11 + 0x8],RSI
00e1105c  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e11064  49897b10                MOV qword ptr [R11 + 0x10],RDI
00e11068  4c8b8424c8030000        MOV R8,qword ptr [RSP + 0x3c8]
00e11070  4d894318                MOV qword ptr [R11 + 0x18],R8
00e11074  4c8b8c24c8010000        MOV R9,qword ptr [RSP + 0x1c8]
00e1107c  4d894b20                MOV qword ptr [R11 + 0x20],R9
00e11080  4c8b942438020000        MOV R10,qword ptr [RSP + 0x238]
00e11088  4d895328                MOV qword ptr [R11 + 0x28],R10
00e1108c  4c8ba42440020000        MOV R12,qword ptr [RSP + 0x240]
00e11094  4d896330                MOV qword ptr [R11 + 0x30],R12
00e11098  48895818                MOV qword ptr [RAX + 0x18],RBX
00e1109c  48897020                MOV qword ptr [RAX + 0x20],RSI
00e110a0  48897828                MOV qword ptr [RAX + 0x28],RDI
00e110a4  4c894030                MOV qword ptr [RAX + 0x30],R8
00e110a8  4c894838                MOV qword ptr [RAX + 0x38],R9
00e110ac  4c895040                MOV qword ptr [RAX + 0x40],R10
00e110b0  4c896048                MOV qword ptr [RAX + 0x48],R12
00e110b4  e8877463ff              CALL 0x00448540
00e110b9  b880969800              MOV EAX,0x989680
00e110be  6690                    NOP
00e110c0  e87bf865ff              CALL 0x00470940
00e110c5  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e110cd  488d1dec931200          LEA RBX,[0xf3a4c0]
00e110d4  488d0d552ece00          LEA RCX,[0x1af3f30]
00e110db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e110e0  e83bc166ff              CALL 0x0047d220
00e110e5  888c248f010000          MOV byte ptr [RSP + 0x18f],CL
00e110ec  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e110f4  488d1dc5931200          LEA RBX,[0xf3a4c0]
00e110fb  488d0d9e2dce00          LEA RCX,[0x1af3ea0]
00e11102  e819c166ff              CALL 0x0047d220
00e11107  888c248d010000          MOV byte ptr [RSP + 0x18d],CL
00e1110e  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e11116  488d1da3931200          LEA RBX,[0xf3a4c0]
00e1111d  488d0d8c2dce00          LEA RCX,[0x1af3eb0]
00e11124  e8f7c066ff              CALL 0x0047d220
00e11129  888c248e010000          MOV byte ptr [RSP + 0x18e],CL
00e11130  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e11138  488d1d81931200          LEA RBX,[0xf3a4c0]
00e1113f  488d0d8a2dce00          LEA RCX,[0x1af3ed0]
00e11146  e8d5c066ff              CALL 0x0047d220
00e1114b  888c2494010000          MOV byte ptr [RSP + 0x194],CL
00e11152  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e1115a  488d1d5f931200          LEA RBX,[0xf3a4c0]
00e11161  488d0d882dce00          LEA RCX,[0x1af3ef0]
00e11168  e8b3c066ff              CALL 0x0047d220
00e1116d  888c2490010000          MOV byte ptr [RSP + 0x190],CL
00e11174  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e1117c  488d1d3d931200          LEA RBX,[0xf3a4c0]
00e11183  488d0d562dce00          LEA RCX,[0x1af3ee0]
00e1118a  e891c066ff              CALL 0x0047d220
00e1118f  888c2492010000          MOV byte ptr [RSP + 0x192],CL
00e11196  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e1119e  488d1d1b931200          LEA RBX,[0xf3a4c0]
00e111a5  488d0d142dce00          LEA RCX,[0x1af3ec0]
00e111ac  e86fc066ff              CALL 0x0047d220
00e111b1  888c2493010000          MOV byte ptr [RSP + 0x193],CL
00e111b8  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e111c0  488d1df9921200          LEA RBX,[0xf3a4c0]
00e111c7  488d0d322dce00          LEA RCX,[0x1af3f00]
00e111ce  e84dc066ff              CALL 0x0047d220
00e111d3  888c2491010000          MOV byte ptr [RSP + 0x191],CL
00e111da  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e111e2  488d1dd7921200          LEA RBX,[0xf3a4c0]
00e111e9  488d0d202dce00          LEA RCX,[0x1af3f10]
00e111f0  e82bc066ff              CALL 0x0047d220
00e111f5  888c2497010000          MOV byte ptr [RSP + 0x197],CL
00e111fc  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e11204  488d1db5921200          LEA RBX,[0xf3a4c0]
00e1120b  488d0d0e2dce00          LEA RCX,[0x1af3f20]
00e11212  e809c066ff              CALL 0x0047d220
00e11217  0fb694248f010000        MOVZX EDX,byte ptr [RSP + 0x18f]
00e1121f  90                      NOP
00e11220  84d2                    TEST DL,DL
00e11222  0f8567060000            JNZ 0x00e1188f
00e11228  0fb6942494010000        MOVZX EDX,byte ptr [RSP + 0x194]
00e11230  84d2                    TEST DL,DL
00e11232  0f8557060000            JNZ 0x00e1188f
00e11238  0fb6942497010000        MOVZX EDX,byte ptr [RSP + 0x197]
00e11240  84d2                    TEST DL,DL
00e11242  0f8547060000            JNZ 0x00e1188f
00e11248  0fb6942495010000        MOVZX EDX,byte ptr [RSP + 0x195]
00e11250  84d2                    TEST DL,DL
00e11252  0f8461feffff            JZ 0x00e110b9
00e11258  440fb684248d010000      MOVZX R8D,byte ptr [RSP + 0x18d]
00e11261  4584c0                  TEST R8B,R8B
00e11264  0f858c040000            JNZ 0x00e116f6
00e1126a  84d2                    TEST DL,DL
00e1126c  0f8447feffff            JZ 0x00e110b9
00e11272  440fb68c248e010000      MOVZX R9D,byte ptr [RSP + 0x18e]
00e1127b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e11280  4584c9                  TEST R9B,R9B
00e11283  7412                    JZ 0x00e11297
00e11285  440fb6942490010000      MOVZX R10D,byte ptr [RSP + 0x190]
00e1128e  4584d2                  TEST R10B,R10B
00e11291  757b                    JNZ 0x00e1130e
00e11293  84d2                    TEST DL,DL
00e11295  eb02                    JMP 0x00e11299
00e11297  84d2                    TEST DL,DL
00e11299  0f841afeffff            JZ 0x00e110b9
00e1129f  90                      NOP
00e112a0  4584c9                  TEST R9B,R9B
00e112a3  7412                    JZ 0x00e112b7
00e112a5  440fb6842492010000      MOVZX R8D,byte ptr [RSP + 0x192]
00e112ae  4584c0                  TEST R8B,R8B
00e112b1  7562                    JNZ 0x00e11315
00e112b3  84d2                    TEST DL,DL
00e112b5  eb02                    JMP 0x00e112b9
00e112b7  84d2                    TEST DL,DL
00e112b9  0f84fafdffff            JZ 0x00e110b9
00e112bf  90                      NOP
00e112c0  4584c9                  TEST R9B,R9B
00e112c3  741e                    JZ 0x00e112e3
00e112c5  440fb6842493010000      MOVZX R8D,byte ptr [RSP + 0x193]
00e112ce  4584c0                  TEST R8B,R8B
00e112d1  740c                    JZ 0x00e112df
00e112d3  84c9                    TEST CL,CL
00e112d5  0f8549010000            JNZ 0x00e11424
00e112db  84d2                    TEST DL,DL
00e112dd  eb06                    JMP 0x00e112e5
00e112df  84d2                    TEST DL,DL
00e112e1  eb02                    JMP 0x00e112e5
00e112e3  84d2                    TEST DL,DL
00e112e5  0f84cefdffff            JZ 0x00e110b9
00e112eb  4584c9                  TEST R9B,R9B
00e112ee  0f84c5fdffff            JZ 0x00e110b9
00e112f4  440fb6842491010000      MOVZX R8D,byte ptr [RSP + 0x191]
00e112fd  0f1f00                  NOP dword ptr [RAX]
00e11300  4584c0                  TEST R8B,R8B
00e11303  0f84b0fdffff            JZ 0x00e110b9
00e11309  e919020000              JMP 0x00e11527
00e1130e  84d2                    TEST DL,DL
00e11310  e9f5030000              JMP 0x00e1170a
00e11315  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e1131d  488b02                  MOV RAX,qword ptr [RDX]
00e11320  90                      NOP
00e11321  488d1d30d42e00          LEA RBX,[0x10fe758]
00e11328  b910000000              MOV ECX,0x10
00e1132d  488d3d8c911200          LEA RDI,[0xf3a4c0]
00e11334  488d35252cce00          LEA RSI,[0x1af3f60]
00e1133b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e11340  e87b26d8ff              CALL 0x00b939c0
00e11345  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e1134d  488b12                  MOV RDX,qword ptr [RDX]
00e11350  4c8b8424f8010000        MOV R8,qword ptr [RSP + 0x1f8]
00e11358  4d8b08                  MOV R9,qword ptr [R8]
00e1135b  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e1135f  48891424                MOV qword ptr [RSP],RDX
00e11363  488d7c2408              LEA RDI,[RSP + 0x8]
00e11368  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00e11370  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11379  0f1f8000000000          NOP dword ptr [RAX]
00e11380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1138a  e88b3266ff              CALL 0x0047461a
00e1138f  488b6d00                MOV RBP,qword ptr [RBP]
00e11393  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e1139b  488d1d7625d000          LEA RBX,[0x1b13918]
00e113a2  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e113aa  4c89cf                  MOV RDI,R9
00e113ad  4c89c6                  MOV RSI,R8
00e113b0  e8ab03ffff              CALL 0x00e01760
00e113b5  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e113bd  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e113c1  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e113c5  833d1482480100          CMP dword ptr [0x022995e0],0x0
00e113cc  740f                    JZ 0x00e113dd
00e113ce  e8ed2866ff              CALL 0x00473cc0
00e113d3  498903                  MOV qword ptr [R11],RAX
00e113d6  4c8b0a                  MOV R9,qword ptr [RDX]
00e113d9  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e113dd  488902                  MOV qword ptr [RDX],RAX
00e113e0  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e113e8  49897908                MOV qword ptr [R9 + 0x8],RDI
00e113ec  833ded81480100          CMP dword ptr [0x022995e0],0x0
00e113f3  7410                    JZ 0x00e11405
00e113f5  e8c62866ff              CALL 0x00473cc0
00e113fa  498933                  MOV qword ptr [R11],RSI
00e113fd  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e11401  4d895308                MOV qword ptr [R11 + 0x8],R10
00e11405  49897110                MOV qword ptr [R9 + 0x10],RSI
00e11409  4d8901                  MOV qword ptr [R9],R8
00e1140c  488b02                  MOV RAX,qword ptr [RDX]
00e1140f  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e11413  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e11417  498b7908                MOV RDI,qword ptr [R9 + 0x8]
00e1141b  4881c460020000          ADD RSP,0x260
00e11422  5d                      POP RBP
00e11423  c3                      RET
00e11424  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e1142c  488b02                  MOV RAX,qword ptr [RDX]
00e1142f  90                      NOP
00e11430  488d1d21d32e00          LEA RBX,[0x10fe758]
00e11437  b910000000              MOV ECX,0x10
00e1143c  488d3d7d901200          LEA RDI,[0xf3a4c0]
00e11443  488d35262bce00          LEA RSI,[0x1af3f70]
00e1144a  e87125d8ff              CALL 0x00b939c0
00e1144f  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e11457  488b12                  MOV RDX,qword ptr [RDX]
00e1145a  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00e11462  4d8b08                  MOV R9,qword ptr [R8]
00e11465  4d8b5008                MOV R10,qword ptr [R8 + 0x8]
00e11469  4d8b5810                MOV R11,qword ptr [R8 + 0x10]
00e1146d  48891424                MOV qword ptr [RSP],RDX
00e11471  488d7c2408              LEA RDI,[RSP + 0x8]
00e11476  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00e1147e  6690                    NOP
00e11480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1148a  e88b3166ff              CALL 0x0047461a
00e1148f  488b6d00                MOV RBP,qword ptr [RBP]
00e11493  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e1149b  488d1d7624d000          LEA RBX,[0x1b13918]
00e114a2  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e114aa  4c89cf                  MOV RDI,R9
00e114ad  4c89d6                  MOV RSI,R10
00e114b0  4d89d8                  MOV R8,R11
00e114b3  e888c0ffff              CALL 0x00e0d540
00e114b8  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e114c0  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e114c4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e114c8  833d1181480100          CMP dword ptr [0x022995e0],0x0
00e114cf  740f                    JZ 0x00e114e0
00e114d1  e8ea2766ff              CALL 0x00473cc0
00e114d6  498903                  MOV qword ptr [R11],RAX
00e114d9  4c8b0a                  MOV R9,qword ptr [RDX]
00e114dc  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e114e0  488902                  MOV qword ptr [RDX],RAX
00e114e3  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e114eb  49897908                MOV qword ptr [R9 + 0x8],RDI
00e114ef  833dea80480100          CMP dword ptr [0x022995e0],0x0
00e114f6  7410                    JZ 0x00e11508
00e114f8  e8c32766ff              CALL 0x00473cc0
00e114fd  498933                  MOV qword ptr [R11],RSI
00e11500  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e11504  4d895308                MOV qword ptr [R11 + 0x8],R10
00e11508  49897110                MOV qword ptr [R9 + 0x10],RSI
00e1150c  4d8901                  MOV qword ptr [R9],R8
00e1150f  488b02                  MOV RAX,qword ptr [RDX]
00e11512  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e11516  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e1151a  498b7908                MOV RDI,qword ptr [R9 + 0x8]
00e1151e  4881c460020000          ADD RSP,0x260
00e11525  5d                      POP RBP
00e11526  c3                      RET
00e11527  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e1152f  488b02                  MOV RAX,qword ptr [RDX]
00e11532  90                      NOP
00e11533  488d1d1ed22e00          LEA RBX,[0x10fe758]
00e1153a  b910000000              MOV ECX,0x10
00e1153f  488d3d7a8f1200          LEA RDI,[0xf3a4c0]
00e11546  488d35332ace00          LEA RSI,[0x1af3f80]
00e1154d  e86e24d8ff              CALL 0x00b939c0
00e11552  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00e1155a  4c8b02                  MOV R8,qword ptr [RDX]
00e1155d  4c890424                MOV qword ptr [RSP],R8
00e11561  488d7c2408              LEA RDI,[RSP + 0x8]
00e11566  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00e1156e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11577  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e11580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11585  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1158a  e88b3066ff              CALL 0x0047461a
00e1158f  488b6d00                MOV RBP,qword ptr [RBP]
00e11593  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e1159b  488d1d7623d000          LEA RBX,[0x1b13918]
00e115a2  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e115aa  488bbc2448020000        MOV RDI,qword ptr [RSP + 0x248]
00e115b2  e82929ffff              CALL 0x00e03ee0
00e115b7  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e115bf  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e115c3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e115c7  833d1280480100          CMP dword ptr [0x022995e0],0x0
00e115ce  740f                    JZ 0x00e115df
00e115d0  e8eb2666ff              CALL 0x00473cc0
00e115d5  498903                  MOV qword ptr [R11],RAX
00e115d8  4c8b0a                  MOV R9,qword ptr [RDX]
00e115db  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e115df  488902                  MOV qword ptr [RDX],RAX
00e115e2  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e115ea  49897908                MOV qword ptr [R9 + 0x8],RDI
00e115ee  833deb7f480100          CMP dword ptr [0x022995e0],0x0
00e115f5  7410                    JZ 0x00e11607
00e115f7  e8c42666ff              CALL 0x00473cc0
00e115fc  498933                  MOV qword ptr [R11],RSI
00e115ff  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e11603  4d895308                MOV qword ptr [R11 + 0x8],R10
00e11607  49897110                MOV qword ptr [R9 + 0x10],RSI
00e1160b  4d8901                  MOV qword ptr [R9],R8
00e1160e  498b7908                MOV RDI,qword ptr [R9 + 0x8]
00e11612  4885ff                  TEST RDI,RDI
00e11615  0f85cb000000            JNZ 0x00e116e6
00e1161b  4c8b8c2438020000        MOV R9,qword ptr [RSP + 0x238]
00e11623  4d8b09                  MOV R9,qword ptr [R9]
00e11626  4c8b12                  MOV R10,qword ptr [RDX]
00e11629  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00e1162d  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e11631  4c890c24                MOV qword ptr [RSP],R9
00e11635  488d7c2408              LEA RDI,[RSP + 0x8]
00e1163a  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00e11642  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e11647  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1164c  e8c92f66ff              CALL 0x0047461a
00e11651  488b6d00                MOV RBP,qword ptr [RBP]
00e11655  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e1165d  488d1db422d000          LEA RBX,[0x1b13918]
00e11664  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e1166c  4c89d7                  MOV RDI,R10
00e1166f  4c89de                  MOV RSI,R11
00e11672  e8c9beffff              CALL 0x00e0d540
00e11677  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e1167f  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e11683  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e11687  833d527f480100          CMP dword ptr [0x022995e0],0x0
00e1168e  740f                    JZ 0x00e1169f
00e11690  e82b2666ff              CALL 0x00473cc0
00e11695  498903                  MOV qword ptr [R11],RAX
00e11698  4c8b0a                  MOV R9,qword ptr [RDX]
00e1169b  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e1169f  488902                  MOV qword ptr [RDX],RAX
00e116a2  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e116aa  49897908                MOV qword ptr [R9 + 0x8],RDI
00e116ae  833d2b7f480100          CMP dword ptr [0x022995e0],0x0
00e116b5  7410                    JZ 0x00e116c7
00e116b7  e8042666ff              CALL 0x00473cc0
00e116bc  498933                  MOV qword ptr [R11],RSI
00e116bf  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e116c3  4d895308                MOV qword ptr [R11 + 0x8],R10
00e116c7  49897110                MOV qword ptr [R9 + 0x10],RSI
00e116cb  4d8901                  MOV qword ptr [R9],R8
00e116ce  488b02                  MOV RAX,qword ptr [RDX]
00e116d1  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e116d5  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e116d9  498b7908                MOV RDI,qword ptr [R9 + 0x8]
00e116dd  4881c460020000          ADD RSP,0x260
00e116e4  5d                      POP RBP
00e116e5  c3                      RET
00e116e6  31c0                    XOR EAX,EAX
00e116e8  31db                    XOR EBX,EBX
00e116ea  4889d9                  MOV RCX,RBX
00e116ed  4881c460020000          ADD RSP,0x260
00e116f4  5d                      POP RBP
00e116f5  c3                      RET
00e116f6  84d2                    TEST DL,DL
00e116f8  440fb68c248e010000      MOVZX R9D,byte ptr [RSP + 0x18e]
00e11701  440fb6942490010000      MOVZX R10D,byte ptr [RSP + 0x190]
00e1170a  7470                    JZ 0x00e1177c
00e1170c  4584c0                  TEST R8B,R8B
00e1170f  7511                    JNZ 0x00e11722
00e11711  84d2                    TEST DL,DL
00e11713  ba00000000              MOV EDX,0x0
00e11718  41b800000000            MOV R8D,0x0
00e1171e  6690                    NOP
00e11720  eb65                    JMP 0x00e11787
00e11722  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e1172a  488b02                  MOV RAX,qword ptr [RDX]
00e1172d  90                      NOP
00e1172e  488d1d23d02e00          LEA RBX,[0x10fe758]
00e11735  b910000000              MOV ECX,0x10
00e1173a  488d3d7f8d1200          LEA RDI,[0xf3a4c0]
00e11741  488d35f827ce00          LEA RSI,[0x1af3f40]
00e11748  e87322d8ff              CALL 0x00b939c0
00e1174d  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e11755  4c8b02                  MOV R8,qword ptr [RDX]
00e11758  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1175c  440fb68c2495010000      MOVZX R9D,byte ptr [RSP + 0x195]
00e11765  4584c9                  TEST R9B,R9B
00e11768  440fb68c248e010000      MOVZX R9D,byte ptr [RSP + 0x18e]
00e11771  440fb6942490010000      MOVZX R10D,byte ptr [RSP + 0x190]
00e1177a  eb0b                    JMP 0x00e11787
00e1177c  ba00000000              MOV EDX,0x0
00e11781  41b800000000            MOV R8D,0x0
00e11787  7444                    JZ 0x00e117cd
00e11789  4584c9                  TEST R9B,R9B
00e1178c  743f                    JZ 0x00e117cd
00e1178e  4584d2                  TEST R10B,R10B
00e11791  743a                    JZ 0x00e117cd
00e11793  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e1179b  488b02                  MOV RAX,qword ptr [RDX]
00e1179e  90                      NOP
00e1179f  488d1db2cf2e00          LEA RBX,[0x10fe758]
00e117a6  b910000000              MOV ECX,0x10
00e117ab  488d3d0e8d1200          LEA RDI,[0xf3a4c0]
00e117b2  488d359727ce00          LEA RSI,[0x1af3f50]
00e117b9  e80222d8ff              CALL 0x00b939c0
00e117be  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00e117c6  4c8b02                  MOV R8,qword ptr [RDX]
00e117c9  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e117cd  4c8b8c2438020000        MOV R9,qword ptr [RSP + 0x238]
00e117d5  4d8b09                  MOV R9,qword ptr [R9]
00e117d8  4c890c24                MOV qword ptr [RSP],R9
00e117dc  488d7c2408              LEA RDI,[RSP + 0x8]
00e117e1  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00e117e9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e117ee  488d6c24f0              LEA RBP,[RSP + -0x10]
00e117f3  e8222e66ff              CALL 0x0047461a
00e117f8  488b6d00                MOV RBP,qword ptr [RBP]
00e117fc  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e11804  488d1d0d21d000          LEA RBX,[0x1b13918]
00e1180b  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e11813  4c89c7                  MOV RDI,R8
00e11816  4889d6                  MOV RSI,RDX
00e11819  e882effeff              CALL 0x00e007a0
00e1181e  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e11826  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e1182a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1182e  833dab7d480100          CMP dword ptr [0x022995e0],0x0
00e11835  740f                    JZ 0x00e11846
00e11837  e8842466ff              CALL 0x00473cc0
00e1183c  498903                  MOV qword ptr [R11],RAX
00e1183f  4c8b0a                  MOV R9,qword ptr [RDX]
00e11842  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e11846  488902                  MOV qword ptr [RDX],RAX
00e11849  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e11851  49897908                MOV qword ptr [R9 + 0x8],RDI
00e11855  833d847d480100          CMP dword ptr [0x022995e0],0x0
00e1185c  7412                    JZ 0x00e11870
00e1185e  6690                    NOP
00e11860  e85b2466ff              CALL 0x00473cc0
00e11865  498933                  MOV qword ptr [R11],RSI
00e11868  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e1186c  4d895308                MOV qword ptr [R11 + 0x8],R10
00e11870  49897110                MOV qword ptr [R9 + 0x10],RSI
00e11874  4d8901                  MOV qword ptr [R9],R8
00e11877  488b02                  MOV RAX,qword ptr [RDX]
00e1187a  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e1187e  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e11882  498b7908                MOV RDI,qword ptr [R9 + 0x8]
00e11886  4881c460020000          ADD RSP,0x260
00e1188d  5d                      POP RBP
00e1188e  c3                      RET
00e1188f  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e11897  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e1189b  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e1189f  4c8b02                  MOV R8,qword ptr [RDX]
00e118a2  31c0                    XOR EAX,EAX
00e118a4  31db                    XOR EBX,EBX
00e118a6  4889d9                  MOV RCX,RBX
00e118a9  4881c460020000          ADD RSP,0x260
00e118b0  5d                      POP RBP
00e118b1  c3                      RET
00e118b2  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e118ba  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e118c2  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e118ca  e8110566ff              CALL 0x00471de0
00e118cf  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e118d7  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e118df  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e118e7  e9f4efffff              JMP 0x00e108e0
