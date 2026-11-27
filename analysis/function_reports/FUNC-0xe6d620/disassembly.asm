// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesDocument
// function_id: FUNC-0xe6d620
// entry: 0xe6d620  body_end(excl): 0xe6e438
// instructions: 639

00e6d620  4c8da424b8fbffff        LEA R12,[RSP + -0x448]
00e6d628  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e6d62c  0f86da0d0000            JBE 0x00e6e40c
00e6d632  55                      PUSH RBP
00e6d633  4889e5                  MOV RBP,RSP
00e6d636  4881ecc0040000          SUB RSP,0x4c0
00e6d63d  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e6d645  48899c24d8040000        MOV qword ptr [RSP + 0x4d8],RBX
00e6d64d  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00e6d655  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e6d65c  4889c8                  MOV RAX,RCX
00e6d65f  90                      NOP
00e6d660  ffd2                    CALL RDX
00e6d662  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e6d667  7508                    JNZ 0x00e6d671
00e6d669  31c9                    XOR ECX,ECX
00e6d66b  31db                    XOR EBX,EBX
00e6d66d  31c0                    XOR EAX,EAX
00e6d66f  eb42                    JMP 0x00e6d6b3
00e6d671  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6d679  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6d680  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d688  ffd2                    CALL RDX
00e6d68a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e6d68e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e6d692  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00e6d69a  488d05ff831300          LEA RAX,[0xfa5aa0]
00e6d6a1  e8da275aff              CALL 0x0040fe80
00e6d6a6  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e6d6ae  e86d4461ff              CALL 0x00481b20
00e6d6b3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e6d6bb  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e6d6c3  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e6d6cb  488b9424d8040000        MOV RDX,qword ptr [RSP + 0x4d8]
00e6d6d3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e6d6da  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d6e2  ffd6                    CALL RSI
00e6d6e4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6d6ec  488d05edd01900          LEA RAX,[0x100a7e0]
00e6d6f3  e8884c5aff              CALL 0x00412380
00e6d6f8  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6d700  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6d704  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e6d70c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e6d710  833dc9be420100          CMP dword ptr [0x022995e0],0x0
00e6d717  750a                    JNZ 0x00e6d723
00e6d719  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6d721  eb10                    JMP 0x00e6d733
00e6d723  e8786560ff              CALL 0x00473ca0
00e6d728  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00e6d730  498933                  MOV qword ptr [R11],RSI
00e6d733  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e6d73b  488930                  MOV qword ptr [RAX],RSI
00e6d73e  488d1d5b93c800          LEA RBX,[0x1af6aa0]
00e6d745  4889c1                  MOV RCX,RAX
00e6d748  488d0551881300          LEA RAX,[0xfa5fa0]
00e6d74f  e82c285aff              CALL 0x0040ff80
00e6d754  4885c0                  TEST RAX,RAX
00e6d757  7445                    JZ 0x00e6d79e
00e6d759  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e6d762  488d0d3793c800          LEA RCX,[0x1af6aa0]
00e6d769  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6d771  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6d779  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e6d781  488d0558c71900          LEA RAX,[0x1009ee0]
00e6d788  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6d790  e82b235aff              CALL 0x0040fac0
00e6d795  488d0dfcdbc800          LEA RCX,[0x1afb398]
00e6d79c  eb43                    JMP 0x00e6d7e1
00e6d79e  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e6d7a7  488d0df292c800          LEA RCX,[0x1af6aa0]
00e6d7ae  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6d7b6  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e6d7be  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e6d7c6  488d05b3f21800          LEA RAX,[0xffca80]
00e6d7cd  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6d7d5  e8e6225aff              CALL 0x0040fac0
00e6d7da  488d0ddfdbc800          LEA RCX,[0x1afb3c0]
00e6d7e1  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6d7e9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6d7ed  833decbd420100          CMP dword ptr [0x022995e0],0x0
00e6d7f4  7410                    JZ 0x00e6d806
00e6d7f6  e8c56460ff              CALL 0x00473cc0
00e6d7fb  498903                  MOV qword ptr [R11],RAX
00e6d7fe  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6d802  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6d806  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6d80a  488d05cf302200          LEA RAX,[0x10908e0]
00e6d811  e86a4b5aff              CALL 0x00412380
00e6d816  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e6d81e  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6d826  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e6d82d  488d1dac830a00          LEA RBX,[0xf15be0]
00e6d834  4889c6                  MOV RSI,RAX
00e6d837  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d83f  4889f1                  MOV RCX,RSI
00e6d842  ffd2                    CALL RDX
00e6d844  4885c0                  TEST RAX,RAX
00e6d847  0f841e010000            JZ 0x00e6d96b
00e6d84d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e6d851  4889d8                  MOV RAX,RBX
00e6d854  ffd1                    CALL RCX
00e6d856  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e6d85e  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e6d866  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6d86e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e6d875  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d87d  ffd2                    CALL RDX
00e6d87f  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e6d887  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e6d88f  488d058aea0d00          LEA RAX,[0xf4c320]
00e6d896  e8e54a5aff              CALL 0x00412380
00e6d89b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e6d8a3  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e6d8ab  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e6d8b3  e868245aff              CALL 0x0040fd20
00e6d8b8  488d0d01cc0c00          LEA RCX,[0xf3a4c0]
00e6d8bf  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6d8c7  48890a                  MOV qword ptr [RDX],RCX
00e6d8ca  833d0fbd420100          CMP dword ptr [0x022995e0],0x0
00e6d8d1  7410                    JZ 0x00e6d8e3
00e6d8d3  e8e86360ff              CALL 0x00473cc0
00e6d8d8  498903                  MOV qword ptr [R11],RAX
00e6d8db  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e6d8df  49897308                MOV qword ptr [R11 + 0x8],RSI
00e6d8e3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e6d8e7  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e6d8ef  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e6d8f7  e824245aff              CALL 0x0040fd20
00e6d8fc  488d0dbdcb0c00          LEA RCX,[0xf3a4c0]
00e6d903  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e6d90b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6d90f  833dcabc420100          CMP dword ptr [0x022995e0],0x0
00e6d916  7410                    JZ 0x00e6d928
00e6d918  e8a36360ff              CALL 0x00473cc0
00e6d91d  498903                  MOV qword ptr [R11],RAX
00e6d920  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6d924  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6d928  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6d92c  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6d934  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6d93c  4889d1                  MOV RCX,RDX
00e6d93f  bf02000000              MOV EDI,0x2
00e6d944  4889fe                  MOV RSI,RDI
00e6d947  e854e5eaff              CALL 0x00d1bea0
00e6d94c  b890010000              MOV EAX,0x190
00e6d951  bbe9030000              MOV EBX,0x3e9
00e6d956  488d0d7fc02a00          LEA RCX,[0x11199dc]
00e6d95d  bf24000000              MOV EDI,0x24
00e6d962  4881c4c0040000          ADD RSP,0x4c0
00e6d969  5d                      POP RBP
00e6d96a  c3                      RET
00e6d96b  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6d973  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e6d97a  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6d982  ffd2                    CALL RDX
00e6d984  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e6d98c  488d054dce1900          LEA RAX,[0x100a7e0]
00e6d993  e8e8495aff              CALL 0x00412380
00e6d998  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e6d9a0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6d9a4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e6d9ac  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6d9b0  833d29bc420100          CMP dword ptr [0x022995e0],0x0
00e6d9b7  750a                    JNZ 0x00e6d9c3
00e6d9b9  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6d9c1  eb10                    JMP 0x00e6d9d3
00e6d9c3  e8d86260ff              CALL 0x00473ca0
00e6d9c8  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e6d9d0  498913                  MOV qword ptr [R11],RDX
00e6d9d3  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e6d9db  488910                  MOV qword ptr [RAX],RDX
00e6d9de  488d1dbb90c800          LEA RBX,[0x1af6aa0]
00e6d9e5  4889c1                  MOV RCX,RAX
00e6d9e8  488d05b1851300          LEA RAX,[0xfa5fa0]
00e6d9ef  e88c255aff              CALL 0x0040ff80
00e6d9f4  4885c0                  TEST RAX,RAX
00e6d9f7  743c                    JZ 0x00e6da35
00e6d9f9  488d0da090c800          LEA RCX,[0x1af6aa0]
00e6da00  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e6da08  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6da10  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e6da18  488d05c1c41900          LEA RAX,[0x1009ee0]
00e6da1f  488d9c2498010000        LEA RBX,[RSP + 0x198]
00e6da27  e894205aff              CALL 0x0040fac0
00e6da2c  488d0d65d9c800          LEA RCX,[0x1afb398]
00e6da33  eb3a                    JMP 0x00e6da6f
00e6da35  488d0d6490c800          LEA RCX,[0x1af6aa0]
00e6da3c  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e6da44  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6da4c  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e6da54  488d0525f01800          LEA RAX,[0xffca80]
00e6da5b  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e6da63  e858205aff              CALL 0x0040fac0
00e6da68  488d0d51d9c800          LEA RCX,[0x1afb3c0]
00e6da6f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e6da77  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6da7b  833d5ebb420100          CMP dword ptr [0x022995e0],0x0
00e6da82  7410                    JZ 0x00e6da94
00e6da84  e8376260ff              CALL 0x00473cc0
00e6da89  498903                  MOV qword ptr [R11],RAX
00e6da8c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e6da90  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e6da94  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6da98  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6daa0  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6daa8  e873d0eaff              CALL 0x00d1ab20
00e6daad  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e6dab5  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e6dabd  440f11bc2410030000      MOVUPS xmmword ptr [RSP + 0x310],XMM15
00e6dac6  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e6dace  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6dad7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6dae0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6dae5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6daea  e8936860ff              CALL 0x00474382
00e6daef  488b6d00                MOV RBP,qword ptr [RBP]
00e6daf3  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6dafb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6daff  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e6db03  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e6db07  4889c7                  MOV RDI,RAX
00e6db0a  4889f0                  MOV RAX,RSI
00e6db0d  4889de                  MOV RSI,RBX
00e6db10  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6db18  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e6db20  ffd2                    CALL RDX
00e6db22  488b1424                MOV RDX,qword ptr [RSP]
00e6db26  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e6db2e  488dbc2418030000        LEA RDI,[RSP + 0x318]
00e6db36  488d742408              LEA RSI,[RSP + 0x8]
00e6db3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6db40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6db45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6db4a  e8816b60ff              CALL 0x004746d0
00e6db4f  488b6d00                MOV RBP,qword ptr [RBP]
00e6db53  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e6db5b  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e6db63  488dbc2490020000        LEA RDI,[RSP + 0x290]
00e6db6b  488db42418030000        LEA RSI,[RSP + 0x318]
00e6db73  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6db7c  0f1f4000                NOP dword ptr [RAX]
00e6db80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6db85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6db8a  e8416b60ff              CALL 0x004746d0
00e6db8f  488b6d00                MOV RBP,qword ptr [RBP]
00e6db93  4885c0                  TEST RAX,RAX
00e6db96  0f859d000000            JNZ 0x00e6dc39
00e6db9c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6dba4  48837e4000              CMP qword ptr [RSI + 0x40],0x0
00e6dba9  751f                    JNZ 0x00e6dbca
00e6dbab  488b9424b8020000        MOV RDX,qword ptr [RSP + 0x2b8]
00e6dbb3  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e6dbbb  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e6dbc3  31c0                    XOR EAX,EAX
00e6dbc5  e91f070000              JMP 0x00e6e2e9
00e6dbca  488d054fe70d00          LEA RAX,[0xf4c320]
00e6dbd1  e8aa475aff              CALL 0x00412380
00e6dbd6  488d0de3c80c00          LEA RCX,[0xf3a4c0]
00e6dbdd  488908                  MOV qword ptr [RAX],RCX
00e6dbe0  488d15293ec800          LEA RDX,[0x1af1a10]
00e6dbe7  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6dbeb  48894810                MOV qword ptr [RAX + 0x10],RCX
00e6dbef  488d0d0a3fc800          LEA RCX,[0x1af1b00]
00e6dbf6  48894818                MOV qword ptr [RAX + 0x18],RCX
00e6dbfa  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6dc02  4889c1                  MOV RCX,RAX
00e6dc05  bf02000000              MOV EDI,0x2
00e6dc0a  4889fe                  MOV RSI,RDI
00e6dc0d  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6dc15  e886e2eaff              CALL 0x00d1bea0
00e6dc1a  b890010000              MOV EAX,0x190
00e6dc1f  bbe9030000              MOV EBX,0x3e9
00e6dc24  488d0db8d52900          LEA RCX,[0x110b1e3]
00e6dc2b  bf1a000000              MOV EDI,0x1a
00e6dc30  4881c4c0040000          ADD RSP,0x4c0
00e6dc37  5d                      POP RBP
00e6dc38  c3                      RET
00e6dc39  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e6dc41  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e6dc49  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e6dc51  488b0558473f01          MOV RAX,qword ptr [0x022623b0]
00e6dc58  f20f1005c83bc900        MOVSD XMM0,qword ptr [0x01b01828]
00e6dc60  488b1dc93bc900          MOV RBX,qword ptr [0x01b01830]
00e6dc67  488b0dca3bc900          MOV RCX,qword ptr [0x01b01838]
00e6dc6e  488b3dcb3bc900          MOV RDI,qword ptr [0x01b01840]
00e6dc75  488b35cc3bc900          MOV RSI,qword ptr [0x01b01848]
00e6dc7c  4c8b05cd3bc900          MOV R8,qword ptr [0x01b01850]
00e6dc83  4c8b0dce3bc900          MOV R9,qword ptr [0x01b01858]
00e6dc8a  4c8b15cf3bc900          MOV R10,qword ptr [0x01b01860]
00e6dc91  e8aabce8ff              CALL 0x00cf9940
00e6dc96  488d0583491d00          LEA RAX,[0x1042620]
00e6dc9d  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e6dca5  e8161e5aff              CALL 0x0040fac0
00e6dcaa  4889c3                  MOV RBX,RAX
00e6dcad  488d056c491d00          LEA RAX,[0x1042620]
00e6dcb4  e8a73f6bff              CALL 0x00521c60
00e6dcb9  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e6dcc1  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e6dcc9  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6dcd1  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6dcd9  e882dceaff              CALL 0x00d1b960
00e6dcde  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e6dce6  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e6dcee  488d7fe0                LEA RDI,[RDI + -0x20]
00e6dcf2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6dcfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6dd00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6dd05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6dd0a  e87c6660ff              CALL 0x0047438b
00e6dd0f  488b6d00                MOV RBP,qword ptr [RBP]
00e6dd13  488d15a6c70c00          LEA RDX,[0xf3a4c0]
00e6dd1a  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e6dd22  4c8d1d373cc800          LEA R11,[0x1af1960]
00e6dd29  4c899c24d0010000        MOV qword ptr [RSP + 0x1d0],R11
00e6dd31  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e6dd39  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e6dd41  31c0                    XOR EAX,EAX
00e6dd43  e8b8ba5eff              CALL 0x00459800
00e6dd48  e8d31f5aff              CALL 0x0040fd20
00e6dd4d  488d156cc70c00          LEA RDX,[0xf3a4c0]
00e6dd54  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e6dd5c  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e6dd64  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e6dd6c  4c8d1d0d3cc800          LEA R11,[0x1af1980]
00e6dd73  4c899c24f0010000        MOV qword ptr [RSP + 0x1f0],R11
00e6dd7b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6dd83  4d85db                  TEST R11,R11
00e6dd86  7406                    JZ 0x00e6dd8e
00e6dd88  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e6dd8c  eb03                    JMP 0x00e6dd91
00e6dd8e  4c89d8                  MOV RAX,R11
00e6dd91  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e6dd99  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6dda1  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e6dda9  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e6ddb1  488d0dd83bc800          LEA RCX,[0x1af1990]
00e6ddb8  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e6ddc0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6ddc8  e8d31e5aff              CALL 0x0040fca0
00e6ddcd  488d0d6cc80c00          LEA RCX,[0xf3a640]
00e6ddd4  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e6dddc  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e6dde4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6dde9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6ddf2  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e6ddfa  bb02000000              MOV EBX,0x2
00e6ddff  31ff                    XOR EDI,EDI
00e6de01  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e6de09  41b806000000            MOV R8D,0x6
00e6de0f  4d89c1                  MOV R9,R8
00e6de12  31c9                    XOR ECX,ECX
00e6de14  e8a77ac6ff              CALL 0x00ad58c0
00e6de19  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6de21  488b0e                  MOV RCX,qword ptr [RSI]
00e6de24  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e6de2c  488d4e08                LEA RCX,[RSI + 0x8]
00e6de30  488dbc2430040000        LEA RDI,[RSP + 0x430]
00e6de38  4889f0                  MOV RAX,RSI
00e6de3b  4889ce                  MOV RSI,RCX
00e6de3e  6690                    NOP
00e6de40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6de45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6de4a  e8736860ff              CALL 0x004746c2
00e6de4f  488b6d00                MOV RBP,qword ptr [RBP]
00e6de53  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e6de5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6de60  4885c9                  TEST RCX,RCX
00e6de63  741f                    JZ 0x00e6de84
00e6de65  488b09                  MOV RCX,qword ptr [RCX]
00e6de68  48ffc9                  DEC RCX
00e6de6b  4883f909                CMP RCX,0x9
00e6de6f  7613                    JBE 0x00e6de84
00e6de71  b901000000              MOV ECX,0x1
00e6de76  ba1a000000              MOV EDX,0x1a
00e6de7b  488d1dafd32900          LEA RBX,[0x110b231]
00e6de82  eb06                    JMP 0x00e6de8a
00e6de84  31c9                    XOR ECX,ECX
00e6de86  31d2                    XOR EDX,EDX
00e6de88  31db                    XOR EBX,EBX
00e6de8a  84c9                    TEST CL,CL
00e6de8c  0f85dc030000            JNZ 0x00e6e26e
00e6de92  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6de9a  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6dea2  e899ffeaff              CALL 0x00d1de40
00e6dea7  488dbc2498030000        LEA RDI,[RSP + 0x398]
00e6deaf  488d7fd0                LEA RDI,[RDI + -0x30]
00e6deb3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6debc  0f1f4000                NOP dword ptr [RAX]
00e6dec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6dec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6deca  e8aa6460ff              CALL 0x00474379
00e6decf  488b6d00                MOV RBP,qword ptr [RBP]
00e6ded3  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e6dedb  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e6dee3  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e6deeb  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e6def3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e6defb  488b11                  MOV RDX,qword ptr [RCX]
00e6defe  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e6df02  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e6df0a  48898c24b0030000        MOV qword ptr [RSP + 0x3b0],RCX
00e6df12  48c78424c803000001000000  MOV qword ptr [RSP + 0x3c8],0x1
00e6df1e  48c78424d803000000020000  MOV qword ptr [RSP + 0x3d8],0x200
00e6df2a  48c78424d003000000020000  MOV qword ptr [RSP + 0x3d0],0x200
00e6df36  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e6df3e  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e6df46  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e6df4e  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e6df52  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e6df56  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e6df5a  4889e7                  MOV RDI,RSP
00e6df5d  488db42498030000        LEA RSI,[RSP + 0x398]
00e6df65  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6df6a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6df6f  e84e6760ff              CALL 0x004746c2
00e6df74  488b6d00                MOV RBP,qword ptr [RBP]
00e6df78  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e6df80  4889ca                  MOV RDX,RCX
00e6df83  488b8c24e0040000        MOV RCX,qword ptr [RSP + 0x4e0]
00e6df8b  ffd2                    CALL RDX
00e6df8d  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e6df95  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e6df9d  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e6dfa5  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e6dfad  4885f6                  TEST RSI,RSI
00e6dfb0  0f85bf000000            JNZ 0x00e6e075
00e6dfb6  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e6dfbe  6690                    NOP
00e6dfc0  4881fa98750000          CMP RDX,0x7598
00e6dfc7  747a                    JZ 0x00e6e043
00e6dfc9  4881fa97750000          CMP RDX,0x7597
00e6dfd0  743f                    JZ 0x00e6e011
00e6dfd2  4889f8                  MOV RAX,RDI
00e6dfd5  e8c61c5aff              CALL 0x0040fca0
00e6dfda  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e6dfe2  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e6dfe9  488d1dbc7c2900          LEA RBX,[0x1105cac]
00e6dff0  488d3d49c60c00          LEA RDI,[0xf3a640]
00e6dff7  4889c6                  MOV RSI,RAX
00e6dffa  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e6e002  4889ca                  MOV RDX,RCX
00e6e005  b916000000              MOV ECX,0x16
00e6e00a  ffd2                    CALL RDX
00e6e00c  e948020000              JMP 0x00e6e259
00e6e011  488b1d80433f01          MOV RBX,qword ptr [0x02262398]
00e6e018  488d05a1121200          LEA RAX,[0xf8f2c0]
00e6e01f  b9ee030000              MOV ECX,0x3ee
00e6e024  e817855aff              CALL 0x00416540
00e6e029  488b08                  MOV RCX,qword ptr [RAX]
00e6e02c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6e030  b891010000              MOV EAX,0x191
00e6e035  bbee030000              MOV EBX,0x3ee
00e6e03a  4881c4c0040000          ADD RSP,0x4c0
00e6e041  5d                      POP RBP
00e6e042  c3                      RET
00e6e043  488b1d4e433f01          MOV RBX,qword ptr [0x02262398]
00e6e04a  488d056f121200          LEA RAX,[0xf8f2c0]
00e6e051  b9ec030000              MOV ECX,0x3ec
00e6e056  e8e5845aff              CALL 0x00416540
00e6e05b  488b08                  MOV RCX,qword ptr [RAX]
00e6e05e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6e062  b891010000              MOV EAX,0x191
00e6e067  bbec030000              MOV EBX,0x3ec
00e6e06c  4881c4c0040000          ADD RSP,0x4c0
00e6e073  5d                      POP RBP
00e6e074  c3                      RET
00e6e075  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e6e07d  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e6e085  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e6e08d  488b051c433f01          MOV RAX,qword ptr [0x022623b0]
00e6e094  f20f10054c38c900        MOVSD XMM0,qword ptr [0x01b018e8]
00e6e09c  488b1d4d38c900          MOV RBX,qword ptr [0x01b018f0]
00e6e0a3  488b0d4e38c900          MOV RCX,qword ptr [0x01b018f8]
00e6e0aa  488b3d4f38c900          MOV RDI,qword ptr [0x01b01900]
00e6e0b1  488b355038c900          MOV RSI,qword ptr [0x01b01908]
00e6e0b8  4c8b055138c900          MOV R8,qword ptr [0x01b01910]
00e6e0bf  4c8b0d5238c900          MOV R9,qword ptr [0x01b01918]
00e6e0c6  4c8b155338c900          MOV R10,qword ptr [0x01b01920]
00e6e0cd  e86eb8e8ff              CALL 0x00cf9940
00e6e0d2  488d0587161a00          LEA RAX,[0x100f760]
00e6e0d9  488d9c24a8010000        LEA RBX,[RSP + 0x1a8]
00e6e0e1  e8da195aff              CALL 0x0040fac0
00e6e0e6  4889c3                  MOV RBX,RAX
00e6e0e9  488d0570161a00          LEA RAX,[0x100f760]
00e6e0f0  e86b3b6bff              CALL 0x00521c60
00e6e0f5  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e6e0fd  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e6e105  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e10d  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6e115  e846d8eaff              CALL 0x00d1b960
00e6e11a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e6e122  488dbc2428020000        LEA RDI,[RSP + 0x228]
00e6e12a  488d7fe0                LEA RDI,[RDI + -0x20]
00e6e12e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6e137  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6e140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6e145  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6e14a  e83c6260ff              CALL 0x0047438b
00e6e14f  488b6d00                MOV RBP,qword ptr [RBP]
00e6e153  488d1566c30c00          LEA RDX,[0xf3a4c0]
00e6e15a  4889942428020000        MOV qword ptr [RSP + 0x228],RDX
00e6e162  4c8d1da739c800          LEA R11,[0x1af1b10]
00e6e169  4c899c2430020000        MOV qword ptr [RSP + 0x230],R11
00e6e171  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e6e179  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e6e181  31c0                    XOR EAX,EAX
00e6e183  e878b65eff              CALL 0x00459800
00e6e188  e8931b5aff              CALL 0x0040fd20
00e6e18d  488d152cc30c00          LEA RDX,[0xf3a4c0]
00e6e194  4889942438020000        MOV qword ptr [RSP + 0x238],RDX
00e6e19c  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e6e1a4  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e6e1ac  4c8d1dcd37c800          LEA R11,[0x1af1980]
00e6e1b3  4c899c2450020000        MOV qword ptr [RSP + 0x250],R11
00e6e1bb  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e6e1c3  4d85db                  TEST R11,R11
00e6e1c6  7406                    JZ 0x00e6e1ce
00e6e1c8  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e6e1cc  eb03                    JMP 0x00e6e1d1
00e6e1ce  4c89de                  MOV RSI,R11
00e6e1d1  4889b42458020000        MOV qword ptr [RSP + 0x258],RSI
00e6e1d9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e6e1e1  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e6e1e9  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00e6e1f1  488d0d9837c800          LEA RCX,[0x1af1990]
00e6e1f8  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e6e200  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6e208  e8931a5aff              CALL 0x0040fca0
00e6e20d  488d0d2cc40c00          LEA RCX,[0xf3a640]
00e6e214  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e6e21c  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e6e224  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e6e229  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e6e232  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e6e23a  bb02000000              MOV EBX,0x2
00e6e23f  31c9                    XOR ECX,ECX
00e6e241  31ff                    XOR EDI,EDI
00e6e243  488db42428020000        LEA RSI,[RSP + 0x228]
00e6e24b  41b806000000            MOV R8D,0x6
00e6e251  4d89c1                  MOV R9,R8
00e6e254  e86776c6ff              CALL 0x00ad58c0
00e6e259  b8c8000000              MOV EAX,0xc8
00e6e25e  31db                    XOR EBX,EBX
00e6e260  31c9                    XOR ECX,ECX
00e6e262  4889df                  MOV RDI,RBX
00e6e265  4881c4c0040000          ADD RSP,0x4c0
00e6e26c  5d                      POP RBP
00e6e26d  c3                      RET
00e6e26e  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e6e276  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e6e27e  488d05bbe50d00          LEA RAX,[0xf4c840]
00e6e285  e8f6405aff              CALL 0x00412380
00e6e28a  488d0d2fc20c00          LEA RCX,[0xf3a4c0]
00e6e291  488908                  MOV qword ptr [RAX],RCX
00e6e294  488d0d1538c800          LEA RCX,[0x1af1ab0]
00e6e29b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e6e29f  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6e2a7  4889c1                  MOV RCX,RAX
00e6e2aa  bf01000000              MOV EDI,0x1
00e6e2af  4889fe                  MOV RSI,RDI
00e6e2b2  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e2ba  e8e1dbeaff              CALL 0x00d1bea0
00e6e2bf  b890010000              MOV EAX,0x190
00e6e2c4  bbe9030000              MOV EBX,0x3e9
00e6e2c9  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e6e2d1  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e6e2d9  4881c4c0040000          ADD RSP,0x4c0
00e6e2e0  5d                      POP RBP
00e6e2e1  c3                      RET
00e6e2e2  4883c220                ADD RDX,0x20
00e6e2e6  48ffc0                  INC RAX
00e6e2e9  4c39c0                  CMP RAX,R8
00e6e2ec  7d66                    JGE 0x00e6e354
00e6e2ee  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e6e2f2  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e6e2f6  75ea                    JNZ 0x00e6e2e2
00e6e2f8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e6e300  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e6e308  488b1a                  MOV RBX,qword ptr [RDX]
00e6e30b  488b06                  MOV RAX,qword ptr [RSI]
00e6e30e  e86d9459ff              CALL 0x00407780
00e6e313  84c0                    TEST AL,AL
00e6e315  7522                    JNZ 0x00e6e339
00e6e317  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e6e31f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e6e327  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6e32f  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e6e337  eba9                    JMP 0x00e6e2e2
00e6e339  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e6e341  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e6e349  4839d1                  CMP RCX,RDX
00e6e34c  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e6e354  0f8cbffaffff            JL 0x00e6de19
00e6e35a  488d05bfdf0d00          LEA RAX,[0xf4c320]
00e6e361  e81a405aff              CALL 0x00412380
00e6e366  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e6e36e  488d0d4bc10c00          LEA RCX,[0xf3a4c0]
00e6e375  488908                  MOV qword ptr [RAX],RCX
00e6e378  488d15b136c800          LEA RDX,[0x1af1a30]
00e6e37f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6e383  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e6e38b  488b1a                  MOV RBX,qword ptr [RDX]
00e6e38e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6e392  4889d8                  MOV RAX,RBX
00e6e395  4889d3                  MOV RBX,RDX
00e6e398  e883195aff              CALL 0x0040fd20
00e6e39d  488d0d1cc10c00          LEA RCX,[0xf3a4c0]
00e6e3a4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e6e3ac  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6e3b0  833d29b2420100          CMP dword ptr [0x022995e0],0x0
00e6e3b7  7410                    JZ 0x00e6e3c9
00e6e3b9  e8025960ff              CALL 0x00473cc0
00e6e3be  498903                  MOV qword ptr [R11],RAX
00e6e3c1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6e3c5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6e3c9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6e3cd  488b8424d8040000        MOV RAX,qword ptr [RSP + 0x4d8]
00e6e3d5  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e6e3dd  4889d1                  MOV RCX,RDX
00e6e3e0  bf02000000              MOV EDI,0x2
00e6e3e5  4889fe                  MOV RSI,RDI
00e6e3e8  e8b3daeaff              CALL 0x00d1bea0
00e6e3ed  b890010000              MOV EAX,0x190
00e6e3f2  bbe9030000              MOV EBX,0x3e9
00e6e3f7  488d0dc7552a00          LEA RCX,[0x11139c5]
00e6e3fe  bf20000000              MOV EDI,0x20
00e6e403  4881c4c0040000          ADD RSP,0x4c0
00e6e40a  5d                      POP RBP
00e6e40b  c3                      RET
00e6e40c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e6e411  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6e416  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e6e41b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e6e420  e8bb3960ff              CALL 0x00471de0
00e6e425  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e6e42a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6e42f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e6e434  e9e7f1ffff              JMP 0x00e6d620
