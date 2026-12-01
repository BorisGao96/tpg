// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.map.init.0
// function_id: FUNC-0xd45ae0
// entry: 0xd45ae0  body_end(excl): 0xd460d4
// instructions: 303

00d45ae0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d45ae4  0f86e1050000            JBE 0x00d460cb
00d45aea  55                      PUSH RBP
00d45aeb  4889e5                  MOV RBP,RSP
00d45aee  4883ec28                SUB RSP,0x28
00d45af2  488d0567672400          LEA RAX,[0xf8c260]
00d45af9  bb15000000              MOV EBX,0x15
00d45afe  31c9                    XOR ECX,ECX
00d45b00  e85bd36cff              CALL 0x00412e60
00d45b05  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d45b0a  4889c3                  MOV RBX,RAX
00d45b0d  488d0d9dcc3b00          LEA RCX,[0x11027b1]
00d45b14  bf13000000              MOV EDI,0x13
00d45b19  488d0540672400          LEA RAX,[0xf8c260]
00d45b20  e83b236dff              CALL 0x00417e60
00d45b25  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d45b2d  833dac3a550100          CMP dword ptr [0x022995e0],0x0
00d45b34  740b                    JZ 0x00d45b41
00d45b36  488b10                  MOV RDX,qword ptr [RAX]
00d45b39  e862e172ff              CALL 0x00473ca0
00d45b3e  498913                  MOV qword ptr [R11],RDX
00d45b41  488d1507003b00          LEA RDX,[0x10f5b4f]
00d45b48  488910                  MOV qword ptr [RAX],RDX
00d45b4b  488d050e672400          LEA RAX,[0xf8c260]
00d45b52  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45b57  488d0dbfb43b00          LEA RCX,[0x110101d]
00d45b5e  bf12000000              MOV EDI,0x12
00d45b63  e8f8226dff              CALL 0x00417e60
00d45b68  48c7400807000000        MOV qword ptr [RAX + 0x8],0x7
00d45b70  833d693a550100          CMP dword ptr [0x022995e0],0x0
00d45b77  740f                    JZ 0x00d45b88
00d45b79  488b10                  MOV RDX,qword ptr [RAX]
00d45b7c  0f1f4000                NOP dword ptr [RAX]
00d45b80  e81be172ff              CALL 0x00473ca0
00d45b85  498913                  MOV qword ptr [R11],RDX
00d45b88  488d15bee63a00          LEA RDX,[0x10f424d]
00d45b8f  488910                  MOV qword ptr [RAX],RDX
00d45b92  488d05c7662400          LEA RAX,[0xf8c260]
00d45b99  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45b9e  488d0d2c1f3c00          LEA RCX,[0x1107ad1]
00d45ba5  bf17000000              MOV EDI,0x17
00d45baa  e8b1226dff              CALL 0x00417e60
00d45baf  48c740080b000000        MOV qword ptr [RAX + 0x8],0xb
00d45bb7  833d223a550100          CMP dword ptr [0x022995e0],0x0
00d45bbe  6690                    NOP
00d45bc0  740b                    JZ 0x00d45bcd
00d45bc2  488b10                  MOV RDX,qword ptr [RAX]
00d45bc5  e8d6e072ff              CALL 0x00473ca0
00d45bca  498913                  MOV qword ptr [R11],RDX
00d45bcd  488d1546373b00          LEA RDX,[0x10f931a]
00d45bd4  488910                  MOV qword ptr [RAX],RDX
00d45bd7  488d0582662400          LEA RAX,[0xf8c260]
00d45bde  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45be3  488d0d75a03b00          LEA RCX,[0x10ffc5f]
00d45bea  bf11000000              MOV EDI,0x11
00d45bef  e86c226dff              CALL 0x00417e60
00d45bf4  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00d45bfc  833ddd39550100          CMP dword ptr [0x022995e0],0x0
00d45c03  740b                    JZ 0x00d45c10
00d45c05  488b10                  MOV RDX,qword ptr [RAX]
00d45c08  e893e072ff              CALL 0x00473ca0
00d45c0d  498913                  MOV qword ptr [R11],RDX
00d45c10  488d1563cd3a00          LEA RDX,[0x10f297a]
00d45c17  488910                  MOV qword ptr [RAX],RDX
00d45c1a  488d053f662400          LEA RAX,[0xf8c260]
00d45c21  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45c26  488d0dbb1e3c00          LEA RCX,[0x1107ae8]
00d45c2d  bf17000000              MOV EDI,0x17
00d45c32  e829226dff              CALL 0x00417e60
00d45c37  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d45c3f  833d9a39550100          CMP dword ptr [0x022995e0],0x0
00d45c46  740b                    JZ 0x00d45c53
00d45c48  488b10                  MOV RDX,qword ptr [RAX]
00d45c4b  e850e072ff              CALL 0x00473ca0
00d45c50  498913                  MOV qword ptr [R11],RDX
00d45c53  488d150e263b00          LEA RDX,[0x10f8268]
00d45c5a  488910                  MOV qword ptr [RAX],RDX
00d45c5d  488d05fc652400          LEA RAX,[0xf8c260]
00d45c64  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45c69  488d0dda473c00          LEA RCX,[0x110a44a]
00d45c70  bf19000000              MOV EDI,0x19
00d45c75  e8e6216dff              CALL 0x00417e60
00d45c7a  48c740080d000000        MOV qword ptr [RAX + 0x8],0xd
00d45c82  833d5739550100          CMP dword ptr [0x022995e0],0x0
00d45c89  740b                    JZ 0x00d45c96
00d45c8b  488b10                  MOV RDX,qword ptr [RAX]
00d45c8e  e80de072ff              CALL 0x00473ca0
00d45c93  498913                  MOV qword ptr [R11],RDX
00d45c96  488d154d573b00          LEA RDX,[0x10fb3ea]
00d45c9d  488910                  MOV qword ptr [RAX],RDX
00d45ca0  488d05b9652400          LEA RAX,[0xf8c260]
00d45ca7  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45cac  488d0d44573b00          LEA RCX,[0x10fb3f7]
00d45cb3  bf0d000000              MOV EDI,0xd
00d45cb8  e8a3216dff              CALL 0x00417e60
00d45cbd  48c7400802000000        MOV qword ptr [RAX + 0x8],0x2
00d45cc5  833d1439550100          CMP dword ptr [0x022995e0],0x0
00d45ccc  740b                    JZ 0x00d45cd9
00d45cce  488b10                  MOV RDX,qword ptr [RAX]
00d45cd1  e8cadf72ff              CALL 0x00473ca0
00d45cd6  498913                  MOV qword ptr [R11],RDX
00d45cd9  488d1586343a00          LEA RDX,[0x10e9166]
00d45ce0  488910                  MOV qword ptr [RAX],RDX
00d45ce3  488d0576652400          LEA RAX,[0xf8c260]
00d45cea  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45cef  488d0de28a3b00          LEA RCX,[0x10fe7d8]
00d45cf6  bf10000000              MOV EDI,0x10
00d45cfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d45d00  e85b216dff              CALL 0x00417e60
00d45d05  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00d45d0d  833dcc38550100          CMP dword ptr [0x022995e0],0x0
00d45d14  740b                    JZ 0x00d45d21
00d45d16  488b10                  MOV RDX,qword ptr [RAX]
00d45d19  e882df72ff              CALL 0x00473ca0
00d45d1e  498913                  MOV qword ptr [R11],RDX
00d45d21  488d159b953a00          LEA RDX,[0x10ef2c3]
00d45d28  488910                  MOV qword ptr [RAX],RDX
00d45d2b  488d052e652400          LEA RAX,[0xf8c260]
00d45d32  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45d37  488d0d47e33c00          LEA RCX,[0x1114085]
00d45d3e  bf20000000              MOV EDI,0x20
00d45d43  e818216dff              CALL 0x00417e60
00d45d48  48c740080e000000        MOV qword ptr [RAX + 0x8],0xe
00d45d50  833d8938550100          CMP dword ptr [0x022995e0],0x0
00d45d57  740f                    JZ 0x00d45d68
00d45d59  488b10                  MOV RDX,qword ptr [RAX]
00d45d5c  0f1f4000                NOP dword ptr [RAX]
00d45d60  e83bdf72ff              CALL 0x00473ca0
00d45d65  498913                  MOV qword ptr [R11],RDX
00d45d68  488d15ec643b00          LEA RDX,[0x10fc25b]
00d45d6f  488910                  MOV qword ptr [RAX],RDX
00d45d72  488d05e7642400          LEA RAX,[0xf8c260]
00d45d79  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45d7e  488d0d2a8a3c00          LEA RCX,[0x110e7af]
00d45d85  bf1c000000              MOV EDI,0x1c
00d45d8a  e8d1206dff              CALL 0x00417e60
00d45d8f  48c740080e000000        MOV qword ptr [RAX + 0x8],0xe
00d45d97  833d4238550100          CMP dword ptr [0x022995e0],0x0
00d45d9e  6690                    NOP
00d45da0  740b                    JZ 0x00d45dad
00d45da2  488b10                  MOV RDX,qword ptr [RAX]
00d45da5  e8f6de72ff              CALL 0x00473ca0
00d45daa  498913                  MOV qword ptr [R11],RDX
00d45dad  488d15a7643b00          LEA RDX,[0x10fc25b]
00d45db4  488910                  MOV qword ptr [RAX],RDX
00d45db7  488d05a2642400          LEA RAX,[0xf8c260]
00d45dbe  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45dc3  488d0dd2313c00          LEA RCX,[0x1108f9c]
00d45dca  bf18000000              MOV EDI,0x18
00d45dcf  e88c206dff              CALL 0x00417e60
00d45dd4  48c740080e000000        MOV qword ptr [RAX + 0x8],0xe
00d45ddc  833dfd37550100          CMP dword ptr [0x022995e0],0x0
00d45de3  740b                    JZ 0x00d45df0
00d45de5  488b10                  MOV RDX,qword ptr [RAX]
00d45de8  e8b3de72ff              CALL 0x00473ca0
00d45ded  498913                  MOV qword ptr [R11],RDX
00d45df0  488d1564643b00          LEA RDX,[0x10fc25b]
00d45df7  488910                  MOV qword ptr [RAX],RDX
00d45dfa  488d055f642400          LEA RAX,[0xf8c260]
00d45e01  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45e06  488d0ddb893b00          LEA RCX,[0x10fe7e8]
00d45e0d  bf10000000              MOV EDI,0x10
00d45e12  e849206dff              CALL 0x00417e60
00d45e17  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00d45e1f  833dba37550100          CMP dword ptr [0x022995e0],0x0
00d45e26  740b                    JZ 0x00d45e33
00d45e28  488b10                  MOV RDX,qword ptr [RAX]
00d45e2b  e870de72ff              CALL 0x00473ca0
00d45e30  498913                  MOV qword ptr [R11],RDX
00d45e33  488d158e943a00          LEA RDX,[0x10ef2c8]
00d45e3a  488910                  MOV qword ptr [RAX],RDX
00d45e3d  488d051c642400          LEA RAX,[0xf8c260]
00d45e44  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45e49  488d0d64313c00          LEA RCX,[0x1108fb4]
00d45e50  bf18000000              MOV EDI,0x18
00d45e55  e806206dff              CALL 0x00417e60
00d45e5a  48c740080c000000        MOV qword ptr [RAX + 0x8],0xc
00d45e62  833d7737550100          CMP dword ptr [0x022995e0],0x0
00d45e69  740b                    JZ 0x00d45e76
00d45e6b  488b10                  MOV RDX,qword ptr [RAX]
00d45e6e  e82dde72ff              CALL 0x00473ca0
00d45e73  498913                  MOV qword ptr [R11],RDX
00d45e76  488d1530453b00          LEA RDX,[0x10fa3ad]
00d45e7d  488910                  MOV qword ptr [RAX],RDX
00d45e80  488d05d9632400          LEA RAX,[0xf8c260]
00d45e87  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45e8c  488d0d31c93b00          LEA RCX,[0x11027c4]
00d45e93  bf13000000              MOV EDI,0x13
00d45e98  e8c31f6dff              CALL 0x00417e60
00d45e9d  48c7400807000000        MOV qword ptr [RAX + 0x8],0x7
00d45ea5  833d3437550100          CMP dword ptr [0x022995e0],0x0
00d45eac  740b                    JZ 0x00d45eb9
00d45eae  488b10                  MOV RDX,qword ptr [RAX]
00d45eb1  e8eadd72ff              CALL 0x00473ca0
00d45eb6  498913                  MOV qword ptr [R11],RDX
00d45eb9  488d1594e33a00          LEA RDX,[0x10f4254]
00d45ec0  488910                  MOV qword ptr [RAX],RDX
00d45ec3  488d0596632400          LEA RAX,[0xf8c260]
00d45eca  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45ecf  488d0d01c93b00          LEA RCX,[0x11027d7]
00d45ed6  bf13000000              MOV EDI,0x13
00d45edb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d45ee0  e87b1f6dff              CALL 0x00417e60
00d45ee5  48c7400807000000        MOV qword ptr [RAX + 0x8],0x7
00d45eed  833dec36550100          CMP dword ptr [0x022995e0],0x0
00d45ef4  740b                    JZ 0x00d45f01
00d45ef6  488b10                  MOV RDX,qword ptr [RAX]
00d45ef9  e8a2dd72ff              CALL 0x00473ca0
00d45efe  498913                  MOV qword ptr [R11],RDX
00d45f01  488d1553e33a00          LEA RDX,[0x10f425b]
00d45f08  488910                  MOV qword ptr [RAX],RDX
00d45f0b  488d054e632400          LEA RAX,[0xf8c260]
00d45f12  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45f17  488d0dce053c00          LEA RCX,[0x11064ec]
00d45f1e  bf16000000              MOV EDI,0x16
00d45f23  e8381f6dff              CALL 0x00417e60
00d45f28  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d45f30  833da936550100          CMP dword ptr [0x022995e0],0x0
00d45f37  740f                    JZ 0x00d45f48
00d45f39  488b10                  MOV RDX,qword ptr [RAX]
00d45f3c  0f1f4000                NOP dword ptr [RAX]
00d45f40  e85bdd72ff              CALL 0x00473ca0
00d45f45  498913                  MOV qword ptr [R11],RDX
00d45f48  488d1523233b00          LEA RDX,[0x10f8272]
00d45f4f  488910                  MOV qword ptr [RAX],RDX
00d45f52  488d0507632400          LEA RAX,[0xf8c260]
00d45f59  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45f5e  488d0d8bdd3b00          LEA RCX,[0x1103cf0]
00d45f65  bf14000000              MOV EDI,0x14
00d45f6a  e8f11e6dff              CALL 0x00417e60
00d45f6f  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d45f77  833d6236550100          CMP dword ptr [0x022995e0],0x0
00d45f7e  6690                    NOP
00d45f80  740b                    JZ 0x00d45f8d
00d45f82  488b10                  MOV RDX,qword ptr [RAX]
00d45f85  e816dd72ff              CALL 0x00473ca0
00d45f8a  498913                  MOV qword ptr [R11],RDX
00d45f8d  488d15c3fb3a00          LEA RDX,[0x10f5b57]
00d45f94  488910                  MOV qword ptr [RAX],RDX
00d45f97  488d05c2622400          LEA RAX,[0xf8c260]
00d45f9e  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45fa3  488d0d4e883b00          LEA RCX,[0x10fe7f8]
00d45faa  bf10000000              MOV EDI,0x10
00d45faf  e8ac1e6dff              CALL 0x00417e60
00d45fb4  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00d45fbc  833d1d36550100          CMP dword ptr [0x022995e0],0x0
00d45fc3  740b                    JZ 0x00d45fd0
00d45fc5  488b10                  MOV RDX,qword ptr [RAX]
00d45fc8  e8d3dc72ff              CALL 0x00473ca0
00d45fcd  498913                  MOV qword ptr [R11],RDX
00d45fd0  488d15f6923a00          LEA RDX,[0x10ef2cd]
00d45fd7  488910                  MOV qword ptr [RAX],RDX
00d45fda  488d057f622400          LEA RAX,[0xf8c260]
00d45fe1  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d45fe6  488d0d7c623b00          LEA RCX,[0x10fc269]
00d45fed  bf0e000000              MOV EDI,0xe
00d45ff2  e8691e6dff              CALL 0x00417e60
00d45ff7  48c7400803000000        MOV qword ptr [RAX + 0x8],0x3
00d45fff  833dda35550100          CMP dword ptr [0x022995e0],0x0
00d46006  740b                    JZ 0x00d46013
00d46008  488b10                  MOV RDX,qword ptr [RAX]
00d4600b  e890dc72ff              CALL 0x00473ca0
00d46010  498913                  MOV qword ptr [R11],RDX
00d46013  488d15a03a3a00          LEA RDX,[0x10e9aba]
00d4601a  488910                  MOV qword ptr [RAX],RDX
00d4601d  488d053c622400          LEA RAX,[0xf8c260]
00d46024  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d46029  488d0dd4dc3b00          LEA RCX,[0x1103d04]
00d46030  bf14000000              MOV EDI,0x14
00d46035  e8261e6dff              CALL 0x00417e60
00d4603a  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00d46042  833d9735550100          CMP dword ptr [0x022995e0],0x0
00d46049  740b                    JZ 0x00d46056
00d4604b  488b10                  MOV RDX,qword ptr [RAX]
00d4604e  e84ddc72ff              CALL 0x00473ca0
00d46053  498913                  MOV qword ptr [R11],RDX
00d46056  488d1502fb3a00          LEA RDX,[0x10f5b5f]
00d4605d  488910                  MOV qword ptr [RAX],RDX
00d46060  488d05f9612400          LEA RAX,[0xf8c260]
00d46067  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d4606c  488d0d8f043c00          LEA RCX,[0x1106502]
00d46073  bf16000000              MOV EDI,0x16
00d46078  e8e31d6dff              CALL 0x00417e60
00d4607d  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d46085  833d5435550100          CMP dword ptr [0x022995e0],0x0
00d4608c  7507                    JNZ 0x00d46095
00d4608e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d46093  eb1f                    JMP 0x00d460b4
00d46095  488b08                  MOV RCX,qword ptr [RAX]
00d46098  e843dc72ff              CALL 0x00473ce0
00d4609d  49890b                  MOV qword ptr [R11],RCX
00d460a0  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d460a5  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d460a9  488b15f8c25101          MOV RDX,qword ptr [0x022623a8]
00d460b0  49895310                MOV qword ptr [R11 + 0x10],RDX
00d460b4  488d15c1213b00          LEA RDX,[0x10f827c]
00d460bb  488910                  MOV qword ptr [RAX],RDX
00d460be  48890de3c25101          MOV qword ptr [0x022623a8],RCX
00d460c5  4883c428                ADD RSP,0x28
00d460c9  5d                      POP RBP
00d460ca  c3                      RET
00d460cb  e810bd72ff              CALL 0x00471de0
00d460d0  e90bfaffff              JMP 0x00d45ae0
