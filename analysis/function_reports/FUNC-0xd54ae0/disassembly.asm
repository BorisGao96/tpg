// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResult
// function_id: FUNC-0xd54ae0
// entry: 0xd54ae0  body_end(excl): 0xd556de
// instructions: 522

00d54ae0  4c8da42450fbffff        LEA R12,[RSP + -0x4b0]
00d54ae8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d54aec  0f869d0b0000            JBE 0x00d5568f
00d54af2  55                      PUSH RBP
00d54af3  4889e5                  MOV RBP,RSP
00d54af6  4881ec28050000          SUB RSP,0x528
00d54afd  66440fd6bc2420050000    MOVQ qword ptr [RSP + 0x520],XMM15
00d54b07  4889842438050000        MOV qword ptr [RSP + 0x538],RAX
00d54b0f  4889b42458050000        MOV qword ptr [RSP + 0x558],RSI
00d54b17  4889bc2450050000        MOV qword ptr [RSP + 0x550],RDI
00d54b1f  4c898c2468050000        MOV qword ptr [RSP + 0x568],R9
00d54b27  4c89842460050000        MOV qword ptr [RSP + 0x560],R8
00d54b2f  48898c2448050000        MOV qword ptr [RSP + 0x548],RCX
00d54b37  48899c2440050000        MOV qword ptr [RSP + 0x540],RBX
00d54b3f  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d54b47  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d54b53  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00d54b5c  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d54b68  4889d8                  MOV RAX,RBX
00d54b6b  4889cb                  MOV RBX,RCX
00d54b6e  e82d55fcff              CALL 0x00d1a0a0
00d54b73  84c0                    TEST AL,AL
00d54b75  0f85ad0a0000            JNZ 0x00d55628
00d54b7b  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00d54b83  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00d54b8b  e8d06dfcff              CALL 0x00d1b960
00d54b90  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d54b98  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00d54ba1  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00d54baa  488d0d0f591e00          LEA RCX,[0xf3a4c0]
00d54bb1  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d54bb9  488d1580fdd900          LEA RDX,[0x1af4940]
00d54bc0  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d54bc8  488b9c2468050000        MOV RBX,qword ptr [RSP + 0x568]
00d54bd0  488b842460050000        MOV RAX,qword ptr [RSP + 0x560]
00d54bd8  e843b16bff              CALL 0x0040fd20
00d54bdd  488d0ddc581e00          LEA RCX,[0xf3a4c0]
00d54be4  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00d54bec  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00d54bf4  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00d54bfc  488d9c2480020000        LEA RBX,[RSP + 0x280]
00d54c04  bf02000000              MOV EDI,0x2
00d54c09  4889f9                  MOV RCX,RDI
00d54c0c  e82ffdd7ff              CALL 0x00ad4940
00d54c11  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00d54c19  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00d54c21  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00d54c29  488bbc2458050000        MOV RDI,qword ptr [RSP + 0x558]
00d54c31  e86afdffff              CALL 0x00d549a0
00d54c36  4889d9                  MOV RCX,RBX
00d54c39  488d3d45243a00          LEA RDI,[0x10f7085]
00d54c40  be09000000              MOV ESI,0x9
00d54c45  4889c3                  MOV RBX,RAX
00d54c48  31c0                    XOR EAX,EAX
00d54c4a  e8314870ff              CALL 0x00459480
00d54c4f  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00d54c57  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d54c5f  488bb42458050000        MOV RSI,qword ptr [RSP + 0x558]
00d54c67  4883fe03                CMP RSI,0x3
00d54c6b  7d04                    JGE 0x00d54c71
00d54c6d  31c9                    XOR ECX,ECX
00d54c6f  eb33                    JMP 0x00d54ca4
00d54c71  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00d54c79  488d1dc34c3900          LEA RBX,[0x10e9943]
00d54c80  b903000000              MOV ECX,0x3
00d54c85  e8f62a6bff              CALL 0x00407780
00d54c8a  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00d54c92  488bb42458050000        MOV RSI,qword ptr [RSP + 0x558]
00d54c9a  89c1                    MOV ECX,EAX
00d54c9c  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d54ca4  84c9                    TEST CL,CL
00d54ca6  740d                    JZ 0x00d54cb5
00d54ca8  488b942450050000        MOV RDX,qword ptr [RSP + 0x550]
00d54cb0  e9dc000000              JMP 0x00d54d91
00d54cb5  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00d54cbd  0f1f00                  NOP dword ptr [RAX]
00d54cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54cca  e86ef671ff              CALL 0x0047433d
00d54ccf  488b6d00                MOV RBP,qword ptr [RBP]
00d54cd3  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00d54cdb  4c8b02                  MOV R8,qword ptr [RDX]
00d54cde  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d54ce2  498b5020                MOV RDX,qword ptr [R8 + 0x20]
00d54ce6  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00d54cee  488b8c2448050000        MOV RCX,qword ptr [RSP + 0x548]
00d54cf6  488bbc2450050000        MOV RDI,qword ptr [RSP + 0x550]
00d54cfe  6690                    NOP
00d54d00  ffd2                    CALL RDX
00d54d02  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00d54d0a  4889e6                  MOV RSI,RSP
00d54d0d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d54d16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d54d1f  90                      NOP
00d54d20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54d25  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54d2a  e8f9f871ff              CALL 0x00474628
00d54d2f  488b6d00                MOV RBP,qword ptr [RBP]
00d54d33  488dbc24a0020000        LEA RDI,[RSP + 0x2a0]
00d54d3b  488db424e0030000        LEA RSI,[RSP + 0x3e0]
00d54d43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d54d48  488d6c24f0              LEA RBP,[RSP + -0x10]
00d54d4d  e8d6f871ff              CALL 0x00474628
00d54d52  488b6d00                MOV RBP,qword ptr [RBP]
00d54d56  4885c0                  TEST RAX,RAX
00d54d59  740e                    JZ 0x00d54d69
00d54d5b  b904000000              MOV ECX,0x4
00d54d60  488d15b45c3900          LEA RDX,[0x10eaa1b]
00d54d67  eb25                    JMP 0x00d54d8e
00d54d69  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00d54d71  4885c9                  TEST RCX,RCX
00d54d74  740c                    JZ 0x00d54d82
00d54d76  488b9424d0030000        MOV RDX,qword ptr [RSP + 0x3d0]
00d54d7e  6690                    NOP
00d54d80  eb0c                    JMP 0x00d54d8e
00d54d82  b904000000              MOV ECX,0x4
00d54d87  488d158d5c3900          LEA RDX,[0x10eaa1b]
00d54d8e  4889ce                  MOV RSI,RCX
00d54d91  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00d54d9a  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d54da3  488b8c2460050000        MOV RCX,qword ptr [RSP + 0x560]
00d54dab  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00d54db3  488b8c2468050000        MOV RCX,qword ptr [RSP + 0x568]
00d54dbb  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00d54dc3  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00d54dcb  4889b42478020000        MOV qword ptr [RSP + 0x278],RSI
00d54dd3  488d05c6ed2900          LEA RAX,[0xff3ba0]
00d54dda  488d9c2460020000        LEA RBX,[RSP + 0x260]
00d54de2  e8d9ac6bff              CALL 0x0040fac0
00d54de7  4889c3                  MOV RBX,RAX
00d54dea  488d05afed2900          LEA RAX,[0xff3ba0]
00d54df1  e86ace7cff              CALL 0x00521c60
00d54df6  4885ff                  TEST RDI,RDI
00d54df9  0f8424010000            JZ 0x00d54f23
00d54dff  4889b424e0010000        MOV qword ptr [RSP + 0x1e0],RSI
00d54e07  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00d54e0f  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d54e13  4889f0                  MOV RAX,RSI
00d54e16  ffd1                    CALL RCX
00d54e18  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d54e20  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d54e28  488d05f1741f00          LEA RAX,[0xf4c320]
00d54e2f  e84cd56bff              CALL 0x00412380
00d54e34  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00d54e3c  488d0d7d561e00          LEA RCX,[0xf3a4c0]
00d54e43  488908                  MOV qword ptr [RAX],RCX
00d54e46  488d1503fbd900          LEA RDX,[0x1af4950]
00d54e4d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d54e51  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d54e59  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d54e61  e8baae6bff              CALL 0x0040fd20
00d54e66  488d0d53561e00          LEA RCX,[0xf3a4c0]
00d54e6d  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00d54e75  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d54e79  833d6047540100          CMP dword ptr [0x022995e0],0x0
00d54e80  7410                    JZ 0x00d54e92
00d54e82  e839ee71ff              CALL 0x00473cc0
00d54e87  498903                  MOV qword ptr [R11],RAX
00d54e8a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d54e8e  4d894308                MOV qword ptr [R11 + 0x8],R8
00d54e92  48894218                MOV qword ptr [RDX + 0x18],RAX
00d54e96  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00d54e9e  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00d54ea6  4889d1                  MOV RCX,RDX
00d54ea9  bf02000000              MOV EDI,0x2
00d54eae  4889fe                  MOV RSI,RDI
00d54eb1  e8ea6ffcff              CALL 0x00d1bea0
00d54eb6  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00d54ebe  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d54ec6  488d0d62af3c00          LEA RCX,[0x111fe2f]
00d54ecd  bf28000000              MOV EDI,0x28
00d54ed2  e86923d0ff              CALL 0x00a57240
00d54ed7  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d54ee3  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d54eeb  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d54ef3  48c7842470010000a6270000  MOV qword ptr [RSP + 0x170],0x27a6
00d54eff  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d54f07  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d54f0f  4889d9                  MOV RCX,RBX
00d54f12  bfa6270000              MOV EDI,0x27a6
00d54f17  4889d3                  MOV RBX,RDX
00d54f1a  4881c428050000          ADD RSP,0x528
00d54f21  5d                      POP RBP
00d54f22  c3                      RET
00d54f23  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00d54f2b  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d54f33  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00d54f3b  488d0572ad3a00          LEA RAX,[0x10ffcb4]
00d54f42  bb11000000              MOV EBX,0x11
00d54f47  e874faffff              CALL 0x00d549c0
00d54f4c  488d1d6d3e5401          LEA RBX,[0x2298dc0]
00d54f53  4889c1                  MOV RCX,RAX
00d54f56  488d0553b8da00          LEA RAX,[0x1b007b0]
00d54f5d  0f1f00                  NOP dword ptr [RAX]
00d54f60  e8fb9a7eff              CALL 0x0053ea60
00d54f65  48898c2420050000        MOV qword ptr [RSP + 0x520],RCX
00d54f6d  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d54f75  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00d54f7d  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d54f85  488d356b4f3900          LEA RSI,[0x10e9ef7]
00d54f8c  41b804000000            MOV R8D,0x4
00d54f92  e8a932fbff              CALL 0x00d08240
00d54f97  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d54f9f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d54fa3  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d54fa7  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00d54faf  90                      NOP
00d54fb0  90                      NOP
00d54fb1  bb0c000000              MOV EBX,0xc
00d54fb6  488d05e04b3a00          LEA RAX,[0x10f9b9d]
00d54fbd  0f1f00                  NOP dword ptr [RAX]
00d54fc0  e83bc39eff              CALL 0x00741300
00d54fc5  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d54fcd  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d54fd5  488d0524881f00          LEA RAX,[0xf4d800]
00d54fdc  0f1f4000                NOP dword ptr [RAX]
00d54fe0  e89bd36bff              CALL 0x00412380
00d54fe5  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d54fed  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d54ff5  488d0d8c913a00          LEA RCX,[0x10fe188]
00d54ffc  488908                  MOV qword ptr [RAX],RCX
00d54fff  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d55007  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d5500f  488bbc24b8010000        MOV RDI,qword ptr [RSP + 0x1b8]
00d55017  488d0542392e00          LEA RAX,[0x1038960]
00d5501e  6690                    NOP
00d55020  e83b2e6cff              CALL 0x00417e60
00d55025  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d5502d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d55035  833da445540100          CMP dword ptr [0x022995e0],0x0
00d5503c  750a                    JNZ 0x00d55048
00d5503e  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00d55046  eb17                    JMP 0x00d5505f
00d55048  e873ec71ff              CALL 0x00473cc0
00d5504d  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00d55055  498913                  MOV qword ptr [R11],RDX
00d55058  488b30                  MOV RSI,qword ptr [RAX]
00d5505b  49897308                MOV qword ptr [R11 + 0x8],RSI
00d5505f  488910                  MOV qword ptr [RAX],RDX
00d55062  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d5506a  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00d55072  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d5507a  e841ad6bff              CALL 0x0040fdc0
00d5507f  488d1d5a431d00          LEA RBX,[0xf293e0]
00d55086  4889c1                  MOV RCX,RAX
00d55089  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d55091  e8ea34fbff              CALL 0x00d08580
00d55096  90                      NOP
00d55097  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00d5509f  488b152ad64e01          MOV RDX,qword ptr [0x022426d0]
00d550a6  488b352bd64e01          MOV RSI,qword ptr [0x022426d8]
00d550ad  48895058                MOV qword ptr [RAX + 0x58],RDX
00d550b1  833d2845540100          CMP dword ptr [0x022995e0],0x0
00d550b8  7410                    JZ 0x00d550ca
00d550ba  e801ec71ff              CALL 0x00473cc0
00d550bf  498933                  MOV qword ptr [R11],RSI
00d550c2  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d550c6  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d550ca  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00d550d2  48897060                MOV qword ptr [RAX + 0x60],RSI
00d550d6  48c78424f801000000000000  MOV qword ptr [RSP + 0x1f8],0x0
00d550e2  488d05f74e2800          LEA RAX,[0xfd9fe0]
00d550e9  e892d26bff              CALL 0x00412380
00d550ee  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d550f6  488d0dc306fdff          LEA RCX,[0xd257c0]
00d550fd  488908                  MOV qword ptr [RAX],RCX
00d55100  488d05f9df2900          LEA RAX,[0xff3100]
00d55107  e874d26bff              CALL 0x00412380
00d5510c  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d55114  48894808                MOV qword ptr [RAX + 0x8],RCX
00d55118  833dc144540100          CMP dword ptr [0x022995e0],0x0
00d5511f  90                      NOP
00d55120  750a                    JNZ 0x00d5512c
00d55122  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00d5512a  eb10                    JMP 0x00d5513c
00d5512c  e86feb71ff              CALL 0x00473ca0
00d55131  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00d55139  498913                  MOV qword ptr [R11],RDX
00d5513c  488910                  MOV qword ptr [RAX],RDX
00d5513f  48c7401811000000        MOV qword ptr [RAX + 0x18],0x11
00d55147  488d1566ab3a00          LEA RDX,[0x10ffcb4]
00d5514e  48895010                MOV qword ptr [RAX + 0x10],RDX
00d55152  833d8744540100          CMP dword ptr [0x022995e0],0x0
00d55159  750a                    JNZ 0x00d55165
00d5515b  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00d55163  eb18                    JMP 0x00d5517d
00d55165  e856eb71ff              CALL 0x00473cc0
00d5516a  498903                  MOV qword ptr [R11],RAX
00d5516d  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00d55175  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d55179  4d894308                MOV qword ptr [R11 + 0x8],R8
00d5517d  48894208                MOV qword ptr [RDX + 0x8],RAX
00d55181  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00d55189  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00d55191  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d55198  4c8d4301                LEA R8,[RBX + 0x1]
00d5519c  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d551a3  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d551aa  4c39c1                  CMP RCX,R8
00d551ad  7327                    JNC 0x00d551d6
00d551af  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d551b7  4c89c3                  MOV RBX,R8
00d551ba  bf01000000              MOV EDI,0x1
00d551bf  488d355af62200          LEA RSI,[0xf84820]
00d551c6  e8150570ff              CALL 0x004556e0
00d551cb  4989d8                  MOV R8,RBX
00d551ce  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d551d6  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d551de  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00d551e6  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00d551ee  4889da                  MOV RDX,RBX
00d551f1  4829cb                  SUB RBX,RCX
00d551f4  4929d0                  SUB R8,RDX
00d551f7  48c1e203                SHL RDX,0x3
00d551fb  48c1fb3f                SAR RBX,0x3f
00d551ff  4821da                  AND RDX,RBX
00d55202  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d55206  488dbc24f8010000        LEA RDI,[RSP + 0x1f8]
00d5520e  be01000000              MOV ESI,0x1
00d55213  488d0506f62200          LEA RAX,[0xf84820]
00d5521a  4c89c1                  MOV RCX,R8
00d5521d  0f1f00                  NOP dword ptr [RAX]
00d55220  e83b3a6cff              CALL 0x00418c60
00d55225  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d5522d  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00d55235  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d5523c  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d55244  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d5524b  833d8e43540100          CMP dword ptr [0x022995e0],0x0
00d55252  750c                    JNZ 0x00d55260
00d55254  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d5525c  eb1d                    JMP 0x00d5527b
00d55260  e85bea71ff              CALL 0x00473cc0
00d55265  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d5526d  49890b                  MOV qword ptr [R11],RCX
00d55270  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d55277  49895308                MOV qword ptr [R11 + 0x8],RDX
00d5527b  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d55282  e8d952fbff              CALL 0x00d0a560
00d55287  4885ff                  TEST RDI,RDI
00d5528a  0f8474010000            JZ 0x00d55404
00d55290  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00d55298  4889b424e0010000        MOV qword ptr [RSP + 0x1e0],RSI
00d552a0  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d552a4  4889f0                  MOV RAX,RSI
00d552a7  ffd1                    CALL RCX
00d552a9  488d0dd88b3a00          LEA RCX,[0x10fde88]
00d552b0  bf10000000              MOV EDI,0x10
00d552b5  e846ff7bff              CALL 0x00515200
00d552ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d552c0  4885c0                  TEST RAX,RAX
00d552c3  0f8db4000000            JGE 0x00d5537d
00d552c9  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d552d1  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d552d5  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00d552dd  ffd2                    CALL RDX
00d552df  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d552e7  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d552ef  488d052a701f00          LEA RAX,[0xf4c320]
00d552f6  e885d06bff              CALL 0x00412380
00d552fb  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00d55303  488d0db6511e00          LEA RCX,[0xf3a4c0]
00d5530a  488908                  MOV qword ptr [RAX],RCX
00d5530d  488d154cf6d900          LEA RDX,[0x1af4960]
00d55314  48895008                MOV qword ptr [RAX + 0x8],RDX
00d55318  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d55320  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d55328  e8f3a96bff              CALL 0x0040fd20
00d5532d  488d0d8c511e00          LEA RCX,[0xf3a4c0]
00d55334  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d5533c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d55340  833d9942540100          CMP dword ptr [0x022995e0],0x0
00d55347  7410                    JZ 0x00d55359
00d55349  e872e971ff              CALL 0x00473cc0
00d5534e  498903                  MOV qword ptr [R11],RAX
00d55351  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d55355  4d894308                MOV qword ptr [R11 + 0x8],R8
00d55359  48894218                MOV qword ptr [RDX + 0x18],RAX
00d5535d  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00d55365  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00d5536d  4889d1                  MOV RCX,RDX
00d55370  bf02000000              MOV EDI,0x2
00d55375  4889fe                  MOV RSI,RDI
00d55378  e8236bfcff              CALL 0x00d1bea0
00d5537d  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00d55385  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00d5538d  488d0d25c23b00          LEA RCX,[0x11115b9]
00d55394  bf1e000000              MOV EDI,0x1e
00d55399  e8a21ed0ff              CALL 0x00a57240
00d5539e  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d553aa  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d553b2  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d553ba  48c7842470010000a7270000  MOV qword ptr [RSP + 0x170],0x27a7
00d553c6  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d553ce  488b942420050000        MOV RDX,qword ptr [RSP + 0x520]
00d553d6  488b32                  MOV RSI,qword ptr [RDX]
00d553d9  ffd6                    CALL RSI
00d553db  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d553e3  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d553eb  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d553f3  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d553fb  4881c428050000          ADD RSP,0x528
00d55402  5d                      POP RBP
00d55403  c3                      RET
00d55404  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d5540c  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00d55414  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d5541c  488d05bd0a2c00          LEA RAX,[0x1015ee0]
00d55423  e858cf6bff              CALL 0x00412380
00d55428  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d55430  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d55438  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d55440  488d3d198d1c00          LEA RDI,[0xf1e160]
00d55447  4889c6                  MOV RSI,RAX
00d5544a  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d55452  e8a95f7cff              CALL 0x0051b400
00d55457  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d55460  4885c0                  TEST RAX,RAX
00d55463  0f8458010000            JZ 0x00d555c1
00d55469  488d05b06e1f00          LEA RAX,[0xf4c320]
00d55470  e80bcf6bff              CALL 0x00412380
00d55475  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d5547d  488d0d3c501e00          LEA RCX,[0xf3a4c0]
00d55484  488908                  MOV qword ptr [RAX],RCX
00d55487  488d15e2f4d900          LEA RDX,[0x1af4970]
00d5548e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d55492  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00d5549a  31c0                    XOR EAX,EAX
00d5549c  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d554a4  e8574370ff              CALL 0x00459800
00d554a9  e872a86bff              CALL 0x0040fd20
00d554ae  488d0d0b501e00          LEA RCX,[0xf3a4c0]
00d554b5  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d554bd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d554c1  833d1841540100          CMP dword ptr [0x022995e0],0x0
00d554c8  7410                    JZ 0x00d554da
00d554ca  e8f1e771ff              CALL 0x00473cc0
00d554cf  498903                  MOV qword ptr [R11],RAX
00d554d2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d554d6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d554da  48894218                MOV qword ptr [RDX + 0x18],RAX
00d554de  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00d554e6  488b9c2448050000        MOV RBX,qword ptr [RSP + 0x548]
00d554ee  4889d1                  MOV RCX,RDX
00d554f1  bf02000000              MOV EDI,0x2
00d554f6  4889fe                  MOV RSI,RDI
00d554f9  e8a269fcff              CALL 0x00d1bea0
00d554fe  6690                    NOP
00d55500  e81b2dd0ff              CALL 0x00a58220
00d55505  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d5550d  488d056c062b00          LEA RAX,[0x1005b80]
00d55514  e867ce6bff              CALL 0x00412380
00d55519  48c7400828000000        MOV qword ptr [RAX + 0x8],0x28
00d55521  488d152fa93c00          LEA RDX,[0x111fe57]
00d55528  488910                  MOV qword ptr [RAX],RDX
00d5552b  833dae40540100          CMP dword ptr [0x022995e0],0x0
00d55532  750c                    JNZ 0x00d55540
00d55534  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d5553c  eb12                    JMP 0x00d55550
00d55540  e85be771ff              CALL 0x00473ca0
00d55545  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d5554d  49890b                  MOV qword ptr [R11],RCX
00d55550  48894810                MOV qword ptr [RAX + 0x10],RCX
00d55554  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d55560  488d0db90fda00          LEA RCX,[0x1af6520]
00d55567  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00d5556f  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d55577  48c7842470010000a8270000  MOV qword ptr [RSP + 0x170],0x27a8
00d55583  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d5558b  488b942420050000        MOV RDX,qword ptr [RSP + 0x520]
00d55593  488b02                  MOV RAX,qword ptr [RDX]
00d55596  ffd0                    CALL RAX
00d55598  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d555a0  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d555a8  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d555b0  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d555b8  4881c428050000          ADD RSP,0x528
00d555bf  5d                      POP RBP
00d555c0  c3                      RET
00d555c1  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00d555c9  488b4028                MOV RAX,qword ptr [RAX + 0x28]
00d555cd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d555d5  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00d555de  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d555ea  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d555f2  488b942420050000        MOV RDX,qword ptr [RSP + 0x520]
00d555fa  488b02                  MOV RAX,qword ptr [RDX]
00d555fd  ffd0                    CALL RAX
00d555ff  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d55607  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d5560f  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d55617  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d5561f  4881c428050000          ADD RSP,0x528
00d55626  5d                      POP RBP
00d55627  c3                      RET
00d55628  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d55634  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00d5563d  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d55649  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d55651  31db                    XOR EBX,EBX
00d55653  31c9                    XOR ECX,ECX
00d55655  31ff                    XOR EDI,EDI
00d55657  4881c428050000          ADD RSP,0x528
00d5565e  5d                      POP RBP
00d5565f  90                      NOP
00d55660  c3                      RET
00d5568f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d55694  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d55699  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d5569e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d556a3  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d556a8  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d556ad  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d556b2  e829c771ff              CALL 0x00471de0
00d556b7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d556bc  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d556c1  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d556c6  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d556cb  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d556d0  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d556d5  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d556da  e901f4ffff              JMP 0x00d54ae0
