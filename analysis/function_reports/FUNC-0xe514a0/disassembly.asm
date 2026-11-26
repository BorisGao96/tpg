// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature.func1
// function_id: FUNC-0xe514a0
// entry: 0xe514a0  body_end(excl): 0xe51cea
// instructions: 384

00e514a0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e514a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e514ac  0f861b080000            JBE 0x00e51ccd
00e514b2  55                      PUSH RBP
00e514b3  4889e5                  MOV RBP,RSP
00e514b6  4881ec68010000          SUB RSP,0x168
00e514bd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e514c5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e514cd  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e514d4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e514d8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e514e0  4889d8                  MOV RAX,RBX
00e514e3  ffd1                    CALL RCX
00e514e5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e514ea  7508                    JNZ 0x00e514f4
00e514ec  31c9                    XOR ECX,ECX
00e514ee  31db                    XOR EBX,EBX
00e514f0  31c0                    XOR EAX,EAX
00e514f2  eb42                    JMP 0x00e51536
00e514f4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e514fc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e51503  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5150b  ffd2                    CALL RDX
00e5150d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e51511  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e51515  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5151d  488d057c451500          LEA RAX,[0xfa5aa0]
00e51524  e857e95bff              CALL 0x0040fe80
00e51529  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e51531  e8ea0563ff              CALL 0x00481b20
00e51536  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e5153b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e51540  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e51548  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e51550  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e51557  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5155f  90                      NOP
00e51560  ffd6                    CALL RSI
00e51562  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e5156a  488d056f921b00          LEA RAX,[0x100a7e0]
00e51571  e80a0e5cff              CALL 0x00412380
00e51576  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5157b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5157f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e51584  48895010                MOV qword ptr [RAX + 0x10],RDX
00e51588  833d5180440100          CMP dword ptr [0x022995e0],0x0
00e5158f  750f                    JNZ 0x00e515a0
00e51591  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e51599  eb15                    JMP 0x00e515b0
00e515a0  e8fb2662ff              CALL 0x00473ca0
00e515a5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e515ad  498933                  MOV qword ptr [R11],RSI
00e515b0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e515b8  488930                  MOV qword ptr [RAX],RSI
00e515bb  488d1dde54ca00          LEA RBX,[0x1af6aa0]
00e515c2  4889c1                  MOV RCX,RAX
00e515c5  488d05d4491500          LEA RAX,[0xfa5fa0]
00e515cc  e8afe95bff              CALL 0x0040ff80
00e515d1  4885c0                  TEST RAX,RAX
00e515d4  7445                    JZ 0x00e5161b
00e515d6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e515df  488d0dba54ca00          LEA RCX,[0x1af6aa0]
00e515e6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e515ee  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e515f6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e515fe  488d05db881b00          LEA RAX,[0x1009ee0]
00e51605  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e5160d  e8aee45bff              CALL 0x0040fac0
00e51612  488d0d7f9dca00          LEA RCX,[0x1afb398]
00e51619  eb43                    JMP 0x00e5165e
00e5161b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e51624  488d0d7554ca00          LEA RCX,[0x1af6aa0]
00e5162b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e51633  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e5163b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e51643  488d0536b41a00          LEA RAX,[0xffca80]
00e5164a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e51652  e869e45bff              CALL 0x0040fac0
00e51657  488d0d629dca00          LEA RCX,[0x1afb3c0]
00e5165e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e51666  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5166a  833d6f7f440100          CMP dword ptr [0x022995e0],0x0
00e51671  7410                    JZ 0x00e51683
00e51673  e8482662ff              CALL 0x00473cc0
00e51678  498903                  MOV qword ptr [R11],RAX
00e5167b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5167f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e51683  48894248                MOV qword ptr [RDX + 0x48],RAX
00e51687  488d05322a2200          LEA RAX,[0x10740c0]
00e5168e  e8ed0c5cff              CALL 0x00412380
00e51693  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5169b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e516a3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e516aa  488d1daf450c00          LEA RBX,[0xf15c60]
00e516b1  4889c6                  MOV RSI,RAX
00e516b4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e516bc  4889f1                  MOV RCX,RSI
00e516bf  90                      NOP
00e516c0  ffd2                    CALL RDX
00e516c2  4885c0                  TEST RAX,RAX
00e516c5  0f84b9020000            JZ 0x00e51984
00e516cb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e516cf  4889d8                  MOV RAX,RBX
00e516d2  ffd1                    CALL RCX
00e516d4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e516dc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e516e4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e516ec  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e516f3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e516fb  ffd2                    CALL RDX
00e516fd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e51705  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e5170a  488d050fac0f00          LEA RAX,[0xf4c320]
00e51711  e86a0c5cff              CALL 0x00412380
00e51716  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e5171e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e51726  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e5172e  e8ede55bff              CALL 0x0040fd20
00e51733  488d0d868d0e00          LEA RCX,[0xf3a4c0]
00e5173a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e51742  48890a                  MOV qword ptr [RDX],RCX
00e51745  833d947e440100          CMP dword ptr [0x022995e0],0x0
00e5174c  7410                    JZ 0x00e5175e
00e5174e  e86d2562ff              CALL 0x00473cc0
00e51753  498903                  MOV qword ptr [R11],RAX
00e51756  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5175a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5175e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e51762  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e5176a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e5176f  e8ace55bff              CALL 0x0040fd20
00e51774  488d0d458d0e00          LEA RCX,[0xf3a4c0]
00e5177b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e51783  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e51787  833d527e440100          CMP dword ptr [0x022995e0],0x0
00e5178e  7410                    JZ 0x00e517a0
00e51790  e82b2562ff              CALL 0x00473cc0
00e51795  498903                  MOV qword ptr [R11],RAX
00e51798  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5179c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e517a0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e517a4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e517ac  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e517b4  4889d1                  MOV RCX,RDX
00e517b7  bf02000000              MOV EDI,0x2
00e517bc  4889fe                  MOV RSI,RDI
00e517bf  90                      NOP
00e517c0  e8dba6ecff              CALL 0x00d1bea0
00e517c5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e517cd  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e517d4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e517dc  41ffd0                  CALL R8
00e517df  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e517e3  4889d8                  MOV RAX,RBX
00e517e6  ffd2                    CALL RDX
00e517e8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e517f0  90                      NOP
00e517f1  bb0c000000              MOV EBX,0xc
00e517f6  488d05a0832a00          LEA RAX,[0x10f9b9d]
00e517fd  0f1f00                  NOP dword ptr [RAX]
00e51800  e8fbfa8eff              CALL 0x00741300
00e51805  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e5180d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e51815  488d05e4bf0f00          LEA RAX,[0xf4d800]
00e5181c  0f1f4000                NOP dword ptr [RAX]
00e51820  e85b0b5cff              CALL 0x00412380
00e51825  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5182d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e51835  488d15d20a2c00          LEA RDX,[0x111230e]
00e5183c  488910                  MOV qword ptr [RAX],RDX
00e5183f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e51847  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5184f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e51857  488d0502711e00          LEA RAX,[0x1038960]
00e5185e  6690                    NOP
00e51860  e8fb655cff              CALL 0x00417e60
00e51865  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5186d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e51875  833d647d440100          CMP dword ptr [0x022995e0],0x0
00e5187c  750a                    JNZ 0x00e51888
00e5187e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e51886  eb17                    JMP 0x00e5189f
00e51888  e8332462ff              CALL 0x00473cc0
00e5188d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e51895  49890b                  MOV qword ptr [R11],RCX
00e51898  488b10                  MOV RDX,qword ptr [RAX]
00e5189b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5189f  488908                  MOV qword ptr [RAX],RCX
00e518a2  b8e9030000              MOV EAX,0x3e9
00e518a7  bb0a000000              MOV EBX,0xa
00e518ac  e8afb863ff              CALL 0x0048d160
00e518b1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e518b9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e518be  488b0dd30a4101          MOV RCX,qword ptr [0x02262398]
00e518c5  488d05f4d91300          LEA RAX,[0xf8f2c0]
00e518cc  4889cb                  MOV RBX,RCX
00e518cf  b9e9030000              MOV ECX,0x3e9
00e518d4  e8674c5cff              CALL 0x00416540
00e518d9  488b18                  MOV RBX,qword ptr [RAX]
00e518dc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e518e0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e518e9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e518f2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e518fa  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e51902  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e51907  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e5190f  31c0                    XOR EAX,EAX
00e51911  488d3d18c3c900          LEA RDI,[0x1aedc30]
00e51918  be01000000              MOV ESI,0x1
00e5191d  4c8d05b8802c00          LEA R8,[0x11199dc]
00e51924  41b924000000            MOV R9D,0x24
00e5192a  e8f17b60ff              CALL 0x00459520
00e5192f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e51937  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e5193f  488d055a5c1700          LEA RAX,[0xfc75a0]
00e51946  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e5194e  e86de15bff              CALL 0x0040fac0
00e51953  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5195b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5195f  bb90010000              MOV EBX,0x190
00e51964  4889c7                  MOV RDI,RAX
00e51967  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5196f  4889ca                  MOV RDX,RCX
00e51972  488d0d275c1700          LEA RCX,[0xfc75a0]
00e51979  ffd2                    CALL RDX
00e5197b  4881c468010000          ADD RSP,0x168
00e51982  5d                      POP RBP
00e51983  c3                      RET
00e51984  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e5198c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e51993  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e5199b  ffd2                    CALL RDX
00e5199d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e519a5  488d05348e1b00          LEA RAX,[0x100a7e0]
00e519ac  e8cf095cff              CALL 0x00412380
00e519b1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e519b6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e519ba  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e519bf  48894810                MOV qword ptr [RAX + 0x10],RCX
00e519c3  833d167c440100          CMP dword ptr [0x022995e0],0x0
00e519ca  750a                    JNZ 0x00e519d6
00e519cc  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e519d4  eb10                    JMP 0x00e519e6
00e519d6  e8c52262ff              CALL 0x00473ca0
00e519db  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e519e3  498913                  MOV qword ptr [R11],RDX
00e519e6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e519ee  488910                  MOV qword ptr [RAX],RDX
00e519f1  488d1da850ca00          LEA RBX,[0x1af6aa0]
00e519f8  4889c1                  MOV RCX,RAX
00e519fb  488d059e451500          LEA RAX,[0xfa5fa0]
00e51a02  e879e55bff              CALL 0x0040ff80
00e51a07  4885c0                  TEST RAX,RAX
00e51a0a  743c                    JZ 0x00e51a48
00e51a0c  488d0d8d50ca00          LEA RCX,[0x1af6aa0]
00e51a13  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e51a1b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e51a23  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e51a2b  488d05ae841b00          LEA RAX,[0x1009ee0]
00e51a32  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e51a3a  e881e05bff              CALL 0x0040fac0
00e51a3f  488d0d5299ca00          LEA RCX,[0x1afb398]
00e51a46  eb3a                    JMP 0x00e51a82
00e51a48  488d0d5150ca00          LEA RCX,[0x1af6aa0]
00e51a4f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e51a57  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e51a5f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e51a67  488d0512b01a00          LEA RAX,[0xffca80]
00e51a6e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e51a76  e845e05bff              CALL 0x0040fac0
00e51a7b  488d0d3e99ca00          LEA RCX,[0x1afb3c0]
00e51a82  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e51a8a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e51a8e  833d4b7b440100          CMP dword ptr [0x022995e0],0x0
00e51a95  7410                    JZ 0x00e51aa7
00e51a97  e8242262ff              CALL 0x00473cc0
00e51a9c  498903                  MOV qword ptr [R11],RAX
00e51a9f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e51aa3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e51aa7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e51aab  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e51ab4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e51abc  488b3a                  MOV RDI,qword ptr [RDX]
00e51abf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e51ac3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e51acb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e51ad3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e51adb  4c8d442460              LEA R8,[RSP + 0x60]
00e51ae0  e8db7fffff              CALL 0x00e49ac0
00e51ae5  483dc8000000            CMP RAX,0xc8
00e51aeb  0f84d3010000            JZ 0x00e51cc4
00e51af1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e51af6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e51afe  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e51b03  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e51b08  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51b10  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e51b17  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51b1f  90                      NOP
00e51b20  ffd2                    CALL RDX
00e51b22  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e51b26  4889d8                  MOV RAX,RBX
00e51b29  ffd1                    CALL RCX
00e51b2b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e51b33  90                      NOP
00e51b34  bb0c000000              MOV EBX,0xc
00e51b39  488d055d802a00          LEA RAX,[0x10f9b9d]
00e51b40  e8bbf78eff              CALL 0x00741300
00e51b45  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e51b4d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e51b55  488d05a4bc0f00          LEA RAX,[0xf4d800]
00e51b5c  0f1f4000                NOP dword ptr [RAX]
00e51b60  e81b085cff              CALL 0x00412380
00e51b65  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e51b6d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e51b75  488d0d92072c00          LEA RCX,[0x111230e]
00e51b7c  488908                  MOV qword ptr [RAX],RCX
00e51b7f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e51b87  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e51b8f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e51b97  488d05c26d1e00          LEA RAX,[0x1038960]
00e51b9e  6690                    NOP
00e51ba0  e8bb625cff              CALL 0x00417e60
00e51ba5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e51bad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e51bb5  833d247a440100          CMP dword ptr [0x022995e0],0x0
00e51bbc  750a                    JNZ 0x00e51bc8
00e51bbe  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e51bc6  eb17                    JMP 0x00e51bdf
00e51bc8  e8f32062ff              CALL 0x00473cc0
00e51bcd  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e51bd5  49890b                  MOV qword ptr [R11],RCX
00e51bd8  488b10                  MOV RDX,qword ptr [RAX]
00e51bdb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e51bdf  488908                  MOV qword ptr [RAX],RCX
00e51be2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e51be7  bb0a000000              MOV EBX,0xa
00e51bec  e86fb563ff              CALL 0x0048d160
00e51bf1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e51bf9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e51bfe  488b0d93074101          MOV RCX,qword ptr [0x02262398]
00e51c05  488d05b4d61300          LEA RAX,[0xf8f2c0]
00e51c0c  4889cb                  MOV RBX,RCX
00e51c0f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e51c14  e827495cff              CALL 0x00416540
00e51c19  488b18                  MOV RBX,qword ptr [RAX]
00e51c1c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e51c20  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e51c29  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e51c32  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e51c3a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e51c42  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e51c47  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e51c4f  31c0                    XOR EAX,EAX
00e51c51  488d3dd8bfc900          LEA RDI,[0x1aedc30]
00e51c58  be01000000              MOV ESI,0x1
00e51c5d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e51c65  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e51c6a  e8b17860ff              CALL 0x00459520
00e51c6f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e51c77  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e51c7f  488d051a591700          LEA RAX,[0xfc75a0]
00e51c86  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e51c8e  e82dde5bff              CALL 0x0040fac0
00e51c93  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e51c9b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e51c9f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e51ca4  4889c7                  MOV RDI,RAX
00e51ca7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e51caf  4889ca                  MOV RDX,RCX
00e51cb2  488d0de7581700          LEA RCX,[0xfc75a0]
00e51cb9  ffd2                    CALL RDX
00e51cbb  4881c468010000          ADD RSP,0x168
00e51cc2  5d                      POP RBP
00e51cc3  c3                      RET
00e51cc4  4881c468010000          ADD RSP,0x168
00e51ccb  5d                      POP RBP
00e51ccc  c3                      RET
00e51ccd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e51cd2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e51cd7  e8640062ff              CALL 0x00471d40
00e51cdc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e51ce1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e51ce6  e9b5f7ffff              JMP 0x00e514a0
