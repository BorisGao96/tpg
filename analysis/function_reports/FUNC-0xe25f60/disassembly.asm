// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).appendBufferData
// function_id: FUNC-0xe25f60
// entry: 0xe25f60  body_end(excl): 0xe2982d
// instructions: 3033

00e25f60  4c8da42448faffff        LEA R12,[RSP + -0x5b8]
00e25f68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e25f6c  0f866c380000            JBE 0x00e297de
00e25f72  55                      PUSH RBP
00e25f73  4889e5                  MOV RBP,RSP
00e25f76  4881ec30060000          SUB RSP,0x630
00e25f7d  4889bc2458060000        MOV qword ptr [RSP + 0x658],RDI
00e25f85  4889842440060000        MOV qword ptr [RSP + 0x640],RAX
00e25f8d  48899c2448060000        MOV qword ptr [RSP + 0x648],RBX
00e25f95  4c898c2470060000        MOV qword ptr [RSP + 0x670],R9
00e25f9d  48898c2450060000        MOV qword ptr [RSP + 0x650],RCX
00e25fa5  4c89842468060000        MOV qword ptr [RSP + 0x668],R8
00e25fad  4889b42460060000        MOV qword ptr [RSP + 0x660],RSI
00e25fb5  4889bc2430030000        MOV qword ptr [RSP + 0x330],RDI
00e25fbd  4889d8                  MOV RAX,RBX
00e25fc0  4889cb                  MOV RBX,RCX
00e25fc3  e81852efff              CALL 0x00d1b1e0
00e25fc8  488dbc24f0040000        LEA RDI,[RSP + 0x4f0]
00e25fd0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e25fd9  0f1f8000000000          NOP dword ptr [RAX]
00e25fe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e25fe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e25fea  e84ee364ff              CALL 0x0047433d
00e25fef  488b6d00                MOV RBP,qword ptr [RBP]
00e25ff3  488b8c2440060000        MOV RCX,qword ptr [RSP + 0x640]
00e25ffb  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e25fff  488bb180000000          MOV RSI,qword ptr [RCX + 0x80]
00e26006  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e2600a  4889c7                  MOV RDI,RAX
00e2600d  4889f0                  MOV RAX,RSI
00e26010  4889de                  MOV RSI,RBX
00e26013  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e2601b  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00e26023  ffd2                    CALL RDX
00e26025  488dbc24f0040000        LEA RDI,[RSP + 0x4f0]
00e2602d  4889e6                  MOV RSI,RSP
00e26030  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e26039  0f1f8000000000          NOP dword ptr [RAX]
00e26040  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e26045  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2604a  e8d9e564ff              CALL 0x00474628
00e2604f  488b6d00                MOV RBP,qword ptr [RBP]
00e26053  488dbc24b0030000        LEA RDI,[RSP + 0x3b0]
00e2605b  488db424f0040000        LEA RSI,[RSP + 0x4f0]
00e26063  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e26068  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2606d  e8b6e564ff              CALL 0x00474628
00e26072  488b6d00                MOV RBP,qword ptr [RBP]
00e26076  4885c0                  TEST RAX,RAX
00e26079  0f857e020000            JNZ 0x00e262fd
00e2607f  80bc24e903000000        CMP byte ptr [RSP + 0x3e9],0x0
00e26087  0f857e000000            JNZ 0x00e2610b
00e2608d  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e26095  48ffc3                  INC RBX
00e26098  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00e260a0  4839d9                  CMP RCX,RBX
00e260a3  720a                    JC 0x00e260af
00e260a5  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e260ad  eb19                    JMP 0x00e260c8
00e260af  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e260b7  bf01000000              MOV EDI,0x1
00e260bc  488d351db51500          LEA RSI,[0xf815e0]
00e260c3  e818f662ff              CALL 0x004556e0
00e260c8  833d1135470100          CMP dword ptr [0x022995e0],0x0
00e260cf  750f                    JNZ 0x00e260e0
00e260d1  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e260d9  eb1e                    JMP 0x00e260f9
00e260e0  e8dbdb64ff              CALL 0x00473cc0
00e260e5  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e260ed  498913                  MOV qword ptr [R11],RDX
00e260f0  4c8b44d8f8              MOV R8,qword ptr [RAX + RBX*0x8 + -0x8]
00e260f5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e260f9  488954d8f8              MOV qword ptr [RAX + RBX*0x8 + -0x8],RDX
00e260fe  31ff                    XOR EDI,EDI
00e26100  31f6                    XOR ESI,ESI
00e26102  4881c430060000          ADD RSP,0x630
00e26109  5d                      POP RBP
00e2610a  c3                      RET
00e2610b  488d058e172700          LEA RAX,[0x10978a0]
00e26112  e869c25eff              CALL 0x00412380
00e26117  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e2611f  488b8c2470060000        MOV RCX,qword ptr [RSP + 0x670]
00e26127  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00e2612b  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00e2612f  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00e26133  488d3d66f50e00          LEA RDI,[0xf156a0]
00e2613a  4989c0                  MOV R8,RAX
00e2613d  4889d0                  MOV RAX,RDX
00e26140  4889f1                  MOV RCX,RSI
00e26143  4c89c6                  MOV RSI,R8
00e26146  e8b5526fff              CALL 0x0051b400
00e2614b  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e26153  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e26158  0f847a010000            JZ 0x00e262d8
00e2615e  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e26166  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e2616e  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00e26176  e845f8ffff              CALL 0x00e259c0
00e2617b  8884246f010000          MOV byte ptr [RSP + 0x16f],AL
00e26182  84c0                    TEST AL,AL
00e26184  0f8448030000            JZ 0x00e264d2
00e2618a  488d050f172700          LEA RAX,[0x10978a0]
00e26191  e8eac15eff              CALL 0x00412380
00e26196  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e2619e  488d51ff                LEA RDX,[RCX + -0x1]
00e261a2  4839d1                  CMP RCX,RDX
00e261a5  0f862a360000            JBE 0x00e297d5
00e261ab  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e261b3  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e261bb  4c8b44caf8              MOV R8,qword ptr [RDX + RCX*0x8 + -0x8]
00e261c0  4d8b4830                MOV R9,qword ptr [R8 + 0x30]
00e261c4  498b5838                MOV RBX,qword ptr [R8 + 0x38]
00e261c8  4d8b4040                MOV R8,qword ptr [R8 + 0x40]
00e261cc  488d3dcdf40e00          LEA RDI,[0xf156a0]
00e261d3  4889c6                  MOV RSI,RAX
00e261d6  4c89c8                  MOV RAX,R9
00e261d9  4c89c1                  MOV RCX,R8
00e261dc  0f1f4000                NOP dword ptr [RAX]
00e261e0  e81b526fff              CALL 0x0051b400
00e261e5  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e261ed  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e261f2  743e                    JZ 0x00e26232
00e261f4  4c8b02                  MOV R8,qword ptr [RDX]
00e261f7  498b4010                MOV RAX,qword ptr [R8 + 0x10]
00e261fb  4c8d0dbe421100          LEA R9,[0xf3a4c0]
00e26202  4c39c8                  CMP RAX,R9
00e26205  7407                    JZ 0x00e2620e
00e26207  b801000000              MOV EAX,0x1
00e2620c  eb32                    JMP 0x00e26240
00e2620e  498b5818                MOV RBX,qword ptr [R8 + 0x18]
00e26212  488d0d77b2cc00          LEA RCX,[0x1af1490]
00e26219  e8a2265eff              CALL 0x004088c0
00e2621e  83f001                  XOR EAX,0x1
00e26221  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e26229  4c8d0d90421100          LEA R9,[0xf3a4c0]
00e26230  eb0e                    JMP 0x00e26240
00e26232  4c8d0d87421100          LEA R9,[0xf3a4c0]
00e26239  31c0                    XOR EAX,EAX
00e2623b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e26240  84c0                    TEST AL,AL
00e26242  0f848a000000            JZ 0x00e262d2
00e26248  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e2624d  0f8678350000            JBE 0x00e297cb
00e26253  488b12                  MOV RDX,qword ptr [RDX]
00e26256  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e2625a  4d85c0                  TEST R8,R8
00e2625d  7463                    JZ 0x00e262c2
00e2625f  458b5010                MOV R10D,dword ptr [R8 + 0x10]
00e26263  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e26267  4181fab8cd7807          CMP R10D,0x778cdb8
00e2626e  7438                    JZ 0x00e262a8
00e26270  4181fa76de990d          CMP R10D,0xd99de76
00e26277  7526                    JNZ 0x00e2629f
00e26279  4c8d15603d1000          LEA R10,[0xf29fe0]
00e26280  4d39d0                  CMP R8,R10
00e26283  7544                    JNZ 0x00e262c9
00e26285  4c8b02                  MOV R8,qword ptr [RDX]
00e26288  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2628c  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e26294  31c0                    XOR EAX,EAX
00e26296  31c9                    XOR ECX,ECX
00e26298  31db                    XOR EBX,EBX
00e2629a  e942330000              JMP 0x00e295e1
00e2629f  4c8d153a3d1000          LEA R10,[0xf29fe0]
00e262a6  eb21                    JMP 0x00e262c9
00e262a8  4d39c8                  CMP R8,R9
00e262ab  750c                    JNZ 0x00e262b9
00e262ad  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e262b1  488b12                  MOV RDX,qword ptr [RDX]
00e262b4  e916330000              JMP 0x00e295cf
00e262b9  4c8d15203d1000          LEA R10,[0xf29fe0]
00e262c0  eb07                    JMP 0x00e262c9
00e262c2  4c8d15173d1000          LEA R10,[0xf29fe0]
00e262c9  31c9                    XOR ECX,ECX
00e262cb  31d2                    XOR EDX,EDX
00e262cd  e9fd320000              JMP 0x00e295cf
00e262d2  31c0                    XOR EAX,EAX
00e262d4  31c9                    XOR ECX,ECX
00e262d6  eb4c                    JMP 0x00e26324
00e262d8  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e262e0  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e262e8  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00e262f0  31ff                    XOR EDI,EDI
00e262f2  31f6                    XOR ESI,ESI
00e262f4  4881c430060000          ADD RSP,0x630
00e262fb  5d                      POP RBP
00e262fc  c3                      RET
00e262fd  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00e26305  4889c7                  MOV RDI,RAX
00e26308  4889de                  MOV RSI,RBX
00e2630b  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e26313  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e2631b  4881c430060000          ADD RSP,0x630
00e26322  5d                      POP RBP
00e26323  c3                      RET
00e26324  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e2632c  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e26334  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e2633c  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00e26340  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00e26348  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e2634c  4889b42488010000        MOV qword ptr [RSP + 0x188],RSI
00e26354  488b7a40                MOV RDI,qword ptr [RDX + 0x40]
00e26358  4889bc2490010000        MOV qword ptr [RSP + 0x190],RDI
00e26360  488d0539152700          LEA RAX,[0x10978a0]
00e26367  e814c05eff              CALL 0x00412380
00e2636c  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e26374  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e2637c  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e26384  488d3d15f30e00          LEA RDI,[0xf156a0]
00e2638b  4889c6                  MOV RSI,RAX
00e2638e  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00e26396  e865506fff              CALL 0x0051b400
00e2639b  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e263a3  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e263a7  4885d2                  TEST RDX,RDX
00e263aa  0f8415320000            JZ 0x00e295c5
00e263b0  41b801000000            MOV R8D,0x1
00e263b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e263bf  90                      NOP
00e263c0  41f6c001                TEST R8B,0x1
00e263c4  0f849c000000            JZ 0x00e26466
00e263ca  4885d2                  TEST RDX,RDX
00e263cd  0f86e5310000            JBE 0x00e295b8
00e263d3  488b11                  MOV RDX,qword ptr [RCX]
00e263d6  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e263da  4d85c0                  TEST R8,R8
00e263dd  746f                    JZ 0x00e2644e
00e263df  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e263e3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e263e7  4181f9b8cd7807          CMP R9D,0x778cdb8
00e263ee  7438                    JZ 0x00e26428
00e263f0  4181f976de990d          CMP R9D,0xd99de76
00e263f7  7526                    JNZ 0x00e2641f
00e263f9  4c8d0de03b1000          LEA R9,[0xf29fe0]
00e26400  4d39c8                  CMP R8,R9
00e26403  7550                    JNZ 0x00e26455
00e26405  4c8b02                  MOV R8,qword ptr [RDX]
00e26408  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2640c  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e26414  31c0                    XOR EAX,EAX
00e26416  31c9                    XOR ECX,ECX
00e26418  31db                    XOR EBX,EBX
00e2641a  e98f2f0000              JMP 0x00e293ae
00e2641f  4c8d0dba3b1000          LEA R9,[0xf29fe0]
00e26426  eb2d                    JMP 0x00e26455
00e26428  4c8d0d91401100          LEA R9,[0xf3a4c0]
00e2642f  4d39c8                  CMP R8,R9
00e26432  7511                    JNZ 0x00e26445
00e26434  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e26438  488b12                  MOV RDX,qword ptr [RDX]
00e2643b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e26440  e9572f0000              JMP 0x00e2939c
00e26445  4c8d0d943b1000          LEA R9,[0xf29fe0]
00e2644c  eb07                    JMP 0x00e26455
00e2644e  4c8d0d8b3b1000          LEA R9,[0xf29fe0]
00e26455  4c8d0d64401100          LEA R9,[0xf3a4c0]
00e2645c  4531c0                  XOR R8D,R8D
00e2645f  31d2                    XOR EDX,EDX
00e26461  e9362f0000              JMP 0x00e2939c
00e26466  31c0                    XOR EAX,EAX
00e26468  31c9                    XOR ECX,ECX
00e2646a  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00e26472  4889cf                  MOV RDI,RCX
00e26475  4889c6                  MOV RSI,RAX
00e26478  31c0                    XOR EAX,EAX
00e2647a  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e26482  e8f92f63ff              CALL 0x00459480
00e26487  e894985eff              CALL 0x0040fd20
00e2648c  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e26494  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e26499  0f86f32e0000            JBE 0x00e29392
00e2649f  4c8b02                  MOV R8,qword ptr [RDX]
00e264a2  4c8d0d17401100          LEA R9,[0xf3a4c0]
00e264a9  4d894810                MOV qword ptr [R8 + 0x10],R9
00e264ad  833d2c31470100          CMP dword ptr [0x022995e0],0x0
00e264b4  7410                    JZ 0x00e264c6
00e264b6  e805d864ff              CALL 0x00473cc0
00e264bb  498903                  MOV qword ptr [R11],RAX
00e264be  4d8b5018                MOV R10,qword ptr [R8 + 0x18]
00e264c2  4d895308                MOV qword ptr [R11 + 0x8],R10
00e264c6  49894018                MOV qword ptr [R8 + 0x18],RAX
00e264ca  0fb684246f010000        MOVZX EAX,byte ptr [RSP + 0x16f]
00e264d2  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e264da  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e264df  90                      NOP
00e264e0  0f86a22e0000            JBE 0x00e29388
00e264e6  4c8b02                  MOV R8,qword ptr [RDX]
00e264e9  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e264ed  4d85c9                  TEST R9,R9
00e264f0  7470                    JZ 0x00e26562
00e264f2  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e264f6  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e264fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e26500  4181fab8cd7807          CMP R10D,0x778cdb8
00e26507  7439                    JZ 0x00e26542
00e26509  4181fa76de990d          CMP R10D,0xd99de76
00e26510  7526                    JNZ 0x00e26538
00e26512  4c8d15c73a1000          LEA R10,[0xf29fe0]
00e26519  4d39d1                  CMP R9,R10
00e2651c  754b                    JNZ 0x00e26569
00e2651e  4d8b08                  MOV R9,qword ptr [R8]
00e26521  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e26525  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e2652d  31c9                    XOR ECX,ECX
00e2652f  31db                    XOR EBX,EBX
00e26531  31f6                    XOR ESI,ESI
00e26533  e9292c0000              JMP 0x00e29161
00e26538  4c8d15a13a1000          LEA R10,[0xf29fe0]
00e2653f  90                      NOP
00e26540  eb27                    JMP 0x00e26569
00e26542  488d35773f1100          LEA RSI,[0xf3a4c0]
00e26549  4939f1                  CMP R9,RSI
00e2654c  7509                    JNZ 0x00e26557
00e2654e  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e26552  4d8b00                  MOV R8,qword ptr [R8]
00e26555  eb18                    JMP 0x00e2656f
00e26557  4c8d15823a1000          LEA R10,[0xf29fe0]
00e2655e  6690                    NOP
00e26560  eb07                    JMP 0x00e26569
00e26562  4c8d15773a1000          LEA R10,[0xf29fe0]
00e26569  4531c9                  XOR R9D,R9D
00e2656c  4531c0                  XOR R8D,R8D
00e2656f  4c89c0                  MOV RAX,R8
00e26572  4c89cb                  MOV RBX,R9
00e26575  488d0d77442c00          LEA RCX,[0x10ea9f3]
00e2657c  bf04000000              MOV EDI,0x4
00e26581  e87aec6eff              CALL 0x00515200
00e26586  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2658e  31c9                    XOR ECX,ECX
00e26590  eb3a                    JMP 0x00e265cc
00e26592  4829c6                  SUB RSI,RAX
00e26595  4889f3                  MOV RBX,RSI
00e26598  48f7de                  NEG RSI
00e2659b  48c1fe3f                SAR RSI,0x3f
00e2659f  4821c6                  AND RSI,RAX
00e265a2  4801f2                  ADD RDX,RSI
00e265a5  488d0d47442c00          LEA RCX,[0x10ea9f3]
00e265ac  bf04000000              MOV EDI,0x4
00e265b1  4889d0                  MOV RAX,RDX
00e265b4  e847ec6eff              CALL 0x00515200
00e265b9  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e265c1  4801c8                  ADD RAX,RCX
00e265c4  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e265cc  4839c8                  CMP RAX,RCX
00e265cf  0f8cfd020000            JL 0x00e268d2
00e265d5  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e265dd  4c8d4004                LEA R8,[RAX + 0x4]
00e265e1  e9a4090000              JMP 0x00e26f8a
00e265e6  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e265eb  0f8694140000            JBE 0x00e27a85
00e265f1  4c8b02                  MOV R8,qword ptr [RDX]
00e265f4  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e265f8  4d85c9                  TEST R9,R9
00e265fb  7462                    JZ 0x00e2665f
00e265fd  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e26601  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e26605  4181fab8cd7807          CMP R10D,0x778cdb8
00e2660c  743a                    JZ 0x00e26648
00e2660e  4181fa76de990d          CMP R10D,0xd99de76
00e26615  7528                    JNZ 0x00e2663f
00e26617  4c8d15c2391000          LEA R10,[0xf29fe0]
00e2661e  6690                    NOP
00e26620  4d39d1                  CMP R9,R10
00e26623  7541                    JNZ 0x00e26666
00e26625  4d8b08                  MOV R9,qword ptr [R8]
00e26628  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e2662c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e26634  31db                    XOR EBX,EBX
00e26636  31f6                    XOR ESI,ESI
00e26638  31ff                    XOR EDI,EDI
00e2663a  e921120000              JMP 0x00e27860
00e2663f  4c8d159a391000          LEA R10,[0xf29fe0]
00e26646  eb1e                    JMP 0x00e26666
00e26648  4d39d9                  CMP R9,R11
00e2664b  7509                    JNZ 0x00e26656
00e2664d  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e26651  4d8b00                  MOV R8,qword ptr [R8]
00e26654  eb15                    JMP 0x00e2666b
00e26656  4c8d1583391000          LEA R10,[0xf29fe0]
00e2665d  eb07                    JMP 0x00e26666
00e2665f  4c8d157a391000          LEA R10,[0xf29fe0]
00e26666  31f6                    XOR ESI,ESI
00e26668  4531c0                  XOR R8D,R8D
00e2666b  4839ce                  CMP RSI,RCX
00e2666e  0f82d6110000            JC 0x00e2784a
00e26674  4839c8                  CMP RAX,RCX
00e26677  0f87c8110000            JA 0x00e27845
00e2667d  4889cf                  MOV RDI,RCX
00e26680  4829c7                  SUB RDI,RAX
00e26683  4889bc2480010000        MOV qword ptr [RSP + 0x180],RDI
00e2668b  4889fa                  MOV RDX,RDI
00e2668e  48f7da                  NEG RDX
00e26691  48c1fa3f                SAR RDX,0x3f
00e26695  4821c2                  AND RDX,RAX
00e26698  4c01c2                  ADD RDX,R8
00e2669b  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e266a3  488b842448060000        MOV RAX,qword ptr [RSP + 0x648]
00e266ab  488b9c2450060000        MOV RBX,qword ptr [RSP + 0x650]
00e266b3  4889d1                  MOV RCX,RDX
00e266b6  e8851cefff              CALL 0x00d18340
00e266bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e266c0  4885db                  TEST RBX,RBX
00e266c3  0f84bc000000            JZ 0x00e26785
00e266c9  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e266d1  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e266d6  0f865f110000            JBE 0x00e2783b
00e266dc  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e266e4  4c8b12                  MOV R10,qword ptr [RDX]
00e266e7  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e266eb  4d85db                  TEST R11,R11
00e266ee  747f                    JZ 0x00e2676f
00e266f0  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e266f4  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e266f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e26700  4181fcb8cd7807          CMP R12D,0x778cdb8
00e26707  7445                    JZ 0x00e2674e
00e26709  4181fc76de990d          CMP R12D,0xd99de76
00e26710  7533                    JNZ 0x00e26745
00e26712  4c8d25c7381000          LEA R12,[0xf29fe0]
00e26719  4d39e3                  CMP R11,R12
00e2671c  7558                    JNZ 0x00e26776
00e2671e  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e26726  4d8b1a                  MOV R11,qword ptr [R10]
00e26729  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e2672d  4c89942460020000        MOV qword ptr [RSP + 0x260],R10
00e26735  31c9                    XOR ECX,ECX
00e26737  31f6                    XOR ESI,ESI
00e26739  31ff                    XOR EDI,EDI
00e2673b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e26740  e9ca0e0000              JMP 0x00e2760f
00e26745  4c8d2594381000          LEA R12,[0xf29fe0]
00e2674c  eb28                    JMP 0x00e26776
00e2674e  4c8d256b3d1100          LEA R12,[0xf3a4c0]
00e26755  4d39e3                  CMP R11,R12
00e26758  750c                    JNZ 0x00e26766
00e2675a  4d8b5a08                MOV R11,qword ptr [R10 + 0x8]
00e2675e  4d8b12                  MOV R10,qword ptr [R10]
00e26761  e90c0e0000              JMP 0x00e27572
00e26766  4c8d2573381000          LEA R12,[0xf29fe0]
00e2676d  eb07                    JMP 0x00e26776
00e2676f  4c8d256a381000          LEA R12,[0xf29fe0]
00e26776  4531db                  XOR R11D,R11D
00e26779  4531d2                  XOR R10D,R10D
00e2677c  0f1f4000                NOP dword ptr [RAX]
00e26780  e9ed0d0000              JMP 0x00e27572
00e26785  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e2678d  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e26795  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e2679a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e267a0  0f86c20d0000            JBE 0x00e27568
00e267a6  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e267ae  488b13                  MOV RDX,qword ptr [RBX]
00e267b1  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e267b5  4d85c0                  TEST R8,R8
00e267b8  7464                    JZ 0x00e2681e
00e267ba  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e267be  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e267c2  4181f9b8cd7807          CMP R9D,0x778cdb8
00e267c9  751b                    JNZ 0x00e267e6
00e267cb  4c8d0dee3c1100          LEA R9,[0xf3a4c0]
00e267d2  4d39c8                  CMP R8,R9
00e267d5  7506                    JNZ 0x00e267dd
00e267d7  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e267db  eb51                    JMP 0x00e2682e
00e267dd  4c8d0dfc371000          LEA R9,[0xf29fe0]
00e267e4  eb3f                    JMP 0x00e26825
00e267e6  4181f976de990d          CMP R9D,0xd99de76
00e267ed  7526                    JNZ 0x00e26815
00e267ef  4c8d0dea371000          LEA R9,[0xf29fe0]
00e267f6  4d39c8                  CMP R8,R9
00e267f9  752a                    JNZ 0x00e26825
00e267fb  4c8b02                  MOV R8,qword ptr [RDX]
00e267fe  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e26802  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e2680a  31c9                    XOR ECX,ECX
00e2680c  31f6                    XOR ESI,ESI
00e2680e  31ff                    XOR EDI,EDI
00e26810  e9170b0000              JMP 0x00e2732c
00e26815  4c8d0dc4371000          LEA R9,[0xf29fe0]
00e2681c  eb07                    JMP 0x00e26825
00e2681e  4c8d0dbb371000          LEA R9,[0xf29fe0]
00e26825  4c8d0d943c1100          LEA R9,[0xf3a4c0]
00e2682c  31d2                    XOR EDX,EDX
00e2682e  4839c2                  CMP RDX,RAX
00e26831  0f84ae080000            JZ 0x00e270e5
00e26837  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e2683c  0f1f4000                NOP dword ptr [RAX]
00e26840  0f86d40a0000            JBE 0x00e2731a
00e26846  488b13                  MOV RDX,qword ptr [RBX]
00e26849  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e2684d  4d85c0                  TEST R8,R8
00e26850  7467                    JZ 0x00e268b9
00e26852  458b5010                MOV R10D,dword ptr [R8 + 0x10]
00e26856  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e2685a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e26860  4181fab8cd7807          CMP R10D,0x778cdb8
00e26867  7439                    JZ 0x00e268a2
00e26869  4181fa76de990d          CMP R10D,0xd99de76
00e26870  7526                    JNZ 0x00e26898
00e26872  4c8d1567371000          LEA R10,[0xf29fe0]
00e26879  4d39d0                  CMP R8,R10
00e2687c  7542                    JNZ 0x00e268c0
00e2687e  4c8b02                  MOV R8,qword ptr [RDX]
00e26881  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e26885  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e2688d  31c9                    XOR ECX,ECX
00e2688f  31f6                    XOR ESI,ESI
00e26891  31ff                    XOR EDI,EDI
00e26893  e968080000              JMP 0x00e27100
00e26898  4c8d1541371000          LEA R10,[0xf29fe0]
00e2689f  90                      NOP
00e268a0  eb1e                    JMP 0x00e268c0
00e268a2  4d39c8                  CMP R8,R9
00e268a5  7509                    JNZ 0x00e268b0
00e268a7  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e268ab  488b12                  MOV RDX,qword ptr [RDX]
00e268ae  eb14                    JMP 0x00e268c4
00e268b0  4c8d1529371000          LEA R10,[0xf29fe0]
00e268b7  eb07                    JMP 0x00e268c0
00e268b9  4c8d1520371000          LEA R10,[0xf29fe0]
00e268c0  31f6                    XOR ESI,ESI
00e268c2  31d2                    XOR EDX,EDX
00e268c4  4839c6                  CMP RSI,RAX
00e268c7  0f83c5fcffff            JNC 0x00e26592
00e268cd  e91b080000              JMP 0x00e270ed
00e268d2  488d05c70f2700          LEA RAX,[0x10978a0]
00e268d9  4889d3                  MOV RBX,RDX
00e268dc  0f1f4000                NOP dword ptr [RAX]
00e268e0  e8db915eff              CALL 0x0040fac0
00e268e5  4889c3                  MOV RBX,RAX
00e268e8  488d05b10f2700          LEA RAX,[0x10978a0]
00e268ef  e86cb36fff              CALL 0x00521c60
00e268f4  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e268fc  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e26904  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e2690c  0fb694246f010000        MOVZX EDX,byte ptr [RSP + 0x16f]
00e26914  84d2                    TEST DL,DL
00e26916  0f8409010000            JZ 0x00e26a25
00e2691c  488bb42460060000        MOV RSI,qword ptr [RSP + 0x660]
00e26924  488d7eff                LEA RDI,[RSI + -0x1]
00e26928  488b942468060000        MOV RDX,qword ptr [RSP + 0x668]
00e26930  4839fa                  CMP RDX,RDI
00e26933  0f8245060000            JC 0x00e26f7e
00e26939  488d05e0f62300          LEA RAX,[0x1066020]
00e26940  e83bba5eff              CALL 0x00412380
00e26945  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e2694d  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e26955  488b54d9f8              MOV RDX,qword ptr [RCX + RBX*0x8 + -0x8]
00e2695a  488b7250                MOV RSI,qword ptr [RDX + 0x50]
00e2695e  488b7a58                MOV RDI,qword ptr [RDX + 0x58]
00e26962  488b5248                MOV RDX,qword ptr [RDX + 0x48]
00e26966  48897050                MOV qword ptr [RAX + 0x50],RSI
00e2696a  48897858                MOV qword ptr [RAX + 0x58],RDI
00e2696e  833d6b2c470100          CMP dword ptr [0x022995e0],0x0
00e26975  7408                    JZ 0x00e2697f
00e26977  e824d364ff              CALL 0x00473ca0
00e2697c  498913                  MOV qword ptr [R11],RDX
00e2697f  48895048                MOV qword ptr [RAX + 0x48],RDX
00e26983  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e2698b  48895038                MOV qword ptr [RAX + 0x38],RDX
00e2698f  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e26997  48895040                MOV qword ptr [RAX + 0x40],RDX
00e2699b  833d3e2c470100          CMP dword ptr [0x022995e0],0x0
00e269a2  750a                    JNZ 0x00e269ae
00e269a4  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e269ac  eb10                    JMP 0x00e269be
00e269ae  e8edd264ff              CALL 0x00473ca0
00e269b3  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e269bb  498913                  MOV qword ptr [R11],RDX
00e269be  48895030                MOV qword ptr [RAX + 0x30],RDX
00e269c2  488b942468060000        MOV RDX,qword ptr [RSP + 0x668]
00e269ca  4839d3                  CMP RBX,RDX
00e269cd  762d                    JBE 0x00e269fc
00e269cf  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e269d7  4889c8                  MOV RAX,RCX
00e269da  4889d1                  MOV RCX,RDX
00e269dd  bf01000000              MOV EDI,0x1
00e269e2  488d35f7ab1500          LEA RSI,[0xf815e0]
00e269e9  e8f2ec62ff              CALL 0x004556e0
00e269ee  4889ca                  MOV RDX,RCX
00e269f1  4889c1                  MOV RCX,RAX
00e269f4  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e269fc  833ddd2b470100          CMP dword ptr [0x022995e0],0x0
00e26a03  7411                    JZ 0x00e26a16
00e26a05  e8b6d264ff              CALL 0x00473cc0
00e26a0a  498903                  MOV qword ptr [R11],RAX
00e26a0d  4c8b44d9f8              MOV R8,qword ptr [RCX + RBX*0x8 + -0x8]
00e26a12  4d894308                MOV qword ptr [R11 + 0x8],R8
00e26a16  488944d9f8              MOV qword ptr [RCX + RBX*0x8 + -0x8],RAX
00e26a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e26a20  e9f3000000              JMP 0x00e26b18
00e26a25  488d05f4f52300          LEA RAX,[0x1066020]
00e26a2c  e84fb95eff              CALL 0x00412380
00e26a31  488b8c2470060000        MOV RCX,qword ptr [RSP + 0x670]
00e26a39  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00e26a3d  488b5958                MOV RBX,qword ptr [RCX + 0x58]
00e26a41  488b4948                MOV RCX,qword ptr [RCX + 0x48]
00e26a45  48895050                MOV qword ptr [RAX + 0x50],RDX
00e26a49  48895858                MOV qword ptr [RAX + 0x58],RBX
00e26a4d  833d8c2b470100          CMP dword ptr [0x022995e0],0x0
00e26a54  7408                    JZ 0x00e26a5e
00e26a56  e845d264ff              CALL 0x00473ca0
00e26a5b  49890b                  MOV qword ptr [R11],RCX
00e26a5e  48894848                MOV qword ptr [RAX + 0x48],RCX
00e26a62  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e26a6a  48895038                MOV qword ptr [RAX + 0x38],RDX
00e26a6e  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e26a76  48895040                MOV qword ptr [RAX + 0x40],RDX
00e26a7a  833d5f2b470100          CMP dword ptr [0x022995e0],0x0
00e26a81  750a                    JNZ 0x00e26a8d
00e26a83  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e26a8b  eb10                    JMP 0x00e26a9d
00e26a8d  e80ed264ff              CALL 0x00473ca0
00e26a92  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e26a9a  498913                  MOV qword ptr [R11],RDX
00e26a9d  48895030                MOV qword ptr [RAX + 0x30],RDX
00e26aa1  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e26aa9  48ffc3                  INC RBX
00e26aac  488b8c2468060000        MOV RCX,qword ptr [RSP + 0x668]
00e26ab4  4839d9                  CMP RCX,RBX
00e26ab7  720a                    JC 0x00e26ac3
00e26ab9  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00e26ac1  eb2d                    JMP 0x00e26af0
00e26ac3  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e26acb  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e26ad3  bf01000000              MOV EDI,0x1
00e26ad8  488d3501ab1500          LEA RSI,[0xf815e0]
00e26adf  90                      NOP
00e26ae0  e8fbeb62ff              CALL 0x004556e0
00e26ae5  4889c2                  MOV RDX,RAX
00e26ae8  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e26af0  833de92a470100          CMP dword ptr [0x022995e0],0x0
00e26af7  7411                    JZ 0x00e26b0a
00e26af9  e8c2d164ff              CALL 0x00473cc0
00e26afe  498903                  MOV qword ptr [R11],RAX
00e26b01  4c8b44daf8              MOV R8,qword ptr [RDX + RBX*0x8 + -0x8]
00e26b06  4d894308                MOV qword ptr [R11 + 0x8],R8
00e26b0a  488944daf8              MOV qword ptr [RDX + RBX*0x8 + -0x8],RAX
00e26b0f  4889d0                  MOV RAX,RDX
00e26b12  4889ca                  MOV RDX,RCX
00e26b15  4889c1                  MOV RCX,RAX
00e26b18  4c8b842448030000        MOV R8,qword ptr [RSP + 0x348]
00e26b20  4983780800              CMP qword ptr [R8 + 0x8],0x0
00e26b25  0f8649040000            JBE 0x00e26f74
00e26b2b  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e26b33  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e26b3b  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e26b43  4d8b00                  MOV R8,qword ptr [R8]
00e26b46  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e26b4a  4d85c9                  TEST R9,R9
00e26b4d  745f                    JZ 0x00e26bae
00e26b4f  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e26b53  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e26b57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e26b60  4181fab8cd7807          CMP R10D,0x778cdb8
00e26b67  742f                    JZ 0x00e26b98
00e26b69  4181fa76de990d          CMP R10D,0xd99de76
00e26b70  753c                    JNZ 0x00e26bae
00e26b72  4c8d1567341000          LEA R10,[0xf29fe0]
00e26b79  4d39d1                  CMP R9,R10
00e26b7c  7530                    JNZ 0x00e26bae
00e26b7e  4d8b08                  MOV R9,qword ptr [R8]
00e26b81  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e26b85  4c89842450020000        MOV qword ptr [RSP + 0x250],R8
00e26b8d  31c0                    XOR EAX,EAX
00e26b8f  31f6                    XOR ESI,ESI
00e26b91  31ff                    XOR EDI,EDI
00e26b93  e9b9010000              JMP 0x00e26d51
00e26b98  488d3521391100          LEA RSI,[0xf3a4c0]
00e26b9f  90                      NOP
00e26ba0  4939f1                  CMP R9,RSI
00e26ba3  7509                    JNZ 0x00e26bae
00e26ba5  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e26ba9  4d8b00                  MOV R8,qword ptr [R8]
00e26bac  eb05                    JMP 0x00e26bb3
00e26bae  31f6                    XOR ESI,ESI
00e26bb0  4531c0                  XOR R8D,R8D
00e26bb3  4c89842490020000        MOV qword ptr [RSP + 0x290],R8
00e26bbb  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00e26bc3  4c89c0                  MOV RAX,R8
00e26bc6  4889f3                  MOV RBX,RSI
00e26bc9  488d0da4bd2c00          LEA RCX,[0x10f2974]
00e26bd0  bf06000000              MOV EDI,0x6
00e26bd5  e826e66eff              CALL 0x00515200
00e26bda  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e26be0  4885c0                  TEST RAX,RAX
00e26be3  0f8c1b010000            JL 0x00e26d04
00e26be9  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e26bf1  4839c8                  CMP RAX,RCX
00e26bf4  0f874b010000            JA 0x00e26d45
00e26bfa  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e26c02  4889cb                  MOV RBX,RCX
00e26c05  4829c3                  SUB RBX,RAX
00e26c08  4889da                  MOV RDX,RBX
00e26c0b  48f7da                  NEG RDX
00e26c0e  48c1fa3f                SAR RDX,0x3f
00e26c12  4821c2                  AND RDX,RAX
00e26c15  488bb42490020000        MOV RSI,qword ptr [RSP + 0x290]
00e26c1d  4801f2                  ADD RDX,RSI
00e26c20  bf02000000              MOV EDI,0x2
00e26c25  4889d0                  MOV RAX,RDX
00e26c28  488d0ddf242c00          LEA RCX,[0x10e910e]
00e26c2f  e8cce56eff              CALL 0x00515200
00e26c34  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e26c3c  488d0c10                LEA RCX,[RAX + RDX*0x1]
00e26c40  4839ca                  CMP RDX,RCX
00e26c43  0f8da9000000            JGE 0x00e26cf2
00e26c49  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e26c51  4939c8                  CMP R8,RCX
00e26c54  0f82e2000000            JC 0x00e26d3c
00e26c5a  4883c202                ADD RDX,0x2
00e26c5e  6690                    NOP
00e26c60  4839ca                  CMP RDX,RCX
00e26c63  0f87cb000000            JA 0x00e26d34
00e26c69  488d70fe                LEA RSI,[RAX + -0x2]
00e26c6d  4989f0                  MOV R8,RSI
00e26c70  49f7d8                  NEG R8
00e26c73  49c1f83f                SAR R8,0x3f
00e26c77  4c21c2                  AND RDX,R8
00e26c7a  4c8b842490020000        MOV R8,qword ptr [RSP + 0x290]
00e26c82  4a8d3c02                LEA RDI,[RDX + R8*0x1]
00e26c86  488b942440060000        MOV RDX,qword ptr [RSP + 0x640]
00e26c8e  4c8b82c8000000          MOV R8,qword ptr [RDX + 0xc8]
00e26c95  488b82d0000000          MOV RAX,qword ptr [RDX + 0xd0]
00e26c9c  498b5018                MOV RDX,qword ptr [R8 + 0x18]
00e26ca0  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e26ca8  488b8c2450060000        MOV RCX,qword ptr [RSP + 0x650]
00e26cb0  ffd2                    CALL RDX
00e26cb2  4885ff                  TEST RDI,RDI
00e26cb5  751a                    JNZ 0x00e26cd1
00e26cb7  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e26cbf  48ffc9                  DEC RCX
00e26cc2  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e26cca  4839ca                  CMP RDX,RCX
00e26ccd  7345                    JNC 0x00e26d14
00e26ccf  eb5e                    JMP 0x00e26d2f
00e26cd1  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e26cd9  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e26ce1  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e26ce9  4881c430060000          ADD RSP,0x630
00e26cf0  5d                      POP RBP
00e26cf1  c3                      RET
00e26cf2  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e26cfa  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e26d02  eb10                    JMP 0x00e26d14
00e26d04  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e26d0c  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e26d14  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e26d1c  4889cb                  MOV RBX,RCX
00e26d1f  4889d1                  MOV RCX,RDX
00e26d22  31ff                    XOR EDI,EDI
00e26d24  31f6                    XOR ESI,ESI
00e26d26  4881c430060000          ADD RSP,0x630
00e26d2d  5d                      POP RBP
00e26d2e  c3                      RET
00e26d2f  e8acd364ff              CALL 0x004740e0
00e26d34  4889d0                  MOV RAX,RDX
00e26d37  e8e4d364ff              CALL 0x00474120
00e26d3c  4c89c2                  MOV RDX,R8
00e26d3f  90                      NOP
00e26d40  e85bd364ff              CALL 0x004740a0
00e26d45  e8d6d364ff              CALL 0x00474120
00e26d4a  4983c110                ADD R9,0x10
00e26d4e  48ffc0                  INC RAX
00e26d51  4c39c0                  CMP RAX,R8
00e26d54  0f8d37010000            JGE 0x00e26e91
00e26d5a  4d8b11                  MOV R10,qword ptr [R9]
00e26d5d  0f1f00                  NOP dword ptr [RAX]
00e26d60  4d85d2                  TEST R10,R10
00e26d63  0f841c010000            JZ 0x00e26e85
00e26d69  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e26d71  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e26d79  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e26d7d  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e26d81  4181fbb8cd7807          CMP R11D,0x778cdb8
00e26d88  757b                    JNZ 0x00e26e05
00e26d8a  4c8d1d2f371100          LEA R11,[0xf3a4c0]
00e26d91  4d39da                  CMP R10,R11
00e26d94  755e                    JNZ 0x00e26df4
00e26d96  498b1424                MOV RDX,qword ptr [R12]
00e26d9a  4d8b442408              MOV R8,qword ptr [R12 + 0x8]
00e26d9f  31c0                    XOR EAX,EAX
00e26da1  4889fb                  MOV RBX,RDI
00e26da4  4889f1                  MOV RCX,RSI
00e26da7  4889d7                  MOV RDI,RDX
00e26daa  4c89c6                  MOV RSI,R8
00e26dad  e8ce2663ff              CALL 0x00459480
00e26db2  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e26dba  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e26dc2  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e26dca  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e26dd2  4c8d1d275a1600          LEA R11,[0xf8c800]
00e26dd9  4889de                  MOV RSI,RBX
00e26ddc  4889c7                  MOV RDI,RAX
00e26ddf  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e26de7  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e26def  e956ffffff              JMP 0x00e26d4a
00e26df4  4c8d1d055a1600          LEA R11,[0xf8c800]
00e26dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e26e00  e945ffffff              JMP 0x00e26d4a
00e26e05  4181fba495a138          CMP R11D,0x38a195a4
00e26e0c  756a                    JNZ 0x00e26e78
00e26e0e  4c8d1deb591600          LEA R11,[0xf8c800]
00e26e15  4d39da                  CMP R10,R11
00e26e18  0f852cffffff            JNZ 0x00e26d4a
00e26e1e  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00e26e26  4889bc2490020000        MOV qword ptr [RSP + 0x290],RDI
00e26e2e  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e26e36  488d7fe0                LEA RDI,[RDI + -0x20]
00e26e3a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e26e40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e26e45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e26e4a  e83cd564ff              CALL 0x0047438b
00e26e4f  488b6d00                MOV RBP,qword ptr [RBP]
00e26e53  4c89d8                  MOV RAX,R11
00e26e56  4c89e3                  MOV RBX,R12
00e26e59  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e26e61  e85ad35eff              CALL 0x004141c0
00e26e66  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e26e6e  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e26e76  eb4e                    JMP 0x00e26ec6
00e26e78  4c8d1d81591600          LEA R11,[0xf8c800]
00e26e7f  90                      NOP
00e26e80  e9c5feffff              JMP 0x00e26d4a
00e26e85  4c8d1d74591600          LEA R11,[0xf8c800]
00e26e8c  e9b9feffff              JMP 0x00e26d4a
00e26e91  4989f8                  MOV R8,RDI
00e26e94  e91afdffff              JMP 0x00e26bb3
00e26e99  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e26ea1  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e26ea9  488d842450030000        LEA RAX,[RSP + 0x350]
00e26eb1  e8aad55eff              CALL 0x00414460
00e26eb6  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e26ebe  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e26ec6  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e26ecf  7461                    JZ 0x00e26f32
00e26ed1  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e26ed9  4c8b02                  MOV R8,qword ptr [RDX]
00e26edc  0f1f4000                NOP dword ptr [RAX]
00e26ee0  4d85c0                  TEST R8,R8
00e26ee3  7442                    JZ 0x00e26f27
00e26ee5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e26eed  7526                    JNZ 0x00e26f15
00e26eef  4c8d0dca351100          LEA R9,[0xf3a4c0]
00e26ef6  4d39c8                  CMP R8,R9
00e26ef9  7521                    JNZ 0x00e26f1c
00e26efb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e26eff  488b3a                  MOV RDI,qword ptr [RDX]
00e26f02  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e26f06  4889cb                  MOV RBX,RCX
00e26f09  4889c1                  MOV RCX,RAX
00e26f0c  31c0                    XOR EAX,EAX
00e26f0e  e86d2563ff              CALL 0x00459480
00e26f13  eb84                    JMP 0x00e26e99
00e26f15  4c8d0da4351100          LEA R9,[0xf3a4c0]
00e26f1c  4889c3                  MOV RBX,RAX
00e26f1f  4889c8                  MOV RAX,RCX
00e26f22  e972ffffff              JMP 0x00e26e99
00e26f27  4889c3                  MOV RBX,RAX
00e26f2a  4889c8                  MOV RAX,RCX
00e26f2d  e967ffffff              JMP 0x00e26e99
00e26f32  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e26f3a  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e26f42  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e26f4a  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e26f52  4c8d1da7581600          LEA R11,[0xf8c800]
00e26f59  4889c6                  MOV RSI,RAX
00e26f5c  4889cf                  MOV RDI,RCX
00e26f5f  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00e26f67  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e26f6f  e9d6fdffff              JMP 0x00e26d4a
00e26f74  31c0                    XOR EAX,EAX
00e26f76  4889c1                  MOV RCX,RAX
00e26f79  e8e2d064ff              CALL 0x00474060
00e26f7e  4889f9                  MOV RCX,RDI
00e26f81  e85ad164ff              CALL 0x004740e0
00e26f86  4c8d4101                LEA R8,[RCX + 0x1]
00e26f8a  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e26f8f  0f86bb210000            JBE 0x00e29150
00e26f95  4c89842438020000        MOV qword ptr [RSP + 0x238],R8
00e26f9d  4c8b0a                  MOV R9,qword ptr [RDX]
00e26fa0  4d8b5110                MOV R10,qword ptr [R9 + 0x10]
00e26fa4  4d85d2                  TEST R10,R10
00e26fa7  7465                    JZ 0x00e2700e
00e26fa9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e26fad  4d8b4918                MOV R9,qword ptr [R9 + 0x18]
00e26fb1  4181fbb8cd7807          CMP R11D,0x778cdb8
00e26fb8  751b                    JNZ 0x00e26fd5
00e26fba  4c8d1dff341100          LEA R11,[0xf3a4c0]
00e26fc1  4d39da                  CMP R10,R11
00e26fc4  7506                    JNZ 0x00e26fcc
00e26fc6  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e26fca  eb54                    JMP 0x00e27020
00e26fcc  4c8d1d0d301000          LEA R11,[0xf29fe0]
00e26fd3  eb40                    JMP 0x00e27015
00e26fd5  4181fb76de990d          CMP R11D,0xd99de76
00e26fdc  7527                    JNZ 0x00e27005
00e26fde  4c8d1dfb2f1000          LEA R11,[0xf29fe0]
00e26fe5  4d39da                  CMP R10,R11
00e26fe8  752b                    JNZ 0x00e27015
00e26fea  4d8b11                  MOV R10,qword ptr [R9]
00e26fed  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e26ff1  4c898c2460020000        MOV qword ptr [RSP + 0x260],R9
00e26ff9  31c9                    XOR ECX,ECX
00e26ffb  31db                    XOR EBX,EBX
00e26ffd  31f6                    XOR ESI,ESI
00e26fff  90                      NOP
00e27000  e9071f0000              JMP 0x00e28f0c
00e27005  4c8d1dd42f1000          LEA R11,[0xf29fe0]
00e2700c  eb07                    JMP 0x00e27015
00e2700e  4c8d1dcb2f1000          LEA R11,[0xf29fe0]
00e27015  4c8d1da4341100          LEA R11,[0xf3a4c0]
00e2701c  4531c9                  XOR R9D,R9D
00e2701f  90                      NOP
00e27020  4d39c1                  CMP R9,R8
00e27023  0f8ea8000000            JLE 0x00e270d1
00e27029  4c89c1                  MOV RCX,R8
00e2702c  4929c0                  SUB R8,RAX
00e2702f  4983c0fc                ADD R8,-0x4
00e27033  4983f832                CMP R8,0x32
00e27037  0f8f90000000            JG 0x00e270cd
00e2703d  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27042  0f86af1e0000            JBE 0x00e28ef7
00e27048  4c8b02                  MOV R8,qword ptr [RDX]
00e2704b  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e2704f  4d85c9                  TEST R9,R9
00e27052  7467                    JZ 0x00e270bb
00e27054  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27058  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e2705c  0f1f4000                NOP dword ptr [RAX]
00e27060  4181fab8cd7807          CMP R10D,0x778cdb8
00e27067  751a                    JNZ 0x00e27083
00e27069  4d39d9                  CMP R9,R11
00e2706c  750c                    JNZ 0x00e2707a
00e2706e  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27072  4d8b00                  MOV R8,qword ptr [R8]
00e27075  e9150a0000              JMP 0x00e27a8f
00e2707a  4c8d155f2f1000          LEA R10,[0xf29fe0]
00e27081  eb3f                    JMP 0x00e270c2
00e27083  4181fa76de990d          CMP R10D,0xd99de76
00e2708a  7526                    JNZ 0x00e270b2
00e2708c  4c8d154d2f1000          LEA R10,[0xf29fe0]
00e27093  4d39d1                  CMP R9,R10
00e27096  752a                    JNZ 0x00e270c2
00e27098  4d8b08                  MOV R9,qword ptr [R8]
00e2709b  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e2709f  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e270a7  31db                    XOR EBX,EBX
00e270a9  31f6                    XOR ESI,ESI
00e270ab  31ff                    XOR EDI,EDI
00e270ad  e90f1c0000              JMP 0x00e28cc1
00e270b2  4c8d15272f1000          LEA R10,[0xf29fe0]
00e270b9  eb07                    JMP 0x00e270c2
00e270bb  4c8d151e2f1000          LEA R10,[0xf29fe0]
00e270c2  4531c9                  XOR R9D,R9D
00e270c5  4531c0                  XOR R8D,R8D
00e270c8  e9c2090000              JMP 0x00e27a8f
00e270cd  31db                    XOR EBX,EBX
00e270cf  eb05                    JMP 0x00e270d6
00e270d1  4c89c1                  MOV RCX,R8
00e270d4  31db                    XOR EBX,EBX
00e270d6  84db                    TEST BL,BL
00e270d8  0f85a8feffff            JNZ 0x00e26f86
00e270de  6690                    NOP
00e270e0  e901f5ffff              JMP 0x00e265e6
00e270e5  4889da                  MOV RDX,RBX
00e270e8  e9e5f7ffff              JMP 0x00e268d2
00e270ed  4889f1                  MOV RCX,RSI
00e270f0  e82bd064ff              CALL 0x00474120
00e270f5  4983c010                ADD R8,0x10
00e270f9  48ffc1                  INC RCX
00e270fc  0f1f4000                NOP dword ptr [RAX]
00e27100  4839d1                  CMP RCX,RDX
00e27103  0f8d2c010000            JGE 0x00e27235
00e27109  4d8b18                  MOV R11,qword ptr [R8]
00e2710c  4d85db                  TEST R11,R11
00e2710f  0f8414010000            JZ 0x00e27229
00e27115  4c89842418030000        MOV qword ptr [RSP + 0x318],R8
00e2711d  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e27125  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e27129  4d8b6808                MOV R13,qword ptr [R8 + 0x8]
00e2712d  4181fcb8cd7807          CMP R12D,0x778cdb8
00e27134  7574                    JNZ 0x00e271aa
00e27136  4d39cb                  CMP R11,R9
00e27139  7563                    JNZ 0x00e2719e
00e2713b  498b5500                MOV RDX,qword ptr [R13]
00e2713f  4d8b4508                MOV R8,qword ptr [R13 + 0x8]
00e27143  31c0                    XOR EAX,EAX
00e27145  4889fb                  MOV RBX,RDI
00e27148  4889f1                  MOV RCX,RSI
00e2714b  4889d7                  MOV RDI,RDX
00e2714e  4c89c6                  MOV RSI,R8
00e27151  e82a2363ff              CALL 0x00459480
00e27156  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e2715e  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e27166  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e2716e  4c8d0d4b331100          LEA R9,[0xf3a4c0]
00e27175  4c8d15642e1000          LEA R10,[0xf29fe0]
00e2717c  4c8d257d561600          LEA R12,[0xf8c800]
00e27183  4889de                  MOV RSI,RBX
00e27186  4889c7                  MOV RDI,RAX
00e27189  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e27191  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e27199  e957ffffff              JMP 0x00e270f5
00e2719e  4c8d255b561600          LEA R12,[0xf8c800]
00e271a5  e94bffffff              JMP 0x00e270f5
00e271aa  4181fca495a138          CMP R12D,0x38a195a4
00e271b1  756a                    JNZ 0x00e2721d
00e271b3  4c8d2546561600          LEA R12,[0xf8c800]
00e271ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e271c0  4d39e3                  CMP R11,R12
00e271c3  0f852cffffff            JNZ 0x00e270f5
00e271c9  4889b424b8010000        MOV qword ptr [RSP + 0x1b8],RSI
00e271d1  4889bc2498020000        MOV qword ptr [RSP + 0x298],RDI
00e271d9  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e271e1  488d7fe0                LEA RDI,[RDI + -0x20]
00e271e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e271ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00e271ef  e897d164ff              CALL 0x0047438b
00e271f4  488b6d00                MOV RBP,qword ptr [RBP]
00e271f8  4c89e0                  MOV RAX,R12
00e271fb  4c89eb                  MOV RBX,R13
00e271fe  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e27206  e8b5cf5eff              CALL 0x004141c0
00e2720b  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e27213  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e2721b  eb4d                    JMP 0x00e2726a
00e2721d  4c8d25dc551600          LEA R12,[0xf8c800]
00e27224  e9ccfeffff              JMP 0x00e270f5
00e27229  4c8d25d0551600          LEA R12,[0xf8c800]
00e27230  e9c0feffff              JMP 0x00e270f5
00e27235  4889fa                  MOV RDX,RDI
00e27238  e987f6ffff              JMP 0x00e268c4
00e2723d  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e27245  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e2724d  488d842450030000        LEA RAX,[RSP + 0x350]
00e27255  e806d25eff              CALL 0x00414460
00e2725a  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e27262  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e2726a  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e27273  745d                    JZ 0x00e272d2
00e27275  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2727d  4c8b02                  MOV R8,qword ptr [RDX]
00e27280  4d85c0                  TEST R8,R8
00e27283  7442                    JZ 0x00e272c7
00e27285  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2728d  7526                    JNZ 0x00e272b5
00e2728f  4c8d0d2a321100          LEA R9,[0xf3a4c0]
00e27296  4d39c8                  CMP R8,R9
00e27299  7521                    JNZ 0x00e272bc
00e2729b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2729f  488b3a                  MOV RDI,qword ptr [RDX]
00e272a2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e272a6  4889cb                  MOV RBX,RCX
00e272a9  4889c1                  MOV RCX,RAX
00e272ac  31c0                    XOR EAX,EAX
00e272ae  e8cd2163ff              CALL 0x00459480
00e272b3  eb88                    JMP 0x00e2723d
00e272b5  4c8d0d04321100          LEA R9,[0xf3a4c0]
00e272bc  4889c3                  MOV RBX,RAX
00e272bf  4889c8                  MOV RAX,RCX
00e272c2  e976ffffff              JMP 0x00e2723d
00e272c7  4889c3                  MOV RBX,RAX
00e272ca  4889c8                  MOV RAX,RCX
00e272cd  e96bffffff              JMP 0x00e2723d
00e272d2  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e272da  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e272e2  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e272ea  4c8d0dcf311100          LEA R9,[0xf3a4c0]
00e272f1  4c8d15e82c1000          LEA R10,[0xf29fe0]
00e272f8  4c8d2501551600          LEA R12,[0xf8c800]
00e272ff  4889c6                  MOV RSI,RAX
00e27302  4889cf                  MOV RDI,RCX
00e27305  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e2730d  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e27315  e9dbfdffff              JMP 0x00e270f5
00e2731a  31c0                    XOR EAX,EAX
00e2731c  4889c1                  MOV RCX,RAX
00e2731f  90                      NOP
00e27320  e83bcd64ff              CALL 0x00474060
00e27325  4983c010                ADD R8,0x10
00e27329  48ffc1                  INC RCX
00e2732c  4839d1                  CMP RCX,RDX
00e2732f  0f8d3c010000            JGE 0x00e27471
00e27335  4d8b10                  MOV R10,qword ptr [R8]
00e27338  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e27340  4d85d2                  TEST R10,R10
00e27343  0f841c010000            JZ 0x00e27465
00e27349  4c89842418030000        MOV qword ptr [RSP + 0x318],R8
00e27351  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e27359  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e2735d  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e27361  4181fbb8cd7807          CMP R11D,0x778cdb8
00e27368  7576                    JNZ 0x00e273e0
00e2736a  4c8d1d4f311100          LEA R11,[0xf3a4c0]
00e27371  4d39da                  CMP R10,R11
00e27374  755d                    JNZ 0x00e273d3
00e27376  498b1424                MOV RDX,qword ptr [R12]
00e2737a  4d8b442408              MOV R8,qword ptr [R12 + 0x8]
00e2737f  31c0                    XOR EAX,EAX
00e27381  4889fb                  MOV RBX,RDI
00e27384  4889f1                  MOV RCX,RSI
00e27387  4889d7                  MOV RDI,RDX
00e2738a  4c89c6                  MOV RSI,R8
00e2738d  e8ee2063ff              CALL 0x00459480
00e27392  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e2739a  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e273a2  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e273aa  4c8d0d2f2c1000          LEA R9,[0xf29fe0]
00e273b1  4c8d1d48541600          LEA R11,[0xf8c800]
00e273b8  4889de                  MOV RSI,RBX
00e273bb  4889c7                  MOV RDI,RAX
00e273be  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e273c6  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e273ce  e952ffffff              JMP 0x00e27325
00e273d3  4c8d1d26541600          LEA R11,[0xf8c800]
00e273da  e946ffffff              JMP 0x00e27325
00e273e0  4181fba495a138          CMP R11D,0x38a195a4
00e273e7  756f                    JNZ 0x00e27458
00e273e9  4c8d1d10541600          LEA R11,[0xf8c800]
00e273f0  4d39da                  CMP R10,R11
00e273f3  0f852cffffff            JNZ 0x00e27325
00e273f9  4889b424c0010000        MOV qword ptr [RSP + 0x1c0],RSI
00e27401  4889bc24a0020000        MOV qword ptr [RSP + 0x2a0],RDI
00e27409  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e27411  488d7fe0                LEA RDI,[RDI + -0x20]
00e27415  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2741e  6690                    NOP
00e27420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e27425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2742a  e85ccf64ff              CALL 0x0047438b
00e2742f  488b6d00                MOV RBP,qword ptr [RBP]
00e27433  4c89d8                  MOV RAX,R11
00e27436  4c89e3                  MOV RBX,R12
00e27439  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e27441  e87acd5eff              CALL 0x004141c0
00e27446  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e2744e  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e27456  eb5d                    JMP 0x00e274b5
00e27458  4c8d1da1531600          LEA R11,[0xf8c800]
00e2745f  90                      NOP
00e27460  e9c0feffff              JMP 0x00e27325
00e27465  4c8d1d94531600          LEA R11,[0xf8c800]
00e2746c  e9b4feffff              JMP 0x00e27325
00e27471  4c8d0d48301100          LEA R9,[0xf3a4c0]
00e27478  4889f2                  MOV RDX,RSI
00e2747b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e27480  e9a9f3ffff              JMP 0x00e2682e
00e27485  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e2748d  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e27495  488d842450030000        LEA RAX,[RSP + 0x350]
00e2749d  0f1f00                  NOP dword ptr [RAX]
00e274a0  e8bbcf5eff              CALL 0x00414460
00e274a5  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e274ad  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e274b5  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e274be  6690                    NOP
00e274c0  7465                    JZ 0x00e27527
00e274c2  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e274ca  4c8b02                  MOV R8,qword ptr [RDX]
00e274cd  4d85c0                  TEST R8,R8
00e274d0  744a                    JZ 0x00e2751c
00e274d2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e274da  752e                    JNZ 0x00e2750a
00e274dc  4c8d0ddd2f1100          LEA R9,[0xf3a4c0]
00e274e3  4d39c8                  CMP R8,R9
00e274e6  7529                    JNZ 0x00e27511
00e274e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e274ec  488b3a                  MOV RDI,qword ptr [RDX]
00e274ef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e274f3  4889cb                  MOV RBX,RCX
00e274f6  4889c1                  MOV RCX,RAX
00e274f9  31c0                    XOR EAX,EAX
00e274fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e27500  e87b1f63ff              CALL 0x00459480
00e27505  e97bffffff              JMP 0x00e27485
00e2750a  4c8d0daf2f1100          LEA R9,[0xf3a4c0]
00e27511  4889c3                  MOV RBX,RAX
00e27514  4889c8                  MOV RAX,RCX
00e27517  e969ffffff              JMP 0x00e27485
00e2751c  4889c3                  MOV RBX,RAX
00e2751f  4889c8                  MOV RAX,RCX
00e27522  e95effffff              JMP 0x00e27485
00e27527  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e2752f  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e27537  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e2753f  4c8d0d9a2a1000          LEA R9,[0xf29fe0]
00e27546  4c8d1db3521600          LEA R11,[0xf8c800]
00e2754d  4889c6                  MOV RSI,RAX
00e27550  4889cf                  MOV RDI,RCX
00e27553  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e2755b  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e27563  e9bdfdffff              JMP 0x00e27325
00e27568  31c0                    XOR EAX,EAX
00e2756a  4889c1                  MOV RCX,RAX
00e2756d  e8eeca64ff              CALL 0x00474060
00e27572  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e2757a  488bbc2480010000        MOV RDI,qword ptr [RSP + 0x180]
00e27582  4889c6                  MOV RSI,RAX
00e27585  4989d8                  MOV R8,RBX
00e27588  41b901000000            MOV R9D,0x1
00e2758e  4c89d0                  MOV RAX,R10
00e27591  4c89db                  MOV RBX,R11
00e27594  e8e7d36eff              CALL 0x00514980
00e27599  e882875eff              CALL 0x0040fd20
00e2759e  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e275a6  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e275ab  7651                    JBE 0x00e275fe
00e275ad  488b13                  MOV RDX,qword ptr [RBX]
00e275b0  4c8d05092f1100          LEA R8,[0xf3a4c0]
00e275b7  4c894210                MOV qword ptr [RDX + 0x10],R8
00e275bb  4c8b8c2478010000        MOV R9,qword ptr [RSP + 0x178]
00e275c3  4c8b942480010000        MOV R10,qword ptr [RSP + 0x180]
00e275cb  4d29d1                  SUB R9,R10
00e275ce  4c8b942438020000        MOV R10,qword ptr [RSP + 0x238]
00e275d6  4d01d1                  ADD R9,R10
00e275d9  833d0020470100          CMP dword ptr [0x022995e0],0x0
00e275e0  7410                    JZ 0x00e275f2
00e275e2  e8d9c664ff              CALL 0x00473cc0
00e275e7  498903                  MOV qword ptr [R11],RAX
00e275ea  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00e275ee  4d895308                MOV qword ptr [R11 + 0x8],R10
00e275f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e275f6  4c89c8                  MOV RAX,R9
00e275f9  e98ff1ffff              JMP 0x00e2678d
00e275fe  31c0                    XOR EAX,EAX
00e27600  4889c1                  MOV RCX,RAX
00e27603  e858ca64ff              CALL 0x00474060
00e27608  4983c310                ADD R11,0x10
00e2760c  48ffc1                  INC RCX
00e2760f  4c39d1                  CMP RCX,R10
00e27612  0f8d39010000            JGE 0x00e27751
00e27618  4d8b2b                  MOV R13,qword ptr [R11]
00e2761b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e27620  4d85ed                  TEST R13,R13
00e27623  0f841c010000            JZ 0x00e27745
00e27629  4c899c2418030000        MOV qword ptr [RSP + 0x318],R11
00e27631  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e27639  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e2763d  4d8b4308                MOV R8,qword ptr [R11 + 0x8]
00e27641  4181ffb8cd7807          CMP R15D,0x778cdb8
00e27648  757b                    JNZ 0x00e276c5
00e2764a  4c8d3d6f2e1100          LEA R15,[0xf3a4c0]
00e27651  4d39fd                  CMP R13,R15
00e27654  7563                    JNZ 0x00e276b9
00e27656  498b10                  MOV RDX,qword ptr [R8]
00e27659  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e2765d  31c0                    XOR EAX,EAX
00e2765f  4889fb                  MOV RBX,RDI
00e27662  4889f1                  MOV RCX,RSI
00e27665  4889d7                  MOV RDI,RDX
00e27668  4c89c6                  MOV RSI,R8
00e2766b  e8101e63ff              CALL 0x00459480
00e27670  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e27678  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e27680  4c8b942460020000        MOV R10,qword ptr [RSP + 0x260]
00e27688  4c8b9c2418030000        MOV R11,qword ptr [RSP + 0x318]
00e27690  4c8d2549291000          LEA R12,[0xf29fe0]
00e27697  4c8d3d62511600          LEA R15,[0xf8c800]
00e2769e  4889de                  MOV RSI,RBX
00e276a1  4889c7                  MOV RDI,RAX
00e276a4  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e276ac  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e276b4  e94fffffff              JMP 0x00e27608
00e276b9  4c8d3d40511600          LEA R15,[0xf8c800]
00e276c0  e943ffffff              JMP 0x00e27608
00e276c5  4181ffa495a138          CMP R15D,0x38a195a4
00e276cc  756a                    JNZ 0x00e27738
00e276ce  4c8d3d2b511600          LEA R15,[0xf8c800]
00e276d5  4d39fd                  CMP R13,R15
00e276d8  0f852affffff            JNZ 0x00e27608
00e276de  4889b424c8010000        MOV qword ptr [RSP + 0x1c8],RSI
00e276e6  4889bc24a8020000        MOV qword ptr [RSP + 0x2a8],RDI
00e276ee  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e276f6  488d7fe0                LEA RDI,[RDI + -0x20]
00e276fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e27700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e27705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2770a  e87ccc64ff              CALL 0x0047438b
00e2770f  488b6d00                MOV RBP,qword ptr [RBP]
00e27713  4c89f8                  MOV RAX,R15
00e27716  4c89c3                  MOV RBX,R8
00e27719  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e27721  e89aca5eff              CALL 0x004141c0
00e27726  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00e2772e  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e27736  eb51                    JMP 0x00e27789
00e27738  4c8d3dc1501600          LEA R15,[0xf8c800]
00e2773f  90                      NOP
00e27740  e9c3feffff              JMP 0x00e27608
00e27745  4c8d3db4501600          LEA R15,[0xf8c800]
00e2774c  e9b7feffff              JMP 0x00e27608
00e27751  4989f3                  MOV R11,RSI
00e27754  4989fa                  MOV R10,RDI
00e27757  e916feffff              JMP 0x00e27572
00e2775c  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e27764  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e2776c  488d842450030000        LEA RAX,[RSP + 0x350]
00e27774  e8e7cc5eff              CALL 0x00414460
00e27779  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e27781  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e27789  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e27792  745e                    JZ 0x00e277f2
00e27794  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2779c  4c8b02                  MOV R8,qword ptr [RDX]
00e2779f  90                      NOP
00e277a0  4d85c0                  TEST R8,R8
00e277a3  7442                    JZ 0x00e277e7
00e277a5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e277ad  7526                    JNZ 0x00e277d5
00e277af  4c8d0d0a2d1100          LEA R9,[0xf3a4c0]
00e277b6  4d39c8                  CMP R8,R9
00e277b9  7521                    JNZ 0x00e277dc
00e277bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e277bf  488b3a                  MOV RDI,qword ptr [RDX]
00e277c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e277c6  4889cb                  MOV RBX,RCX
00e277c9  4889c1                  MOV RCX,RAX
00e277cc  31c0                    XOR EAX,EAX
00e277ce  e8ad1c63ff              CALL 0x00459480
00e277d3  eb87                    JMP 0x00e2775c
00e277d5  4c8d0de42c1100          LEA R9,[0xf3a4c0]
00e277dc  4889c3                  MOV RBX,RAX
00e277df  4889c8                  MOV RAX,RCX
00e277e2  e975ffffff              JMP 0x00e2775c
00e277e7  4889c3                  MOV RBX,RAX
00e277ea  4889c8                  MOV RAX,RCX
00e277ed  e96affffff              JMP 0x00e2775c
00e277f2  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e277fa  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e27802  4c8b942460020000        MOV R10,qword ptr [RSP + 0x260]
00e2780a  4c8b9c2418030000        MOV R11,qword ptr [RSP + 0x318]
00e27812  4c8d25c7271000          LEA R12,[0xf29fe0]
00e27819  4c8d3de04f1600          LEA R15,[0xf8c800]
00e27820  4889c6                  MOV RSI,RAX
00e27823  4889cf                  MOV RDI,RCX
00e27826  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e2782e  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e27836  e9cdfdffff              JMP 0x00e27608
00e2783b  31c0                    XOR EAX,EAX
00e2783d  4889c1                  MOV RCX,RAX
00e27840  e81bc864ff              CALL 0x00474060
00e27845  e8d6c864ff              CALL 0x00474120
00e2784a  4889f2                  MOV RDX,RSI
00e2784d  e84ec864ff              CALL 0x004740a0
00e27852  4983c110                ADD R9,0x10
00e27856  48ffc3                  INC RBX
00e27859  0f1f8000000000          NOP dword ptr [RAX]
00e27860  4c39c3                  CMP RBX,R8
00e27863  0f8d2e010000            JGE 0x00e27997
00e27869  4d8b21                  MOV R12,qword ptr [R9]
00e2786c  4d85e4                  TEST R12,R12
00e2786f  0f8416010000            JZ 0x00e2798b
00e27875  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e2787d  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e27885  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e2788a  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e2788e  4181fdb8cd7807          CMP R13D,0x778cdb8
00e27895  757b                    JNZ 0x00e27912
00e27897  4d39dc                  CMP R12,R11
00e2789a  756a                    JNZ 0x00e27906
00e2789c  498b17                  MOV RDX,qword ptr [R15]
00e2789f  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e278a3  31c0                    XOR EAX,EAX
00e278a5  4889fb                  MOV RBX,RDI
00e278a8  4889f1                  MOV RCX,RSI
00e278ab  4889d7                  MOV RDI,RDX
00e278ae  4c89c6                  MOV RSI,R8
00e278b1  e8ca1b63ff              CALL 0x00459480
00e278b6  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e278be  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e278c6  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e278ce  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e278d6  4c8d1503271000          LEA R10,[0xf29fe0]
00e278dd  4c8d1ddc2b1100          LEA R11,[0xf3a4c0]
00e278e4  4c8d2d154f1600          LEA R13,[0xf8c800]
00e278eb  4889de                  MOV RSI,RBX
00e278ee  4889c7                  MOV RDI,RAX
00e278f1  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e278f9  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e27901  e94cffffff              JMP 0x00e27852
00e27906  4c8d2df34e1600          LEA R13,[0xf8c800]
00e2790d  e940ffffff              JMP 0x00e27852
00e27912  4181fda495a138          CMP R13D,0x38a195a4
00e27919  7564                    JNZ 0x00e2797f
00e2791b  4c8d2dde4e1600          LEA R13,[0xf8c800]
00e27922  4d39ec                  CMP R12,R13
00e27925  0f8527ffffff            JNZ 0x00e27852
00e2792b  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00e27933  4889bc24b0020000        MOV qword ptr [RSP + 0x2b0],RDI
00e2793b  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e27943  488d7fe0                LEA RDI,[RDI + -0x20]
00e27947  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e2794c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e27951  e835ca64ff              CALL 0x0047438b
00e27956  488b6d00                MOV RBP,qword ptr [RBP]
00e2795a  4c89e8                  MOV RAX,R13
00e2795d  4c89fb                  MOV RBX,R15
00e27960  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e27968  e853c85eff              CALL 0x004141c0
00e2796d  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e27975  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e2797d  eb4d                    JMP 0x00e279cc
00e2797f  4c8d2d7a4e1600          LEA R13,[0xf8c800]
00e27986  e9c7feffff              JMP 0x00e27852
00e2798b  4c8d2d6e4e1600          LEA R13,[0xf8c800]
00e27992  e9bbfeffff              JMP 0x00e27852
00e27997  4989f8                  MOV R8,RDI
00e2799a  e9ccecffff              JMP 0x00e2666b
00e2799f  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e279a7  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e279af  488d842450030000        LEA RAX,[RSP + 0x350]
00e279b7  e8a4ca5eff              CALL 0x00414460
00e279bc  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e279c4  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e279cc  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e279d5  745d                    JZ 0x00e27a34
00e279d7  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e279df  4c8b02                  MOV R8,qword ptr [RDX]
00e279e2  4d85c0                  TEST R8,R8
00e279e5  7442                    JZ 0x00e27a29
00e279e7  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e279ef  7526                    JNZ 0x00e27a17
00e279f1  4c8d0dc82a1100          LEA R9,[0xf3a4c0]
00e279f8  4d39c8                  CMP R8,R9
00e279fb  7521                    JNZ 0x00e27a1e
00e279fd  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e27a01  488b3a                  MOV RDI,qword ptr [RDX]
00e27a04  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e27a08  4889cb                  MOV RBX,RCX
00e27a0b  4889c1                  MOV RCX,RAX
00e27a0e  31c0                    XOR EAX,EAX
00e27a10  e86b1a63ff              CALL 0x00459480
00e27a15  eb88                    JMP 0x00e2799f
00e27a17  4c8d0da22a1100          LEA R9,[0xf3a4c0]
00e27a1e  4889c3                  MOV RBX,RAX
00e27a21  4889c8                  MOV RAX,RCX
00e27a24  e976ffffff              JMP 0x00e2799f
00e27a29  4889c3                  MOV RBX,RAX
00e27a2c  4889c8                  MOV RAX,RCX
00e27a2f  e96bffffff              JMP 0x00e2799f
00e27a34  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e27a3c  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e27a44  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e27a4c  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e27a54  4c8d1585251000          LEA R10,[0xf29fe0]
00e27a5b  4c8d1d5e2a1100          LEA R11,[0xf3a4c0]
00e27a62  4c8d2d974d1600          LEA R13,[0xf8c800]
00e27a69  4889c6                  MOV RSI,RAX
00e27a6c  4889cf                  MOV RDI,RCX
00e27a6f  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e27a77  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e27a7f  90                      NOP
00e27a80  e9cdfdffff              JMP 0x00e27852
00e27a85  31c0                    XOR EAX,EAX
00e27a87  4889c1                  MOV RCX,RAX
00e27a8a  e8d1c564ff              CALL 0x00474060
00e27a8f  4939c9                  CMP R9,RCX
00e27a92  0f8617120000            JBE 0x00e28caf
00e27a98  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e27a9d  0f1f00                  NOP dword ptr [RAX]
00e27aa0  4180f861                CMP R8B,0x61
00e27aa4  0f8290000000            JC 0x00e27b3a
00e27aaa  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27aaf  0f86f0110000            JBE 0x00e28ca5
00e27ab5  4c8b02                  MOV R8,qword ptr [RDX]
00e27ab8  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27abc  0f1f4000                NOP dword ptr [RAX]
00e27ac0  4d85c9                  TEST R9,R9
00e27ac3  7463                    JZ 0x00e27b28
00e27ac5  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27ac9  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27acd  4181fab8cd7807          CMP R10D,0x778cdb8
00e27ad4  751a                    JNZ 0x00e27af0
00e27ad6  4d39d9                  CMP R9,R11
00e27ad9  750c                    JNZ 0x00e27ae7
00e27adb  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27adf  4d8b00                  MOV R8,qword ptr [R8]
00e27ae2  e95e0f0000              JMP 0x00e28a45
00e27ae7  4c8d15f2241000          LEA R10,[0xf29fe0]
00e27aee  eb3f                    JMP 0x00e27b2f
00e27af0  4181fa76de990d          CMP R10D,0xd99de76
00e27af7  7526                    JNZ 0x00e27b1f
00e27af9  4c8d15e0241000          LEA R10,[0xf29fe0]
00e27b00  4d39d1                  CMP R9,R10
00e27b03  752a                    JNZ 0x00e27b2f
00e27b05  4d8b08                  MOV R9,qword ptr [R8]
00e27b08  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27b0c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27b14  31db                    XOR EBX,EBX
00e27b16  31f6                    XOR ESI,ESI
00e27b18  31ff                    XOR EDI,EDI
00e27b1a  e94e0f0000              JMP 0x00e28a6d
00e27b1f  4c8d15ba241000          LEA R10,[0xf29fe0]
00e27b26  eb07                    JMP 0x00e27b2f
00e27b28  4c8d15b1241000          LEA R10,[0xf29fe0]
00e27b2f  4531c9                  XOR R9D,R9D
00e27b32  4531c0                  XOR R8D,R8D
00e27b35  e90b0f0000              JMP 0x00e28a45
00e27b3a  31db                    XOR EBX,EBX
00e27b3c  0f1f4000                NOP dword ptr [RAX]
00e27b40  84db                    TEST BL,BL
00e27b42  740a                    JZ 0x00e27b4e
00e27b44  bb01000000              MOV EBX,0x1
00e27b49  e932010000              JMP 0x00e27c80
00e27b4e  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27b53  0f86de0e0000            JBE 0x00e28a37
00e27b59  4c8b02                  MOV R8,qword ptr [RDX]
00e27b5c  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27b60  4d85c9                  TEST R9,R9
00e27b63  7463                    JZ 0x00e27bc8
00e27b65  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27b69  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27b6d  4181fab8cd7807          CMP R10D,0x778cdb8
00e27b74  7517                    JNZ 0x00e27b8d
00e27b76  4d39d9                  CMP R9,R11
00e27b79  7509                    JNZ 0x00e27b84
00e27b7b  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27b7f  4d8b00                  MOV R8,qword ptr [R8]
00e27b82  eb51                    JMP 0x00e27bd5
00e27b84  4c8d1555241000          LEA R10,[0xf29fe0]
00e27b8b  eb42                    JMP 0x00e27bcf
00e27b8d  4181fa76de990d          CMP R10D,0xd99de76
00e27b94  7529                    JNZ 0x00e27bbf
00e27b96  4c8d1543241000          LEA R10,[0xf29fe0]
00e27b9d  0f1f00                  NOP dword ptr [RAX]
00e27ba0  4d39d1                  CMP R9,R10
00e27ba3  752a                    JNZ 0x00e27bcf
00e27ba5  4d8b08                  MOV R9,qword ptr [R8]
00e27ba8  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27bac  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27bb4  31db                    XOR EBX,EBX
00e27bb6  31f6                    XOR ESI,ESI
00e27bb8  31ff                    XOR EDI,EDI
00e27bba  e9420c0000              JMP 0x00e28801
00e27bbf  4c8d151a241000          LEA R10,[0xf29fe0]
00e27bc6  eb07                    JMP 0x00e27bcf
00e27bc8  4c8d1511241000          LEA R10,[0xf29fe0]
00e27bcf  4531c9                  XOR R9D,R9D
00e27bd2  4531c0                  XOR R8D,R8D
00e27bd5  4939c9                  CMP R9,RCX
00e27bd8  0f86110c0000            JBE 0x00e287ef
00e27bde  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e27be3  4180f841                CMP R8B,0x41
00e27be7  0f828d000000            JC 0x00e27c7a
00e27bed  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27bf2  0f86ed0b0000            JBE 0x00e287e5
00e27bf8  4c8b02                  MOV R8,qword ptr [RDX]
00e27bfb  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27bff  90                      NOP
00e27c00  4d85c9                  TEST R9,R9
00e27c03  7463                    JZ 0x00e27c68
00e27c05  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27c09  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27c0d  4181fab8cd7807          CMP R10D,0x778cdb8
00e27c14  751a                    JNZ 0x00e27c30
00e27c16  4d39d9                  CMP R9,R11
00e27c19  750c                    JNZ 0x00e27c27
00e27c1b  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27c1f  4d8b00                  MOV R8,qword ptr [R8]
00e27c22  e95e090000              JMP 0x00e28585
00e27c27  4c8d15b2231000          LEA R10,[0xf29fe0]
00e27c2e  eb3f                    JMP 0x00e27c6f
00e27c30  4181fa76de990d          CMP R10D,0xd99de76
00e27c37  7526                    JNZ 0x00e27c5f
00e27c39  4c8d15a0231000          LEA R10,[0xf29fe0]
00e27c40  4d39d1                  CMP R9,R10
00e27c43  752a                    JNZ 0x00e27c6f
00e27c45  4d8b08                  MOV R9,qword ptr [R8]
00e27c48  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27c4c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27c54  31db                    XOR EBX,EBX
00e27c56  31f6                    XOR ESI,ESI
00e27c58  31ff                    XOR EDI,EDI
00e27c5a  e94e090000              JMP 0x00e285ad
00e27c5f  4c8d157a231000          LEA R10,[0xf29fe0]
00e27c66  eb07                    JMP 0x00e27c6f
00e27c68  4c8d1571231000          LEA R10,[0xf29fe0]
00e27c6f  4531c9                  XOR R9D,R9D
00e27c72  4531c0                  XOR R8D,R8D
00e27c75  e90b090000              JMP 0x00e28585
00e27c7a  31db                    XOR EBX,EBX
00e27c7c  0f1f4000                NOP dword ptr [RAX]
00e27c80  84db                    TEST BL,BL
00e27c82  740a                    JZ 0x00e27c8e
00e27c84  bb01000000              MOV EBX,0x1
00e27c89  e932010000              JMP 0x00e27dc0
00e27c8e  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27c93  0f86de080000            JBE 0x00e28577
00e27c99  4c8b02                  MOV R8,qword ptr [RDX]
00e27c9c  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27ca0  4d85c9                  TEST R9,R9
00e27ca3  7463                    JZ 0x00e27d08
00e27ca5  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27ca9  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27cad  4181fab8cd7807          CMP R10D,0x778cdb8
00e27cb4  7517                    JNZ 0x00e27ccd
00e27cb6  4d39d9                  CMP R9,R11
00e27cb9  7509                    JNZ 0x00e27cc4
00e27cbb  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27cbf  4d8b00                  MOV R8,qword ptr [R8]
00e27cc2  eb51                    JMP 0x00e27d15
00e27cc4  4c8d1515231000          LEA R10,[0xf29fe0]
00e27ccb  eb42                    JMP 0x00e27d0f
00e27ccd  4181fa76de990d          CMP R10D,0xd99de76
00e27cd4  7529                    JNZ 0x00e27cff
00e27cd6  4c8d1503231000          LEA R10,[0xf29fe0]
00e27cdd  0f1f00                  NOP dword ptr [RAX]
00e27ce0  4d39d1                  CMP R9,R10
00e27ce3  752a                    JNZ 0x00e27d0f
00e27ce5  4d8b08                  MOV R9,qword ptr [R8]
00e27ce8  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27cec  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27cf4  31db                    XOR EBX,EBX
00e27cf6  31f6                    XOR ESI,ESI
00e27cf8  31ff                    XOR EDI,EDI
00e27cfa  e942060000              JMP 0x00e28341
00e27cff  4c8d15da221000          LEA R10,[0xf29fe0]
00e27d06  eb07                    JMP 0x00e27d0f
00e27d08  4c8d15d1221000          LEA R10,[0xf29fe0]
00e27d0f  4531c9                  XOR R9D,R9D
00e27d12  4531c0                  XOR R8D,R8D
00e27d15  4939c9                  CMP R9,RCX
00e27d18  0f8611060000            JBE 0x00e2832f
00e27d1e  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e27d23  4180f830                CMP R8B,0x30
00e27d27  0f828d000000            JC 0x00e27dba
00e27d2d  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27d32  0f86ed050000            JBE 0x00e28325
00e27d38  4c8b02                  MOV R8,qword ptr [RDX]
00e27d3b  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27d3f  90                      NOP
00e27d40  4d85c9                  TEST R9,R9
00e27d43  7463                    JZ 0x00e27da8
00e27d45  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27d49  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27d4d  4181fab8cd7807          CMP R10D,0x778cdb8
00e27d54  751a                    JNZ 0x00e27d70
00e27d56  4d39d9                  CMP R9,R11
00e27d59  750c                    JNZ 0x00e27d67
00e27d5b  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27d5f  4d8b00                  MOV R8,qword ptr [R8]
00e27d62  e95e030000              JMP 0x00e280c5
00e27d67  4c8d1572221000          LEA R10,[0xf29fe0]
00e27d6e  eb3f                    JMP 0x00e27daf
00e27d70  4181fa76de990d          CMP R10D,0xd99de76
00e27d77  7526                    JNZ 0x00e27d9f
00e27d79  4c8d1560221000          LEA R10,[0xf29fe0]
00e27d80  4d39d1                  CMP R9,R10
00e27d83  752a                    JNZ 0x00e27daf
00e27d85  4d8b08                  MOV R9,qword ptr [R8]
00e27d88  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27d8c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27d94  31db                    XOR EBX,EBX
00e27d96  31f6                    XOR ESI,ESI
00e27d98  31ff                    XOR EDI,EDI
00e27d9a  e94e030000              JMP 0x00e280ed
00e27d9f  4c8d153a221000          LEA R10,[0xf29fe0]
00e27da6  eb07                    JMP 0x00e27daf
00e27da8  4c8d1531221000          LEA R10,[0xf29fe0]
00e27daf  4531c9                  XOR R9D,R9D
00e27db2  4531c0                  XOR R8D,R8D
00e27db5  e90b030000              JMP 0x00e280c5
00e27dba  31db                    XOR EBX,EBX
00e27dbc  0f1f4000                NOP dword ptr [RAX]
00e27dc0  84db                    TEST BL,BL
00e27dc2  740b                    JZ 0x00e27dcf
00e27dc4  41b801000000            MOV R8D,0x1
00e27dca  e995000000              JMP 0x00e27e64
00e27dcf  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e27dd4  0f86dd020000            JBE 0x00e280b7
00e27dda  4c8b02                  MOV R8,qword ptr [RDX]
00e27ddd  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e27de1  4d85c9                  TEST R9,R9
00e27de4  745f                    JZ 0x00e27e45
00e27de6  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e27dea  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e27dee  4181fab8cd7807          CMP R10D,0x778cdb8
00e27df5  7517                    JNZ 0x00e27e0e
00e27df7  4d39d9                  CMP R9,R11
00e27dfa  7509                    JNZ 0x00e27e05
00e27dfc  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e27e00  4d8b00                  MOV R8,qword ptr [R8]
00e27e03  eb4d                    JMP 0x00e27e52
00e27e05  4c8d15d4211000          LEA R10,[0xf29fe0]
00e27e0c  eb3e                    JMP 0x00e27e4c
00e27e0e  4181fa76de990d          CMP R10D,0xd99de76
00e27e15  7525                    JNZ 0x00e27e3c
00e27e17  4c8d15c2211000          LEA R10,[0xf29fe0]
00e27e1e  6690                    NOP
00e27e20  4d39d1                  CMP R9,R10
00e27e23  7527                    JNZ 0x00e27e4c
00e27e25  4d8b08                  MOV R9,qword ptr [R8]
00e27e28  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e27e2c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e27e34  31db                    XOR EBX,EBX
00e27e36  31f6                    XOR ESI,ESI
00e27e38  31ff                    XOR EDI,EDI
00e27e3a  eb44                    JMP 0x00e27e80
00e27e3c  4c8d159d211000          LEA R10,[0xf29fe0]
00e27e43  eb07                    JMP 0x00e27e4c
00e27e45  4c8d1594211000          LEA R10,[0xf29fe0]
00e27e4c  4531c9                  XOR R9D,R9D
00e27e4f  4531c0                  XOR R8D,R8D
00e27e52  4939c9                  CMP R9,RCX
00e27e55  7615                    JBE 0x00e27e6c
00e27e57  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e27e5c  4180f85f                CMP R8B,0x5f
00e27e60  410f94c0                SETZ R8B
00e27e64  4489c3                  MOV EBX,R8D
00e27e67  e96af2ffff              JMP 0x00e270d6
00e27e6c  4889c8                  MOV RAX,RCX
00e27e6f  4c89c9                  MOV RCX,R9
00e27e72  e8e9c164ff              CALL 0x00474060
00e27e77  4983c110                ADD R9,0x10
00e27e7b  48ffc3                  INC RBX
00e27e7e  6690                    NOP
00e27e80  4c39c3                  CMP RBX,R8
00e27e83  0f8d2e010000            JGE 0x00e27fb7
00e27e89  4d8b21                  MOV R12,qword ptr [R9]
00e27e8c  4d85e4                  TEST R12,R12
00e27e8f  0f8416010000            JZ 0x00e27fab
00e27e95  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e27e9d  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e27ea5  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e27eaa  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e27eae  4181fdb8cd7807          CMP R13D,0x778cdb8
00e27eb5  757b                    JNZ 0x00e27f32
00e27eb7  4d39dc                  CMP R12,R11
00e27eba  756a                    JNZ 0x00e27f26
00e27ebc  498b17                  MOV RDX,qword ptr [R15]
00e27ebf  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e27ec3  31c0                    XOR EAX,EAX
00e27ec5  4889fb                  MOV RBX,RDI
00e27ec8  4889f1                  MOV RCX,RSI
00e27ecb  4889d7                  MOV RDI,RDX
00e27ece  4c89c6                  MOV RSI,R8
00e27ed1  e8aa1563ff              CALL 0x00459480
00e27ed6  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e27ede  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e27ee6  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e27eee  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e27ef6  4c8d15e3201000          LEA R10,[0xf29fe0]
00e27efd  4c8d1dbc251100          LEA R11,[0xf3a4c0]
00e27f04  4c8d2df5481600          LEA R13,[0xf8c800]
00e27f0b  4889de                  MOV RSI,RBX
00e27f0e  4889c7                  MOV RDI,RAX
00e27f11  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e27f19  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e27f21  e951ffffff              JMP 0x00e27e77
00e27f26  4c8d2dd3481600          LEA R13,[0xf8c800]
00e27f2d  e945ffffff              JMP 0x00e27e77
00e27f32  4181fda495a138          CMP R13D,0x38a195a4
00e27f39  7564                    JNZ 0x00e27f9f
00e27f3b  4c8d2dbe481600          LEA R13,[0xf8c800]
00e27f42  4d39ec                  CMP R12,R13
00e27f45  0f852cffffff            JNZ 0x00e27e77
00e27f4b  4889b424d8010000        MOV qword ptr [RSP + 0x1d8],RSI
00e27f53  4889bc24b8020000        MOV qword ptr [RSP + 0x2b8],RDI
00e27f5b  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e27f63  488d7fe0                LEA RDI,[RDI + -0x20]
00e27f67  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e27f6c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e27f71  e815c464ff              CALL 0x0047438b
00e27f76  488b6d00                MOV RBP,qword ptr [RBP]
00e27f7a  4c89e8                  MOV RAX,R13
00e27f7d  4c89fb                  MOV RBX,R15
00e27f80  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e27f88  e833c25eff              CALL 0x004141c0
00e27f8d  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00e27f95  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e27f9d  eb56                    JMP 0x00e27ff5
00e27f9f  4c8d2d5a481600          LEA R13,[0xf8c800]
00e27fa6  e9ccfeffff              JMP 0x00e27e77
00e27fab  4c8d2d4e481600          LEA R13,[0xf8c800]
00e27fb2  e9c0feffff              JMP 0x00e27e77
00e27fb7  4989f1                  MOV R9,RSI
00e27fba  4989f8                  MOV R8,RDI
00e27fbd  0f1f00                  NOP dword ptr [RAX]
00e27fc0  e98dfeffff              JMP 0x00e27e52
00e27fc5  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e27fcd  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e27fd5  488d842450030000        LEA RAX,[RSP + 0x350]
00e27fdd  0f1f00                  NOP dword ptr [RAX]
00e27fe0  e87bc45eff              CALL 0x00414460
00e27fe5  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e27fed  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e27ff5  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e27ffe  6690                    NOP
00e28000  7465                    JZ 0x00e28067
00e28002  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2800a  4c8b02                  MOV R8,qword ptr [RDX]
00e2800d  4d85c0                  TEST R8,R8
00e28010  744a                    JZ 0x00e2805c
00e28012  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2801a  752e                    JNZ 0x00e2804a
00e2801c  4c8d0d9d241100          LEA R9,[0xf3a4c0]
00e28023  4d39c8                  CMP R8,R9
00e28026  7529                    JNZ 0x00e28051
00e28028  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2802c  488b3a                  MOV RDI,qword ptr [RDX]
00e2802f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e28033  4889cb                  MOV RBX,RCX
00e28036  4889c1                  MOV RCX,RAX
00e28039  31c0                    XOR EAX,EAX
00e2803b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e28040  e83b1463ff              CALL 0x00459480
00e28045  e97bffffff              JMP 0x00e27fc5
00e2804a  4c8d0d6f241100          LEA R9,[0xf3a4c0]
00e28051  4889c3                  MOV RBX,RAX
00e28054  4889c8                  MOV RAX,RCX
00e28057  e969ffffff              JMP 0x00e27fc5
00e2805c  4889c3                  MOV RBX,RAX
00e2805f  4889c8                  MOV RAX,RCX
00e28062  e95effffff              JMP 0x00e27fc5
00e28067  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2806f  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28077  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e2807f  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28087  4c8d15521f1000          LEA R10,[0xf29fe0]
00e2808e  4c8d1d2b241100          LEA R11,[0xf3a4c0]
00e28095  4c8d2d64471600          LEA R13,[0xf8c800]
00e2809c  4889c6                  MOV RSI,RAX
00e2809f  4889cf                  MOV RDI,RCX
00e280a2  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e280aa  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e280b2  e9c0fdffff              JMP 0x00e27e77
00e280b7  31c0                    XOR EAX,EAX
00e280b9  4889c1                  MOV RCX,RAX
00e280bc  0f1f4000                NOP dword ptr [RAX]
00e280c0  e89bbf64ff              CALL 0x00474060
00e280c5  4939c9                  CMP R9,RCX
00e280c8  7611                    JBE 0x00e280db
00e280ca  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e280cf  4180f839                CMP R8B,0x39
00e280d3  0f96c3                  SETBE BL
00e280d6  e9e5fcffff              JMP 0x00e27dc0
00e280db  4889c8                  MOV RAX,RCX
00e280de  4c89c9                  MOV RCX,R9
00e280e1  e87abf64ff              CALL 0x00474060
00e280e6  4983c110                ADD R9,0x10
00e280ea  48ffc3                  INC RBX
00e280ed  4c39c3                  CMP RBX,R8
00e280f0  0f8d3b010000            JGE 0x00e28231
00e280f6  4d8b21                  MOV R12,qword ptr [R9]
00e280f9  0f1f8000000000          NOP dword ptr [RAX]
00e28100  4d85e4                  TEST R12,R12
00e28103  0f841c010000            JZ 0x00e28225
00e28109  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e28111  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e28119  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e2811e  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e28122  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28129  757b                    JNZ 0x00e281a6
00e2812b  4d39dc                  CMP R12,R11
00e2812e  756a                    JNZ 0x00e2819a
00e28130  498b17                  MOV RDX,qword ptr [R15]
00e28133  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e28137  31c0                    XOR EAX,EAX
00e28139  4889fb                  MOV RBX,RDI
00e2813c  4889f1                  MOV RCX,RSI
00e2813f  4889d7                  MOV RDI,RDX
00e28142  4c89c6                  MOV RSI,R8
00e28145  e8361363ff              CALL 0x00459480
00e2814a  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28152  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2815a  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28162  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e2816a  4c8d156f1e1000          LEA R10,[0xf29fe0]
00e28171  4c8d1d48231100          LEA R11,[0xf3a4c0]
00e28178  4c8d2d81461600          LEA R13,[0xf8c800]
00e2817f  4889de                  MOV RSI,RBX
00e28182  4889c7                  MOV RDI,RAX
00e28185  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e2818d  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28195  e94cffffff              JMP 0x00e280e6
00e2819a  4c8d2d5f461600          LEA R13,[0xf8c800]
00e281a1  e940ffffff              JMP 0x00e280e6
00e281a6  4181fda495a138          CMP R13D,0x38a195a4
00e281ad  7569                    JNZ 0x00e28218
00e281af  4c8d2d4a461600          LEA R13,[0xf8c800]
00e281b6  4d39ec                  CMP R12,R13
00e281b9  0f8527ffffff            JNZ 0x00e280e6
00e281bf  4889b424e0010000        MOV qword ptr [RSP + 0x1e0],RSI
00e281c7  4889bc24c0020000        MOV qword ptr [RSP + 0x2c0],RDI
00e281cf  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e281d7  488d7fe0                LEA RDI,[RDI + -0x20]
00e281db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e281e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e281e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e281ea  e89cc164ff              CALL 0x0047438b
00e281ef  488b6d00                MOV RBP,qword ptr [RBP]
00e281f3  4c89e8                  MOV RAX,R13
00e281f6  4c89fb                  MOV RBX,R15
00e281f9  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e28201  e8babf5eff              CALL 0x004141c0
00e28206  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00e2820e  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e28216  eb51                    JMP 0x00e28269
00e28218  4c8d2de1451600          LEA R13,[0xf8c800]
00e2821f  90                      NOP
00e28220  e9c1feffff              JMP 0x00e280e6
00e28225  4c8d2dd4451600          LEA R13,[0xf8c800]
00e2822c  e9b5feffff              JMP 0x00e280e6
00e28231  4989f1                  MOV R9,RSI
00e28234  4989f8                  MOV R8,RDI
00e28237  e989feffff              JMP 0x00e280c5
00e2823c  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e28244  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e2824c  488d842450030000        LEA RAX,[RSP + 0x350]
00e28254  e807c25eff              CALL 0x00414460
00e28259  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e28261  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e28269  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e28272  745e                    JZ 0x00e282d2
00e28274  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2827c  4c8b02                  MOV R8,qword ptr [RDX]
00e2827f  90                      NOP
00e28280  4d85c0                  TEST R8,R8
00e28283  7442                    JZ 0x00e282c7
00e28285  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2828d  7526                    JNZ 0x00e282b5
00e2828f  4c8d0d2a221100          LEA R9,[0xf3a4c0]
00e28296  4d39c8                  CMP R8,R9
00e28299  7521                    JNZ 0x00e282bc
00e2829b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2829f  488b3a                  MOV RDI,qword ptr [RDX]
00e282a2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e282a6  4889cb                  MOV RBX,RCX
00e282a9  4889c1                  MOV RCX,RAX
00e282ac  31c0                    XOR EAX,EAX
00e282ae  e8cd1163ff              CALL 0x00459480
00e282b3  eb87                    JMP 0x00e2823c
00e282b5  4c8d0d04221100          LEA R9,[0xf3a4c0]
00e282bc  4889c3                  MOV RBX,RAX
00e282bf  4889c8                  MOV RAX,RCX
00e282c2  e975ffffff              JMP 0x00e2823c
00e282c7  4889c3                  MOV RBX,RAX
00e282ca  4889c8                  MOV RAX,RCX
00e282cd  e96affffff              JMP 0x00e2823c
00e282d2  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e282da  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e282e2  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e282ea  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e282f2  4c8d15e71c1000          LEA R10,[0xf29fe0]
00e282f9  4c8d1dc0211100          LEA R11,[0xf3a4c0]
00e28300  4c8d2df9441600          LEA R13,[0xf8c800]
00e28307  4889c6                  MOV RSI,RAX
00e2830a  4889cf                  MOV RDI,RCX
00e2830d  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28315  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e2831d  0f1f00                  NOP dword ptr [RAX]
00e28320  e9c1fdffff              JMP 0x00e280e6
00e28325  31c0                    XOR EAX,EAX
00e28327  4889c1                  MOV RCX,RAX
00e2832a  e831bd64ff              CALL 0x00474060
00e2832f  4889c8                  MOV RAX,RCX
00e28332  4c89c9                  MOV RCX,R9
00e28335  e826bd64ff              CALL 0x00474060
00e2833a  4983c110                ADD R9,0x10
00e2833e  48ffc3                  INC RBX
00e28341  4c39c3                  CMP RBX,R8
00e28344  0f8d30010000            JGE 0x00e2847a
00e2834a  4d8b21                  MOV R12,qword ptr [R9]
00e2834d  4d85e4                  TEST R12,R12
00e28350  0f8418010000            JZ 0x00e2846e
00e28356  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e2835e  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e28366  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e2836b  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e2836f  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28376  757b                    JNZ 0x00e283f3
00e28378  4d39dc                  CMP R12,R11
00e2837b  756a                    JNZ 0x00e283e7
00e2837d  498b17                  MOV RDX,qword ptr [R15]
00e28380  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e28384  31c0                    XOR EAX,EAX
00e28386  4889fb                  MOV RBX,RDI
00e28389  4889f1                  MOV RCX,RSI
00e2838c  4889d7                  MOV RDI,RDX
00e2838f  4c89c6                  MOV RSI,R8
00e28392  e8e91063ff              CALL 0x00459480
00e28397  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e2839f  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e283a7  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e283af  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e283b7  4c8d15221c1000          LEA R10,[0xf29fe0]
00e283be  4c8d1dfb201100          LEA R11,[0xf3a4c0]
00e283c5  4c8d2d34441600          LEA R13,[0xf8c800]
00e283cc  4889de                  MOV RSI,RBX
00e283cf  4889c7                  MOV RDI,RAX
00e283d2  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e283da  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e283e2  e953ffffff              JMP 0x00e2833a
00e283e7  4c8d2d12441600          LEA R13,[0xf8c800]
00e283ee  e947ffffff              JMP 0x00e2833a
00e283f3  4181fda495a138          CMP R13D,0x38a195a4
00e283fa  7566                    JNZ 0x00e28462
00e283fc  4c8d2dfd431600          LEA R13,[0xf8c800]
00e28403  4d39ec                  CMP R12,R13
00e28406  0f852effffff            JNZ 0x00e2833a
00e2840c  4889b424e8010000        MOV qword ptr [RSP + 0x1e8],RSI
00e28414  4889bc24c8020000        MOV qword ptr [RSP + 0x2c8],RDI
00e2841c  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e28424  488d7fe0                LEA RDI,[RDI + -0x20]
00e28428  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e2842d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e28432  e854bf64ff              CALL 0x0047438b
00e28437  488b6d00                MOV RBP,qword ptr [RBP]
00e2843b  4c89e8                  MOV RAX,R13
00e2843e  4c89fb                  MOV RBX,R15
00e28441  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e28449  e872bd5eff              CALL 0x004141c0
00e2844e  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e28456  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e2845e  6690                    NOP
00e28460  eb53                    JMP 0x00e284b5
00e28462  4c8d2d97431600          LEA R13,[0xf8c800]
00e28469  e9ccfeffff              JMP 0x00e2833a
00e2846e  4c8d2d8b431600          LEA R13,[0xf8c800]
00e28475  e9c0feffff              JMP 0x00e2833a
00e2847a  4989f1                  MOV R9,RSI
00e2847d  4989f8                  MOV R8,RDI
00e28480  e990f8ffff              JMP 0x00e27d15
00e28485  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e2848d  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e28495  488d842450030000        LEA RAX,[RSP + 0x350]
00e2849d  0f1f00                  NOP dword ptr [RAX]
00e284a0  e8bbbf5eff              CALL 0x00414460
00e284a5  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e284ad  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e284b5  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e284be  6690                    NOP
00e284c0  7465                    JZ 0x00e28527
00e284c2  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e284ca  4c8b02                  MOV R8,qword ptr [RDX]
00e284cd  4d85c0                  TEST R8,R8
00e284d0  744a                    JZ 0x00e2851c
00e284d2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e284da  752e                    JNZ 0x00e2850a
00e284dc  4c8d0ddd1f1100          LEA R9,[0xf3a4c0]
00e284e3  4d39c8                  CMP R8,R9
00e284e6  7529                    JNZ 0x00e28511
00e284e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e284ec  488b3a                  MOV RDI,qword ptr [RDX]
00e284ef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e284f3  4889cb                  MOV RBX,RCX
00e284f6  4889c1                  MOV RCX,RAX
00e284f9  31c0                    XOR EAX,EAX
00e284fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e28500  e87b0f63ff              CALL 0x00459480
00e28505  e97bffffff              JMP 0x00e28485
00e2850a  4c8d0daf1f1100          LEA R9,[0xf3a4c0]
00e28511  4889c3                  MOV RBX,RAX
00e28514  4889c8                  MOV RAX,RCX
00e28517  e969ffffff              JMP 0x00e28485
00e2851c  4889c3                  MOV RBX,RAX
00e2851f  4889c8                  MOV RAX,RCX
00e28522  e95effffff              JMP 0x00e28485
00e28527  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2852f  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28537  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e2853f  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28547  4c8d15921a1000          LEA R10,[0xf29fe0]
00e2854e  4c8d1d6b1f1100          LEA R11,[0xf3a4c0]
00e28555  4c8d2da4421600          LEA R13,[0xf8c800]
00e2855c  4889c6                  MOV RSI,RAX
00e2855f  4889cf                  MOV RDI,RCX
00e28562  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e2856a  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28572  e9c3fdffff              JMP 0x00e2833a
00e28577  31c0                    XOR EAX,EAX
00e28579  4889c1                  MOV RCX,RAX
00e2857c  0f1f4000                NOP dword ptr [RAX]
00e28580  e8dbba64ff              CALL 0x00474060
00e28585  4939c9                  CMP R9,RCX
00e28588  7611                    JBE 0x00e2859b
00e2858a  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e2858f  4180f85a                CMP R8B,0x5a
00e28593  0f96c3                  SETBE BL
00e28596  e9e5f6ffff              JMP 0x00e27c80
00e2859b  4889c8                  MOV RAX,RCX
00e2859e  4c89c9                  MOV RCX,R9
00e285a1  e8baba64ff              CALL 0x00474060
00e285a6  4983c110                ADD R9,0x10
00e285aa  48ffc3                  INC RBX
00e285ad  4c39c3                  CMP RBX,R8
00e285b0  0f8d3b010000            JGE 0x00e286f1
00e285b6  4d8b21                  MOV R12,qword ptr [R9]
00e285b9  0f1f8000000000          NOP dword ptr [RAX]
00e285c0  4d85e4                  TEST R12,R12
00e285c3  0f841c010000            JZ 0x00e286e5
00e285c9  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e285d1  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e285d9  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e285de  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e285e2  4181fdb8cd7807          CMP R13D,0x778cdb8
00e285e9  757b                    JNZ 0x00e28666
00e285eb  4d39dc                  CMP R12,R11
00e285ee  756a                    JNZ 0x00e2865a
00e285f0  498b17                  MOV RDX,qword ptr [R15]
00e285f3  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e285f7  31c0                    XOR EAX,EAX
00e285f9  4889fb                  MOV RBX,RDI
00e285fc  4889f1                  MOV RCX,RSI
00e285ff  4889d7                  MOV RDI,RDX
00e28602  4c89c6                  MOV RSI,R8
00e28605  e8760e63ff              CALL 0x00459480
00e2860a  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28612  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2861a  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28622  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e2862a  4c8d15af191000          LEA R10,[0xf29fe0]
00e28631  4c8d1d881e1100          LEA R11,[0xf3a4c0]
00e28638  4c8d2dc1411600          LEA R13,[0xf8c800]
00e2863f  4889de                  MOV RSI,RBX
00e28642  4889c7                  MOV RDI,RAX
00e28645  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e2864d  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28655  e94cffffff              JMP 0x00e285a6
00e2865a  4c8d2d9f411600          LEA R13,[0xf8c800]
00e28661  e940ffffff              JMP 0x00e285a6
00e28666  4181fda495a138          CMP R13D,0x38a195a4
00e2866d  7569                    JNZ 0x00e286d8
00e2866f  4c8d2d8a411600          LEA R13,[0xf8c800]
00e28676  4d39ec                  CMP R12,R13
00e28679  0f8527ffffff            JNZ 0x00e285a6
00e2867f  4889b424f0010000        MOV qword ptr [RSP + 0x1f0],RSI
00e28687  4889bc24d0020000        MOV qword ptr [RSP + 0x2d0],RDI
00e2868f  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e28697  488d7fe0                LEA RDI,[RDI + -0x20]
00e2869b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e286a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e286a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e286aa  e8dcbc64ff              CALL 0x0047438b
00e286af  488b6d00                MOV RBP,qword ptr [RBP]
00e286b3  4c89e8                  MOV RAX,R13
00e286b6  4c89fb                  MOV RBX,R15
00e286b9  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e286c1  e8faba5eff              CALL 0x004141c0
00e286c6  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00e286ce  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e286d6  eb51                    JMP 0x00e28729
00e286d8  4c8d2d21411600          LEA R13,[0xf8c800]
00e286df  90                      NOP
00e286e0  e9c1feffff              JMP 0x00e285a6
00e286e5  4c8d2d14411600          LEA R13,[0xf8c800]
00e286ec  e9b5feffff              JMP 0x00e285a6
00e286f1  4989f1                  MOV R9,RSI
00e286f4  4989f8                  MOV R8,RDI
00e286f7  e989feffff              JMP 0x00e28585
00e286fc  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e28704  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e2870c  488d842450030000        LEA RAX,[RSP + 0x350]
00e28714  e847bd5eff              CALL 0x00414460
00e28719  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e28721  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e28729  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e28732  745e                    JZ 0x00e28792
00e28734  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2873c  4c8b02                  MOV R8,qword ptr [RDX]
00e2873f  90                      NOP
00e28740  4d85c0                  TEST R8,R8
00e28743  7442                    JZ 0x00e28787
00e28745  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2874d  7526                    JNZ 0x00e28775
00e2874f  4c8d0d6a1d1100          LEA R9,[0xf3a4c0]
00e28756  4d39c8                  CMP R8,R9
00e28759  7521                    JNZ 0x00e2877c
00e2875b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2875f  488b3a                  MOV RDI,qword ptr [RDX]
00e28762  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e28766  4889cb                  MOV RBX,RCX
00e28769  4889c1                  MOV RCX,RAX
00e2876c  31c0                    XOR EAX,EAX
00e2876e  e80d0d63ff              CALL 0x00459480
00e28773  eb87                    JMP 0x00e286fc
00e28775  4c8d0d441d1100          LEA R9,[0xf3a4c0]
00e2877c  4889c3                  MOV RBX,RAX
00e2877f  4889c8                  MOV RAX,RCX
00e28782  e975ffffff              JMP 0x00e286fc
00e28787  4889c3                  MOV RBX,RAX
00e2878a  4889c8                  MOV RAX,RCX
00e2878d  e96affffff              JMP 0x00e286fc
00e28792  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2879a  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e287a2  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e287aa  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e287b2  4c8d1527181000          LEA R10,[0xf29fe0]
00e287b9  4c8d1d001d1100          LEA R11,[0xf3a4c0]
00e287c0  4c8d2d39401600          LEA R13,[0xf8c800]
00e287c7  4889c6                  MOV RSI,RAX
00e287ca  4889cf                  MOV RDI,RCX
00e287cd  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e287d5  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e287dd  0f1f00                  NOP dword ptr [RAX]
00e287e0  e9c1fdffff              JMP 0x00e285a6
00e287e5  31c0                    XOR EAX,EAX
00e287e7  4889c1                  MOV RCX,RAX
00e287ea  e871b864ff              CALL 0x00474060
00e287ef  4889c8                  MOV RAX,RCX
00e287f2  4c89c9                  MOV RCX,R9
00e287f5  e866b864ff              CALL 0x00474060
00e287fa  4983c110                ADD R9,0x10
00e287fe  48ffc3                  INC RBX
00e28801  4c39c3                  CMP RBX,R8
00e28804  0f8d30010000            JGE 0x00e2893a
00e2880a  4d8b21                  MOV R12,qword ptr [R9]
00e2880d  4d85e4                  TEST R12,R12
00e28810  0f8418010000            JZ 0x00e2892e
00e28816  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e2881e  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e28826  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e2882b  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e2882f  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28836  757b                    JNZ 0x00e288b3
00e28838  4d39dc                  CMP R12,R11
00e2883b  756a                    JNZ 0x00e288a7
00e2883d  498b17                  MOV RDX,qword ptr [R15]
00e28840  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e28844  31c0                    XOR EAX,EAX
00e28846  4889fb                  MOV RBX,RDI
00e28849  4889f1                  MOV RCX,RSI
00e2884c  4889d7                  MOV RDI,RDX
00e2884f  4c89c6                  MOV RSI,R8
00e28852  e8290c63ff              CALL 0x00459480
00e28857  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e2885f  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28867  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e2886f  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28877  4c8d1562171000          LEA R10,[0xf29fe0]
00e2887e  4c8d1d3b1c1100          LEA R11,[0xf3a4c0]
00e28885  4c8d2d743f1600          LEA R13,[0xf8c800]
00e2888c  4889de                  MOV RSI,RBX
00e2888f  4889c7                  MOV RDI,RAX
00e28892  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e2889a  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e288a2  e953ffffff              JMP 0x00e287fa
00e288a7  4c8d2d523f1600          LEA R13,[0xf8c800]
00e288ae  e947ffffff              JMP 0x00e287fa
00e288b3  4181fda495a138          CMP R13D,0x38a195a4
00e288ba  7566                    JNZ 0x00e28922
00e288bc  4c8d2d3d3f1600          LEA R13,[0xf8c800]
00e288c3  4d39ec                  CMP R12,R13
00e288c6  0f852effffff            JNZ 0x00e287fa
00e288cc  4889b424f8010000        MOV qword ptr [RSP + 0x1f8],RSI
00e288d4  4889bc24d8020000        MOV qword ptr [RSP + 0x2d8],RDI
00e288dc  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e288e4  488d7fe0                LEA RDI,[RDI + -0x20]
00e288e8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e288ed  488d6c24f0              LEA RBP,[RSP + -0x10]
00e288f2  e894ba64ff              CALL 0x0047438b
00e288f7  488b6d00                MOV RBP,qword ptr [RBP]
00e288fb  4c89e8                  MOV RAX,R13
00e288fe  4c89fb                  MOV RBX,R15
00e28901  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e28909  e8b2b85eff              CALL 0x004141c0
00e2890e  488b8424f8010000        MOV RAX,qword ptr [RSP + 0x1f8]
00e28916  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e2891e  6690                    NOP
00e28920  eb53                    JMP 0x00e28975
00e28922  4c8d2dd73e1600          LEA R13,[0xf8c800]
00e28929  e9ccfeffff              JMP 0x00e287fa
00e2892e  4c8d2dcb3e1600          LEA R13,[0xf8c800]
00e28935  e9c0feffff              JMP 0x00e287fa
00e2893a  4989f1                  MOV R9,RSI
00e2893d  4989f8                  MOV R8,RDI
00e28940  e990f2ffff              JMP 0x00e27bd5
00e28945  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e2894d  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e28955  488d842450030000        LEA RAX,[RSP + 0x350]
00e2895d  0f1f00                  NOP dword ptr [RAX]
00e28960  e8fbba5eff              CALL 0x00414460
00e28965  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e2896d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e28975  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e2897e  6690                    NOP
00e28980  7465                    JZ 0x00e289e7
00e28982  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2898a  4c8b02                  MOV R8,qword ptr [RDX]
00e2898d  4d85c0                  TEST R8,R8
00e28990  744a                    JZ 0x00e289dc
00e28992  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2899a  752e                    JNZ 0x00e289ca
00e2899c  4c8d0d1d1b1100          LEA R9,[0xf3a4c0]
00e289a3  4d39c8                  CMP R8,R9
00e289a6  7529                    JNZ 0x00e289d1
00e289a8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e289ac  488b3a                  MOV RDI,qword ptr [RDX]
00e289af  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e289b3  4889cb                  MOV RBX,RCX
00e289b6  4889c1                  MOV RCX,RAX
00e289b9  31c0                    XOR EAX,EAX
00e289bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e289c0  e8bb0a63ff              CALL 0x00459480
00e289c5  e97bffffff              JMP 0x00e28945
00e289ca  4c8d0def1a1100          LEA R9,[0xf3a4c0]
00e289d1  4889c3                  MOV RBX,RAX
00e289d4  4889c8                  MOV RAX,RCX
00e289d7  e969ffffff              JMP 0x00e28945
00e289dc  4889c3                  MOV RBX,RAX
00e289df  4889c8                  MOV RAX,RCX
00e289e2  e95effffff              JMP 0x00e28945
00e289e7  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e289ef  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e289f7  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e289ff  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28a07  4c8d15d2151000          LEA R10,[0xf29fe0]
00e28a0e  4c8d1dab1a1100          LEA R11,[0xf3a4c0]
00e28a15  4c8d2de43d1600          LEA R13,[0xf8c800]
00e28a1c  4889c6                  MOV RSI,RAX
00e28a1f  4889cf                  MOV RDI,RCX
00e28a22  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28a2a  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28a32  e9c3fdffff              JMP 0x00e287fa
00e28a37  31c0                    XOR EAX,EAX
00e28a39  4889c1                  MOV RCX,RAX
00e28a3c  0f1f4000                NOP dword ptr [RAX]
00e28a40  e81bb664ff              CALL 0x00474060
00e28a45  4939c9                  CMP R9,RCX
00e28a48  7611                    JBE 0x00e28a5b
00e28a4a  460fb60401              MOVZX R8D,byte ptr [RCX + R8*0x1]
00e28a4f  4180f87a                CMP R8B,0x7a
00e28a53  0f96c3                  SETBE BL
00e28a56  e9e5f0ffff              JMP 0x00e27b40
00e28a5b  4889c8                  MOV RAX,RCX
00e28a5e  4c89c9                  MOV RCX,R9
00e28a61  e8fab564ff              CALL 0x00474060
00e28a66  4983c110                ADD R9,0x10
00e28a6a  48ffc3                  INC RBX
00e28a6d  4c39c3                  CMP RBX,R8
00e28a70  0f8d3b010000            JGE 0x00e28bb1
00e28a76  4d8b21                  MOV R12,qword ptr [R9]
00e28a79  0f1f8000000000          NOP dword ptr [RAX]
00e28a80  4d85e4                  TEST R12,R12
00e28a83  0f841c010000            JZ 0x00e28ba5
00e28a89  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e28a91  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e28a99  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e28a9e  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e28aa2  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28aa9  757b                    JNZ 0x00e28b26
00e28aab  4d39dc                  CMP R12,R11
00e28aae  756a                    JNZ 0x00e28b1a
00e28ab0  498b17                  MOV RDX,qword ptr [R15]
00e28ab3  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e28ab7  31c0                    XOR EAX,EAX
00e28ab9  4889fb                  MOV RBX,RDI
00e28abc  4889f1                  MOV RCX,RSI
00e28abf  4889d7                  MOV RDI,RDX
00e28ac2  4c89c6                  MOV RSI,R8
00e28ac5  e8b60963ff              CALL 0x00459480
00e28aca  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28ad2  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28ada  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28ae2  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28aea  4c8d15ef141000          LEA R10,[0xf29fe0]
00e28af1  4c8d1dc8191100          LEA R11,[0xf3a4c0]
00e28af8  4c8d2d013d1600          LEA R13,[0xf8c800]
00e28aff  4889de                  MOV RSI,RBX
00e28b02  4889c7                  MOV RDI,RAX
00e28b05  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28b0d  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28b15  e94cffffff              JMP 0x00e28a66
00e28b1a  4c8d2ddf3c1600          LEA R13,[0xf8c800]
00e28b21  e940ffffff              JMP 0x00e28a66
00e28b26  4181fda495a138          CMP R13D,0x38a195a4
00e28b2d  7569                    JNZ 0x00e28b98
00e28b2f  4c8d2dca3c1600          LEA R13,[0xf8c800]
00e28b36  4d39ec                  CMP R12,R13
00e28b39  0f8527ffffff            JNZ 0x00e28a66
00e28b3f  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00e28b47  4889bc24e0020000        MOV qword ptr [RSP + 0x2e0],RDI
00e28b4f  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e28b57  488d7fe0                LEA RDI,[RDI + -0x20]
00e28b5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e28b60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e28b65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e28b6a  e81cb864ff              CALL 0x0047438b
00e28b6f  488b6d00                MOV RBP,qword ptr [RBP]
00e28b73  4c89e8                  MOV RAX,R13
00e28b76  4c89fb                  MOV RBX,R15
00e28b79  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e28b81  e83ab65eff              CALL 0x004141c0
00e28b86  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e28b8e  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e28b96  eb51                    JMP 0x00e28be9
00e28b98  4c8d2d613c1600          LEA R13,[0xf8c800]
00e28b9f  90                      NOP
00e28ba0  e9c1feffff              JMP 0x00e28a66
00e28ba5  4c8d2d543c1600          LEA R13,[0xf8c800]
00e28bac  e9b5feffff              JMP 0x00e28a66
00e28bb1  4989f1                  MOV R9,RSI
00e28bb4  4989f8                  MOV R8,RDI
00e28bb7  e989feffff              JMP 0x00e28a45
00e28bbc  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e28bc4  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e28bcc  488d842450030000        LEA RAX,[RSP + 0x350]
00e28bd4  e887b85eff              CALL 0x00414460
00e28bd9  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e28be1  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e28be9  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e28bf2  745e                    JZ 0x00e28c52
00e28bf4  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e28bfc  4c8b02                  MOV R8,qword ptr [RDX]
00e28bff  90                      NOP
00e28c00  4d85c0                  TEST R8,R8
00e28c03  7442                    JZ 0x00e28c47
00e28c05  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e28c0d  7526                    JNZ 0x00e28c35
00e28c0f  4c8d0daa181100          LEA R9,[0xf3a4c0]
00e28c16  4d39c8                  CMP R8,R9
00e28c19  7521                    JNZ 0x00e28c3c
00e28c1b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e28c1f  488b3a                  MOV RDI,qword ptr [RDX]
00e28c22  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e28c26  4889cb                  MOV RBX,RCX
00e28c29  4889c1                  MOV RCX,RAX
00e28c2c  31c0                    XOR EAX,EAX
00e28c2e  e84d0863ff              CALL 0x00459480
00e28c33  eb87                    JMP 0x00e28bbc
00e28c35  4c8d0d84181100          LEA R9,[0xf3a4c0]
00e28c3c  4889c3                  MOV RBX,RAX
00e28c3f  4889c8                  MOV RAX,RCX
00e28c42  e975ffffff              JMP 0x00e28bbc
00e28c47  4889c3                  MOV RBX,RAX
00e28c4a  4889c8                  MOV RAX,RCX
00e28c4d  e96affffff              JMP 0x00e28bbc
00e28c52  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28c5a  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28c62  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28c6a  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28c72  4c8d1567131000          LEA R10,[0xf29fe0]
00e28c79  4c8d1d40181100          LEA R11,[0xf3a4c0]
00e28c80  4c8d2d793b1600          LEA R13,[0xf8c800]
00e28c87  4889c6                  MOV RSI,RAX
00e28c8a  4889cf                  MOV RDI,RCX
00e28c8d  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28c95  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28c9d  0f1f00                  NOP dword ptr [RAX]
00e28ca0  e9c1fdffff              JMP 0x00e28a66
00e28ca5  31c0                    XOR EAX,EAX
00e28ca7  4889c1                  MOV RCX,RAX
00e28caa  e8b1b364ff              CALL 0x00474060
00e28caf  4889c8                  MOV RAX,RCX
00e28cb2  4c89c9                  MOV RCX,R9
00e28cb5  e8a6b364ff              CALL 0x00474060
00e28cba  4983c110                ADD R9,0x10
00e28cbe  48ffc3                  INC RBX
00e28cc1  4c39c3                  CMP RBX,R8
00e28cc4  0f8d30010000            JGE 0x00e28dfa
00e28cca  4d8b21                  MOV R12,qword ptr [R9]
00e28ccd  4d85e4                  TEST R12,R12
00e28cd0  0f8418010000            JZ 0x00e28dee
00e28cd6  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e28cde  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e28ce6  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e28ceb  4d8b7908                MOV R15,qword ptr [R9 + 0x8]
00e28cef  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28cf6  757b                    JNZ 0x00e28d73
00e28cf8  4d39dc                  CMP R12,R11
00e28cfb  756a                    JNZ 0x00e28d67
00e28cfd  498b17                  MOV RDX,qword ptr [R15]
00e28d00  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e28d04  31c0                    XOR EAX,EAX
00e28d06  4889fb                  MOV RBX,RDI
00e28d09  4889f1                  MOV RCX,RSI
00e28d0c  4889d7                  MOV RDI,RDX
00e28d0f  4c89c6                  MOV RSI,R8
00e28d12  e8690763ff              CALL 0x00459480
00e28d17  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28d1f  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28d27  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28d2f  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28d37  4c8d15a2121000          LEA R10,[0xf29fe0]
00e28d3e  4c8d1d7b171100          LEA R11,[0xf3a4c0]
00e28d45  4c8d2db43a1600          LEA R13,[0xf8c800]
00e28d4c  4889de                  MOV RSI,RBX
00e28d4f  4889c7                  MOV RDI,RAX
00e28d52  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28d5a  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28d62  e953ffffff              JMP 0x00e28cba
00e28d67  4c8d2d923a1600          LEA R13,[0xf8c800]
00e28d6e  e947ffffff              JMP 0x00e28cba
00e28d73  4181fda495a138          CMP R13D,0x38a195a4
00e28d7a  7566                    JNZ 0x00e28de2
00e28d7c  4c8d2d7d3a1600          LEA R13,[0xf8c800]
00e28d83  4d39ec                  CMP R12,R13
00e28d86  0f852effffff            JNZ 0x00e28cba
00e28d8c  4889b42408020000        MOV qword ptr [RSP + 0x208],RSI
00e28d94  4889bc24e8020000        MOV qword ptr [RSP + 0x2e8],RDI
00e28d9c  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e28da4  488d7fe0                LEA RDI,[RDI + -0x20]
00e28da8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e28dad  488d6c24f0              LEA RBP,[RSP + -0x10]
00e28db2  e8d4b564ff              CALL 0x0047438b
00e28db7  488b6d00                MOV RBP,qword ptr [RBP]
00e28dbb  4c89e8                  MOV RAX,R13
00e28dbe  4c89fb                  MOV RBX,R15
00e28dc1  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e28dc9  e8f2b35eff              CALL 0x004141c0
00e28dce  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e28dd6  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e28dde  6690                    NOP
00e28de0  eb53                    JMP 0x00e28e35
00e28de2  4c8d2d173a1600          LEA R13,[0xf8c800]
00e28de9  e9ccfeffff              JMP 0x00e28cba
00e28dee  4c8d2d0b3a1600          LEA R13,[0xf8c800]
00e28df5  e9c0feffff              JMP 0x00e28cba
00e28dfa  4989f1                  MOV R9,RSI
00e28dfd  4989f8                  MOV R8,RDI
00e28e00  e98aecffff              JMP 0x00e27a8f
00e28e05  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e28e0d  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e28e15  488d842450030000        LEA RAX,[RSP + 0x350]
00e28e1d  0f1f00                  NOP dword ptr [RAX]
00e28e20  e83bb65eff              CALL 0x00414460
00e28e25  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e28e2d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e28e35  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e28e3e  6690                    NOP
00e28e40  7465                    JZ 0x00e28ea7
00e28e42  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e28e4a  4c8b02                  MOV R8,qword ptr [RDX]
00e28e4d  4d85c0                  TEST R8,R8
00e28e50  744a                    JZ 0x00e28e9c
00e28e52  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e28e5a  752e                    JNZ 0x00e28e8a
00e28e5c  4c8d0d5d161100          LEA R9,[0xf3a4c0]
00e28e63  4d39c8                  CMP R8,R9
00e28e66  7529                    JNZ 0x00e28e91
00e28e68  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e28e6c  488b3a                  MOV RDI,qword ptr [RDX]
00e28e6f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e28e73  4889cb                  MOV RBX,RCX
00e28e76  4889c1                  MOV RCX,RAX
00e28e79  31c0                    XOR EAX,EAX
00e28e7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e28e80  e8fb0563ff              CALL 0x00459480
00e28e85  e97bffffff              JMP 0x00e28e05
00e28e8a  4c8d0d2f161100          LEA R9,[0xf3a4c0]
00e28e91  4889c3                  MOV RBX,RAX
00e28e94  4889c8                  MOV RAX,RCX
00e28e97  e969ffffff              JMP 0x00e28e05
00e28e9c  4889c3                  MOV RBX,RAX
00e28e9f  4889c8                  MOV RAX,RCX
00e28ea2  e95effffff              JMP 0x00e28e05
00e28ea7  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28eaf  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e28eb7  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e28ebf  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e28ec7  4c8d1512111000          LEA R10,[0xf29fe0]
00e28ece  4c8d1deb151100          LEA R11,[0xf3a4c0]
00e28ed5  4c8d2d24391600          LEA R13,[0xf8c800]
00e28edc  4889c6                  MOV RSI,RAX
00e28edf  4889cf                  MOV RDI,RCX
00e28ee2  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28eea  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e28ef2  e9c3fdffff              JMP 0x00e28cba
00e28ef7  31c0                    XOR EAX,EAX
00e28ef9  4889c1                  MOV RCX,RAX
00e28efc  0f1f4000                NOP dword ptr [RAX]
00e28f00  e85bb164ff              CALL 0x00474060
00e28f05  4983c210                ADD R10,0x10
00e28f09  48ffc1                  INC RCX
00e28f0c  4c39c9                  CMP RCX,R9
00e28f0f  0f8d3c010000            JGE 0x00e29051
00e28f15  4d8b22                  MOV R12,qword ptr [R10]
00e28f18  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e28f20  4d85e4                  TEST R12,R12
00e28f23  0f841c010000            JZ 0x00e29045
00e28f29  4c89942418030000        MOV qword ptr [RSP + 0x318],R10
00e28f31  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e28f39  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e28f3e  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e28f42  4181fdb8cd7807          CMP R13D,0x778cdb8
00e28f49  757a                    JNZ 0x00e28fc5
00e28f4b  4c8d2d6e151100          LEA R13,[0xf3a4c0]
00e28f52  4d39ec                  CMP R12,R13
00e28f55  755d                    JNZ 0x00e28fb4
00e28f57  498b3f                  MOV RDI,qword ptr [R15]
00e28f5a  498b5708                MOV RDX,qword ptr [R15 + 0x8]
00e28f5e  31c0                    XOR EAX,EAX
00e28f60  4889d9                  MOV RCX,RBX
00e28f63  4889f3                  MOV RBX,RSI
00e28f66  4889d6                  MOV RSI,RDX
00e28f69  e8120563ff              CALL 0x00459480
00e28f6e  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e28f76  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e28f7e  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e28f86  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00e28f8e  4c8b942418030000        MOV R10,qword ptr [RSP + 0x318]
00e28f96  4c8d1d43101000          LEA R11,[0xf29fe0]
00e28f9d  4c8d2d5c381600          LEA R13,[0xf8c800]
00e28fa4  4889c6                  MOV RSI,RAX
00e28fa7  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e28faf  e951ffffff              JMP 0x00e28f05
00e28fb4  4c8d2d45381600          LEA R13,[0xf8c800]
00e28fbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e28fc0  e940ffffff              JMP 0x00e28f05
00e28fc5  4181fda495a138          CMP R13D,0x38a195a4
00e28fcc  756a                    JNZ 0x00e29038
00e28fce  4c8d2d2b381600          LEA R13,[0xf8c800]
00e28fd5  4d39ec                  CMP R12,R13
00e28fd8  0f8527ffffff            JNZ 0x00e28f05
00e28fde  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00e28fe6  4889b424f0020000        MOV qword ptr [RSP + 0x2f0],RSI
00e28fee  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e28ff6  488d7fe0                LEA RDI,[RDI + -0x20]
00e28ffa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e29000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e29005  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2900a  e87cb364ff              CALL 0x0047438b
00e2900f  488b6d00                MOV RBP,qword ptr [RBP]
00e29013  4c89e8                  MOV RAX,R13
00e29016  4c89fb                  MOV RBX,R15
00e29019  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e29021  e89ab15eff              CALL 0x004141c0
00e29026  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00e2902e  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e29036  eb5d                    JMP 0x00e29095
00e29038  4c8d2dc1371600          LEA R13,[0xf8c800]
00e2903f  90                      NOP
00e29040  e9c0feffff              JMP 0x00e28f05
00e29045  4c8d2db4371600          LEA R13,[0xf8c800]
00e2904c  e9b4feffff              JMP 0x00e28f05
00e29051  4c8d1d68141100          LEA R11,[0xf3a4c0]
00e29058  4989d9                  MOV R9,RBX
00e2905b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29060  e9bbdfffff              JMP 0x00e27020
00e29065  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e2906d  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e29075  488d842450030000        LEA RAX,[RSP + 0x350]
00e2907d  0f1f00                  NOP dword ptr [RAX]
00e29080  e8dbb35eff              CALL 0x00414460
00e29085  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e2908d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e29095  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e2909e  6690                    NOP
00e290a0  7465                    JZ 0x00e29107
00e290a2  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e290aa  4c8b02                  MOV R8,qword ptr [RDX]
00e290ad  4d85c0                  TEST R8,R8
00e290b0  744a                    JZ 0x00e290fc
00e290b2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e290ba  752e                    JNZ 0x00e290ea
00e290bc  4c8d0dfd131100          LEA R9,[0xf3a4c0]
00e290c3  4d39c8                  CMP R8,R9
00e290c6  7529                    JNZ 0x00e290f1
00e290c8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e290cc  488b3a                  MOV RDI,qword ptr [RDX]
00e290cf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e290d3  4889cb                  MOV RBX,RCX
00e290d6  4889c1                  MOV RCX,RAX
00e290d9  31c0                    XOR EAX,EAX
00e290db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e290e0  e89b0363ff              CALL 0x00459480
00e290e5  e97bffffff              JMP 0x00e29065
00e290ea  4c8d0dcf131100          LEA R9,[0xf3a4c0]
00e290f1  4889c3                  MOV RBX,RAX
00e290f4  4889c8                  MOV RAX,RCX
00e290f7  e969ffffff              JMP 0x00e29065
00e290fc  4889c3                  MOV RBX,RAX
00e290ff  4889c8                  MOV RAX,RCX
00e29102  e95effffff              JMP 0x00e29065
00e29107  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2910f  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e29117  4c8b8c2460020000        MOV R9,qword ptr [RSP + 0x260]
00e2911f  4c8b942418030000        MOV R10,qword ptr [RSP + 0x318]
00e29127  4c8d1db20e1000          LEA R11,[0xf29fe0]
00e2912e  4c8d2dcb361600          LEA R13,[0xf8c800]
00e29135  4889c3                  MOV RBX,RAX
00e29138  4889ce                  MOV RSI,RCX
00e2913b  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e29143  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e2914b  e9b5fdffff              JMP 0x00e28f05
00e29150  31c0                    XOR EAX,EAX
00e29152  4889c1                  MOV RCX,RAX
00e29155  e806af64ff              CALL 0x00474060
00e2915a  4983c110                ADD R9,0x10
00e2915e  48ffc1                  INC RCX
00e29161  4c39c1                  CMP RCX,R8
00e29164  0f8d2b010000            JGE 0x00e29295
00e2916a  4d8b19                  MOV R11,qword ptr [R9]
00e2916d  4d85db                  TEST R11,R11
00e29170  0f8413010000            JZ 0x00e29289
00e29176  4c898c2418030000        MOV qword ptr [RSP + 0x318],R9
00e2917e  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e29186  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e2918a  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00e2918e  4181fcb8cd7807          CMP R12D,0x778cdb8
00e29195  7570                    JNZ 0x00e29207
00e29197  4c8d2522131100          LEA R12,[0xf3a4c0]
00e2919e  6690                    NOP
00e291a0  4d39e3                  CMP R11,R12
00e291a3  7556                    JNZ 0x00e291fb
00e291a5  498b7d00                MOV RDI,qword ptr [R13]
00e291a9  498b5508                MOV RDX,qword ptr [R13 + 0x8]
00e291ad  31c0                    XOR EAX,EAX
00e291af  4889d9                  MOV RCX,RBX
00e291b2  4889f3                  MOV RBX,RSI
00e291b5  4889d6                  MOV RSI,RDX
00e291b8  e8c30263ff              CALL 0x00459480
00e291bd  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e291c5  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e291cd  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e291d5  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e291dd  4c8d15fc0d1000          LEA R10,[0xf29fe0]
00e291e4  4c8d2515361600          LEA R12,[0xf8c800]
00e291eb  4889c6                  MOV RSI,RAX
00e291ee  0fb684246f010000        MOVZX EAX,byte ptr [RSP + 0x16f]
00e291f6  e95fffffff              JMP 0x00e2915a
00e291fb  4c8d25fe351600          LEA R12,[0xf8c800]
00e29202  e953ffffff              JMP 0x00e2915a
00e29207  4181fca495a138          CMP R12D,0x38a195a4
00e2920e  756d                    JNZ 0x00e2927d
00e29210  4c8d25e9351600          LEA R12,[0xf8c800]
00e29217  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e29220  4d39e3                  CMP R11,R12
00e29223  0f8531ffffff            JNZ 0x00e2915a
00e29229  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e29231  4889b424f8020000        MOV qword ptr [RSP + 0x2f8],RSI
00e29239  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e29241  488d7fe0                LEA RDI,[RDI + -0x20]
00e29245  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e2924a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2924f  e837b164ff              CALL 0x0047438b
00e29254  488b6d00                MOV RBP,qword ptr [RBP]
00e29258  4c89e0                  MOV RAX,R12
00e2925b  4c89eb                  MOV RBX,R13
00e2925e  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e29266  e855af5eff              CALL 0x004141c0
00e2926b  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e29273  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e2927b  eb58                    JMP 0x00e292d5
00e2927d  4c8d257c351600          LEA R12,[0xf8c800]
00e29284  e9d1feffff              JMP 0x00e2915a
00e29289  4c8d2570351600          LEA R12,[0xf8c800]
00e29290  e9c5feffff              JMP 0x00e2915a
00e29295  4989d9                  MOV R9,RBX
00e29298  4989f0                  MOV R8,RSI
00e2929b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e292a0  e9cad2ffff              JMP 0x00e2656f
00e292a5  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e292ad  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e292b5  488d842450030000        LEA RAX,[RSP + 0x350]
00e292bd  0f1f00                  NOP dword ptr [RAX]
00e292c0  e89bb15eff              CALL 0x00414460
00e292c5  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e292cd  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e292d5  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e292de  6690                    NOP
00e292e0  7465                    JZ 0x00e29347
00e292e2  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e292ea  4c8b02                  MOV R8,qword ptr [RDX]
00e292ed  4d85c0                  TEST R8,R8
00e292f0  744a                    JZ 0x00e2933c
00e292f2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e292fa  752e                    JNZ 0x00e2932a
00e292fc  4c8d0dbd111100          LEA R9,[0xf3a4c0]
00e29303  4d39c8                  CMP R8,R9
00e29306  7529                    JNZ 0x00e29331
00e29308  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2930c  488b3a                  MOV RDI,qword ptr [RDX]
00e2930f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e29313  4889cb                  MOV RBX,RCX
00e29316  4889c1                  MOV RCX,RAX
00e29319  31c0                    XOR EAX,EAX
00e2931b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29320  e85b0163ff              CALL 0x00459480
00e29325  e97bffffff              JMP 0x00e292a5
00e2932a  4c8d0d8f111100          LEA R9,[0xf3a4c0]
00e29331  4889c3                  MOV RBX,RAX
00e29334  4889c8                  MOV RAX,RCX
00e29337  e969ffffff              JMP 0x00e292a5
00e2933c  4889c3                  MOV RBX,RAX
00e2933f  4889c8                  MOV RAX,RCX
00e29342  e95effffff              JMP 0x00e292a5
00e29347  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e2934f  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e29357  4c8b8c2418030000        MOV R9,qword ptr [RSP + 0x318]
00e2935f  4c8d157a0c1000          LEA R10,[0xf29fe0]
00e29366  4c8d2593341600          LEA R12,[0xf8c800]
00e2936d  4889c3                  MOV RBX,RAX
00e29370  4889ce                  MOV RSI,RCX
00e29373  0fb684246f010000        MOVZX EAX,byte ptr [RSP + 0x16f]
00e2937b  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e29383  e9d2fdffff              JMP 0x00e2915a
00e29388  31c0                    XOR EAX,EAX
00e2938a  4889c1                  MOV RCX,RAX
00e2938d  e8ceac64ff              CALL 0x00474060
00e29392  31c0                    XOR EAX,EAX
00e29394  4889c1                  MOV RCX,RAX
00e29397  e8c4ac64ff              CALL 0x00474060
00e2939c  4c89c0                  MOV RAX,R8
00e2939f  4889d1                  MOV RCX,RDX
00e293a2  e9c3d0ffff              JMP 0x00e2646a
00e293a7  4983c010                ADD R8,0x10
00e293ab  48ffc0                  INC RAX
00e293ae  4839d0                  CMP RAX,RDX
00e293b1  0f8d1a010000            JGE 0x00e294d1
00e293b7  4d8b10                  MOV R10,qword ptr [R8]
00e293ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e293c0  4d85d2                  TEST R10,R10
00e293c3  0f84fc000000            JZ 0x00e294c5
00e293c9  4c89842418030000        MOV qword ptr [RSP + 0x318],R8
00e293d1  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e293d9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e293dd  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e293e1  4181fbb8cd7807          CMP R11D,0x778cdb8
00e293e8  755b                    JNZ 0x00e29445
00e293ea  4c8d1dcf101100          LEA R11,[0xf3a4c0]
00e293f1  4d39da                  CMP R10,R11
00e293f4  7541                    JNZ 0x00e29437
00e293f6  498b3c24                MOV RDI,qword ptr [R12]
00e293fa  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e293ff  31c0                    XOR EAX,EAX
00e29401  e87a0063ff              CALL 0x00459480
00e29406  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e2940e  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e29416  4c8d0dc30b1000          LEA R9,[0xf29fe0]
00e2941d  4c8d1ddc331600          LEA R11,[0xf8c800]
00e29424  4889d9                  MOV RCX,RBX
00e29427  4889c3                  MOV RBX,RAX
00e2942a  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e29432  e970ffffff              JMP 0x00e293a7
00e29437  4c8d1dc2331600          LEA R11,[0xf8c800]
00e2943e  6690                    NOP
00e29440  e962ffffff              JMP 0x00e293a7
00e29445  4181fba495a138          CMP R11D,0x38a195a4
00e2944c  756a                    JNZ 0x00e294b8
00e2944e  4c8d1dab331600          LEA R11,[0xf8c800]
00e29455  4d39da                  CMP R10,R11
00e29458  0f8549ffffff            JNZ 0x00e293a7
00e2945e  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e29466  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00e2946e  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e29476  488d7fe0                LEA RDI,[RDI + -0x20]
00e2947a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e29480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e29485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2948a  e8fcae64ff              CALL 0x0047438b
00e2948f  488b6d00                MOV RBP,qword ptr [RBP]
00e29493  4c89d8                  MOV RAX,R11
00e29496  4c89e3                  MOV RBX,R12
00e29499  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e294a1  e81aad5eff              CALL 0x004141c0
00e294a6  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e294ae  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e294b6  eb5d                    JMP 0x00e29515
00e294b8  4c8d1d41331600          LEA R11,[0xf8c800]
00e294bf  90                      NOP
00e294c0  e9e2feffff              JMP 0x00e293a7
00e294c5  4c8d1d34331600          LEA R11,[0xf8c800]
00e294cc  e9d6feffff              JMP 0x00e293a7
00e294d1  4c8d0de80f1100          LEA R9,[0xf3a4c0]
00e294d8  4989c8                  MOV R8,RCX
00e294db  4889da                  MOV RDX,RBX
00e294de  6690                    NOP
00e294e0  e9b7feffff              JMP 0x00e2939c
00e294e5  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e294ed  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e294f5  488d842450030000        LEA RAX,[RSP + 0x350]
00e294fd  0f1f00                  NOP dword ptr [RAX]
00e29500  e85baf5eff              CALL 0x00414460
00e29505  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e2950d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e29515  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e2951e  6690                    NOP
00e29520  7465                    JZ 0x00e29587
00e29522  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2952a  4c8b02                  MOV R8,qword ptr [RDX]
00e2952d  4d85c0                  TEST R8,R8
00e29530  744a                    JZ 0x00e2957c
00e29532  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2953a  752e                    JNZ 0x00e2956a
00e2953c  4c8d0d7d0f1100          LEA R9,[0xf3a4c0]
00e29543  4d39c8                  CMP R8,R9
00e29546  7529                    JNZ 0x00e29571
00e29548  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e2954c  488b3a                  MOV RDI,qword ptr [RDX]
00e2954f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e29553  4889cb                  MOV RBX,RCX
00e29556  4889c1                  MOV RCX,RAX
00e29559  31c0                    XOR EAX,EAX
00e2955b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e29560  e81bff62ff              CALL 0x00459480
00e29565  e97bffffff              JMP 0x00e294e5
00e2956a  4c8d0d4f0f1100          LEA R9,[0xf3a4c0]
00e29571  4889c3                  MOV RBX,RAX
00e29574  4889c8                  MOV RAX,RCX
00e29577  e969ffffff              JMP 0x00e294e5
00e2957c  4889c3                  MOV RBX,RAX
00e2957f  4889c8                  MOV RAX,RCX
00e29582  e95effffff              JMP 0x00e294e5
00e29587  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e2958f  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e29597  4c8d0d420a1000          LEA R9,[0xf29fe0]
00e2959e  4c8d1d5b321600          LEA R11,[0xf8c800]
00e295a5  4889cb                  MOV RBX,RCX
00e295a8  4889c1                  MOV RCX,RAX
00e295ab  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e295b3  e9effdffff              JMP 0x00e293a7
00e295b8  31c0                    XOR EAX,EAX
00e295ba  4889c1                  MOV RCX,RAX
00e295bd  0f1f00                  NOP dword ptr [RAX]
00e295c0  e89baa64ff              CALL 0x00474060
00e295c5  31c0                    XOR EAX,EAX
00e295c7  4889c1                  MOV RCX,RAX
00e295ca  e891aa64ff              CALL 0x00474060
00e295cf  4889c8                  MOV RAX,RCX
00e295d2  4889d1                  MOV RCX,RDX
00e295d5  e94acdffff              JMP 0x00e26324
00e295da  4983c010                ADD R8,0x10
00e295de  48ffc0                  INC RAX
00e295e1  4839d0                  CMP RAX,RDX
00e295e4  0f8d0c010000            JGE 0x00e296f6
00e295ea  4d8b18                  MOV R11,qword ptr [R8]
00e295ed  4d85db                  TEST R11,R11
00e295f0  0f84f4000000            JZ 0x00e296ea
00e295f6  4c89842418030000        MOV qword ptr [RSP + 0x318],R8
00e295fe  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e29606  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e2960a  4d8b6808                MOV R13,qword ptr [R8 + 0x8]
00e2960e  4181fcb8cd7807          CMP R12D,0x778cdb8
00e29615  755a                    JNZ 0x00e29671
00e29617  4d39cb                  CMP R11,R9
00e2961a  7549                    JNZ 0x00e29665
00e2961c  498b7d00                MOV RDI,qword ptr [R13]
00e29620  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e29624  31c0                    XOR EAX,EAX
00e29626  e855fe62ff              CALL 0x00459480
00e2962b  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e29633  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e2963b  4c8d0d7e0e1100          LEA R9,[0xf3a4c0]
00e29642  4c8d1597091000          LEA R10,[0xf29fe0]
00e29649  4c8d25b0311600          LEA R12,[0xf8c800]
00e29650  4889d9                  MOV RCX,RBX
00e29653  4889c3                  MOV RBX,RAX
00e29656  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e2965e  6690                    NOP
00e29660  e975ffffff              JMP 0x00e295da
00e29665  4c8d2594311600          LEA R12,[0xf8c800]
00e2966c  e969ffffff              JMP 0x00e295da
00e29671  4181fca495a138          CMP R12D,0x38a195a4
00e29678  7564                    JNZ 0x00e296de
00e2967a  4c8d257f311600          LEA R12,[0xf8c800]
00e29681  4d39e3                  CMP R11,R12
00e29684  0f8550ffffff            JNZ 0x00e295da
00e2968a  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e29692  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00e2969a  488dbc2450030000        LEA RDI,[RSP + 0x350]
00e296a2  488d7fe0                LEA RDI,[RDI + -0x20]
00e296a6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e296ab  488d6c24f0              LEA RBP,[RSP + -0x10]
00e296b0  e8d6ac64ff              CALL 0x0047438b
00e296b5  488b6d00                MOV RBP,qword ptr [RBP]
00e296b9  4c89e0                  MOV RAX,R12
00e296bc  4c89eb                  MOV RBX,R13
00e296bf  488d8c2450030000        LEA RCX,[RSP + 0x350]
00e296c7  e8f4aa5eff              CALL 0x004141c0
00e296cc  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e296d4  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e296dc  eb4d                    JMP 0x00e2972b
00e296de  4c8d251b311600          LEA R12,[0xf8c800]
00e296e5  e9f0feffff              JMP 0x00e295da
00e296ea  4c8d250f311600          LEA R12,[0xf8c800]
00e296f1  e9e4feffff              JMP 0x00e295da
00e296f6  4889da                  MOV RDX,RBX
00e296f9  e9d1feffff              JMP 0x00e295cf
00e296fe  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e29706  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e2970e  488d842450030000        LEA RAX,[RSP + 0x350]
00e29716  e845ad5eff              CALL 0x00414460
00e2971b  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e29723  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e2972b  4883bc245003000000      CMP qword ptr [RSP + 0x350],0x0
00e29734  745d                    JZ 0x00e29793
00e29736  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e2973e  4c8b02                  MOV R8,qword ptr [RDX]
00e29741  4d85c0                  TEST R8,R8
00e29744  7442                    JZ 0x00e29788
00e29746  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e2974e  7526                    JNZ 0x00e29776
00e29750  4c8d0d690d1100          LEA R9,[0xf3a4c0]
00e29757  4d39c8                  CMP R8,R9
00e2975a  7521                    JNZ 0x00e2977d
00e2975c  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e29760  488b3a                  MOV RDI,qword ptr [RDX]
00e29763  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e29767  4889cb                  MOV RBX,RCX
00e2976a  4889c1                  MOV RCX,RAX
00e2976d  31c0                    XOR EAX,EAX
00e2976f  e80cfd62ff              CALL 0x00459480
00e29774  eb88                    JMP 0x00e296fe
00e29776  4c8d0d430d1100          LEA R9,[0xf3a4c0]
00e2977d  4889c3                  MOV RBX,RAX
00e29780  4889c8                  MOV RAX,RCX
00e29783  e976ffffff              JMP 0x00e296fe
00e29788  4889c3                  MOV RBX,RAX
00e2978b  4889c8                  MOV RAX,RCX
00e2978e  e96bffffff              JMP 0x00e296fe
00e29793  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e2979b  4c8b842418030000        MOV R8,qword ptr [RSP + 0x318]
00e297a3  4c8d0d160d1100          LEA R9,[0xf3a4c0]
00e297aa  4c8d152f081000          LEA R10,[0xf29fe0]
00e297b1  4c8d2548301600          LEA R12,[0xf8c800]
00e297b8  4889cb                  MOV RBX,RCX
00e297bb  4889c1                  MOV RCX,RAX
00e297be  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e297c6  e90ffeffff              JMP 0x00e295da
00e297cb  31c0                    XOR EAX,EAX
00e297cd  4889c1                  MOV RCX,RAX
00e297d0  e88ba864ff              CALL 0x00474060
00e297d5  4889d0                  MOV RAX,RDX
00e297d8  e883a864ff              CALL 0x00474060
00e297de  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e297e3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e297e8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e297ed  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e297f2  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e297f7  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e297fc  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e29801  e8da8564ff              CALL 0x00471de0
00e29806  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e2980b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e29810  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e29815  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e2981a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e2981f  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e29824  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e29829  e932c7ffff              JMP 0x00e25f60
