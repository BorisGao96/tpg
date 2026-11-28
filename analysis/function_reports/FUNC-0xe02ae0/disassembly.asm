// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveInput
// function_id: FUNC-0xe02ae0
// entry: 0xe02ae0  body_end(excl): 0xe034d6
// instructions: 453

00e02ae0  4c8da424d8fbffff        LEA R12,[RSP + -0x428]
00e02ae8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e02aec  0f869b090000            JBE 0x00e0348d
00e02af2  55                      PUSH RBP
00e02af3  4889e5                  MOV RBP,RSP
00e02af6  4881eca0040000          SUB RSP,0x4a0
00e02afd  4889bc2498010000        MOV qword ptr [RSP + 0x198],RDI
00e02b05  4889842460070000        MOV qword ptr [RSP + 0x760],RAX
00e02b0d  48898c2470070000        MOV qword ptr [RSP + 0x770],RCX
00e02b15  48899c2468070000        MOV qword ptr [RSP + 0x768],RBX
00e02b1d  440f11bc2408060000      MOVUPS xmmword ptr [RSP + 0x608],XMM15
00e02b26  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e02b2e  488d7fd0                LEA RDI,[RDI + -0x30]
00e02b32  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e02b3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e02b40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02b45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02b4a  e8e51767ff              CALL 0x00474334
00e02b4f  488b6d00                MOV RBP,qword ptr [RBP]
00e02b53  488bb424c8050000        MOV RSI,qword ptr [RSP + 0x5c8]
00e02b5b  0fb636                  MOVZX ESI,byte ptr [RSI]
00e02b5e  4889d8                  MOV RAX,RBX
00e02b61  4889cb                  MOV RBX,RCX
00e02b64  89f1                    MOV ECX,ESI
00e02b66  e8d528ffff              CALL 0x00df5440
00e02b6b  84c0                    TEST AL,AL
00e02b6d  0f84c5070000            JZ 0x00e03338
00e02b73  488bbc24c0040000        MOV RDI,qword ptr [RSP + 0x4c0]
00e02b7b  488bb424c8040000        MOV RSI,qword ptr [RSP + 0x4c8]
00e02b83  4c8b8424d0040000        MOV R8,qword ptr [RSP + 0x4d0]
00e02b8b  488b842460070000        MOV RAX,qword ptr [RSP + 0x760]
00e02b93  488b9c2468070000        MOV RBX,qword ptr [RSP + 0x768]
00e02b9b  488b8c2470070000        MOV RCX,qword ptr [RSP + 0x770]
00e02ba3  e838d40100              CALL 0x00e1ffe0
00e02ba8  4885f6                  TEST RSI,RSI
00e02bab  0f8577050000            JNZ 0x00e03128
00e02bb1  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e02bb9  4889bc2468010000        MOV qword ptr [RSP + 0x168],RDI
00e02bc1  4883fb06                CMP RBX,0x6
00e02bc5  7519                    JNZ 0x00e02be0
00e02bc7  813872656a65            CMP dword ptr [RAX],0x656a6572
00e02bcd  7511                    JNZ 0x00e02be0
00e02bcf  668178046374            CMP word ptr [RAX + 0x4],0x7463
00e02bd5  7509                    JNZ 0x00e02be0
00e02bd7  4883fb06                CMP RBX,0x6
00e02bdb  eb31                    JMP 0x00e02c0e
00e02be0  4883fb0c                CMP RBX,0xc
00e02be4  0f8576010000            JNZ 0x00e02d60
00e02bea  48ba77686974655f616e    MOV RDX,0x6e615f6574696877
00e02bf4  483910                  CMP qword ptr [RAX],RDX
00e02bf7  0f8563010000            JNZ 0x00e02d60
00e02bfd  81780873776572          CMP dword ptr [RAX + 0x8],0x72657773
00e02c04  0f8556010000            JNZ 0x00e02d60
00e02c0a  4883fb06                CMP RBX,0x6
00e02c0e  0f859e000000            JNZ 0x00e02cb2
00e02c14  813872656a65            CMP dword ptr [RAX],0x656a6572
00e02c1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e02c20  0f858c000000            JNZ 0x00e02cb2
00e02c26  668178046374            CMP word ptr [RAX + 0x4],0x7463
00e02c2c  0f8580000000            JNZ 0x00e02cb2
00e02c32  90                      NOP
00e02c33  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e02c3b  488d1d7e781300          LEA RBX,[0xf3a4c0]
00e02c42  488d0d9712cf00          LEA RCX,[0x1af3ee0]
00e02c49  488d3db0781300          LEA RDI,[0xf3a500]
00e02c50  488d3571fe4001          LEA RSI,[0x2212ac8]
00e02c57  e884b167ff              CALL 0x0047dde0
00e02c5c  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e02c64  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e02c6c  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e02c74  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e02c7c  0f1f4000                NOP dword ptr [RAX]
00e02c80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02c85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02c8a  e88b1967ff              CALL 0x0047461a
00e02c8f  488b6d00                MOV RBP,qword ptr [RBP]
00e02c93  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e02c9b  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e02ca3  31c9                    XOR ECX,ECX
00e02ca5  31ff                    XOR EDI,EDI
00e02ca7  31f6                    XOR ESI,ESI
00e02ca9  4881c4a0040000          ADD RSP,0x4a0
00e02cb0  5d                      POP RBP
00e02cb1  c3                      RET
00e02cb2  4883fb0c                CMP RBX,0xc
00e02cb6  0f85f1030000            JNZ 0x00e030ad
00e02cbc  48ba77686974655f616e    MOV RDX,0x6e615f6574696877
00e02cc6  483910                  CMP qword ptr [RAX],RDX
00e02cc9  0f85de030000            JNZ 0x00e030ad
00e02ccf  81780873776572          CMP dword ptr [RAX + 0x8],0x72657773
00e02cd6  0f85d1030000            JNZ 0x00e030ad
00e02cdc  90                      NOP
00e02cdd  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e02ce5  488d1dd4771300          LEA RBX,[0xf3a4c0]
00e02cec  488d0dfd11cf00          LEA RCX,[0x1af3ef0]
00e02cf3  488d3d06781300          LEA RDI,[0xf3a500]
00e02cfa  488d35c7fd4001          LEA RSI,[0x2212ac8]
00e02d01  e8dab067ff              CALL 0x0047dde0
00e02d06  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e02d0e  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e02d16  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e02d1e  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e02d26  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02d2b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02d30  e8e51867ff              CALL 0x0047461a
00e02d35  488b6d00                MOV RBP,qword ptr [RBP]
00e02d39  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e02d41  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e02d49  31c9                    XOR ECX,ECX
00e02d4b  31ff                    XOR EDI,EDI
00e02d4d  31f6                    XOR ESI,ESI
00e02d4f  4881c4a0040000          ADD RSP,0x4a0
00e02d56  5d                      POP RBP
00e02d57  c3                      RET
00e02d60  4883fb0a                CMP RBX,0xa
00e02d64  0f8563020000            JNZ 0x00e02fcd
00e02d6a  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00e02d74  483910                  CMP qword ptr [RAX],RDX
00e02d77  0f8550020000            JNZ 0x00e02fcd
00e02d7d  66817808656c            CMP word ptr [RAX + 0x8],0x6c65
00e02d83  0f8544020000            JNZ 0x00e02fcd
00e02d89  488b842460070000        MOV RAX,qword ptr [RSP + 0x760]
00e02d91  488b9c2468070000        MOV RBX,qword ptr [RSP + 0x768]
00e02d99  488b8c2470070000        MOV RCX,qword ptr [RSP + 0x770]
00e02da1  488d3d6cfc3000          LEA RDI,[0x1112a14]
00e02da8  be1f000000              MOV ESI,0x1f
00e02dad  e8ae320100              CALL 0x00e16060
00e02db2  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e02dba  48899c24b8040000        MOV qword ptr [RSP + 0x4b8],RBX
00e02dc2  4883fb2b                CMP RBX,0x2b
00e02dc6  7404                    JZ 0x00e02dcc
00e02dc8  31c0                    XOR EAX,EAX
00e02dca  eb14                    JMP 0x00e02de0
00e02dcc  488d1d8d073200          LEA RBX,[0x1123560]
00e02dd3  b92b000000              MOV ECX,0x2b
00e02dd8  e8a34960ff              CALL 0x00407780
00e02ddd  0f1f00                  NOP dword ptr [RAX]
00e02de0  84c0                    TEST AL,AL
00e02de2  752f                    JNZ 0x00e02e13
00e02de4  4883bc24b804000006      CMP qword ptr [RSP + 0x4b8],0x6
00e02ded  0f8563010000            JNZ 0x00e02f56
00e02df3  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e02dfb  813a7a68696e            CMP dword ptr [RDX],0x6e69687a
00e02e01  0f854f010000            JNZ 0x00e02f56
00e02e07  66817a04616f            CMP word ptr [RDX + 0x4],0x6f61
00e02e0d  0f8543010000            JNZ 0x00e02f56
00e02e13  488d0526c22700          LEA RAX,[0x107f040]
00e02e1a  e861f560ff              CALL 0x00412380
00e02e1f  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e02e27  488dbc2420020000        LEA RDI,[RSP + 0x220]
00e02e2f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e02e38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e02e40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02e45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02e4a  e8ee1467ff              CALL 0x0047433d
00e02e4f  488b6d00                MOV RBP,qword ptr [RBP]
00e02e53  488b8c2460070000        MOV RCX,qword ptr [RSP + 0x760]
00e02e5b  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e02e5f  488b8980000000          MOV RCX,qword ptr [RCX + 0x80]
00e02e66  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e02e6a  488bbc24b0040000        MOV RDI,qword ptr [RSP + 0x4b0]
00e02e72  488bb424b8040000        MOV RSI,qword ptr [RSP + 0x4b8]
00e02e7a  488b9c2468070000        MOV RBX,qword ptr [RSP + 0x768]
00e02e82  4889c8                  MOV RAX,RCX
00e02e85  488b8c2470070000        MOV RCX,qword ptr [RSP + 0x770]
00e02e8d  ffd2                    CALL RDX
00e02e8f  488dbc2420020000        LEA RDI,[RSP + 0x220]
00e02e97  4889e6                  MOV RSI,RSP
00e02e9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e02ea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02ea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02eaa  e8791767ff              CALL 0x00474628
00e02eaf  488b6d00                MOV RBP,qword ptr [RBP]
00e02eb3  488dbc2460030000        LEA RDI,[RSP + 0x360]
00e02ebb  488db42420020000        LEA RSI,[RSP + 0x220]
00e02ec3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02ec8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02ecd  e8561767ff              CALL 0x00474628
00e02ed2  488b6d00                MOV RBP,qword ptr [RBP]
00e02ed6  833d0367490100          CMP dword ptr [0x022995e0],0x0
00e02edd  741c                    JZ 0x00e02efb
00e02edf  488d055ac12700          LEA RAX,[0x107f040]
00e02ee6  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e02eee  488d8c2460030000        LEA RCX,[RSP + 0x360]
00e02ef6  e8255c61ff              CALL 0x00418b20
00e02efb  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00e02f03  488db42460030000        LEA RSI,[RSP + 0x360]
00e02f0b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02f10  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02f15  e80e1767ff              CALL 0x00474628
00e02f1a  488b6d00                MOV RBP,qword ptr [RBP]
00e02f1e  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e02f26  4c8d4268                LEA R8,[RDX + 0x68]
00e02f2a  4c89842428050000        MOV qword ptr [RSP + 0x528],R8
00e02f32  4c8d4278                LEA R8,[RDX + 0x78]
00e02f36  4c89842430050000        MOV qword ptr [RSP + 0x530],R8
00e02f3e  4c8d4270                LEA R8,[RDX + 0x70]
00e02f42  4c898424b0050000        MOV qword ptr [RSP + 0x5b0],R8
00e02f4a  4883c250                ADD RDX,0x50
00e02f4e  4889942450050000        MOV qword ptr [RSP + 0x550],RDX
00e02f56  90                      NOP
00e02f57  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e02f5f  488d1d5a751300          LEA RBX,[0xf3a4c0]
00e02f66  488d0d930fcf00          LEA RCX,[0x1af3f00]
00e02f6d  488d3d8c751300          LEA RDI,[0xf3a500]
00e02f74  488d354dfb4001          LEA RSI,[0x2212ac8]
00e02f7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e02f80  e85bae67ff              CALL 0x0047dde0
00e02f85  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e02f8d  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e02f95  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e02f9d  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e02fa5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e02faa  488d6c24f0              LEA RBP,[RSP + -0x10]
00e02faf  e8661667ff              CALL 0x0047461a
00e02fb4  488b6d00                MOV RBP,qword ptr [RBP]
00e02fb8  31c0                    XOR EAX,EAX
00e02fba  31db                    XOR EBX,EBX
00e02fbc  31c9                    XOR ECX,ECX
00e02fbe  4889c7                  MOV RDI,RAX
00e02fc1  4889de                  MOV RSI,RBX
00e02fc4  4881c4a0040000          ADD RSP,0x4a0
00e02fcb  5d                      POP RBP
00e02fcc  c3                      RET
00e02fcd  4883fb09                CMP RBX,0x9
00e02fd1  0f85d6000000            JNZ 0x00e030ad
00e02fd7  48ba646174615f6d6173    MOV RDX,0x73616d5f61746164
00e02fe1  483910                  CMP qword ptr [RAX],RDX
00e02fe4  0f85c3000000            JNZ 0x00e030ad
00e02fea  8078086b                CMP byte ptr [RAX + 0x8],0x6b
00e02fee  0f85b9000000            JNZ 0x00e030ad
00e02ff4  488d0565921800          LEA RAX,[0xf8c260]
00e02ffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e03000  e87bf360ff              CALL 0x00412380
00e03005  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e0300d  e8cefd60ff              CALL 0x00412de0
00e03012  833dc765490100          CMP dword ptr [0x022995e0],0x0
00e03019  750a                    JNZ 0x00e03025
00e0301b  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e03023  eb17                    JMP 0x00e0303c
00e03025  e8960c67ff              CALL 0x00473cc0
00e0302a  498903                  MOV qword ptr [R11],RAX
00e0302d  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e03035  488b32                  MOV RSI,qword ptr [RDX]
00e03038  49897308                MOV qword ptr [R11 + 0x8],RSI
00e0303c  488902                  MOV qword ptr [RDX],RAX
00e0303f  31c0                    XOR EAX,EAX
00e03041  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e03049  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e03051  e86a6965ff              CALL 0x004599c0
00e03056  488d3dc3331200          LEA RDI,[0xf26420]
00e0305d  488bb424a0010000        MOV RSI,qword ptr [RSP + 0x1a0]
00e03065  e8968371ff              CALL 0x0051b400
00e0306a  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e03072  488b1a                  MOV RBX,qword ptr [RDX]
00e03075  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e0307d  488d7fe0                LEA RDI,[RDI + -0x20]
00e03081  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03086  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0308b  e8fb1267ff              CALL 0x0047438b
00e03090  488b6d00                MOV RBP,qword ptr [RBP]
00e03094  488d05c5911800          LEA RAX,[0xf8c260]
00e0309b  488d8c24c0010000        LEA RCX,[RSP + 0x1c0]
00e030a3  e8181161ff              CALL 0x004141c0
00e030a8  e95d030000              JMP 0x00e0340a
00e030ad  90                      NOP
00e030ae  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e030b6  488d1d03741300          LEA RBX,[0xf3a4c0]
00e030bd  488d0dfc0dcf00          LEA RCX,[0x1af3ec0]
00e030c4  488d3d35741300          LEA RDI,[0xf3a500]
00e030cb  488d35f6f94001          LEA RSI,[0x2212ac8]
00e030d2  e809ad67ff              CALL 0x0047dde0
00e030d7  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e030df  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e030e7  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e030ef  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e030f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e03100  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03105  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0310a  e80b1567ff              CALL 0x0047461a
00e0310f  488b6d00                MOV RBP,qword ptr [RBP]
00e03113  31c0                    XOR EAX,EAX
00e03115  31db                    XOR EBX,EBX
00e03117  31c9                    XOR ECX,ECX
00e03119  4889c7                  MOV RDI,RAX
00e0311c  4889de                  MOV RSI,RBX
00e0311f  4881c4a0040000          ADD RSP,0x4a0
00e03126  5d                      POP RBP
00e03127  c3                      RET
00e03128  4c898c2470010000        MOV qword ptr [RSP + 0x170],R9
00e03130  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e03138  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00e03140  488b842468070000        MOV RAX,qword ptr [RSP + 0x768]
00e03148  488b9c2470070000        MOV RBX,qword ptr [RSP + 0x770]
00e03150  e86b43f1ff              CALL 0x00d174c0
00e03155  84c0                    TEST AL,AL
00e03157  0f854a010000            JNZ 0x00e032a7
00e0315d  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e03165  bb0a000000              MOV EBX,0xa
00e0316a  e8f19f68ff              CALL 0x0048d160
00e0316f  e8accb60ff              CALL 0x0040fd20
00e03174  488b8c2468070000        MOV RCX,qword ptr [RSP + 0x768]
00e0317c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03183  488d1d6ece2e00          LEA RBX,[0x10efff8]
00e0318a  488d3d2f731300          LEA RDI,[0xf3a4c0]
00e03191  4889c6                  MOV RSI,RAX
00e03194  488b842470070000        MOV RAX,qword ptr [RSP + 0x770]
00e0319c  b906000000              MOV ECX,0x6
00e031a1  ffd2                    CALL RDX
00e031a3  488b8c2468070000        MOV RCX,qword ptr [RSP + 0x768]
00e031ab  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e031b2  488b842470070000        MOV RAX,qword ptr [RSP + 0x770]
00e031ba  488d1d28382f00          LEA RBX,[0x10f69e9]
00e031c1  488d3d78741300          LEA RDI,[0xf3a640]
00e031c8  488d3579dfce00          LEA RSI,[0x1af1148]
00e031cf  b909000000              MOV ECX,0x9
00e031d4  ffd2                    CALL RDX
00e031d6  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e031de  6690                    NOP
00e031e0  e8fb5d0100              CALL 0x00e18fe0
00e031e5  4889d9                  MOV RCX,RBX
00e031e8  4889c3                  MOV RBX,RAX
00e031eb  31c0                    XOR EAX,EAX
00e031ed  e80e6665ff              CALL 0x00459800
00e031f2  e829cb60ff              CALL 0x0040fd20
00e031f7  488b8c2468070000        MOV RCX,qword ptr [RSP + 0x768]
00e031ff  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03206  488d1d3a372f00          LEA RBX,[0x10f6947]
00e0320d  488d3dac721300          LEA RDI,[0xf3a4c0]
00e03214  4889c6                  MOV RSI,RAX
00e03217  488b842470070000        MOV RAX,qword ptr [RSP + 0x770]
00e0321f  b909000000              MOV ECX,0x9
00e03224  ffd2                    CALL RDX
00e03226  488b842468070000        MOV RAX,qword ptr [RSP + 0x768]
00e0322e  488b9c2470070000        MOV RBX,qword ptr [RSP + 0x770]
00e03236  e82587f1ff              CALL 0x00d1b960
00e0323b  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e03243  488b9c2468070000        MOV RBX,qword ptr [RSP + 0x768]
00e0324b  488b8c2470070000        MOV RCX,qword ptr [RSP + 0x770]
00e03253  488b842460070000        MOV RAX,qword ptr [RSP + 0x760]
00e0325b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e03260  e81b610100              CALL 0x00e19380
00e03265  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00e0326e  e8adca60ff              CALL 0x0040fd20
00e03273  488d0d46721300          LEA RCX,[0xf3a4c0]
00e0327a  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e03282  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e0328a  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e03292  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e0329a  bf01000000              MOV EDI,0x1
00e0329f  4889f9                  MOV RCX,RDI
00e032a2  e89916cdff              CALL 0x00ad4940
00e032a7  90                      NOP
00e032a8  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e032b0  488d1d09721300          LEA RBX,[0xf3a4c0]
00e032b7  488d0d120ccf00          LEA RCX,[0x1af3ed0]
00e032be  488d3d3b721300          LEA RDI,[0xf3a500]
00e032c5  488d35fcf74001          LEA RSI,[0x2212ac8]
00e032cc  e80fab67ff              CALL 0x0047dde0
00e032d1  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e032d9  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e032e1  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e032e9  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e032f1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e032fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e03300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03305  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0330a  e80b1367ff              CALL 0x0047461a
00e0330f  488b6d00                MOV RBP,qword ptr [RBP]
00e03313  31c0                    XOR EAX,EAX
00e03315  31db                    XOR EBX,EBX
00e03317  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e0331f  488bbc2488010000        MOV RDI,qword ptr [RSP + 0x188]
00e03327  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e0332f  4881c4a0040000          ADD RSP,0x4a0
00e03336  5d                      POP RBP
00e03337  c3                      RET
00e03338  90                      NOP
00e03339  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e03341  488d1d78711300          LEA RBX,[0xf3a4c0]
00e03348  488d0d710bcf00          LEA RCX,[0x1af3ec0]
00e0334f  488d3daa711300          LEA RDI,[0xf3a500]
00e03356  488d356bf74001          LEA RSI,[0x2212ac8]
00e0335d  0f1f00                  NOP dword ptr [RAX]
00e03360  e87baa67ff              CALL 0x0047dde0
00e03365  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0336d  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e03375  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e0337d  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e03385  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0338a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0338f  e8861267ff              CALL 0x0047461a
00e03394  488b6d00                MOV RBP,qword ptr [RBP]
00e03398  31c0                    XOR EAX,EAX
00e0339a  31db                    XOR EBX,EBX
00e0339c  31c9                    XOR ECX,ECX
00e0339e  4889c7                  MOV RDI,RAX
00e033a1  4889de                  MOV RSI,RBX
00e033a4  4881c4a0040000          ADD RSP,0x4a0
00e033ab  5d                      POP RBP
00e033ac  c3                      RET
00e033ad  488b3a                  MOV RDI,qword ptr [RDX]
00e033b0  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e033b4  488b9424c8010000        MOV RDX,qword ptr [RSP + 0x1c8]
00e033bc  4c8b02                  MOV R8,qword ptr [RDX]
00e033bf  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e033c3  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e033cb  488b9c24c8040000        MOV RBX,qword ptr [RSP + 0x4c8]
00e033d3  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e033db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e033e0  e85bbf0100              CALL 0x00e1f340
00e033e5  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e033ed  48899c24c8040000        MOV qword ptr [RSP + 0x4c8],RBX
00e033f5  48898c24d0040000        MOV qword ptr [RSP + 0x4d0],RCX
00e033fd  488d8424c0010000        LEA RAX,[RSP + 0x1c0]
00e03405  e8561061ff              CALL 0x00414460
00e0340a  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e03412  4885d2                  TEST RDX,RDX
00e03415  7596                    JNZ 0x00e033ad
00e03417  90                      NOP
00e03418  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e03420  488d1d99701300          LEA RBX,[0xf3a4c0]
00e03427  488d0d920acf00          LEA RCX,[0x1af3ec0]
00e0342e  488d3dcb701300          LEA RDI,[0xf3a500]
00e03435  488d358cf64001          LEA RSI,[0x2212ac8]
00e0343c  0f1f4000                NOP dword ptr [RAX]
00e03440  e89ba967ff              CALL 0x0047dde0
00e03445  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0344d  4889942408060000        MOV qword ptr [RSP + 0x608],RDX
00e03455  488dbc2410060000        LEA RDI,[RSP + 0x610]
00e0345d  488db424b8040000        LEA RSI,[RSP + 0x4b8]
00e03465  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0346a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0346f  e8a61167ff              CALL 0x0047461a
00e03474  488b6d00                MOV RBP,qword ptr [RBP]
00e03478  31c0                    XOR EAX,EAX
00e0347a  31db                    XOR EBX,EBX
00e0347c  31c9                    XOR ECX,ECX
00e0347e  4889c7                  MOV RDI,RAX
00e03481  4889de                  MOV RSI,RBX
00e03484  4881c4a0040000          ADD RSP,0x4a0
00e0348b  5d                      POP RBP
00e0348c  c3                      RET
00e0348d  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e03495  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e0349d  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e034a5  4889bc24d0020000        MOV qword ptr [RSP + 0x2d0],RDI
00e034ad  e82ee966ff              CALL 0x00471de0
00e034b2  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e034ba  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e034c2  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e034ca  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e034d2  e909f6ffff              JMP 0x00e02ae0
