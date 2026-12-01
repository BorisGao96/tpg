// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/vector_model_repo::app/internal/web/repository/api_repo/vector_model_repo.(*repo).GetResult
// function_id: FUNC-0xd56780
// entry: 0xd56780  body_end(excl): 0xd577f6
// instructions: 737

00d56780  4c8da42448fbffff        LEA R12,[RSP + -0x4b8]
00d56788  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d5678c  0f8615100000            JBE 0x00d577a7
00d56792  55                      PUSH RBP
00d56793  4889e5                  MOV RBP,RSP
00d56796  4881ec30050000          SUB RSP,0x530
00d5679d  66440fd6bc2428050000    MOVQ qword ptr [RSP + 0x528],XMM15
00d567a7  4c898c2470050000        MOV qword ptr [RSP + 0x570],R9
00d567af  4c89842468050000        MOV qword ptr [RSP + 0x568],R8
00d567b7  4889b42460050000        MOV qword ptr [RSP + 0x560],RSI
00d567bf  4889bc2458050000        MOV qword ptr [RSP + 0x558],RDI
00d567c7  48898c2450050000        MOV qword ptr [RSP + 0x550],RCX
00d567cf  48899c2448050000        MOV qword ptr [RSP + 0x548],RBX
00d567d7  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d567dc  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d567e5  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d567f1  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d567fa  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d56803  488d0596972700          LEA RAX,[0xfcffa0]
00d5680a  e871bb6bff              CALL 0x00412380
00d5680f  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d56817  48c70000000000          MOV qword ptr [RAX],0x0
00d5681e  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00d56827  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00d56830  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00d56839  488dbc2408030000        LEA RDI,[RSP + 0x308]
00d56841  488d7fd0                LEA RDI,[RDI + -0x30]
00d56845  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d5684a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5684f  e8f7da71ff              CALL 0x0047434b
00d56854  488b6d00                MOV RBP,qword ptr [RBP]
00d56858  488d8c2408030000        LEA RCX,[RSP + 0x308]
00d56860  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00d56868  e8933d70ff              CALL 0x0045a600
00d5686d  898424b4010000          MOV dword ptr [RSP + 0x1b4],EAX
00d56874  488d05e5592300          LEA RAX,[0xf8c260]
00d5687b  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d56883  488d0d315e3a00          LEA RCX,[0x10fc6bb]
00d5688a  bf0e000000              MOV EDI,0xe
00d5688f  e8cc156cff              CALL 0x00417e60
00d56894  48c7400816000000        MOV qword ptr [RAX + 0x8],0x16
00d5689c  833d3d2d540100          CMP dword ptr [0x022995e0],0x0
00d568a3  740b                    JZ 0x00d568b0
00d568a5  488b10                  MOV RDX,qword ptr [RAX]
00d568a8  e8f3d371ff              CALL 0x00473ca0
00d568ad  498913                  MOV qword ptr [R11],RDX
00d568b0  488d15cb013b00          LEA RDX,[0x1106a82]
00d568b7  488910                  MOV qword ptr [RAX],RDX
00d568ba  488d059f592300          LEA RAX,[0xf8c260]
00d568c1  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d568c9  488d0df95d3a00          LEA RCX,[0x10fc6c9]
00d568d0  bf0e000000              MOV EDI,0xe
00d568d5  e886156cff              CALL 0x00417e60
00d568da  48c7400815000000        MOV qword ptr [RAX + 0x8],0x15
00d568e2  833df72c540100          CMP dword ptr [0x022995e0],0x0
00d568e9  740b                    JZ 0x00d568f6
00d568eb  488b10                  MOV RDX,qword ptr [RAX]
00d568ee  e8add371ff              CALL 0x00473ca0
00d568f3  498913                  MOV qword ptr [R11],RDX
00d568f6  488d152dec3a00          LEA RDX,[0x110552a]
00d568fd  488910                  MOV qword ptr [RAX],RDX
00d56900  488d0559592300          LEA RAX,[0xf8c260]
00d56907  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d5690f  488d0dc15d3a00          LEA RCX,[0x10fc6d7]
00d56916  bf0e000000              MOV EDI,0xe
00d5691b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d56920  e83b156cff              CALL 0x00417e60
00d56925  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d5692d  833dac2c540100          CMP dword ptr [0x022995e0],0x0
00d56934  740b                    JZ 0x00d56941
00d56936  488b10                  MOV RDX,qword ptr [RAX]
00d56939  e862d371ff              CALL 0x00473ca0
00d5693e  498913                  MOV qword ptr [R11],RDX
00d56941  488d159a983a00          LEA RDX,[0x11001e2]
00d56948  488910                  MOV qword ptr [RAX],RDX
00d5694b  488d050e592300          LEA RAX,[0xf8c260]
00d56952  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d5695a  488d0d28343a00          LEA RCX,[0x10f9d89]
00d56961  bf0c000000              MOV EDI,0xc
00d56966  e8f5146cff              CALL 0x00417e60
00d5696b  48c7400811000000        MOV qword ptr [RAX + 0x8],0x11
00d56973  833d662c540100          CMP dword ptr [0x022995e0],0x0
00d5697a  740c                    JZ 0x00d56988
00d5697c  488b08                  MOV RCX,qword ptr [RAX]
00d5697f  90                      NOP
00d56980  e81bd371ff              CALL 0x00473ca0
00d56985  49890b                  MOV qword ptr [R11],RCX
00d56988  488d0d53983a00          LEA RCX,[0x11001e2]
00d5698f  488908                  MOV qword ptr [RAX],RCX
00d56992  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d5699b  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00d569a4  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00d569ad  488dbc2438020000        LEA RDI,[RSP + 0x238]
00d569b5  488d7fd0                LEA RDI,[RDI + -0x30]
00d569b9  0f1f8000000000          NOP dword ptr [RAX]
00d569c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d569c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d569ca  e893d971ff              CALL 0x00474362
00d569cf  488b6d00                MOV RBP,qword ptr [RBP]
00d569d3  488d842438020000        LEA RAX,[RSP + 0x238]
00d569db  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d569e3  e8183c70ff              CALL 0x0045a600
00d569e8  89842484010000          MOV dword ptr [RSP + 0x184],EAX
00d569ef  488d05ea592300          LEA RAX,[0xf8c3e0]
00d569f6  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d569fe  488d0db65c3a00          LEA RCX,[0x10fc6bb]
00d56a05  bf0e000000              MOV EDI,0xe
00d56a0a  e851146cff              CALL 0x00417e60
00d56a0f  f20f1005f9a4d900        MOVSD XMM0,qword ptr [0x01af0f10]
00d56a17  f20f1100                MOVSD qword ptr [RAX],XMM0
00d56a1b  488d05be592300          LEA RAX,[0xf8c3e0]
00d56a22  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d56a2a  488d0d985c3a00          LEA RCX,[0x10fc6c9]
00d56a31  bf0e000000              MOV EDI,0xe
00d56a36  e825146cff              CALL 0x00417e60
00d56a3b  f20f1005cda4d900        MOVSD XMM0,qword ptr [0x01af0f10]
00d56a43  f20f1100                MOVSD qword ptr [RAX],XMM0
00d56a47  488d0592592300          LEA RAX,[0xf8c3e0]
00d56a4e  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d56a56  488d0d7a5c3a00          LEA RCX,[0x10fc6d7]
00d56a5d  bf0e000000              MOV EDI,0xe
00d56a62  e8f9136cff              CALL 0x00417e60
00d56a67  f20f1005a9a4d900        MOVSD XMM0,qword ptr [0x01af0f18]
00d56a6f  f20f1100                MOVSD qword ptr [RAX],XMM0
00d56a73  488d0566592300          LEA RAX,[0xf8c3e0]
00d56a7a  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d56a82  488d0d00333a00          LEA RCX,[0x10f9d89]
00d56a89  bf0c000000              MOV EDI,0xc
00d56a8e  e8cd136cff              CALL 0x00417e60
00d56a93  f20f10057da4d900        MOVSD XMM0,qword ptr [0x01af0f18]
00d56a9b  f20f1100                MOVSD qword ptr [RAX],XMM0
00d56a9f  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00d56aa7  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00d56aaf  e86c40fcff              CALL 0x00d1ab20
00d56ab4  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d56abc  0f1f4000                NOP dword ptr [RAX]
00d56ac0  4883fb06                CMP RBX,0x6
00d56ac4  7c05                    JL 0x00d56acb
00d56ac6  bb06000000              MOV EBX,0x6
00d56acb  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d56ad0  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00d56ad8  488d3541f9da00          LEA RSI,[0x1b06420]
00d56adf  90                      NOP
00d56ae0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d56ae5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d56aea  e8fddb71ff              CALL 0x004746ec
00d56aef  488b6d00                MOV RBP,qword ptr [RBP]
00d56af3  488b942468050000        MOV RDX,qword ptr [RSP + 0x568]
00d56afb  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00d56b03  4c8b842470050000        MOV R8,qword ptr [RSP + 0x570]
00d56b0b  4c898424f0010000        MOV qword ptr [RSP + 0x1f0],R8
00d56b13  488d05c6582300          LEA RAX,[0xf8c3e0]
00d56b1a  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00d56b22  488bbc2460050000        MOV RDI,qword ptr [RSP + 0x560]
00d56b2a  488d9c2478010000        LEA RBX,[RSP + 0x178]
00d56b32  e8890b6cff              CALL 0x004176c0
00d56b37  f20f1000                MOVSD XMM0,qword ptr [RAX]
00d56b3b  f20f11842400020000      MOVSD qword ptr [RSP + 0x200],XMM0
00d56b44  488d0515572300          LEA RAX,[0xf8c260]
00d56b4b  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00d56b53  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00d56b5b  488bbc2460050000        MOV RDI,qword ptr [RSP + 0x560]
00d56b63  e8580b6cff              CALL 0x004176c0
00d56b68  488b10                  MOV RDX,qword ptr [RAX]
00d56b6b  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00d56b6f  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00d56b77  4c89842410020000        MOV qword ptr [RSP + 0x210],R8
00d56b7f  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d56b87  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00d56b8f  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d56b94  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d56b9c  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00d56ba4  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00d56bac  e8af38fcff              CALL 0x00d1a460
00d56bb1  84c0                    TEST AL,AL
00d56bb3  741b                    JZ 0x00d56bd0
00d56bb5  488d0decd73a00          LEA RCX,[0x11043a8]
00d56bbc  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00d56bc4  48c784242002000014000000  MOV qword ptr [RSP + 0x220],0x14
00d56bd0  488d05c9093200          LEA RAX,[0x10775a0]
00d56bd7  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00d56bdf  90                      NOP
00d56be0  e8db8e6bff              CALL 0x0040fac0
00d56be5  4889c3                  MOV RBX,RAX
00d56be8  488d05b1093200          LEA RAX,[0x10775a0]
00d56bef  e86cb07cff              CALL 0x00521c60
00d56bf4  4885ff                  TEST RDI,RDI
00d56bf7  0f8445010000            JZ 0x00d56d42
00d56bfd  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d56c02  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d56c0a  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d56c0e  4889f0                  MOV RAX,RSI
00d56c11  ffd1                    CALL RCX
00d56c13  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d56c1b  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d56c20  488d05f9561f00          LEA RAX,[0xf4c320]
00d56c27  e854b76bff              CALL 0x00412380
00d56c2c  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d56c34  488d0d85381e00          LEA RCX,[0xf3a4c0]
00d56c3b  488908                  MOV qword ptr [RAX],RCX
00d56c3e  488d15cbedd900          LEA RDX,[0x1af5a10]
00d56c45  48895008                MOV qword ptr [RAX + 0x8],RDX
00d56c49  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d56c4e  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d56c56  e8c5906bff              CALL 0x0040fd20
00d56c5b  488d0d5e381e00          LEA RCX,[0xf3a4c0]
00d56c62  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d56c6a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d56c6e  833d6b29540100          CMP dword ptr [0x022995e0],0x0
00d56c75  7410                    JZ 0x00d56c87
00d56c77  e844d071ff              CALL 0x00473cc0
00d56c7c  498903                  MOV qword ptr [R11],RAX
00d56c7f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d56c83  4d894308                MOV qword ptr [R11 + 0x8],R8
00d56c87  48894218                MOV qword ptr [RDX + 0x18],RAX
00d56c8b  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00d56c93  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00d56c9b  4889d1                  MOV RCX,RDX
00d56c9e  bf02000000              MOV EDI,0x2
00d56ca3  4889fe                  MOV RSI,RDI
00d56ca6  e8f551fcff              CALL 0x00d1bea0
00d56cab  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d56cb0  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d56cb8  488d0daa223c00          LEA RCX,[0x1118f69]
00d56cbf  bf23000000              MOV EDI,0x23
00d56cc4  e87705d0ff              CALL 0x00a57240
00d56cc9  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d56cd1  4c8b02                  MOV R8,qword ptr [RDX]
00d56cd4  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d56cd8  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d56cdc  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00d56ce4  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00d56cec  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d56cf4  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d56cfc  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00d56d04  48c7442438dc270000      MOV qword ptr [RSP + 0x38],0x27dc
00d56d0d  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d56d15  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d56d1d  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d56d25  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d56d2d  4889de                  MOV RSI,RBX
00d56d30  41b8dc270000            MOV R8D,0x27dc
00d56d36  4889d3                  MOV RBX,RDX
00d56d39  4881c430050000          ADD RSP,0x530
00d56d40  5d                      POP RBP
00d56d41  c3                      RET
00d56d42  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d56d4a  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d56d4f  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d56d54  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d56d5d  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00d56d66  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00d56d6f  488dbc2418040000        LEA RDI,[RSP + 0x418]
00d56d77  488d7fd0                LEA RDI,[RDI + -0x30]
00d56d7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d56d80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d56d85  488d6c24f0              LEA RBP,[RSP + -0x10]
00d56d8a  e8bcd571ff              CALL 0x0047434b
00d56d8f  488b6d00                MOV RBP,qword ptr [RBP]
00d56d93  488d842418040000        LEA RAX,[RSP + 0x418]
00d56d9b  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d56da3  e8583870ff              CALL 0x0045a600
00d56da8  89842454010000          MOV dword ptr [RSP + 0x154],EAX
00d56daf  488d05aa542300          LEA RAX,[0xf8c260]
00d56db6  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d56dbe  488d0df6583a00          LEA RCX,[0x10fc6bb]
00d56dc5  bf0e000000              MOV EDI,0xe
00d56dca  e891106cff              CALL 0x00417e60
00d56dcf  48c7400850000000        MOV qword ptr [RAX + 0x8],0x50
00d56dd7  833d0228540100          CMP dword ptr [0x022995e0],0x0
00d56dde  6690                    NOP
00d56de0  740b                    JZ 0x00d56ded
00d56de2  488b10                  MOV RDX,qword ptr [RAX]
00d56de5  e8b6ce71ff              CALL 0x00473ca0
00d56dea  498913                  MOV qword ptr [R11],RDX
00d56ded  488d1549033e00          LEA RDX,[0x113713d]
00d56df4  488910                  MOV qword ptr [RAX],RDX
00d56df7  488d0562542300          LEA RAX,[0xf8c260]
00d56dfe  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d56e06  488d0dbc583a00          LEA RCX,[0x10fc6c9]
00d56e0d  bf0e000000              MOV EDI,0xe
00d56e12  e849106cff              CALL 0x00417e60
00d56e17  48c7400868000000        MOV qword ptr [RAX + 0x8],0x68
00d56e1f  833dba27540100          CMP dword ptr [0x022995e0],0x0
00d56e26  740b                    JZ 0x00d56e33
00d56e28  488b10                  MOV RDX,qword ptr [RAX]
00d56e2b  e870ce71ff              CALL 0x00473ca0
00d56e30  498913                  MOV qword ptr [R11],RDX
00d56e33  488d15e5213e00          LEA RDX,[0x113901f]
00d56e3a  488910                  MOV qword ptr [RAX],RDX
00d56e3d  488d051c542300          LEA RAX,[0xf8c260]
00d56e44  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d56e4c  488d0d84583a00          LEA RCX,[0x10fc6d7]
00d56e53  bf0e000000              MOV EDI,0xe
00d56e58  e803106cff              CALL 0x00417e60
00d56e5d  48c7400832000000        MOV qword ptr [RAX + 0x8],0x32
00d56e65  833d7427540100          CMP dword ptr [0x022995e0],0x0
00d56e6c  740b                    JZ 0x00d56e79
00d56e6e  488b08                  MOV RCX,qword ptr [RAX]
00d56e71  e82ace71ff              CALL 0x00473ca0
00d56e76  49890b                  MOV qword ptr [R11],RCX
00d56e79  488d0dd3323d00          LEA RCX,[0x112a153]
00d56e80  488908                  MOV qword ptr [RAX],RCX
00d56e83  e8b8f7ffff              CALL 0x00d56640
00d56e88  4889d9                  MOV RCX,RBX
00d56e8b  488d3d623b3b00          LEA RDI,[0x110a9f4]
00d56e92  be19000000              MOV ESI,0x19
00d56e97  4889c3                  MOV RBX,RAX
00d56e9a  31c0                    XOR EAX,EAX
00d56e9c  0f1f4000                NOP dword ptr [RAX]
00d56ea0  e8db2570ff              CALL 0x00459480
00d56ea5  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d56eaa  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d56eb2  488d0dd02e3a00          LEA RCX,[0x10f9d89]
00d56eb9  bf0c000000              MOV EDI,0xc
00d56ebe  488d059b532300          LEA RAX,[0xf8c260]
00d56ec5  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d56ecd  e88e0f6cff              CALL 0x00417e60
00d56ed2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d56ed7  48894808                MOV qword ptr [RAX + 0x8],RCX
00d56edb  833dfe26540100          CMP dword ptr [0x022995e0],0x0
00d56ee2  750a                    JNZ 0x00d56eee
00d56ee4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d56eec  eb17                    JMP 0x00d56f05
00d56eee  e8cdcd71ff              CALL 0x00473cc0
00d56ef3  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d56efb  49890b                  MOV qword ptr [R11],RCX
00d56efe  488b10                  MOV RDX,qword ptr [RAX]
00d56f01  49895308                MOV qword ptr [R11 + 0x8],RDX
00d56f05  488908                  MOV qword ptr [RAX],RCX
00d56f08  e833f7ffff              CALL 0x00d56640
00d56f0d  4889d9                  MOV RCX,RBX
00d56f10  488d3ddd3a3b00          LEA RDI,[0x110a9f4]
00d56f17  be19000000              MOV ESI,0x19
00d56f1c  4889c3                  MOV RBX,RAX
00d56f1f  31c0                    XOR EAX,EAX
00d56f21  e85a2570ff              CALL 0x00459480
00d56f26  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d56f2e  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d56f33  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00d56f3b  488bbc2460050000        MOV RDI,qword ptr [RSP + 0x560]
00d56f43  488d0516532300          LEA RAX,[0xf8c260]
00d56f4a  488d9c2448010000        LEA RBX,[RSP + 0x148]
00d56f52  e8290b6cff              CALL 0x00417a80
00d56f57  885c2436                MOV byte ptr [RSP + 0x36],BL
00d56f5b  488b08                  MOV RCX,qword ptr [RAX]
00d56f5e  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d56f66  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d56f6a  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d56f6f  488d050f383a00          LEA RAX,[0x10fa785]
00d56f76  bb0c000000              MOV EBX,0xc
00d56f7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d56f80  e8dbf6ffff              CALL 0x00d56660
00d56f85  488d1d341e5401          LEA RBX,[0x2298dc0]
00d56f8c  4889c1                  MOV RCX,RAX
00d56f8f  488d051a98da00          LEA RAX,[0x1b007b0]
00d56f96  e8c57a7eff              CALL 0x0053ea60
00d56f9b  48898c2428050000        MOV qword ptr [RSP + 0x528],RCX
00d56fa3  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d56fa8  0fb64c2436              MOVZX ECX,byte ptr [RSP + 0x36]
00d56fad  0fb6c9                  MOVZX ECX,CL
00d56fb0  4885c9                  TEST RCX,RCX
00d56fb3  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d56fbb  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d56fc3  480f45ca                CMOVNZ RCX,RDX
00d56fc7  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d56fcf  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d56fd4  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d56fd9  480f45fa                CMOVNZ RDI,RDX
00d56fdd  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d56fe2  488d350e2f3900          LEA RSI,[0x10e9ef7]
00d56fe9  41b804000000            MOV R8D,0x4
00d56fef  e84c12fbff              CALL 0x00d08240
00d56ff4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d56ffc  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d57001  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d57006  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00d5700e  e8ad8d6bff              CALL 0x0040fdc0
00d57013  488d1dc6231d00          LEA RBX,[0xf293e0]
00d5701a  4889c1                  MOV RCX,RAX
00d5701d  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d57025  e85615fbff              CALL 0x00d08580
00d5702a  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d57032  90                      NOP
00d57033  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00d5703b  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d5703f  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d57043  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d5704b  90                      NOP
00d5704c  90                      NOP
00d5704d  bb0c000000              MOV EBX,0xc
00d57052  488d05442b3a00          LEA RAX,[0x10f9b9d]
00d57059  e8a2a29eff              CALL 0x00741300
00d5705e  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d57066  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d5706b  488d058e671f00          LEA RAX,[0xf4d800]
00d57072  e809b36bff              CALL 0x00412380
00d57077  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d5707f  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d57087  488d0dfa703a00          LEA RCX,[0x10fe188]
00d5708e  488908                  MOV qword ptr [RAX],RCX
00d57091  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d57099  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d570a1  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d570a6  488d05b3182e00          LEA RAX,[0x1038960]
00d570ad  e8ae0d6cff              CALL 0x00417e60
00d570b2  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d570ba  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d570c2  833d1725540100          CMP dword ptr [0x022995e0],0x0
00d570c9  750a                    JNZ 0x00d570d5
00d570cb  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d570d3  eb17                    JMP 0x00d570ec
00d570d5  e8e6cb71ff              CALL 0x00473cc0
00d570da  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d570e2  49890b                  MOV qword ptr [R11],RCX
00d570e5  488b10                  MOV RDX,qword ptr [RAX]
00d570e8  49895308                MOV qword ptr [R11 + 0x8],RDX
00d570ec  488908                  MOV qword ptr [RAX],RCX
00d570ef  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d570f7  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d570fb  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d570ff  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d57107  90                      NOP
00d57108  90                      NOP
00d57109  488d05d43a3a00          LEA RAX,[0x10fabe4]
00d57110  bb0d000000              MOV EBX,0xd
00d57115  e8e6a19eff              CALL 0x00741300
00d5711a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d57122  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d57127  488d05d2661f00          LEA RAX,[0xf4d800]
00d5712e  e84db26bff              CALL 0x00412380
00d57133  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d5713b  48c74008d6010000        MOV qword ptr [RAX + 0x8],0x1d6
00d57143  488d0dd5833e00          LEA RCX,[0x113f51f]
00d5714a  488908                  MOV qword ptr [RAX],RCX
00d5714d  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d57155  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d5715d  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00d57162  488d05f7172e00          LEA RAX,[0x1038960]
00d57169  e8f20c6cff              CALL 0x00417e60
00d5716e  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d57176  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d5717e  833d5b24540100          CMP dword ptr [0x022995e0],0x0
00d57185  750a                    JNZ 0x00d57191
00d57187  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d5718f  eb17                    JMP 0x00d571a8
00d57191  e82acb71ff              CALL 0x00473cc0
00d57196  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d5719e  49890b                  MOV qword ptr [R11],RCX
00d571a1  488b10                  MOV RDX,qword ptr [RAX]
00d571a4  49895308                MOV qword ptr [R11 + 0x8],RDX
00d571a8  488908                  MOV qword ptr [RAX],RCX
00d571ab  48c784241001000000000000  MOV qword ptr [RSP + 0x110],0x0
00d571b7  488d05222e2800          LEA RAX,[0xfd9fe0]
00d571be  6690                    NOP
00d571c0  e8bbb16bff              CALL 0x00412380
00d571c5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d571cd  488d0dece5fcff          LEA RCX,[0xd257c0]
00d571d4  488908                  MOV qword ptr [RAX],RCX
00d571d7  488d0522bf2900          LEA RAX,[0xff3100]
00d571de  6690                    NOP
00d571e0  e89bb16bff              CALL 0x00412380
00d571e5  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d571ea  48894808                MOV qword ptr [RAX + 0x8],RCX
00d571ee  833deb23540100          CMP dword ptr [0x022995e0],0x0
00d571f5  750b                    JNZ 0x00d57202
00d571f7  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d571ff  90                      NOP
00d57200  eb10                    JMP 0x00d57212
00d57202  e899ca71ff              CALL 0x00473ca0
00d57207  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d5720f  498913                  MOV qword ptr [R11],RDX
00d57212  488910                  MOV qword ptr [RAX],RDX
00d57215  48c740180c000000        MOV qword ptr [RAX + 0x18],0xc
00d5721d  488d1561353a00          LEA RDX,[0x10fa785]
00d57224  48895010                MOV qword ptr [RAX + 0x10],RDX
00d57228  833db123540100          CMP dword ptr [0x022995e0],0x0
00d5722f  750f                    JNZ 0x00d57240
00d57231  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d57239  eb1d                    JMP 0x00d57258
00d57240  e87bca71ff              CALL 0x00473cc0
00d57245  498903                  MOV qword ptr [R11],RAX
00d57248  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d57250  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d57254  4d894308                MOV qword ptr [R11 + 0x8],R8
00d57258  48894208                MOV qword ptr [RDX + 0x8],RAX
00d5725c  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00d57264  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d5726c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d57273  4c8d4301                LEA R8,[RBX + 0x1]
00d57277  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d5727e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d57285  4c39c1                  CMP RCX,R8
00d57288  7323                    JNC 0x00d572ad
00d5728a  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d5728f  4c89c3                  MOV RBX,R8
00d57292  bf01000000              MOV EDI,0x1
00d57297  488d3582d52200          LEA RSI,[0xf84820]
00d5729e  6690                    NOP
00d572a0  e83be46fff              CALL 0x004556e0
00d572a5  4989d8                  MOV R8,RBX
00d572a8  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d572ad  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d572b2  4c89442470              MOV qword ptr [RSP + 0x70],R8
00d572b7  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d572bf  4889da                  MOV RDX,RBX
00d572c2  4829cb                  SUB RBX,RCX
00d572c5  4929d0                  SUB R8,RDX
00d572c8  48c1e203                SHL RDX,0x3
00d572cc  48c1fb3f                SAR RBX,0x3f
00d572d0  4821da                  AND RDX,RBX
00d572d3  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d572d7  488dbc2410010000        LEA RDI,[RSP + 0x110]
00d572df  be01000000              MOV ESI,0x1
00d572e4  488d0535d52200          LEA RAX,[0xf84820]
00d572eb  4c89c1                  MOV RCX,R8
00d572ee  e86d196cff              CALL 0x00418c60
00d572f3  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d572f8  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d57300  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d57307  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d5730c  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d57313  833dc622540100          CMP dword ptr [0x022995e0],0x0
00d5731a  750a                    JNZ 0x00d57326
00d5731c  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d57324  eb1b                    JMP 0x00d57341
00d57326  e895c971ff              CALL 0x00473cc0
00d5732b  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d57333  49890b                  MOV qword ptr [R11],RCX
00d57336  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d5733d  49895308                MOV qword ptr [R11 + 0x8],RDX
00d57341  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d57348  e81332fbff              CALL 0x00d0a560
00d5734d  4885ff                  TEST RDI,RDI
00d57350  0f849e010000            JZ 0x00d574f4
00d57356  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d5735e  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d57363  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d57367  4889f0                  MOV RAX,RSI
00d5736a  ffd1                    CALL RCX
00d5736c  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d57374  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d57379  488d0500811f00          LEA RAX,[0xf4f480]
00d57380  e8fbaf6bff              CALL 0x00412380
00d57385  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d5738d  488d0d2c311e00          LEA RCX,[0xf3a4c0]
00d57394  488908                  MOV qword ptr [RAX],RCX
00d57397  488d1582e6d900          LEA RDX,[0x1af5a20]
00d5739e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d573a2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d573a7  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d573af  e86c896bff              CALL 0x0040fd20
00d573b4  488d0d05311e00          LEA RCX,[0xf3a4c0]
00d573bb  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d573c3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d573c7  833d1222540100          CMP dword ptr [0x022995e0],0x0
00d573ce  7410                    JZ 0x00d573e0
00d573d0  e8ebc871ff              CALL 0x00473cc0
00d573d5  498903                  MOV qword ptr [R11],RAX
00d573d8  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d573dc  49897308                MOV qword ptr [R11 + 0x8],RSI
00d573e0  48894218                MOV qword ptr [RDX + 0x18],RAX
00d573e4  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d573ec  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d573f4  e827896bff              CALL 0x0040fd20
00d573f9  488d0dc0301e00          LEA RCX,[0xf3a4c0]
00d57400  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d57408  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d5740c  833dcd21540100          CMP dword ptr [0x022995e0],0x0
00d57413  7410                    JZ 0x00d57425
00d57415  e8a6c871ff              CALL 0x00473cc0
00d5741a  498903                  MOV qword ptr [R11],RAX
00d5741d  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d57421  4d894308                MOV qword ptr [R11 + 0x8],R8
00d57425  48894228                MOV qword ptr [RDX + 0x28],RAX
00d57429  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00d57431  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00d57439  4889d1                  MOV RCX,RDX
00d5743c  bf03000000              MOV EDI,0x3
00d57441  4889fe                  MOV RSI,RDI
00d57444  e8574afcff              CALL 0x00d1bea0
00d57449  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d5744e  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d57456  488d0d37cf3a00          LEA RCX,[0x1104394]
00d5745d  bf14000000              MOV EDI,0x14
00d57462  e8d9fdcfff              CALL 0x00a57240
00d57467  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d5746f  4c8b02                  MOV R8,qword ptr [RDX]
00d57472  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00d57476  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d5747a  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00d57482  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00d5748a  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d57492  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d5749a  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00d574a2  48c7442438dd270000      MOV qword ptr [RSP + 0x38],0x27dd
00d574ab  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d574b0  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00d574b8  4c8b02                  MOV R8,qword ptr [RDX]
00d574bb  41ffd0                  CALL R8
00d574be  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d574c3  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d574cb  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d574d3  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d574db  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d574e3  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d574eb  4881c430050000          ADD RSP,0x530
00d574f2  5d                      POP RBP
00d574f3  c3                      RET
00d574f4  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d574f9  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d57501  488d3dd8991c00          LEA RDI,[0xf20ee0]
00d57508  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00d57510  e8eb3e7cff              CALL 0x0051b400
00d57515  4885c0                  TEST RAX,RAX
00d57518  0f84c9010000            JZ 0x00d576e7
00d5751e  488d055b7f1f00          LEA RAX,[0xf4f480]
00d57525  e856ae6bff              CALL 0x00412380
00d5752a  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d57532  488d0d872f1e00          LEA RCX,[0xf3a4c0]
00d57539  488908                  MOV qword ptr [RAX],RCX
00d5753c  488d15ede4d900          LEA RDX,[0x1af5a30]
00d57543  48895008                MOV qword ptr [RAX + 0x8],RDX
00d57547  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d5754f  31c0                    XOR EAX,EAX
00d57551  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d57556  e8a52270ff              CALL 0x00459800
00d5755b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d57560  e8bb876bff              CALL 0x0040fd20
00d57565  488d0d542f1e00          LEA RCX,[0xf3a4c0]
00d5756c  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d57574  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d57578  833d6120540100          CMP dword ptr [0x022995e0],0x0
00d5757f  90                      NOP
00d57580  7410                    JZ 0x00d57592
00d57582  e839c771ff              CALL 0x00473cc0
00d57587  498903                  MOV qword ptr [R11],RAX
00d5758a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d5758e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d57592  48894218                MOV qword ptr [RDX + 0x18],RAX
00d57596  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d5759e  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d575a6  e875876bff              CALL 0x0040fd20
00d575ab  488d0d0e2f1e00          LEA RCX,[0xf3a4c0]
00d575b2  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d575ba  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d575be  833d1b20540100          CMP dword ptr [0x022995e0],0x0
00d575c5  7410                    JZ 0x00d575d7
00d575c7  e8f4c671ff              CALL 0x00473cc0
00d575cc  498903                  MOV qword ptr [R11],RAX
00d575cf  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d575d3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d575d7  48894228                MOV qword ptr [RDX + 0x28],RAX
00d575db  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00d575e3  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00d575eb  4889d1                  MOV RCX,RDX
00d575ee  bf03000000              MOV EDI,0x3
00d575f3  4889fe                  MOV RSI,RDI
00d575f6  e8a548fcff              CALL 0x00d1bea0
00d575fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d57600  e81b0cd0ff              CALL 0x00a58220
00d57605  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d5760d  488d056ce52a00          LEA RAX,[0x1005b80]
00d57614  e867ad6bff              CALL 0x00412380
00d57619  48c7400823000000        MOV qword ptr [RAX + 0x8],0x23
00d57621  488d1564193c00          LEA RDX,[0x1118f8c]
00d57628  488910                  MOV qword ptr [RAX],RDX
00d5762b  833dae1f540100          CMP dword ptr [0x022995e0],0x0
00d57632  750c                    JNZ 0x00d57640
00d57634  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d5763c  eb12                    JMP 0x00d57650
00d57640  e85bc671ff              CALL 0x00473ca0
00d57645  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d5764d  49890b                  MOV qword ptr [R11],RCX
00d57650  48894810                MOV qword ptr [RAX + 0x10],RCX
00d57654  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d5765c  488b19                  MOV RBX,qword ptr [RCX]
00d5765f  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00d57663  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00d57667  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d5766f  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00d57677  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d5767f  488d0d9aeed900          LEA RCX,[0x1af6520]
00d57686  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d5768e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d57696  48c7442438de270000      MOV qword ptr [RSP + 0x38],0x27de
00d5769f  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d576a4  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00d576ac  488b02                  MOV RAX,qword ptr [RDX]
00d576af  ffd0                    CALL RAX
00d576b1  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d576b6  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d576be  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d576c6  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d576ce  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d576d6  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d576de  4881c430050000          ADD RSP,0x530
00d576e5  5d                      POP RBP
00d576e6  c3                      RET
00d576e7  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d576ef  488b08                  MOV RCX,qword ptr [RAX]
00d576f2  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d576f6  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00d576fa  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00d57702  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00d5770a  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d57712  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d5771b  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d57724  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d57729  488b942428050000        MOV RDX,qword ptr [RSP + 0x528]
00d57731  488b02                  MOV RAX,qword ptr [RDX]
00d57734  ffd0                    CALL RAX
00d57736  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d5773b  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d57743  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d5774b  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00d57753  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d5775b  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00d57763  4881c430050000          ADD RSP,0x530
00d5776a  5d                      POP RBP
00d5776b  c3                      RET
00d577a7  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d577ac  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d577b1  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d577b6  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d577bb  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d577c0  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d577c5  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d577ca  e811a671ff              CALL 0x00471de0
00d577cf  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d577d4  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d577d9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d577de  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d577e3  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d577e8  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d577ed  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d577f2  e989efffff              JMP 0x00d56780
