// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSamAutoMask
// function_id: FUNC-0xe744a0
// entry: 0xe744a0  body_end(excl): 0xe74f45
// instructions: 488

00e744a0  4c8da42430fcffff        LEA R12,[RSP + -0x3d0]
00e744a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e744ac  0f866c0a0000            JBE 0x00e74f1e
00e744b2  55                      PUSH RBP
00e744b3  4889e5                  MOV RBP,RSP
00e744b6  4881ec48040000          SUB RSP,0x448
00e744bd  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00e744c5  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e744cd  48898c2468040000        MOV qword ptr [RSP + 0x468],RCX
00e744d5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e744dc  4889c8                  MOV RAX,RCX
00e744df  90                      NOP
00e744e0  ffd2                    CALL RDX
00e744e2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e744e7  7508                    JNZ 0x00e744f1
00e744e9  31db                    XOR EBX,EBX
00e744eb  31c9                    XOR ECX,ECX
00e744ed  31c0                    XOR EAX,EAX
00e744ef  eb42                    JMP 0x00e74533
00e744f1  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e744f9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e74500  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e74508  ffd2                    CALL RDX
00e7450a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7450e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e74512  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e7451a  488d057f151300          LEA RAX,[0xfa5aa0]
00e74521  e85ab959ff              CALL 0x0040fe80
00e74526  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e7452e  e8edd560ff              CALL 0x00481b20
00e74533  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7453b  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e74543  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7454b  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00e74553  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7455a  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e74562  ffd6                    CALL RSI
00e74564  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7456c  488d056d621900          LEA RAX,[0x100a7e0]
00e74573  e808de59ff              CALL 0x00412380
00e74578  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e74580  48894808                MOV qword ptr [RAX + 0x8],RCX
00e74584  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e7458c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e74590  833d4950420100          CMP dword ptr [0x022995e0],0x0
00e74597  750a                    JNZ 0x00e745a3
00e74599  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e745a1  eb10                    JMP 0x00e745b3
00e745a3  e8f8f65fff              CALL 0x00473ca0
00e745a8  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e745b0  498933                  MOV qword ptr [R11],RSI
00e745b3  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e745bb  488930                  MOV qword ptr [RAX],RSI
00e745be  488d1ddb24c800          LEA RBX,[0x1af6aa0]
00e745c5  4889c1                  MOV RCX,RAX
00e745c8  488d05d1191300          LEA RAX,[0xfa5fa0]
00e745cf  e8acb959ff              CALL 0x0040ff80
00e745d4  4885c0                  TEST RAX,RAX
00e745d7  7445                    JZ 0x00e7461e
00e745d9  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00e745e2  488d0db724c800          LEA RCX,[0x1af6aa0]
00e745e9  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e745f1  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e745f9  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e74601  488d05d8581900          LEA RAX,[0x1009ee0]
00e74608  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e74610  e8abb459ff              CALL 0x0040fac0
00e74615  488d0d7c6dc800          LEA RCX,[0x1afb398]
00e7461c  eb43                    JMP 0x00e74661
00e7461e  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e74627  488d0d7224c800          LEA RCX,[0x1af6aa0]
00e7462e  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e74636  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e7463e  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e74646  488d0533841800          LEA RAX,[0xffca80]
00e7464d  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e74655  e866b459ff              CALL 0x0040fac0
00e7465a  488d0d5f6dc800          LEA RCX,[0x1afb3c0]
00e74661  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e74669  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7466d  833d6c4f420100          CMP dword ptr [0x022995e0],0x0
00e74674  7410                    JZ 0x00e74686
00e74676  e845f65fff              CALL 0x00473cc0
00e7467b  498903                  MOV qword ptr [R11],RAX
00e7467e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e74682  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e74686  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7468a  488d058f362200          LEA RAX,[0x1097d20]
00e74691  e8eadc59ff              CALL 0x00412380
00e74696  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e7469e  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e746a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e746ad  488d1dac170a00          LEA RBX,[0xf15e60]
00e746b4  4889c6                  MOV RSI,RAX
00e746b7  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e746bf  4889f1                  MOV RCX,RSI
00e746c2  ffd2                    CALL RDX
00e746c4  4885c0                  TEST RAX,RAX
00e746c7  0f841e010000            JZ 0x00e747eb
00e746cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e746d1  4889d8                  MOV RAX,RBX
00e746d4  ffd1                    CALL RCX
00e746d6  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e746de  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e746e6  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e746ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e746f5  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e746fd  ffd2                    CALL RDX
00e746ff  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e74707  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e7470f  488d050a7c0d00          LEA RAX,[0xf4c320]
00e74716  e865dc59ff              CALL 0x00412380
00e7471b  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e74723  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e7472b  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e74733  e8e8b559ff              CALL 0x0040fd20
00e74738  488d0d815d0c00          LEA RCX,[0xf3a4c0]
00e7473f  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e74747  48890a                  MOV qword ptr [RDX],RCX
00e7474a  833d8f4e420100          CMP dword ptr [0x022995e0],0x0
00e74751  7410                    JZ 0x00e74763
00e74753  e868f55fff              CALL 0x00473cc0
00e74758  498903                  MOV qword ptr [R11],RAX
00e7475b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7475f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e74763  48894208                MOV qword ptr [RDX + 0x8],RAX
00e74767  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e7476f  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e74777  e8a4b559ff              CALL 0x0040fd20
00e7477c  488d0d3d5d0c00          LEA RCX,[0xf3a4c0]
00e74783  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e7478b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7478f  833d4a4e420100          CMP dword ptr [0x022995e0],0x0
00e74796  7410                    JZ 0x00e747a8
00e74798  e823f55fff              CALL 0x00473cc0
00e7479d  498903                  MOV qword ptr [R11],RAX
00e747a0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e747a4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e747a8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e747ac  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e747b4  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e747bc  4889d1                  MOV RCX,RDX
00e747bf  bf02000000              MOV EDI,0x2
00e747c4  4889fe                  MOV RSI,RDI
00e747c7  e8d476eaff              CALL 0x00d1bea0
00e747cc  b890010000              MOV EAX,0x190
00e747d1  bbe9030000              MOV EBX,0x3e9
00e747d6  488d0dff512a00          LEA RCX,[0x11199dc]
00e747dd  bf24000000              MOV EDI,0x24
00e747e2  4881c448040000          ADD RSP,0x448
00e747e9  5d                      POP RBP
00e747ea  c3                      RET
00e747eb  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e747f3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e747fa  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e74802  ffd2                    CALL RDX
00e74804  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7480c  488d05cd5f1900          LEA RAX,[0x100a7e0]
00e74813  e868db59ff              CALL 0x00412380
00e74818  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e74820  48894808                MOV qword ptr [RAX + 0x8],RCX
00e74824  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e7482c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e74830  833da94d420100          CMP dword ptr [0x022995e0],0x0
00e74837  750a                    JNZ 0x00e74843
00e74839  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e74841  eb10                    JMP 0x00e74853
00e74843  e858f45fff              CALL 0x00473ca0
00e74848  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e74850  498913                  MOV qword ptr [R11],RDX
00e74853  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e7485b  488910                  MOV qword ptr [RAX],RDX
00e7485e  488d1d3b22c800          LEA RBX,[0x1af6aa0]
00e74865  4889c1                  MOV RCX,RAX
00e74868  488d0531171300          LEA RAX,[0xfa5fa0]
00e7486f  e80cb759ff              CALL 0x0040ff80
00e74874  4885c0                  TEST RAX,RAX
00e74877  743c                    JZ 0x00e748b5
00e74879  488d0d2022c800          LEA RCX,[0x1af6aa0]
00e74880  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e74888  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e74890  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e74898  488d0541561900          LEA RAX,[0x1009ee0]
00e7489f  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e748a7  e814b259ff              CALL 0x0040fac0
00e748ac  488d0de56ac800          LEA RCX,[0x1afb398]
00e748b3  eb3a                    JMP 0x00e748ef
00e748b5  488d0de421c800          LEA RCX,[0x1af6aa0]
00e748bc  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e748c4  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e748cc  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e748d4  488d05a5811800          LEA RAX,[0xffca80]
00e748db  488d9c2450010000        LEA RBX,[RSP + 0x150]
00e748e3  e8d8b159ff              CALL 0x0040fac0
00e748e8  488d0dd16ac800          LEA RCX,[0x1afb3c0]
00e748ef  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e748f7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e748fb  833dde4c420100          CMP dword ptr [0x022995e0],0x0
00e74902  7410                    JZ 0x00e74914
00e74904  e8b7f35fff              CALL 0x00473cc0
00e74909  498903                  MOV qword ptr [R11],RAX
00e7490c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e74910  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e74914  48894248                MOV qword ptr [RDX + 0x48],RAX
00e74918  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e74920  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e74928  e8f361eaff              CALL 0x00d1ab20
00e7492d  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e74936  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e7493e  6690                    NOP
00e74940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e74945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7494a  e833fa5fff              CALL 0x00474382
00e7494f  488b6d00                MOV RBP,qword ptr [RBP]
00e74953  488b8c2458040000        MOV RCX,qword ptr [RSP + 0x458]
00e7495b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7495f  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00e74963  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e74967  4889c7                  MOV RDI,RAX
00e7496a  4889de                  MOV RSI,RBX
00e7496d  4889c8                  MOV RAX,RCX
00e74970  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e74978  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e74980  ffd2                    CALL RDX
00e74982  488b1424                MOV RDX,qword ptr [RSP]
00e74986  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e7498e  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e74996  488d742408              LEA RSI,[RSP + 0x8]
00e7499b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e749a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e749a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e749aa  e821fd5fff              CALL 0x004746d0
00e749af  488b6d00                MOV RBP,qword ptr [RBP]
00e749b3  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e749bb  4889942400020000        MOV qword ptr [RSP + 0x200],RDX
00e749c3  488dbc2408020000        LEA RDI,[RSP + 0x208]
00e749cb  488db42490020000        LEA RSI,[RSP + 0x290]
00e749d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e749dc  0f1f4000                NOP dword ptr [RAX]
00e749e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e749e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e749ea  e8e1fc5fff              CALL 0x004746d0
00e749ef  488b6d00                MOV RBP,qword ptr [RBP]
00e749f3  4885c0                  TEST RAX,RAX
00e749f6  0f859d000000            JNZ 0x00e74a99
00e749fc  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e74a04  48837e4800              CMP qword ptr [RSI + 0x48],0x0
00e74a09  751f                    JNZ 0x00e74a2a
00e74a0b  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00e74a13  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e74a1b  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e74a23  31c0                    XOR EAX,EAX
00e74a25  e9ce030000              JMP 0x00e74df8
00e74a2a  488d05ef780d00          LEA RAX,[0xf4c320]
00e74a31  e84ad959ff              CALL 0x00412380
00e74a36  488d0d835a0c00          LEA RCX,[0xf3a4c0]
00e74a3d  488908                  MOV qword ptr [RAX],RCX
00e74a40  488d15c9cfc700          LEA RDX,[0x1af1a10]
00e74a47  48895008                MOV qword ptr [RAX + 0x8],RDX
00e74a4b  48894810                MOV qword ptr [RAX + 0x10],RCX
00e74a4f  488d0daad0c700          LEA RCX,[0x1af1b00]
00e74a56  48894818                MOV qword ptr [RAX + 0x18],RCX
00e74a5a  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e74a62  4889c1                  MOV RCX,RAX
00e74a65  bf02000000              MOV EDI,0x2
00e74a6a  4889fe                  MOV RSI,RDI
00e74a6d  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e74a75  e82674eaff              CALL 0x00d1bea0
00e74a7a  b890010000              MOV EAX,0x190
00e74a7f  bbe9030000              MOV EBX,0x3e9
00e74a84  488d0d58672900          LEA RCX,[0x110b1e3]
00e74a8b  bf1a000000              MOV EDI,0x1a
00e74a90  4881c448040000          ADD RSP,0x448
00e74a97  5d                      POP RBP
00e74a98  c3                      RET
00e74a99  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e74aa1  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e74aa9  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e74ab1  488b05f8d83e01          MOV RAX,qword ptr [0x022623b0]
00e74ab8  f20f100568cdc800        MOVSD XMM0,qword ptr [0x01b01828]
00e74ac0  488b1d69cdc800          MOV RBX,qword ptr [0x01b01830]
00e74ac7  488b0d6acdc800          MOV RCX,qword ptr [0x01b01838]
00e74ace  488b3d6bcdc800          MOV RDI,qword ptr [0x01b01840]
00e74ad5  488b356ccdc800          MOV RSI,qword ptr [0x01b01848]
00e74adc  4c8b056dcdc800          MOV R8,qword ptr [0x01b01850]
00e74ae3  4c8b0d6ecdc800          MOV R9,qword ptr [0x01b01858]
00e74aea  4c8b156fcdc800          MOV R10,qword ptr [0x01b01860]
00e74af1  e84a4ee8ff              CALL 0x00cf9940
00e74af6  488d0523db1c00          LEA RAX,[0x1042620]
00e74afd  488d9c2400020000        LEA RBX,[RSP + 0x200]
00e74b05  e8b6af59ff              CALL 0x0040fac0
00e74b0a  4889c3                  MOV RBX,RAX
00e74b0d  488d050cdb1c00          LEA RAX,[0x1042620]
00e74b14  e847d16aff              CALL 0x00521c60
00e74b19  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e74b21  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e74b29  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e74b31  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e74b39  e8226eeaff              CALL 0x00d1b960
00e74b3e  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e74b46  488dbc24a0010000        LEA RDI,[RSP + 0x1a0]
00e74b4e  488d7fe0                LEA RDI,[RDI + -0x20]
00e74b52  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e74b5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e74b60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e74b65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e74b6a  e81cf85fff              CALL 0x0047438b
00e74b6f  488b6d00                MOV RBP,qword ptr [RBP]
00e74b73  488d1546590c00          LEA RDX,[0xf3a4c0]
00e74b7a  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e74b82  4c8d1dd7cdc700          LEA R11,[0x1af1960]
00e74b89  4c899c24a8010000        MOV qword ptr [RSP + 0x1a8],R11
00e74b91  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e74b99  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e74ba1  31c0                    XOR EAX,EAX
00e74ba3  e8584c5eff              CALL 0x00459800
00e74ba8  e873b159ff              CALL 0x0040fd20
00e74bad  488d150c590c00          LEA RDX,[0xf3a4c0]
00e74bb4  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e74bbc  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e74bc4  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e74bcc  4c8d1dadcdc700          LEA R11,[0x1af1980]
00e74bd3  4c899c24c8010000        MOV qword ptr [RSP + 0x1c8],R11
00e74bdb  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e74be3  4d85db                  TEST R11,R11
00e74be6  7406                    JZ 0x00e74bee
00e74be8  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e74bec  eb03                    JMP 0x00e74bf1
00e74bee  4c89d8                  MOV RAX,R11
00e74bf1  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e74bf9  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e74c01  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e74c09  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00e74c11  488d0d78cdc700          LEA RCX,[0x1af1990]
00e74c18  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e74c20  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e74c28  e873b059ff              CALL 0x0040fca0
00e74c2d  488d0d0c5a0c00          LEA RCX,[0xf3a640]
00e74c34  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e74c3c  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e74c44  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e74c49  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e74c52  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e74c5a  bb02000000              MOV EBX,0x2
00e74c5f  31c9                    XOR ECX,ECX
00e74c61  31ff                    XOR EDI,EDI
00e74c63  488db424a0010000        LEA RSI,[RSP + 0x1a0]
00e74c6b  41b806000000            MOV R8D,0x6
00e74c71  4d89c1                  MOV R9,R8
00e74c74  e8470cc6ff              CALL 0x00ad58c0
00e74c79  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00e74c81  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e74c89  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e74c8e  488d6c24f0              LEA RBP,[RSP + -0x10]
00e74c93  e81cfa5fff              CALL 0x004746b4
00e74c98  488b6d00                MOV RBP,qword ptr [RBP]
00e74c9c  4883bc24f803000000      CMP qword ptr [RSP + 0x3f8],0x0
00e74ca5  0f84d1000000            JZ 0x00e74d7c
00e74cab  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e74cb4  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e74cbd  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e74cc6  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e74ccf  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e74cd7  488d7fd0                LEA RDI,[RDI + -0x30]
00e74cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e74ce0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e74ce5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e74cea  e88af65fff              CALL 0x00474379
00e74cef  488b6d00                MOV RBP,qword ptr [RBP]
00e74cf3  488d842410030000        LEA RAX,[RSP + 0x310]
00e74cfb  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e74d03  e8f8585eff              CALL 0x0045a600
00e74d08  8984247c010000          MOV dword ptr [RSP + 0x17c],EAX
00e74d0f  488d058a771100          LEA RAX,[0xf8c4a0]
00e74d16  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e74d1e  488d0ddf0f2900          LEA RCX,[0x1105d04]
00e74d25  bf16000000              MOV EDI,0x16
00e74d2a  e831315aff              CALL 0x00417e60
00e74d2f  c60001                  MOV byte ptr [RAX],0x1
00e74d32  488d0567771100          LEA RAX,[0xf8c4a0]
00e74d39  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e74d41  488d0d03652900          LEA RCX,[0x110b24b]
00e74d48  bf1a000000              MOV EDI,0x1a
00e74d4d  e80e315aff              CALL 0x00417e60
00e74d52  c60001                  MOV byte ptr [RAX],0x1
00e74d55  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e74d5d  488b08                  MOV RCX,qword ptr [RAX]
00e74d60  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e74d64  488d0535771100          LEA RAX,[0xf8c4a0]
00e74d6b  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e74d73  e8082d5aff              CALL 0x00417a80
00e74d78  84db                    TEST BL,BL
00e74d7a  7415                    JZ 0x00e74d91
00e74d7c  b8c8000000              MOV EAX,0xc8
00e74d81  31db                    XOR EBX,EBX
00e74d83  31c9                    XOR ECX,ECX
00e74d85  4889df                  MOV RDI,RBX
00e74d88  4881c448040000          ADD RSP,0x448
00e74d8f  5d                      POP RBP
00e74d90  c3                      RET
00e74d91  488d05a87a0d00          LEA RAX,[0xf4c840]
00e74d98  e8e3d559ff              CALL 0x00412380
00e74d9d  488d0d1c570c00          LEA RCX,[0xf3a4c0]
00e74da4  488908                  MOV qword ptr [RAX],RCX
00e74da7  488d0d02cdc700          LEA RCX,[0x1af1ab0]
00e74dae  48894808                MOV qword ptr [RAX + 0x8],RCX
00e74db2  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e74dba  4889c1                  MOV RCX,RAX
00e74dbd  bf01000000              MOV EDI,0x1
00e74dc2  4889fe                  MOV RSI,RDI
00e74dc5  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e74dcd  e8ce70eaff              CALL 0x00d1bea0
00e74dd2  b890010000              MOV EAX,0x190
00e74dd7  bbe9030000              MOV EBX,0x3e9
00e74ddc  488d0de24e2900          LEA RCX,[0x1109cc5]
00e74de3  bf19000000              MOV EDI,0x19
00e74de8  4881c448040000          ADD RSP,0x448
00e74def  5d                      POP RBP
00e74df0  c3                      RET
00e74df1  4883c220                ADD RDX,0x20
00e74df5  48ffc0                  INC RAX
00e74df8  4c39c0                  CMP RAX,R8
00e74dfb  7d69                    JGE 0x00e74e66
00e74dfd  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e74e01  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e74e05  75ea                    JNZ 0x00e74df1
00e74e07  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e74e0f  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e74e17  488b1a                  MOV RBX,qword ptr [RDX]
00e74e1a  488b06                  MOV RAX,qword ptr [RSI]
00e74e1d  0f1f00                  NOP dword ptr [RAX]
00e74e20  e85b2959ff              CALL 0x00407780
00e74e25  84c0                    TEST AL,AL
00e74e27  7522                    JNZ 0x00e74e4b
00e74e29  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e74e31  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e74e39  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e74e41  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e74e49  eba6                    JMP 0x00e74df1
00e74e4b  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e74e53  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e74e5b  4c39c2                  CMP RDX,R8
00e74e5e  488bb42448010000        MOV RSI,qword ptr [RSP + 0x148]
00e74e66  0f8c0dfeffff            JL 0x00e74c79
00e74e6c  488d05ad740d00          LEA RAX,[0xf4c320]
00e74e73  e808d559ff              CALL 0x00412380
00e74e78  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e74e80  488d0d39560c00          LEA RCX,[0xf3a4c0]
00e74e87  488908                  MOV qword ptr [RAX],RCX
00e74e8a  488d159fcbc700          LEA RDX,[0x1af1a30]
00e74e91  48895008                MOV qword ptr [RAX + 0x8],RDX
00e74e95  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e74e9d  488b1a                  MOV RBX,qword ptr [RDX]
00e74ea0  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e74ea4  4889d8                  MOV RAX,RBX
00e74ea7  4889d3                  MOV RBX,RDX
00e74eaa  e871ae59ff              CALL 0x0040fd20
00e74eaf  488d0d0a560c00          LEA RCX,[0xf3a4c0]
00e74eb6  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e74ebe  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e74ec2  833d1747420100          CMP dword ptr [0x022995e0],0x0
00e74ec9  7410                    JZ 0x00e74edb
00e74ecb  e8f0ed5fff              CALL 0x00473cc0
00e74ed0  498903                  MOV qword ptr [R11],RAX
00e74ed3  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e74ed7  4d894308                MOV qword ptr [R11 + 0x8],R8
00e74edb  48894218                MOV qword ptr [RDX + 0x18],RAX
00e74edf  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e74ee7  488b9c2468040000        MOV RBX,qword ptr [RSP + 0x468]
00e74eef  4889d1                  MOV RCX,RDX
00e74ef2  bf02000000              MOV EDI,0x2
00e74ef7  4889fe                  MOV RSI,RDI
00e74efa  e8a16feaff              CALL 0x00d1bea0
00e74eff  b890010000              MOV EAX,0x190
00e74f04  bbe9030000              MOV EBX,0x3e9
00e74f09  488d0db5ea2900          LEA RCX,[0x11139c5]
00e74f10  bf20000000              MOV EDI,0x20
00e74f15  4881c448040000          ADD RSP,0x448
00e74f1c  5d                      POP RBP
00e74f1d  c3                      RET
00e74f1e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e74f23  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e74f28  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e74f2d  e8aece5fff              CALL 0x00471de0
00e74f32  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e74f37  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e74f3c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e74f41  e95af5ffff              JMP 0x00e744a0
