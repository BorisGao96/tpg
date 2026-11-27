// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForAudioSpeech
// function_id: FUNC-0xe7bd80
// entry: 0xe7bd80  body_end(excl): 0xe7c139
// instructions: 196

00e7bd80  4c8da424c8feffff        LEA R12,[RSP + -0x138]
00e7bd88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7bd8c  0f869e030000            JBE 0x00e7c130
00e7bd92  55                      PUSH RBP
00e7bd93  4889e5                  MOV RBP,RSP
00e7bd96  4881ecb0010000          SUB RSP,0x1b0
00e7bd9d  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00e7bda5  4885db                  TEST RBX,RBX
00e7bda8  7415                    JZ 0x00e7bdbf
00e7bdaa  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e7bdb2  e869d15eff              CALL 0x00468f20
00e7bdb7  483d10270000            CMP RAX,0x2710
00e7bdbd  7e1a                    JLE 0x00e7bdd9
00e7bdbf  b801000000              MOV EAX,0x1
00e7bdc4  488d1d31812a00          LEA RBX,[0x1123efc]
00e7bdcb  b92c000000              MOV ECX,0x2c
00e7bdd0  4881c4b0010000          ADD RSP,0x1b0
00e7bdd7  5d                      POP RBP
00e7bdd8  c3                      RET
00e7bdd9  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00e7bddf  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e7bde5  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e7bdeb  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e7bdf4  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e7bdfc  488d7fd0                LEA RDI,[RDI + -0x30]
00e7be00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7be05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7be0a  e86a855fff              CALL 0x00474379
00e7be0f  488b6d00                MOV RBP,qword ptr [RBP]
00e7be13  488d842418010000        LEA RAX,[RSP + 0x118]
00e7be1b  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7be20  e8dbe75dff              CALL 0x0045a600
00e7be25  8944245c                MOV dword ptr [RSP + 0x5c],EAX
00e7be29  488d0570061100          LEA RAX,[0xf8c4a0]
00e7be30  488d5c2450              LEA RBX,[RSP + 0x50]
00e7be35  488d0df4662700          LEA RCX,[0x10f2530]
00e7be3c  bf06000000              MOV EDI,0x6
00e7be41  e81ac059ff              CALL 0x00417e60
00e7be46  c60001                  MOV byte ptr [RAX],0x1
00e7be49  488d0550061100          LEA RAX,[0xf8c4a0]
00e7be50  488d5c2450              LEA RBX,[RSP + 0x50]
00e7be55  488d0d0fe72600          LEA RCX,[0x10ea56b]
00e7be5c  bf04000000              MOV EDI,0x4
00e7be61  e8fabf59ff              CALL 0x00417e60
00e7be66  c60001                  MOV byte ptr [RAX],0x1
00e7be69  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00e7be71  488bbc24e8010000        MOV RDI,qword ptr [RSP + 0x1e8]
00e7be79  488d0520061100          LEA RAX,[0xf8c4a0]
00e7be80  488d5c2450              LEA RBX,[RSP + 0x50]
00e7be85  e8f6bb59ff              CALL 0x00417a80
00e7be8a  84db                    TEST BL,BL
00e7be8c  0f8484020000            JZ 0x00e7c116
00e7be92  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e7be9a  4885d2                  TEST RDX,RDX
00e7be9d  7423                    JZ 0x00e7bec2
00e7be9f  48813a1a010000          CMP qword ptr [RDX],0x11a
00e7bea6  761a                    JBE 0x00e7bec2
00e7bea8  b801000000              MOV EAX,0x1
00e7bead  488d1d43de2800          LEA RBX,[0x1109cf7]
00e7beb4  b919000000              MOV ECX,0x19
00e7beb9  4881c4b0010000          ADD RSP,0x1b0
00e7bec0  5d                      POP RBP
00e7bec1  c3                      RET
00e7bec2  488b9424f8010000        MOV RDX,qword ptr [RSP + 0x1f8]
00e7beca  4885d2                  TEST RDX,RDX
00e7becd  7423                    JZ 0x00e7bef2
00e7becf  48813ac05d0000          CMP qword ptr [RDX],0x5dc0
00e7bed6  761a                    JBE 0x00e7bef2
00e7bed8  b801000000              MOV EAX,0x1
00e7bedd  488d1d7d952900          LEA RBX,[0x1115461]
00e7bee4  b921000000              MOV ECX,0x21
00e7bee9  4881c4b0010000          ADD RSP,0x1b0
00e7bef0  5d                      POP RBP
00e7bef1  c3                      RET
00e7bef2  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e7befa  4885d2                  TEST RDX,RDX
00e7befd  7435                    JZ 0x00e7bf34
00e7beff  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e7bf03  0f57c9                  XORPS XMM1,XMM1
00e7bf06  660f2ec8                UCOMISD XMM1,XMM0
00e7bf0a  770e                    JA 0x00e7bf1a
00e7bf0c  f20f10151450c700        MOVSD XMM2,qword ptr [0x01af0f28]
00e7bf14  660f2ec2                UCOMISD XMM0,XMM2
00e7bf18  7625                    JBE 0x00e7bf3f
00e7bf1a  b801000000              MOV EAX,0x1
00e7bf1f  488d1d3ff32800          LEA RBX,[0x110b265]
00e7bf26  b91a000000              MOV ECX,0x1a
00e7bf2b  4881c4b0010000          ADD RSP,0x1b0
00e7bf32  5d                      POP RBP
00e7bf33  c3                      RET
00e7bf34  0f57c9                  XORPS XMM1,XMM1
00e7bf37  f20f1015e94fc700        MOVSD XMM2,qword ptr [0x01af0f28]
00e7bf3f  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00e7bf47  4885d2                  TEST RDX,RDX
00e7bf4a  742a                    JZ 0x00e7bf76
00e7bf4c  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e7bf50  660f2ec8                UCOMISD XMM1,XMM0
00e7bf54  7706                    JA 0x00e7bf5c
00e7bf56  660f2ec2                UCOMISD XMM0,XMM2
00e7bf5a  761a                    JBE 0x00e7bf76
00e7bf5c  b801000000              MOV EAX,0x1
00e7bf61  488d1da8dd2800          LEA RBX,[0x1109d10]
00e7bf68  b919000000              MOV ECX,0x19
00e7bf6d  4881c4b0010000          ADD RSP,0x1b0
00e7bf74  5d                      POP RBP
00e7bf75  c3                      RET
00e7bf76  4883bc241802000000      CMP qword ptr [RSP + 0x218],0x0
00e7bf7f  90                      NOP
00e7bf80  0f8467010000            JZ 0x00e7c0ed
00e7bf86  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e7bf8c  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00e7bf92  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00e7bf98  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00e7bfa1  488dbc2488000000        LEA RDI,[RSP + 0x88]
00e7bfa9  488d7fd0                LEA RDI,[RDI + -0x30]
00e7bfad  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7bfb6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7bfbf  90                      NOP
00e7bfc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7bfc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7bfca  e8aa835fff              CALL 0x00474379
00e7bfcf  488b6d00                MOV RBP,qword ptr [RBP]
00e7bfd3  488d842480000000        LEA RAX,[RSP + 0x80]
00e7bfdb  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e7bfe0  e81be65dff              CALL 0x0045a600
00e7bfe5  8944242c                MOV dword ptr [RSP + 0x2c],EAX
00e7bfe9  488d05b0041100          LEA RAX,[0xf8c4a0]
00e7bff0  488d5c2420              LEA RBX,[RSP + 0x20]
00e7bff5  488d0d7a642700          LEA RCX,[0x10f2476]
00e7bffc  bf06000000              MOV EDI,0x6
00e7c001  e85abe59ff              CALL 0x00417e60
00e7c006  c60001                  MOV byte ptr [RAX],0x1
00e7c009  488d0590041100          LEA RAX,[0xf8c4a0]
00e7c010  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c015  488d0d39d92600          LEA RCX,[0x10e9955]
00e7c01c  bf03000000              MOV EDI,0x3
00e7c021  e83abe59ff              CALL 0x00417e60
00e7c026  c60001                  MOV byte ptr [RAX],0x1
00e7c029  488d0570041100          LEA RAX,[0xf8c4a0]
00e7c030  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c035  488d0d33e52600          LEA RCX,[0x10ea56f]
00e7c03c  bf04000000              MOV EDI,0x4
00e7c041  e81abe59ff              CALL 0x00417e60
00e7c046  c60001                  MOV byte ptr [RAX],0x1
00e7c049  488d0550041100          LEA RAX,[0xf8c4a0]
00e7c050  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c055  488d0dfcd82600          LEA RCX,[0x10e9958]
00e7c05c  bf03000000              MOV EDI,0x3
00e7c061  e8fabd59ff              CALL 0x00417e60
00e7c066  c60001                  MOV byte ptr [RAX],0x1
00e7c069  488d0530041100          LEA RAX,[0xf8c4a0]
00e7c070  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c075  488d0df7e42600          LEA RCX,[0x10ea573]
00e7c07c  bf04000000              MOV EDI,0x4
00e7c081  e8dabd59ff              CALL 0x00417e60
00e7c086  c60001                  MOV byte ptr [RAX],0x1
00e7c089  488d0510041100          LEA RAX,[0xf8c4a0]
00e7c090  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c095  488d0dbfd82600          LEA RCX,[0x10e995b]
00e7c09c  bf03000000              MOV EDI,0x3
00e7c0a1  e8babd59ff              CALL 0x00417e60
00e7c0a6  c60001                  MOV byte ptr [RAX],0x1
00e7c0a9  488d05f0031100          LEA RAX,[0xf8c4a0]
00e7c0b0  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c0b5  488d0da2d82600          LEA RCX,[0x10e995e]
00e7c0bc  bf03000000              MOV EDI,0x3
00e7c0c1  e89abd59ff              CALL 0x00417e60
00e7c0c6  c60001                  MOV byte ptr [RAX],0x1
00e7c0c9  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e7c0d1  488b08                  MOV RCX,qword ptr [RAX]
00e7c0d4  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7c0d8  488d05c1031100          LEA RAX,[0xf8c4a0]
00e7c0df  488d5c2420              LEA RBX,[RSP + 0x20]
00e7c0e4  e897b959ff              CALL 0x00417a80
00e7c0e9  84db                    TEST BL,BL
00e7c0eb  740f                    JZ 0x00e7c0fc
00e7c0ed  31c0                    XOR EAX,EAX
00e7c0ef  31db                    XOR EBX,EBX
00e7c0f1  31c9                    XOR ECX,ECX
00e7c0f3  4881c4b0010000          ADD RSP,0x1b0
00e7c0fa  5d                      POP RBP
00e7c0fb  c3                      RET
00e7c0fc  b801000000              MOV EAX,0x1
00e7c101  488d1db3a62b00          LEA RBX,[0x11367bb]
00e7c108  b94d000000              MOV ECX,0x4d
00e7c10d  4881c4b0010000          ADD RSP,0x1b0
00e7c114  5d                      POP RBP
00e7c115  c3                      RET
00e7c116  b801000000              MOV EAX,0x1
00e7c11b  488d1d49492800          LEA RBX,[0x1100a6b]
00e7c122  b912000000              MOV ECX,0x12
00e7c127  4881c4b0010000          ADD RSP,0x1b0
00e7c12e  5d                      POP RBP
00e7c12f  c3                      RET
00e7c130  e8ab5c5fff              CALL 0x00471de0
00e7c135  e946fcffff              JMP 0x00e7bd80
