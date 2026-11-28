// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEval
// function_id: FUNC-0xe13ac0
// entry: 0xe13ac0  body_end(excl): 0xe14ff8
// instructions: 937

00e13ac0  4c8da42480fbffff        LEA R12,[RSP + -0x480]
00e13ac8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e13acc  0f86fe140000            JBE 0x00e14fd0
00e13ad2  55                      PUSH RBP
00e13ad3  4889e5                  MOV RBP,RSP
00e13ad6  4881ecf8040000          SUB RSP,0x4f8
00e13add  48899c2450050000        MOV qword ptr [RSP + 0x550],RBX
00e13ae5  48898c2458050000        MOV qword ptr [RSP + 0x558],RCX
00e13aed  4889842448050000        MOV qword ptr [RSP + 0x548],RAX
00e13af5  0f10842408050000        MOVUPS XMM0,xmmword ptr [RSP + 0x508]
00e13afd  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00e13b01  0f10842418050000        MOVUPS XMM0,xmmword ptr [RSP + 0x518]
00e13b09  0f11442410              MOVUPS xmmword ptr [RSP + 0x10],XMM0
00e13b0e  0f10842428050000        MOVUPS XMM0,xmmword ptr [RSP + 0x528]
00e13b16  0f11442420              MOVUPS xmmword ptr [RSP + 0x20],XMM0
00e13b1b  0f10842438050000        MOVUPS XMM0,xmmword ptr [RSP + 0x538]
00e13b23  0f11442430              MOVUPS xmmword ptr [RSP + 0x30],XMM0
00e13b28  e8931b0000              CALL 0x00e156c0
00e13b2d  4885ff                  TEST RDI,RDI
00e13b30  0f854f010000            JNZ 0x00e13c85
00e13b36  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e13b3e  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00e13b46  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e13b4b  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00e13b53  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e13b56  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e13b5e  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e13b66  e8d518feff              CALL 0x00df5440
00e13b6b  84c0                    TEST AL,AL
00e13b6d  0f84f8050000            JZ 0x00e1416b
00e13b73  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e13b7c  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00e13b85  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e13b8e  488dbc24e8030000        LEA RDI,[RSP + 0x3e8]
00e13b96  488d7fd0                LEA RDI,[RDI + -0x30]
00e13b9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e13ba0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13ba5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e13baa  e89c0766ff              CALL 0x0047434b
00e13baf  488b6d00                MOV RBP,qword ptr [RBP]
00e13bb3  488d8424e8030000        LEA RAX,[RSP + 0x3e8]
00e13bbb  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e13bc3  e8386a64ff              CALL 0x0045a600
00e13bc8  898424ac010000          MOV dword ptr [RSP + 0x1ac],EAX
00e13bcf  488d058a861700          LEA RAX,[0xf8c260]
00e13bd6  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e13bde  488d0d6e692d00          LEA RCX,[0x10ea553]
00e13be5  bf04000000              MOV EDI,0x4
00e13bea  e8714260ff              CALL 0x00417e60
00e13bef  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e13bf7  833de259480100          CMP dword ptr [0x022995e0],0x0
00e13bfe  6690                    NOP
00e13c00  740b                    JZ 0x00e13c0d
00e13c02  488b10                  MOV RDX,qword ptr [RAX]
00e13c05  e8960066ff              CALL 0x00473ca0
00e13c0a  498913                  MOV qword ptr [R11],RDX
00e13c0d  488d153f692d00          LEA RDX,[0x10ea553]
00e13c14  488910                  MOV qword ptr [RAX],RDX
00e13c17  488d0542861700          LEA RAX,[0xf8c260]
00e13c1e  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e13c26  488d0d95b22d00          LEA RCX,[0x10eeec2]
00e13c2d  bf05000000              MOV EDI,0x5
00e13c32  e8294260ff              CALL 0x00417e60
00e13c37  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e13c3f  833d9a59480100          CMP dword ptr [0x022995e0],0x0
00e13c46  740b                    JZ 0x00e13c53
00e13c48  488b10                  MOV RDX,qword ptr [RAX]
00e13c4b  e8500066ff              CALL 0x00473ca0
00e13c50  498913                  MOV qword ptr [R11],RDX
00e13c53  488d15b8e82d00          LEA RDX,[0x10f2512]
00e13c5a  488910                  MOV qword ptr [RAX],RDX
00e13c5d  488b942418050000        MOV RDX,qword ptr [RSP + 0x518]
00e13c65  4c8b8c2420050000        MOV R9,qword ptr [RSP + 0x520]
00e13c6d  4c898c24f0000000        MOV qword ptr [RSP + 0xf0],R9
00e13c75  31c0                    XOR EAX,EAX
00e13c77  31c9                    XOR ECX,ECX
00e13c79  488d5c2458              LEA RBX,[RSP + 0x58]
00e13c7e  31f6                    XOR ESI,ESI
00e13c80  e9fb010000              JMP 0x00e13e80
00e13c85  4c898424b8000000        MOV qword ptr [RSP + 0xb8],R8
00e13c8d  4889bc24d0000000        MOV qword ptr [RSP + 0xd0],RDI
00e13c95  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00e13c9d  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e13ca5  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e13cad  e80e38f0ff              CALL 0x00d174c0
00e13cb2  84c0                    TEST AL,AL
00e13cb4  0f854d010000            JNZ 0x00e13e07
00e13cba  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e13cc2  bb0a000000              MOV EBX,0xa
00e13cc7  e8949467ff              CALL 0x0048d160
00e13ccc  e84fc05fff              CALL 0x0040fd20
00e13cd1  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e13cd9  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13ce0  488d1d11c32d00          LEA RBX,[0x10efff8]
00e13ce7  488d3dd2671200          LEA RDI,[0xf3a4c0]
00e13cee  4889c6                  MOV RSI,RAX
00e13cf1  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e13cf9  b906000000              MOV ECX,0x6
00e13cfe  6690                    NOP
00e13d00  ffd2                    CALL RDX
00e13d02  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e13d0a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13d11  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e13d19  488d1dc92c2e00          LEA RBX,[0x10f69e9]
00e13d20  488d3d19691200          LEA RDI,[0xf3a640]
00e13d27  488d351ad4cd00          LEA RSI,[0x1af1148]
00e13d2e  b909000000              MOV ECX,0x9
00e13d33  ffd2                    CALL RDX
00e13d35  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e13d3d  0f1f00                  NOP dword ptr [RAX]
00e13d40  e89b520000              CALL 0x00e18fe0
00e13d45  4889d9                  MOV RCX,RBX
00e13d48  4889c3                  MOV RBX,RAX
00e13d4b  31c0                    XOR EAX,EAX
00e13d4d  e8ae5a64ff              CALL 0x00459800
00e13d52  e8c9bf5fff              CALL 0x0040fd20
00e13d57  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e13d5f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e13d66  488d1dda2b2e00          LEA RBX,[0x10f6947]
00e13d6d  488d3d4c671200          LEA RDI,[0xf3a4c0]
00e13d74  4889c6                  MOV RSI,RAX
00e13d77  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e13d7f  b909000000              MOV ECX,0x9
00e13d84  ffd2                    CALL RDX
00e13d86  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e13d8e  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e13d96  e8c57bf0ff              CALL 0x00d1b960
00e13d9b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e13da3  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e13dab  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e13db3  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e13dbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e13dc0  e8bb550000              CALL 0x00e19380
00e13dc5  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e13dce  e84dbf5fff              CALL 0x0040fd20
00e13dd3  488d0de6661200          LEA RCX,[0xf3a4c0]
00e13dda  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e13de2  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e13dea  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e13df2  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e13dfa  b901000000              MOV ECX,0x1
00e13dff  4889cf                  MOV RDI,RCX
00e13e02  e8390bccff              CALL 0x00ad4940
00e13e07  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e13e0f  e8cc510000              CALL 0x00e18fe0
00e13e14  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00e13e1c  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e13e24  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e13e2c  4881c4f8040000          ADD RSP,0x4f8
00e13e33  5d                      POP RBP
00e13e34  c3                      RET
00e13e35  488db42478030000        LEA RSI,[RSP + 0x378]
00e13e3d  0f1f00                  NOP dword ptr [RAX]
00e13e40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13e45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e13e4a  e88f0866ff              CALL 0x004746de
00e13e4f  488b6d00                MOV RBP,qword ptr [RBP]
00e13e53  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e13e5b  4883c270                ADD RDX,0x70
00e13e5f  4c8b9424e8000000        MOV R10,qword ptr [RSP + 0xe8]
00e13e67  49ffc2                  INC R10
00e13e6a  4c8b8c24f0000000        MOV R9,qword ptr [RSP + 0xf0]
00e13e72  4889de                  MOV RSI,RBX
00e13e75  4889c3                  MOV RBX,RAX
00e13e78  4c89d0                  MOV RAX,R10
00e13e7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e13e80  4c39c8                  CMP RAX,R9
00e13e83  0f8d81010000            JGE 0x00e1400a
00e13e89  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e13e91  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e13e99  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e13ea1  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e13ea9  488dbc2408030000        LEA RDI,[RSP + 0x308]
00e13eb1  4889f0                  MOV RAX,RSI
00e13eb4  4889d6                  MOV RSI,RDX
00e13eb7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e13ec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13ec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e13eca  e80f0866ff              CALL 0x004746de
00e13ecf  488b6d00                MOV RBP,qword ptr [RBP]
00e13ed3  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e13edb  488d7ff0                LEA RDI,[RDI + -0x10]
00e13edf  90                      NOP
00e13ee0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e13ee5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e13eea  e8970466ff              CALL 0x00474386
00e13eef  488b6d00                MOV RBP,qword ptr [RBP]
00e13ef3  4c8d4001                LEA R8,[RAX + 0x1]
00e13ef7  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e13eff  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e13f07  488bbc2410030000        MOV RDI,qword ptr [RSP + 0x310]
00e13f0f  488d054a831700          LEA RAX,[0xf8c260]
00e13f16  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e13f1e  6690                    NOP
00e13f20  e89b3760ff              CALL 0x004176c0
00e13f25  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e13f29  4c8b00                  MOV R8,qword ptr [RAX]
00e13f2c  4c89842478030000        MOV qword ptr [RSP + 0x378],R8
00e13f34  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e13f3c  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e13f44  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e13f4c  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e13f54  4c89842490030000        MOV qword ptr [RSP + 0x390],R8
00e13f5c  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e13f64  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e13f6c  4839d9                  CMP RCX,RBX
00e13f6f  720a                    JC 0x00e13f7b
00e13f71  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e13f79  eb19                    JMP 0x00e13f94
00e13f7b  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e13f83  bf01000000              MOV EDI,0x1
00e13f88  488d3591412500          LEA RSI,[0x1068120]
00e13f8f  e84c1764ff              CALL 0x004556e0
00e13f94  486bd370                IMUL RDX,RBX,0x70
00e13f98  488d3c02                LEA RDI,[RDX + RAX*0x1]
00e13f9c  488d7f90                LEA RDI,[RDI + -0x70]
00e13fa0  833d3956480100          CMP dword ptr [0x022995e0],0x0
00e13fa7  0f8488feffff            JZ 0x00e13e35
00e13fad  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e13fb5  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e13fbd  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e13fc5  4889bc2448010000        MOV qword ptr [RSP + 0x148],RDI
00e13fcd  488d054c412500          LEA RAX,[0x1068120]
00e13fd4  4889fb                  MOV RBX,RDI
00e13fd7  488d8c2478030000        LEA RCX,[RSP + 0x378]
00e13fdf  90                      NOP
00e13fe0  e83b4b60ff              CALL 0x00418b20
00e13fe5  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e13fed  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e13ff5  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e13ffd  488bbc2448010000        MOV RDI,qword ptr [RSP + 0x148]
00e14005  e92bfeffff              JMP 0x00e13e35
00e1400a  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e14012  4889df                  MOV RDI,RBX
00e14015  4989c8                  MOV R8,RCX
00e14018  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e14020  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14028  e8b3bf0000              CALL 0x00e1ffe0
00e1402d  4885f6                  TEST RSI,RSI
00e14030  0f85bf040000            JNZ 0x00e144f5
00e14036  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1403f  90                      NOP
00e14040  4883fb06                CMP RBX,0x6
00e14044  0f85cb000000            JNZ 0x00e14115
00e1404a  813872656a65            CMP dword ptr [RAX],0x656a6572
00e14050  0f85bf000000            JNZ 0x00e14115
00e14056  668178046374            CMP word ptr [RAX + 0x4],0x7463
00e1405c  0f1f4000                NOP dword ptr [RAX]
00e14060  0f85af000000            JNZ 0x00e14115
00e14066  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00e1406f  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00e14078  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e14081  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e1408a  440f11bc2498020000      MOVUPS xmmword ptr [RSP + 0x298],XMM15
00e14093  488d0dec683200          LEA RCX,[0x113a986]
00e1409a  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e140a2  48c78424680200008d000000  MOV qword ptr [RSP + 0x268],0x8d
00e140ae  488d0d6dfc2d00          LEA RCX,[0x10f3d22]
00e140b5  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e140bd  48c784249002000007000000  MOV qword ptr [RSP + 0x290],0x7
00e140c9  48898c2498020000        MOV qword ptr [RSP + 0x298],RCX
00e140d1  48c78424a002000007000000  MOV qword ptr [RSP + 0x2a0],0x7
00e140dd  488d053cdf2200          LEA RAX,[0x1042020]
00e140e4  488d9c2460020000        LEA RBX,[RSP + 0x260]
00e140ec  e8cfb95fff              CALL 0x0040fac0
00e140f1  4889c3                  MOV RBX,RAX
00e140f4  488d0525df2200          LEA RAX,[0x1042020]
00e140fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e14100  e85bdb70ff              CALL 0x00521c60
00e14105  31ff                    XOR EDI,EDI
00e14107  31f6                    XOR ESI,ESI
00e14109  4531c0                  XOR R8D,R8D
00e1410c  4881c4f8040000          ADD RSP,0x4f8
00e14113  5d                      POP RBP
00e14114  c3                      RET
00e14115  4883fb0a                CMP RBX,0xa
00e14119  7550                    JNZ 0x00e1416b
00e1411b  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00e14125  483910                  CMP qword ptr [RAX],RDX
00e14128  7541                    JNZ 0x00e1416b
00e1412a  66817808656c            CMP word ptr [RAX + 0x8],0x6c65
00e14130  7539                    JNZ 0x00e1416b
00e14132  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e1413a  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e14142  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e1414a  488d3dc3e82f00          LEA RDI,[0x1112a14]
00e14151  be1f000000              MOV ESI,0x1f
00e14156  e8051f0000              CALL 0x00e16060
00e1415b  4889842408050000        MOV qword ptr [RSP + 0x508],RAX
00e14163  48899c2410050000        MOV qword ptr [RSP + 0x510],RBX
00e1416b  4883bc241005000006      CMP qword ptr [RSP + 0x510],0x6
00e14174  7c24                    JL 0x00e1419a
00e14176  488b842408050000        MOV RAX,qword ptr [RSP + 0x508]
00e1417e  488d1d81e32d00          LEA RBX,[0x10f2506]
00e14185  b906000000              MOV ECX,0x6
00e1418a  e8f1355fff              CALL 0x00407780
00e1418f  84c0                    TEST AL,AL
00e14191  7407                    JZ 0x00e1419a
00e14193  ba01000000              MOV EDX,0x1
00e14198  eb27                    JMP 0x00e141c1
00e1419a  488b842408050000        MOV RAX,qword ptr [RSP + 0x508]
00e141a2  488b9c2410050000        MOV RBX,qword ptr [RSP + 0x510]
00e141aa  488d0d5be32d00          LEA RCX,[0x10f250c]
00e141b1  bf06000000              MOV EDI,0x6
00e141b6  e8451070ff              CALL 0x00515200
00e141bb  4885c0                  TEST RAX,RAX
00e141be  0f9dc2                  SETGE DL
00e141c1  84d2                    TEST DL,DL
00e141c3  7508                    JNZ 0x00e141cd
00e141c5  31c9                    XOR ECX,ECX
00e141c7  31db                    XOR EBX,EBX
00e141c9  31c0                    XOR EAX,EAX
00e141cb  eb5c                    JMP 0x00e14229
00e141cd  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00e141d5  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00e141d9  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e141dd  4d8b5b28                MOV R11,qword ptr [R11 + 0x28]
00e141e1  488bbc2408050000        MOV RDI,qword ptr [RSP + 0x508]
00e141e9  488bb42410050000        MOV RSI,qword ptr [RSP + 0x510]
00e141f1  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e141f9  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14201  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e14209  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e1420e  4c8b942480000000        MOV R10,qword ptr [RSP + 0x80]
00e14216  41ffd3                  CALL R11
00e14219  0f1f8000000000          NOP dword ptr [RAX]
00e14220  4885ff                  TEST RDI,RDI
00e14223  0f851f010000            JNZ 0x00e14348
00e14229  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e1422e  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e14236  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e1423b  488d051ea62600          LEA RAX,[0x107e860]
00e14242  e839e15fff              CALL 0x00412380
00e14247  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e1424f  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e14254  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e14259  488d3dc0131000          LEA RDI,[0xf15620]
00e14260  4889c6                  MOV RSI,RAX
00e14263  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e1426b  e8907170ff              CALL 0x0051b400
00e14270  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e14278  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e1427d  743e                    JZ 0x00e142bd
00e1427f  488b11                  MOV RDX,qword ptr [RCX]
00e14282  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e14286  4c8d0533621200          LEA R8,[0xf3a4c0]
00e1428d  4c39c0                  CMP RAX,R8
00e14290  7407                    JZ 0x00e14299
00e14292  b801000000              MOV EAX,0x1
00e14297  eb2d                    JMP 0x00e142c6
00e14299  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e1429d  488d0decd1cd00          LEA RCX,[0x1af1490]
00e142a4  e817465fff              CALL 0x004088c0
00e142a9  83f001                  XOR EAX,0x1
00e142ac  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e142b4  4c8d0505621200          LEA R8,[0xf3a4c0]
00e142bb  eb09                    JMP 0x00e142c6
00e142bd  4c8d05fc611200          LEA R8,[0xf3a4c0]
00e142c4  31c0                    XOR EAX,EAX
00e142c6  84c0                    TEST AL,AL
00e142c8  7475                    JZ 0x00e1433f
00e142ca  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e142cf  0f86f00c0000            JBE 0x00e14fc5
00e142d5  488b11                  MOV RDX,qword ptr [RCX]
00e142d8  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e142dc  0f1f4000                NOP dword ptr [RAX]
00e142e0  4d85c9                  TEST R9,R9
00e142e3  7451                    JZ 0x00e14336
00e142e5  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e142e9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e142ed  4181fab8cd7807          CMP R10D,0x778cdb8
00e142f4  742f                    JZ 0x00e14325
00e142f6  4181fa76de990d          CMP R10D,0xd99de76
00e142fd  7537                    JNZ 0x00e14336
00e142ff  4c8d15da5c1100          LEA R10,[0xf29fe0]
00e14306  4d39d1                  CMP R9,R10
00e14309  752b                    JNZ 0x00e14336
00e1430b  4c8b0a                  MOV R9,qword ptr [RDX]
00e1430e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e14312  48899424f0000000        MOV qword ptr [RSP + 0xf0],RDX
00e1431a  31c0                    XOR EAX,EAX
00e1431c  31c9                    XOR ECX,ECX
00e1431e  31db                    XOR EBX,EBX
00e14320  e9bb0a0000              JMP 0x00e14de0
00e14325  4d39c1                  CMP R9,R8
00e14328  750c                    JNZ 0x00e14336
00e1432a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e1432e  488b12                  MOV RDX,qword ptr [RDX]
00e14331  e9910a0000              JMP 0x00e14dc7
00e14336  31c9                    XOR ECX,ECX
00e14338  31d2                    XOR EDX,EDX
00e1433a  e9880a0000              JMP 0x00e14dc7
00e1433f  31c0                    XOR EAX,EAX
00e14341  31c9                    XOR ECX,ECX
00e14343  e95f030000              JMP 0x00e146a7
00e14348  4c898424b8000000        MOV qword ptr [RSP + 0xb8],R8
00e14350  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00e14358  4889bc24d0000000        MOV qword ptr [RSP + 0xd0],RDI
00e14360  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14368  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14370  e84b31f0ff              CALL 0x00d174c0
00e14375  84c0                    TEST AL,AL
00e14377  0f854a010000            JNZ 0x00e144c7
00e1437d  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e14385  bb0a000000              MOV EBX,0xa
00e1438a  e8d18d67ff              CALL 0x0048d160
00e1438f  e88cb95fff              CALL 0x0040fd20
00e14394  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e1439c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e143a3  488d1d4ebc2d00          LEA RBX,[0x10efff8]
00e143aa  488d3d0f611200          LEA RDI,[0xf3a4c0]
00e143b1  4889c6                  MOV RSI,RAX
00e143b4  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e143bc  b906000000              MOV ECX,0x6
00e143c1  ffd2                    CALL RDX
00e143c3  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e143cb  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e143d2  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e143da  488d1d08262e00          LEA RBX,[0x10f69e9]
00e143e1  488d3d58621200          LEA RDI,[0xf3a640]
00e143e8  488d3559cdcd00          LEA RSI,[0x1af1148]
00e143ef  b909000000              MOV ECX,0x9
00e143f4  ffd2                    CALL RDX
00e143f6  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e143fe  6690                    NOP
00e14400  e8db4b0000              CALL 0x00e18fe0
00e14405  4889d9                  MOV RCX,RBX
00e14408  4889c3                  MOV RBX,RAX
00e1440b  31c0                    XOR EAX,EAX
00e1440d  e8ee5364ff              CALL 0x00459800
00e14412  e809b95fff              CALL 0x0040fd20
00e14417  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e1441f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14426  488d1d1a252e00          LEA RBX,[0x10f6947]
00e1442d  488d3d8c601200          LEA RDI,[0xf3a4c0]
00e14434  4889c6                  MOV RSI,RAX
00e14437  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e1443f  b909000000              MOV ECX,0x9
00e14444  ffd2                    CALL RDX
00e14446  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e1444e  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14456  e80575f0ff              CALL 0x00d1b960
00e1445b  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e14463  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e1446b  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14473  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e1447b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e14480  e8fb4e0000              CALL 0x00e19380
00e14485  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e1448e  e88db85fff              CALL 0x0040fd20
00e14493  488d0d26601200          LEA RCX,[0xf3a4c0]
00e1449a  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e144a2  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e144aa  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e144b2  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e144ba  b901000000              MOV ECX,0x1
00e144bf  4889cf                  MOV RDI,RCX
00e144c2  e87904ccff              CALL 0x00ad4940
00e144c7  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e144cf  e80c4b0000              CALL 0x00e18fe0
00e144d4  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00e144dc  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e144e4  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e144ec  4881c4f8040000          ADD RSP,0x4f8
00e144f3  5d                      POP RBP
00e144f4  c3                      RET
00e144f5  4c898c24b0000000        MOV qword ptr [RSP + 0xb0],R9
00e144fd  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00e14505  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e1450d  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14515  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e1451d  0f1f00                  NOP dword ptr [RAX]
00e14520  e89b2ff0ff              CALL 0x00d174c0
00e14525  84c0                    TEST AL,AL
00e14527  0f854c010000            JNZ 0x00e14679
00e1452d  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e14535  bb0a000000              MOV EBX,0xa
00e1453a  e8218c67ff              CALL 0x0048d160
00e1453f  90                      NOP
00e14540  e8dbb75fff              CALL 0x0040fd20
00e14545  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e1454d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14554  488d1d9dba2d00          LEA RBX,[0x10efff8]
00e1455b  488d3d5e5f1200          LEA RDI,[0xf3a4c0]
00e14562  4889c6                  MOV RSI,RAX
00e14565  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e1456d  b906000000              MOV ECX,0x6
00e14572  ffd2                    CALL RDX
00e14574  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e1457c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14583  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e1458b  488d1d57242e00          LEA RBX,[0x10f69e9]
00e14592  488d3da7601200          LEA RDI,[0xf3a640]
00e14599  488d35a8cbcd00          LEA RSI,[0x1af1148]
00e145a0  b909000000              MOV ECX,0x9
00e145a5  ffd2                    CALL RDX
00e145a7  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e145af  e82c4a0000              CALL 0x00e18fe0
00e145b4  4889d9                  MOV RCX,RBX
00e145b7  4889c3                  MOV RBX,RAX
00e145ba  31c0                    XOR EAX,EAX
00e145bc  0f1f4000                NOP dword ptr [RAX]
00e145c0  e83b5264ff              CALL 0x00459800
00e145c5  e856b75fff              CALL 0x0040fd20
00e145ca  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e145d2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e145d9  488d1d67232e00          LEA RBX,[0x10f6947]
00e145e0  488d3dd95e1200          LEA RDI,[0xf3a4c0]
00e145e7  4889c6                  MOV RSI,RAX
00e145ea  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e145f2  b909000000              MOV ECX,0x9
00e145f7  ffd2                    CALL RDX
00e145f9  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14601  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14609  e85273f0ff              CALL 0x00d1b960
00e1460e  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e14616  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e1461e  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14626  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e1462e  e84d4d0000              CALL 0x00e19380
00e14633  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e1463c  0f1f4000                NOP dword ptr [RAX]
00e14640  e8dbb65fff              CALL 0x0040fd20
00e14645  488d0d745e1200          LEA RCX,[0xf3a4c0]
00e1464c  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e14654  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e1465c  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e14664  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e1466c  b901000000              MOV ECX,0x1
00e14671  4889cf                  MOV RDI,RCX
00e14674  e8c702ccff              CALL 0x00ad4940
00e14679  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e14681  e85a490000              CALL 0x00e18fe0
00e14686  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e1468e  488bb42430010000        MOV RSI,qword ptr [RSP + 0x130]
00e14696  4c8b8424b0000000        MOV R8,qword ptr [RSP + 0xb0]
00e1469e  4881c4f8040000          ADD RSP,0x4f8
00e146a5  5d                      POP RBP
00e146a6  c3                      RET
00e146a7  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e146af  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e146b7  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e146bf  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e146c7  e8f42df0ff              CALL 0x00d174c0
00e146cc  84c0                    TEST AL,AL
00e146ce  0f85c6000000            JNZ 0x00e1479a
00e146d4  31c0                    XOR EAX,EAX
00e146d6  bb0a000000              MOV EBX,0xa
00e146db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e146e0  e87b8a67ff              CALL 0x0048d160
00e146e5  e836b65fff              CALL 0x0040fd20
00e146ea  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e146f2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e146f9  488d1df8b82d00          LEA RBX,[0x10efff8]
00e14700  488d3db95d1200          LEA RDI,[0xf3a4c0]
00e14707  4889c6                  MOV RSI,RAX
00e1470a  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14712  b906000000              MOV ECX,0x6
00e14717  ffd2                    CALL RDX
00e14719  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e14721  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e14729  e8f2b55fff              CALL 0x0040fd20
00e1472e  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e14736  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e1473d  488d1d8da72d00          LEA RBX,[0x10eeed1]
00e14744  488d3d755d1200          LEA RDI,[0xf3a4c0]
00e1474b  4889c6                  MOV RSI,RAX
00e1474e  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14756  b905000000              MOV ECX,0x5
00e1475b  ffd2                    CALL RDX
00e1475d  488bbc2408050000        MOV RDI,qword ptr [RSP + 0x508]
00e14765  488bb42410050000        MOV RSI,qword ptr [RSP + 0x510]
00e1476d  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e14775  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e1477d  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14785  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00e1478d  4c8b8c2498000000        MOV R9,qword ptr [RSP + 0x98]
00e14795  e8e60c0100              CALL 0x00e25480
00e1479a  488b942440050000        MOV RDX,qword ptr [RSP + 0x540]
00e147a2  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e147a5  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e147ad  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e147b5  e8860cfeff              CALL 0x00df5440
00e147ba  84c0                    TEST AL,AL
00e147bc  7440                    JZ 0x00e147fe
00e147be  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e147c6  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e147ce  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e147d6  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e147de  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00e147e3  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e147e8  e893ee0000              CALL 0x00e23680
00e147ed  4d85c0                  TEST R8,R8
00e147f0  0f8523040000            JNZ 0x00e14c19
00e147f6  84c0                    TEST AL,AL
00e147f8  0f8526020000            JNZ 0x00e14a24
00e147fe  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14806  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e1480e  e8ad2cf0ff              CALL 0x00d174c0
00e14813  84c0                    TEST AL,AL
00e14815  0f85c0000000            JNZ 0x00e148db
00e1481b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e14823  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e1482b  e8f0b45fff              CALL 0x0040fd20
00e14830  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e14838  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e1483f  488d1d01212e00          LEA RBX,[0x10f6947]
00e14846  488d3d735c1200          LEA RDI,[0xf3a4c0]
00e1484d  4889c6                  MOV RSI,RAX
00e14850  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14858  b909000000              MOV ECX,0x9
00e1485d  ffd2                    CALL RDX
00e1485f  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14867  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e1486f  e8ec70f0ff              CALL 0x00d1b960
00e14874  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e1487c  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e14884  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e1488c  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e14894  e8e74a0000              CALL 0x00e19380
00e14899  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e148a2  e879b45fff              CALL 0x0040fd20
00e148a7  488d0d125c1200          LEA RCX,[0xf3a4c0]
00e148ae  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e148b6  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e148be  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e148c6  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e148ce  bf01000000              MOV EDI,0x1
00e148d3  4889f9                  MOV RCX,RDI
00e148d6  e86500ccff              CALL 0x00ad4940
00e148db  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e148e3  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e148eb  e87070f0ff              CALL 0x00d1b960
00e148f0  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e148f8  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e14901  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e1490a  488d0daf5b1200          LEA RCX,[0xf3a4c0]
00e14911  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e14919  488d1530f5cd00          LEA RDX,[0x1af3e50]
00e14920  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e14928  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e14930  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e14938  e8e3b35fff              CALL 0x0040fd20
00e1493d  488d0d7c5b1200          LEA RCX,[0xf3a4c0]
00e14944  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e1494c  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e14954  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e1495c  488d9c2480010000        LEA RBX,[RSP + 0x180]
00e14964  b902000000              MOV ECX,0x2
00e14969  4889cf                  MOV RDI,RCX
00e1496c  e8cfffcbff              CALL 0x00ad4940
00e14971  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00e1497a  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e14983  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e1498c  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e14995  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e1499e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e149a6  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e149ae  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e149b6  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e149be  488d0d5df32d00          LEA RCX,[0x10f3d22]
00e149c5  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e149cd  48c784240002000007000000  MOV qword ptr [RSP + 0x200],0x7
00e149d9  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e149e1  48c784241002000007000000  MOV qword ptr [RSP + 0x210],0x7
00e149ed  488d052cd62200          LEA RAX,[0x1042020]
00e149f4  488d9c24d0010000        LEA RBX,[RSP + 0x1d0]
00e149fc  0f1f4000                NOP dword ptr [RAX]
00e14a00  e8bbb05fff              CALL 0x0040fac0
00e14a05  4889c3                  MOV RBX,RAX
00e14a08  488d0511d62200          LEA RAX,[0x1042020]
00e14a0f  e84cd270ff              CALL 0x00521c60
00e14a14  31ff                    XOR EDI,EDI
00e14a16  31f6                    XOR ESI,ESI
00e14a18  4531c0                  XOR R8D,R8D
00e14a1b  4881c4f8040000          ADD RSP,0x4f8
00e14a22  5d                      POP RBP
00e14a23  c3                      RET
00e14a24  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e14a2d  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00e14a36  440f11bc2430020000      MOVUPS xmmword ptr [RSP + 0x230],XMM15
00e14a3f  440f11bc2440020000      MOVUPS xmmword ptr [RSP + 0x240],XMM15
00e14a48  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00e14a51  488d152e5f3200          LEA RDX,[0x113a986]
00e14a58  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00e14a60  48c78424200200008d000000  MOV qword ptr [RSP + 0x220],0x8d
00e14a6c  488d15aff22d00          LEA RDX,[0x10f3d22]
00e14a73  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e14a7b  48c784244802000007000000  MOV qword ptr [RSP + 0x248],0x7
00e14a87  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00e14a8f  48c784245802000007000000  MOV qword ptr [RSP + 0x258],0x7
00e14a9b  488b942450050000        MOV RDX,qword ptr [RSP + 0x550]
00e14aa3  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e14aaa  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14ab2  488d1d8e1e2e00          LEA RBX,[0x10f6947]
00e14ab9  b909000000              MOV ECX,0x9
00e14abe  488d3dfb591200          LEA RDI,[0xf3a4c0]
00e14ac5  488d3514f5cd00          LEA RSI,[0x1af3fe0]
00e14acc  41ffd0                  CALL R8
00e14acf  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14ad7  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14adf  90                      NOP
00e14ae0  e87b6ef0ff              CALL 0x00d1b960
00e14ae5  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e14aed  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e14af5  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14afd  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e14b05  e876480000              CALL 0x00e19380
00e14b0a  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e14b13  e808b25fff              CALL 0x0040fd20
00e14b18  488d15a1591200          LEA RDX,[0xf3a4c0]
00e14b1f  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e14b27  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e14b2f  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e14b37  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e14b3f  b901000000              MOV ECX,0x1
00e14b44  4889cf                  MOV RDI,RCX
00e14b47  e8f4fdcbff              CALL 0x00ad4940
00e14b4c  488d05cdd42200          LEA RAX,[0x1042020]
00e14b53  488d9c2418020000        LEA RBX,[RSP + 0x218]
00e14b5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e14b60  e85baf5fff              CALL 0x0040fac0
00e14b65  4889c3                  MOV RBX,RAX
00e14b68  488d05b1d42200          LEA RAX,[0x1042020]
00e14b6f  e8ecd070ff              CALL 0x00521c60
00e14b74  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e14b7c  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e14b81  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e14b86  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14b8e  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14b96  e8c56df0ff              CALL 0x00d1b960
00e14b9b  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e14ba4  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e14bad  488d150c591200          LEA RDX,[0xf3a4c0]
00e14bb4  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00e14bbc  4c8d058df2cd00          LEA R8,[0x1af3e50]
00e14bc3  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e14bcb  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00e14bd3  488d1506f4cd00          LEA RDX,[0x1af3fe0]
00e14bda  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00e14be2  488d9c2480010000        LEA RBX,[RSP + 0x180]
00e14bea  b902000000              MOV ECX,0x2
00e14bef  4889cf                  MOV RDI,RCX
00e14bf2  e849fdcbff              CALL 0x00ad4940
00e14bf7  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e14bff  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e14c04  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e14c09  31ff                    XOR EDI,EDI
00e14c0b  31f6                    XOR ESI,ESI
00e14c0d  4531c0                  XOR R8D,R8D
00e14c10  4881c4f8040000          ADD RSP,0x4f8
00e14c17  5d                      POP RBP
00e14c18  c3                      RET
00e14c19  4c898424c0000000        MOV qword ptr [RSP + 0xc0],R8
00e14c21  4c899424a8000000        MOV qword ptr [RSP + 0xa8],R10
00e14c29  4c898c2428010000        MOV qword ptr [RSP + 0x128],R9
00e14c31  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14c39  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14c41  e87a28f0ff              CALL 0x00d174c0
00e14c46  84c0                    TEST AL,AL
00e14c48  0f854b010000            JNZ 0x00e14d99
00e14c4e  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e14c56  bb0a000000              MOV EBX,0xa
00e14c5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e14c60  e8fb8467ff              CALL 0x0048d160
00e14c65  e8b6b05fff              CALL 0x0040fd20
00e14c6a  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e14c72  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14c79  488d1d78b32d00          LEA RBX,[0x10efff8]
00e14c80  488d3d39581200          LEA RDI,[0xf3a4c0]
00e14c87  4889c6                  MOV RSI,RAX
00e14c8a  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14c92  b906000000              MOV ECX,0x6
00e14c97  ffd2                    CALL RDX
00e14c99  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e14ca1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14ca8  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14cb0  488d1d321d2e00          LEA RBX,[0x10f69e9]
00e14cb7  488d3d82591200          LEA RDI,[0xf3a640]
00e14cbe  488d3583c4cd00          LEA RSI,[0x1af1148]
00e14cc5  b909000000              MOV ECX,0x9
00e14cca  ffd2                    CALL RDX
00e14ccc  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e14cd4  e807430000              CALL 0x00e18fe0
00e14cd9  4889d9                  MOV RCX,RBX
00e14cdc  4889c3                  MOV RBX,RAX
00e14cdf  31c0                    XOR EAX,EAX
00e14ce1  e81a4b64ff              CALL 0x00459800
00e14ce6  e835b05fff              CALL 0x0040fd20
00e14ceb  488b8c2450050000        MOV RCX,qword ptr [RSP + 0x550]
00e14cf3  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e14cfa  488d1d461c2e00          LEA RBX,[0x10f6947]
00e14d01  488d3db8571200          LEA RDI,[0xf3a4c0]
00e14d08  4889c6                  MOV RSI,RAX
00e14d0b  488b842458050000        MOV RAX,qword ptr [RSP + 0x558]
00e14d13  b909000000              MOV ECX,0x9
00e14d18  ffd2                    CALL RDX
00e14d1a  488b842450050000        MOV RAX,qword ptr [RSP + 0x550]
00e14d22  488b9c2458050000        MOV RBX,qword ptr [RSP + 0x558]
00e14d2a  e8316cf0ff              CALL 0x00d1b960
00e14d2f  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e14d37  488b9c2450050000        MOV RBX,qword ptr [RSP + 0x550]
00e14d3f  488b8c2458050000        MOV RCX,qword ptr [RSP + 0x558]
00e14d47  488b842448050000        MOV RAX,qword ptr [RSP + 0x548]
00e14d4f  e82c460000              CALL 0x00e19380
00e14d54  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00e14d5d  0f1f00                  NOP dword ptr [RAX]
00e14d60  e8bbaf5fff              CALL 0x0040fd20
00e14d65  488d0d54571200          LEA RCX,[0xf3a4c0]
00e14d6c  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e14d74  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e14d7c  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e14d84  488d9c2470010000        LEA RBX,[RSP + 0x170]
00e14d8c  b901000000              MOV ECX,0x1
00e14d91  4889cf                  MOV RDI,RCX
00e14d94  e8a7fbcbff              CALL 0x00ad4940
00e14d99  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e14da1  e83a420000              CALL 0x00e18fe0
00e14da6  488bbc24c0000000        MOV RDI,qword ptr [RSP + 0xc0]
00e14dae  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e14db6  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e14dbe  4881c4f8040000          ADD RSP,0x4f8
00e14dc5  5d                      POP RBP
00e14dc6  c3                      RET
00e14dc7  4889c8                  MOV RAX,RCX
00e14dca  4889d1                  MOV RCX,RDX
00e14dcd  e9d5f8ffff              JMP 0x00e146a7
00e14dd2  4983c110                ADD R9,0x10
00e14dd6  48ffc0                  INC RAX
00e14dd9  0f1f8000000000          NOP dword ptr [RAX]
00e14de0  4839d0                  CMP RAX,RDX
00e14de3  0f8d0c010000            JGE 0x00e14ef5
00e14de9  4d8b11                  MOV R10,qword ptr [R9]
00e14dec  4d85d2                  TEST R10,R10
00e14def  0f84f4000000            JZ 0x00e14ee9
00e14df5  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e14dfd  4c898c2458010000        MOV qword ptr [RSP + 0x158],R9
00e14e05  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e14e09  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e14e0d  4181fbb8cd7807          CMP R11D,0x778cdb8
00e14e14  7552                    JNZ 0x00e14e68
00e14e16  4d39c2                  CMP R10,R8
00e14e19  7541                    JNZ 0x00e14e5c
00e14e1b  498b3c24                MOV RDI,qword ptr [R12]
00e14e1f  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e14e24  31c0                    XOR EAX,EAX
00e14e26  e8554664ff              CALL 0x00459480
00e14e2b  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e14e33  4c8d0586561200          LEA R8,[0xf3a4c0]
00e14e3a  4c8b8c2458010000        MOV R9,qword ptr [RSP + 0x158]
00e14e42  4c8d1db7791700          LEA R11,[0xf8c800]
00e14e49  4889d9                  MOV RCX,RBX
00e14e4c  4889c3                  MOV RBX,RAX
00e14e4f  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e14e57  e976ffffff              JMP 0x00e14dd2
00e14e5c  4c8d1d9d791700          LEA R11,[0xf8c800]
00e14e63  e96affffff              JMP 0x00e14dd2
00e14e68  4181fba495a138          CMP R11D,0x38a195a4
00e14e6f  756c                    JNZ 0x00e14edd
00e14e71  4c8d1d88791700          LEA R11,[0xf8c800]
00e14e78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e14e80  4d39da                  CMP R10,R11
00e14e83  0f8549ffffff            JNZ 0x00e14dd2
00e14e89  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e14e91  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e14e99  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e14ea1  488d7fe0                LEA RDI,[RDI + -0x20]
00e14ea5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e14eaa  488d6c24f0              LEA RBP,[RSP + -0x10]
00e14eaf  e8d7f465ff              CALL 0x0047438b
00e14eb4  488b6d00                MOV RBP,qword ptr [RBP]
00e14eb8  4c89d8                  MOV RAX,R11
00e14ebb  4c89e3                  MOV RBX,R12
00e14ebe  488d8c24a8020000        LEA RCX,[RSP + 0x2a8]
00e14ec6  e8f5f25fff              CALL 0x004141c0
00e14ecb  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e14ed3  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e14edb  eb4d                    JMP 0x00e14f2a
00e14edd  4c8d1d1c791700          LEA R11,[0xf8c800]
00e14ee4  e9e9feffff              JMP 0x00e14dd2
00e14ee9  4c8d1d10791700          LEA R11,[0xf8c800]
00e14ef0  e9ddfeffff              JMP 0x00e14dd2
00e14ef5  4889da                  MOV RDX,RBX
00e14ef8  e9cafeffff              JMP 0x00e14dc7
00e14efd  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e14f05  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e14f0d  488d8424a8020000        LEA RAX,[RSP + 0x2a8]
00e14f15  e846f55fff              CALL 0x00414460
00e14f1a  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e14f22  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e14f2a  4883bc24a802000000      CMP qword ptr [RSP + 0x2a8],0x0
00e14f33  745d                    JZ 0x00e14f92
00e14f35  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e14f3d  4c8b02                  MOV R8,qword ptr [RDX]
00e14f40  4d85c0                  TEST R8,R8
00e14f43  7442                    JZ 0x00e14f87
00e14f45  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e14f4d  7526                    JNZ 0x00e14f75
00e14f4f  4c8d0d6a551200          LEA R9,[0xf3a4c0]
00e14f56  4d39c8                  CMP R8,R9
00e14f59  7521                    JNZ 0x00e14f7c
00e14f5b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e14f5f  488b3a                  MOV RDI,qword ptr [RDX]
00e14f62  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e14f66  4889cb                  MOV RBX,RCX
00e14f69  4889c1                  MOV RCX,RAX
00e14f6c  31c0                    XOR EAX,EAX
00e14f6e  e80d4564ff              CALL 0x00459480
00e14f73  eb88                    JMP 0x00e14efd
00e14f75  4c8d0d44551200          LEA R9,[0xf3a4c0]
00e14f7c  4889c3                  MOV RBX,RAX
00e14f7f  4889c8                  MOV RAX,RCX
00e14f82  e976ffffff              JMP 0x00e14efd
00e14f87  4889c3                  MOV RBX,RAX
00e14f8a  4889c8                  MOV RAX,RCX
00e14f8d  e96bffffff              JMP 0x00e14efd
00e14f92  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e14f9a  4c8d051f551200          LEA R8,[0xf3a4c0]
00e14fa1  4c8b8c2458010000        MOV R9,qword ptr [RSP + 0x158]
00e14fa9  4c8d1d50781700          LEA R11,[0xf8c800]
00e14fb0  4889cb                  MOV RBX,RCX
00e14fb3  4889c1                  MOV RCX,RAX
00e14fb6  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e14fbe  6690                    NOP
00e14fc0  e90dfeffff              JMP 0x00e14dd2
00e14fc5  31c0                    XOR EAX,EAX
00e14fc7  4889c1                  MOV RCX,RAX
00e14fca  e891f065ff              CALL 0x00474060
00e14fd0  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e14fd5  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e14fda  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e14fdf  90                      NOP
00e14fe0  e8fbcd65ff              CALL 0x00471de0
00e14fe5  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e14fea  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e14fef  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e14ff4  e9c7eaffff              JMP 0x00e13ac0
