// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processModelGenerate
// function_id: FUNC-0xe034e0
// entry: 0xe034e0  body_end(excl): 0xe03ecf
// instructions: 432

00e034e0  4c8da424f8f9ffff        LEA R12,[RSP + -0x608]
00e034e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e034ec  0f8674090000            JBE 0x00e03e66
00e034f2  55                      PUSH RBP
00e034f3  4889e5                  MOV RBP,RSP
00e034f6  4881ec80060000          SUB RSP,0x680
00e034fd  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e03505  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e0350d  4889bc2458020000        MOV qword ptr [RSP + 0x258],RDI
00e03515  48899c24f0070000        MOV qword ptr [RSP + 0x7f0],RBX
00e0351d  48898c24f8070000        MOV qword ptr [RSP + 0x7f8],RCX
00e03525  48898424e8070000        MOV qword ptr [RSP + 0x7e8],RAX
00e0352d  e8ce4d6dff              CALL 0x004d8300
00e03532  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e0353a  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e03542  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e0354a  488b942490060000        MOV RDX,qword ptr [RSP + 0x690]
00e03552  48891424                MOV qword ptr [RSP],RDX
00e03556  488d7c2408              LEA RDI,[RSP + 0x8]
00e0355b  488db42498060000        LEA RSI,[RSP + 0x698]
00e03563  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03568  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0356d  e8a81067ff              CALL 0x0047461a
00e03572  488b6d00                MOV RBP,qword ptr [RBP]
00e03576  488b8424e8070000        MOV RAX,qword ptr [RSP + 0x7e8]
00e0357e  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e03586  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e0358e  e8ed2d0100              CALL 0x00e16380
00e03593  4c89942410020000        MOV qword ptr [RSP + 0x210],R10
00e0359b  4889b42408020000        MOV qword ptr [RSP + 0x208],RSI
00e035a3  4889bc2400020000        MOV qword ptr [RSP + 0x200],RDI
00e035ab  4c89842448020000        MOV qword ptr [RSP + 0x248],R8
00e035b3  4c898c2438020000        MOV qword ptr [RSP + 0x238],R9
00e035bb  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e035c3  4889842490060000        MOV qword ptr [RSP + 0x690],RAX
00e035cb  48899c2498060000        MOV qword ptr [RSP + 0x698],RBX
00e035d3  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e035db  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e035e3  e8d83ef1ff              CALL 0x00d174c0
00e035e8  84c0                    TEST AL,AL
00e035ea  757a                    JNZ 0x00e03666
00e035ec  e80f4d6dff              CALL 0x004d8300
00e035f1  488bbc2420020000        MOV RDI,qword ptr [RSP + 0x220]
00e035f9  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00e03601  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e03609  e832466dff              CALL 0x004d7c40
00e0360e  4889c1                  MOV RCX,RAX
00e03611  48c1f83f                SAR RAX,0x3f
00e03615  4889c2                  MOV RDX,RAX
00e03618  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e03622  4889d3                  MOV RBX,RDX
00e03625  48f7e9                  IMUL RCX
00e03628  48c1fa12                SAR RDX,0x12
00e0362c  4829da                  SUB RDX,RBX
00e0362f  4889d0                  MOV RAX,RDX
00e03632  e869c660ff              CALL 0x0040fca0
00e03637  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e0363f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03646  488d1d3f063000          LEA RBX,[0x1103c8c]
00e0364d  488d3dac701300          LEA RDI,[0xf3a700]
00e03654  4889c6                  MOV RSI,RAX
00e03657  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e0365f  b914000000              MOV ECX,0x14
00e03664  ffd2                    CALL RDX
00e03666  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e0366e  4885c9                  TEST RCX,RCX
00e03671  0f84ef010000            JZ 0x00e03866
00e03677  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0367f  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e03687  e8343ef1ff              CALL 0x00d174c0
00e0368c  84c0                    TEST AL,AL
00e0368e  0f8587010000            JNZ 0x00e0381b
00e03694  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e0369c  bb0a000000              MOV EBX,0xa
00e036a1  e8ba9a68ff              CALL 0x0048d160
00e036a6  e875c660ff              CALL 0x0040fd20
00e036ab  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e036b3  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e036ba  488d1d37c92e00          LEA RBX,[0x10efff8]
00e036c1  488d3df86d1300          LEA RDI,[0xf3a4c0]
00e036c8  4889c6                  MOV RSI,RAX
00e036cb  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e036d3  b906000000              MOV ECX,0x6
00e036d8  ffd2                    CALL RDX
00e036da  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e036e2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e036e9  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e036f1  488d1df1322f00          LEA RBX,[0x10f69e9]
00e036f8  488d3d416f1300          LEA RDI,[0xf3a640]
00e036ff  488d3542dace00          LEA RSI,[0x1af1148]
00e03706  b909000000              MOV ECX,0x9
00e0370b  ffd2                    CALL RDX
00e0370d  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03715  483da2270000            CMP RAX,0x27a2
00e0371b  753c                    JNZ 0x00e03759
00e0371d  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e03725  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e0372c  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03734  488d1dae322f00          LEA RBX,[0x10f69e9]
00e0373b  b909000000              MOV ECX,0x9
00e03740  488d3df96e1300          LEA RDI,[0xf3a640]
00e03747  488d3502dace00          LEA RSI,[0x1af1150]
00e0374e  41ffd0                  CALL R8
00e03751  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03759  e882580100              CALL 0x00e18fe0
00e0375e  4889d9                  MOV RCX,RBX
00e03761  4889c3                  MOV RBX,RAX
00e03764  31c0                    XOR EAX,EAX
00e03766  e8956065ff              CALL 0x00459800
00e0376b  e8b0c560ff              CALL 0x0040fd20
00e03770  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03778  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0377f  488d1dc1312f00          LEA RBX,[0x10f6947]
00e03786  488d3d336d1300          LEA RDI,[0xf3a4c0]
00e0378d  4889c6                  MOV RSI,RAX
00e03790  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03798  b909000000              MOV ECX,0x9
00e0379d  ffd2                    CALL RDX
00e0379f  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e037a7  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e037af  e8ac81f1ff              CALL 0x00d1b960
00e037b4  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e037bc  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e037c4  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e037cc  488b8424e8070000        MOV RAX,qword ptr [RSP + 0x7e8]
00e037d4  e8a75b0100              CALL 0x00e19380
00e037d9  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e037e2  e839c560ff              CALL 0x0040fd20
00e037e7  488d0dd26c1300          LEA RCX,[0xf3a4c0]
00e037ee  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e037f6  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e037fe  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e03806  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e0380e  bf01000000              MOV EDI,0x1
00e03813  4889f9                  MOV RCX,RDI
00e03816  e82511cdff              CALL 0x00ad4940
00e0381b  90                      NOP
00e0381c  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e03824  488d1d956c1300          LEA RBX,[0xf3a4c0]
00e0382b  488d0dde06cf00          LEA RCX,[0x1af3f10]
00e03832  488d3dc76c1300          LEA RDI,[0xf3a500]
00e03839  488d3588f24001          LEA RSI,[0x2212ac8]
00e03840  e89ba567ff              CALL 0x0047dde0
00e03845  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e0384d  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e03855  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e0385d  4881c480060000          ADD RSP,0x680
00e03864  5d                      POP RBP
00e03865  c3                      RET
00e03866  488dbc2480040000        LEA RDI,[RSP + 0x480]
00e0386e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e03877  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e03880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0388a  e8690a67ff              CALL 0x004742f8
00e0388f  488b6d00                MOV RBP,qword ptr [RBP]
00e03893  e8c838f1ff              CALL 0x00d17160
00e03898  488dbc2480040000        LEA RDI,[RSP + 0x480]
00e038a0  4889e6                  MOV RSI,RSP
00e038a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e038a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e038ad  e8ce0c67ff              CALL 0x00474580
00e038b2  488b6d00                MOV RBP,qword ptr [RBP]
00e038b6  488dbc2480020000        LEA RDI,[RSP + 0x280]
00e038be  488db42480040000        LEA RSI,[RSP + 0x480]
00e038c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e038cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e038d0  e8ab0c67ff              CALL 0x00474580
00e038d5  488b6d00                MOV RBP,qword ptr [RBP]
00e038d9  4885c0                  TEST RAX,RAX
00e038dc  7407                    JZ 0x00e038e5
00e038de  31d2                    XOR EDX,EDX
00e038e0  4531e4                  XOR R12D,R12D
00e038e3  eb11                    JMP 0x00e038f6
00e038e5  0fb6942430040000        MOVZX EDX,byte ptr [RSP + 0x430]
00e038ed  440fb6a42431040000      MOVZX R12D,byte ptr [RSP + 0x431]
00e038f6  84d2                    TEST DL,DL
00e038f8  7406                    JZ 0x00e03900
00e038fa  31c0                    XOR EAX,EAX
00e038fc  eb33                    JMP 0x00e03931
00e03900  4584e4                  TEST R12B,R12B
00e03903  7404                    JZ 0x00e03909
00e03905  31c0                    XOR EAX,EAX
00e03907  eb28                    JMP 0x00e03931
00e03909  4883bc24980600001f      CMP qword ptr [RSP + 0x698],0x1f
00e03912  7d04                    JGE 0x00e03918
00e03914  31c0                    XOR EAX,EAX
00e03916  eb19                    JMP 0x00e03931
00e03918  488b842490060000        MOV RAX,qword ptr [RSP + 0x690]
00e03920  488d1dedf03000          LEA RBX,[0x1112a14]
00e03927  b91f000000              MOV ECX,0x1f
00e0392c  e84f3e60ff              CALL 0x00407780
00e03931  84c0                    TEST AL,AL
00e03933  0f8479020000            JZ 0x00e03bb2
00e03939  488b9424e8070000        MOV RDX,qword ptr [RSP + 0x7e8]
00e03941  4c8b6218                MOV R12,qword ptr [RDX + 0x18]
00e03945  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e03949  4d8b642420              MOV R12,qword ptr [R12 + 0x20]
00e0394e  488bbc2490060000        MOV RDI,qword ptr [RSP + 0x690]
00e03956  488bb42498060000        MOV RSI,qword ptr [RSP + 0x698]
00e0395e  4c8bac2460020000        MOV R13,qword ptr [RSP + 0x260]
00e03966  4c892c24                MOV qword ptr [RSP],R13
00e0396a  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e03972  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e0397a  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00e03982  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00e0398a  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e03992  4c8b9c2468020000        MOV R11,qword ptr [RSP + 0x268]
00e0399a  41ffd4                  CALL R12
00e0399d  0f1f00                  NOP dword ptr [RAX]
00e039a0  4885c0                  TEST RAX,RAX
00e039a3  0f8472020000            JZ 0x00e03c1b
00e039a9  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e039b1  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e039b9  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e039c1  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e039c9  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e039d1  e8ea3af1ff              CALL 0x00d174c0
00e039d6  84c0                    TEST AL,AL
00e039d8  0f8589010000            JNZ 0x00e03b67
00e039de  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e039e6  bb0a000000              MOV EBX,0xa
00e039eb  e8709768ff              CALL 0x0048d160
00e039f0  e82bc360ff              CALL 0x0040fd20
00e039f5  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e039fd  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03a04  488d1dedc52e00          LEA RBX,[0x10efff8]
00e03a0b  488d3dae6a1300          LEA RDI,[0xf3a4c0]
00e03a12  4889c6                  MOV RSI,RAX
00e03a15  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03a1d  b906000000              MOV ECX,0x6
00e03a22  ffd2                    CALL RDX
00e03a24  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03a2c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03a33  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03a3b  488d1da72f2f00          LEA RBX,[0x10f69e9]
00e03a42  488d3df76b1300          LEA RDI,[0xf3a640]
00e03a49  488d35f8d6ce00          LEA RSI,[0x1af1148]
00e03a50  b909000000              MOV ECX,0x9
00e03a55  ffd2                    CALL RDX
00e03a57  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03a5f  90                      NOP
00e03a60  483d9f270000            CMP RAX,0x279f
00e03a66  753c                    JNZ 0x00e03aa4
00e03a68  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e03a70  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e03a77  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03a7f  488d1d632f2f00          LEA RBX,[0x10f69e9]
00e03a86  b909000000              MOV ECX,0x9
00e03a8b  488d3dae6b1300          LEA RDI,[0xf3a640]
00e03a92  488d35b7d6ce00          LEA RSI,[0x1af1150]
00e03a99  41ffd0                  CALL R8
00e03a9c  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03aa4  e837550100              CALL 0x00e18fe0
00e03aa9  4889d9                  MOV RCX,RBX
00e03aac  4889c3                  MOV RBX,RAX
00e03aaf  31c0                    XOR EAX,EAX
00e03ab1  e84a5d65ff              CALL 0x00459800
00e03ab6  e865c260ff              CALL 0x0040fd20
00e03abb  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03ac3  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03aca  488d1d762e2f00          LEA RBX,[0x10f6947]
00e03ad1  488d3de8691300          LEA RDI,[0xf3a4c0]
00e03ad8  4889c6                  MOV RSI,RAX
00e03adb  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03ae3  b909000000              MOV ECX,0x9
00e03ae8  ffd2                    CALL RDX
00e03aea  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e03af2  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e03afa  e8617ef1ff              CALL 0x00d1b960
00e03aff  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e03b07  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e03b0f  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e03b17  488b8424e8070000        MOV RAX,qword ptr [RSP + 0x7e8]
00e03b1f  90                      NOP
00e03b20  e85b580100              CALL 0x00e19380
00e03b25  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e03b2e  e8edc160ff              CALL 0x0040fd20
00e03b33  488d0d86691300          LEA RCX,[0xf3a4c0]
00e03b3a  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e03b42  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e03b4a  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e03b52  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e03b5a  bf01000000              MOV EDI,0x1
00e03b5f  4889f9                  MOV RCX,RDI
00e03b62  e8d90dcdff              CALL 0x00ad4940
00e03b67  90                      NOP
00e03b68  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e03b70  488d1d49691300          LEA RBX,[0xf3a4c0]
00e03b77  488d0d9203cf00          LEA RCX,[0x1af3f10]
00e03b7e  488d3d7b691300          LEA RDI,[0xf3a500]
00e03b85  488d353cef4001          LEA RSI,[0x2212ac8]
00e03b8c  e84fa267ff              CALL 0x0047dde0
00e03b91  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e03b99  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e03ba1  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e03ba9  4881c480060000          ADD RSP,0x680
00e03bb0  5d                      POP RBP
00e03bb1  c3                      RET
00e03bb2  488b9424e8070000        MOV RDX,qword ptr [RSP + 0x7e8]
00e03bba  4c8b6228                MOV R12,qword ptr [RDX + 0x28]
00e03bbe  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e03bc2  4d8b642430              MOV R12,qword ptr [R12 + 0x30]
00e03bc7  488bbc2490060000        MOV RDI,qword ptr [RSP + 0x690]
00e03bcf  488bb42498060000        MOV RSI,qword ptr [RSP + 0x698]
00e03bd7  4c8bac2460020000        MOV R13,qword ptr [RSP + 0x260]
00e03bdf  4c892c24                MOV qword ptr [RSP],R13
00e03be3  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e03beb  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e03bf3  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00e03bfb  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00e03c03  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e03c0b  4c8b9c2468020000        MOV R11,qword ptr [RSP + 0x268]
00e03c13  41ffd4                  CALL R12
00e03c16  4885c0                  TEST RAX,RAX
00e03c19  7539                    JNZ 0x00e03c54
00e03c1b  90                      NOP
00e03c1c  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e03c24  488d1d95681300          LEA RBX,[0xf3a4c0]
00e03c2b  488d0dee02cf00          LEA RCX,[0x1af3f20]
00e03c32  488d3dc7681300          LEA RDI,[0xf3a500]
00e03c39  488d3588ee4001          LEA RSI,[0x2212ac8]
00e03c40  e89ba167ff              CALL 0x0047dde0
00e03c45  31c0                    XOR EAX,EAX
00e03c47  31db                    XOR EBX,EBX
00e03c49  31c9                    XOR ECX,ECX
00e03c4b  4881c480060000          ADD RSP,0x680
00e03c52  5d                      POP RBP
00e03c53  c3                      RET
00e03c54  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e03c5c  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e03c64  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e03c6c  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e03c74  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e03c7c  0f1f4000                NOP dword ptr [RAX]
00e03c80  e83b38f1ff              CALL 0x00d174c0
00e03c85  84c0                    TEST AL,AL
00e03c87  0f858c010000            JNZ 0x00e03e19
00e03c8d  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03c95  bb0a000000              MOV EBX,0xa
00e03c9a  e8c19468ff              CALL 0x0048d160
00e03c9f  90                      NOP
00e03ca0  e87bc060ff              CALL 0x0040fd20
00e03ca5  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03cad  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03cb4  488d1d3dc32e00          LEA RBX,[0x10efff8]
00e03cbb  488d3dfe671300          LEA RDI,[0xf3a4c0]
00e03cc2  4889c6                  MOV RSI,RAX
00e03cc5  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03ccd  b906000000              MOV ECX,0x6
00e03cd2  ffd2                    CALL RDX
00e03cd4  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03cdc  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03ce3  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03ceb  488d1df72c2f00          LEA RBX,[0x10f69e9]
00e03cf2  488d3d47691300          LEA RDI,[0xf3a640]
00e03cf9  488d3548d4ce00          LEA RSI,[0x1af1148]
00e03d00  b909000000              MOV ECX,0x9
00e03d05  ffd2                    CALL RDX
00e03d07  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03d0f  483d95270000            CMP RAX,0x2795
00e03d15  753c                    JNZ 0x00e03d53
00e03d17  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e03d1f  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e03d26  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03d2e  488d1db42c2f00          LEA RBX,[0x10f69e9]
00e03d35  b909000000              MOV ECX,0x9
00e03d3a  488d3dff681300          LEA RDI,[0xf3a640]
00e03d41  488d3508d4ce00          LEA RSI,[0x1af1150]
00e03d48  41ffd0                  CALL R8
00e03d4b  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e03d53  e888520100              CALL 0x00e18fe0
00e03d58  4889d9                  MOV RCX,RBX
00e03d5b  4889c3                  MOV RBX,RAX
00e03d5e  31c0                    XOR EAX,EAX
00e03d60  e89b5a65ff              CALL 0x00459800
00e03d65  e8b6bf60ff              CALL 0x0040fd20
00e03d6a  488b8c24f0070000        MOV RCX,qword ptr [RSP + 0x7f0]
00e03d72  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e03d79  488d1dc72b2f00          LEA RBX,[0x10f6947]
00e03d80  488d3d39671300          LEA RDI,[0xf3a4c0]
00e03d87  4889c6                  MOV RSI,RAX
00e03d8a  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03d92  b909000000              MOV ECX,0x9
00e03d97  ffd2                    CALL RDX
00e03d99  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e03da1  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e03da9  e8b27bf1ff              CALL 0x00d1b960
00e03dae  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e03db6  488b9c24f0070000        MOV RBX,qword ptr [RSP + 0x7f0]
00e03dbe  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e03dc6  488b8424e8070000        MOV RAX,qword ptr [RSP + 0x7e8]
00e03dce  e8ad550100              CALL 0x00e19380
00e03dd3  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e03ddc  0f1f4000                NOP dword ptr [RAX]
00e03de0  e83bbf60ff              CALL 0x0040fd20
00e03de5  488d0dd4661300          LEA RCX,[0xf3a4c0]
00e03dec  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e03df4  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e03dfc  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e03e04  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e03e0c  bf01000000              MOV EDI,0x1
00e03e11  4889f9                  MOV RCX,RDI
00e03e14  e8270bcdff              CALL 0x00ad4940
00e03e19  90                      NOP
00e03e1a  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e03e22  488d1d97661300          LEA RBX,[0xf3a4c0]
00e03e29  488d0de000cf00          LEA RCX,[0x1af3f10]
00e03e30  488d3dc9661300          LEA RDI,[0xf3a500]
00e03e37  488d358aec4001          LEA RSI,[0x2212ac8]
00e03e3e  6690                    NOP
00e03e40  e89b9f67ff              CALL 0x0047dde0
00e03e45  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e03e4d  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e03e55  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e03e5d  4881c480060000          ADD RSP,0x680
00e03e64  5d                      POP RBP
00e03e65  c3                      RET
00e03e66  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e03e6e  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e03e76  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e03e7e  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e03e86  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e03e8e  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e03e96  e845df66ff              CALL 0x00471de0
00e03e9b  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e03ea3  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e03eab  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e03eb3  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e03ebb  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e03ec3  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e03ecb  e910f6ffff              JMP 0x00e034e0
