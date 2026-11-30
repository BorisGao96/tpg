// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile
// function_id: FUNC-0xd3c860
// entry: 0xd3c860  body_end(excl): 0xd3d89e
// instructions: 730

00d3c860  4c8da42420feffff        LEA R12,[RSP + -0x1e0]
00d3c868  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3c86c  0f86d30f0000            JBE 0x00d3d845
00d3c872  55                      PUSH RBP
00d3c873  4889e5                  MOV RBP,RSP
00d3c876  4881ec58020000          SUB RSP,0x258
00d3c87d  4c89842490020000        MOV qword ptr [RSP + 0x290],R8
00d3c885  4c899424a0020000        MOV qword ptr [RSP + 0x2a0],R10
00d3c88d  4c898424d8010000        MOV qword ptr [RSP + 0x1d8],R8
00d3c895  4c898c2498020000        MOV qword ptr [RSP + 0x298],R9
00d3c89d  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00d3c8a5  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d3c8ad  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3c8b6  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3c8c2  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00d3c8cb  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d3c8d4  4889d8                  MOV RAX,RBX
00d3c8d7  4889cb                  MOV RBX,RCX
00d3c8da  e881f0fdff              CALL 0x00d1b960
00d3c8df  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00d3c8e7  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00d3c8f0  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00d3c8f9  488d0dc0db1f00          LEA RCX,[0xf3a4c0]
00d3c900  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00d3c908  488d15a18ddb00          LEA RDX,[0x1af56b0]
00d3c90f  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00d3c917  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d3c91f  488b32                  MOV RSI,qword ptr [RDX]
00d3c922  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00d3c926  4889f0                  MOV RAX,RSI
00d3c929  e8f2336dff              CALL 0x0040fd20
00d3c92e  488d0d8bdb1f00          LEA RCX,[0xf3a4c0]
00d3c935  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00d3c93d  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d3c945  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d3c94d  488d9c2438020000        LEA RBX,[RSP + 0x238]
00d3c955  bf02000000              MOV EDI,0x2
00d3c95a  4889f9                  MOV RCX,RDI
00d3c95d  0f1f00                  NOP dword ptr [RAX]
00d3c960  e8db7fd9ff              CALL 0x00ad4940
00d3c965  488d0574de2c00          LEA RAX,[0x100a7e0]
00d3c96c  e80f5a6dff              CALL 0x00412380
00d3c971  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d3c979  90                      NOP
00d3c97a  e801a3a0ff              CALL 0x00746c80
00d3c97f  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3c987  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3c98c  488d050df42c00          LEA RAX,[0x100bda0]
00d3c993  e8e8596dff              CALL 0x00412380
00d3c998  488d0dc1a4db00          LEA RCX,[0x1af6e60]
00d3c99f  488908                  MOV qword ptr [RAX],RCX
00d3c9a2  833d37cc550100          CMP dword ptr [0x022995e0],0x0
00d3c9a9  750a                    JNZ 0x00d3c9b5
00d3c9ab  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3c9b3  eb10                    JMP 0x00d3c9c5
00d3c9b5  e8e67273ff              CALL 0x00473ca0
00d3c9ba  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3c9c2  498913                  MOV qword ptr [R11],RDX
00d3c9c5  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3c9c9  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00d3c9ce  4c894018                MOV qword ptr [RAX + 0x18],R8
00d3c9d2  833d07cc550100          CMP dword ptr [0x022995e0],0x0
00d3c9d9  750a                    JNZ 0x00d3c9e5
00d3c9db  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00d3c9e3  eb10                    JMP 0x00d3c9f5
00d3c9e5  e8b67273ff              CALL 0x00473ca0
00d3c9ea  4c8b8424c8010000        MOV R8,qword ptr [RSP + 0x1c8]
00d3c9f2  4d8903                  MOV qword ptr [R11],R8
00d3c9f5  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3c9fd  4c894010                MOV qword ptr [RAX + 0x10],R8
00d3ca01  488d1d827c3b00          LEA RBX,[0x10f468a]
00d3ca08  b907000000              MOV ECX,0x7
00d3ca0d  488d3d4ddd3b00          LEA RDI,[0x10fa761]
00d3ca14  be0c000000              MOV ESI,0xc
00d3ca19  e842ada0ff              CALL 0x00747760
00d3ca1e  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d3ca26  488b02                  MOV RAX,qword ptr [RDX]
00d3ca29  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00d3ca2d  e8eed97fff              CALL 0x0053a420
00d3ca32  b904000000              MOV ECX,0x4
00d3ca37  4889c7                  MOV RDI,RAX
00d3ca3a  4889de                  MOV RSI,RBX
00d3ca3d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3ca45  488d1d9fd43a00          LEA RBX,[0x10e9eeb]
00d3ca4c  e80fa8a0ff              CALL 0x00747260
00d3ca51  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3ca59  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00d3ca61  488d0538902600          LEA RAX,[0xfa5aa0]
00d3ca68  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d3ca70  e80b346dff              CALL 0x0040fe80
00d3ca75  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00d3ca7d  4889c1                  MOV RCX,RAX
00d3ca80  488bbc2498020000        MOV RDI,qword ptr [RSP + 0x298]
00d3ca88  31f6                    XOR ESI,ESI
00d3ca8a  4531c0                  XOR R8D,R8D
00d3ca8d  4d89c1                  MOV R9,R8
00d3ca90  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3ca98  e8e34674ff              CALL 0x00481180
00d3ca9d  0f1f00                  NOP dword ptr [RAX]
00d3caa0  4885db                  TEST RBX,RBX
00d3caa3  0f8435010000            JZ 0x00d3cbde
00d3caa9  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d3caae  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d3cab6  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3caba  4889c8                  MOV RAX,RCX
00d3cabd  ffd2                    CALL RDX
00d3cabf  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3cac7  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3cacc  488d054df82000          LEA RAX,[0xf4c320]
00d3cad3  e8a8586dff              CALL 0x00412380
00d3cad8  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00d3cae0  488d0dd9d91f00          LEA RCX,[0xf3a4c0]
00d3cae7  488908                  MOV qword ptr [RAX],RCX
00d3caea  488d15cf8bdb00          LEA RDX,[0x1af56c0]
00d3caf1  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3caf5  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3cafa  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3cb02  e819326dff              CALL 0x0040fd20
00d3cb07  488d0db2d91f00          LEA RCX,[0xf3a4c0]
00d3cb0e  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00d3cb16  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3cb1a  833dbfca550100          CMP dword ptr [0x022995e0],0x0
00d3cb21  7410                    JZ 0x00d3cb33
00d3cb23  e8987173ff              CALL 0x00473cc0
00d3cb28  498903                  MOV qword ptr [R11],RAX
00d3cb2b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3cb2f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3cb33  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3cb37  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3cb3f  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3cb47  4889d1                  MOV RCX,RDX
00d3cb4a  bf02000000              MOV EDI,0x2
00d3cb4f  4889fe                  MOV RSI,RDI
00d3cb52  e849f3fdff              CALL 0x00d1bea0
00d3cb57  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d3cb5c  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d3cb64  488d0d723a3d00          LEA RCX,[0x11105dd]
00d3cb6b  bf1d000000              MOV EDI,0x1d
00d3cb70  e8cba6d1ff              CALL 0x00a57240
00d3cb75  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3cb7e  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3cb8a  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3cb92  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3cb9a  48c7442440312a0000      MOV qword ptr [RSP + 0x40],0x2a31
00d3cba3  e898f26fff              CALL 0x0043be40
00d3cba8  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3cbad  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3cbb5  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3cbbd  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3cbc5  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3cbcd  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3cbd5  4881c458020000          ADD RSP,0x258
00d3cbdc  5d                      POP RBP
00d3cbdd  c3                      RET
00d3cbde  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3cbe6  e835aca0ff              CALL 0x00747820
00d3cbeb  4885c0                  TEST RAX,RAX
00d3cbee  0f843a010000            JZ 0x00d3cd2e
00d3cbf4  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d3cbf9  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00d3cc01  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d3cc05  4889d8                  MOV RAX,RBX
00d3cc08  ffd1                    CALL RCX
00d3cc0a  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3cc12  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3cc17  488d0502f72000          LEA RAX,[0xf4c320]
00d3cc1e  6690                    NOP
00d3cc20  e85b576dff              CALL 0x00412380
00d3cc25  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00d3cc2d  488d0d8cd81f00          LEA RCX,[0xf3a4c0]
00d3cc34  488908                  MOV qword ptr [RAX],RCX
00d3cc37  488d15928adb00          LEA RDX,[0x1af56d0]
00d3cc3e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3cc42  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3cc47  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3cc4f  e8cc306dff              CALL 0x0040fd20
00d3cc54  488d0d65d81f00          LEA RCX,[0xf3a4c0]
00d3cc5b  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d3cc63  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3cc67  833d72c9550100          CMP dword ptr [0x022995e0],0x0
00d3cc6e  7410                    JZ 0x00d3cc80
00d3cc70  e84b7073ff              CALL 0x00473cc0
00d3cc75  498903                  MOV qword ptr [R11],RAX
00d3cc78  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3cc7c  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3cc80  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3cc84  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3cc8c  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3cc94  4889d1                  MOV RCX,RDX
00d3cc97  bf02000000              MOV EDI,0x2
00d3cc9c  4889fe                  MOV RSI,RDI
00d3cc9f  90                      NOP
00d3cca0  e8fbf1fdff              CALL 0x00d1bea0
00d3cca5  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3ccaa  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d3ccb2  488d0d904f3d00          LEA RCX,[0x1111c49]
00d3ccb9  bf1e000000              MOV EDI,0x1e
00d3ccbe  6690                    NOP
00d3ccc0  e87ba5d1ff              CALL 0x00a57240
00d3ccc5  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3ccce  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3ccda  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3cce2  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3ccea  48c7442440322a0000      MOV qword ptr [RSP + 0x40],0x2a32
00d3ccf3  e848f16fff              CALL 0x0043be40
00d3ccf8  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3ccfd  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3cd05  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3cd0d  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3cd15  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3cd1d  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3cd25  4881c458020000          ADD RSP,0x258
00d3cd2c  5d                      POP RBP
00d3cd2d  c3                      RET
00d3cd2e  488d05eb133000          LEA RAX,[0x103e120]
00d3cd35  e846566dff              CALL 0x00412380
00d3cd3a  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d3cd42  90                      NOP
00d3cd43  488d1d76c05501          LEA RBX,[0x2298dc0]
00d3cd4a  488d0da6d13a00          LEA RCX,[0x10e9ef7]
00d3cd51  bf04000000              MOV EDI,0x4
00d3cd56  488d35487b3d00          LEA RSI,[0x11148a5]
00d3cd5d  41b820000000            MOV R8D,0x20
00d3cd63  4c8d0d369ddb00          LEA R9,[0x1af6aa0]
00d3cd6a  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00d3cd72  488d05373adc00          LEA RAX,[0x1b007b0]
00d3cd79  e8023ca6ff              CALL 0x007a0980
00d3cd7e  6690                    NOP
00d3cd80  4885db                  TEST RBX,RBX
00d3cd83  0f8435010000            JZ 0x00d3cebe
00d3cd89  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d3cd8e  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d3cd96  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3cd9a  4889c8                  MOV RAX,RCX
00d3cd9d  ffd2                    CALL RDX
00d3cd9f  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3cda7  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3cdac  488d056df52000          LEA RAX,[0xf4c320]
00d3cdb3  e8c8556dff              CALL 0x00412380
00d3cdb8  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00d3cdc0  488d0df9d61f00          LEA RCX,[0xf3a4c0]
00d3cdc7  488908                  MOV qword ptr [RAX],RCX
00d3cdca  488d150f89db00          LEA RDX,[0x1af56e0]
00d3cdd1  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3cdd5  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3cdda  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3cde2  e8392f6dff              CALL 0x0040fd20
00d3cde7  488d0dd2d61f00          LEA RCX,[0xf3a4c0]
00d3cdee  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d3cdf6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3cdfa  833ddfc7550100          CMP dword ptr [0x022995e0],0x0
00d3ce01  7410                    JZ 0x00d3ce13
00d3ce03  e8b86e73ff              CALL 0x00473cc0
00d3ce08  498903                  MOV qword ptr [R11],RAX
00d3ce0b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3ce0f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3ce13  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3ce17  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3ce1f  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3ce27  4889d1                  MOV RCX,RDX
00d3ce2a  bf02000000              MOV EDI,0x2
00d3ce2f  4889fe                  MOV RSI,RDI
00d3ce32  e869f0fdff              CALL 0x00d1bea0
00d3ce37  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3ce3c  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d3ce44  488d0dff023f00          LEA RCX,[0x112d14a]
00d3ce4b  bf36000000              MOV EDI,0x36
00d3ce50  e8eba3d1ff              CALL 0x00a57240
00d3ce55  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3ce5e  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3ce6a  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3ce72  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3ce7a  48c7442440332a0000      MOV qword ptr [RSP + 0x40],0x2a33
00d3ce83  e8b8ef6fff              CALL 0x0043be40
00d3ce88  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3ce8d  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3ce95  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3ce9d  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3cea5  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3cead  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3ceb5  4881c458020000          ADD RSP,0x258
00d3cebc  5d                      POP RBP
00d3cebd  c3                      RET
00d3cebe  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3cec6  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d3ceca  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00d3ced2  90                      NOP
00d3ced3  bb0d000000              MOV EBX,0xd
00d3ced8  488d0505dd3b00          LEA RAX,[0x10fabe4]
00d3cedf  90                      NOP
00d3cee0  e81b44a0ff              CALL 0x00741300
00d3cee5  4889c1                  MOV RCX,RAX
00d3cee8  4889df                  MOV RDI,RBX
00d3ceeb  488d056eba2f00          LEA RAX,[0x1038960]
00d3cef2  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d3cefa  e861af6dff              CALL 0x00417e60
00d3ceff  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3cf03  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d3cf07  48ffc3                  INC RBX
00d3cf0a  488b10                  MOV RDX,qword ptr [RAX]
00d3cf0d  4839d9                  CMP RCX,RBX
00d3cf10  734c                    JNC 0x00d3cf5e
00d3cf12  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00d3cf1a  4889d0                  MOV RAX,RDX
00d3cf1d  bf01000000              MOV EDI,0x1
00d3cf22  488d3597d51f00          LEA RSI,[0xf3a4c0]
00d3cf29  e8b28771ff              CALL 0x004556e0
00d3cf2e  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00d3cf36  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3cf3a  833d9fc6550100          CMP dword ptr [0x022995e0],0x0
00d3cf41  740f                    JZ 0x00d3cf52
00d3cf43  e8786d73ff              CALL 0x00473cc0
00d3cf48  498903                  MOV qword ptr [R11],RAX
00d3cf4b  488b0a                  MOV RCX,qword ptr [RDX]
00d3cf4e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d3cf52  488902                  MOV qword ptr [RDX],RAX
00d3cf55  4889c1                  MOV RCX,RAX
00d3cf58  4889d0                  MOV RAX,RDX
00d3cf5b  4889ca                  MOV RDX,RCX
00d3cf5e  48895808                MOV qword ptr [RAX + 0x8],RBX
00d3cf62  488d4bff                LEA RCX,[RBX + -0x1]
00d3cf66  48c1e104                SHL RCX,0x4
00d3cf6a  48c7440a083a000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3a
00d3cf73  833d66c6550100          CMP dword ptr [0x022995e0],0x0
00d3cf7a  740c                    JZ 0x00d3cf88
00d3cf7c  488b1c0a                MOV RBX,qword ptr [RDX + RCX*0x1]
00d3cf80  e81b6d73ff              CALL 0x00473ca0
00d3cf85  49891b                  MOV qword ptr [R11],RBX
00d3cf88  488d1db12a3f00          LEA RBX,[0x112fa40]
00d3cf8f  48891c0a                MOV qword ptr [RDX + RCX*0x1],RBX
00d3cf93  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3cf9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3cfa0  e83b9ca0ff              CALL 0x00746be0
00d3cfa5  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d3cfaa  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3cfb2  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d3cfba  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d3cfbe  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00d3cfc6  90                      NOP
00d3cfc7  488d05cfcb3b00          LEA RAX,[0x10f9b9d]
00d3cfce  bb0c000000              MOV EBX,0xc
00d3cfd3  e82843a0ff              CALL 0x00741300
00d3cfd8  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3cfe0  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3cfe5  488d0514082100          LEA RAX,[0xf4d800]
00d3cfec  e88f536dff              CALL 0x00412380
00d3cff1  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d3cff6  48894808                MOV qword ptr [RAX + 0x8],RCX
00d3cffa  833ddfc5550100          CMP dword ptr [0x022995e0],0x0
00d3d001  750a                    JNZ 0x00d3d00d
00d3d003  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d3d00b  eb10                    JMP 0x00d3d01d
00d3d00d  e88e6c73ff              CALL 0x00473ca0
00d3d012  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00d3d01a  498913                  MOV qword ptr [R11],RDX
00d3d01d  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00d3d025  488910                  MOV qword ptr [RAX],RDX
00d3d028  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00d3d030  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00d3d038  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00d3d03d  488d051cb92f00          LEA RAX,[0x1038960]
00d3d044  e817ae6dff              CALL 0x00417e60
00d3d049  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d3d051  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d3d059  833d80c5550100          CMP dword ptr [0x022995e0],0x0
00d3d060  750a                    JNZ 0x00d3d06c
00d3d062  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d3d06a  eb17                    JMP 0x00d3d083
00d3d06c  e84f6c73ff              CALL 0x00473cc0
00d3d071  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d3d079  49890b                  MOV qword ptr [R11],RCX
00d3d07c  488b10                  MOV RDX,qword ptr [RAX]
00d3d07f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3d083  488908                  MOV qword ptr [RAX],RCX
00d3d086  90                      NOP
00d3d087  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00d3d08f  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00d3d097  e8c448a2ff              CALL 0x00761960
00d3d09c  0f1f4000                NOP dword ptr [RAX]
00d3d0a0  4885db                  TEST RBX,RBX
00d3d0a3  0f8567060000            JNZ 0x00d3d710
00d3d0a9  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3d0b1  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d3d0b9  0f84e0030000            JZ 0x00d3d49f
00d3d0bf  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d3d0c3  8401                    TEST byte ptr [RCX],AL
00d3d0c5  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00d3d0c9  48c784242002000000000000  MOV qword ptr [RSP + 0x220],0x0
00d3d0d5  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00d3d0de  488d1d1b080000          LEA RBX,[0xd3d900]
00d3d0e5  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d3d0ed  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d3d0f5  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d3d0fd  488d8c2420020000        LEA RCX,[RSP + 0x220]
00d3d105  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00d3d10d  488d8424c0000000        LEA RAX,[RSP + 0xc0]
00d3d115  e846e76fff              CALL 0x0043b860
00d3d11a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d3d120  85c0                    TEST EAX,EAX
00d3d122  0f853c030000            JNZ 0x00d3d464
00d3d128  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d3d130  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00d3d134  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d3d138  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00d3d140  488d0559892600          LEA RAX,[0xfa5aa0]
00d3d147  e8342d6dff              CALL 0x0040fe80
00d3d14c  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00d3d154  e8c74974ff              CALL 0x00481b20
00d3d159  0f1f8000000000          NOP dword ptr [RAX]
00d3d160  4885ff                  TEST RDI,RDI
00d3d163  0f8435010000            JZ 0x00d3d29e
00d3d169  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d3d16e  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00d3d176  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3d17a  4889f0                  MOV RAX,RSI
00d3d17d  ffd1                    CALL RCX
00d3d17f  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3d187  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3d18c  488d058df12000          LEA RAX,[0xf4c320]
00d3d193  e8e8516dff              CALL 0x00412380
00d3d198  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00d3d1a0  488d0d19d31f00          LEA RCX,[0xf3a4c0]
00d3d1a7  488908                  MOV qword ptr [RAX],RCX
00d3d1aa  488d154f85db00          LEA RDX,[0x1af5700]
00d3d1b1  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3d1b5  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3d1ba  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3d1c2  e8592b6dff              CALL 0x0040fd20
00d3d1c7  488d0df2d21f00          LEA RCX,[0xf3a4c0]
00d3d1ce  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d3d1d6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3d1da  833dffc3550100          CMP dword ptr [0x022995e0],0x0
00d3d1e1  7410                    JZ 0x00d3d1f3
00d3d1e3  e8d86a73ff              CALL 0x00473cc0
00d3d1e8  498903                  MOV qword ptr [R11],RAX
00d3d1eb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3d1ef  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3d1f3  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3d1f7  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3d1ff  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3d207  4889d1                  MOV RCX,RDX
00d3d20a  bf02000000              MOV EDI,0x2
00d3d20f  4889fe                  MOV RSI,RDI
00d3d212  e889ecfdff              CALL 0x00d1bea0
00d3d217  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d3d21c  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00d3d224  488d0dab0a3f00          LEA RCX,[0x112dcd6]
00d3d22b  bf37000000              MOV EDI,0x37
00d3d230  e80ba0d1ff              CALL 0x00a57240
00d3d235  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3d23e  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3d24a  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3d252  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3d25a  48c7442440352a0000      MOV qword ptr [RSP + 0x40],0x2a35
00d3d263  e8d8eb6fff              CALL 0x0043be40
00d3d268  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d26d  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d275  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d27d  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d285  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d28d  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d295  4881c458020000          ADD RSP,0x258
00d3d29c  5d                      POP RBP
00d3d29d  c3                      RET
00d3d29e  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00d3d2a6  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d3d2ab  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d3d2b3  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d3d2b7  e8a493a7ff              CALL 0x007b6660
00d3d2bc  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3d2c4  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3d2c9  488d05b0212100          LEA RAX,[0xf4f480]
00d3d2d0  e8ab506dff              CALL 0x00412380
00d3d2d5  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00d3d2dd  488d0ddcd11f00          LEA RCX,[0xf3a4c0]
00d3d2e4  488908                  MOV qword ptr [RAX],RCX
00d3d2e7  488d152284db00          LEA RDX,[0x1af5710]
00d3d2ee  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3d2f2  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3d2f7  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3d2ff  90                      NOP
00d3d300  e81b2a6dff              CALL 0x0040fd20
00d3d305  488d0db4d11f00          LEA RCX,[0xf3a4c0]
00d3d30c  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d3d314  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3d318  833dc1c2550100          CMP dword ptr [0x022995e0],0x0
00d3d31f  90                      NOP
00d3d320  7410                    JZ 0x00d3d332
00d3d322  e8996973ff              CALL 0x00473cc0
00d3d327  498903                  MOV qword ptr [R11],RAX
00d3d32a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d3d32e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3d332  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3d336  31c0                    XOR EAX,EAX
00d3d338  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00d3d340  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d3d345  e8b6c471ff              CALL 0x00459800
00d3d34a  e8d1296dff              CALL 0x0040fd20
00d3d34f  488d156ad11f00          LEA RDX,[0xf3a4c0]
00d3d356  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00d3d35e  48895120                MOV qword ptr [RCX + 0x20],RDX
00d3d362  833d77c2550100          CMP dword ptr [0x022995e0],0x0
00d3d369  7410                    JZ 0x00d3d37b
00d3d36b  e8506973ff              CALL 0x00473cc0
00d3d370  498903                  MOV qword ptr [R11],RAX
00d3d373  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d3d377  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3d37b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d3d37f  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3d387  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3d38f  bf03000000              MOV EDI,0x3
00d3d394  4889fe                  MOV RSI,RDI
00d3d397  e804ebfdff              CALL 0x00d1bea0
00d3d39c  0f1f4000                NOP dword ptr [RAX]
00d3d3a0  e87baed1ff              CALL 0x00a58220
00d3d3a5  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d3d3ad  488d05cc872c00          LEA RAX,[0x1005b80]
00d3d3b4  e8c74f6dff              CALL 0x00412380
00d3d3b9  48c7400834000000        MOV qword ptr [RAX + 0x8],0x34
00d3d3c1  488d1523e53e00          LEA RDX,[0x112b8eb]
00d3d3c8  488910                  MOV qword ptr [RAX],RDX
00d3d3cb  833d0ec2550100          CMP dword ptr [0x022995e0],0x0
00d3d3d2  750c                    JNZ 0x00d3d3e0
00d3d3d4  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d3d3dc  eb12                    JMP 0x00d3d3f0
00d3d3e0  e8bb6873ff              CALL 0x00473ca0
00d3d3e5  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d3d3ed  49890b                  MOV qword ptr [R11],RCX
00d3d3f0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d3d3f4  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3d3fd  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3d409  488d0d1091db00          LEA RCX,[0x1af6520]
00d3d410  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00d3d418  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d3d420  48c7442440352a0000      MOV qword ptr [RSP + 0x40],0x2a35
00d3d429  e812ea6fff              CALL 0x0043be40
00d3d42e  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d433  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d43b  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d443  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d44b  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d453  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d45b  4881c458020000          ADD RSP,0x258
00d3d462  5d                      POP RBP
00d3d463  c3                      RET
00d3d464  e8d7e96fff              CALL 0x0043be40
00d3d469  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d46e  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d476  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d47e  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d486  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d48e  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d496  4881c458020000          ADD RSP,0x258
00d3d49d  5d                      POP RBP
00d3d49e  c3                      RET
00d3d49f  488b4840                MOV RCX,qword ptr [RAX + 0x40]
00d3d4a3  8401                    TEST byte ptr [RCX],AL
00d3d4a5  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00d3d4a9  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d3d4b5  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00d3d4be  488d1ddb030000          LEA RBX,[0xd3d8a0]
00d3d4c5  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d3d4cd  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00d3d4d5  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00d3d4dd  488d8c2408020000        LEA RCX,[RSP + 0x208]
00d3d4e5  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d3d4ed  488d442478              LEA RAX,[RSP + 0x78]
00d3d4f2  e869e36fff              CALL 0x0043b860
00d3d4f7  85c0                    TEST EAX,EAX
00d3d4f9  0f85d6010000            JNZ 0x00d3d6d5
00d3d4ff  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00d3d507  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00d3d50b  488b4948                MOV RCX,qword ptr [RCX + 0x48]
00d3d50f  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d3d517  488d0582852600          LEA RAX,[0xfa5aa0]
00d3d51e  6690                    NOP
00d3d520  e85b296dff              CALL 0x0040fe80
00d3d525  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00d3d52d  e8ee4574ff              CALL 0x00481b20
00d3d532  4885ff                  TEST RDI,RDI
00d3d535  0f8435010000            JZ 0x00d3d670
00d3d53b  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d3d540  4889b42460010000        MOV qword ptr [RSP + 0x160],RSI
00d3d548  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3d54c  4889f0                  MOV RAX,RSI
00d3d54f  ffd1                    CALL RCX
00d3d551  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3d559  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3d55e  488d05bbed2000          LEA RAX,[0xf4c320]
00d3d565  e8164e6dff              CALL 0x00412380
00d3d56a  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00d3d572  488d0d47cf1f00          LEA RCX,[0xf3a4c0]
00d3d579  488908                  MOV qword ptr [RAX],RCX
00d3d57c  488d157d81db00          LEA RDX,[0x1af5700]
00d3d583  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3d587  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3d58c  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3d594  e887276dff              CALL 0x0040fd20
00d3d599  488d0d20cf1f00          LEA RCX,[0xf3a4c0]
00d3d5a0  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00d3d5a8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3d5ac  833d2dc0550100          CMP dword ptr [0x022995e0],0x0
00d3d5b3  7410                    JZ 0x00d3d5c5
00d3d5b5  e8066773ff              CALL 0x00473cc0
00d3d5ba  498903                  MOV qword ptr [R11],RAX
00d3d5bd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3d5c1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3d5c5  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3d5c9  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3d5d1  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3d5d9  4889d1                  MOV RCX,RDX
00d3d5dc  bf02000000              MOV EDI,0x2
00d3d5e1  4889fe                  MOV RSI,RDI
00d3d5e4  e8b7e8fdff              CALL 0x00d1bea0
00d3d5e9  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3d5ee  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d3d5f6  488d0dd9063f00          LEA RCX,[0x112dcd6]
00d3d5fd  bf37000000              MOV EDI,0x37
00d3d602  e8399cd1ff              CALL 0x00a57240
00d3d607  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3d610  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3d61c  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3d624  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3d62c  48c7442440352a0000      MOV qword ptr [RSP + 0x40],0x2a35
00d3d635  e806e86fff              CALL 0x0043be40
00d3d63a  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d63f  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d647  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d64f  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d657  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d65f  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d667  4881c458020000          ADD RSP,0x258
00d3d66e  5d                      POP RBP
00d3d66f  c3                      RET
00d3d670  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00d3d678  48899c24f8010000        MOV qword ptr [RSP + 0x1f8],RBX
00d3d680  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00d3d688  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00d3d691  48c744244000000000      MOV qword ptr [RSP + 0x40],0x0
00d3d69a  e8a1e76fff              CALL 0x0043be40
00d3d69f  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d6a4  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d6ac  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d6b4  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d6bc  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d6c4  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d6cc  4881c458020000          ADD RSP,0x258
00d3d6d3  5d                      POP RBP
00d3d6d4  c3                      RET
00d3d6d5  e866e76fff              CALL 0x0043be40
00d3d6da  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d6df  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d6e7  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d6ef  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d6f7  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d6ff  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d707  4881c458020000          ADD RSP,0x258
00d3d70e  5d                      POP RBP
00d3d70f  c3                      RET
00d3d710  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d3d715  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d3d71d  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3d721  4889c8                  MOV RAX,RCX
00d3d724  ffd2                    CALL RDX
00d3d726  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00d3d72e  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3d733  488d05e6eb2000          LEA RAX,[0xf4c320]
00d3d73a  e8414c6dff              CALL 0x00412380
00d3d73f  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d3d747  488d0d72cd1f00          LEA RCX,[0xf3a4c0]
00d3d74e  488908                  MOV qword ptr [RAX],RCX
00d3d751  488d15987fdb00          LEA RDX,[0x1af56f0]
00d3d758  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3d75c  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d3d761  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00d3d769  e8b2256dff              CALL 0x0040fd20
00d3d76e  488d0d4bcd1f00          LEA RCX,[0xf3a4c0]
00d3d775  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00d3d77d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3d781  833d58be550100          CMP dword ptr [0x022995e0],0x0
00d3d788  7410                    JZ 0x00d3d79a
00d3d78a  e8316573ff              CALL 0x00473cc0
00d3d78f  498903                  MOV qword ptr [R11],RAX
00d3d792  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3d796  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3d79a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3d79e  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d3d7a6  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d3d7ae  4889d1                  MOV RCX,RDX
00d3d7b1  bf02000000              MOV EDI,0x2
00d3d7b6  4889fe                  MOV RSI,RDI
00d3d7b9  e8e2e6fdff              CALL 0x00d1bea0
00d3d7be  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3d7c3  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00d3d7cb  488d0dc7ea3e00          LEA RCX,[0x112c299]
00d3d7d2  bf35000000              MOV EDI,0x35
00d3d7d7  e8649ad1ff              CALL 0x00a57240
00d3d7dc  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00d3d7e5  48c784240002000000000000  MOV qword ptr [RSP + 0x200],0x0
00d3d7f1  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d3d7f9  48899c24e8010000        MOV qword ptr [RSP + 0x1e8],RBX
00d3d801  48c7442440342a0000      MOV qword ptr [RSP + 0x40],0x2a34
00d3d80a  e831e66fff              CALL 0x0043be40
00d3d80f  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d3d814  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00d3d81c  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d3d824  488bb424e8010000        MOV RSI,qword ptr [RSP + 0x1e8]
00d3d82c  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00d3d834  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d3d83c  4881c458020000          ADD RSP,0x258
00d3d843  5d                      POP RBP
00d3d844  c3                      RET
00d3d845  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3d84a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3d84f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3d854  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3d859  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3d85e  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d3d863  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d3d868  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d3d86d  e86e4573ff              CALL 0x00471de0
00d3d872  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3d877  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3d87c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3d881  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3d886  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3d88b  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d3d890  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d3d895  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d3d89a  e9c1efffff              JMP 0x00d3c860
