// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResultTokenize360
// function_id: FUNC-0xd556e0
// entry: 0xd556e0  body_end(excl): 0xd56388
// instructions: 555

00d556e0  4c8da42428fbffff        LEA R12,[RSP + -0x4d8]
00d556e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d556ec  0f863d0c0000            JBE 0x00d5632f
00d556f2  55                      PUSH RBP
00d556f3  4889e5                  MOV RBP,RSP
00d556f6  4881ec50050000          SUB RSP,0x550
00d556fd  66440fd6bc2448050000    MOVQ qword ptr [RSP + 0x548],XMM15
00d55707  4889842460050000        MOV qword ptr [RSP + 0x560],RAX
00d5570f  4889b42480050000        MOV qword ptr [RSP + 0x580],RSI
00d55717  4889bc2478050000        MOV qword ptr [RSP + 0x578],RDI
00d5571f  48898c2470050000        MOV qword ptr [RSP + 0x570],RCX
00d55727  48899c2468050000        MOV qword ptr [RSP + 0x568],RBX
00d5572f  4c89842488050000        MOV qword ptr [RSP + 0x588],R8
00d55737  4c898c2490050000        MOV qword ptr [RSP + 0x590],R9
00d5573f  4c89942498050000        MOV qword ptr [RSP + 0x598],R10
00d55747  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d5574f  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d5575b  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d55764  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d55770  4889d8                  MOV RAX,RBX
00d55773  4889cb                  MOV RBX,RCX
00d55776  e82549fcff              CALL 0x00d1a0a0
00d5577b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d55780  84c0                    TEST AL,AL
00d55782  0f85230b0000            JNZ 0x00d562ab
00d55788  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d55790  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d55798  e8c361fcff              CALL 0x00d1b960
00d5579d  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00d557a5  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00d557ae  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00d557b7  488d0d024d1e00          LEA RCX,[0xf3a4c0]
00d557be  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d557c6  488d15b3f1d900          LEA RDX,[0x1af4980]
00d557cd  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00d557d5  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00d557dd  31c0                    XOR EAX,EAX
00d557df  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00d557e7  e8144070ff              CALL 0x00459800
00d557ec  e82fa56bff              CALL 0x0040fd20
00d557f1  488d0dc84c1e00          LEA RCX,[0xf3a4c0]
00d557f8  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00d55800  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00d55808  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00d55810  488d9c2480020000        LEA RBX,[RSP + 0x280]
00d55818  bf02000000              MOV EDI,0x2
00d5581d  4889f9                  MOV RCX,RDI
00d55820  e81bf1d7ff              CALL 0x00ad4940
00d55825  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d5582d  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d55835  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00d5583d  488bbc2480050000        MOV RDI,qword ptr [RSP + 0x580]
00d55845  e856f1ffff              CALL 0x00d549a0
00d5584a  4889d9                  MOV RCX,RBX
00d5584d  488d3d293b3a00          LEA RDI,[0x10f937d]
00d55854  be0b000000              MOV ESI,0xb
00d55859  4889c3                  MOV RBX,RAX
00d5585c  31c0                    XOR EAX,EAX
00d5585e  6690                    NOP
00d55860  e81b3c70ff              CALL 0x00459480
00d55865  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00d5586d  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00d55875  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00d5587d  0f1f00                  NOP dword ptr [RAX]
00d55880  4883fe03                CMP RSI,0x3
00d55884  7d04                    JGE 0x00d5588a
00d55886  31c9                    XOR ECX,ECX
00d55888  eb36                    JMP 0x00d558c0
00d5588a  488b842478050000        MOV RAX,qword ptr [RSP + 0x578]
00d55892  488d1daa403900          LEA RBX,[0x10e9943]
00d55899  b903000000              MOV ECX,0x3
00d5589e  6690                    NOP
00d558a0  e8db1e6bff              CALL 0x00407780
00d558a5  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00d558ad  488bb42480050000        MOV RSI,qword ptr [RSP + 0x580]
00d558b5  89c1                    MOV ECX,EAX
00d558b7  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00d558bf  90                      NOP
00d558c0  84c9                    TEST CL,CL
00d558c2  740d                    JZ 0x00d558d1
00d558c4  488b942478050000        MOV RDX,qword ptr [RSP + 0x578]
00d558cc  e9e0000000              JMP 0x00d559b1
00d558d1  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d558d9  0f1f8000000000          NOP dword ptr [RAX]
00d558e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d558e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d558ea  e84eea71ff              CALL 0x0047433d
00d558ef  488b6d00                MOV RBP,qword ptr [RBP]
00d558f3  488b942460050000        MOV RDX,qword ptr [RSP + 0x560]
00d558fb  4c8b02                  MOV R8,qword ptr [RDX]
00d558fe  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d55902  498b5020                MOV RDX,qword ptr [R8 + 0x20]
00d55906  488b9c2468050000        MOV RBX,qword ptr [RSP + 0x568]
00d5590e  488b8c2470050000        MOV RCX,qword ptr [RSP + 0x570]
00d55916  488bbc2478050000        MOV RDI,qword ptr [RSP + 0x578]
00d5591e  6690                    NOP
00d55920  ffd2                    CALL RDX
00d55922  488dbc2408040000        LEA RDI,[RSP + 0x408]
00d5592a  4889e6                  MOV RSI,RSP
00d5592d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d55936  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d5593f  90                      NOP
00d55940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d55945  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5594a  e8d9ec71ff              CALL 0x00474628
00d5594f  488b6d00                MOV RBP,qword ptr [RBP]
00d55953  488dbc24c8020000        LEA RDI,[RSP + 0x2c8]
00d5595b  488db42408040000        LEA RSI,[RSP + 0x408]
00d55963  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d55968  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5596d  e8b6ec71ff              CALL 0x00474628
00d55972  488b6d00                MOV RBP,qword ptr [RBP]
00d55976  4885c0                  TEST RAX,RAX
00d55979  740e                    JZ 0x00d55989
00d5597b  b904000000              MOV ECX,0x4
00d55980  488d1594503900          LEA RDX,[0x10eaa1b]
00d55987  eb25                    JMP 0x00d559ae
00d55989  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00d55991  4885c9                  TEST RCX,RCX
00d55994  740c                    JZ 0x00d559a2
00d55996  488b9424f8030000        MOV RDX,qword ptr [RSP + 0x3f8]
00d5599e  6690                    NOP
00d559a0  eb0c                    JMP 0x00d559ae
00d559a2  b904000000              MOV ECX,0x4
00d559a7  488d156d503900          LEA RDX,[0x10eaa1b]
00d559ae  4889ce                  MOV RSI,RCX
00d559b1  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00d559ba  440f11bc24a8020000      MOVUPS xmmword ptr [RSP + 0x2a8],XMM15
00d559c3  440f11bc24b8020000      MOVUPS xmmword ptr [RSP + 0x2b8],XMM15
00d559cc  488b8c2488050000        MOV RCX,qword ptr [RSP + 0x588]
00d559d4  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00d559dc  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00d559e4  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00d559ec  488b8c2498050000        MOV RCX,qword ptr [RSP + 0x598]
00d559f4  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00d559fc  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00d55a04  4889b424c0020000        MOV qword ptr [RSP + 0x2c0],RSI
00d55a0c  488d054de02900          LEA RAX,[0xff3a60]
00d55a13  488d9c24a0020000        LEA RBX,[RSP + 0x2a0]
00d55a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d55a20  e89ba06bff              CALL 0x0040fac0
00d55a25  4889c3                  MOV RBX,RAX
00d55a28  488d0531e02900          LEA RAX,[0xff3a60]
00d55a2f  e82cc27cff              CALL 0x00521c60
00d55a34  4885ff                  TEST RDI,RDI
00d55a37  0f8426010000            JZ 0x00d55b63
00d55a3d  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00d55a45  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00d55a4d  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d55a51  4889f0                  MOV RAX,RSI
00d55a54  ffd1                    CALL RCX
00d55a56  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d55a5e  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d55a66  488d05b3681f00          LEA RAX,[0xf4c320]
00d55a6d  e80ec96bff              CALL 0x00412380
00d55a72  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d55a7a  488d0d3f4a1e00          LEA RCX,[0xf3a4c0]
00d55a81  488908                  MOV qword ptr [RAX],RCX
00d55a84  488d1505efd900          LEA RDX,[0x1af4990]
00d55a8b  48895008                MOV qword ptr [RAX + 0x8],RDX
00d55a8f  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d55a97  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00d55a9f  90                      NOP
00d55aa0  e87ba26bff              CALL 0x0040fd20
00d55aa5  488d0d144a1e00          LEA RCX,[0xf3a4c0]
00d55aac  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d55ab4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d55ab8  833d213b540100          CMP dword ptr [0x022995e0],0x0
00d55abf  90                      NOP
00d55ac0  7410                    JZ 0x00d55ad2
00d55ac2  e8f9e171ff              CALL 0x00473cc0
00d55ac7  498903                  MOV qword ptr [R11],RAX
00d55aca  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d55ace  4d894308                MOV qword ptr [R11 + 0x8],R8
00d55ad2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d55ad6  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d55ade  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d55ae6  4889d1                  MOV RCX,RDX
00d55ae9  bf02000000              MOV EDI,0x2
00d55aee  4889fe                  MOV RSI,RDI
00d55af1  e8aa63fcff              CALL 0x00d1bea0
00d55af6  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00d55afe  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00d55b06  488d0da3ea3c00          LEA RCX,[0x11245b0]
00d55b0d  bf2c000000              MOV EDI,0x2c
00d55b12  e82917d0ff              CALL 0x00a57240
00d55b17  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d55b23  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d55b2b  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d55b33  48c7842470010000a6270000  MOV qword ptr [RSP + 0x170],0x27a6
00d55b3f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d55b47  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d55b4f  4889d9                  MOV RCX,RBX
00d55b52  bfa6270000              MOV EDI,0x27a6
00d55b57  4889d3                  MOV RBX,RDX
00d55b5a  4881c450050000          ADD RSP,0x550
00d55b61  5d                      POP RBP
00d55b62  c3                      RET
00d55b63  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00d55b6b  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d55b73  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00d55b7b  488d0560f63a00          LEA RAX,[0x11051e2]
00d55b82  bb15000000              MOV EBX,0x15
00d55b87  e834eeffff              CALL 0x00d549c0
00d55b8c  488d1d2d325401          LEA RBX,[0x2298dc0]
00d55b93  4889c1                  MOV RCX,RAX
00d55b96  488d0513acda00          LEA RAX,[0x1b007b0]
00d55b9d  0f1f00                  NOP dword ptr [RAX]
00d55ba0  e8bb8e7eff              CALL 0x0053ea60
00d55ba5  48898c2448050000        MOV qword ptr [RSP + 0x548],RCX
00d55bad  c684246f01000001        MOV byte ptr [RSP + 0x16f],0x1
00d55bb5  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d55bbd  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00d55bc5  488d352b433900          LEA RSI,[0x10e9ef7]
00d55bcc  41b804000000            MOV R8D,0x4
00d55bd2  e86926fbff              CALL 0x00d08240
00d55bd7  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d55bdf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d55be3  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d55be7  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00d55bef  90                      NOP
00d55bf0  90                      NOP
00d55bf1  bb0c000000              MOV EBX,0xc
00d55bf6  488d05a03f3a00          LEA RAX,[0x10f9b9d]
00d55bfd  0f1f00                  NOP dword ptr [RAX]
00d55c00  e8fbb69eff              CALL 0x00741300
00d55c05  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d55c0d  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d55c15  488d05e47b1f00          LEA RAX,[0xf4d800]
00d55c1c  0f1f4000                NOP dword ptr [RAX]
00d55c20  e85bc76bff              CALL 0x00412380
00d55c25  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d55c2d  48c7400810000000        MOV qword ptr [RAX + 0x8],0x10
00d55c35  488d0d4c853a00          LEA RCX,[0x10fe188]
00d55c3c  488908                  MOV qword ptr [RAX],RCX
00d55c3f  488b9c24f8010000        MOV RBX,qword ptr [RSP + 0x1f8]
00d55c47  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d55c4f  488bbc24b8010000        MOV RDI,qword ptr [RSP + 0x1b8]
00d55c57  488d05022d2e00          LEA RAX,[0x1038960]
00d55c5e  6690                    NOP
00d55c60  e8fb216cff              CALL 0x00417e60
00d55c65  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d55c6d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d55c75  833d6439540100          CMP dword ptr [0x022995e0],0x0
00d55c7c  750a                    JNZ 0x00d55c88
00d55c7e  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d55c86  eb17                    JMP 0x00d55c9f
00d55c88  e833e071ff              CALL 0x00473cc0
00d55c8d  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d55c95  498913                  MOV qword ptr [R11],RDX
00d55c98  488b30                  MOV RSI,qword ptr [RAX]
00d55c9b  49897308                MOV qword ptr [R11 + 0x8],RSI
00d55c9f  488910                  MOV qword ptr [RAX],RDX
00d55ca2  488b8424f0010000        MOV RAX,qword ptr [RSP + 0x1f0]
00d55caa  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00d55cb2  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00d55cba  e801a16bff              CALL 0x0040fdc0
00d55cbf  488d1d1a371d00          LEA RBX,[0xf293e0]
00d55cc6  4889c1                  MOV RCX,RAX
00d55cc9  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00d55cd1  e8aa28fbff              CALL 0x00d08580
00d55cd6  90                      NOP
00d55cd7  48c7407801000000        MOV qword ptr [RAX + 0x78],0x1
00d55cdf  488b15eac94e01          MOV RDX,qword ptr [0x022426d0]
00d55ce6  488b35ebc94e01          MOV RSI,qword ptr [0x022426d8]
00d55ced  48895058                MOV qword ptr [RAX + 0x58],RDX
00d55cf1  833de838540100          CMP dword ptr [0x022995e0],0x0
00d55cf8  7410                    JZ 0x00d55d0a
00d55cfa  e8c1df71ff              CALL 0x00473cc0
00d55cff  498933                  MOV qword ptr [R11],RSI
00d55d02  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d55d06  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d55d0a  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00d55d12  48897060                MOV qword ptr [RAX + 0x60],RSI
00d55d16  48c784241802000000000000  MOV qword ptr [RSP + 0x218],0x0
00d55d22  488d05b7422800          LEA RAX,[0xfd9fe0]
00d55d29  e852c66bff              CALL 0x00412380
00d55d2e  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00d55d36  488d0d83fafcff          LEA RCX,[0xd257c0]
00d55d3d  488908                  MOV qword ptr [RAX],RCX
00d55d40  488d05b9d32900          LEA RAX,[0xff3100]
00d55d47  e834c66bff              CALL 0x00412380
00d55d4c  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00d55d54  48894808                MOV qword ptr [RAX + 0x8],RCX
00d55d58  833d8138540100          CMP dword ptr [0x022995e0],0x0
00d55d5f  90                      NOP
00d55d60  750a                    JNZ 0x00d55d6c
00d55d62  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d55d6a  eb10                    JMP 0x00d55d7c
00d55d6c  e82fdf71ff              CALL 0x00473ca0
00d55d71  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d55d79  498913                  MOV qword ptr [R11],RDX
00d55d7c  488910                  MOV qword ptr [RAX],RDX
00d55d7f  48c7401815000000        MOV qword ptr [RAX + 0x18],0x15
00d55d87  488d1554f43a00          LEA RDX,[0x11051e2]
00d55d8e  48895010                MOV qword ptr [RAX + 0x10],RDX
00d55d92  833d4738540100          CMP dword ptr [0x022995e0],0x0
00d55d99  750a                    JNZ 0x00d55da5
00d55d9b  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00d55da3  eb18                    JMP 0x00d55dbd
00d55da5  e816df71ff              CALL 0x00473cc0
00d55daa  498903                  MOV qword ptr [R11],RAX
00d55dad  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00d55db5  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d55db9  4d894308                MOV qword ptr [R11 + 0x8],R8
00d55dbd  48894208                MOV qword ptr [RDX + 0x8],RAX
00d55dc1  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00d55dc9  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00d55dd1  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d55dd8  4c8d4301                LEA R8,[RBX + 0x1]
00d55ddc  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d55de3  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d55dea  4c39c1                  CMP RCX,R8
00d55ded  7327                    JNC 0x00d55e16
00d55def  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d55df7  4c89c3                  MOV RBX,R8
00d55dfa  bf01000000              MOV EDI,0x1
00d55dff  488d351aea2200          LEA RSI,[0xf84820]
00d55e06  e8d5f86fff              CALL 0x004556e0
00d55e0b  4989d8                  MOV R8,RBX
00d55e0e  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d55e16  4c898424b8010000        MOV qword ptr [RSP + 0x1b8],R8
00d55e1e  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00d55e26  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00d55e2e  4889da                  MOV RDX,RBX
00d55e31  4829cb                  SUB RBX,RCX
00d55e34  4929d0                  SUB R8,RDX
00d55e37  48c1e203                SHL RDX,0x3
00d55e3b  48c1fb3f                SAR RBX,0x3f
00d55e3f  4821da                  AND RDX,RBX
00d55e42  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d55e46  488dbc2418020000        LEA RDI,[RSP + 0x218]
00d55e4e  be01000000              MOV ESI,0x1
00d55e53  488d05c6e92200          LEA RAX,[0xf84820]
00d55e5a  4c89c1                  MOV RCX,R8
00d55e5d  0f1f00                  NOP dword ptr [RAX]
00d55e60  e8fb2d6cff              CALL 0x00418c60
00d55e65  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00d55e6d  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00d55e75  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d55e7c  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00d55e84  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d55e8b  833d4e37540100          CMP dword ptr [0x022995e0],0x0
00d55e92  750c                    JNZ 0x00d55ea0
00d55e94  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d55e9c  eb1d                    JMP 0x00d55ebb
00d55ea0  e81bde71ff              CALL 0x00473cc0
00d55ea5  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d55ead  49890b                  MOV qword ptr [R11],RCX
00d55eb0  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d55eb7  49895308                MOV qword ptr [R11 + 0x8],RDX
00d55ebb  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d55ec2  e89946fbff              CALL 0x00d0a560
00d55ec7  4885ff                  TEST RDI,RDI
00d55eca  0f8474010000            JZ 0x00d56044
00d55ed0  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00d55ed8  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00d55ee0  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d55ee4  4889f0                  MOV RAX,RSI
00d55ee7  ffd1                    CALL RCX
00d55ee9  488d0d987f3a00          LEA RCX,[0x10fde88]
00d55ef0  bf10000000              MOV EDI,0x10
00d55ef5  e806f37bff              CALL 0x00515200
00d55efa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d55f00  4885c0                  TEST RAX,RAX
00d55f03  0f8db4000000            JGE 0x00d55fbd
00d55f09  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00d55f11  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d55f15  488b842400020000        MOV RAX,qword ptr [RSP + 0x200]
00d55f1d  ffd2                    CALL RDX
00d55f1f  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d55f27  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d55f2f  488d05ea631f00          LEA RAX,[0xf4c320]
00d55f36  e845c46bff              CALL 0x00412380
00d55f3b  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00d55f43  488d0d76451e00          LEA RCX,[0xf3a4c0]
00d55f4a  488908                  MOV qword ptr [RAX],RCX
00d55f4d  488d154cead900          LEA RDX,[0x1af49a0]
00d55f54  48895008                MOV qword ptr [RAX + 0x8],RDX
00d55f58  488b9c24b8010000        MOV RBX,qword ptr [RSP + 0x1b8]
00d55f60  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00d55f68  e8b39d6bff              CALL 0x0040fd20
00d55f6d  488d0d4c451e00          LEA RCX,[0xf3a4c0]
00d55f74  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00d55f7c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d55f80  833d5936540100          CMP dword ptr [0x022995e0],0x0
00d55f87  7410                    JZ 0x00d55f99
00d55f89  e832dd71ff              CALL 0x00473cc0
00d55f8e  498903                  MOV qword ptr [R11],RAX
00d55f91  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d55f95  4d894308                MOV qword ptr [R11 + 0x8],R8
00d55f99  48894218                MOV qword ptr [RDX + 0x18],RAX
00d55f9d  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d55fa5  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d55fad  4889d1                  MOV RCX,RDX
00d55fb0  bf02000000              MOV EDI,0x2
00d55fb5  4889fe                  MOV RSI,RDI
00d55fb8  e8e35efcff              CALL 0x00d1bea0
00d55fbd  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00d55fc5  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00d55fcd  488d0da4133c00          LEA RCX,[0x1117378]
00d55fd4  bf22000000              MOV EDI,0x22
00d55fd9  e86212d0ff              CALL 0x00a57240
00d55fde  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d55fea  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d55ff2  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d55ffa  48c7842470010000a7270000  MOV qword ptr [RSP + 0x170],0x27a7
00d56006  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d5600e  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00d56016  488b32                  MOV RSI,qword ptr [RDX]
00d56019  ffd6                    CALL RSI
00d5601b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d56023  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d5602b  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d56033  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d5603b  4881c450050000          ADD RSP,0x550
00d56042  5d                      POP RBP
00d56043  c3                      RET
00d56044  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00d5604c  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00d56054  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00d5605c  488d059dda2900          LEA RAX,[0xff3b00]
00d56063  e818c36bff              CALL 0x00412380
00d56068  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00d56070  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d56078  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00d56080  488d3d59801c00          LEA RDI,[0xf1e0e0]
00d56087  4889c6                  MOV RSI,RAX
00d5608a  488b8424e8010000        MOV RAX,qword ptr [RSP + 0x1e8]
00d56092  e869537cff              CALL 0x0051b400
00d56097  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d560a0  4885c0                  TEST RAX,RAX
00d560a3  0f8458010000            JZ 0x00d56201
00d560a9  488d0570621f00          LEA RAX,[0xf4c320]
00d560b0  e8cbc26bff              CALL 0x00412380
00d560b5  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00d560bd  488d0dfc431e00          LEA RCX,[0xf3a4c0]
00d560c4  488908                  MOV qword ptr [RAX],RCX
00d560c7  488d15e2e8d900          LEA RDX,[0x1af49b0]
00d560ce  48895008                MOV qword ptr [RAX + 0x8],RDX
00d560d2  488b9c24e8010000        MOV RBX,qword ptr [RSP + 0x1e8]
00d560da  31c0                    XOR EAX,EAX
00d560dc  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d560e4  e8173770ff              CALL 0x00459800
00d560e9  e8329c6bff              CALL 0x0040fd20
00d560ee  488d0dcb431e00          LEA RCX,[0xf3a4c0]
00d560f5  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00d560fd  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d56101  833dd834540100          CMP dword ptr [0x022995e0],0x0
00d56108  7410                    JZ 0x00d5611a
00d5610a  e8b1db71ff              CALL 0x00473cc0
00d5610f  498903                  MOV qword ptr [R11],RAX
00d56112  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d56116  4d894308                MOV qword ptr [R11 + 0x8],R8
00d5611a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d5611e  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00d56126  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00d5612e  4889d1                  MOV RCX,RDX
00d56131  bf02000000              MOV EDI,0x2
00d56136  4889fe                  MOV RSI,RDI
00d56139  e8625dfcff              CALL 0x00d1bea0
00d5613e  6690                    NOP
00d56140  e8db20d0ff              CALL 0x00a58220
00d56145  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d5614d  488d052cfa2a00          LEA RAX,[0x1005b80]
00d56154  e827c26bff              CALL 0x00412380
00d56159  48c740082c000000        MOV qword ptr [RAX + 0x8],0x2c
00d56161  488d1574e43c00          LEA RDX,[0x11245dc]
00d56168  488910                  MOV qword ptr [RAX],RDX
00d5616b  833d6e34540100          CMP dword ptr [0x022995e0],0x0
00d56172  750c                    JNZ 0x00d56180
00d56174  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d5617c  eb12                    JMP 0x00d56190
00d56180  e81bdb71ff              CALL 0x00473ca0
00d56185  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d5618d  49890b                  MOV qword ptr [R11],RCX
00d56190  48894810                MOV qword ptr [RAX + 0x10],RCX
00d56194  48c784247801000000000000  MOV qword ptr [RSP + 0x178],0x0
00d561a0  488d0d7903da00          LEA RCX,[0x1af6520]
00d561a7  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d561af  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d561b7  48c7842470010000a8270000  MOV qword ptr [RSP + 0x170],0x27a8
00d561c3  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d561cb  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00d561d3  488b02                  MOV RAX,qword ptr [RDX]
00d561d6  ffd0                    CALL RAX
00d561d8  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d561e0  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d561e8  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d561f0  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d561f8  4881c450050000          ADD RSP,0x550
00d561ff  5d                      POP RBP
00d56200  c3                      RET
00d56201  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00d56209  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00d5620d  e88e9a6bff              CALL 0x0040fca0
00d56212  488b8c2468050000        MOV RCX,qword ptr [RSP + 0x568]
00d5621a  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00d56221  488d1dc0993a00          LEA RBX,[0x10ffbe8]
00d56228  488d3d11441e00          LEA RDI,[0xf3a640]
00d5622f  4889c6                  MOV RSI,RAX
00d56232  488b842470050000        MOV RAX,qword ptr [RSP + 0x570]
00d5623a  4889ca                  MOV RDX,RCX
00d5623d  b911000000              MOV ECX,0x11
00d56242  ffd2                    CALL RDX
00d56244  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00d5624c  488b09                  MOV RCX,qword ptr [RCX]
00d5624f  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00d56257  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d56260  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d5626c  c684246f01000000        MOV byte ptr [RSP + 0x16f],0x0
00d56274  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00d5627c  488b0a                  MOV RCX,qword ptr [RDX]
00d5627f  90                      NOP
00d56280  ffd1                    CALL RCX
00d56282  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d5628a  488bbc2470010000        MOV RDI,qword ptr [RSP + 0x170]
00d56292  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d5629a  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d562a2  4881c450050000          ADD RSP,0x550
00d562a9  5d                      POP RBP
00d562aa  c3                      RET
00d562ab  488d8424c0010000        LEA RAX,[RSP + 0x1c0]
00d562b3  488b9c2488050000        MOV RBX,qword ptr [RSP + 0x588]
00d562bb  488b8c2490050000        MOV RCX,qword ptr [RSP + 0x590]
00d562c3  e8383570ff              CALL 0x00459800
00d562c8  e8532c71ff              CALL 0x00468f20
00d562cd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d562d5  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00d562de  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d562ea  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d562f2  31db                    XOR EBX,EBX
00d562f4  31c9                    XOR ECX,ECX
00d562f6  31ff                    XOR EDI,EDI
00d562f8  4881c450050000          ADD RSP,0x550
00d562ff  5d                      POP RBP
00d56300  c3                      RET
00d5632f  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d56334  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d56339  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d5633e  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d56343  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d56348  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d5634d  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d56352  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d56357  e884ba71ff              CALL 0x00471de0
00d5635c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d56361  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d56366  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d5636b  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d56370  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d56375  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d5637a  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d5637f  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d56384  e957f3ffff              JMP 0x00d556e0
