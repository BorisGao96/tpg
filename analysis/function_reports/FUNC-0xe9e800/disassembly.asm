// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).Whitelist.func1
// function_id: FUNC-0xe9e800
// entry: 0xe9e800  body_end(excl): 0xe9f794
// instructions: 669

00e9e800  4c8da42468fcffff        LEA R12,[RSP + -0x398]
00e9e808  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9e80c  0f86650f0000            JBE 0x00e9f777
00e9e812  55                      PUSH RBP
00e9e813  4889e5                  MOV RBP,RSP
00e9e816  4881ec10040000          SUB RSP,0x410
00e9e81d  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e9e825  48899c2428040000        MOV qword ptr [RSP + 0x428],RBX
00e9e82d  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e9e831  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e9e839  e8a2c3e7ff              CALL 0x00d1abe0
00e9e83e  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e9e846  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e9e84e  e8ad9a63ff              CALL 0x004d8300
00e9e853  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e9e85b  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e9e863  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e9e86b  440f11bc2488030000      MOVUPS xmmword ptr [RSP + 0x388],XMM15
00e9e874  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e9e87c  0f1f4000                NOP dword ptr [RAX]
00e9e880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e88a  e8f35a5dff              CALL 0x00474382
00e9e88f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e893  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e9e89b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e9e89f  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e9e8a3  488b7618                MOV RSI,qword ptr [RSI + 0x18]
00e9e8a7  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00e9e8af  4889d0                  MOV RAX,RDX
00e9e8b2  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00e9e8ba  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e9e8c2  4989f3                  MOV R11,RSI
00e9e8c5  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00e9e8cd  41ffd3                  CALL R11
00e9e8d0  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9e8d8  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e9e8e0  488b1424                MOV RDX,qword ptr [RSP]
00e9e8e4  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e9e8ec  488dbc2490030000        LEA RDI,[RSP + 0x390]
00e9e8f4  488d742408              LEA RSI,[RSP + 0x8]
00e9e8f9  0f1f8000000000          NOP dword ptr [RAX]
00e9e900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e90a  e8c15d5dff              CALL 0x004746d0
00e9e90f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e913  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e9e91b  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e9e923  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e9e92b  488db42490030000        LEA RSI,[RSP + 0x390]
00e9e933  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9e93c  0f1f4000                NOP dword ptr [RAX]
00e9e940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9e945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9e94a  e8815d5dff              CALL 0x004746d0
00e9e94f  488b6d00                MOV RBP,qword ptr [RBP]
00e9e953  e8a89963ff              CALL 0x004d8300
00e9e958  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00e9e960  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e9e968  4c8b8424d8010000        MOV R8,qword ptr [RSP + 0x1d8]
00e9e970  e8cb9263ff              CALL 0x004d7c40
00e9e975  4889c1                  MOV RCX,RAX
00e9e978  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e9e982  48f7e9                  IMUL RCX
00e9e985  48c1fa12                SAR RDX,0x12
00e9e989  48c1f93f                SAR RCX,0x3f
00e9e98d  4829ca                  SUB RDX,RCX
00e9e990  4889d0                  MOV RAX,RDX
00e9e993  e8081357ff              CALL 0x0040fca0
00e9e998  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9e9a0  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9e9a7  488d1d4dd42500          LEA RBX,[0x10fbdfb]
00e9e9ae  488d3d4bbd0900          LEA RDI,[0xf3a700]
00e9e9b5  4889c6                  MOV RSI,RAX
00e9e9b8  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9e9c0  b90e000000              MOV ECX,0xe
00e9e9c5  ffd2                    CALL RDX
00e9e9c7  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e9e9cf  4885c9                  TEST RCX,RCX
00e9e9d2  0f85470b0000            JNZ 0x00e9f51f
00e9e9d8  4883bc240003000000      CMP qword ptr [RSP + 0x300],0x0
00e9e9e1  0f84a40a0000            JZ 0x00e9f48b
00e9e9e7  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9e9ef  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9e9f7  e864cfe7ff              CALL 0x00d1b960
00e9e9fc  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e9ea04  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9ea0c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e9ea13  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9ea1b  ffd2                    CALL RDX
00e9ea1d  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e9ea21  488d1dbbe32500          LEA RBX,[0x10fcde3]
00e9ea28  b90f000000              MOV ECX,0xf
00e9ea2d  e88e018aff              CALL 0x0073ebc0
00e9ea32  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9ea3a  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e9ea42  440f11bc24d0020000      MOVUPS xmmword ptr [RSP + 0x2d0],XMM15
00e9ea4b  440f11bc24e0020000      MOVUPS xmmword ptr [RSP + 0x2e0],XMM15
00e9ea54  440f11bc24f0020000      MOVUPS xmmword ptr [RSP + 0x2f0],XMM15
00e9ea5d  488d0d5cba0900          LEA RCX,[0xf3a4c0]
00e9ea64  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e9ea6c  488d15dd31c500          LEA RDX,[0x1af1c50]
00e9ea73  48899424d8020000        MOV qword ptr [RSP + 0x2d8],RDX
00e9ea7b  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e9ea83  4889d0                  MOV RAX,RDX
00e9ea86  e8151257ff              CALL 0x0040fca0
00e9ea8b  488d0daebb0900          LEA RCX,[0xf3a640]
00e9ea92  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e9ea9a  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e9eaa2  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e9eaaa  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9eab2  e8691257ff              CALL 0x0040fd20
00e9eab7  488d0d02ba0900          LEA RCX,[0xf3a4c0]
00e9eabe  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e9eac6  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e9eace  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9ead3  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9eadc  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e9eae4  31db                    XOR EBX,EBX
00e9eae6  31ff                    XOR EDI,EDI
00e9eae8  488db424d0020000        LEA RSI,[RSP + 0x2d0]
00e9eaf0  41b803000000            MOV R8D,0x3
00e9eaf6  4d89c1                  MOV R9,R8
00e9eaf9  31c9                    XOR ECX,ECX
00e9eafb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9eb00  e8bb6dc3ff              CALL 0x00ad58c0
00e9eb05  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e9eb0d  4881f995750000          CMP RCX,0x7595
00e9eb14  0f841c070000            JZ 0x00e9f236
00e9eb1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e9eb20  4881f997750000          CMP RCX,0x7597
00e9eb27  0f84b4040000            JZ 0x00e9efe1
00e9eb2d  4881f998750000          CMP RCX,0x7598
00e9eb34  0f8551020000            JNZ 0x00e9ed8b
00e9eb3a  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9eb42  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9eb49  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9eb51  ffd2                    CALL RDX
00e9eb53  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9eb57  4889d8                  MOV RAX,RBX
00e9eb5a  ffd1                    CALL RCX
00e9eb5c  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e9eb64  90                      NOP
00e9eb65  bb0c000000              MOV EBX,0xc
00e9eb6a  488d052cb02500          LEA RAX,[0x10f9b9d]
00e9eb71  e88a278aff              CALL 0x00741300
00e9eb76  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e9eb7e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e9eb86  488d0573ec0a00          LEA RAX,[0xf4d800]
00e9eb8d  e8ee3757ff              CALL 0x00412380
00e9eb92  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e9eb9a  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9eba2  488d0d65372700          LEA RCX,[0x111230e]
00e9eba9  488908                  MOV qword ptr [RAX],RCX
00e9ebac  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e9ebb4  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e9ebbc  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00e9ebc4  488d05959d1900          LEA RAX,[0x1038960]
00e9ebcb  e8909257ff              CALL 0x00417e60
00e9ebd0  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9ebd8  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9ebe0  833df9a93f0100          CMP dword ptr [0x022995e0],0x0
00e9ebe7  750a                    JNZ 0x00e9ebf3
00e9ebe9  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e9ebf1  eb17                    JMP 0x00e9ec0a
00e9ebf3  e8c8505dff              CALL 0x00473cc0
00e9ebf8  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e9ec00  49890b                  MOV qword ptr [R11],RCX
00e9ec03  488b10                  MOV RDX,qword ptr [RAX]
00e9ec06  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9ec0a  488908                  MOV qword ptr [RAX],RCX
00e9ec0d  b8ec030000              MOV EAX,0x3ec
00e9ec12  bb0a000000              MOV EBX,0xa
00e9ec17  e844e55eff              CALL 0x0048d160
00e9ec1c  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e9ec24  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e9ec2c  488b0d65373c01          MOV RCX,qword ptr [0x02262398]
00e9ec33  488d0586060f00          LEA RAX,[0xf8f2c0]
00e9ec3a  4889cb                  MOV RBX,RCX
00e9ec3d  b9ec030000              MOV ECX,0x3ec
00e9ec42  e8f97857ff              CALL 0x00416540
00e9ec47  488b08                  MOV RCX,qword ptr [RAX]
00e9ec4a  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9ec4e  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e9ec57  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e9ec60  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00e9ec68  4889b42450020000        MOV qword ptr [RSP + 0x250],RSI
00e9ec70  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e9ec78  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e9ec80  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e9ec88  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e9ec90  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9ec98  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9eca0  e8bbcce7ff              CALL 0x00d1b960
00e9eca5  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e9ecad  488bb42450020000        MOV RSI,qword ptr [RSP + 0x250]
00e9ecb5  4c8b842458020000        MOV R8,qword ptr [RSP + 0x258]
00e9ecbd  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00e9ecc5  4c8b942468020000        MOV R10,qword ptr [RSP + 0x268]
00e9eccd  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9ecd5  b991010000              MOV ECX,0x191
00e9ecda  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9ece2  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9ecea  e8b1a5fbff              CALL 0x00e592a0
00e9ecef  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00e9ecf8  e8231057ff              CALL 0x0040fd20
00e9ecfd  488d0dbcb70900          LEA RCX,[0xf3a4c0]
00e9ed04  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e9ed0c  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e9ed14  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9ed19  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9ed22  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9ed2a  31db                    XOR EBX,EBX
00e9ed2c  31c9                    XOR ECX,ECX
00e9ed2e  31ff                    XOR EDI,EDI
00e9ed30  488db424f0010000        LEA RSI,[RSP + 0x1f0]
00e9ed38  41b801000000            MOV R8D,0x1
00e9ed3e  4d89c1                  MOV R9,R8
00e9ed41  e87a6bc3ff              CALL 0x00ad58c0
00e9ed46  488d0553881200          LEA RAX,[0xfc75a0]
00e9ed4d  488d9c2450020000        LEA RBX,[RSP + 0x250]
00e9ed55  e8660d57ff              CALL 0x0040fac0
00e9ed5a  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9ed62  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9ed66  bb91010000              MOV EBX,0x191
00e9ed6b  4889c7                  MOV RDI,RAX
00e9ed6e  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9ed76  4889ca                  MOV RDX,RCX
00e9ed79  488d0d20881200          LEA RCX,[0xfc75a0]
00e9ed80  ffd2                    CALL RDX
00e9ed82  4881c410040000          ADD RSP,0x410
00e9ed89  5d                      POP RBP
00e9ed8a  c3                      RET
00e9ed8b  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9ed93  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9ed9a  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9eda2  ffd2                    CALL RDX
00e9eda4  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9eda8  4889d8                  MOV RAX,RBX
00e9edab  ffd1                    CALL RCX
00e9edad  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e9edb5  90                      NOP
00e9edb6  bb0c000000              MOV EBX,0xc
00e9edbb  488d05dbad2500          LEA RAX,[0x10f9b9d]
00e9edc2  e839258aff              CALL 0x00741300
00e9edc7  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e9edcf  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e9edd7  488d0522ea0a00          LEA RAX,[0xf4d800]
00e9edde  6690                    NOP
00e9ede0  e89b3557ff              CALL 0x00412380
00e9ede5  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e9eded  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9edf5  488d0d12352700          LEA RCX,[0x111230e]
00e9edfc  488908                  MOV qword ptr [RAX],RCX
00e9edff  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e9ee07  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e9ee0f  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00e9ee17  488d05429b1900          LEA RAX,[0x1038960]
00e9ee1e  6690                    NOP
00e9ee20  e83b9057ff              CALL 0x00417e60
00e9ee25  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9ee2d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9ee35  833da4a73f0100          CMP dword ptr [0x022995e0],0x0
00e9ee3c  750a                    JNZ 0x00e9ee48
00e9ee3e  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e9ee46  eb17                    JMP 0x00e9ee5f
00e9ee48  e8734e5dff              CALL 0x00473cc0
00e9ee4d  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e9ee55  49890b                  MOV qword ptr [R11],RCX
00e9ee58  488b10                  MOV RDX,qword ptr [RAX]
00e9ee5b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9ee5f  488908                  MOV qword ptr [RAX],RCX
00e9ee62  b8ea030000              MOV EAX,0x3ea
00e9ee67  bb0a000000              MOV EBX,0xa
00e9ee6c  e8efe25eff              CALL 0x0048d160
00e9ee71  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e9ee79  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e9ee81  488b0d10353c01          MOV RCX,qword ptr [0x02262398]
00e9ee88  488d0531040f00          LEA RAX,[0xf8f2c0]
00e9ee8f  4889cb                  MOV RBX,RCX
00e9ee92  b9ea030000              MOV ECX,0x3ea
00e9ee97  e8a47657ff              CALL 0x00416540
00e9ee9c  488b08                  MOV RCX,qword ptr [RAX]
00e9ee9f  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9eea3  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e9eeac  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e9eeb5  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e9eebd  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00e9eec5  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00e9eecd  4889b42438020000        MOV qword ptr [RSP + 0x238],RSI
00e9eed5  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e9eedd  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e9eee5  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9eeed  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9eef5  e866cae7ff              CALL 0x00d1b960
00e9eefa  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e9ef02  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e9ef0a  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e9ef12  4c8b8c2440020000        MOV R9,qword ptr [RSP + 0x240]
00e9ef1a  4c8b942448020000        MOV R10,qword ptr [RSP + 0x248]
00e9ef22  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9ef2a  b991010000              MOV ECX,0x191
00e9ef2f  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9ef37  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9ef3f  90                      NOP
00e9ef40  e85ba3fbff              CALL 0x00e592a0
00e9ef45  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e9ef4e  e8cd0d57ff              CALL 0x0040fd20
00e9ef53  488d0d66b50900          LEA RCX,[0xf3a4c0]
00e9ef5a  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e9ef62  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e9ef6a  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9ef6f  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9ef78  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e9ef80  31db                    XOR EBX,EBX
00e9ef82  31c9                    XOR ECX,ECX
00e9ef84  31ff                    XOR EDI,EDI
00e9ef86  488db424e0010000        LEA RSI,[RSP + 0x1e0]
00e9ef8e  41b801000000            MOV R8D,0x1
00e9ef94  4d89c1                  MOV R9,R8
00e9ef97  e82469c3ff              CALL 0x00ad58c0
00e9ef9c  488d05fd851200          LEA RAX,[0xfc75a0]
00e9efa3  488d9c2430020000        LEA RBX,[RSP + 0x230]
00e9efab  e8100b57ff              CALL 0x0040fac0
00e9efb0  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9efb8  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9efbc  bb91010000              MOV EBX,0x191
00e9efc1  4889c7                  MOV RDI,RAX
00e9efc4  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9efcc  4889ca                  MOV RDX,RCX
00e9efcf  488d0dca851200          LEA RCX,[0xfc75a0]
00e9efd6  ffd2                    CALL RDX
00e9efd8  4881c410040000          ADD RSP,0x410
00e9efdf  5d                      POP RBP
00e9efe0  c3                      RET
00e9efe1  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9efe9  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9eff0  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9eff8  ffd2                    CALL RDX
00e9effa  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9effe  4889d8                  MOV RAX,RBX
00e9f001  ffd1                    CALL RCX
00e9f003  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e9f00b  90                      NOP
00e9f00c  bb0c000000              MOV EBX,0xc
00e9f011  488d0585ab2500          LEA RAX,[0x10f9b9d]
00e9f018  e8e3228aff              CALL 0x00741300
00e9f01d  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e9f025  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e9f02d  488d05cce70a00          LEA RAX,[0xf4d800]
00e9f034  e8473357ff              CALL 0x00412380
00e9f039  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e9f041  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9f049  488d0dbe322700          LEA RCX,[0x111230e]
00e9f050  488908                  MOV qword ptr [RAX],RCX
00e9f053  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e9f05b  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e9f063  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00e9f06b  488d05ee981900          LEA RAX,[0x1038960]
00e9f072  e8e98d57ff              CALL 0x00417e60
00e9f077  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9f07f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9f087  833d52a53f0100          CMP dword ptr [0x022995e0],0x0
00e9f08e  750a                    JNZ 0x00e9f09a
00e9f090  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e9f098  eb17                    JMP 0x00e9f0b1
00e9f09a  e8214c5dff              CALL 0x00473cc0
00e9f09f  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e9f0a7  49890b                  MOV qword ptr [R11],RCX
00e9f0aa  488b10                  MOV RDX,qword ptr [RAX]
00e9f0ad  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9f0b1  488908                  MOV qword ptr [RAX],RCX
00e9f0b4  b8ee030000              MOV EAX,0x3ee
00e9f0b9  bb0a000000              MOV EBX,0xa
00e9f0be  6690                    NOP
00e9f0c0  e89be05eff              CALL 0x0048d160
00e9f0c5  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e9f0cd  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e9f0d5  488b0dbc323c01          MOV RCX,qword ptr [0x02262398]
00e9f0dc  488d05dd010f00          LEA RAX,[0xf8f2c0]
00e9f0e3  4889cb                  MOV RBX,RCX
00e9f0e6  b9ee030000              MOV ECX,0x3ee
00e9f0eb  e8507457ff              CALL 0x00416540
00e9f0f0  488b08                  MOV RCX,qword ptr [RAX]
00e9f0f3  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9f0f7  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e9f100  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00e9f109  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00e9f111  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e9f119  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e9f121  4889b42478020000        MOV qword ptr [RSP + 0x278],RSI
00e9f129  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e9f131  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e9f139  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f141  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f149  e812c8e7ff              CALL 0x00d1b960
00e9f14e  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e9f156  488bb42470020000        MOV RSI,qword ptr [RSP + 0x270]
00e9f15e  4c8b842478020000        MOV R8,qword ptr [RSP + 0x278]
00e9f166  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e9f16e  4c8b942488020000        MOV R10,qword ptr [RSP + 0x288]
00e9f176  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f17e  b991010000              MOV ECX,0x191
00e9f183  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9f18b  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f193  e808a1fbff              CALL 0x00e592a0
00e9f198  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00e9f1a1  e87a0b57ff              CALL 0x0040fd20
00e9f1a6  488d0d13b30900          LEA RCX,[0xf3a4c0]
00e9f1ad  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e9f1b5  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e9f1bd  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9f1c2  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9f1cb  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9f1d3  31db                    XOR EBX,EBX
00e9f1d5  31c9                    XOR ECX,ECX
00e9f1d7  31ff                    XOR EDI,EDI
00e9f1d9  488db42400020000        LEA RSI,[RSP + 0x200]
00e9f1e1  41b801000000            MOV R8D,0x1
00e9f1e7  4d89c1                  MOV R9,R8
00e9f1ea  e8d166c3ff              CALL 0x00ad58c0
00e9f1ef  488d05aa831200          LEA RAX,[0xfc75a0]
00e9f1f6  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e9f1fe  6690                    NOP
00e9f200  e8bb0857ff              CALL 0x0040fac0
00e9f205  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f20d  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9f211  bb91010000              MOV EBX,0x191
00e9f216  4889c7                  MOV RDI,RAX
00e9f219  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f221  4889ca                  MOV RDX,RCX
00e9f224  488d0d75831200          LEA RCX,[0xfc75a0]
00e9f22b  ffd2                    CALL RDX
00e9f22d  4881c410040000          ADD RSP,0x410
00e9f234  5d                      POP RBP
00e9f235  c3                      RET
00e9f236  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f23e  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9f245  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f24d  ffd2                    CALL RDX
00e9f24f  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9f253  4889d8                  MOV RAX,RBX
00e9f256  ffd1                    CALL RCX
00e9f258  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e9f260  90                      NOP
00e9f261  bb0c000000              MOV EBX,0xc
00e9f266  488d0530a92500          LEA RAX,[0x10f9b9d]
00e9f26d  e88e208aff              CALL 0x00741300
00e9f272  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e9f27a  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e9f282  488d0577e50a00          LEA RAX,[0xf4d800]
00e9f289  e8f23057ff              CALL 0x00412380
00e9f28e  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e9f296  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9f29e  488d0d69302700          LEA RCX,[0x111230e]
00e9f2a5  488908                  MOV qword ptr [RAX],RCX
00e9f2a8  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e9f2b0  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e9f2b8  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00e9f2c0  488d0599961900          LEA RAX,[0x1038960]
00e9f2c7  e8948b57ff              CALL 0x00417e60
00e9f2cc  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9f2d4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9f2dc  833dfda23f0100          CMP dword ptr [0x022995e0],0x0
00e9f2e3  750a                    JNZ 0x00e9f2ef
00e9f2e5  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e9f2ed  eb17                    JMP 0x00e9f306
00e9f2ef  e8cc495dff              CALL 0x00473cc0
00e9f2f4  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e9f2fc  49890b                  MOV qword ptr [R11],RCX
00e9f2ff  488b10                  MOV RDX,qword ptr [RAX]
00e9f302  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9f306  488908                  MOV qword ptr [RAX],RCX
00e9f309  b8ea030000              MOV EAX,0x3ea
00e9f30e  bb0a000000              MOV EBX,0xa
00e9f313  e848de5eff              CALL 0x0048d160
00e9f318  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e9f320  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e9f328  488b0d69303c01          MOV RCX,qword ptr [0x02262398]
00e9f32f  488d058aff0e00          LEA RAX,[0xf8f2c0]
00e9f336  4889cb                  MOV RBX,RCX
00e9f339  b9ea030000              MOV ECX,0x3ea
00e9f33e  6690                    NOP
00e9f340  e8fb7157ff              CALL 0x00416540
00e9f345  488b08                  MOV RCX,qword ptr [RAX]
00e9f348  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9f34c  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00e9f355  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00e9f35e  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e9f366  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00e9f36e  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e9f376  4889b42498020000        MOV qword ptr [RSP + 0x298],RSI
00e9f37e  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e9f386  48899424a8020000        MOV qword ptr [RSP + 0x2a8],RDX
00e9f38e  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f396  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f39e  6690                    NOP
00e9f3a0  e8bbc5e7ff              CALL 0x00d1b960
00e9f3a5  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e9f3ad  488bb42490020000        MOV RSI,qword ptr [RSP + 0x290]
00e9f3b5  4c8b842498020000        MOV R8,qword ptr [RSP + 0x298]
00e9f3bd  4c8b8c24a0020000        MOV R9,qword ptr [RSP + 0x2a0]
00e9f3c5  4c8b9424a8020000        MOV R10,qword ptr [RSP + 0x2a8]
00e9f3cd  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f3d5  b991010000              MOV ECX,0x191
00e9f3da  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9f3e2  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f3ea  e8b19efbff              CALL 0x00e592a0
00e9f3ef  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e9f3f8  e8230957ff              CALL 0x0040fd20
00e9f3fd  488d0dbcb00900          LEA RCX,[0xf3a4c0]
00e9f404  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e9f40c  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e9f414  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9f419  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9f422  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e9f42a  31db                    XOR EBX,EBX
00e9f42c  31c9                    XOR ECX,ECX
00e9f42e  31ff                    XOR EDI,EDI
00e9f430  488db42410020000        LEA RSI,[RSP + 0x210]
00e9f438  41b801000000            MOV R8D,0x1
00e9f43e  4d89c1                  MOV R9,R8
00e9f441  e87a64c3ff              CALL 0x00ad58c0
00e9f446  488d0553811200          LEA RAX,[0xfc75a0]
00e9f44d  488d9c2490020000        LEA RBX,[RSP + 0x290]
00e9f455  e8660657ff              CALL 0x0040fac0
00e9f45a  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f462  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9f466  bb91010000              MOV EBX,0x191
00e9f46b  4889c7                  MOV RDI,RAX
00e9f46e  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f476  4889ca                  MOV RDX,RCX
00e9f479  488d0d20811200          LEA RCX,[0xfc75a0]
00e9f480  ffd2                    CALL RDX
00e9f482  4881c410040000          ADD RSP,0x410
00e9f489  5d                      POP RBP
00e9f48a  c3                      RET
00e9f48b  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e9f493  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e9f49b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9f4a0  e87b0857ff              CALL 0x0040fd20
00e9f4a5  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f4ad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9f4b4  488d1d99302500          LEA RBX,[0x10f2554]
00e9f4bb  488d3dfeaf0900          LEA RDI,[0xf3a4c0]
00e9f4c2  4889c6                  MOV RSI,RAX
00e9f4c5  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f4cd  b906000000              MOV ECX,0x6
00e9f4d2  ffd2                    CALL RDX
00e9f4d4  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f4dc  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e9f4e3  0fb6942462030000        MOVZX EDX,byte ptr [RSP + 0x362]
00e9f4eb  488d35ce353701          LEA RSI,[0x2212ac0]
00e9f4f2  488d34d6                LEA RSI,[RSI + RDX*0x8]
00e9f4f6  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f4fe  488d1d407e2600          LEA RBX,[0x1107345]
00e9f505  488d3df4af0900          LEA RDI,[0xf3a500]
00e9f50c  4889ca                  MOV RDX,RCX
00e9f50f  b917000000              MOV ECX,0x17
00e9f514  ffd2                    CALL RDX
00e9f516  4881c410040000          ADD RSP,0x410
00e9f51d  5d                      POP RBP
00e9f51e  c3                      RET
00e9f51f  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f527  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e9f52e  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f536  ffd2                    CALL RDX
00e9f538  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e9f53c  4889d8                  MOV RAX,RBX
00e9f53f  90                      NOP
00e9f540  ffd1                    CALL RCX
00e9f542  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e9f54a  90                      NOP
00e9f54b  bb0c000000              MOV EBX,0xc
00e9f550  488d0546a62500          LEA RAX,[0x10f9b9d]
00e9f557  e8a41d8aff              CALL 0x00741300
00e9f55c  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e9f564  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e9f56c  488d058de20a00          LEA RAX,[0xf4d800]
00e9f573  e8082e57ff              CALL 0x00412380
00e9f578  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e9f580  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e9f588  488d0d7f2d2700          LEA RCX,[0x111230e]
00e9f58f  488908                  MOV qword ptr [RAX],RCX
00e9f592  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00e9f59a  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e9f5a2  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00e9f5aa  488d05af931900          LEA RAX,[0x1038960]
00e9f5b1  e8aa8857ff              CALL 0x00417e60
00e9f5b6  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e9f5be  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e9f5c6  833d13a03f0100          CMP dword ptr [0x022995e0],0x0
00e9f5cd  750a                    JNZ 0x00e9f5d9
00e9f5cf  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e9f5d7  eb17                    JMP 0x00e9f5f0
00e9f5d9  e8e2465dff              CALL 0x00473cc0
00e9f5de  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e9f5e6  49890b                  MOV qword ptr [R11],RCX
00e9f5e9  488b10                  MOV RDX,qword ptr [RAX]
00e9f5ec  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9f5f0  488908                  MOV qword ptr [RAX],RCX
00e9f5f3  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e9f5fb  bb0a000000              MOV EBX,0xa
00e9f600  e85bdb5eff              CALL 0x0048d160
00e9f605  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9f60d  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e9f615  488b0d7c2d3c01          MOV RCX,qword ptr [0x02262398]
00e9f61c  488d059dfc0e00          LEA RAX,[0xf8f2c0]
00e9f623  4889cb                  MOV RBX,RCX
00e9f626  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e9f62e  e80d6f57ff              CALL 0x00416540
00e9f633  488b08                  MOV RCX,qword ptr [RAX]
00e9f636  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9f63a  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00e9f643  440f11bc24c0020000      MOVUPS xmmword ptr [RSP + 0x2c0],XMM15
00e9f64c  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e9f654  4889b424b0020000        MOV qword ptr [RSP + 0x2b0],RSI
00e9f65c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e9f664  4889b424b8020000        MOV qword ptr [RSP + 0x2b8],RSI
00e9f66c  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e9f674  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e9f67c  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f684  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f68c  e8cfc2e7ff              CALL 0x00d1b960
00e9f691  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e9f699  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00e9f6a1  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00e9f6a9  4c8b8c24c0020000        MOV R9,qword ptr [RSP + 0x2c0]
00e9f6b1  4c8b9424c8020000        MOV R10,qword ptr [RSP + 0x2c8]
00e9f6b9  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e9f6c1  b9f4010000              MOV ECX,0x1f4
00e9f6c6  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9f6ce  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e9f6d6  e8c59bfbff              CALL 0x00e592a0
00e9f6db  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e9f6e4  e8370657ff              CALL 0x0040fd20
00e9f6e9  488d0dd0ad0900          LEA RCX,[0xf3a4c0]
00e9f6f0  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e9f6f8  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e9f700  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e9f705  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e9f70e  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e9f716  31db                    XOR EBX,EBX
00e9f718  31c9                    XOR ECX,ECX
00e9f71a  31ff                    XOR EDI,EDI
00e9f71c  488db42420020000        LEA RSI,[RSP + 0x220]
00e9f724  41b801000000            MOV R8D,0x1
00e9f72a  4d89c1                  MOV R9,R8
00e9f72d  e88e61c3ff              CALL 0x00ad58c0
00e9f732  488d05677e1200          LEA RAX,[0xfc75a0]
00e9f739  488d9c24b0020000        LEA RBX,[RSP + 0x2b0]
00e9f741  e87a0357ff              CALL 0x0040fac0
00e9f746  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e9f74e  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e9f752  bbf4010000              MOV EBX,0x1f4
00e9f757  4889c7                  MOV RDI,RAX
00e9f75a  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00e9f762  4889ca                  MOV RDX,RCX
00e9f765  488d0d347e1200          LEA RCX,[0xfc75a0]
00e9f76c  ffd2                    CALL RDX
00e9f76e  4881c410040000          ADD RSP,0x410
00e9f775  5d                      POP RBP
00e9f776  c3                      RET
00e9f777  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9f77c  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e9f781  e8ba255dff              CALL 0x00471d40
00e9f786  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9f78b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e9f790  e96bf0ffff              JMP 0x00e9e800
