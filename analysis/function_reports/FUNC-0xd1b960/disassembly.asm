// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/log::app/internal/pkg/log.NewLogger
// function_id: FUNC-0xd1b960
// entry: 0xd1b960  body_end(excl): 0xd1be89
// instructions: 223

00d1b960  4c8d642498              LEA R12,[RSP + -0x68]
00d1b965  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1b969  0f86fd040000            JBE 0x00d1be6c
00d1b96f  55                      PUSH RBP
00d1b970  4889e5                  MOV RBP,RSP
00d1b973  4881ece0000000          SUB RSP,0xe0
00d1b97a  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d1b982  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00d1b98a  90                      NOP
00d1b98b  e8f05bdbff              CALL 0x00ad1580
00d1b990  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d1b998  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d1b9a0  4885c9                  TEST RCX,RCX
00d1b9a3  0f84ac040000            JZ 0x00d1be55
00d1b9a9  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00d1b9b1  4889c8                  MOV RAX,RCX
00d1b9b4  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d1b9bc  0f1f4000                NOP dword ptr [RAX]
00d1b9c0  e8fbbaffff              CALL 0x00d174c0
00d1b9c5  84c0                    TEST AL,AL
00d1b9c7  0f8577040000            JNZ 0x00d1be44
00d1b9cd  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d1b9d5  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00d1b9dc  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d1b9e4  ffd2                    CALL RDX
00d1b9e6  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00d1b9ea  488d1d5faf3d00          LEA RBX,[0x10f6950]
00d1b9f1  b909000000              MOV ECX,0x9
00d1b9f6  e8c531a2ff              CALL 0x0073ebc0
00d1b9fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d1ba00  4885db                  TEST RBX,RBX
00d1ba03  746b                    JZ 0x00d1ba70
00d1ba05  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1ba0e  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1ba17  488d0da2ea2100          LEA RCX,[0xf3a4c0]
00d1ba1e  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1ba26  488d156383dd00          LEA RDX,[0x1af3d90]
00d1ba2d  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1ba35  e8e6426fff              CALL 0x0040fd20
00d1ba3a  488d0d7fea2100          LEA RCX,[0xf3a4c0]
00d1ba41  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1ba49  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1ba51  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d1ba59  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1ba61  bf02000000              MOV EDI,0x2
00d1ba66  4889f9                  MOV RCX,RDI
00d1ba69  e8528ddbff              CALL 0x00ad47c0
00d1ba6e  eb7f                    JMP 0x00d1baef
00d1ba70  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d1ba78  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00d1ba7c  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d1ba84  ffd2                    CALL RDX
00d1ba86  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1ba8f  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1ba98  488d0d21ea2100          LEA RCX,[0xf3a4c0]
00d1ba9f  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1baa7  488d15e282dd00          LEA RDX,[0x1af3d90]
00d1baae  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1bab6  e865426fff              CALL 0x0040fd20
00d1babb  488d0dfee92100          LEA RCX,[0xf3a4c0]
00d1bac2  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1baca  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bad2  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d1bada  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1bae2  bf02000000              MOV EDI,0x2
00d1bae7  4889f9                  MOV RCX,RDI
00d1baea  e8d18cdbff              CALL 0x00ad47c0
00d1baef  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1baf7  90                      NOP
00d1baf8  e8c3f17dff              CALL 0x004facc0
00d1bafd  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1bb06  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1bb0f  488d0daae92100          LEA RCX,[0xf3a4c0]
00d1bb16  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1bb1e  488d157b82dd00          LEA RDX,[0x1af3da0]
00d1bb25  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1bb2d  e8ee416fff              CALL 0x0040fd20
00d1bb32  488d0d87e92100          LEA RCX,[0xf3a4c0]
00d1bb39  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1bb41  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bb49  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1bb51  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1bb59  bf02000000              MOV EDI,0x2
00d1bb5e  4889f9                  MOV RCX,RDI
00d1bb61  e85a8cdbff              CALL 0x00ad47c0
00d1bb66  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1bb6e  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d1bb76  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d1bb7e  6690                    NOP
00d1bb80  e89bbbffff              CALL 0x00d17720
00d1bb85  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1bb8e  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1bb97  488d0d22e92100          LEA RCX,[0xf3a4c0]
00d1bb9e  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1bba6  488d150382dd00          LEA RDX,[0x1af3db0]
00d1bbad  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1bbb5  e866416fff              CALL 0x0040fd20
00d1bbba  488d0dffe82100          LEA RCX,[0xf3a4c0]
00d1bbc1  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1bbc9  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bbd1  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1bbd9  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1bbe1  bf02000000              MOV EDI,0x2
00d1bbe6  4889f9                  MOV RCX,RDI
00d1bbe9  e8d28bdbff              CALL 0x00ad47c0
00d1bbee  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1bbf6  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d1bbfe  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00d1bc02  488d1dda803d00          LEA RBX,[0x10f3ce3]
00d1bc09  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d1bc11  b907000000              MOV ECX,0x7
00d1bc16  ffd2                    CALL RDX
00d1bc18  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d1bc20  84c9                    TEST CL,CL
00d1bc22  0f840b020000            JZ 0x00d1be33
00d1bc28  488d0d91e82100          LEA RCX,[0xf3a4c0]
00d1bc2f  4839c8                  CMP RAX,RCX
00d1bc32  0f85ea010000            JNZ 0x00d1be22
00d1bc38  488b5308                MOV RDX,qword ptr [RBX + 0x8]
00d1bc3c  0f1f4000                NOP dword ptr [RAX]
00d1bc40  4883fa10                CMP RDX,0x10
00d1bc44  7c05                    JL 0x00d1bc4b
00d1bc46  ba10000000              MOV EDX,0x10
00d1bc4b  488b03                  MOV RAX,qword ptr [RBX]
00d1bc4e  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1bc57  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1bc60  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1bc68  488d355181dd00          LEA RSI,[0x1af3dc0]
00d1bc6f  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00d1bc77  4889d3                  MOV RBX,RDX
00d1bc7a  e8a1406fff              CALL 0x0040fd20
00d1bc7f  488d0d3ae82100          LEA RCX,[0xf3a4c0]
00d1bc86  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1bc8e  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bc96  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1bc9e  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1bca6  bf02000000              MOV EDI,0x2
00d1bcab  4889f9                  MOV RCX,RDI
00d1bcae  e80d8bdbff              CALL 0x00ad47c0
00d1bcb3  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1bcbb  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d1bcc3  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d1bccb  e850f4ffff              CALL 0x00d1b120
00d1bcd0  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1bcd9  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1bce2  488d0dd7e72100          LEA RCX,[0xf3a4c0]
00d1bce9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1bcf1  488d15d880dd00          LEA RDX,[0x1af3dd0]
00d1bcf8  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1bd00  e81b406fff              CALL 0x0040fd20
00d1bd05  488d0db4e72100          LEA RCX,[0xf3a4c0]
00d1bd0c  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1bd14  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bd1c  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1bd24  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1bd2c  bf02000000              MOV EDI,0x2
00d1bd31  4889f9                  MOV RCX,RDI
00d1bd34  e8878adbff              CALL 0x00ad47c0
00d1bd39  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1bd41  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d1bd49  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d1bd51  e84af2ffff              CALL 0x00d1afa0
00d1bd56  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00d1bd5b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d1bd63  e8b8d174ff              CALL 0x00468f20
00d1bd68  4883f804                CMP RAX,0x4
00d1bd6c  7d0f                    JGE 0x00d1bd7d
00d1bd6e  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d1bd73  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d1bd7b  eb33                    JMP 0x00d1bdb0
00d1bd7d  488d442428              LEA RAX,[RSP + 0x28]
00d1bd82  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d1bd8a  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d1bd8f  e8ecdc73ff              CALL 0x00459a80
00d1bd94  4883f904                CMP RCX,0x4
00d1bd98  0f82c0000000            JC 0x00d1be5e
00d1bd9e  4889c3                  MOV RBX,RAX
00d1bda1  4889cf                  MOV RDI,RCX
00d1bda4  31c0                    XOR EAX,EAX
00d1bda6  b904000000              MOV ECX,0x4
00d1bdab  e870de73ff              CALL 0x00459c20
00d1bdb0  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00d1bdb9  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d1bdc2  488d0df7e62100          LEA RCX,[0xf3a4c0]
00d1bdc9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1bdd1  488d150880dd00          LEA RDX,[0x1af3de0]
00d1bdd8  48899424c8000000        MOV qword ptr [RSP + 0xc8],RDX
00d1bde0  e83b3f6fff              CALL 0x0040fd20
00d1bde5  488d0dd4e62100          LEA RCX,[0xf3a4c0]
00d1bdec  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1bdf4  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1bdfc  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1be04  488d9c24c0000000        LEA RBX,[RSP + 0xc0]
00d1be0c  b902000000              MOV ECX,0x2
00d1be11  4889cf                  MOV RDI,RCX
00d1be14  e8a789dbff              CALL 0x00ad47c0
00d1be19  4881c4e0000000          ADD RSP,0xe0
00d1be20  5d                      POP RBP
00d1be21  c3                      RET
00d1be22  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1be2a  4881c4e0000000          ADD RSP,0xe0
00d1be31  5d                      POP RBP
00d1be32  c3                      RET
00d1be33  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d1be3b  4881c4e0000000          ADD RSP,0xe0
00d1be42  5d                      POP RBP
00d1be43  c3                      RET
00d1be44  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d1be4c  4881c4e0000000          ADD RSP,0xe0
00d1be53  5d                      POP RBP
00d1be54  c3                      RET
00d1be55  4881c4e0000000          ADD RSP,0xe0
00d1be5c  5d                      POP RBP
00d1be5d  c3                      RET
00d1be5e  4889ca                  MOV RDX,RCX
00d1be61  b904000000              MOV ECX,0x4
00d1be66  e8758275ff              CALL 0x004740e0
00d1be6c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1be71  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1be76  e8655f75ff              CALL 0x00471de0
00d1be7b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1be80  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1be85  e9d6faffff              JMP 0x00d1b960
