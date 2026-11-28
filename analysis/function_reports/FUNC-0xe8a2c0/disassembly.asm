// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByPrompt
// function_id: FUNC-0xe8a2c0
// entry: 0xe8a2c0  body_end(excl): 0xe8e1ce
// instructions: 3213

00e8a2c0  4c8da42430f7ffff        LEA R12,[RSP + -0x8d0]
00e8a2c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8a2cc  0f86b33e0000            JBE 0x00e8e185
00e8a2d2  55                      PUSH RBP
00e8a2d3  4889e5                  MOV RBP,RSP
00e8a2d6  4881ec48090000          SUB RSP,0x948
00e8a2dd  4088bc24200c0000        MOV byte ptr [RSP + 0xc20],DIL
00e8a2e5  48898424080c0000        MOV qword ptr [RSP + 0xc08],RAX
00e8a2ed  48898c24180c0000        MOV qword ptr [RSP + 0xc18],RCX
00e8a2f5  48899c24100c0000        MOV qword ptr [RSP + 0xc10],RBX
00e8a2fd  440f11bc24b00a0000      MOVUPS xmmword ptr [RSP + 0xab0],XMM15
00e8a306  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8a30e  488d7fd0                LEA RDI,[RDI + -0x30]
00e8a312  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8a31b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8a320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a325  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a32a  e805a05eff              CALL 0x00474334
00e8a32f  488b6d00                MOV RBP,qword ptr [RBP]
00e8a333  e8a88a58ff              CALL 0x00412de0
00e8a338  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e8a340  440f11bc2468050000      MOVUPS xmmword ptr [RSP + 0x568],XMM15
00e8a349  440f11bc2478050000      MOVUPS xmmword ptr [RSP + 0x578],XMM15
00e8a352  440f11bc2488050000      MOVUPS xmmword ptr [RSP + 0x588],XMM15
00e8a35b  440f11bc24b0080000      MOVUPS xmmword ptr [RSP + 0x8b0],XMM15
00e8a364  488dbc24b8080000        LEA RDI,[RSP + 0x8b8]
00e8a36c  488d7fd0                LEA RDI,[RDI + -0x30]
00e8a370  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8a379  0f1f8000000000          NOP dword ptr [RAX]
00e8a380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a38a  e8ea9f5eff              CALL 0x00474379
00e8a38f  488b6d00                MOV RBP,qword ptr [RBP]
00e8a393  488d8c24b0080000        LEA RCX,[RSP + 0x8b0]
00e8a39b  48898c2478050000        MOV qword ptr [RSP + 0x578],RCX
00e8a3a3  e858025dff              CALL 0x0045a600
00e8a3a8  89842474050000          MOV dword ptr [RSP + 0x574],EAX
00e8a3af  440f11bc2438050000      MOVUPS xmmword ptr [RSP + 0x538],XMM15
00e8a3b8  440f11bc2448050000      MOVUPS xmmword ptr [RSP + 0x548],XMM15
00e8a3c1  440f11bc2458050000      MOVUPS xmmword ptr [RSP + 0x558],XMM15
00e8a3ca  440f11bc2418080000      MOVUPS xmmword ptr [RSP + 0x818],XMM15
00e8a3d3  488dbc2420080000        LEA RDI,[RSP + 0x820]
00e8a3db  488d7fd0                LEA RDI,[RDI + -0x30]
00e8a3df  90                      NOP
00e8a3e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a3e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a3ea  e88a9f5eff              CALL 0x00474379
00e8a3ef  488b6d00                MOV RBP,qword ptr [RBP]
00e8a3f3  488d842418080000        LEA RAX,[RSP + 0x818]
00e8a3fb  4889842448050000        MOV qword ptr [RSP + 0x548],RAX
00e8a403  e8f8015dff              CALL 0x0045a600
00e8a408  89842444050000          MOV dword ptr [RSP + 0x544],EAX
00e8a40f  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8a418  0f84cc000000            JZ 0x00e8a4ea
00e8a41e  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8a426  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e8a42b  0f85b5000000            JNZ 0x00e8a4e6
00e8a431  4c8b02                  MOV R8,qword ptr [RDX]
00e8a434  41813873797374          CMP dword ptr [R8],0x74737973
00e8a43b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8a440  0f859c000000            JNZ 0x00e8a4e2
00e8a446  6641817804656d          CMP word ptr [R8 + 0x4],0x6d65
00e8a44d  0f858b000000            JNZ 0x00e8a4de
00e8a453  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e8a457  4d85c0                  TEST R8,R8
00e8a45a  7472                    JZ 0x00e8a4ce
00e8a45c  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e8a460  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e8a464  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8a46b  743b                    JZ 0x00e8a4a8
00e8a46d  4181f976de990d          CMP R9D,0xd99de76
00e8a474  7529                    JNZ 0x00e8a49f
00e8a476  4c8d0d63fb0900          LEA R9,[0xf29fe0]
00e8a47d  0f1f00                  NOP dword ptr [RAX]
00e8a480  4d39c8                  CMP R8,R9
00e8a483  7550                    JNZ 0x00e8a4d5
00e8a485  4c8b02                  MOV R8,qword ptr [RDX]
00e8a488  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8a48c  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8a494  31c0                    XOR EAX,EAX
00e8a496  31c9                    XOR ECX,ECX
00e8a498  31db                    XOR EBX,EBX
00e8a49a  e9f73a0000              JMP 0x00e8df96
00e8a49f  4c8d0d3afb0900          LEA R9,[0xf29fe0]
00e8a4a6  eb2d                    JMP 0x00e8a4d5
00e8a4a8  488d3511000b00          LEA RSI,[0xf3a4c0]
00e8a4af  4939f0                  CMP R8,RSI
00e8a4b2  7511                    JNZ 0x00e8a4c5
00e8a4b4  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8a4b8  488b12                  MOV RDX,qword ptr [RDX]
00e8a4bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8a4c0  e9aa3a0000              JMP 0x00e8df6f
00e8a4c5  4c8d0d14fb0900          LEA R9,[0xf29fe0]
00e8a4cc  eb07                    JMP 0x00e8a4d5
00e8a4ce  4c8d0d0bfb0900          LEA R9,[0xf29fe0]
00e8a4d5  31ff                    XOR EDI,EDI
00e8a4d7  31d2                    XOR EDX,EDX
00e8a4d9  e9913a0000              JMP 0x00e8df6f
00e8a4de  31c0                    XOR EAX,EAX
00e8a4e0  eb0a                    JMP 0x00e8a4ec
00e8a4e2  31c0                    XOR EAX,EAX
00e8a4e4  eb06                    JMP 0x00e8a4ec
00e8a4e6  31c0                    XOR EAX,EAX
00e8a4e8  eb02                    JMP 0x00e8a4ec
00e8a4ea  31c0                    XOR EAX,EAX
00e8a4ec  84c0                    TEST AL,AL
00e8a4ee  0f841d030000            JZ 0x00e8a811
00e8a4f4  488d05a5c91500          LEA RAX,[0xfe6ea0]
00e8a4fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8a500  e87b7e58ff              CALL 0x00412380
00e8a505  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e8a50d  488d054c1d1000          LEA RAX,[0xf8c260]
00e8a514  e8677e58ff              CALL 0x00412380
00e8a519  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00e8a521  e8ba8858ff              CALL 0x00412de0
00e8a526  833db3f0400100          CMP dword ptr [0x022995e0],0x0
00e8a52d  750a                    JNZ 0x00e8a539
00e8a52f  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e8a537  eb17                    JMP 0x00e8a550
00e8a539  e882975eff              CALL 0x00473cc0
00e8a53e  498903                  MOV qword ptr [R11],RAX
00e8a541  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e8a549  4c8b02                  MOV R8,qword ptr [RDX]
00e8a54c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8a550  488902                  MOV qword ptr [RDX],RAX
00e8a553  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8a55c  0f1f4000                NOP dword ptr [RAX]
00e8a560  0f86ff390000            JBE 0x00e8df65
00e8a566  4c8b842468090000        MOV R8,qword ptr [RSP + 0x968]
00e8a56e  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e8a572  4d85c9                  TEST R9,R9
00e8a575  746b                    JZ 0x00e8a5e2
00e8a577  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e8a57b  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e8a57f  90                      NOP
00e8a580  4181fab8cd7807          CMP R10D,0x778cdb8
00e8a587  7439                    JZ 0x00e8a5c2
00e8a589  4181fa76de990d          CMP R10D,0xd99de76
00e8a590  7526                    JNZ 0x00e8a5b8
00e8a592  4c8d1547fa0900          LEA R10,[0xf29fe0]
00e8a599  4d39d1                  CMP R9,R10
00e8a59c  754b                    JNZ 0x00e8a5e9
00e8a59e  4d8b08                  MOV R9,qword ptr [R8]
00e8a5a1  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e8a5a5  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00e8a5ad  31c0                    XOR EAX,EAX
00e8a5af  31c9                    XOR ECX,ECX
00e8a5b1  31db                    XOR EBX,EBX
00e8a5b3  e994370000              JMP 0x00e8dd4c
00e8a5b8  4c8d1521fa0900          LEA R10,[0xf29fe0]
00e8a5bf  90                      NOP
00e8a5c0  eb27                    JMP 0x00e8a5e9
00e8a5c2  488d35f7fe0a00          LEA RSI,[0xf3a4c0]
00e8a5c9  4939f1                  CMP R9,RSI
00e8a5cc  7509                    JNZ 0x00e8a5d7
00e8a5ce  498b7808                MOV RDI,qword ptr [R8 + 0x8]
00e8a5d2  4d8b00                  MOV R8,qword ptr [R8]
00e8a5d5  eb17                    JMP 0x00e8a5ee
00e8a5d7  4c8d1502fa0900          LEA R10,[0xf29fe0]
00e8a5de  6690                    NOP
00e8a5e0  eb07                    JMP 0x00e8a5e9
00e8a5e2  4c8d15f7f90900          LEA R10,[0xf29fe0]
00e8a5e9  31ff                    XOR EDI,EDI
00e8a5eb  4531c0                  XOR R8D,R8D
00e8a5ee  31c0                    XOR EAX,EAX
00e8a5f0  4c89c3                  MOV RBX,R8
00e8a5f3  4889f9                  MOV RCX,RDI
00e8a5f6  e8c5f35cff              CALL 0x004599c0
00e8a5fb  488d3d5e440800          LEA RDI,[0xf0ea60]
00e8a602  488bb42470040000        MOV RSI,qword ptr [RSP + 0x470]
00e8a60a  e8f10d69ff              CALL 0x0051b400
00e8a60f  4885c0                  TEST RAX,RAX
00e8a612  0f85f9010000            JNZ 0x00e8a811
00e8a618  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00e8a620  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e8a625  0f84e6010000            JZ 0x00e8a811
00e8a62b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e8a62f  4885c0                  TEST RAX,RAX
00e8a632  0f84d9010000            JZ 0x00e8a811
00e8a638  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e8a63c  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00e8a640  488d3dd9bd0900          LEA RDI,[0xf26420]
00e8a647  488bb42450040000        MOV RSI,qword ptr [RSP + 0x450]
00e8a64f  e8ac0d69ff              CALL 0x0051b400
00e8a654  4885c0                  TEST RAX,RAX
00e8a657  7553                    JNZ 0x00e8a6ac
00e8a659  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e8a661  488b1a                  MOV RBX,qword ptr [RDX]
00e8a664  488dbc2458070000        LEA RDI,[RSP + 0x758]
00e8a66c  488d7fe0                LEA RDI,[RDI + -0x20]
00e8a670  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8a679  0f1f8000000000          NOP dword ptr [RAX]
00e8a680  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a685  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a68a  e8fc9c5eff              CALL 0x0047438b
00e8a68f  488b6d00                MOV RBP,qword ptr [RBP]
00e8a693  488d05c61b1000          LEA RAX,[0xf8c260]
00e8a69a  488d8c2458070000        LEA RCX,[RSP + 0x758]
00e8a6a2  e8199b58ff              CALL 0x004141c0
00e8a6a7  e909360000              JMP 0x00e8dcb5
00e8a6ac  48899c2400040000        MOV qword ptr [RSP + 0x400],RBX
00e8a6b4  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e8a6bc  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8a6c0  4889d8                  MOV RAX,RBX
00e8a6c3  ffd1                    CALL RCX
00e8a6c5  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e8a6cd  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e8a6d5  488d05a44d0c00          LEA RAX,[0xf4f480]
00e8a6dc  0f1f4000                NOP dword ptr [RAX]
00e8a6e0  e89b7c58ff              CALL 0x00412380
00e8a6e5  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00e8a6ed  488d0dccfd0a00          LEA RCX,[0xf3a4c0]
00e8a6f4  488908                  MOV qword ptr [RAX],RCX
00e8a6f7  488d153274c600          LEA RDX,[0x1af1b30]
00e8a6fe  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8a702  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00e8a70a  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e8a712  e8095658ff              CALL 0x0040fd20
00e8a717  488d0da2fd0a00          LEA RCX,[0xf3a4c0]
00e8a71e  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00e8a726  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8a72a  833dafee400100          CMP dword ptr [0x022995e0],0x0
00e8a731  7410                    JZ 0x00e8a743
00e8a733  e888955eff              CALL 0x00473cc0
00e8a738  498903                  MOV qword ptr [R11],RAX
00e8a73b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e8a73f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8a743  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8a747  488bb42470040000        MOV RSI,qword ptr [RSP + 0x470]
00e8a74f  488b5e10                MOV RBX,qword ptr [RSI + 0x10]
00e8a753  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00e8a757  31c0                    XOR EAX,EAX
00e8a759  e8a2f05cff              CALL 0x00459800
00e8a75e  6690                    NOP
00e8a760  e8bb5558ff              CALL 0x0040fd20
00e8a765  488d1554fd0a00          LEA RDX,[0xf3a4c0]
00e8a76c  488b8c2438040000        MOV RCX,qword ptr [RSP + 0x438]
00e8a774  48895120                MOV qword ptr [RCX + 0x20],RDX
00e8a778  833d61ee400100          CMP dword ptr [0x022995e0],0x0
00e8a77f  90                      NOP
00e8a780  7410                    JZ 0x00e8a792
00e8a782  e839955eff              CALL 0x00473cc0
00e8a787  498903                  MOV qword ptr [R11],RAX
00e8a78a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e8a78e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8a792  48894128                MOV qword ptr [RCX + 0x28],RAX
00e8a796  488b8424100c0000        MOV RAX,qword ptr [RSP + 0xc10]
00e8a79e  488b9c24180c0000        MOV RBX,qword ptr [RSP + 0xc18]
00e8a7a6  bf03000000              MOV EDI,0x3
00e8a7ab  4889fe                  MOV RSI,RDI
00e8a7ae  e8ed16e9ff              CALL 0x00d1bea0
00e8a7b3  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8a7bb  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8a7c3  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8a7cb  488db42460090000        LEA RSI,[RSP + 0x960]
00e8a7d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8a7dc  0f1f4000                NOP dword ptr [RAX]
00e8a7e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8a7e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8a7ea  e82b9e5eff              CALL 0x0047461a
00e8a7ef  488b6d00                MOV RBP,qword ptr [RBP]
00e8a7f3  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e8a7fb  488b9c2400040000        MOV RBX,qword ptr [RSP + 0x400]
00e8a803  b990270000              MOV ECX,0x2790
00e8a808  4881c448090000          ADD RSP,0x948
00e8a80f  5d                      POP RBP
00e8a810  c3                      RET
00e8a811  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e8a819  0f1f8000000000          NOP dword ptr [RAX]
00e8a820  4885d2                  TEST RDX,RDX
00e8a823  0f84be000000            JZ 0x00e8a8e7
00e8a829  4c8b842468090000        MOV R8,qword ptr [RSP + 0x968]
00e8a831  486bd270                IMUL RDX,RDX,0x70
00e8a835  4e8b4c0298              MOV R9,qword ptr [RDX + R8*0x1 + -0x68]
00e8a83a  4e8b540290              MOV R10,qword ptr [RDX + R8*0x1 + -0x70]
00e8a83f  90                      NOP
00e8a840  4983f904                CMP R9,0x4
00e8a844  0f8599000000            JNZ 0x00e8a8e3
00e8a84a  41813a75736572          CMP dword ptr [R10],0x72657375
00e8a851  0f8588000000            JNZ 0x00e8a8df
00e8a857  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e8a85c  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e8a861  4d85c9                  TEST R9,R9
00e8a864  7469                    JZ 0x00e8a8cf
00e8a866  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e8a86a  4181f8b8cd7807          CMP R8D,0x778cdb8
00e8a871  743b                    JZ 0x00e8a8ae
00e8a873  4181f876de990d          CMP R8D,0xd99de76
00e8a87a  7529                    JNZ 0x00e8a8a5
00e8a87c  4c8d055df70900          LEA R8,[0xf29fe0]
00e8a883  4d39c1                  CMP R9,R8
00e8a886  754e                    JNZ 0x00e8a8d6
00e8a888  4c8b0a                  MOV R9,qword ptr [RDX]
00e8a88b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8a88f  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8a897  31c0                    XOR EAX,EAX
00e8a899  31c9                    XOR ECX,ECX
00e8a89b  31db                    XOR EBX,EBX
00e8a89d  0f1f00                  NOP dword ptr [RAX]
00e8a8a0  e911320000              JMP 0x00e8dab6
00e8a8a5  4c8d0534f70900          LEA R8,[0xf29fe0]
00e8a8ac  eb28                    JMP 0x00e8a8d6
00e8a8ae  488d350bfc0a00          LEA RSI,[0xf3a4c0]
00e8a8b5  4939f1                  CMP R9,RSI
00e8a8b8  750c                    JNZ 0x00e8a8c6
00e8a8ba  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8a8be  488b12                  MOV RDX,qword ptr [RDX]
00e8a8c1  e9ca310000              JMP 0x00e8da90
00e8a8c6  4c8d0513f70900          LEA R8,[0xf29fe0]
00e8a8cd  eb07                    JMP 0x00e8a8d6
00e8a8cf  4c8d050af70900          LEA R8,[0xf29fe0]
00e8a8d6  31ff                    XOR EDI,EDI
00e8a8d8  31d2                    XOR EDX,EDX
00e8a8da  e9b1310000              JMP 0x00e8da90
00e8a8df  31c0                    XOR EAX,EAX
00e8a8e1  eb06                    JMP 0x00e8a8e9
00e8a8e3  31c0                    XOR EAX,EAX
00e8a8e5  eb02                    JMP 0x00e8a8e9
00e8a8e7  31c0                    XOR EAX,EAX
00e8a8e9  84c0                    TEST AL,AL
00e8a8eb  0f8420030000            JZ 0x00e8ac11
00e8a8f1  488d05a8c51500          LEA RAX,[0xfe6ea0]
00e8a8f8  e8837a58ff              CALL 0x00412380
00e8a8fd  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e8a905  488d0554191000          LEA RAX,[0xf8c260]
00e8a90c  e86f7a58ff              CALL 0x00412380
00e8a911  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e8a919  e8c28458ff              CALL 0x00412de0
00e8a91e  833dbbec400100          CMP dword ptr [0x022995e0],0x0
00e8a925  750a                    JNZ 0x00e8a931
00e8a927  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e8a92f  eb17                    JMP 0x00e8a948
00e8a931  e88a935eff              CALL 0x00473cc0
00e8a936  498903                  MOV qword ptr [R11],RAX
00e8a939  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e8a941  4c8b02                  MOV R8,qword ptr [RDX]
00e8a944  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8a948  488902                  MOV qword ptr [RDX],RAX
00e8a94b  488b842470090000        MOV RAX,qword ptr [RSP + 0x970]
00e8a953  4c8d40ff                LEA R8,[RAX + -0x1]
00e8a957  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8a960  4c39c0                  CMP RAX,R8
00e8a963  0f861c310000            JBE 0x00e8da85
00e8a969  4c8b842468090000        MOV R8,qword ptr [RSP + 0x968]
00e8a971  4c6bc870                IMUL R9,RAX,0x70
00e8a975  4f8b5401a0              MOV R10,qword ptr [R9 + R8*0x1 + -0x60]
00e8a97a  4f8b4401a8              MOV R8,qword ptr [R9 + R8*0x1 + -0x58]
00e8a97f  90                      NOP
00e8a980  4d85d2                  TEST R10,R10
00e8a983  7467                    JZ 0x00e8a9ec
00e8a985  458b4a10                MOV R9D,dword ptr [R10 + 0x10]
00e8a989  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8a990  743c                    JZ 0x00e8a9ce
00e8a992  4181f976de990d          CMP R9D,0xd99de76
00e8a999  752a                    JNZ 0x00e8a9c5
00e8a99b  4c8d0d3ef60900          LEA R9,[0xf29fe0]
00e8a9a2  4d39ca                  CMP R10,R9
00e8a9a5  754c                    JNZ 0x00e8a9f3
00e8a9a7  4d8b10                  MOV R10,qword ptr [R8]
00e8a9aa  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e8a9ae  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00e8a9b6  31c0                    XOR EAX,EAX
00e8a9b8  31c9                    XOR ECX,ECX
00e8a9ba  31db                    XOR EBX,EBX
00e8a9bc  0f1f4000                NOP dword ptr [RAX]
00e8a9c0  e9b02e0000              JMP 0x00e8d875
00e8a9c5  4c8d0d14f60900          LEA R9,[0xf29fe0]
00e8a9cc  eb25                    JMP 0x00e8a9f3
00e8a9ce  488d35ebfa0a00          LEA RSI,[0xf3a4c0]
00e8a9d5  4939f2                  CMP R10,RSI
00e8a9d8  7509                    JNZ 0x00e8a9e3
00e8a9da  498b7808                MOV RDI,qword ptr [R8 + 0x8]
00e8a9de  4d8b00                  MOV R8,qword ptr [R8]
00e8a9e1  eb15                    JMP 0x00e8a9f8
00e8a9e3  4c8d0df6f50900          LEA R9,[0xf29fe0]
00e8a9ea  eb07                    JMP 0x00e8a9f3
00e8a9ec  4c8d0dedf50900          LEA R9,[0xf29fe0]
00e8a9f3  31ff                    XOR EDI,EDI
00e8a9f5  4531c0                  XOR R8D,R8D
00e8a9f8  31c0                    XOR EAX,EAX
00e8a9fa  4c89c3                  MOV RBX,R8
00e8a9fd  4889f9                  MOV RCX,RDI
00e8aa00  e8bbef5cff              CALL 0x004599c0
00e8aa05  488d3d54400800          LEA RDI,[0xf0ea60]
00e8aa0c  488bb42468040000        MOV RSI,qword ptr [RSP + 0x468]
00e8aa14  e8e70969ff              CALL 0x0051b400
00e8aa19  0f1f8000000000          NOP dword ptr [RAX]
00e8aa20  4885c0                  TEST RAX,RAX
00e8aa23  0f85e8010000            JNZ 0x00e8ac11
00e8aa29  488b942468040000        MOV RDX,qword ptr [RSP + 0x468]
00e8aa31  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e8aa36  0f84d5010000            JZ 0x00e8ac11
00e8aa3c  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e8aa40  4885c0                  TEST RAX,RAX
00e8aa43  0f84c8010000            JZ 0x00e8ac11
00e8aa49  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e8aa4d  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00e8aa51  488d3dc8b90900          LEA RDI,[0xf26420]
00e8aa58  488bb42448040000        MOV RSI,qword ptr [RSP + 0x448]
00e8aa60  e89b0969ff              CALL 0x0051b400
00e8aa65  4885c0                  TEST RAX,RAX
00e8aa68  7543                    JNZ 0x00e8aaad
00e8aa6a  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e8aa72  488b1a                  MOV RBX,qword ptr [RDX]
00e8aa75  488dbc2458070000        LEA RDI,[RSP + 0x758]
00e8aa7d  488d7fe0                LEA RDI,[RDI + -0x20]
00e8aa81  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8aa86  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8aa8b  e8fb985eff              CALL 0x0047438b
00e8aa90  488b6d00                MOV RBP,qword ptr [RBP]
00e8aa94  488d05c5171000          LEA RAX,[0xf8c260]
00e8aa9b  488d8c2458070000        LEA RCX,[RSP + 0x758]
00e8aaa3  e8189758ff              CALL 0x004141c0
00e8aaa8  e93b2d0000              JMP 0x00e8d7e8
00e8aaad  48899c24f8030000        MOV qword ptr [RSP + 0x3f8],RBX
00e8aab5  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e8aabd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8aac1  4889d8                  MOV RAX,RBX
00e8aac4  ffd1                    CALL RCX
00e8aac6  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00e8aace  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e8aad6  488d05a3490c00          LEA RAX,[0xf4f480]
00e8aadd  0f1f00                  NOP dword ptr [RAX]
00e8aae0  e89b7858ff              CALL 0x00412380
00e8aae5  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00e8aaed  488d0dccf90a00          LEA RCX,[0xf3a4c0]
00e8aaf4  488908                  MOV qword ptr [RAX],RCX
00e8aaf7  488d153270c600          LEA RDX,[0x1af1b30]
00e8aafe  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8ab02  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00e8ab0a  488b842440040000        MOV RAX,qword ptr [RSP + 0x440]
00e8ab12  e8095258ff              CALL 0x0040fd20
00e8ab17  488d0da2f90a00          LEA RCX,[0xf3a4c0]
00e8ab1e  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00e8ab26  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8ab2a  833dafea400100          CMP dword ptr [0x022995e0],0x0
00e8ab31  7410                    JZ 0x00e8ab43
00e8ab33  e888915eff              CALL 0x00473cc0
00e8ab38  498903                  MOV qword ptr [R11],RAX
00e8ab3b  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00e8ab3f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e8ab43  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8ab47  488bb42468040000        MOV RSI,qword ptr [RSP + 0x468]
00e8ab4f  488b5e10                MOV RBX,qword ptr [RSI + 0x10]
00e8ab53  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00e8ab57  31c0                    XOR EAX,EAX
00e8ab59  e8a2ec5cff              CALL 0x00459800
00e8ab5e  6690                    NOP
00e8ab60  e8bb5158ff              CALL 0x0040fd20
00e8ab65  488d1554f90a00          LEA RDX,[0xf3a4c0]
00e8ab6c  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e8ab74  48895120                MOV qword ptr [RCX + 0x20],RDX
00e8ab78  833d61ea400100          CMP dword ptr [0x022995e0],0x0
00e8ab7f  90                      NOP
00e8ab80  7410                    JZ 0x00e8ab92
00e8ab82  e839915eff              CALL 0x00473cc0
00e8ab87  498903                  MOV qword ptr [R11],RAX
00e8ab8a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00e8ab8e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8ab92  48894128                MOV qword ptr [RCX + 0x28],RAX
00e8ab96  488b8424100c0000        MOV RAX,qword ptr [RSP + 0xc10]
00e8ab9e  488b9c24180c0000        MOV RBX,qword ptr [RSP + 0xc18]
00e8aba6  bf03000000              MOV EDI,0x3
00e8abab  4889fe                  MOV RSI,RDI
00e8abae  e8ed12e9ff              CALL 0x00d1bea0
00e8abb3  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8abbb  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8abc3  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8abcb  488db42460090000        LEA RSI,[RSP + 0x960]
00e8abd3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8abdc  0f1f4000                NOP dword ptr [RAX]
00e8abe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8abe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8abea  e82b9a5eff              CALL 0x0047461a
00e8abef  488b6d00                MOV RBP,qword ptr [RBP]
00e8abf3  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e8abfb  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e8ac03  b990270000              MOV ECX,0x2790
00e8ac08  4881c448090000          ADD RSP,0x948
00e8ac0f  5d                      POP RBP
00e8ac10  c3                      RET
00e8ac11  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e8ac19  0f1f8000000000          NOP dword ptr [RAX]
00e8ac20  4885d2                  TEST RDX,RDX
00e8ac23  0f8488010000            JZ 0x00e8adb1
00e8ac29  4c8b842468090000        MOV R8,qword ptr [RSP + 0x968]
00e8ac31  4983780806              CMP qword ptr [R8 + 0x8],0x6
00e8ac36  0f85ad000000            JNZ 0x00e8ace9
00e8ac3c  4d8b08                  MOV R9,qword ptr [R8]
00e8ac3f  41813973797374          CMP dword ptr [R9],0x74737973
00e8ac46  0f8598000000            JNZ 0x00e8ace4
00e8ac4c  6641817904656d          CMP word ptr [R9 + 0x4],0x6d65
00e8ac53  0f8586000000            JNZ 0x00e8acdf
00e8ac59  498b5010                MOV RDX,qword ptr [R8 + 0x10]
00e8ac5d  0f1f00                  NOP dword ptr [RAX]
00e8ac60  4885d2                  TEST RDX,RDX
00e8ac63  746a                    JZ 0x00e8accf
00e8ac65  448b4a10                MOV R9D,dword ptr [RDX + 0x10]
00e8ac69  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e8ac6d  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8ac74  7438                    JZ 0x00e8acae
00e8ac76  4181f976de990d          CMP R9D,0xd99de76
00e8ac7d  7526                    JNZ 0x00e8aca5
00e8ac7f  4c8d0d5af30900          LEA R9,[0xf29fe0]
00e8ac86  4c39ca                  CMP RDX,R9
00e8ac89  754b                    JNZ 0x00e8acd6
00e8ac8b  498b10                  MOV RDX,qword ptr [R8]
00e8ac8e  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e8ac92  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00e8ac9a  31c0                    XOR EAX,EAX
00e8ac9c  31c9                    XOR ECX,ECX
00e8ac9e  31db                    XOR EBX,EBX
00e8aca0  e940290000              JMP 0x00e8d5e5
00e8aca5  4c8d0d34f30900          LEA R9,[0xf29fe0]
00e8acac  eb28                    JMP 0x00e8acd6
00e8acae  488d350bf80a00          LEA RSI,[0xf3a4c0]
00e8acb5  4839f2                  CMP RDX,RSI
00e8acb8  750c                    JNZ 0x00e8acc6
00e8acba  498b5008                MOV RDX,qword ptr [R8 + 0x8]
00e8acbe  498b38                  MOV RDI,qword ptr [R8]
00e8acc1  e9df280000              JMP 0x00e8d5a5
00e8acc6  4c8d0d13f30900          LEA R9,[0xf29fe0]
00e8accd  eb07                    JMP 0x00e8acd6
00e8accf  4c8d0d0af30900          LEA R9,[0xf29fe0]
00e8acd6  31d2                    XOR EDX,EDX
00e8acd8  31ff                    XOR EDI,EDI
00e8acda  e9c6280000              JMP 0x00e8d5a5
00e8acdf  4885d2                  TEST RDX,RDX
00e8ace2  eb08                    JMP 0x00e8acec
00e8ace4  4885d2                  TEST RDX,RDX
00e8ace7  eb03                    JMP 0x00e8acec
00e8ace9  4885d2                  TEST RDX,RDX
00e8acec  0f84b9000000            JZ 0x00e8adab
00e8acf2  486bd270                IMUL RDX,RDX,0x70
00e8acf6  4e8b4c0298              MOV R9,qword ptr [RDX + R8*0x1 + -0x68]
00e8acfb  4e8b540290              MOV R10,qword ptr [RDX + R8*0x1 + -0x70]
00e8ad00  4983f904                CMP R9,0x4
00e8ad04  0f859b000000            JNZ 0x00e8ada5
00e8ad0a  41813a75736572          CMP dword ptr [R10],0x72657375
00e8ad11  0f8588000000            JNZ 0x00e8ad9f
00e8ad17  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e8ad1c  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e8ad21  4d85c9                  TEST R9,R9
00e8ad24  7469                    JZ 0x00e8ad8f
00e8ad26  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e8ad2a  4181f8b8cd7807          CMP R8D,0x778cdb8
00e8ad31  743b                    JZ 0x00e8ad6e
00e8ad33  4181f876de990d          CMP R8D,0xd99de76
00e8ad3a  7529                    JNZ 0x00e8ad65
00e8ad3c  4c8d059df20900          LEA R8,[0xf29fe0]
00e8ad43  4d39c1                  CMP R9,R8
00e8ad46  754e                    JNZ 0x00e8ad96
00e8ad48  4c8b0a                  MOV R9,qword ptr [RDX]
00e8ad4b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8ad4f  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8ad57  31c0                    XOR EAX,EAX
00e8ad59  31c9                    XOR ECX,ECX
00e8ad5b  31db                    XOR EBX,EBX
00e8ad5d  0f1f00                  NOP dword ptr [RAX]
00e8ad60  e950260000              JMP 0x00e8d3b5
00e8ad65  4c8d0574f20900          LEA R8,[0xf29fe0]
00e8ad6c  eb28                    JMP 0x00e8ad96
00e8ad6e  488d354bf70a00          LEA RSI,[0xf3a4c0]
00e8ad75  4939f1                  CMP R9,RSI
00e8ad78  750c                    JNZ 0x00e8ad86
00e8ad7a  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8ad7e  488b12                  MOV RDX,qword ptr [RDX]
00e8ad81  e9ed250000              JMP 0x00e8d373
00e8ad86  4c8d0553f20900          LEA R8,[0xf29fe0]
00e8ad8d  eb07                    JMP 0x00e8ad96
00e8ad8f  4c8d054af20900          LEA R8,[0xf29fe0]
00e8ad96  31ff                    XOR EDI,EDI
00e8ad98  31d2                    XOR EDX,EDX
00e8ad9a  e9d4250000              JMP 0x00e8d373
00e8ad9f  31c0                    XOR EAX,EAX
00e8ada1  31c9                    XOR ECX,ECX
00e8ada3  eb10                    JMP 0x00e8adb5
00e8ada5  31c0                    XOR EAX,EAX
00e8ada7  31c9                    XOR ECX,ECX
00e8ada9  eb0a                    JMP 0x00e8adb5
00e8adab  31c0                    XOR EAX,EAX
00e8adad  31c9                    XOR ECX,ECX
00e8adaf  eb04                    JMP 0x00e8adb5
00e8adb1  31c0                    XOR EAX,EAX
00e8adb3  31c9                    XOR ECX,ECX
00e8adb5  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e8adbd  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e8adc5  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8adce  0f84cb000000            JZ 0x00e8ae9f
00e8add4  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8addc  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e8ade1  0f85b4000000            JNZ 0x00e8ae9b
00e8ade7  4c8b02                  MOV R8,qword ptr [RDX]
00e8adea  41813873797374          CMP dword ptr [R8],0x74737973
00e8adf1  0f85a0000000            JNZ 0x00e8ae97
00e8adf7  6641817804656d          CMP word ptr [R8 + 0x4],0x6d65
00e8adfe  6690                    NOP
00e8ae00  0f858d000000            JNZ 0x00e8ae93
00e8ae06  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e8ae0a  4d85c0                  TEST R8,R8
00e8ae0d  7474                    JZ 0x00e8ae83
00e8ae0f  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e8ae13  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e8ae17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8ae20  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8ae27  7439                    JZ 0x00e8ae62
00e8ae29  4181f976de990d          CMP R9D,0xd99de76
00e8ae30  7526                    JNZ 0x00e8ae58
00e8ae32  4c8d0da7f10900          LEA R9,[0xf29fe0]
00e8ae39  4d39c8                  CMP R8,R9
00e8ae3c  754c                    JNZ 0x00e8ae8a
00e8ae3e  4c8b02                  MOV R8,qword ptr [RDX]
00e8ae41  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8ae45  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8ae4d  31db                    XOR EBX,EBX
00e8ae4f  31f6                    XOR ESI,ESI
00e8ae51  31ff                    XOR EDI,EDI
00e8ae53  e9f4220000              JMP 0x00e8d14c
00e8ae58  4c8d0d81f10900          LEA R9,[0xf29fe0]
00e8ae5f  90                      NOP
00e8ae60  eb28                    JMP 0x00e8ae8a
00e8ae62  488d3557f60a00          LEA RSI,[0xf3a4c0]
00e8ae69  4939f0                  CMP R8,RSI
00e8ae6c  750c                    JNZ 0x00e8ae7a
00e8ae6e  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8ae72  488b12                  MOV RDX,qword ptr [RDX]
00e8ae75  e99b220000              JMP 0x00e8d115
00e8ae7a  4c8d0d5ff10900          LEA R9,[0xf29fe0]
00e8ae81  eb07                    JMP 0x00e8ae8a
00e8ae83  4c8d0d56f10900          LEA R9,[0xf29fe0]
00e8ae8a  31ff                    XOR EDI,EDI
00e8ae8c  31d2                    XOR EDX,EDX
00e8ae8e  e982220000              JMP 0x00e8d115
00e8ae93  31d2                    XOR EDX,EDX
00e8ae95  eb0a                    JMP 0x00e8aea1
00e8ae97  31d2                    XOR EDX,EDX
00e8ae99  eb06                    JMP 0x00e8aea1
00e8ae9b  31d2                    XOR EDX,EDX
00e8ae9d  eb02                    JMP 0x00e8aea1
00e8ae9f  31d2                    XOR EDX,EDX
00e8aea1  84d2                    TEST DL,DL
00e8aea3  7509                    JNZ 0x00e8aeae
00e8aea5  31d2                    XOR EDX,EDX
00e8aea7  31db                    XOR EBX,EBX
00e8aea9  e9dc060000              JMP 0x00e8b58a
00e8aeae  488d05ebbf1500          LEA RAX,[0xfe6ea0]
00e8aeb5  e8c67458ff              CALL 0x00412380
00e8aeba  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8aec3  0f8642220000            JBE 0x00e8d10b
00e8aec9  4889842460040000        MOV qword ptr [RSP + 0x460],RAX
00e8aed1  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8aed9  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e8aedd  0f1f00                  NOP dword ptr [RAX]
00e8aee0  4d85c0                  TEST R8,R8
00e8aee3  7467                    JZ 0x00e8af4c
00e8aee5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e8aee9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e8aeed  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8aef4  7438                    JZ 0x00e8af2e
00e8aef6  4181f976de990d          CMP R9D,0xd99de76
00e8aefd  7526                    JNZ 0x00e8af25
00e8aeff  4c8d0ddaf00900          LEA R9,[0xf29fe0]
00e8af06  4d39c8                  CMP R8,R9
00e8af09  7548                    JNZ 0x00e8af53
00e8af0b  4c8b02                  MOV R8,qword ptr [RDX]
00e8af0e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8af12  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8af1a  31c9                    XOR ECX,ECX
00e8af1c  31db                    XOR EBX,EBX
00e8af1e  31f6                    XOR ESI,ESI
00e8af20  e9db1f0000              JMP 0x00e8cf00
00e8af25  4c8d0db4f00900          LEA R9,[0xf29fe0]
00e8af2c  eb25                    JMP 0x00e8af53
00e8af2e  488d358bf50a00          LEA RSI,[0xf3a4c0]
00e8af35  4939f0                  CMP R8,RSI
00e8af38  7509                    JNZ 0x00e8af43
00e8af3a  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8af3e  488b12                  MOV RDX,qword ptr [RDX]
00e8af41  eb14                    JMP 0x00e8af57
00e8af43  4c8d0d96f00900          LEA R9,[0xf29fe0]
00e8af4a  eb07                    JMP 0x00e8af53
00e8af4c  4c8d0d8df00900          LEA R9,[0xf29fe0]
00e8af53  31ff                    XOR EDI,EDI
00e8af55  31d2                    XOR EDX,EDX
00e8af57  31c0                    XOR EAX,EAX
00e8af59  4889d3                  MOV RBX,RDX
00e8af5c  4889f9                  MOV RCX,RDI
00e8af5f  90                      NOP
00e8af60  e85bea5cff              CALL 0x004599c0
00e8af65  488d3df43a0800          LEA RDI,[0xf0ea60]
00e8af6c  488bb42460040000        MOV RSI,qword ptr [RSP + 0x460]
00e8af74  e8870469ff              CALL 0x0051b400
00e8af79  4885c0                  TEST RAX,RAX
00e8af7c  7409                    JZ 0x00e8af87
00e8af7e  31c0                    XOR EAX,EAX
00e8af80  31c9                    XOR ECX,ECX
00e8af82  e9ed050000              JMP 0x00e8b574
00e8af87  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00e8af8f  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e8af93  4885db                  TEST RBX,RBX
00e8af96  0f84d4050000            JZ 0x00e8b570
00e8af9c  48837a1000              CMP qword ptr [RDX + 0x10],0x0
00e8afa1  7509                    JNZ 0x00e8afac
00e8afa3  31c0                    XOR EAX,EAX
00e8afa5  31c9                    XOR ECX,ECX
00e8afa7  e9c8050000              JMP 0x00e8b574
00e8afac  440fb68424200c0000      MOVZX R8D,byte ptr [RSP + 0xc20]
00e8afb5  4584c0                  TEST R8B,R8B
00e8afb8  0f858d000000            JNZ 0x00e8b04b
00e8afbe  488b02                  MOV RAX,qword ptr [RDX]
00e8afc1  e85a4d58ff              CALL 0x0040fd20
00e8afc6  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8afce  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8afd5  488d1dfc312700          LEA RBX,[0x10fe1d8]
00e8afdc  488d3dddf40a00          LEA RDI,[0xf3a4c0]
00e8afe3  4889c6                  MOV RSI,RAX
00e8afe6  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8afee  b910000000              MOV ECX,0x10
00e8aff3  ffd2                    CALL RDX
00e8aff5  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e8affd  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00e8b001  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e8b005  31c0                    XOR EAX,EAX
00e8b007  4889d1                  MOV RCX,RDX
00e8b00a  e8f1e75cff              CALL 0x00459800
00e8b00f  e80c4d58ff              CALL 0x0040fd20
00e8b014  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8b01c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8b023  488d1dbfc22700          LEA RBX,[0x11072e9]
00e8b02a  488d3d8ff40a00          LEA RDI,[0xf3a4c0]
00e8b031  4889c6                  MOV RSI,RAX
00e8b034  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8b03c  b917000000              MOV ECX,0x17
00e8b041  ffd2                    CALL RDX
00e8b043  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00e8b04b  488dbc2408070000        LEA RDI,[RSP + 0x708]
00e8b053  488d7fd0                LEA RDI,[RDI + -0x30]
00e8b057  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8b060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b06a  e821935eff              CALL 0x00474390
00e8b06f  488b6d00                MOV RBP,qword ptr [RBP]
00e8b073  440f11bc2498050000      MOVUPS xmmword ptr [RSP + 0x598],XMM15
00e8b07c  440f11bc24a8050000      MOVUPS xmmword ptr [RSP + 0x5a8],XMM15
00e8b085  440f11bc24b8050000      MOVUPS xmmword ptr [RSP + 0x5b8],XMM15
00e8b08e  4c8b8424080c0000        MOV R8,qword ptr [RSP + 0xc08]
00e8b096  4d8b4858                MOV R9,qword ptr [R8 + 0x58]
00e8b09a  498b4060                MOV RAX,qword ptr [R8 + 0x60]
00e8b09e  4d8b4930                MOV R9,qword ptr [R9 + 0x30]
00e8b0a2  488b3a                  MOV RDI,qword ptr [RDX]
00e8b0a5  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8b0a9  488b9c24100c0000        MOV RBX,qword ptr [RSP + 0xc10]
00e8b0b1  488b8c24180c0000        MOV RCX,qword ptr [RSP + 0xc18]
00e8b0b9  41ffd1                  CALL R9
00e8b0bc  4889bc2480030000        MOV qword ptr [RSP + 0x380],RDI
00e8b0c4  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00e8b0cc  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e8b0d4  4c8ba424d0000000        MOV R12,qword ptr [RSP + 0xd0]
00e8b0dc  4c8bac24b8000000        MOV R13,qword ptr [RSP + 0xb8]
00e8b0e4  4c89ac2420030000        MOV qword ptr [RSP + 0x320],R13
00e8b0ec  4c8bbc24c0000000        MOV R15,qword ptr [RSP + 0xc0]
00e8b0f4  4c8bac24c8000000        MOV R13,qword ptr [RSP + 0xc8]
00e8b0fc  488dbc2408070000        LEA RDI,[RSP + 0x708]
00e8b104  4889e6                  MOV RSI,RSP
00e8b107  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b10c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b111  e8e4955eff              CALL 0x004746fa
00e8b116  488b6d00                MOV RBP,qword ptr [RBP]
00e8b11a  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00e8b11f  0f11842498050000        MOVUPS xmmword ptr [RSP + 0x598],XMM0
00e8b127  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00e8b12c  0f118424a8050000        MOVUPS xmmword ptr [RSP + 0x5a8],XMM0
00e8b134  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e8b139  0f118424b8050000        MOVUPS xmmword ptr [RSP + 0x5b8],XMM0
00e8b141  488dbc24b8060000        LEA RDI,[RSP + 0x6b8]
00e8b149  488db42408070000        LEA RSI,[RSP + 0x708]
00e8b151  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8b15a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8b160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b165  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b16a  e88b955eff              CALL 0x004746fa
00e8b16f  488b6d00                MOV RBP,qword ptr [RBP]
00e8b173  0f10842498050000        MOVUPS XMM0,xmmword ptr [RSP + 0x598]
00e8b17b  0f11842408050000        MOVUPS xmmword ptr [RSP + 0x508],XMM0
00e8b183  0f108424a8050000        MOVUPS XMM0,xmmword ptr [RSP + 0x5a8]
00e8b18b  0f11842418050000        MOVUPS xmmword ptr [RSP + 0x518],XMM0
00e8b193  0f108424b8050000        MOVUPS XMM0,xmmword ptr [RSP + 0x5b8]
00e8b19b  0f11842428050000        MOVUPS xmmword ptr [RSP + 0x528],XMM0
00e8b1a3  488dbc2418060000        LEA RDI,[RSP + 0x618]
00e8b1ab  488db424b8060000        LEA RSI,[RSP + 0x6b8]
00e8b1b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8b1bc  0f1f4000                NOP dword ptr [RAX]
00e8b1c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b1c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b1ca  e82b955eff              CALL 0x004746fa
00e8b1cf  488b6d00                MOV RBP,qword ptr [RBP]
00e8b1d3  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e8b1db  0f118424a8040000        MOVUPS xmmword ptr [RSP + 0x4a8],XMM0
00e8b1e3  0f10842418050000        MOVUPS XMM0,xmmword ptr [RSP + 0x518]
00e8b1eb  0f118424b8040000        MOVUPS xmmword ptr [RSP + 0x4b8],XMM0
00e8b1f3  0f10842428050000        MOVUPS XMM0,xmmword ptr [RSP + 0x528]
00e8b1fb  0f118424c8040000        MOVUPS xmmword ptr [RSP + 0x4c8],XMM0
00e8b203  4d85ed                  TEST R13,R13
00e8b206  0f851f030000            JNZ 0x00e8b52b
00e8b20c  4883bc246009000000      CMP qword ptr [RSP + 0x960],0x0
00e8b215  7520                    JNZ 0x00e8b237
00e8b217  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e8b21f  4889942458090000        MOV qword ptr [RSP + 0x958],RDX
00e8b227  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00e8b22f  4889942460090000        MOV qword ptr [RSP + 0x960],RDX
00e8b237  4883bc24d009000000      CMP qword ptr [RSP + 0x9d0],0x0
00e8b240  7510                    JNZ 0x00e8b252
00e8b242  488b942438060000        MOV RDX,qword ptr [RSP + 0x638]
00e8b24a  48899424d0090000        MOV qword ptr [RSP + 0x9d0],RDX
00e8b252  4883bc24d809000000      CMP qword ptr [RSP + 0x9d8],0x0
00e8b25b  7510                    JNZ 0x00e8b26d
00e8b25d  488b942448060000        MOV RDX,qword ptr [RSP + 0x648]
00e8b265  48899424d8090000        MOV qword ptr [RSP + 0x9d8],RDX
00e8b26d  4883bc24f809000000      CMP qword ptr [RSP + 0x9f8],0x0
00e8b276  7510                    JNZ 0x00e8b288
00e8b278  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e8b280  48899424f8090000        MOV qword ptr [RSP + 0x9f8],RDX
00e8b288  4883bc24500a000000      CMP qword ptr [RSP + 0xa50],0x0
00e8b291  7510                    JNZ 0x00e8b2a3
00e8b293  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00e8b29b  48899424500a0000        MOV qword ptr [RSP + 0xa50],RDX
00e8b2a3  4883bc24580a000000      CMP qword ptr [RSP + 0xa58],0x0
00e8b2ac  7510                    JNZ 0x00e8b2be
00e8b2ae  488b942440060000        MOV RDX,qword ptr [RSP + 0x640]
00e8b2b6  48899424580a0000        MOV qword ptr [RSP + 0xa58],RDX
00e8b2be  4883bc24680a000000      CMP qword ptr [RSP + 0xa68],0x0
00e8b2c7  7510                    JNZ 0x00e8b2d9
00e8b2c9  488b942418060000        MOV RDX,qword ptr [RSP + 0x618]
00e8b2d1  48899424680a0000        MOV qword ptr [RSP + 0xa68],RDX
00e8b2d9  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e8b2e1  4c89bc2438010000        MOV qword ptr [RSP + 0x138],R15
00e8b2e9  4883bc24a809000000      CMP qword ptr [RSP + 0x9a8],0x0
00e8b2f2  757d                    JNZ 0x00e8b371
00e8b2f4  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e8b2fc  48890424                MOV qword ptr [RSP],RAX
00e8b300  48895c2408              MOV qword ptr [RSP + 0x8],RBX
00e8b305  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00e8b30a  488b8c24180c0000        MOV RCX,qword ptr [RSP + 0xc18]
00e8b312  4c89c7                  MOV RDI,R8
00e8b315  4c89ce                  MOV RSI,R9
00e8b318  4d89d0                  MOV R8,R10
00e8b31b  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e8b323  488b8424080c0000        MOV RAX,qword ptr [RSP + 0xc08]
00e8b32b  488b9c24100c0000        MOV RBX,qword ptr [RSP + 0xc10]
00e8b333  e8a82e0000              CALL 0x00e8e1e0
00e8b338  48898424a8090000        MOV qword ptr [RSP + 0x9a8],RAX
00e8b340  48899c24b0090000        MOV qword ptr [RSP + 0x9b0],RBX
00e8b348  48898c24b8090000        MOV qword ptr [RSP + 0x9b8],RCX
00e8b350  4885ff                  TEST RDI,RDI
00e8b353  0f8526010000            JNZ 0x00e8b47f
00e8b359  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e8b361  488b9c24a0010000        MOV RBX,qword ptr [RSP + 0x1a0]
00e8b369  4c8bbc2438010000        MOV R15,qword ptr [RSP + 0x138]
00e8b371  4885db                  TEST RBX,RBX
00e8b374  0f84f8000000            JZ 0x00e8b472
00e8b37a  4883780806              CMP qword ptr [RAX + 0x8],0x6
00e8b37f  90                      NOP
00e8b380  0f85df000000            JNZ 0x00e8b465
00e8b386  488b10                  MOV RDX,qword ptr [RAX]
00e8b389  813a73797374            CMP dword ptr [RDX],0x74737973
00e8b38f  0f85be000000            JNZ 0x00e8b453
00e8b395  66817a04656d            CMP word ptr [RDX + 0x4],0x6d65
00e8b39b  740d                    JZ 0x00e8b3aa
00e8b39d  31c0                    XOR EAX,EAX
00e8b39f  31c9                    XOR ECX,ECX
00e8b3a1  31d2                    XOR EDX,EDX
00e8b3a3  31db                    XOR EBX,EBX
00e8b3a5  e9db150000              JMP 0x00e8c985
00e8b3aa  488b5818                MOV RBX,qword ptr [RAX + 0x18]
00e8b3ae  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e8b3b6  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e8b3ba  4889942440030000        MOV qword ptr [RSP + 0x340],RDX
00e8b3c2  90                      NOP
00e8b3c3  488d0d31da2500          LEA RCX,[0x10e8dfb]
00e8b3ca  bf02000000              MOV EDI,0x2
00e8b3cf  31f6                    XOR ESI,ESI
00e8b3d1  49c7c0ffffffff          MOV R8,-0x1
00e8b3d8  4889d0                  MOV RAX,RDX
00e8b3db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8b3e0  e85b6368ff              CALL 0x00511740
00e8b3e5  4885db                  TEST RBX,RBX
00e8b3e8  7409                    JZ 0x00e8b3f3
00e8b3ea  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8b3ee  4c8b08                  MOV R9,qword ptr [RAX]
00e8b3f1  eb05                    JMP 0x00e8b3f8
00e8b3f3  31d2                    XOR EDX,EDX
00e8b3f5  4531c9                  XOR R9D,R9D
00e8b3f8  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e8b400  4c898c2460030000        MOV qword ptr [RSP + 0x360],R9
00e8b408  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e8b410  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e8b418  488d0dded92500          LEA RCX,[0x10e8dfd]
00e8b41f  bf02000000              MOV EDI,0x2
00e8b424  31f6                    XOR ESI,ESI
00e8b426  49c7c0ffffffff          MOV R8,-0x1
00e8b42d  e80e6368ff              CALL 0x00511740
00e8b432  4885db                  TEST RBX,RBX
00e8b435  7413                    JZ 0x00e8b44a
00e8b437  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e8b43f  31c9                    XOR ECX,ECX
00e8b441  31d2                    XOR EDX,EDX
00e8b443  31f6                    XOR ESI,ESI
00e8b445  e9cc170000              JMP 0x00e8cc16
00e8b44a  31c0                    XOR EAX,EAX
00e8b44c  31c9                    XOR ECX,ECX
00e8b44e  e986170000              JMP 0x00e8cbd9
00e8b453  31c0                    XOR EAX,EAX
00e8b455  31c9                    XOR ECX,ECX
00e8b457  31d2                    XOR EDX,EDX
00e8b459  31db                    XOR EBX,EBX
00e8b45b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8b460  e920150000              JMP 0x00e8c985
00e8b465  31c0                    XOR EAX,EAX
00e8b467  31c9                    XOR ECX,ECX
00e8b469  31d2                    XOR EDX,EDX
00e8b46b  31db                    XOR EBX,EBX
00e8b46d  e913150000              JMP 0x00e8c985
00e8b472  31c0                    XOR EAX,EAX
00e8b474  31c9                    XOR ECX,ECX
00e8b476  31d2                    XOR EDX,EDX
00e8b478  31db                    XOR EBX,EBX
00e8b47a  e906150000              JMP 0x00e8c985
00e8b47f  90                      NOP
00e8b480  e89bcdbcff              CALL 0x00a58220
00e8b485  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e8b48d  488d05eca61700          LEA RAX,[0x1005b80]
00e8b494  e8e76e58ff              CALL 0x00412380
00e8b499  48c740082f000000        MOV qword ptr [RAX + 0x8],0x2f
00e8b4a1  488d0db9bd2900          LEA RCX,[0x1127261]
00e8b4a8  488908                  MOV qword ptr [RAX],RCX
00e8b4ab  833d2ee1400100          CMP dword ptr [0x022995e0],0x0
00e8b4b2  750c                    JNZ 0x00e8b4c0
00e8b4b4  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8b4bc  eb12                    JMP 0x00e8b4d0
00e8b4c0  e8db875eff              CALL 0x00473ca0
00e8b4c5  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8b4cd  498913                  MOV qword ptr [R11],RDX
00e8b4d0  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8b4d4  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8b4dc  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8b4e4  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8b4ec  488db42460090000        LEA RSI,[RSP + 0x960]
00e8b4f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8b4fd  0f1f00                  NOP dword ptr [RAX]
00e8b500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b505  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b50a  e80b915eff              CALL 0x0047461a
00e8b50f  488b6d00                MOV RBP,qword ptr [RBP]
00e8b513  4889c3                  MOV RBX,RAX
00e8b516  b980270000              MOV ECX,0x2780
00e8b51b  488d05feafc600          LEA RAX,[0x1af6520]
00e8b522  4881c448090000          ADD RSP,0x948
00e8b529  5d                      POP RBP
00e8b52a  c3                      RET
00e8b52b  4c8b842458090000        MOV R8,qword ptr [RSP + 0x958]
00e8b533  4c898424b00a0000        MOV qword ptr [RSP + 0xab0],R8
00e8b53b  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8b543  488db42460090000        LEA RSI,[RSP + 0x960]
00e8b54b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b550  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b555  e8c0905eff              CALL 0x0047461a
00e8b55a  488b6d00                MOV RBP,qword ptr [RBP]
00e8b55e  4889d0                  MOV RAX,RDX
00e8b561  4c89e3                  MOV RBX,R12
00e8b564  4c89d9                  MOV RCX,R11
00e8b567  4881c448090000          ADD RSP,0x948
00e8b56e  5d                      POP RBP
00e8b56f  c3                      RET
00e8b570  31c0                    XOR EAX,EAX
00e8b572  31c9                    XOR ECX,ECX
00e8b574  4889c2                  MOV RDX,RAX
00e8b577  4889cb                  MOV RBX,RCX
00e8b57a  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8b582  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8b58a  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e8b592  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00e8b59a  4c8b842470090000        MOV R8,qword ptr [RSP + 0x970]
00e8b5a2  4d85c0                  TEST R8,R8
00e8b5a5  0f84c2000000            JZ 0x00e8b66d
00e8b5ab  4c8b8c2468090000        MOV R9,qword ptr [RSP + 0x968]
00e8b5b3  4d6bc070                IMUL R8,R8,0x70
00e8b5b7  4f8b540898              MOV R10,qword ptr [R8 + R9*0x1 + -0x68]
00e8b5bc  4f8b5c0890              MOV R11,qword ptr [R8 + R9*0x1 + -0x70]
00e8b5c1  4983fa04                CMP R10,0x4
00e8b5c5  0f859e000000            JNZ 0x00e8b669
00e8b5cb  41813b75736572          CMP dword ptr [R11],0x72657375
00e8b5d2  0f858d000000            JNZ 0x00e8b665
00e8b5d8  4f8b5408a0              MOV R10,qword ptr [R8 + R9*0x1 + -0x60]
00e8b5dd  4f8b4408a8              MOV R8,qword ptr [R8 + R9*0x1 + -0x58]
00e8b5e2  4d85d2                  TEST R10,R10
00e8b5e5  7468                    JZ 0x00e8b64f
00e8b5e7  458b4a10                MOV R9D,dword ptr [R10 + 0x10]
00e8b5eb  4181f9b8cd7807          CMP R9D,0x778cdb8
00e8b5f2  743a                    JZ 0x00e8b62e
00e8b5f4  4181f976de990d          CMP R9D,0xd99de76
00e8b5fb  7528                    JNZ 0x00e8b625
00e8b5fd  4c8d0ddce90900          LEA R9,[0xf29fe0]
00e8b604  4d39ca                  CMP R10,R9
00e8b607  754d                    JNZ 0x00e8b656
00e8b609  4d8b10                  MOV R10,qword ptr [R8]
00e8b60c  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e8b610  4c89842440020000        MOV qword ptr [RSP + 0x240],R8
00e8b618  31f6                    XOR ESI,ESI
00e8b61a  31ff                    XOR EDI,EDI
00e8b61c  4531db                  XOR R11D,R11D
00e8b61f  90                      NOP
00e8b620  e91b110000              JMP 0x00e8c740
00e8b625  4c8d0db4e90900          LEA R9,[0xf29fe0]
00e8b62c  eb28                    JMP 0x00e8b656
00e8b62e  488d358bee0a00          LEA RSI,[0xf3a4c0]
00e8b635  4939f2                  CMP R10,RSI
00e8b638  750c                    JNZ 0x00e8b646
00e8b63a  498b7808                MOV RDI,qword ptr [R8 + 0x8]
00e8b63e  4d8b00                  MOV R8,qword ptr [R8]
00e8b641  e9a7100000              JMP 0x00e8c6ed
00e8b646  4c8d0d93e90900          LEA R9,[0xf29fe0]
00e8b64d  eb07                    JMP 0x00e8b656
00e8b64f  4c8d0d8ae90900          LEA R9,[0xf29fe0]
00e8b656  31ff                    XOR EDI,EDI
00e8b658  4531c0                  XOR R8D,R8D
00e8b65b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8b660  e988100000              JMP 0x00e8c6ed
00e8b665  31f6                    XOR ESI,ESI
00e8b667  eb06                    JMP 0x00e8b66f
00e8b669  31f6                    XOR ESI,ESI
00e8b66b  eb02                    JMP 0x00e8b66f
00e8b66d  31f6                    XOR ESI,ESI
00e8b66f  4084f6                  TEST SIL,SIL
00e8b672  7509                    JNZ 0x00e8b67d
00e8b674  31f6                    XOR ESI,ESI
00e8b676  31ff                    XOR EDI,EDI
00e8b678  e903070000              JMP 0x00e8bd80
00e8b67d  488d051cb81500          LEA RAX,[0xfe6ea0]
00e8b684  e8f76c58ff              CALL 0x00412380
00e8b689  488b8c2470090000        MOV RCX,qword ptr [RSP + 0x970]
00e8b691  488d51ff                LEA RDX,[RCX + -0x1]
00e8b695  4839d1                  CMP RCX,RDX
00e8b698  0f8647100000            JBE 0x00e8c6e5
00e8b69e  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00e8b6a6  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8b6ae  4c6bc170                IMUL R8,RCX,0x70
00e8b6b2  4d8b4c10a0              MOV R9,qword ptr [R8 + RDX*0x1 + -0x60]
00e8b6b7  498b5410a8              MOV RDX,qword ptr [R8 + RDX*0x1 + -0x58]
00e8b6bc  0f1f4000                NOP dword ptr [RAX]
00e8b6c0  4d85c9                  TEST R9,R9
00e8b6c3  7455                    JZ 0x00e8b71a
00e8b6c5  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e8b6c9  4181f8b8cd7807          CMP R8D,0x778cdb8
00e8b6d0  7433                    JZ 0x00e8b705
00e8b6d2  4181f876de990d          CMP R8D,0xd99de76
00e8b6d9  753f                    JNZ 0x00e8b71a
00e8b6db  4c8d05fee80900          LEA R8,[0xf29fe0]
00e8b6e2  4d39c1                  CMP R9,R8
00e8b6e5  7533                    JNZ 0x00e8b71a
00e8b6e7  4c8b02                  MOV R8,qword ptr [RDX]
00e8b6ea  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8b6ee  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8b6f6  31c9                    XOR ECX,ECX
00e8b6f8  31db                    XOR EBX,EBX
00e8b6fa  31f6                    XOR ESI,ESI
00e8b6fc  0f1f4000                NOP dword ptr [RAX]
00e8b700  e9df0d0000              JMP 0x00e8c4e4
00e8b705  488d35b4ed0a00          LEA RSI,[0xf3a4c0]
00e8b70c  4939f1                  CMP R9,RSI
00e8b70f  7509                    JNZ 0x00e8b71a
00e8b711  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8b715  488b12                  MOV RDX,qword ptr [RDX]
00e8b718  eb04                    JMP 0x00e8b71e
00e8b71a  31ff                    XOR EDI,EDI
00e8b71c  31d2                    XOR EDX,EDX
00e8b71e  31c0                    XOR EAX,EAX
00e8b720  4889d3                  MOV RBX,RDX
00e8b723  4889f9                  MOV RCX,RDI
00e8b726  e895e25cff              CALL 0x004599c0
00e8b72b  488d3d2e330800          LEA RDI,[0xf0ea60]
00e8b732  488bb42458040000        MOV RSI,qword ptr [RSP + 0x458]
00e8b73a  e8c1fc68ff              CALL 0x0051b400
00e8b73f  90                      NOP
00e8b740  4885c0                  TEST RAX,RAX
00e8b743  7409                    JZ 0x00e8b74e
00e8b745  31c0                    XOR EAX,EAX
00e8b747  31c9                    XOR ECX,ECX
00e8b749  e906060000              JMP 0x00e8bd54
00e8b74e  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e8b756  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e8b75a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8b760  4885db                  TEST RBX,RBX
00e8b763  0f84e7050000            JZ 0x00e8bd50
00e8b769  48837a1000              CMP qword ptr [RDX + 0x10],0x0
00e8b76e  7509                    JNZ 0x00e8b779
00e8b770  31c0                    XOR EAX,EAX
00e8b772  31c9                    XOR ECX,ECX
00e8b774  e9db050000              JMP 0x00e8bd54
00e8b779  440fb68424200c0000      MOVZX R8D,byte ptr [RSP + 0xc20]
00e8b782  4584c0                  TEST R8B,R8B
00e8b785  0f8591000000            JNZ 0x00e8b81c
00e8b78b  488b02                  MOV RAX,qword ptr [RDX]
00e8b78e  e88d4558ff              CALL 0x0040fd20
00e8b793  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8b79b  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8b7a2  488d1d44062700          LEA RBX,[0x10fbded]
00e8b7a9  488d3d10ed0a00          LEA RDI,[0xf3a4c0]
00e8b7b0  4889c6                  MOV RSI,RAX
00e8b7b3  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8b7bb  b90e000000              MOV ECX,0xe
00e8b7c0  ffd2                    CALL RDX
00e8b7c2  488b8c2458040000        MOV RCX,qword ptr [RSP + 0x458]
00e8b7ca  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00e8b7ce  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e8b7d2  31c0                    XOR EAX,EAX
00e8b7d4  4889d1                  MOV RCX,RDX
00e8b7d7  e824e05cff              CALL 0x00459800
00e8b7dc  0f1f4000                NOP dword ptr [RAX]
00e8b7e0  e83b4558ff              CALL 0x0040fd20
00e8b7e5  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8b7ed  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8b7f4  488d1dc4922700          LEA RBX,[0x1104abf]
00e8b7fb  488d3dbeec0a00          LEA RDI,[0xf3a4c0]
00e8b802  4889c6                  MOV RSI,RAX
00e8b805  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8b80d  b915000000              MOV ECX,0x15
00e8b812  ffd2                    CALL RDX
00e8b814  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e8b81c  488dbc2408070000        LEA RDI,[RSP + 0x708]
00e8b824  488d7fd0                LEA RDI,[RDI + -0x30]
00e8b828  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b82d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b832  e8598b5eff              CALL 0x00474390
00e8b837  488b6d00                MOV RBP,qword ptr [RBP]
00e8b83b  440f11bc2498050000      MOVUPS xmmword ptr [RSP + 0x598],XMM15
00e8b844  440f11bc24a8050000      MOVUPS xmmword ptr [RSP + 0x5a8],XMM15
00e8b84d  440f11bc24b8050000      MOVUPS xmmword ptr [RSP + 0x5b8],XMM15
00e8b856  4c8b8424080c0000        MOV R8,qword ptr [RSP + 0xc08]
00e8b85e  4d8b4858                MOV R9,qword ptr [R8 + 0x58]
00e8b862  498b4060                MOV RAX,qword ptr [R8 + 0x60]
00e8b866  4d8b4930                MOV R9,qword ptr [R9 + 0x30]
00e8b86a  488b3a                  MOV RDI,qword ptr [RDX]
00e8b86d  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8b871  488b9c24100c0000        MOV RBX,qword ptr [RSP + 0xc10]
00e8b879  488b8c24180c0000        MOV RCX,qword ptr [RSP + 0xc18]
00e8b881  41ffd1                  CALL R9
00e8b884  4889bc2478030000        MOV qword ptr [RSP + 0x378],RDI
00e8b88c  4889b42488010000        MOV qword ptr [RSP + 0x188],RSI
00e8b894  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e8b89c  4c8ba424d0000000        MOV R12,qword ptr [RSP + 0xd0]
00e8b8a4  4c8bac24b8000000        MOV R13,qword ptr [RSP + 0xb8]
00e8b8ac  4c89ac2418030000        MOV qword ptr [RSP + 0x318],R13
00e8b8b4  4c8bbc24c0000000        MOV R15,qword ptr [RSP + 0xc0]
00e8b8bc  4c8bac24c8000000        MOV R13,qword ptr [RSP + 0xc8]
00e8b8c4  488dbc2408070000        LEA RDI,[RSP + 0x708]
00e8b8cc  4889e6                  MOV RSI,RSP
00e8b8cf  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8b8d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e8b8e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b8e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b8ea  e80b8e5eff              CALL 0x004746fa
00e8b8ef  488b6d00                MOV RBP,qword ptr [RBP]
00e8b8f3  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00e8b8f8  0f11842498050000        MOVUPS xmmword ptr [RSP + 0x598],XMM0
00e8b900  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00e8b905  0f118424a8050000        MOVUPS xmmword ptr [RSP + 0x5a8],XMM0
00e8b90d  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e8b912  0f118424b8050000        MOVUPS xmmword ptr [RSP + 0x5b8],XMM0
00e8b91a  488dbc2468060000        LEA RDI,[RSP + 0x668]
00e8b922  488db42408070000        LEA RSI,[RSP + 0x708]
00e8b92a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b92f  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b934  e8c18d5eff              CALL 0x004746fa
00e8b939  488b6d00                MOV RBP,qword ptr [RBP]
00e8b93d  0f10842498050000        MOVUPS XMM0,xmmword ptr [RSP + 0x598]
00e8b945  0f118424d8040000        MOVUPS xmmword ptr [RSP + 0x4d8],XMM0
00e8b94d  0f108424a8050000        MOVUPS XMM0,xmmword ptr [RSP + 0x5a8]
00e8b955  0f118424e8040000        MOVUPS xmmword ptr [RSP + 0x4e8],XMM0
00e8b95d  0f108424b8050000        MOVUPS XMM0,xmmword ptr [RSP + 0x5b8]
00e8b965  0f118424f8040000        MOVUPS xmmword ptr [RSP + 0x4f8],XMM0
00e8b96d  488dbc24c8050000        LEA RDI,[RSP + 0x5c8]
00e8b975  488db42468060000        LEA RSI,[RSP + 0x668]
00e8b97d  0f1f00                  NOP dword ptr [RAX]
00e8b980  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8b985  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8b98a  e86b8d5eff              CALL 0x004746fa
00e8b98f  488b6d00                MOV RBP,qword ptr [RBP]
00e8b993  0f108424d8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4d8]
00e8b99b  0f11842478040000        MOVUPS xmmword ptr [RSP + 0x478],XMM0
00e8b9a3  0f108424e8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4e8]
00e8b9ab  0f11842488040000        MOVUPS xmmword ptr [RSP + 0x488],XMM0
00e8b9b3  0f108424f8040000        MOVUPS XMM0,xmmword ptr [RSP + 0x4f8]
00e8b9bb  0f11842498040000        MOVUPS xmmword ptr [RSP + 0x498],XMM0
00e8b9c3  4d85ed                  TEST R13,R13
00e8b9c6  0f853f030000            JNZ 0x00e8bd0b
00e8b9cc  4883bc246009000000      CMP qword ptr [RSP + 0x960],0x0
00e8b9d5  7520                    JNZ 0x00e8b9f7
00e8b9d7  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e8b9df  4889942458090000        MOV qword ptr [RSP + 0x958],RDX
00e8b9e7  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e8b9ef  4889942460090000        MOV qword ptr [RSP + 0x960],RDX
00e8b9f7  4883bc24d009000000      CMP qword ptr [RSP + 0x9d0],0x0
00e8ba00  7510                    JNZ 0x00e8ba12
00e8ba02  488b9424e8050000        MOV RDX,qword ptr [RSP + 0x5e8]
00e8ba0a  48899424d0090000        MOV qword ptr [RSP + 0x9d0],RDX
00e8ba12  4883bc24d809000000      CMP qword ptr [RSP + 0x9d8],0x0
00e8ba1b  7510                    JNZ 0x00e8ba2d
00e8ba1d  488b9424f8050000        MOV RDX,qword ptr [RSP + 0x5f8]
00e8ba25  48899424d8090000        MOV qword ptr [RSP + 0x9d8],RDX
00e8ba2d  4883bc24f809000000      CMP qword ptr [RSP + 0x9f8],0x0
00e8ba36  7510                    JNZ 0x00e8ba48
00e8ba38  488b9424d8050000        MOV RDX,qword ptr [RSP + 0x5d8]
00e8ba40  48899424f8090000        MOV qword ptr [RSP + 0x9f8],RDX
00e8ba48  4883bc24500a000000      CMP qword ptr [RSP + 0xa50],0x0
00e8ba51  7510                    JNZ 0x00e8ba63
00e8ba53  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00e8ba5b  48899424500a0000        MOV qword ptr [RSP + 0xa50],RDX
00e8ba63  4883bc24580a000000      CMP qword ptr [RSP + 0xa58],0x0
00e8ba6c  7510                    JNZ 0x00e8ba7e
00e8ba6e  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00e8ba76  48899424580a0000        MOV qword ptr [RSP + 0xa58],RDX
00e8ba7e  4883bc24680a000000      CMP qword ptr [RSP + 0xa68],0x0
00e8ba87  7510                    JNZ 0x00e8ba99
00e8ba89  488b9424c8050000        MOV RDX,qword ptr [RSP + 0x5c8]
00e8ba91  48899424680a0000        MOV qword ptr [RSP + 0xa68],RDX
00e8ba99  4c89bc2430010000        MOV qword ptr [RSP + 0x130],R15
00e8baa1  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e8baa9  4883bc24a809000000      CMP qword ptr [RSP + 0x9a8],0x0
00e8bab2  757d                    JNZ 0x00e8bb31
00e8bab4  48899c2498010000        MOV qword ptr [RSP + 0x198],RBX
00e8babc  48890424                MOV qword ptr [RSP],RAX
00e8bac0  48895c2408              MOV qword ptr [RSP + 0x8],RBX
00e8bac5  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00e8baca  488b8c24180c0000        MOV RCX,qword ptr [RSP + 0xc18]
00e8bad2  4c89c7                  MOV RDI,R8
00e8bad5  4c89ce                  MOV RSI,R9
00e8bad8  4d89d0                  MOV R8,R10
00e8badb  4c8b8c2470030000        MOV R9,qword ptr [RSP + 0x370]
00e8bae3  488b8424080c0000        MOV RAX,qword ptr [RSP + 0xc08]
00e8baeb  488b9c24100c0000        MOV RBX,qword ptr [RSP + 0xc10]
00e8baf3  e8e8260000              CALL 0x00e8e1e0
00e8baf8  48898424a8090000        MOV qword ptr [RSP + 0x9a8],RAX
00e8bb00  48899c24b0090000        MOV qword ptr [RSP + 0x9b0],RBX
00e8bb08  48898c24b8090000        MOV qword ptr [RSP + 0x9b8],RCX
00e8bb10  4885ff                  TEST RDI,RDI
00e8bb13  0f8545010000            JNZ 0x00e8bc5e
00e8bb19  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e8bb21  488b9c2498010000        MOV RBX,qword ptr [RSP + 0x198]
00e8bb29  4c8bbc2430010000        MOV R15,qword ptr [RSP + 0x130]
00e8bb31  4885db                  TEST RBX,RBX
00e8bb34  0f840b010000            JZ 0x00e8bc45
00e8bb3a  488d53ff                LEA RDX,[RBX + -0x1]
00e8bb3e  48c1e205                SHL RDX,0x5
00e8bb42  4c8b4c1008              MOV R9,qword ptr [RAX + RDX*0x1 + 0x8]
00e8bb47  4c8b1410                MOV R10,qword ptr [RAX + RDX*0x1]
00e8bb4b  4983f904                CMP R9,0x4
00e8bb4f  0f85d7000000            JNZ 0x00e8bc2c
00e8bb55  41813a75736572          CMP dword ptr [R10],0x72657375
00e8bb5c  7419                    JZ 0x00e8bb77
00e8bb5e  0fb68c24200c0000        MOVZX ECX,byte ptr [RSP + 0xc20]
00e8bb66  84c9                    TEST CL,CL
00e8bb68  b800000000              MOV EAX,0x0
00e8bb6d  b900000000              MOV ECX,0x0
00e8bb72  e98b040000              JMP 0x00e8c002
00e8bb77  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8bb7f  488b5c0218              MOV RBX,qword ptr [RDX + RAX*0x1 + 0x18]
00e8bb84  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e8bb8c  4c8b4c0210              MOV R9,qword ptr [RDX + RAX*0x1 + 0x10]
00e8bb91  4c898c2438030000        MOV qword ptr [RSP + 0x338],R9
00e8bb99  90                      NOP
00e8bb9a  488d0d5ad22500          LEA RCX,[0x10e8dfb]
00e8bba1  bf02000000              MOV EDI,0x2
00e8bba6  31f6                    XOR ESI,ESI
00e8bba8  49c7c0ffffffff          MOV R8,-0x1
00e8bbaf  4c89c8                  MOV RAX,R9
00e8bbb2  e8895b68ff              CALL 0x00511740
00e8bbb7  4885db                  TEST RBX,RBX
00e8bbba  7409                    JZ 0x00e8bbc5
00e8bbbc  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8bbc0  4c8b08                  MOV R9,qword ptr [RAX]
00e8bbc3  eb05                    JMP 0x00e8bbca
00e8bbc5  31d2                    XOR EDX,EDX
00e8bbc7  4531c9                  XOR R9D,R9D
00e8bbca  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e8bbd2  4c898c2458030000        MOV qword ptr [RSP + 0x358],R9
00e8bbda  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e8bbe2  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e8bbea  488d0d0cd22500          LEA RCX,[0x10e8dfd]
00e8bbf1  bf02000000              MOV EDI,0x2
00e8bbf6  31f6                    XOR ESI,ESI
00e8bbf8  49c7c0ffffffff          MOV R8,-0x1
00e8bbff  90                      NOP
00e8bc00  e83b5b68ff              CALL 0x00511740
00e8bc05  4885db                  TEST RBX,RBX
00e8bc08  7413                    JZ 0x00e8bc1d
00e8bc0a  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e8bc12  31c9                    XOR ECX,ECX
00e8bc14  31d2                    XOR EDX,EDX
00e8bc16  31f6                    XOR ESI,ESI
00e8bc18  e950050000              JMP 0x00e8c16d
00e8bc1d  0fb68c24200c0000        MOVZX ECX,byte ptr [RSP + 0xc20]
00e8bc25  84c9                    TEST CL,CL
00e8bc27  e9f9040000              JMP 0x00e8c125
00e8bc2c  0fb68c24200c0000        MOVZX ECX,byte ptr [RSP + 0xc20]
00e8bc34  84c9                    TEST CL,CL
00e8bc36  b800000000              MOV EAX,0x0
00e8bc3b  b900000000              MOV ECX,0x0
00e8bc40  e9bd030000              JMP 0x00e8c002
00e8bc45  0fb68c24200c0000        MOVZX ECX,byte ptr [RSP + 0xc20]
00e8bc4d  84c9                    TEST CL,CL
00e8bc4f  b800000000              MOV EAX,0x0
00e8bc54  b900000000              MOV ECX,0x0
00e8bc59  e9a4030000              JMP 0x00e8c002
00e8bc5e  6690                    NOP
00e8bc60  e8bbc5bcff              CALL 0x00a58220
00e8bc65  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e8bc6d  488d050c9f1700          LEA RAX,[0x1005b80]
00e8bc74  e8076758ff              CALL 0x00412380
00e8bc79  48c740082f000000        MOV qword ptr [RAX + 0x8],0x2f
00e8bc81  488d0dd9b52900          LEA RCX,[0x1127261]
00e8bc88  488908                  MOV qword ptr [RAX],RCX
00e8bc8b  833d4ed9400100          CMP dword ptr [0x022995e0],0x0
00e8bc92  750c                    JNZ 0x00e8bca0
00e8bc94  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8bc9c  eb12                    JMP 0x00e8bcb0
00e8bca0  e8fb7f5eff              CALL 0x00473ca0
00e8bca5  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8bcad  498913                  MOV qword ptr [R11],RDX
00e8bcb0  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8bcb4  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8bcbc  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8bcc4  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8bccc  488db42460090000        LEA RSI,[RSP + 0x960]
00e8bcd4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8bcdd  0f1f00                  NOP dword ptr [RAX]
00e8bce0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8bce5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8bcea  e82b895eff              CALL 0x0047461a
00e8bcef  488b6d00                MOV RBP,qword ptr [RBP]
00e8bcf3  4889c3                  MOV RBX,RAX
00e8bcf6  b980270000              MOV ECX,0x2780
00e8bcfb  488d051ea8c600          LEA RAX,[0x1af6520]
00e8bd02  4881c448090000          ADD RSP,0x948
00e8bd09  5d                      POP RBP
00e8bd0a  c3                      RET
00e8bd0b  4c8b842458090000        MOV R8,qword ptr [RSP + 0x958]
00e8bd13  4c898424b00a0000        MOV qword ptr [RSP + 0xab0],R8
00e8bd1b  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8bd23  488db42460090000        LEA RSI,[RSP + 0x960]
00e8bd2b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8bd30  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8bd35  e8e0885eff              CALL 0x0047461a
00e8bd3a  488b6d00                MOV RBP,qword ptr [RBP]
00e8bd3e  4889d0                  MOV RAX,RDX
00e8bd41  4c89e3                  MOV RBX,R12
00e8bd44  4c89d9                  MOV RCX,R11
00e8bd47  4881c448090000          ADD RSP,0x948
00e8bd4e  5d                      POP RBP
00e8bd4f  c3                      RET
00e8bd50  31c0                    XOR EAX,EAX
00e8bd52  31c9                    XOR ECX,ECX
00e8bd54  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e8bd5c  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e8bd64  4889c6                  MOV RSI,RAX
00e8bd67  4889cf                  MOV RDI,RCX
00e8bd6a  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8bd72  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8bd7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8bd80  4883f806                CMP RAX,0x6
00e8bd84  751a                    JNZ 0x00e8bda0
00e8bd86  813973797374            CMP dword ptr [RCX],0x74737973
00e8bd8c  7512                    JNZ 0x00e8bda0
00e8bd8e  66817904656d            CMP word ptr [RCX + 0x4],0x6d65
00e8bd94  750a                    JNZ 0x00e8bda0
00e8bd96  4889d6                  MOV RSI,RDX
00e8bd99  4889df                  MOV RDI,RBX
00e8bd9c  eb1a                    JMP 0x00e8bdb8
00e8bda0  4883f804                CMP RAX,0x4
00e8bda4  750e                    JNZ 0x00e8bdb4
00e8bda6  813975736572            CMP dword ptr [RCX],0x72657375
00e8bdac  740a                    JZ 0x00e8bdb8
00e8bdae  31f6                    XOR ESI,ESI
00e8bdb0  31ff                    XOR EDI,EDI
00e8bdb2  eb04                    JMP 0x00e8bdb8
00e8bdb4  31f6                    XOR ESI,ESI
00e8bdb6  31ff                    XOR EDI,EDI
00e8bdb8  4889f8                  MOV RAX,RDI
00e8bdbb  4889f3                  MOV RBX,RSI
00e8bdbe  6690                    NOP
00e8bdc0  e85bd15dff              CALL 0x00468f20
00e8bdc5  e8d63e58ff              CALL 0x0040fca0
00e8bdca  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8bdd2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8bdd9  488d1d90772700          LEA RBX,[0x1103570]
00e8bde0  488d3d59e80a00          LEA RDI,[0xf3a640]
00e8bde7  4889c6                  MOV RSI,RAX
00e8bdea  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8bdf2  b914000000              MOV ECX,0x14
00e8bdf7  ffd2                    CALL RDX
00e8bdf9  488dbc2458070000        LEA RDI,[RSP + 0x758]
00e8be01  488d7fe0                LEA RDI,[RDI + -0x20]
00e8be05  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8be0a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8be0f  e877855eff              CALL 0x0047438b
00e8be14  488b6d00                MOV RBP,qword ptr [RBP]
00e8be18  488d0541041000          LEA RAX,[0xf8c260]
00e8be1f  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8be27  488d8c2458070000        LEA RCX,[RSP + 0x758]
00e8be2f  e88c8358ff              CALL 0x004141c0
00e8be34  eb0f                    JMP 0x00e8be45
00e8be36  488d842458070000        LEA RAX,[RSP + 0x758]
00e8be3e  6690                    NOP
00e8be40  e81b8658ff              CALL 0x00414460
00e8be45  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e8be4d  4885d2                  TEST RDX,RDX
00e8be50  0f8489000000            JZ 0x00e8bedf
00e8be56  488b0a                  MOV RCX,qword ptr [RDX]
00e8be59  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00e8be61  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8be65  4889bc24b0010000        MOV qword ptr [RSP + 0x1b0],RDI
00e8be6d  488d052c061000          LEA RAX,[0xf8c4a0]
00e8be74  488d9c2468050000        LEA RBX,[RSP + 0x568]
00e8be7c  0f1f4000                NOP dword ptr [RAX]
00e8be80  e8fbbb58ff              CALL 0x00417a80
00e8be85  84db                    TEST BL,BL
00e8be87  75ad                    JNZ 0x00e8be36
00e8be89  31c0                    XOR EAX,EAX
00e8be8b  488d1dca762700          LEA RBX,[0x110355c]
00e8be92  b914000000              MOV ECX,0x14
00e8be97  488bbc24a0030000        MOV RDI,qword ptr [RSP + 0x3a0]
00e8be9f  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e8bea7  e8d4d55cff              CALL 0x00459480
00e8beac  488b9424100c0000        MOV RDX,qword ptr [RSP + 0xc10]
00e8beb4  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e8bebb  4889d9                  MOV RCX,RBX
00e8bebe  488d3d3be60a00          LEA RDI,[0xf3a500]
00e8bec5  488d35f46b3801          LEA RSI,[0x2212ac0]
00e8becc  4889c3                  MOV RBX,RAX
00e8becf  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8bed7  41ffd0                  CALL R8
00e8beda  e957ffffff              JMP 0x00e8be36
00e8bedf  488dbc2458070000        LEA RDI,[RSP + 0x758]
00e8bee7  488d7fe0                LEA RDI,[RDI + -0x20]
00e8beeb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8bef0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8bef5  e891845eff              CALL 0x0047438b
00e8befa  488b6d00                MOV RBP,qword ptr [RBP]
00e8befe  488d055b031000          LEA RAX,[0xf8c260]
00e8bf05  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8bf0d  488d8c2458070000        LEA RCX,[RSP + 0x758]
00e8bf15  e8a68258ff              CALL 0x004141c0
00e8bf1a  eb0d                    JMP 0x00e8bf29
00e8bf1c  488d842458070000        LEA RAX,[RSP + 0x758]
00e8bf24  e8378558ff              CALL 0x00414460
00e8bf29  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e8bf31  4885d2                  TEST RDX,RDX
00e8bf34  0f8485000000            JZ 0x00e8bfbf
00e8bf3a  488b0a                  MOV RCX,qword ptr [RDX]
00e8bf3d  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e8bf45  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8bf49  4889bc24a8010000        MOV qword ptr [RSP + 0x1a8],RDI
00e8bf51  488d0548051000          LEA RAX,[0xf8c4a0]
00e8bf58  488d9c2438050000        LEA RBX,[RSP + 0x538]
00e8bf60  e81bbb58ff              CALL 0x00417a80
00e8bf65  84db                    TEST BL,BL
00e8bf67  75b3                    JNZ 0x00e8bf1c
00e8bf69  31c0                    XOR EAX,EAX
00e8bf6b  488d1db6082800          LEA RBX,[0x110c828]
00e8bf72  b91b000000              MOV ECX,0x1b
00e8bf77  488bbc2498030000        MOV RDI,qword ptr [RSP + 0x398]
00e8bf7f  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e8bf87  e8f4d45cff              CALL 0x00459480
00e8bf8c  488b9424100c0000        MOV RDX,qword ptr [RSP + 0xc10]
00e8bf94  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e8bf9b  4889d9                  MOV RCX,RBX
00e8bf9e  488d3d5be50a00          LEA RDI,[0xf3a500]
00e8bfa5  488d35146b3801          LEA RSI,[0x2212ac0]
00e8bfac  4889c3                  MOV RBX,RAX
00e8bfaf  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8bfb7  41ffd0                  CALL R8
00e8bfba  e95dffffff              JMP 0x00e8bf1c
00e8bfbf  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8bfc7  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8bfcf  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8bfd7  488db42460090000        LEA RSI,[RSP + 0x960]
00e8bfdf  90                      NOP
00e8bfe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8bfe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8bfea  e82b865eff              CALL 0x0047461a
00e8bfef  488b6d00                MOV RBP,qword ptr [RBP]
00e8bff3  31c0                    XOR EAX,EAX
00e8bff5  31db                    XOR EBX,EBX
00e8bff7  31c9                    XOR ECX,ECX
00e8bff9  4881c448090000          ADD RSP,0x948
00e8c000  5d                      POP RBP
00e8c001  c3                      RET
00e8c002  0f854cfdffff            JNZ 0x00e8bd54
00e8c008  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e8c010  48898c2440040000        MOV qword ptr [RSP + 0x440],RCX
00e8c018  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e8c020  4c89fb                  MOV RBX,R15
00e8c023  e8f83c58ff              CALL 0x0040fd20
00e8c028  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8c030  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8c037  488d1d089d2700          LEA RBX,[0x1105d46]
00e8c03e  488d3d7be40a00          LEA RDI,[0xf3a4c0]
00e8c045  4889c6                  MOV RSI,RAX
00e8c048  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8c050  b916000000              MOV ECX,0x16
00e8c055  ffd2                    CALL RDX
00e8c057  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e8c05f  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e8c067  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8c06f  31c0                    XOR EAX,EAX
00e8c071  eb0d                    JMP 0x00e8c080
00e8c073  4883c118                ADD RCX,0x18
00e8c077  48ffc0                  INC RAX
00e8c07a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8c080  4839d0                  CMP RAX,RDX
00e8c083  0f8d87000000            JGE 0x00e8c110
00e8c089  4c8b01                  MOV R8,qword ptr [RCX]
00e8c08c  4d85c0                  TEST R8,R8
00e8c08f  74e2                    JZ 0x00e8c073
00e8c091  49833800                CMP qword ptr [R8],0x0
00e8c095  75dc                    JNZ 0x00e8c073
00e8c097  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e8c09f  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8c0a7  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e8c0ab  488b7110                MOV RSI,qword ptr [RCX + 0x10]
00e8c0af  31c0                    XOR EAX,EAX
00e8c0b1  488d1da4742700          LEA RBX,[0x110355c]
00e8c0b8  b914000000              MOV ECX,0x14
00e8c0bd  0f1f00                  NOP dword ptr [RAX]
00e8c0c0  e8bbd35cff              CALL 0x00459480
00e8c0c5  488b9424100c0000        MOV RDX,qword ptr [RSP + 0xc10]
00e8c0cd  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e8c0d4  4889d9                  MOV RCX,RBX
00e8c0d7  488d3d22e40a00          LEA RDI,[0xf3a500]
00e8c0de  488d35db693801          LEA RSI,[0x2212ac0]
00e8c0e5  4889c3                  MOV RBX,RAX
00e8c0e8  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8c0f0  41ffd0                  CALL R8
00e8c0f3  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8c0fb  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e8c103  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8c10b  e963ffffff              JMP 0x00e8c073
00e8c110  488b842438020000        MOV RAX,qword ptr [RSP + 0x238]
00e8c118  488b8c2440040000        MOV RCX,qword ptr [RSP + 0x440]
00e8c120  e92ffcffff              JMP 0x00e8bd54
00e8c125  4c8bbc2430010000        MOV R15,qword ptr [RSP + 0x130]
00e8c12d  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e8c135  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e8c13d  0f1f00                  NOP dword ptr [RAX]
00e8c140  e9bdfeffff              JMP 0x00e8c002
00e8c145  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8c14d  4983c110                ADD R9,0x10
00e8c151  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e8c159  48ffc1                  INC RCX
00e8c15c  4889da                  MOV RDX,RBX
00e8c15f  4889c6                  MOV RSI,RAX
00e8c162  4c89c8                  MOV RAX,R9
00e8c165  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e8c16d  4839cb                  CMP RBX,RCX
00e8c170  0f8ed5020000            JLE 0x00e8c44b
00e8c176  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e8c17e  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e8c186  4c8d4bff                LEA R9,[RBX + -0x1]
00e8c18a  488b38                  MOV RDI,qword ptr [RAX]
00e8c18d  4c8b5008                MOV R10,qword ptr [RAX + 0x8]
00e8c191  4c39c9                  CMP RCX,R9
00e8c194  7512                    JNZ 0x00e8c1a8
00e8c196  31c0                    XOR EAX,EAX
00e8c198  4889f3                  MOV RBX,RSI
00e8c19b  4889d1                  MOV RCX,RDX
00e8c19e  4c89d6                  MOV RSI,R10
00e8c1a1  e8dad25cff              CALL 0x00459480
00e8c1a6  eb9d                    JMP 0x00e8c145
00e8c1a8  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e8c1b0  4889b42448030000        MOV qword ptr [RSP + 0x348],RSI
00e8c1b8  90                      NOP
00e8c1b9  4889f8                  MOV RAX,RDI
00e8c1bc  4c89d3                  MOV RBX,R10
00e8c1bf  488d0d35cc2500          LEA RCX,[0x10e8dfb]
00e8c1c6  bf02000000              MOV EDI,0x2
00e8c1cb  31f6                    XOR ESI,ESI
00e8c1cd  49c7c0ffffffff          MOV R8,-0x1
00e8c1d4  e8675568ff              CALL 0x00511740
00e8c1d9  4883fb02                CMP RBX,0x2
00e8c1dd  7415                    JZ 0x00e8c1f4
00e8c1df  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00e8c1e7  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00e8c1ef  e951ffffff              JMP 0x00e8c145
00e8c1f4  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e8c1fc  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e8c204  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e8c20c  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e8c210  488b7818                MOV RDI,qword ptr [RAX + 0x18]
00e8c214  488d9c2468050000        LEA RBX,[RSP + 0x568]
00e8c21c  488d057d021000          LEA RAX,[0xf8c4a0]
00e8c223  e838bc58ff              CALL 0x00417e60
00e8c228  c60001                  MOV byte ptr [RAX],0x1
00e8c22b  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e8c233  488b7818                MOV RDI,qword ptr [RAX + 0x18]
00e8c237  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e8c23b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8c240  4883ff09                CMP RDI,0x9
00e8c244  753f                    JNZ 0x00e8c285
00e8c246  48ba23636f6e74657874    MOV RDX,0x747865746e6f6323
00e8c250  483911                  CMP qword ptr [RCX],RDX
00e8c253  7530                    JNZ 0x00e8c285
00e8c255  80790823                CMP byte ptr [RCX + 0x8],0x23
00e8c259  752a                    JNZ 0x00e8c285
00e8c25b  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00e8c263  833d76d3400100          CMP dword ptr [0x022995e0],0x0
00e8c26a  740c                    JZ 0x00e8c278
00e8c26c  4c8b4010                MOV R8,qword ptr [RAX + 0x10]
00e8c270  e82b7a5eff              CALL 0x00473ca0
00e8c275  4d8903                  MOV qword ptr [R11],R8
00e8c278  4c8d05d9ec2600          LEA R8,[0x10faf58]
00e8c27f  4c894010                MOV qword ptr [RAX + 0x10],R8
00e8c283  eb48                    JMP 0x00e8c2cd
00e8c285  488d05d4ff0f00          LEA RAX,[0xf8c260]
00e8c28c  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8c294  e8e7b758ff              CALL 0x00417a80
00e8c299  84db                    TEST BL,BL
00e8c29b  746d                    JZ 0x00e8c30a
00e8c29d  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8c2a1  4c8b00                  MOV R8,qword ptr [RAX]
00e8c2a4  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e8c2ac  48895018                MOV qword ptr [RAX + 0x18],RDX
00e8c2b0  833d29d3400100          CMP dword ptr [0x022995e0],0x0
00e8c2b7  7410                    JZ 0x00e8c2c9
00e8c2b9  e8027a5eff              CALL 0x00473cc0
00e8c2be  4d8903                  MOV qword ptr [R11],R8
00e8c2c1  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e8c2c5  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8c2c9  4c894010                MOV qword ptr [RAX + 0x10],R8
00e8c2cd  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e8c2d5  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e8c2dd  31ff                    XOR EDI,EDI
00e8c2df  31f6                    XOR ESI,ESI
00e8c2e1  e85a5c68ff              CALL 0x00511f40
00e8c2e6  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e8c2ee  4889c7                  MOV RDI,RAX
00e8c2f1  4889de                  MOV RSI,RBX
00e8c2f4  31c0                    XOR EAX,EAX
00e8c2f6  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00e8c2fe  6690                    NOP
00e8c300  e87bd15cff              CALL 0x00459480
00e8c305  e93bfeffff              JMP 0x00e8c145
00e8c30a  488d050f000c00          LEA RAX,[0xf4c320]
00e8c311  e86a6058ff              CALL 0x00412380
00e8c316  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00e8c31e  488d0d9be10a00          LEA RCX,[0xf3a4c0]
00e8c325  488908                  MOV qword ptr [RAX],RCX
00e8c328  488d151158c600          LEA RDX,[0x1af1b40]
00e8c32f  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8c333  488b942490030000        MOV RDX,qword ptr [RSP + 0x390]
00e8c33b  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00e8c343  488b741310              MOV RSI,qword ptr [RBX + RDX*0x1 + 0x10]
00e8c348  488b5c1318              MOV RBX,qword ptr [RBX + RDX*0x1 + 0x18]
00e8c34d  4889f0                  MOV RAX,RSI
00e8c350  e8cb3958ff              CALL 0x0040fd20
00e8c355  488d0d64e10a00          LEA RCX,[0xf3a4c0]
00e8c35c  488b942418040000        MOV RDX,qword ptr [RSP + 0x418]
00e8c364  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8c368  833d71d2400100          CMP dword ptr [0x022995e0],0x0
00e8c36f  7410                    JZ 0x00e8c381
00e8c371  e84a795eff              CALL 0x00473cc0
00e8c376  498903                  MOV qword ptr [R11],RAX
00e8c379  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8c37d  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8c381  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8c385  488b8424100c0000        MOV RAX,qword ptr [RSP + 0xc10]
00e8c38d  488b9c24180c0000        MOV RBX,qword ptr [RSP + 0xc18]
00e8c395  4889d1                  MOV RCX,RDX
00e8c398  bf02000000              MOV EDI,0x2
00e8c39d  4889fe                  MOV RSI,RDI
00e8c3a0  e8fbfae8ff              CALL 0x00d1bea0
00e8c3a5  e876bebcff              CALL 0x00a58220
00e8c3aa  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e8c3b2  488d05c7971700          LEA RAX,[0x1005b80]
00e8c3b9  e8c25f58ff              CALL 0x00412380
00e8c3be  48c740081b000000        MOV qword ptr [RAX + 0x8],0x1b
00e8c3c6  488d1540042800          LEA RDX,[0x110c80d]
00e8c3cd  488910                  MOV qword ptr [RAX],RDX
00e8c3d0  833d09d2400100          CMP dword ptr [0x022995e0],0x0
00e8c3d7  750a                    JNZ 0x00e8c3e3
00e8c3d9  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8c3e1  eb10                    JMP 0x00e8c3f3
00e8c3e3  e8b8785eff              CALL 0x00473ca0
00e8c3e8  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8c3f0  498913                  MOV qword ptr [R11],RDX
00e8c3f3  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8c3f7  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8c3ff  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8c407  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8c40f  488db42460090000        LEA RSI,[RSP + 0x960]
00e8c417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8c420  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8c425  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8c42a  e8eb815eff              CALL 0x0047461a
00e8c42f  488b6d00                MOV RBP,qword ptr [RBP]
00e8c433  4889c3                  MOV RBX,RAX
00e8c436  b980270000              MOV ECX,0x2780
00e8c43b  488d05dea0c600          LEA RAX,[0x1af6520]
00e8c442  4881c448090000          ADD RSP,0x948
00e8c449  5d                      POP RBP
00e8c44a  c3                      RET
00e8c44b  488b8c2470090000        MOV RCX,qword ptr [RSP + 0x970]
00e8c453  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e8c45b  4889f0                  MOV RAX,RSI
00e8c45e  4889d3                  MOV RBX,RDX
00e8c461  e8ba3858ff              CALL 0x0040fd20
00e8c466  488b8c2470090000        MOV RCX,qword ptr [RSP + 0x970]
00e8c46e  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8c476  488d72ff                LEA RSI,[RDX + -0x1]
00e8c47a  4839f1                  CMP RCX,RSI
00e8c47d  7656                    JBE 0x00e8c4d5
00e8c47f  488b8c2468090000        MOV RCX,qword ptr [RSP + 0x968]
00e8c487  486bd270                IMUL RDX,RDX,0x70
00e8c48b  488d352ee00a00          LEA RSI,[0xf3a4c0]
00e8c492  4889740aa0              MOV qword ptr [RDX + RCX*0x1 + -0x60],RSI
00e8c497  833d42d1400100          CMP dword ptr [0x022995e0],0x0
00e8c49e  6690                    NOP
00e8c4a0  750d                    JNZ 0x00e8c4af
00e8c4a2  0fb6bc24200c0000        MOVZX EDI,byte ptr [RSP + 0xc20]
00e8c4aa  4084ff                  TEST DIL,DIL
00e8c4ad  eb1c                    JMP 0x00e8c4cb
00e8c4af  e80c785eff              CALL 0x00473cc0
00e8c4b4  498903                  MOV qword ptr [R11],RAX
00e8c4b7  488b7c0aa8              MOV RDI,qword ptr [RDX + RCX*0x1 + -0x58]
00e8c4bc  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e8c4c0  0fb6bc24200c0000        MOVZX EDI,byte ptr [RSP + 0xc20]
00e8c4c8  4084ff                  TEST DIL,DIL
00e8c4cb  4889440aa8              MOV qword ptr [RDX + RCX*0x1 + -0x58],RAX
00e8c4d0  e950fcffff              JMP 0x00e8c125
00e8c4d5  4889f0                  MOV RAX,RSI
00e8c4d8  e8837b5eff              CALL 0x00474060
00e8c4dd  4983c010                ADD R8,0x10
00e8c4e1  48ffc1                  INC RCX
00e8c4e4  4839d1                  CMP RCX,RDX
00e8c4e7  0f8d24010000            JGE 0x00e8c611
00e8c4ed  4d8b08                  MOV R9,qword ptr [R8]
00e8c4f0  4d85c9                  TEST R9,R9
00e8c4f3  0f840c010000            JZ 0x00e8c605
00e8c4f9  4c89842420040000        MOV qword ptr [RSP + 0x420],R8
00e8c501  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e8c509  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e8c50d  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e8c511  4181fab8cd7807          CMP R10D,0x778cdb8
00e8c518  7566                    JNZ 0x00e8c580
00e8c51a  4c8d159fdf0a00          LEA R10,[0xf3a4c0]
00e8c521  4d39d1                  CMP R9,R10
00e8c524  7546                    JNZ 0x00e8c56c
00e8c526  498b3b                  MOV RDI,qword ptr [R11]
00e8c529  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e8c52d  31c0                    XOR EAX,EAX
00e8c52f  4889d9                  MOV RCX,RBX
00e8c532  4889f3                  MOV RBX,RSI
00e8c535  4889d6                  MOV RSI,RDX
00e8c538  e843cf5cff              CALL 0x00459480
00e8c53d  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e8c545  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8c54d  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8c555  4c8d15a4021000          LEA R10,[0xf8c800]
00e8c55c  4889c6                  MOV RSI,RAX
00e8c55f  488b842458040000        MOV RAX,qword ptr [RSP + 0x458]
00e8c567  e971ffffff              JMP 0x00e8c4dd
00e8c56c  4c8d158d021000          LEA R10,[0xf8c800]
00e8c573  e965ffffff              JMP 0x00e8c4dd
00e8c580  4181faa495a138          CMP R10D,0x38a195a4
00e8c587  756f                    JNZ 0x00e8c5f8
00e8c589  4c8d1570021000          LEA R10,[0xf8c800]
00e8c590  4d39d1                  CMP R9,R10
00e8c593  0f8544ffffff            JNZ 0x00e8c4dd
00e8c599  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e8c5a1  4889b424a8030000        MOV qword ptr [RSP + 0x3a8],RSI
00e8c5a9  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8c5b1  488d7fe0                LEA RDI,[RDI + -0x20]
00e8c5b5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8c5be  6690                    NOP
00e8c5c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8c5c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8c5ca  e8bc7d5eff              CALL 0x0047438b
00e8c5cf  488b6d00                MOV RBP,qword ptr [RBP]
00e8c5d3  4c89d0                  MOV RAX,R10
00e8c5d6  4c89db                  MOV RBX,R11
00e8c5d9  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8c5e1  e8da7b58ff              CALL 0x004141c0
00e8c5e6  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e8c5ee  488b8c24a8030000        MOV RCX,qword ptr [RSP + 0x3a8]
00e8c5f6  eb51                    JMP 0x00e8c649
00e8c5f8  4c8d1501021000          LEA R10,[0xf8c800]
00e8c5ff  90                      NOP
00e8c600  e9d8feffff              JMP 0x00e8c4dd
00e8c605  4c8d15f4011000          LEA R10,[0xf8c800]
00e8c60c  e9ccfeffff              JMP 0x00e8c4dd
00e8c611  4889df                  MOV RDI,RBX
00e8c614  4889f2                  MOV RDX,RSI
00e8c617  e902f1ffff              JMP 0x00e8b71e
00e8c61c  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8c624  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8c62c  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8c634  e8277e58ff              CALL 0x00414460
00e8c639  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8c641  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8c649  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8c652  745e                    JZ 0x00e8c6b2
00e8c654  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8c65c  4c8b02                  MOV R8,qword ptr [RDX]
00e8c65f  90                      NOP
00e8c660  4d85c0                  TEST R8,R8
00e8c663  7442                    JZ 0x00e8c6a7
00e8c665  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8c66d  7526                    JNZ 0x00e8c695
00e8c66f  4c8d0d4ade0a00          LEA R9,[0xf3a4c0]
00e8c676  4d39c8                  CMP R8,R9
00e8c679  7521                    JNZ 0x00e8c69c
00e8c67b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8c67f  488b3a                  MOV RDI,qword ptr [RDX]
00e8c682  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8c686  4889cb                  MOV RBX,RCX
00e8c689  4889c1                  MOV RCX,RAX
00e8c68c  31c0                    XOR EAX,EAX
00e8c68e  e8edcd5cff              CALL 0x00459480
00e8c693  eb87                    JMP 0x00e8c61c
00e8c695  4c8d0d24de0a00          LEA R9,[0xf3a4c0]
00e8c69c  4889c3                  MOV RBX,RAX
00e8c69f  4889c8                  MOV RAX,RCX
00e8c6a2  e975ffffff              JMP 0x00e8c61c
00e8c6a7  4889c3                  MOV RBX,RAX
00e8c6aa  4889c8                  MOV RAX,RCX
00e8c6ad  e96affffff              JMP 0x00e8c61c
00e8c6b2  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8c6ba  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8c6c2  4c8d1537011000          LEA R10,[0xf8c800]
00e8c6c9  4889c3                  MOV RBX,RAX
00e8c6cc  4889ce                  MOV RSI,RCX
00e8c6cf  488b842458040000        MOV RAX,qword ptr [RSP + 0x458]
00e8c6d7  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e8c6df  90                      NOP
00e8c6e0  e9f8fdffff              JMP 0x00e8c4dd
00e8c6e5  4889d0                  MOV RAX,RDX
00e8c6e8  e873795eff              CALL 0x00474060
00e8c6ed  488d842448020000        LEA RAX,[RSP + 0x248]
00e8c6f5  4c89c3                  MOV RBX,R8
00e8c6f8  4889f9                  MOV RCX,RDI
00e8c6fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8c700  e8bbd25cff              CALL 0x004599c0
00e8c705  e896ec69ff              CALL 0x0052b3a0
00e8c70a  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8c712  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e8c71a  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e8c722  89c6                    MOV ESI,EAX
00e8c724  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8c72c  e93eefffff              JMP 0x00e8b66f
00e8c731  4983c210                ADD R10,0x10
00e8c735  48ffc6                  INC RSI
00e8c738  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e8c740  4c39c6                  CMP RSI,R8
00e8c743  0f8d48010000            JGE 0x00e8c891
00e8c749  4d8b22                  MOV R12,qword ptr [R10]
00e8c74c  4d85e4                  TEST R12,R12
00e8c74f  0f8430010000            JZ 0x00e8c885
00e8c755  4c89942420040000        MOV qword ptr [RSP + 0x420],R10
00e8c75d  4889b42430020000        MOV qword ptr [RSP + 0x230],RSI
00e8c765  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e8c76a  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e8c76e  4181fdb8cd7807          CMP R13D,0x778cdb8
00e8c775  0f8585000000            JNZ 0x00e8c800
00e8c77b  4c8d2d3edd0a00          LEA R13,[0xf3a4c0]
00e8c782  4d39ec                  CMP R12,R13
00e8c785  7568                    JNZ 0x00e8c7ef
00e8c787  498b17                  MOV RDX,qword ptr [R15]
00e8c78a  498b7708                MOV RSI,qword ptr [R15 + 0x8]
00e8c78e  31c0                    XOR EAX,EAX
00e8c790  4c89db                  MOV RBX,R11
00e8c793  4889f9                  MOV RCX,RDI
00e8c796  4889d7                  MOV RDI,RDX
00e8c799  e8e2cc5cff              CALL 0x00459480
00e8c79e  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8c7a6  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e8c7ae  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e8c7b6  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8c7be  4c8d0d1bd80900          LEA R9,[0xf29fe0]
00e8c7c5  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e8c7cd  4c8d2d2c001000          LEA R13,[0xf8c800]
00e8c7d4  4889df                  MOV RDI,RBX
00e8c7d7  4989c3                  MOV R11,RAX
00e8c7da  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8c7e2  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e8c7ea  e942ffffff              JMP 0x00e8c731
00e8c7ef  4c8d2d0a001000          LEA R13,[0xf8c800]
00e8c7f6  e936ffffff              JMP 0x00e8c731
00e8c800  4181fda495a138          CMP R13D,0x38a195a4
00e8c807  756f                    JNZ 0x00e8c878
00e8c809  4c8d2df0ff0f00          LEA R13,[0xf8c800]
00e8c810  4d39ec                  CMP R12,R13
00e8c813  0f8518ffffff            JNZ 0x00e8c731
00e8c819  4889bc24c0010000        MOV qword ptr [RSP + 0x1c0],RDI
00e8c821  4c899c24b0030000        MOV qword ptr [RSP + 0x3b0],R11
00e8c829  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8c831  488d7fe0                LEA RDI,[RDI + -0x20]
00e8c835  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8c83e  6690                    NOP
00e8c840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8c845  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8c84a  e83c7b5eff              CALL 0x0047438b
00e8c84f  488b6d00                MOV RBP,qword ptr [RBP]
00e8c853  4c89e8                  MOV RAX,R13
00e8c856  4c89fb                  MOV RBX,R15
00e8c859  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8c861  e85a7958ff              CALL 0x004141c0
00e8c866  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e8c86e  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00e8c876  eb4e                    JMP 0x00e8c8c6
00e8c878  4c8d2d81ff0f00          LEA R13,[0xf8c800]
00e8c87f  90                      NOP
00e8c880  e9acfeffff              JMP 0x00e8c731
00e8c885  4c8d2d74ff0f00          LEA R13,[0xf8c800]
00e8c88c  e9a0feffff              JMP 0x00e8c731
00e8c891  4d89d8                  MOV R8,R11
00e8c894  e954feffff              JMP 0x00e8c6ed
00e8c899  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8c8a1  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8c8a9  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8c8b1  e8aa7b58ff              CALL 0x00414460
00e8c8b6  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8c8be  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8c8c6  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8c8cf  7461                    JZ 0x00e8c932
00e8c8d1  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8c8d9  4c8b02                  MOV R8,qword ptr [RDX]
00e8c8dc  0f1f4000                NOP dword ptr [RAX]
00e8c8e0  4d85c0                  TEST R8,R8
00e8c8e3  7442                    JZ 0x00e8c927
00e8c8e5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8c8ed  7526                    JNZ 0x00e8c915
00e8c8ef  4c8d0dcadb0a00          LEA R9,[0xf3a4c0]
00e8c8f6  4d39c8                  CMP R8,R9
00e8c8f9  7521                    JNZ 0x00e8c91c
00e8c8fb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8c8ff  488b3a                  MOV RDI,qword ptr [RDX]
00e8c902  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8c906  4889cb                  MOV RBX,RCX
00e8c909  4889c1                  MOV RCX,RAX
00e8c90c  31c0                    XOR EAX,EAX
00e8c90e  e86dcb5cff              CALL 0x00459480
00e8c913  eb84                    JMP 0x00e8c899
00e8c915  4c8d0da4db0a00          LEA R9,[0xf3a4c0]
00e8c91c  4889c3                  MOV RBX,RAX
00e8c91f  4889c8                  MOV RAX,RCX
00e8c922  e972ffffff              JMP 0x00e8c899
00e8c927  4889c3                  MOV RBX,RAX
00e8c92a  4889c8                  MOV RAX,RCX
00e8c92d  e967ffffff              JMP 0x00e8c899
00e8c932  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e8c93a  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e8c942  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e8c94a  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8c952  4c8d0d87d60900          LEA R9,[0xf29fe0]
00e8c959  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e8c961  4c8d2d98fe0f00          LEA R13,[0xf8c800]
00e8c968  4889c7                  MOV RDI,RAX
00e8c96b  4989cb                  MOV R11,RCX
00e8c96e  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8c976  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8c97e  6690                    NOP
00e8c980  e9acfdffff              JMP 0x00e8c731
00e8c985  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e8c98d  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00e8c995  4889c6                  MOV RSI,RAX
00e8c998  4889c8                  MOV RAX,RCX
00e8c99b  4889f3                  MOV RBX,RSI
00e8c99e  6690                    NOP
00e8c9a0  e87b3358ff              CALL 0x0040fd20
00e8c9a5  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8c9ae  0f861b020000            JBE 0x00e8cbcf
00e8c9b4  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8c9bc  4c8d05fdda0a00          LEA R8,[0xf3a4c0]
00e8c9c3  4c894210                MOV qword ptr [RDX + 0x10],R8
00e8c9c7  833d12cc400100          CMP dword ptr [0x022995e0],0x0
00e8c9ce  7410                    JZ 0x00e8c9e0
00e8c9d0  e8eb725eff              CALL 0x00473cc0
00e8c9d5  498903                  MOV qword ptr [R11],RAX
00e8c9d8  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e8c9dc  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e8c9e0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8c9e4  4883bc247009000000      CMP qword ptr [RSP + 0x970],0x0
00e8c9ed  0f86d2010000            JBE 0x00e8cbc5
00e8c9f3  488b942468090000        MOV RDX,qword ptr [RSP + 0x968]
00e8c9fb  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e8c9ff  90                      NOP
00e8ca00  4c39c0                  CMP RAX,R8
00e8ca03  740f                    JZ 0x00e8ca14
00e8ca05  0fb69424200c0000        MOVZX EDX,byte ptr [RSP + 0xc20]
00e8ca0d  84d2                    TEST DL,DL
00e8ca0f  e97f000000              JMP 0x00e8ca93
00e8ca14  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e8ca18  488d0d714ac600          LEA RCX,[0x1af1490]
00e8ca1f  90                      NOP
00e8ca20  e89bbe57ff              CALL 0x004088c0
00e8ca25  84c0                    TEST AL,AL
00e8ca27  7459                    JZ 0x00e8ca82
00e8ca29  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e8ca31  4883fa01                CMP RDX,0x1
00e8ca35  0f8279010000            JC 0x00e8cbb4
00e8ca3b  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e8ca43  49ffc8                  DEC R8
00e8ca46  48ffca                  DEC RDX
00e8ca49  4d89c1                  MOV R9,R8
00e8ca4c  49f7d8                  NEG R8
00e8ca4f  49c1f83f                SAR R8,0x3f
00e8ca53  4183e070                AND R8D,0x70
00e8ca57  4c01842468090000        ADD qword ptr [RSP + 0x968],R8
00e8ca5f  4889942470090000        MOV qword ptr [RSP + 0x970],RDX
00e8ca67  4c898c2478090000        MOV qword ptr [RSP + 0x978],R9
00e8ca6f  0fb69424200c0000        MOVZX EDX,byte ptr [RSP + 0xc20]
00e8ca77  84d2                    TEST DL,DL
00e8ca79  4c8d0540da0a00          LEA R8,[0xf3a4c0]
00e8ca80  eb11                    JMP 0x00e8ca93
00e8ca82  0fb69424200c0000        MOVZX EDX,byte ptr [RSP + 0xc20]
00e8ca8a  84d2                    TEST DL,DL
00e8ca8c  4c8d052dda0a00          LEA R8,[0xf3a4c0]
00e8ca93  0f8506010000            JNZ 0x00e8cb9f
00e8ca99  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e8caa1  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00e8caa9  e8723258ff              CALL 0x0040fd20
00e8caae  488b8c24100c0000        MOV RCX,qword ptr [RSP + 0xc10]
00e8cab6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8cabd  488d1d82922700          LEA RBX,[0x1105d46]
00e8cac4  488d3df5d90a00          LEA RDI,[0xf3a4c0]
00e8cacb  4889c6                  MOV RSI,RAX
00e8cace  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8cad6  b916000000              MOV ECX,0x16
00e8cadb  ffd2                    CALL RDX
00e8cadd  488b8c24c0040000        MOV RCX,qword ptr [RSP + 0x4c0]
00e8cae5  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e8caed  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e8caf5  31c0                    XOR EAX,EAX
00e8caf7  eb07                    JMP 0x00e8cb00
00e8caf9  4883c118                ADD RCX,0x18
00e8cafd  48ffc0                  INC RAX
00e8cb00  4839d0                  CMP RAX,RDX
00e8cb03  0f8d87000000            JGE 0x00e8cb90
00e8cb09  4c8b01                  MOV R8,qword ptr [RCX]
00e8cb0c  4d85c0                  TEST R8,R8
00e8cb0f  74e8                    JZ 0x00e8caf9
00e8cb11  49833800                CMP qword ptr [R8],0x0
00e8cb15  75e2                    JNZ 0x00e8caf9
00e8cb17  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e8cb1f  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8cb27  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e8cb2b  488b7110                MOV RSI,qword ptr [RCX + 0x10]
00e8cb2f  31c0                    XOR EAX,EAX
00e8cb31  488d1df0fc2700          LEA RBX,[0x110c828]
00e8cb38  b91b000000              MOV ECX,0x1b
00e8cb3d  0f1f00                  NOP dword ptr [RAX]
00e8cb40  e83bc95cff              CALL 0x00459480
00e8cb45  488b9424100c0000        MOV RDX,qword ptr [RSP + 0xc10]
00e8cb4d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e8cb54  4889d9                  MOV RCX,RBX
00e8cb57  488d3da2d90a00          LEA RDI,[0xf3a500]
00e8cb5e  488d355b5f3801          LEA RSI,[0x2212ac0]
00e8cb65  4889c3                  MOV RBX,RAX
00e8cb68  488b8424180c0000        MOV RAX,qword ptr [RSP + 0xc18]
00e8cb70  41ffd0                  CALL R8
00e8cb73  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8cb7b  488b8c2420040000        MOV RCX,qword ptr [RSP + 0x420]
00e8cb83  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8cb8b  e969ffffff              JMP 0x00e8caf9
00e8cb90  0fb69424200c0000        MOVZX EDX,byte ptr [RSP + 0xc20]
00e8cb98  4c8d0521d90a00          LEA R8,[0xf3a4c0]
00e8cb9f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e8cba7  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e8cbaf  e9c0e9ffff              JMP 0x00e8b574
00e8cbb4  b801000000              MOV EAX,0x1
00e8cbb9  31c9                    XOR ECX,ECX
00e8cbbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8cbc0  e85b755eff              CALL 0x00474120
00e8cbc5  31c0                    XOR EAX,EAX
00e8cbc7  4889c1                  MOV RCX,RAX
00e8cbca  e891745eff              CALL 0x00474060
00e8cbcf  31c0                    XOR EAX,EAX
00e8cbd1  4889c1                  MOV RCX,RAX
00e8cbd4  e887745eff              CALL 0x00474060
00e8cbd9  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e8cbe1  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e8cbe9  e997fdffff              JMP 0x00e8c985
00e8cbee  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8cbf6  4983c110                ADD R9,0x10
00e8cbfa  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e8cc02  48ffc1                  INC RCX
00e8cc05  4889da                  MOV RDX,RBX
00e8cc08  4889c6                  MOV RSI,RAX
00e8cc0b  4c89c8                  MOV RAX,R9
00e8cc0e  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e8cc16  4839cb                  CMP RBX,RCX
00e8cc19  0f8ecc020000            JLE 0x00e8ceeb
00e8cc1f  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e8cc27  4889842420040000        MOV qword ptr [RSP + 0x420],RAX
00e8cc2f  4c8d4bff                LEA R9,[RBX + -0x1]
00e8cc33  488b38                  MOV RDI,qword ptr [RAX]
00e8cc36  4c8b5008                MOV R10,qword ptr [RAX + 0x8]
00e8cc3a  4c39c9                  CMP RCX,R9
00e8cc3d  7512                    JNZ 0x00e8cc51
00e8cc3f  31c0                    XOR EAX,EAX
00e8cc41  4889f3                  MOV RBX,RSI
00e8cc44  4889d1                  MOV RCX,RDX
00e8cc47  4c89d6                  MOV RSI,R10
00e8cc4a  e831c85cff              CALL 0x00459480
00e8cc4f  eb9d                    JMP 0x00e8cbee
00e8cc51  4889942468010000        MOV qword ptr [RSP + 0x168],RDX
00e8cc59  4889b42450030000        MOV qword ptr [RSP + 0x350],RSI
00e8cc61  90                      NOP
00e8cc62  4889f8                  MOV RAX,RDI
00e8cc65  4c89d3                  MOV RBX,R10
00e8cc68  488d0d8cc12500          LEA RCX,[0x10e8dfb]
00e8cc6f  bf02000000              MOV EDI,0x2
00e8cc74  31f6                    XOR ESI,ESI
00e8cc76  49c7c0ffffffff          MOV R8,-0x1
00e8cc7d  0f1f00                  NOP dword ptr [RAX]
00e8cc80  e8bb4a68ff              CALL 0x00511740
00e8cc85  4883fb02                CMP RBX,0x2
00e8cc89  741a                    JZ 0x00e8cca5
00e8cc8b  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e8cc93  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e8cc9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8cca0  e949ffffff              JMP 0x00e8cbee
00e8cca5  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e8ccad  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e8ccb5  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e8ccbd  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e8ccc1  488b7818                MOV RDI,qword ptr [RAX + 0x18]
00e8ccc5  488d9c2438050000        LEA RBX,[RSP + 0x538]
00e8cccd  488d05ccf70f00          LEA RAX,[0xf8c4a0]
00e8ccd4  e887b158ff              CALL 0x00417e60
00e8ccd9  c60001                  MOV byte ptr [RAX],0x1
00e8ccdc  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e8cce4  488b7818                MOV RDI,qword ptr [RAX + 0x18]
00e8cce8  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e8ccec  4883ff09                CMP RDI,0x9
00e8ccf0  7543                    JNZ 0x00e8cd35
00e8ccf2  48ba23636f6e74657874    MOV RDX,0x747865746e6f6323
00e8ccfc  0f1f4000                NOP dword ptr [RAX]
00e8cd00  483911                  CMP qword ptr [RCX],RDX
00e8cd03  7530                    JNZ 0x00e8cd35
00e8cd05  80790823                CMP byte ptr [RCX + 0x8],0x23
00e8cd09  752a                    JNZ 0x00e8cd35
00e8cd0b  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00e8cd13  833dc6c8400100          CMP dword ptr [0x022995e0],0x0
00e8cd1a  740c                    JZ 0x00e8cd28
00e8cd1c  4c8b4010                MOV R8,qword ptr [RAX + 0x10]
00e8cd20  e87b6f5eff              CALL 0x00473ca0
00e8cd25  4d8903                  MOV qword ptr [R11],R8
00e8cd28  4c8d0529e22600          LEA R8,[0x10faf58]
00e8cd2f  4c894010                MOV qword ptr [RAX + 0x10],R8
00e8cd33  eb48                    JMP 0x00e8cd7d
00e8cd35  488d0524f50f00          LEA RAX,[0xf8c260]
00e8cd3c  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8cd44  e837ad58ff              CALL 0x00417a80
00e8cd49  84db                    TEST BL,BL
00e8cd4b  746b                    JZ 0x00e8cdb8
00e8cd4d  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e8cd51  4c8b00                  MOV R8,qword ptr [RAX]
00e8cd54  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e8cd5c  48895018                MOV qword ptr [RAX + 0x18],RDX
00e8cd60  833d79c8400100          CMP dword ptr [0x022995e0],0x0
00e8cd67  7410                    JZ 0x00e8cd79
00e8cd69  e8526f5eff              CALL 0x00473cc0
00e8cd6e  4d8903                  MOV qword ptr [R11],R8
00e8cd71  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e8cd75  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8cd79  4c894010                MOV qword ptr [RAX + 0x10],R8
00e8cd7d  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e8cd85  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e8cd8d  31ff                    XOR EDI,EDI
00e8cd8f  31f6                    XOR ESI,ESI
00e8cd91  e8aa5168ff              CALL 0x00511f40
00e8cd96  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e8cd9e  4889c7                  MOV RDI,RAX
00e8cda1  4889de                  MOV RSI,RBX
00e8cda4  31c0                    XOR EAX,EAX
00e8cda6  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e8cdae  e8cdc65cff              CALL 0x00459480
00e8cdb3  e936feffff              JMP 0x00e8cbee
00e8cdb8  488d0561f50b00          LEA RAX,[0xf4c320]
00e8cdbf  90                      NOP
00e8cdc0  e8bb5558ff              CALL 0x00412380
00e8cdc5  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e8cdcd  488d0decd60a00          LEA RCX,[0xf3a4c0]
00e8cdd4  488908                  MOV qword ptr [RAX],RCX
00e8cdd7  488d15624dc600          LEA RDX,[0x1af1b40]
00e8cdde  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8cde2  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e8cdea  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e8cdee  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e8cdf2  4889d8                  MOV RAX,RBX
00e8cdf5  4889d3                  MOV RBX,RDX
00e8cdf8  e8232f58ff              CALL 0x0040fd20
00e8cdfd  488d0dbcd60a00          LEA RCX,[0xf3a4c0]
00e8ce04  488b942408040000        MOV RDX,qword ptr [RSP + 0x408]
00e8ce0c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8ce10  833dc9c7400100          CMP dword ptr [0x022995e0],0x0
00e8ce17  7410                    JZ 0x00e8ce29
00e8ce19  e8a26e5eff              CALL 0x00473cc0
00e8ce1e  498903                  MOV qword ptr [R11],RAX
00e8ce21  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8ce25  4d894308                MOV qword ptr [R11 + 0x8],R8
00e8ce29  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8ce2d  488b8424100c0000        MOV RAX,qword ptr [RSP + 0xc10]
00e8ce35  488b9c24180c0000        MOV RBX,qword ptr [RSP + 0xc18]
00e8ce3d  4889d1                  MOV RCX,RDX
00e8ce40  bf02000000              MOV EDI,0x2
00e8ce45  4889fe                  MOV RSI,RDI
00e8ce48  e853f0e8ff              CALL 0x00d1bea0
00e8ce4d  e8ceb3bcff              CALL 0x00a58220
00e8ce52  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e8ce5a  488d051f8d1700          LEA RAX,[0x1005b80]
00e8ce61  e81a5558ff              CALL 0x00412380
00e8ce66  48c740081b000000        MOV qword ptr [RAX + 0x8],0x1b
00e8ce6e  488d1598f92700          LEA RDX,[0x110c80d]
00e8ce75  488910                  MOV qword ptr [RAX],RDX
00e8ce78  833d61c7400100          CMP dword ptr [0x022995e0],0x0
00e8ce7f  90                      NOP
00e8ce80  750a                    JNZ 0x00e8ce8c
00e8ce82  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8ce8a  eb10                    JMP 0x00e8ce9c
00e8ce8c  e80f6e5eff              CALL 0x00473ca0
00e8ce91  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e8ce99  498913                  MOV qword ptr [R11],RDX
00e8ce9c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8cea0  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e8cea8  48899424b00a0000        MOV qword ptr [RSP + 0xab0],RDX
00e8ceb0  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e8ceb8  488db42460090000        LEA RSI,[RSP + 0x960]
00e8cec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8cec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8ceca  e84b775eff              CALL 0x0047461a
00e8cecf  488b6d00                MOV RBP,qword ptr [RBP]
00e8ced3  4889c3                  MOV RBX,RAX
00e8ced6  b980270000              MOV ECX,0x2780
00e8cedb  488d053e96c600          LEA RAX,[0x1af6520]
00e8cee2  4881c448090000          ADD RSP,0x948
00e8cee9  5d                      POP RBP
00e8ceea  c3                      RET
00e8ceeb  4889d0                  MOV RAX,RDX
00e8ceee  4889f1                  MOV RCX,RSI
00e8cef1  e9e3fcffff              JMP 0x00e8cbd9
00e8cef6  4983c010                ADD R8,0x10
00e8cefa  48ffc1                  INC RCX
00e8cefd  0f1f00                  NOP dword ptr [RAX]
00e8cf00  4839d1                  CMP RCX,RDX
00e8cf03  0f8d28010000            JGE 0x00e8d031
00e8cf09  4d8b10                  MOV R10,qword ptr [R8]
00e8cf0c  4d85d2                  TEST R10,R10
00e8cf0f  0f8410010000            JZ 0x00e8d025
00e8cf15  4c89842420040000        MOV qword ptr [RSP + 0x420],R8
00e8cf1d  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e8cf25  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8cf29  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e8cf2d  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8cf34  756f                    JNZ 0x00e8cfa5
00e8cf36  4c8d1d83d50a00          LEA R11,[0xf3a4c0]
00e8cf3d  0f1f00                  NOP dword ptr [RAX]
00e8cf40  4d39da                  CMP R10,R11
00e8cf43  754f                    JNZ 0x00e8cf94
00e8cf45  498b3c24                MOV RDI,qword ptr [R12]
00e8cf49  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e8cf4e  31c0                    XOR EAX,EAX
00e8cf50  4889d9                  MOV RCX,RBX
00e8cf53  4889f3                  MOV RBX,RSI
00e8cf56  4889d6                  MOV RSI,RDX
00e8cf59  e822c55cff              CALL 0x00459480
00e8cf5e  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e8cf66  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8cf6e  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8cf76  4c8d0d63d00900          LEA R9,[0xf29fe0]
00e8cf7d  4c8d1d7cf80f00          LEA R11,[0xf8c800]
00e8cf84  4889c6                  MOV RSI,RAX
00e8cf87  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e8cf8f  e962ffffff              JMP 0x00e8cef6
00e8cf94  4c8d1d65f80f00          LEA R11,[0xf8c800]
00e8cf9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8cfa0  e951ffffff              JMP 0x00e8cef6
00e8cfa5  4181fba495a138          CMP R11D,0x38a195a4
00e8cfac  756a                    JNZ 0x00e8d018
00e8cfae  4c8d1d4bf80f00          LEA R11,[0xf8c800]
00e8cfb5  4d39da                  CMP R10,R11
00e8cfb8  0f8538ffffff            JNZ 0x00e8cef6
00e8cfbe  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e8cfc6  4889b424b8030000        MOV qword ptr [RSP + 0x3b8],RSI
00e8cfce  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8cfd6  488d7fe0                LEA RDI,[RDI + -0x20]
00e8cfda  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8cfe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8cfe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8cfea  e89c735eff              CALL 0x0047438b
00e8cfef  488b6d00                MOV RBP,qword ptr [RBP]
00e8cff3  4c89d8                  MOV RAX,R11
00e8cff6  4c89e3                  MOV RBX,R12
00e8cff9  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8d001  e8ba7158ff              CALL 0x004141c0
00e8d006  488b8424c8010000        MOV RAX,qword ptr [RSP + 0x1c8]
00e8d00e  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00e8d016  eb51                    JMP 0x00e8d069
00e8d018  4c8d1de1f70f00          LEA R11,[0xf8c800]
00e8d01f  90                      NOP
00e8d020  e9d1feffff              JMP 0x00e8cef6
00e8d025  4c8d1dd4f70f00          LEA R11,[0xf8c800]
00e8d02c  e9c5feffff              JMP 0x00e8cef6
00e8d031  4889df                  MOV RDI,RBX
00e8d034  4889f2                  MOV RDX,RSI
00e8d037  e91bdfffff              JMP 0x00e8af57
00e8d03c  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8d044  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8d04c  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8d054  e8077458ff              CALL 0x00414460
00e8d059  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8d061  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8d069  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8d072  745e                    JZ 0x00e8d0d2
00e8d074  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8d07c  4c8b02                  MOV R8,qword ptr [RDX]
00e8d07f  90                      NOP
00e8d080  4d85c0                  TEST R8,R8
00e8d083  7442                    JZ 0x00e8d0c7
00e8d085  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8d08d  7526                    JNZ 0x00e8d0b5
00e8d08f  4c8d0d2ad40a00          LEA R9,[0xf3a4c0]
00e8d096  4d39c8                  CMP R8,R9
00e8d099  7521                    JNZ 0x00e8d0bc
00e8d09b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8d09f  488b3a                  MOV RDI,qword ptr [RDX]
00e8d0a2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8d0a6  4889cb                  MOV RBX,RCX
00e8d0a9  4889c1                  MOV RCX,RAX
00e8d0ac  31c0                    XOR EAX,EAX
00e8d0ae  e8cdc35cff              CALL 0x00459480
00e8d0b3  eb87                    JMP 0x00e8d03c
00e8d0b5  4c8d0d04d40a00          LEA R9,[0xf3a4c0]
00e8d0bc  4889c3                  MOV RBX,RAX
00e8d0bf  4889c8                  MOV RAX,RCX
00e8d0c2  e975ffffff              JMP 0x00e8d03c
00e8d0c7  4889c3                  MOV RBX,RAX
00e8d0ca  4889c8                  MOV RAX,RCX
00e8d0cd  e96affffff              JMP 0x00e8d03c
00e8d0d2  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8d0da  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8d0e2  4c8d0df7ce0900          LEA R9,[0xf29fe0]
00e8d0e9  4c8d1d10f70f00          LEA R11,[0xf8c800]
00e8d0f0  4889c3                  MOV RBX,RAX
00e8d0f3  4889ce                  MOV RSI,RCX
00e8d0f6  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00e8d0fe  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e8d106  e9ebfdffff              JMP 0x00e8cef6
00e8d10b  31c0                    XOR EAX,EAX
00e8d10d  4889c1                  MOV RCX,RAX
00e8d110  e84b6f5eff              CALL 0x00474060
00e8d115  488d842468020000        LEA RAX,[RSP + 0x268]
00e8d11d  4889d3                  MOV RBX,RDX
00e8d120  4889f9                  MOV RCX,RDI
00e8d123  e898c85cff              CALL 0x004599c0
00e8d128  e873e269ff              CALL 0x0052b3a0
00e8d12d  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8d135  89c2                    MOV EDX,EAX
00e8d137  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8d13f  90                      NOP
00e8d140  e95cddffff              JMP 0x00e8aea1
00e8d145  4983c010                ADD R8,0x10
00e8d149  48ffc3                  INC RBX
00e8d14c  4839d3                  CMP RBX,RDX
00e8d14f  0f8d3c010000            JGE 0x00e8d291
00e8d155  4d8b10                  MOV R10,qword ptr [R8]
00e8d158  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e8d160  4d85d2                  TEST R10,R10
00e8d163  0f841c010000            JZ 0x00e8d285
00e8d169  4c89842420040000        MOV qword ptr [RSP + 0x420],R8
00e8d171  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00e8d179  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8d17d  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e8d181  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8d188  7576                    JNZ 0x00e8d200
00e8d18a  4c8d1d2fd30a00          LEA R11,[0xf3a4c0]
00e8d191  4d39da                  CMP R10,R11
00e8d194  755d                    JNZ 0x00e8d1f3
00e8d196  498b1424                MOV RDX,qword ptr [R12]
00e8d19a  4d8b442408              MOV R8,qword ptr [R12 + 0x8]
00e8d19f  31c0                    XOR EAX,EAX
00e8d1a1  4889fb                  MOV RBX,RDI
00e8d1a4  4889f1                  MOV RCX,RSI
00e8d1a7  4889d7                  MOV RDI,RDX
00e8d1aa  4c89c6                  MOV RSI,R8
00e8d1ad  e8cec25cff              CALL 0x00459480
00e8d1b2  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8d1ba  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8d1c2  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8d1ca  4c8d0d0fce0900          LEA R9,[0xf29fe0]
00e8d1d1  4c8d1d28f60f00          LEA R11,[0xf8c800]
00e8d1d8  4889de                  MOV RSI,RBX
00e8d1db  4889c7                  MOV RDI,RAX
00e8d1de  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8d1e6  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e8d1ee  e952ffffff              JMP 0x00e8d145
00e8d1f3  4c8d1d06f60f00          LEA R11,[0xf8c800]
00e8d1fa  e946ffffff              JMP 0x00e8d145
00e8d200  4181fba495a138          CMP R11D,0x38a195a4
00e8d207  756f                    JNZ 0x00e8d278
00e8d209  4c8d1df0f50f00          LEA R11,[0xf8c800]
00e8d210  4d39da                  CMP R10,R11
00e8d213  0f852cffffff            JNZ 0x00e8d145
00e8d219  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00e8d221  4889bc24c0030000        MOV qword ptr [RSP + 0x3c0],RDI
00e8d229  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8d231  488d7fe0                LEA RDI,[RDI + -0x20]
00e8d235  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8d23e  6690                    NOP
00e8d240  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8d245  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8d24a  e83c715eff              CALL 0x0047438b
00e8d24f  488b6d00                MOV RBP,qword ptr [RBP]
00e8d253  4c89d8                  MOV RAX,R11
00e8d256  4c89e3                  MOV RBX,R12
00e8d259  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8d261  e85a6f58ff              CALL 0x004141c0
00e8d266  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e8d26e  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e8d276  eb51                    JMP 0x00e8d2c9
00e8d278  4c8d1d81f50f00          LEA R11,[0xf8c800]
00e8d27f  90                      NOP
00e8d280  e9c0feffff              JMP 0x00e8d145
00e8d285  4c8d1d74f50f00          LEA R11,[0xf8c800]
00e8d28c  e9b4feffff              JMP 0x00e8d145
00e8d291  4889fa                  MOV RDX,RDI
00e8d294  4889f7                  MOV RDI,RSI
00e8d297  e979feffff              JMP 0x00e8d115
00e8d29c  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8d2a4  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8d2ac  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8d2b4  e8a77158ff              CALL 0x00414460
00e8d2b9  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8d2c1  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8d2c9  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8d2d2  745e                    JZ 0x00e8d332
00e8d2d4  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8d2dc  4c8b02                  MOV R8,qword ptr [RDX]
00e8d2df  90                      NOP
00e8d2e0  4d85c0                  TEST R8,R8
00e8d2e3  7442                    JZ 0x00e8d327
00e8d2e5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8d2ed  7526                    JNZ 0x00e8d315
00e8d2ef  4c8d0dcad10a00          LEA R9,[0xf3a4c0]
00e8d2f6  4d39c8                  CMP R8,R9
00e8d2f9  7521                    JNZ 0x00e8d31c
00e8d2fb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8d2ff  488b3a                  MOV RDI,qword ptr [RDX]
00e8d302  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8d306  4889cb                  MOV RBX,RCX
00e8d309  4889c1                  MOV RCX,RAX
00e8d30c  31c0                    XOR EAX,EAX
00e8d30e  e86dc15cff              CALL 0x00459480
00e8d313  eb87                    JMP 0x00e8d29c
00e8d315  4c8d0da4d10a00          LEA R9,[0xf3a4c0]
00e8d31c  4889c3                  MOV RBX,RAX
00e8d31f  4889c8                  MOV RAX,RCX
00e8d322  e975ffffff              JMP 0x00e8d29c
00e8d327  4889c3                  MOV RBX,RAX
00e8d32a  4889c8                  MOV RAX,RCX
00e8d32d  e96affffff              JMP 0x00e8d29c
00e8d332  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8d33a  488b9c2430020000        MOV RBX,qword ptr [RSP + 0x230]
00e8d342  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8d34a  4c8d0d8fcc0900          LEA R9,[0xf29fe0]
00e8d351  4c8d1da8f40f00          LEA R11,[0xf8c800]
00e8d358  4889c6                  MOV RSI,RAX
00e8d35b  4889cf                  MOV RDI,RCX
00e8d35e  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e8d366  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e8d36e  e9d2fdffff              JMP 0x00e8d145
00e8d373  488d842488020000        LEA RAX,[RSP + 0x288]
00e8d37b  4889d3                  MOV RBX,RDX
00e8d37e  4889f9                  MOV RCX,RDI
00e8d381  e83ac65cff              CALL 0x004599c0
00e8d386  e815e069ff              CALL 0x0052b3a0
00e8d38b  84c0                    TEST AL,AL
00e8d38d  7416                    JZ 0x00e8d3a5
00e8d38f  b804000000              MOV EAX,0x4
00e8d394  488d0db8d12500          LEA RCX,[0x10ea553]
00e8d39b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8d3a0  e910daffff              JMP 0x00e8adb5
00e8d3a5  31c0                    XOR EAX,EAX
00e8d3a7  31c9                    XOR ECX,ECX
00e8d3a9  e907daffff              JMP 0x00e8adb5
00e8d3ae  4983c110                ADD R9,0x10
00e8d3b2  48ffc0                  INC RAX
00e8d3b5  4839d0                  CMP RAX,RDX
00e8d3b8  0f8d13010000            JGE 0x00e8d4d1
00e8d3be  4d8b11                  MOV R10,qword ptr [R9]
00e8d3c1  4d85d2                  TEST R10,R10
00e8d3c4  0f84fb000000            JZ 0x00e8d4c5
00e8d3ca  4c898c2420040000        MOV qword ptr [RSP + 0x420],R9
00e8d3d2  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8d3da  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8d3de  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e8d3e2  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8d3e9  755a                    JNZ 0x00e8d445
00e8d3eb  4c8d1dced00a00          LEA R11,[0xf3a4c0]
00e8d3f2  4d39da                  CMP R10,R11
00e8d3f5  7541                    JNZ 0x00e8d438
00e8d3f7  498b3c24                MOV RDI,qword ptr [R12]
00e8d3fb  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e8d400  31c0                    XOR EAX,EAX
00e8d402  e879c05cff              CALL 0x00459480
00e8d407  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8d40f  4c8d05cacb0900          LEA R8,[0xf29fe0]
00e8d416  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8d41e  4c8d1ddbf30f00          LEA R11,[0xf8c800]
00e8d425  4889d9                  MOV RCX,RBX
00e8d428  4889c3                  MOV RBX,RAX
00e8d42b  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8d433  e976ffffff              JMP 0x00e8d3ae
00e8d438  4c8d1dc1f30f00          LEA R11,[0xf8c800]
00e8d43f  90                      NOP
00e8d440  e969ffffff              JMP 0x00e8d3ae
00e8d445  4181fba495a138          CMP R11D,0x38a195a4
00e8d44c  756a                    JNZ 0x00e8d4b8
00e8d44e  4c8d1dabf30f00          LEA R11,[0xf8c800]
00e8d455  4d39da                  CMP R10,R11
00e8d458  0f8550ffffff            JNZ 0x00e8d3ae
00e8d45e  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e8d466  48899c24c8030000        MOV qword ptr [RSP + 0x3c8],RBX
00e8d46e  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8d476  488d7fe0                LEA RDI,[RDI + -0x20]
00e8d47a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8d480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8d485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8d48a  e8fc6e5eff              CALL 0x0047438b
00e8d48f  488b6d00                MOV RBP,qword ptr [RBP]
00e8d493  4c89d8                  MOV RAX,R11
00e8d496  4c89e3                  MOV RBX,R12
00e8d499  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8d4a1  e81a6d58ff              CALL 0x004141c0
00e8d4a6  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00e8d4ae  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e8d4b6  eb51                    JMP 0x00e8d509
00e8d4b8  4c8d1d41f30f00          LEA R11,[0xf8c800]
00e8d4bf  90                      NOP
00e8d4c0  e9e9feffff              JMP 0x00e8d3ae
00e8d4c5  4c8d1d34f30f00          LEA R11,[0xf8c800]
00e8d4cc  e9ddfeffff              JMP 0x00e8d3ae
00e8d4d1  4889cf                  MOV RDI,RCX
00e8d4d4  4889da                  MOV RDX,RBX
00e8d4d7  e997feffff              JMP 0x00e8d373
00e8d4dc  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8d4e4  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8d4ec  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8d4f4  e8676f58ff              CALL 0x00414460
00e8d4f9  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8d501  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8d509  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8d512  745e                    JZ 0x00e8d572
00e8d514  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8d51c  4c8b02                  MOV R8,qword ptr [RDX]
00e8d51f  90                      NOP
00e8d520  4d85c0                  TEST R8,R8
00e8d523  7442                    JZ 0x00e8d567
00e8d525  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8d52d  7526                    JNZ 0x00e8d555
00e8d52f  4c8d0d8acf0a00          LEA R9,[0xf3a4c0]
00e8d536  4d39c8                  CMP R8,R9
00e8d539  7521                    JNZ 0x00e8d55c
00e8d53b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8d53f  488b3a                  MOV RDI,qword ptr [RDX]
00e8d542  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8d546  4889cb                  MOV RBX,RCX
00e8d549  4889c1                  MOV RCX,RAX
00e8d54c  31c0                    XOR EAX,EAX
00e8d54e  e82dbf5cff              CALL 0x00459480
00e8d553  eb87                    JMP 0x00e8d4dc
00e8d555  4c8d0d64cf0a00          LEA R9,[0xf3a4c0]
00e8d55c  4889c3                  MOV RBX,RAX
00e8d55f  4889c8                  MOV RAX,RCX
00e8d562  e975ffffff              JMP 0x00e8d4dc
00e8d567  4889c3                  MOV RBX,RAX
00e8d56a  4889c8                  MOV RAX,RCX
00e8d56d  e96affffff              JMP 0x00e8d4dc
00e8d572  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8d57a  4c8d055fca0900          LEA R8,[0xf29fe0]
00e8d581  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8d589  4c8d1d70f20f00          LEA R11,[0xf8c800]
00e8d590  4889cb                  MOV RBX,RCX
00e8d593  4889c1                  MOV RCX,RAX
00e8d596  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8d59e  6690                    NOP
00e8d5a0  e909feffff              JMP 0x00e8d3ae
00e8d5a5  488d8424a8020000        LEA RAX,[RSP + 0x2a8]
00e8d5ad  4889fb                  MOV RBX,RDI
00e8d5b0  4889d1                  MOV RCX,RDX
00e8d5b3  e808c45cff              CALL 0x004599c0
00e8d5b8  e8e3dd69ff              CALL 0x0052b3a0
00e8d5bd  0f1f00                  NOP dword ptr [RAX]
00e8d5c0  84c0                    TEST AL,AL
00e8d5c2  7411                    JZ 0x00e8d5d5
00e8d5c4  b806000000              MOV EAX,0x6
00e8d5c9  488d0d424f2600          LEA RCX,[0x10f2512]
00e8d5d0  e9e0d7ffff              JMP 0x00e8adb5
00e8d5d5  31c0                    XOR EAX,EAX
00e8d5d7  31c9                    XOR ECX,ECX
00e8d5d9  e9d7d7ffff              JMP 0x00e8adb5
00e8d5de  4883c210                ADD RDX,0x10
00e8d5e2  48ffc0                  INC RAX
00e8d5e5  4c39c0                  CMP RAX,R8
00e8d5e8  0f8d0c010000            JGE 0x00e8d6fa
00e8d5ee  4c8b12                  MOV R10,qword ptr [RDX]
00e8d5f1  4d85d2                  TEST R10,R10
00e8d5f4  0f84f4000000            JZ 0x00e8d6ee
00e8d5fa  4889942420040000        MOV qword ptr [RSP + 0x420],RDX
00e8d602  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8d60a  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8d60e  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e8d612  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8d619  7559                    JNZ 0x00e8d674
00e8d61b  4c8d1d9ece0a00          LEA R11,[0xf3a4c0]
00e8d622  4d39da                  CMP R10,R11
00e8d625  7541                    JNZ 0x00e8d668
00e8d627  498b3c24                MOV RDI,qword ptr [R12]
00e8d62b  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e8d630  31c0                    XOR EAX,EAX
00e8d632  e849be5cff              CALL 0x00459480
00e8d637  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e8d63f  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8d647  4c8d0d92c90900          LEA R9,[0xf29fe0]
00e8d64e  4c8d1dabf10f00          LEA R11,[0xf8c800]
00e8d655  4889d9                  MOV RCX,RBX
00e8d658  4889c3                  MOV RBX,RAX
00e8d65b  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8d663  e976ffffff              JMP 0x00e8d5de
00e8d668  4c8d1d91f10f00          LEA R11,[0xf8c800]
00e8d66f  e96affffff              JMP 0x00e8d5de
00e8d674  4181fba495a138          CMP R11D,0x38a195a4
00e8d67b  7565                    JNZ 0x00e8d6e2
00e8d67d  4c8d1d7cf10f00          LEA R11,[0xf8c800]
00e8d684  4d39da                  CMP R10,R11
00e8d687  0f8551ffffff            JNZ 0x00e8d5de
00e8d68d  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e8d695  48899c24d0030000        MOV qword ptr [RSP + 0x3d0],RBX
00e8d69d  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8d6a5  488d7fe0                LEA RDI,[RDI + -0x20]
00e8d6a9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8d6ae  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8d6b3  e8d36c5eff              CALL 0x0047438b
00e8d6b8  488b6d00                MOV RBP,qword ptr [RBP]
00e8d6bc  4c89d8                  MOV RAX,R11
00e8d6bf  4c89e3                  MOV RBX,R12
00e8d6c2  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8d6ca  e8f16a58ff              CALL 0x004141c0
00e8d6cf  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00e8d6d7  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e8d6df  90                      NOP
00e8d6e0  eb53                    JMP 0x00e8d735
00e8d6e2  4c8d1d17f10f00          LEA R11,[0xf8c800]
00e8d6e9  e9f0feffff              JMP 0x00e8d5de
00e8d6ee  4c8d1d0bf10f00          LEA R11,[0xf8c800]
00e8d6f5  e9e4feffff              JMP 0x00e8d5de
00e8d6fa  4889ca                  MOV RDX,RCX
00e8d6fd  4889df                  MOV RDI,RBX
00e8d700  e9a0feffff              JMP 0x00e8d5a5
00e8d705  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8d70d  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8d715  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8d71d  0f1f00                  NOP dword ptr [RAX]
00e8d720  e83b6d58ff              CALL 0x00414460
00e8d725  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8d72d  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8d735  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8d73e  6690                    NOP
00e8d740  7465                    JZ 0x00e8d7a7
00e8d742  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8d74a  4c8b02                  MOV R8,qword ptr [RDX]
00e8d74d  4d85c0                  TEST R8,R8
00e8d750  744a                    JZ 0x00e8d79c
00e8d752  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8d75a  752e                    JNZ 0x00e8d78a
00e8d75c  4c8d0d5dcd0a00          LEA R9,[0xf3a4c0]
00e8d763  4d39c8                  CMP R8,R9
00e8d766  7529                    JNZ 0x00e8d791
00e8d768  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8d76c  488b3a                  MOV RDI,qword ptr [RDX]
00e8d76f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8d773  4889cb                  MOV RBX,RCX
00e8d776  4889c1                  MOV RCX,RAX
00e8d779  31c0                    XOR EAX,EAX
00e8d77b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8d780  e8fbbc5cff              CALL 0x00459480
00e8d785  e97bffffff              JMP 0x00e8d705
00e8d78a  4c8d0d2fcd0a00          LEA R9,[0xf3a4c0]
00e8d791  4889c3                  MOV RBX,RAX
00e8d794  4889c8                  MOV RAX,RCX
00e8d797  e969ffffff              JMP 0x00e8d705
00e8d79c  4889c3                  MOV RBX,RAX
00e8d79f  4889c8                  MOV RAX,RCX
00e8d7a2  e95effffff              JMP 0x00e8d705
00e8d7a7  488b942420040000        MOV RDX,qword ptr [RSP + 0x420]
00e8d7af  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8d7b7  4c8d0d22c80900          LEA R9,[0xf29fe0]
00e8d7be  4c8d1d3bf00f00          LEA R11,[0xf8c800]
00e8d7c5  4889cb                  MOV RBX,RCX
00e8d7c8  4889c1                  MOV RCX,RAX
00e8d7cb  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8d7d3  e906feffff              JMP 0x00e8d5de
00e8d7d8  488908                  MOV qword ptr [RAX],RCX
00e8d7db  488d842458070000        LEA RAX,[RSP + 0x758]
00e8d7e3  e8786c58ff              CALL 0x00414460
00e8d7e8  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e8d7f0  4885d2                  TEST RDX,RDX
00e8d7f3  0f8418d4ffff            JZ 0x00e8ac11
00e8d7f9  488b0a                  MOV RCX,qword ptr [RDX]
00e8d7fc  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8d800  488b942460070000        MOV RDX,qword ptr [RSP + 0x760]
00e8d808  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8d80c  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00e8d814  488b12                  MOV RDX,qword ptr [RDX]
00e8d817  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00e8d81f  488d053aea0f00          LEA RAX,[0xf8c260]
00e8d826  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8d82e  e82da658ff              CALL 0x00417e60
00e8d833  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e8d83b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8d83f  833d9abd400100          CMP dword ptr [0x022995e0],0x0
00e8d846  750a                    JNZ 0x00e8d852
00e8d848  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e8d850  eb86                    JMP 0x00e8d7d8
00e8d852  e869645eff              CALL 0x00473cc0
00e8d857  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e8d85f  49890b                  MOV qword ptr [R11],RCX
00e8d862  488b10                  MOV RDX,qword ptr [RAX]
00e8d865  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8d869  e96affffff              JMP 0x00e8d7d8
00e8d86e  4983c210                ADD R10,0x10
00e8d872  48ffc0                  INC RAX
00e8d875  4c39c0                  CMP RAX,R8
00e8d878  0f8d17010000            JGE 0x00e8d995
00e8d87e  4d8b1a                  MOV R11,qword ptr [R10]
00e8d881  4d85db                  TEST R11,R11
00e8d884  0f84ff000000            JZ 0x00e8d989
00e8d88a  4c89942420040000        MOV qword ptr [RSP + 0x420],R10
00e8d892  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8d89a  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e8d89e  4d8b6a08                MOV R13,qword ptr [R10 + 0x8]
00e8d8a2  4181fcb8cd7807          CMP R12D,0x778cdb8
00e8d8a9  7560                    JNZ 0x00e8d90b
00e8d8ab  4c8d250ecc0a00          LEA R12,[0xf3a4c0]
00e8d8b2  4d39e3                  CMP R11,R12
00e8d8b5  7548                    JNZ 0x00e8d8ff
00e8d8b7  498b7d00                MOV RDI,qword ptr [R13]
00e8d8bb  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e8d8bf  31c0                    XOR EAX,EAX
00e8d8c1  e8babb5cff              CALL 0x00459480
00e8d8c6  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e8d8ce  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8d8d6  4c8d0d03c70900          LEA R9,[0xf29fe0]
00e8d8dd  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e8d8e5  4c8d2514ef0f00          LEA R12,[0xf8c800]
00e8d8ec  4889d9                  MOV RCX,RBX
00e8d8ef  4889c3                  MOV RBX,RAX
00e8d8f2  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8d8fa  e96fffffff              JMP 0x00e8d86e
00e8d8ff  4c8d25faee0f00          LEA R12,[0xf8c800]
00e8d906  e963ffffff              JMP 0x00e8d86e
00e8d90b  4181fca495a138          CMP R12D,0x38a195a4
00e8d912  7569                    JNZ 0x00e8d97d
00e8d914  4c8d25e5ee0f00          LEA R12,[0xf8c800]
00e8d91b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8d920  4d39e3                  CMP R11,R12
00e8d923  0f8545ffffff            JNZ 0x00e8d86e
00e8d929  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e8d931  48899c24d8030000        MOV qword ptr [RSP + 0x3d8],RBX
00e8d939  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8d941  488d7fe0                LEA RDI,[RDI + -0x20]
00e8d945  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8d94a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8d94f  e8376a5eff              CALL 0x0047438b
00e8d954  488b6d00                MOV RBP,qword ptr [RBP]
00e8d958  4c89e0                  MOV RAX,R12
00e8d95b  4c89eb                  MOV RBX,R13
00e8d95e  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8d966  e8556858ff              CALL 0x004141c0
00e8d96b  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00e8d973  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e8d97b  eb58                    JMP 0x00e8d9d5
00e8d97d  4c8d257cee0f00          LEA R12,[0xf8c800]
00e8d984  e9e5feffff              JMP 0x00e8d86e
00e8d989  4c8d2570ee0f00          LEA R12,[0xf8c800]
00e8d990  e9d9feffff              JMP 0x00e8d86e
00e8d995  4889cf                  MOV RDI,RCX
00e8d998  4989d8                  MOV R8,RBX
00e8d99b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8d9a0  e953d0ffff              JMP 0x00e8a9f8
00e8d9a5  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8d9ad  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8d9b5  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8d9bd  0f1f00                  NOP dword ptr [RAX]
00e8d9c0  e89b6a58ff              CALL 0x00414460
00e8d9c5  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8d9cd  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8d9d5  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8d9de  6690                    NOP
00e8d9e0  7465                    JZ 0x00e8da47
00e8d9e2  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8d9ea  4c8b02                  MOV R8,qword ptr [RDX]
00e8d9ed  4d85c0                  TEST R8,R8
00e8d9f0  744a                    JZ 0x00e8da3c
00e8d9f2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8d9fa  752e                    JNZ 0x00e8da2a
00e8d9fc  4c8d0dbdca0a00          LEA R9,[0xf3a4c0]
00e8da03  4d39c8                  CMP R8,R9
00e8da06  7529                    JNZ 0x00e8da31
00e8da08  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8da0c  488b3a                  MOV RDI,qword ptr [RDX]
00e8da0f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8da13  4889cb                  MOV RBX,RCX
00e8da16  4889c1                  MOV RCX,RAX
00e8da19  31c0                    XOR EAX,EAX
00e8da1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8da20  e85bba5cff              CALL 0x00459480
00e8da25  e97bffffff              JMP 0x00e8d9a5
00e8da2a  4c8d0d8fca0a00          LEA R9,[0xf3a4c0]
00e8da31  4889c3                  MOV RBX,RAX
00e8da34  4889c8                  MOV RAX,RCX
00e8da37  e969ffffff              JMP 0x00e8d9a5
00e8da3c  4889c3                  MOV RBX,RAX
00e8da3f  4889c8                  MOV RAX,RCX
00e8da42  e95effffff              JMP 0x00e8d9a5
00e8da47  488b942448040000        MOV RDX,qword ptr [RSP + 0x448]
00e8da4f  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8da57  4c8d0d82c50900          LEA R9,[0xf29fe0]
00e8da5e  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e8da66  4c8d2593ed0f00          LEA R12,[0xf8c800]
00e8da6d  4889cb                  MOV RBX,RCX
00e8da70  4889c1                  MOV RCX,RAX
00e8da73  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8da7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8da80  e9e9fdffff              JMP 0x00e8d86e
00e8da85  4889c1                  MOV RCX,RAX
00e8da88  4c89c0                  MOV RAX,R8
00e8da8b  e8d0655eff              CALL 0x00474060
00e8da90  488d8424c8020000        LEA RAX,[RSP + 0x2c8]
00e8da98  4889d3                  MOV RBX,RDX
00e8da9b  4889f9                  MOV RCX,RDI
00e8da9e  6690                    NOP
00e8daa0  e81bbf5cff              CALL 0x004599c0
00e8daa5  e8f6d869ff              CALL 0x0052b3a0
00e8daaa  e93aceffff              JMP 0x00e8a8e9
00e8daaf  4983c110                ADD R9,0x10
00e8dab3  48ffc0                  INC RAX
00e8dab6  4839d0                  CMP RAX,RDX
00e8dab9  0f8d12010000            JGE 0x00e8dbd1
00e8dabf  4d8b11                  MOV R10,qword ptr [R9]
00e8dac2  4d85d2                  TEST R10,R10
00e8dac5  0f84fa000000            JZ 0x00e8dbc5
00e8dacb  4c898c2420040000        MOV qword ptr [RSP + 0x420],R9
00e8dad3  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8dadb  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8dadf  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e8dae3  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8daea  7559                    JNZ 0x00e8db45
00e8daec  4c8d1dcdc90a00          LEA R11,[0xf3a4c0]
00e8daf3  4d39da                  CMP R10,R11
00e8daf6  7541                    JNZ 0x00e8db39
00e8daf8  498b3c24                MOV RDI,qword ptr [R12]
00e8dafc  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e8db01  31c0                    XOR EAX,EAX
00e8db03  e878b95cff              CALL 0x00459480
00e8db08  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8db10  4c8d05c9c40900          LEA R8,[0xf29fe0]
00e8db17  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8db1f  4c8d1ddaec0f00          LEA R11,[0xf8c800]
00e8db26  4889d9                  MOV RCX,RBX
00e8db29  4889c3                  MOV RBX,RAX
00e8db2c  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8db34  e976ffffff              JMP 0x00e8daaf
00e8db39  4c8d1dc0ec0f00          LEA R11,[0xf8c800]
00e8db40  e96affffff              JMP 0x00e8daaf
00e8db45  4181fba495a138          CMP R11D,0x38a195a4
00e8db4c  756a                    JNZ 0x00e8dbb8
00e8db4e  4c8d1dabec0f00          LEA R11,[0xf8c800]
00e8db55  4d39da                  CMP R10,R11
00e8db58  0f8551ffffff            JNZ 0x00e8daaf
00e8db5e  48899c24e0030000        MOV qword ptr [RSP + 0x3e0],RBX
00e8db66  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e8db6e  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8db76  488d7fe0                LEA RDI,[RDI + -0x20]
00e8db7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8db80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8db85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8db8a  e8fc675eff              CALL 0x0047438b
00e8db8f  488b6d00                MOV RBP,qword ptr [RBP]
00e8db93  4c89d8                  MOV RAX,R11
00e8db96  4c89e3                  MOV RBX,R12
00e8db99  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8dba1  e81a6658ff              CALL 0x004141c0
00e8dba6  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00e8dbae  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e8dbb6  eb51                    JMP 0x00e8dc09
00e8dbb8  4c8d1d41ec0f00          LEA R11,[0xf8c800]
00e8dbbf  90                      NOP
00e8dbc0  e9eafeffff              JMP 0x00e8daaf
00e8dbc5  4c8d1d34ec0f00          LEA R11,[0xf8c800]
00e8dbcc  e9defeffff              JMP 0x00e8daaf
00e8dbd1  4889cf                  MOV RDI,RCX
00e8dbd4  4889da                  MOV RDX,RBX
00e8dbd7  e9b4feffff              JMP 0x00e8da90
00e8dbdc  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8dbe4  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8dbec  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8dbf4  e8676858ff              CALL 0x00414460
00e8dbf9  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8dc01  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8dc09  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8dc12  745e                    JZ 0x00e8dc72
00e8dc14  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8dc1c  4c8b02                  MOV R8,qword ptr [RDX]
00e8dc1f  90                      NOP
00e8dc20  4d85c0                  TEST R8,R8
00e8dc23  7442                    JZ 0x00e8dc67
00e8dc25  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8dc2d  7526                    JNZ 0x00e8dc55
00e8dc2f  4c8d0d8ac80a00          LEA R9,[0xf3a4c0]
00e8dc36  4d39c8                  CMP R8,R9
00e8dc39  7521                    JNZ 0x00e8dc5c
00e8dc3b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8dc3f  488b3a                  MOV RDI,qword ptr [RDX]
00e8dc42  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8dc46  4889cb                  MOV RBX,RCX
00e8dc49  4889c1                  MOV RCX,RAX
00e8dc4c  31c0                    XOR EAX,EAX
00e8dc4e  e82db85cff              CALL 0x00459480
00e8dc53  eb87                    JMP 0x00e8dbdc
00e8dc55  4c8d0d64c80a00          LEA R9,[0xf3a4c0]
00e8dc5c  4889c3                  MOV RBX,RAX
00e8dc5f  4889c8                  MOV RAX,RCX
00e8dc62  e975ffffff              JMP 0x00e8dbdc
00e8dc67  4889c3                  MOV RBX,RAX
00e8dc6a  4889c8                  MOV RAX,RCX
00e8dc6d  e96affffff              JMP 0x00e8dbdc
00e8dc72  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8dc7a  4c8d055fc30900          LEA R8,[0xf29fe0]
00e8dc81  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8dc89  4c8d1d70eb0f00          LEA R11,[0xf8c800]
00e8dc90  4889cb                  MOV RBX,RCX
00e8dc93  4889c1                  MOV RCX,RAX
00e8dc96  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8dc9e  6690                    NOP
00e8dca0  e90afeffff              JMP 0x00e8daaf
00e8dca5  488908                  MOV qword ptr [RAX],RCX
00e8dca8  488d842458070000        LEA RAX,[RSP + 0x758]
00e8dcb0  e8ab6758ff              CALL 0x00414460
00e8dcb5  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e8dcbd  0f1f00                  NOP dword ptr [RAX]
00e8dcc0  4885d2                  TEST RDX,RDX
00e8dcc3  0f8448cbffff            JZ 0x00e8a811
00e8dcc9  488b0a                  MOV RCX,qword ptr [RDX]
00e8dccc  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e8dcd0  488b942460070000        MOV RDX,qword ptr [RSP + 0x760]
00e8dcd8  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8dcdc  4889b42448010000        MOV qword ptr [RSP + 0x148],RSI
00e8dce4  488b12                  MOV RDX,qword ptr [RDX]
00e8dce7  4889942430030000        MOV qword ptr [RSP + 0x330],RDX
00e8dcef  488d056ae50f00          LEA RAX,[0xf8c260]
00e8dcf6  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e8dcfe  6690                    NOP
00e8dd00  e85ba158ff              CALL 0x00417e60
00e8dd05  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e8dd0d  48895008                MOV qword ptr [RAX + 0x8],RDX
00e8dd11  833dc8b8400100          CMP dword ptr [0x022995e0],0x0
00e8dd18  750a                    JNZ 0x00e8dd24
00e8dd1a  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e8dd22  eb81                    JMP 0x00e8dca5
00e8dd24  e8975f5eff              CALL 0x00473cc0
00e8dd29  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e8dd31  49890b                  MOV qword ptr [R11],RCX
00e8dd34  488b10                  MOV RDX,qword ptr [RAX]
00e8dd37  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8dd3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8dd40  e960ffffff              JMP 0x00e8dca5
00e8dd45  4983c110                ADD R9,0x10
00e8dd49  48ffc0                  INC RAX
00e8dd4c  4c39c0                  CMP RAX,R8
00e8dd4f  0f8d20010000            JGE 0x00e8de75
00e8dd55  4d8b19                  MOV R11,qword ptr [R9]
00e8dd58  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e8dd60  4d85db                  TEST R11,R11
00e8dd63  0f8400010000            JZ 0x00e8de69
00e8dd69  4c898c2420040000        MOV qword ptr [RSP + 0x420],R9
00e8dd71  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8dd79  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e8dd7d  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00e8dd81  4181fcb8cd7807          CMP R12D,0x778cdb8
00e8dd88  7560                    JNZ 0x00e8ddea
00e8dd8a  4c8d252fc70a00          LEA R12,[0xf3a4c0]
00e8dd91  4d39e3                  CMP R11,R12
00e8dd94  7548                    JNZ 0x00e8ddde
00e8dd96  498b7d00                MOV RDI,qword ptr [R13]
00e8dd9a  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e8dd9e  31c0                    XOR EAX,EAX
00e8dda0  e8dbb65cff              CALL 0x00459480
00e8dda5  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e8ddad  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8ddb5  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8ddbd  4c8d151cc20900          LEA R10,[0xf29fe0]
00e8ddc4  4c8d2535ea0f00          LEA R12,[0xf8c800]
00e8ddcb  4889d9                  MOV RCX,RBX
00e8ddce  4889c3                  MOV RBX,RAX
00e8ddd1  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8ddd9  e967ffffff              JMP 0x00e8dd45
00e8ddde  4c8d251bea0f00          LEA R12,[0xf8c800]
00e8dde5  e95bffffff              JMP 0x00e8dd45
00e8ddea  4181fca495a138          CMP R12D,0x38a195a4
00e8ddf1  756a                    JNZ 0x00e8de5d
00e8ddf3  4c8d2506ea0f00          LEA R12,[0xf8c800]
00e8ddfa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8de00  4d39e3                  CMP R11,R12
00e8de03  0f853cffffff            JNZ 0x00e8dd45
00e8de09  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e8de11  48899c24e8030000        MOV qword ptr [RSP + 0x3e8],RBX
00e8de19  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8de21  488d7fe0                LEA RDI,[RDI + -0x20]
00e8de25  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8de2a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8de2f  e857655eff              CALL 0x0047438b
00e8de34  488b6d00                MOV RBP,qword ptr [RBP]
00e8de38  4c89e0                  MOV RAX,R12
00e8de3b  4c89eb                  MOV RBX,R13
00e8de3e  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8de46  e8756358ff              CALL 0x004141c0
00e8de4b  488b8424f8010000        MOV RAX,qword ptr [RSP + 0x1f8]
00e8de53  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e8de5b  eb58                    JMP 0x00e8deb5
00e8de5d  4c8d259ce90f00          LEA R12,[0xf8c800]
00e8de64  e9dcfeffff              JMP 0x00e8dd45
00e8de69  4c8d2590e90f00          LEA R12,[0xf8c800]
00e8de70  e9d0feffff              JMP 0x00e8dd45
00e8de75  4889cf                  MOV RDI,RCX
00e8de78  4989d8                  MOV R8,RBX
00e8de7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8de80  e969c7ffff              JMP 0x00e8a5ee
00e8de85  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8de8d  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8de95  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8de9d  0f1f00                  NOP dword ptr [RAX]
00e8dea0  e8bb6558ff              CALL 0x00414460
00e8dea5  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8dead  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8deb5  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8debe  6690                    NOP
00e8dec0  7465                    JZ 0x00e8df27
00e8dec2  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8deca  4c8b02                  MOV R8,qword ptr [RDX]
00e8decd  4d85c0                  TEST R8,R8
00e8ded0  744a                    JZ 0x00e8df1c
00e8ded2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8deda  752e                    JNZ 0x00e8df0a
00e8dedc  4c8d0dddc50a00          LEA R9,[0xf3a4c0]
00e8dee3  4d39c8                  CMP R8,R9
00e8dee6  7529                    JNZ 0x00e8df11
00e8dee8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8deec  488b3a                  MOV RDI,qword ptr [RDX]
00e8deef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8def3  4889cb                  MOV RBX,RCX
00e8def6  4889c1                  MOV RCX,RAX
00e8def9  31c0                    XOR EAX,EAX
00e8defb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8df00  e87bb55cff              CALL 0x00459480
00e8df05  e97bffffff              JMP 0x00e8de85
00e8df0a  4c8d0dafc50a00          LEA R9,[0xf3a4c0]
00e8df11  4889c3                  MOV RBX,RAX
00e8df14  4889c8                  MOV RAX,RCX
00e8df17  e969ffffff              JMP 0x00e8de85
00e8df1c  4889c3                  MOV RBX,RAX
00e8df1f  4889c8                  MOV RAX,RCX
00e8df22  e95effffff              JMP 0x00e8de85
00e8df27  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e8df2f  4c8b842440020000        MOV R8,qword ptr [RSP + 0x240]
00e8df37  4c8b8c2420040000        MOV R9,qword ptr [RSP + 0x420]
00e8df3f  4c8d159ac00900          LEA R10,[0xf29fe0]
00e8df46  4c8d25b3e80f00          LEA R12,[0xf8c800]
00e8df4d  4889cb                  MOV RBX,RCX
00e8df50  4889c1                  MOV RCX,RAX
00e8df53  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8df5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e8df60  e9e0fdffff              JMP 0x00e8dd45
00e8df65  31c0                    XOR EAX,EAX
00e8df67  4889c1                  MOV RCX,RAX
00e8df6a  e8f1605eff              CALL 0x00474060
00e8df6f  488d8424e8020000        LEA RAX,[RSP + 0x2e8]
00e8df77  4889d3                  MOV RBX,RDX
00e8df7a  4889f9                  MOV RCX,RDI
00e8df7d  0f1f00                  NOP dword ptr [RAX]
00e8df80  e83bba5cff              CALL 0x004599c0
00e8df85  e816d469ff              CALL 0x0052b3a0
00e8df8a  e95dc5ffff              JMP 0x00e8a4ec
00e8df8f  4983c010                ADD R8,0x10
00e8df93  48ffc0                  INC RAX
00e8df96  4839d0                  CMP RAX,RDX
00e8df99  0f8d12010000            JGE 0x00e8e0b1
00e8df9f  4d8b10                  MOV R10,qword ptr [R8]
00e8dfa2  4d85d2                  TEST R10,R10
00e8dfa5  0f84fa000000            JZ 0x00e8e0a5
00e8dfab  4c89842420040000        MOV qword ptr [RSP + 0x420],R8
00e8dfb3  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e8dfbb  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e8dfbf  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e8dfc3  4181fbb8cd7807          CMP R11D,0x778cdb8
00e8dfca  7559                    JNZ 0x00e8e025
00e8dfcc  4c8d1dedc40a00          LEA R11,[0xf3a4c0]
00e8dfd3  4d39da                  CMP R10,R11
00e8dfd6  7541                    JNZ 0x00e8e019
00e8dfd8  498b3c24                MOV RDI,qword ptr [R12]
00e8dfdc  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e8dfe1  31c0                    XOR EAX,EAX
00e8dfe3  e898b45cff              CALL 0x00459480
00e8dfe8  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8dff0  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8dff8  4c8d0de1bf0900          LEA R9,[0xf29fe0]
00e8dfff  4c8d1dfae70f00          LEA R11,[0xf8c800]
00e8e006  4889d9                  MOV RCX,RBX
00e8e009  4889c3                  MOV RBX,RAX
00e8e00c  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8e014  e976ffffff              JMP 0x00e8df8f
00e8e019  4c8d1de0e70f00          LEA R11,[0xf8c800]
00e8e020  e96affffff              JMP 0x00e8df8f
00e8e025  4181fba495a138          CMP R11D,0x38a195a4
00e8e02c  756a                    JNZ 0x00e8e098
00e8e02e  4c8d1dcbe70f00          LEA R11,[0xf8c800]
00e8e035  4d39da                  CMP R10,R11
00e8e038  0f8551ffffff            JNZ 0x00e8df8f
00e8e03e  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e8e046  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e8e04e  488dbc24b8070000        LEA RDI,[RSP + 0x7b8]
00e8e056  488d7fe0                LEA RDI,[RDI + -0x20]
00e8e05a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e8e060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e8e065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8e06a  e81c635eff              CALL 0x0047438b
00e8e06f  488b6d00                MOV RBP,qword ptr [RBP]
00e8e073  4c89d8                  MOV RAX,R11
00e8e076  4c89e3                  MOV RBX,R12
00e8e079  488d8c24b8070000        LEA RCX,[RSP + 0x7b8]
00e8e081  e83a6158ff              CALL 0x004141c0
00e8e086  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00e8e08e  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00e8e096  eb51                    JMP 0x00e8e0e9
00e8e098  4c8d1d61e70f00          LEA R11,[0xf8c800]
00e8e09f  90                      NOP
00e8e0a0  e9eafeffff              JMP 0x00e8df8f
00e8e0a5  4c8d1d54e70f00          LEA R11,[0xf8c800]
00e8e0ac  e9defeffff              JMP 0x00e8df8f
00e8e0b1  4889cf                  MOV RDI,RCX
00e8e0b4  4889da                  MOV RDX,RBX
00e8e0b7  e9b3feffff              JMP 0x00e8df6f
00e8e0bc  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00e8e0c4  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e8e0cc  488d8424b8070000        LEA RAX,[RSP + 0x7b8]
00e8e0d4  e8876358ff              CALL 0x00414460
00e8e0d9  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e8e0e1  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e8e0e9  4883bc24b807000000      CMP qword ptr [RSP + 0x7b8],0x0
00e8e0f2  745e                    JZ 0x00e8e152
00e8e0f4  488b9424c0070000        MOV RDX,qword ptr [RSP + 0x7c0]
00e8e0fc  4c8b02                  MOV R8,qword ptr [RDX]
00e8e0ff  90                      NOP
00e8e100  4d85c0                  TEST R8,R8
00e8e103  7442                    JZ 0x00e8e147
00e8e105  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e8e10d  7526                    JNZ 0x00e8e135
00e8e10f  4c8d0daac30a00          LEA R9,[0xf3a4c0]
00e8e116  4d39c8                  CMP R8,R9
00e8e119  7521                    JNZ 0x00e8e13c
00e8e11b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8e11f  488b3a                  MOV RDI,qword ptr [RDX]
00e8e122  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8e126  4889cb                  MOV RBX,RCX
00e8e129  4889c1                  MOV RCX,RAX
00e8e12c  31c0                    XOR EAX,EAX
00e8e12e  e84db35cff              CALL 0x00459480
00e8e133  eb87                    JMP 0x00e8e0bc
00e8e135  4c8d0d84c30a00          LEA R9,[0xf3a4c0]
00e8e13c  4889c3                  MOV RBX,RAX
00e8e13f  4889c8                  MOV RAX,RCX
00e8e142  e975ffffff              JMP 0x00e8e0bc
00e8e147  4889c3                  MOV RBX,RAX
00e8e14a  4889c8                  MOV RAX,RCX
00e8e14d  e96affffff              JMP 0x00e8e0bc
00e8e152  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e8e15a  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00e8e162  4c8d0d77be0900          LEA R9,[0xf29fe0]
00e8e169  4c8d1d90e60f00          LEA R11,[0xf8c800]
00e8e170  4889cb                  MOV RBX,RCX
00e8e173  4889c1                  MOV RCX,RAX
00e8e176  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e8e17e  6690                    NOP
00e8e180  e90afeffff              JMP 0x00e8df8f
00e8e185  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e8e18d  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e8e195  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e8e19d  4088bc24d0020000        MOV byte ptr [RSP + 0x2d0],DIL
00e8e1a5  e8363c5eff              CALL 0x00471de0
00e8e1aa  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e8e1b2  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e8e1ba  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e8e1c2  0fb6bc24d0020000        MOVZX EDI,byte ptr [RSP + 0x2d0]
00e8e1ca  e9f1c0ffff              JMP 0x00e8a2c0
