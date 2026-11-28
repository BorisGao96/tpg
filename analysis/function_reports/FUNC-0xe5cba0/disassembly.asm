// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByModelDispatch
// function_id: FUNC-0xe5cba0
// entry: 0xe5cba0  body_end(excl): 0xe5d245
// instructions: 318

00e5cba0  4c8da42458f7ffff        LEA R12,[RSP + -0x8a8]
00e5cba8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5cbac  0f865a060000            JBE 0x00e5d20c
00e5cbb2  55                      PUSH RBP
00e5cbb3  4889e5                  MOV RBP,RSP
00e5cbb6  4881ec20090000          SUB RSP,0x920
00e5cbbd  48898424e00b0000        MOV qword ptr [RSP + 0xbe0],RAX
00e5cbc5  48898c24f00b0000        MOV qword ptr [RSP + 0xbf0],RCX
00e5cbcd  48899c24e80b0000        MOV qword ptr [RSP + 0xbe8],RBX
00e5cbd5  440f11bc24880a0000      MOVUPS xmmword ptr [RSP + 0xa88],XMM15
00e5cbde  488dbc24900a0000        LEA RDI,[RSP + 0xa90]
00e5cbe6  488d7fd0                LEA RDI,[RDI + -0x30]
00e5cbea  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cbef  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cbf4  e83b7761ff              CALL 0x00474334
00e5cbf9  488b6d00                MOV RBP,qword ptr [RBP]
00e5cbfd  488dbc2420070000        LEA RDI,[RSP + 0x720]
00e5cc05  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cc0a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cc0f  e8e47661ff              CALL 0x004742f8
00e5cc14  488b6d00                MOV RBP,qword ptr [RBP]
00e5cc18  e843a5ebff              CALL 0x00d17160
00e5cc1d  488dbc2420070000        LEA RDI,[RSP + 0x720]
00e5cc25  4889e6                  MOV RSI,RSP
00e5cc28  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cc2d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cc32  e8497961ff              CALL 0x00474580
00e5cc37  488b6d00                MOV RBP,qword ptr [RBP]
00e5cc3b  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e5cc43  488db42420070000        LEA RSI,[RSP + 0x720]
00e5cc4b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cc50  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cc55  e8267961ff              CALL 0x00474580
00e5cc5a  488b6d00                MOV RBP,qword ptr [RBP]
00e5cc5e  488bbc2438090000        MOV RDI,qword ptr [RSP + 0x938]
00e5cc66  488b8c2430090000        MOV RCX,qword ptr [RSP + 0x930]
00e5cc6e  4883ff0a                CMP RDI,0xa
00e5cc72  751d                    JNZ 0x00e5cc91
00e5cc74  48ba3336306770742d70    MOV RDX,0x702d747067303633
00e5cc7e  6690                    NOP
00e5cc80  483911                  CMP qword ptr [RCX],RDX
00e5cc83  750c                    JNZ 0x00e5cc91
00e5cc85  66817908726f            CMP word ptr [RCX + 0x8],0x6f72
00e5cc8b  0f8491000000            JZ 0x00e5cd22
00e5cc91  4883ff0c                CMP RDI,0xc
00e5cc95  7518                    JNZ 0x00e5ccaf
00e5cc97  48ba3336306770742d74    MOV RDX,0x742d747067303633
00e5cca1  483911                  CMP qword ptr [RCX],RDX
00e5cca4  7509                    JNZ 0x00e5ccaf
00e5cca6  8179087572626f          CMP dword ptr [RCX + 0x8],0x6f627275
00e5ccad  7473                    JZ 0x00e5cd22
00e5ccaf  4883ff0b                CMP RDI,0xb
00e5ccb3  751e                    JNZ 0x00e5ccd3
00e5ccb5  48ba333630677074322d    MOV RDX,0x2d32747067303633
00e5ccbf  90                      NOP
00e5ccc0  483911                  CMP qword ptr [RCX],RDX
00e5ccc3  750e                    JNZ 0x00e5ccd3
00e5ccc5  668179087072            CMP word ptr [RCX + 0x8],0x7270
00e5cccb  7506                    JNZ 0x00e5ccd3
00e5cccd  80790a6f                CMP byte ptr [RCX + 0xa],0x6f
00e5ccd1  744f                    JZ 0x00e5cd22
00e5ccd3  488b942430090000        MOV RDX,qword ptr [RSP + 0x930]
00e5ccdb  48899424880a0000        MOV qword ptr [RSP + 0xa88],RDX
00e5cce3  488dbc24900a0000        LEA RDI,[RSP + 0xa90]
00e5cceb  488db42438090000        LEA RSI,[RSP + 0x938]
00e5ccf3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5ccfc  0f1f4000                NOP dword ptr [RAX]
00e5cd00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cd05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cd0a  e80b7961ff              CALL 0x0047461a
00e5cd0f  488b6d00                MOV RBP,qword ptr [RBP]
00e5cd13  31c0                    XOR EAX,EAX
00e5cd15  31db                    XOR EBX,EBX
00e5cd17  31c9                    XOR ECX,ECX
00e5cd19  4881c420090000          ADD RSP,0x920
00e5cd20  5d                      POP RBP
00e5cd21  c3                      RET
00e5cd22  4885c0                  TEST RAX,RAX
00e5cd25  7537                    JNZ 0x00e5cd5e
00e5cd27  488b9c24d8050000        MOV RBX,qword ptr [RSP + 0x5d8]
00e5cd2f  488d052af81200          LEA RAX,[0xf8c560]
00e5cd36  e845ad5bff              CALL 0x00417a80
00e5cd3b  84db                    TEST BL,BL
00e5cd3d  7418                    JZ 0x00e5cd57
00e5cd3f  488b10                  MOV RDX,qword ptr [RAX]
00e5cd42  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00e5cd46  4c89842418020000        MOV qword ptr [RSP + 0x218],R8
00e5cd4e  31c0                    XOR EAX,EAX
00e5cd50  31c9                    XOR ECX,ECX
00e5cd52  e917040000              JMP 0x00e5d16e
00e5cd57  31c0                    XOR EAX,EAX
00e5cd59  e928030000              JMP 0x00e5d086
00e5cd5e  31c0                    XOR EAX,EAX
00e5cd60  84c0                    TEST AL,AL
00e5cd62  0f84dc020000            JZ 0x00e5d044
00e5cd68  4883bc243809000006      CMP qword ptr [RSP + 0x938],0x6
00e5cd71  7c24                    JL 0x00e5cd97
00e5cd73  488b842430090000        MOV RAX,qword ptr [RSP + 0x930]
00e5cd7b  488d1d84572900          LEA RBX,[0x10f2506]
00e5cd82  b906000000              MOV ECX,0x6
00e5cd87  e8f4a95aff              CALL 0x00407780
00e5cd8c  84c0                    TEST AL,AL
00e5cd8e  7407                    JZ 0x00e5cd97
00e5cd90  ba01000000              MOV EDX,0x1
00e5cd95  eb29                    JMP 0x00e5cdc0
00e5cd97  488b842430090000        MOV RAX,qword ptr [RSP + 0x930]
00e5cd9f  488b9c2438090000        MOV RBX,qword ptr [RSP + 0x938]
00e5cda7  488d0d5e572900          LEA RCX,[0x10f250c]
00e5cdae  bf06000000              MOV EDI,0x6
00e5cdb3  e848846bff              CALL 0x00515200
00e5cdb8  4885c0                  TEST RAX,RAX
00e5cdbb  0f9dc2                  SETGE DL
00e5cdbe  6690                    NOP
00e5cdc0  84d2                    TEST DL,DL
00e5cdc2  0f84ef010000            JZ 0x00e5cfb7
00e5cdc8  488bbc2430090000        MOV RDI,qword ptr [RSP + 0x930]
00e5cdd0  488bb42438090000        MOV RSI,qword ptr [RSP + 0x938]
00e5cdd8  4c8b842440090000        MOV R8,qword ptr [RSP + 0x940]
00e5cde0  4c8b8c2448090000        MOV R9,qword ptr [RSP + 0x948]
00e5cde8  4c8b942450090000        MOV R10,qword ptr [RSP + 0x950]
00e5cdf0  488b942458090000        MOV RDX,qword ptr [RSP + 0x958]
00e5cdf8  4c8b9c2460090000        MOV R11,qword ptr [RSP + 0x960]
00e5ce00  4c8ba42468090000        MOV R12,qword ptr [RSP + 0x968]
00e5ce08  48891424                MOV qword ptr [RSP],RDX
00e5ce0c  4c895c2408              MOV qword ptr [RSP + 0x8],R11
00e5ce11  4c89642410              MOV qword ptr [RSP + 0x10],R12
00e5ce16  488b8424e00b0000        MOV RAX,qword ptr [RSP + 0xbe0]
00e5ce1e  488b9c24e80b0000        MOV RBX,qword ptr [RSP + 0xbe8]
00e5ce26  488b8c24f00b0000        MOV RCX,qword ptr [RSP + 0xbf0]
00e5ce2e  e82d760000              CALL 0x00e64460
00e5ce33  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e5ce3b  488bbc2430090000        MOV RDI,qword ptr [RSP + 0x930]
00e5ce43  488bb42438090000        MOV RSI,qword ptr [RSP + 0x938]
00e5ce4b  488b9c24e80b0000        MOV RBX,qword ptr [RSP + 0xbe8]
00e5ce53  488b8c24f00b0000        MOV RCX,qword ptr [RSP + 0xbf0]
00e5ce5b  488b8424e00b0000        MOV RAX,qword ptr [RSP + 0xbe0]
00e5ce63  e8f81a0000              CALL 0x00e5e960
00e5ce68  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e5ce70  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5ce79  0f1f8000000000          NOP dword ptr [RAX]
00e5ce80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5ce85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5ce8a  e8ae7461ff              CALL 0x0047433d
00e5ce8f  488b6d00                MOV RBP,qword ptr [RBP]
00e5ce93  488b9424e00b0000        MOV RDX,qword ptr [RSP + 0xbe0]
00e5ce9b  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00e5ce9f  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e5cea3  4d8b5b20                MOV R11,qword ptr [R11 + 0x20]
00e5cea7  488b8c24f00b0000        MOV RCX,qword ptr [RSP + 0xbf0]
00e5ceaf  4889c7                  MOV RDI,RAX
00e5ceb2  4889de                  MOV RSI,RBX
00e5ceb5  4889d0                  MOV RAX,RDX
00e5ceb8  488b9c24e80b0000        MOV RBX,qword ptr [RSP + 0xbe8]
00e5cec0  41ffd3                  CALL R11
00e5cec3  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e5cecb  4889e6                  MOV RSI,RSP
00e5cece  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5ced7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5cee0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cee5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5ceea  e8397761ff              CALL 0x00474628
00e5ceef  488b6d00                MOV RBP,qword ptr [RBP]
00e5cef3  488dbc24a0020000        LEA RDI,[RSP + 0x2a0]
00e5cefb  488db424e0030000        LEA RSI,[RSP + 0x3e0]
00e5cf03  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cf08  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cf0d  e8167761ff              CALL 0x00474628
00e5cf12  488b6d00                MOV RBP,qword ptr [RBP]
00e5cf16  4885c0                  TEST RAX,RAX
00e5cf19  0f85e3000000            JNZ 0x00e5d002
00e5cf1f  488dbc2438020000        LEA RDI,[RSP + 0x238]
00e5cf27  488db42480030000        LEA RSI,[RSP + 0x380]
00e5cf2f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5cf38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e5cf40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cf45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cf4a  e8ab7761ff              CALL 0x004746fa
00e5cf4f  488b6d00                MOV RBP,qword ptr [RBP]
00e5cf53  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e5cf5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5cf60  4839942438020000        CMP qword ptr [RSP + 0x238],RDX
00e5cf68  7c32                    JL 0x00e5cf9c
00e5cf6a  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e5cf72  4d85c0                  TEST R8,R8
00e5cf75  7440                    JZ 0x00e5cfb7
00e5cf77  4d8b08                  MOV R9,qword ptr [R8]
00e5cf7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e5cf80  4c398c2448020000        CMP qword ptr [RSP + 0x248],R9
00e5cf88  7c12                    JL 0x00e5cf9c
00e5cf8a  4d85c0                  TEST R8,R8
00e5cf8d  7428                    JZ 0x00e5cfb7
00e5cf8f  4c01ca                  ADD RDX,R9
00e5cf92  4839942440020000        CMP qword ptr [RSP + 0x240],RDX
00e5cf9a  7d1b                    JGE 0x00e5cfb7
00e5cf9c  488d15b37a2a00          LEA RDX,[0x1104a56]
00e5cfa3  4889942430090000        MOV qword ptr [RSP + 0x930],RDX
00e5cfab  48c784243809000015000000  MOV qword ptr [RSP + 0x938],0x15
00e5cfb7  488b942430090000        MOV RDX,qword ptr [RSP + 0x930]
00e5cfbf  48899424880a0000        MOV qword ptr [RSP + 0xa88],RDX
00e5cfc7  488dbc24900a0000        LEA RDI,[RSP + 0xa90]
00e5cfcf  488db42438090000        LEA RSI,[RSP + 0x938]
00e5cfd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5cfe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5cfe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5cfea  e82b7661ff              CALL 0x0047461a
00e5cfef  488b6d00                MOV RBP,qword ptr [RBP]
00e5cff3  31c0                    XOR EAX,EAX
00e5cff5  31db                    XOR EBX,EBX
00e5cff7  31c9                    XOR ECX,ECX
00e5cff9  4881c420090000          ADD RSP,0x920
00e5d000  5d                      POP RBP
00e5d001  c3                      RET
00e5d002  488b942430090000        MOV RDX,qword ptr [RSP + 0x930]
00e5d00a  48899424880a0000        MOV qword ptr [RSP + 0xa88],RDX
00e5d012  488dbc24900a0000        LEA RDI,[RSP + 0xa90]
00e5d01a  488db42438090000        LEA RSI,[RSP + 0x938]
00e5d022  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5d027  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5d02c  e8e97561ff              CALL 0x0047461a
00e5d031  488b6d00                MOV RBP,qword ptr [RBP]
00e5d035  31c0                    XOR EAX,EAX
00e5d037  31db                    XOR EBX,EBX
00e5d039  31c9                    XOR ECX,ECX
00e5d03b  4881c420090000          ADD RSP,0x920
00e5d042  5d                      POP RBP
00e5d043  c3                      RET
00e5d044  488b942430090000        MOV RDX,qword ptr [RSP + 0x930]
00e5d04c  48899424880a0000        MOV qword ptr [RSP + 0xa88],RDX
00e5d054  488dbc24900a0000        LEA RDI,[RSP + 0xa90]
00e5d05c  488db42438090000        LEA RSI,[RSP + 0x938]
00e5d064  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5d069  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5d06e  e8a77561ff              CALL 0x0047461a
00e5d073  488b6d00                MOV RBP,qword ptr [RBP]
00e5d077  31c0                    XOR EAX,EAX
00e5d079  31db                    XOR EBX,EBX
00e5d07b  31c9                    XOR ECX,ECX
00e5d07d  4881c420090000          ADD RSP,0x920
00e5d084  5d                      POP RBP
00e5d085  c3                      RET
00e5d086  88842407020000          MOV byte ptr [RSP + 0x207],AL
00e5d08d  488b9424f0050000        MOV RDX,qword ptr [RSP + 0x5f0]
00e5d095  4c8b8424f8050000        MOV R8,qword ptr [RSP + 0x5f8]
00e5d09d  4c89842428020000        MOV qword ptr [RSP + 0x228],R8
00e5d0a5  31c9                    XOR ECX,ECX
00e5d0a7  eb27                    JMP 0x00e5d0d0
00e5d0a9  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00e5d0b1  4883c210                ADD RDX,0x10
00e5d0b5  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e5d0bd  48ffc1                  INC RCX
00e5d0c0  0fb6842407020000        MOVZX EAX,byte ptr [RSP + 0x207]
00e5d0c8  4c8b842428020000        MOV R8,qword ptr [RSP + 0x228]
00e5d0d0  4c39c1                  CMP RCX,R8
00e5d0d3  0f8d87fcffff            JGE 0x00e5cd60
00e5d0d9  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e5d0e1  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e5d0e9  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5d0ed  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e5d0f5  488b32                  MOV RSI,qword ptr [RDX]
00e5d0f8  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00e5d100  488b8424e80b0000        MOV RAX,qword ptr [RSP + 0xbe8]
00e5d108  488b9c24f00b0000        MOV RBX,qword ptr [RSP + 0xbf0]
00e5d110  e84bd9ebff              CALL 0x00d1aa60
00e5d115  bb0a000000              MOV EBX,0xa
00e5d11a  e8410063ff              CALL 0x0048d160
00e5d11f  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e5d127  4839cb                  CMP RBX,RCX
00e5d12a  0f8579ffffff            JNZ 0x00e5d0a9
00e5d130  4889c3                  MOV RBX,RAX
00e5d133  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00e5d13b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5d140  e83ba65aff              CALL 0x00407780
00e5d145  e95fffffff              JMP 0x00e5d0a9
00e5d14a  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00e5d152  4883c210                ADD RDX,0x10
00e5d156  4c8b8c2430020000        MOV R9,qword ptr [RSP + 0x230]
00e5d15e  49ffc1                  INC R9
00e5d161  4c8b842418020000        MOV R8,qword ptr [RSP + 0x218]
00e5d169  89c1                    MOV ECX,EAX
00e5d16b  4c89c8                  MOV RAX,R9
00e5d16e  4c39c0                  CMP RAX,R8
00e5d171  0f8d8e000000            JGE 0x00e5d205
00e5d177  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e5d17f  888c2407020000          MOV byte ptr [RSP + 0x207],CL
00e5d186  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e5d18e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5d192  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e5d19a  488b32                  MOV RSI,qword ptr [RDX]
00e5d19d  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00e5d1a5  488b8424e80b0000        MOV RAX,qword ptr [RSP + 0xbe8]
00e5d1ad  488b9c24f00b0000        MOV RBX,qword ptr [RSP + 0xbf0]
00e5d1b5  e8a6dbebff              CALL 0x00d1ad60
00e5d1ba  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e5d1c2  4839cb                  CMP RBX,RCX
00e5d1c5  740d                    JZ 0x00e5d1d4
00e5d1c7  0fb6842407020000        MOVZX EAX,byte ptr [RSP + 0x207]
00e5d1cf  e976ffffff              JMP 0x00e5d14a
00e5d1d4  4889d9                  MOV RCX,RBX
00e5d1d7  4889c3                  MOV RBX,RAX
00e5d1da  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00e5d1e2  e899a55aff              CALL 0x00407780
00e5d1e7  84c0                    TEST AL,AL
00e5d1e9  740a                    JZ 0x00e5d1f5
00e5d1eb  b801000000              MOV EAX,0x1
00e5d1f0  e955ffffff              JMP 0x00e5d14a
00e5d1f5  0fb6842407020000        MOVZX EAX,byte ptr [RSP + 0x207]
00e5d1fd  0f1f00                  NOP dword ptr [RAX]
00e5d200  e945ffffff              JMP 0x00e5d14a
00e5d205  89c8                    MOV EAX,ECX
00e5d207  e97afeffff              JMP 0x00e5d086
00e5d20c  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e5d214  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e5d21c  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e5d224  e8b74b61ff              CALL 0x00471de0
00e5d229  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e5d231  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e5d239  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e5d241  e95af9ffff              JMP 0x00e5cba0
