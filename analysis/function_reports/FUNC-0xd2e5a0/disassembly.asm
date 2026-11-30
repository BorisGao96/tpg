// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).processEvent
// function_id: FUNC-0xd2e5a0
// entry: 0xd2e5a0  body_end(excl): 0xd2f1e8
// instructions: 686

00d2e5a0  4c8da42450ffffff        LEA R12,[RSP + -0xb0]
00d2e5a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d2e5ac  0f86050c0000            JBE 0x00d2f1b7
00d2e5b2  55                      PUSH RBP
00d2e5b3  4889e5                  MOV RBP,RSP
00d2e5b6  4881ec28010000          SUB RSP,0x128
00d2e5bd  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d2e5c5  4889bc2450010000        MOV qword ptr [RSP + 0x150],RDI
00d2e5cd  48898c2448010000        MOV qword ptr [RSP + 0x148],RCX
00d2e5d5  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00d2e5dd  488d053c7a3300          LEA RAX,[0x1066020]
00d2e5e4  e8973d6eff              CALL 0x00412380
00d2e5e9  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00d2e5f1  4885db                  TEST RBX,RBX
00d2e5f4  7430                    JZ 0x00d2e626
00d2e5f6  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d2e5fe  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00d2e606  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d2e60e  488d3dab16c900          LEA RDI,[0x19bfcc0]
00d2e615  e8c69a7eff              CALL 0x005180e0
00d2e61a  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00d2e622  31c9                    XOR ECX,ECX
00d2e624  eb3a                    JMP 0x00d2e660
00d2e626  488d05f3332900          LEA RAX,[0xfc1a20]
00d2e62d  e84e3d6eff              CALL 0x00412380
00d2e632  48c7400817000000        MOV qword ptr [RAX + 0x8],0x17
00d2e63a  488d0d1b8d3d00          LEA RCX,[0x110735c]
00d2e641  488908                  MOV qword ptr [RAX],RCX
00d2e644  488d1df57edc00          LEA RBX,[0x1af6540]
00d2e64b  4889c1                  MOV RCX,RAX
00d2e64e  31c0                    XOR EAX,EAX
00d2e650  4881c428010000          ADD RSP,0x128
00d2e657  5d                      POP RBP
00d2e658  c3                      RET
00d2e659  4883c018                ADD RAX,0x18
00d2e65d  48ffc1                  INC RCX
00d2e660  4839cb                  CMP RBX,RCX
00d2e663  0f8e30090000            JLE 0x00d2ef99
00d2e669  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d2e671  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d2e679  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00d2e67d  4c89842490000000        MOV qword ptr [RSP + 0x90],R8
00d2e685  4c8b0dbc765101          MOV R9,qword ptr [0x02245d48]
00d2e68c  4c8b10                  MOV R10,qword ptr [RAX]
00d2e68f  4c899424f0000000        MOV qword ptr [RSP + 0xf0],R10
00d2e697  4c8b5810                MOV R11,qword ptr [RAX + 0x10]
00d2e69b  4c899c2498000000        MOV qword ptr [RSP + 0x98],R11
00d2e6a3  4d39c1                  CMP R9,R8
00d2e6a6  7e04                    JLE 0x00d2e6ac
00d2e6a8  31d2                    XOR EDX,EDX
00d2e6aa  eb44                    JMP 0x00d2e6f0
00d2e6ac  488b1d8d765101          MOV RBX,qword ptr [0x02245d40]
00d2e6b3  4c89d0                  MOV RAX,R10
00d2e6b6  4c89c9                  MOV RCX,R9
00d2e6b9  e8c2906dff              CALL 0x00407780
00d2e6be  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e6c6  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e6ce  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e6d6  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e6de  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e6e6  89c2                    MOV EDX,EAX
00d2e6e8  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e6f0  84d2                    TEST DL,DL
00d2e6f2  0f8551070000            JNZ 0x00d2ee49
00d2e6f8  4c8b0d69765101          MOV R9,qword ptr [0x02245d68]
00d2e6ff  90                      NOP
00d2e700  4d39c1                  CMP R9,R8
00d2e703  7e04                    JLE 0x00d2e709
00d2e705  31d2                    XOR EDX,EDX
00d2e707  eb44                    JMP 0x00d2e74d
00d2e709  488b1d50765101          MOV RBX,qword ptr [0x02245d60]
00d2e710  4c89d0                  MOV RAX,R10
00d2e713  4c89c9                  MOV RCX,R9
00d2e716  e865906dff              CALL 0x00407780
00d2e71b  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e723  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e72b  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e733  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e73b  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e743  89c2                    MOV EDX,EAX
00d2e745  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e74d  84d2                    TEST DL,DL
00d2e74f  0f85fa040000            JNZ 0x00d2ec4f
00d2e755  c64424463a              MOV byte ptr [RSP + 0x46],0x3a
00d2e75a  4c8b0d07765101          MOV R9,qword ptr [0x02245d68]
00d2e761  488b1508765101          MOV RDX,qword ptr [0x02245d70]
00d2e768  4c8b25f1755101          MOV R12,qword ptr [0x02245d60]
00d2e76f  4d85c9                  TEST R9,R9
00d2e772  7507                    JNZ 0x00d2e77b
00d2e774  31f6                    XOR ESI,ESI
00d2e776  e985000000              JMP 0x00d2e800
00d2e77b  4c894c2470              MOV qword ptr [RSP + 0x70],R9
00d2e780  4c89a424e8000000        MOV qword ptr [RSP + 0xe8],R12
00d2e788  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d2e790  4c29ca                  SUB RDX,R9
00d2e793  48ffc2                  INC RDX
00d2e796  48f7da                  NEG RDX
00d2e799  48c1fa3f                SAR RDX,0x3f
00d2e79d  498d79ff                LEA RDI,[R9 + -0x1]
00d2e7a1  4821fa                  AND RDX,RDI
00d2e7a4  4a8d0422                LEA RAX,[RDX + R12*0x1]
00d2e7a8  488d5c2446              LEA RBX,[RSP + 0x46]
00d2e7ad  b901000000              MOV ECX,0x1
00d2e7b2  e8c98f6dff              CALL 0x00407780
00d2e7b7  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e7bf  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d2e7c7  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e7cf  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e7d7  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00d2e7dc  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e7e4  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e7ec  4c8ba424e8000000        MOV R12,qword ptr [RSP + 0xe8]
00d2e7f4  89c6                    MOV ESI,EAX
00d2e7f6  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e7fe  6690                    NOP
00d2e800  4084f6                  TEST SIL,SIL
00d2e803  740c                    JZ 0x00d2e811
00d2e805  49ffc9                  DEC R9
00d2e808  4c39ca                  CMP RDX,R9
00d2e80b  0f829d090000            JC 0x00d2f1ae
00d2e811  4d39c1                  CMP R9,R8
00d2e814  7404                    JZ 0x00d2e81a
00d2e816  31d2                    XOR EDX,EDX
00d2e818  eb46                    JMP 0x00d2e860
00d2e81a  4c89d0                  MOV RAX,R10
00d2e81d  4c89e3                  MOV RBX,R12
00d2e820  4c89c1                  MOV RCX,R8
00d2e823  e8588f6dff              CALL 0x00407780
00d2e828  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e830  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e838  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e840  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e848  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e850  89c2                    MOV EDX,EAX
00d2e852  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e85a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d2e860  84d2                    TEST DL,DL
00d2e862  0f8490000000            JZ 0x00d2e8f8
00d2e868  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2e870  4d8b4840                MOV R9,qword ptr [R8 + 0x40]
00d2e874  4d8b5038                MOV R10,qword ptr [R8 + 0x38]
00d2e878  49ffc2                  INC R10
00d2e87b  4d8b5830                MOV R11,qword ptr [R8 + 0x30]
00d2e87f  90                      NOP
00d2e880  4d39d1                  CMP R9,R10
00d2e883  7364                    JNC 0x00d2e8e9
00d2e885  4c89d8                  MOV RAX,R11
00d2e888  4c89d3                  MOV RBX,R10
00d2e88b  4c89c9                  MOV RCX,R9
00d2e88e  bf01000000              MOV EDI,0x1
00d2e893  488d3566bf2000          LEA RSI,[0xf3a800]
00d2e89a  e8416e72ff              CALL 0x004556e0
00d2e89f  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d2e8a7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00d2e8ab  833d2ead560100          CMP dword ptr [0x022995e0],0x0
00d2e8b2  7410                    JZ 0x00d2e8c4
00d2e8b4  e8075474ff              CALL 0x00473cc0
00d2e8b9  498903                  MOV qword ptr [R11],RAX
00d2e8bc  4c8b4230                MOV R8,qword ptr [RDX + 0x30]
00d2e8c0  4d894308                MOV qword ptr [R11 + 0x8],R8
00d2e8c4  48894230                MOV qword ptr [RDX + 0x30],RAX
00d2e8c8  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e8d0  4989d0                  MOV R8,RDX
00d2e8d3  4989da                  MOV R10,RBX
00d2e8d6  4989c3                  MOV R11,RAX
00d2e8d9  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e8e1  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e8e9  4d895038                MOV qword ptr [R8 + 0x38],R10
00d2e8ed  43c6441aff0a            MOV byte ptr [R10 + R11*0x1 + -0x1],0xa
00d2e8f3  e961fdffff              JMP 0x00d2e659
00d2e8f8  4c8b0d89745101          MOV R9,qword ptr [0x02245d88]
00d2e8ff  90                      NOP
00d2e900  4d39c1                  CMP R9,R8
00d2e903  7e04                    JLE 0x00d2e909
00d2e905  31d2                    XOR EDX,EDX
00d2e907  eb44                    JMP 0x00d2e94d
00d2e909  488b1d70745101          MOV RBX,qword ptr [0x02245d80]
00d2e910  4c89d0                  MOV RAX,R10
00d2e913  4c89c9                  MOV RCX,R9
00d2e916  e8658e6dff              CALL 0x00407780
00d2e91b  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e923  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e92b  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e933  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e93b  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e943  89c2                    MOV EDX,EAX
00d2e945  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e94d  84d2                    TEST DL,DL
00d2e94f  0f85b1010000            JNZ 0x00d2eb06
00d2e955  4c8b0d4c745101          MOV R9,qword ptr [0x02245da8]
00d2e95c  0f1f4000                NOP dword ptr [RAX]
00d2e960  4d39c1                  CMP R9,R8
00d2e963  7e04                    JLE 0x00d2e969
00d2e965  31d2                    XOR EDX,EDX
00d2e967  eb44                    JMP 0x00d2e9ad
00d2e969  488b1d30745101          MOV RBX,qword ptr [0x02245da0]
00d2e970  4c89d0                  MOV RAX,R10
00d2e973  4c89c9                  MOV RCX,R9
00d2e976  e8058e6dff              CALL 0x00407780
00d2e97b  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2e983  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2e98b  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00d2e993  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00d2e99b  4c8b9c2498000000        MOV R11,qword ptr [RSP + 0x98]
00d2e9a3  89c2                    MOV EDX,EAX
00d2e9a5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2e9ad  84d2                    TEST DL,DL
00d2e9af  750d                    JNZ 0x00d2e9be
00d2e9b1  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2e9b9  e99bfcffff              JMP 0x00d2e659
00d2e9be  6690                    NOP
00d2e9c0  4d85d2                  TEST R10,R10
00d2e9c3  745d                    JZ 0x00d2ea22
00d2e9c5  488b15dc735101          MOV RDX,qword ptr [0x02245da8]
00d2e9cc  4c39c2                  CMP RDX,R8
00d2e9cf  7f51                    JG 0x00d2ea22
00d2e9d1  4929d3                  SUB R11,RDX
00d2e9d4  4d89d9                  MOV R9,R11
00d2e9d7  49f7db                  NEG R11
00d2e9da  49c1fb3f                SAR R11,0x3f
00d2e9de  4921d3                  AND R11,RDX
00d2e9e1  4929d0                  SUB R8,RDX
00d2e9e4  4b8d141a                LEA RDX,[R10 + R11*0x1]
00d2e9e8  4d85c0                  TEST R8,R8
00d2e9eb  741f                    JZ 0x00d2ea0c
00d2e9ed  470fb6141a              MOVZX R10D,byte ptr [R10 + R11*0x1]
00d2e9f2  4180fa20                CMP R10B,0x20
00d2e9f6  7514                    JNZ 0x00d2ea0c
00d2e9f8  49ffc9                  DEC R9
00d2e9fb  49f7d9                  NEG R9
00d2e9fe  49c1f93f                SAR R9,0x3f
00d2ea02  4183e101                AND R9D,0x1
00d2ea06  4c01ca                  ADD RDX,R9
00d2ea09  49ffc8                  DEC R8
00d2ea0c  4d85c0                  TEST R8,R8
00d2ea0f  7414                    JZ 0x00d2ea25
00d2ea11  450fb64c10ff            MOVZX R9D,byte ptr [R8 + RDX*0x1 + -0x1]
00d2ea17  4180f90a                CMP R9B,0xa
00d2ea1b  7508                    JNZ 0x00d2ea25
00d2ea1d  49ffc8                  DEC R8
00d2ea20  eb03                    JMP 0x00d2ea25
00d2ea22  4c89d2                  MOV RDX,R10
00d2ea25  4d85c0                  TEST R8,R8
00d2ea28  7709                    JA 0x00d2ea33
00d2ea2a  31f6                    XOR ESI,ESI
00d2ea2c  31ff                    XOR EDI,EDI
00d2ea2e  4531c9                  XOR R9D,R9D
00d2ea31  eb39                    JMP 0x00d2ea6c
00d2ea33  4c89442448              MOV qword ptr [RSP + 0x48],R8
00d2ea38  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d2ea40  31c0                    XOR EAX,EAX
00d2ea42  4c89c3                  MOV RBX,R8
00d2ea45  31c9                    XOR ECX,ECX
00d2ea47  4889df                  MOV RDI,RBX
00d2ea4a  488d35afbd2000          LEA RSI,[0xf3a800]
00d2ea51  e88a6c72ff              CALL 0x004556e0
00d2ea56  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d2ea5e  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d2ea63  4889c6                  MOV RSI,RAX
00d2ea66  4889df                  MOV RDI,RBX
00d2ea69  4989c9                  MOV R9,RCX
00d2ea6c  4889bc24b0000000        MOV qword ptr [RSP + 0xb0],RDI
00d2ea74  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d2ea7c  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00d2ea84  4889f0                  MOV RAX,RSI
00d2ea87  4889d3                  MOV RBX,RDX
00d2ea8a  4c89c1                  MOV RCX,R8
00d2ea8d  e8ce5f74ff              CALL 0x00474a60
00d2ea92  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2ea9a  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2eaa2  48895068                MOV qword ptr [RAX + 0x68],RDX
00d2eaa6  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2eaae  48895070                MOV qword ptr [RAX + 0x70],RDX
00d2eab2  833d27ab560100          CMP dword ptr [0x022995e0],0x0
00d2eab9  750a                    JNZ 0x00d2eac5
00d2eabb  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2eac3  eb18                    JMP 0x00d2eadd
00d2eac5  e8f65174ff              CALL 0x00473cc0
00d2eaca  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ead2  4d8903                  MOV qword ptr [R11],R8
00d2ead5  4c8b4860                MOV R9,qword ptr [RAX + 0x60]
00d2ead9  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d2eadd  4c894060                MOV qword ptr [RAX + 0x60],R8
00d2eae1  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2eae9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2eaf1  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2eaf9  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2eb01  e953fbffff              JMP 0x00d2e659
00d2eb06  4d85d2                  TEST R10,R10
00d2eb09  7460                    JZ 0x00d2eb6b
00d2eb0b  488b1576725101          MOV RDX,qword ptr [0x02245d88]
00d2eb12  4c39c2                  CMP RDX,R8
00d2eb15  7f54                    JG 0x00d2eb6b
00d2eb17  4929d3                  SUB R11,RDX
00d2eb1a  4d89d9                  MOV R9,R11
00d2eb1d  49f7db                  NEG R11
00d2eb20  49c1fb3f                SAR R11,0x3f
00d2eb24  4921d3                  AND R11,RDX
00d2eb27  4929d0                  SUB R8,RDX
00d2eb2a  4b8d141a                LEA RDX,[R10 + R11*0x1]
00d2eb2e  4d85c0                  TEST R8,R8
00d2eb31  741f                    JZ 0x00d2eb52
00d2eb33  470fb6141a              MOVZX R10D,byte ptr [R10 + R11*0x1]
00d2eb38  4180fa20                CMP R10B,0x20
00d2eb3c  7514                    JNZ 0x00d2eb52
00d2eb3e  49ffc9                  DEC R9
00d2eb41  49f7d9                  NEG R9
00d2eb44  49c1f93f                SAR R9,0x3f
00d2eb48  4183e101                AND R9D,0x1
00d2eb4c  4c01ca                  ADD RDX,R9
00d2eb4f  49ffc8                  DEC R8
00d2eb52  4d85c0                  TEST R8,R8
00d2eb55  7417                    JZ 0x00d2eb6e
00d2eb57  460fb64c02ff            MOVZX R9D,byte ptr [RDX + R8*0x1 + -0x1]
00d2eb5d  0f1f00                  NOP dword ptr [RAX]
00d2eb60  4180f90a                CMP R9B,0xa
00d2eb64  7508                    JNZ 0x00d2eb6e
00d2eb66  49ffc8                  DEC R8
00d2eb69  eb03                    JMP 0x00d2eb6e
00d2eb6b  4c89d2                  MOV RDX,R10
00d2eb6e  4d85c0                  TEST R8,R8
00d2eb71  7709                    JA 0x00d2eb7c
00d2eb73  31f6                    XOR ESI,ESI
00d2eb75  31ff                    XOR EDI,EDI
00d2eb77  4531c9                  XOR R9D,R9D
00d2eb7a  eb39                    JMP 0x00d2ebb5
00d2eb7c  4c89442450              MOV qword ptr [RSP + 0x50],R8
00d2eb81  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00d2eb89  31c0                    XOR EAX,EAX
00d2eb8b  4c89c3                  MOV RBX,R8
00d2eb8e  31c9                    XOR ECX,ECX
00d2eb90  4889df                  MOV RDI,RBX
00d2eb93  488d3566bc2000          LEA RSI,[0xf3a800]
00d2eb9a  e8416b72ff              CALL 0x004556e0
00d2eb9f  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d2eba7  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d2ebac  4889c6                  MOV RSI,RAX
00d2ebaf  4889df                  MOV RDI,RBX
00d2ebb2  4989c9                  MOV R9,RCX
00d2ebb5  4889bc24b0000000        MOV qword ptr [RSP + 0xb0],RDI
00d2ebbd  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00d2ebc5  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d2ebcd  4889f0                  MOV RAX,RSI
00d2ebd0  4889d3                  MOV RBX,RDX
00d2ebd3  4c89c1                  MOV RCX,R8
00d2ebd6  e8855e74ff              CALL 0x00474a60
00d2ebdb  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2ebe3  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2ebeb  48895050                MOV qword ptr [RAX + 0x50],RDX
00d2ebef  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2ebf7  48895058                MOV qword ptr [RAX + 0x58],RDX
00d2ebfb  833ddea9560100          CMP dword ptr [0x022995e0],0x0
00d2ec02  750a                    JNZ 0x00d2ec0e
00d2ec04  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ec0c  eb18                    JMP 0x00d2ec26
00d2ec0e  e8ad5074ff              CALL 0x00473cc0
00d2ec13  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ec1b  4d8903                  MOV qword ptr [R11],R8
00d2ec1e  4c8b4848                MOV R9,qword ptr [RAX + 0x48]
00d2ec22  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d2ec26  4c894048                MOV qword ptr [RAX + 0x48],R8
00d2ec2a  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2ec32  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2ec3a  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2ec42  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2ec4a  e90afaffff              JMP 0x00d2e659
00d2ec4f  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d2ec57  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00d2ec5b  4c8b6230                MOV R12,qword ptr [RDX + 0x30]
00d2ec5f  4c8b6a38                MOV R13,qword ptr [RDX + 0x38]
00d2ec63  4d85d2                  TEST R10,R10
00d2ec66  746e                    JZ 0x00d2ecd6
00d2ec68  4c8b3df9705101          MOV R15,qword ptr [0x02245d68]
00d2ec6f  4d39c7                  CMP R15,R8
00d2ec72  7f62                    JG 0x00d2ecd6
00d2ec74  4d29fb                  SUB R11,R15
00d2ec77  4c89de                  MOV RSI,R11
00d2ec7a  49f7db                  NEG R11
00d2ec7d  49c1fb3f                SAR R11,0x3f
00d2ec81  4d21fb                  AND R11,R15
00d2ec84  4d29f8                  SUB R8,R15
00d2ec87  4f8d3c1a                LEA R15,[R10 + R11*0x1]
00d2ec8b  4d85c0                  TEST R8,R8
00d2ec8e  742a                    JZ 0x00d2ecba
00d2ec90  470fb6141a              MOVZX R10D,byte ptr [R10 + R11*0x1]
00d2ec95  4180fa20                CMP R10B,0x20
00d2ec99  751a                    JNZ 0x00d2ecb5
00d2ec9b  4c8d5eff                LEA R11,[RSI + -0x1]
00d2ec9f  4d89da                  MOV R10,R11
00d2eca2  49f7da                  NEG R10
00d2eca5  49c1fa3f                SAR R10,0x3f
00d2eca9  4183e201                AND R10D,0x1
00d2ecad  4d01d7                  ADD R15,R10
00d2ecb0  49ffc8                  DEC R8
00d2ecb3  eb0b                    JMP 0x00d2ecc0
00d2ecb5  4989f3                  MOV R11,RSI
00d2ecb8  eb06                    JMP 0x00d2ecc0
00d2ecba  4989f3                  MOV R11,RSI
00d2ecbd  0f1f00                  NOP dword ptr [RAX]
00d2ecc0  4d85c0                  TEST R8,R8
00d2ecc3  7414                    JZ 0x00d2ecd9
00d2ecc5  470fb65407ff            MOVZX R10D,byte ptr [R15 + R8*0x1 + -0x1]
00d2eccb  4180fa0a                CMP R10B,0xa
00d2eccf  7508                    JNZ 0x00d2ecd9
00d2ecd1  49ffc8                  DEC R8
00d2ecd4  eb03                    JMP 0x00d2ecd9
00d2ecd6  4d89d7                  MOV R15,R10
00d2ecd9  4c89ac24b0000000        MOV qword ptr [RSP + 0xb0],R13
00d2ece1  49ffc0                  INC R8
00d2ece4  4d39c3                  CMP R11,R8
00d2ece7  7368                    JNC 0x00d2ed51
00d2ece9  4c898c24a0000000        MOV qword ptr [RSP + 0xa0],R9
00d2ecf1  4c89a424f8000000        MOV qword ptr [RSP + 0xf8],R12
00d2ecf9  4c89f8                  MOV RAX,R15
00d2ecfc  4c89c3                  MOV RBX,R8
00d2ecff  4c89d9                  MOV RCX,R11
00d2ed02  bf01000000              MOV EDI,0x1
00d2ed07  488d35f2ba2000          LEA RSI,[0xf3a800]
00d2ed0e  e8cd6972ff              CALL 0x004556e0
00d2ed13  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2ed1b  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d2ed23  4c8b8c24a0000000        MOV R9,qword ptr [RSP + 0xa0]
00d2ed2b  4c8ba424f8000000        MOV R12,qword ptr [RSP + 0xf8]
00d2ed33  4c8bac24b0000000        MOV R13,qword ptr [RSP + 0xb0]
00d2ed3b  4989d8                  MOV R8,RBX
00d2ed3e  4989c7                  MOV R15,RAX
00d2ed41  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2ed49  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2ed51  43c64438ff0a            MOV byte ptr [R8 + R15*0x1 + -0x1],0xa
00d2ed57  4f8d540500              LEA R10,[R13 + R8*0x1]
00d2ed5c  0f1f4000                NOP dword ptr [RAX]
00d2ed60  4d39d1                  CMP R9,R10
00d2ed63  7349                    JNC 0x00d2edae
00d2ed65  4c89bc2400010000        MOV qword ptr [RSP + 0x100],R15
00d2ed6d  4c898424a8000000        MOV qword ptr [RSP + 0xa8],R8
00d2ed75  4c89e0                  MOV RAX,R12
00d2ed78  4c89d3                  MOV RBX,R10
00d2ed7b  4c89c9                  MOV RCX,R9
00d2ed7e  4c89c7                  MOV RDI,R8
00d2ed81  488d3578ba2000          LEA RSI,[0xf3a800]
00d2ed88  e8536972ff              CALL 0x004556e0
00d2ed8d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00d2ed95  4c8bac24b0000000        MOV R13,qword ptr [RSP + 0xb0]
00d2ed9d  4c8bbc2400010000        MOV R15,qword ptr [RSP + 0x100]
00d2eda5  4989c4                  MOV R12,RAX
00d2eda8  4989c9                  MOV R9,RCX
00d2edab  4989da                  MOV R10,RBX
00d2edae  4c898c24b0000000        MOV qword ptr [RSP + 0xb0],R9
00d2edb6  4c899424a8000000        MOV qword ptr [RSP + 0xa8],R10
00d2edbe  4c89a42400010000        MOV qword ptr [RSP + 0x100],R12
00d2edc6  4b8d042c                LEA RAX,[R12 + R13*0x1]
00d2edca  4c89fb                  MOV RBX,R15
00d2edcd  4c89c1                  MOV RCX,R8
00d2edd0  e88b5c74ff              CALL 0x00474a60
00d2edd5  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2eddd  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2ede5  48895038                MOV qword ptr [RAX + 0x38],RDX
00d2ede9  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2edf1  48895040                MOV qword ptr [RAX + 0x40],RDX
00d2edf5  833de4a7560100          CMP dword ptr [0x022995e0],0x0
00d2edfc  750a                    JNZ 0x00d2ee08
00d2edfe  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ee06  eb18                    JMP 0x00d2ee20
00d2ee08  e8b34e74ff              CALL 0x00473cc0
00d2ee0d  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ee15  4d8903                  MOV qword ptr [R11],R8
00d2ee18  4c8b4830                MOV R9,qword ptr [RAX + 0x30]
00d2ee1c  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d2ee20  4c894030                MOV qword ptr [RAX + 0x30],R8
00d2ee24  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2ee2c  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2ee34  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2ee3c  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2ee44  e910f8ffff              JMP 0x00d2e659
00d2ee49  4d85d2                  TEST R10,R10
00d2ee4c  7462                    JZ 0x00d2eeb0
00d2ee4e  488b15f36e5101          MOV RDX,qword ptr [0x02245d48]
00d2ee55  4c39c2                  CMP RDX,R8
00d2ee58  7f56                    JG 0x00d2eeb0
00d2ee5a  4929d3                  SUB R11,RDX
00d2ee5d  4d89d9                  MOV R9,R11
00d2ee60  49f7db                  NEG R11
00d2ee63  49c1fb3f                SAR R11,0x3f
00d2ee67  4921d3                  AND R11,RDX
00d2ee6a  4929d0                  SUB R8,RDX
00d2ee6d  4b8d141a                LEA RDX,[R10 + R11*0x1]
00d2ee71  4d85c0                  TEST R8,R8
00d2ee74  7424                    JZ 0x00d2ee9a
00d2ee76  470fb6141a              MOVZX R10D,byte ptr [R10 + R11*0x1]
00d2ee7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2ee80  4180fa20                CMP R10B,0x20
00d2ee84  7514                    JNZ 0x00d2ee9a
00d2ee86  49ffc9                  DEC R9
00d2ee89  49f7d9                  NEG R9
00d2ee8c  49c1f93f                SAR R9,0x3f
00d2ee90  4183e101                AND R9D,0x1
00d2ee94  4c01ca                  ADD RDX,R9
00d2ee97  49ffc8                  DEC R8
00d2ee9a  4d85c0                  TEST R8,R8
00d2ee9d  7414                    JZ 0x00d2eeb3
00d2ee9f  460fb64c02ff            MOVZX R9D,byte ptr [RDX + R8*0x1 + -0x1]
00d2eea5  4180f90a                CMP R9B,0xa
00d2eea9  7508                    JNZ 0x00d2eeb3
00d2eeab  49ffc8                  DEC R8
00d2eeae  eb03                    JMP 0x00d2eeb3
00d2eeb0  4c89d2                  MOV RDX,R10
00d2eeb3  4d85c0                  TEST R8,R8
00d2eeb6  770a                    JA 0x00d2eec2
00d2eeb8  31f6                    XOR ESI,ESI
00d2eeba  31ff                    XOR EDI,EDI
00d2eebc  4531c9                  XOR R9D,R9D
00d2eebf  90                      NOP
00d2eec0  eb39                    JMP 0x00d2eefb
00d2eec2  4c89442458              MOV qword ptr [RSP + 0x58],R8
00d2eec7  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00d2eecf  31c0                    XOR EAX,EAX
00d2eed1  4c89c3                  MOV RBX,R8
00d2eed4  31c9                    XOR ECX,ECX
00d2eed6  4889df                  MOV RDI,RBX
00d2eed9  488d3520b92000          LEA RSI,[0xf3a800]
00d2eee0  e8fb6772ff              CALL 0x004556e0
00d2eee5  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d2eeed  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d2eef2  4889c6                  MOV RSI,RAX
00d2eef5  4889cf                  MOV RDI,RCX
00d2eef8  4989d9                  MOV R9,RBX
00d2eefb  4889bc24b0000000        MOV qword ptr [RSP + 0xb0],RDI
00d2ef03  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00d2ef0b  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d2ef13  4889f0                  MOV RAX,RSI
00d2ef16  4889d3                  MOV RBX,RDX
00d2ef19  4c89c1                  MOV RCX,R8
00d2ef1c  0f1f4000                NOP dword ptr [RAX]
00d2ef20  e83b5b74ff              CALL 0x00474a60
00d2ef25  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d2ef2d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2ef35  48895020                MOV qword ptr [RAX + 0x20],RDX
00d2ef39  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d2ef41  48895028                MOV qword ptr [RAX + 0x28],RDX
00d2ef45  833d94a6560100          CMP dword ptr [0x022995e0],0x0
00d2ef4c  750a                    JNZ 0x00d2ef58
00d2ef4e  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ef56  eb18                    JMP 0x00d2ef70
00d2ef58  e8634d74ff              CALL 0x00473cc0
00d2ef5d  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00d2ef65  4d8903                  MOV qword ptr [R11],R8
00d2ef68  4c8b4818                MOV R9,qword ptr [RAX + 0x18]
00d2ef6c  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d2ef70  4c894018                MOV qword ptr [RAX + 0x18],R8
00d2ef74  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d2ef7c  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d2ef84  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d2ef8c  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d2ef94  e9c0f6ffff              JMP 0x00d2e659
00d2ef99  c64424470a              MOV byte ptr [RSP + 0x47],0xa
00d2ef9e  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2efa6  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d2efaa  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d2efae  488b7030                MOV RSI,qword ptr [RAX + 0x30]
00d2efb2  4885c9                  TEST RCX,RCX
00d2efb5  7504                    JNZ 0x00d2efbb
00d2efb7  31db                    XOR EBX,EBX
00d2efb9  eb55                    JMP 0x00d2f010
00d2efbb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d2efc0  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00d2efc8  4889542478              MOV qword ptr [RSP + 0x78],RDX
00d2efcd  4829ca                  SUB RDX,RCX
00d2efd0  48ffc2                  INC RDX
00d2efd3  48f7da                  NEG RDX
00d2efd6  48c1fa3f                SAR RDX,0x3f
00d2efda  4c8d41ff                LEA R8,[RCX + -0x1]
00d2efde  4c21c2                  AND RDX,R8
00d2efe1  488d0432                LEA RAX,[RDX + RSI*0x1]
00d2efe5  488d5c2447              LEA RBX,[RSP + 0x47]
00d2efea  b901000000              MOV ECX,0x1
00d2efef  e88c876dff              CALL 0x00407780
00d2eff4  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d2eff9  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d2effe  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00d2f006  89c3                    MOV EBX,EAX
00d2f008  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d2f010  84db                    TEST BL,BL
00d2f012  7415                    JZ 0x00d2f029
00d2f014  48ffc9                  DEC RCX
00d2f017  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d2f020  4839ca                  CMP RDX,RCX
00d2f023  0f8280010000            JC 0x00d2f1a9
00d2f029  48894838                MOV qword ptr [RAX + 0x38],RCX
00d2f02d  48895040                MOV qword ptr [RAX + 0x40],RDX
00d2f031  833da8a5560100          CMP dword ptr [0x022995e0],0x0
00d2f038  7410                    JZ 0x00d2f04a
00d2f03a  e8814c74ff              CALL 0x00473cc0
00d2f03f  498933                  MOV qword ptr [R11],RSI
00d2f042  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d2f046  49895308                MOV qword ptr [R11 + 0x8],RDX
00d2f04a  48897030                MOV qword ptr [RAX + 0x30],RSI
00d2f04e  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d2f056  80ba9000000000          CMP byte ptr [RDX + 0x90],0x0
00d2f05d  0f1f00                  NOP dword ptr [RAX]
00d2f060  0f8427010000            JZ 0x00d2f18d
00d2f066  488b155b2c5301          MOV RDX,qword ptr [0x02261cc8]
00d2f06d  83ba40010000ff          CMP dword ptr [RDX + 0x140],-0x1
00d2f074  751c                    JNZ 0x00d2f092
00d2f076  488d1449                LEA RDX,[RCX + RCX*0x2]
00d2f07a  4889d6                  MOV RSI,RDX
00d2f07d  48d1e2                  SHL RDX,0x1
00d2f080  48c1fa3f                SAR RDX,0x3f
00d2f084  48c1ea3d                SHR RDX,0x3d
00d2f088  488d1472                LEA RDX,[RDX + RSI*0x2]
00d2f08c  48c1fa03                SAR RDX,0x3
00d2f090  eb08                    JMP 0x00d2f09a
00d2f092  48c1e902                SHR RCX,0x2
00d2f096  488d1449                LEA RDX,[RCX + RCX*0x2]
00d2f09a  4889542460              MOV qword ptr [RSP + 0x60],RDX
00d2f09f  488d055ab72000          LEA RAX,[0xf3a800]
00d2f0a6  4889d3                  MOV RBX,RDX
00d2f0a9  4889d9                  MOV RCX,RBX
00d2f0ac  e84f6572ff              CALL 0x00455600
00d2f0b1  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d2f0b9  488b15082c5301          MOV RDX,qword ptr [0x02261cc8]
00d2f0c0  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d2f0c8  488b7e30                MOV RDI,qword ptr [RSI + 0x30]
00d2f0cc  4c8b4638                MOV R8,qword ptr [RSI + 0x38]
00d2f0d0  4c8b4e40                MOV R9,qword ptr [RSI + 0x40]
00d2f0d4  4889c3                  MOV RBX,RAX
00d2f0d7  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d2f0dc  4889d0                  MOV RAX,RDX
00d2f0df  4889fa                  MOV RDX,RDI
00d2f0e2  4889cf                  MOV RDI,RCX
00d2f0e5  4889d6                  MOV RSI,RDX
00d2f0e8  e853d078ff              CALL 0x004bc140
00d2f0ed  4885db                  TEST RBX,RBX
00d2f0f0  7450                    JZ 0x00d2f142
00d2f0f2  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d2f0fa  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d2f103  7404                    JZ 0x00d2f109
00d2f105  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d2f109  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00d2f111  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d2f119  488d05d67b3e00          LEA RAX,[0x1116cf6]
00d2f120  bb22000000              MOV EBX,0x22
00d2f125  488d8c2418010000        LEA RCX,[RSP + 0x118]
00d2f12d  bf01000000              MOV EDI,0x1
00d2f132  4889fe                  MOV RSI,RDI
00d2f135  e8c6e17cff              CALL 0x004fd300
00d2f13a  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d2f142  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d2f147  4839d0                  CMP RAX,RDX
00d2f14a  7755                    JA 0x00d2f1a1
00d2f14c  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d2f154  48894638                MOV qword ptr [RSI + 0x38],RAX
00d2f158  48895640                MOV qword ptr [RSI + 0x40],RDX
00d2f15c  833d7da4560100          CMP dword ptr [0x022995e0],0x0
00d2f163  750a                    JNZ 0x00d2f16f
00d2f165  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d2f16d  eb18                    JMP 0x00d2f187
00d2f16f  e84c4b74ff              CALL 0x00473cc0
00d2f174  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d2f17c  498913                  MOV qword ptr [R11],RDX
00d2f17f  488b7e30                MOV RDI,qword ptr [RSI + 0x30]
00d2f183  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d2f187  48895630                MOV qword ptr [RSI + 0x30],RDX
00d2f18b  eb03                    JMP 0x00d2f190
00d2f18d  4889c6                  MOV RSI,RAX
00d2f190  4889f0                  MOV RAX,RSI
00d2f193  31db                    XOR EBX,EBX
00d2f195  31c9                    XOR ECX,ECX
00d2f197  4881c428010000          ADD RSP,0x128
00d2f19e  5d                      POP RBP
00d2f19f  90                      NOP
00d2f1a0  c3                      RET
00d2f1a1  4889c1                  MOV RCX,RAX
00d2f1a4  e8374f74ff              CALL 0x004740e0
00d2f1a9  e8324f74ff              CALL 0x004740e0
00d2f1ae  4c89c9                  MOV RCX,R9
00d2f1b1  e82a4f74ff              CALL 0x004740e0
00d2f1b7  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f1bc  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2f1c1  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2f1c6  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2f1cb  e8102c74ff              CALL 0x00471de0
00d2f1d0  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f1d5  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2f1da  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2f1df  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2f1e4  e9b7f3ffff              JMP 0x00d2e5a0
