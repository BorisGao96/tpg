// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryByRagModeration
// function_id: FUNC-0xe99ca0
// entry: 0xe99ca0  body_end(excl): 0xe9a2a4
// instructions: 305

00e99ca0  4c8da42480feffff        LEA R12,[RSP + -0x180]
00e99ca8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e99cac  0f86b5050000            JBE 0x00e9a267
00e99cb2  55                      PUSH RBP
00e99cb3  4889e5                  MOV RBP,RSP
00e99cb6  4881ecf8010000          SUB RSP,0x1f8
00e99cbd  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e99cc5  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e99ccd  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00e99cd5  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e99cdd  0f1f00                  NOP dword ptr [RAX]
00e99ce0  4885d2                  TEST RDX,RDX
00e99ce3  0f84b1000000            JZ 0x00e99d9a
00e99ce9  4c8b842418020000        MOV R8,qword ptr [RSP + 0x218]
00e99cf1  486bd270                IMUL RDX,RDX,0x70
00e99cf5  4e8b4c0298              MOV R9,qword ptr [RDX + R8*0x1 + -0x68]
00e99cfa  4e8b540290              MOV R10,qword ptr [RDX + R8*0x1 + -0x70]
00e99cff  90                      NOP
00e99d00  4983f904                CMP R9,0x4
00e99d04  0f858a000000            JNZ 0x00e99d94
00e99d0a  41813a75736572          CMP dword ptr [R10],0x72657375
00e99d11  757b                    JNZ 0x00e99d8e
00e99d13  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e99d18  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e99d1d  0f1f00                  NOP dword ptr [RAX]
00e99d20  4d85c9                  TEST R9,R9
00e99d23  7458                    JZ 0x00e99d7d
00e99d25  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e99d29  4181f8b8cd7807          CMP R8D,0x778cdb8
00e99d30  7433                    JZ 0x00e99d65
00e99d32  4181f876de990d          CMP R8D,0xd99de76
00e99d39  7542                    JNZ 0x00e99d7d
00e99d3b  4c8d059e020900          LEA R8,[0xf29fe0]
00e99d42  4d39c1                  CMP R9,R8
00e99d45  7536                    JNZ 0x00e99d7d
00e99d47  4c8b02                  MOV R8,qword ptr [RDX]
00e99d4a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e99d4e  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e99d56  31f6                    XOR ESI,ESI
00e99d58  31ff                    XOR EDI,EDI
00e99d5a  4531c9                  XOR R9D,R9D
00e99d5d  0f1f00                  NOP dword ptr [RAX]
00e99d60  e9db020000              JMP 0x00e9a040
00e99d65  488d3554070a00          LEA RSI,[0xf3a4c0]
00e99d6c  4939f1                  CMP R9,RSI
00e99d6f  750c                    JNZ 0x00e99d7d
00e99d71  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e99d75  488b12                  MOV RDX,qword ptr [RDX]
00e99d78  e9af020000              JMP 0x00e9a02c
00e99d7d  488d353c070a00          LEA RSI,[0xf3a4c0]
00e99d84  4531c0                  XOR R8D,R8D
00e99d87  31d2                    XOR EDX,EDX
00e99d89  e99e020000              JMP 0x00e9a02c
00e99d8e  31d2                    XOR EDX,EDX
00e99d90  31f6                    XOR ESI,ESI
00e99d92  eb0c                    JMP 0x00e99da0
00e99d94  31d2                    XOR EDX,EDX
00e99d96  31f6                    XOR ESI,ESI
00e99d98  eb06                    JMP 0x00e99da0
00e99d9a  31d2                    XOR EDX,EDX
00e99d9c  31f6                    XOR ESI,ESI
00e99d9e  6690                    NOP
00e99da0  4885d2                  TEST RDX,RDX
00e99da3  0f8476020000            JZ 0x00e9a01f
00e99da9  488dbc2468010000        LEA RDI,[RSP + 0x168]
00e99db1  488d7fd0                LEA RDI,[RDI + -0x30]
00e99db5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e99dbe  6690                    NOP
00e99dc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99dc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e99dca  e8aaa55dff              CALL 0x00474379
00e99dcf  488b6d00                MOV RBP,qword ptr [RBP]
00e99dd3  4889b42468010000        MOV qword ptr [RSP + 0x168],RSI
00e99ddb  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e99de3  488d05163a0b00          LEA RAX,[0xf4d800]
00e99dea  e8918557ff              CALL 0x00412380
00e99def  48c7400824000000        MOV qword ptr [RAX + 0x8],0x24
00e99df7  488d0d6efc2700          LEA RCX,[0x1119a6c]
00e99dfe  488908                  MOV qword ptr [RAX],RCX
00e99e01  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e99e09  48c784248001000001000000  MOV qword ptr [RSP + 0x180],0x1
00e99e15  48c784248801000001000000  MOV qword ptr [RSP + 0x188],0x1
00e99e21  488d0d3d112600          LEA RCX,[0x10faf65]
00e99e28  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e99e30  48c78424b00100000d000000  MOV qword ptr [RSP + 0x1b0],0xd
00e99e3c  c68424b801000001        MOV byte ptr [RSP + 0x1b8],0x1
00e99e44  488d0deb862500          LEA RCX,[0x10f2536]
00e99e4b  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e99e53  48c78424c801000006000000  MOV qword ptr [RSP + 0x1c8],0x6
00e99e5f  488d0d55572600          LEA RCX,[0x10ff5bb]
00e99e66  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e99e6e  48c78424d801000011000000  MOV qword ptr [RSP + 0x1d8],0x11
00e99e7a  48c78424e001000001000000  MOV qword ptr [RSP + 0x1e0],0x1
00e99e86  c68424e801000001        MOV byte ptr [RSP + 0x1e8],0x1
00e99e8e  f20f10058270c500        MOVSD XMM0,qword ptr [0x01af0f18]
00e99e96  f20f118424f0010000      MOVSD qword ptr [RSP + 0x1f0],XMM0
00e99e9f  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e99ea7  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e99eab  488b8180000000          MOV RAX,qword ptr [RCX + 0x80]
00e99eb2  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e99eb6  4889e7                  MOV RDI,RSP
00e99eb9  488db42468010000        LEA RSI,[RSP + 0x168]
00e99ec1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99ec6  488d6c24f0              LEA RBP,[RSP + -0x10]
00e99ecb  e8f2a75dff              CALL 0x004746c2
00e99ed0  488b6d00                MOV RBP,qword ptr [RBP]
00e99ed4  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e99edc  488d3df1ab2600          LEA RDI,[0x1104ad4]
00e99ee3  be15000000              MOV ESI,0x15
00e99ee8  4889ca                  MOV RDX,RCX
00e99eeb  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e99ef3  ffd2                    CALL RDX
00e99ef5  4885db                  TEST RBX,RBX
00e99ef8  0f8414010000            JZ 0x00e9a012
00e99efe  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e99f06  488d0553c21100          LEA RAX,[0xfb6160]
00e99f0d  e86e8457ff              CALL 0x00412380
00e99f12  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e99f1a  48c70000000000          MOV qword ptr [RAX],0x0
00e99f21  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e99f29  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00e99f2d  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e99f31  31c0                    XOR EAX,EAX
00e99f33  4889d1                  MOV RCX,RDX
00e99f36  e885fa5bff              CALL 0x004599c0
00e99f3b  488d3d5ee80800          LEA RDI,[0xf287a0]
00e99f42  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e99f4a  e8b11468ff              CALL 0x0051b400
00e99f4f  4885c0                  TEST RAX,RAX
00e99f52  0f84a2000000            JZ 0x00e99ffa
00e99f58  488d05c1230b00          LEA RAX,[0xf4c320]
00e99f5f  90                      NOP
00e99f60  e81b8457ff              CALL 0x00412380
00e99f65  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e99f6d  488d0d4c050a00          LEA RCX,[0xf3a4c0]
00e99f74  488908                  MOV qword ptr [RAX],RCX
00e99f77  488d15727cc500          LEA RDX,[0x1af1bf0]
00e99f7e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e99f82  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e99f8a  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e99f8e  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e99f92  4889d8                  MOV RAX,RBX
00e99f95  4889d3                  MOV RBX,RDX
00e99f98  e8835d57ff              CALL 0x0040fd20
00e99f9d  488d0d1c050a00          LEA RCX,[0xf3a4c0]
00e99fa4  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e99fac  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e99fb0  833d29f63f0100          CMP dword ptr [0x022995e0],0x0
00e99fb7  7410                    JZ 0x00e99fc9
00e99fb9  e8029d5dff              CALL 0x00473cc0
00e99fbe  498903                  MOV qword ptr [R11],RAX
00e99fc1  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e99fc5  4d894308                MOV qword ptr [R11 + 0x8],R8
00e99fc9  48894218                MOV qword ptr [RDX + 0x18],RAX
00e99fcd  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e99fd5  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e99fdd  4889d1                  MOV RCX,RDX
00e99fe0  bf02000000              MOV EDI,0x2
00e99fe5  4889fe                  MOV RSI,RDI
00e99fe8  e8b31ee8ff              CALL 0x00d1bea0
00e99fed  31c0                    XOR EAX,EAX
00e99fef  31db                    XOR EBX,EBX
00e99ff1  4881c4f8010000          ADD RSP,0x1f8
00e99ff8  5d                      POP RBP
00e99ff9  c3                      RET
00e99ffa  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e9a002  488b01                  MOV RAX,qword ptr [RCX]
00e9a005  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e9a009  4881c4f8010000          ADD RSP,0x1f8
00e9a010  5d                      POP RBP
00e9a011  c3                      RET
00e9a012  31c0                    XOR EAX,EAX
00e9a014  31db                    XOR EBX,EBX
00e9a016  4881c4f8010000          ADD RSP,0x1f8
00e9a01d  5d                      POP RBP
00e9a01e  c3                      RET
00e9a01f  31c0                    XOR EAX,EAX
00e9a021  31db                    XOR EBX,EBX
00e9a023  4881c4f8010000          ADD RSP,0x1f8
00e9a02a  5d                      POP RBP
00e9a02b  c3                      RET
00e9a02c  4889d6                  MOV RSI,RDX
00e9a02f  4c89c2                  MOV RDX,R8
00e9a032  e969fdffff              JMP 0x00e99da0
00e9a037  4983c010                ADD R8,0x10
00e9a03b  48ffc6                  INC RSI
00e9a03e  6690                    NOP
00e9a040  4839d6                  CMP RSI,RDX
00e9a043  0f8d2d010000            JGE 0x00e9a176
00e9a049  4d8b10                  MOV R10,qword ptr [R8]
00e9a04c  4d85d2                  TEST R10,R10
00e9a04f  0f8415010000            JZ 0x00e9a16a
00e9a055  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e9a05d  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00e9a065  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e9a069  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e9a06d  4181fbb8cd7807          CMP R11D,0x778cdb8
00e9a074  757b                    JNZ 0x00e9a0f1
00e9a076  4c8d1d43040a00          LEA R11,[0xf3a4c0]
00e9a07d  0f1f00                  NOP dword ptr [RAX]
00e9a080  4d39da                  CMP R10,R11
00e9a083  7560                    JNZ 0x00e9a0e5
00e9a085  498b1424                MOV RDX,qword ptr [R12]
00e9a089  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e9a08e  31c0                    XOR EAX,EAX
00e9a090  4c89cb                  MOV RBX,R9
00e9a093  4889f9                  MOV RCX,RDI
00e9a096  4889d7                  MOV RDI,RDX
00e9a099  e8e2f35bff              CALL 0x00459480
00e9a09e  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e9a0a6  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e9a0ae  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e9a0b6  4c8b8424e8000000        MOV R8,qword ptr [RSP + 0xe8]
00e9a0be  4c8d1d3b270f00          LEA R11,[0xf8c800]
00e9a0c5  4889df                  MOV RDI,RBX
00e9a0c8  4989c1                  MOV R9,RAX
00e9a0cb  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e9a0d3  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e9a0db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9a0e0  e952ffffff              JMP 0x00e9a037
00e9a0e5  4c8d1d14270f00          LEA R11,[0xf8c800]
00e9a0ec  e946ffffff              JMP 0x00e9a037
00e9a0f1  4181fba495a138          CMP R11D,0x38a195a4
00e9a0f8  7564                    JNZ 0x00e9a15e
00e9a0fa  4c8d1dff260f00          LEA R11,[0xf8c800]
00e9a101  4d39da                  CMP R10,R11
00e9a104  0f852dffffff            JNZ 0x00e9a037
00e9a10a  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00e9a112  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e9a11a  488dbc2408010000        LEA RDI,[RSP + 0x108]
00e9a122  488d7fe0                LEA RDI,[RDI + -0x20]
00e9a126  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9a12b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9a130  e856a25dff              CALL 0x0047438b
00e9a135  488b6d00                MOV RBP,qword ptr [RBP]
00e9a139  4c89d8                  MOV RAX,R11
00e9a13c  4c89e3                  MOV RBX,R12
00e9a13f  488d8c2408010000        LEA RCX,[RSP + 0x108]
00e9a147  e874a057ff              CALL 0x004141c0
00e9a14c  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e9a154  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e9a15c  eb57                    JMP 0x00e9a1b5
00e9a15e  4c8d1d9b260f00          LEA R11,[0xf8c800]
00e9a165  e9cdfeffff              JMP 0x00e9a037
00e9a16a  4c8d1d8f260f00          LEA R11,[0xf8c800]
00e9a171  e9c1feffff              JMP 0x00e9a037
00e9a176  488d3543030a00          LEA RSI,[0xf3a4c0]
00e9a17d  4989f8                  MOV R8,RDI
00e9a180  4c89ca                  MOV RDX,R9
00e9a183  e9a4feffff              JMP 0x00e9a02c
00e9a188  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e9a190  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e9a198  488d842408010000        LEA RAX,[RSP + 0x108]
00e9a1a0  e8bba257ff              CALL 0x00414460
00e9a1a5  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e9a1ad  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e9a1b5  4883bc240801000000      CMP qword ptr [RSP + 0x108],0x0
00e9a1be  6690                    NOP
00e9a1c0  7463                    JZ 0x00e9a225
00e9a1c2  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e9a1ca  4c8b02                  MOV R8,qword ptr [RDX]
00e9a1cd  4d85c0                  TEST R8,R8
00e9a1d0  7447                    JZ 0x00e9a219
00e9a1d2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9a1da  752b                    JNZ 0x00e9a207
00e9a1dc  4c8d0ddd020a00          LEA R9,[0xf3a4c0]
00e9a1e3  4d39c8                  CMP R8,R9
00e9a1e6  7526                    JNZ 0x00e9a20e
00e9a1e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9a1ec  488b3a                  MOV RDI,qword ptr [RDX]
00e9a1ef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9a1f3  4889cb                  MOV RBX,RCX
00e9a1f6  4889c1                  MOV RCX,RAX
00e9a1f9  31c0                    XOR EAX,EAX
00e9a1fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9a200  e87bf25bff              CALL 0x00459480
00e9a205  eb81                    JMP 0x00e9a188
00e9a207  4c8d0db2020a00          LEA R9,[0xf3a4c0]
00e9a20e  4889c3                  MOV RBX,RAX
00e9a211  4889c8                  MOV RAX,RCX
00e9a214  e96fffffff              JMP 0x00e9a188
00e9a219  4889c3                  MOV RBX,RAX
00e9a21c  4889c8                  MOV RAX,RCX
00e9a21f  90                      NOP
00e9a220  e963ffffff              JMP 0x00e9a188
00e9a225  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e9a22d  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e9a235  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e9a23d  4c8b8424e8000000        MOV R8,qword ptr [RSP + 0xe8]
00e9a245  4c8d1db4250f00          LEA R11,[0xf8c800]
00e9a24c  4889c7                  MOV RDI,RAX
00e9a24f  4989c9                  MOV R9,RCX
00e9a252  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e9a25a  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e9a262  e9d0fdffff              JMP 0x00e9a037
00e9a267  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e9a26f  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e9a277  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e9a27f  90                      NOP
00e9a280  e85b7b5dff              CALL 0x00471de0
00e9a285  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e9a28d  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e9a295  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e9a29d  0f1f00                  NOP dword ptr [RAX]
00e9a2a0  e9fbf9ffff              JMP 0x00e99ca0
