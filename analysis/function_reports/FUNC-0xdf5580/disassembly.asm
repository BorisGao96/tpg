// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).Completions
// function_id: FUNC-0xdf5580
// entry: 0xdf5580  body_end(excl): 0xdf5cf2
// instructions: 325

00df5580  4c8da42458feffff        LEA R12,[RSP + -0x1a8]
00df5588  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df558c  0f8627070000            JBE 0x00df5cb9
00df5592  55                      PUSH RBP
00df5593  4889e5                  MOV RBP,RSP
00df5596  4881ec20020000          SUB RSP,0x220
00df559d  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00df55a5  48899c2490030000        MOV qword ptr [RSP + 0x390],RBX
00df55ad  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00df55b5  4883bc24c002000000      CMP qword ptr [RSP + 0x2c0],0x0
00df55be  6690                    NOP
00df55c0  752c                    JNZ 0x00df55ee
00df55c2  488d05374f1400          LEA RAX,[0xf3a500]
00df55c9  e8b2cd61ff              CALL 0x00412380
00df55ce  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00df55d6  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df55de  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df55e6  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df55ee  4883bc244803000000      CMP qword ptr [RSP + 0x348],0x0
00df55f7  752f                    JNZ 0x00df5628
00df55f9  488d05004f1400          LEA RAX,[0xf3a500]
00df5600  e87bcd61ff              CALL 0x00412380
00df5605  c60001                  MOV byte ptr [RAX],0x1
00df5608  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00df5610  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df5618  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df5620  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df5628  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00df5631  752f                    JNZ 0x00df5662
00df5633  488d05c64e1400          LEA RAX,[0xf3a500]
00df563a  e841cd61ff              CALL 0x00412380
00df563f  c60001                  MOV byte ptr [RAX],0x1
00df5642  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00df564a  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df5652  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df565a  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df5662  4883bc245803000000      CMP qword ptr [RSP + 0x358],0x0
00df566b  7538                    JNZ 0x00df56a5
00df566d  488d058c4f1400          LEA RAX,[0xf3a600]
00df5674  e807cd61ff              CALL 0x00412380
00df5679  f20f1005f7b7cf00        MOVSD XMM0,qword ptr [0x01af0e78]
00df5681  f20f1100                MOVSD qword ptr [RAX],XMM0
00df5685  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00df568d  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df5695  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df569d  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df56a5  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00df56ad  4885d2                  TEST RDX,RDX
00df56b0  7449                    JZ 0x00df56fb
00df56b2  4c8b8370010000          MOV R8,qword ptr [RBX + 0x170]
00df56b9  0fb612                  MOVZX EDX,byte ptr [RDX]
00df56bc  4c8d0dfdd34101          LEA R9,[0x2212ac0]
00df56c3  498d34d1                LEA RSI,[R9 + RDX*0x8]
00df56c7  4889c8                  MOV RAX,RCX
00df56ca  b914000000              MOV ECX,0x14
00df56cf  488d3d2a4e1400          LEA RDI,[0xf3a500]
00df56d6  488d1d2fde3000          LEA RBX,[0x110350c]
00df56dd  0f1f00                  NOP dword ptr [RAX]
00df56e0  41ffd0                  CALL R8
00df56e3  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df56eb  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df56f3  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df56fb  4883bc248802000000      CMP qword ptr [RSP + 0x288],0x0
00df5704  0f84d8000000            JZ 0x00df57e2
00df570a  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00df5711  4889c8                  MOV RAX,RCX
00df5714  ffd2                    CALL RDX
00df5716  e8a5f3ffff              CALL 0x00df4ac0
00df571b  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00df5723  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00df572b  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00df5733  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00df573b  488bb42490020000        MOV RSI,qword ptr [RSP + 0x290]
00df5743  4889c8                  MOV RAX,RCX
00df5746  4889d3                  MOV RBX,RDX
00df5749  4889f1                  MOV RCX,RSI
00df574c  e86fa661ff              CALL 0x0040fdc0
00df5751  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00df575a  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00df5763  488d0df62f1300          LEA RCX,[0xf28760]
00df576a  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00df5772  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00df577a  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00df5782  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00df578a  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00df5792  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00df579a  488d05ff8e1f00          LEA RAX,[0xfee6a0]
00df57a1  488d9c2400020000        LEA RBX,[RSP + 0x200]
00df57a9  e812a361ff              CALL 0x0040fac0
00df57ae  4889c3                  MOV RBX,RAX
00df57b1  488d05e88e1f00          LEA RAX,[0xfee6a0]
00df57b8  e8a3c472ff              CALL 0x00521c60
00df57bd  0f1f00                  NOP dword ptr [RAX]
00df57c0  4885ff                  TEST RDI,RDI
00df57c3  7505                    JNZ 0x00df57ca
00df57c5  e856bfffff              CALL 0x00df1720
00df57ca  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df57d2  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df57da  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df57e2  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00df57ea  488bb42448020000        MOV RSI,qword ptr [RSP + 0x248]
00df57f2  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00df57fa  e801050000              CALL 0x00df5d00
00df57ff  488d05da012d00          LEA RAX,[0x10c59e0]
00df5806  488d9c2430020000        LEA RBX,[RSP + 0x230]
00df580e  e8ada261ff              CALL 0x0040fac0
00df5813  4889c3                  MOV RBX,RAX
00df5816  488d05c3012d00          LEA RAX,[0x10c59e0]
00df581d  0f1f00                  NOP dword ptr [RAX]
00df5820  e83bc472ff              CALL 0x00521c60
00df5825  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00df582d  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00df5835  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00df583d  488d059c012d00          LEA RAX,[0x10c59e0]
00df5844  e837cb61ff              CALL 0x00412380
00df5849  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00df5851  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00df5859  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00df5861  488d3df8fe1100          LEA RDI,[0xf15760]
00df5868  4889c6                  MOV RSI,RAX
00df586b  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00df5873  e8885b72ff              CALL 0x0051b400
00df5878  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00df5880  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00df5884  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00df5888  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00df588c  e80f910200              CALL 0x00e1e9a0
00df5891  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00df5899  48895a18                MOV qword ptr [RDX + 0x18],RBX
00df589d  48894a20                MOV qword ptr [RDX + 0x20],RCX
00df58a1  833d383d4a0100          CMP dword ptr [0x022995e0],0x0
00df58a8  7410                    JZ 0x00df58ba
00df58aa  e811e467ff              CALL 0x00473cc0
00df58af  498903                  MOV qword ptr [R11],RAX
00df58b2  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00df58b6  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df58ba  48894210                MOV qword ptr [RDX + 0x10],RAX
00df58be  488d051b012d00          LEA RAX,[0x10c59e0]
00df58c5  4889d3                  MOV RBX,RDX
00df58c8  e8f3a161ff              CALL 0x0040fac0
00df58cd  4889c3                  MOV RBX,RAX
00df58d0  488d0509012d00          LEA RAX,[0x10c59e0]
00df58d7  e884c372ff              CALL 0x00521c60
00df58dc  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00df58e4  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00df58ec  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00df58f4  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00df58f8  488b7118                MOV RSI,qword ptr [RCX + 0x18]
00df58fc  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00df5900  4889d0                  MOV RAX,RDX
00df5903  4889f3                  MOV RBX,RSI
00df5906  e8b5a461ff              CALL 0x0040fdc0
00df590b  4889c3                  MOV RBX,RAX
00df590e  488d058b2d1300          LEA RAX,[0xf286a0]
00df5915  e846c372ff              CALL 0x00521c60
00df591a  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00df5922  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00df592a  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00df5932  4885c9                  TEST RCX,RCX
00df5935  740b                    JZ 0x00df5942
00df5937  488b11                  MOV RDX,qword ptr [RCX]
00df593a  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00df593e  6690                    NOP
00df5940  eb04                    JMP 0x00df5946
00df5942  31c9                    XOR ECX,ECX
00df5944  31d2                    XOR EDX,EDX
00df5946  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00df594e  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00df5956  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00df595e  488b9c2498030000        MOV RBX,qword ptr [RSP + 0x398]
00df5966  e8f55ff2ff              CALL 0x00d1b960
00df596b  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00df5973  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00df597c  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00df5985  488d0d344b1400          LEA RCX,[0xf3a4c0]
00df598c  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00df5994  488d1555e4cf00          LEA RDX,[0x1af3df0]
00df599b  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00df59a3  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00df59ab  31c0                    XOR EAX,EAX
00df59ad  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00df59b5  e8463e66ff              CALL 0x00459800
00df59ba  e861a361ff              CALL 0x0040fd20
00df59bf  488d0dfa4a1400          LEA RCX,[0xf3a4c0]
00df59c6  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00df59ce  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00df59d6  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00df59de  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00df59e6  bf02000000              MOV EDI,0x2
00df59eb  4889f9                  MOV RCX,RDI
00df59ee  e84defcdff              CALL 0x00ad4940
00df59f3  31c0                    XOR EAX,EAX
00df59f5  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00df59fd  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00df5a05  e8f63d66ff              CALL 0x00459800
00df5a0a  e811a361ff              CALL 0x0040fd20
00df5a0f  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00df5a17  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df5a1e  488d1df9ca2f00          LEA RBX,[0x10f251e]
00df5a25  488d3d944a1400          LEA RDI,[0xf3a4c0]
00df5a2c  4889c6                  MOV RSI,RAX
00df5a2f  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5a37  b906000000              MOV ECX,0x6
00df5a3c  ffd2                    CALL RDX
00df5a3e  31c0                    XOR EAX,EAX
00df5a40  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00df5a48  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00df5a50  e8ab3d66ff              CALL 0x00459800
00df5a55  e8c6a261ff              CALL 0x0040fd20
00df5a5a  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00df5a62  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df5a69  488d1d1ffc2f00          LEA RBX,[0x10f568f]
00df5a70  488d3d494a1400          LEA RDI,[0xf3a4c0]
00df5a77  4889c6                  MOV RSI,RAX
00df5a7a  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5a82  b908000000              MOV ECX,0x8
00df5a87  ffd2                    CALL RDX
00df5a89  31c0                    XOR EAX,EAX
00df5a8b  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00df5a93  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00df5a9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df5aa0  e85b3d66ff              CALL 0x00459800
00df5aa5  e876a261ff              CALL 0x0040fd20
00df5aaa  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00df5ab2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df5ab9  488d1d1f633000          LEA RBX,[0x10fbddf]
00df5ac0  488d3df9491400          LEA RDI,[0xf3a4c0]
00df5ac7  4889c6                  MOV RSI,RAX
00df5aca  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5ad2  b90e000000              MOV ECX,0xe
00df5ad7  ffd2                    CALL RDX
00df5ad9  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00df5ae1  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00df5ae9  e832a261ff              CALL 0x0040fd20
00df5aee  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00df5af6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df5afd  488d1d4f4a2f00          LEA RBX,[0x10ea553]
00df5b04  488d3db5491400          LEA RDI,[0xf3a4c0]
00df5b0b  4889c6                  MOV RSI,RAX
00df5b0e  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5b16  b904000000              MOV ECX,0x4
00df5b1b  ffd2                    CALL RDX
00df5b1d  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00df5b25  488b9c2420030000        MOV RBX,qword ptr [RSP + 0x320]
00df5b2d  e8eea161ff              CALL 0x0040fd20
00df5b32  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00df5b3a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df5b41  488d1d3ffb2f00          LEA RBX,[0x10f5687]
00df5b48  488d3d71491400          LEA RDI,[0xf3a4c0]
00df5b4f  4889c6                  MOV RSI,RAX
00df5b52  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5b5a  b908000000              MOV ECX,0x8
00df5b5f  90                      NOP
00df5b60  ffd2                    CALL RDX
00df5b62  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00df5b6a  4885c9                  TEST RCX,RCX
00df5b6d  743c                    JZ 0x00df5bab
00df5b6f  488b942490030000        MOV RDX,qword ptr [RSP + 0x390]
00df5b77  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00df5b7e  440fb609                MOVZX R9D,byte ptr [RCX]
00df5b82  4c8d1537cf4101          LEA R10,[0x2212ac0]
00df5b89  4b8d34ca                LEA RSI,[R10 + R9*0x8]
00df5b8d  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5b95  488d1d3ba03000          LEA RBX,[0x10ffbd7]
00df5b9c  b911000000              MOV ECX,0x11
00df5ba1  488d3d58491400          LEA RDI,[0xf3a500]
00df5ba8  41ffd0                  CALL R8
00df5bab  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00df5bb3  4885d2                  TEST RDX,RDX
00df5bb6  743b                    JZ 0x00df5bf3
00df5bb8  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00df5bc0  4d8b8870010000          MOV R9,qword ptr [R8 + 0x170]
00df5bc7  0fb612                  MOVZX EDX,byte ptr [RDX]
00df5bca  4c8d15efce4101          LEA R10,[0x2212ac0]
00df5bd1  498d34d2                LEA RSI,[R10 + RDX*0x8]
00df5bd5  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00df5bdd  488d1df6133000          LEA RBX,[0x10f6fda]
00df5be4  b909000000              MOV ECX,0x9
00df5be9  488d3d10491400          LEA RDI,[0xf3a500]
00df5bf0  41ffd1                  CALL R9
00df5bf3  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00df5bfb  803a00                  CMP byte ptr [RDX],0x0
00df5bfe  6690                    NOP
00df5c00  7457                    JZ 0x00df5c59
00df5c02  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00df5c0a  48891424                MOV qword ptr [RSP],RDX
00df5c0e  488d7c2408              LEA RDI,[RSP + 0x8]
00df5c13  488db42438020000        LEA RSI,[RSP + 0x238]
00df5c1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df5c20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df5c25  488d6c24f0              LEA RBP,[RSP + -0x10]
00df5c2a  e8ebe967ff              CALL 0x0047461a
00df5c2f  488b6d00                MOV RBP,qword ptr [RBP]
00df5c33  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df5c3b  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df5c43  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df5c4b  e890ec0000              CALL 0x00e048e0
00df5c50  4881c420020000          ADD RSP,0x220
00df5c57  5d                      POP RBP
00df5c58  c3                      RET
00df5c59  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00df5c61  48891424                MOV qword ptr [RSP],RDX
00df5c65  488d7c2408              LEA RDI,[RSP + 0x8]
00df5c6a  488db42438020000        LEA RSI,[RSP + 0x238]
00df5c72  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df5c7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df5c80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df5c85  488d6c24f0              LEA RBP,[RSP + -0x10]
00df5c8a  e88be967ff              CALL 0x0047461a
00df5c8f  488b6d00                MOV RBP,qword ptr [RBP]
00df5c93  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00df5c9b  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00df5ca3  488b8c2498030000        MOV RCX,qword ptr [RSP + 0x398]
00df5cab  e830ac0100              CALL 0x00e108e0
00df5cb0  4881c420020000          ADD RSP,0x220
00df5cb7  5d                      POP RBP
00df5cb8  c3                      RET
00df5cb9  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00df5cc1  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00df5cc9  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00df5cd1  e80ac167ff              CALL 0x00471de0
00df5cd6  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00df5cde  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00df5ce6  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00df5cee  e98df8ffff              JMP 0x00df5580
