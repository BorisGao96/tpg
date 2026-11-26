// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForImages
// function_id: FUNC-0xe49ac0
// entry: 0xe49ac0  body_end(excl): 0xe4aaee
// instructions: 689

00e49ac0  4c8da424c0fbffff        LEA R12,[RSP + -0x440]
00e49ac8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e49acc  0f86d70f0000            JBE 0x00e4aaa9
00e49ad2  55                      PUSH RBP
00e49ad3  4889e5                  MOV RBP,RSP
00e49ad6  4881ecb8040000          SUB RSP,0x4b8
00e49add  48898424c8040000        MOV qword ptr [RSP + 0x4c8],RAX
00e49ae5  4c898424f0040000        MOV qword ptr [RSP + 0x4f0],R8
00e49aed  4889b424e8040000        MOV qword ptr [RSP + 0x4e8],RSI
00e49af5  4889bc24e0040000        MOV qword ptr [RSP + 0x4e0],RDI
00e49afd  48898c24d8040000        MOV qword ptr [RSP + 0x4d8],RCX
00e49b05  48899c24d0040000        MOV qword ptr [RSP + 0x4d0],RBX
00e49b0d  4889d8                  MOV RAX,RBX
00e49b10  4889cb                  MOV RBX,RCX
00e49b13  e80810edff              CALL 0x00d1ab20
00e49b18  488b8c24f0040000        MOV RCX,qword ptr [RSP + 0x4f0]
00e49b20  4885c9                  TEST RCX,RCX
00e49b23  7405                    JZ 0x00e49b2a
00e49b25  488b11                  MOV RDX,qword ptr [RCX]
00e49b28  eb05                    JMP 0x00e49b2f
00e49b2a  ba04000000              MOV EDX,0x4
00e49b2f  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00e49b37  440f11bc2430040000      MOVUPS xmmword ptr [RSP + 0x430],XMM15
00e49b40  488dbc2438040000        LEA RDI,[RSP + 0x438]
00e49b48  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e49b4d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e49b52  e82ba862ff              CALL 0x00474382
00e49b57  488b6d00                MOV RBP,qword ptr [RBP]
00e49b5b  4c8b8424c8040000        MOV R8,qword ptr [RSP + 0x4c8]
00e49b63  4d8b4818                MOV R9,qword ptr [R8 + 0x18]
00e49b67  4d8b5020                MOV R10,qword ptr [R8 + 0x20]
00e49b6b  4d8b4918                MOV R9,qword ptr [R9 + 0x18]
00e49b6f  488b8c24d8040000        MOV RCX,qword ptr [RSP + 0x4d8]
00e49b77  4889c7                  MOV RDI,RAX
00e49b7a  4889de                  MOV RSI,RBX
00e49b7d  4c89d0                  MOV RAX,R10
00e49b80  488b9c24d0040000        MOV RBX,qword ptr [RSP + 0x4d0]
00e49b88  41ffd1                  CALL R9
00e49b8b  488b1424                MOV RDX,qword ptr [RSP]
00e49b8f  4889942430040000        MOV qword ptr [RSP + 0x430],RDX
00e49b97  488dbc2438040000        LEA RDI,[RSP + 0x438]
00e49b9f  488d742408              LEA RSI,[RSP + 0x8]
00e49ba4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e49ba9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e49bae  e81dab62ff              CALL 0x004746d0
00e49bb3  488b6d00                MOV RBP,qword ptr [RBP]
00e49bb7  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00e49bbf  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e49bc7  488dbc24b0030000        LEA RDI,[RSP + 0x3b0]
00e49bcf  488db42438040000        LEA RSI,[RSP + 0x438]
00e49bd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e49be0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e49be5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e49bea  e8e1aa62ff              CALL 0x004746d0
00e49bef  488b6d00                MOV RBP,qword ptr [RBP]
00e49bf3  4885c0                  TEST RAX,RAX
00e49bf6  0f8420020000            JZ 0x00e49e1c
00e49bfc  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e49c04  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e49c0c  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00e49c14  488b0595874101          MOV RAX,qword ptr [0x022623b0]
00e49c1b  f20f1005057ccb00        MOVSD XMM0,qword ptr [0x01b01828]
00e49c23  488b1d067ccb00          MOV RBX,qword ptr [0x01b01830]
00e49c2a  488b0d077ccb00          MOV RCX,qword ptr [0x01b01838]
00e49c31  488b3d087ccb00          MOV RDI,qword ptr [0x01b01840]
00e49c38  488b35097ccb00          MOV RSI,qword ptr [0x01b01848]
00e49c3f  4c8b050a7ccb00          MOV R8,qword ptr [0x01b01850]
00e49c46  4c8b0d0b7ccb00          MOV R9,qword ptr [0x01b01858]
00e49c4d  4c8b150c7ccb00          MOV R10,qword ptr [0x01b01860]
00e49c54  e8e7fceaff              CALL 0x00cf9940
00e49c59  488d05c0891f00          LEA RAX,[0x1042620]
00e49c60  488d9c24a8030000        LEA RBX,[RSP + 0x3a8]
00e49c68  e8535e5cff              CALL 0x0040fac0
00e49c6d  4889c3                  MOV RBX,RAX
00e49c70  488d05a9891f00          LEA RAX,[0x1042620]
00e49c77  e8e47f6dff              CALL 0x00521c60
00e49c7c  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e49c84  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00e49c8c  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e49c94  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e49c9c  0f1f4000                NOP dword ptr [RAX]
00e49ca0  e8bb1cedff              CALL 0x00d1b960
00e49ca5  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e49cad  488dbc2428030000        LEA RDI,[RSP + 0x328]
00e49cb5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e49cbe  6690                    NOP
00e49cc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e49cc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e49cca  e8b3a662ff              CALL 0x00474382
00e49ccf  488b6d00                MOV RBP,qword ptr [RBP]
00e49cd3  488d15e6070f00          LEA RDX,[0xf3a4c0]
00e49cda  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00e49ce2  4c8d1d777cca00          LEA R11,[0x1af1960]
00e49ce9  4c899c2430030000        MOV qword ptr [RSP + 0x330],R11
00e49cf1  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e49cf9  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e49d01  31c0                    XOR EAX,EAX
00e49d03  e8f8fa60ff              CALL 0x00459800
00e49d08  e813605cff              CALL 0x0040fd20
00e49d0d  488d15ac070f00          LEA RDX,[0xf3a4c0]
00e49d14  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00e49d1c  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e49d24  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00e49d2c  4c8d1d3d7cca00          LEA R11,[0x1af1970]
00e49d33  4c899c2450030000        MOV qword ptr [RSP + 0x350],R11
00e49d3b  488b8424e0040000        MOV RAX,qword ptr [RSP + 0x4e0]
00e49d43  488b9c24e8040000        MOV RBX,qword ptr [RSP + 0x4e8]
00e49d4b  e8d05f5cff              CALL 0x0040fd20
00e49d50  488d1569070f00          LEA RDX,[0xf3a4c0]
00e49d57  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e49d5f  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e49d67  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00e49d6f  4c8d1d0a7cca00          LEA R11,[0x1af1980]
00e49d76  4c899c2470030000        MOV qword ptr [RSP + 0x370],R11
00e49d7e  4c8b9c24f0000000        MOV R11,qword ptr [RSP + 0xf0]
00e49d86  4d85db                  TEST R11,R11
00e49d89  7406                    JZ 0x00e49d91
00e49d8b  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e49d8f  eb03                    JMP 0x00e49d94
00e49d91  4c89d8                  MOV RAX,R11
00e49d94  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e49d9c  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e49da4  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e49dac  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e49db4  488d0dd57bca00          LEA RCX,[0x1af1990]
00e49dbb  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e49dc3  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e49dcb  e8d05e5cff              CALL 0x0040fca0
00e49dd0  488d0d69080f00          LEA RCX,[0xf3a640]
00e49dd7  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00e49ddf  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e49de7  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e49dec  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e49df5  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e49dfd  bb02000000              MOV EBX,0x2
00e49e02  31c9                    XOR ECX,ECX
00e49e04  31ff                    XOR EDI,EDI
00e49e06  488db42428030000        LEA RSI,[RSP + 0x328]
00e49e0e  41b808000000            MOV R8D,0x8
00e49e14  4d89c1                  MOV R9,R8
00e49e17  e8a4bac8ff              CALL 0x00ad58c0
00e49e1c  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e49e24  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e49e2c  e82f0cedff              CALL 0x00d1aa60
00e49e31  bb0a000000              MOV EBX,0xa
00e49e36  e8253364ff              CALL 0x0048d160
00e49e3b  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e49e43  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e49e4b  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00e49e53  488d3d9e70ca00          LEA RDI,[0x1af0ef8]
00e49e5a  be01000000              MOV ESI,0x1
00e49e5f  4989c0                  MOV R8,RAX
00e49e62  4989d9                  MOV R9,RBX
00e49e65  4c8d155b502a00          LEA R10,[0x10eeec7]
00e49e6c  41bb05000000            MOV R11D,0x5
00e49e72  31c0                    XOR EAX,EAX
00e49e74  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e49e7c  0f1f4000                NOP dword ptr [RAX]
00e49e80  e85bf760ff              CALL 0x004595e0
00e49e85  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e49e8d  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e49e91  488b7110                MOV RSI,qword ptr [RCX + 0x10]
00e49e95  488b9280000000          MOV RDX,qword ptr [RDX + 0x80]
00e49e9c  488d3d1540ca00          LEA RDI,[0x1aedeb8]
00e49ea3  41b8404b4c00            MOV R8D,0x4c4b40
00e49ea9  4989c1                  MOV R9,RAX
00e49eac  4889f0                  MOV RAX,RSI
00e49eaf  4989da                  MOV R10,RBX
00e49eb2  4c89cb                  MOV RBX,R9
00e49eb5  4c89d1                  MOV RCX,R10
00e49eb8  be01000000              MOV ESI,0x1
00e49ebd  ffd2                    CALL RDX
00e49ebf  90                      NOP
00e49ec0  84c0                    TEST AL,AL
00e49ec2  0f850e010000            JNZ 0x00e49fd6
00e49ec8  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e49ed0  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e49ed8  e8831aedff              CALL 0x00d1b960
00e49edd  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e49ee5  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e49eed  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e49ef5  e806bbefff              CALL 0x00d45a00
00e49efa  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e49f03  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e49f0c  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00e49f15  e8065e5cff              CALL 0x0040fd20
00e49f1a  488d0d9f050f00          LEA RCX,[0xf3a4c0]
00e49f21  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e49f29  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e49f31  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e49f39  488d15607aca00          LEA RDX,[0x1af19a0]
00e49f40  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e49f48  31c0                    XOR EAX,EAX
00e49f4a  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e49f52  488d3d9f6fca00          LEA RDI,[0x1af0ef8]
00e49f59  be01000000              MOV ESI,0x1
00e49f5e  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e49f66  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e49f6e  4c8d15524f2a00          LEA R10,[0x10eeec7]
00e49f75  41bb05000000            MOV R11D,0x5
00e49f7b  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00e49f83  e858f660ff              CALL 0x004595e0
00e49f88  e8935d5cff              CALL 0x0040fd20
00e49f8d  488d0d2c050f00          LEA RCX,[0xf3a4c0]
00e49f94  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e49f9c  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e49fa4  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e49fa9  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e49fb2  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e49fba  31db                    XOR EBX,EBX
00e49fbc  31ff                    XOR EDI,EDI
00e49fbe  488db42408020000        LEA RSI,[RSP + 0x208]
00e49fc6  41b803000000            MOV R8D,0x3
00e49fcc  4d89c1                  MOV R9,R8
00e49fcf  31c9                    XOR ECX,ECX
00e49fd1  e8eab8c8ff              CALL 0x00ad58c0
00e49fd6  e825e368ff              CALL 0x004d8300
00e49fdb  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e49fe3  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e49feb  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e49ff3  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e49ffb  480fbae03f              BT RAX,0x3f
00e4a000  731a                    JNC 0x00e4a01c
00e4a002  4889c2                  MOV RDX,RAX
00e4a005  48d1e0                  SHL RAX,0x1
00e4a008  48c1e81f                SHR RAX,0x1f
00e4a00c  49bc807fb1d70d000000    MOV R12,0xdd7b17f80
00e4a016  4a8d1c20                LEA RBX,[RAX + R12*0x1]
00e4a01a  eb03                    JMP 0x00e4a01f
00e4a01c  4889c2                  MOV RDX,RAX
00e4a01f  4c69e300ca9a3b          IMUL R12,RBX,0x3b9aca00
00e4a026  81e2ffffff3f            AND EDX,0x3fffffff
00e4a02c  4863d2                  MOVSXD RDX,EDX
00e4a02f  4c01e2                  ADD RDX,R12
00e4a032  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00e4a03a  49bc00001a3deb03b2a1    MOV R12,-0x5e4dfc14c2e60000
00e4a044  4d8d2c14                LEA R13,[R12 + RDX*0x1]
00e4a048  4c89ac24c0000000        MOV qword ptr [RSP + 0xc0],R13
00e4a050  31c0                    XOR EAX,EAX
00e4a052  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e4a05a  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00e4a062  488d3d8f6eca00          LEA RDI,[0x1af0ef8]
00e4a069  be01000000              MOV ESI,0x1
00e4a06e  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e4a076  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e4a07e  4c8d15509c2a00          LEA R10,[0x10f3cd5]
00e4a085  41bb07000000            MOV R11D,0x7
00e4a08b  e850f560ff              CALL 0x004595e0
00e4a090  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e4a098  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00e4a09c  4c8b6a10                MOV R13,qword ptr [RDX + 0x10]
00e4a0a0  4d8b642448              MOV R12,qword ptr [R12 + 0x48]
00e4a0a5  4889d9                  MOV RCX,RBX
00e4a0a8  4889c3                  MOV RBX,RAX
00e4a0ab  4c89e8                  MOV RAX,R13
00e4a0ae  41ffd4                  CALL R12
00e4a0b1  4885db                  TEST RBX,RBX
00e4a0b4  751a                    JNZ 0x00e4a0d0
00e4a0b6  41ba10270000            MOV R10D,0x2710
00e4a0bc  31c0                    XOR EAX,EAX
00e4a0be  4531c0                  XOR R8D,R8D
00e4a0c1  31c9                    XOR ECX,ECX
00e4a0c3  4531c9                  XOR R9D,R9D
00e4a0c6  be10270000              MOV ESI,0x2710
00e4a0cb  e96b010000              JMP 0x00e4a23b
00e4a0d0  90                      NOP
00e4a0d1  488d0d206eca00          LEA RCX,[0x1af0ef8]
00e4a0d8  bf01000000              MOV EDI,0x1
00e4a0dd  31f6                    XOR ESI,ESI
00e4a0df  49c7c0ffffffff          MOV R8,-0x1
00e4a0e6  e855766cff              CALL 0x00511740
00e4a0eb  4885db                  TEST RBX,RBX
00e4a0ee  0f86aa090000            JBE 0x00e4aa9e
00e4a0f4  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e4a0fc  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e4a104  488b10                  MOV RDX,qword ptr [RAX]
00e4a107  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e4a10b  b90a000000              MOV ECX,0xa
00e4a110  bf40000000              MOV EDI,0x40
00e4a115  4889d0                  MOV RAX,RDX
00e4a118  e863e363ff              CALL 0x00488480
00e4a11d  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e4a125  4883fa01                CMP RDX,0x1
00e4a129  0f8662090000            JBE 0x00e4aa91
00e4a12f  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4a137  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e4a13f  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e4a143  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e4a147  b90a000000              MOV ECX,0xa
00e4a14c  bf40000000              MOV EDI,0x40
00e4a151  e82ae363ff              CALL 0x00488480
00e4a156  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e4a15e  6690                    NOP
00e4a160  4883fa02                CMP RDX,0x2
00e4a164  0f861a090000            JBE 0x00e4aa84
00e4a16a  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e4a172  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e4a17a  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e4a17e  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e4a182  b90a000000              MOV ECX,0xa
00e4a187  bf40000000              MOV EDI,0x40
00e4a18c  e8efe263ff              CALL 0x00488480
00e4a191  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e4a199  4829c2                  SUB RDX,RAX
00e4a19c  4869f210270000          IMUL RSI,RDX,0x2710
00e4a1a3  49b80000a0c70215b939    MOV R8,0x39b91502c7a00000
00e4a1ad  4d8d0c30                LEA R9,[R8 + RSI*0x1]
00e4a1b1  4d89ca                  MOV R10,R9
00e4a1b4  49c1f93f                SAR R9,0x3f
00e4a1b8  4889c1                  MOV RCX,RAX
00e4a1bb  48b88988888888888888    MOV RAX,-0x7777777777777777
00e4a1c5  4889d3                  MOV RBX,RDX
00e4a1c8  49f7ea                  IMUL R10
00e4a1cb  4801f2                  ADD RDX,RSI
00e4a1ce  4c01c2                  ADD RDX,R8
00e4a1d1  48c1fa05                SAR RDX,0x5
00e4a1d5  4c29ca                  SUB RDX,R9
00e4a1d8  4889d6                  MOV RSI,RDX
00e4a1db  48c1fa3f                SAR RDX,0x3f
00e4a1df  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00e4a1e9  4889d7                  MOV RDI,RDX
00e4a1ec  48f7ee                  IMUL RSI
00e4a1ef  48c1fa1c                SAR RDX,0x1c
00e4a1f3  4829fa                  SUB RDX,RDI
00e4a1f6  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e4a1fe  488d3402                LEA RSI,[RDX + RAX*0x1]
00e4a202  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e4a20a  4c01c2                  ADD RDX,R8
00e4a20d  49b900001a3deb03b2a1    MOV R9,-0x5e4dfc14c2e60000
00e4a217  4901d9                  ADD R9,RBX
00e4a21a  4881fe10270000          CMP RSI,0x2710
00e4a221  41ba10270000            MOV R10D,0x2710
00e4a227  4c0f4cd6                CMOVL R10,RSI
00e4a22b  4881fa10270000          CMP RDX,0x2710
00e4a232  be10270000              MOV ESI,0x2710
00e4a237  480f4cf2                CMOVL RSI,RDX
00e4a23b  4c899424d0000000        MOV qword ptr [RSP + 0xd0],R10
00e4a243  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00e4a24b  4c898c24f8000000        MOV qword ptr [RSP + 0xf8],R9
00e4a253  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4a25b  4c89842410010000        MOV qword ptr [RSP + 0x110],R8
00e4a263  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4a26b  4d85d2                  TEST R10,R10
00e4a26e  0f8ec9040000            JLE 0x00e4a73d
00e4a274  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4a27c  0f1f4000                NOP dword ptr [RAX]
00e4a280  4839d6                  CMP RSI,RDX
00e4a283  0f8d54030000            JGE 0x00e4a5dd
00e4a289  4d85d2                  TEST R10,R10
00e4a28c  0f8eab040000            JLE 0x00e4a73d
00e4a292  488b0d17814101          MOV RCX,qword ptr [0x022623b0]
00e4a299  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e4a2a1  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a2a9  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a2b1  e8ea0cedff              CALL 0x00d1afa0
00e4a2b6  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00e4a2bf  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00e4a2c8  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00e4a2d1  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00e4a2da  f20f1005966bca00        MOVSD XMM0,qword ptr [0x01af0e78]
00e4a2e2  f20f11842438020000      MOVSD qword ptr [RSP + 0x238],XMM0
00e4a2eb  488d0d6ff92b00          LEA RCX,[0x1109c61]
00e4a2f2  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e4a2fa  48c784244802000019000000  MOV qword ptr [RSP + 0x248],0x19
00e4a306  b908000000              MOV ECX,0x8
00e4a30b  4889c7                  MOV RDI,RAX
00e4a30e  4889de                  MOV RSI,RBX
00e4a311  31c0                    XOR EAX,EAX
00e4a313  488d1d55b32a00          LEA RBX,[0x10f566f]
00e4a31a  e861f160ff              CALL 0x00459480
00e4a31f  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e4a327  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e4a32f  4c8d051cf62900          LEA R8,[0x10e9952]
00e4a336  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e4a33e  48c784246802000003000000  MOV qword ptr [RSP + 0x268],0x3
00e4a34a  f20f10842438020000      MOVSD XMM0,qword ptr [RSP + 0x238]
00e4a353  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e4a35b  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e4a363  4c8b942470020000        MOV R10,qword ptr [RSP + 0x270]
00e4a36b  4889c7                  MOV RDI,RAX
00e4a36e  4889de                  MOV RSI,RBX
00e4a371  41b903000000            MOV R9D,0x3
00e4a377  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e4a37f  4889cb                  MOV RBX,RCX
00e4a382  4889d1                  MOV RCX,RDX
00e4a385  e8b6f5eaff              CALL 0x00cf9940
00e4a38a  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a392  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a39a  e8c115edff              CALL 0x00d1b960
00e4a39f  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e4a3a7  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a3af  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a3b7  e844b6efff              CALL 0x00d45a00
00e4a3bc  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e4a3c4  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e4a3cc  488dbc24b8020000        LEA RDI,[RSP + 0x2b8]
00e4a3d4  488d7ff0                LEA RDI,[RDI + -0x10]
00e4a3d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e4a3e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4a3e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4a3ea  e8979f62ff              CALL 0x00474386
00e4a3ef  488b6d00                MOV RBP,qword ptr [RBP]
00e4a3f3  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e4a3fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e4a400  e89b585cff              CALL 0x0040fca0
00e4a405  488d0df4020f00          LEA RCX,[0xf3a700]
00e4a40c  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e4a414  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e4a41c  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e4a424  e877585cff              CALL 0x0040fca0
00e4a429  488d0dd0020f00          LEA RCX,[0xf3a700]
00e4a430  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e4a438  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e4a440  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e4a448  e853585cff              CALL 0x0040fca0
00e4a44d  488d0dac020f00          LEA RCX,[0xf3a700]
00e4a454  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e4a45c  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e4a464  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4a46c  e82f585cff              CALL 0x0040fca0
00e4a471  488d0d88020f00          LEA RCX,[0xf3a700]
00e4a478  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e4a480  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e4a488  b810270000              MOV EAX,0x2710
00e4a48d  e80e585cff              CALL 0x0040fca0
00e4a492  488d0d67020f00          LEA RCX,[0xf3a700]
00e4a499  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e4a4a1  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e4a4a9  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e4a4b1  e8ea575cff              CALL 0x0040fca0
00e4a4b6  488d0d43020f00          LEA RCX,[0xf3a700]
00e4a4bd  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e4a4c5  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e4a4cd  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4a4d5  e8c6575cff              CALL 0x0040fca0
00e4a4da  488d0d1f020f00          LEA RCX,[0xf3a700]
00e4a4e1  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e4a4e9  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e4a4f1  488d05c3fe2e00          LEA RAX,[0x113a3bb]
00e4a4f8  bb84000000              MOV EBX,0x84
00e4a4fd  488d8c24b8020000        LEA RCX,[RSP + 0x2b8]
00e4a505  bf07000000              MOV EDI,0x7
00e4a50a  4889fe                  MOV RSI,RDI
00e4a50d  e8ae5c6bff              CALL 0x005001c0
00e4a512  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e4a51a  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e4a522  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e4a52b  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e4a534  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00e4a53c  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e4a544  e8d7575cff              CALL 0x0040fd20
00e4a549  488d0d70ff0e00          LEA RCX,[0xf3a4c0]
00e4a550  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e4a558  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e4a560  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e4a568  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e4a570  e8ab575cff              CALL 0x0040fd20
00e4a575  488d0d44ff0e00          LEA RCX,[0xf3a4c0]
00e4a57c  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e4a584  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e4a58c  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4a591  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4a59a  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e4a5a2  31db                    XOR EBX,EBX
00e4a5a4  31c9                    XOR ECX,ECX
00e4a5a6  31ff                    XOR EDI,EDI
00e4a5a8  488db424c8010000        LEA RSI,[RSP + 0x1c8]
00e4a5b0  41b802000000            MOV R8D,0x2
00e4a5b6  4d89c1                  MOV R9,R8
00e4a5b9  e802b3c8ff              CALL 0x00ad58c0
00e4a5be  b8ad010000              MOV EAX,0x1ad
00e4a5c3  bbed030000              MOV EBX,0x3ed
00e4a5c8  488d0d80512d00          LEA RCX,[0x111f74f]
00e4a5cf  bf28000000              MOV EDI,0x28
00e4a5d4  4881c4b8040000          ADD RSP,0x4b8
00e4a5db  5d                      POP RBP
00e4a5dc  c3                      RET
00e4a5dd  498d42ff                LEA RAX,[R10 + -0x1]
00e4a5e1  bb0a000000              MOV EBX,0xa
00e4a5e6  e8752b64ff              CALL 0x0048d160
00e4a5eb  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e4a5f3  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e4a5fb  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e4a603  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4a60b  4829d1                  SUB RCX,RDX
00e4a60e  4889c8                  MOV RAX,RCX
00e4a611  bb0a000000              MOV EBX,0xa
00e4a616  e8452b64ff              CALL 0x0048d160
00e4a61b  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e4a623  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e4a62b  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e4a633  bb0a000000              MOV EBX,0xa
00e4a638  e8232b64ff              CALL 0x0048d160
00e4a63d  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e4a645  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e4a64d  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00e4a655  488d3d9c68ca00          LEA RDI,[0x1af0ef8]
00e4a65c  be01000000              MOV ESI,0x1
00e4a661  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e4a669  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e4a671  4c8d155d962a00          LEA R10,[0x10f3cd5]
00e4a678  41bb07000000            MOV R11D,0x7
00e4a67e  31c0                    XOR EAX,EAX
00e4a680  488b9c24e0040000        MOV RBX,qword ptr [RSP + 0x4e0]
00e4a688  e853ef60ff              CALL 0x004595e0
00e4a68d  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e4a695  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e4a69d  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e4a6a5  48890c24                MOV qword ptr [RSP],RCX
00e4a6a9  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e4a6b1  48894c2408              MOV qword ptr [RSP + 0x8],RCX
00e4a6b6  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e4a6be  488d3d3368ca00          LEA RDI,[0x1af0ef8]
00e4a6c5  be01000000              MOV ESI,0x1
00e4a6ca  4c8b8424a0010000        MOV R8,qword ptr [RSP + 0x1a0]
00e4a6d2  4c8b8c2428010000        MOV R9,qword ptr [RSP + 0x128]
00e4a6da  4989fa                  MOV R10,RDI
00e4a6dd  4989f3                  MOV R11,RSI
00e4a6e0  31c0                    XOR EAX,EAX
00e4a6e2  488b9c24a8010000        MOV RBX,qword ptr [RSP + 0x1a8]
00e4a6ea  e8f1ef60ff              CALL 0x004596e0
00e4a6ef  488b8c24c8040000        MOV RCX,qword ptr [RSP + 0x4c8]
00e4a6f7  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e4a6fb  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e4a6ff  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00e4a703  4889c7                  MOV RDI,RAX
00e4a706  4889de                  MOV RSI,RBX
00e4a709  49b8005847f80d000000    MOV R8,0xdf8475800
00e4a713  4889c8                  MOV RAX,RCX
00e4a716  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e4a71e  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e4a726  ffd2                    CALL RDX
00e4a728  b8c8000000              MOV EAX,0xc8
00e4a72d  31db                    XOR EBX,EBX
00e4a72f  31c9                    XOR ECX,ECX
00e4a731  4889df                  MOV RDI,RBX
00e4a734  4881c4b8040000          ADD RSP,0x4b8
00e4a73b  5d                      POP RBP
00e4a73c  c3                      RET
00e4a73d  488b0d6c7c4101          MOV RCX,qword ptr [0x022623b0]
00e4a744  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e4a74c  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a754  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a75c  0f1f4000                NOP dword ptr [RAX]
00e4a760  e83b08edff              CALL 0x00d1afa0
00e4a765  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e4a76e  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e4a777  440f11bc2498020000      MOVUPS xmmword ptr [RSP + 0x298],XMM15
00e4a780  440f11bc24a8020000      MOVUPS xmmword ptr [RSP + 0x2a8],XMM15
00e4a789  f20f1005e766ca00        MOVSD XMM0,qword ptr [0x01af0e78]
00e4a791  f20f11842478020000      MOVSD qword ptr [RSP + 0x278],XMM0
00e4a79a  488d0dc0f42b00          LEA RCX,[0x1109c61]
00e4a7a1  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e4a7a9  48c784248802000019000000  MOV qword ptr [RSP + 0x288],0x19
00e4a7b5  b908000000              MOV ECX,0x8
00e4a7ba  4889c7                  MOV RDI,RAX
00e4a7bd  4889de                  MOV RSI,RBX
00e4a7c0  31c0                    XOR EAX,EAX
00e4a7c2  488d1d9eae2a00          LEA RBX,[0x10f5667]
00e4a7c9  e8b2ec60ff              CALL 0x00459480
00e4a7ce  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00e4a7d6  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e4a7de  4c8d056df12900          LEA R8,[0x10e9952]
00e4a7e5  4c898424a0020000        MOV qword ptr [RSP + 0x2a0],R8
00e4a7ed  48c78424a802000003000000  MOV qword ptr [RSP + 0x2a8],0x3
00e4a7f9  f20f10842478020000      MOVSD XMM0,qword ptr [RSP + 0x278]
00e4a802  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e4a80a  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e4a812  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e4a81a  4889c7                  MOV RDI,RAX
00e4a81d  4889de                  MOV RSI,RBX
00e4a820  41b903000000            MOV R9D,0x3
00e4a826  488b842458010000        MOV RAX,qword ptr [RSP + 0x158]
00e4a82e  4889cb                  MOV RBX,RCX
00e4a831  4889d1                  MOV RCX,RDX
00e4a834  e807f1eaff              CALL 0x00cf9940
00e4a839  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a841  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a849  e81211edff              CALL 0x00d1b960
00e4a84e  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e4a856  488b9c24d8040000        MOV RBX,qword ptr [RSP + 0x4d8]
00e4a85e  488b8424d0040000        MOV RAX,qword ptr [RSP + 0x4d0]
00e4a866  e895b1efff              CALL 0x00d45a00
00e4a86b  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e4a873  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e4a87b  488dbc24b8020000        LEA RDI,[RSP + 0x2b8]
00e4a883  488d7ff0                LEA RDI,[RDI + -0x10]
00e4a887  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e4a88c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4a891  e8f09a62ff              CALL 0x00474386
00e4a896  488b6d00                MOV RBP,qword ptr [RBP]
00e4a89a  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e4a8a2  e8f9535cff              CALL 0x0040fca0
00e4a8a7  488d0d52fe0e00          LEA RCX,[0xf3a700]
00e4a8ae  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e4a8b6  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e4a8be  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e4a8c6  e8d5535cff              CALL 0x0040fca0
00e4a8cb  488d0d2efe0e00          LEA RCX,[0xf3a700]
00e4a8d2  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e4a8da  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e4a8e2  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e4a8ea  e8b1535cff              CALL 0x0040fca0
00e4a8ef  488d0d0afe0e00          LEA RCX,[0xf3a700]
00e4a8f6  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e4a8fe  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00e4a906  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4a90e  e88d535cff              CALL 0x0040fca0
00e4a913  488d0de6fd0e00          LEA RCX,[0xf3a700]
00e4a91a  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e4a922  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e4a92a  b810270000              MOV EAX,0x2710
00e4a92f  e86c535cff              CALL 0x0040fca0
00e4a934  488d0dc5fd0e00          LEA RCX,[0xf3a700]
00e4a93b  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e4a943  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00e4a94b  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e4a953  e848535cff              CALL 0x0040fca0
00e4a958  488d0da1fd0e00          LEA RCX,[0xf3a700]
00e4a95f  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e4a967  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e4a96f  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4a977  e824535cff              CALL 0x0040fca0
00e4a97c  488d0d7dfd0e00          LEA RCX,[0xf3a700]
00e4a983  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e4a98b  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00e4a993  488d0521fa2e00          LEA RAX,[0x113a3bb]
00e4a99a  bb84000000              MOV EBX,0x84
00e4a99f  488d8c24b8020000        LEA RCX,[RSP + 0x2b8]
00e4a9a7  bf07000000              MOV EDI,0x7
00e4a9ac  4889fe                  MOV RSI,RDI
00e4a9af  e80c586bff              CALL 0x005001c0
00e4a9b4  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e4a9bc  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00e4a9c4  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e4a9cd  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e4a9d6  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00e4a9de  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e4a9e6  e835535cff              CALL 0x0040fd20
00e4a9eb  488d0dcefa0e00          LEA RCX,[0xf3a4c0]
00e4a9f2  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e4a9fa  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e4aa02  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e4aa0a  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00e4aa12  e809535cff              CALL 0x0040fd20
00e4aa17  488d0da2fa0e00          LEA RCX,[0xf3a4c0]
00e4aa1e  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e4aa26  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e4aa2e  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4aa33  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4aa3c  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e4aa44  31db                    XOR EBX,EBX
00e4aa46  31c9                    XOR ECX,ECX
00e4aa48  31ff                    XOR EDI,EDI
00e4aa4a  488db424e8010000        LEA RSI,[RSP + 0x1e8]
00e4aa52  41b802000000            MOV R8D,0x2
00e4aa58  4d89c1                  MOV R9,R8
00e4aa5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e4aa60  e85baec8ff              CALL 0x00ad58c0
00e4aa65  b8ad010000              MOV EAX,0x1ad
00e4aa6a  bbed030000              MOV EBX,0x3ed
00e4aa6f  488d0dea072d00          LEA RCX,[0x111b260]
00e4aa76  bf25000000              MOV EDI,0x25
00e4aa7b  4881c4b8040000          ADD RSP,0x4b8
00e4aa82  5d                      POP RBP
00e4aa83  c3                      RET
00e4aa84  b802000000              MOV EAX,0x2
00e4aa89  4889c1                  MOV RCX,RAX
00e4aa8c  e8cf9562ff              CALL 0x00474060
00e4aa91  b801000000              MOV EAX,0x1
00e4aa96  4889c1                  MOV RCX,RAX
00e4aa99  e8c29562ff              CALL 0x00474060
00e4aa9e  31c0                    XOR EAX,EAX
00e4aaa0  4889c1                  MOV RCX,RAX
00e4aaa3  e8b89562ff              CALL 0x00474060
00e4aaa9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4aaae  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4aab3  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e4aab8  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e4aabd  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e4aac2  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e4aac7  e8147362ff              CALL 0x00471de0
00e4aacc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4aad1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4aad6  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e4aadb  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e4aae0  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e4aae5  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e4aaea  e9d1efffff              JMP 0x00e49ac0
