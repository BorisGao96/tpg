// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1
// function_id: FUNC-0xea4800
// entry: 0xea4800  body_end(excl): 0xea4d53
// instructions: 237

00ea4800  4c8da424b0feffff        LEA R12,[RSP + -0x150]
00ea4808  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea480c  0f8624050000            JBE 0x00ea4d36
00ea4812  55                      PUSH RBP
00ea4813  4889e5                  MOV RBP,RSP
00ea4816  4881ecc8010000          SUB RSP,0x1c8
00ea481d  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00ea4825  48899c24e0010000        MOV qword ptr [RSP + 0x1e0],RBX
00ea482d  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea4831  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00ea4839  488d05801c1b00          LEA RAX,[0x10564c0]
00ea4840  e83bdb56ff              CALL 0x00412380
00ea4845  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00ea484d  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00ea4855  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00ea485c  488d1d3d0f0700          LEA RBX,[0xf157a0]
00ea4863  4889c6                  MOV RSI,RAX
00ea4866  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00ea486e  4889f1                  MOV RCX,RSI
00ea4871  ffd2                    CALL RDX
00ea4873  4885c0                  TEST RAX,RAX
00ea4876  0f84b7010000            JZ 0x00ea4a33
00ea487c  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00ea4880  4889d8                  MOV RAX,RBX
00ea4883  ffd1                    CALL RCX
00ea4885  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00ea488d  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00ea4892  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00ea489a  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00ea48a1  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00ea48a9  ffd2                    CALL RDX
00ea48ab  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00ea48b3  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00ea48b8  488d05617a0a00          LEA RAX,[0xf4c320]
00ea48bf  90                      NOP
00ea48c0  e8bbda56ff              CALL 0x00412380
00ea48c5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00ea48cd  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00ea48d2  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00ea48da  e841b456ff              CALL 0x0040fd20
00ea48df  488d0dda5b0900          LEA RCX,[0xf3a4c0]
00ea48e6  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea48ee  48890a                  MOV qword ptr [RDX],RCX
00ea48f1  833de84c3f0100          CMP dword ptr [0x022995e0],0x0
00ea48f8  7410                    JZ 0x00ea490a
00ea48fa  e8c1f35cff              CALL 0x00473cc0
00ea48ff  498903                  MOV qword ptr [R11],RAX
00ea4902  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00ea4906  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea490a  48894208                MOV qword ptr [RDX + 0x8],RAX
00ea490e  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00ea4916  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00ea491b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea4920  e8fbb356ff              CALL 0x0040fd20
00ea4925  488d0d945b0900          LEA RCX,[0xf3a4c0]
00ea492c  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea4934  48894a10                MOV qword ptr [RDX + 0x10],RCX
00ea4938  833da14c3f0100          CMP dword ptr [0x022995e0],0x0
00ea493f  90                      NOP
00ea4940  7410                    JZ 0x00ea4952
00ea4942  e879f35cff              CALL 0x00473cc0
00ea4947  498903                  MOV qword ptr [R11],RAX
00ea494a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00ea494e  4d894308                MOV qword ptr [R11 + 0x8],R8
00ea4952  48894218                MOV qword ptr [RDX + 0x18],RAX
00ea4956  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea495e  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00ea4966  4889d1                  MOV RCX,RDX
00ea4969  bf02000000              MOV EDI,0x2
00ea496e  4889fe                  MOV RSI,RDI
00ea4971  e82a75e7ff              CALL 0x00d1bea0
00ea4976  488b1d1bda3b01          MOV RBX,qword ptr [0x02262398]
00ea497d  488d053ca90e00          LEA RAX,[0xf8f2c0]
00ea4984  b9e9030000              MOV ECX,0x3e9
00ea4989  e8b21b57ff              CALL 0x00416540
00ea498e  488b10                  MOV RDX,qword ptr [RAX]
00ea4991  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00ea4995  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00ea499e  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00ea49a7  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00ea49b0  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00ea49b9  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00ea49c2  4c8d0d37db2400          LEA R9,[0x10f2500]
00ea49c9  4c898c24a8010000        MOV qword ptr [RSP + 0x1a8],R9
00ea49d1  48c78424b001000006000000  MOV qword ptr [RSP + 0x1b0],0x6
00ea49dd  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00ea49e5  4c898424c0010000        MOV qword ptr [RSP + 0x1c0],R8
00ea49ed  488d052cd61900          LEA RAX,[0x1042020]
00ea49f4  488d9c2480010000        LEA RBX,[RSP + 0x180]
00ea49fc  0f1f4000                NOP dword ptr [RAX]
00ea4a00  e8bbb056ff              CALL 0x0040fac0
00ea4a05  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00ea4a0d  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00ea4a11  bbc8000000              MOV EBX,0xc8
00ea4a16  488d0d03d61900          LEA RCX,[0x1042020]
00ea4a1d  4889c7                  MOV RDI,RAX
00ea4a20  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00ea4a28  ffd2                    CALL RDX
00ea4a2a  4881c4c8010000          ADD RSP,0x1c8
00ea4a31  5d                      POP RBP
00ea4a32  c3                      RET
00ea4a33  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea4a3b  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00ea4a43  e8d860e7ff              CALL 0x00d1ab20
00ea4a48  4883fb06                CMP RBX,0x6
00ea4a4c  7c05                    JL 0x00ea4a53
00ea4a4e  bb06000000              MOV EBX,0x6
00ea4a53  488b1556d93b01          MOV RDX,qword ptr [0x022623b0]
00ea4a5a  0f100d07d0c500          MOVUPS XMM1,xmmword ptr [0x01b01a68]
00ea4a61  0f118c24f8000000        MOVUPS xmmword ptr [RSP + 0xf8],XMM1
00ea4a69  0f100d08d0c500          MOVUPS XMM1,xmmword ptr [0x01b01a78]
00ea4a70  0f118c2408010000        MOVUPS xmmword ptr [RSP + 0x108],XMM1
00ea4a78  0f100d09d0c500          MOVUPS XMM1,xmmword ptr [0x01b01a88]
00ea4a7f  0f118c2418010000        MOVUPS xmmword ptr [RSP + 0x118],XMM1
00ea4a87  0f100d0ad0c500          MOVUPS XMM1,xmmword ptr [0x01b01a98]
00ea4a8e  0f118c2428010000        MOVUPS xmmword ptr [RSP + 0x128],XMM1
00ea4a96  4c8b9c24b0000000        MOV R11,qword ptr [RSP + 0xb0]
00ea4a9e  4d8b23                  MOV R12,qword ptr [R11]
00ea4aa1  498b4b08                MOV RCX,qword ptr [R11 + 0x8]
00ea4aa5  4c89a42400010000        MOV qword ptr [RSP + 0x100],R12
00ea4aad  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00ea4ab5  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00ea4abd  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00ea4ac5  f20f108424f8000000      MOVSD XMM0,qword ptr [RSP + 0xf8]
00ea4ace  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00ea4ad6  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00ea4ade  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00ea4ae6  4989c0                  MOV R8,RAX
00ea4ae9  4989d9                  MOV R9,RBX
00ea4aec  4889d0                  MOV RAX,RDX
00ea4aef  4c89e3                  MOV RBX,R12
00ea4af2  e8494ee5ff              CALL 0x00cf9940
00ea4af7  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00ea4aff  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00ea4b03  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00ea4b07  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00ea4b0f  0f100a                  MOVUPS XMM1,xmmword ptr [RDX]
00ea4b12  4d8b5b20                MOV R11,qword ptr [R11 + 0x20]
00ea4b16  0f110c24                MOVUPS xmmword ptr [RSP],XMM1
00ea4b1a  0f104a10                MOVUPS XMM1,xmmword ptr [RDX + 0x10]
00ea4b1e  0f114c2410              MOVUPS xmmword ptr [RSP + 0x10],XMM1
00ea4b23  0f104a20                MOVUPS XMM1,xmmword ptr [RDX + 0x20]
00ea4b27  0f114c2420              MOVUPS xmmword ptr [RSP + 0x20],XMM1
00ea4b2c  0f104a30                MOVUPS XMM1,xmmword ptr [RDX + 0x30]
00ea4b30  0f114c2430              MOVUPS xmmword ptr [RSP + 0x30],XMM1
00ea4b35  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00ea4b3d  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00ea4b45  41ffd3                  CALL R11
00ea4b48  4885ff                  TEST RDI,RDI
00ea4b4b  7574                    JNZ 0x00ea4bc1
00ea4b4d  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00ea4b52  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00ea4b57  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00ea4b5f  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00ea4b67  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00ea4b6f  e84c29e7ff              CALL 0x00d174c0
00ea4b74  84c0                    TEST AL,AL
00ea4b76  753f                    JNZ 0x00ea4bb7
00ea4b78  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00ea4b80  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea4b85  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00ea4b8a  e831b256ff              CALL 0x0040fdc0
00ea4b8f  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00ea4b97  488b92d0000000          MOV RDX,qword ptr [RDX + 0xd0]
00ea4b9e  bbc8000000              MOV EBX,0xc8
00ea4ba3  488d0d16c30d00          LEA RCX,[0xf80ec0]
00ea4baa  4889c7                  MOV RDI,RAX
00ea4bad  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00ea4bb5  ffd2                    CALL RDX
00ea4bb7  4881c4c8010000          ADD RSP,0x1c8
00ea4bbe  5d                      POP RBP
00ea4bbf  90                      NOP
00ea4bc0  c3                      RET
00ea4bc1  4c89442468              MOV qword ptr [RSP + 0x68],R8
00ea4bc6  488b0de3d73b01          MOV RCX,qword ptr [0x022623b0]
00ea4bcd  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00ea4bd5  4c89c0                  MOV RAX,R8
00ea4bd8  bb0a000000              MOV EBX,0xa
00ea4bdd  0f1f00                  NOP dword ptr [RAX]
00ea4be0  e87b855eff              CALL 0x0048d160
00ea4be5  0f1005bccec500          MOVUPS XMM0,xmmword ptr [0x01b01aa8]
00ea4bec  0f118424b8000000        MOVUPS xmmword ptr [RSP + 0xb8],XMM0
00ea4bf4  0f1005bdcec500          MOVUPS XMM0,xmmword ptr [0x01b01ab8]
00ea4bfb  0f118424c8000000        MOVUPS xmmword ptr [RSP + 0xc8],XMM0
00ea4c03  0f1005becec500          MOVUPS XMM0,xmmword ptr [0x01b01ac8]
00ea4c0a  0f118424d8000000        MOVUPS xmmword ptr [RSP + 0xd8],XMM0
00ea4c12  0f1005bfcec500          MOVUPS XMM0,xmmword ptr [0x01b01ad8]
00ea4c19  0f118424e8000000        MOVUPS xmmword ptr [RSP + 0xe8],XMM0
00ea4c21  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00ea4c29  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00ea4c31  f20f108424b8000000      MOVSD XMM0,qword ptr [RSP + 0xb8]
00ea4c3a  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00ea4c42  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00ea4c4a  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00ea4c52  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00ea4c5a  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00ea4c62  4889d9                  MOV RCX,RBX
00ea4c65  4889c3                  MOV RBX,RAX
00ea4c68  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00ea4c70  e8cb4ce5ff              CALL 0x00cf9940
00ea4c75  488b1d1cd73b01          MOV RBX,qword ptr [0x02262398]
00ea4c7c  488d053da60e00          LEA RAX,[0xf8f2c0]
00ea4c83  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00ea4c88  e8b31857ff              CALL 0x00416540
00ea4c8d  488b08                  MOV RCX,qword ptr [RAX]
00ea4c90  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00ea4c94  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00ea4c9d  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00ea4ca6  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00ea4caf  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00ea4cb8  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00ea4cc1  488d3538d82400          LEA RSI,[0x10f2500]
00ea4cc8  4889b42460010000        MOV qword ptr [RSP + 0x160],RSI
00ea4cd0  48c784246801000006000000  MOV qword ptr [RSP + 0x168],0x6
00ea4cdc  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00ea4ce4  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00ea4cec  488d052dd31900          LEA RAX,[0x1042020]
00ea4cf3  488d9c2438010000        LEA RBX,[RSP + 0x138]
00ea4cfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea4d00  e8bbad56ff              CALL 0x0040fac0
00ea4d05  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00ea4d0d  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea4d11  bbc8000000              MOV EBX,0xc8
00ea4d16  4889c7                  MOV RDI,RAX
00ea4d19  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00ea4d21  4889ca                  MOV RDX,RCX
00ea4d24  488d0df5d21900          LEA RCX,[0x1042020]
00ea4d2b  ffd2                    CALL RDX
00ea4d2d  4881c4c8010000          ADD RSP,0x1c8
00ea4d34  5d                      POP RBP
00ea4d35  c3                      RET
00ea4d36  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea4d3b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea4d40  e8fbcf5cff              CALL 0x00471d40
00ea4d45  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea4d4a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea4d4f  e9acfaffff              JMP 0x00ea4800
