// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.getCompletionTraceLogData
// function_id: FUNC-0xe592a0
// entry: 0xe592a0  body_end(excl): 0xe5b687
// instructions: 1446

00e592a0  4c8da42448f5ffff        LEA R12,[RSP + -0xab8]
00e592a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e592ac  0f867c230000            JBE 0x00e5b62e
00e592b2  55                      PUSH RBP
00e592b3  4889e5                  MOV RBP,RSP
00e592b6  4881ec300b0000          SUB RSP,0xb30
00e592bd  48898424400b0000        MOV qword ptr [RSP + 0xb40],RAX
00e592c5  48899c24480b0000        MOV qword ptr [RSP + 0xb48],RBX
00e592cd  4889bc24e8020000        MOV qword ptr [RSP + 0x2e8],RDI
00e592d5  48898c24500b0000        MOV qword ptr [RSP + 0xb50],RCX
00e592dd  4889b424600b0000        MOV qword ptr [RSP + 0xb60],RSI
00e592e5  4c898424680b0000        MOV qword ptr [RSP + 0xb68],R8
00e592ed  4c898c24700b0000        MOV qword ptr [RSP + 0xb70],R9
00e592f5  4c899424780b0000        MOV qword ptr [RSP + 0xb78],R10
00e592fd  90                      NOP
00e592fe  6690                    NOP
00e59300  e8bb196aff              CALL 0x004facc0
00e59305  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e5930d  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e59315  488d0584e21600          LEA RAX,[0xfc75a0]
00e5931c  488d9c24600b0000        LEA RBX,[RSP + 0xb60]
00e59324  e897675bff              CALL 0x0040fac0
00e59329  4889c3                  MOV RBX,RAX
00e5932c  488d056de21600          LEA RAX,[0xfc75a0]
00e59333  e828896cff              CALL 0x00521c60
00e59338  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e59340  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e59348  488b8c24400b0000        MOV RCX,qword ptr [RSP + 0xb40]
00e59350  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e59357  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e5935f  90                      NOP
00e59360  ffd2                    CALL RDX
00e59362  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e59367  7508                    JNZ 0x00e59371
00e59369  31db                    XOR EBX,EBX
00e5936b  31c9                    XOR ECX,ECX
00e5936d  31c0                    XOR EAX,EAX
00e5936f  eb42                    JMP 0x00e593b3
00e59371  488b8c24400b0000        MOV RCX,qword ptr [RSP + 0xb40]
00e59379  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e59380  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e59388  ffd2                    CALL RDX
00e5938a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e5938e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e59392  48898c24d0040000        MOV qword ptr [RSP + 0x4d0],RCX
00e5939a  488d05ffc61400          LEA RAX,[0xfa5aa0]
00e593a1  e8da6a5bff              CALL 0x0040fe80
00e593a6  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e593ae  e86d8762ff              CALL 0x00481b20
00e593b3  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e593bb  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e593c3  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e593cb  488b9424400b0000        MOV RDX,qword ptr [RSP + 0xb40]
00e593d3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e593da  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e593e2  ffd6                    CALL RSI
00e593e4  48898424c8040000        MOV qword ptr [RSP + 0x4c8],RAX
00e593ec  488d05ed131b00          LEA RAX,[0x100a7e0]
00e593f3  e8888f5bff              CALL 0x00412380
00e593f8  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e59400  48894808                MOV qword ptr [RAX + 0x8],RCX
00e59404  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e5940c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e59410  833dc901440100          CMP dword ptr [0x022995e0],0x0
00e59417  750a                    JNZ 0x00e59423
00e59419  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e59421  eb10                    JMP 0x00e59433
00e59423  e878a861ff              CALL 0x00473ca0
00e59428  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e59430  498913                  MOV qword ptr [R11],RDX
00e59433  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e5943b  488910                  MOV qword ptr [RAX],RDX
00e5943e  488d1d5bd6c900          LEA RBX,[0x1af6aa0]
00e59445  4889c1                  MOV RCX,RAX
00e59448  488d0551cb1400          LEA RAX,[0xfa5fa0]
00e5944f  e82c6b5bff              CALL 0x0040ff80
00e59454  4885c0                  TEST RAX,RAX
00e59457  7445                    JZ 0x00e5949e
00e59459  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00e59462  488d0d37d6c900          LEA RCX,[0x1af6aa0]
00e59469  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00e59471  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e59479  48898c24f8040000        MOV qword ptr [RSP + 0x4f8],RCX
00e59481  488d05580a1b00          LEA RAX,[0x1009ee0]
00e59488  488d9c24f0040000        LEA RBX,[RSP + 0x4f0]
00e59490  e82b665bff              CALL 0x0040fac0
00e59495  488d0dfc1eca00          LEA RCX,[0x1afb398]
00e5949c  eb43                    JMP 0x00e594e1
00e5949e  440f11bc24e0040000      MOVUPS xmmword ptr [RSP + 0x4e0],XMM15
00e594a7  488d0df2d5c900          LEA RCX,[0x1af6aa0]
00e594ae  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00e594b6  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e594be  48898c24e8040000        MOV qword ptr [RSP + 0x4e8],RCX
00e594c6  488d05b3351a00          LEA RAX,[0xffca80]
00e594cd  488d9c24e0040000        LEA RBX,[RSP + 0x4e0]
00e594d5  e8e6655bff              CALL 0x0040fac0
00e594da  488d0ddf1eca00          LEA RCX,[0x1afb3c0]
00e594e1  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e594e9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e594ed  833dec00440100          CMP dword ptr [0x022995e0],0x0
00e594f4  7410                    JZ 0x00e59506
00e594f6  e8c5a761ff              CALL 0x00473cc0
00e594fb  498903                  MOV qword ptr [R11],RAX
00e594fe  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e59502  49897308                MOV qword ptr [R11 + 0x8],RSI
00e59506  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5950a  31c0                    XOR EAX,EAX
00e5950c  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e59514  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e5951c  0f1f4000                NOP dword ptr [RAX]
00e59520  e8db0260ff              CALL 0x00459800
00e59525  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00e5952d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e59535  488d0de3382a00          LEA RCX,[0x10fce1f]
00e5953c  bf0f000000              MOV EDI,0xf
00e59541  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59549  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59551  e84a210000              CALL 0x00e5b6a0
00e59556  4885db                  TEST RBX,RBX
00e59559  7512                    JNZ 0x00e5956d
00e5955b  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e59563  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e5956b  eb21                    JMP 0x00e5958e
00e5956d  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59575  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5957d  488d0d9b382a00          LEA RCX,[0x10fce1f]
00e59584  bf0f000000              MOV EDI,0xf
00e59589  e812210000              CALL 0x00e5b6a0
00e5958e  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00e59596  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e5959e  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e595a6  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e595ae  e8ede2ebff              CALL 0x00d178a0
00e595b3  488d0dc05c2a00          LEA RCX,[0x10ff27a]
00e595ba  bf11000000              MOV EDI,0x11
00e595bf  90                      NOP
00e595c0  e83bbc6bff              CALL 0x00515200
00e595c5  4885c0                  TEST RAX,RAX
00e595c8  7d10                    JGE 0x00e595da
00e595ca  31c0                    XOR EAX,EAX
00e595cc  31c9                    XOR ECX,ECX
00e595ce  ba01000000              MOV EDX,0x1
00e595d3  31db                    XOR EBX,EBX
00e595d5  e9e8010000              JMP 0x00e597c2
00e595da  488d05ffc32600          LEA RAX,[0x10c59e0]
00e595e1  e89a8d5bff              CALL 0x00412380
00e595e6  48898424d8040000        MOV qword ptr [RSP + 0x4d8],RAX
00e595ee  488b8c24400b0000        MOV RCX,qword ptr [RSP + 0xb40]
00e595f6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e595fd  488d1d5cc10b00          LEA RBX,[0xf15760]
00e59604  4889c6                  MOV RSI,RAX
00e59607  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e5960f  4889f1                  MOV RCX,RSI
00e59612  ffd2                    CALL RDX
00e59614  4885c0                  TEST RAX,RAX
00e59617  0f84ff000000            JZ 0x00e5971c
00e5961d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e59621  4889d8                  MOV RAX,RBX
00e59624  ffd1                    CALL RCX
00e59626  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e5962e  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e59636  488b8c24400b0000        MOV RCX,qword ptr [RSP + 0xb40]
00e5963e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e59645  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e5964d  ffd2                    CALL RDX
00e5964f  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e59657  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e5965f  488d05ba2c0f00          LEA RAX,[0xf4c320]
00e59666  e8158d5bff              CALL 0x00412380
00e5966b  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00e59673  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e5967b  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e59683  e898665bff              CALL 0x0040fd20
00e59688  488d0d310e0e00          LEA RCX,[0xf3a4c0]
00e5968f  488b9424b8040000        MOV RDX,qword ptr [RSP + 0x4b8]
00e59697  48890a                  MOV qword ptr [RDX],RCX
00e5969a  833d3fff430100          CMP dword ptr [0x022995e0],0x0
00e596a1  7410                    JZ 0x00e596b3
00e596a3  e818a661ff              CALL 0x00473cc0
00e596a8  498903                  MOV qword ptr [R11],RAX
00e596ab  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e596af  49897308                MOV qword ptr [R11 + 0x8],RSI
00e596b3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e596b7  488b8424c0040000        MOV RAX,qword ptr [RSP + 0x4c0]
00e596bf  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e596c7  e854665bff              CALL 0x0040fd20
00e596cc  488d0ded0d0e00          LEA RCX,[0xf3a4c0]
00e596d3  488b9424b8040000        MOV RDX,qword ptr [RSP + 0x4b8]
00e596db  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e596df  833dfafe430100          CMP dword ptr [0x022995e0],0x0
00e596e6  7410                    JZ 0x00e596f8
00e596e8  e8d3a561ff              CALL 0x00473cc0
00e596ed  498903                  MOV qword ptr [R11],RAX
00e596f0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e596f4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e596f8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e596fc  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59704  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5970c  4889d1                  MOV RCX,RDX
00e5970f  bf02000000              MOV EDI,0x2
00e59714  4889fe                  MOV RSI,RDI
00e59717  e88427ecff              CALL 0x00d1bea0
00e5971c  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e59724  488b9190000000          MOV RDX,qword ptr [RCX + 0x90]
00e5972b  4885d2                  TEST RDX,RDX
00e5972e  7405                    JZ 0x00e59735
00e59730  0fb612                  MOVZX EDX,byte ptr [RDX]
00e59733  eb02                    JMP 0x00e59737
00e59735  31d2                    XOR EDX,EDX
00e59737  8854244e                MOV byte ptr [RSP + 0x4e],DL
00e5973b  488bb118010000          MOV RSI,qword ptr [RCX + 0x118]
00e59742  4885f6                  TEST RSI,RSI
00e59745  7405                    JZ 0x00e5974c
00e59747  0fb636                  MOVZX ESI,byte ptr [RSI]
00e5974a  eb05                    JMP 0x00e59751
00e5974c  be01000000              MOV ESI,0x1
00e59751  408874244f              MOV byte ptr [RSP + 0x4f],SIL
00e59756  488b81e8000000          MOV RAX,qword ptr [RCX + 0xe8]
00e5975d  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e59765  488b99f0000000          MOV RBX,qword ptr [RCX + 0xf0]
00e5976c  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e59774  e8a7655bff              CALL 0x0040fd20
00e59779  488b8c24400b0000        MOV RCX,qword ptr [RSP + 0xb40]
00e59781  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e59788  488d1df8be2900          LEA RBX,[0x10f5687]
00e5978f  488d3d2a0d0e00          LEA RDI,[0xf3a4c0]
00e59796  4889c6                  MOV RSI,RAX
00e59799  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e597a1  b908000000              MOV ECX,0x8
00e597a6  ffd2                    CALL RDX
00e597a8  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e597b0  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e597b8  0fb654244f              MOVZX EDX,byte ptr [RSP + 0x4f]
00e597bd  0fb65c244e              MOVZX EBX,byte ptr [RSP + 0x4e]
00e597c2  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e597ca  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e597d2  885c244e                MOV byte ptr [RSP + 0x4e],BL
00e597d6  8854244f                MOV byte ptr [RSP + 0x4f],DL
00e597da  bf1b000000              MOV EDI,0x1b
00e597df  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e597e7  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e597ef  488d0dc62f2b00          LEA RCX,[0x110c7bc]
00e597f6  e8451f0000              CALL 0x00e5b740
00e597fb  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e59803  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5980b  488d0d655d2a00          LEA RCX,[0x10ff577]
00e59812  bf11000000              MOV EDI,0x11
00e59817  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5981f  90                      NOP
00e59820  e87b1e0000              CALL 0x00e5b6a0
00e59825  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e5982d  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e59835  488d0df2352a00          LEA RCX,[0x10fce2e]
00e5983c  bf0f000000              MOV EDI,0xf
00e59841  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59849  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59851  e84a1e0000              CALL 0x00e5b6a0
00e59856  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e5985e  6690                    NOP
00e59860  4883fa04                CMP RDX,0x4
00e59864  7514                    JNZ 0x00e5987a
00e59866  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e5986e  813a50415353            CMP dword ptr [RDX],0x53534150
00e59874  7504                    JNZ 0x00e5987a
00e59876  31c0                    XOR EAX,EAX
00e59878  31db                    XOR EBX,EBX
00e5987a  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e59882  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e5988a  488d0d5f162a00          LEA RCX,[0x10faef0]
00e59891  bf0d000000              MOV EDI,0xd
00e59896  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5989e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e598a6  e8f51d0000              CALL 0x00e5b6a0
00e598ab  4885db                  TEST RBX,RBX
00e598ae  7407                    JZ 0x00e598b7
00e598b0  ba01000000              MOV EDX,0x1
00e598b5  eb54                    JMP 0x00e5990b
00e598b7  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e598bf  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e598c7  488d0daf242a00          LEA RCX,[0x10fbd7d]
00e598ce  bf0e000000              MOV EDI,0xe
00e598d3  e8c81d0000              CALL 0x00e5b6a0
00e598d8  4885db                  TEST RBX,RBX
00e598db  7407                    JZ 0x00e598e4
00e598dd  ba01000000              MOV EDX,0x1
00e598e2  eb27                    JMP 0x00e5990b
00e598e4  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e598ec  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e598f4  488d0d7c5c2a00          LEA RCX,[0x10ff577]
00e598fb  bf11000000              MOV EDI,0x11
00e59900  e89b1d0000              CALL 0x00e5b6a0
00e59905  4885db                  TEST RBX,RBX
00e59908  0f95c2                  SETNZ DL
00e5990b  84d2                    TEST DL,DL
00e5990d  7407                    JZ 0x00e59916
00e5990f  ba01000000              MOV EDX,0x1
00e59914  eb55                    JMP 0x00e5996b
00e59916  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5991e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59926  488d0d01352a00          LEA RCX,[0x10fce2e]
00e5992d  bf0f000000              MOV EDI,0xf
00e59932  e8691d0000              CALL 0x00e5b6a0
00e59937  4885db                  TEST RBX,RBX
00e5993a  7407                    JZ 0x00e59943
00e5993c  ba01000000              MOV EDX,0x1
00e59941  eb28                    JMP 0x00e5996b
00e59943  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5994b  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59953  488d0d9e9b2a00          LEA RCX,[0x11034f8]
00e5995a  bf14000000              MOV EDI,0x14
00e5995f  90                      NOP
00e59960  e83b1d0000              CALL 0x00e5b6a0
00e59965  4885db                  TEST RBX,RBX
00e59968  0f95c2                  SETNZ DL
00e5996b  84d2                    TEST DL,DL
00e5996d  7407                    JZ 0x00e59976
00e5996f  ba01000000              MOV EDX,0x1
00e59974  eb55                    JMP 0x00e599cb
00e59976  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5997e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59986  488d0d96702a00          LEA RCX,[0x1100a23]
00e5998d  bf12000000              MOV EDI,0x12
00e59992  e8091d0000              CALL 0x00e5b6a0
00e59997  4885db                  TEST RBX,RBX
00e5999a  7407                    JZ 0x00e599a3
00e5999c  ba01000000              MOV EDX,0x1
00e599a1  eb28                    JMP 0x00e599cb
00e599a3  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e599ab  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e599b3  488d0d83342a00          LEA RCX,[0x10fce3d]
00e599ba  bf0f000000              MOV EDI,0xf
00e599bf  90                      NOP
00e599c0  e8db1c0000              CALL 0x00e5b6a0
00e599c5  4885db                  TEST RBX,RBX
00e599c8  0f95c2                  SETNZ DL
00e599cb  84d2                    TEST DL,DL
00e599cd  751a                    JNZ 0x00e599e9
00e599cf  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e599d7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e599e0  4885d2                  TEST RDX,RDX
00e599e3  0f84a6020000            JZ 0x00e59c8f
00e599e9  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e599f1  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e599f9  488d0df0142a00          LEA RCX,[0x10faef0]
00e59a00  bf0d000000              MOV EDI,0xd
00e59a05  e8961c0000              CALL 0x00e5b6a0
00e59a0a  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e59a12  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e59a1a  488d0d5c232a00          LEA RCX,[0x10fbd7d]
00e59a21  bf0e000000              MOV EDI,0xe
00e59a26  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59a2e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59a36  e8651c0000              CALL 0x00e5b6a0
00e59a3b  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e59a43  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e59a4b  488d0d255b2a00          LEA RCX,[0x10ff577]
00e59a52  bf11000000              MOV EDI,0x11
00e59a57  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59a5f  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59a67  e8341c0000              CALL 0x00e5b6a0
00e59a6c  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e59a74  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e59a7c  488d0d759a2a00          LEA RCX,[0x11034f8]
00e59a83  bf14000000              MOV EDI,0x14
00e59a88  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59a90  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59a98  e8031c0000              CALL 0x00e5b6a0
00e59a9d  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e59aa5  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00e59aad  488d0d6f6f2a00          LEA RCX,[0x1100a23]
00e59ab4  bf12000000              MOV EDI,0x12
00e59ab9  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59ac1  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59ac9  e8d21b0000              CALL 0x00e5b6a0
00e59ace  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e59ad6  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e59ade  488d0d58332a00          LEA RCX,[0x10fce3d]
00e59ae5  bf0f000000              MOV EDI,0xf
00e59aea  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59af2  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59afa  e8a11b0000              CALL 0x00e5b6a0
00e59aff  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e59b07  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00e59b0f  488d050a542200          LEA RAX,[0x107ef20]
00e59b16  e865885bff              CALL 0x00412380
00e59b1b  488b9424e0020000        MOV RDX,qword ptr [RSP + 0x2e0]
00e59b23  48895008                MOV qword ptr [RAX + 0x8],RDX
00e59b27  833db2fa430100          CMP dword ptr [0x022995e0],0x0
00e59b2e  750a                    JNZ 0x00e59b3a
00e59b30  488b9424d0040000        MOV RDX,qword ptr [RSP + 0x4d0]
00e59b38  eb10                    JMP 0x00e59b4a
00e59b3a  e861a161ff              CALL 0x00473ca0
00e59b3f  488b9424d0040000        MOV RDX,qword ptr [RSP + 0x4d0]
00e59b47  498913                  MOV qword ptr [R11],RDX
00e59b4a  488910                  MOV qword ptr [RAX],RDX
00e59b4d  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e59b55  48895018                MOV qword ptr [RAX + 0x18],RDX
00e59b59  833d80fa430100          CMP dword ptr [0x022995e0],0x0
00e59b60  750a                    JNZ 0x00e59b6c
00e59b62  488b9424c0040000        MOV RDX,qword ptr [RSP + 0x4c0]
00e59b6a  eb10                    JMP 0x00e59b7c
00e59b6c  e82fa161ff              CALL 0x00473ca0
00e59b71  488b9424c0040000        MOV RDX,qword ptr [RSP + 0x4c0]
00e59b79  498913                  MOV qword ptr [R11],RDX
00e59b7c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e59b80  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e59b88  48895028                MOV qword ptr [RAX + 0x28],RDX
00e59b8c  833d4dfa430100          CMP dword ptr [0x022995e0],0x0
00e59b93  750b                    JNZ 0x00e59ba0
00e59b95  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e59b9d  eb11                    JMP 0x00e59bb0
00e59ba0  e8fba061ff              CALL 0x00473ca0
00e59ba5  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e59bad  498913                  MOV qword ptr [R11],RDX
00e59bb0  48895020                MOV qword ptr [RAX + 0x20],RDX
00e59bb4  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e59bbc  48895030                MOV qword ptr [RAX + 0x30],RDX
00e59bc0  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e59bc8  48895040                MOV qword ptr [RAX + 0x40],RDX
00e59bcc  833d0dfa430100          CMP dword ptr [0x022995e0],0x0
00e59bd3  750b                    JNZ 0x00e59be0
00e59bd5  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00e59bdd  eb11                    JMP 0x00e59bf0
00e59be0  e8bba061ff              CALL 0x00473ca0
00e59be5  488bb42430030000        MOV RSI,qword ptr [RSP + 0x330]
00e59bed  498933                  MOV qword ptr [R11],RSI
00e59bf0  48897038                MOV qword ptr [RAX + 0x38],RSI
00e59bf4  488bbc24c8020000        MOV RDI,qword ptr [RSP + 0x2c8]
00e59bfc  48897850                MOV qword ptr [RAX + 0x50],RDI
00e59c00  833dd9f9430100          CMP dword ptr [0x022995e0],0x0
00e59c07  750a                    JNZ 0x00e59c13
00e59c09  488bbc24a8040000        MOV RDI,qword ptr [RSP + 0x4a8]
00e59c11  eb10                    JMP 0x00e59c23
00e59c13  e888a061ff              CALL 0x00473ca0
00e59c18  488bbc24a8040000        MOV RDI,qword ptr [RSP + 0x4a8]
00e59c20  49893b                  MOV qword ptr [R11],RDI
00e59c23  48897848                MOV qword ptr [RAX + 0x48],RDI
00e59c27  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e59c2f  48897860                MOV qword ptr [RAX + 0x60],RDI
00e59c33  833da6f9430100          CMP dword ptr [0x022995e0],0x0
00e59c3a  750a                    JNZ 0x00e59c46
00e59c3c  488bbc24a0040000        MOV RDI,qword ptr [RSP + 0x4a0]
00e59c44  eb10                    JMP 0x00e59c56
00e59c46  e855a061ff              CALL 0x00473ca0
00e59c4b  488bbc24a0040000        MOV RDI,qword ptr [RSP + 0x4a0]
00e59c53  49893b                  MOV qword ptr [R11],RDI
00e59c56  48897858                MOV qword ptr [RAX + 0x58],RDI
00e59c5a  488bbc24b8020000        MOV RDI,qword ptr [RSP + 0x2b8]
00e59c62  48897870                MOV qword ptr [RAX + 0x70],RDI
00e59c66  833d73f9430100          CMP dword ptr [0x022995e0],0x0
00e59c6d  750a                    JNZ 0x00e59c79
00e59c6f  488bbc2498040000        MOV RDI,qword ptr [RSP + 0x498]
00e59c77  eb10                    JMP 0x00e59c89
00e59c79  e822a061ff              CALL 0x00473ca0
00e59c7e  488bbc2498040000        MOV RDI,qword ptr [RSP + 0x498]
00e59c86  49893b                  MOV qword ptr [R11],RDI
00e59c89  48897868                MOV qword ptr [RAX + 0x68],RDI
00e59c8d  eb02                    JMP 0x00e59c91
00e59c8f  31c0                    XOR EAX,EAX
00e59c91  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e59c99  488b9424400b0000        MOV RDX,qword ptr [RSP + 0xb40]
00e59ca1  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e59ca5  488d1ddc582a00          LEA RBX,[0x10ff588]
00e59cac  b911000000              MOV ECX,0x11
00e59cb1  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e59cb9  ffd6                    CALL RSI
00e59cbb  84c9                    TEST CL,CL
00e59cbd  7410                    JZ 0x00e59ccf
00e59cbf  488d151ac40b00          LEA RDX,[0xf160e0]
00e59cc6  4839d0                  CMP RAX,RDX
00e59cc9  7406                    JZ 0x00e59cd1
00e59ccb  31db                    XOR EBX,EBX
00e59ccd  eb02                    JMP 0x00e59cd1
00e59ccf  31db                    XOR EBX,EBX
00e59cd1  48899c2490030000        MOV qword ptr [RSP + 0x390],RBX
00e59cd9  488b9424400b0000        MOV RDX,qword ptr [RSP + 0xb40]
00e59ce1  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e59ce5  488b8424480b0000        MOV RAX,qword ptr [RSP + 0xb48]
00e59ced  b912000000              MOV ECX,0x12
00e59cf2  488d1d3c6d2a00          LEA RBX,[0x1100a35]
00e59cf9  ffd6                    CALL RSI
00e59cfb  84c9                    TEST CL,CL
00e59cfd  7410                    JZ 0x00e59d0f
00e59cff  488d0ddac30b00          LEA RCX,[0xf160e0]
00e59d06  4839c8                  CMP RAX,RCX
00e59d09  7406                    JZ 0x00e59d11
00e59d0b  31db                    XOR EBX,EBX
00e59d0d  eb02                    JMP 0x00e59d11
00e59d0f  31db                    XOR EBX,EBX
00e59d11  48899c2498030000        MOV qword ptr [RSP + 0x398],RBX
00e59d19  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e59d21  4885c9                  TEST RCX,RCX
00e59d24  7505                    JNZ 0x00e59d2b
00e59d26  4885db                  TEST RBX,RBX
00e59d29  744e                    JZ 0x00e59d79
00e59d2b  488d050e4a1900          LEA RAX,[0xfee740]
00e59d32  e849865bff              CALL 0x00412380
00e59d37  833da2f8430100          CMP dword ptr [0x022995e0],0x0
00e59d3e  6690                    NOP
00e59d40  7512                    JNZ 0x00e59d54
00e59d42  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e59d4a  488b942498030000        MOV RDX,qword ptr [RSP + 0x398]
00e59d52  eb1c                    JMP 0x00e59d70
00e59d54  e8679f61ff              CALL 0x00473cc0
00e59d59  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e59d61  49890b                  MOV qword ptr [R11],RCX
00e59d64  488b942498030000        MOV RDX,qword ptr [RSP + 0x398]
00e59d6c  49895308                MOV qword ptr [R11 + 0x8],RDX
00e59d70  488908                  MOV qword ptr [RAX],RCX
00e59d73  48895008                MOV qword ptr [RAX + 0x8],RDX
00e59d77  eb02                    JMP 0x00e59d7b
00e59d79  31c0                    XOR EAX,EAX
00e59d7b  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e59d83  4889c3                  MOV RBX,RAX
00e59d86  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e59d8e  e80d82edff              CALL 0x00d31fa0
00e59d93  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e59d9b  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59da3  488d0d74872900          LEA RCX,[0x10f251e]
00e59daa  bf06000000              MOV EDI,0x6
00e59daf  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59db7  e8e4180000              CALL 0x00e5b6a0
00e59dbc  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e59dc4  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e59dcc  488d0dfe502900          LEA RCX,[0x10eeed1]
00e59dd3  bf05000000              MOV EDI,0x5
00e59dd8  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59de0  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59de8  e8b3180000              CALL 0x00e5b6a0
00e59ded  48898424c0040000        MOV qword ptr [RSP + 0x4c0],RAX
00e59df5  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e59dfd  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00e59e05  bb0a000000              MOV EBX,0xa
00e59e0a  e8513363ff              CALL 0x0048d160
00e59e0f  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e59e17  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e59e1f  488d0dca102a00          LEA RCX,[0x10faef0]
00e59e26  bf0d000000              MOV EDI,0xd
00e59e2b  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59e33  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59e3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e59e40  e85b180000              CALL 0x00e5b6a0
00e59e45  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e59e4d  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e59e55  488d0d211f2a00          LEA RCX,[0x10fbd7d]
00e59e5c  bf0e000000              MOV EDI,0xe
00e59e61  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59e69  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59e71  e82a180000              CALL 0x00e5b6a0
00e59e76  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e59e7e  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00e59e86  488d0dea562a00          LEA RCX,[0x10ff577]
00e59e8d  bf11000000              MOV EDI,0x11
00e59e92  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59e9a  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59ea2  e8f9170000              CALL 0x00e5b6a0
00e59ea7  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e59eaf  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e59eb7  488d0d18102a00          LEA RCX,[0x10faed6]
00e59ebe  bf0d000000              MOV EDI,0xd
00e59ec3  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59ecb  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59ed3  e868180000              CALL 0x00e5b740
00e59ed8  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e59ee0  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59ee8  488d0daa562a00          LEA RCX,[0x10ff599]
00e59eef  bf11000000              MOV EDI,0x11
00e59ef4  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59efc  0f1f4000                NOP dword ptr [RAX]
00e59f00  e83b180000              CALL 0x00e5b740
00e59f05  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e59f0d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59f15  488d0d55fe2900          LEA RCX,[0x10f9d71]
00e59f1c  bf0c000000              MOV EDI,0xc
00e59f21  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59f29  e812180000              CALL 0x00e5b740
00e59f2e  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e59f36  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59f3e  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59f46  e8150eecff              CALL 0x00d1ad60
00e59f4b  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e59f53  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00e59f5b  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59f63  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59f6b  e87012ecff              CALL 0x00d1b1e0
00e59f70  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e59f78  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e59f80  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59f88  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59f90  e80bd9ebff              CALL 0x00d178a0
00e59f95  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e59f9d  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00e59fa5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59fad  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59fb5  e86611ecff              CALL 0x00d1b120
00e59fba  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e59fc2  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e59fca  488d0dbeb62900          LEA RCX,[0x10f568f]
00e59fd1  bf08000000              MOV EDI,0x8
00e59fd6  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e59fde  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e59fe6  e8b5160000              CALL 0x00e5b6a0
00e59feb  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e59ff3  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00e59ffb  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a003  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a00b  e810d7ebff              CALL 0x00d17720
00e5a010  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e5a018  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00e5a020  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a028  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a030  e8abd7ebff              CALL 0x00d177e0
00e5a035  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e5a03d  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00e5a045  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a04d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a055  e886e7ebff              CALL 0x00d187e0
00e5a05a  48b900f791770e000000    MOV RCX,0xe7791f700
00e5a064  488d1c08                LEA RBX,[RAX + RCX*0x1]
00e5a068  488b0d91773e01          MOV RCX,qword ptr [0x02241800]
00e5a06f  90                      NOP
00e5a070  31c0                    XOR EAX,EAX
00e5a072  488d3dc07a2a00          LEA RDI,[0x1101b39]
00e5a079  be13000000              MOV ESI,0x13
00e5a07e  6690                    NOP
00e5a080  e8db4867ff              CALL 0x004ce960
00e5a085  4889842460040000        MOV qword ptr [RSP + 0x460],RAX
00e5a08d  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e5a095  488d0db7042900          LEA RCX,[0x10ea553]
00e5a09c  bf04000000              MOV EDI,0x4
00e5a0a1  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a0a9  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a0b1  e8ea150000              CALL 0x00e5b6a0
00e5a0b6  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00e5a0be  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00e5a0c6  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a0ce  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a0d6  e845d9ebff              CALL 0x00d17a20
00e5a0db  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00e5a0e3  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e5a0eb  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a0f3  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a0fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5a100  e8dbd9ebff              CALL 0x00d17ae0
00e5a105  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e5a10d  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e5a115  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a11d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a125  e876daebff              CALL 0x00d17ba0
00e5a12a  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e5a132  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e5a13a  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a142  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a14a  e811dbebff              CALL 0x00d17c60
00e5a14f  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e5a157  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e5a15f  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a167  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a16f  e8ec08ecff              CALL 0x00d1aa60
00e5a174  bb0a000000              MOV EBX,0xa
00e5a179  e8e22f63ff              CALL 0x0048d160
00e5a17e  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e5a186  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e5a18e  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a196  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a19e  6690                    NOP
00e5a1a0  e8bbd7ebff              CALL 0x00d17960
00e5a1a5  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00e5a1ad  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e5a1b5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a1bd  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a1c5  e876deebff              CALL 0x00d18040
00e5a1ca  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e5a1d2  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00e5a1da  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a1e2  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a1ea  e891e0ebff              CALL 0x00d18280
00e5a1ef  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e5a1f7  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e5a1ff  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a207  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a20f  e80c0cecff              CALL 0x00d1ae20
00e5a214  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00e5a21c  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e5a224  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a22c  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a234  e8c7deebff              CALL 0x00d18100
00e5a239  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e5a241  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e5a249  488d0da8922a00          LEA RCX,[0x11034f8]
00e5a250  bf14000000              MOV EDI,0x14
00e5a255  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a25d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a265  e836140000              CALL 0x00e5b6a0
00e5a26a  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e5a272  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00e5a27a  488d0da2672a00          LEA RCX,[0x1100a23]
00e5a281  bf12000000              MOV EDI,0x12
00e5a286  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a28e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a296  e805140000              CALL 0x00e5b6a0
00e5a29b  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e5a2a3  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e5a2ab  488d0d8b2b2a00          LEA RCX,[0x10fce3d]
00e5a2b2  bf0f000000              MOV EDI,0xf
00e5a2b7  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a2bf  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a2c7  e8d4130000              CALL 0x00e5b6a0
00e5a2cc  48898424f8030000        MOV qword ptr [RSP + 0x3f8],RAX
00e5a2d4  48899c2400020000        MOV qword ptr [RSP + 0x200],RBX
00e5a2dc  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a2e4  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a2ec  e8efe7ebff              CALL 0x00d18ae0
00e5a2f1  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e5a2f9  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a301  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a309  e8d2eaebff              CALL 0x00d18de0
00e5a30e  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e5a316  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a31e  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a326  e875ebebff              CALL 0x00d18ea0
00e5a32b  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e5a333  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a33b  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a343  e818ecebff              CALL 0x00d18f60
00e5a348  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e5a350  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a358  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a360  e8bbecebff              CALL 0x00d19020
00e5a365  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e5a36d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a375  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a37d  0f1f00                  NOP dword ptr [RAX]
00e5a380  e85bedebff              CALL 0x00d190e0
00e5a385  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e5a38d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a395  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a39d  0f1f00                  NOP dword ptr [RAX]
00e5a3a0  e8fbedebff              CALL 0x00d191a0
00e5a3a5  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e5a3ad  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a3b5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a3bd  0f1f00                  NOP dword ptr [RAX]
00e5a3c0  e89beeebff              CALL 0x00d19260
00e5a3c5  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e5a3cd  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a3d5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a3dd  0f1f00                  NOP dword ptr [RAX]
00e5a3e0  e83befebff              CALL 0x00d19320
00e5a3e5  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e5a3ed  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a3f5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a3fd  0f1f00                  NOP dword ptr [RAX]
00e5a400  e8dbefebff              CALL 0x00d193e0
00e5a405  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e5a40d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a415  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a41d  0f1f00                  NOP dword ptr [RAX]
00e5a420  e87bf0ebff              CALL 0x00d194a0
00e5a425  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e5a42d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a435  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a43d  0f1f00                  NOP dword ptr [RAX]
00e5a440  e81bf1ebff              CALL 0x00d19560
00e5a445  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e5a44d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a455  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a45d  0f1f00                  NOP dword ptr [RAX]
00e5a460  e8bbf1ebff              CALL 0x00d19620
00e5a465  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e5a46d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a475  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a47d  0f1f00                  NOP dword ptr [RAX]
00e5a480  e85bf2ebff              CALL 0x00d196e0
00e5a485  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e5a48d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a495  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a49d  0f1f00                  NOP dword ptr [RAX]
00e5a4a0  e8bbf3ebff              CALL 0x00d19860
00e5a4a5  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e5a4ad  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a4b5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a4bd  0f1f00                  NOP dword ptr [RAX]
00e5a4c0  e85bf4ebff              CALL 0x00d19920
00e5a4c5  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e5a4cd  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a4d5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a4dd  0f1f00                  NOP dword ptr [RAX]
00e5a4e0  e8fbf4ebff              CALL 0x00d199e0
00e5a4e5  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e5a4ed  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a4f5  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a4fd  0f1f00                  NOP dword ptr [RAX]
00e5a500  e85bf6ebff              CALL 0x00d19b60
00e5a505  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e5a50d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a515  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a51d  0f1f00                  NOP dword ptr [RAX]
00e5a520  e87bf5ebff              CALL 0x00d19aa0
00e5a525  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e5a52d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a535  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a53d  0f1f00                  NOP dword ptr [RAX]
00e5a540  e85be6ebff              CALL 0x00d18ba0
00e5a545  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e5a54d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a555  488d0d24b72a00          LEA RCX,[0x1105c80]
00e5a55c  bf16000000              MOV EDI,0x16
00e5a561  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a569  e832110000              CALL 0x00e5b6a0
00e5a56e  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e5a576  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e5a57e  488d0da87d2b00          LEA RCX,[0x111232d]
00e5a585  bf1f000000              MOV EDI,0x1f
00e5a58a  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a592  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a59a  e801110000              CALL 0x00e5b6a0
00e5a59f  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e5a5a7  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e5a5af  488d0dc50b2b00          LEA RCX,[0x110b17b]
00e5a5b6  bf1a000000              MOV EDI,0x1a
00e5a5bb  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a5c3  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a5cb  e8d0100000              CALL 0x00e5b6a0
00e5a5d0  48898424e0030000        MOV qword ptr [RSP + 0x3e0],RAX
00e5a5d8  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e5a5e0  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a5e8  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a5f0  e8ebe4ebff              CALL 0x00d18ae0
00e5a5f5  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e5a5fd  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a605  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a60d  e8cef3ebff              CALL 0x00d199e0
00e5a612  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e5a61a  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a622  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a62a  e871e5ebff              CALL 0x00d18ba0
00e5a62f  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e5a637  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a63f  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a647  e854f4ebff              CALL 0x00d19aa0
00e5a64c  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e5a654  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a65c  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a664  e837dfebff              CALL 0x00d185a0
00e5a669  48898424d8030000        MOV qword ptr [RSP + 0x3d8],RAX
00e5a671  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e5a679  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a681  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a689  e8120cecff              CALL 0x00d1b2a0
00e5a68e  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00e5a696  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e5a69e  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a6a6  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a6ae  e8addfebff              CALL 0x00d18660
00e5a6b3  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e5a6bb  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e5a6c3  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e5a6cb  4829d1                  SUB RCX,RDX
00e5a6ce  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e5a6d6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e5a6de  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e5a6e6  4829f2                  SUB RDX,RSI
00e5a6e9  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00e5a6f1  488b35688a4001          MOV RSI,qword ptr [0x02263160]
00e5a6f8  488b3d698a4001          MOV RDI,qword ptr [0x02263168]
00e5a6ff  488b7628                MOV RSI,qword ptr [RSI + 0x28]
00e5a703  4889f8                  MOV RAX,RDI
00e5a706  ffd6                    CALL RSI
00e5a708  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e5a710  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e5a718  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a720  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a728  e8f3dfebff              CALL 0x00d18720
00e5a72d  f20f11842408010000      MOVSD qword ptr [RSP + 0x108],XMM0
00e5a736  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a73e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a746  e815e5ebff              CALL 0x00d18c60
00e5a74b  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e5a753  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a75b  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a763  e8b8e5ebff              CALL 0x00d18d20
00e5a768  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5a770  488b1d217c4001          MOV RBX,qword ptr [0x02262398]
00e5a777  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e5a77f  488d053a4b1300          LEA RAX,[0xf8f2c0]
00e5a786  e8b5bd5bff              CALL 0x00416540
00e5a78b  488b08                  MOV RCX,qword ptr [RAX]
00e5a78e  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e5a796  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e5a79a  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e5a79f  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a7a7  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a7af  bf0b000000              MOV EDI,0xb
00e5a7b4  488d0d3ae52900          LEA RCX,[0x10f8cf5]
00e5a7bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5a7c0  e87b0f0000              CALL 0x00e5b740
00e5a7c5  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e5a7cd  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a7d5  488d0d24e52900          LEA RCX,[0x10f8d00]
00e5a7dc  bf0b000000              MOV EDI,0xb
00e5a7e1  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a7e9  e8520f0000              CALL 0x00e5b740
00e5a7ee  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5a7f6  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a7fe  488d0ded252a00          LEA RCX,[0x10fcdf2]
00e5a805  bf0f000000              MOV EDI,0xf
00e5a80a  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a812  e8890e0000              CALL 0x00e5b6a0
00e5a817  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00e5a81f  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e5a827  488d0de3612a00          LEA RCX,[0x1100a11]
00e5a82e  bf12000000              MOV EDI,0x12
00e5a833  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a83b  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a843  e8580e0000              CALL 0x00e5b6a0
00e5a848  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e5a850  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e5a858  488d0d0bb42a00          LEA RCX,[0x1105c6a]
00e5a85f  bf16000000              MOV EDI,0x16
00e5a864  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5a86c  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5a874  e8270e0000              CALL 0x00e5b6a0
00e5a879  48898424b0030000        MOV qword ptr [RSP + 0x3b0],RAX
00e5a881  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e5a889  488b0d78b9cb00          MOV RCX,qword ptr [0x01b16208]
00e5a890  48898c24f8050000        MOV qword ptr [RSP + 0x5f8],RCX
00e5a898  488dbc2400060000        LEA RDI,[RSP + 0x600]
00e5a8a0  488d3569b9cb00          LEA RSI,[0x1b16210]
00e5a8a7  b9a6000000              MOV ECX,0xa6
00e5a8ac  f348a5                  MOVSQ.REP RDI,RSI
00e5a8af  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e5a8b7  48898c2408060000        MOV qword ptr [RSP + 0x608],RCX
00e5a8bf  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5a8c7  48898c2410060000        MOV qword ptr [RSP + 0x610],RCX
00e5a8cf  488b8c24d0040000        MOV RCX,qword ptr [RSP + 0x4d0]
00e5a8d7  48898c2418060000        MOV qword ptr [RSP + 0x618],RCX
00e5a8df  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e5a8e7  48898c2420060000        MOV qword ptr [RSP + 0x620],RCX
00e5a8ef  488b8c24c0040000        MOV RCX,qword ptr [RSP + 0x4c0]
00e5a8f7  48898c2438060000        MOV qword ptr [RSP + 0x638],RCX
00e5a8ff  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e5a907  48898c2440060000        MOV qword ptr [RSP + 0x640],RCX
00e5a90f  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5a917  31c0                    XOR EAX,EAX
00e5a919  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e5a921  e8daee5fff              CALL 0x00459800
00e5a926  4889842448060000        MOV qword ptr [RSP + 0x648],RAX
00e5a92e  48899c2450060000        MOV qword ptr [RSP + 0x650],RBX
00e5a936  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e5a93e  48898c2458060000        MOV qword ptr [RSP + 0x658],RCX
00e5a946  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e5a94e  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e5a956  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e5a95e  48898c2468060000        MOV qword ptr [RSP + 0x668],RCX
00e5a966  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e5a96e  48898c2470060000        MOV qword ptr [RSP + 0x670],RCX
00e5a976  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e5a97e  48898c2478060000        MOV qword ptr [RSP + 0x678],RCX
00e5a986  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e5a98e  48898c2480060000        MOV qword ptr [RSP + 0x680],RCX
00e5a996  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e5a99e  48898c2488060000        MOV qword ptr [RSP + 0x688],RCX
00e5a9a6  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e5a9ae  48898c2490060000        MOV qword ptr [RSP + 0x690],RCX
00e5a9b6  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e5a9be  48898c2498060000        MOV qword ptr [RSP + 0x698],RCX
00e5a9c6  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00e5a9ce  48898c24b0060000        MOV qword ptr [RSP + 0x6b0],RCX
00e5a9d6  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e5a9de  48898c24b8060000        MOV qword ptr [RSP + 0x6b8],RCX
00e5a9e6  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e5a9ee  48898c24c0060000        MOV qword ptr [RSP + 0x6c0],RCX
00e5a9f6  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e5a9fe  48898c24c8060000        MOV qword ptr [RSP + 0x6c8],RCX
00e5aa06  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e5aa0e  48898c24d0060000        MOV qword ptr [RSP + 0x6d0],RCX
00e5aa16  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e5aa1e  48898c24d8060000        MOV qword ptr [RSP + 0x6d8],RCX
00e5aa26  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e5aa2e  48898c24e0060000        MOV qword ptr [RSP + 0x6e0],RCX
00e5aa36  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e5aa3e  48898c24e8060000        MOV qword ptr [RSP + 0x6e8],RCX
00e5aa46  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00e5aa4e  48898c24f0060000        MOV qword ptr [RSP + 0x6f0],RCX
00e5aa56  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e5aa5e  48898c24f8060000        MOV qword ptr [RSP + 0x6f8],RCX
00e5aa66  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e5aa6e  48898c2400070000        MOV qword ptr [RSP + 0x700],RCX
00e5aa76  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e5aa7e  48898c2408070000        MOV qword ptr [RSP + 0x708],RCX
00e5aa86  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e5aa8e  48898c2410070000        MOV qword ptr [RSP + 0x710],RCX
00e5aa96  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e5aa9e  48898c2418070000        MOV qword ptr [RSP + 0x718],RCX
00e5aaa6  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e5aaae  48898c2420070000        MOV qword ptr [RSP + 0x720],RCX
00e5aab6  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e5aabe  48898c2428070000        MOV qword ptr [RSP + 0x728],RCX
00e5aac6  488b8c2468040000        MOV RCX,qword ptr [RSP + 0x468]
00e5aace  48898c2430070000        MOV qword ptr [RSP + 0x730],RCX
00e5aad6  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e5aade  48898c2438070000        MOV qword ptr [RSP + 0x738],RCX
00e5aae6  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e5aaee  48898c2440070000        MOV qword ptr [RSP + 0x740],RCX
00e5aaf6  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e5aafe  48898c2448070000        MOV qword ptr [RSP + 0x748],RCX
00e5ab06  488b8c2458040000        MOV RCX,qword ptr [RSP + 0x458]
00e5ab0e  48898c2450070000        MOV qword ptr [RSP + 0x750],RCX
00e5ab16  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e5ab1e  48898c2458070000        MOV qword ptr [RSP + 0x758],RCX
00e5ab26  488b8c2450040000        MOV RCX,qword ptr [RSP + 0x450]
00e5ab2e  48898c2460070000        MOV qword ptr [RSP + 0x760],RCX
00e5ab36  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e5ab3e  48898c2468070000        MOV qword ptr [RSP + 0x768],RCX
00e5ab46  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e5ab4e  48898c2470070000        MOV qword ptr [RSP + 0x770],RCX
00e5ab56  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e5ab5e  48898c2478070000        MOV qword ptr [RSP + 0x778],RCX
00e5ab66  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e5ab6e  48898c2480070000        MOV qword ptr [RSP + 0x780],RCX
00e5ab76  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e5ab7e  48898c2488070000        MOV qword ptr [RSP + 0x788],RCX
00e5ab86  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e5ab8e  48898c2490070000        MOV qword ptr [RSP + 0x790],RCX
00e5ab96  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e5ab9e  48898c2498070000        MOV qword ptr [RSP + 0x798],RCX
00e5aba6  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e5abae  48898c24a0070000        MOV qword ptr [RSP + 0x7a0],RCX
00e5abb6  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e5abbe  48898c24a8070000        MOV qword ptr [RSP + 0x7a8],RCX
00e5abc6  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e5abce  48898c24c0070000        MOV qword ptr [RSP + 0x7c0],RCX
00e5abd6  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e5abde  48898c24c8070000        MOV qword ptr [RSP + 0x7c8],RCX
00e5abe6  488b8c2428040000        MOV RCX,qword ptr [RSP + 0x428]
00e5abee  48898c24d0070000        MOV qword ptr [RSP + 0x7d0],RCX
00e5abf6  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e5abfe  48898c24d8070000        MOV qword ptr [RSP + 0x7d8],RCX
00e5ac06  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e5ac0e  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e5ac16  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e5ac1e  48898c24e8070000        MOV qword ptr [RSP + 0x7e8],RCX
00e5ac26  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e5ac2e  48898c2400080000        MOV qword ptr [RSP + 0x800],RCX
00e5ac36  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e5ac3e  48898c2408080000        MOV qword ptr [RSP + 0x808],RCX
00e5ac46  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e5ac4e  48898c2410080000        MOV qword ptr [RSP + 0x810],RCX
00e5ac56  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00e5ac5e  48898c2418080000        MOV qword ptr [RSP + 0x818],RCX
00e5ac66  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e5ac6e  48898c2420080000        MOV qword ptr [RSP + 0x820],RCX
00e5ac76  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e5ac7e  48898c2428080000        MOV qword ptr [RSP + 0x828],RCX
00e5ac86  488b8c2408040000        MOV RCX,qword ptr [RSP + 0x408]
00e5ac8e  48898c2430080000        MOV qword ptr [RSP + 0x830],RCX
00e5ac96  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5ac9e  48898c2438080000        MOV qword ptr [RSP + 0x838],RCX
00e5aca6  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00e5acae  48898c2440080000        MOV qword ptr [RSP + 0x840],RCX
00e5acb6  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5acbe  48898c2448080000        MOV qword ptr [RSP + 0x848],RCX
00e5acc6  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00e5acce  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e5acd6  488b8c2400020000        MOV RCX,qword ptr [RSP + 0x200]
00e5acde  48898c2458080000        MOV qword ptr [RSP + 0x858],RCX
00e5ace6  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e5acee  48898c2460080000        MOV qword ptr [RSP + 0x860],RCX
00e5acf6  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00e5acfe  48898c2468080000        MOV qword ptr [RSP + 0x868],RCX
00e5ad06  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e5ad0e  48898c2470080000        MOV qword ptr [RSP + 0x870],RCX
00e5ad16  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00e5ad1e  48898c2478080000        MOV qword ptr [RSP + 0x878],RCX
00e5ad26  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00e5ad2e  48898c2480080000        MOV qword ptr [RSP + 0x880],RCX
00e5ad36  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e5ad3e  48898c2488080000        MOV qword ptr [RSP + 0x888],RCX
00e5ad46  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00e5ad4e  48898c2490080000        MOV qword ptr [RSP + 0x890],RCX
00e5ad56  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00e5ad5e  48898c2498080000        MOV qword ptr [RSP + 0x898],RCX
00e5ad66  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e5ad6e  48898c24a0080000        MOV qword ptr [RSP + 0x8a0],RCX
00e5ad76  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e5ad7e  48898c24a8080000        MOV qword ptr [RSP + 0x8a8],RCX
00e5ad86  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e5ad8e  48898c24b0080000        MOV qword ptr [RSP + 0x8b0],RCX
00e5ad96  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e5ad9e  48898c24b8080000        MOV qword ptr [RSP + 0x8b8],RCX
00e5ada6  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e5adae  48898c24c0080000        MOV qword ptr [RSP + 0x8c0],RCX
00e5adb6  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e5adbe  48898c24c8080000        MOV qword ptr [RSP + 0x8c8],RCX
00e5adc6  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e5adce  48898c24d0080000        MOV qword ptr [RSP + 0x8d0],RCX
00e5add6  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e5adde  48898c24d8080000        MOV qword ptr [RSP + 0x8d8],RCX
00e5ade6  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00e5adee  48898c24e0080000        MOV qword ptr [RSP + 0x8e0],RCX
00e5adf6  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e5adfe  48898c24f0080000        MOV qword ptr [RSP + 0x8f0],RCX
00e5ae06  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e5ae0e  48898c24f8080000        MOV qword ptr [RSP + 0x8f8],RCX
00e5ae16  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5ae1e  48898c2400090000        MOV qword ptr [RSP + 0x900],RCX
00e5ae26  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e5ae2e  48898c2408090000        MOV qword ptr [RSP + 0x908],RCX
00e5ae36  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e5ae3e  48898c2418090000        MOV qword ptr [RSP + 0x918],RCX
00e5ae46  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e5ae4e  48898c2410090000        MOV qword ptr [RSP + 0x910],RCX
00e5ae56  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00e5ae5e  48898c2420090000        MOV qword ptr [RSP + 0x920],RCX
00e5ae66  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e5ae6e  48898c2428090000        MOV qword ptr [RSP + 0x928],RCX
00e5ae76  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e5ae7e  48898c2430090000        MOV qword ptr [RSP + 0x930],RCX
00e5ae86  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e5ae8e  48898c2438090000        MOV qword ptr [RSP + 0x938],RCX
00e5ae96  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e5ae9e  48898c2440090000        MOV qword ptr [RSP + 0x940],RCX
00e5aea6  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e5aeae  48898c2448090000        MOV qword ptr [RSP + 0x948],RCX
00e5aeb6  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e5aebe  48898c2450090000        MOV qword ptr [RSP + 0x950],RCX
00e5aec6  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e5aece  48898c2458090000        MOV qword ptr [RSP + 0x958],RCX
00e5aed6  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e5aede  48898c2460090000        MOV qword ptr [RSP + 0x960],RCX
00e5aee6  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e5aeee  48898c2468090000        MOV qword ptr [RSP + 0x968],RCX
00e5aef6  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e5aefe  48898c2470090000        MOV qword ptr [RSP + 0x970],RCX
00e5af06  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e5af0e  48898c2478090000        MOV qword ptr [RSP + 0x978],RCX
00e5af16  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e5af1e  48898c2480090000        MOV qword ptr [RSP + 0x980],RCX
00e5af26  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e5af2e  48898c2488090000        MOV qword ptr [RSP + 0x988],RCX
00e5af36  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e5af3e  48898c2490090000        MOV qword ptr [RSP + 0x990],RCX
00e5af46  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e5af4e  48898c2498090000        MOV qword ptr [RSP + 0x998],RCX
00e5af56  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5af5e  48898c24a0090000        MOV qword ptr [RSP + 0x9a0],RCX
00e5af66  f20f10842408010000      MOVSD XMM0,qword ptr [RSP + 0x108]
00e5af6f  f20f118424a8090000      MOVSD qword ptr [RSP + 0x9a8],XMM0
00e5af78  0fb64c244f              MOVZX ECX,byte ptr [RSP + 0x4f]
00e5af7d  888c24b1090000          MOV byte ptr [RSP + 0x9b1],CL
00e5af84  0fb64c244e              MOVZX ECX,byte ptr [RSP + 0x4e]
00e5af89  888c24b0090000          MOV byte ptr [RSP + 0x9b0],CL
00e5af90  488b8c24500b0000        MOV RCX,qword ptr [RSP + 0xb50]
00e5af98  48898c24b8090000        MOV qword ptr [RSP + 0x9b8],RCX
00e5afa0  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e5afa8  48899424c0090000        MOV qword ptr [RSP + 0x9c0],RDX
00e5afb0  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e5afb8  48899424c8090000        MOV qword ptr [RSP + 0x9c8],RDX
00e5afc0  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e5afc8  48899424d0090000        MOV qword ptr [RSP + 0x9d0],RDX
00e5afd0  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e5afd5  48899424d8090000        MOV qword ptr [RSP + 0x9d8],RDX
00e5afdd  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e5afe5  48899424e80a0000        MOV qword ptr [RSP + 0xae8],RDX
00e5afed  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e5aff5  48899424f00a0000        MOV qword ptr [RSP + 0xaf0],RDX
00e5affd  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00e5b005  48899424f80a0000        MOV qword ptr [RSP + 0xaf8],RDX
00e5b00d  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e5b015  48899424000b0000        MOV qword ptr [RSP + 0xb00],RDX
00e5b01d  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e5b025  48899424080b0000        MOV qword ptr [RSP + 0xb08],RDX
00e5b02d  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e5b035  48899424100b0000        MOV qword ptr [RSP + 0xb10],RDX
00e5b03d  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00e5b045  48899424180b0000        MOV qword ptr [RSP + 0xb18],RDX
00e5b04d  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e5b055  48899424200b0000        MOV qword ptr [RSP + 0xb20],RDX
00e5b05d  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b065  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b06d  e8eef9ebff              CALL 0x00d1aa60
00e5b072  bb0a000000              MOV EBX,0xa
00e5b077  e8e42063ff              CALL 0x0048d160
00e5b07c  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e5b084  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e5b089  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b091  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b099  e8c2d5ebff              CALL 0x00d18660
00e5b09e  bb0a000000              MOV EBX,0xa
00e5b0a3  e8b82063ff              CALL 0x0048d160
00e5b0a8  488b0d01734001          MOV RCX,qword ptr [0x022623b0]
00e5b0af  0f1005b267ca00          MOVUPS XMM0,xmmword ptr [0x01b01868]
00e5b0b6  0f118424b8050000        MOVUPS xmmword ptr [RSP + 0x5b8],XMM0
00e5b0be  0f1005b367ca00          MOVUPS XMM0,xmmword ptr [0x01b01878]
00e5b0c5  0f118424c8050000        MOVUPS xmmword ptr [RSP + 0x5c8],XMM0
00e5b0cd  0f1005b467ca00          MOVUPS XMM0,xmmword ptr [0x01b01888]
00e5b0d4  0f118424d8050000        MOVUPS xmmword ptr [RSP + 0x5d8],XMM0
00e5b0dc  0f1005b567ca00          MOVUPS XMM0,xmmword ptr [0x01b01898]
00e5b0e3  0f118424e8050000        MOVUPS xmmword ptr [RSP + 0x5e8],XMM0
00e5b0eb  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e5b0f3  48899424c0050000        MOV qword ptr [RSP + 0x5c0],RDX
00e5b0fb  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e5b100  48899424c8050000        MOV qword ptr [RSP + 0x5c8],RDX
00e5b108  48898424e0050000        MOV qword ptr [RSP + 0x5e0],RAX
00e5b110  48899c24e8050000        MOV qword ptr [RSP + 0x5e8],RBX
00e5b118  4c8b9424500b0000        MOV R10,qword ptr [RSP + 0xb50]
00e5b120  4c899424f0050000        MOV qword ptr [RSP + 0x5f0],R10
00e5b128  f20f108424b8050000      MOVSD XMM0,qword ptr [RSP + 0x5b8]
00e5b131  488bb424c0050000        MOV RSI,qword ptr [RSP + 0x5c0]
00e5b139  488bbc24d0050000        MOV RDI,qword ptr [RSP + 0x5d0]
00e5b141  4c8b8424d8050000        MOV R8,qword ptr [RSP + 0x5d8]
00e5b149  4989d9                  MOV R9,RBX
00e5b14c  4889f3                  MOV RBX,RSI
00e5b14f  4c89c6                  MOV RSI,R8
00e5b152  4989c0                  MOV R8,RAX
00e5b155  4889c8                  MOV RAX,RCX
00e5b158  4889d1                  MOV RCX,RDX
00e5b15b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5b160  e8dbe7e9ff              CALL 0x00cf9940
00e5b165  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b16d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b175  e8e6f8ebff              CALL 0x00d1aa60
00e5b17a  bb0a000000              MOV EBX,0xa
00e5b17f  90                      NOP
00e5b180  e8db1f63ff              CALL 0x0048d160
00e5b185  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e5b18d  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e5b192  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b19a  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b1a2  e8b9d4ebff              CALL 0x00d18660
00e5b1a7  bb0a000000              MOV EBX,0xa
00e5b1ac  e8af1f63ff              CALL 0x0048d160
00e5b1b1  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e5b1b9  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e5b1be  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b1c6  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b1ce  e80dd9ebff              CALL 0x00d18ae0
00e5b1d3  488b0dd6714001          MOV RCX,qword ptr [0x022623b0]
00e5b1da  440f11bc2400050000      MOVUPS xmmword ptr [RSP + 0x500],XMM15
00e5b1e3  440f11bc2408050000      MOVUPS xmmword ptr [RSP + 0x508],XMM15
00e5b1ec  440f11bc2418050000      MOVUPS xmmword ptr [RSP + 0x518],XMM15
00e5b1f5  440f11bc2428050000      MOVUPS xmmword ptr [RSP + 0x528],XMM15
00e5b1fe  4889842400050000        MOV qword ptr [RSP + 0x500],RAX
00e5b206  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e5b20e  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e5b216  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e5b21b  4889942410050000        MOV qword ptr [RSP + 0x510],RDX
00e5b223  488d3552d62a00          LEA RSI,[0x110887c]
00e5b22a  4889b42418050000        MOV qword ptr [RSP + 0x518],RSI
00e5b232  48c784242005000018000000  MOV qword ptr [RSP + 0x520],0x18
00e5b23e  4c8b8c2400030000        MOV R9,qword ptr [RSP + 0x300]
00e5b246  4c898c2428050000        MOV qword ptr [RSP + 0x528],R9
00e5b24e  4c8b542460              MOV R10,qword ptr [RSP + 0x60]
00e5b253  4c89942430050000        MOV qword ptr [RSP + 0x530],R10
00e5b25b  488b9c2400050000        MOV RBX,qword ptr [RSP + 0x500]
00e5b263  488b942408050000        MOV RDX,qword ptr [RSP + 0x508]
00e5b26b  488bbc2410050000        MOV RDI,qword ptr [RSP + 0x510]
00e5b273  4889c8                  MOV RAX,RCX
00e5b276  4889d1                  MOV RCX,RDX
00e5b279  41b818000000            MOV R8D,0x18
00e5b27f  90                      NOP
00e5b280  e8dbe9e9ff              CALL 0x00cf9c60
00e5b285  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b28d  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b295  488d0dabb62900          LEA RCX,[0x10f6947]
00e5b29c  bf09000000              MOV EDI,0x9
00e5b2a1  e8fa030000              CALL 0x00e5b6a0
00e5b2a6  4885db                  TEST RBX,RBX
00e5b2a9  0f850b010000            JNZ 0x00e5b3ba
00e5b2af  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b2b7  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b2bf  90                      NOP
00e5b2c0  e89bf7ebff              CALL 0x00d1aa60
00e5b2c5  bb0a000000              MOV EBX,0xa
00e5b2ca  e8911e63ff              CALL 0x0048d160
00e5b2cf  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e5b2d7  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e5b2dc  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b2e4  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b2ec  e86fd3ebff              CALL 0x00d18660
00e5b2f1  bb0a000000              MOV EBX,0xa
00e5b2f6  e8651e63ff              CALL 0x0048d160
00e5b2fb  488b0dae704001          MOV RCX,qword ptr [0x022623b0]
00e5b302  0f10059f65ca00          MOVUPS XMM0,xmmword ptr [0x01b018a8]
00e5b309  0f11842478050000        MOVUPS xmmword ptr [RSP + 0x578],XMM0
00e5b311  0f1005a065ca00          MOVUPS XMM0,xmmword ptr [0x01b018b8]
00e5b318  0f11842488050000        MOVUPS xmmword ptr [RSP + 0x588],XMM0
00e5b320  0f1005a165ca00          MOVUPS XMM0,xmmword ptr [0x01b018c8]
00e5b327  0f11842498050000        MOVUPS xmmword ptr [RSP + 0x598],XMM0
00e5b32f  0f1005a265ca00          MOVUPS XMM0,xmmword ptr [0x01b018d8]
00e5b336  0f118424a8050000        MOVUPS xmmword ptr [RSP + 0x5a8],XMM0
00e5b33e  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e5b346  4889942480050000        MOV qword ptr [RSP + 0x580],RDX
00e5b34e  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e5b353  4889942488050000        MOV qword ptr [RSP + 0x588],RDX
00e5b35b  48898424a0050000        MOV qword ptr [RSP + 0x5a0],RAX
00e5b363  48899c24a8050000        MOV qword ptr [RSP + 0x5a8],RBX
00e5b36b  48c78424b005000001000000  MOV qword ptr [RSP + 0x5b0],0x1
00e5b377  f20f10842478050000      MOVSD XMM0,qword ptr [RSP + 0x578]
00e5b380  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00e5b388  488bbc2490050000        MOV RDI,qword ptr [RSP + 0x590]
00e5b390  4c8b842498050000        MOV R8,qword ptr [RSP + 0x598]
00e5b398  4989d9                  MOV R9,RBX
00e5b39b  41ba01000000            MOV R10D,0x1
00e5b3a1  4889f3                  MOV RBX,RSI
00e5b3a4  4c89c6                  MOV RSI,R8
00e5b3a7  4989c0                  MOV R8,RAX
00e5b3aa  4889c8                  MOV RAX,RCX
00e5b3ad  4889d1                  MOV RCX,RDX
00e5b3b0  e88be5e9ff              CALL 0x00cf9940
00e5b3b5  e902010000              JMP 0x00e5b4bc
00e5b3ba  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b3c2  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b3ca  e891f6ebff              CALL 0x00d1aa60
00e5b3cf  bb0a000000              MOV EBX,0xa
00e5b3d4  e8871d63ff              CALL 0x0048d160
00e5b3d9  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e5b3e1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5b3e6  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b3ee  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b3f6  e865d2ebff              CALL 0x00d18660
00e5b3fb  bb0a000000              MOV EBX,0xa
00e5b400  e85b1d63ff              CALL 0x0048d160
00e5b405  488b0da46f4001          MOV RCX,qword ptr [0x022623b0]
00e5b40c  0f10059564ca00          MOVUPS XMM0,xmmword ptr [0x01b018a8]
00e5b413  0f11842438050000        MOVUPS xmmword ptr [RSP + 0x538],XMM0
00e5b41b  0f10059664ca00          MOVUPS XMM0,xmmword ptr [0x01b018b8]
00e5b422  0f11842448050000        MOVUPS xmmword ptr [RSP + 0x548],XMM0
00e5b42a  0f10059764ca00          MOVUPS XMM0,xmmword ptr [0x01b018c8]
00e5b431  0f11842458050000        MOVUPS xmmword ptr [RSP + 0x558],XMM0
00e5b439  0f10059864ca00          MOVUPS XMM0,xmmword ptr [0x01b018d8]
00e5b440  0f11842468050000        MOVUPS xmmword ptr [RSP + 0x568],XMM0
00e5b448  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e5b450  4889942440050000        MOV qword ptr [RSP + 0x540],RDX
00e5b458  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e5b45d  4889942448050000        MOV qword ptr [RSP + 0x548],RDX
00e5b465  4889842460050000        MOV qword ptr [RSP + 0x560],RAX
00e5b46d  48899c2468050000        MOV qword ptr [RSP + 0x568],RBX
00e5b475  48c784247005000000000000  MOV qword ptr [RSP + 0x570],0x0
00e5b481  f20f10842438050000      MOVSD XMM0,qword ptr [RSP + 0x538]
00e5b48a  488bb42440050000        MOV RSI,qword ptr [RSP + 0x540]
00e5b492  488bbc2450050000        MOV RDI,qword ptr [RSP + 0x550]
00e5b49a  4c8b842458050000        MOV R8,qword ptr [RSP + 0x558]
00e5b4a2  4989d9                  MOV R9,RBX
00e5b4a5  4531d2                  XOR R10D,R10D
00e5b4a8  4889f3                  MOV RBX,RSI
00e5b4ab  4c89c6                  MOV RSI,R8
00e5b4ae  4989c0                  MOV R8,RAX
00e5b4b1  4889c8                  MOV RAX,RCX
00e5b4b4  4889d1                  MOV RCX,RDX
00e5b4b7  e884e4e9ff              CALL 0x00cf9940
00e5b4bc  488d053dc32700          LEA RAX,[0x10d7800]
00e5b4c3  488d9c24f8050000        LEA RBX,[RSP + 0x5f8]
00e5b4cb  e8f0455bff              CALL 0x0040fac0
00e5b4d0  4889c3                  MOV RBX,RAX
00e5b4d3  488d0526c32700          LEA RAX,[0x10d7800]
00e5b4da  e881676cff              CALL 0x00521c60
00e5b4df  90                      NOP
00e5b4e0  4885ff                  TEST RDI,RDI
00e5b4e3  0f84ba000000            JZ 0x00e5b5a3
00e5b4e9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e5b4ed  4889f0                  MOV RAX,RSI
00e5b4f0  ffd1                    CALL RCX
00e5b4f2  48898424d0040000        MOV qword ptr [RSP + 0x4d0],RAX
00e5b4fa  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e5b502  488d05170e0f00          LEA RAX,[0xf4c320]
00e5b509  e8726e5bff              CALL 0x00412380
00e5b50e  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e5b516  488d0da3ef0d00          LEA RCX,[0xf3a4c0]
00e5b51d  488908                  MOV qword ptr [RAX],RCX
00e5b520  488d15d964c900          LEA RDX,[0x1af1a00]
00e5b527  48895008                MOV qword ptr [RAX + 0x8],RDX
00e5b52b  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e5b533  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e5b53b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5b540  e8db475bff              CALL 0x0040fd20
00e5b545  488d0d74ef0d00          LEA RCX,[0xf3a4c0]
00e5b54c  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e5b554  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5b558  833d81e0430100          CMP dword ptr [0x022995e0],0x0
00e5b55f  90                      NOP
00e5b560  7410                    JZ 0x00e5b572
00e5b562  e8598761ff              CALL 0x00473cc0
00e5b567  498903                  MOV qword ptr [R11],RAX
00e5b56a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5b56e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5b572  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5b576  488b8424400b0000        MOV RAX,qword ptr [RSP + 0xb40]
00e5b57e  488b9c24480b0000        MOV RBX,qword ptr [RSP + 0xb48]
00e5b586  4889d1                  MOV RCX,RDX
00e5b589  bf02000000              MOV EDI,0x2
00e5b58e  4889fe                  MOV RSI,RDI
00e5b591  e80a09ecff              CALL 0x00d1bea0
00e5b596  31c0                    XOR EAX,EAX
00e5b598  31db                    XOR EBX,EBX
00e5b59a  4881c4300b0000          ADD RSP,0xb30
00e5b5a1  5d                      POP RBP
00e5b5a2  c3                      RET
00e5b5a3  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e5b5ab  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e5b5b3  488d0592182a00          LEA RAX,[0x10fce4c]
00e5b5ba  bb0f000000              MOV EBX,0xf
00e5b5bf  90                      NOP
00e5b5c0  e8fb0aecff              CALL 0x00d1c0c0
00e5b5c5  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e5b5cd  488b9c2458030000        MOV RBX,qword ptr [RSP + 0x358]
00e5b5d5  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e5b5dd  31c0                    XOR EAX,EAX
00e5b5df  90                      NOP
00e5b5e0  e81be25fff              CALL 0x00459800
00e5b5e5  4889d9                  MOV RCX,RBX
00e5b5e8  31ff                    XOR EDI,EDI
00e5b5ea  31f6                    XOR ESI,ESI
00e5b5ec  4989f0                  MOV R8,RSI
00e5b5ef  4889c3                  MOV RBX,RAX
00e5b5f2  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e5b5fa  e8216bc7ff              CALL 0x00ad2120
00e5b5ff  31c0                    XOR EAX,EAX
00e5b601  488d1d88b62b00          LEA RBX,[0x1116c90]
00e5b608  b922000000              MOV ECX,0x22
00e5b60d  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00e5b615  488bb424a8000000        MOV RSI,qword ptr [RSP + 0xa8]
00e5b61d  0f1f00                  NOP dword ptr [RAX]
00e5b620  e85bde5fff              CALL 0x00459480
00e5b625  4881c4300b0000          ADD RSP,0xb30
00e5b62c  5d                      POP RBP
00e5b62d  c3                      RET
00e5b62e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5b633  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5b638  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5b63d  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e5b642  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e5b647  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e5b64c  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e5b651  4c89542440              MOV qword ptr [RSP + 0x40],R10
00e5b656  e8856761ff              CALL 0x00471de0
00e5b65b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5b660  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5b665  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5b66a  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e5b66f  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e5b674  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e5b679  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e5b67e  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e5b683  e918dcffff              JMP 0x00e592a0
