// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.GetPreReportAction
// function_id: FUNC-0xd1de40
// entry: 0xd1de40  body_end(excl): 0xd1e593
// instructions: 375

00d1de40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1de44  0f8628070000            JBE 0x00d1e572
00d1de4a  55                      PUSH RBP
00d1de4b  4889e5                  MOV RBP,RSP
00d1de4e  4883ec70                SUB RSP,0x70
00d1de52  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00d1de5a  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d1de62  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00d1de68  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00d1de6e  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00d1de74  488d4c2440              LEA RCX,[RSP + 0x40]
00d1de79  488d05e0e32600          LEA RAX,[0xf8c260]
00d1de80  bb17000000              MOV EBX,0x17
00d1de85  e8d64f6fff              CALL 0x00412e60
00d1de8a  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d1de8f  4889c3                  MOV RBX,RAX
00d1de92  488d0d18493e00          LEA RCX,[0x11027b1]
00d1de99  bf13000000              MOV EDI,0x13
00d1de9e  488d05bbe32600          LEA RAX,[0xf8c260]
00d1dea5  e8b69f6fff              CALL 0x00417e60
00d1deaa  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00d1deb2  833d27b7570100          CMP dword ptr [0x022995e0],0x0
00d1deb9  740d                    JZ 0x00d1dec8
00d1debb  488b10                  MOV RDX,qword ptr [RAX]
00d1debe  6690                    NOP
00d1dec0  e8db5d75ff              CALL 0x00473ca0
00d1dec5  498913                  MOV qword ptr [R11],RDX
00d1dec8  488d15b74a3d00          LEA RDX,[0x10f2986]
00d1decf  488910                  MOV qword ptr [RAX],RDX
00d1ded2  488d0587e32600          LEA RAX,[0xf8c260]
00d1ded9  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1dede  488d0d38313e00          LEA RCX,[0x110101d]
00d1dee5  bf12000000              MOV EDI,0x12
00d1deea  e8719f6fff              CALL 0x00417e60
00d1deef  48c740080d000000        MOV qword ptr [RAX + 0x8],0xd
00d1def7  833de2b6570100          CMP dword ptr [0x022995e0],0x0
00d1defe  6690                    NOP
00d1df00  740b                    JZ 0x00d1df0d
00d1df02  488b10                  MOV RDX,qword ptr [RAX]
00d1df05  e8965d75ff              CALL 0x00473ca0
00d1df0a  498913                  MOV qword ptr [R11],RDX
00d1df0d  488d15f0d43d00          LEA RDX,[0x10fb404]
00d1df14  488910                  MOV qword ptr [RAX],RDX
00d1df17  488d0542e32600          LEA RAX,[0xf8c260]
00d1df1e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1df23  488d0da79b3e00          LEA RCX,[0x1107ad1]
00d1df2a  bf17000000              MOV EDI,0x17
00d1df2f  e82c9f6fff              CALL 0x00417e60
00d1df34  48c740080b000000        MOV qword ptr [RAX + 0x8],0xb
00d1df3c  833d9db6570100          CMP dword ptr [0x022995e0],0x0
00d1df43  740b                    JZ 0x00d1df50
00d1df45  488b10                  MOV RDX,qword ptr [RAX]
00d1df48  e8535d75ff              CALL 0x00473ca0
00d1df4d  498913                  MOV qword ptr [R11],RDX
00d1df50  488d15ceb33d00          LEA RDX,[0x10f9325]
00d1df57  488910                  MOV qword ptr [RAX],RDX
00d1df5a  488d05ffe22600          LEA RAX,[0xf8c260]
00d1df61  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1df66  488d0df21c3e00          LEA RCX,[0x10ffc5f]
00d1df6d  bf11000000              MOV EDI,0x11
00d1df72  e8e99e6fff              CALL 0x00417e60
00d1df77  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d1df7f  833d5ab6570100          CMP dword ptr [0x022995e0],0x0
00d1df86  740b                    JZ 0x00d1df93
00d1df88  488b10                  MOV RDX,qword ptr [RAX]
00d1df8b  e8105d75ff              CALL 0x00473ca0
00d1df90  498913                  MOV qword ptr [R11],RDX
00d1df93  488d15eca23d00          LEA RDX,[0x10f8286]
00d1df9a  488910                  MOV qword ptr [RAX],RDX
00d1df9d  488d05bce22600          LEA RAX,[0xf8c260]
00d1dfa4  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1dfa9  488d0d389b3e00          LEA RCX,[0x1107ae8]
00d1dfb0  bf17000000              MOV EDI,0x17
00d1dfb5  e8a69e6fff              CALL 0x00417e60
00d1dfba  48c740080b000000        MOV qword ptr [RAX + 0x8],0xb
00d1dfc2  833d17b6570100          CMP dword ptr [0x022995e0],0x0
00d1dfc9  740b                    JZ 0x00d1dfd6
00d1dfcb  488b10                  MOV RDX,qword ptr [RAX]
00d1dfce  e8cd5c75ff              CALL 0x00473ca0
00d1dfd3  498913                  MOV qword ptr [R11],RDX
00d1dfd6  488d1553b33d00          LEA RDX,[0x10f9330]
00d1dfdd  488910                  MOV qword ptr [RAX],RDX
00d1dfe0  488d0579e22600          LEA RAX,[0xf8c260]
00d1dfe7  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1dfec  488d0d57c43e00          LEA RCX,[0x110a44a]
00d1dff3  bf19000000              MOV EDI,0x19
00d1dff8  e8639e6fff              CALL 0x00417e60
00d1dffd  48c7400812000000        MOV qword ptr [RAX + 0x8],0x12
00d1e005  833dd4b5570100          CMP dword ptr [0x022995e0],0x0
00d1e00c  740b                    JZ 0x00d1e019
00d1e00e  488b10                  MOV RDX,qword ptr [RAX]
00d1e011  e88a5c75ff              CALL 0x00473ca0
00d1e016  498913                  MOV qword ptr [R11],RDX
00d1e019  488d150f303e00          LEA RDX,[0x110102f]
00d1e020  488910                  MOV qword ptr [RAX],RDX
00d1e023  488d0536e22600          LEA RAX,[0xf8c260]
00d1e02a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e02f  488d0dc1d33d00          LEA RCX,[0x10fb3f7]
00d1e036  bf0d000000              MOV EDI,0xd
00d1e03b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1e040  e81b9e6fff              CALL 0x00417e60
00d1e045  48c740080d000000        MOV qword ptr [RAX + 0x8],0xd
00d1e04d  833d8cb5570100          CMP dword ptr [0x022995e0],0x0
00d1e054  740b                    JZ 0x00d1e061
00d1e056  488b10                  MOV RDX,qword ptr [RAX]
00d1e059  e8425c75ff              CALL 0x00473ca0
00d1e05e  498913                  MOV qword ptr [R11],RDX
00d1e061  488d157bce3d00          LEA RDX,[0x10faee3]
00d1e068  488910                  MOV qword ptr [RAX],RDX
00d1e06b  488d05eee12600          LEA RAX,[0xf8c260]
00d1e072  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e077  488d0d5a073e00          LEA RCX,[0x10fe7d8]
00d1e07e  bf10000000              MOV EDI,0x10
00d1e083  e8d89d6fff              CALL 0x00417e60
00d1e088  48c740080e000000        MOV qword ptr [RAX + 0x8],0xe
00d1e090  833d49b5570100          CMP dword ptr [0x022995e0],0x0
00d1e097  740f                    JZ 0x00d1e0a8
00d1e099  488b10                  MOV RDX,qword ptr [RAX]
00d1e09c  0f1f4000                NOP dword ptr [RAX]
00d1e0a0  e8fb5b75ff              CALL 0x00473ca0
00d1e0a5  498913                  MOV qword ptr [R11],RDX
00d1e0a8  488d15c8e13d00          LEA RDX,[0x10fc277]
00d1e0af  488910                  MOV qword ptr [RAX],RDX
00d1e0b2  488d05a7e12600          LEA RAX,[0xf8c260]
00d1e0b9  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e0be  488d0dc05f3f00          LEA RCX,[0x1114085]
00d1e0c5  bf20000000              MOV EDI,0x20
00d1e0ca  e8919d6fff              CALL 0x00417e60
00d1e0cf  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d1e0d7  833d02b5570100          CMP dword ptr [0x022995e0],0x0
00d1e0de  6690                    NOP
00d1e0e0  740b                    JZ 0x00d1e0ed
00d1e0e2  488b10                  MOV RDX,qword ptr [RAX]
00d1e0e5  e8b65b75ff              CALL 0x00473ca0
00d1e0ea  498913                  MOV qword ptr [R11],RDX
00d1e0ed  488d1524073e00          LEA RDX,[0x10fe818]
00d1e0f4  488910                  MOV qword ptr [RAX],RDX
00d1e0f7  488d0562e12600          LEA RAX,[0xf8c260]
00d1e0fe  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e103  488d0da5063f00          LEA RCX,[0x110e7af]
00d1e10a  bf1c000000              MOV EDI,0x1c
00d1e10f  e84c9d6fff              CALL 0x00417e60
00d1e114  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d1e11c  833dbdb4570100          CMP dword ptr [0x022995e0],0x0
00d1e123  740b                    JZ 0x00d1e130
00d1e125  488b10                  MOV RDX,qword ptr [RAX]
00d1e128  e8735b75ff              CALL 0x00473ca0
00d1e12d  498913                  MOV qword ptr [R11],RDX
00d1e130  488d15e1063e00          LEA RDX,[0x10fe818]
00d1e137  488910                  MOV qword ptr [RAX],RDX
00d1e13a  488d051fe12600          LEA RAX,[0xf8c260]
00d1e141  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e146  488d0d4fae3e00          LEA RCX,[0x1108f9c]
00d1e14d  bf18000000              MOV EDI,0x18
00d1e152  e8099d6fff              CALL 0x00417e60
00d1e157  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d1e15f  833d7ab4570100          CMP dword ptr [0x022995e0],0x0
00d1e166  740b                    JZ 0x00d1e173
00d1e168  488b10                  MOV RDX,qword ptr [RAX]
00d1e16b  e8305b75ff              CALL 0x00473ca0
00d1e170  498913                  MOV qword ptr [R11],RDX
00d1e173  488d159e063e00          LEA RDX,[0x10fe818]
00d1e17a  488910                  MOV qword ptr [RAX],RDX
00d1e17d  488d05dce02600          LEA RAX,[0xf8c260]
00d1e184  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e189  488d0d58063e00          LEA RCX,[0x10fe7e8]
00d1e190  bf10000000              MOV EDI,0x10
00d1e195  e8c69c6fff              CALL 0x00417e60
00d1e19a  48c740080c000000        MOV qword ptr [RAX + 0x8],0xc
00d1e1a2  833d37b4570100          CMP dword ptr [0x022995e0],0x0
00d1e1a9  740b                    JZ 0x00d1e1b6
00d1e1ab  488b10                  MOV RDX,qword ptr [RAX]
00d1e1ae  e8ed5a75ff              CALL 0x00473ca0
00d1e1b3  498913                  MOV qword ptr [R11],RDX
00d1e1b6  488d15fcc13d00          LEA RDX,[0x10fa3b9]
00d1e1bd  488910                  MOV qword ptr [RAX],RDX
00d1e1c0  488d0599e02600          LEA RAX,[0xf8c260]
00d1e1c7  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e1cc  488d0de1ad3e00          LEA RCX,[0x1108fb4]
00d1e1d3  bf18000000              MOV EDI,0x18
00d1e1d8  e8839c6fff              CALL 0x00417e60
00d1e1dd  48c740080d000000        MOV qword ptr [RAX + 0x8],0xd
00d1e1e5  833df4b3570100          CMP dword ptr [0x022995e0],0x0
00d1e1ec  740b                    JZ 0x00d1e1f9
00d1e1ee  488b10                  MOV RDX,qword ptr [RAX]
00d1e1f1  e8aa5a75ff              CALL 0x00473ca0
00d1e1f6  498913                  MOV qword ptr [R11],RDX
00d1e1f9  488d1511d23d00          LEA RDX,[0x10fb411]
00d1e200  488910                  MOV qword ptr [RAX],RDX
00d1e203  488d0556e02600          LEA RAX,[0xf8c260]
00d1e20a  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e20f  488d0dae453e00          LEA RCX,[0x11027c4]
00d1e216  bf13000000              MOV EDI,0x13
00d1e21b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1e220  e83b9c6fff              CALL 0x00417e60
00d1e225  48c740080d000000        MOV qword ptr [RAX + 0x8],0xd
00d1e22d  833dacb3570100          CMP dword ptr [0x022995e0],0x0
00d1e234  740b                    JZ 0x00d1e241
00d1e236  488b10                  MOV RDX,qword ptr [RAX]
00d1e239  e8625a75ff              CALL 0x00473ca0
00d1e23e  498913                  MOV qword ptr [R11],RDX
00d1e241  488d15d6d13d00          LEA RDX,[0x10fb41e]
00d1e248  488910                  MOV qword ptr [RAX],RDX
00d1e24b  488d050ee02600          LEA RAX,[0xf8c260]
00d1e252  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e257  488d0d79453e00          LEA RCX,[0x11027d7]
00d1e25e  bf13000000              MOV EDI,0x13
00d1e263  e8f89b6fff              CALL 0x00417e60
00d1e268  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d1e270  833d69b3570100          CMP dword ptr [0x022995e0],0x0
00d1e277  740f                    JZ 0x00d1e288
00d1e279  488b10                  MOV RDX,qword ptr [RAX]
00d1e27c  0f1f4000                NOP dword ptr [RAX]
00d1e280  e81b5a75ff              CALL 0x00473ca0
00d1e285  498913                  MOV qword ptr [R11],RDX
00d1e288  488d15d8783d00          LEA RDX,[0x10f5b67]
00d1e28f  488910                  MOV qword ptr [RAX],RDX
00d1e292  488d05c7df2600          LEA RAX,[0xf8c260]
00d1e299  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e29e  488d0d47823e00          LEA RCX,[0x11064ec]
00d1e2a5  bf16000000              MOV EDI,0x16
00d1e2aa  e8b19b6fff              CALL 0x00417e60
00d1e2af  48c740080b000000        MOV qword ptr [RAX + 0x8],0xb
00d1e2b7  833d22b3570100          CMP dword ptr [0x022995e0],0x0
00d1e2be  6690                    NOP
00d1e2c0  740b                    JZ 0x00d1e2cd
00d1e2c2  488b10                  MOV RDX,qword ptr [RAX]
00d1e2c5  e8d65975ff              CALL 0x00473ca0
00d1e2ca  498913                  MOV qword ptr [R11],RDX
00d1e2cd  488d1567b03d00          LEA RDX,[0x10f933b]
00d1e2d4  488910                  MOV qword ptr [RAX],RDX
00d1e2d7  488d0582df2600          LEA RAX,[0xf8c260]
00d1e2de  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e2e3  488d0d065a3e00          LEA RCX,[0x1103cf0]
00d1e2ea  bf14000000              MOV EDI,0x14
00d1e2ef  e86c9b6fff              CALL 0x00417e60
00d1e2f4  48c740080c000000        MOV qword ptr [RAX + 0x8],0xc
00d1e2fc  833dddb2570100          CMP dword ptr [0x022995e0],0x0
00d1e303  740b                    JZ 0x00d1e310
00d1e305  488b10                  MOV RDX,qword ptr [RAX]
00d1e308  e8935975ff              CALL 0x00473ca0
00d1e30d  498913                  MOV qword ptr [R11],RDX
00d1e310  488d15aec03d00          LEA RDX,[0x10fa3c5]
00d1e317  488910                  MOV qword ptr [RAX],RDX
00d1e31a  488d053fdf2600          LEA RAX,[0xf8c260]
00d1e321  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e326  488d0dcb043e00          LEA RCX,[0x10fe7f8]
00d1e32d  bf10000000              MOV EDI,0x10
00d1e332  e8299b6fff              CALL 0x00417e60
00d1e337  48c740080b000000        MOV qword ptr [RAX + 0x8],0xb
00d1e33f  833d9ab2570100          CMP dword ptr [0x022995e0],0x0
00d1e346  740b                    JZ 0x00d1e353
00d1e348  488b10                  MOV RDX,qword ptr [RAX]
00d1e34b  e8505975ff              CALL 0x00473ca0
00d1e350  498913                  MOV qword ptr [R11],RDX
00d1e353  488d15ecaf3d00          LEA RDX,[0x10f9346]
00d1e35a  488910                  MOV qword ptr [RAX],RDX
00d1e35d  488d05fcde2600          LEA RAX,[0xf8c260]
00d1e364  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e369  488d0df9de3d00          LEA RCX,[0x10fc269]
00d1e370  bf0e000000              MOV EDI,0xe
00d1e375  e8e69a6fff              CALL 0x00417e60
00d1e37a  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00d1e382  833d57b2570100          CMP dword ptr [0x022995e0],0x0
00d1e389  740b                    JZ 0x00d1e396
00d1e38b  488b10                  MOV RDX,qword ptr [RAX]
00d1e38e  e80d5975ff              CALL 0x00473ca0
00d1e393  498913                  MOV qword ptr [R11],RDX
00d1e396  488d15a98c3d00          LEA RDX,[0x10f7046]
00d1e39d  488910                  MOV qword ptr [RAX],RDX
00d1e3a0  488d05b9de2600          LEA RAX,[0xf8c260]
00d1e3a7  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e3ac  488d0d34043f00          LEA RCX,[0x110e7e7]
00d1e3b3  bf1c000000              MOV EDI,0x1c
00d1e3b8  e8a39a6fff              CALL 0x00417e60
00d1e3bd  48c7400817000000        MOV qword ptr [RAX + 0x8],0x17
00d1e3c5  833d14b2570100          CMP dword ptr [0x022995e0],0x0
00d1e3cc  740b                    JZ 0x00d1e3d9
00d1e3ce  488b10                  MOV RDX,qword ptr [RAX]
00d1e3d1  e8ca5875ff              CALL 0x00473ca0
00d1e3d6  498913                  MOV qword ptr [R11],RDX
00d1e3d9  488d151f973e00          LEA RDX,[0x1107aff]
00d1e3e0  488910                  MOV qword ptr [RAX],RDX
00d1e3e3  488d0576de2600          LEA RAX,[0xf8c260]
00d1e3ea  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e3ef  488d0d0e593e00          LEA RCX,[0x1103d04]
00d1e3f6  bf14000000              MOV EDI,0x14
00d1e3fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1e400  e85b9a6fff              CALL 0x00417e60
00d1e405  48c740080f000000        MOV qword ptr [RAX + 0x8],0xf
00d1e40d  833dccb1570100          CMP dword ptr [0x022995e0],0x0
00d1e414  740b                    JZ 0x00d1e421
00d1e416  488b10                  MOV RDX,qword ptr [RAX]
00d1e419  e8825875ff              CALL 0x00473ca0
00d1e41e  498913                  MOV qword ptr [R11],RDX
00d1e421  488d154cef3d00          LEA RDX,[0x10fd374]
00d1e428  488910                  MOV qword ptr [RAX],RDX
00d1e42b  488d052ede2600          LEA RAX,[0xf8c260]
00d1e432  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e437  488d0d4a033e00          LEA RCX,[0x10fe788]
00d1e43e  bf10000000              MOV EDI,0x10
00d1e443  e8189a6fff              CALL 0x00417e60
00d1e448  48c7400812000000        MOV qword ptr [RAX + 0x8],0x12
00d1e450  833d89b1570100          CMP dword ptr [0x022995e0],0x0
00d1e457  740f                    JZ 0x00d1e468
00d1e459  488b10                  MOV RDX,qword ptr [RAX]
00d1e45c  0f1f4000                NOP dword ptr [RAX]
00d1e460  e83b5875ff              CALL 0x00473ca0
00d1e465  498913                  MOV qword ptr [R11],RDX
00d1e468  488d15d22b3e00          LEA RDX,[0x1101041]
00d1e46f  488910                  MOV qword ptr [RAX],RDX
00d1e472  488d05e7dd2600          LEA RAX,[0xf8c260]
00d1e479  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e47e  488d0d7d803e00          LEA RCX,[0x1106502]
00d1e485  bf16000000              MOV EDI,0x16
00d1e48a  e8d1996fff              CALL 0x00417e60
00d1e48f  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d1e497  833d42b1570100          CMP dword ptr [0x022995e0],0x0
00d1e49e  6690                    NOP
00d1e4a0  740b                    JZ 0x00d1e4ad
00d1e4a2  488b08                  MOV RCX,qword ptr [RAX]
00d1e4a5  e8f65775ff              CALL 0x00473ca0
00d1e4aa  49890b                  MOV qword ptr [R11],RCX
00d1e4ad  488d0dbc173e00          LEA RCX,[0x10ffc70]
00d1e4b4  488908                  MOV qword ptr [RAX],RCX
00d1e4b7  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d1e4bf  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d1e4c7  e8f48fffff              CALL 0x00d174c0
00d1e4cc  84c0                    TEST AL,AL
00d1e4ce  753d                    JNZ 0x00d1e50d
00d1e4d0  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d1e4d8  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00d1e4df  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d1e4e7  ffd2                    CALL RDX
00d1e4e9  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d1e4ed  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d1e4f1  488b7940                MOV RDI,qword ptr [RCX + 0x40]
00d1e4f5  488d0564dd2600          LEA RAX,[0xf8c260]
00d1e4fc  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d1e501  4889d1                  MOV RCX,RDX
00d1e504  e877956fff              CALL 0x00417a80
00d1e509  84db                    TEST BL,BL
00d1e50b  750a                    JNZ 0x00d1e517
00d1e50d  31c0                    XOR EAX,EAX
00d1e50f  31db                    XOR EBX,EBX
00d1e511  4883c470                ADD RSP,0x70
00d1e515  5d                      POP RBP
00d1e516  c3                      RET
00d1e517  488b08                  MOV RCX,qword ptr [RAX]
00d1e51a  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00d1e51f  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d1e523  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d1e528  4889c8                  MOV RAX,RCX
00d1e52b  e8f0176fff              CALL 0x0040fd20
00d1e530  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d1e538  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00d1e53f  488d1d07dd3d00          LEA RBX,[0x10fc24d]
00d1e546  488d3d73bf2100          LEA RDI,[0xf3a4c0]
00d1e54d  4889c6                  MOV RSI,RAX
00d1e550  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d1e558  4889ca                  MOV RDX,RCX
00d1e55b  b90e000000              MOV ECX,0xe
00d1e560  ffd2                    CALL RDX
00d1e562  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d1e567  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d1e56c  4883c470                ADD RSP,0x70
00d1e570  5d                      POP RBP
00d1e571  c3                      RET
00d1e572  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1e577  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1e57c  0f1f4000                NOP dword ptr [RAX]
00d1e580  e85b3875ff              CALL 0x00471de0
00d1e585  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1e58a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1e58f  e9acf8ffff              JMP 0x00d1de40
