// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::type:.eq.app/internal/web/service/chat_service/entity.CompletionTraceStruct
// function_id: FUNC-0xd325e0
// entry: 0xd325e0  body_end(excl): 0xd33a73
// instructions: 923

00d325e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d325e4  0f8668140000            JBE 0x00d33a52
00d325ea  55                      PUSH RBP
00d325eb  4889e5                  MOV RBP,RSP
00d325ee  4883ec18                SUB RSP,0x18
00d325f2  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d325f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d325ff  90                      NOP
00d32600  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d32604  0f8540140000            JNZ 0x00d33a4a
00d3260a  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3260e  48395018                CMP qword ptr [RAX + 0x18],RDX
00d32612  0f8532140000            JNZ 0x00d33a4a
00d32618  488b5328                MOV RDX,qword ptr [RBX + 0x28]
00d3261c  0f1f4000                NOP dword ptr [RAX]
00d32620  48395028                CMP qword ptr [RAX + 0x28],RDX
00d32624  0f8520140000            JNZ 0x00d33a4a
00d3262a  488b5338                MOV RDX,qword ptr [RBX + 0x38]
00d3262e  48395038                CMP qword ptr [RAX + 0x38],RDX
00d32632  0f8512140000            JNZ 0x00d33a4a
00d32638  488b5348                MOV RDX,qword ptr [RBX + 0x48]
00d3263c  0f1f4000                NOP dword ptr [RAX]
00d32640  48395048                CMP qword ptr [RAX + 0x48],RDX
00d32644  0f8500140000            JNZ 0x00d33a4a
00d3264a  488b5358                MOV RDX,qword ptr [RBX + 0x58]
00d3264e  48395058                CMP qword ptr [RAX + 0x58],RDX
00d32652  0f85f2130000            JNZ 0x00d33a4a
00d32658  488b5368                MOV RDX,qword ptr [RBX + 0x68]
00d3265c  0f1f4000                NOP dword ptr [RAX]
00d32660  48395068                CMP qword ptr [RAX + 0x68],RDX
00d32664  0f85e0130000            JNZ 0x00d33a4a
00d3266a  488b5378                MOV RDX,qword ptr [RBX + 0x78]
00d3266e  48395078                CMP qword ptr [RAX + 0x78],RDX
00d32672  0f85d2130000            JNZ 0x00d33a4a
00d32678  488b9388000000          MOV RDX,qword ptr [RBX + 0x88]
00d3267f  90                      NOP
00d32680  48399088000000          CMP qword ptr [RAX + 0x88],RDX
00d32687  0f85bd130000            JNZ 0x00d33a4a
00d3268d  488b9398000000          MOV RDX,qword ptr [RBX + 0x98]
00d32694  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3269d  0f1f00                  NOP dword ptr [RAX]
00d326a0  48399098000000          CMP qword ptr [RAX + 0x98],RDX
00d326a7  0f859d130000            JNZ 0x00d33a4a
00d326ad  488b93d0000000          MOV RDX,qword ptr [RBX + 0xd0]
00d326b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d326bd  0f1f00                  NOP dword ptr [RAX]
00d326c0  483990d0000000          CMP qword ptr [RAX + 0xd0],RDX
00d326c7  0f857d130000            JNZ 0x00d33a4a
00d326cd  488b93e0000000          MOV RDX,qword ptr [RBX + 0xe0]
00d326d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d326dd  0f1f00                  NOP dword ptr [RAX]
00d326e0  483990e0000000          CMP qword ptr [RAX + 0xe0],RDX
00d326e7  0f855d130000            JNZ 0x00d33a4a
00d326ed  488b93f0000000          MOV RDX,qword ptr [RBX + 0xf0]
00d326f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d326fd  0f1f00                  NOP dword ptr [RAX]
00d32700  483990f0000000          CMP qword ptr [RAX + 0xf0],RDX
00d32707  0f853d130000            JNZ 0x00d33a4a
00d3270d  488b9300010000          MOV RDX,qword ptr [RBX + 0x100]
00d32714  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3271d  0f1f00                  NOP dword ptr [RAX]
00d32720  48399000010000          CMP qword ptr [RAX + 0x100],RDX
00d32727  0f851d130000            JNZ 0x00d33a4a
00d3272d  488b9310010000          MOV RDX,qword ptr [RBX + 0x110]
00d32734  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3273d  0f1f00                  NOP dword ptr [RAX]
00d32740  48399010010000          CMP qword ptr [RAX + 0x110],RDX
00d32747  0f85fd120000            JNZ 0x00d33a4a
00d3274d  488b9320010000          MOV RDX,qword ptr [RBX + 0x120]
00d32754  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3275d  0f1f00                  NOP dword ptr [RAX]
00d32760  48399020010000          CMP qword ptr [RAX + 0x120],RDX
00d32767  0f85dd120000            JNZ 0x00d33a4a
00d3276d  488b9330010000          MOV RDX,qword ptr [RBX + 0x130]
00d32774  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3277d  0f1f00                  NOP dword ptr [RAX]
00d32780  48399030010000          CMP qword ptr [RAX + 0x130],RDX
00d32787  0f85bd120000            JNZ 0x00d33a4a
00d3278d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00d32794  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3279d  0f1f00                  NOP dword ptr [RAX]
00d327a0  48399040010000          CMP qword ptr [RAX + 0x140],RDX
00d327a7  0f859d120000            JNZ 0x00d33a4a
00d327ad  488b9350010000          MOV RDX,qword ptr [RBX + 0x150]
00d327b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d327bd  0f1f00                  NOP dword ptr [RAX]
00d327c0  48399050010000          CMP qword ptr [RAX + 0x150],RDX
00d327c7  0f857d120000            JNZ 0x00d33a4a
00d327cd  488b9360010000          MOV RDX,qword ptr [RBX + 0x160]
00d327d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d327dd  0f1f00                  NOP dword ptr [RAX]
00d327e0  48399060010000          CMP qword ptr [RAX + 0x160],RDX
00d327e7  0f855d120000            JNZ 0x00d33a4a
00d327ed  488b9370010000          MOV RDX,qword ptr [RBX + 0x170]
00d327f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d327fd  0f1f00                  NOP dword ptr [RAX]
00d32800  48399070010000          CMP qword ptr [RAX + 0x170],RDX
00d32807  0f853d120000            JNZ 0x00d33a4a
00d3280d  488b9380010000          MOV RDX,qword ptr [RBX + 0x180]
00d32814  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3281d  0f1f00                  NOP dword ptr [RAX]
00d32820  48399080010000          CMP qword ptr [RAX + 0x180],RDX
00d32827  0f851d120000            JNZ 0x00d33a4a
00d3282d  488b9390010000          MOV RDX,qword ptr [RBX + 0x190]
00d32834  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3283d  0f1f00                  NOP dword ptr [RAX]
00d32840  48399090010000          CMP qword ptr [RAX + 0x190],RDX
00d32847  0f85fd110000            JNZ 0x00d33a4a
00d3284d  488b93a0010000          MOV RDX,qword ptr [RBX + 0x1a0]
00d32854  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3285d  0f1f00                  NOP dword ptr [RAX]
00d32860  483990a0010000          CMP qword ptr [RAX + 0x1a0],RDX
00d32867  0f85dd110000            JNZ 0x00d33a4a
00d3286d  488b93b0010000          MOV RDX,qword ptr [RBX + 0x1b0]
00d32874  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3287d  0f1f00                  NOP dword ptr [RAX]
00d32880  483990b0010000          CMP qword ptr [RAX + 0x1b0],RDX
00d32887  0f85bd110000            JNZ 0x00d33a4a
00d3288d  488b93c0010000          MOV RDX,qword ptr [RBX + 0x1c0]
00d32894  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3289d  0f1f00                  NOP dword ptr [RAX]
00d328a0  483990c0010000          CMP qword ptr [RAX + 0x1c0],RDX
00d328a7  0f859d110000            JNZ 0x00d33a4a
00d328ad  488b93d0010000          MOV RDX,qword ptr [RBX + 0x1d0]
00d328b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d328bd  0f1f00                  NOP dword ptr [RAX]
00d328c0  483990d0010000          CMP qword ptr [RAX + 0x1d0],RDX
00d328c7  0f857d110000            JNZ 0x00d33a4a
00d328cd  488b93e0010000          MOV RDX,qword ptr [RBX + 0x1e0]
00d328d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d328dd  0f1f00                  NOP dword ptr [RAX]
00d328e0  483990e0010000          CMP qword ptr [RAX + 0x1e0],RDX
00d328e7  0f855d110000            JNZ 0x00d33a4a
00d328ed  488b93f0010000          MOV RDX,qword ptr [RBX + 0x1f0]
00d328f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d328fd  0f1f00                  NOP dword ptr [RAX]
00d32900  483990f0010000          CMP qword ptr [RAX + 0x1f0],RDX
00d32907  0f853d110000            JNZ 0x00d33a4a
00d3290d  488b90f8010000          MOV RDX,qword ptr [RAX + 0x1f8]
00d32914  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3291d  0f1f00                  NOP dword ptr [RAX]
00d32920  483993f8010000          CMP qword ptr [RBX + 0x1f8],RDX
00d32927  0f851d110000            JNZ 0x00d33a4a
00d3292d  488b9000020000          MOV RDX,qword ptr [RAX + 0x200]
00d32934  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3293d  0f1f00                  NOP dword ptr [RAX]
00d32940  48399300020000          CMP qword ptr [RBX + 0x200],RDX
00d32947  0f85fd100000            JNZ 0x00d33a4a
00d3294d  488b9310020000          MOV RDX,qword ptr [RBX + 0x210]
00d32954  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3295d  0f1f00                  NOP dword ptr [RAX]
00d32960  48399010020000          CMP qword ptr [RAX + 0x210],RDX
00d32967  0f85dd100000            JNZ 0x00d33a4a
00d3296d  488b9320020000          MOV RDX,qword ptr [RBX + 0x220]
00d32974  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3297d  0f1f00                  NOP dword ptr [RAX]
00d32980  48399020020000          CMP qword ptr [RAX + 0x220],RDX
00d32987  0f85bd100000            JNZ 0x00d33a4a
00d3298d  488b9330020000          MOV RDX,qword ptr [RBX + 0x230]
00d32994  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3299d  0f1f00                  NOP dword ptr [RAX]
00d329a0  48399030020000          CMP qword ptr [RAX + 0x230],RDX
00d329a7  0f859d100000            JNZ 0x00d33a4a
00d329ad  488b9340020000          MOV RDX,qword ptr [RBX + 0x240]
00d329b4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d329bd  0f1f00                  NOP dword ptr [RAX]
00d329c0  48399040020000          CMP qword ptr [RAX + 0x240],RDX
00d329c7  0f857d100000            JNZ 0x00d33a4a
00d329cd  488b9350020000          MOV RDX,qword ptr [RBX + 0x250]
00d329d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d329dd  0f1f00                  NOP dword ptr [RAX]
00d329e0  48399050020000          CMP qword ptr [RAX + 0x250],RDX
00d329e7  0f855d100000            JNZ 0x00d33a4a
00d329ed  488b9360020000          MOV RDX,qword ptr [RBX + 0x260]
00d329f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d329fd  0f1f00                  NOP dword ptr [RAX]
00d32a00  48399060020000          CMP qword ptr [RAX + 0x260],RDX
00d32a07  0f853d100000            JNZ 0x00d33a4a
00d32a0d  488b9330030000          MOV RDX,qword ptr [RBX + 0x330]
00d32a14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32a1d  0f1f00                  NOP dword ptr [RAX]
00d32a20  48399030030000          CMP qword ptr [RAX + 0x330],RDX
00d32a27  0f851d100000            JNZ 0x00d33a4a
00d32a2d  488b9340030000          MOV RDX,qword ptr [RBX + 0x340]
00d32a34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32a3d  0f1f00                  NOP dword ptr [RAX]
00d32a40  48399040030000          CMP qword ptr [RAX + 0x340],RDX
00d32a47  0f85fd0f0000            JNZ 0x00d33a4a
00d32a4d  488b9350030000          MOV RDX,qword ptr [RBX + 0x350]
00d32a54  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32a5d  0f1f00                  NOP dword ptr [RAX]
00d32a60  48399050030000          CMP qword ptr [RAX + 0x350],RDX
00d32a67  0f85dd0f0000            JNZ 0x00d33a4a
00d32a6d  488b9058030000          MOV RDX,qword ptr [RAX + 0x358]
00d32a74  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32a7d  0f1f00                  NOP dword ptr [RAX]
00d32a80  48399358030000          CMP qword ptr [RBX + 0x358],RDX
00d32a87  0f85bd0f0000            JNZ 0x00d33a4a
00d32a8d  488b9060030000          MOV RDX,qword ptr [RAX + 0x360]
00d32a94  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32a9d  0f1f00                  NOP dword ptr [RAX]
00d32aa0  48399360030000          CMP qword ptr [RBX + 0x360],RDX
00d32aa7  0f859d0f0000            JNZ 0x00d33a4a
00d32aad  488b9370030000          MOV RDX,qword ptr [RBX + 0x370]
00d32ab4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32abd  0f1f00                  NOP dword ptr [RAX]
00d32ac0  48399070030000          CMP qword ptr [RAX + 0x370],RDX
00d32ac7  0f857d0f0000            JNZ 0x00d33a4a
00d32acd  488b9080030000          MOV RDX,qword ptr [RAX + 0x380]
00d32ad4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32add  0f1f00                  NOP dword ptr [RAX]
00d32ae0  48399380030000          CMP qword ptr [RBX + 0x380],RDX
00d32ae7  0f855d0f0000            JNZ 0x00d33a4a
00d32aed  488b9390030000          MOV RDX,qword ptr [RBX + 0x390]
00d32af4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32afd  0f1f00                  NOP dword ptr [RAX]
00d32b00  48399090030000          CMP qword ptr [RAX + 0x390],RDX
00d32b07  0f853d0f0000            JNZ 0x00d33a4a
00d32b0d  488b9098030000          MOV RDX,qword ptr [RAX + 0x398]
00d32b14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32b1d  0f1f00                  NOP dword ptr [RAX]
00d32b20  48399398030000          CMP qword ptr [RBX + 0x398],RDX
00d32b27  0f851d0f0000            JNZ 0x00d33a4a
00d32b2d  488b93a8030000          MOV RDX,qword ptr [RBX + 0x3a8]
00d32b34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32b3d  0f1f00                  NOP dword ptr [RAX]
00d32b40  483990a8030000          CMP qword ptr [RAX + 0x3a8],RDX
00d32b47  0f85fd0e0000            JNZ 0x00d33a4a
00d32b4d  f20f1080b0030000        MOVSD XMM0,qword ptr [RAX + 0x3b0]
00d32b55  f20f108bb0030000        MOVSD XMM1,qword ptr [RBX + 0x3b0]
00d32b5d  660f2ec1                UCOMISD XMM0,XMM1
00d32b61  0f85e30e0000            JNZ 0x00d33a4a
00d32b67  0f8add0e0000            JP 0x00d33a4a
00d32b6d  0fb690b8030000          MOVZX EDX,byte ptr [RAX + 0x3b8]
00d32b74  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32b7d  0f1f00                  NOP dword ptr [RAX]
00d32b80  3893b8030000            CMP byte ptr [RBX + 0x3b8],DL
00d32b86  0f85be0e0000            JNZ 0x00d33a4a
00d32b8c  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d32b91  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d32b96  0fb690b9030000          MOVZX EDX,byte ptr [RAX + 0x3b9]
00d32b9d  0f1f00                  NOP dword ptr [RAX]
00d32ba0  3893b9030000            CMP byte ptr [RBX + 0x3b9],DL
00d32ba6  0f859e0e0000            JNZ 0x00d33a4a
00d32bac  488b90c0030000          MOV RDX,qword ptr [RAX + 0x3c0]
00d32bb3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32bbc  0f1f4000                NOP dword ptr [RAX]
00d32bc0  483993c0030000          CMP qword ptr [RBX + 0x3c0],RDX
00d32bc7  0f857d0e0000            JNZ 0x00d33a4a
00d32bcd  488b90c8030000          MOV RDX,qword ptr [RAX + 0x3c8]
00d32bd4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32bdd  0f1f00                  NOP dword ptr [RAX]
00d32be0  483993c8030000          CMP qword ptr [RBX + 0x3c8],RDX
00d32be7  0f855d0e0000            JNZ 0x00d33a4a
00d32bed  488b90d0030000          MOV RDX,qword ptr [RAX + 0x3d0]
00d32bf4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32bfd  0f1f00                  NOP dword ptr [RAX]
00d32c00  483993d0030000          CMP qword ptr [RBX + 0x3d0],RDX
00d32c07  0f853d0e0000            JNZ 0x00d33a4a
00d32c0d  488b93e0030000          MOV RDX,qword ptr [RBX + 0x3e0]
00d32c14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32c1d  0f1f00                  NOP dword ptr [RAX]
00d32c20  483990e0030000          CMP qword ptr [RAX + 0x3e0],RDX
00d32c27  0f851d0e0000            JNZ 0x00d33a4a
00d32c2d  488b90e8030000          MOV RDX,qword ptr [RAX + 0x3e8]
00d32c34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32c3d  0f1f00                  NOP dword ptr [RAX]
00d32c40  483993e8030000          CMP qword ptr [RBX + 0x3e8],RDX
00d32c47  0f85fd0d0000            JNZ 0x00d33a4a
00d32c4d  488b90f0030000          MOV RDX,qword ptr [RAX + 0x3f0]
00d32c54  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32c5d  0f1f00                  NOP dword ptr [RAX]
00d32c60  483993f0030000          CMP qword ptr [RBX + 0x3f0],RDX
00d32c67  0f85dd0d0000            JNZ 0x00d33a4a
00d32c6d  488b9300040000          MOV RDX,qword ptr [RBX + 0x400]
00d32c74  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32c7d  0f1f00                  NOP dword ptr [RAX]
00d32c80  48399000040000          CMP qword ptr [RAX + 0x400],RDX
00d32c87  0f85bd0d0000            JNZ 0x00d33a4a
00d32c8d  0fb69008040000          MOVZX EDX,byte ptr [RAX + 0x408]
00d32c94  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32c9d  0f1f00                  NOP dword ptr [RAX]
00d32ca0  389308040000            CMP byte ptr [RBX + 0x408],DL
00d32ca6  0f859e0d0000            JNZ 0x00d33a4a
00d32cac  488b9318040000          MOV RDX,qword ptr [RBX + 0x418]
00d32cb3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32cbc  0f1f4000                NOP dword ptr [RAX]
00d32cc0  48399018040000          CMP qword ptr [RAX + 0x418],RDX
00d32cc7  0f857d0d0000            JNZ 0x00d33a4a
00d32ccd  488b9020040000          MOV RDX,qword ptr [RAX + 0x420]
00d32cd4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32cdd  0f1f00                  NOP dword ptr [RAX]
00d32ce0  48399320040000          CMP qword ptr [RBX + 0x420],RDX
00d32ce7  0f855d0d0000            JNZ 0x00d33a4a
00d32ced  488b9330040000          MOV RDX,qword ptr [RBX + 0x430]
00d32cf4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32cfd  0f1f00                  NOP dword ptr [RAX]
00d32d00  48399030040000          CMP qword ptr [RAX + 0x430],RDX
00d32d07  0f853d0d0000            JNZ 0x00d33a4a
00d32d0d  488b9340040000          MOV RDX,qword ptr [RBX + 0x440]
00d32d14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32d1d  0f1f00                  NOP dword ptr [RAX]
00d32d20  48399040040000          CMP qword ptr [RAX + 0x440],RDX
00d32d27  0f851d0d0000            JNZ 0x00d33a4a
00d32d2d  488b9350040000          MOV RDX,qword ptr [RBX + 0x450]
00d32d34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32d3d  0f1f00                  NOP dword ptr [RAX]
00d32d40  48399050040000          CMP qword ptr [RAX + 0x450],RDX
00d32d47  0f85fd0c0000            JNZ 0x00d33a4a
00d32d4d  488b9360040000          MOV RDX,qword ptr [RBX + 0x460]
00d32d54  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32d5d  0f1f00                  NOP dword ptr [RAX]
00d32d60  48399060040000          CMP qword ptr [RAX + 0x460],RDX
00d32d67  0f85dd0c0000            JNZ 0x00d33a4a
00d32d6d  488b9068040000          MOV RDX,qword ptr [RAX + 0x468]
00d32d74  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32d7d  0f1f00                  NOP dword ptr [RAX]
00d32d80  48399368040000          CMP qword ptr [RBX + 0x468],RDX
00d32d87  0f85bd0c0000            JNZ 0x00d33a4a
00d32d8d  488b9378040000          MOV RDX,qword ptr [RBX + 0x478]
00d32d94  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32d9d  0f1f00                  NOP dword ptr [RAX]
00d32da0  48399078040000          CMP qword ptr [RAX + 0x478],RDX
00d32da7  0f859d0c0000            JNZ 0x00d33a4a
00d32dad  488b9388040000          MOV RDX,qword ptr [RBX + 0x488]
00d32db4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32dbd  0f1f00                  NOP dword ptr [RAX]
00d32dc0  48399088040000          CMP qword ptr [RAX + 0x488],RDX
00d32dc7  0f857d0c0000            JNZ 0x00d33a4a
00d32dcd  488b9398040000          MOV RDX,qword ptr [RBX + 0x498]
00d32dd4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32ddd  0f1f00                  NOP dword ptr [RAX]
00d32de0  48399098040000          CMP qword ptr [RAX + 0x498],RDX
00d32de7  0f855d0c0000            JNZ 0x00d33a4a
00d32ded  488b93a8040000          MOV RDX,qword ptr [RBX + 0x4a8]
00d32df4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32dfd  0f1f00                  NOP dword ptr [RAX]
00d32e00  483990a8040000          CMP qword ptr [RAX + 0x4a8],RDX
00d32e07  0f853d0c0000            JNZ 0x00d33a4a
00d32e0d  488b93b8040000          MOV RDX,qword ptr [RBX + 0x4b8]
00d32e14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32e1d  0f1f00                  NOP dword ptr [RAX]
00d32e20  483990b8040000          CMP qword ptr [RAX + 0x4b8],RDX
00d32e27  0f851d0c0000            JNZ 0x00d33a4a
00d32e2d  488b93c8040000          MOV RDX,qword ptr [RBX + 0x4c8]
00d32e34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32e3d  0f1f00                  NOP dword ptr [RAX]
00d32e40  483990c8040000          CMP qword ptr [RAX + 0x4c8],RDX
00d32e47  0f85fd0b0000            JNZ 0x00d33a4a
00d32e4d  488b93d8040000          MOV RDX,qword ptr [RBX + 0x4d8]
00d32e54  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32e5d  0f1f00                  NOP dword ptr [RAX]
00d32e60  483990d8040000          CMP qword ptr [RAX + 0x4d8],RDX
00d32e67  0f85dd0b0000            JNZ 0x00d33a4a
00d32e6d  488b90e0040000          MOV RDX,qword ptr [RAX + 0x4e0]
00d32e74  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32e7d  0f1f00                  NOP dword ptr [RAX]
00d32e80  483993e0040000          CMP qword ptr [RBX + 0x4e0],RDX
00d32e87  0f85bd0b0000            JNZ 0x00d33a4a
00d32e8d  488b90e8040000          MOV RDX,qword ptr [RAX + 0x4e8]
00d32e94  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32e9d  0f1f00                  NOP dword ptr [RAX]
00d32ea0  483993e8040000          CMP qword ptr [RBX + 0x4e8],RDX
00d32ea7  0f859d0b0000            JNZ 0x00d33a4a
00d32ead  488b90f0040000          MOV RDX,qword ptr [RAX + 0x4f0]
00d32eb4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32ebd  0f1f00                  NOP dword ptr [RAX]
00d32ec0  483993f0040000          CMP qword ptr [RBX + 0x4f0],RDX
00d32ec7  0f857d0b0000            JNZ 0x00d33a4a
00d32ecd  488b90f8040000          MOV RDX,qword ptr [RAX + 0x4f8]
00d32ed4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32edd  0f1f00                  NOP dword ptr [RAX]
00d32ee0  483993f8040000          CMP qword ptr [RBX + 0x4f8],RDX
00d32ee7  0f855d0b0000            JNZ 0x00d33a4a
00d32eed  488b9308050000          MOV RDX,qword ptr [RBX + 0x508]
00d32ef4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32efd  0f1f00                  NOP dword ptr [RAX]
00d32f00  48399008050000          CMP qword ptr [RAX + 0x508],RDX
00d32f07  0f853d0b0000            JNZ 0x00d33a4a
00d32f0d  488b9318050000          MOV RDX,qword ptr [RBX + 0x518]
00d32f14  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32f1d  0f1f00                  NOP dword ptr [RAX]
00d32f20  48399018050000          CMP qword ptr [RAX + 0x518],RDX
00d32f27  0f851d0b0000            JNZ 0x00d33a4a
00d32f2d  488b9328050000          MOV RDX,qword ptr [RBX + 0x528]
00d32f34  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32f3d  0f1f00                  NOP dword ptr [RAX]
00d32f40  48399028050000          CMP qword ptr [RAX + 0x528],RDX
00d32f47  0f85fd0a0000            JNZ 0x00d33a4a
00d32f4d  0fb69030050000          MOVZX EDX,byte ptr [RAX + 0x530]
00d32f54  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d32f5d  0f1f00                  NOP dword ptr [RAX]
00d32f60  389330050000            CMP byte ptr [RBX + 0x530],DL
00d32f66  0f85de0a0000            JNZ 0x00d33a4a
00d32f6c  488b13                  MOV RDX,qword ptr [RBX]
00d32f6f  488b30                  MOV RSI,qword ptr [RAX]
00d32f72  4889f0                  MOV RAX,RSI
00d32f75  4889d3                  MOV RBX,RDX
00d32f78  e803486dff              CALL 0x00407780
00d32f7d  0f1f00                  NOP dword ptr [RAX]
00d32f80  84c0                    TEST AL,AL
00d32f82  0f84c20a0000            JZ 0x00d33a4a
00d32f88  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32f8d  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d32f91  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d32f96  488b4610                MOV RAX,qword ptr [RSI + 0x10]
00d32f9a  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d32f9e  6690                    NOP
00d32fa0  e8db476dff              CALL 0x00407780
00d32fa5  84c0                    TEST AL,AL
00d32fa7  0f849d0a0000            JZ 0x00d33a4a
00d32fad  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32fb2  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d32fb6  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d32fbb  488b4620                MOV RAX,qword ptr [RSI + 0x20]
00d32fbf  488b4e28                MOV RCX,qword ptr [RSI + 0x28]
00d32fc3  e8b8476dff              CALL 0x00407780
00d32fc8  84c0                    TEST AL,AL
00d32fca  0f847a0a0000            JZ 0x00d33a4a
00d32fd0  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32fd5  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d32fd9  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d32fde  488b4630                MOV RAX,qword ptr [RSI + 0x30]
00d32fe2  488b4e38                MOV RCX,qword ptr [RSI + 0x38]
00d32fe6  e895476dff              CALL 0x00407780
00d32feb  84c0                    TEST AL,AL
00d32fed  0f84570a0000            JZ 0x00d33a4a
00d32ff3  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d32ff8  488b5a40                MOV RBX,qword ptr [RDX + 0x40]
00d32ffc  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33001  488b4640                MOV RAX,qword ptr [RSI + 0x40]
00d33005  488b4e48                MOV RCX,qword ptr [RSI + 0x48]
00d33009  e872476dff              CALL 0x00407780
00d3300e  84c0                    TEST AL,AL
00d33010  0f84340a0000            JZ 0x00d33a4a
00d33016  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3301b  488b5a50                MOV RBX,qword ptr [RDX + 0x50]
00d3301f  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33024  488b4650                MOV RAX,qword ptr [RSI + 0x50]
00d33028  488b4e58                MOV RCX,qword ptr [RSI + 0x58]
00d3302c  e84f476dff              CALL 0x00407780
00d33031  84c0                    TEST AL,AL
00d33033  0f84110a0000            JZ 0x00d33a4a
00d33039  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3303e  488b5a60                MOV RBX,qword ptr [RDX + 0x60]
00d33042  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33047  488b4660                MOV RAX,qword ptr [RSI + 0x60]
00d3304b  488b4e68                MOV RCX,qword ptr [RSI + 0x68]
00d3304f  e82c476dff              CALL 0x00407780
00d33054  84c0                    TEST AL,AL
00d33056  0f84ee090000            JZ 0x00d33a4a
00d3305c  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33061  488b5a70                MOV RBX,qword ptr [RDX + 0x70]
00d33065  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3306a  488b4670                MOV RAX,qword ptr [RSI + 0x70]
00d3306e  488b4e78                MOV RCX,qword ptr [RSI + 0x78]
00d33072  e809476dff              CALL 0x00407780
00d33077  84c0                    TEST AL,AL
00d33079  0f84cb090000            JZ 0x00d33a4a
00d3307f  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33084  488b9a80000000          MOV RBX,qword ptr [RDX + 0x80]
00d3308b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33090  488b8680000000          MOV RAX,qword ptr [RSI + 0x80]
00d33097  488b8e88000000          MOV RCX,qword ptr [RSI + 0x88]
00d3309e  6690                    NOP
00d330a0  e8db466dff              CALL 0x00407780
00d330a5  84c0                    TEST AL,AL
00d330a7  0f849d090000            JZ 0x00d33a4a
00d330ad  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d330b2  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d330b9  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d330be  488b8690000000          MOV RAX,qword ptr [RSI + 0x90]
00d330c5  488b8e98000000          MOV RCX,qword ptr [RSI + 0x98]
00d330cc  e8af466dff              CALL 0x00407780
00d330d1  84c0                    TEST AL,AL
00d330d3  0f8471090000            JZ 0x00d33a4a
00d330d9  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d330de  488d90a0000000          LEA RDX,[RAX + 0xa0]
00d330e5  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d330ea  488db3a0000000          LEA RSI,[RBX + 0xa0]
00d330f1  b928000000              MOV ECX,0x28
00d330f6  4889d0                  MOV RAX,RDX
00d330f9  4889f3                  MOV RBX,RSI
00d330fc  0f1f4000                NOP dword ptr [RAX]
00d33100  e87b466dff              CALL 0x00407780
00d33105  84c0                    TEST AL,AL
00d33107  0f843d090000            JZ 0x00d33a4a
00d3310d  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33112  488b9ac8000000          MOV RBX,qword ptr [RDX + 0xc8]
00d33119  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3311e  488b86c8000000          MOV RAX,qword ptr [RSI + 0xc8]
00d33125  488b8ed0000000          MOV RCX,qword ptr [RSI + 0xd0]
00d3312c  e84f466dff              CALL 0x00407780
00d33131  84c0                    TEST AL,AL
00d33133  0f8411090000            JZ 0x00d33a4a
00d33139  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3313e  488b9ad8000000          MOV RBX,qword ptr [RDX + 0xd8]
00d33145  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3314a  488b86d8000000          MOV RAX,qword ptr [RSI + 0xd8]
00d33151  488b8ee0000000          MOV RCX,qword ptr [RSI + 0xe0]
00d33158  e823466dff              CALL 0x00407780
00d3315d  0f1f00                  NOP dword ptr [RAX]
00d33160  84c0                    TEST AL,AL
00d33162  0f84e2080000            JZ 0x00d33a4a
00d33168  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3316d  488b9ae8000000          MOV RBX,qword ptr [RDX + 0xe8]
00d33174  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33179  488b86e8000000          MOV RAX,qword ptr [RSI + 0xe8]
00d33180  488b8ef0000000          MOV RCX,qword ptr [RSI + 0xf0]
00d33187  e8f4456dff              CALL 0x00407780
00d3318c  84c0                    TEST AL,AL
00d3318e  0f84b6080000            JZ 0x00d33a4a
00d33194  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33199  488b9af8000000          MOV RBX,qword ptr [RDX + 0xf8]
00d331a0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d331a5  488b86f8000000          MOV RAX,qword ptr [RSI + 0xf8]
00d331ac  488b8e00010000          MOV RCX,qword ptr [RSI + 0x100]
00d331b3  e8c8456dff              CALL 0x00407780
00d331b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d331c0  84c0                    TEST AL,AL
00d331c2  0f8482080000            JZ 0x00d33a4a
00d331c8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d331cd  488b9a08010000          MOV RBX,qword ptr [RDX + 0x108]
00d331d4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d331d9  488b8608010000          MOV RAX,qword ptr [RSI + 0x108]
00d331e0  488b8e10010000          MOV RCX,qword ptr [RSI + 0x110]
00d331e7  e894456dff              CALL 0x00407780
00d331ec  84c0                    TEST AL,AL
00d331ee  0f8456080000            JZ 0x00d33a4a
00d331f4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d331f9  488b9a18010000          MOV RBX,qword ptr [RDX + 0x118]
00d33200  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33205  488b8618010000          MOV RAX,qword ptr [RSI + 0x118]
00d3320c  488b8e20010000          MOV RCX,qword ptr [RSI + 0x120]
00d33213  e868456dff              CALL 0x00407780
00d33218  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33220  84c0                    TEST AL,AL
00d33222  0f8422080000            JZ 0x00d33a4a
00d33228  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3322d  488b9a28010000          MOV RBX,qword ptr [RDX + 0x128]
00d33234  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33239  488b8628010000          MOV RAX,qword ptr [RSI + 0x128]
00d33240  488b8e30010000          MOV RCX,qword ptr [RSI + 0x130]
00d33247  e834456dff              CALL 0x00407780
00d3324c  84c0                    TEST AL,AL
00d3324e  0f84f6070000            JZ 0x00d33a4a
00d33254  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33259  488b9a38010000          MOV RBX,qword ptr [RDX + 0x138]
00d33260  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33265  488b8638010000          MOV RAX,qword ptr [RSI + 0x138]
00d3326c  488b8e40010000          MOV RCX,qword ptr [RSI + 0x140]
00d33273  e808456dff              CALL 0x00407780
00d33278  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33280  84c0                    TEST AL,AL
00d33282  0f84c2070000            JZ 0x00d33a4a
00d33288  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3328d  488b9a48010000          MOV RBX,qword ptr [RDX + 0x148]
00d33294  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33299  488b8648010000          MOV RAX,qword ptr [RSI + 0x148]
00d332a0  488b8e50010000          MOV RCX,qword ptr [RSI + 0x150]
00d332a7  e8d4446dff              CALL 0x00407780
00d332ac  84c0                    TEST AL,AL
00d332ae  0f8496070000            JZ 0x00d33a4a
00d332b4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d332b9  488b9a58010000          MOV RBX,qword ptr [RDX + 0x158]
00d332c0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d332c5  488b8658010000          MOV RAX,qword ptr [RSI + 0x158]
00d332cc  488b8e60010000          MOV RCX,qword ptr [RSI + 0x160]
00d332d3  e8a8446dff              CALL 0x00407780
00d332d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d332e0  84c0                    TEST AL,AL
00d332e2  0f8462070000            JZ 0x00d33a4a
00d332e8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d332ed  488b9a68010000          MOV RBX,qword ptr [RDX + 0x168]
00d332f4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d332f9  488b8668010000          MOV RAX,qword ptr [RSI + 0x168]
00d33300  488b8e70010000          MOV RCX,qword ptr [RSI + 0x170]
00d33307  e874446dff              CALL 0x00407780
00d3330c  84c0                    TEST AL,AL
00d3330e  0f8436070000            JZ 0x00d33a4a
00d33314  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33319  488b9a78010000          MOV RBX,qword ptr [RDX + 0x178]
00d33320  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33325  488b8678010000          MOV RAX,qword ptr [RSI + 0x178]
00d3332c  488b8e80010000          MOV RCX,qword ptr [RSI + 0x180]
00d33333  e848446dff              CALL 0x00407780
00d33338  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33340  84c0                    TEST AL,AL
00d33342  0f8402070000            JZ 0x00d33a4a
00d33348  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3334d  488b9a88010000          MOV RBX,qword ptr [RDX + 0x188]
00d33354  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33359  488b8688010000          MOV RAX,qword ptr [RSI + 0x188]
00d33360  488b8e90010000          MOV RCX,qword ptr [RSI + 0x190]
00d33367  e814446dff              CALL 0x00407780
00d3336c  84c0                    TEST AL,AL
00d3336e  0f84d6060000            JZ 0x00d33a4a
00d33374  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33379  488b9a98010000          MOV RBX,qword ptr [RDX + 0x198]
00d33380  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33385  488b8698010000          MOV RAX,qword ptr [RSI + 0x198]
00d3338c  488b8ea0010000          MOV RCX,qword ptr [RSI + 0x1a0]
00d33393  e8e8436dff              CALL 0x00407780
00d33398  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d333a0  84c0                    TEST AL,AL
00d333a2  0f84a2060000            JZ 0x00d33a4a
00d333a8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d333ad  488b9aa8010000          MOV RBX,qword ptr [RDX + 0x1a8]
00d333b4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d333b9  488b86a8010000          MOV RAX,qword ptr [RSI + 0x1a8]
00d333c0  488b8eb0010000          MOV RCX,qword ptr [RSI + 0x1b0]
00d333c7  e8b4436dff              CALL 0x00407780
00d333cc  84c0                    TEST AL,AL
00d333ce  0f8476060000            JZ 0x00d33a4a
00d333d4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d333d9  488b9ab8010000          MOV RBX,qword ptr [RDX + 0x1b8]
00d333e0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d333e5  488b86b8010000          MOV RAX,qword ptr [RSI + 0x1b8]
00d333ec  488b8ec0010000          MOV RCX,qword ptr [RSI + 0x1c0]
00d333f3  e888436dff              CALL 0x00407780
00d333f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33400  84c0                    TEST AL,AL
00d33402  0f8442060000            JZ 0x00d33a4a
00d33408  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3340d  488b9ac8010000          MOV RBX,qword ptr [RDX + 0x1c8]
00d33414  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33419  488b86c8010000          MOV RAX,qword ptr [RSI + 0x1c8]
00d33420  488b8ed0010000          MOV RCX,qword ptr [RSI + 0x1d0]
00d33427  e854436dff              CALL 0x00407780
00d3342c  84c0                    TEST AL,AL
00d3342e  0f8416060000            JZ 0x00d33a4a
00d33434  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33439  488b9ad8010000          MOV RBX,qword ptr [RDX + 0x1d8]
00d33440  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33445  488b86d8010000          MOV RAX,qword ptr [RSI + 0x1d8]
00d3344c  488b8ee0010000          MOV RCX,qword ptr [RSI + 0x1e0]
00d33453  e828436dff              CALL 0x00407780
00d33458  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33460  84c0                    TEST AL,AL
00d33462  0f84e2050000            JZ 0x00d33a4a
00d33468  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3346d  488b9ae8010000          MOV RBX,qword ptr [RDX + 0x1e8]
00d33474  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33479  488b86e8010000          MOV RAX,qword ptr [RSI + 0x1e8]
00d33480  488b8ef0010000          MOV RCX,qword ptr [RSI + 0x1f0]
00d33487  e8f4426dff              CALL 0x00407780
00d3348c  84c0                    TEST AL,AL
00d3348e  0f84b6050000            JZ 0x00d33a4a
00d33494  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33499  488b9a08020000          MOV RBX,qword ptr [RDX + 0x208]
00d334a0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d334a5  488b8608020000          MOV RAX,qword ptr [RSI + 0x208]
00d334ac  488b8e10020000          MOV RCX,qword ptr [RSI + 0x210]
00d334b3  e8c8426dff              CALL 0x00407780
00d334b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d334c0  84c0                    TEST AL,AL
00d334c2  0f8482050000            JZ 0x00d33a4a
00d334c8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d334cd  488b9a18020000          MOV RBX,qword ptr [RDX + 0x218]
00d334d4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d334d9  488b8618020000          MOV RAX,qword ptr [RSI + 0x218]
00d334e0  488b8e20020000          MOV RCX,qword ptr [RSI + 0x220]
00d334e7  e894426dff              CALL 0x00407780
00d334ec  84c0                    TEST AL,AL
00d334ee  0f8456050000            JZ 0x00d33a4a
00d334f4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d334f9  488b9a28020000          MOV RBX,qword ptr [RDX + 0x228]
00d33500  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33505  488b8628020000          MOV RAX,qword ptr [RSI + 0x228]
00d3350c  488b8e30020000          MOV RCX,qword ptr [RSI + 0x230]
00d33513  e868426dff              CALL 0x00407780
00d33518  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33520  84c0                    TEST AL,AL
00d33522  0f8422050000            JZ 0x00d33a4a
00d33528  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3352d  488b9a38020000          MOV RBX,qword ptr [RDX + 0x238]
00d33534  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33539  488b8638020000          MOV RAX,qword ptr [RSI + 0x238]
00d33540  488b8e40020000          MOV RCX,qword ptr [RSI + 0x240]
00d33547  e834426dff              CALL 0x00407780
00d3354c  84c0                    TEST AL,AL
00d3354e  0f84f6040000            JZ 0x00d33a4a
00d33554  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33559  488b9a48020000          MOV RBX,qword ptr [RDX + 0x248]
00d33560  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33565  488b8648020000          MOV RAX,qword ptr [RSI + 0x248]
00d3356c  488b8e50020000          MOV RCX,qword ptr [RSI + 0x250]
00d33573  e808426dff              CALL 0x00407780
00d33578  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33580  84c0                    TEST AL,AL
00d33582  0f84c2040000            JZ 0x00d33a4a
00d33588  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3358d  488b9a58020000          MOV RBX,qword ptr [RDX + 0x258]
00d33594  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33599  488b8658020000          MOV RAX,qword ptr [RSI + 0x258]
00d335a0  488b8e60020000          MOV RCX,qword ptr [RSI + 0x260]
00d335a7  e8d4416dff              CALL 0x00407780
00d335ac  84c0                    TEST AL,AL
00d335ae  0f8496040000            JZ 0x00d33a4a
00d335b4  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d335b9  488d9068020000          LEA RDX,[RAX + 0x268]
00d335c0  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d335c5  488db368020000          LEA RSI,[RBX + 0x268]
00d335cc  b9c0000000              MOV ECX,0xc0
00d335d1  4889d0                  MOV RAX,RDX
00d335d4  4889f3                  MOV RBX,RSI
00d335d7  e8a4416dff              CALL 0x00407780
00d335dc  0f1f4000                NOP dword ptr [RAX]
00d335e0  84c0                    TEST AL,AL
00d335e2  0f8462040000            JZ 0x00d33a4a
00d335e8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d335ed  488b9a28030000          MOV RBX,qword ptr [RDX + 0x328]
00d335f4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d335f9  488b8628030000          MOV RAX,qword ptr [RSI + 0x328]
00d33600  488b8e30030000          MOV RCX,qword ptr [RSI + 0x330]
00d33607  e874416dff              CALL 0x00407780
00d3360c  84c0                    TEST AL,AL
00d3360e  0f8436040000            JZ 0x00d33a4a
00d33614  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33619  488b9a38030000          MOV RBX,qword ptr [RDX + 0x338]
00d33620  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33625  488b8638030000          MOV RAX,qword ptr [RSI + 0x338]
00d3362c  488b8e40030000          MOV RCX,qword ptr [RSI + 0x340]
00d33633  e848416dff              CALL 0x00407780
00d33638  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33640  84c0                    TEST AL,AL
00d33642  0f8402040000            JZ 0x00d33a4a
00d33648  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3364d  488b9a48030000          MOV RBX,qword ptr [RDX + 0x348]
00d33654  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33659  488b8648030000          MOV RAX,qword ptr [RSI + 0x348]
00d33660  488b8e50030000          MOV RCX,qword ptr [RSI + 0x350]
00d33667  e814416dff              CALL 0x00407780
00d3366c  84c0                    TEST AL,AL
00d3366e  0f84d6030000            JZ 0x00d33a4a
00d33674  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33679  488b9a68030000          MOV RBX,qword ptr [RDX + 0x368]
00d33680  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33685  488b8668030000          MOV RAX,qword ptr [RSI + 0x368]
00d3368c  488b8e70030000          MOV RCX,qword ptr [RSI + 0x370]
00d33693  e8e8406dff              CALL 0x00407780
00d33698  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d336a0  84c0                    TEST AL,AL
00d336a2  0f84a2030000            JZ 0x00d33a4a
00d336a8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d336ad  488b9a78030000          MOV RBX,qword ptr [RDX + 0x378]
00d336b4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d336b9  488b8678030000          MOV RAX,qword ptr [RSI + 0x378]
00d336c0  488b8e80030000          MOV RCX,qword ptr [RSI + 0x380]
00d336c7  e8b4406dff              CALL 0x00407780
00d336cc  84c0                    TEST AL,AL
00d336ce  0f8476030000            JZ 0x00d33a4a
00d336d4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d336d9  488b9a88030000          MOV RBX,qword ptr [RDX + 0x388]
00d336e0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d336e5  488b8688030000          MOV RAX,qword ptr [RSI + 0x388]
00d336ec  488b8e90030000          MOV RCX,qword ptr [RSI + 0x390]
00d336f3  e888406dff              CALL 0x00407780
00d336f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33700  84c0                    TEST AL,AL
00d33702  0f8442030000            JZ 0x00d33a4a
00d33708  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3370d  488b9aa0030000          MOV RBX,qword ptr [RDX + 0x3a0]
00d33714  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33719  488b86a0030000          MOV RAX,qword ptr [RSI + 0x3a0]
00d33720  488b8ea8030000          MOV RCX,qword ptr [RSI + 0x3a8]
00d33727  e854406dff              CALL 0x00407780
00d3372c  84c0                    TEST AL,AL
00d3372e  0f8416030000            JZ 0x00d33a4a
00d33734  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33739  488b9ad8030000          MOV RBX,qword ptr [RDX + 0x3d8]
00d33740  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33745  488b86d8030000          MOV RAX,qword ptr [RSI + 0x3d8]
00d3374c  488b8ee0030000          MOV RCX,qword ptr [RSI + 0x3e0]
00d33753  e828406dff              CALL 0x00407780
00d33758  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33760  84c0                    TEST AL,AL
00d33762  0f84e2020000            JZ 0x00d33a4a
00d33768  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3376d  488b9af8030000          MOV RBX,qword ptr [RDX + 0x3f8]
00d33774  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33779  488b86f8030000          MOV RAX,qword ptr [RSI + 0x3f8]
00d33780  488b8e00040000          MOV RCX,qword ptr [RSI + 0x400]
00d33787  e8f43f6dff              CALL 0x00407780
00d3378c  84c0                    TEST AL,AL
00d3378e  0f84b6020000            JZ 0x00d33a4a
00d33794  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33799  488b9a10040000          MOV RBX,qword ptr [RDX + 0x410]
00d337a0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d337a5  488b8610040000          MOV RAX,qword ptr [RSI + 0x410]
00d337ac  488b8e18040000          MOV RCX,qword ptr [RSI + 0x418]
00d337b3  e8c83f6dff              CALL 0x00407780
00d337b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d337c0  84c0                    TEST AL,AL
00d337c2  0f8482020000            JZ 0x00d33a4a
00d337c8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d337cd  488b9a28040000          MOV RBX,qword ptr [RDX + 0x428]
00d337d4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d337d9  488b8628040000          MOV RAX,qword ptr [RSI + 0x428]
00d337e0  488b8e30040000          MOV RCX,qword ptr [RSI + 0x430]
00d337e7  e8943f6dff              CALL 0x00407780
00d337ec  84c0                    TEST AL,AL
00d337ee  0f8456020000            JZ 0x00d33a4a
00d337f4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d337f9  488b9a38040000          MOV RBX,qword ptr [RDX + 0x438]
00d33800  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33805  488b8638040000          MOV RAX,qword ptr [RSI + 0x438]
00d3380c  488b8e40040000          MOV RCX,qword ptr [RSI + 0x440]
00d33813  e8683f6dff              CALL 0x00407780
00d33818  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33820  84c0                    TEST AL,AL
00d33822  0f8422020000            JZ 0x00d33a4a
00d33828  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3382d  488b9a48040000          MOV RBX,qword ptr [RDX + 0x448]
00d33834  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33839  488b8648040000          MOV RAX,qword ptr [RSI + 0x448]
00d33840  488b8e50040000          MOV RCX,qword ptr [RSI + 0x450]
00d33847  e8343f6dff              CALL 0x00407780
00d3384c  84c0                    TEST AL,AL
00d3384e  0f84f6010000            JZ 0x00d33a4a
00d33854  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33859  488b9a58040000          MOV RBX,qword ptr [RDX + 0x458]
00d33860  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33865  488b8658040000          MOV RAX,qword ptr [RSI + 0x458]
00d3386c  488b8e60040000          MOV RCX,qword ptr [RSI + 0x460]
00d33873  e8083f6dff              CALL 0x00407780
00d33878  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33880  84c0                    TEST AL,AL
00d33882  0f84c2010000            JZ 0x00d33a4a
00d33888  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3388d  488b9a70040000          MOV RBX,qword ptr [RDX + 0x470]
00d33894  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33899  488b8670040000          MOV RAX,qword ptr [RSI + 0x470]
00d338a0  488b8e78040000          MOV RCX,qword ptr [RSI + 0x478]
00d338a7  e8d43e6dff              CALL 0x00407780
00d338ac  84c0                    TEST AL,AL
00d338ae  0f8496010000            JZ 0x00d33a4a
00d338b4  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d338b9  488b9a80040000          MOV RBX,qword ptr [RDX + 0x480]
00d338c0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d338c5  488b8680040000          MOV RAX,qword ptr [RSI + 0x480]
00d338cc  488b8e88040000          MOV RCX,qword ptr [RSI + 0x488]
00d338d3  e8a83e6dff              CALL 0x00407780
00d338d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d338e0  84c0                    TEST AL,AL
00d338e2  0f8462010000            JZ 0x00d33a4a
00d338e8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d338ed  488b9a90040000          MOV RBX,qword ptr [RDX + 0x490]
00d338f4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d338f9  488b8690040000          MOV RAX,qword ptr [RSI + 0x490]
00d33900  488b8e98040000          MOV RCX,qword ptr [RSI + 0x498]
00d33907  e8743e6dff              CALL 0x00407780
00d3390c  84c0                    TEST AL,AL
00d3390e  0f8436010000            JZ 0x00d33a4a
00d33914  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33919  488b9aa0040000          MOV RBX,qword ptr [RDX + 0x4a0]
00d33920  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33925  488b86a0040000          MOV RAX,qword ptr [RSI + 0x4a0]
00d3392c  488b8ea8040000          MOV RCX,qword ptr [RSI + 0x4a8]
00d33933  e8483e6dff              CALL 0x00407780
00d33938  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d33940  84c0                    TEST AL,AL
00d33942  0f8402010000            JZ 0x00d33a4a
00d33948  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3394d  488b9ab0040000          MOV RBX,qword ptr [RDX + 0x4b0]
00d33954  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33959  488b86b0040000          MOV RAX,qword ptr [RSI + 0x4b0]
00d33960  488b8eb8040000          MOV RCX,qword ptr [RSI + 0x4b8]
00d33967  e8143e6dff              CALL 0x00407780
00d3396c  84c0                    TEST AL,AL
00d3396e  0f84d6000000            JZ 0x00d33a4a
00d33974  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33979  488b9ac0040000          MOV RBX,qword ptr [RDX + 0x4c0]
00d33980  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33985  488b86c0040000          MOV RAX,qword ptr [RSI + 0x4c0]
00d3398c  488b8ec8040000          MOV RCX,qword ptr [RSI + 0x4c8]
00d33993  e8e83d6dff              CALL 0x00407780
00d33998  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d339a0  84c0                    TEST AL,AL
00d339a2  0f84a2000000            JZ 0x00d33a4a
00d339a8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d339ad  488b9ad0040000          MOV RBX,qword ptr [RDX + 0x4d0]
00d339b4  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d339b9  488b86d0040000          MOV RAX,qword ptr [RSI + 0x4d0]
00d339c0  488b8ed8040000          MOV RCX,qword ptr [RSI + 0x4d8]
00d339c7  e8b43d6dff              CALL 0x00407780
00d339cc  84c0                    TEST AL,AL
00d339ce  747a                    JZ 0x00d33a4a
00d339d0  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d339d5  488b9a00050000          MOV RBX,qword ptr [RDX + 0x500]
00d339dc  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d339e1  488b8600050000          MOV RAX,qword ptr [RSI + 0x500]
00d339e8  488b8e08050000          MOV RCX,qword ptr [RSI + 0x508]
00d339ef  e88c3d6dff              CALL 0x00407780
00d339f4  84c0                    TEST AL,AL
00d339f6  7452                    JZ 0x00d33a4a
00d339f8  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d339fd  488b9a10050000          MOV RBX,qword ptr [RDX + 0x510]
00d33a04  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d33a09  488b8610050000          MOV RAX,qword ptr [RSI + 0x510]
00d33a10  488b8e18050000          MOV RCX,qword ptr [RSI + 0x518]
00d33a17  e8643d6dff              CALL 0x00407780
00d33a1c  0f1f4000                NOP dword ptr [RAX]
00d33a20  84c0                    TEST AL,AL
00d33a22  7426                    JZ 0x00d33a4a
00d33a24  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d33a29  488b9a20050000          MOV RBX,qword ptr [RDX + 0x520]
00d33a30  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d33a35  488b8220050000          MOV RAX,qword ptr [RDX + 0x520]
00d33a3c  488b8a28050000          MOV RCX,qword ptr [RDX + 0x528]
00d33a43  e8383d6dff              CALL 0x00407780
00d33a48  eb02                    JMP 0x00d33a4c
00d33a4a  31c0                    XOR EAX,EAX
00d33a4c  4883c418                ADD RSP,0x18
00d33a50  5d                      POP RBP
00d33a51  c3                      RET
00d33a52  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d33a57  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d33a5c  0f1f4000                NOP dword ptr [RAX]
00d33a60  e87be373ff              CALL 0x00471de0
00d33a65  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d33a6a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d33a6f  e96cebffff              JMP 0x00d325e0
