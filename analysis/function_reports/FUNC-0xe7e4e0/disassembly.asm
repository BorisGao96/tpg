// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateAssistant
// function_id: FUNC-0xe7e4e0
// entry: 0xe7e4e0  body_end(excl): 0xe7efc4
// instructions: 508

00e7e4e0  4c8da42480fdffff        LEA R12,[RSP + -0x280]
00e7e4e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7e4ec  0f86a60a0000            JBE 0x00e7ef98
00e7e4f2  55                      PUSH RBP
00e7e4f3  4889e5                  MOV RBP,RSP
00e7e4f6  4881ecf8020000          SUB RSP,0x2f8
00e7e4fd  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e7e505  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e7e50d  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e7e515  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e7e51c  4889c8                  MOV RAX,RCX
00e7e51f  90                      NOP
00e7e520  ffd2                    CALL RDX
00e7e522  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e7e527  7508                    JNZ 0x00e7e531
00e7e529  31c9                    XOR ECX,ECX
00e7e52b  31db                    XOR EBX,EBX
00e7e52d  31c0                    XOR EAX,EAX
00e7e52f  eb42                    JMP 0x00e7e573
00e7e531  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e7e539  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7e540  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7e548  ffd2                    CALL RDX
00e7e54a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7e54e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e7e552  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00e7e55a  488d053f751200          LEA RAX,[0xfa5aa0]
00e7e561  e81a1959ff              CALL 0x0040fe80
00e7e566  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e7e56e  e8ad3560ff              CALL 0x00481b20
00e7e573  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e7e57b  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7e583  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7e58b  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e7e593  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7e59a  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7e5a2  ffd6                    CALL RSI
00e7e5a4  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7e5ac  488d052dc21800          LEA RAX,[0x100a7e0]
00e7e5b3  e8c83d59ff              CALL 0x00412380
00e7e5b8  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7e5c0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7e5c4  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e7e5cc  48895010                MOV qword ptr [RAX + 0x10],RDX
00e7e5d0  833d09b0410100          CMP dword ptr [0x022995e0],0x0
00e7e5d7  750a                    JNZ 0x00e7e5e3
00e7e5d9  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e7e5e1  eb10                    JMP 0x00e7e5f3
00e7e5e3  e8b8565fff              CALL 0x00473ca0
00e7e5e8  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e7e5f0  498933                  MOV qword ptr [R11],RSI
00e7e5f3  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e7e5fb  488930                  MOV qword ptr [RAX],RSI
00e7e5fe  488d1d9b84c700          LEA RBX,[0x1af6aa0]
00e7e605  4889c1                  MOV RCX,RAX
00e7e608  488d0591791200          LEA RAX,[0xfa5fa0]
00e7e60f  e86c1959ff              CALL 0x0040ff80
00e7e614  4885c0                  TEST RAX,RAX
00e7e617  7445                    JZ 0x00e7e65e
00e7e619  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e7e622  488d0d7784c700          LEA RCX,[0x1af6aa0]
00e7e629  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e7e631  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e7e639  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e7e641  488d0598b81800          LEA RAX,[0x1009ee0]
00e7e648  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e7e650  e86b1459ff              CALL 0x0040fac0
00e7e655  488d0d3ccdc700          LEA RCX,[0x1afb398]
00e7e65c  eb43                    JMP 0x00e7e6a1
00e7e65e  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e7e667  488d0d3284c700          LEA RCX,[0x1af6aa0]
00e7e66e  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e7e676  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e7e67e  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e7e686  488d05f3e31700          LEA RAX,[0xffca80]
00e7e68d  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e7e695  e8261459ff              CALL 0x0040fac0
00e7e69a  488d0d1fcdc700          LEA RCX,[0x1afb3c0]
00e7e6a1  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e7e6a9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7e6ad  833d2caf410100          CMP dword ptr [0x022995e0],0x0
00e7e6b4  7410                    JZ 0x00e7e6c6
00e7e6b6  e805565fff              CALL 0x00473cc0
00e7e6bb  498903                  MOV qword ptr [R11],RAX
00e7e6be  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7e6c2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7e6c6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7e6ca  488d054f9f1e00          LEA RAX,[0x1068620]
00e7e6d1  e8aa3c59ff              CALL 0x00412380
00e7e6d6  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e7e6de  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e7e6e6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e7e6ed  488d1d6c810900          LEA RBX,[0xf16860]
00e7e6f4  4889c6                  MOV RSI,RAX
00e7e6f7  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7e6ff  4889f1                  MOV RCX,RSI
00e7e702  ffd2                    CALL RDX
00e7e704  4885c0                  TEST RAX,RAX
00e7e707  0f841e010000            JZ 0x00e7e82b
00e7e70d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e7e711  4889d8                  MOV RAX,RBX
00e7e714  ffd1                    CALL RCX
00e7e716  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e7e71e  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e7e726  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e7e72e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e7e735  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7e73d  ffd2                    CALL RDX
00e7e73f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7e747  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e7e74f  488d05cadb0c00          LEA RAX,[0xf4c320]
00e7e756  e8253c59ff              CALL 0x00412380
00e7e75b  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e7e763  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e7e76b  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e7e773  e8a81559ff              CALL 0x0040fd20
00e7e778  488d0d41bd0b00          LEA RCX,[0xf3a4c0]
00e7e77f  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e7e787  48890a                  MOV qword ptr [RDX],RCX
00e7e78a  833d4fae410100          CMP dword ptr [0x022995e0],0x0
00e7e791  7410                    JZ 0x00e7e7a3
00e7e793  e828555fff              CALL 0x00473cc0
00e7e798  498903                  MOV qword ptr [R11],RAX
00e7e79b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7e79f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e7e7a3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e7e7a7  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e7e7af  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e7e7b7  e8641559ff              CALL 0x0040fd20
00e7e7bc  488d0dfdbc0b00          LEA RCX,[0xf3a4c0]
00e7e7c3  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e7e7cb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7e7cf  833d0aae410100          CMP dword ptr [0x022995e0],0x0
00e7e7d6  7410                    JZ 0x00e7e7e8
00e7e7d8  e8e3545fff              CALL 0x00473cc0
00e7e7dd  498903                  MOV qword ptr [R11],RAX
00e7e7e0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7e7e4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7e7e8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7e7ec  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7e7f4  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e7e7fc  4889d1                  MOV RCX,RDX
00e7e7ff  bf02000000              MOV EDI,0x2
00e7e804  4889fe                  MOV RSI,RDI
00e7e807  e894d6e9ff              CALL 0x00d1bea0
00e7e80c  b890010000              MOV EAX,0x190
00e7e811  bbe9030000              MOV EBX,0x3e9
00e7e816  488d0dbfb12900          LEA RCX,[0x11199dc]
00e7e81d  bf24000000              MOV EDI,0x24
00e7e822  4881c4f8020000          ADD RSP,0x2f8
00e7e829  5d                      POP RBP
00e7e82a  c3                      RET
00e7e82b  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e7e833  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e7e83a  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7e842  ffd2                    CALL RDX
00e7e844  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7e84c  488d058dbf1800          LEA RAX,[0x100a7e0]
00e7e853  e8283b59ff              CALL 0x00412380
00e7e858  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7e860  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7e864  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e7e86c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7e870  833d69ad410100          CMP dword ptr [0x022995e0],0x0
00e7e877  750a                    JNZ 0x00e7e883
00e7e879  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7e881  eb10                    JMP 0x00e7e893
00e7e883  e818545fff              CALL 0x00473ca0
00e7e888  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7e890  498913                  MOV qword ptr [R11],RDX
00e7e893  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e7e89b  488910                  MOV qword ptr [RAX],RDX
00e7e89e  488d1dfb81c700          LEA RBX,[0x1af6aa0]
00e7e8a5  4889c1                  MOV RCX,RAX
00e7e8a8  488d05f1761200          LEA RAX,[0xfa5fa0]
00e7e8af  e8cc1659ff              CALL 0x0040ff80
00e7e8b4  4885c0                  TEST RAX,RAX
00e7e8b7  743c                    JZ 0x00e7e8f5
00e7e8b9  488d0de081c700          LEA RCX,[0x1af6aa0]
00e7e8c0  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e7e8c8  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e7e8d0  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e7e8d8  488d0501b61800          LEA RAX,[0x1009ee0]
00e7e8df  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e7e8e7  e8d41159ff              CALL 0x0040fac0
00e7e8ec  488d0da5cac700          LEA RCX,[0x1afb398]
00e7e8f3  eb3a                    JMP 0x00e7e92f
00e7e8f5  488d0da481c700          LEA RCX,[0x1af6aa0]
00e7e8fc  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e7e904  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e7e90c  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e7e914  488d0565e11700          LEA RAX,[0xffca80]
00e7e91b  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e7e923  e8981159ff              CALL 0x0040fac0
00e7e928  488d0d91cac700          LEA RCX,[0x1afb3c0]
00e7e92f  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e7e937  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7e93b  833d9eac410100          CMP dword ptr [0x022995e0],0x0
00e7e942  7410                    JZ 0x00e7e954
00e7e944  e877535fff              CALL 0x00473cc0
00e7e949  498903                  MOV qword ptr [R11],RAX
00e7e94c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e7e950  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e7e954  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7e958  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7e960  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e7e968  e8b3c1e9ff              CALL 0x00d1ab20
00e7e96d  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00e7e976  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e7e97e  6690                    NOP
00e7e980  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7e985  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7e98a  e8f3595fff              CALL 0x00474382
00e7e98f  488b6d00                MOV RBP,qword ptr [RBP]
00e7e993  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e7e99b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e7e99f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e7e9a3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e7e9a7  4889c7                  MOV RDI,RAX
00e7e9aa  4889f0                  MOV RAX,RSI
00e7e9ad  4889de                  MOV RSI,RBX
00e7e9b0  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e7e9b8  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e7e9c0  ffd2                    CALL RDX
00e7e9c2  488b1424                MOV RDX,qword ptr [RSP]
00e7e9c6  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e7e9ce  488dbc2478020000        LEA RDI,[RSP + 0x278]
00e7e9d6  488d742408              LEA RSI,[RSP + 0x8]
00e7e9db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7e9e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7e9e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7e9ea  e8e15c5fff              CALL 0x004746d0
00e7e9ef  488b6d00                MOV RBP,qword ptr [RBP]
00e7e9f3  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e7e9fb  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e7ea03  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00e7ea0b  488db42478020000        LEA RSI,[RSP + 0x278]
00e7ea13  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7ea1c  0f1f4000                NOP dword ptr [RAX]
00e7ea20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7ea25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7ea2a  e8a15c5fff              CALL 0x004746d0
00e7ea2f  488b6d00                MOV RBP,qword ptr [RBP]
00e7ea33  4885c0                  TEST RAX,RAX
00e7ea36  7524                    JNZ 0x00e7ea5c
00e7ea38  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e7ea40  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e7ea48  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00e7ea50  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e7ea58  31c0                    XOR EAX,EAX
00e7ea5a  eb44                    JMP 0x00e7eaa0
00e7ea5c  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e7ea64  488b1d2d393e01          MOV RBX,qword ptr [0x02262398]
00e7ea6b  488d054e081100          LEA RAX,[0xf8f2c0]
00e7ea72  e8c97a59ff              CALL 0x00416540
00e7ea77  488b08                  MOV RCX,qword ptr [RAX]
00e7ea7a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7ea7e  b8f4010000              MOV EAX,0x1f4
00e7ea83  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e7ea8b  4881c4f8020000          ADD RSP,0x2f8
00e7ea92  5d                      POP RBP
00e7ea93  c3                      RET
00e7ea94  4883c220                ADD RDX,0x20
00e7ea98  48ffc0                  INC RAX
00e7ea9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7eaa0  4839f0                  CMP RAX,RSI
00e7eaa3  0f8de2000000            JGE 0x00e7eb8b
00e7eaa9  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e7eab1  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e7eab9  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e7eabd  4c898424d8000000        MOV qword ptr [RSP + 0xd8],R8
00e7eac5  488b4f08                MOV RCX,qword ptr [RDI + 0x8]
00e7eac9  488b1a                  MOV RBX,qword ptr [RDX]
00e7eacc  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e7ead4  4c39c1                  CMP RCX,R8
00e7ead7  7404                    JZ 0x00e7eadd
00e7ead9  31c9                    XOR ECX,ECX
00e7eadb  eb3a                    JMP 0x00e7eb17
00e7eadd  488b07                  MOV RAX,qword ptr [RDI]
00e7eae0  e89b8c58ff              CALL 0x00407780
00e7eae5  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e7eaed  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e7eaf5  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e7eafd  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e7eb05  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00e7eb0d  89c1                    MOV ECX,EAX
00e7eb0f  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e7eb17  84c9                    TEST CL,CL
00e7eb19  7407                    JZ 0x00e7eb22
00e7eb1b  b901000000              MOV ECX,0x1
00e7eb20  eb5e                    JMP 0x00e7eb80
00e7eb22  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7eb2a  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e7eb32  e8298ee9ff              CALL 0x00d17960
00e7eb37  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e7eb3f  90                      NOP
00e7eb40  4839cb                  CMP RBX,RCX
00e7eb43  7404                    JZ 0x00e7eb49
00e7eb45  31c0                    XOR EAX,EAX
00e7eb47  eb10                    JMP 0x00e7eb59
00e7eb49  4889d9                  MOV RCX,RBX
00e7eb4c  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e7eb54  e8278c58ff              CALL 0x00407780
00e7eb59  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e7eb61  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e7eb69  488bbc2450010000        MOV RDI,qword ptr [RSP + 0x150]
00e7eb71  89c1                    MOV ECX,EAX
00e7eb73  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e7eb7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7eb80  84c9                    TEST CL,CL
00e7eb82  0f840cffffff            JZ 0x00e7ea94
00e7eb88  4839f0                  CMP RAX,RSI
00e7eb8b  0f8d55030000            JGE 0x00e7eee6
00e7eb91  488b17                  MOV RDX,qword ptr [RDI]
00e7eb94  48891424                MOV qword ptr [RSP],RDX
00e7eb98  0f104708                MOVUPS XMM0,xmmword ptr [RDI + 0x8]
00e7eb9c  0f11442408              MOVUPS xmmword ptr [RSP + 0x8],XMM0
00e7eba1  0f104718                MOVUPS XMM0,xmmword ptr [RDI + 0x18]
00e7eba5  0f11442418              MOVUPS xmmword ptr [RSP + 0x18],XMM0
00e7ebaa  0f104728                MOVUPS XMM0,xmmword ptr [RDI + 0x28]
00e7ebae  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e7ebb3  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e7ebbb  488b9c2410030000        MOV RBX,qword ptr [RSP + 0x310]
00e7ebc3  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e7ebcb  e810040000              CALL 0x00e7efe0
00e7ebd0  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7ebd5  4c8b642440              MOV R12,qword ptr [RSP + 0x40]
00e7ebda  48837c244800            CMP qword ptr [RSP + 0x48],0x0
00e7ebe0  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e7ebe8  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e7ebf0  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e7ebf8  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00e7ec00  4889b424d0010000        MOV qword ptr [RSP + 0x1d0],RSI
00e7ec08  4c898424d8010000        MOV qword ptr [RSP + 0x1d8],R8
00e7ec10  4c898c24e0010000        MOV qword ptr [RSP + 0x1e0],R9
00e7ec18  488bb424b0010000        MOV RSI,qword ptr [RSP + 0x1b0]
00e7ec20  4889b42478010000        MOV qword ptr [RSP + 0x178],RSI
00e7ec28  0f108424b8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1b8]
00e7ec30  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00e7ec38  0f108424c8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1c8]
00e7ec40  0f11842490010000        MOVUPS xmmword ptr [RSP + 0x190],XMM0
00e7ec48  0f108424d8010000        MOVUPS XMM0,xmmword ptr [RSP + 0x1d8]
00e7ec50  0f118424a0010000        MOVUPS xmmword ptr [RSP + 0x1a0],XMM0
00e7ec58  0f854d020000            JNZ 0x00e7eeab
00e7ec5e  6690                    NOP
00e7ec60  4584d2                  TEST R10B,R10B
00e7ec63  0f84c1000000            JZ 0x00e7ed2a
00e7ec69  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e7ec71  4c89a424b0000000        MOV qword ptr [RSP + 0xb0],R12
00e7ec79  488d05a0d60c00          LEA RAX,[0xf4c320]
00e7ec80  e8fb3659ff              CALL 0x00412380
00e7ec85  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e7ec8d  488d0d2cb80b00          LEA RCX,[0xf3a4c0]
00e7ec94  488908                  MOV qword ptr [RAX],RCX
00e7ec97  488d15a22dc700          LEA RDX,[0x1af1a40]
00e7ec9e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7eca2  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e7ecaa  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e7ecb2  e8691059ff              CALL 0x0040fd20
00e7ecb7  488d0d02b80b00          LEA RCX,[0xf3a4c0]
00e7ecbe  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e7ecc6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7ecca  833d0fa9410100          CMP dword ptr [0x022995e0],0x0
00e7ecd1  7410                    JZ 0x00e7ece3
00e7ecd3  e8e84f5fff              CALL 0x00473cc0
00e7ecd8  498903                  MOV qword ptr [R11],RAX
00e7ecdb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7ecdf  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7ece3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7ece7  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7ecef  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e7ecf7  4889d1                  MOV RCX,RDX
00e7ecfa  bf02000000              MOV EDI,0x2
00e7ecff  4889fe                  MOV RSI,RDI
00e7ed02  e899d1e9ff              CALL 0x00d1bea0
00e7ed07  b890010000              MOV EAX,0x190
00e7ed0c  bbe9030000              MOV EBX,0x3e9
00e7ed11  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e7ed19  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e7ed21  4881c4f8020000          ADD RSP,0x2f8
00e7ed28  5d                      POP RBP
00e7ed29  c3                      RET
00e7ed2a  488d05ef981e00          LEA RAX,[0x1068620]
00e7ed31  488d9c2478010000        LEA RBX,[RSP + 0x178]
00e7ed39  e8820d59ff              CALL 0x0040fac0
00e7ed3e  4889c3                  MOV RBX,RAX
00e7ed41  488d05d8981e00          LEA RAX,[0x1068620]
00e7ed48  e8132f6aff              CALL 0x00521c60
00e7ed4d  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7ed55  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e7ed5d  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e7ed65  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00e7ed6d  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e7ed74  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e7ed7c  ffd2                    CALL RDX
00e7ed7e  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e7ed86  488d0553ba1800          LEA RAX,[0x100a7e0]
00e7ed8d  e8ee3559ff              CALL 0x00412380
00e7ed92  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e7ed9a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7ed9e  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e7eda6  48894810                MOV qword ptr [RAX + 0x10],RCX
00e7edaa  833d2fa8410100          CMP dword ptr [0x022995e0],0x0
00e7edb1  750d                    JNZ 0x00e7edc0
00e7edb3  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7edbb  eb13                    JMP 0x00e7edd0
00e7edc0  e8db4e5fff              CALL 0x00473ca0
00e7edc5  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e7edcd  498913                  MOV qword ptr [R11],RDX
00e7edd0  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e7edd8  488910                  MOV qword ptr [RAX],RDX
00e7eddb  488d1dbe7cc700          LEA RBX,[0x1af6aa0]
00e7ede2  4889c1                  MOV RCX,RAX
00e7ede5  488d05b4711200          LEA RAX,[0xfa5fa0]
00e7edec  e88f1159ff              CALL 0x0040ff80
00e7edf1  4885c0                  TEST RAX,RAX
00e7edf4  743c                    JZ 0x00e7ee32
00e7edf6  488d0da37cc700          LEA RCX,[0x1af6aa0]
00e7edfd  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e7ee05  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7ee0d  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e7ee15  488d05c4b01800          LEA RAX,[0x1009ee0]
00e7ee1c  488d9c2468010000        LEA RBX,[RSP + 0x168]
00e7ee24  e8970c59ff              CALL 0x0040fac0
00e7ee29  488d0d68c5c700          LEA RCX,[0x1afb398]
00e7ee30  eb3a                    JMP 0x00e7ee6c
00e7ee32  488d0d677cc700          LEA RCX,[0x1af6aa0]
00e7ee39  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e7ee41  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7ee49  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e7ee51  488d0528dc1700          LEA RAX,[0xffca80]
00e7ee58  488d9c2458010000        LEA RBX,[RSP + 0x158]
00e7ee60  e85b0c59ff              CALL 0x0040fac0
00e7ee65  488d0d54c5c700          LEA RCX,[0x1afb3c0]
00e7ee6c  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e7ee74  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7ee78  833d61a7410100          CMP dword ptr [0x022995e0],0x0
00e7ee7f  90                      NOP
00e7ee80  7410                    JZ 0x00e7ee92
00e7ee82  e8394e5fff              CALL 0x00473cc0
00e7ee87  498903                  MOV qword ptr [R11],RAX
00e7ee8a  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e7ee8e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e7ee92  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7ee96  b8c8000000              MOV EAX,0xc8
00e7ee9b  31db                    XOR EBX,EBX
00e7ee9d  31c9                    XOR ECX,ECX
00e7ee9f  4889df                  MOV RDI,RBX
00e7eea2  4881c4f8020000          ADD RSP,0x2f8
00e7eea9  5d                      POP RBP
00e7eeaa  c3                      RET
00e7eeab  4c899c24c0000000        MOV qword ptr [RSP + 0xc0],R11
00e7eeb3  488b1dde343e01          MOV RBX,qword ptr [0x02262398]
00e7eeba  488d05ff031100          LEA RAX,[0xf8f2c0]
00e7eec1  4c89d9                  MOV RCX,R11
00e7eec4  e8777659ff              CALL 0x00416540
00e7eec9  488b08                  MOV RCX,qword ptr [RAX]
00e7eecc  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7eed0  b8f4010000              MOV EAX,0x1f4
00e7eed5  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e7eedd  4881c4f8020000          ADD RSP,0x2f8
00e7eee4  5d                      POP RBP
00e7eee5  c3                      RET
00e7eee6  488d0533d40c00          LEA RAX,[0xf4c320]
00e7eeed  e88e3459ff              CALL 0x00412380
00e7eef2  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7eefa  488d0dbfb50b00          LEA RCX,[0xf3a4c0]
00e7ef01  488908                  MOV qword ptr [RAX],RCX
00e7ef04  488d15252bc700          LEA RDX,[0x1af1a30]
00e7ef0b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e7ef0f  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e7ef17  488b1a                  MOV RBX,qword ptr [RDX]
00e7ef1a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7ef1e  4889d8                  MOV RAX,RBX
00e7ef21  4889d3                  MOV RBX,RDX
00e7ef24  e8f70d59ff              CALL 0x0040fd20
00e7ef29  488d0d90b50b00          LEA RCX,[0xf3a4c0]
00e7ef30  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e7ef38  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7ef3c  833d9da6410100          CMP dword ptr [0x022995e0],0x0
00e7ef43  7410                    JZ 0x00e7ef55
00e7ef45  e8764d5fff              CALL 0x00473cc0
00e7ef4a  498903                  MOV qword ptr [R11],RAX
00e7ef4d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e7ef51  4d894308                MOV qword ptr [R11 + 0x8],R8
00e7ef55  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7ef59  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e7ef61  488b9c2418030000        MOV RBX,qword ptr [RSP + 0x318]
00e7ef69  4889d1                  MOV RCX,RDX
00e7ef6c  bf02000000              MOV EDI,0x2
00e7ef71  4889fe                  MOV RSI,RDI
00e7ef74  e827cfe9ff              CALL 0x00d1bea0
00e7ef79  b890010000              MOV EAX,0x190
00e7ef7e  bbe9030000              MOV EBX,0x3e9
00e7ef83  488d0d3b4a2900          LEA RCX,[0x11139c5]
00e7ef8a  bf20000000              MOV EDI,0x20
00e7ef8f  4881c4f8020000          ADD RSP,0x2f8
00e7ef96  5d                      POP RBP
00e7ef97  c3                      RET
00e7ef98  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7ef9d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7efa2  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7efa7  e8342e5fff              CALL 0x00471de0
00e7efac  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7efb1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7efb6  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e7efbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7efc0  e91bf5ffff              JMP 0x00e7e4e0
