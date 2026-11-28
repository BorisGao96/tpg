// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func1
// function_id: FUNC-0xe11f20
// entry: 0xe11f20  body_end(excl): 0xe122ea
// instructions: 170

00e11f20  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e11f28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e11f2c  0f86af030000            JBE 0x00e122e1
00e11f32  55                      PUSH RBP
00e11f33  4889e5                  MOV RBP,RSP
00e11f36  4881ec18060000          SUB RSP,0x618
00e11f3d  66440fd6bc2410060000    MOVQ qword ptr [RSP + 0x610],XMM15
00e11f47  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e11f4f  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e11f53  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e11f5b  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e11f5f  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e11f67  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e11f6b  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e11f73  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e11f77  4889b42458030000        MOV qword ptr [RSP + 0x358],RSI
00e11f7f  488d7b08                LEA RDI,[RBX + 0x8]
00e11f83  4889bc2428030000        MOV qword ptr [RSP + 0x328],RDI
00e11f8b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e11f8f  4c89842438030000        MOV qword ptr [RSP + 0x338],R8
00e11f97  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00e11f9b  4c898c2450030000        MOV qword ptr [RSP + 0x350],R9
00e11fa3  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e11fa7  4c89942430030000        MOV qword ptr [RSP + 0x330],R10
00e11faf  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e11fb3  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e11fbb  4c8d1d0eeaba00          LEA R11,[0x19c09d0]
00e11fc2  4c899c2410060000        MOV qword ptr [RSP + 0x610],R11
00e11fca  c68424d702000001        MOV byte ptr [RSP + 0x2d7],0x1
00e11fd2  e829636cff              CALL 0x004d8300
00e11fd7  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e11fdf  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e11fe7  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e11fef  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00e11ff8  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e12000  488d7fd0                LEA RDI,[RDI + -0x30]
00e12004  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e12009  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1200e  e8212366ff              CALL 0x00474334
00e12013  488b6d00                MOV RBP,qword ptr [RBP]
00e12017  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e1201f  488b32                  MOV RSI,qword ptr [RDX]
00e12022  48893424                MOV qword ptr [RSP],RSI
00e12026  488d7c2408              LEA RDI,[RSP + 0x8]
00e1202b  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e12033  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1203c  0f1f4000                NOP dword ptr [RAX]
00e12040  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e12045  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1204a  e8cb2566ff              CALL 0x0047461a
00e1204f  488b6d00                MOV RBP,qword ptr [RBP]
00e12053  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00e1205b  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e12063  488d1dae18d000          LEA RBX,[0x1b13918]
00e1206a  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e12072  e829fdfeff              CALL 0x00e01da0
00e12077  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e1207f  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e12087  4889fa                  MOV RDX,RDI
00e1208a  488dbc2468030000        LEA RDI,[RSP + 0x368]
00e12092  4989f0                  MOV R8,RSI
00e12095  488db42460010000        LEA RSI,[RSP + 0x160]
00e1209d  0f1f00                  NOP dword ptr [RAX]
00e120a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e120a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e120aa  e86b2566ff              CALL 0x0047461a
00e120af  488b6d00                MOV RBP,qword ptr [RBP]
00e120b3  488bb42460030000        MOV RSI,qword ptr [RSP + 0x360]
00e120bb  4889b424b8040000        MOV qword ptr [RSP + 0x4b8],RSI
00e120c3  488dbc24c0040000        LEA RDI,[RSP + 0x4c0]
00e120cb  488db42468030000        LEA RSI,[RSP + 0x368]
00e120d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e120dc  0f1f4000                NOP dword ptr [RAX]
00e120e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e120e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e120ea  e82b2566ff              CALL 0x0047461a
00e120ef  488b6d00                MOV RBP,qword ptr [RBP]
00e120f3  833de674480100          CMP dword ptr [0x022995e0],0x0
00e120fa  7471                    JZ 0x00e1216d
00e120fc  4c898424e0020000        MOV qword ptr [RSP + 0x2e0],R8
00e12104  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e1210c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e12114  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e1211c  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e12124  488d05b5382b00          LEA RAX,[0x10c59e0]
00e1212b  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e12133  488d8c24b8040000        LEA RCX,[RSP + 0x4b8]
00e1213b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e12140  e8db6960ff              CALL 0x00418b20
00e12145  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e1214d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e12155  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e1215d  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e12165  4c8b8424e0020000        MOV R8,qword ptr [RSP + 0x2e0]
00e1216d  4c8b8c24b8040000        MOV R9,qword ptr [RSP + 0x4b8]
00e12175  4c8b942448030000        MOV R10,qword ptr [RSP + 0x348]
00e1217d  4d890a                  MOV qword ptr [R10],R9
00e12180  488bbc2428030000        MOV RDI,qword ptr [RSP + 0x328]
00e12188  488db424c0040000        LEA RSI,[RSP + 0x4c0]
00e12190  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e12199  0f1f8000000000          NOP dword ptr [RAX]
00e121a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e121a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e121aa  e86b2466ff              CALL 0x0047461a
00e121af  488b6d00                MOV RBP,qword ptr [RBP]
00e121b3  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e121bb  49895908                MOV qword ptr [R9 + 0x8],RBX
00e121bf  833d1a74480100          CMP dword ptr [0x022995e0],0x0
00e121c6  740f                    JZ 0x00e121d7
00e121c8  e8f31a66ff              CALL 0x00473cc0
00e121cd  498903                  MOV qword ptr [R11],RAX
00e121d0  498b19                  MOV RBX,qword ptr [R9]
00e121d3  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e121d7  498901                  MOV qword ptr [R9],RAX
00e121da  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e121e2  488908                  MOV qword ptr [RAX],RCX
00e121e5  833df473480100          CMP dword ptr [0x022995e0],0x0
00e121ec  7410                    JZ 0x00e121fe
00e121ee  e8cd1a66ff              CALL 0x00473cc0
00e121f3  498913                  MOV qword ptr [R11],RDX
00e121f6  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e121fa  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e121fe  48895008                MOV qword ptr [RAX + 0x8],RDX
00e12202  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e1220a  4c8901                  MOV qword ptr [RCX],R8
00e1220d  488b10                  MOV RDX,qword ptr [RAX]
00e12210  4885d2                  TEST RDX,RDX
00e12213  7433                    JZ 0x00e12248
00e12215  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00e12219  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e12221  48895308                MOV qword ptr [RBX + 0x8],RDX
00e12225  833db473480100          CMP dword ptr [0x022995e0],0x0
00e1222c  7410                    JZ 0x00e1223e
00e1222e  e88d1a66ff              CALL 0x00473cc0
00e12233  498903                  MOV qword ptr [R11],RAX
00e12236  488b5310                MOV RDX,qword ptr [RBX + 0x10]
00e1223a  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1223e  48894310                MOV qword ptr [RBX + 0x10],RAX
00e12242  488b01                  MOV RAX,qword ptr [RCX]
00e12245  488903                  MOV qword ptr [RBX],RAX
00e12248  e8b3606cff              CALL 0x004d8300
00e1224d  488bbc24f0020000        MOV RDI,qword ptr [RSP + 0x2f0]
00e12255  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e1225d  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e12265  e8d6596cff              CALL 0x004d7c40
00e1226a  4889c1                  MOV RCX,RAX
00e1226d  48c1f83f                SAR RAX,0x3f
00e12271  4889c2                  MOV RDX,RAX
00e12274  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e1227e  4889d3                  MOV RBX,RDX
00e12281  48f7e9                  IMUL RCX
00e12284  48c1fa12                SAR RDX,0x12
00e12288  4829da                  SUB RDX,RBX
00e1228b  4889d0                  MOV RAX,RDX
00e1228e  e80dda5fff              CALL 0x0040fca0
00e12293  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e1229b  488b09                  MOV RCX,qword ptr [RCX]
00e1229e  488d1d33702e00          LEA RBX,[0x10f92d8]
00e122a5  488d3d54841200          LEA RDI,[0xf3a700]
00e122ac  4889c6                  MOV RSI,RAX
00e122af  4889c8                  MOV RAX,RCX
00e122b2  b90b000000              MOV ECX,0xb
00e122b7  e80417d8ff              CALL 0x00b939c0
00e122bc  c68424d702000000        MOV byte ptr [RSP + 0x2d7],0x0
00e122c4  e897760100              CALL 0x00e29960
00e122c9  4881c418060000          ADD RSP,0x618
00e122d0  5d                      POP RBP
00e122d1  c3                      RET
00e122e1  e85afa65ff              CALL 0x00471d40
00e122e6  e935fcffff              JMP 0x00e11f20
