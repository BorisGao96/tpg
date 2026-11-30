// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).getFreeEndpoint
// function_id: FUNC-0xd36e80
// entry: 0xd36e80  body_end(excl): 0xd375b6
// instructions: 339

00d36e80  4c8da42400f3ffff        LEA R12,[RSP + -0xd00]
00d36e88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d36e8c  0f86df060000            JBE 0x00d37571
00d36e92  55                      PUSH RBP
00d36e93  4889e5                  MOV RBP,RSP
00d36e96  4881ec780d0000          SUB RSP,0xd78
00d36e9d  48898c24980d0000        MOV qword ptr [RSP + 0xd98],RCX
00d36ea5  48899c24900d0000        MOV qword ptr [RSP + 0xd90],RBX
00d36ead  4889b424a80d0000        MOV qword ptr [RSP + 0xda8],RSI
00d36eb5  4889bc24a00d0000        MOV qword ptr [RSP + 0xda0],RDI
00d36ebd  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00d36ec6  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00d36ecf  440f11bc2498020000      MOVUPS xmmword ptr [RSP + 0x298],XMM15
00d36ed8  488dbc2458040000        LEA RDI,[RSP + 0x458]
00d36ee0  488d7fd0                LEA RDI,[RDI + -0x30]
00d36ee4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d36ee9  488d6c24f0              LEA RBP,[RSP + -0x10]
00d36eee  e858d473ff              CALL 0x0047434b
00d36ef3  488b6d00                MOV RBP,qword ptr [RBP]
00d36ef7  488d942458040000        LEA RDX,[RSP + 0x458]
00d36eff  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d36f07  e8f43672ff              CALL 0x0045a600
00d36f0c  89842484020000          MOV dword ptr [RSP + 0x284],EAX
00d36f13  488dbc2468070000        LEA RDI,[RSP + 0x768]
00d36f1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d36f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d36f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00d36f2a  e8c9d373ff              CALL 0x004742f8
00d36f2f  488b6d00                MOV RBP,qword ptr [RBP]
00d36f33  e82802feff              CALL 0x00d17160
00d36f38  488dbc2468070000        LEA RDI,[RSP + 0x768]
00d36f40  4889e6                  MOV RSI,RSP
00d36f43  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d36f48  488d6c24f0              LEA RBP,[RSP + -0x10]
00d36f4d  e82ed673ff              CALL 0x00474580
00d36f52  488b6d00                MOV RBP,qword ptr [RBP]
00d36f56  488dbc2468050000        LEA RDI,[RSP + 0x568]
00d36f5e  488db42468070000        LEA RSI,[RSP + 0x768]
00d36f66  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d36f6b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d36f70  e80bd673ff              CALL 0x00474580
00d36f75  488b6d00                MOV RBP,qword ptr [RBP]
00d36f79  4885c0                  TEST RAX,RAX
00d36f7c  744c                    JZ 0x00d36fca
00d36f7e  488d05bb582100          LEA RAX,[0xf4c840]
00d36f85  e8f6b36dff              CALL 0x00412380
00d36f8a  488d0d2f352000          LEA RCX,[0xf3a4c0]
00d36f91  488908                  MOV qword ptr [RAX],RCX
00d36f94  488d1515e6db00          LEA RDX,[0x1af55b0]
00d36f9b  48895008                MOV qword ptr [RAX + 0x8],RDX
00d36f9f  488b9c24980d0000        MOV RBX,qword ptr [RSP + 0xd98]
00d36fa7  bf01000000              MOV EDI,0x1
00d36fac  4889fe                  MOV RSI,RDI
00d36faf  4889c2                  MOV RDX,RAX
00d36fb2  488b8424900d0000        MOV RAX,qword ptr [RSP + 0xd90]
00d36fba  4889d1                  MOV RCX,RDX
00d36fbd  0f1f00                  NOP dword ptr [RAX]
00d36fc0  e8db4efeff              CALL 0x00d1bea0
00d36fc5  e99c010000              JMP 0x00d37166
00d36fca  488b9c2480050000        MOV RBX,qword ptr [RSP + 0x580]
00d36fd2  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d36fda  488d053f532500          LEA RAX,[0xf8c320]
00d36fe1  488b8c24a00d0000        MOV RCX,qword ptr [RSP + 0xda0]
00d36fe9  488bbc24a80d0000        MOV RDI,qword ptr [RSP + 0xda8]
00d36ff1  e88a0a6eff              CALL 0x00417a80
00d36ff6  84db                    TEST BL,BL
00d36ff8  740d                    JZ 0x00d37007
00d36ffa  488b10                  MOV RDX,qword ptr [RAX]
00d36ffd  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00d37001  488b7810                MOV RDI,qword ptr [RAX + 0x10]
00d37005  eb2b                    JMP 0x00d37032
00d37007  488d0512532500          LEA RAX,[0xf8c320]
00d3700e  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d37016  488d0d9ccc3b00          LEA RCX,[0x10f3cb9]
00d3701d  bf07000000              MOV EDI,0x7
00d37022  e899066eff              CALL 0x004176c0
00d37027  488b10                  MOV RDX,qword ptr [RAX]
00d3702a  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00d3702e  488b7810                MOV RDI,qword ptr [RAX + 0x10]
00d37032  4889d0                  MOV RAX,RDX
00d37035  4889f3                  MOV RBX,RSI
00d37038  4889f9                  MOV RCX,RDI
00d3703b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d37040  e87b8d6dff              CALL 0x0040fdc0
00d37045  4889c3                  MOV RBX,RAX
00d37048  488d0511f51e00          LEA RAX,[0xf26560]
00d3704f  e80cac7eff              CALL 0x00521c60
00d37054  4885ff                  TEST RDI,RDI
00d37057  0f848d000000            JZ 0x00d370ea
00d3705d  488d05dc572100          LEA RAX,[0xf4c840]
00d37064  e817b36dff              CALL 0x00412380
00d37069  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d37071  488d1da47f3e00          LEA RBX,[0x111f01c]
00d37078  b927000000              MOV ECX,0x27
00d3707d  488bbc24a00d0000        MOV RDI,qword ptr [RSP + 0xda0]
00d37085  488bb424a80d0000        MOV RSI,qword ptr [RSP + 0xda8]
00d3708d  31c0                    XOR EAX,EAX
00d3708f  e8ec2372ff              CALL 0x00459480
00d37094  e8878c6dff              CALL 0x0040fd20
00d37099  488d0d20342000          LEA RCX,[0xf3a4c0]
00d370a0  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00d370a8  48890a                  MOV qword ptr [RDX],RCX
00d370ab  833d2e25560100          CMP dword ptr [0x022995e0],0x0
00d370b2  7410                    JZ 0x00d370c4
00d370b4  e807cc73ff              CALL 0x00473cc0
00d370b9  498903                  MOV qword ptr [R11],RAX
00d370bc  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d370c0  4d894308                MOV qword ptr [R11 + 0x8],R8
00d370c4  48894208                MOV qword ptr [RDX + 0x8],RAX
00d370c8  488b8424900d0000        MOV RAX,qword ptr [RSP + 0xd90]
00d370d0  488b9c24980d0000        MOV RBX,qword ptr [RSP + 0xd98]
00d370d8  4889d1                  MOV RCX,RDX
00d370db  bf01000000              MOV EDI,0x1
00d370e0  4889fe                  MOV RSI,RDI
00d370e3  e8b84dfeff              CALL 0x00d1bea0
00d370e8  eb7c                    JMP 0x00d37166
00d370ea  4889d9                  MOV RCX,RBX
00d370ed  4889c3                  MOV RBX,RAX
00d370f0  31c0                    XOR EAX,EAX
00d370f2  e8092772ff              CALL 0x00459800
00d370f7  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d370ff  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00d37107  488b8c24a00d0000        MOV RCX,qword ptr [RSP + 0xda0]
00d3710f  488bbc24a80d0000        MOV RDI,qword ptr [RSP + 0xda8]
00d37117  488d05a2fc2500          LEA RAX,[0xf96dc0]
00d3711e  488d9c2478020000        LEA RBX,[RSP + 0x278]
00d37126  e8350d6eff              CALL 0x00417e60
00d3712b  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d37133  48895008                MOV qword ptr [RAX + 0x8],RDX
00d37137  833da224560100          CMP dword ptr [0x022995e0],0x0
00d3713e  6690                    NOP
00d37140  750a                    JNZ 0x00d3714c
00d37142  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d3714a  eb17                    JMP 0x00d37163
00d3714c  e86fcb73ff              CALL 0x00473cc0
00d37151  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d37159  49890b                  MOV qword ptr [R11],RCX
00d3715c  488b10                  MOV RDX,qword ptr [RAX]
00d3715f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d37163  488908                  MOV qword ptr [RAX],RCX
00d37166  488d0553921f00          LEA RAX,[0xf303c0]
00d3716d  e80eb26dff              CALL 0x00412380
00d37172  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d3717a  488d0d3f1c5601          LEA RCX,[0x2298dc0]
00d37181  488908                  MOV qword ptr [RAX],RCX
00d37184  488d9c2478020000        LEA RBX,[RSP + 0x278]
00d3718c  488b8c24a00d0000        MOV RCX,qword ptr [RSP + 0xda0]
00d37194  488bbc24a80d0000        MOV RDI,qword ptr [RSP + 0xda8]
00d3719c  488d051dfc2500          LEA RAX,[0xf96dc0]
00d371a3  e818056eff              CALL 0x004176c0
00d371a8  488b18                  MOV RBX,qword ptr [RAX]
00d371ab  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d371af  31c0                    XOR EAX,EAX
00d371b1  e80a2872ff              CALL 0x004599c0
00d371b6  488d3d43921f00          LEA RDI,[0xf30400]
00d371bd  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00d371c5  e836427eff              CALL 0x0051b400
00d371ca  4885c0                  TEST RAX,RAX
00d371cd  0f8586000000            JNZ 0x00d37259
00d371d3  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00d371dc  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00d371e5  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00d371ee  488dbc2468090000        LEA RDI,[RSP + 0x968]
00d371f6  b982000000              MOV ECX,0x82
00d371fb  31c0                    XOR EAX,EAX
00d371fd  f348ab                  STOSQ.REP RDI
00d37200  488d942468090000        LEA RDX,[RSP + 0x968]
00d37208  4889942458020000        MOV qword ptr [RSP + 0x258],RDX
00d37210  e8eb3372ff              CALL 0x0045a600
00d37215  89842454020000          MOV dword ptr [RSP + 0x254],EAX
00d3721c  488dbc24e8030000        LEA RDI,[RSP + 0x3e8]
00d37224  488d7ff0                LEA RDI,[RDI + -0x10]
00d37228  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3722d  488d6c24f0              LEA RBP,[RSP + -0x10]
00d37232  e84fd173ff              CALL 0x00474386
00d37237  488b6d00                MOV RBP,qword ptr [RBP]
00d3723b  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00d37243  488b1a                  MOV RBX,qword ptr [RDX]
00d37246  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d3724a  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00d37252  31c0                    XOR EAX,EAX
00d37254  e9cc000000              JMP 0x00d37325
00d37259  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d3725d  4889d8                  MOV RAX,RBX
00d37260  ffd1                    CALL RCX
00d37262  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00d3726a  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00d37272  488d05a7502100          LEA RAX,[0xf4c320]
00d37279  e802b16dff              CALL 0x00412380
00d3727e  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d37286  488d0d33322000          LEA RCX,[0xf3a4c0]
00d3728d  488908                  MOV qword ptr [RAX],RCX
00d37290  488d1529e3db00          LEA RDX,[0x1af55c0]
00d37297  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3729b  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00d372a3  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00d372ab  e8708a6dff              CALL 0x0040fd20
00d372b0  488d0d09322000          LEA RCX,[0xf3a4c0]
00d372b7  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00d372bf  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d372c3  833d1623560100          CMP dword ptr [0x022995e0],0x0
00d372ca  7410                    JZ 0x00d372dc
00d372cc  e8efc973ff              CALL 0x00473cc0
00d372d1  498903                  MOV qword ptr [R11],RAX
00d372d4  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d372d8  4d894308                MOV qword ptr [R11 + 0x8],R8
00d372dc  48894218                MOV qword ptr [RDX + 0x18],RAX
00d372e0  488b8424900d0000        MOV RAX,qword ptr [RSP + 0xd90]
00d372e8  488b9c24980d0000        MOV RBX,qword ptr [RSP + 0xd98]
00d372f0  4889d1                  MOV RCX,RDX
00d372f3  bf02000000              MOV EDI,0x2
00d372f8  4889fe                  MOV RSI,RDI
00d372fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d37300  e89b4bfeff              CALL 0x00d1bea0
00d37305  31c0                    XOR EAX,EAX
00d37307  31db                    XOR EBX,EBX
00d37309  4889c1                  MOV RCX,RAX
00d3730c  4889df                  MOV RDI,RBX
00d3730f  4889c6                  MOV RSI,RAX
00d37312  4989d8                  MOV R8,RBX
00d37315  4881c4780d0000          ADD RSP,0xd78
00d3731c  5d                      POP RBP
00d3731d  c3                      RET
00d3731e  4883c370                ADD RBX,0x70
00d37322  48ffc0                  INC RAX
00d37325  4839d0                  CMP RAX,RDX
00d37328  0f8d0b010000            JGE 0x00d37439
00d3732e  488dbc2478030000        LEA RDI,[RSP + 0x378]
00d37336  4889de                  MOV RSI,RBX
00d37339  0f1f8000000000          NOP dword ptr [RAX]
00d37340  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d37345  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3734a  e88fd373ff              CALL 0x004746de
00d3734f  488b6d00                MOV RBP,qword ptr [RBP]
00d37353  4883bc248003000006      CMP qword ptr [RSP + 0x380],0x6
00d3735c  75c0                    JNZ 0x00d3731e
00d3735e  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00d37366  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d3736e  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00d37376  488d0529ba3b00          LEA RAX,[0x10f2da6]
00d3737d  b906000000              MOV ECX,0x6
00d37382  e8f9036dff              CALL 0x00407780
00d37387  84c0                    TEST AL,AL
00d37389  751d                    JNZ 0x00d373a8
00d3738b  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00d37393  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d3739b  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d373a3  e976ffffff              JMP 0x00d3731e
00d373a8  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00d373b0  488bbc24e0030000        MOV RDI,qword ptr [RSP + 0x3e0]
00d373b8  488d05a1f92500          LEA RAX,[0xf96d60]
00d373bf  488d9c2448020000        LEA RBX,[RSP + 0x248]
00d373c7  e8940a6eff              CALL 0x00417e60
00d373cc  8400                    TEST byte ptr [RAX],AL
00d373ce  833d0b22560100          CMP dword ptr [0x022995e0],0x0
00d373d5  7427                    JZ 0x00d373fe
00d373d7  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00d373df  4889c3                  MOV RBX,RAX
00d373e2  488d8c2478030000        LEA RCX,[RSP + 0x378]
00d373ea  488d054f733400          LEA RAX,[0x107e740]
00d373f1  e82a176eff              CALL 0x00418b20
00d373f6  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00d373fe  4889c7                  MOV RDI,RAX
00d37401  488db42478030000        LEA RSI,[RSP + 0x378]
00d37409  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3740e  488d6c24f0              LEA RBP,[RSP + -0x10]
00d37413  e8c6d273ff              CALL 0x004746de
00d37418  488b6d00                MOV RBP,qword ptr [RBP]
00d3741c  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00d37424  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d3742c  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d37434  e9e5feffff              JMP 0x00d3731e
00d37439  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00d37441  488d7fe0                LEA RDI,[RDI + -0x20]
00d37445  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3744a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3744f  e837cf73ff              CALL 0x0047438b
00d37454  488b6d00                MOV RBP,qword ptr [RBP]
00d37458  488d0501f92500          LEA RAX,[0xf96d60]
00d3745f  488d9c2448020000        LEA RBX,[RSP + 0x248]
00d37467  488d8c24a8020000        LEA RCX,[RSP + 0x2a8]
00d3746f  e84ccd6dff              CALL 0x004141c0
00d37474  4883bc24a802000000      CMP qword ptr [RSP + 0x2a8],0x0
00d3747d  0f1f00                  NOP dword ptr [RAX]
00d37480  0f848d000000            JZ 0x00d37513
00d37486  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00d3748e  8406                    TEST byte ptr [RSI],AL
00d37490  488dbc2408030000        LEA RDI,[RSP + 0x308]
00d37498  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d374a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d374a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d374aa  e82fd273ff              CALL 0x004746de
00d374af  488b6d00                MOV RBP,qword ptr [RBP]
00d374b3  4883bc242003000000      CMP qword ptr [RSP + 0x320],0x0
00d374bc  7520                    JNZ 0x00d374de
00d374be  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00d374c6  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00d374ce  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00d374d6  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00d374de  488dbc24e8030000        LEA RDI,[RSP + 0x3e8]
00d374e6  488db42408030000        LEA RSI,[RSP + 0x308]
00d374ee  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d374f7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d37500  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d37505  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3750a  e8cfd173ff              CALL 0x004746de
00d3750f  488b6d00                MOV RBP,qword ptr [RBP]
00d37513  b802000000              MOV EAX,0x2
00d37518  e803a793ff              CALL 0x00671c20
00d3751d  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00d37525  4839c8                  CMP RAX,RCX
00d37528  7341                    JNC 0x00d3756b
00d3752a  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00d37532  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00d3753a  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00d37542  488bbc2400040000        MOV RDI,qword ptr [RSP + 0x400]
00d3754a  4c8b8c2408040000        MOV R9,qword ptr [RSP + 0x408]
00d37552  48c1e004                SHL RAX,0x4
00d37556  498b3401                MOV RSI,qword ptr [R9 + RAX*0x1]
00d3755a  4d8b440108              MOV R8,qword ptr [R9 + RAX*0x1 + 0x8]
00d3755f  4889d0                  MOV RAX,RDX
00d37562  4881c4780d0000          ADD RSP,0xd78
00d37569  5d                      POP RBP
00d3756a  c3                      RET
00d3756b  e8f0ca73ff              CALL 0x00474060
00d37571  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d37576  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3757b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d37580  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d37585  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3758a  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d3758f  e84ca873ff              CALL 0x00471de0
00d37594  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d37599  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3759e  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d375a3  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d375a8  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d375ad  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d375b2  e9c9f8ffff              JMP 0x00d36e80
