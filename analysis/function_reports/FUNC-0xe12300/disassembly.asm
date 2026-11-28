// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEvaluate
// function_id: FUNC-0xe12300
// entry: 0xe12300  body_end(excl): 0xe13aa9
// instructions: 1044

00e12300  4c8da42420fbffff        LEA R12,[RSP + -0x4e0]
00e12308  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1230c  0f865e170000            JBE 0x00e13a70
00e12312  55                      PUSH RBP
00e12313  4889e5                  MOV RBP,RSP
00e12316  4881ec58050000          SUB RSP,0x558
00e1231d  48899c2440060000        MOV qword ptr [RSP + 0x640],RBX
00e12325  48898c2448060000        MOV qword ptr [RSP + 0x648],RCX
00e1232d  4889842438060000        MOV qword ptr [RSP + 0x638],RAX
00e12335  4889e7                  MOV RDI,RSP
00e12338  488db42468050000        LEA RSI,[RSP + 0x568]
00e12340  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e12345  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1234a  e83b2366ff              CALL 0x0047468a
00e1234f  488b6d00                MOV RBP,qword ptr [RBP]
00e12353  e8a82c0000              CALL 0x00e15000
00e12358  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e12360  4885ff                  TEST RDI,RDI
00e12363  0f855f010000            JNZ 0x00e124c8
00e12369  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e12371  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e12379  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e12381  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e12389  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e1238c  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12394  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e1239c  0f1f4000                NOP dword ptr [RAX]
00e123a0  e89b30feff              CALL 0x00df5440
00e123a5  84c0                    TEST AL,AL
00e123a7  0f84fe050000            JZ 0x00e129ab
00e123ad  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e123b6  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e123bf  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e123c8  488dbc2448040000        LEA RDI,[RSP + 0x448]
00e123d0  488d7fd0                LEA RDI,[RDI + -0x30]
00e123d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e123dd  0f1f00                  NOP dword ptr [RAX]
00e123e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e123e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e123ea  e85c1f66ff              CALL 0x0047434b
00e123ef  488b6d00                MOV RBP,qword ptr [RBP]
00e123f3  488d842448040000        LEA RAX,[RSP + 0x448]
00e123fb  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e12403  e8f88164ff              CALL 0x0045a600
00e12408  8984244c020000          MOV dword ptr [RSP + 0x24c],EAX
00e1240f  488d054a9e1700          LEA RAX,[0xf8c260]
00e12416  488d9c2440020000        LEA RBX,[RSP + 0x240]
00e1241e  488d0d2a812d00          LEA RCX,[0x10ea54f]
00e12425  bf04000000              MOV EDI,0x4
00e1242a  e8315a60ff              CALL 0x00417e60
00e1242f  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e12437  833da271480100          CMP dword ptr [0x022995e0],0x0
00e1243e  6690                    NOP
00e12440  740b                    JZ 0x00e1244d
00e12442  488b10                  MOV RDX,qword ptr [RAX]
00e12445  e8561866ff              CALL 0x00473ca0
00e1244a  498913                  MOV qword ptr [R11],RDX
00e1244d  488d15ff802d00          LEA RDX,[0x10ea553]
00e12454  488910                  MOV qword ptr [RAX],RDX
00e12457  488d05029e1700          LEA RAX,[0xf8c260]
00e1245e  488d9c2440020000        LEA RBX,[RSP + 0x240]
00e12466  488d0ddf742d00          LEA RCX,[0x10e994c]
00e1246d  bf03000000              MOV EDI,0x3
00e12472  e8e95960ff              CALL 0x00417e60
00e12477  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e1247f  833d5a71480100          CMP dword ptr [0x022995e0],0x0
00e12486  740b                    JZ 0x00e12493
00e12488  488b10                  MOV RDX,qword ptr [RAX]
00e1248b  e8101866ff              CALL 0x00473ca0
00e12490  498913                  MOV qword ptr [R11],RDX
00e12493  488d1578002e00          LEA RDX,[0x10f2512]
00e1249a  488910                  MOV qword ptr [RAX],RDX
00e1249d  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00e124a5  4c8b8c2480050000        MOV R9,qword ptr [RSP + 0x580]
00e124ad  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e124b5  31c0                    XOR EAX,EAX
00e124b7  31c9                    XOR ECX,ECX
00e124b9  488d9c24e8000000        LEA RBX,[RSP + 0xe8]
00e124c1  31f6                    XOR ESI,ESI
00e124c3  e9f8010000              JMP 0x00e126c0
00e124c8  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e124d0  4889bc2460010000        MOV qword ptr [RSP + 0x160],RDI
00e124d8  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00e124e0  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e124e8  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e124f0  e8cb4ff0ff              CALL 0x00d174c0
00e124f5  84c0                    TEST AL,AL
00e124f7  0f854a010000            JNZ 0x00e12647
00e124fd  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12505  bb0a000000              MOV EBX,0xa
00e1250a  e851ac67ff              CALL 0x0048d160
00e1250f  e80cd85fff              CALL 0x0040fd20
00e12514  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1251c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12523  488d1dceda2d00          LEA RBX,[0x10efff8]
00e1252a  488d3d8f7f1200          LEA RDI,[0xf3a4c0]
00e12531  4889c6                  MOV RSI,RAX
00e12534  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e1253c  b906000000              MOV ECX,0x6
00e12541  ffd2                    CALL RDX
00e12543  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1254b  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12552  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e1255a  488d1d88442e00          LEA RBX,[0x10f69e9]
00e12561  488d3dd8801200          LEA RDI,[0xf3a640]
00e12568  488d35d9ebcd00          LEA RSI,[0x1af1148]
00e1256f  b909000000              MOV ECX,0x9
00e12574  ffd2                    CALL RDX
00e12576  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e1257e  6690                    NOP
00e12580  e85b6a0000              CALL 0x00e18fe0
00e12585  4889d9                  MOV RCX,RBX
00e12588  4889c3                  MOV RBX,RAX
00e1258b  31c0                    XOR EAX,EAX
00e1258d  e86e7264ff              CALL 0x00459800
00e12592  e889d75fff              CALL 0x0040fd20
00e12597  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1259f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e125a6  488d1d9a432e00          LEA RBX,[0x10f6947]
00e125ad  488d3d0c7f1200          LEA RDI,[0xf3a4c0]
00e125b4  4889c6                  MOV RSI,RAX
00e125b7  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e125bf  b909000000              MOV ECX,0x9
00e125c4  ffd2                    CALL RDX
00e125c6  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e125ce  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e125d6  e88593f0ff              CALL 0x00d1b960
00e125db  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e125e3  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e125eb  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e125f3  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e125fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e12600  e87b6d0000              CALL 0x00e19380
00e12605  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e1260e  e80dd75fff              CALL 0x0040fd20
00e12613  488d0da67e1200          LEA RCX,[0xf3a4c0]
00e1261a  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e12622  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e1262a  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e12632  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e1263a  b901000000              MOV ECX,0x1
00e1263f  4889cf                  MOV RDI,RCX
00e12642  e8f922ccff              CALL 0x00ad4940
00e12647  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e1264f  e88c690000              CALL 0x00e18fe0
00e12654  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00e1265c  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e12664  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e1266c  4881c458050000          ADD RSP,0x558
00e12673  5d                      POP RBP
00e12674  c3                      RET
00e12675  488db424d8030000        LEA RSI,[RSP + 0x3d8]
00e1267d  0f1f00                  NOP dword ptr [RAX]
00e12680  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e12685  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1268a  e84f2066ff              CALL 0x004746de
00e1268f  488b6d00                MOV RBP,qword ptr [RBP]
00e12693  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00e1269b  4883c220                ADD RDX,0x20
00e1269f  4c8b942488010000        MOV R10,qword ptr [RSP + 0x188]
00e126a7  49ffc2                  INC R10
00e126aa  4c8b8c2490010000        MOV R9,qword ptr [RSP + 0x190]
00e126b2  4889de                  MOV RSI,RBX
00e126b5  4889c3                  MOV RBX,RAX
00e126b8  4c89d0                  MOV RAX,R10
00e126bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e126c0  4c39c8                  CMP RAX,R9
00e126c3  0f8d84010000            JGE 0x00e1284d
00e126c9  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e126d1  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e126d9  4889b42418010000        MOV qword ptr [RSP + 0x118],RSI
00e126e1  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e126e9  48899424f8010000        MOV qword ptr [RSP + 0x1f8],RDX
00e126f1  488b0a                  MOV RCX,qword ptr [RDX]
00e126f4  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e126f8  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e126fc  4c898424f0010000        MOV qword ptr [RSP + 0x1f0],R8
00e12704  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e12708  4c898c2480010000        MOV qword ptr [RSP + 0x180],R9
00e12710  488dbc24d8030000        LEA RDI,[RSP + 0x3d8]
00e12718  488d7ff0                LEA RDI,[RDI + -0x10]
00e1271c  0f1f4000                NOP dword ptr [RAX]
00e12720  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e12725  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1272a  e8571c66ff              CALL 0x00474386
00e1272f  488b6d00                MOV RBP,qword ptr [RBP]
00e12733  488d05269b1700          LEA RAX,[0xf8c260]
00e1273a  488d9c2440020000        LEA RBX,[RSP + 0x240]
00e12742  4889f7                  MOV RDI,RSI
00e12745  e8764f60ff              CALL 0x004176c0
00e1274a  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e12752  48ffc2                  INC RDX
00e12755  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e1275d  488b30                  MOV RSI,qword ptr [RAX]
00e12760  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e12764  4889b424d8030000        MOV qword ptr [RSP + 0x3d8],RSI
00e1276c  4c898424e0030000        MOV qword ptr [RSP + 0x3e0],R8
00e12774  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00e1277c  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e12784  e897d55fff              CALL 0x0040fd20
00e12789  488d15307d1200          LEA RDX,[0xf3a4c0]
00e12790  48899424e8030000        MOV qword ptr [RSP + 0x3e8],RDX
00e12798  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e127a0  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e127a8  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e127b0  4839d9                  CMP RCX,RBX
00e127b3  720a                    JC 0x00e127bf
00e127b5  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e127bd  eb19                    JMP 0x00e127d8
00e127bf  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e127c7  bf01000000              MOV EDI,0x1
00e127cc  488d354d592500          LEA RSI,[0x1068120]
00e127d3  e8082f64ff              CALL 0x004556e0
00e127d8  486bd370                IMUL RDX,RBX,0x70
00e127dc  488d3c02                LEA RDI,[RDX + RAX*0x1]
00e127e0  488d7f90                LEA RDI,[RDI + -0x70]
00e127e4  833df56d480100          CMP dword ptr [0x022995e0],0x0
00e127eb  0f8484feffff            JZ 0x00e12675
00e127f1  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e127f9  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00e12801  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e12809  4889bc24e0010000        MOV qword ptr [RSP + 0x1e0],RDI
00e12811  488d0508592500          LEA RAX,[0x1068120]
00e12818  4889fb                  MOV RBX,RDI
00e1281b  488d8c24d8030000        LEA RCX,[RSP + 0x3d8]
00e12823  e8f86260ff              CALL 0x00418b20
00e12828  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e12830  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e12838  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e12840  488bbc24e0010000        MOV RDI,qword ptr [RSP + 0x1e0]
00e12848  e928feffff              JMP 0x00e12675
00e1284d  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e12855  4889df                  MOV RDI,RBX
00e12858  4989c8                  MOV R8,RCX
00e1285b  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12863  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e1286b  e870d70000              CALL 0x00e1ffe0
00e12870  4885f6                  TEST RSI,RSI
00e12873  0f850e070000            JNZ 0x00e12f87
00e12879  0f1f8000000000          NOP dword ptr [RAX]
00e12880  4883fb06                CMP RBX,0x6
00e12884  0f85cb000000            JNZ 0x00e12955
00e1288a  813872656a65            CMP dword ptr [RAX],0x656a6572
00e12890  0f85bf000000            JNZ 0x00e12955
00e12896  668178046374            CMP word ptr [RAX + 0x4],0x7463
00e1289c  0f1f4000                NOP dword ptr [RAX]
00e128a0  0f85af000000            JNZ 0x00e12955
00e128a6  440f11bc2420030000      MOVUPS xmmword ptr [RSP + 0x320],XMM15
00e128af  488dbc2428030000        LEA RDI,[RSP + 0x328]
00e128b7  488d7fd0                LEA RDI,[RDI + -0x30]
00e128bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e128c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e128c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e128ca  e8c11a66ff              CALL 0x00474390
00e128cf  488b6d00                MOV RBP,qword ptr [RBP]
00e128d3  488d0dac803200          LEA RCX,[0x113a986]
00e128da  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e128e2  48c78424380300008d000000  MOV qword ptr [RSP + 0x338],0x8d
00e128ee  488d0d2d142e00          LEA RCX,[0x10f3d22]
00e128f5  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e128fd  48c784246003000007000000  MOV qword ptr [RSP + 0x360],0x7
00e12909  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e12911  48c784247003000007000000  MOV qword ptr [RSP + 0x370],0x7
00e1291d  488d051c382400          LEA RAX,[0x1056140]
00e12924  488d9c2420030000        LEA RBX,[RSP + 0x320]
00e1292c  e88fd15fff              CALL 0x0040fac0
00e12931  4889c3                  MOV RBX,RAX
00e12934  488d0505382400          LEA RAX,[0x1056140]
00e1293b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e12940  e81bf370ff              CALL 0x00521c60
00e12945  31ff                    XOR EDI,EDI
00e12947  31f6                    XOR ESI,ESI
00e12949  4531c0                  XOR R8D,R8D
00e1294c  4881c458050000          ADD RSP,0x558
00e12953  5d                      POP RBP
00e12954  c3                      RET
00e12955  4883fb0a                CMP RBX,0xa
00e12959  7550                    JNZ 0x00e129ab
00e1295b  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00e12965  483910                  CMP qword ptr [RAX],RDX
00e12968  7541                    JNZ 0x00e129ab
00e1296a  66817808656c            CMP word ptr [RAX + 0x8],0x6c65
00e12970  7539                    JNZ 0x00e129ab
00e12972  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e1297a  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12982  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e1298a  488d3d83003000          LEA RDI,[0x1112a14]
00e12991  be1f000000              MOV ESI,0x1f
00e12996  e8c5360000              CALL 0x00e16060
00e1299b  4889842468050000        MOV qword ptr [RSP + 0x568],RAX
00e129a3  48899c2470050000        MOV qword ptr [RSP + 0x570],RBX
00e129ab  4883bc247005000003      CMP qword ptr [RSP + 0x570],0x3
00e129b4  7d04                    JGE 0x00e129ba
00e129b6  31c0                    XOR EAX,EAX
00e129b8  eb19                    JMP 0x00e129d3
00e129ba  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00e129c2  488d1d7a6f2d00          LEA RBX,[0x10e9943]
00e129c9  b903000000              MOV ECX,0x3
00e129ce  e8ad4d5fff              CALL 0x00407780
00e129d3  84c0                    TEST AL,AL
00e129d5  0f856c020000            JNZ 0x00e12c47
00e129db  4883bc247005000006      CMP qword ptr [RSP + 0x570],0x6
00e129e4  7c25                    JL 0x00e12a0b
00e129e6  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00e129ee  488d1d11fb2d00          LEA RBX,[0x10f2506]
00e129f5  b906000000              MOV ECX,0x6
00e129fa  e8814d5fff              CALL 0x00407780
00e129ff  90                      NOP
00e12a00  84c0                    TEST AL,AL
00e12a02  7407                    JZ 0x00e12a0b
00e12a04  ba01000000              MOV EDX,0x1
00e12a09  eb27                    JMP 0x00e12a32
00e12a0b  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00e12a13  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00e12a1b  488d0deafa2d00          LEA RCX,[0x10f250c]
00e12a22  bf06000000              MOV EDI,0x6
00e12a27  e8d42770ff              CALL 0x00515200
00e12a2c  4885c0                  TEST RAX,RAX
00e12a2f  0f9dc2                  SETGE DL
00e12a32  84d2                    TEST DL,DL
00e12a34  750f                    JNZ 0x00e12a45
00e12a36  31c9                    XOR ECX,ECX
00e12a38  31db                    XOR EBX,EBX
00e12a3a  31c0                    XOR EAX,EAX
00e12a3c  0f1f4000                NOP dword ptr [RAX]
00e12a40  e95a020000              JMP 0x00e12c9f
00e12a45  488b942438060000        MOV RDX,qword ptr [RSP + 0x638]
00e12a4d  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00e12a51  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e12a55  4d8b5b28                MOV R11,qword ptr [R11 + 0x28]
00e12a59  488bbc2468050000        MOV RDI,qword ptr [RSP + 0x568]
00e12a61  488bb42470050000        MOV RSI,qword ptr [RSP + 0x570]
00e12a69  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12a71  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e12a79  4c8b8424a8010000        MOV R8,qword ptr [RSP + 0x1a8]
00e12a81  4c8b8c2408010000        MOV R9,qword ptr [RSP + 0x108]
00e12a89  4c8b942410010000        MOV R10,qword ptr [RSP + 0x110]
00e12a91  41ffd3                  CALL R11
00e12a94  4885ff                  TEST RDI,RDI
00e12a97  0f8402020000            JZ 0x00e12c9f
00e12a9d  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e12aa5  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00e12aad  4889bc2460010000        MOV qword ptr [RSP + 0x160],RDI
00e12ab5  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12abd  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e12ac5  e8f649f0ff              CALL 0x00d174c0
00e12aca  84c0                    TEST AL,AL
00e12acc  0f8547010000            JNZ 0x00e12c19
00e12ad2  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12ada  bb0a000000              MOV EBX,0xa
00e12adf  90                      NOP
00e12ae0  e87ba667ff              CALL 0x0048d160
00e12ae5  e836d25fff              CALL 0x0040fd20
00e12aea  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12af2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12af9  488d1df8d42d00          LEA RBX,[0x10efff8]
00e12b00  488d3db9791200          LEA RDI,[0xf3a4c0]
00e12b07  4889c6                  MOV RSI,RAX
00e12b0a  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12b12  b906000000              MOV ECX,0x6
00e12b17  ffd2                    CALL RDX
00e12b19  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12b21  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12b28  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12b30  488d1db23e2e00          LEA RBX,[0x10f69e9]
00e12b37  488d3d027b1200          LEA RDI,[0xf3a640]
00e12b3e  488d3503e6cd00          LEA RSI,[0x1af1148]
00e12b45  b909000000              MOV ECX,0x9
00e12b4a  ffd2                    CALL RDX
00e12b4c  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12b54  e887640000              CALL 0x00e18fe0
00e12b59  4889d9                  MOV RCX,RBX
00e12b5c  4889c3                  MOV RBX,RAX
00e12b5f  31c0                    XOR EAX,EAX
00e12b61  e89a6c64ff              CALL 0x00459800
00e12b66  e8b5d15fff              CALL 0x0040fd20
00e12b6b  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12b73  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12b7a  488d1dc63d2e00          LEA RBX,[0x10f6947]
00e12b81  488d3d38791200          LEA RDI,[0xf3a4c0]
00e12b88  4889c6                  MOV RSI,RAX
00e12b8b  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12b93  b909000000              MOV ECX,0x9
00e12b98  ffd2                    CALL RDX
00e12b9a  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12ba2  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e12baa  e8b18df0ff              CALL 0x00d1b960
00e12baf  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e12bb7  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12bbf  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e12bc7  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e12bcf  e8ac670000              CALL 0x00e19380
00e12bd4  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e12bdd  0f1f00                  NOP dword ptr [RAX]
00e12be0  e83bd15fff              CALL 0x0040fd20
00e12be5  488d0dd4781200          LEA RCX,[0xf3a4c0]
00e12bec  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e12bf4  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e12bfc  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e12c04  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e12c0c  b901000000              MOV ECX,0x1
00e12c11  4889cf                  MOV RDI,RCX
00e12c14  e8271dccff              CALL 0x00ad4940
00e12c19  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12c21  e8ba630000              CALL 0x00e18fe0
00e12c26  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00e12c2e  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e12c36  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e12c3e  4881c458050000          ADD RSP,0x558
00e12c45  5d                      POP RBP
00e12c46  c3                      RET
00e12c47  488b942438060000        MOV RDX,qword ptr [RSP + 0x638]
00e12c4f  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00e12c53  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e12c57  4d8b5b38                MOV R11,qword ptr [R11 + 0x38]
00e12c5b  488bbc2468050000        MOV RDI,qword ptr [RSP + 0x568]
00e12c63  488bb42470050000        MOV RSI,qword ptr [RSP + 0x570]
00e12c6b  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12c73  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e12c7b  4c8b8424a8010000        MOV R8,qword ptr [RSP + 0x1a8]
00e12c83  4c8b8c2408010000        MOV R9,qword ptr [RSP + 0x108]
00e12c8b  4c8b942410010000        MOV R10,qword ptr [RSP + 0x110]
00e12c93  41ffd3                  CALL R11
00e12c96  4885ff                  TEST RDI,RDI
00e12c99  0f8538010000            JNZ 0x00e12dd7
00e12c9f  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e12ca7  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e12caf  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e12cb7  488d05a2bb2600          LEA RAX,[0x107e860]
00e12cbe  6690                    NOP
00e12cc0  e8bbf65fff              CALL 0x00412380
00e12cc5  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e12ccd  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e12cd5  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e12cdd  488d3d3c291000          LEA RDI,[0xf15620]
00e12ce4  4889c6                  MOV RSI,RAX
00e12ce7  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e12cef  e80c8770ff              CALL 0x0051b400
00e12cf4  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e12cfc  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e12d01  743f                    JZ 0x00e12d42
00e12d03  488b11                  MOV RDX,qword ptr [RCX]
00e12d06  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e12d0a  4c8d05af771200          LEA R8,[0xf3a4c0]
00e12d11  4c39c0                  CMP RAX,R8
00e12d14  7407                    JZ 0x00e12d1d
00e12d16  b801000000              MOV EAX,0x1
00e12d1b  eb2e                    JMP 0x00e12d4b
00e12d1d  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e12d21  488d0d68e7cd00          LEA RCX,[0x1af1490]
00e12d28  e8935b5fff              CALL 0x004088c0
00e12d2d  83f001                  XOR EAX,0x1
00e12d30  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e12d38  4c8d0581771200          LEA R8,[0xf3a4c0]
00e12d3f  90                      NOP
00e12d40  eb09                    JMP 0x00e12d4b
00e12d42  4c8d0577771200          LEA R8,[0xf3a4c0]
00e12d49  31c0                    XOR EAX,EAX
00e12d4b  84c0                    TEST AL,AL
00e12d4d  747f                    JZ 0x00e12dce
00e12d4f  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e12d54  0f860b0d0000            JBE 0x00e13a65
00e12d5a  488b11                  MOV RDX,qword ptr [RCX]
00e12d5d  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e12d61  4d85c9                  TEST R9,R9
00e12d64  745f                    JZ 0x00e12dc5
00e12d66  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e12d6a  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e12d6e  4181fab8cd7807          CMP R10D,0x778cdb8
00e12d75  7438                    JZ 0x00e12daf
00e12d77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e12d80  4181fa76de990d          CMP R10D,0xd99de76
00e12d87  753c                    JNZ 0x00e12dc5
00e12d89  4c8d1550721100          LEA R10,[0xf29fe0]
00e12d90  4d39d1                  CMP R9,R10
00e12d93  7530                    JNZ 0x00e12dc5
00e12d95  4c8b0a                  MOV R9,qword ptr [RDX]
00e12d98  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e12d9c  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e12da4  31c0                    XOR EAX,EAX
00e12da6  31c9                    XOR ECX,ECX
00e12da8  31db                    XOR EBX,EBX
00e12daa  e9c10a0000              JMP 0x00e13870
00e12daf  4d39c1                  CMP R9,R8
00e12db2  7511                    JNZ 0x00e12dc5
00e12db4  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e12db8  488b12                  MOV RDX,qword ptr [RDX]
00e12dbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e12dc0  e9990a0000              JMP 0x00e1385e
00e12dc5  31c9                    XOR ECX,ECX
00e12dc7  31d2                    XOR EDX,EDX
00e12dc9  e9900a0000              JMP 0x00e1385e
00e12dce  31c0                    XOR EAX,EAX
00e12dd0  31c9                    XOR ECX,ECX
00e12dd2  e95e030000              JMP 0x00e13135
00e12dd7  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e12ddf  4889bc2460010000        MOV qword ptr [RSP + 0x160],RDI
00e12de7  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00e12def  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12df7  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e12dff  90                      NOP
00e12e00  e8bb46f0ff              CALL 0x00d174c0
00e12e05  84c0                    TEST AL,AL
00e12e07  0f854c010000            JNZ 0x00e12f59
00e12e0d  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12e15  bb0a000000              MOV EBX,0xa
00e12e1a  e841a367ff              CALL 0x0048d160
00e12e1f  90                      NOP
00e12e20  e8fbce5fff              CALL 0x0040fd20
00e12e25  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12e2d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12e34  488d1dbdd12d00          LEA RBX,[0x10efff8]
00e12e3b  488d3d7e761200          LEA RDI,[0xf3a4c0]
00e12e42  4889c6                  MOV RSI,RAX
00e12e45  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12e4d  b906000000              MOV ECX,0x6
00e12e52  ffd2                    CALL RDX
00e12e54  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12e5c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12e63  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12e6b  488d1d773b2e00          LEA RBX,[0x10f69e9]
00e12e72  488d3dc7771200          LEA RDI,[0xf3a640]
00e12e79  488d35c8e2cd00          LEA RSI,[0x1af1148]
00e12e80  b909000000              MOV ECX,0x9
00e12e85  ffd2                    CALL RDX
00e12e87  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12e8f  e84c610000              CALL 0x00e18fe0
00e12e94  4889d9                  MOV RCX,RBX
00e12e97  4889c3                  MOV RBX,RAX
00e12e9a  31c0                    XOR EAX,EAX
00e12e9c  0f1f4000                NOP dword ptr [RAX]
00e12ea0  e85b6964ff              CALL 0x00459800
00e12ea5  e876ce5fff              CALL 0x0040fd20
00e12eaa  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12eb2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12eb9  488d1d873a2e00          LEA RBX,[0x10f6947]
00e12ec0  488d3df9751200          LEA RDI,[0xf3a4c0]
00e12ec7  4889c6                  MOV RSI,RAX
00e12eca  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12ed2  b909000000              MOV ECX,0x9
00e12ed7  ffd2                    CALL RDX
00e12ed9  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12ee1  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e12ee9  e8728af0ff              CALL 0x00d1b960
00e12eee  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e12ef6  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e12efe  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e12f06  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e12f0e  e86d640000              CALL 0x00e19380
00e12f13  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e12f1c  0f1f4000                NOP dword ptr [RAX]
00e12f20  e8fbcd5fff              CALL 0x0040fd20
00e12f25  488d0d94751200          LEA RCX,[0xf3a4c0]
00e12f2c  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e12f34  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e12f3c  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e12f44  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e12f4c  b901000000              MOV ECX,0x1
00e12f51  4889cf                  MOV RDI,RCX
00e12f54  e8e719ccff              CALL 0x00ad4940
00e12f59  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e12f61  e87a600000              CALL 0x00e18fe0
00e12f66  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00e12f6e  488bb424d8010000        MOV RSI,qword ptr [RSP + 0x1d8]
00e12f76  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e12f7e  4881c458050000          ADD RSP,0x558
00e12f85  5d                      POP RBP
00e12f86  c3                      RET
00e12f87  4c898c2440010000        MOV qword ptr [RSP + 0x140],R9
00e12f8f  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00e12f97  4c898424d0010000        MOV qword ptr [RSP + 0x1d0],R8
00e12f9f  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e12fa7  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e12faf  e80c45f0ff              CALL 0x00d174c0
00e12fb4  84c0                    TEST AL,AL
00e12fb6  0f854b010000            JNZ 0x00e13107
00e12fbc  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e12fc4  bb0a000000              MOV EBX,0xa
00e12fc9  e892a167ff              CALL 0x0048d160
00e12fce  e84dcd5fff              CALL 0x0040fd20
00e12fd3  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e12fdb  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e12fe2  488d1d0fd02d00          LEA RBX,[0x10efff8]
00e12fe9  488d3dd0741200          LEA RDI,[0xf3a4c0]
00e12ff0  4889c6                  MOV RSI,RAX
00e12ff3  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e12ffb  b906000000              MOV ECX,0x6
00e13000  ffd2                    CALL RDX
00e13002  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1300a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13011  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e13019  488d1dc9392e00          LEA RBX,[0x10f69e9]
00e13020  488d3d19761200          LEA RDI,[0xf3a640]
00e13027  488d351ae1cd00          LEA RSI,[0x1af1148]
00e1302e  b909000000              MOV ECX,0x9
00e13033  ffd2                    CALL RDX
00e13035  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e1303d  0f1f00                  NOP dword ptr [RAX]
00e13040  e89b5f0000              CALL 0x00e18fe0
00e13045  4889d9                  MOV RCX,RBX
00e13048  4889c3                  MOV RBX,RAX
00e1304b  31c0                    XOR EAX,EAX
00e1304d  e8ae6764ff              CALL 0x00459800
00e13052  e8c9cc5fff              CALL 0x0040fd20
00e13057  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1305f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13066  488d1dda382e00          LEA RBX,[0x10f6947]
00e1306d  488d3d4c741200          LEA RDI,[0xf3a4c0]
00e13074  4889c6                  MOV RSI,RAX
00e13077  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e1307f  b909000000              MOV ECX,0x9
00e13084  ffd2                    CALL RDX
00e13086  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e1308e  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e13096  e8c588f0ff              CALL 0x00d1b960
00e1309b  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e130a3  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e130ab  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e130b3  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e130bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e130c0  e8bb620000              CALL 0x00e19380
00e130c5  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e130ce  e84dcc5fff              CALL 0x0040fd20
00e130d3  488d0de6731200          LEA RCX,[0xf3a4c0]
00e130da  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e130e2  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e130ea  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e130f2  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e130fa  b901000000              MOV ECX,0x1
00e130ff  4889cf                  MOV RDI,RCX
00e13102  e83918ccff              CALL 0x00ad4940
00e13107  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e1310f  e8cc5e0000              CALL 0x00e18fe0
00e13114  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00e1311c  488bb424d0010000        MOV RSI,qword ptr [RSP + 0x1d0]
00e13124  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00e1312c  4881c458050000          ADD RSP,0x558
00e13133  5d                      POP RBP
00e13134  c3                      RET
00e13135  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e1313d  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e13145  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e1314d  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e13155  e86643f0ff              CALL 0x00d174c0
00e1315a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e13160  84c0                    TEST AL,AL
00e13162  0f85c1000000            JNZ 0x00e13229
00e13168  31c0                    XOR EAX,EAX
00e1316a  bb0a000000              MOV EBX,0xa
00e1316f  e8ec9f67ff              CALL 0x0048d160
00e13174  e8a7cb5fff              CALL 0x0040fd20
00e13179  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e13181  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13188  488d1d69ce2d00          LEA RBX,[0x10efff8]
00e1318f  488d3d2a731200          LEA RDI,[0xf3a4c0]
00e13196  4889c6                  MOV RSI,RAX
00e13199  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e131a1  b906000000              MOV ECX,0x6
00e131a6  ffd2                    CALL RDX
00e131a8  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e131b0  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e131b8  e863cb5fff              CALL 0x0040fd20
00e131bd  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e131c5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e131cc  488d1dfebc2d00          LEA RBX,[0x10eeed1]
00e131d3  488d3de6721200          LEA RDI,[0xf3a4c0]
00e131da  4889c6                  MOV RSI,RAX
00e131dd  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e131e5  b905000000              MOV ECX,0x5
00e131ea  ffd2                    CALL RDX
00e131ec  488bbc2468050000        MOV RDI,qword ptr [RSP + 0x568]
00e131f4  488bb42470050000        MOV RSI,qword ptr [RSP + 0x570]
00e131fc  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e13204  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e1320c  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e13214  4c8b8424b8010000        MOV R8,qword ptr [RSP + 0x1b8]
00e1321c  4c8b8c2428010000        MOV R9,qword ptr [RSP + 0x128]
00e13224  e857220100              CALL 0x00e25480
00e13229  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e13231  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e13234  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e1323c  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e13244  e8f721feff              CALL 0x00df5440
00e13249  84c0                    TEST AL,AL
00e1324b  7449                    JZ 0x00e13296
00e1324d  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e13255  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e1325d  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e13265  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00e1326d  488bb424f8000000        MOV RSI,qword ptr [RSP + 0xf8]
00e13275  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00e1327d  0f1f00                  NOP dword ptr [RAX]
00e13280  e8fb030100              CALL 0x00e23680
00e13285  4d85c0                  TEST R8,R8
00e13288  0f851f040000            JNZ 0x00e136ad
00e1328e  84c0                    TEST AL,AL
00e13290  0f851f020000            JNZ 0x00e134b5
00e13296  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e1329e  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e132a6  e81542f0ff              CALL 0x00d174c0
00e132ab  84c0                    TEST AL,AL
00e132ad  0f85c0000000            JNZ 0x00e13373
00e132b3  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e132bb  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e132c3  e858ca5fff              CALL 0x0040fd20
00e132c8  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e132d0  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e132d7  488d1d69362e00          LEA RBX,[0x10f6947]
00e132de  488d3ddb711200          LEA RDI,[0xf3a4c0]
00e132e5  4889c6                  MOV RSI,RAX
00e132e8  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e132f0  b909000000              MOV ECX,0x9
00e132f5  ffd2                    CALL RDX
00e132f7  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e132ff  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e13307  e85486f0ff              CALL 0x00d1b960
00e1330c  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e13314  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e1331c  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e13324  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e1332c  e84f600000              CALL 0x00e19380
00e13331  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e1333a  e8e1c95fff              CALL 0x0040fd20
00e1333f  488d0d7a711200          LEA RCX,[0xf3a4c0]
00e13346  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e1334e  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e13356  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e1335e  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e13366  bf01000000              MOV EDI,0x1
00e1336b  4889f9                  MOV RCX,RDI
00e1336e  e8cd15ccff              CALL 0x00ad4940
00e13373  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e1337b  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e13383  e8d885f0ff              CALL 0x00d1b960
00e13388  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e13390  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e13399  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e133a2  488d0d17711200          LEA RCX,[0xf3a4c0]
00e133a9  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e133b1  488d15880ace00          LEA RDX,[0x1af3e40]
00e133b8  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e133c0  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e133c8  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e133d0  e84bc95fff              CALL 0x0040fd20
00e133d5  488d0de4701200          LEA RCX,[0xf3a4c0]
00e133dc  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e133e4  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e133ec  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e133f4  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e133fc  b902000000              MOV ECX,0x2
00e13401  4889cf                  MOV RDI,RCX
00e13404  e83715ccff              CALL 0x00ad4940
00e13409  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e13412  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e1341a  488d7fd0                LEA RDI,[RDI + -0x30]
00e1341e  6690                    NOP
00e13420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1342a  e8610f66ff              CALL 0x00474390
00e1342f  488b6d00                MOV RBP,qword ptr [RBP]
00e13433  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e1343b  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e13443  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e1344b  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e13453  488d0dc8082e00          LEA RCX,[0x10f3d22]
00e1345a  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e13462  48c78424b002000007000000  MOV qword ptr [RSP + 0x2b0],0x7
00e1346e  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e13476  48c78424c002000007000000  MOV qword ptr [RSP + 0x2c0],0x7
00e13482  488d05b72c2400          LEA RAX,[0x1056140]
00e13489  488d9c2470020000        LEA RBX,[RSP + 0x270]
00e13491  e82ac65fff              CALL 0x0040fac0
00e13496  4889c3                  MOV RBX,RAX
00e13499  488d05a02c2400          LEA RAX,[0x1056140]
00e134a0  e8bbe770ff              CALL 0x00521c60
00e134a5  31ff                    XOR EDI,EDI
00e134a7  31f6                    XOR ESI,ESI
00e134a9  4531c0                  XOR R8D,R8D
00e134ac  4881c458050000          ADD RSP,0x558
00e134b3  5d                      POP RBP
00e134b4  c3                      RET
00e134b5  440f11bc24c8020000      MOVUPS xmmword ptr [RSP + 0x2c8],XMM15
00e134be  488dbc24d0020000        LEA RDI,[RSP + 0x2d0]
00e134c6  488d7fd0                LEA RDI,[RDI + -0x30]
00e134ca  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e134cf  488d6c24f0              LEA RBP,[RSP + -0x10]
00e134d4  e8b70e66ff              CALL 0x00474390
00e134d9  488b6d00                MOV RBP,qword ptr [RBP]
00e134dd  488d15a2743200          LEA RDX,[0x113a986]
00e134e4  48899424d8020000        MOV qword ptr [RSP + 0x2d8],RDX
00e134ec  48c78424e00200008d000000  MOV qword ptr [RSP + 0x2e0],0x8d
00e134f8  488d1523082e00          LEA RDX,[0x10f3d22]
00e134ff  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e13507  48c784240803000007000000  MOV qword ptr [RSP + 0x308],0x7
00e13513  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e1351b  48c784241803000007000000  MOV qword ptr [RSP + 0x318],0x7
00e13527  488b942440060000        MOV RDX,qword ptr [RSP + 0x640]
00e1352f  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e13536  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e1353e  488d1d02342e00          LEA RBX,[0x10f6947]
00e13545  b909000000              MOV ECX,0x9
00e1354a  488d3d6f6f1200          LEA RDI,[0xf3a4c0]
00e13551  488d35880ace00          LEA RSI,[0x1af3fe0]
00e13558  41ffd0                  CALL R8
00e1355b  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e13563  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e1356b  e8f083f0ff              CALL 0x00d1b960
00e13570  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e13578  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e13580  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e13588  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e13590  e8eb5d0000              CALL 0x00e19380
00e13595  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e1359e  6690                    NOP
00e135a0  e87bc75fff              CALL 0x0040fd20
00e135a5  488d15146f1200          LEA RDX,[0xf3a4c0]
00e135ac  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e135b4  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e135bc  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e135c4  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e135cc  b901000000              MOV ECX,0x1
00e135d1  4889cf                  MOV RDI,RCX
00e135d4  e86713ccff              CALL 0x00ad4940
00e135d9  488d05602b2400          LEA RAX,[0x1056140]
00e135e0  488d9c24c8020000        LEA RBX,[RSP + 0x2c8]
00e135e8  e8d3c45fff              CALL 0x0040fac0
00e135ed  4889c3                  MOV RBX,RAX
00e135f0  488d05492b2400          LEA RAX,[0x1056140]
00e135f7  e864e670ff              CALL 0x00521c60
00e135fc  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e13604  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e1360c  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e13614  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e1361c  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e13624  e83783f0ff              CALL 0x00d1b960
00e13629  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e13632  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e1363b  488d157e6e1200          LEA RDX,[0xf3a4c0]
00e13642  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e1364a  4c8d05ef07ce00          LEA R8,[0x1af3e40]
00e13651  4c89842428020000        MOV qword ptr [RSP + 0x228],R8
00e13659  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00e13661  488d157809ce00          LEA RDX,[0x1af3fe0]
00e13668  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e13670  488d9c2420020000        LEA RBX,[RSP + 0x220]
00e13678  b902000000              MOV ECX,0x2
00e1367d  4889cf                  MOV RDI,RCX
00e13680  e8bb12ccff              CALL 0x00ad4940
00e13685  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e1368d  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e13695  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e1369d  31ff                    XOR EDI,EDI
00e1369f  31f6                    XOR ESI,ESI
00e136a1  4531c0                  XOR R8D,R8D
00e136a4  4881c458050000          ADD RSP,0x558
00e136ab  5d                      POP RBP
00e136ac  c3                      RET
00e136ad  4c89942438010000        MOV qword ptr [RSP + 0x138],R10
00e136b5  4c898c24c8010000        MOV qword ptr [RSP + 0x1c8],R9
00e136bd  4c89842450010000        MOV qword ptr [RSP + 0x150],R8
00e136c5  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e136cd  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e136d5  e8e63df0ff              CALL 0x00d174c0
00e136da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e136e0  84c0                    TEST AL,AL
00e136e2  0f8548010000            JNZ 0x00e13830
00e136e8  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e136f0  bb0a000000              MOV EBX,0xa
00e136f5  e8669a67ff              CALL 0x0048d160
00e136fa  e821c65fff              CALL 0x0040fd20
00e136ff  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e13707  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e1370e  488d1de3c82d00          LEA RBX,[0x10efff8]
00e13715  488d3da46d1200          LEA RDI,[0xf3a4c0]
00e1371c  4889c6                  MOV RSI,RAX
00e1371f  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e13727  b906000000              MOV ECX,0x6
00e1372c  ffd2                    CALL RDX
00e1372e  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e13736  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e1373d  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e13745  488d1d9d322e00          LEA RBX,[0x10f69e9]
00e1374c  488d3ded6e1200          LEA RDI,[0xf3a640]
00e13753  488d35eed9cd00          LEA RSI,[0x1af1148]
00e1375a  b909000000              MOV ECX,0x9
00e1375f  90                      NOP
00e13760  ffd2                    CALL RDX
00e13762  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e1376a  e871580000              CALL 0x00e18fe0
00e1376f  4889d9                  MOV RCX,RBX
00e13772  4889c3                  MOV RBX,RAX
00e13775  31c0                    XOR EAX,EAX
00e13777  e8846064ff              CALL 0x00459800
00e1377c  0f1f4000                NOP dword ptr [RAX]
00e13780  e89bc55fff              CALL 0x0040fd20
00e13785  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e1378d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13794  488d1dac312e00          LEA RBX,[0x10f6947]
00e1379b  488d3d1e6d1200          LEA RDI,[0xf3a4c0]
00e137a2  4889c6                  MOV RSI,RAX
00e137a5  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e137ad  b909000000              MOV ECX,0x9
00e137b2  ffd2                    CALL RDX
00e137b4  488b842440060000        MOV RAX,qword ptr [RSP + 0x640]
00e137bc  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e137c4  e89781f0ff              CALL 0x00d1b960
00e137c9  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e137d1  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e137d9  488b8c2448060000        MOV RCX,qword ptr [RSP + 0x648]
00e137e1  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e137e9  e8925b0000              CALL 0x00e19380
00e137ee  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e137f7  e824c55fff              CALL 0x0040fd20
00e137fc  488d0dbd6c1200          LEA RCX,[0xf3a4c0]
00e13803  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e1380b  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e13813  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e1381b  488d9c2410020000        LEA RBX,[RSP + 0x210]
00e13823  b901000000              MOV ECX,0x1
00e13828  4889cf                  MOV RDI,RCX
00e1382b  e81011ccff              CALL 0x00ad4940
00e13830  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e13838  e8a3570000              CALL 0x00e18fe0
00e1383d  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e13845  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00e1384d  4c8b842438010000        MOV R8,qword ptr [RSP + 0x138]
00e13855  4881c458050000          ADD RSP,0x558
00e1385c  5d                      POP RBP
00e1385d  c3                      RET
00e1385e  4889c8                  MOV RAX,RCX
00e13861  4889d1                  MOV RCX,RDX
00e13864  e9ccf8ffff              JMP 0x00e13135
00e13869  4983c110                ADD R9,0x10
00e1386d  48ffc0                  INC RAX
00e13870  4839d0                  CMP RAX,RDX
00e13873  0f8d18010000            JGE 0x00e13991
00e13879  4d8b11                  MOV R10,qword ptr [R9]
00e1387c  0f1f4000                NOP dword ptr [RAX]
00e13880  4d85d2                  TEST R10,R10
00e13883  0f84fc000000            JZ 0x00e13985
00e13889  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e13891  4c898c24f8010000        MOV qword ptr [RSP + 0x1f8],R9
00e13899  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1389d  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e138a1  4181fbb8cd7807          CMP R11D,0x778cdb8
00e138a8  7556                    JNZ 0x00e13900
00e138aa  4d39c2                  CMP R10,R8
00e138ad  7541                    JNZ 0x00e138f0
00e138af  498b3c24                MOV RDI,qword ptr [R12]
00e138b3  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e138b8  31c0                    XOR EAX,EAX
00e138ba  e8c15b64ff              CALL 0x00459480
00e138bf  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e138c7  4c8d05f26b1200          LEA R8,[0xf3a4c0]
00e138ce  4c8b8c24f8010000        MOV R9,qword ptr [RSP + 0x1f8]
00e138d6  4c8d1d238f1700          LEA R11,[0xf8c800]
00e138dd  4889d9                  MOV RCX,RBX
00e138e0  4889c3                  MOV RBX,RAX
00e138e3  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e138eb  e979ffffff              JMP 0x00e13869
00e138f0  4c8d1d098f1700          LEA R11,[0xf8c800]
00e138f7  e96dffffff              JMP 0x00e13869
00e13900  4181fba495a138          CMP R11D,0x38a195a4
00e13907  756f                    JNZ 0x00e13978
00e13909  4c8d1df08e1700          LEA R11,[0xf8c800]
00e13910  4d39da                  CMP R10,R11
00e13913  0f8550ffffff            JNZ 0x00e13869
00e13919  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00e13921  48899c24c0010000        MOV qword ptr [RSP + 0x1c0],RBX
00e13929  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e13931  488d7fe0                LEA RDI,[RDI + -0x20]
00e13935  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1393e  6690                    NOP
00e13940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1394a  e83c0a66ff              CALL 0x0047438b
00e1394f  488b6d00                MOV RBP,qword ptr [RBP]
00e13953  4c89d8                  MOV RAX,R11
00e13956  4c89e3                  MOV RBX,R12
00e13959  488d8c2478030000        LEA RCX,[RSP + 0x378]
00e13961  e85a0860ff              CALL 0x004141c0
00e13966  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e1396e  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e13976  eb4e                    JMP 0x00e139c6
00e13978  4c8d1d818e1700          LEA R11,[0xf8c800]
00e1397f  90                      NOP
00e13980  e9e4feffff              JMP 0x00e13869
00e13985  4c8d1d748e1700          LEA R11,[0xf8c800]
00e1398c  e9d8feffff              JMP 0x00e13869
00e13991  4889da                  MOV RDX,RBX
00e13994  e9c5feffff              JMP 0x00e1385e
00e13999  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e139a1  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e139a9  488d842478030000        LEA RAX,[RSP + 0x378]
00e139b1  e8aa0a60ff              CALL 0x00414460
00e139b6  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e139be  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00e139c6  4883bc247803000000      CMP qword ptr [RSP + 0x378],0x0
00e139cf  7461                    JZ 0x00e13a32
00e139d1  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e139d9  4c8b02                  MOV R8,qword ptr [RDX]
00e139dc  0f1f4000                NOP dword ptr [RAX]
00e139e0  4d85c0                  TEST R8,R8
00e139e3  7442                    JZ 0x00e13a27
00e139e5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e139ed  7526                    JNZ 0x00e13a15
00e139ef  4c8d0dca6a1200          LEA R9,[0xf3a4c0]
00e139f6  4d39c8                  CMP R8,R9
00e139f9  7521                    JNZ 0x00e13a1c
00e139fb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e139ff  488b3a                  MOV RDI,qword ptr [RDX]
00e13a02  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e13a06  4889cb                  MOV RBX,RCX
00e13a09  4889c1                  MOV RCX,RAX
00e13a0c  31c0                    XOR EAX,EAX
00e13a0e  e86d5a64ff              CALL 0x00459480
00e13a13  eb84                    JMP 0x00e13999
00e13a15  4c8d0da46a1200          LEA R9,[0xf3a4c0]
00e13a1c  4889c3                  MOV RBX,RAX
00e13a1f  4889c8                  MOV RAX,RCX
00e13a22  e972ffffff              JMP 0x00e13999
00e13a27  4889c3                  MOV RBX,RAX
00e13a2a  4889c8                  MOV RAX,RCX
00e13a2d  e967ffffff              JMP 0x00e13999
00e13a32  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e13a3a  4c8d057f6a1200          LEA R8,[0xf3a4c0]
00e13a41  4c8b8c24f8010000        MOV R9,qword ptr [RSP + 0x1f8]
00e13a49  4c8d1db08d1700          LEA R11,[0xf8c800]
00e13a50  4889cb                  MOV RBX,RCX
00e13a53  4889c1                  MOV RCX,RAX
00e13a56  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e13a5e  6690                    NOP
00e13a60  e904feffff              JMP 0x00e13869
00e13a65  31c0                    XOR EAX,EAX
00e13a67  4889c1                  MOV RCX,RAX
00e13a6a  e8f10566ff              CALL 0x00474060
00e13a70  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e13a78  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e13a80  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e13a88  e853e365ff              CALL 0x00471de0
00e13a8d  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e13a95  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e13a9d  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e13aa5  e956e8ffff              JMP 0x00e12300
