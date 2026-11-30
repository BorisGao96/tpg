// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1
// function_id: FUNC-0xd2ab80
// entry: 0xd2ab80  body_end(excl): 0xd2b67c
// instructions: 493

00d2ab80  4c8da42450fbffff        LEA R12,[RSP + -0x4b0]
00d2ab88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2ab8c  0f86e10a0000            JBE 0x00d2b673
00d2ab92  55                      PUSH RBP
00d2ab93  4889e5                  MOV RBP,RSP
00d2ab96  4881ec28050000          SUB RSP,0x528
00d2ab9d  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00d2aba6  440f11bc2418050000      MOVUPS xmmword ptr [RSP + 0x518],XMM15
00d2abaf  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d2abb7  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d2abbb  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d2abbf  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d2abc7  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d2abcb  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00d2abd3  488b7a30                MOV RDI,qword ptr [RDX + 0x30]
00d2abd7  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00d2abdf  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d2abe3  4c898424c0010000        MOV qword ptr [RSP + 0x1c0],R8
00d2abeb  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d2abef  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d2abf7  4c8d0d9a5ec900          LEA R9,[0x19c0a98]
00d2abfe  4c898c2420050000        MOV qword ptr [RSP + 0x520],R9
00d2ac06  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d2ac0e  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00d2ac17  4c8d0d620a0000          LEA R9,[0xd2b680]
00d2ac1e  4c898c2448020000        MOV qword ptr [RSP + 0x248],R9
00d2ac26  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00d2ac2e  488d8c2448020000        LEA RCX,[RSP + 0x248]
00d2ac36  48898c2418050000        MOV qword ptr [RSP + 0x518],RCX
00d2ac3e  c684246f01000003        MOV byte ptr [RSP + 0x16f],0x3
00d2ac46  488d05938b2c00          LEA RAX,[0xff37e0]
00d2ac4d  e82e776eff              CALL 0x00412380
00d2ac52  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d2ac5a  48c70000000000          MOV qword ptr [RAX],0x0
00d2ac61  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00d2ac69  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2ac6e  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2ac73  e8c59674ff              CALL 0x0047433d
00d2ac78  488b6d00                MOV RBP,qword ptr [RBP]
00d2ac7c  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00d2ac84  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d2ac88  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d2ac8c  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00d2ac90  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00d2ac98  488bbc24c0010000        MOV RDI,qword ptr [RSP + 0x1c0]
00d2aca0  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00d2aca8  4889c8                  MOV RAX,RCX
00d2acab  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00d2acb3  ffd2                    CALL RDX
00d2acb5  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00d2acbd  4889e6                  MOV RSI,RSP
00d2acc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2acc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2acca  e8599974ff              CALL 0x00474628
00d2accf  488b6d00                MOV RBP,qword ptr [RBP]
00d2acd3  488dbc2490020000        LEA RDI,[RSP + 0x290]
00d2acdb  488db424d0030000        LEA RSI,[RSP + 0x3d0]
00d2ace3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2ace8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d2aced  e8369974ff              CALL 0x00474628
00d2acf2  488b6d00                MOV RBP,qword ptr [RBP]
00d2acf6  4885c0                  TEST RAX,RAX
00d2acf9  0f84d4000000            JZ 0x00d2add3
00d2acff  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d2ad03  4889d8                  MOV RAX,RBX
00d2ad06  ffd1                    CALL RCX
00d2ad08  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d2ad10  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d2ad18  488d0501162200          LEA RAX,[0xf4c320]
00d2ad1f  90                      NOP
00d2ad20  e85b766eff              CALL 0x00412380
00d2ad25  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00d2ad2d  488d0d8cf72000          LEA RCX,[0xf3a4c0]
00d2ad34  488908                  MOV qword ptr [RAX],RCX
00d2ad37  488d15229bdc00          LEA RDX,[0x1af4860]
00d2ad3e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2ad42  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00d2ad4a  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d2ad52  e8c94f6eff              CALL 0x0040fd20
00d2ad57  488d0d62f72000          LEA RCX,[0xf3a4c0]
00d2ad5e  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00d2ad66  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2ad6a  833d6fe8560100          CMP dword ptr [0x022995e0],0x0
00d2ad71  7410                    JZ 0x00d2ad83
00d2ad73  e8488f74ff              CALL 0x00473cc0
00d2ad78  498903                  MOV qword ptr [R11],RAX
00d2ad7b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2ad7f  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2ad83  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2ad87  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2ad8f  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2ad97  4889d1                  MOV RCX,RDX
00d2ad9a  bf02000000              MOV EDI,0x2
00d2ad9f  4889fe                  MOV RSI,RDI
00d2ada2  e8f910ffff              CALL 0x00d1bea0
00d2ada7  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d2adaf  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00d2adb7  4c8b02                  MOV R8,qword ptr [RDX]
00d2adba  41ffd0                  CALL R8
00d2adbd  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d2adc5  e816090000              CALL 0x00d2b6e0
00d2adca  4881c428050000          ADD RSP,0x528
00d2add1  5d                      POP RBP
00d2add2  c3                      RET
00d2add3  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00d2addb  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00d2ade3  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00d2adeb  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00d2adf3  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2adfb  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2ae03  e8f8f5ffff              CALL 0x00d2a400
00d2ae08  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d2ae10  4885c9                  TEST RCX,RCX
00d2ae13  4c8b9c2480010000        MOV R11,qword ptr [RSP + 0x180]
00d2ae1b  4c89da                  MOV RDX,R11
00d2ae1e  480f45d1                CMOVNZ RDX,RCX
00d2ae22  4c8b9424c0010000        MOV R10,qword ptr [RSP + 0x1c0]
00d2ae2a  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d2ae32  4c89d6                  MOV RSI,R10
00d2ae35  480f45f1                CMOVNZ RSI,RCX
00d2ae39  4889d9                  MOV RCX,RBX
00d2ae3c  488d3d39c23c00          LEA RDI,[0x10f707c]
00d2ae43  4c8d0526943c00          LEA R8,[0x10f4270]
00d2ae4a  41b907000000            MOV R9D,0x7
00d2ae50  4889c3                  MOV RBX,RAX
00d2ae53  31c0                    XOR EAX,EAX
00d2ae55  4989f4                  MOV R12,RSI
00d2ae58  be09000000              MOV ESI,0x9
00d2ae5d  4d89e2                  MOV R10,R12
00d2ae60  4989d3                  MOV R11,RDX
00d2ae63  e878e772ff              CALL 0x004595e0
00d2ae68  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d2ae70  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00d2ae78  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2ae80  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2ae88  e8d30affff              CALL 0x00d1b960
00d2ae8d  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d2ae95  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d2ae9e  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00d2aea7  488d0d12f62000          LEA RCX,[0xf3a4c0]
00d2aeae  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d2aeb6  488d15b399dc00          LEA RDX,[0x1af4870]
00d2aebd  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00d2aec5  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00d2aecd  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d2aed5  e8464e6eff              CALL 0x0040fd20
00d2aeda  488d0ddff52000          LEA RCX,[0xf3a4c0]
00d2aee1  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d2aee9  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d2aef1  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00d2aef9  488d9c2470020000        LEA RBX,[RSP + 0x270]
00d2af01  bf02000000              MOV EDI,0x2
00d2af06  4889f9                  MOV RCX,RDI
00d2af09  e8329adaff              CALL 0x00ad4940
00d2af0e  488d0557053d00          LEA RAX,[0x10fb46c]
00d2af15  bb0d000000              MOV EBX,0xd
00d2af1a  e801f5ffff              CALL 0x00d2a420
00d2af1f  488d1d9ade5601          LEA RBX,[0x2298dc0]
00d2af26  4889c1                  MOV RCX,RAX
00d2af29  488d058058dd00          LEA RAX,[0x1b007b0]
00d2af30  e82b3b81ff              CALL 0x0053ea60
00d2af35  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00d2af3d  c684246f01000007        MOV byte ptr [RSP + 0x16f],0x7
00d2af45  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00d2af4d  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00d2af55  488d3508e43b00          LEA RSI,[0x10e9364]
00d2af5c  41b803000000            MOV R8D,0x3
00d2af62  e8d9d2fdff              CALL 0x00d08240
00d2af67  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d2af6f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d2af73  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d2af77  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00d2af7f  90                      NOP
00d2af80  90                      NOP
00d2af81  bb0c000000              MOV EBX,0xc
00d2af86  488d0510ec3c00          LEA RAX,[0x10f9b9d]
00d2af8d  e86e63a1ff              CALL 0x00741300
00d2af92  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d2af9a  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d2afa2  488d0557282200          LEA RAX,[0xf4d800]
00d2afa9  e8d2736eff              CALL 0x00412380
00d2afae  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d2afb6  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d2afbe  488d0dc3313d00          LEA RCX,[0x10fe188]
00d2afc5  488908                  MOV qword ptr [RAX],RCX
00d2afc8  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00d2afd0  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d2afd8  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d2afe0  488d0579d93000          LEA RAX,[0x1038960]
00d2afe7  e874ce6eff              CALL 0x00417e60
00d2afec  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d2aff4  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d2affc  833ddde5560100          CMP dword ptr [0x022995e0],0x0
00d2b003  750a                    JNZ 0x00d2b00f
00d2b005  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d2b00d  eb17                    JMP 0x00d2b026
00d2b00f  e8ac8c74ff              CALL 0x00473cc0
00d2b014  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d2b01c  49890b                  MOV qword ptr [R11],RCX
00d2b01f  488b10                  MOV RDX,qword ptr [RAX]
00d2b022  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2b026  488908                  MOV qword ptr [RAX],RCX
00d2b029  90                      NOP
00d2b02a  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00d2b032  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00d2b03a  488b158f765101          MOV RDX,qword ptr [0x022426d0]
00d2b041  488b1d90765101          MOV RBX,qword ptr [0x022426d8]
00d2b048  48895158                MOV qword ptr [RCX + 0x58],RDX
00d2b04c  833d8de5560100          CMP dword ptr [0x022995e0],0x0
00d2b053  7410                    JZ 0x00d2b065
00d2b055  e8668c74ff              CALL 0x00473cc0
00d2b05a  49891b                  MOV qword ptr [R11],RBX
00d2b05d  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d2b061  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2b065  48895960                MOV qword ptr [RCX + 0x60],RBX
00d2b069  48c78424f001000000000000  MOV qword ptr [RSP + 0x1f0],0x0
00d2b075  488d0564ef2a00          LEA RAX,[0xfd9fe0]
00d2b07c  0f1f4000                NOP dword ptr [RAX]
00d2b080  e8fb726eff              CALL 0x00412380
00d2b085  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00d2b08d  488d0d2ca7ffff          LEA RCX,[0xd257c0]
00d2b094  488908                  MOV qword ptr [RAX],RCX
00d2b097  488d0562802c00          LEA RAX,[0xff3100]
00d2b09e  6690                    NOP
00d2b0a0  e8db726eff              CALL 0x00412380
00d2b0a5  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d2b0ad  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2b0b1  833d28e5560100          CMP dword ptr [0x022995e0],0x0
00d2b0b8  750a                    JNZ 0x00d2b0c4
00d2b0ba  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00d2b0c2  eb10                    JMP 0x00d2b0d4
00d2b0c4  e8d78b74ff              CALL 0x00473ca0
00d2b0c9  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00d2b0d1  498913                  MOV qword ptr [R11],RDX
00d2b0d4  488910                  MOV qword ptr [RAX],RDX
00d2b0d7  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00d2b0df  488d1586033d00          LEA RDX,[0x10fb46c]
00d2b0e6  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2b0ea  833defe4560100          CMP dword ptr [0x022995e0],0x0
00d2b0f1  750d                    JNZ 0x00d2b100
00d2b0f3  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00d2b0fb  eb1b                    JMP 0x00d2b118
00d2b100  e8bb8b74ff              CALL 0x00473cc0
00d2b105  498903                  MOV qword ptr [R11],RAX
00d2b108  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00d2b110  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d2b114  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2b118  48894208                MOV qword ptr [RDX + 0x8],RAX
00d2b11c  48899424f0010000        MOV qword ptr [RSP + 0x1f0],RDX
00d2b124  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d2b12c  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d2b133  4c8d4301                LEA R8,[RBX + 0x1]
00d2b137  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d2b13e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d2b145  4c39c1                  CMP RCX,R8
00d2b148  7327                    JNC 0x00d2b171
00d2b14a  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d2b152  4c89c3                  MOV RBX,R8
00d2b155  bf01000000              MOV EDI,0x1
00d2b15a  488d35bf962500          LEA RSI,[0xf84820]
00d2b161  e87aa572ff              CALL 0x004556e0
00d2b166  4989d8                  MOV R8,RBX
00d2b169  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00d2b171  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00d2b179  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00d2b181  4c898424a0010000        MOV qword ptr [RSP + 0x1a0],R8
00d2b189  4889da                  MOV RDX,RBX
00d2b18c  4829cb                  SUB RBX,RCX
00d2b18f  4929d0                  SUB R8,RDX
00d2b192  48c1e203                SHL RDX,0x3
00d2b196  48c1fb3f                SAR RBX,0x3f
00d2b19a  4821da                  AND RDX,RBX
00d2b19d  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d2b1a1  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00d2b1a9  be01000000              MOV ESI,0x1
00d2b1ae  488d056b962500          LEA RAX,[0xf84820]
00d2b1b5  4c89c1                  MOV RCX,R8
00d2b1b8  e8a3da6eff              CALL 0x00418c60
00d2b1bd  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00d2b1c5  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00d2b1cd  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d2b1d4  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00d2b1dc  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d2b1e3  833df6e3560100          CMP dword ptr [0x022995e0],0x0
00d2b1ea  750a                    JNZ 0x00d2b1f6
00d2b1ec  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d2b1f4  eb1b                    JMP 0x00d2b211
00d2b1f6  e8c58a74ff              CALL 0x00473cc0
00d2b1fb  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d2b203  49890b                  MOV qword ptr [R11],RCX
00d2b206  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d2b20d  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2b211  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d2b218  e843f3fdff              CALL 0x00d0a560
00d2b21d  0f1f00                  NOP dword ptr [RAX]
00d2b220  4885ff                  TEST RDI,RDI
00d2b223  0f842f010000            JZ 0x00d2b358
00d2b229  4889bc2488010000        MOV qword ptr [RSP + 0x188],RDI
00d2b231  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00d2b239  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d2b23d  4889f0                  MOV RAX,RSI
00d2b240  ffd1                    CALL RCX
00d2b242  488d0d3f2c3d00          LEA RCX,[0x10fde88]
00d2b249  bf10000000              MOV EDI,0x10
00d2b24e  e8ad9f7eff              CALL 0x00515200
00d2b253  4885c0                  TEST RAX,RAX
00d2b256  0f8dba000000            JGE 0x00d2b316
00d2b25c  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d2b264  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d2b268  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d2b270  ffd1                    CALL RCX
00d2b272  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d2b27a  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d2b282  488d0597102200          LEA RAX,[0xf4c320]
00d2b289  e8f2706eff              CALL 0x00412380
00d2b28e  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d2b296  488d0d23f22000          LEA RCX,[0xf3a4c0]
00d2b29d  488908                  MOV qword ptr [RAX],RCX
00d2b2a0  488d15d995dc00          LEA RDX,[0x1af4880]
00d2b2a7  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2b2ab  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00d2b2b3  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00d2b2bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2b2c0  e85b4a6eff              CALL 0x0040fd20
00d2b2c5  488d0df4f12000          LEA RCX,[0xf3a4c0]
00d2b2cc  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d2b2d4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2b2d8  833d01e3560100          CMP dword ptr [0x022995e0],0x0
00d2b2df  90                      NOP
00d2b2e0  7410                    JZ 0x00d2b2f2
00d2b2e2  e8d98974ff              CALL 0x00473cc0
00d2b2e7  498903                  MOV qword ptr [R11],RAX
00d2b2ea  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2b2ee  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2b2f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2b2f6  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2b2fe  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2b306  4889d1                  MOV RCX,RDX
00d2b309  bf02000000              MOV EDI,0x2
00d2b30e  4889fe                  MOV RSI,RDI
00d2b311  e88a0bffff              CALL 0x00d1bea0
00d2b316  c684246f01000003        MOV byte ptr [RSP + 0x16f],0x3
00d2b31e  488b942410050000        MOV RDX,qword ptr [RSP + 0x510]
00d2b326  488b02                  MOV RAX,qword ptr [RDX]
00d2b329  ffd0                    CALL RAX
00d2b32b  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d2b333  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00d2b33b  488b02                  MOV RAX,qword ptr [RDX]
00d2b33e  6690                    NOP
00d2b340  ffd0                    CALL RAX
00d2b342  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d2b34a  e891030000              CALL 0x00d2b6e0
00d2b34f  4881c428050000          ADD RSP,0x528
00d2b356  5d                      POP RBP
00d2b357  c3                      RET
00d2b358  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00d2b360  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00d2b368  488d3df12a1f00          LEA RDI,[0xf1de60]
00d2b36f  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d2b377  e884007fff              CALL 0x0051b400
00d2b37c  0f1f4000                NOP dword ptr [RAX]
00d2b380  4885c0                  TEST RAX,RAX
00d2b383  0f84d8000000            JZ 0x00d2b461
00d2b389  488d05900f2200          LEA RAX,[0xf4c320]
00d2b390  e8eb6f6eff              CALL 0x00412380
00d2b395  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d2b39d  488d0d1cf12000          LEA RCX,[0xf3a4c0]
00d2b3a4  488908                  MOV qword ptr [RAX],RCX
00d2b3a7  488d15e294dc00          LEA RDX,[0x1af4890]
00d2b3ae  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2b3b2  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d2b3ba  31c0                    XOR EAX,EAX
00d2b3bc  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00d2b3c4  e837e472ff              CALL 0x00459800
00d2b3c9  e852496eff              CALL 0x0040fd20
00d2b3ce  488d0debf02000          LEA RCX,[0xf3a4c0]
00d2b3d5  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d2b3dd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2b3e1  833df8e1560100          CMP dword ptr [0x022995e0],0x0
00d2b3e8  7410                    JZ 0x00d2b3fa
00d2b3ea  e8d18874ff              CALL 0x00473cc0
00d2b3ef  498903                  MOV qword ptr [R11],RAX
00d2b3f2  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d2b3f6  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2b3fa  48894218                MOV qword ptr [RDX + 0x18],RAX
00d2b3fe  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2b406  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2b40e  4889d1                  MOV RCX,RDX
00d2b411  bf02000000              MOV EDI,0x2
00d2b416  4889fe                  MOV RSI,RDI
00d2b419  e8820affff              CALL 0x00d1bea0
00d2b41e  c684246f01000003        MOV byte ptr [RSP + 0x16f],0x3
00d2b426  488b942410050000        MOV RDX,qword ptr [RSP + 0x510]
00d2b42e  4c8b02                  MOV R8,qword ptr [RDX]
00d2b431  41ffd0                  CALL R8
00d2b434  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d2b43c  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00d2b444  4c8b02                  MOV R8,qword ptr [RDX]
00d2b447  41ffd0                  CALL R8
00d2b44a  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d2b452  e889020000              CALL 0x00d2b6e0
00d2b457  4881c428050000          ADD RSP,0x528
00d2b45e  5d                      POP RBP
00d2b45f  90                      NOP
00d2b460  c3                      RET
00d2b461  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00d2b469  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d2b471  e8ea04ffff              CALL 0x00d1b960
00d2b476  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d2b47e  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d2b487  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00d2b490  488d0d29f02000          LEA RCX,[0xf3a4c0]
00d2b497  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d2b49f  488d15fa93dc00          LEA RDX,[0x1af48a0]
00d2b4a6  4889942478020000        MOV qword ptr [RSP + 0x278],RDX
00d2b4ae  488b9c24b0010000        MOV RBX,qword ptr [RSP + 0x1b0]
00d2b4b6  31c0                    XOR EAX,EAX
00d2b4b8  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00d2b4c0  e83be372ff              CALL 0x00459800
00d2b4c5  e856486eff              CALL 0x0040fd20
00d2b4ca  488d0defef2000          LEA RCX,[0xf3a4c0]
00d2b4d1  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d2b4d9  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d2b4e1  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00d2b4e9  488d9c2470020000        LEA RBX,[RSP + 0x270]
00d2b4f1  bf02000000              MOV EDI,0x2
00d2b4f6  4889f9                  MOV RCX,RDI
00d2b4f9  e84294daff              CALL 0x00ad4940
00d2b4fe  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d2b506  f20f104110              MOVSD XMM0,qword ptr [RCX + 0x10]
00d2b50b  f20f100d6559dc00        MOVSD XMM1,qword ptr [0x01af0e78]
00d2b513  660f2ec1                UCOMISD XMM0,XMM1
00d2b517  7605                    JBE 0x00d2b51e
00d2b519  f20f114910              MOVSD qword ptr [RCX + 0x10],XMM1
00d2b51e  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00d2b526  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d2b52e  e8ed476eff              CALL 0x0040fd20
00d2b533  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00d2b53b  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d2b543  f20f104110              MOVSD XMM0,qword ptr [RCX + 0x10]
00d2b548  66480f7ec1              MOVQ RCX,XMM0
00d2b54d  4889c8                  MOV RAX,RCX
00d2b550  e84b476eff              CALL 0x0040fca0
00d2b555  488d1d64ef2000          LEA RBX,[0xf3a4c0]
00d2b55c  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d2b564  488d3d95f02000          LEA RDI,[0xf3a600]
00d2b56b  4889c6                  MOV RSI,RAX
00d2b56e  488d054ba75301          LEA RAX,[0x2265cc0]
00d2b575  e8662875ff              CALL 0x0047dde0
00d2b57a  e881cd7aff              CALL 0x004d8300
00d2b57f  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d2b587  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00d2b58f  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00d2b597  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d2b59f  90                      NOP
00d2b5a0  480fbae13f              BT RCX,0x3f
00d2b5a5  7315                    JNC 0x00d2b5bc
00d2b5a7  48d1e1                  SHL RCX,0x1
00d2b5aa  48c1e91f                SHR RCX,0x1f
00d2b5ae  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d2b5b8  488d1c0a                LEA RBX,[RDX + RCX*0x1]
00d2b5bc  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00d2b5c4  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00d2b5cc  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d2b5d4  e847476eff              CALL 0x0040fd20
00d2b5d9  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00d2b5e1  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00d2b5e9  48ba00096e88f1ffffff    MOV RDX,-0xe7791f700
00d2b5f3  4801d1                  ADD RCX,RDX
00d2b5f6  4889c8                  MOV RAX,RCX
00d2b5f9  e8a2466eff              CALL 0x0040fca0
00d2b5fe  488d1dbbee2000          LEA RBX,[0xf3a4c0]
00d2b605  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00d2b60d  488d3decf02000          LEA RDI,[0xf3a700]
00d2b614  4889c6                  MOV RSI,RAX
00d2b617  488d05c2a65301          LEA RAX,[0x2265ce0]
00d2b61e  6690                    NOP
00d2b620  e8bb2775ff              CALL 0x0047dde0
00d2b625  c684246f01000003        MOV byte ptr [RSP + 0x16f],0x3
00d2b62d  488b942410050000        MOV RDX,qword ptr [RSP + 0x510]
00d2b635  488b0a                  MOV RCX,qword ptr [RDX]
00d2b638  ffd1                    CALL RCX
00d2b63a  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d2b642  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00d2b64a  488b0a                  MOV RCX,qword ptr [RDX]
00d2b64d  ffd1                    CALL RCX
00d2b64f  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d2b657  e884000000              CALL 0x00d2b6e0
00d2b65c  4881c428050000          ADD RSP,0x528
00d2b663  5d                      POP RBP
00d2b664  c3                      RET
00d2b673  e8c86674ff              CALL 0x00471d40
00d2b678  e903f5ffff              JMP 0x00d2ab80
