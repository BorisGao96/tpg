// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles
// function_id: FUNC-0xd3d960
// entry: 0xd3d960  body_end(excl): 0xd3e456
// instructions: 482

00d3d960  4c8da424e8feffff        LEA R12,[RSP + -0x118]
00d3d968  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3d96c  0f86a90a0000            JBE 0x00d3e41b
00d3d972  55                      PUSH RBP
00d3d973  4889e5                  MOV RBP,RSP
00d3d976  4881ec90010000          SUB RSP,0x190
00d3d97d  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d3d986  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00d3d98e  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d3d996  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3d99b  48c784241801000000000000  MOV qword ptr [RSP + 0x118],0x0
00d3d9a7  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d3d9b0  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d3d9b9  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3d9c2  4889d8                  MOV RAX,RBX
00d3d9c5  4889cb                  MOV RBX,RCX
00d3d9c8  e893dffdff              CALL 0x00d1b960
00d3d9cd  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d3d9d5  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d3d9de  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d3d9e7  488d0dd2ca1f00          LEA RCX,[0xf3a4c0]
00d3d9ee  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d3d9f6  488d15237ddb00          LEA RDX,[0x1af5720]
00d3d9fd  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00d3da05  bb20000000              MOV EBX,0x20
00d3da0a  488d05946e3d00          LEA RAX,[0x11148a5]
00d3da11  e80a236dff              CALL 0x0040fd20
00d3da16  488d0da3ca1f00          LEA RCX,[0xf3a4c0]
00d3da1d  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00d3da25  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d3da2d  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d3da35  488d9c2460010000        LEA RBX,[RSP + 0x160]
00d3da3d  bf02000000              MOV EDI,0x2
00d3da42  4889f9                  MOV RCX,RDI
00d3da45  e8f66ed9ff              CALL 0x00ad4940
00d3da4a  488d05cf063000          LEA RAX,[0x103e120]
00d3da51  e82a496dff              CALL 0x00412380
00d3da56  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d3da5e  90                      NOP
00d3da5f  488d1d5ab35501          LEA RBX,[0x2298dc0]
00d3da66  488d0df7b83a00          LEA RCX,[0x10e9364]
00d3da6d  bf03000000              MOV EDI,0x3
00d3da72  488d352c6e3d00          LEA RSI,[0x11148a5]
00d3da79  41b820000000            MOV R8D,0x20
00d3da7f  4531c9                  XOR R9D,R9D
00d3da82  4531d2                  XOR R10D,R10D
00d3da85  488d05242ddc00          LEA RAX,[0x1b007b0]
00d3da8c  e8ef2ea6ff              CALL 0x007a0980
00d3da91  4885db                  TEST RBX,RBX
00d3da94  0f842e010000            JZ 0x00d3dbc8
00d3da9a  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d3da9f  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d3daa4  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3daa8  4889c8                  MOV RAX,RCX
00d3daab  ffd2                    CALL RDX
00d3daad  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3dab5  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3daba  488d055fe82000          LEA RAX,[0xf4c320]
00d3dac1  e8ba486dff              CALL 0x00412380
00d3dac6  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d3dace  488d0debc91f00          LEA RCX,[0xf3a4c0]
00d3dad5  488908                  MOV qword ptr [RAX],RCX
00d3dad8  488d15517cdb00          LEA RDX,[0x1af5730]
00d3dadf  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3dae3  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3dae8  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d3daf0  e82b226dff              CALL 0x0040fd20
00d3daf5  488d0dc4c91f00          LEA RCX,[0xf3a4c0]
00d3dafc  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d3db04  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3db08  833dd1ba550100          CMP dword ptr [0x022995e0],0x0
00d3db0f  7410                    JZ 0x00d3db21
00d3db11  e8aa6173ff              CALL 0x00473cc0
00d3db16  498903                  MOV qword ptr [R11],RAX
00d3db19  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3db1d  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3db21  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3db25  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3db2d  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3db35  4889d1                  MOV RCX,RDX
00d3db38  bf02000000              MOV EDI,0x2
00d3db3d  4889fe                  MOV RSI,RDI
00d3db40  e85be3fdff              CALL 0x00d1bea0
00d3db45  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d3db4a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3db4f  488d0d67c53e00          LEA RCX,[0x112a0bd]
00d3db56  bf32000000              MOV EDI,0x32
00d3db5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3db60  e8db96d1ff              CALL 0x00a57240
00d3db65  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3db6e  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3db7a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3db82  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00d3db8a  48c7442448362a0000      MOV qword ptr [RSP + 0x48],0x2a36
00d3db93  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3db9b  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00d3dba3  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3dbab  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3dbb3  4889de                  MOV RSI,RBX
00d3dbb6  41b8362a0000            MOV R8D,0x2a36
00d3dbbc  4889d3                  MOV RBX,RDX
00d3dbbf  4881c490010000          ADD RSP,0x190
00d3dbc6  5d                      POP RBP
00d3dbc7  c3                      RET
00d3dbc8  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d3dbd0  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d3dbd4  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d3dbdc  90                      NOP
00d3dbdd  bb0d000000              MOV EBX,0xd
00d3dbe2  488d05fbcf3b00          LEA RAX,[0x10fabe4]
00d3dbe9  e81237a0ff              CALL 0x00741300
00d3dbee  4889c1                  MOV RCX,RAX
00d3dbf1  4889df                  MOV RDI,RBX
00d3dbf4  488d0565ad2f00          LEA RAX,[0x1038960]
00d3dbfb  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d3dc03  e858a26dff              CALL 0x00417e60
00d3dc08  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3dc0c  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d3dc10  48ffc3                  INC RBX
00d3dc13  488b10                  MOV RDX,qword ptr [RAX]
00d3dc16  4839d9                  CMP RCX,RBX
00d3dc19  734c                    JNC 0x00d3dc67
00d3dc1b  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d3dc23  4889d0                  MOV RAX,RDX
00d3dc26  bf01000000              MOV EDI,0x1
00d3dc2b  488d358ec81f00          LEA RSI,[0xf3a4c0]
00d3dc32  e8a97a71ff              CALL 0x004556e0
00d3dc37  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3dc3f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3dc43  833d96b9550100          CMP dword ptr [0x022995e0],0x0
00d3dc4a  740f                    JZ 0x00d3dc5b
00d3dc4c  e86f6073ff              CALL 0x00473cc0
00d3dc51  498903                  MOV qword ptr [R11],RAX
00d3dc54  488b0a                  MOV RCX,qword ptr [RDX]
00d3dc57  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d3dc5b  488902                  MOV qword ptr [RDX],RAX
00d3dc5e  4889c1                  MOV RCX,RAX
00d3dc61  4889d0                  MOV RAX,RDX
00d3dc64  4889ca                  MOV RDX,RCX
00d3dc67  48895808                MOV qword ptr [RAX + 0x8],RBX
00d3dc6b  488d4bff                LEA RCX,[RBX + -0x1]
00d3dc6f  48c1e104                SHL RCX,0x4
00d3dc73  48c7440a083a000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3a
00d3dc7c  833d5db9550100          CMP dword ptr [0x022995e0],0x0
00d3dc83  740c                    JZ 0x00d3dc91
00d3dc85  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d3dc89  e8126073ff              CALL 0x00473ca0
00d3dc8e  498933                  MOV qword ptr [R11],RSI
00d3dc91  488d35a81d3f00          LEA RSI,[0x112fa40]
00d3dc98  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d3dc9c  90                      NOP
00d3dc9d  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d3dca5  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3dcad  e8ae3ca2ff              CALL 0x00761960
00d3dcb2  4885db                  TEST RBX,RBX
00d3dcb5  0f85f5050000            JNZ 0x00d3e2b0
00d3dcbb  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d3dcc3  0f84a8030000            JZ 0x00d3e071
00d3dcc9  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d3dcd1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3dcd5  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3dcd9  8402                    TEST byte ptr [RDX],AL
00d3dcdb  48c784244801000000000000  MOV qword ptr [RSP + 0x148],0x0
00d3dce7  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00d3dcf0  488d35c9070000          LEA RSI,[0xd3e4c0]
00d3dcf7  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00d3dcff  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00d3dd07  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d3dd0f  488d8c2448010000        LEA RCX,[RSP + 0x148]
00d3dd17  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d3dd1f  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d3dd24  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3dd28  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3dd2c  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00d3dd34  488d05657d2600          LEA RAX,[0xfa5aa0]
00d3dd3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3dd40  e83b216dff              CALL 0x0040fe80
00d3dd45  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d3dd4d  e8ce3d74ff              CALL 0x00481b20
00d3dd52  4885ff                  TEST RDI,RDI
00d3dd55  0f8443010000            JZ 0x00d3de9e
00d3dd5b  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d3dd60  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00d3dd68  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3dd6c  4889f0                  MOV RAX,RSI
00d3dd6f  ffd1                    CALL RCX
00d3dd71  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3dd79  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3dd7e  488d059be52000          LEA RAX,[0xf4c320]
00d3dd85  e8f6456dff              CALL 0x00412380
00d3dd8a  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d3dd92  488d0d27c71f00          LEA RCX,[0xf3a4c0]
00d3dd99  488908                  MOV qword ptr [RAX],RCX
00d3dd9c  488d15ad79db00          LEA RDX,[0x1af5750]
00d3dda3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3dda7  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3ddac  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d3ddb4  e8671f6dff              CALL 0x0040fd20
00d3ddb9  488d0d00c71f00          LEA RCX,[0xf3a4c0]
00d3ddc0  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d3ddc8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3ddcc  833d0db8550100          CMP dword ptr [0x022995e0],0x0
00d3ddd3  7410                    JZ 0x00d3dde5
00d3ddd5  e8e65e73ff              CALL 0x00473cc0
00d3ddda  498903                  MOV qword ptr [R11],RAX
00d3dddd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3dde1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3dde5  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3dde9  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3ddf1  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3ddf9  4889d1                  MOV RCX,RDX
00d3ddfc  bf02000000              MOV EDI,0x2
00d3de01  4889fe                  MOV RSI,RDI
00d3de04  e897e0fdff              CALL 0x00d1bea0
00d3de09  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d3de0e  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d3de16  488d0d87373e00          LEA RCX,[0x11215a4]
00d3de1d  bf29000000              MOV EDI,0x29
00d3de22  e81994d1ff              CALL 0x00a57240
00d3de27  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3de30  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3de3c  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3de44  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00d3de4c  48c7442448382a0000      MOV qword ptr [RSP + 0x48],0x2a38
00d3de55  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3de5a  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00d3de62  4c8b02                  MOV R8,qword ptr [RDX]
00d3de65  41ffd0                  CALL R8
00d3de68  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3de6d  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3de75  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00d3de7d  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d3de85  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3de8d  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3de95  4881c490010000          ADD RSP,0x190
00d3de9c  5d                      POP RBP
00d3de9d  c3                      RET
00d3de9e  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d3dea6  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d3deab  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d3deb3  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d3deb7  e8a487a7ff              CALL 0x007b6660
00d3debc  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3dec4  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3dec9  488d05b0152100          LEA RAX,[0xf4f480]
00d3ded0  e8ab446dff              CALL 0x00412380
00d3ded5  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d3dedd  488d0ddcc51f00          LEA RCX,[0xf3a4c0]
00d3dee4  488908                  MOV qword ptr [RAX],RCX
00d3dee7  488d157278db00          LEA RDX,[0x1af5760]
00d3deee  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3def2  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3def7  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d3deff  90                      NOP
00d3df00  e81b1e6dff              CALL 0x0040fd20
00d3df05  488d0db4c51f00          LEA RCX,[0xf3a4c0]
00d3df0c  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d3df14  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3df18  833dc1b6550100          CMP dword ptr [0x022995e0],0x0
00d3df1f  90                      NOP
00d3df20  7410                    JZ 0x00d3df32
00d3df22  e8995d73ff              CALL 0x00473cc0
00d3df27  498903                  MOV qword ptr [R11],RAX
00d3df2a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d3df2e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3df32  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3df36  31c0                    XOR EAX,EAX
00d3df38  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3df40  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d3df45  e8b6b871ff              CALL 0x00459800
00d3df4a  e8d11d6dff              CALL 0x0040fd20
00d3df4f  488d156ac51f00          LEA RDX,[0xf3a4c0]
00d3df56  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d3df5e  48895120                MOV qword ptr [RCX + 0x20],RDX
00d3df62  833d77b6550100          CMP dword ptr [0x022995e0],0x0
00d3df69  7410                    JZ 0x00d3df7b
00d3df6b  e8505d73ff              CALL 0x00473cc0
00d3df70  498903                  MOV qword ptr [R11],RAX
00d3df73  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d3df77  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3df7b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d3df7f  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3df87  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3df8f  bf03000000              MOV EDI,0x3
00d3df94  4889fe                  MOV RSI,RDI
00d3df97  e804dffdff              CALL 0x00d1bea0
00d3df9c  0f1f4000                NOP dword ptr [RAX]
00d3dfa0  e87ba2d1ff              CALL 0x00a58220
00d3dfa5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d3dfad  488d05cc7b2c00          LEA RAX,[0x1005b80]
00d3dfb4  e8c7436dff              CALL 0x00412380
00d3dfb9  48c740082e000000        MOV qword ptr [RAX + 0x8],0x2e
00d3dfc1  488d15d28c3e00          LEA RDX,[0x1126c9a]
00d3dfc8  488910                  MOV qword ptr [RAX],RDX
00d3dfcb  833d0eb6550100          CMP dword ptr [0x022995e0],0x0
00d3dfd2  750c                    JNZ 0x00d3dfe0
00d3dfd4  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d3dfdc  eb12                    JMP 0x00d3dff0
00d3dfe0  e8bb5c73ff              CALL 0x00473ca0
00d3dfe5  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d3dfed  49890b                  MOV qword ptr [R11],RCX
00d3dff0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d3dff4  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3dffd  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3e009  488d0d1085db00          LEA RCX,[0x1af6520]
00d3e010  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d3e018  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3e020  48c7442448382a0000      MOV qword ptr [RSP + 0x48],0x2a38
00d3e029  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3e02e  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00d3e036  488b02                  MOV RAX,qword ptr [RDX]
00d3e039  ffd0                    CALL RAX
00d3e03b  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3e040  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3e048  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3e050  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00d3e058  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d3e060  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3e068  4881c490010000          ADD RSP,0x190
00d3e06f  5d                      POP RBP
00d3e070  c3                      RET
00d3e071  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3e075  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3e079  8402                    TEST byte ptr [RDX],AL
00d3e07b  48c784243001000000000000  MOV qword ptr [RSP + 0x130],0x0
00d3e087  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00d3e090  488d35c9030000          LEA RSI,[0xd3e460]
00d3e097  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00d3e09f  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00d3e0a7  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d3e0af  488d8c2430010000        LEA RCX,[RSP + 0x130]
00d3e0b7  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00d3e0bf  c644244702              MOV byte ptr [RSP + 0x47],0x2
00d3e0c4  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3e0c8  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3e0cc  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d3e0d4  488d05c5792600          LEA RAX,[0xfa5aa0]
00d3e0db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3e0e0  e89b1d6dff              CALL 0x0040fe80
00d3e0e5  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d3e0ed  e82e3a74ff              CALL 0x00481b20
00d3e0f2  4885ff                  TEST RDI,RDI
00d3e0f5  0f8443010000            JZ 0x00d3e23e
00d3e0fb  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d3e100  4889b424a8000000        MOV qword ptr [RSP + 0xa8],RSI
00d3e108  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3e10c  4889f0                  MOV RAX,RSI
00d3e10f  ffd1                    CALL RCX
00d3e111  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3e119  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3e11e  488d05fbe12000          LEA RAX,[0xf4c320]
00d3e125  e856426dff              CALL 0x00412380
00d3e12a  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d3e132  488d0d87c31f00          LEA RCX,[0xf3a4c0]
00d3e139  488908                  MOV qword ptr [RAX],RCX
00d3e13c  488d150d76db00          LEA RDX,[0x1af5750]
00d3e143  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3e147  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3e14c  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d3e154  e8c71b6dff              CALL 0x0040fd20
00d3e159  488d0d60c31f00          LEA RCX,[0xf3a4c0]
00d3e160  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d3e168  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3e16c  833d6db4550100          CMP dword ptr [0x022995e0],0x0
00d3e173  7410                    JZ 0x00d3e185
00d3e175  e8465b73ff              CALL 0x00473cc0
00d3e17a  498903                  MOV qword ptr [R11],RAX
00d3e17d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3e181  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3e185  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3e189  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3e191  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3e199  4889d1                  MOV RCX,RDX
00d3e19c  bf02000000              MOV EDI,0x2
00d3e1a1  4889fe                  MOV RSI,RDI
00d3e1a4  e8f7dcfdff              CALL 0x00d1bea0
00d3e1a9  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3e1ae  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d3e1b6  488d0de7333e00          LEA RCX,[0x11215a4]
00d3e1bd  bf29000000              MOV EDI,0x29
00d3e1c2  e87990d1ff              CALL 0x00a57240
00d3e1c7  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3e1d0  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3e1dc  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3e1e4  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00d3e1ec  48c7442448382a0000      MOV qword ptr [RSP + 0x48],0x2a38
00d3e1f5  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3e1fa  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00d3e202  4c8b02                  MOV R8,qword ptr [RDX]
00d3e205  41ffd0                  CALL R8
00d3e208  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3e20d  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3e215  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3e21d  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00d3e225  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d3e22d  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3e235  4881c490010000          ADD RSP,0x190
00d3e23c  5d                      POP RBP
00d3e23d  c3                      RET
00d3e23e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3e246  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3e24e  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d3e256  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d3e25f  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3e268  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3e26d  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00d3e275  488b02                  MOV RAX,qword ptr [RDX]
00d3e278  ffd0                    CALL RAX
00d3e27a  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3e27f  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3e287  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3e28f  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00d3e297  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d3e29f  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3e2a7  4881c490010000          ADD RSP,0x190
00d3e2ae  5d                      POP RBP
00d3e2af  c3                      RET
00d3e2b0  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d3e2b5  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d3e2bd  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3e2c1  4889c8                  MOV RAX,RCX
00d3e2c4  ffd2                    CALL RDX
00d3e2c6  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3e2ce  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3e2d3  488d0546e02000          LEA RAX,[0xf4c320]
00d3e2da  e8a1406dff              CALL 0x00412380
00d3e2df  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d3e2e7  488d0dd2c11f00          LEA RCX,[0xf3a4c0]
00d3e2ee  488908                  MOV qword ptr [RAX],RCX
00d3e2f1  488d154874db00          LEA RDX,[0x1af5740]
00d3e2f8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3e2fc  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3e301  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d3e309  e8121a6dff              CALL 0x0040fd20
00d3e30e  488d0dabc11f00          LEA RCX,[0xf3a4c0]
00d3e315  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d3e31d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3e321  833db8b2550100          CMP dword ptr [0x022995e0],0x0
00d3e328  7410                    JZ 0x00d3e33a
00d3e32a  e8915973ff              CALL 0x00473cc0
00d3e32f  498903                  MOV qword ptr [R11],RAX
00d3e332  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3e336  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3e33a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3e33e  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00d3e346  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d3e34e  4889d1                  MOV RCX,RDX
00d3e351  bf02000000              MOV EDI,0x2
00d3e356  4889fe                  MOV RSI,RDI
00d3e359  e842dbfdff              CALL 0x00d1bea0
00d3e35e  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3e363  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d3e36b  488d0d0fb13e00          LEA RCX,[0x1129481]
00d3e372  bf31000000              MOV EDI,0x31
00d3e377  e8c48ed1ff              CALL 0x00a57240
00d3e37c  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3e385  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3e391  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3e399  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00d3e3a1  48c7442448372a0000      MOV qword ptr [RSP + 0x48],0x2a37
00d3e3aa  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d3e3b2  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00d3e3ba  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00d3e3c2  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00d3e3ca  4889de                  MOV RSI,RBX
00d3e3cd  41b8372a0000            MOV R8D,0x2a37
00d3e3d3  4889d3                  MOV RBX,RDX
00d3e3d6  4881c490010000          ADD RSP,0x190
00d3e3dd  5d                      POP RBP
00d3e3de  c3                      RET
00d3e41b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3e420  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3e425  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3e42a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3e42f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3e434  e8a73973ff              CALL 0x00471de0
00d3e439  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3e43e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3e443  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3e448  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3e44d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3e452  e909f5ffff              JMP 0x00d3d960
