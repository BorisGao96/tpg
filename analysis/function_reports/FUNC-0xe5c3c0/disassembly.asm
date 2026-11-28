// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doModelDispatch
// function_id: FUNC-0xe5c3c0
// entry: 0xe5c3c0  body_end(excl): 0xe5cb8f
// instructions: 355

00e5c3c0  4c8da42460faffff        LEA R12,[RSP + -0x5a0]
00e5c3c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5c3cc  0f8696070000            JBE 0x00e5cb68
00e5c3d2  55                      PUSH RBP
00e5c3d3  4889e5                  MOV RBP,RSP
00e5c3d6  4881ec18060000          SUB RSP,0x618
00e5c3dd  48899c2430060000        MOV qword ptr [RSP + 0x630],RBX
00e5c3e5  48898c2438060000        MOV qword ptr [RSP + 0x638],RCX
00e5c3ed  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e5c3f5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e5c3fc  4889c8                  MOV RAX,RCX
00e5c3ff  90                      NOP
00e5c400  ffd2                    CALL RDX
00e5c402  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5c407  7508                    JNZ 0x00e5c411
00e5c409  31c9                    XOR ECX,ECX
00e5c40b  31db                    XOR EBX,EBX
00e5c40d  31c0                    XOR EAX,EAX
00e5c40f  eb42                    JMP 0x00e5c453
00e5c411  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e5c419  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5c420  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5c428  ffd2                    CALL RDX
00e5c42a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e5c42e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e5c432  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e5c43a  488d055f961400          LEA RAX,[0xfa5aa0]
00e5c441  e83a3a5bff              CALL 0x0040fe80
00e5c446  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e5c44e  e8cd5662ff              CALL 0x00481b20
00e5c453  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e5c45b  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e5c463  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e5c46b  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00e5c473  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e5c47a  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5c482  ffd6                    CALL RSI
00e5c484  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e5c48c  488d054de31a00          LEA RAX,[0x100a7e0]
00e5c493  e8e85e5bff              CALL 0x00412380
00e5c498  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e5c4a0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5c4a4  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e5c4ac  48895010                MOV qword ptr [RAX + 0x10],RDX
00e5c4b0  833d29d1430100          CMP dword ptr [0x022995e0],0x0
00e5c4b7  750a                    JNZ 0x00e5c4c3
00e5c4b9  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e5c4c1  eb10                    JMP 0x00e5c4d3
00e5c4c3  e8d87761ff              CALL 0x00473ca0
00e5c4c8  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e5c4d0  498933                  MOV qword ptr [R11],RSI
00e5c4d3  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e5c4db  488930                  MOV qword ptr [RAX],RSI
00e5c4de  488d1dbba5c900          LEA RBX,[0x1af6aa0]
00e5c4e5  4889c1                  MOV RCX,RAX
00e5c4e8  488d05b19a1400          LEA RAX,[0xfa5fa0]
00e5c4ef  e88c3a5bff              CALL 0x0040ff80
00e5c4f4  4885c0                  TEST RAX,RAX
00e5c4f7  7445                    JZ 0x00e5c53e
00e5c4f9  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00e5c502  488d0d97a5c900          LEA RCX,[0x1af6aa0]
00e5c509  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e5c511  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e5c519  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e5c521  488d05b8d91a00          LEA RAX,[0x1009ee0]
00e5c528  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e5c530  e88b355bff              CALL 0x0040fac0
00e5c535  488d0d5ceec900          LEA RCX,[0x1afb398]
00e5c53c  eb43                    JMP 0x00e5c581
00e5c53e  440f11bc2448030000      MOVUPS xmmword ptr [RSP + 0x348],XMM15
00e5c547  488d0d52a5c900          LEA RCX,[0x1af6aa0]
00e5c54e  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e5c556  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e5c55e  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e5c566  488d0513051a00          LEA RAX,[0xffca80]
00e5c56d  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e5c575  e846355bff              CALL 0x0040fac0
00e5c57a  488d0d3feec900          LEA RCX,[0x1afb3c0]
00e5c581  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e5c589  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5c58d  833d4cd0430100          CMP dword ptr [0x022995e0],0x0
00e5c594  7410                    JZ 0x00e5c5a6
00e5c596  e8257761ff              CALL 0x00473cc0
00e5c59b  498903                  MOV qword ptr [R11],RAX
00e5c59e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5c5a2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5c5a6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5c5aa  488d052f942600          LEA RAX,[0x10c59e0]
00e5c5b1  e8ca5d5bff              CALL 0x00412380
00e5c5b6  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e5c5be  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e5c5c6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5c5cd  488d1d8c910b00          LEA RBX,[0xf15760]
00e5c5d4  4889c6                  MOV RSI,RAX
00e5c5d7  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5c5df  4889f1                  MOV RCX,RSI
00e5c5e2  ffd2                    CALL RDX
00e5c5e4  4885c0                  TEST RAX,RAX
00e5c5e7  0f841e010000            JZ 0x00e5c70b
00e5c5ed  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5c5f1  4889d8                  MOV RAX,RBX
00e5c5f4  ffd1                    CALL RCX
00e5c5f6  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e5c5fe  48899c24e8020000        MOV qword ptr [RSP + 0x2e8],RBX
00e5c606  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e5c60e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e5c615  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5c61d  ffd2                    CALL RDX
00e5c61f  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e5c627  48899c24e0020000        MOV qword ptr [RSP + 0x2e0],RBX
00e5c62f  488d05eafc0e00          LEA RAX,[0xf4c320]
00e5c636  e8455d5bff              CALL 0x00412380
00e5c63b  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e5c643  488b9c24e8020000        MOV RBX,qword ptr [RSP + 0x2e8]
00e5c64b  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e5c653  e8c8365bff              CALL 0x0040fd20
00e5c658  488d0d61de0d00          LEA RCX,[0xf3a4c0]
00e5c65f  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e5c667  48890a                  MOV qword ptr [RDX],RCX
00e5c66a  833d6fcf430100          CMP dword ptr [0x022995e0],0x0
00e5c671  7410                    JZ 0x00e5c683
00e5c673  e8487661ff              CALL 0x00473cc0
00e5c678  498903                  MOV qword ptr [R11],RAX
00e5c67b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5c67f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5c683  48894208                MOV qword ptr [RDX + 0x8],RAX
00e5c687  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e5c68f  488b9c24e0020000        MOV RBX,qword ptr [RSP + 0x2e0]
00e5c697  e884365bff              CALL 0x0040fd20
00e5c69c  488d0d1dde0d00          LEA RCX,[0xf3a4c0]
00e5c6a3  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e5c6ab  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5c6af  833d2acf430100          CMP dword ptr [0x022995e0],0x0
00e5c6b6  7410                    JZ 0x00e5c6c8
00e5c6b8  e8037661ff              CALL 0x00473cc0
00e5c6bd  498903                  MOV qword ptr [R11],RAX
00e5c6c0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5c6c4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5c6c8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5c6cc  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e5c6d4  488b9c2438060000        MOV RBX,qword ptr [RSP + 0x638]
00e5c6dc  4889d1                  MOV RCX,RDX
00e5c6df  bf02000000              MOV EDI,0x2
00e5c6e4  4889fe                  MOV RSI,RDI
00e5c6e7  e8b4f7ebff              CALL 0x00d1bea0
00e5c6ec  b890010000              MOV EAX,0x190
00e5c6f1  bbe9030000              MOV EBX,0x3e9
00e5c6f6  488d0ddfd22b00          LEA RCX,[0x11199dc]
00e5c6fd  bf24000000              MOV EDI,0x24
00e5c702  4881c418060000          ADD RSP,0x618
00e5c709  5d                      POP RBP
00e5c70a  c3                      RET
00e5c70b  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e5c713  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5c71a  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5c722  ffd2                    CALL RDX
00e5c724  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e5c72c  488d05ade01a00          LEA RAX,[0x100a7e0]
00e5c733  e8485c5bff              CALL 0x00412380
00e5c738  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e5c740  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5c744  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e5c74c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5c750  833d89ce430100          CMP dword ptr [0x022995e0],0x0
00e5c757  750a                    JNZ 0x00e5c763
00e5c759  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e5c761  eb10                    JMP 0x00e5c773
00e5c763  e8387561ff              CALL 0x00473ca0
00e5c768  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e5c770  498913                  MOV qword ptr [R11],RDX
00e5c773  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e5c77b  488910                  MOV qword ptr [RAX],RDX
00e5c77e  488d1d1ba3c900          LEA RBX,[0x1af6aa0]
00e5c785  4889c1                  MOV RCX,RAX
00e5c788  488d0511981400          LEA RAX,[0xfa5fa0]
00e5c78f  e8ec375bff              CALL 0x0040ff80
00e5c794  4885c0                  TEST RAX,RAX
00e5c797  743c                    JZ 0x00e5c7d5
00e5c799  488d0d00a3c900          LEA RCX,[0x1af6aa0]
00e5c7a0  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e5c7a8  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e5c7b0  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00e5c7b8  488d0521d71a00          LEA RAX,[0x1009ee0]
00e5c7bf  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e5c7c7  e8f4325bff              CALL 0x0040fac0
00e5c7cc  488d0dc5ebc900          LEA RCX,[0x1afb398]
00e5c7d3  eb3a                    JMP 0x00e5c80f
00e5c7d5  488d0dc4a2c900          LEA RCX,[0x1af6aa0]
00e5c7dc  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e5c7e4  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e5c7ec  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00e5c7f4  488d0585021a00          LEA RAX,[0xffca80]
00e5c7fb  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e5c803  e8b8325bff              CALL 0x0040fac0
00e5c808  488d0db1ebc900          LEA RCX,[0x1afb3c0]
00e5c80f  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e5c817  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5c81b  833dbecd430100          CMP dword ptr [0x022995e0],0x0
00e5c822  7410                    JZ 0x00e5c834
00e5c824  e8977461ff              CALL 0x00473cc0
00e5c829  498903                  MOV qword ptr [R11],RAX
00e5c82c  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e5c830  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5c834  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5c838  440f11bc24c0040000      MOVUPS xmmword ptr [RSP + 0x4c0],XMM15
00e5c841  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e5c849  488d7fd0                LEA RDI,[RDI + -0x30]
00e5c84d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5c856  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5c85f  90                      NOP
00e5c860  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5c865  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5c86a  e8c57a61ff              CALL 0x00474334
00e5c86f  488b6d00                MOV RBP,qword ptr [RBP]
00e5c873  488bb42440030000        MOV RSI,qword ptr [RSP + 0x340]
00e5c87b  488b16                  MOV RDX,qword ptr [RSI]
00e5c87e  48891424                MOV qword ptr [RSP],RDX
00e5c882  488d5608                LEA RDX,[RSI + 0x8]
00e5c886  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e5c88e  488d7c2408              LEA RDI,[RSP + 0x8]
00e5c893  4889d6                  MOV RSI,RDX
00e5c896  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5c89f  90                      NOP
00e5c8a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5c8a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5c8aa  e86b7d61ff              CALL 0x0047461a
00e5c8af  488b6d00                MOV RBP,qword ptr [RBP]
00e5c8b3  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e5c8bb  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00e5c8c3  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e5c8cb  e8d0020000              CALL 0x00e5cba0
00e5c8d0  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e5c8d8  48899424c0040000        MOV qword ptr [RSP + 0x4c0],RDX
00e5c8e0  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e5c8e8  488db42460010000        LEA RSI,[RSP + 0x160]
00e5c8f0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5c8f9  0f1f8000000000          NOP dword ptr [RAX]
00e5c900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5c905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5c90a  e80b7d61ff              CALL 0x0047461a
00e5c90f  488b6d00                MOV RBP,qword ptr [RBP]
00e5c913  488b9424c0040000        MOV RDX,qword ptr [RSP + 0x4c0]
00e5c91b  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e5c923  488dbc2470030000        LEA RDI,[RSP + 0x370]
00e5c92b  488db424c8040000        LEA RSI,[RSP + 0x4c8]
00e5c933  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5c93c  0f1f4000                NOP dword ptr [RAX]
00e5c940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5c945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5c94a  e8cb7c61ff              CALL 0x0047461a
00e5c94f  488b6d00                MOV RBP,qword ptr [RBP]
00e5c953  4885c0                  TEST RAX,RAX
00e5c956  0f85d4010000            JNZ 0x00e5cb30
00e5c95c  833d7dcc430100          CMP dword ptr [0x022995e0],0x0
00e5c963  7420                    JZ 0x00e5c985
00e5c965  488d0574902600          LEA RAX,[0x10c59e0]
00e5c96c  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e5c974  488d8c2468030000        LEA RCX,[RSP + 0x368]
00e5c97c  0f1f4000                NOP dword ptr [RAX]
00e5c980  e89bc15bff              CALL 0x00418b20
00e5c985  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e5c98d  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e5c995  48890b                  MOV qword ptr [RBX],RCX
00e5c998  488bbc2410030000        MOV RDI,qword ptr [RSP + 0x310]
00e5c9a0  488db42470030000        LEA RSI,[RSP + 0x370]
00e5c9a8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5c9ad  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5c9b2  e8637c61ff              CALL 0x0047461a
00e5c9b7  488b6d00                MOV RBP,qword ptr [RBP]
00e5c9bb  488d051e902600          LEA RAX,[0x10c59e0]
00e5c9c2  e8f9305bff              CALL 0x0040fac0
00e5c9c7  4889c3                  MOV RBX,RAX
00e5c9ca  488d050f902600          LEA RAX,[0x10c59e0]
00e5c9d1  e88a526cff              CALL 0x00521c60
00e5c9d6  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e5c9de  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e5c9e6  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e5c9ee  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00e5c9f6  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e5c9fd  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e5ca05  ffd2                    CALL RDX
00e5ca07  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e5ca0f  488d05cadd1a00          LEA RAX,[0x100a7e0]
00e5ca16  e865595bff              CALL 0x00412380
00e5ca1b  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e5ca23  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5ca27  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e5ca2f  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5ca33  833da6cb430100          CMP dword ptr [0x022995e0],0x0
00e5ca3a  750a                    JNZ 0x00e5ca46
00e5ca3c  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e5ca44  eb10                    JMP 0x00e5ca56
00e5ca46  e8557261ff              CALL 0x00473ca0
00e5ca4b  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e5ca53  498913                  MOV qword ptr [R11],RDX
00e5ca56  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e5ca5e  488910                  MOV qword ptr [RAX],RDX
00e5ca61  488d1d38a0c900          LEA RBX,[0x1af6aa0]
00e5ca68  4889c1                  MOV RCX,RAX
00e5ca6b  488d052e951400          LEA RAX,[0xfa5fa0]
00e5ca72  e809355bff              CALL 0x0040ff80
00e5ca77  4885c0                  TEST RAX,RAX
00e5ca7a  743c                    JZ 0x00e5cab8
00e5ca7c  488d0d1da0c900          LEA RCX,[0x1af6aa0]
00e5ca83  48898c2458030000        MOV qword ptr [RSP + 0x358],RCX
00e5ca8b  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e5ca93  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e5ca9b  488d053ed41a00          LEA RAX,[0x1009ee0]
00e5caa2  488d9c2458030000        LEA RBX,[RSP + 0x358]
00e5caaa  e811305bff              CALL 0x0040fac0
00e5caaf  488d0de2e8c900          LEA RCX,[0x1afb398]
00e5cab6  eb3a                    JMP 0x00e5caf2
00e5cab8  488d0de19fc900          LEA RCX,[0x1af6aa0]
00e5cabf  48898c2448030000        MOV qword ptr [RSP + 0x348],RCX
00e5cac7  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e5cacf  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e5cad7  488d05a2ff1900          LEA RAX,[0xffca80]
00e5cade  488d9c2448030000        LEA RBX,[RSP + 0x348]
00e5cae6  e8d52f5bff              CALL 0x0040fac0
00e5caeb  488d0dcee8c900          LEA RCX,[0x1afb3c0]
00e5caf2  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e5cafa  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5cafe  833ddbca430100          CMP dword ptr [0x022995e0],0x0
00e5cb05  7410                    JZ 0x00e5cb17
00e5cb07  e8b47161ff              CALL 0x00473cc0
00e5cb0c  498903                  MOV qword ptr [R11],RAX
00e5cb0f  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e5cb13  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5cb17  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5cb1b  b8c8000000              MOV EAX,0xc8
00e5cb20  31db                    XOR EBX,EBX
00e5cb22  31c9                    XOR ECX,ECX
00e5cb24  4889df                  MOV RDI,RBX
00e5cb27  4881c418060000          ADD RSP,0x618
00e5cb2e  5d                      POP RBP
00e5cb2f  c3                      RET
00e5cb30  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e5cb38  488b1d59584001          MOV RBX,qword ptr [0x02262398]
00e5cb3f  488d057a271300          LEA RAX,[0xf8f2c0]
00e5cb46  e8f5995bff              CALL 0x00416540
00e5cb4b  488b08                  MOV RCX,qword ptr [RAX]
00e5cb4e  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e5cb52  b8f4010000              MOV EAX,0x1f4
00e5cb57  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e5cb5f  4881c418060000          ADD RSP,0x618
00e5cb66  5d                      POP RBP
00e5cb67  c3                      RET
00e5cb68  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5cb6d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5cb72  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5cb77  e8645261ff              CALL 0x00471de0
00e5cb7c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5cb81  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5cb86  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5cb8b  e930f8ffff              JMP 0x00e5c3c0
