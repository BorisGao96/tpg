// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).preReportUse
// function_id: FUNC-0xdff2e0
// entry: 0xdff2e0  body_end(excl): 0xdffe52
// instructions: 519

00dff2e0  4c8da42458feffff        LEA R12,[RSP + -0x1a8]
00dff2e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00dff2ec  0f862f0b0000            JBE 0x00dffe21
00dff2f2  55                      PUSH RBP
00dff2f3  4889e5                  MOV RBP,RSP
00dff2f6  4881ec20020000          SUB RSP,0x220
00dff2fd  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00dff305  4889bc2458010000        MOV qword ptr [RSP + 0x158],RDI
00dff30d  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00dff315  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00dff31d  4889d8                  MOV RAX,RBX
00dff320  4889cb                  MOV RBX,RCX
00dff323  e8f8b7f1ff              CALL 0x00d1ab20
00dff328  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dff330  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00dff338  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff340  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff348  e8d3b1f1ff              CALL 0x00d1a520
00dff34d  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00dff355  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff35d  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff365  e83695f1ff              CALL 0x00d188a0
00dff36a  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00dff372  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff37a  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff382  e89990f1ff              CALL 0x00d18420
00dff387  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00dff38f  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00dff397  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff39f  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff3a7  e8b495f1ff              CALL 0x00d18960
00dff3ac  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00dff3b4  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff3bc  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff3c4  e89785f1ff              CALL 0x00d17960
00dff3c9  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00dff3d1  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00dff3d9  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff3e1  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff3e9  e83283f1ff              CALL 0x00d17720
00dff3ee  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00dff3f6  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00dff3fe  480fafca                IMUL RCX,RDX
00dff402  488dbc2490010000        LEA RDI,[RSP + 0x190]
00dff40a  488d7fd0                LEA RDI,[RDI + -0x30]
00dff40e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dff417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dff420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dff425  488d6c24f0              LEA RBP,[RSP + -0x10]
00dff42a  e84a4f67ff              CALL 0x00474379
00dff42f  488b6d00                MOV RBP,qword ptr [RBP]
00dff433  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00dff43b  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00dff443  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00dff44b  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00dff453  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00dff45b  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00dff463  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00dff46b  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00dff473  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00dff47b  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00dff483  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00dff48b  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00dff493  48899c24e0010000        MOV qword ptr [RSP + 0x1e0],RBX
00dff49b  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00dff4a3  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00dff4ab  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00dff4b3  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00dff4bb  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dff4c3  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00dff4c7  488b8180000000          MOV RAX,qword ptr [RCX + 0x80]
00dff4ce  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00dff4d2  4889e7                  MOV RDI,RSP
00dff4d5  488db42490010000        LEA RSI,[RSP + 0x190]
00dff4dd  0f1f00                  NOP dword ptr [RAX]
00dff4e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dff4e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00dff4ea  e8d35167ff              CALL 0x004746c2
00dff4ef  488b6d00                MOV RBP,qword ptr [RBP]
00dff4f3  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00dff4fb  4889ca                  MOV RDX,RCX
00dff4fe  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dff506  ffd2                    CALL RDX
00dff508  4885f6                  TEST RSI,RSI
00dff50b  0f842f020000            JZ 0x00dff740
00dff511  4c898c24e0000000        MOV qword ptr [RSP + 0xe0],R9
00dff519  4883bc24a801000006      CMP qword ptr [RSP + 0x1a8],0x6
00dff522  7d04                    JGE 0x00dff528
00dff524  31c0                    XOR EAX,EAX
00dff526  eb25                    JMP 0x00dff54d
00dff528  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00dff530  488d1dcf2f2f00          LEA RBX,[0x10f2506]
00dff537  b906000000              MOV ECX,0x6
00dff53c  0f1f4000                NOP dword ptr [RAX]
00dff540  e83b8260ff              CALL 0x00407780
00dff545  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00dff54d  84c0                    TEST AL,AL
00dff54f  752a                    JNZ 0x00dff57b
00dff551  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00dff559  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00dff561  488d0da42f2f00          LEA RCX,[0x10f250c]
00dff568  bf06000000              MOV EDI,0x6
00dff56d  e88e5c71ff              CALL 0x00515200
00dff572  4885c0                  TEST RAX,RAX
00dff575  0f8c59010000            JL 0x00dff6d4
00dff57b  488d059ee72900          LEA RAX,[0x109dd20]
00dff582  488d9c2490010000        LEA RBX,[RSP + 0x190]
00dff58a  e8310561ff              CALL 0x0040fac0
00dff58f  4889c3                  MOV RBX,RAX
00dff592  488d0587e72900          LEA RAX,[0x109dd20]
00dff599  e8c22672ff              CALL 0x00521c60
00dff59e  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00dff5a6  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00dff5ae  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00dff5b6  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff5be  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff5c6  e895c3f1ff              CALL 0x00d1b960
00dff5cb  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00dff5d3  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00dff5dc  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00dff5e5  488d0dd4ae1300          LEA RCX,[0xf3a4c0]
00dff5ec  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00dff5f4  488d156548cf00          LEA RDX,[0x1af3e60]
00dff5fb  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00dff603  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00dff60b  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dff613  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00dff61b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dff620  e89b0761ff              CALL 0x0040fdc0
00dff625  488d0db49d1200          LEA RCX,[0xf293e0]
00dff62c  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00dff634  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00dff63c  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00dff644  488d9c2470010000        LEA RBX,[RSP + 0x170]
00dff64c  b902000000              MOV ECX,0x2
00dff651  4889cf                  MOV RDI,RCX
00dff654  e86751cdff              CALL 0x00ad47c0
00dff659  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00dff662  488d0d57ae1300          LEA RCX,[0xf3a4c0]
00dff669  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00dff671  488d15f847cf00          LEA RDX,[0x1af3e70]
00dff678  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00dff680  488d9c2460010000        LEA RBX,[RSP + 0x160]
00dff688  bf01000000              MOV EDI,0x1
00dff68d  4889f9                  MOV RCX,RDI
00dff690  e8ab52cdff              CALL 0x00ad4940
00dff695  90                      NOP
00dff696  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dff69e  488d1d1bae1300          LEA RBX,[0xf3a4c0]
00dff6a5  488d0dd447cf00          LEA RCX,[0x1af3e80]
00dff6ac  488d3d4dae1300          LEA RDI,[0xf3a500]
00dff6b3  488d350e344101          LEA RSI,[0x2212ac8]
00dff6ba  e821e767ff              CALL 0x0047dde0
00dff6bf  b8c8000000              MOV EAX,0xc8
00dff6c4  31db                    XOR EBX,EBX
00dff6c6  31c9                    XOR ECX,ECX
00dff6c8  4889df                  MOV RDI,RBX
00dff6cb  4881c420020000          ADD RSP,0x220
00dff6d2  5d                      POP RBP
00dff6d3  c3                      RET
00dff6d4  90                      NOP
00dff6d5  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dff6dd  488d1ddcad1300          LEA RBX,[0xf3a4c0]
00dff6e4  488d0da547cf00          LEA RCX,[0x1af3e90]
00dff6eb  488d3d0eae1300          LEA RDI,[0xf3a500]
00dff6f2  488d35cf334101          LEA RSI,[0x2212ac8]
00dff6f9  e8e2e667ff              CALL 0x0047dde0
00dff6fe  488b1d932c4601          MOV RBX,qword ptr [0x02262398]
00dff705  488d05b4fb1800          LEA RAX,[0xf8f2c0]
00dff70c  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00dff714  e8276e61ff              CALL 0x00416540
00dff719  488b08                  MOV RCX,qword ptr [RAX]
00dff71c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dff720  b8f4010000              MOV EAX,0x1f4
00dff725  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dff72d  4881c420020000          ADD RSP,0x220
00dff734  5d                      POP RBP
00dff735  c3                      RET
00dff740  483d98750000            CMP RAX,0x7598
00dff746  0f84f5050000            JZ 0x00dffd41
00dff74c  483d97750000            CMP RAX,0x7597
00dff752  0f8409050000            JZ 0x00dffc61
00dff758  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dff760  483d95750000            CMP RAX,0x7595
00dff766  0f8415040000            JZ 0x00dffb81
00dff76c  483d96750000            CMP RAX,0x7596
00dff772  0f8426030000            JZ 0x00dffa9e
00dff778  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dff780  4885c0                  TEST RAX,RAX
00dff783  0f849c020000            JZ 0x00dffa25
00dff789  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00dff791  488d0588cb1400          LEA RAX,[0xf4c320]
00dff798  e8e32b61ff              CALL 0x00412380
00dff79d  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00dff7a5  488d0d14ad1300          LEA RCX,[0xf3a4c0]
00dff7ac  488908                  MOV qword ptr [RAX],RCX
00dff7af  488d15ea22cf00          LEA RDX,[0x1af1aa0]
00dff7b6  48895008                MOV qword ptr [RAX + 0x8],RDX
00dff7ba  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00dff7c2  e8d90461ff              CALL 0x0040fca0
00dff7c7  488d0d72ae1300          LEA RCX,[0xf3a640]
00dff7ce  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00dff7d6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00dff7da  833dff9d490100          CMP dword ptr [0x022995e0],0x0
00dff7e1  7410                    JZ 0x00dff7f3
00dff7e3  e8d84467ff              CALL 0x00473cc0
00dff7e8  498903                  MOV qword ptr [R11],RAX
00dff7eb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00dff7ef  4d894308                MOV qword ptr [R11 + 0x8],R8
00dff7f3  48894218                MOV qword ptr [RDX + 0x18],RAX
00dff7f7  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff7ff  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff807  4889d1                  MOV RCX,RDX
00dff80a  bf02000000              MOV EDI,0x2
00dff80f  4889fe                  MOV RSI,RDI
00dff812  e889c6f1ff              CALL 0x00d1bea0
00dff817  4883bc24a801000006      CMP qword ptr [RSP + 0x1a8],0x6
00dff820  7d04                    JGE 0x00dff826
00dff822  31c0                    XOR EAX,EAX
00dff824  eb1a                    JMP 0x00dff840
00dff826  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00dff82e  488d1dd12c2f00          LEA RBX,[0x10f2506]
00dff835  b906000000              MOV ECX,0x6
00dff83a  e8417f60ff              CALL 0x00407780
00dff83f  90                      NOP
00dff840  84c0                    TEST AL,AL
00dff842  752a                    JNZ 0x00dff86e
00dff844  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00dff84c  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00dff854  488d0db12c2f00          LEA RCX,[0x10f250c]
00dff85b  bf06000000              MOV EDI,0x6
00dff860  e89b5971ff              CALL 0x00515200
00dff865  4885c0                  TEST RAX,RAX
00dff868  0f8c5b010000            JL 0x00dff9c9
00dff86e  488d05abe42900          LEA RAX,[0x109dd20]
00dff875  488d9c2490010000        LEA RBX,[RSP + 0x190]
00dff87d  0f1f00                  NOP dword ptr [RAX]
00dff880  e83b0261ff              CALL 0x0040fac0
00dff885  4889c3                  MOV RBX,RAX
00dff888  488d0591e42900          LEA RAX,[0x109dd20]
00dff88f  e8cc2372ff              CALL 0x00521c60
00dff894  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00dff89c  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00dff8a4  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00dff8ac  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dff8b4  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dff8bc  0f1f4000                NOP dword ptr [RAX]
00dff8c0  e89bc0f1ff              CALL 0x00d1b960
00dff8c5  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00dff8cd  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00dff8d6  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00dff8df  488d0ddaab1300          LEA RCX,[0xf3a4c0]
00dff8e6  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00dff8ee  488d156b45cf00          LEA RDX,[0x1af3e60]
00dff8f5  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00dff8fd  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00dff905  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dff90d  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00dff915  e8a60461ff              CALL 0x0040fdc0
00dff91a  488d0dbf9a1200          LEA RCX,[0xf293e0]
00dff921  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00dff929  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00dff931  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00dff939  488d9c2470010000        LEA RBX,[RSP + 0x170]
00dff941  b902000000              MOV ECX,0x2
00dff946  4889cf                  MOV RDI,RCX
00dff949  e8724ecdff              CALL 0x00ad47c0
00dff94e  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00dff957  488d0d62ab1300          LEA RCX,[0xf3a4c0]
00dff95e  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00dff966  488d150345cf00          LEA RDX,[0x1af3e70]
00dff96d  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00dff975  488d9c2460010000        LEA RBX,[RSP + 0x160]
00dff97d  bf01000000              MOV EDI,0x1
00dff982  4889f9                  MOV RCX,RDI
00dff985  e8b64fcdff              CALL 0x00ad4940
00dff98a  90                      NOP
00dff98b  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dff993  488d1d26ab1300          LEA RBX,[0xf3a4c0]
00dff99a  488d0ddf44cf00          LEA RCX,[0x1af3e80]
00dff9a1  488d3d58ab1300          LEA RDI,[0xf3a500]
00dff9a8  488d3519314101          LEA RSI,[0x2212ac8]
00dff9af  e82ce467ff              CALL 0x0047dde0
00dff9b4  b8c8000000              MOV EAX,0xc8
00dff9b9  31db                    XOR EBX,EBX
00dff9bb  31c9                    XOR ECX,ECX
00dff9bd  4889df                  MOV RDI,RBX
00dff9c0  4881c420020000          ADD RSP,0x220
00dff9c7  5d                      POP RBP
00dff9c8  c3                      RET
00dff9c9  90                      NOP
00dff9ca  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dff9d2  488d1de7aa1300          LEA RBX,[0xf3a4c0]
00dff9d9  488d0db044cf00          LEA RCX,[0x1af3e90]
00dff9e0  488d3d19ab1300          LEA RDI,[0xf3a500]
00dff9e7  488d35da304101          LEA RSI,[0x2212ac8]
00dff9ee  e8ede367ff              CALL 0x0047dde0
00dff9f3  488b1d9e294601          MOV RBX,qword ptr [0x02262398]
00dff9fa  488d05bff81800          LEA RAX,[0xf8f2c0]
00dffa01  b9eb030000              MOV ECX,0x3eb
00dffa06  e8356b61ff              CALL 0x00416540
00dffa0b  488b08                  MOV RCX,qword ptr [RAX]
00dffa0e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dffa12  b8f4010000              MOV EAX,0x1f4
00dffa17  bbeb030000              MOV EBX,0x3eb
00dffa1c  4881c420020000          ADD RSP,0x220
00dffa23  5d                      POP RBP
00dffa24  c3                      RET
00dffa25  4889f8                  MOV RAX,RDI
00dffa28  e8730261ff              CALL 0x0040fca0
00dffa2d  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dffa35  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00dffa3c  488d1d69623000          LEA RBX,[0x1105cac]
00dffa43  488d3df6ab1300          LEA RDI,[0xf3a640]
00dffa4a  4889c6                  MOV RSI,RAX
00dffa4d  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00dffa55  4889ca                  MOV RDX,RCX
00dffa58  b916000000              MOV ECX,0x16
00dffa5d  ffd2                    CALL RDX
00dffa5f  90                      NOP
00dffa60  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dffa68  488d1d51aa1300          LEA RBX,[0xf3a4c0]
00dffa6f  488d0d0a44cf00          LEA RCX,[0x1af3e80]
00dffa76  488d3d83aa1300          LEA RDI,[0xf3a500]
00dffa7d  488d3544304101          LEA RSI,[0x2212ac8]
00dffa84  e857e367ff              CALL 0x0047dde0
00dffa89  b8c8000000              MOV EAX,0xc8
00dffa8e  31db                    XOR EBX,EBX
00dffa90  31c9                    XOR ECX,ECX
00dffa92  4889df                  MOV RDI,RBX
00dffa95  4881c420020000          ADD RSP,0x220
00dffa9c  5d                      POP RBP
00dffa9d  c3                      RET
00dffa9e  488d057bc81400          LEA RAX,[0xf4c320]
00dffaa5  e8d62861ff              CALL 0x00412380
00dffaaa  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00dffab2  488d0d07aa1300          LEA RCX,[0xf3a4c0]
00dffab9  488908                  MOV qword ptr [RAX],RCX
00dffabc  488d15cd1fcf00          LEA RDX,[0x1af1a90]
00dffac3  48895008                MOV qword ptr [RAX + 0x8],RDX
00dffac7  b896750000              MOV EAX,0x7596
00dffacc  e8cf0161ff              CALL 0x0040fca0
00dffad1  488d0d68ab1300          LEA RCX,[0xf3a640]
00dffad8  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00dffae0  48894a10                MOV qword ptr [RDX + 0x10],RCX
00dffae4  833df59a490100          CMP dword ptr [0x022995e0],0x0
00dffaeb  7410                    JZ 0x00dffafd
00dffaed  e8ce4167ff              CALL 0x00473cc0
00dffaf2  498903                  MOV qword ptr [R11],RAX
00dffaf5  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00dffaf9  4d894308                MOV qword ptr [R11 + 0x8],R8
00dffafd  48894218                MOV qword ptr [RDX + 0x18],RAX
00dffb01  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dffb09  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dffb11  4889d1                  MOV RCX,RDX
00dffb14  bf02000000              MOV EDI,0x2
00dffb19  4889fe                  MOV RSI,RDI
00dffb1c  0f1f4000                NOP dword ptr [RAX]
00dffb20  e87bc3f1ff              CALL 0x00d1bea0
00dffb25  90                      NOP
00dffb26  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dffb2e  488d1d8ba91300          LEA RBX,[0xf3a4c0]
00dffb35  488d0d5443cf00          LEA RCX,[0x1af3e90]
00dffb3c  488d3dbda91300          LEA RDI,[0xf3a500]
00dffb43  488d357e2f4101          LEA RSI,[0x2212ac8]
00dffb4a  e891e267ff              CALL 0x0047dde0
00dffb4f  488b1d42284601          MOV RBX,qword ptr [0x02262398]
00dffb56  488d0563f71800          LEA RAX,[0xf8f2c0]
00dffb5d  b9f0030000              MOV ECX,0x3f0
00dffb62  e8d96961ff              CALL 0x00416540
00dffb67  488b08                  MOV RCX,qword ptr [RAX]
00dffb6a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dffb6e  b891010000              MOV EAX,0x191
00dffb73  bbf0030000              MOV EBX,0x3f0
00dffb78  4881c420020000          ADD RSP,0x220
00dffb7f  5d                      POP RBP
00dffb80  c3                      RET
00dffb81  488d0598c71400          LEA RAX,[0xf4c320]
00dffb88  e8f32761ff              CALL 0x00412380
00dffb8d  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00dffb95  488d0d24a91300          LEA RCX,[0xf3a4c0]
00dffb9c  488908                  MOV qword ptr [RAX],RCX
00dffb9f  488d15da1ecf00          LEA RDX,[0x1af1a80]
00dffba6  48895008                MOV qword ptr [RAX + 0x8],RDX
00dffbaa  b895750000              MOV EAX,0x7595
00dffbaf  e8ec0061ff              CALL 0x0040fca0
00dffbb4  488d0d85aa1300          LEA RCX,[0xf3a640]
00dffbbb  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dffbc3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00dffbc7  833d129a490100          CMP dword ptr [0x022995e0],0x0
00dffbce  7410                    JZ 0x00dffbe0
00dffbd0  e8eb4067ff              CALL 0x00473cc0
00dffbd5  498903                  MOV qword ptr [R11],RAX
00dffbd8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00dffbdc  4d894308                MOV qword ptr [R11 + 0x8],R8
00dffbe0  48894218                MOV qword ptr [RDX + 0x18],RAX
00dffbe4  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dffbec  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dffbf4  4889d1                  MOV RCX,RDX
00dffbf7  bf02000000              MOV EDI,0x2
00dffbfc  4889fe                  MOV RSI,RDI
00dffbff  90                      NOP
00dffc00  e89bc2f1ff              CALL 0x00d1bea0
00dffc05  90                      NOP
00dffc06  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dffc0e  488d1daba81300          LEA RBX,[0xf3a4c0]
00dffc15  488d0d7442cf00          LEA RCX,[0x1af3e90]
00dffc1c  488d3ddda81300          LEA RDI,[0xf3a500]
00dffc23  488d359e2e4101          LEA RSI,[0x2212ac8]
00dffc2a  e8b1e167ff              CALL 0x0047dde0
00dffc2f  488b1d62274601          MOV RBX,qword ptr [0x02262398]
00dffc36  488d0583f61800          LEA RAX,[0xf8f2c0]
00dffc3d  b9ef030000              MOV ECX,0x3ef
00dffc42  e8f96861ff              CALL 0x00416540
00dffc47  488b08                  MOV RCX,qword ptr [RAX]
00dffc4a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dffc4e  b891010000              MOV EAX,0x191
00dffc53  bbef030000              MOV EBX,0x3ef
00dffc58  4881c420020000          ADD RSP,0x220
00dffc5f  5d                      POP RBP
00dffc60  c3                      RET
00dffc61  488d05b8c61400          LEA RAX,[0xf4c320]
00dffc68  e8132761ff              CALL 0x00412380
00dffc6d  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dffc75  488d0d44a81300          LEA RCX,[0xf3a4c0]
00dffc7c  488908                  MOV qword ptr [RAX],RCX
00dffc7f  488d15ea1dcf00          LEA RDX,[0x1af1a70]
00dffc86  48895008                MOV qword ptr [RAX + 0x8],RDX
00dffc8a  b897750000              MOV EAX,0x7597
00dffc8f  e80c0061ff              CALL 0x0040fca0
00dffc94  488d0da5a91300          LEA RCX,[0xf3a640]
00dffc9b  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00dffca3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00dffca7  833d3299490100          CMP dword ptr [0x022995e0],0x0
00dffcae  7410                    JZ 0x00dffcc0
00dffcb0  e80b4067ff              CALL 0x00473cc0
00dffcb5  498903                  MOV qword ptr [R11],RAX
00dffcb8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00dffcbc  4d894308                MOV qword ptr [R11 + 0x8],R8
00dffcc0  48894218                MOV qword ptr [RDX + 0x18],RAX
00dffcc4  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dffccc  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dffcd4  4889d1                  MOV RCX,RDX
00dffcd7  bf02000000              MOV EDI,0x2
00dffcdc  4889fe                  MOV RSI,RDI
00dffcdf  90                      NOP
00dffce0  e8bbc1f1ff              CALL 0x00d1bea0
00dffce5  90                      NOP
00dffce6  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dffcee  488d1dcba71300          LEA RBX,[0xf3a4c0]
00dffcf5  488d0d9441cf00          LEA RCX,[0x1af3e90]
00dffcfc  488d3dfda71300          LEA RDI,[0xf3a500]
00dffd03  488d35be2d4101          LEA RSI,[0x2212ac8]
00dffd0a  e8d1e067ff              CALL 0x0047dde0
00dffd0f  488b1d82264601          MOV RBX,qword ptr [0x02262398]
00dffd16  488d05a3f51800          LEA RAX,[0xf8f2c0]
00dffd1d  b9ee030000              MOV ECX,0x3ee
00dffd22  e8196861ff              CALL 0x00416540
00dffd27  488b08                  MOV RCX,qword ptr [RAX]
00dffd2a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dffd2e  b891010000              MOV EAX,0x191
00dffd33  bbee030000              MOV EBX,0x3ee
00dffd38  4881c420020000          ADD RSP,0x220
00dffd3f  5d                      POP RBP
00dffd40  c3                      RET
00dffd41  488d05d8c51400          LEA RAX,[0xf4c320]
00dffd48  e8332661ff              CALL 0x00412380
00dffd4d  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00dffd55  488d0d64a71300          LEA RCX,[0xf3a4c0]
00dffd5c  488908                  MOV qword ptr [RAX],RCX
00dffd5f  488d15fa1ccf00          LEA RDX,[0x1af1a60]
00dffd66  48895008                MOV qword ptr [RAX + 0x8],RDX
00dffd6a  b898750000              MOV EAX,0x7598
00dffd6f  e82cff60ff              CALL 0x0040fca0
00dffd74  488d0dc5a81300          LEA RCX,[0xf3a640]
00dffd7b  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00dffd83  48894a10                MOV qword ptr [RDX + 0x10],RCX
00dffd87  833d5298490100          CMP dword ptr [0x022995e0],0x0
00dffd8e  7410                    JZ 0x00dffda0
00dffd90  e82b3f67ff              CALL 0x00473cc0
00dffd95  498903                  MOV qword ptr [R11],RAX
00dffd98  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00dffd9c  4d894308                MOV qword ptr [R11 + 0x8],R8
00dffda0  48894218                MOV qword ptr [RDX + 0x18],RAX
00dffda4  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00dffdac  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00dffdb4  4889d1                  MOV RCX,RDX
00dffdb7  bf02000000              MOV EDI,0x2
00dffdbc  4889fe                  MOV RSI,RDI
00dffdbf  90                      NOP
00dffdc0  e8dbc0f1ff              CALL 0x00d1bea0
00dffdc5  90                      NOP
00dffdc6  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00dffdce  488d1deba61300          LEA RBX,[0xf3a4c0]
00dffdd5  488d0db440cf00          LEA RCX,[0x1af3e90]
00dffddc  488d3d1da71300          LEA RDI,[0xf3a500]
00dffde3  488d35de2c4101          LEA RSI,[0x2212ac8]
00dffdea  e8f1df67ff              CALL 0x0047dde0
00dffdef  488b1da2254601          MOV RBX,qword ptr [0x02262398]
00dffdf6  488d05c3f41800          LEA RAX,[0xf8f2c0]
00dffdfd  b9ec030000              MOV ECX,0x3ec
00dffe02  e8396761ff              CALL 0x00416540
00dffe07  488b08                  MOV RCX,qword ptr [RAX]
00dffe0a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00dffe0e  b891010000              MOV EAX,0x191
00dffe13  bbec030000              MOV EBX,0x3ec
00dffe18  4881c420020000          ADD RSP,0x220
00dffe1f  5d                      POP RBP
00dffe20  c3                      RET
00dffe21  4889442408              MOV qword ptr [RSP + 0x8],RAX
00dffe26  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00dffe2b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00dffe30  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00dffe35  e8a61f67ff              CALL 0x00471de0
00dffe3a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00dffe3f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00dffe44  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00dffe49  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00dffe4e  e98df4ffff              JMP 0x00dff2e0
