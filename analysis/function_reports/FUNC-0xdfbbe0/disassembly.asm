// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1
// function_id: FUNC-0xdfbbe0
// entry: 0xdfbbe0  body_end(excl): 0xdfc2e9
// instructions: 317

00dfbbe0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00dfbbe8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00dfbbec  0f86eb060000            JBE 0x00dfc2dd
00dfbbf2  55                      PUSH RBP
00dfbbf3  4889e5                  MOV RBP,RSP
00dfbbf6  4881ec68010000          SUB RSP,0x168
00dfbbfd  66440fd6bc2460010000    MOVQ qword ptr [RSP + 0x160],XMM15
00dfbc07  c68424ef00000000        MOV byte ptr [RSP + 0xef],0x0
00dfbc0f  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00dfbc13  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfbc1b  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00dfbc1f  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00dfbc27  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00dfbc2b  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00dfbc33  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00dfbc37  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00dfbc3f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00dfbc43  4c89842420010000        MOV qword ptr [RSP + 0x120],R8
00dfbc4b  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00dfbc4f  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00dfbc57  4c8d0d6a4dbc00          LEA R9,[0x19c09c8]
00dfbc5e  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00dfbc66  c68424ef00000001        MOV byte ptr [RSP + 0xef],0x1
00dfbc6e  4889e7                  MOV RDI,RSP
00dfbc71  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfbc7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfbc80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfbc85  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfbc8a  e8fb8967ff              CALL 0x0047468a
00dfbc8f  488b6d00                MOV RBP,qword ptr [RBP]
00dfbc93  e868930100              CALL 0x00e15000
00dfbc98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dfbca0  4885ff                  TEST RDI,RDI
00dfbca3  0f85a6040000            JNZ 0x00dfc14f
00dfbca9  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00dfbcb1  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00dfbcb9  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00dfbcc1  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfbcc9  48837a0803              CMP qword ptr [RDX + 0x8],0x3
00dfbcce  7d04                    JGE 0x00dfbcd4
00dfbcd0  31f6                    XOR ESI,ESI
00dfbcd2  eb36                    JMP 0x00dfbd0a
00dfbcd4  488b02                  MOV RAX,qword ptr [RDX]
00dfbcd7  488d1d65dc2e00          LEA RBX,[0x10e9943]
00dfbcde  b903000000              MOV ECX,0x3
00dfbce3  e898ba60ff              CALL 0x00407780
00dfbce8  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00dfbcf0  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfbcf8  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00dfbd00  89c6                    MOV ESI,EAX
00dfbd02  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00dfbd0a  4084f6                  TEST SIL,SIL
00dfbd0d  0f854a020000            JNZ 0x00dfbf5d
00dfbd13  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00dfbd18  7c27                    JL 0x00dfbd41
00dfbd1a  488b02                  MOV RAX,qword ptr [RDX]
00dfbd1d  488d1de2672f00          LEA RBX,[0x10f2506]
00dfbd24  b906000000              MOV ECX,0x6
00dfbd29  e852ba60ff              CALL 0x00407780
00dfbd2e  84c0                    TEST AL,AL
00dfbd30  7407                    JZ 0x00dfbd39
00dfbd32  ba01000000              MOV EDX,0x1
00dfbd37  eb27                    JMP 0x00dfbd60
00dfbd39  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfbd41  488b02                  MOV RAX,qword ptr [RDX]
00dfbd44  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00dfbd48  488d0dbd672f00          LEA RCX,[0x10f250c]
00dfbd4f  bf06000000              MOV EDI,0x6
00dfbd54  e8a79471ff              CALL 0x00515200
00dfbd59  4885c0                  TEST RAX,RAX
00dfbd5c  0f9dc2                  SETGE DL
00dfbd5f  90                      NOP
00dfbd60  84d2                    TEST DL,DL
00dfbd62  0f844a020000            JZ 0x00dfbfb2
00dfbd68  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00dfbd70  4c8b6218                MOV R12,qword ptr [RDX + 0x18]
00dfbd74  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00dfbd78  4d8b642420              MOV R12,qword ptr [R12 + 0x20]
00dfbd7d  4c8bac2448010000        MOV R13,qword ptr [RSP + 0x148]
00dfbd85  498b7d00                MOV RDI,qword ptr [R13]
00dfbd89  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00dfbd8d  4c8bac2428010000        MOV R13,qword ptr [RSP + 0x128]
00dfbd95  4c892c24                MOV qword ptr [RSP],R13
00dfbd99  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00dfbda1  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00dfbda9  4c8b842430010000        MOV R8,qword ptr [RSP + 0x130]
00dfbdb1  4c8b8c24f0000000        MOV R9,qword ptr [RSP + 0xf0]
00dfbdb9  4c8b9424f8000000        MOV R10,qword ptr [RSP + 0xf8]
00dfbdc1  4c8b9c2420010000        MOV R11,qword ptr [RSP + 0x120]
00dfbdc9  41ffd4                  CALL R12
00dfbdcc  4885c0                  TEST RAX,RAX
00dfbdcf  0f84dd010000            JZ 0x00dfbfb2
00dfbdd5  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00dfbddd  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfbde5  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfbded  e8ceb6f1ff              CALL 0x00d174c0
00dfbdf2  84c0                    TEST AL,AL
00dfbdf4  0f854d010000            JNZ 0x00dfbf47
00dfbdfa  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00dfbe02  bb0a000000              MOV EBX,0xa
00dfbe07  e8541369ff              CALL 0x0048d160
00dfbe0c  e80f3f61ff              CALL 0x0040fd20
00dfbe11  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfbe19  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfbe20  488d1dd1412f00          LEA RBX,[0x10efff8]
00dfbe27  488d3d92e61300          LEA RDI,[0xf3a4c0]
00dfbe2e  4889c6                  MOV RSI,RAX
00dfbe31  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfbe39  b906000000              MOV ECX,0x6
00dfbe3e  6690                    NOP
00dfbe40  ffd2                    CALL RDX
00dfbe42  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfbe4a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfbe51  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfbe59  488d1d89ab2f00          LEA RBX,[0x10f69e9]
00dfbe60  488d3dd9e71300          LEA RDI,[0xf3a640]
00dfbe67  488d35da52cf00          LEA RSI,[0x1af1148]
00dfbe6e  b909000000              MOV ECX,0x9
00dfbe73  ffd2                    CALL RDX
00dfbe75  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00dfbe7d  0f1f00                  NOP dword ptr [RAX]
00dfbe80  e85bd10100              CALL 0x00e18fe0
00dfbe85  4889d9                  MOV RCX,RBX
00dfbe88  4889c3                  MOV RBX,RAX
00dfbe8b  31c0                    XOR EAX,EAX
00dfbe8d  e86ed965ff              CALL 0x00459800
00dfbe92  e8893e61ff              CALL 0x0040fd20
00dfbe97  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfbe9f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfbea6  488d1d9aaa2f00          LEA RBX,[0x10f6947]
00dfbead  488d3d0ce61300          LEA RDI,[0xf3a4c0]
00dfbeb4  4889c6                  MOV RSI,RAX
00dfbeb7  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfbebf  b909000000              MOV ECX,0x9
00dfbec4  ffd2                    CALL RDX
00dfbec6  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfbece  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfbed6  e885faf1ff              CALL 0x00d1b960
00dfbedb  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00dfbee3  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00dfbeeb  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00dfbef3  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfbefb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfbf00  e87bd40100              CALL 0x00e19380
00dfbf05  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00dfbf0e  e80d3e61ff              CALL 0x0040fd20
00dfbf13  488d0da6e51300          LEA RCX,[0xf3a4c0]
00dfbf1a  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00dfbf22  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00dfbf2a  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00dfbf32  488d9c2450010000        LEA RBX,[RSP + 0x150]
00dfbf3a  b901000000              MOV ECX,0x1
00dfbf3f  4889cf                  MOV RDI,RCX
00dfbf42  e8f989cdff              CALL 0x00ad4940
00dfbf47  c68424ef00000000        MOV byte ptr [RSP + 0xef],0x0
00dfbf4f  e8ace80200              CALL 0x00e2a800
00dfbf54  4881c468010000          ADD RSP,0x168
00dfbf5b  5d                      POP RBP
00dfbf5c  c3                      RET
00dfbf5d  4c8ba42418010000        MOV R12,qword ptr [RSP + 0x118]
00dfbf65  4d8b6c2428              MOV R13,qword ptr [R12 + 0x28]
00dfbf6a  4d8b7c2430              MOV R15,qword ptr [R12 + 0x30]
00dfbf6f  4d8b6d30                MOV R13,qword ptr [R13 + 0x30]
00dfbf73  488b3a                  MOV RDI,qword ptr [RDX]
00dfbf76  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfbf7a  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00dfbf82  48891424                MOV qword ptr [RSP],RDX
00dfbf86  4989c0                  MOV R8,RAX
00dfbf89  4989d9                  MOV R9,RBX
00dfbf8c  4989ca                  MOV R10,RCX
00dfbf8f  4c8b9c2420010000        MOV R11,qword ptr [RSP + 0x120]
00dfbf97  4c89f8                  MOV RAX,R15
00dfbf9a  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00dfbfa2  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00dfbfaa  41ffd5                  CALL R13
00dfbfad  4885c0                  TEST RAX,RAX
00dfbfb0  7516                    JNZ 0x00dfbfc8
00dfbfb2  c68424ef00000000        MOV byte ptr [RSP + 0xef],0x0
00dfbfba  e841e80200              CALL 0x00e2a800
00dfbfbf  4881c468010000          ADD RSP,0x168
00dfbfc6  5d                      POP RBP
00dfbfc7  c3                      RET
00dfbfc8  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00dfbfd0  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfbfd8  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfbfe0  e8dbb4f1ff              CALL 0x00d174c0
00dfbfe5  84c0                    TEST AL,AL
00dfbfe7  0f854c010000            JNZ 0x00dfc139
00dfbfed  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfbff5  bb0a000000              MOV EBX,0xa
00dfbffa  e8611169ff              CALL 0x0048d160
00dfbfff  90                      NOP
00dfc000  e81b3d61ff              CALL 0x0040fd20
00dfc005  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc00d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc014  488d1ddd3f2f00          LEA RBX,[0x10efff8]
00dfc01b  488d3d9ee41300          LEA RDI,[0xf3a4c0]
00dfc022  4889c6                  MOV RSI,RAX
00dfc025  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc02d  b906000000              MOV ECX,0x6
00dfc032  ffd2                    CALL RDX
00dfc034  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc03c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc043  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc04b  488d1d97a92f00          LEA RBX,[0x10f69e9]
00dfc052  488d3de7e51300          LEA RDI,[0xf3a640]
00dfc059  488d35e850cf00          LEA RSI,[0x1af1148]
00dfc060  b909000000              MOV ECX,0x9
00dfc065  ffd2                    CALL RDX
00dfc067  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfc06f  e86ccf0100              CALL 0x00e18fe0
00dfc074  4889d9                  MOV RCX,RBX
00dfc077  4889c3                  MOV RBX,RAX
00dfc07a  31c0                    XOR EAX,EAX
00dfc07c  0f1f4000                NOP dword ptr [RAX]
00dfc080  e87bd765ff              CALL 0x00459800
00dfc085  e8963c61ff              CALL 0x0040fd20
00dfc08a  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc092  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc099  488d1da7a82f00          LEA RBX,[0x10f6947]
00dfc0a0  488d3d19e41300          LEA RDI,[0xf3a4c0]
00dfc0a7  4889c6                  MOV RSI,RAX
00dfc0aa  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc0b2  b909000000              MOV ECX,0x9
00dfc0b7  ffd2                    CALL RDX
00dfc0b9  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfc0c1  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfc0c9  e892f8f1ff              CALL 0x00d1b960
00dfc0ce  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00dfc0d6  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00dfc0de  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00dfc0e6  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfc0ee  e88dd20100              CALL 0x00e19380
00dfc0f3  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00dfc0fc  0f1f4000                NOP dword ptr [RAX]
00dfc100  e81b3c61ff              CALL 0x0040fd20
00dfc105  488d0db4e31300          LEA RCX,[0xf3a4c0]
00dfc10c  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00dfc114  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00dfc11c  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00dfc124  488d9c2450010000        LEA RBX,[RSP + 0x150]
00dfc12c  b901000000              MOV ECX,0x1
00dfc131  4889cf                  MOV RDI,RCX
00dfc134  e80788cdff              CALL 0x00ad4940
00dfc139  c68424ef00000000        MOV byte ptr [RSP + 0xef],0x0
00dfc141  e8bae60200              CALL 0x00e2a800
00dfc146  4881c468010000          ADD RSP,0x168
00dfc14d  5d                      POP RBP
00dfc14e  c3                      RET
00dfc14f  4c89842408010000        MOV qword ptr [RSP + 0x108],R8
00dfc157  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfc15f  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfc167  e854b3f1ff              CALL 0x00d174c0
00dfc16c  84c0                    TEST AL,AL
00dfc16e  0f8545010000            JNZ 0x00dfc2b9
00dfc174  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfc17c  bb0a000000              MOV EBX,0xa
00dfc181  e8da0f69ff              CALL 0x0048d160
00dfc186  e8953b61ff              CALL 0x0040fd20
00dfc18b  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc193  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc19a  488d1d573e2f00          LEA RBX,[0x10efff8]
00dfc1a1  488d3d18e31300          LEA RDI,[0xf3a4c0]
00dfc1a8  4889c6                  MOV RSI,RAX
00dfc1ab  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc1b3  b906000000              MOV ECX,0x6
00dfc1b8  ffd2                    CALL RDX
00dfc1ba  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc1c2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc1c9  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc1d1  488d1d11a82f00          LEA RBX,[0x10f69e9]
00dfc1d8  488d3d61e41300          LEA RDI,[0xf3a640]
00dfc1df  488d35624fcf00          LEA RSI,[0x1af1148]
00dfc1e6  b909000000              MOV ECX,0x9
00dfc1eb  ffd2                    CALL RDX
00dfc1ed  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfc1f5  e8e6cd0100              CALL 0x00e18fe0
00dfc1fa  4889d9                  MOV RCX,RBX
00dfc1fd  4889c3                  MOV RBX,RAX
00dfc200  31c0                    XOR EAX,EAX
00dfc202  e8f9d565ff              CALL 0x00459800
00dfc207  e8143b61ff              CALL 0x0040fd20
00dfc20c  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfc214  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfc21b  488d1d25a72f00          LEA RBX,[0x10f6947]
00dfc222  488d3d97e21300          LEA RDI,[0xf3a4c0]
00dfc229  4889c6                  MOV RSI,RAX
00dfc22c  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00dfc234  b909000000              MOV ECX,0x9
00dfc239  ffd2                    CALL RDX
00dfc23b  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfc243  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00dfc24b  e810f7f1ff              CALL 0x00d1b960
00dfc250  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00dfc258  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00dfc260  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00dfc268  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfc270  e80bd10100              CALL 0x00e19380
00dfc275  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00dfc27e  6690                    NOP
00dfc280  e89b3a61ff              CALL 0x0040fd20
00dfc285  488d0d34e21300          LEA RCX,[0xf3a4c0]
00dfc28c  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00dfc294  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00dfc29c  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00dfc2a4  488d9c2450010000        LEA RBX,[RSP + 0x150]
00dfc2ac  b901000000              MOV ECX,0x1
00dfc2b1  4889cf                  MOV RDI,RCX
00dfc2b4  e88786cdff              CALL 0x00ad4940
00dfc2b9  c68424ef00000000        MOV byte ptr [RSP + 0xef],0x0
00dfc2c1  e83ae50200              CALL 0x00e2a800
00dfc2c6  4881c468010000          ADD RSP,0x168
00dfc2cd  5d                      POP RBP
00dfc2ce  c3                      RET
00dfc2dd  0f1f00                  NOP dword ptr [RAX]
00dfc2e0  e85b5a67ff              CALL 0x00471d40
00dfc2e5  e9f6f8ffff              JMP 0x00dfbbe0
