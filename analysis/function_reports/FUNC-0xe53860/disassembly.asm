// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForModerations
// function_id: FUNC-0xe53860
// entry: 0xe53860  body_end(excl): 0xe544c5
// instructions: 596

00e53860  4c8da42490fdffff        LEA R12,[RSP + -0x270]
00e53868  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5386c  0f862c0c0000            JBE 0x00e5449e
00e53872  55                      PUSH RBP
00e53873  4889e5                  MOV RBP,RSP
00e53876  4881ece8020000          SUB RSP,0x2e8
00e5387d  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e53885  48899c2400030000        MOV qword ptr [RSP + 0x300],RBX
00e5388d  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e53895  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e5389c  4889c8                  MOV RAX,RCX
00e5389f  90                      NOP
00e538a0  ffd2                    CALL RDX
00e538a2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e538a7  7508                    JNZ 0x00e538b1
00e538a9  31c9                    XOR ECX,ECX
00e538ab  31db                    XOR EBX,EBX
00e538ad  31c0                    XOR EAX,EAX
00e538af  eb42                    JMP 0x00e538f3
00e538b1  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e538b9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e538c0  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e538c8  ffd2                    CALL RDX
00e538ca  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e538ce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e538d2  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e538da  488d05bf211500          LEA RAX,[0xfa5aa0]
00e538e1  e89ac55bff              CALL 0x0040fe80
00e538e6  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e538ee  e82de262ff              CALL 0x00481b20
00e538f3  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e538fb  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e53903  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e5390b  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e53913  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e5391a  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e53922  ffd6                    CALL RSI
00e53924  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e5392c  488d05ad6e1b00          LEA RAX,[0x100a7e0]
00e53933  e848ea5bff              CALL 0x00412380
00e53938  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e53940  48894808                MOV qword ptr [RAX + 0x8],RCX
00e53944  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e5394c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e53950  833d895c440100          CMP dword ptr [0x022995e0],0x0
00e53957  750a                    JNZ 0x00e53963
00e53959  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e53961  eb10                    JMP 0x00e53973
00e53963  e8380362ff              CALL 0x00473ca0
00e53968  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e53970  498933                  MOV qword ptr [R11],RSI
00e53973  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e5397b  488930                  MOV qword ptr [RAX],RSI
00e5397e  488d1d1b31ca00          LEA RBX,[0x1af6aa0]
00e53985  4889c1                  MOV RCX,RAX
00e53988  488d0511261500          LEA RAX,[0xfa5fa0]
00e5398f  e8ecc55bff              CALL 0x0040ff80
00e53994  4885c0                  TEST RAX,RAX
00e53997  7445                    JZ 0x00e539de
00e53999  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00e539a2  488d0df730ca00          LEA RCX,[0x1af6aa0]
00e539a9  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e539b1  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e539b9  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e539c1  488d0518651b00          LEA RAX,[0x1009ee0]
00e539c8  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e539d0  e8ebc05bff              CALL 0x0040fac0
00e539d5  488d0dbc79ca00          LEA RCX,[0x1afb398]
00e539dc  eb43                    JMP 0x00e53a21
00e539de  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e539e7  488d0db230ca00          LEA RCX,[0x1af6aa0]
00e539ee  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e539f6  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e539fe  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e53a06  488d0573901a00          LEA RAX,[0xffca80]
00e53a0d  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e53a15  e8a6c05bff              CALL 0x0040fac0
00e53a1a  488d0d9f79ca00          LEA RCX,[0x1afb3c0]
00e53a21  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e53a29  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e53a2d  833dac5b440100          CMP dword ptr [0x022995e0],0x0
00e53a34  7410                    JZ 0x00e53a46
00e53a36  e8850262ff              CALL 0x00473cc0
00e53a3b  498903                  MOV qword ptr [R11],RAX
00e53a3e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e53a42  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e53a46  48894248                MOV qword ptr [RDX + 0x48],RAX
00e53a4a  488d05cf482100          LEA RAX,[0x1068320]
00e53a51  e82ae95bff              CALL 0x00412380
00e53a56  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e53a5e  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e53a66  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e53a6d  488d1d6c250c00          LEA RBX,[0xf15fe0]
00e53a74  4889c6                  MOV RSI,RAX
00e53a77  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e53a7f  4889f1                  MOV RCX,RSI
00e53a82  ffd2                    CALL RDX
00e53a84  4885c0                  TEST RAX,RAX
00e53a87  0f841e010000            JZ 0x00e53bab
00e53a8d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e53a91  4889d8                  MOV RAX,RBX
00e53a94  ffd1                    CALL RCX
00e53a96  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e53a9e  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e53aa6  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e53aae  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e53ab5  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e53abd  ffd2                    CALL RDX
00e53abf  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e53ac7  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e53acf  488d054a880f00          LEA RAX,[0xf4c320]
00e53ad6  e8a5e85bff              CALL 0x00412380
00e53adb  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e53ae3  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e53aeb  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e53af3  e828c25bff              CALL 0x0040fd20
00e53af8  488d0dc1690e00          LEA RCX,[0xf3a4c0]
00e53aff  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e53b07  48890a                  MOV qword ptr [RDX],RCX
00e53b0a  833dcf5a440100          CMP dword ptr [0x022995e0],0x0
00e53b11  7410                    JZ 0x00e53b23
00e53b13  e8a80162ff              CALL 0x00473cc0
00e53b18  498903                  MOV qword ptr [R11],RAX
00e53b1b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e53b1f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e53b23  48894208                MOV qword ptr [RDX + 0x8],RAX
00e53b27  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e53b2f  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e53b37  e8e4c15bff              CALL 0x0040fd20
00e53b3c  488d0d7d690e00          LEA RCX,[0xf3a4c0]
00e53b43  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e53b4b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e53b4f  833d8a5a440100          CMP dword ptr [0x022995e0],0x0
00e53b56  7410                    JZ 0x00e53b68
00e53b58  e8630162ff              CALL 0x00473cc0
00e53b5d  498903                  MOV qword ptr [R11],RAX
00e53b60  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e53b64  4d894308                MOV qword ptr [R11 + 0x8],R8
00e53b68  48894218                MOV qword ptr [RDX + 0x18],RAX
00e53b6c  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e53b74  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e53b7c  4889d1                  MOV RCX,RDX
00e53b7f  bf02000000              MOV EDI,0x2
00e53b84  4889fe                  MOV RSI,RDI
00e53b87  e81483ecff              CALL 0x00d1bea0
00e53b8c  b890010000              MOV EAX,0x190
00e53b91  bbe9030000              MOV EBX,0x3e9
00e53b96  488d0d3f5e2c00          LEA RCX,[0x11199dc]
00e53b9d  bf24000000              MOV EDI,0x24
00e53ba2  4881c4e8020000          ADD RSP,0x2e8
00e53ba9  5d                      POP RBP
00e53baa  c3                      RET
00e53bab  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e53bb3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e53bba  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e53bc2  ffd2                    CALL RDX
00e53bc4  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e53bcc  488d050d6c1b00          LEA RAX,[0x100a7e0]
00e53bd3  e8a8e75bff              CALL 0x00412380
00e53bd8  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e53be0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e53be4  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e53bec  48894810                MOV qword ptr [RAX + 0x10],RCX
00e53bf0  833de959440100          CMP dword ptr [0x022995e0],0x0
00e53bf7  750a                    JNZ 0x00e53c03
00e53bf9  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e53c01  eb10                    JMP 0x00e53c13
00e53c03  e8980062ff              CALL 0x00473ca0
00e53c08  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e53c10  498913                  MOV qword ptr [R11],RDX
00e53c13  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e53c1b  488910                  MOV qword ptr [RAX],RDX
00e53c1e  488d1d7b2eca00          LEA RBX,[0x1af6aa0]
00e53c25  4889c1                  MOV RCX,RAX
00e53c28  488d0571231500          LEA RAX,[0xfa5fa0]
00e53c2f  e84cc35bff              CALL 0x0040ff80
00e53c34  4885c0                  TEST RAX,RAX
00e53c37  743c                    JZ 0x00e53c75
00e53c39  488d0d602eca00          LEA RCX,[0x1af6aa0]
00e53c40  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e53c48  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e53c50  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e53c58  488d0581621b00          LEA RAX,[0x1009ee0]
00e53c5f  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e53c67  e854be5bff              CALL 0x0040fac0
00e53c6c  488d0d2577ca00          LEA RCX,[0x1afb398]
00e53c73  eb3a                    JMP 0x00e53caf
00e53c75  488d0d242eca00          LEA RCX,[0x1af6aa0]
00e53c7c  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e53c84  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e53c8c  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e53c94  488d05e58d1a00          LEA RAX,[0xffca80]
00e53c9b  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e53ca3  e818be5bff              CALL 0x0040fac0
00e53ca8  488d0d1177ca00          LEA RCX,[0x1afb3c0]
00e53caf  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e53cb7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e53cbb  833d1e59440100          CMP dword ptr [0x022995e0],0x0
00e53cc2  7410                    JZ 0x00e53cd4
00e53cc4  e8f7ff61ff              CALL 0x00473cc0
00e53cc9  498903                  MOV qword ptr [R11],RAX
00e53ccc  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e53cd0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e53cd4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e53cd8  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e53ce0  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e53ce5  752b                    JNZ 0x00e53d12
00e53ce7  48c741081a000000        MOV qword ptr [RCX + 0x8],0x1a
00e53cef  833dea58440100          CMP dword ptr [0x022995e0],0x0
00e53cf6  7410                    JZ 0x00e53d08
00e53cf8  488b11                  MOV RDX,qword ptr [RCX]
00e53cfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e53d00  e89bff61ff              CALL 0x00473ca0
00e53d05  498913                  MOV qword ptr [R11],RDX
00e53d08  488d1552742b00          LEA RDX,[0x110b161]
00e53d0f  488911                  MOV qword ptr [RCX],RDX
00e53d12  488b01                  MOV RAX,qword ptr [RCX]
00e53d15  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e53d19  e802c05bff              CALL 0x0040fd20
00e53d1e  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e53d26  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e53d2d  488d1d8eb12900          LEA RBX,[0x10eeec2]
00e53d34  488d3d85670e00          LEA RDI,[0xf3a4c0]
00e53d3b  4889c6                  MOV RSI,RAX
00e53d3e  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e53d46  b905000000              MOV ECX,0x5
00e53d4b  ffd2                    CALL RDX
00e53d4d  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e53d55  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e53d5d  0f1f00                  NOP dword ptr [RAX]
00e53d60  e8bb6decff              CALL 0x00d1ab20
00e53d65  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e53d6e  488dbc2468020000        LEA RDI,[RSP + 0x268]
00e53d76  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e53d7f  90                      NOP
00e53d80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e53d85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e53d8a  e8f30562ff              CALL 0x00474382
00e53d8f  488b6d00                MOV RBP,qword ptr [RBP]
00e53d93  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e53d9b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e53d9f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e53da3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e53da7  4889c7                  MOV RDI,RAX
00e53daa  4889f0                  MOV RAX,RSI
00e53dad  4889de                  MOV RSI,RBX
00e53db0  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e53db8  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e53dc0  ffd2                    CALL RDX
00e53dc2  488b1424                MOV RDX,qword ptr [RSP]
00e53dc6  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e53dce  488dbc2468020000        LEA RDI,[RSP + 0x268]
00e53dd6  488d742408              LEA RSI,[RSP + 0x8]
00e53ddb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e53de0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e53de5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e53dea  e8e10862ff              CALL 0x004746d0
00e53def  488b6d00                MOV RBP,qword ptr [RBP]
00e53df3  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e53dfb  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e53e03  488dbc24e0010000        LEA RDI,[RSP + 0x1e0]
00e53e0b  488db42468020000        LEA RSI,[RSP + 0x268]
00e53e13  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e53e1c  0f1f4000                NOP dword ptr [RAX]
00e53e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e53e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e53e2a  e8a10862ff              CALL 0x004746d0
00e53e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e53e33  4885c0                  TEST RAX,RAX
00e53e36  7524                    JNZ 0x00e53e5c
00e53e38  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00e53e40  488bb42410020000        MOV RSI,qword ptr [RSP + 0x210]
00e53e48  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00e53e50  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00e53e58  31c0                    XOR EAX,EAX
00e53e5a  eb44                    JMP 0x00e53ea0
00e53e5c  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e53e64  488b1d2de54001          MOV RBX,qword ptr [0x02262398]
00e53e6b  488d054eb41300          LEA RAX,[0xf8f2c0]
00e53e72  e8c9265cff              CALL 0x00416540
00e53e77  488b08                  MOV RCX,qword ptr [RAX]
00e53e7a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e53e7e  b8f4010000              MOV EAX,0x1f4
00e53e83  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e53e8b  4881c4e8020000          ADD RSP,0x2e8
00e53e92  5d                      POP RBP
00e53e93  c3                      RET
00e53e94  4883c220                ADD RDX,0x20
00e53e98  48ffc0                  INC RAX
00e53e9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e53ea0  4839f0                  CMP RAX,RSI
00e53ea3  7d78                    JGE 0x00e53f1d
00e53ea5  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e53ea9  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e53ead  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e53eb1  48394f08                CMP qword ptr [RDI + 0x8],RCX
00e53eb5  75dd                    JNZ 0x00e53e94
00e53eb7  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e53ebf  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e53ec7  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00e53ecf  4c89842418010000        MOV qword ptr [RSP + 0x118],R8
00e53ed7  488b02                  MOV RAX,qword ptr [RDX]
00e53eda  488b1f                  MOV RBX,qword ptr [RDI]
00e53edd  0f1f00                  NOP dword ptr [RAX]
00e53ee0  e89b385bff              CALL 0x00407780
00e53ee5  84c0                    TEST AL,AL
00e53ee7  7522                    JNZ 0x00e53f0b
00e53ee9  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e53ef1  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e53ef9  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e53f01  488bbc2498010000        MOV RDI,qword ptr [RSP + 0x198]
00e53f09  eb89                    JMP 0x00e53e94
00e53f0b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e53f13  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e53f1b  eb0a                    JMP 0x00e53f27
00e53f1d  b864000000              MOV EAX,0x64
00e53f22  b9c0d40100              MOV ECX,0x1d4c0
00e53f27  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e53f2f  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e53f37  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e53f3f  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e53f47  e8146becff              CALL 0x00d1aa60
00e53f4c  bb0a000000              MOV EBX,0xa
00e53f51  e80a9263ff              CALL 0x0048d160
00e53f56  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e53f5e  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e53f66  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e53f6e  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e53f72  488b7118                MOV RSI,qword ptr [RCX + 0x18]
00e53f76  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00e53f7e  31ff                    XOR EDI,EDI
00e53f80  4531c0                  XOR R8D,R8D
00e53f83  4531c9                  XOR R9D,R9D
00e53f86  eb61                    JMP 0x00e53fe9
00e53f88  4889bc2428010000        MOV qword ptr [RSP + 0x128],RDI
00e53f90  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e53f98  488b3a                  MOV RDI,qword ptr [RDX]
00e53f9b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e53f9f  31c0                    XOR EAX,EAX
00e53fa1  4c89cb                  MOV RBX,R9
00e53fa4  4c89c1                  MOV RCX,R8
00e53fa7  e8d45460ff              CALL 0x00459480
00e53fac  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e53fb4  4883c210                ADD RDX,0x10
00e53fb8  488bbc2428010000        MOV RDI,qword ptr [RSP + 0x128]
00e53fc0  48ffc7                  INC RDI
00e53fc3  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e53fcb  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e53fd3  4989d8                  MOV R8,RBX
00e53fd6  4989c1                  MOV R9,RAX
00e53fd9  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e53fe1  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e53fe9  4839f7                  CMP RDI,RSI
00e53fec  7c9a                    JL 0x00e53f88
00e53fee  4c89c8                  MOV RAX,R9
00e53ff1  4c89c3                  MOV RBX,R8
00e53ff4  e8274f61ff              CALL 0x00468f20
00e53ff9  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e54001  e89abc5bff              CALL 0x0040fca0
00e54006  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00e5400e  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e54015  488d1dba6e2a00          LEA RBX,[0x10faed6]
00e5401c  488d3d1d660e00          LEA RDI,[0xf3a640]
00e54023  4889c6                  MOV RSI,RAX
00e54026  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e5402e  4889ca                  MOV RDX,RCX
00e54031  b90d000000              MOV ECX,0xd
00e54036  ffd2                    CALL RDX
00e54038  e8c34268ff              CALL 0x004d8300
00e5403d  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e54045  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e5404d  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e54055  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e5405d  480fbae13f              BT RCX,0x3f
00e54062  731a                    JNC 0x00e5407e
00e54064  4889ca                  MOV RDX,RCX
00e54067  48d1e1                  SHL RCX,0x1
00e5406a  48c1e91f                SHR RCX,0x1f
00e5406e  49bc807fb1d70d000000    MOV R12,0xdd7b17f80
00e54078  498d1c0c                LEA RBX,[R12 + RCX*0x1]
00e5407c  eb03                    JMP 0x00e54081
00e5407e  4889ca                  MOV RDX,RCX
00e54081  4c8ba42498010000        MOV R12,qword ptr [RSP + 0x198]
00e54089  4d8b2c24                MOV R13,qword ptr [R12]
00e5408d  498b4c2408              MOV RCX,qword ptr [R12 + 0x8]
00e54092  4c69fb00ca9a3b          IMUL R15,RBX,0x3b9aca00
00e54099  81e2ffffff3f            AND EDX,0x3fffffff
00e5409f  4863d2                  MOVSXD RDX,EDX
00e540a2  4c01fa                  ADD RDX,R15
00e540a5  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e540ad  49bf00001a3deb03b2a1    MOV R15,-0x5e4dfc14c2e60000
00e540b7  498d0417                LEA RAX,[R15 + RDX*0x1]
00e540bb  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e540c3  4c89eb                  MOV RBX,R13
00e540c6  488d3d2bcec900          LEA RDI,[0x1af0ef8]
00e540cd  be01000000              MOV ESI,0x1
00e540d2  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00e540da  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e540e2  4c8d15ecfb2900          LEA R10,[0x10f3cd5]
00e540e9  41bb07000000            MOV R11D,0x7
00e540ef  31c0                    XOR EAX,EAX
00e540f1  e8ea5460ff              CALL 0x004595e0
00e540f6  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00e540fe  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00e54102  4c8b6a08                MOV R13,qword ptr [RDX + 0x8]
00e54106  4d8b6d48                MOV R13,qword ptr [R13 + 0x48]
00e5410a  4889d9                  MOV RCX,RBX
00e5410d  4889c3                  MOV RBX,RAX
00e54110  4c89e0                  MOV RAX,R12
00e54113  41ffd5                  CALL R13
00e54116  4885db                  TEST RBX,RBX
00e54119  7515                    JNZ 0x00e54130
00e5411b  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e54123  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e5412b  e982010000              JMP 0x00e542b2
00e54130  90                      NOP
00e54131  488d0dc0cdc900          LEA RCX,[0x1af0ef8]
00e54138  bf01000000              MOV EDI,0x1
00e5413d  31f6                    XOR ESI,ESI
00e5413f  49c7c0ffffffff          MOV R8,-0x1
00e54146  e8f5d56bff              CALL 0x00511740
00e5414b  4885db                  TEST RBX,RBX
00e5414e  0f863f030000            JBE 0x00e54493
00e54154  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e5415c  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e54164  488b10                  MOV RDX,qword ptr [RAX]
00e54167  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e5416b  b90a000000              MOV ECX,0xa
00e54170  bf40000000              MOV EDI,0x40
00e54175  4889d0                  MOV RAX,RDX
00e54178  e8034363ff              CALL 0x00488480
00e5417d  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e54185  4883fa01                CMP RDX,0x1
00e54189  0f86f7020000            JBE 0x00e54486
00e5418f  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e54197  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e5419f  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e541a3  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e541a7  b90a000000              MOV ECX,0xa
00e541ac  bf40000000              MOV EDI,0x40
00e541b1  e8ca4263ff              CALL 0x00488480
00e541b6  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e541be  6690                    NOP
00e541c0  4883fa02                CMP RDX,0x2
00e541c4  0f86af020000            JBE 0x00e54479
00e541ca  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e541d2  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e541da  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e541de  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e541e2  b90a000000              MOV ECX,0xa
00e541e7  bf40000000              MOV EDI,0x40
00e541ec  e88f4263ff              CALL 0x00488480
00e541f1  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e541f9  4829c2                  SUB RDX,RAX
00e541fc  48be00001a3deb03b2a1    MOV RSI,-0x5e4dfc14c2e60000
00e54206  4801f2                  ADD RDX,RSI
00e54209  0f57c0                  XORPS XMM0,XMM0
00e5420c  f2480f2ac2              CVTSI2SD XMM0,RDX
00e54211  f20f100d6fccc900        MOVSD XMM1,qword ptr [0x01af0e88]
00e54219  f20f5ec1                DIVSD XMM0,XMM1
00e5421d  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e54225  0f57c9                  XORPS XMM1,XMM1
00e54228  f2480f2aca              CVTSI2SD XMM1,RDX
00e5422d  f20f59c8                MULSD XMM1,XMM0
00e54231  f2480f2cf1              CVTTSD2SI RSI,XMM1
00e54236  4989f0                  MOV R8,RSI
00e54239  48c1fe3f                SAR RSI,0x3f
00e5423d  48b88988888888888888    MOV RAX,-0x7777777777777777
00e54247  4889d1                  MOV RCX,RDX
00e5424a  49f7e8                  IMUL R8
00e5424d  4c01c2                  ADD RDX,R8
00e54250  48c1fa05                SAR RDX,0x5
00e54254  4829f2                  SUB RDX,RSI
00e54257  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e5425f  4801f2                  ADD RDX,RSI
00e54262  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e5426a  0f57c9                  XORPS XMM1,XMM1
00e5426d  f2480f2ace              CVTSI2SD XMM1,RSI
00e54272  f20f59c8                MULSD XMM1,XMM0
00e54276  f24c0f2cc1              CVTTSD2SI R8,XMM1
00e5427b  48b88988888888888888    MOV RAX,-0x7777777777777777
00e54285  4889d3                  MOV RBX,RDX
00e54288  49f7e8                  IMUL R8
00e5428b  4c01c2                  ADD RDX,R8
00e5428e  48c1fa05                SAR RDX,0x5
00e54292  49c1f83f                SAR R8,0x3f
00e54296  4c29c2                  SUB RDX,R8
00e54299  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00e542a1  4c01c2                  ADD RDX,R8
00e542a4  4839d9                  CMP RCX,RBX
00e542a7  480f4fcb                CMOVG RCX,RBX
00e542ab  4839d6                  CMP RSI,RDX
00e542ae  480f4ff2                CMOVG RSI,RDX
00e542b2  4885c9                  TEST RCX,RCX
00e542b5  0f8e9f010000            JLE 0x00e5445a
00e542bb  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e542c3  4839f2                  CMP RDX,RSI
00e542c6  7e28                    JLE 0x00e542f0
00e542c8  4885c9                  TEST RCX,RCX
00e542cb  0f8e89010000            JLE 0x00e5445a
00e542d1  b8ad010000              MOV EAX,0x1ad
00e542d6  bbed030000              MOV EBX,0x3ed
00e542db  488d0d369f2c00          LEA RCX,[0x111e218]
00e542e2  bf27000000              MOV EDI,0x27
00e542e7  4881c4e8020000          ADD RSP,0x2e8
00e542ee  5d                      POP RBP
00e542ef  c3                      RET
00e542f0  4889b424d8000000        MOV qword ptr [RSP + 0xd8],RSI
00e542f8  488d41ff                LEA RAX,[RCX + -0x1]
00e542fc  bb0a000000              MOV EBX,0xa
00e54301  e85a8e63ff              CALL 0x0048d160
00e54306  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e5430e  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e54316  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e5431e  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e54326  4829d1                  SUB RCX,RDX
00e54329  4889c8                  MOV RAX,RCX
00e5432c  bb0a000000              MOV EBX,0xa
00e54331  e82a8e63ff              CALL 0x0048d160
00e54336  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e5433e  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e54346  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e5434e  bb0a000000              MOV EBX,0xa
00e54353  e8088e63ff              CALL 0x0048d160
00e54358  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e54360  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e54368  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e54370  488b11                  MOV RDX,qword ptr [RCX]
00e54373  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e54377  488d3d7acbc900          LEA RDI,[0x1af0ef8]
00e5437e  be01000000              MOV ESI,0x1
00e54383  4c8b842440010000        MOV R8,qword ptr [RSP + 0x140]
00e5438b  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e54393  4c8d153bf92900          LEA R10,[0x10f3cd5]
00e5439a  41bb07000000            MOV R11D,0x7
00e543a0  31c0                    XOR EAX,EAX
00e543a2  4889d3                  MOV RBX,RDX
00e543a5  e8365260ff              CALL 0x004595e0
00e543aa  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e543b2  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e543ba  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e543c2  48890c24                MOV qword ptr [RSP],RCX
00e543c6  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e543ce  48894c2408              MOV qword ptr [RSP + 0x8],RCX
00e543d3  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e543db  488d3d16cbc900          LEA RDI,[0x1af0ef8]
00e543e2  be01000000              MOV ESI,0x1
00e543e7  4c8b842480010000        MOV R8,qword ptr [RSP + 0x180]
00e543ef  4c8b8c2428010000        MOV R9,qword ptr [RSP + 0x128]
00e543f7  4989fa                  MOV R10,RDI
00e543fa  4989f3                  MOV R11,RSI
00e543fd  31c0                    XOR EAX,EAX
00e543ff  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e54407  e8d45260ff              CALL 0x004596e0
00e5440c  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00e54414  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e54418  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e5441c  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00e54420  4889c7                  MOV RDI,RAX
00e54423  4889de                  MOV RSI,RBX
00e54426  49b8005847f80d000000    MOV R8,0xdf8475800
00e54430  4889c8                  MOV RAX,RCX
00e54433  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00e5443b  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e54443  ffd2                    CALL RDX
00e54445  b8c8000000              MOV EAX,0xc8
00e5444a  31db                    XOR EBX,EBX
00e5444c  31c9                    XOR ECX,ECX
00e5444e  4889df                  MOV RDI,RBX
00e54451  4881c4e8020000          ADD RSP,0x2e8
00e54458  5d                      POP RBP
00e54459  c3                      RET
00e5445a  b8ad010000              MOV EAX,0x1ad
00e5445f  bbed030000              MOV EBX,0x3ed
00e54464  488d0df56d2c00          LEA RCX,[0x111b260]
00e5446b  bf25000000              MOV EDI,0x25
00e54470  4881c4e8020000          ADD RSP,0x2e8
00e54477  5d                      POP RBP
00e54478  c3                      RET
00e54479  b802000000              MOV EAX,0x2
00e5447e  4889c1                  MOV RCX,RAX
00e54481  e8dafb61ff              CALL 0x00474060
00e54486  b801000000              MOV EAX,0x1
00e5448b  4889c1                  MOV RCX,RAX
00e5448e  e8cdfb61ff              CALL 0x00474060
00e54493  31c0                    XOR EAX,EAX
00e54495  4889c1                  MOV RCX,RAX
00e54498  e8c3fb61ff              CALL 0x00474060
00e5449e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e544a3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e544a8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e544ad  e82ed961ff              CALL 0x00471de0
00e544b2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e544b7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e544bc  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e544c1  e99af3ffff              JMP 0x00e53860
