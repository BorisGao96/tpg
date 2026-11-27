// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForEvaluate
// function_id: FUNC-0xe63400
// entry: 0xe63400  body_end(excl): 0xe6445c
// instructions: 794

00e63400  4c8da42458fbffff        LEA R12,[RSP + -0x4a8]
00e63408  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6340c  0f8623100000            JBE 0x00e64435
00e63412  55                      PUSH RBP
00e63413  4889e5                  MOV RBP,RSP
00e63416  4881ec20050000          SUB RSP,0x520
00e6341d  4889842430050000        MOV qword ptr [RSP + 0x530],RAX
00e63425  48899c2438050000        MOV qword ptr [RSP + 0x538],RBX
00e6342d  48898c2440050000        MOV qword ptr [RSP + 0x540],RCX
00e63435  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6343c  4889c8                  MOV RAX,RCX
00e6343f  90                      NOP
00e63440  ffd2                    CALL RDX
00e63442  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e63447  7508                    JNZ 0x00e63451
00e63449  31c9                    XOR ECX,ECX
00e6344b  31db                    XOR EBX,EBX
00e6344d  31c0                    XOR EAX,EAX
00e6344f  eb42                    JMP 0x00e63493
00e63451  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e63459  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e63460  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e63468  ffd2                    CALL RDX
00e6346a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6346e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e63472  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6347a  488d051f261400          LEA RAX,[0xfa5aa0]
00e63481  e8fac95aff              CALL 0x0040fe80
00e63486  488b9c2488010000        MOV RBX,qword ptr [RSP + 0x188]
00e6348e  e88de661ff              CALL 0x00481b20
00e63493  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e6349b  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e634a3  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e634ab  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00e634b3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e634ba  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e634c2  ffd6                    CALL RSI
00e634c4  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e634cc  488d050d731a00          LEA RAX,[0x100a7e0]
00e634d3  e8a8ee5aff              CALL 0x00412380
00e634d8  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e634e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e634e4  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e634ec  48895010                MOV qword ptr [RAX + 0x10],RDX
00e634f0  833de960430100          CMP dword ptr [0x022995e0],0x0
00e634f7  750a                    JNZ 0x00e63503
00e634f9  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e63501  eb10                    JMP 0x00e63513
00e63503  e8980761ff              CALL 0x00473ca0
00e63508  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e63510  498933                  MOV qword ptr [R11],RSI
00e63513  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e6351b  488930                  MOV qword ptr [RAX],RSI
00e6351e  488d1d7b35c900          LEA RBX,[0x1af6aa0]
00e63525  4889c1                  MOV RCX,RAX
00e63528  488d05712a1400          LEA RAX,[0xfa5fa0]
00e6352f  e84cca5aff              CALL 0x0040ff80
00e63534  4885c0                  TEST RAX,RAX
00e63537  7445                    JZ 0x00e6357e
00e63539  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00e63542  488d0d5735c900          LEA RCX,[0x1af6aa0]
00e63549  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e63551  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e63559  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e63561  488d0578691a00          LEA RAX,[0x1009ee0]
00e63568  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e63570  e84bc55aff              CALL 0x0040fac0
00e63575  488d0d1c7ec900          LEA RCX,[0x1afb398]
00e6357c  eb43                    JMP 0x00e635c1
00e6357e  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e63587  488d0d1235c900          LEA RCX,[0x1af6aa0]
00e6358e  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e63596  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e6359e  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e635a6  488d05d3941900          LEA RAX,[0xffca80]
00e635ad  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e635b5  e806c55aff              CALL 0x0040fac0
00e635ba  488d0dff7dc900          LEA RCX,[0x1afb3c0]
00e635c1  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e635c9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e635cd  833d0c60430100          CMP dword ptr [0x022995e0],0x0
00e635d4  7410                    JZ 0x00e635e6
00e635d6  e8e50661ff              CALL 0x00473cc0
00e635db  498903                  MOV qword ptr [R11],RAX
00e635de  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e635e2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e635e6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e635ea  488d052f312500          LEA RAX,[0x10b6720]
00e635f1  e88aed5aff              CALL 0x00412380
00e635f6  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e635fe  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e63606  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6360d  488d1dcc210b00          LEA RBX,[0xf157e0]
00e63614  4889c6                  MOV RSI,RAX
00e63617  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6361f  4889f1                  MOV RCX,RSI
00e63622  ffd2                    CALL RDX
00e63624  4885c0                  TEST RAX,RAX
00e63627  0f841e010000            JZ 0x00e6374b
00e6362d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e63631  4889d8                  MOV RAX,RBX
00e63634  ffd1                    CALL RCX
00e63636  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e6363e  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e63646  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e6364e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e63655  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6365d  ffd2                    CALL RDX
00e6365f  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e63667  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e6366f  488d05aa8c0e00          LEA RAX,[0xf4c320]
00e63676  e805ed5aff              CALL 0x00412380
00e6367b  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e63683  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6368b  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e63693  e888c65aff              CALL 0x0040fd20
00e63698  488d0d216e0d00          LEA RCX,[0xf3a4c0]
00e6369f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e636a7  48890a                  MOV qword ptr [RDX],RCX
00e636aa  833d2f5f430100          CMP dword ptr [0x022995e0],0x0
00e636b1  7410                    JZ 0x00e636c3
00e636b3  e8080661ff              CALL 0x00473cc0
00e636b8  498903                  MOV qword ptr [R11],RAX
00e636bb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e636bf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e636c3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e636c7  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e636cf  488b9c2420010000        MOV RBX,qword ptr [RSP + 0x120]
00e636d7  e844c65aff              CALL 0x0040fd20
00e636dc  488d0ddd6d0d00          LEA RCX,[0xf3a4c0]
00e636e3  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e636eb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e636ef  833dea5e430100          CMP dword ptr [0x022995e0],0x0
00e636f6  7410                    JZ 0x00e63708
00e636f8  e8c30561ff              CALL 0x00473cc0
00e636fd  498903                  MOV qword ptr [R11],RAX
00e63700  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e63704  4d894308                MOV qword ptr [R11 + 0x8],R8
00e63708  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6370c  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e63714  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e6371c  4889d1                  MOV RCX,RDX
00e6371f  bf02000000              MOV EDI,0x2
00e63724  4889fe                  MOV RSI,RDI
00e63727  e87487ebff              CALL 0x00d1bea0
00e6372c  b890010000              MOV EAX,0x190
00e63731  bbe9030000              MOV EBX,0x3e9
00e63736  488d0d9f622b00          LEA RCX,[0x11199dc]
00e6373d  bf24000000              MOV EDI,0x24
00e63742  4881c420050000          ADD RSP,0x520
00e63749  5d                      POP RBP
00e6374a  c3                      RET
00e6374b  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e63753  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6375a  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e63762  ffd2                    CALL RDX
00e63764  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6376c  488d056d701a00          LEA RAX,[0x100a7e0]
00e63773  e808ec5aff              CALL 0x00412380
00e63778  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e63780  48894808                MOV qword ptr [RAX + 0x8],RCX
00e63784  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e6378c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e63790  833d495e430100          CMP dword ptr [0x022995e0],0x0
00e63797  750a                    JNZ 0x00e637a3
00e63799  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e637a1  eb10                    JMP 0x00e637b3
00e637a3  e8f80461ff              CALL 0x00473ca0
00e637a8  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e637b0  498913                  MOV qword ptr [R11],RDX
00e637b3  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e637bb  488910                  MOV qword ptr [RAX],RDX
00e637be  488d1ddb32c900          LEA RBX,[0x1af6aa0]
00e637c5  4889c1                  MOV RCX,RAX
00e637c8  488d05d1271400          LEA RAX,[0xfa5fa0]
00e637cf  e8acc75aff              CALL 0x0040ff80
00e637d4  4885c0                  TEST RAX,RAX
00e637d7  743c                    JZ 0x00e63815
00e637d9  488d0dc032c900          LEA RCX,[0x1af6aa0]
00e637e0  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e637e8  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e637f0  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e637f8  488d05e1661a00          LEA RAX,[0x1009ee0]
00e637ff  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e63807  e8b4c25aff              CALL 0x0040fac0
00e6380c  488d0d857bc900          LEA RCX,[0x1afb398]
00e63813  eb3a                    JMP 0x00e6384f
00e63815  488d0d8432c900          LEA RCX,[0x1af6aa0]
00e6381c  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e63824  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e6382c  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e63834  488d0545921900          LEA RAX,[0xffca80]
00e6383b  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e63843  e878c25aff              CALL 0x0040fac0
00e63848  488d0d717bc900          LEA RCX,[0x1afb3c0]
00e6384f  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e63857  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6385b  833d7e5d430100          CMP dword ptr [0x022995e0],0x0
00e63862  7410                    JZ 0x00e63874
00e63864  e8570461ff              CALL 0x00473cc0
00e63869  498903                  MOV qword ptr [R11],RAX
00e6386c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e63870  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e63874  48894248                MOV qword ptr [RDX + 0x48],RAX
00e63878  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e63880  48c741080c000000        MOV qword ptr [RCX + 0x8],0xc
00e63888  833d515d430100          CMP dword ptr [0x022995e0],0x0
00e6388f  740b                    JZ 0x00e6389c
00e63891  488b11                  MOV RDX,qword ptr [RCX]
00e63894  e8070461ff              CALL 0x00473ca0
00e63899  498913                  MOV qword ptr [R11],RDX
00e6389c  488d15e6642900          LEA RDX,[0x10f9d89]
00e638a3  488911                  MOV qword ptr [RCX],RDX
00e638a6  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e638ae  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e638b6  e86572ebff              CALL 0x00d1ab20
00e638bb  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e638c3  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e638cb  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00e638d4  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e638dc  0f1f4000                NOP dword ptr [RAX]
00e638e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e638e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e638ea  e8930a61ff              CALL 0x00474382
00e638ef  488b6d00                MOV RBP,qword ptr [RBP]
00e638f3  488b8c2430050000        MOV RCX,qword ptr [RSP + 0x530]
00e638fb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e638ff  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e63903  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e63907  4889c7                  MOV RDI,RAX
00e6390a  4889f0                  MOV RAX,RSI
00e6390d  4889de                  MOV RSI,RBX
00e63910  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00e63918  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e63920  ffd2                    CALL RDX
00e63922  488b1424                MOV RDX,qword ptr [RSP]
00e63926  48899424a0020000        MOV qword ptr [RSP + 0x2a0],RDX
00e6392e  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e63936  488d742408              LEA RSI,[RSP + 0x8]
00e6393b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e63940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e63945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6394a  e8810d61ff              CALL 0x004746d0
00e6394f  488b6d00                MOV RBP,qword ptr [RBP]
00e63953  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e6395b  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e63963  488dbc2420020000        LEA RDI,[RSP + 0x220]
00e6396b  488db424a8020000        LEA RSI,[RSP + 0x2a8]
00e63973  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6397c  0f1f4000                NOP dword ptr [RAX]
00e63980  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e63985  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6398a  e8410d61ff              CALL 0x004746d0
00e6398f  488b6d00                MOV RBP,qword ptr [RBP]
00e63993  4885c0                  TEST RAX,RAX
00e63996  0f851d010000            JNZ 0x00e63ab9
00e6399c  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e639a4  4883bec000000000        CMP qword ptr [RSI + 0xc0],0x0
00e639ac  0f8598000000            JNZ 0x00e63a4a
00e639b2  4883bec800000000        CMP qword ptr [RSI + 0xc8],0x0
00e639ba  751f                    JNZ 0x00e639db
00e639bc  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e639c4  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e639cc  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00e639d4  31c0                    XOR EAX,EAX
00e639d6  e91d010000              JMP 0x00e63af8
00e639db  488d053e890e00          LEA RAX,[0xf4c320]
00e639e2  e899e95aff              CALL 0x00412380
00e639e7  488d0dd26a0d00          LEA RCX,[0xf3a4c0]
00e639ee  488908                  MOV qword ptr [RAX],RCX
00e639f1  488d1518e0c800          LEA RDX,[0x1af1a10]
00e639f8  48895008                MOV qword ptr [RAX + 0x8],RDX
00e639fc  48894810                MOV qword ptr [RAX + 0x10],RCX
00e63a00  488d0db9e0c800          LEA RCX,[0x1af1ac0]
00e63a07  48894818                MOV qword ptr [RAX + 0x18],RCX
00e63a0b  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e63a13  4889c1                  MOV RCX,RAX
00e63a16  bf02000000              MOV EDI,0x2
00e63a1b  4889fe                  MOV RSI,RDI
00e63a1e  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e63a26  e87584ebff              CALL 0x00d1bea0
00e63a2b  b890010000              MOV EAX,0x190
00e63a30  bbe9030000              MOV EBX,0x3e9
00e63a35  488d0da9ff2a00          LEA RCX,[0x11139e5]
00e63a3c  bf20000000              MOV EDI,0x20
00e63a41  4881c420050000          ADD RSP,0x520
00e63a48  5d                      POP RBP
00e63a49  c3                      RET
00e63a4a  488d05cf880e00          LEA RAX,[0xf4c320]
00e63a51  e82ae95aff              CALL 0x00412380
00e63a56  488d0d636a0d00          LEA RCX,[0xf3a4c0]
00e63a5d  488908                  MOV qword ptr [RAX],RCX
00e63a60  488d15a9dfc800          LEA RDX,[0x1af1a10]
00e63a67  48895008                MOV qword ptr [RAX + 0x8],RDX
00e63a6b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e63a6f  488d0daadfc800          LEA RCX,[0x1af1a20]
00e63a76  48894818                MOV qword ptr [RAX + 0x18],RCX
00e63a7a  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e63a82  4889c1                  MOV RCX,RAX
00e63a85  bf02000000              MOV EDI,0x2
00e63a8a  4889fe                  MOV RSI,RDI
00e63a8d  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e63a95  e80684ebff              CALL 0x00d1bea0
00e63a9a  b890010000              MOV EAX,0x190
00e63a9f  bbe9030000              MOV EBX,0x3e9
00e63aa4  488d0dea762a00          LEA RCX,[0x110b195]
00e63aab  bf1a000000              MOV EDI,0x1a
00e63ab0  4881c420050000          ADD RSP,0x520
00e63ab7  5d                      POP RBP
00e63ab8  c3                      RET
00e63ab9  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e63ac1  488b1dd0e83f01          MOV RBX,qword ptr [0x02262398]
00e63ac8  488d05f1b71200          LEA RAX,[0xf8f2c0]
00e63acf  e86c2a5bff              CALL 0x00416540
00e63ad4  488b08                  MOV RCX,qword ptr [RAX]
00e63ad7  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e63adb  b8f4010000              MOV EAX,0x1f4
00e63ae0  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e63ae8  4881c420050000          ADD RSP,0x520
00e63aef  5d                      POP RBP
00e63af0  c3                      RET
00e63af1  4883c220                ADD RDX,0x20
00e63af5  48ffc0                  INC RAX
00e63af8  4c39c0                  CMP RAX,R8
00e63afb  7d69                    JGE 0x00e63b66
00e63afd  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e63b01  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e63b05  75ea                    JNZ 0x00e63af1
00e63b07  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e63b0f  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e63b17  488b1a                  MOV RBX,qword ptr [RDX]
00e63b1a  488b06                  MOV RAX,qword ptr [RSI]
00e63b1d  0f1f00                  NOP dword ptr [RAX]
00e63b20  e85b3c5aff              CALL 0x00407780
00e63b25  84c0                    TEST AL,AL
00e63b27  7522                    JNZ 0x00e63b4b
00e63b29  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e63b31  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e63b39  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e63b41  4c8b842428010000        MOV R8,qword ptr [RSP + 0x128]
00e63b49  eba6                    JMP 0x00e63af1
00e63b4b  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e63b53  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e63b5b  4839d1                  CMP RCX,RDX
00e63b5e  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e63b66  0f8d15080000            JGE 0x00e64381
00e63b6c  4889e7                  MOV RDI,RSP
00e63b6f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e63b78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e63b80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e63b85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e63b8a  e8fb0a61ff              CALL 0x0047468a
00e63b8f  488b6d00                MOV RBP,qword ptr [RBP]
00e63b93  e8481e0000              CALL 0x00e659e0
00e63b98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e63ba0  84c0                    TEST AL,AL
00e63ba2  0f8564070000            JNZ 0x00e6430c
00e63ba8  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e63bb0  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e63bb8  e86369ebff              CALL 0x00d1a520
00e63bbd  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e63bc5  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e63bcd  4883790806              CMP qword ptr [RCX + 0x8],0x6
00e63bd2  7c27                    JL 0x00e63bfb
00e63bd4  488b01                  MOV RAX,qword ptr [RCX]
00e63bd7  488d1d28e92800          LEA RBX,[0x10f2506]
00e63bde  b906000000              MOV ECX,0x6
00e63be3  e8983b5aff              CALL 0x00407780
00e63be8  84c0                    TEST AL,AL
00e63bea  7407                    JZ 0x00e63bf3
00e63bec  ba01000000              MOV EDX,0x1
00e63bf1  eb2d                    JMP 0x00e63c20
00e63bf3  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e63bfb  488b01                  MOV RAX,qword ptr [RCX]
00e63bfe  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e63c02  bf06000000              MOV EDI,0x6
00e63c07  488d0dfee82800          LEA RCX,[0x10f250c]
00e63c0e  e8ed156bff              CALL 0x00515200
00e63c13  4885c0                  TEST RAX,RAX
00e63c16  0f9dc2                  SETGE DL
00e63c19  0f1f8000000000          NOP dword ptr [RAX]
00e63c20  84d2                    TEST DL,DL
00e63c22  0f8404010000            JZ 0x00e63d2c
00e63c28  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63c30  48837a0813              CMP qword ptr [RDX + 0x8],0x13
00e63c35  7d0c                    JGE 0x00e63c43
00e63c37  b800080000              MOV EAX,0x800
00e63c3c  b900100000              MOV ECX,0x1000
00e63c41  eb3e                    JMP 0x00e63c81
00e63c43  488b02                  MOV RAX,qword ptr [RDX]
00e63c46  488d1deee22900          LEA RBX,[0x1101f3b]
00e63c4d  b913000000              MOV ECX,0x13
00e63c52  e8293b5aff              CALL 0x00407780
00e63c57  84c0                    TEST AL,AL
00e63c59  7414                    JZ 0x00e63c6f
00e63c5b  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63c63  b800200000              MOV EAX,0x2000
00e63c68  b900400000              MOV ECX,0x4000
00e63c6d  eb12                    JMP 0x00e63c81
00e63c6f  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63c77  b800080000              MOV EAX,0x800
00e63c7c  b900100000              MOV ECX,0x1000
00e63c81  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e63c89  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e63c91  48837a0813              CMP qword ptr [RDX + 0x8],0x13
00e63c96  7d04                    JGE 0x00e63c9c
00e63c98  31db                    XOR EBX,EBX
00e63c9a  eb2e                    JMP 0x00e63cca
00e63c9c  488b02                  MOV RAX,qword ptr [RDX]
00e63c9f  488d1da8e22900          LEA RBX,[0x1101f4e]
00e63ca6  b913000000              MOV ECX,0x13
00e63cab  e8d03a5aff              CALL 0x00407780
00e63cb0  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e63cb8  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63cc0  89c3                    MOV EBX,EAX
00e63cc2  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e63cca  84db                    TEST BL,BL
00e63ccc  753d                    JNZ 0x00e63d0b
00e63cce  48837a0815              CMP qword ptr [RDX + 0x8],0x15
00e63cd3  7d04                    JGE 0x00e63cd9
00e63cd5  31db                    XOR EBX,EBX
00e63cd7  eb2e                    JMP 0x00e63d07
00e63cd9  488b02                  MOV RAX,qword ptr [RDX]
00e63cdc  488d1d880d2a00          LEA RBX,[0x1104a6b]
00e63ce3  b915000000              MOV ECX,0x15
00e63ce8  e8933a5aff              CALL 0x00407780
00e63ced  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e63cf5  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63cfd  89c3                    MOV EBX,EAX
00e63cff  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e63d07  84db                    TEST BL,BL
00e63d09  740a                    JZ 0x00e63d15
00e63d0b  b888130000              MOV EAX,0x1388
00e63d10  b9581b0000              MOV ECX,0x1b58
00e63d15  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00e63d1d  4c8d8600f0ffff          LEA R8,[RSI + -0x1000]
00e63d24  49f7d8                  NEG R8
00e63d27  e98f010000              JMP 0x00e63ebb
00e63d2c  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63d34  48837a0803              CMP qword ptr [RDX + 0x8],0x3
00e63d39  7d04                    JGE 0x00e63d3f
00e63d3b  31c0                    XOR EAX,EAX
00e63d3d  eb1c                    JMP 0x00e63d5b
00e63d3f  488b02                  MOV RAX,qword ptr [RDX]
00e63d42  488d1dfa5b2800          LEA RBX,[0x10e9943]
00e63d49  b903000000              MOV ECX,0x3
00e63d4e  e82d3a5aff              CALL 0x00407780
00e63d53  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63d5b  84c0                    TEST AL,AL
00e63d5d  750f                    JNZ 0x00e63d6e
00e63d5f  b8a00f0000              MOV EAX,0xfa0
00e63d64  b900080000              MOV ECX,0x800
00e63d69  e93d010000              JMP 0x00e63eab
00e63d6e  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e63d77  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e63d80  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e63d89  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e63d91  488d7fd0                LEA RDI,[RDI + -0x30]
00e63d95  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e63d9e  6690                    NOP
00e63da0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e63da5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e63daa  e8b30561ff              CALL 0x00474362
00e63daf  488b6d00                MOV RBP,qword ptr [RBP]
00e63db3  488d842450040000        LEA RAX,[RSP + 0x450]
00e63dbb  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e63dc3  e838685fff              CALL 0x0045a600
00e63dc8  898424f4010000          MOV dword ptr [RSP + 0x1f4],EAX
00e63dcf  488d056a861200          LEA RAX,[0xf8c440]
00e63dd6  488d9c24e8010000        LEA RBX,[RSP + 0x1e8]
00e63dde  488d0dc5b72900          LEA RCX,[0x10ff5aa]
00e63de5  bf11000000              MOV EDI,0x11
00e63dea  e871405bff              CALL 0x00417e60
00e63def  48c70000400000          MOV qword ptr [RAX],0x4000
00e63df6  488d0543861200          LEA RAX,[0xf8c440]
00e63dfd  488d9c24e8010000        LEA RBX,[RSP + 0x1e8]
00e63e05  488d0dfe702900          LEA RCX,[0x10faf0a]
00e63e0c  bf0d000000              MOV EDI,0xd
00e63e11  e84a405bff              CALL 0x00417e60
00e63e16  48c70000100000          MOV qword ptr [RAX],0x1000
00e63e1d  488d051c861200          LEA RAX,[0xf8c440]
00e63e24  488d9c24e8010000        LEA RBX,[RSP + 0x1e8]
00e63e2c  488d0da3b02800          LEA RCX,[0x10eeed6]
00e63e33  bf05000000              MOV EDI,0x5
00e63e38  e823405bff              CALL 0x00417e60
00e63e3d  48c70000200000          MOV qword ptr [RAX],0x2000
00e63e44  488d05f5851200          LEA RAX,[0xf8c440]
00e63e4b  488d9c24e8010000        LEA RBX,[RSP + 0x1e8]
00e63e53  488d0dff2a2900          LEA RCX,[0x10f6959]
00e63e5a  bf09000000              MOV EDI,0x9
00e63e5f  90                      NOP
00e63e60  e8fb3f5bff              CALL 0x00417e60
00e63e65  48c70000800000          MOV qword ptr [RAX],0x8000
00e63e6c  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e63e74  488b08                  MOV RCX,qword ptr [RAX]
00e63e77  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e63e7b  488d9c24e8010000        LEA RBX,[RSP + 0x1e8]
00e63e83  488d05b6851200          LEA RAX,[0xf8c440]
00e63e8a  e831385bff              CALL 0x004176c0
00e63e8f  488b00                  MOV RAX,qword ptr [RAX]
00e63e92  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e63e9a  4889c2                  MOV RDX,RAX
00e63e9d  4829c8                  SUB RAX,RCX
00e63ea0  4889d1                  MOV RCX,RDX
00e63ea3  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63eab  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00e63eb3  4989c0                  MOV R8,RAX
00e63eb6  b800040000              MOV EAX,0x400
00e63ebb  4c8b4a78                MOV R9,qword ptr [RDX + 0x78]
00e63ebf  90                      NOP
00e63ec0  4d85c9                  TEST R9,R9
00e63ec3  7403                    JZ 0x00e63ec8
00e63ec5  4d8b01                  MOV R8,qword ptr [R9]
00e63ec8  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e63ed0  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e63ed8  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00e63ee0  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e63ee5  7c27                    JL 0x00e63f0e
00e63ee7  488b02                  MOV RAX,qword ptr [RDX]
00e63eea  488d1d15e62800          LEA RBX,[0x10f2506]
00e63ef1  b906000000              MOV ECX,0x6
00e63ef6  e885385aff              CALL 0x00407780
00e63efb  84c0                    TEST AL,AL
00e63efd  7407                    JZ 0x00e63f06
00e63eff  ba01000000              MOV EDX,0x1
00e63f04  eb26                    JMP 0x00e63f2c
00e63f06  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e63f0e  488b02                  MOV RAX,qword ptr [RDX]
00e63f11  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e63f15  488d0df0e52800          LEA RCX,[0x10f250c]
00e63f1c  bf06000000              MOV EDI,0x6
00e63f21  e8da126bff              CALL 0x00515200
00e63f26  4885c0                  TEST RAX,RAX
00e63f29  0f9dc2                  SETGE DL
00e63f2c  84d2                    TEST DL,DL
00e63f2e  7451                    JZ 0x00e63f81
00e63f30  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e63f38  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e63f40  4839c1                  CMP RCX,RAX
00e63f43  7e44                    JLE 0x00e63f89
00e63f45  bb0a000000              MOV EBX,0xa
00e63f4a  e8119262ff              CALL 0x0048d160
00e63f4f  b931000000              MOV ECX,0x31
00e63f54  4889c7                  MOV RDI,RAX
00e63f57  4889de                  MOV RSI,RBX
00e63f5a  31c0                    XOR EAX,EAX
00e63f5c  488d1d974a2c00          LEA RBX,[0x11289fa]
00e63f63  e818555fff              CALL 0x00459480
00e63f68  4889c1                  MOV RCX,RAX
00e63f6b  4889df                  MOV RDI,RBX
00e63f6e  b890010000              MOV EAX,0x190
00e63f73  bbe9030000              MOV EBX,0x3e9
00e63f78  4881c420050000          ADD RSP,0x520
00e63f7f  5d                      POP RBP
00e63f80  c3                      RET
00e63f81  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e63f89  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e63f91  488d340a                LEA RSI,[RDX + RCX*0x1]
00e63f95  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e63f9d  0f1f00                  NOP dword ptr [RAX]
00e63fa0  4839f0                  CMP RAX,RSI
00e63fa3  0f8c27030000            JL 0x00e642d0
00e63fa9  488bb42490010000        MOV RSI,qword ptr [RSP + 0x190]
00e63fb1  488bbe98000000          MOV RDI,qword ptr [RSI + 0x98]
00e63fb8  4885ff                  TEST RDI,RDI
00e63fbb  7409                    JZ 0x00e63fc6
00e63fbd  4c8b07                  MOV R8,qword ptr [RDI]
00e63fc0  488b7f08                MOV RDI,qword ptr [RDI + 0x8]
00e63fc4  eb05                    JMP 0x00e63fcb
00e63fc6  31ff                    XOR EDI,EDI
00e63fc8  4531c0                  XOR R8D,R8D
00e63fcb  4889bc24d0000000        MOV qword ptr [RSP + 0xd0],RDI
00e63fd3  4c89842440010000        MOV qword ptr [RSP + 0x140],R8
00e63fdb  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e63fe3  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e63feb  e83037ebff              CALL 0x00d17720
00e63ff0  488dbc2428030000        LEA RDI,[RSP + 0x328]
00e63ff8  488d7fd0                LEA RDI,[RDI + -0x30]
00e63ffc  0f1f4000                NOP dword ptr [RAX]
00e64000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64005  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6400a  e86a0361ff              CALL 0x00474379
00e6400f  488b6d00                MOV RBP,qword ptr [RBP]
00e64013  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e6401b  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e64023  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e6402b  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e64033  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e6403b  488b11                  MOV RDX,qword ptr [RCX]
00e6403e  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e64042  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00e6404a  4889b42440030000        MOV qword ptr [RSP + 0x340],RSI
00e64052  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e6405a  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e64062  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e6406a  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e64072  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e6407a  48899c2478030000        MOV qword ptr [RSP + 0x378],RBX
00e64082  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6408a  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e64092  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e6409a  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e640a2  488b942430050000        MOV RDX,qword ptr [RSP + 0x530]
00e640aa  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e640ae  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e640b2  488b5638                MOV RDX,qword ptr [RSI + 0x38]
00e640b6  4889e7                  MOV RDI,RSP
00e640b9  488db42428030000        LEA RSI,[RSP + 0x328]
00e640c1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e640c6  488d6c24f0              LEA RBP,[RSP + -0x10]
00e640cb  e8f20561ff              CALL 0x004746c2
00e640d0  488b6d00                MOV RBP,qword ptr [RBP]
00e640d4  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00e640dc  488b8c2440050000        MOV RCX,qword ptr [RSP + 0x540]
00e640e4  ffd2                    CALL RDX
00e640e6  4885f6                  TEST RSI,RSI
00e640e9  0f85a6010000            JNZ 0x00e64295
00e640ef  483d98750000            CMP RAX,0x7598
00e640f5  0f8468010000            JZ 0x00e64263
00e640fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e64100  483d97750000            CMP RAX,0x7597
00e64106  0f8425010000            JZ 0x00e64231
00e6410c  4889f8                  MOV RAX,RDI
00e6410f  e88cbb5aff              CALL 0x0040fca0
00e64114  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e6411c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e64123  488d1d821b2a00          LEA RBX,[0x1105cac]
00e6412a  488d3d0f650d00          LEA RDI,[0xf3a640]
00e64131  4889c6                  MOV RSI,RAX
00e64134  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e6413c  b916000000              MOV ECX,0x16
00e64141  ffd2                    CALL RDX
00e64143  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e6414c  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e64155  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e6415e  440f11bc24b8030000      MOVUPS xmmword ptr [RSP + 0x3b8],XMM15
00e64167  488dbc24c0030000        LEA RDI,[RSP + 0x3c0]
00e6416f  488d7fd0                LEA RDI,[RDI + -0x30]
00e64173  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6417c  0f1f4000                NOP dword ptr [RAX]
00e64180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e64185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6418a  e8ea0161ff              CALL 0x00474379
00e6418f  488b6d00                MOV RBP,qword ptr [RBP]
00e64193  488d8c24b8030000        LEA RCX,[RSP + 0x3b8]
00e6419b  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e641a3  e858645fff              CALL 0x0045a600
00e641a8  898424c4010000          MOV dword ptr [RSP + 0x1c4],EAX
00e641af  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e641b7  488b8998000000          MOV RCX,qword ptr [RCX + 0x98]
00e641be  6690                    NOP
00e641c0  4885c9                  TEST RCX,RCX
00e641c3  7457                    JZ 0x00e6421c
00e641c5  488b11                  MOV RDX,qword ptr [RCX]
00e641c8  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e641cc  488d05cd821200          LEA RAX,[0xf8c4a0]
00e641d3  488d9c24b8010000        LEA RBX,[RSP + 0x1b8]
00e641db  4889d1                  MOV RCX,RDX
00e641de  6690                    NOP
00e641e0  e89b385bff              CALL 0x00417a80
00e641e5  84db                    TEST BL,BL
00e641e7  7433                    JZ 0x00e6421c
00e641e9  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00e641f1  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e641f8  488b842440050000        MOV RAX,qword ptr [RSP + 0x540]
00e64200  488d1dcb3a2900          LEA RBX,[0x10f7cd2]
00e64207  b90a000000              MOV ECX,0xa
00e6420c  488d3ded620d00          LEA RDI,[0xf3a500]
00e64213  488d35aee83a01          LEA RSI,[0x2212ac8]
00e6421a  ffd2                    CALL RDX
00e6421c  b8c8000000              MOV EAX,0xc8
00e64221  31db                    XOR EBX,EBX
00e64223  31c9                    XOR ECX,ECX
00e64225  4889df                  MOV RDI,RBX
00e64228  4881c420050000          ADD RSP,0x520
00e6422f  5d                      POP RBP
00e64230  c3                      RET
00e64231  488b1d60e13f01          MOV RBX,qword ptr [0x02262398]
00e64238  488d0581b01200          LEA RAX,[0xf8f2c0]
00e6423f  b9ee030000              MOV ECX,0x3ee
00e64244  e8f7225bff              CALL 0x00416540
00e64249  488b08                  MOV RCX,qword ptr [RAX]
00e6424c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e64250  b891010000              MOV EAX,0x191
00e64255  bbee030000              MOV EBX,0x3ee
00e6425a  4881c420050000          ADD RSP,0x520
00e64261  5d                      POP RBP
00e64262  c3                      RET
00e64263  488b1d2ee13f01          MOV RBX,qword ptr [0x02262398]
00e6426a  488d054fb01200          LEA RAX,[0xf8f2c0]
00e64271  b9ec030000              MOV ECX,0x3ec
00e64276  e8c5225bff              CALL 0x00416540
00e6427b  488b08                  MOV RCX,qword ptr [RAX]
00e6427e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e64282  b891010000              MOV EAX,0x191
00e64287  bbec030000              MOV EBX,0x3ec
00e6428c  4881c420050000          ADD RSP,0x520
00e64293  5d                      POP RBP
00e64294  c3                      RET
00e64295  4c898c24f8000000        MOV qword ptr [RSP + 0xf8],R9
00e6429d  488b1df4e03f01          MOV RBX,qword ptr [0x02262398]
00e642a4  488d0515b01200          LEA RAX,[0xf8f2c0]
00e642ab  4c89c9                  MOV RCX,R9
00e642ae  e88d225bff              CALL 0x00416540
00e642b3  488b08                  MOV RCX,qword ptr [RAX]
00e642b6  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e642ba  b8f4010000              MOV EAX,0x1f4
00e642bf  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e642c7  4881c420050000          ADD RSP,0x520
00e642ce  5d                      POP RBP
00e642cf  c3                      RET
00e642d0  bb0a000000              MOV EBX,0xa
00e642d5  e8868e62ff              CALL 0x0048d160
00e642da  b956000000              MOV ECX,0x56
00e642df  4889c7                  MOV RDI,RAX
00e642e2  4889de                  MOV RSI,RBX
00e642e5  31c0                    XOR EAX,EAX
00e642e7  488d1d903a2d00          LEA RBX,[0x1137d7e]
00e642ee  e88d515fff              CALL 0x00459480
00e642f3  4889c1                  MOV RCX,RAX
00e642f6  4889df                  MOV RDI,RBX
00e642f9  b890010000              MOV EAX,0x190
00e642fe  bbe9030000              MOV EBX,0x3e9
00e64303  4881c420050000          ADD RSP,0x520
00e6430a  5d                      POP RBP
00e6430b  c3                      RET
00e6430c  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e64314  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e6431c  488d051d850e00          LEA RAX,[0xf4c840]
00e64323  e858e05aff              CALL 0x00412380
00e64328  488d0d91610d00          LEA RCX,[0xf3a4c0]
00e6432f  488908                  MOV qword ptr [RAX],RCX
00e64332  488d0d77d7c800          LEA RCX,[0x1af1ab0]
00e64339  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6433d  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e64345  4889c1                  MOV RCX,RAX
00e64348  bf01000000              MOV EDI,0x1
00e6434d  4889fe                  MOV RSI,RDI
00e64350  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e64358  e8437bebff              CALL 0x00d1bea0
00e6435d  b890010000              MOV EAX,0x190
00e64362  bbe9030000              MOV EBX,0x3e9
00e64367  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6436f  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e64377  4881c420050000          ADD RSP,0x520
00e6437e  5d                      POP RBP
00e6437f  90                      NOP
00e64380  c3                      RET
00e64381  488d05987f0e00          LEA RAX,[0xf4c320]
00e64388  e8f3df5aff              CALL 0x00412380
00e6438d  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e64395  488d0d24610d00          LEA RCX,[0xf3a4c0]
00e6439c  488908                  MOV qword ptr [RAX],RCX
00e6439f  488d158ad6c800          LEA RDX,[0x1af1a30]
00e643a6  48895008                MOV qword ptr [RAX + 0x8],RDX
00e643aa  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e643b2  488b1a                  MOV RBX,qword ptr [RDX]
00e643b5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e643b9  4889d8                  MOV RAX,RBX
00e643bc  4889d3                  MOV RBX,RDX
00e643bf  90                      NOP
00e643c0  e85bb95aff              CALL 0x0040fd20
00e643c5  488d0df4600d00          LEA RCX,[0xf3a4c0]
00e643cc  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e643d4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e643d8  833d0152430100          CMP dword ptr [0x022995e0],0x0
00e643df  90                      NOP
00e643e0  7410                    JZ 0x00e643f2
00e643e2  e8d9f860ff              CALL 0x00473cc0
00e643e7  498903                  MOV qword ptr [R11],RAX
00e643ea  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e643ee  4d894308                MOV qword ptr [R11 + 0x8],R8
00e643f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e643f6  488b842438050000        MOV RAX,qword ptr [RSP + 0x538]
00e643fe  488b9c2440050000        MOV RBX,qword ptr [RSP + 0x540]
00e64406  4889d1                  MOV RCX,RDX
00e64409  bf02000000              MOV EDI,0x2
00e6440e  4889fe                  MOV RSI,RDI
00e64411  e88a7aebff              CALL 0x00d1bea0
00e64416  b890010000              MOV EAX,0x190
00e6441b  bbe9030000              MOV EBX,0x3e9
00e64420  488d0d9ef52a00          LEA RCX,[0x11139c5]
00e64427  bf20000000              MOV EDI,0x20
00e6442c  4881c420050000          ADD RSP,0x520
00e64433  5d                      POP RBP
00e64434  c3                      RET
00e64435  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6443a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6443f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e64444  e897d960ff              CALL 0x00471de0
00e64449  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6444e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e64453  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e64458  e9a3efffff              JMP 0x00e63400
