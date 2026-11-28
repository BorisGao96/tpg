// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSearchKeywordsResult
// function_id: FUNC-0xe9ba60
// entry: 0xe9ba60  body_end(excl): 0xe9d0a4
// instructions: 1092

00e9ba60  4c8da42460fdffff        LEA R12,[RSP + -0x2a0]
00e9ba68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9ba6c  0f86d5150000            JBE 0x00e9d047
00e9ba72  55                      PUSH RBP
00e9ba73  4889e5                  MOV RBP,RSP
00e9ba76  4881ec18030000          SUB RSP,0x318
00e9ba7d  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e9ba85  48899c2488040000        MOV qword ptr [RSP + 0x488],RBX
00e9ba8d  48898c2490040000        MOV qword ptr [RSP + 0x490],RCX
00e9ba95  4889bc2498040000        MOV qword ptr [RSP + 0x498],RDI
00e9ba9d  4889b424a0040000        MOV qword ptr [RSP + 0x4a0],RSI
00e9baa5  488d05b42d1e00          LEA RAX,[0x107e860]
00e9baac  e8cf6857ff              CALL 0x00412380
00e9bab1  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e9bab9  488dbc2438020000        LEA RDI,[RSP + 0x238]
00e9bac1  488d3548b2c600          LEA RSI,[0x1b06d10]
00e9bac8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9bacd  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9bad2  e8078c5dff              CALL 0x004746de
00e9bad7  488b6d00                MOV RBP,qword ptr [RBP]
00e9badb  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e9bae3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e9baea  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e9baf2  ffd2                    CALL RDX
00e9baf4  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e9baf8  488d1de4122600          LEA RBX,[0x10fcde3]
00e9baff  b90f000000              MOV ECX,0xf
00e9bb04  e8b7308aff              CALL 0x0073ebc0
00e9bb09  90                      NOP
00e9bb0a  488d0de71ec500          LEA RCX,[0x1aed9f8]
00e9bb11  bf01000000              MOV EDI,0x1
00e9bb16  31f6                    XOR ESI,ESI
00e9bb18  49c7c0ffffffff          MOV R8,-0x1
00e9bb1f  90                      NOP
00e9bb20  e81b5c67ff              CALL 0x00511740
00e9bb25  4885db                  TEST RBX,RBX
00e9bb28  7409                    JZ 0x00e9bb33
00e9bb2a  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e9bb2e  4c8b00                  MOV R8,qword ptr [RAX]
00e9bb31  eb05                    JMP 0x00e9bb38
00e9bb33  31d2                    XOR EDX,EDX
00e9bb35  4531c0                  XOR R8D,R8D
00e9bb38  4c8b8c2480040000        MOV R9,qword ptr [RSP + 0x480]
00e9bb40  4d8b91a8000000          MOV R10,qword ptr [R9 + 0xa8]
00e9bb47  498b81b0000000          MOV RAX,qword ptr [R9 + 0xb0]
00e9bb4e  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e9bb52  488b9c2488040000        MOV RBX,qword ptr [RSP + 0x488]
00e9bb5a  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e9bb62  4c89c7                  MOV RDI,R8
00e9bb65  4889d6                  MOV RSI,RDX
00e9bb68  41ffd2                  CALL R10
00e9bb6b  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e9bb73  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e9bb78  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e9bb80  4c8b842440030000        MOV R8,qword ptr [RSP + 0x340]
00e9bb88  4c898424b8000000        MOV qword ptr [RSP + 0xb8],R8
00e9bb90  31c9                    XOR ECX,ECX
00e9bb92  31f6                    XOR ESI,ESI
00e9bb94  31ff                    XOR EDI,EDI
00e9bb96  4531c9                  XOR R9D,R9D
00e9bb99  4c8d542448              LEA R10,[RSP + 0x48]
00e9bb9e  4531db                  XOR R11D,R11D
00e9bba1  eb0d                    JMP 0x00e9bbb0
00e9bba3  4883c270                ADD RDX,0x70
00e9bba7  48ffc1                  INC RCX
00e9bbaa  4c89ee                  MOV RSI,R13
00e9bbad  4c89e7                  MOV RDI,R12
00e9bbb0  4c898c2490000000        MOV qword ptr [RSP + 0x90],R9
00e9bbb8  4c899c2488000000        MOV qword ptr [RSP + 0x88],R11
00e9bbc0  4c89942400010000        MOV qword ptr [RSP + 0x100],R10
00e9bbc8  4c39c1                  CMP RCX,R8
00e9bbcb  0f8d16020000            JGE 0x00e9bde7
00e9bbd1  4989fc                  MOV R12,RDI
00e9bbd4  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00e9bbdc  4989f5                  MOV R13,RSI
00e9bbdf  4889d6                  MOV RSI,RDX
00e9bbe2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9bbe7  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9bbec  e8ed8a5dff              CALL 0x004746de
00e9bbf1  488b6d00                MOV RBP,qword ptr [RBP]
00e9bbf5  4c8bbc24b0020000        MOV R15,qword ptr [RSP + 0x2b0]
00e9bbfd  488bb424a8020000        MOV RSI,qword ptr [RSP + 0x2a8]
00e9bc05  4983ff06                CMP R15,0x6
00e9bc09  751f                    JNZ 0x00e9bc2a
00e9bc0b  813e73797374            CMP dword ptr [RSI],0x74737973
00e9bc11  7517                    JNZ 0x00e9bc2a
00e9bc13  66817e04656d            CMP word ptr [RSI + 0x4],0x6d65
00e9bc19  750f                    JNZ 0x00e9bc2a
00e9bc1b  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9bc25  e979ffffff              JMP 0x00e9bba3
00e9bc2a  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e9bc32  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e9bc3a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e9bc40  4983ff04                CMP R15,0x4
00e9bc44  0f85ab000000            JNZ 0x00e9bcf5
00e9bc4a  813e75736572            CMP dword ptr [RSI],0x72657375
00e9bc50  0f859f000000            JNZ 0x00e9bcf5
00e9bc56  4c8ba424b8020000        MOV R12,qword ptr [RSP + 0x2b8]
00e9bc5e  6690                    NOP
00e9bc60  4d85e4                  TEST R12,R12
00e9bc63  747e                    JZ 0x00e9bce3
00e9bc65  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e9bc6a  4c8bbc24c0020000        MOV R15,qword ptr [RSP + 0x2c0]
00e9bc72  4181fdb8cd7807          CMP R13D,0x778cdb8
00e9bc79  7447                    JZ 0x00e9bcc2
00e9bc7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9bc80  4181fd76de990d          CMP R13D,0xd99de76
00e9bc87  7530                    JNZ 0x00e9bcb9
00e9bc89  4c8d2d50e30800          LEA R13,[0xf29fe0]
00e9bc90  4d39ec                  CMP R12,R13
00e9bc93  7555                    JNZ 0x00e9bcea
00e9bc95  4d8b27                  MOV R12,qword ptr [R15]
00e9bc98  4d8b7f08                MOV R15,qword ptr [R15 + 0x8]
00e9bc9c  4c89bc24a8000000        MOV qword ptr [RSP + 0xa8],R15
00e9bca4  31f6                    XOR ESI,ESI
00e9bca6  31ff                    XOR EDI,EDI
00e9bca8  31f6                    XOR ESI,ESI
00e9bcaa  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00e9bcb2  31f6                    XOR ESI,ESI
00e9bcb4  e927110000              JMP 0x00e9cde0
00e9bcb9  4c8d2d20e30800          LEA R13,[0xf29fe0]
00e9bcc0  eb28                    JMP 0x00e9bcea
00e9bcc2  4c8d2df7e70900          LEA R13,[0xf3a4c0]
00e9bcc9  4d39ec                  CMP R12,R13
00e9bccc  750c                    JNZ 0x00e9bcda
00e9bcce  4d8b6708                MOV R12,qword ptr [R15 + 0x8]
00e9bcd2  4d8b3f                  MOV R15,qword ptr [R15]
00e9bcd5  e96e100000              JMP 0x00e9cd48
00e9bcda  4c8d2dffe20800          LEA R13,[0xf29fe0]
00e9bce1  eb07                    JMP 0x00e9bcea
00e9bce3  4c8d2df6e20800          LEA R13,[0xf29fe0]
00e9bcea  4531e4                  XOR R12D,R12D
00e9bced  4531ff                  XOR R15D,R15D
00e9bcf0  e953100000              JMP 0x00e9cd48
00e9bcf5  4983ff09                CMP R15,0x9
00e9bcf9  0f85d9000000            JNZ 0x00e9bdd8
00e9bcff  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9bd09  4c393e                  CMP qword ptr [RSI],R15
00e9bd0c  0f8591feffff            JNZ 0x00e9bba3
00e9bd12  807e0874                CMP byte ptr [RSI + 0x8],0x74
00e9bd16  0f8587feffff            JNZ 0x00e9bba3
00e9bd1c  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e9bd24  4885f6                  TEST RSI,RSI
00e9bd27  0f84a2000000            JZ 0x00e9bdcf
00e9bd2d  8b7e10                  MOV EDI,dword ptr [RSI + 0x10]
00e9bd30  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e9bd38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e9bd40  81ffb8cd7807            CMP EDI,0x778cdb8
00e9bd46  7456                    JZ 0x00e9bd9e
00e9bd48  81ff76de990d            CMP EDI,0xd99de76
00e9bd4e  7545                    JNZ 0x00e9bd95
00e9bd50  4c8d3d89e20800          LEA R15,[0xf29fe0]
00e9bd57  4c39fe                  CMP RSI,R15
00e9bd5a  7564                    JNZ 0x00e9bdc0
00e9bd5c  4c89ac24a8000000        MOV qword ptr [RSP + 0xa8],R13
00e9bd64  4c89a42440010000        MOV qword ptr [RSP + 0x140],R12
00e9bd6c  488b33                  MOV RSI,qword ptr [RBX]
00e9bd6f  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00e9bd73  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e9bd7b  31ff                    XOR EDI,EDI
00e9bd7d  31ff                    XOR EDI,EDI
00e9bd7f  48897c2470              MOV qword ptr [RSP + 0x70],RDI
00e9bd84  31ff                    XOR EDI,EDI
00e9bd86  4889bc24e8000000        MOV qword ptr [RSP + 0xe8],RDI
00e9bd8e  31ff                    XOR EDI,EDI
00e9bd90  e93e0d0000              JMP 0x00e9cad3
00e9bd95  4c8d3d44e20800          LEA R15,[0xf29fe0]
00e9bd9c  eb22                    JMP 0x00e9bdc0
00e9bd9e  4c8d3d1be70900          LEA R15,[0xf3a4c0]
00e9bda5  4c39fe                  CMP RSI,R15
00e9bda8  750f                    JNZ 0x00e9bdb9
00e9bdaa  488b7308                MOV RSI,qword ptr [RBX + 0x8]
00e9bdae  488b1b                  MOV RBX,qword ptr [RBX]
00e9bdb1  4889df                  MOV RDI,RBX
00e9bdb4  e90f0c0000              JMP 0x00e9c9c8
00e9bdb9  4c8d3d20e20800          LEA R15,[0xf29fe0]
00e9bdc0  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e9bdc5  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9bdcf  31f6                    XOR ESI,ESI
00e9bdd1  31ff                    XOR EDI,EDI
00e9bdd3  e9f00b0000              JMP 0x00e9c9c8
00e9bdd8  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9bde2  e9bcfdffff              JMP 0x00e9bba3
00e9bde7  4c89d0                  MOV RAX,R10
00e9bdea  4c89db                  MOV RBX,R11
00e9bded  4c89c9                  MOV RCX,R9
00e9bdf0  488d3d011bc500          LEA RDI,[0x1aed8f8]
00e9bdf7  be01000000              MOV ESI,0x1
00e9bdfc  0f1f4000                NOP dword ptr [RAX]
00e9be00  e83b6167ff              CALL 0x00511f40
00e9be05  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9be0d  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9be15  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e9be1d  eb69                    JMP 0x00e9be88
00e9be1f  48ffc9                  DEC RCX
00e9be22  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e9be2a  498d58ff                LEA RBX,[R8 + -0x1]
00e9be2e  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e9be36  4989c8                  MOV R8,RCX
00e9be39  49f7d8                  NEG R8
00e9be3c  49c1f83f                SAR R8,0x3f
00e9be40  4183e010                AND R8D,0x10
00e9be44  4a8d0402                LEA RAX,[RDX + R8*0x1]
00e9be48  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e9be50  488d3da11ac500          LEA RDI,[0x1aed8f8]
00e9be57  be01000000              MOV ESI,0x1
00e9be5c  0f1f4000                NOP dword ptr [RAX]
00e9be60  e8db6067ff              CALL 0x00511f40
00e9be65  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9be6d  4c8b842490000000        MOV R8,qword ptr [RSP + 0x90]
00e9be75  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00e9be7d  4d89c8                  MOV R8,R9
00e9be80  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9be88  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e9be90  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9be98  4983f801                CMP R8,0x1
00e9be9c  7f04                    JG 0x00e9bea2
00e9be9e  31f6                    XOR ESI,ESI
00e9bea0  eb50                    JMP 0x00e9bef2
00e9bea2  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e9beaa  4c89842488000000        MOV qword ptr [RSP + 0x88],R8
00e9beb2  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e9beba  e861d05cff              CALL 0x00468f20
00e9bebf  483d581b0000            CMP RAX,0x1b58
00e9bec5  0f9fc1                  SETG CL
00e9bec8  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e9bed0  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e9bed8  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e9bee0  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e9bee8  89ce                    MOV ESI,ECX
00e9beea  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9bef2  4084f6                  TEST SIL,SIL
00e9bef5  7418                    JZ 0x00e9bf0f
00e9bef7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9bf00  4983f801                CMP R8,0x1
00e9bf04  0f8315ffffff            JNC 0x00e9be1f
00e9bf0a  e9ad0a0000              JMP 0x00e9c9bc
00e9bf0f  e8ecc363ff              CALL 0x004d8300
00e9bf14  e8a7ab63ff              CALL 0x004d6ac0
00e9bf19  488d8880510100          LEA RCX,[RAX + 0x15180]
00e9bf20  48d1e9                  SHR RCX,0x1
00e9bf23  4889c2                  MOV RDX,RAX
00e9bf26  48b8645578a799bcebdd    MOV RAX,-0x221443665887aa9c
00e9bf30  4889d3                  MOV RBX,RDX
00e9bf33  48f7e1                  MUL RCX
00e9bf36  48c1ea12                SHR RDX,0x12
00e9bf3a  4869c2803a0900          IMUL RAX,RDX,0x93a80
00e9bf41  4829c3                  SUB RBX,RAX
00e9bf44  488d8380510100          LEA RAX,[RBX + 0x15180]
00e9bf4b  4889c1                  MOV RCX,RAX
00e9bf4e  48b8b74a897206452ec2    MOV RAX,-0x3dd1baf98d76b549
00e9bf58  48f7e9                  IMUL RCX
00e9bf5b  488d0413                LEA RAX,[RBX + RDX*0x1]
00e9bf5f  488d8080510100          LEA RAX,[RAX + 0x15180]
00e9bf66  48c1f810                SAR RAX,0x10
00e9bf6a  48c1f93f                SAR RCX,0x3f
00e9bf6e  4829c8                  SUB RAX,RCX
00e9bf71  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e9bf79  e882c363ff              CALL 0x004d8300
00e9bf7e  488d3db45b2600          LEA RDI,[0x1101b39]
00e9bf85  be13000000              MOV ESI,0x13
00e9bf8a  e8d12963ff              CALL 0x004ce960
00e9bf8f  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e9bf97  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9bfa0  4883f907                CMP RCX,0x7
00e9bfa4  0f83050a0000            JNC 0x00e9c9af
00e9bfaa  48c1e104                SHL RCX,0x4
00e9bfae  4c8b840c38020000        MOV R8,qword ptr [RSP + RCX*0x1 + 0x238]
00e9bfb6  4c8b8c0c40020000        MOV R9,qword ptr [RSP + RCX*0x1 + 0x240]
00e9bfbe  4889d9                  MOV RCX,RBX
00e9bfc1  488d3d904ec500          LEA RDI,[0x1af0e58]
00e9bfc8  be01000000              MOV ESI,0x1
00e9bfcd  4889c3                  MOV RBX,RAX
00e9bfd0  31c0                    XOR EAX,EAX
00e9bfd2  e849d55bff              CALL 0x00459520
00e9bfd7  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e9bfdf  488d7fd0                LEA RDI,[RDI + -0x30]
00e9bfe3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9bfe8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9bfed  e89e835dff              CALL 0x00474390
00e9bff2  488b6d00                MOV RBP,qword ptr [RBP]
00e9bff6  488d15d65f2600          LEA RDX,[0x1101fd3]
00e9bffd  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e9c005  48c784249001000013000000  MOV qword ptr [RSP + 0x190],0x13
00e9c011  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e9c019  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e9c021  488b942498040000        MOV RDX,qword ptr [RSP + 0x498]
00e9c029  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e9c031  488b9424a0040000        MOV RDX,qword ptr [RSP + 0x4a0]
00e9c039  48899424b0010000        MOV qword ptr [RSP + 0x1b0],RDX
00e9c041  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e9c049  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e9c051  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e9c056  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e9c05e  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e9c066  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e9c06e  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e9c076  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00e9c07e  488d05bbae1400          LEA RAX,[0xfe6f40]
00e9c085  488d9c2488010000        LEA RBX,[RSP + 0x188]
00e9c08d  e82e3a57ff              CALL 0x0040fac0
00e9c092  4889c3                  MOV RBX,RAX
00e9c095  488d05a4ae1400          LEA RAX,[0xfe6f40]
00e9c09c  0f1f4000                NOP dword ptr [RAX]
00e9c0a0  e8bb5b68ff              CALL 0x00521c60
00e9c0a5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e9c0ad  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e9c0b2  488d0507610b00          LEA RAX,[0xf521c0]
00e9c0b9  e8c26257ff              CALL 0x00412380
00e9c0be  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e9c0c6  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e9c0ce  488d153d642500          LEA RDX,[0x10f2512]
00e9c0d5  488910                  MOV qword ptr [RAX],RDX
00e9c0d8  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9c0e0  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9c0e5  31c0                    XOR EAX,EAX
00e9c0e7  e814d75bff              CALL 0x00459800
00e9c0ec  e82f3c57ff              CALL 0x0040fd20
00e9c0f1  488d15c8e30900          LEA RDX,[0xf3a4c0]
00e9c0f8  4c8b942438010000        MOV R10,qword ptr [RSP + 0x138]
00e9c100  49895210                MOV qword ptr [R10 + 0x10],RDX
00e9c104  833dd5d43f0100          CMP dword ptr [0x022995e0],0x0
00e9c10b  7410                    JZ 0x00e9c11d
00e9c10d  e8ae7b5dff              CALL 0x00473cc0
00e9c112  498903                  MOV qword ptr [R11],RAX
00e9c115  498b7218                MOV RSI,qword ptr [R10 + 0x18]
00e9c119  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9c11d  49894218                MOV qword ptr [R10 + 0x18],RAX
00e9c121  49c7427804000000        MOV qword ptr [R10 + 0x78],0x4
00e9c129  833db0d43f0100          CMP dword ptr [0x022995e0],0x0
00e9c130  740c                    JZ 0x00e9c13e
00e9c132  498b7270                MOV RSI,qword ptr [R10 + 0x70]
00e9c136  e8657b5dff              CALL 0x00473ca0
00e9c13b  498933                  MOV qword ptr [R11],RSI
00e9c13e  488d150ee42400          LEA RDX,[0x10ea553]
00e9c145  49895270                MOV qword ptr [R10 + 0x70],RDX
00e9c149  31c0                    XOR EAX,EAX
00e9c14b  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9c153  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e9c158  e8a3d65bff              CALL 0x00459800
00e9c15d  0f1f00                  NOP dword ptr [RAX]
00e9c160  e8bb3b57ff              CALL 0x0040fd20
00e9c165  488d1554e30900          LEA RDX,[0xf3a4c0]
00e9c16c  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e9c174  48899680000000          MOV qword ptr [RSI + 0x80],RDX
00e9c17b  833d5ed43f0100          CMP dword ptr [0x022995e0],0x0
00e9c182  7413                    JZ 0x00e9c197
00e9c184  e8377b5dff              CALL 0x00473cc0
00e9c189  498903                  MOV qword ptr [R11],RAX
00e9c18c  488bbe88000000          MOV RDI,qword ptr [RSI + 0x88]
00e9c193  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e9c197  48898688000000          MOV qword ptr [RSI + 0x88],RAX
00e9c19e  4889f0                  MOV RAX,RSI
00e9c1a1  bb02000000              MOV EBX,0x2
00e9c1a6  4889d9                  MOV RCX,RBX
00e9c1a9  e8123c57ff              CALL 0x0040fdc0
00e9c1ae  4889c3                  MOV RBX,RAX
00e9c1b1  488d05e8c40800          LEA RAX,[0xf286a0]
00e9c1b8  e8a35a68ff              CALL 0x00521c60
00e9c1bd  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00e9c1c6  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e9c1cf  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00e9c1d8  488d15d4f02600          LEA RDX,[0x110b2b3]
00e9c1df  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00e9c1e7  48c78424680100001a000000  MOV qword ptr [RSP + 0x168],0x1a
00e9c1f3  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e9c1fb  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e9c203  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e9c20b  488d05aeaf1400          LEA RAX,[0xfe71c0]
00e9c212  488d9c2460010000        LEA RBX,[RSP + 0x160]
00e9c21a  e8a13857ff              CALL 0x0040fac0
00e9c21f  4889c3                  MOV RBX,RAX
00e9c222  488d0597af1400          LEA RAX,[0xfe71c0]
00e9c229  e8325a68ff              CALL 0x00521c60
00e9c22e  4885ff                  TEST RDI,RDI
00e9c231  0f84c3000000            JZ 0x00e9c2fa
00e9c237  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e9c23b  4889f0                  MOV RAX,RSI
00e9c23e  6690                    NOP
00e9c240  ffd1                    CALL RCX
00e9c242  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e9c24a  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e9c252  488d05c7000b00          LEA RAX,[0xf4c320]
00e9c259  e8226157ff              CALL 0x00412380
00e9c25e  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e9c266  488d0d53e20900          LEA RCX,[0xf3a4c0]
00e9c26d  488908                  MOV qword ptr [RAX],RCX
00e9c270  488d158959c500          LEA RDX,[0x1af1c00]
00e9c277  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9c27b  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e9c283  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e9c28b  e8903a57ff              CALL 0x0040fd20
00e9c290  488d0d29e20900          LEA RCX,[0xf3a4c0]
00e9c297  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e9c29f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9c2a3  833d36d33f0100          CMP dword ptr [0x022995e0],0x0
00e9c2aa  7410                    JZ 0x00e9c2bc
00e9c2ac  e80f7a5dff              CALL 0x00473cc0
00e9c2b1  498903                  MOV qword ptr [R11],RAX
00e9c2b4  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9c2b8  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9c2bc  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9c2c0  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c2c8  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c2d0  4889d1                  MOV RCX,RDX
00e9c2d3  bf02000000              MOV EDI,0x2
00e9c2d8  4889fe                  MOV RSI,RDI
00e9c2db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9c2e0  e8bbfbe7ff              CALL 0x00d1bea0
00e9c2e5  488d05d4ca3f01          LEA RAX,[0x2298dc0]
00e9c2ec  31db                    XOR EBX,EBX
00e9c2ee  4889d9                  MOV RCX,RBX
00e9c2f1  4881c418030000          ADD RSP,0x318
00e9c2f8  5d                      POP RBP
00e9c2f9  c3                      RET
00e9c2fa  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e9c302  4c8b9298000000          MOV R10,qword ptr [RDX + 0x98]
00e9c309  488b92a0000000          MOV RDX,qword ptr [RDX + 0xa0]
00e9c310  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e9c314  4889c7                  MOV RDI,RAX
00e9c317  4889de                  MOV RSI,RBX
00e9c31a  4989c8                  MOV R8,RCX
00e9c31d  4531c9                  XOR R9D,R9D
00e9c320  4889d0                  MOV RAX,RDX
00e9c323  488b9c2488040000        MOV RBX,qword ptr [RSP + 0x488]
00e9c32b  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e9c333  41ffd2                  CALL R10
00e9c336  4885ff                  TEST RDI,RDI
00e9c339  0f853b020000            JNZ 0x00e9c57a
00e9c33f  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e9c347  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e9c34c  488d3dcd920700          LEA RDI,[0xf15620]
00e9c353  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e9c35b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9c360  e89bf067ff              CALL 0x0051b400
00e9c365  4885c0                  TEST RAX,RAX
00e9c368  0f8561010000            JNZ 0x00e9c4cf
00e9c36e  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e9c376  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e9c37b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9c380  0f84a0000000            JZ 0x00e9c426
00e9c386  488d05d3ae1400          LEA RAX,[0xfe7260]
00e9c38d  e8ee5f57ff              CALL 0x00412380
00e9c392  48c7400800000000        MOV qword ptr [RAX + 0x8],0x0
00e9c39a  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e9c3a2  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e9c3a7  0f86f8050000            JBE 0x00e9c9a5
00e9c3ad  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e9c3b5  488b11                  MOV RDX,qword ptr [RCX]
00e9c3b8  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e9c3bc  0f1f4000                NOP dword ptr [RAX]
00e9c3c0  4d85c0                  TEST R8,R8
00e9c3c3  7458                    JZ 0x00e9c41d
00e9c3c5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e9c3c9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e9c3cd  4181f9b8cd7807          CMP R9D,0x778cdb8
00e9c3d4  742f                    JZ 0x00e9c405
00e9c3d6  4181f976de990d          CMP R9D,0xd99de76
00e9c3dd  753e                    JNZ 0x00e9c41d
00e9c3df  4c8d0dfadb0800          LEA R9,[0xf29fe0]
00e9c3e6  4d39c8                  CMP R8,R9
00e9c3e9  7532                    JNZ 0x00e9c41d
00e9c3eb  4c8b02                  MOV R8,qword ptr [RDX]
00e9c3ee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9c3f2  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e9c3fa  31c9                    XOR ECX,ECX
00e9c3fc  31db                    XOR EBX,EBX
00e9c3fe  31f6                    XOR ESI,ESI
00e9c400  e99c030000              JMP 0x00e9c7a1
00e9c405  488d35b4e00900          LEA RSI,[0xf3a4c0]
00e9c40c  4939f0                  CMP R8,RSI
00e9c40f  750c                    JNZ 0x00e9c41d
00e9c411  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e9c415  488b12                  MOV RDX,qword ptr [RDX]
00e9c418  e972010000              JMP 0x00e9c58f
00e9c41d  31ff                    XOR EDI,EDI
00e9c41f  31d2                    XOR EDX,EDX
00e9c421  e969010000              JMP 0x00e9c58f
00e9c426  488d05f3fe0a00          LEA RAX,[0xf4c320]
00e9c42d  e84e5f57ff              CALL 0x00412380
00e9c432  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e9c43a  488d0d7fe00900          LEA RCX,[0xf3a4c0]
00e9c441  488908                  MOV qword ptr [RAX],RCX
00e9c444  488d15f557c500          LEA RDX,[0x1af1c40]
00e9c44b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9c44f  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9c457  31c0                    XOR EAX,EAX
00e9c459  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9c45e  6690                    NOP
00e9c460  e89bd35bff              CALL 0x00459800
00e9c465  e8b63857ff              CALL 0x0040fd20
00e9c46a  488d0d4fe00900          LEA RCX,[0xf3a4c0]
00e9c471  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e9c479  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9c47d  833d5cd13f0100          CMP dword ptr [0x022995e0],0x0
00e9c484  7410                    JZ 0x00e9c496
00e9c486  e835785dff              CALL 0x00473cc0
00e9c48b  498903                  MOV qword ptr [R11],RAX
00e9c48e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9c492  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9c496  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9c49a  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c4a2  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c4aa  4889d1                  MOV RCX,RDX
00e9c4ad  bf02000000              MOV EDI,0x2
00e9c4b2  4889fe                  MOV RSI,RDI
00e9c4b5  e8e6f9e7ff              CALL 0x00d1bea0
00e9c4ba  488d05ffc83f01          LEA RAX,[0x2298dc0]
00e9c4c1  31db                    XOR EBX,EBX
00e9c4c3  4889d9                  MOV RCX,RBX
00e9c4c6  4881c418030000          ADD RSP,0x318
00e9c4cd  5d                      POP RBP
00e9c4ce  c3                      RET
00e9c4cf  488d054afe0a00          LEA RAX,[0xf4c320]
00e9c4d6  e8a55e57ff              CALL 0x00412380
00e9c4db  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e9c4e3  488d0dd6df0900          LEA RCX,[0xf3a4c0]
00e9c4ea  488908                  MOV qword ptr [RAX],RCX
00e9c4ed  488d151c57c500          LEA RDX,[0x1af1c10]
00e9c4f4  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9c4f8  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9c500  31c0                    XOR EAX,EAX
00e9c502  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9c507  e8f4d25bff              CALL 0x00459800
00e9c50c  e80f3857ff              CALL 0x0040fd20
00e9c511  488d0da8df0900          LEA RCX,[0xf3a4c0]
00e9c518  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e9c520  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9c524  833db5d03f0100          CMP dword ptr [0x022995e0],0x0
00e9c52b  7410                    JZ 0x00e9c53d
00e9c52d  e88e775dff              CALL 0x00473cc0
00e9c532  498903                  MOV qword ptr [R11],RAX
00e9c535  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9c539  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9c53d  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9c541  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c549  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c551  4889d1                  MOV RCX,RDX
00e9c554  bf02000000              MOV EDI,0x2
00e9c559  4889fe                  MOV RSI,RDI
00e9c55c  0f1f4000                NOP dword ptr [RAX]
00e9c560  e83bf9e7ff              CALL 0x00d1bea0
00e9c565  488d0554c83f01          LEA RAX,[0x2298dc0]
00e9c56c  31db                    XOR EBX,EBX
00e9c56e  4889d9                  MOV RCX,RBX
00e9c571  4881c418030000          ADD RSP,0x318
00e9c578  5d                      POP RBP
00e9c579  c3                      RET
00e9c57a  488d053fc83f01          LEA RAX,[0x2298dc0]
00e9c581  31db                    XOR EBX,EBX
00e9c583  4889d9                  MOV RCX,RBX
00e9c586  4881c418030000          ADD RSP,0x318
00e9c58d  5d                      POP RBP
00e9c58e  c3                      RET
00e9c58f  31c0                    XOR EAX,EAX
00e9c591  4889d3                  MOV RBX,RDX
00e9c594  4889f9                  MOV RCX,RDI
00e9c597  e824d45bff              CALL 0x004599c0
00e9c59c  488d3dfd270700          LEA RDI,[0xf0eda0]
00e9c5a3  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e9c5ab  e850ee67ff              CALL 0x0051b400
00e9c5b0  4885c0                  TEST RAX,RAX
00e9c5b3  0f8538010000            JNZ 0x00e9c6f1
00e9c5b9  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e9c5c1  4883791000              CMP qword ptr [RCX + 0x10],0x0
00e9c5c6  0f8592000000            JNZ 0x00e9c65e
00e9c5cc  488d054dfd0a00          LEA RAX,[0xf4c320]
00e9c5d3  e8a85d57ff              CALL 0x00412380
00e9c5d8  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e9c5e0  488d0dd9de0900          LEA RCX,[0xf3a4c0]
00e9c5e7  488908                  MOV qword ptr [RAX],RCX
00e9c5ea  488d153f56c500          LEA RDX,[0x1af1c30]
00e9c5f1  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9c5f5  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9c5fd  31c0                    XOR EAX,EAX
00e9c5ff  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9c604  e8f7d15bff              CALL 0x00459800
00e9c609  e8123757ff              CALL 0x0040fd20
00e9c60e  488d0dabde0900          LEA RCX,[0xf3a4c0]
00e9c615  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e9c61d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9c621  833db8cf3f0100          CMP dword ptr [0x022995e0],0x0
00e9c628  7410                    JZ 0x00e9c63a
00e9c62a  e891765dff              CALL 0x00473cc0
00e9c62f  498903                  MOV qword ptr [R11],RAX
00e9c632  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9c636  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9c63a  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9c63e  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c646  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c64e  4889d1                  MOV RCX,RDX
00e9c651  bf02000000              MOV EDI,0x2
00e9c656  4889fe                  MOV RSI,RDI
00e9c659  e842f8e7ff              CALL 0x00d1bea0
00e9c65e  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c666  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c66e  e84daee7ff              CALL 0x00d174c0
00e9c673  84c0                    TEST AL,AL
00e9c675  755d                    JNZ 0x00e9c6d4
00e9c677  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e9c67f  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e9c683  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e9c687  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e9c68b  488d3d8e17c500          LEA RDI,[0x1aede20]
00e9c692  be01000000              MOV ESI,0x1
00e9c697  e8a45867ff              CALL 0x00511f40
00e9c69c  0f1f4000                NOP dword ptr [RAX]
00e9c6a0  e87b3657ff              CALL 0x0040fd20
00e9c6a5  488b942488040000        MOV RDX,qword ptr [RSP + 0x488]
00e9c6ad  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e9c6b4  488d1dc0ea2600          LEA RBX,[0x110b17b]
00e9c6bb  b91a000000              MOV ECX,0x1a
00e9c6c0  488d3df9dd0900          LEA RDI,[0xf3a4c0]
00e9c6c7  4889c6                  MOV RSI,RAX
00e9c6ca  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e9c6d2  ffd2                    CALL RDX
00e9c6d4  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e9c6dc  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e9c6e0  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e9c6e4  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e9c6e8  4881c418030000          ADD RSP,0x318
00e9c6ef  5d                      POP RBP
00e9c6f0  c3                      RET
00e9c6f1  488d0528fc0a00          LEA RAX,[0xf4c320]
00e9c6f8  e8835c57ff              CALL 0x00412380
00e9c6fd  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e9c705  488d0db4dd0900          LEA RCX,[0xf3a4c0]
00e9c70c  488908                  MOV qword ptr [RAX],RCX
00e9c70f  488d150a55c500          LEA RDX,[0x1af1c20]
00e9c716  48895008                MOV qword ptr [RAX + 0x8],RDX
00e9c71a  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9c722  31c0                    XOR EAX,EAX
00e9c724  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9c729  e8d2d05bff              CALL 0x00459800
00e9c72e  e8ed3557ff              CALL 0x0040fd20
00e9c733  488d0d86dd0900          LEA RCX,[0xf3a4c0]
00e9c73a  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e9c742  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9c746  833d93ce3f0100          CMP dword ptr [0x022995e0],0x0
00e9c74d  7410                    JZ 0x00e9c75f
00e9c74f  e86c755dff              CALL 0x00473cc0
00e9c754  498903                  MOV qword ptr [R11],RAX
00e9c757  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9c75b  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9c75f  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9c763  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00e9c76b  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00e9c773  4889d1                  MOV RCX,RDX
00e9c776  bf02000000              MOV EDI,0x2
00e9c77b  4889fe                  MOV RSI,RDI
00e9c77e  6690                    NOP
00e9c780  e81bf7e7ff              CALL 0x00d1bea0
00e9c785  488d0534c63f01          LEA RAX,[0x2298dc0]
00e9c78c  31db                    XOR EBX,EBX
00e9c78e  4889d9                  MOV RCX,RBX
00e9c791  4881c418030000          ADD RSP,0x318
00e9c798  5d                      POP RBP
00e9c799  c3                      RET
00e9c79a  4983c010                ADD R8,0x10
00e9c79e  48ffc1                  INC RCX
00e9c7a1  4839d1                  CMP RCX,RDX
00e9c7a4  0f8d27010000            JGE 0x00e9c8d1
00e9c7aa  4d8b08                  MOV R9,qword ptr [R8]
00e9c7ad  4d85c9                  TEST R9,R9
00e9c7b0  0f840f010000            JZ 0x00e9c8c5
00e9c7b6  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e9c7be  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e9c7c6  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e9c7ca  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e9c7ce  4181fab8cd7807          CMP R10D,0x778cdb8
00e9c7d5  7569                    JNZ 0x00e9c840
00e9c7d7  4c8d15e2dc0900          LEA R10,[0xf3a4c0]
00e9c7de  6690                    NOP
00e9c7e0  4d39d1                  CMP R9,R10
00e9c7e3  7546                    JNZ 0x00e9c82b
00e9c7e5  498b3b                  MOV RDI,qword ptr [R11]
00e9c7e8  498b5308                MOV RDX,qword ptr [R11 + 0x8]
00e9c7ec  31c0                    XOR EAX,EAX
00e9c7ee  4889d9                  MOV RCX,RBX
00e9c7f1  4889f3                  MOV RBX,RSI
00e9c7f4  4889d6                  MOV RSI,RDX
00e9c7f7  e884cc5bff              CALL 0x00459480
00e9c7fc  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9c804  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9c80c  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e9c814  4c8d15e5ff0e00          LEA R10,[0xf8c800]
00e9c81b  4889c6                  MOV RSI,RAX
00e9c81e  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9c826  e96fffffff              JMP 0x00e9c79a
00e9c82b  4c8d15ceff0e00          LEA R10,[0xf8c800]
00e9c832  e963ffffff              JMP 0x00e9c79a
00e9c840  4181faa495a138          CMP R10D,0x38a195a4
00e9c847  756c                    JNZ 0x00e9c8b5
00e9c849  4c8d15b0ff0e00          LEA R10,[0xf8c800]
00e9c850  4d39d1                  CMP R9,R10
00e9c853  0f8541ffffff            JNZ 0x00e9c79a
00e9c859  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e9c85e  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00e9c866  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00e9c86e  488d7fe0                LEA RDI,[RDI + -0x20]
00e9c872  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9c87b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9c880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9c885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9c88a  e8fc7a5dff              CALL 0x0047438b
00e9c88f  488b6d00                MOV RBP,qword ptr [RBP]
00e9c893  4c89d0                  MOV RAX,R10
00e9c896  4c89db                  MOV RBX,R11
00e9c899  488d8c24d8010000        LEA RCX,[RSP + 0x1d8]
00e9c8a1  e81a7957ff              CALL 0x004141c0
00e9c8a6  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e9c8ab  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e9c8b3  eb54                    JMP 0x00e9c909
00e9c8b5  4c8d1544ff0e00          LEA R10,[0xf8c800]
00e9c8bc  0f1f4000                NOP dword ptr [RAX]
00e9c8c0  e9d5feffff              JMP 0x00e9c79a
00e9c8c5  4c8d1534ff0e00          LEA R10,[0xf8c800]
00e9c8cc  e9c9feffff              JMP 0x00e9c79a
00e9c8d1  4889df                  MOV RDI,RBX
00e9c8d4  4889f2                  MOV RDX,RSI
00e9c8d7  e9b3fcffff              JMP 0x00e9c58f
00e9c8dc  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e9c8e4  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e9c8ec  488d8424d8010000        LEA RAX,[RSP + 0x1d8]
00e9c8f4  e8677b57ff              CALL 0x00414460
00e9c8f9  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e9c901  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e9c909  4883bc24d801000000      CMP qword ptr [RSP + 0x1d8],0x0
00e9c912  745e                    JZ 0x00e9c972
00e9c914  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e9c91c  4c8b02                  MOV R8,qword ptr [RDX]
00e9c91f  90                      NOP
00e9c920  4d85c0                  TEST R8,R8
00e9c923  7442                    JZ 0x00e9c967
00e9c925  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9c92d  7526                    JNZ 0x00e9c955
00e9c92f  4c8d0d8adb0900          LEA R9,[0xf3a4c0]
00e9c936  4d39c8                  CMP R8,R9
00e9c939  7521                    JNZ 0x00e9c95c
00e9c93b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9c93f  488b3a                  MOV RDI,qword ptr [RDX]
00e9c942  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9c946  4889cb                  MOV RBX,RCX
00e9c949  4889c1                  MOV RCX,RAX
00e9c94c  31c0                    XOR EAX,EAX
00e9c94e  e82dcb5bff              CALL 0x00459480
00e9c953  eb87                    JMP 0x00e9c8dc
00e9c955  4c8d0d64db0900          LEA R9,[0xf3a4c0]
00e9c95c  4889c3                  MOV RBX,RAX
00e9c95f  4889c8                  MOV RAX,RCX
00e9c962  e975ffffff              JMP 0x00e9c8dc
00e9c967  4889c3                  MOV RBX,RAX
00e9c96a  4889c8                  MOV RAX,RCX
00e9c96d  e96affffff              JMP 0x00e9c8dc
00e9c972  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9c97a  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e9c982  4c8d1577fe0e00          LEA R10,[0xf8c800]
00e9c989  4889c3                  MOV RBX,RAX
00e9c98c  4889ce                  MOV RSI,RCX
00e9c98f  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9c997  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9c99f  90                      NOP
00e9c9a0  e9f5fdffff              JMP 0x00e9c79a
00e9c9a5  31c0                    XOR EAX,EAX
00e9c9a7  4889c1                  MOV RCX,RAX
00e9c9aa  e8b1765dff              CALL 0x00474060
00e9c9af  4889c8                  MOV RAX,RCX
00e9c9b2  b907000000              MOV ECX,0x7
00e9c9b7  e8a4765dff              CALL 0x00474060
00e9c9bc  b801000000              MOV EAX,0x1
00e9c9c1  31c9                    XOR ECX,ECX
00e9c9c3  e858775dff              CALL 0x00474120
00e9c9c8  31c0                    XOR EAX,EAX
00e9c9ca  4c89e3                  MOV RBX,R12
00e9c9cd  4c89e9                  MOV RCX,R13
00e9c9d0  4989f8                  MOV R8,RDI
00e9c9d3  4989f1                  MOV R9,RSI
00e9c9d6  4c8d156312c500          LEA R10,[0x1aedc40]
00e9c9dd  41bb01000000            MOV R11D,0x1
00e9c9e3  488d3dcfd32500          LEA RDI,[0x10f9db9]
00e9c9ea  be0c000000              MOV ESI,0xc
00e9c9ef  e8eccb5bff              CALL 0x004595e0
00e9c9f4  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e9c9fc  48ffc2                  INC RDX
00e9c9ff  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e9ca07  4839d1                  CMP RCX,RDX
00e9ca0a  720a                    JC 0x00e9ca16
00e9ca0c  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e9ca14  eb3c                    JMP 0x00e9ca52
00e9ca16  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e9ca1e  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e9ca23  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e9ca2b  4889d3                  MOV RBX,RDX
00e9ca2e  bf01000000              MOV EDI,0x1
00e9ca33  488d3586da0900          LEA RSI,[0xf3a4c0]
00e9ca3a  e8a18c5bff              CALL 0x004556e0
00e9ca3f  4889c6                  MOV RSI,RAX
00e9ca42  4889da                  MOV RDX,RBX
00e9ca45  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e9ca4d  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e9ca52  4c8d62ff                LEA R12,[RDX + -0x1]
00e9ca56  49c1e404                SHL R12,0x4
00e9ca5a  4a895c2608              MOV qword ptr [RSI + R12*0x1 + 0x8],RBX
00e9ca5f  833d7acb3f0100          CMP dword ptr [0x022995e0],0x0
00e9ca66  7410                    JZ 0x00e9ca78
00e9ca68  e853725dff              CALL 0x00473cc0
00e9ca6d  498903                  MOV qword ptr [R11],RAX
00e9ca70  4e8b2c26                MOV R13,qword ptr [RSI + R12*0x1]
00e9ca74  4d896b08                MOV qword ptr [R11 + 0x8],R13
00e9ca78  4a890426                MOV qword ptr [RSI + R12*0x1],RAX
00e9ca7c  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9ca84  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e9ca89  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9ca91  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9ca9b  4531ed                  XOR R13D,R13D
00e9ca9e  4531e4                  XOR R12D,R12D
00e9caa1  4989c9                  MOV R9,RCX
00e9caa4  4989d3                  MOV R11,RDX
00e9caa7  4989f2                  MOV R10,RSI
00e9caaa  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9cab2  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9caba  e9e4f0ffff              JMP 0x00e9bba3
00e9cabf  4883c610                ADD RSI,0x10
00e9cac3  48ffc7                  INC RDI
00e9cac6  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e9cacb  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9cad3  4839df                  CMP RDI,RBX
00e9cad6  0f8d59010000            JGE 0x00e9cc35
00e9cadc  488b06                  MOV RAX,qword ptr [RSI]
00e9cadf  90                      NOP
00e9cae0  4885c0                  TEST RAX,RAX
00e9cae3  0f8442010000            JZ 0x00e9cc2b
00e9cae9  4889bc2498000000        MOV qword ptr [RSP + 0x98],RDI
00e9caf1  4889b42408010000        MOV qword ptr [RSP + 0x108],RSI
00e9caf9  448b7810                MOV R15D,dword ptr [RAX + 0x10]
00e9cafd  4c8b4608                MOV R8,qword ptr [RSI + 0x8]
00e9cb01  4181ffb8cd7807          CMP R15D,0x778cdb8
00e9cb08  0f85a3000000            JNZ 0x00e9cbb1
00e9cb0e  4c8d3dabd90900          LEA R15,[0xf3a4c0]
00e9cb15  4c39f8                  CMP RAX,R15
00e9cb18  0f858a000000            JNZ 0x00e9cba8
00e9cb1e  498b38                  MOV RDI,qword ptr [R8]
00e9cb21  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e9cb25  31c0                    XOR EAX,EAX
00e9cb27  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e9cb2f  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e9cb34  e847c95bff              CALL 0x00459480
00e9cb39  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9cb41  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9cb49  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e9cb51  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00e9cb59  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9cb61  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e9cb69  4c8b942400010000        MOV R10,qword ptr [RSP + 0x100]
00e9cb71  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00e9cb79  4c8ba42440010000        MOV R12,qword ptr [RSP + 0x140]
00e9cb81  4c8bac24a8000000        MOV R13,qword ptr [RSP + 0xa8]
00e9cb89  4c8d3d50d40800          LEA R15,[0xf29fe0]
00e9cb90  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9cb98  4889d8                  MOV RAX,RBX
00e9cb9b  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e9cba3  e917ffffff              JMP 0x00e9cabf
00e9cba8  4c8d3d51fc0e00          LEA R15,[0xf8c800]
00e9cbaf  eb6b                    JMP 0x00e9cc1c
00e9cbb1  4181ffa495a138          CMP R15D,0x38a195a4
00e9cbb8  755b                    JNZ 0x00e9cc15
00e9cbba  4c8d3d3ffc0e00          LEA R15,[0xf8c800]
00e9cbc1  4c39f8                  CMP RAX,R15
00e9cbc4  7556                    JNZ 0x00e9cc1c
00e9cbc6  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00e9cbce  488d7fe0                LEA RDI,[RDI + -0x20]
00e9cbd2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9cbdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9cbe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9cbe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9cbea  e89c775dff              CALL 0x0047438b
00e9cbef  488b6d00                MOV RBP,qword ptr [RBP]
00e9cbf3  4c89f8                  MOV RAX,R15
00e9cbf6  4c89c3                  MOV RBX,R8
00e9cbf9  488d8c24d8010000        LEA RCX,[RSP + 0x1d8]
00e9cc01  e8ba7557ff              CALL 0x004141c0
00e9cc06  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9cc0b  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e9cc13  eb5d                    JMP 0x00e9cc72
00e9cc15  4c8d3de4fb0e00          LEA R15,[0xf8c800]
00e9cc1c  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9cc24  4c8d3db5d30800          LEA R15,[0xf29fe0]
00e9cc2b  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9cc30  e98afeffff              JMP 0x00e9cabf
00e9cc35  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e9cc3a  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00e9cc42  e981fdffff              JMP 0x00e9c9c8
00e9cc47  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e9cc4c  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9cc54  488d8424d8010000        LEA RAX,[RSP + 0x1d8]
00e9cc5c  0f1f4000                NOP dword ptr [RAX]
00e9cc60  e8fb7757ff              CALL 0x00414460
00e9cc65  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e9cc6a  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e9cc72  4883bc24d801000000      CMP qword ptr [RSP + 0x1d8],0x0
00e9cc7b  745f                    JZ 0x00e9ccdc
00e9cc7d  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e9cc85  4c8b02                  MOV R8,qword ptr [RDX]
00e9cc88  4d85c0                  TEST R8,R8
00e9cc8b  7444                    JZ 0x00e9ccd1
00e9cc8d  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9cc95  7528                    JNZ 0x00e9ccbf
00e9cc97  4c8d0d22d80900          LEA R9,[0xf3a4c0]
00e9cc9e  6690                    NOP
00e9cca0  4d39c8                  CMP R8,R9
00e9cca3  7521                    JNZ 0x00e9ccc6
00e9cca5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9cca9  488b3a                  MOV RDI,qword ptr [RDX]
00e9ccac  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9ccb0  4889cb                  MOV RBX,RCX
00e9ccb3  4889c1                  MOV RCX,RAX
00e9ccb6  31c0                    XOR EAX,EAX
00e9ccb8  e8c3c75bff              CALL 0x00459480
00e9ccbd  eb88                    JMP 0x00e9cc47
00e9ccbf  4c8d0dfad70900          LEA R9,[0xf3a4c0]
00e9ccc6  4889c3                  MOV RBX,RAX
00e9ccc9  4889c8                  MOV RAX,RCX
00e9cccc  e976ffffff              JMP 0x00e9cc47
00e9ccd1  4889c3                  MOV RBX,RAX
00e9ccd4  4889c8                  MOV RAX,RCX
00e9ccd7  e96bffffff              JMP 0x00e9cc47
00e9ccdc  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9cce4  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e9ccec  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e9ccf4  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00e9ccfc  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9cd04  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e9cd0c  4c8b942400010000        MOV R10,qword ptr [RSP + 0x100]
00e9cd14  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00e9cd1c  4c8ba42440010000        MOV R12,qword ptr [RSP + 0x140]
00e9cd24  4c8bac24a8000000        MOV R13,qword ptr [RSP + 0xa8]
00e9cd2c  4c8d3dadd20800          LEA R15,[0xf29fe0]
00e9cd33  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e9cd3b  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9cd43  e977fdffff              JMP 0x00e9cabf
00e9cd48  31c0                    XOR EAX,EAX
00e9cd4a  488d1dfd572500          LEA RBX,[0x10f254e]
00e9cd51  b906000000              MOV ECX,0x6
00e9cd56  4c89ff                  MOV RDI,R15
00e9cd59  4c89e6                  MOV RSI,R12
00e9cd5c  4c8d05dd0ec500          LEA R8,[0x1aedc40]
00e9cd63  41b901000000            MOV R9D,0x1
00e9cd69  e8b2c75bff              CALL 0x00459520
00e9cd6e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9cd76  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9cd7e  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9cd86  49bf617373697374616e    MOV R15,0x6e61747369737361
00e9cd90  4989dd                  MOV R13,RBX
00e9cd93  4989c4                  MOV R12,RAX
00e9cd96  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e9cd9e  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00e9cda6  4c8b942400010000        MOV R10,qword ptr [RSP + 0x100]
00e9cdae  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9cdb6  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e9cdbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9cdc0  e9deedffff              JMP 0x00e9bba3
00e9cdc5  4983c410                ADD R12,0x10
00e9cdc9  48ffc6                  INC RSI
00e9cdcc  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e9cdd4  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e9cdd9  0f1f8000000000          NOP dword ptr [RAX]
00e9cde0  4c39fe                  CMP RSI,R15
00e9cde3  0f8d50010000            JGE 0x00e9cf39
00e9cde9  498b1c24                MOV RBX,qword ptr [R12]
00e9cded  4885db                  TEST RBX,RBX
00e9cdf0  0f8436010000            JZ 0x00e9cf2c
00e9cdf6  4889b424a0000000        MOV qword ptr [RSP + 0xa0],RSI
00e9cdfe  4c89a42408010000        MOV qword ptr [RSP + 0x108],R12
00e9ce06  8b4310                  MOV EAX,dword ptr [RBX + 0x10]
00e9ce09  4d8b6c2408              MOV R13,qword ptr [R12 + 0x8]
00e9ce0e  3db8cd7807              CMP EAX,0x778cdb8
00e9ce13  0f85a7000000            JNZ 0x00e9cec0
00e9ce19  488d15a0d60900          LEA RDX,[0xf3a4c0]
00e9ce20  4839d3                  CMP RBX,RDX
00e9ce23  0f857f000000            JNZ 0x00e9cea8
00e9ce29  498b5500                MOV RDX,qword ptr [R13]
00e9ce2d  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e9ce31  31c0                    XOR EAX,EAX
00e9ce33  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e9ce3b  4889f9                  MOV RCX,RDI
00e9ce3e  4889d7                  MOV RDI,RDX
00e9ce41  e83ac65bff              CALL 0x00459480
00e9ce46  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9ce4e  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9ce56  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e9ce5e  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9ce66  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e9ce6e  4c8b942400010000        MOV R10,qword ptr [RSP + 0x100]
00e9ce76  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00e9ce7e  4c8ba42408010000        MOV R12,qword ptr [RSP + 0x108]
00e9ce86  4c8d2d53d10800          LEA R13,[0xf29fe0]
00e9ce8d  4c8bbc24a8000000        MOV R15,qword ptr [RSP + 0xa8]
00e9ce95  4889df                  MOV RDI,RBX
00e9ce98  4889c3                  MOV RBX,RAX
00e9ce9b  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9cea3  e91dffffff              JMP 0x00e9cdc5
00e9cea8  488d0551f90e00          LEA RAX,[0xf8c800]
00e9ceaf  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9ceb7  eb64                    JMP 0x00e9cf1d
00e9cec0  3da495a138              CMP EAX,0x38a195a4
00e9cec5  754f                    JNZ 0x00e9cf16
00e9cec7  488d0532f90e00          LEA RAX,[0xf8c800]
00e9cece  4839c3                  CMP RBX,RAX
00e9ced1  754a                    JNZ 0x00e9cf1d
00e9ced3  48897c2478              MOV qword ptr [RSP + 0x78],RDI
00e9ced8  488dbc24d8010000        LEA RDI,[RSP + 0x1d8]
00e9cee0  488d7fe0                LEA RDI,[RDI + -0x20]
00e9cee4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9cee9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9ceee  e898745dff              CALL 0x0047438b
00e9cef3  488b6d00                MOV RBP,qword ptr [RBP]
00e9cef7  4c89eb                  MOV RBX,R13
00e9cefa  488d8c24d8010000        LEA RCX,[RSP + 0x1d8]
00e9cf02  e8b97257ff              CALL 0x004141c0
00e9cf07  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e9cf0c  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e9cf14  eb60                    JMP 0x00e9cf76
00e9cf16  488d05e3f80e00          LEA RAX,[0xf8c800]
00e9cf1d  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9cf25  4c8d2db4d00800          LEA R13,[0xf29fe0]
00e9cf2c  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e9cf34  e98cfeffff              JMP 0x00e9cdc5
00e9cf39  4989fc                  MOV R12,RDI
00e9cf3c  4c8bbc24f0000000        MOV R15,qword ptr [RSP + 0xf0]
00e9cf44  e9fffdffff              JMP 0x00e9cd48
00e9cf49  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e9cf51  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e9cf59  488d8424d8010000        LEA RAX,[RSP + 0x1d8]
00e9cf61  e8fa7457ff              CALL 0x00414460
00e9cf66  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e9cf6e  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e9cf76  4883bc24d801000000      CMP qword ptr [RSP + 0x1d8],0x0
00e9cf7f  90                      NOP
00e9cf80  7463                    JZ 0x00e9cfe5
00e9cf82  488b9424e0010000        MOV RDX,qword ptr [RSP + 0x1e0]
00e9cf8a  4c8b02                  MOV R8,qword ptr [RDX]
00e9cf8d  4d85c0                  TEST R8,R8
00e9cf90  7447                    JZ 0x00e9cfd9
00e9cf92  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9cf9a  752b                    JNZ 0x00e9cfc7
00e9cf9c  4c8d0d1dd50900          LEA R9,[0xf3a4c0]
00e9cfa3  4d39c8                  CMP R8,R9
00e9cfa6  7526                    JNZ 0x00e9cfce
00e9cfa8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9cfac  488b3a                  MOV RDI,qword ptr [RDX]
00e9cfaf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9cfb3  4889cb                  MOV RBX,RCX
00e9cfb6  4889c1                  MOV RCX,RAX
00e9cfb9  31c0                    XOR EAX,EAX
00e9cfbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9cfc0  e8bbc45bff              CALL 0x00459480
00e9cfc5  eb82                    JMP 0x00e9cf49
00e9cfc7  4c8d0df2d40900          LEA R9,[0xf3a4c0]
00e9cfce  4889c3                  MOV RBX,RAX
00e9cfd1  4889c8                  MOV RAX,RCX
00e9cfd4  e970ffffff              JMP 0x00e9cf49
00e9cfd9  4889c3                  MOV RBX,RAX
00e9cfdc  4889c8                  MOV RAX,RCX
00e9cfdf  90                      NOP
00e9cfe0  e964ffffff              JMP 0x00e9cf49
00e9cfe5  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9cfed  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e9cff5  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00e9cffd  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00e9d005  4c8b942400010000        MOV R10,qword ptr [RSP + 0x100]
00e9d00d  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00e9d015  4c8ba42408010000        MOV R12,qword ptr [RSP + 0x108]
00e9d01d  4c8d2dbccf0800          LEA R13,[0xf29fe0]
00e9d024  4c8bbc24a8000000        MOV R15,qword ptr [RSP + 0xa8]
00e9d02c  4889c7                  MOV RDI,RAX
00e9d02f  4889cb                  MOV RBX,RCX
00e9d032  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e9d03a  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e9d042  e97efdffff              JMP 0x00e9cdc5
00e9d047  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e9d04f  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e9d057  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e9d05f  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e9d067  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e9d06f  e86c4d5dff              CALL 0x00471de0
00e9d074  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e9d07c  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e9d084  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e9d08c  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e9d094  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e9d09c  0f1f4000                NOP dword ptr [RAX]
00e9d0a0  e9bbe9ffff              JMP 0x00e9ba60
