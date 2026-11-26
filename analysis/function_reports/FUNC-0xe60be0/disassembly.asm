// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForNoFilter
// function_id: FUNC-0xe60be0
// entry: 0xe60be0  body_end(excl): 0xe625fc
// instructions: 1234

00e60be0  4989e4                  MOV R12,RSP
00e60be3  4981ec00110000          SUB R12,0x1100
00e60bea  0f82e5190000            JC 0x00e625d5
00e60bf0  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e60bf4  0f86db190000            JBE 0x00e625d5
00e60bfa  55                      PUSH RBP
00e60bfb  4889e5                  MOV RBP,RSP
00e60bfe  4881ec78110000          SUB RSP,0x1178
00e60c05  48899c2490110000        MOV qword ptr [RSP + 0x1190],RBX
00e60c0d  48898c2498110000        MOV qword ptr [RSP + 0x1198],RCX
00e60c15  4889842488110000        MOV qword ptr [RSP + 0x1188],RAX
00e60c1d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e60c24  4889c8                  MOV RAX,RCX
00e60c27  ffd2                    CALL RDX
00e60c29  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e60c2e  7508                    JNZ 0x00e60c38
00e60c30  31c9                    XOR ECX,ECX
00e60c32  31db                    XOR EBX,EBX
00e60c34  31c0                    XOR EAX,EAX
00e60c36  eb42                    JMP 0x00e60c7a
00e60c38  488b8c2490110000        MOV RCX,qword ptr [RSP + 0x1190]
00e60c40  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e60c47  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e60c4f  ffd2                    CALL RDX
00e60c51  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e60c55  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e60c59  48898c2408040000        MOV qword ptr [RSP + 0x408],RCX
00e60c61  488d05384e1400          LEA RAX,[0xfa5aa0]
00e60c68  e813f25aff              CALL 0x0040fe80
00e60c6d  488b9c2408040000        MOV RBX,qword ptr [RSP + 0x408]
00e60c75  e8a60e62ff              CALL 0x00481b20
00e60c7a  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e60c82  48899c2418030000        MOV qword ptr [RSP + 0x318],RBX
00e60c8a  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e60c92  488b942490110000        MOV RDX,qword ptr [RSP + 0x1190]
00e60c9a  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e60ca1  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e60ca9  ffd6                    CALL RSI
00e60cab  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e60cb3  488d05269b1a00          LEA RAX,[0x100a7e0]
00e60cba  e8c1165bff              CALL 0x00412380
00e60cbf  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e60cc7  48894808                MOV qword ptr [RAX + 0x8],RCX
00e60ccb  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e60cd3  48895010                MOV qword ptr [RAX + 0x10],RDX
00e60cd7  833d0289430100          CMP dword ptr [0x022995e0],0x0
00e60cde  6690                    NOP
00e60ce0  750a                    JNZ 0x00e60cec
00e60ce2  488bb424a0030000        MOV RSI,qword ptr [RSP + 0x3a0]
00e60cea  eb10                    JMP 0x00e60cfc
00e60cec  e8af2f61ff              CALL 0x00473ca0
00e60cf1  488bb424a0030000        MOV RSI,qword ptr [RSP + 0x3a0]
00e60cf9  498933                  MOV qword ptr [R11],RSI
00e60cfc  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e60d04  488930                  MOV qword ptr [RAX],RSI
00e60d07  488d1d925dc900          LEA RBX,[0x1af6aa0]
00e60d0e  4889c1                  MOV RCX,RAX
00e60d11  488d0588521400          LEA RAX,[0xfa5fa0]
00e60d18  e863f25aff              CALL 0x0040ff80
00e60d1d  0f1f00                  NOP dword ptr [RAX]
00e60d20  4885c0                  TEST RAX,RAX
00e60d23  7449                    JZ 0x00e60d6e
00e60d25  440f11bc2428040000      MOVUPS xmmword ptr [RSP + 0x428],XMM15
00e60d2e  488d0d6b5dc900          LEA RCX,[0x1af6aa0]
00e60d35  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e60d3d  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e60d45  4889942430040000        MOV qword ptr [RSP + 0x430],RDX
00e60d4d  488d058c911a00          LEA RAX,[0x1009ee0]
00e60d54  488d9c2428040000        LEA RBX,[RSP + 0x428]
00e60d5c  0f1f4000                NOP dword ptr [RAX]
00e60d60  e85bed5aff              CALL 0x0040fac0
00e60d65  488d0d2ca6c900          LEA RCX,[0x1afb398]
00e60d6c  eb43                    JMP 0x00e60db1
00e60d6e  440f11bc2418040000      MOVUPS xmmword ptr [RSP + 0x418],XMM15
00e60d77  488d0d225dc900          LEA RCX,[0x1af6aa0]
00e60d7e  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e60d86  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e60d8e  4889942420040000        MOV qword ptr [RSP + 0x420],RDX
00e60d96  488d05e3bc1900          LEA RAX,[0xffca80]
00e60d9d  488d9c2418040000        LEA RBX,[RSP + 0x418]
00e60da5  e816ed5aff              CALL 0x0040fac0
00e60daa  488d0d0fa6c900          LEA RCX,[0x1afb3c0]
00e60db1  488b942400040000        MOV RDX,qword ptr [RSP + 0x400]
00e60db9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e60dbd  833d1c88430100          CMP dword ptr [0x022995e0],0x0
00e60dc4  7410                    JZ 0x00e60dd6
00e60dc6  e8f52e61ff              CALL 0x00473cc0
00e60dcb  498903                  MOV qword ptr [R11],RAX
00e60dce  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e60dd2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e60dd6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e60dda  488d05ff4b2600          LEA RAX,[0x10c59e0]
00e60de1  e89a155bff              CALL 0x00412380
00e60de6  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00e60dee  488b8c2490110000        MOV RCX,qword ptr [RSP + 0x1190]
00e60df6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e60dfd  488d1d5c490b00          LEA RBX,[0xf15760]
00e60e04  4889c6                  MOV RSI,RAX
00e60e07  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e60e0f  4889f1                  MOV RCX,RSI
00e60e12  ffd2                    CALL RDX
00e60e14  4885c0                  TEST RAX,RAX
00e60e17  0f841e010000            JZ 0x00e60f3b
00e60e1d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e60e21  4889d8                  MOV RAX,RBX
00e60e24  ffd1                    CALL RCX
00e60e26  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e60e2e  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00e60e36  488b8c2490110000        MOV RCX,qword ptr [RSP + 0x1190]
00e60e3e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e60e45  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e60e4d  ffd2                    CALL RDX
00e60e4f  48898424f8030000        MOV qword ptr [RSP + 0x3f8],RAX
00e60e57  48899c2438030000        MOV qword ptr [RSP + 0x338],RBX
00e60e5f  488d05bab40e00          LEA RAX,[0xf4c320]
00e60e66  e815155bff              CALL 0x00412380
00e60e6b  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e60e73  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00e60e7b  488b842408040000        MOV RAX,qword ptr [RSP + 0x408]
00e60e83  e898ee5aff              CALL 0x0040fd20
00e60e88  488d0d31960d00          LEA RCX,[0xf3a4c0]
00e60e8f  488b9424f0030000        MOV RDX,qword ptr [RSP + 0x3f0]
00e60e97  48890a                  MOV qword ptr [RDX],RCX
00e60e9a  833d3f87430100          CMP dword ptr [0x022995e0],0x0
00e60ea1  7410                    JZ 0x00e60eb3
00e60ea3  e8182e61ff              CALL 0x00473cc0
00e60ea8  498903                  MOV qword ptr [R11],RAX
00e60eab  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e60eaf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e60eb3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e60eb7  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e60ebf  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00e60ec7  e854ee5aff              CALL 0x0040fd20
00e60ecc  488d0ded950d00          LEA RCX,[0xf3a4c0]
00e60ed3  488b9424f0030000        MOV RDX,qword ptr [RSP + 0x3f0]
00e60edb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e60edf  833dfa86430100          CMP dword ptr [0x022995e0],0x0
00e60ee6  7410                    JZ 0x00e60ef8
00e60ee8  e8d32d61ff              CALL 0x00473cc0
00e60eed  498903                  MOV qword ptr [R11],RAX
00e60ef0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e60ef4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e60ef8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e60efc  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e60f04  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e60f0c  4889d1                  MOV RCX,RDX
00e60f0f  bf02000000              MOV EDI,0x2
00e60f14  4889fe                  MOV RSI,RDI
00e60f17  e884afebff              CALL 0x00d1bea0
00e60f1c  b890010000              MOV EAX,0x190
00e60f21  bbe9030000              MOV EBX,0x3e9
00e60f26  488d0daf8a2b00          LEA RCX,[0x11199dc]
00e60f2d  bf24000000              MOV EDI,0x24
00e60f32  4881c478110000          ADD RSP,0x1178
00e60f39  5d                      POP RBP
00e60f3a  c3                      RET
00e60f3b  488b8c2490110000        MOV RCX,qword ptr [RSP + 0x1190]
00e60f43  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e60f4a  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e60f52  ffd2                    CALL RDX
00e60f54  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e60f5c  488d057d981a00          LEA RAX,[0x100a7e0]
00e60f63  e818145bff              CALL 0x00412380
00e60f68  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e60f70  48894808                MOV qword ptr [RAX + 0x8],RCX
00e60f74  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e60f7c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e60f80  833d5986430100          CMP dword ptr [0x022995e0],0x0
00e60f87  750a                    JNZ 0x00e60f93
00e60f89  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e60f91  eb10                    JMP 0x00e60fa3
00e60f93  e8082d61ff              CALL 0x00473ca0
00e60f98  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e60fa0  498913                  MOV qword ptr [R11],RDX
00e60fa3  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e60fab  488910                  MOV qword ptr [RAX],RDX
00e60fae  488d1deb5ac900          LEA RBX,[0x1af6aa0]
00e60fb5  4889c1                  MOV RCX,RAX
00e60fb8  488d05e14f1400          LEA RAX,[0xfa5fa0]
00e60fbf  90                      NOP
00e60fc0  e8bbef5aff              CALL 0x0040ff80
00e60fc5  4885c0                  TEST RAX,RAX
00e60fc8  743c                    JZ 0x00e61006
00e60fca  488d0dcf5ac900          LEA RCX,[0x1af6aa0]
00e60fd1  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e60fd9  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e60fe1  4889942430040000        MOV qword ptr [RSP + 0x430],RDX
00e60fe9  488d05f08e1a00          LEA RAX,[0x1009ee0]
00e60ff0  488d9c2428040000        LEA RBX,[RSP + 0x428]
00e60ff8  e8c3ea5aff              CALL 0x0040fac0
00e60ffd  488d0d94a3c900          LEA RCX,[0x1afb398]
00e61004  eb3a                    JMP 0x00e61040
00e61006  488d0d935ac900          LEA RCX,[0x1af6aa0]
00e6100d  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e61015  488b942450030000        MOV RDX,qword ptr [RSP + 0x350]
00e6101d  4889942420040000        MOV qword ptr [RSP + 0x420],RDX
00e61025  488d0554ba1900          LEA RAX,[0xffca80]
00e6102c  488d9c2418040000        LEA RBX,[RSP + 0x418]
00e61034  e887ea5aff              CALL 0x0040fac0
00e61039  488d0d80a3c900          LEA RCX,[0x1afb3c0]
00e61040  488b942400040000        MOV RDX,qword ptr [RSP + 0x400]
00e61048  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6104c  833d8d85430100          CMP dword ptr [0x022995e0],0x0
00e61053  7410                    JZ 0x00e61065
00e61055  e8662c61ff              CALL 0x00473cc0
00e6105a  498903                  MOV qword ptr [R11],RAX
00e6105d  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e61061  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e61065  48894248                MOV qword ptr [RDX + 0x48],RAX
00e61069  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61071  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61079  e8a29aebff              CALL 0x00d1ab20
00e6107e  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e61086  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00e6108e  440f11bc2490050000      MOVUPS xmmword ptr [RSP + 0x590],XMM15
00e61097  488dbc2498050000        LEA RDI,[RSP + 0x598]
00e6109f  90                      NOP
00e610a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e610a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e610aa  e8d33261ff              CALL 0x00474382
00e610af  488b6d00                MOV RBP,qword ptr [RBP]
00e610b3  488b8c2488110000        MOV RCX,qword ptr [RSP + 0x1188]
00e610bb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e610bf  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e610c3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e610c7  4889c7                  MOV RDI,RAX
00e610ca  4889f0                  MOV RAX,RSI
00e610cd  4889de                  MOV RSI,RBX
00e610d0  488b9c2490110000        MOV RBX,qword ptr [RSP + 0x1190]
00e610d8  488b8c2498110000        MOV RCX,qword ptr [RSP + 0x1198]
00e610e0  ffd2                    CALL RDX
00e610e2  488b1424                MOV RDX,qword ptr [RSP]
00e610e6  4889942490050000        MOV qword ptr [RSP + 0x590],RDX
00e610ee  488dbc2498050000        LEA RDI,[RSP + 0x598]
00e610f6  488d742408              LEA RSI,[RSP + 0x8]
00e610fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e61100  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61105  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6110a  e8c13561ff              CALL 0x004746d0
00e6110f  488b6d00                MOV RBP,qword ptr [RBP]
00e61113  488b942490050000        MOV RDX,qword ptr [RSP + 0x590]
00e6111b  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e61123  488dbc2410050000        LEA RDI,[RSP + 0x510]
00e6112b  488db42498050000        LEA RSI,[RSP + 0x598]
00e61133  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6113c  0f1f4000                NOP dword ptr [RAX]
00e61140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61145  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6114a  e8813561ff              CALL 0x004746d0
00e6114f  488b6d00                MOV RBP,qword ptr [RBP]
00e61153  4885c0                  TEST RAX,RAX
00e61156  0f85a0000000            JNZ 0x00e611fc
00e6115c  488bb42410040000        MOV RSI,qword ptr [RSP + 0x410]
00e61164  4883be1801000000        CMP qword ptr [RSI + 0x118],0x0
00e6116c  751f                    JNZ 0x00e6118d
00e6116e  488b942438050000        MOV RDX,qword ptr [RSP + 0x538]
00e61176  4c8b842440050000        MOV R8,qword ptr [RSP + 0x540]
00e6117e  4c89842440030000        MOV qword ptr [RSP + 0x340],R8
00e61186  31c0                    XOR EAX,EAX
00e61188  e9b3000000              JMP 0x00e61240
00e6118d  488d058cb10e00          LEA RAX,[0xf4c320]
00e61194  e8e7115bff              CALL 0x00412380
00e61199  488d0d20930d00          LEA RCX,[0xf3a4c0]
00e611a0  488908                  MOV qword ptr [RAX],RCX
00e611a3  488d156608c900          LEA RDX,[0x1af1a10]
00e611aa  48895008                MOV qword ptr [RAX + 0x8],RDX
00e611ae  48894810                MOV qword ptr [RAX + 0x10],RCX
00e611b2  488d0d6708c900          LEA RCX,[0x1af1a20]
00e611b9  48894818                MOV qword ptr [RAX + 0x18],RCX
00e611bd  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e611c5  4889c1                  MOV RCX,RAX
00e611c8  bf02000000              MOV EDI,0x2
00e611cd  4889fe                  MOV RSI,RDI
00e611d0  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e611d8  e8c3acebff              CALL 0x00d1bea0
00e611dd  b890010000              MOV EAX,0x190
00e611e2  bbe9030000              MOV EBX,0x3e9
00e611e7  488d0da79f2a00          LEA RCX,[0x110b195]
00e611ee  bf1a000000              MOV EDI,0x1a
00e611f3  4881c478110000          ADD RSP,0x1178
00e611fa  5d                      POP RBP
00e611fb  c3                      RET
00e611fc  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e61204  488b1d8d114001          MOV RBX,qword ptr [0x02262398]
00e6120b  488d05aee01200          LEA RAX,[0xf8f2c0]
00e61212  e829535bff              CALL 0x00416540
00e61217  488b08                  MOV RCX,qword ptr [RAX]
00e6121a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6121e  b8f4010000              MOV EAX,0x1f4
00e61223  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e6122b  4881c478110000          ADD RSP,0x1178
00e61232  5d                      POP RBP
00e61233  c3                      RET
00e61234  4883c220                ADD RDX,0x20
00e61238  48ffc0                  INC RAX
00e6123b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e61240  4c39c0                  CMP RAX,R8
00e61243  0f8de2000000            JGE 0x00e6132b
00e61249  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e61251  48899424e8030000        MOV qword ptr [RSP + 0x3e8],RDX
00e61259  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e6125d  4c898c2430030000        MOV qword ptr [RSP + 0x330],R9
00e61265  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e61269  488b1a                  MOV RBX,qword ptr [RDX]
00e6126c  48899c2408040000        MOV qword ptr [RSP + 0x408],RBX
00e61274  4c39c9                  CMP RCX,R9
00e61277  7404                    JZ 0x00e6127d
00e61279  31c9                    XOR ECX,ECX
00e6127b  eb3a                    JMP 0x00e612b7
00e6127d  488b06                  MOV RAX,qword ptr [RSI]
00e61280  e8fb645aff              CALL 0x00407780
00e61285  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00e6128d  488b9c2408040000        MOV RBX,qword ptr [RSP + 0x408]
00e61295  488bb42410040000        MOV RSI,qword ptr [RSP + 0x410]
00e6129d  4c8b842440030000        MOV R8,qword ptr [RSP + 0x340]
00e612a5  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e612ad  89c1                    MOV ECX,EAX
00e612af  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e612b7  84c9                    TEST CL,CL
00e612b9  7407                    JZ 0x00e612c2
00e612bb  b901000000              MOV ECX,0x1
00e612c0  eb5e                    JMP 0x00e61320
00e612c2  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e612ca  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e612d2  e88966ebff              CALL 0x00d17960
00e612d7  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e612df  90                      NOP
00e612e0  4839cb                  CMP RBX,RCX
00e612e3  7404                    JZ 0x00e612e9
00e612e5  31c0                    XOR EAX,EAX
00e612e7  eb10                    JMP 0x00e612f9
00e612e9  4889d9                  MOV RCX,RBX
00e612ec  488b9c2408040000        MOV RBX,qword ptr [RSP + 0x408]
00e612f4  e887645aff              CALL 0x00407780
00e612f9  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00e61301  488bb42410040000        MOV RSI,qword ptr [RSP + 0x410]
00e61309  4c8b842440030000        MOV R8,qword ptr [RSP + 0x340]
00e61311  89c1                    MOV ECX,EAX
00e61313  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00e6131b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e61320  84c9                    TEST CL,CL
00e61322  0f840cffffff            JZ 0x00e61234
00e61328  4c39c0                  CMP RAX,R8
00e6132b  0f8df2110000            JGE 0x00e62523
00e61331  440f11bc24200c0000      MOVUPS xmmword ptr [RSP + 0xc20],XMM15
00e6133a  488dbc24280c0000        LEA RDI,[RSP + 0xc28]
00e61342  488d7fd0                LEA RDI,[RDI + -0x30]
00e61346  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6134b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e61350  e8df2f61ff              CALL 0x00474334
00e61355  488b6d00                MOV RBP,qword ptr [RBP]
00e61359  488b16                  MOV RDX,qword ptr [RSI]
00e6135c  48891424                MOV qword ptr [RSP],RDX
00e61360  488d5608                LEA RDX,[RSI + 0x8]
00e61364  488d7c2408              LEA RDI,[RSP + 0x8]
00e61369  4889d6                  MOV RSI,RDX
00e6136c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61371  488d6c24f0              LEA RBP,[RSP + -0x10]
00e61376  e89f3261ff              CALL 0x0047461a
00e6137b  488b6d00                MOV RBP,qword ptr [RBP]
00e6137f  488b9c2490110000        MOV RBX,qword ptr [RSP + 0x1190]
00e61387  488b8c2498110000        MOV RCX,qword ptr [RSP + 0x1198]
00e6138f  488b842488110000        MOV RAX,qword ptr [RSP + 0x1188]
00e61397  e844390000              CALL 0x00e64ce0
00e6139c  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e613a4  48899424200c0000        MOV qword ptr [RSP + 0xc20],RDX
00e613ac  488db42460010000        LEA RSI,[RSP + 0x160]
00e613b4  4889fa                  MOV RDX,RDI
00e613b7  488dbc24280c0000        LEA RDI,[RSP + 0xc28]
00e613bf  90                      NOP
00e613c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e613c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e613ca  e84b3261ff              CALL 0x0047461a
00e613cf  488b6d00                MOV RBP,qword ptr [RBP]
00e613d3  4c8b8c24200c0000        MOV R9,qword ptr [RSP + 0xc20]
00e613db  4c898c24c80a0000        MOV qword ptr [RSP + 0xac8],R9
00e613e3  488dbc24d00a0000        LEA RDI,[RSP + 0xad0]
00e613eb  488db424280c0000        LEA RSI,[RSP + 0xc28]
00e613f3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e613fc  0f1f4000                NOP dword ptr [RAX]
00e61400  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61405  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6140a  e80b3261ff              CALL 0x0047461a
00e6140f  488b6d00                MOV RBP,qword ptr [RBP]
00e61413  4885d2                  TEST RDX,RDX
00e61416  0f85cc100000            JNZ 0x00e624e8
00e6141c  0f1f4000                NOP dword ptr [RAX]
00e61420  84c0                    TEST AL,AL
00e61422  0f84c2000000            JZ 0x00e614ea
00e61428  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e61430  48899c2480030000        MOV qword ptr [RSP + 0x380],RBX
00e61438  488d05e1ae0e00          LEA RAX,[0xf4c320]
00e6143f  90                      NOP
00e61440  e83b0f5bff              CALL 0x00412380
00e61445  48898424e0030000        MOV qword ptr [RSP + 0x3e0],RAX
00e6144d  488d0d6c900d00          LEA RCX,[0xf3a4c0]
00e61454  488908                  MOV qword ptr [RAX],RCX
00e61457  488d15e205c900          LEA RDX,[0x1af1a40]
00e6145e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e61462  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e6146a  488b842480030000        MOV RAX,qword ptr [RSP + 0x380]
00e61472  e8a9e85aff              CALL 0x0040fd20
00e61477  488d0d42900d00          LEA RCX,[0xf3a4c0]
00e6147e  488b9424e0030000        MOV RDX,qword ptr [RSP + 0x3e0]
00e61486  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6148a  833d4f81430100          CMP dword ptr [0x022995e0],0x0
00e61491  7410                    JZ 0x00e614a3
00e61493  e8282861ff              CALL 0x00473cc0
00e61498  498903                  MOV qword ptr [R11],RAX
00e6149b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6149f  4d894308                MOV qword ptr [R11 + 0x8],R8
00e614a3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e614a7  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e614af  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e614b7  4889d1                  MOV RCX,RDX
00e614ba  bf02000000              MOV EDI,0x2
00e614bf  4889fe                  MOV RSI,RDI
00e614c2  e8d9a9ebff              CALL 0x00d1bea0
00e614c7  b890010000              MOV EAX,0x190
00e614cc  bbe9030000              MOV EBX,0x3e9
00e614d1  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00e614d9  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e614e1  4881c478110000          ADD RSP,0x1178
00e614e8  5d                      POP RBP
00e614e9  c3                      RET
00e614ea  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e614f2  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e614fa  e82190ebff              CALL 0x00d1a520
00e614ff  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e61507  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e6150f  4883790806              CMP qword ptr [RCX + 0x8],0x6
00e61514  7c27                    JL 0x00e6153d
00e61516  488b01                  MOV RAX,qword ptr [RCX]
00e61519  488d1de60f2900          LEA RBX,[0x10f2506]
00e61520  b906000000              MOV ECX,0x6
00e61525  e856625aff              CALL 0x00407780
00e6152a  84c0                    TEST AL,AL
00e6152c  7407                    JZ 0x00e61535
00e6152e  ba01000000              MOV EDX,0x1
00e61533  eb2b                    JMP 0x00e61560
00e61535  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e6153d  488b01                  MOV RAX,qword ptr [RCX]
00e61540  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e61544  bf06000000              MOV EDI,0x6
00e61549  488d0dbc0f2900          LEA RCX,[0x10f250c]
00e61550  e8ab3c6bff              CALL 0x00515200
00e61555  4885c0                  TEST RAX,RAX
00e61558  0f9dc2                  SETGE DL
00e6155b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e61560  84d2                    TEST DL,DL
00e61562  0f840e010000            JZ 0x00e61676
00e61568  488dbc2488090000        LEA RDI,[RSP + 0x988]
00e61570  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e61579  0f1f8000000000          NOP dword ptr [RAX]
00e61580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61585  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6158a  e8ae2d61ff              CALL 0x0047433d
00e6158f  488b6d00                MOV RBP,qword ptr [RBP]
00e61593  488b942488110000        MOV RDX,qword ptr [RSP + 0x1188]
00e6159b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6159f  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e615a3  4d8b4020                MOV R8,qword ptr [R8 + 0x20]
00e615a7  4c8b8c2410040000        MOV R9,qword ptr [RSP + 0x410]
00e615af  498b39                  MOV RDI,qword ptr [R9]
00e615b2  498b7108                MOV RSI,qword ptr [R9 + 0x8]
00e615b6  488b9c2490110000        MOV RBX,qword ptr [RSP + 0x1190]
00e615be  488b8c2498110000        MOV RCX,qword ptr [RSP + 0x1198]
00e615c6  41ffd0                  CALL R8
00e615c9  488dbc2488090000        LEA RDI,[RSP + 0x988]
00e615d1  4889e6                  MOV RSI,RSP
00e615d4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e615dd  0f1f00                  NOP dword ptr [RAX]
00e615e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e615e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e615ea  e8393061ff              CALL 0x00474628
00e615ef  488b6d00                MOV RBP,qword ptr [RBP]
00e615f3  488dbc2448080000        LEA RDI,[RSP + 0x848]
00e615fb  488db42488090000        LEA RSI,[RSP + 0x988]
00e61603  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61608  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6160d  e8163061ff              CALL 0x00474628
00e61612  488b6d00                MOV RBP,qword ptr [RBP]
00e61616  4885c0                  TEST RAX,RAX
00e61619  7523                    JNZ 0x00e6163e
00e6161b  488b8c2430090000        MOV RCX,qword ptr [RSP + 0x930]
00e61623  488b942428090000        MOV RDX,qword ptr [RSP + 0x928]
00e6162b  488bb424f0020000        MOV RSI,qword ptr [RSP + 0x2f0]
00e61633  4889cf                  MOV RDI,RCX
00e61636  4829f1                  SUB RCX,RSI
00e61639  e9aa020000              JMP 0x00e618e8
00e6163e  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e61646  488b1d4b0d4001          MOV RBX,qword ptr [0x02262398]
00e6164d  488d056cdc1200          LEA RAX,[0xf8f2c0]
00e61654  e8e74e5bff              CALL 0x00416540
00e61659  488b08                  MOV RCX,qword ptr [RAX]
00e6165c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e61660  b8f4010000              MOV EAX,0x1f4
00e61665  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e6166d  4881c478110000          ADD RSP,0x1178
00e61674  5d                      POP RBP
00e61675  c3                      RET
00e61676  440f11bc24d8040000      MOVUPS xmmword ptr [RSP + 0x4d8],XMM15
00e6167f  440f11bc24e8040000      MOVUPS xmmword ptr [RSP + 0x4e8],XMM15
00e61688  440f11bc24f8040000      MOVUPS xmmword ptr [RSP + 0x4f8],XMM15
00e61691  488dbc2478070000        LEA RDI,[RSP + 0x778]
00e61699  488d7fd0                LEA RDI,[RDI + -0x30]
00e6169d  0f1f00                  NOP dword ptr [RAX]
00e616a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e616a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e616aa  e8b32c61ff              CALL 0x00474362
00e616af  488b6d00                MOV RBP,qword ptr [RBP]
00e616b3  488d842478070000        LEA RAX,[RSP + 0x778]
00e616bb  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00e616c3  e8388f5fff              CALL 0x0045a600
00e616c8  898424e4040000          MOV dword ptr [RSP + 0x4e4],EAX
00e616cf  440f11bc24a8040000      MOVUPS xmmword ptr [RSP + 0x4a8],XMM15
00e616d8  440f11bc24b8040000      MOVUPS xmmword ptr [RSP + 0x4b8],XMM15
00e616e1  440f11bc24c8040000      MOVUPS xmmword ptr [RSP + 0x4c8],XMM15
00e616ea  488dbc24a8060000        LEA RDI,[RSP + 0x6a8]
00e616f2  488d7fd0                LEA RDI,[RDI + -0x30]
00e616f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e616ff  90                      NOP
00e61700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6170a  e8532c61ff              CALL 0x00474362
00e6170f  488b6d00                MOV RBP,qword ptr [RBP]
00e61713  488d8424a8060000        LEA RAX,[RSP + 0x6a8]
00e6171b  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00e61723  e8d88e5fff              CALL 0x0045a600
00e61728  898424b4040000          MOV dword ptr [RSP + 0x4b4],EAX
00e6172f  488dbc24780f0000        LEA RDI,[RSP + 0xf78]
00e61737  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e61740  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61745  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6174a  e8a92b61ff              CALL 0x004742f8
00e6174f  488b6d00                MOV RBP,qword ptr [RBP]
00e61753  e8085aebff              CALL 0x00d17160
00e61758  488dbc24780f0000        LEA RDI,[RSP + 0xf78]
00e61760  4889e6                  MOV RSI,RSP
00e61763  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61768  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6176d  e80e2e61ff              CALL 0x00474580
00e61772  488b6d00                MOV RBP,qword ptr [RBP]
00e61776  488dbc24780d0000        LEA RDI,[RSP + 0xd78]
00e6177e  488db424780f0000        LEA RSI,[RSP + 0xf78]
00e61786  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e6178b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e61790  e8eb2d61ff              CALL 0x00474580
00e61795  488b6d00                MOV RBP,qword ptr [RBP]
00e61799  4885c0                  TEST RAX,RAX
00e6179c  7412                    JZ 0x00e617b0
00e6179e  488d9424a8040000        LEA RDX,[RSP + 0x4a8]
00e617a6  488d8424d8040000        LEA RAX,[RSP + 0x4d8]
00e617ae  eb60                    JMP 0x00e61810
00e617b0  488b9c24100e0000        MOV RBX,qword ptr [RSP + 0xe10]
00e617b8  48899c2488030000        MOV qword ptr [RSP + 0x388],RBX
00e617c0  488d0539ad1200          LEA RAX,[0xf8c500]
00e617c7  488d0da3852900          LEA RCX,[0x10f9d71]
00e617ce  bf0c000000              MOV EDI,0xc
00e617d3  e8e85e5bff              CALL 0x004176c0
00e617d8  488b10                  MOV RDX,qword ptr [RAX]
00e617db  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e617e3  488d0516ad1200          LEA RAX,[0xf8c500]
00e617ea  488b9c2488030000        MOV RBX,qword ptr [RSP + 0x388]
00e617f2  488d0ddd962900          LEA RCX,[0x10faed6]
00e617f9  bf0d000000              MOV EDI,0xd
00e617fe  6690                    NOP
00e61800  e8bb5e5bff              CALL 0x004176c0
00e61805  488b10                  MOV RDX,qword ptr [RAX]
00e61808  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00e61810  4889942490030000        MOV qword ptr [RSP + 0x390],RDX
00e61818  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00e61820  488bb42410040000        MOV RSI,qword ptr [RSP + 0x410]
00e61828  488b0e                  MOV RCX,qword ptr [RSI]
00e6182b  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e6182f  4889d3                  MOV RBX,RDX
00e61832  488d0507ac1200          LEA RAX,[0xf8c440]
00e61839  e8825e5bff              CALL 0x004176c0
00e6183e  48833800                CMP qword ptr [RAX],0x0
00e61842  7f07                    JG 0x00e6184b
00e61844  ba00040000              MOV EDX,0x400
00e61849  eb26                    JMP 0x00e61871
00e6184b  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e61853  488b0a                  MOV RCX,qword ptr [RDX]
00e61856  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e6185a  488d05dfab1200          LEA RAX,[0xf8c440]
00e61861  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e61869  e8525e5bff              CALL 0x004176c0
00e6186e  488b10                  MOV RDX,qword ptr [RAX]
00e61871  48899424d8020000        MOV qword ptr [RSP + 0x2d8],RDX
00e61879  488bb42410040000        MOV RSI,qword ptr [RSP + 0x410]
00e61881  488b0e                  MOV RCX,qword ptr [RSI]
00e61884  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e61888  488d05b1ab1200          LEA RAX,[0xf8c440]
00e6188f  488b9c2498030000        MOV RBX,qword ptr [RSP + 0x398]
00e61897  e8245e5bff              CALL 0x004176c0
00e6189c  48833800                CMP qword ptr [RAX],0x0
00e618a0  7f07                    JG 0x00e618a9
00e618a2  ba00080000              MOV EDX,0x800
00e618a7  eb26                    JMP 0x00e618cf
00e618a9  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e618b1  488b0a                  MOV RCX,qword ptr [RDX]
00e618b4  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e618b8  488d0581ab1200          LEA RAX,[0xf8c440]
00e618bf  488b9c2498030000        MOV RBX,qword ptr [RSP + 0x398]
00e618c7  e8f45d5bff              CALL 0x004176c0
00e618cc  488b10                  MOV RDX,qword ptr [RAX]
00e618cf  488bb424f0020000        MOV RSI,qword ptr [RSP + 0x2f0]
00e618d7  4889d1                  MOV RCX,RDX
00e618da  4829f1                  SUB RCX,RSI
00e618dd  4889d7                  MOV RDI,RDX
00e618e0  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e618e8  4c8b842410040000        MOV R8,qword ptr [RSP + 0x410]
00e618f0  4d8b88a0000000          MOV R9,qword ptr [R8 + 0xa0]
00e618f7  4d85c9                  TEST R9,R9
00e618fa  7403                    JZ 0x00e618ff
00e618fc  498b09                  MOV RCX,qword ptr [R9]
00e618ff  4d8b8888000000          MOV R9,qword ptr [R8 + 0x88]
00e61906  4d85c9                  TEST R9,R9
00e61909  7405                    JZ 0x00e61910
00e6190b  4d8b09                  MOV R9,qword ptr [R9]
00e6190e  eb06                    JMP 0x00e61916
00e61910  41b901000000            MOV R9D,0x1
00e61916  4839d6                  CMP RSI,RDX
00e61919  0f8f8a0b0000            JG 0x00e624a9
00e6191f  4c898c24e0020000        MOV qword ptr [RSP + 0x2e0],R9
00e61927  4889bc24e8020000        MOV qword ptr [RSP + 0x2e8],RDI
00e6192f  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e61937  48899424d8020000        MOV qword ptr [RSP + 0x2d8],RDX
00e6193f  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61947  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e6194f  e8cc8eebff              CALL 0x00d1a820
00e61954  488b8c24d8020000        MOV RCX,qword ptr [RSP + 0x2d8]
00e6195c  0f1f4000                NOP dword ptr [RAX]
00e61960  4839c8                  CMP RAX,RCX
00e61963  0f8eb0000000            JLE 0x00e61a19
00e61969  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61971  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61979  e8e29febff              CALL 0x00d1b960
00e6197e  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e61986  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e6198e  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61996  e8858eebff              CALL 0x00d1a820
00e6199b  440f11bc2458040000      MOVUPS xmmword ptr [RSP + 0x458],XMM15
00e619a4  440f11bc2468040000      MOVUPS xmmword ptr [RSP + 0x468],XMM15
00e619ad  488d0d0c8b0d00          LEA RCX,[0xf3a4c0]
00e619b4  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00e619bc  488d158d00c900          LEA RDX,[0x1af1a50]
00e619c3  4889942460040000        MOV qword ptr [RSP + 0x460],RDX
00e619cb  e8d0e25aff              CALL 0x0040fca0
00e619d0  488d0d698c0d00          LEA RCX,[0xf3a640]
00e619d7  48898c2468040000        MOV qword ptr [RSP + 0x468],RCX
00e619df  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e619e7  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e619ec  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e619f5  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e619fd  31db                    XOR EBX,EBX
00e619ff  31ff                    XOR EDI,EDI
00e61a01  488db42458040000        LEA RSI,[RSP + 0x458]
00e61a09  41b802000000            MOV R8D,0x2
00e61a0f  4d89c1                  MOV R9,R8
00e61a12  31c9                    XOR ECX,ECX
00e61a14  e8a73ec7ff              CALL 0x00ad58c0
00e61a19  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e61a21  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e61a29  488d340a                LEA RSI,[RDX + RCX*0x1]
00e61a2d  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00e61a35  4839f0                  CMP RAX,RSI
00e61a38  7c05                    JL 0x00e61a3f
00e61a3a  4885d2                  TEST RDX,RDX
00e61a3d  7f3f                    JG 0x00e61a7e
00e61a3f  bb0a000000              MOV EBX,0xa
00e61a44  e817b762ff              CALL 0x0048d160
00e61a49  b956000000              MOV ECX,0x56
00e61a4e  4889c7                  MOV RDI,RAX
00e61a51  4889de                  MOV RSI,RBX
00e61a54  31c0                    XOR EAX,EAX
00e61a56  488d1d21632d00          LEA RBX,[0x1137d7e]
00e61a5d  0f1f00                  NOP dword ptr [RAX]
00e61a60  e81b7a5fff              CALL 0x00459480
00e61a65  4889c1                  MOV RCX,RAX
00e61a68  4889df                  MOV RDI,RBX
00e61a6b  b890010000              MOV EAX,0x190
00e61a70  bbe9030000              MOV EBX,0x3e9
00e61a75  4881c478110000          ADD RSP,0x1178
00e61a7c  5d                      POP RBP
00e61a7d  c3                      RET
00e61a7e  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61a86  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61a8e  e88d8debff              CALL 0x00d1a820
00e61a93  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e61a9b  488d1401                LEA RDX,[RCX + RAX*0x1]
00e61a9f  488bb424e8020000        MOV RSI,qword ptr [RSP + 0x2e8]
00e61aa7  4839d6                  CMP RSI,RDX
00e61aaa  0f8dbd000000            JGE 0x00e61b6d
00e61ab0  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61ab8  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61ac0  e89b9eebff              CALL 0x00d1b960
00e61ac5  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e61acd  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61ad5  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61add  0f1f00                  NOP dword ptr [RAX]
00e61ae0  e83b8debff              CALL 0x00d1a820
00e61ae5  440f11bc2438040000      MOVUPS xmmword ptr [RSP + 0x438],XMM15
00e61aee  440f11bc2448040000      MOVUPS xmmword ptr [RSP + 0x448],XMM15
00e61af7  488d0dc2890d00          LEA RCX,[0xf3a4c0]
00e61afe  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00e61b06  488d1543ffc800          LEA RDX,[0x1af1a50]
00e61b0d  4889942440040000        MOV qword ptr [RSP + 0x440],RDX
00e61b15  e886e15aff              CALL 0x0040fca0
00e61b1a  488d0d1f8b0d00          LEA RCX,[0xf3a640]
00e61b21  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e61b29  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00e61b31  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e61b36  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e61b3f  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00e61b47  31db                    XOR EBX,EBX
00e61b49  31ff                    XOR EDI,EDI
00e61b4b  488db42438040000        LEA RSI,[RSP + 0x438]
00e61b53  41b802000000            MOV R8D,0x2
00e61b59  4d89c1                  MOV R9,R8
00e61b5c  31c9                    XOR ECX,ECX
00e61b5e  6690                    NOP
00e61b60  e85b3dc7ff              CALL 0x00ad58c0
00e61b65  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e61b6d  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e61b75  488bb2e0000000          MOV RSI,qword ptr [RDX + 0xe0]
00e61b7c  0f1f4000                NOP dword ptr [RAX]
00e61b80  4885f6                  TEST RSI,RSI
00e61b83  7409                    JZ 0x00e61b8e
00e61b85  488b3e                  MOV RDI,qword ptr [RSI]
00e61b88  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e61b8c  eb04                    JMP 0x00e61b92
00e61b8e  31f6                    XOR ESI,ESI
00e61b90  31ff                    XOR EDI,EDI
00e61b92  4889bc2468030000        MOV qword ptr [RSP + 0x368],RDI
00e61b9a  4889b424c8020000        MOV qword ptr [RSP + 0x2c8],RSI
00e61ba2  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61baa  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61bb2  e8a95debff              CALL 0x00d17960
00e61bb7  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e61bbf  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00e61bc7  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61bcf  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61bd7  e8445bebff              CALL 0x00d17720
00e61bdc  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e61be4  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e61bec  480fafca                IMUL RCX,RDX
00e61bf0  488dbc2418060000        LEA RDI,[RSP + 0x618]
00e61bf8  488d7fd0                LEA RDI,[RDI + -0x30]
00e61bfc  0f1f4000                NOP dword ptr [RAX]
00e61c00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61c05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e61c0a  e86a2761ff              CALL 0x00474379
00e61c0f  488b6d00                MOV RBP,qword ptr [RBP]
00e61c13  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e61c1b  4889942418060000        MOV qword ptr [RSP + 0x618],RDX
00e61c23  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00e61c2b  4889942420060000        MOV qword ptr [RSP + 0x620],RDX
00e61c33  488b942408040000        MOV RDX,qword ptr [RSP + 0x408]
00e61c3b  4889942428060000        MOV qword ptr [RSP + 0x628],RDX
00e61c43  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e61c4b  4889942430060000        MOV qword ptr [RSP + 0x630],RDX
00e61c53  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e61c5b  4889942438060000        MOV qword ptr [RSP + 0x638],RDX
00e61c63  48898c2440060000        MOV qword ptr [RSP + 0x640],RCX
00e61c6b  4889842460060000        MOV qword ptr [RSP + 0x660],RAX
00e61c73  48899c2468060000        MOV qword ptr [RSP + 0x668],RBX
00e61c7b  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e61c83  48898c2470060000        MOV qword ptr [RSP + 0x670],RCX
00e61c8b  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e61c93  48898c2478060000        MOV qword ptr [RSP + 0x678],RCX
00e61c9b  488b8c2488110000        MOV RCX,qword ptr [RSP + 0x1188]
00e61ca3  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e61ca7  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e61cab  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e61caf  4889e7                  MOV RDI,RSP
00e61cb2  488db42418060000        LEA RSI,[RSP + 0x618]
00e61cba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e61cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e61cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e61cca  e8f32961ff              CALL 0x004746c2
00e61ccf  488b6d00                MOV RBP,qword ptr [RBP]
00e61cd3  488b9c2490110000        MOV RBX,qword ptr [RSP + 0x1190]
00e61cdb  4889ca                  MOV RDX,RCX
00e61cde  488b8c2498110000        MOV RCX,qword ptr [RSP + 0x1198]
00e61ce6  ffd2                    CALL RDX
00e61ce8  4885f6                  TEST RSI,RSI
00e61ceb  0f857d070000            JNZ 0x00e6246e
00e61cf1  483d98750000            CMP RAX,0x7598
00e61cf7  0f84ba060000            JZ 0x00e623b7
00e61cfd  0f1f00                  NOP dword ptr [RAX]
00e61d00  483d97750000            CMP RAX,0x7597
00e61d06  0f84f3050000            JZ 0x00e622ff
00e61d0c  483d95750000            CMP RAX,0x7595
00e61d12  0f8430050000            JZ 0x00e62248
00e61d18  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e61d20  483d96750000            CMP RAX,0x7596
00e61d26  0f8463040000            JZ 0x00e6218f
00e61d2c  4885c0                  TEST RAX,RAX
00e61d2f  0f84c2000000            JZ 0x00e61df7
00e61d35  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e61d3d  488d05dca50e00          LEA RAX,[0xf4c320]
00e61d44  e837065bff              CALL 0x00412380
00e61d49  48898424d8030000        MOV qword ptr [RSP + 0x3d8],RAX
00e61d51  488d0d68870d00          LEA RCX,[0xf3a4c0]
00e61d58  488908                  MOV qword ptr [RAX],RCX
00e61d5b  488d0d3efdc800          LEA RCX,[0x1af1aa0]
00e61d62  48894808                MOV qword ptr [RAX + 0x8],RCX
00e61d66  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00e61d6e  e82ddf5aff              CALL 0x0040fca0
00e61d73  488d0dc6880d00          LEA RCX,[0xf3a640]
00e61d7a  488b9424d8030000        MOV RDX,qword ptr [RSP + 0x3d8]
00e61d82  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e61d86  833d5378430100          CMP dword ptr [0x022995e0],0x0
00e61d8d  7410                    JZ 0x00e61d9f
00e61d8f  e82c1f61ff              CALL 0x00473cc0
00e61d94  498903                  MOV qword ptr [R11],RAX
00e61d97  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e61d9b  4d894308                MOV qword ptr [R11 + 0x8],R8
00e61d9f  48894218                MOV qword ptr [RDX + 0x18],RAX
00e61da3  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e61dab  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e61db3  4889d1                  MOV RCX,RDX
00e61db6  bf02000000              MOV EDI,0x2
00e61dbb  4889fe                  MOV RSI,RDI
00e61dbe  6690                    NOP
00e61dc0  e8dba0ebff              CALL 0x00d1bea0
00e61dc5  488b1dcc054001          MOV RBX,qword ptr [0x02262398]
00e61dcc  488d05edd41200          LEA RAX,[0xf8f2c0]
00e61dd3  b9eb030000              MOV ECX,0x3eb
00e61dd8  e863475bff              CALL 0x00416540
00e61ddd  488b08                  MOV RCX,qword ptr [RAX]
00e61de0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e61de4  b8f4010000              MOV EAX,0x1f4
00e61de9  bbeb030000              MOV EBX,0x3eb
00e61dee  4881c478110000          ADD RSP,0x1178
00e61df5  5d                      POP RBP
00e61df6  c3                      RET
00e61df7  4889f8                  MOV RAX,RDI
00e61dfa  e8a1de5aff              CALL 0x0040fca0
00e61dff  488b8c2490110000        MOV RCX,qword ptr [RSP + 0x1190]
00e61e07  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e61e0e  488d1d973e2a00          LEA RBX,[0x1105cac]
00e61e15  488d3d24880d00          LEA RDI,[0xf3a640]
00e61e1c  4889c6                  MOV RSI,RAX
00e61e1f  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e61e27  b916000000              MOV ECX,0x16
00e61e2c  ffd2                    CALL RDX
00e61e2e  440f11bc2478040000      MOVUPS xmmword ptr [RSP + 0x478],XMM15
00e61e37  440f11bc2488040000      MOVUPS xmmword ptr [RSP + 0x488],XMM15
00e61e40  440f11bc2498040000      MOVUPS xmmword ptr [RSP + 0x498],XMM15
00e61e49  488d0550a61200          LEA RAX,[0xf8c4a0]
00e61e50  bb09000000              MOV EBX,0x9
00e61e55  488d8c2478040000        LEA RCX,[RSP + 0x478]
00e61e5d  0f1f00                  NOP dword ptr [RAX]
00e61e60  e8fb0f5bff              CALL 0x00412e60
00e61e65  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e61e6d  4889c3                  MOV RBX,RAX
00e61e70  488d0d015e2900          LEA RCX,[0x10f7c78]
00e61e77  bf0a000000              MOV EDI,0xa
00e61e7c  488d051da61200          LEA RAX,[0xf8c4a0]
00e61e83  e8d85f5bff              CALL 0x00417e60
00e61e88  c60001                  MOV byte ptr [RAX],0x1
00e61e8b  488d050ea61200          LEA RAX,[0xf8c4a0]
00e61e92  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61e9a  488d0de15d2900          LEA RCX,[0x10f7c82]
00e61ea1  bf0a000000              MOV EDI,0xa
00e61ea6  e8b55f5bff              CALL 0x00417e60
00e61eab  c60001                  MOV byte ptr [RAX],0x1
00e61eae  488d05eba51200          LEA RAX,[0xf8c4a0]
00e61eb5  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61ebd  488d0dc85d2900          LEA RCX,[0x10f7c8c]
00e61ec4  bf0a000000              MOV EDI,0xa
00e61ec9  e8925f5bff              CALL 0x00417e60
00e61ece  c60001                  MOV byte ptr [RAX],0x1
00e61ed1  488d05c8a51200          LEA RAX,[0xf8c4a0]
00e61ed8  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61ee0  488d0daf5d2900          LEA RCX,[0x10f7c96]
00e61ee7  bf0a000000              MOV EDI,0xa
00e61eec  e86f5f5bff              CALL 0x00417e60
00e61ef1  c60001                  MOV byte ptr [RAX],0x1
00e61ef4  488d05a5a51200          LEA RAX,[0xf8c4a0]
00e61efb  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61f03  488d0d965d2900          LEA RCX,[0x10f7ca0]
00e61f0a  bf0a000000              MOV EDI,0xa
00e61f0f  e84c5f5bff              CALL 0x00417e60
00e61f14  c60001                  MOV byte ptr [RAX],0x1
00e61f17  488d0582a51200          LEA RAX,[0xf8c4a0]
00e61f1e  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61f26  488d0d7d5d2900          LEA RCX,[0x10f7caa]
00e61f2d  bf0a000000              MOV EDI,0xa
00e61f32  e8295f5bff              CALL 0x00417e60
00e61f37  c60001                  MOV byte ptr [RAX],0x1
00e61f3a  488d055fa51200          LEA RAX,[0xf8c4a0]
00e61f41  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61f49  488d0d645d2900          LEA RCX,[0x10f7cb4]
00e61f50  bf0a000000              MOV EDI,0xa
00e61f55  e8065f5bff              CALL 0x00417e60
00e61f5a  c60001                  MOV byte ptr [RAX],0x1
00e61f5d  488d053ca51200          LEA RAX,[0xf8c4a0]
00e61f64  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61f6c  488d0d4b5d2900          LEA RCX,[0x10f7cbe]
00e61f73  bf0a000000              MOV EDI,0xa
00e61f78  e8e35e5bff              CALL 0x00417e60
00e61f7d  c60001                  MOV byte ptr [RAX],0x1
00e61f80  488d0519a51200          LEA RAX,[0xf8c4a0]
00e61f87  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61f8f  488d0d325d2900          LEA RCX,[0x10f7cc8]
00e61f96  bf0a000000              MOV EDI,0xa
00e61f9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e61fa0  e8bb5e5bff              CALL 0x00417e60
00e61fa5  c60001                  MOV byte ptr [RAX],0x1
00e61fa8  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e61fb0  488b89e0000000          MOV RCX,qword ptr [RCX + 0xe0]
00e61fb7  4885c9                  TEST RCX,RCX
00e61fba  7456                    JZ 0x00e62012
00e61fbc  488b11                  MOV RDX,qword ptr [RCX]
00e61fbf  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e61fc3  488d05d6a41200          LEA RAX,[0xf8c4a0]
00e61fca  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e61fd2  4889d1                  MOV RCX,RDX
00e61fd5  e8a65a5bff              CALL 0x00417a80
00e61fda  84db                    TEST BL,BL
00e61fdc  7434                    JZ 0x00e62012
00e61fde  488b942490110000        MOV RDX,qword ptr [RSP + 0x1190]
00e61fe6  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e61fed  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e61ff5  488d1dd65c2900          LEA RBX,[0x10f7cd2]
00e61ffc  b90a000000              MOV ECX,0xa
00e62001  488d3df8840d00          LEA RDI,[0xf3a500]
00e62008  488d35b90a3b01          LEA RSI,[0x2212ac8]
00e6200f  41ffd0                  CALL R8
00e62012  488d05c7392600          LEA RAX,[0x10c59e0]
00e62019  488d9c24c80a0000        LEA RBX,[RSP + 0xac8]
00e62021  e89ada5aff              CALL 0x0040fac0
00e62026  4889c3                  MOV RBX,RAX
00e62029  488d05b0392600          LEA RAX,[0x10c59e0]
00e62030  e82bfc6bff              CALL 0x00521c60
00e62035  48899c2418030000        MOV qword ptr [RSP + 0x318],RBX
00e6203d  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e62045  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e6204d  488b942490110000        MOV RDX,qword ptr [RSP + 0x1190]
00e62055  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e6205c  488b842498110000        MOV RAX,qword ptr [RSP + 0x1198]
00e62064  ffd2                    CALL RDX
00e62066  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00e6206e  488d056b871a00          LEA RAX,[0x100a7e0]
00e62075  e806035bff              CALL 0x00412380
00e6207a  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e62082  48894808                MOV qword ptr [RAX + 0x8],RCX
00e62086  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e6208e  48894810                MOV qword ptr [RAX + 0x10],RCX
00e62092  833d4775430100          CMP dword ptr [0x022995e0],0x0
00e62099  750a                    JNZ 0x00e620a5
00e6209b  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e620a3  eb10                    JMP 0x00e620b5
00e620a5  e8f61b61ff              CALL 0x00473ca0
00e620aa  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e620b2  498913                  MOV qword ptr [R11],RDX
00e620b5  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e620bd  488910                  MOV qword ptr [RAX],RDX
00e620c0  488d1dd949c900          LEA RBX,[0x1af6aa0]
00e620c7  4889c1                  MOV RCX,RAX
00e620ca  488d05cf3e1400          LEA RAX,[0xfa5fa0]
00e620d1  e8aade5aff              CALL 0x0040ff80
00e620d6  4885c0                  TEST RAX,RAX
00e620d9  743c                    JZ 0x00e62117
00e620db  488d0dbe49c900          LEA RCX,[0x1af6aa0]
00e620e2  48898c2428040000        MOV qword ptr [RSP + 0x428],RCX
00e620ea  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e620f2  48898c2430040000        MOV qword ptr [RSP + 0x430],RCX
00e620fa  488d05df7d1a00          LEA RAX,[0x1009ee0]
00e62101  488d9c2428040000        LEA RBX,[RSP + 0x428]
00e62109  e8b2d95aff              CALL 0x0040fac0
00e6210e  488d0d8392c900          LEA RCX,[0x1afb398]
00e62115  eb3a                    JMP 0x00e62151
00e62117  488d0d8249c900          LEA RCX,[0x1af6aa0]
00e6211e  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e62126  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e6212e  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e62136  488d0543a91900          LEA RAX,[0xffca80]
00e6213d  488d9c2418040000        LEA RBX,[RSP + 0x418]
00e62145  e876d95aff              CALL 0x0040fac0
00e6214a  488d0d6f92c900          LEA RCX,[0x1afb3c0]
00e62151  488b942400040000        MOV RDX,qword ptr [RSP + 0x400]
00e62159  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e6215d  833d7c74430100          CMP dword ptr [0x022995e0],0x0
00e62164  7410                    JZ 0x00e62176
00e62166  e8551b61ff              CALL 0x00473cc0
00e6216b  498903                  MOV qword ptr [R11],RAX
00e6216e  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e62172  49897308                MOV qword ptr [R11 + 0x8],RSI
00e62176  48894248                MOV qword ptr [RDX + 0x48],RAX
00e6217a  b8c8000000              MOV EAX,0xc8
00e6217f  31db                    XOR EBX,EBX
00e62181  31c9                    XOR ECX,ECX
00e62183  4889df                  MOV RDI,RBX
00e62186  4881c478110000          ADD RSP,0x1178
00e6218d  5d                      POP RBP
00e6218e  c3                      RET
00e6218f  488d058aa10e00          LEA RAX,[0xf4c320]
00e62196  e8e5015bff              CALL 0x00412380
00e6219b  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00e621a3  488d0d16830d00          LEA RCX,[0xf3a4c0]
00e621aa  488908                  MOV qword ptr [RAX],RCX
00e621ad  488d0ddcf8c800          LEA RCX,[0x1af1a90]
00e621b4  48894808                MOV qword ptr [RAX + 0x8],RCX
00e621b8  b896750000              MOV EAX,0x7596
00e621bd  0f1f00                  NOP dword ptr [RAX]
00e621c0  e8dbda5aff              CALL 0x0040fca0
00e621c5  488d0d74840d00          LEA RCX,[0xf3a640]
00e621cc  488b9424d0030000        MOV RDX,qword ptr [RSP + 0x3d0]
00e621d4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e621d8  833d0174430100          CMP dword ptr [0x022995e0],0x0
00e621df  90                      NOP
00e621e0  7410                    JZ 0x00e621f2
00e621e2  e8d91a61ff              CALL 0x00473cc0
00e621e7  498903                  MOV qword ptr [R11],RAX
00e621ea  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e621ee  4d894308                MOV qword ptr [R11 + 0x8],R8
00e621f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e621f6  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e621fe  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e62206  4889d1                  MOV RCX,RDX
00e62209  bf02000000              MOV EDI,0x2
00e6220e  4889fe                  MOV RSI,RDI
00e62211  e88a9cebff              CALL 0x00d1bea0
00e62216  488b1d7b014001          MOV RBX,qword ptr [0x02262398]
00e6221d  488d059cd01200          LEA RAX,[0xf8f2c0]
00e62224  b9f0030000              MOV ECX,0x3f0
00e62229  e812435bff              CALL 0x00416540
00e6222e  488b08                  MOV RCX,qword ptr [RAX]
00e62231  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e62235  b891010000              MOV EAX,0x191
00e6223a  bbf0030000              MOV EBX,0x3f0
00e6223f  4881c478110000          ADD RSP,0x1178
00e62246  5d                      POP RBP
00e62247  c3                      RET
00e62248  488d05d1a00e00          LEA RAX,[0xf4c320]
00e6224f  e82c015bff              CALL 0x00412380
00e62254  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e6225c  488d0d5d820d00          LEA RCX,[0xf3a4c0]
00e62263  488908                  MOV qword ptr [RAX],RCX
00e62266  488d0d13f8c800          LEA RCX,[0x1af1a80]
00e6226d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e62271  b895750000              MOV EAX,0x7595
00e62276  e825da5aff              CALL 0x0040fca0
00e6227b  488d0dbe830d00          LEA RCX,[0xf3a640]
00e62282  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e6228a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e6228e  833d4b73430100          CMP dword ptr [0x022995e0],0x0
00e62295  7410                    JZ 0x00e622a7
00e62297  e8241a61ff              CALL 0x00473cc0
00e6229c  498903                  MOV qword ptr [R11],RAX
00e6229f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e622a3  4d894308                MOV qword ptr [R11 + 0x8],R8
00e622a7  48894218                MOV qword ptr [RDX + 0x18],RAX
00e622ab  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e622b3  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e622bb  4889d1                  MOV RCX,RDX
00e622be  bf02000000              MOV EDI,0x2
00e622c3  4889fe                  MOV RSI,RDI
00e622c6  e8d59bebff              CALL 0x00d1bea0
00e622cb  488b1dc6004001          MOV RBX,qword ptr [0x02262398]
00e622d2  488d05e7cf1200          LEA RAX,[0xf8f2c0]
00e622d9  b9ef030000              MOV ECX,0x3ef
00e622de  6690                    NOP
00e622e0  e85b425bff              CALL 0x00416540
00e622e5  488b08                  MOV RCX,qword ptr [RAX]
00e622e8  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e622ec  b891010000              MOV EAX,0x191
00e622f1  bbef030000              MOV EBX,0x3ef
00e622f6  4881c478110000          ADD RSP,0x1178
00e622fd  5d                      POP RBP
00e622fe  c3                      RET
00e622ff  488d051aa00e00          LEA RAX,[0xf4c320]
00e62306  e875005bff              CALL 0x00412380
00e6230b  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00e62313  488d0da6810d00          LEA RCX,[0xf3a4c0]
00e6231a  488908                  MOV qword ptr [RAX],RCX
00e6231d  488d0d4cf7c800          LEA RCX,[0x1af1a70]
00e62324  48894808                MOV qword ptr [RAX + 0x8],RCX
00e62328  b897750000              MOV EAX,0x7597
00e6232d  e86ed95aff              CALL 0x0040fca0
00e62332  488d0d07830d00          LEA RCX,[0xf3a640]
00e62339  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00e62341  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e62345  833d9472430100          CMP dword ptr [0x022995e0],0x0
00e6234c  7410                    JZ 0x00e6235e
00e6234e  e86d1961ff              CALL 0x00473cc0
00e62353  498903                  MOV qword ptr [R11],RAX
00e62356  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6235a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e6235e  48894218                MOV qword ptr [RDX + 0x18],RAX
00e62362  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e6236a  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e62372  4889d1                  MOV RCX,RDX
00e62375  bf02000000              MOV EDI,0x2
00e6237a  4889fe                  MOV RSI,RDI
00e6237d  0f1f00                  NOP dword ptr [RAX]
00e62380  e81b9bebff              CALL 0x00d1bea0
00e62385  488b1d0c004001          MOV RBX,qword ptr [0x02262398]
00e6238c  488d052dcf1200          LEA RAX,[0xf8f2c0]
00e62393  b9ee030000              MOV ECX,0x3ee
00e62398  e8a3415bff              CALL 0x00416540
00e6239d  488b08                  MOV RCX,qword ptr [RAX]
00e623a0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e623a4  b891010000              MOV EAX,0x191
00e623a9  bbee030000              MOV EBX,0x3ee
00e623ae  4881c478110000          ADD RSP,0x1178
00e623b5  5d                      POP RBP
00e623b6  c3                      RET
00e623b7  488d05629f0e00          LEA RAX,[0xf4c320]
00e623be  6690                    NOP
00e623c0  e8bbff5aff              CALL 0x00412380
00e623c5  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e623cd  488d0dec800d00          LEA RCX,[0xf3a4c0]
00e623d4  488908                  MOV qword ptr [RAX],RCX
00e623d7  488d0d82f6c800          LEA RCX,[0x1af1a60]
00e623de  48894808                MOV qword ptr [RAX + 0x8],RCX
00e623e2  b898750000              MOV EAX,0x7598
00e623e7  e8b4d85aff              CALL 0x0040fca0
00e623ec  488d0d4d820d00          LEA RCX,[0xf3a640]
00e623f3  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e623fb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e623ff  833dda71430100          CMP dword ptr [0x022995e0],0x0
00e62406  7410                    JZ 0x00e62418
00e62408  e8b31861ff              CALL 0x00473cc0
00e6240d  498903                  MOV qword ptr [R11],RAX
00e62410  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e62414  4d894308                MOV qword ptr [R11 + 0x8],R8
00e62418  48894218                MOV qword ptr [RDX + 0x18],RAX
00e6241c  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e62424  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e6242c  4889d1                  MOV RCX,RDX
00e6242f  bf02000000              MOV EDI,0x2
00e62434  4889fe                  MOV RSI,RDI
00e62437  e8649aebff              CALL 0x00d1bea0
00e6243c  488b1d55ff3f01          MOV RBX,qword ptr [0x02262398]
00e62443  488d0576ce1200          LEA RAX,[0xf8f2c0]
00e6244a  b9ec030000              MOV ECX,0x3ec
00e6244f  e8ec405bff              CALL 0x00416540
00e62454  488b08                  MOV RCX,qword ptr [RAX]
00e62457  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6245b  b891010000              MOV EAX,0x191
00e62460  bbec030000              MOV EBX,0x3ec
00e62465  4881c478110000          ADD RSP,0x1178
00e6246c  5d                      POP RBP
00e6246d  c3                      RET
00e6246e  4c898c2410030000        MOV qword ptr [RSP + 0x310],R9
00e62476  488b1d1bff3f01          MOV RBX,qword ptr [0x02262398]
00e6247d  488d053cce1200          LEA RAX,[0xf8f2c0]
00e62484  4c89c9                  MOV RCX,R9
00e62487  e8b4405bff              CALL 0x00416540
00e6248c  488b08                  MOV RCX,qword ptr [RAX]
00e6248f  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e62493  b8f4010000              MOV EAX,0x1f4
00e62498  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e624a0  4881c478110000          ADD RSP,0x1178
00e624a7  5d                      POP RBP
00e624a8  c3                      RET
00e624a9  4889d0                  MOV RAX,RDX
00e624ac  bb0a000000              MOV EBX,0xa
00e624b1  e8aaac62ff              CALL 0x0048d160
00e624b6  b931000000              MOV ECX,0x31
00e624bb  4889c7                  MOV RDI,RAX
00e624be  4889de                  MOV RSI,RBX
00e624c1  31c0                    XOR EAX,EAX
00e624c3  488d1d30652c00          LEA RBX,[0x11289fa]
00e624ca  e8b16f5fff              CALL 0x00459480
00e624cf  4889c1                  MOV RCX,RAX
00e624d2  4889df                  MOV RDI,RBX
00e624d5  b890010000              MOV EAX,0x190
00e624da  bbe9030000              MOV EBX,0x3e9
00e624df  4881c478110000          ADD RSP,0x1178
00e624e6  5d                      POP RBP
00e624e7  c3                      RET
00e624e8  4c89842400030000        MOV qword ptr [RSP + 0x300],R8
00e624f0  488b1da1fe3f01          MOV RBX,qword ptr [0x02262398]
00e624f7  488d05c2cd1200          LEA RAX,[0xf8f2c0]
00e624fe  4c89c1                  MOV RCX,R8
00e62501  e83a405bff              CALL 0x00416540
00e62506  488b08                  MOV RCX,qword ptr [RAX]
00e62509  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e6250d  b8f4010000              MOV EAX,0x1f4
00e62512  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e6251a  4881c478110000          ADD RSP,0x1178
00e62521  5d                      POP RBP
00e62522  c3                      RET
00e62523  488d05f69d0e00          LEA RAX,[0xf4c320]
00e6252a  e851fe5aff              CALL 0x00412380
00e6252f  48898424b0030000        MOV qword ptr [RSP + 0x3b0],RAX
00e62537  488d0d827f0d00          LEA RCX,[0xf3a4c0]
00e6253e  488908                  MOV qword ptr [RAX],RCX
00e62541  488d15e8f4c800          LEA RDX,[0x1af1a30]
00e62548  48895008                MOV qword ptr [RAX + 0x8],RDX
00e6254c  488b942410040000        MOV RDX,qword ptr [RSP + 0x410]
00e62554  488b1a                  MOV RBX,qword ptr [RDX]
00e62557  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e6255b  4889d8                  MOV RAX,RBX
00e6255e  4889d3                  MOV RBX,RDX
00e62561  e8bad75aff              CALL 0x0040fd20
00e62566  488d0d537f0d00          LEA RCX,[0xf3a4c0]
00e6256d  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00e62575  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e62579  833d6070430100          CMP dword ptr [0x022995e0],0x0
00e62580  7410                    JZ 0x00e62592
00e62582  e8391761ff              CALL 0x00473cc0
00e62587  498903                  MOV qword ptr [R11],RAX
00e6258a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e6258e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e62592  48894218                MOV qword ptr [RDX + 0x18],RAX
00e62596  488b842490110000        MOV RAX,qword ptr [RSP + 0x1190]
00e6259e  488b9c2498110000        MOV RBX,qword ptr [RSP + 0x1198]
00e625a6  4889d1                  MOV RCX,RDX
00e625a9  bf02000000              MOV EDI,0x2
00e625ae  4889fe                  MOV RSI,RDI
00e625b1  e8ea98ebff              CALL 0x00d1bea0
00e625b6  b890010000              MOV EAX,0x190
00e625bb  bbe9030000              MOV EBX,0x3e9
00e625c0  488d0dfe132b00          LEA RCX,[0x11139c5]
00e625c7  bf20000000              MOV EDI,0x20
00e625cc  4881c478110000          ADD RSP,0x1178
00e625d3  5d                      POP RBP
00e625d4  c3                      RET
00e625d5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e625da  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e625df  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e625e4  e8f7f760ff              CALL 0x00471de0
00e625e9  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e625ee  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e625f3  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e625f8  e9e3e5ffff              JMP 0x00e60be0
