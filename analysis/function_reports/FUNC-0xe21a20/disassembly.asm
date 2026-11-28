// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func1
// function_id: FUNC-0xe21a20
// entry: 0xe21a20  body_end(excl): 0xe23544
// instructions: 1173

00e21a20  4c8da424b8f1ffff        LEA R12,[RSP + -0xe48]
00e21a28  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e21a2c  0f86fc1a0000            JBE 0x00e2352e
00e21a32  55                      PUSH RBP
00e21a33  4889e5                  MOV RBP,RSP
00e21a36  4881ecc00e0000          SUB RSP,0xec0
00e21a3d  66440fd6bc24b80e0000    MOVQ qword ptr [RSP + 0xeb8],XMM15
00e21a47  48898424d00e0000        MOV qword ptr [RSP + 0xed0],RAX
00e21a4f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e21a57  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e21a5b  4869d8002d3101          IMUL RBX,RAX,0x1312d00
00e21a62  488bb288000000          MOV RSI,qword ptr [RDX + 0x88]
00e21a69  4889b42480020000        MOV qword ptr [RSP + 0x280],RSI
00e21a71  488bba90000000          MOV RDI,qword ptr [RDX + 0x90]
00e21a78  4889bc2430020000        MOV qword ptr [RSP + 0x230],RDI
00e21a80  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e21a84  4c89842458020000        MOV qword ptr [RSP + 0x258],R8
00e21a8c  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e21a90  4c898c24c0020000        MOV qword ptr [RSP + 0x2c0],R9
00e21a98  4c8b5220                MOV R10,qword ptr [RDX + 0x20]
00e21a9c  4c89942450030000        MOV qword ptr [RSP + 0x350],R10
00e21aa4  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00e21aa8  4c899c2488020000        MOV qword ptr [RSP + 0x288],R11
00e21ab0  4c8b6240                MOV R12,qword ptr [RDX + 0x40]
00e21ab4  4c89a42408020000        MOV qword ptr [RSP + 0x208],R12
00e21abc  4c8b6a58                MOV R13,qword ptr [RDX + 0x58]
00e21ac0  4c89ac2498020000        MOV qword ptr [RSP + 0x298],R13
00e21ac8  4c8b7a60                MOV R15,qword ptr [RDX + 0x60]
00e21acc  4c89bc2438020000        MOV qword ptr [RSP + 0x238],R15
00e21ad4  4c8b5270                MOV R10,qword ptr [RDX + 0x70]
00e21ad8  4c899424a0020000        MOV qword ptr [RSP + 0x2a0],R10
00e21ae0  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e21ae4  4889b42440020000        MOV qword ptr [RSP + 0x240],RSI
00e21aec  488b7a30                MOV RDI,qword ptr [RDX + 0x30]
00e21af0  4889bc2458030000        MOV qword ptr [RSP + 0x358],RDI
00e21af8  488b7a38                MOV RDI,qword ptr [RDX + 0x38]
00e21afc  4889bc2460030000        MOV qword ptr [RSP + 0x360],RDI
00e21b04  488b7a48                MOV RDI,qword ptr [RDX + 0x48]
00e21b08  4889bc2428020000        MOV qword ptr [RSP + 0x228],RDI
00e21b10  488b5250                MOV RDX,qword ptr [RDX + 0x50]
00e21b14  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e21b1c  440f11bc2468030000      MOVUPS xmmword ptr [RSP + 0x368],XMM15
00e21b25  4c8d15341a0000          LEA R10,[0xe23560]
00e21b2c  4c89942468030000        MOV qword ptr [RSP + 0x368],R10
00e21b34  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e21b3c  488d8c2468030000        LEA RCX,[RSP + 0x368]
00e21b44  48898c24b80e0000        MOV qword ptr [RSP + 0xeb8],RCX
00e21b4c  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00e21b54  4889d8                  MOV RAX,RBX
00e21b57  e8e4ed64ff              CALL 0x00470940
00e21b5c  488d05fdbc1200          LEA RAX,[0xf4d860]
00e21b63  e818085fff              CALL 0x00412380
00e21b68  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e21b70  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e21b78  488d0d30d72c00          LEA RCX,[0x10ef2af]
00e21b7f  488908                  MOV qword ptr [RAX],RCX
00e21b82  48c7401806000000        MOV qword ptr [RAX + 0x18],0x6
00e21b8a  488d15b30d2d00          LEA RDX,[0x10f2944]
00e21b91  48895010                MOV qword ptr [RAX + 0x10],RDX
00e21b95  e846125fff              CALL 0x00412de0
00e21b9a  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e21ba2  488d0557bc1200          LEA RAX,[0xf4d800]
00e21ba9  e8d2075fff              CALL 0x00412380
00e21bae  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e21bb6  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e21bbe  488d0d850d2d00          LEA RCX,[0x10f294a]
00e21bc5  488908                  MOV qword ptr [RAX],RCX
00e21bc8  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e21bd0  bf05000000              MOV EDI,0x5
00e21bd5  488d05c41d1700          LEA RAX,[0xf939a0]
00e21bdc  488d0d94d22c00          LEA RCX,[0x10eee77]
00e21be3  e878625fff              CALL 0x00417e60
00e21be8  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e21bf0  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e21bf8  833de179470100          CMP dword ptr [0x022995e0],0x0
00e21bff  90                      NOP
00e21c00  750a                    JNZ 0x00e21c0c
00e21c02  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e21c0a  eb17                    JMP 0x00e21c23
00e21c0c  e8af2065ff              CALL 0x00473cc0
00e21c11  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e21c19  49890b                  MOV qword ptr [R11],RCX
00e21c1c  488b10                  MOV RDX,qword ptr [RAX]
00e21c1f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e21c23  488908                  MOV qword ptr [RAX],RCX
00e21c26  488d05d3bb1200          LEA RAX,[0xf4d800]
00e21c2d  e84e075fff              CALL 0x00412380
00e21c32  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e21c3a  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e21c42  488d0d66d62c00          LEA RCX,[0x10ef2af]
00e21c49  488908                  MOV qword ptr [RAX],RCX
00e21c4c  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e21c54  bf03000000              MOV EDI,0x3
00e21c59  488d05401d1700          LEA RAX,[0xf939a0]
00e21c60  488d0d537e2c00          LEA RCX,[0x10e9aba]
00e21c67  e8f4615fff              CALL 0x00417e60
00e21c6c  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e21c74  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e21c7c  833d5d79470100          CMP dword ptr [0x022995e0],0x0
00e21c83  750a                    JNZ 0x00e21c8f
00e21c85  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e21c8d  eb17                    JMP 0x00e21ca6
00e21c8f  e82c2065ff              CALL 0x00473cc0
00e21c94  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e21c9c  49890b                  MOV qword ptr [R11],RCX
00e21c9f  488b10                  MOV RDX,qword ptr [RAX]
00e21ca2  49895308                MOV qword ptr [R11 + 0x8],RDX
00e21ca6  488908                  MOV qword ptr [RAX],RCX
00e21ca9  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e21cb1  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e21cb9  e8e283efff              CALL 0x00d1a0a0
00e21cbe  6690                    NOP
00e21cc0  84c0                    TEST AL,AL
00e21cc2  7521                    JNZ 0x00e21ce5
00e21cc4  b802000000              MOV EAX,0x2
00e21cc9  b902000000              MOV ECX,0x2
00e21cce  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e21cd6  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e21cde  6690                    NOP
00e21ce0  e90b030000              JMP 0x00e21ff0
00e21ce5  488dbc24b80c0000        LEA RDI,[RSP + 0xcb8]
00e21ced  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e21cf6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e21cff  90                      NOP
00e21d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e21d0a  e8e92565ff              CALL 0x004742f8
00e21d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e21d13  e84854efff              CALL 0x00d17160
00e21d18  488dbc24b80c0000        LEA RDI,[RSP + 0xcb8]
00e21d20  4889e6                  MOV RSI,RSP
00e21d23  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21d28  488d6c24f0              LEA RBP,[RSP + -0x10]
00e21d2d  e84e2865ff              CALL 0x00474580
00e21d32  488b6d00                MOV RBP,qword ptr [RBP]
00e21d36  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e21d3e  488db424b80c0000        LEA RSI,[RSP + 0xcb8]
00e21d46  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21d4b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e21d50  e82b2865ff              CALL 0x00474580
00e21d55  488b6d00                MOV RBP,qword ptr [RBP]
00e21d59  0f1f8000000000          NOP dword ptr [RAX]
00e21d60  4885c0                  TEST RAX,RAX
00e21d63  0f856d020000            JNZ 0x00e21fd6
00e21d69  488b9c24180c0000        MOV RBX,qword ptr [RSP + 0xc18]
00e21d71  488d05e8a71600          LEA RAX,[0xf8c560]
00e21d78  488d0d3ad52c00          LEA RCX,[0x10ef2b9]
00e21d7f  bf05000000              MOV EDI,0x5
00e21d84  e8f75c5fff              CALL 0x00417a80
00e21d89  84db                    TEST BL,BL
00e21d8b  7415                    JZ 0x00e21da2
00e21d8d  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e21d91  4885d2                  TEST RDX,RDX
00e21d94  740c                    JZ 0x00e21da2
00e21d96  488b30                  MOV RSI,qword ptr [RAX]
00e21d99  4c8b4010                MOV R8,qword ptr [RAX + 0x10]
00e21d9d  4889f0                  MOV RAX,RSI
00e21da0  eb3c                    JMP 0x00e21dde
00e21da2  488d05b7ba1200          LEA RAX,[0xf4d860]
00e21da9  e8d2055fff              CALL 0x00412380
00e21dae  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e21db6  488d0df2d42c00          LEA RCX,[0x10ef2af]
00e21dbd  488908                  MOV qword ptr [RAX],RCX
00e21dc0  48c7401806000000        MOV qword ptr [RAX + 0x18],0x6
00e21dc8  488d15750b2d00          LEA RDX,[0x10f2944]
00e21dcf  48895010                MOV qword ptr [RAX + 0x10],RDX
00e21dd3  41b802000000            MOV R8D,0x2
00e21dd9  ba02000000              MOV EDX,0x2
00e21dde  4c89842418020000        MOV qword ptr [RSP + 0x218],R8
00e21de6  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e21dee  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e21df6  488b9c24200c0000        MOV RBX,qword ptr [RSP + 0xc20]
00e21dfe  488d0d0a752d00          LEA RCX,[0x10f930f]
00e21e05  bf0b000000              MOV EDI,0xb
00e21e0a  488d056fa81600          LEA RAX,[0xf8c680]
00e21e11  e86a5c5fff              CALL 0x00417a80
00e21e16  84db                    TEST BL,BL
00e21e18  0f8496000000            JZ 0x00e21eb4
00e21e1e  488b10                  MOV RDX,qword ptr [RAX]
00e21e21  4885d2                  TEST RDX,RDX
00e21e24  7405                    JZ 0x00e21e2b
00e21e26  488b32                  MOV RSI,qword ptr [RDX]
00e21e29  eb02                    JMP 0x00e21e2d
00e21e2b  31f6                    XOR ESI,ESI
00e21e2d  4885f6                  TEST RSI,RSI
00e21e30  0f8e7e000000            JLE 0x00e21eb4
00e21e36  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e21e3e  90                      NOP
00e21e3f  90                      NOP
00e21e40  4885d2                  TEST RDX,RDX
00e21e43  7405                    JZ 0x00e21e4a
00e21e45  488b32                  MOV RSI,qword ptr [RDX]
00e21e48  eb02                    JMP 0x00e21e4c
00e21e4a  31f6                    XOR ESI,ESI
00e21e4c  488d054d1b1700          LEA RAX,[0xf939a0]
00e21e53  4889f3                  MOV RBX,RSI
00e21e56  31c9                    XOR ECX,ECX
00e21e58  e803105fff              CALL 0x00412e60
00e21e5d  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00e21e65  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e21e6d  488d7fe0                LEA RDI,[RDI + -0x20]
00e21e71  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e21e7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e21e80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e21e85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e21e8a  e8fc2465ff              CALL 0x0047438b
00e21e8f  488b6d00                MOV RBP,qword ptr [RBP]
00e21e93  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e21e9b  488d8c2478030000        LEA RCX,[RSP + 0x378]
00e21ea3  488d0576a71600          LEA RAX,[0xf8c620]
00e21eaa  e811235fff              CALL 0x004141c0
00e21eaf  e9b8150000              JMP 0x00e2346c
00e21eb4  e8270f5fff              CALL 0x00412de0
00e21eb9  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e21ec1  488d0538b91200          LEA RAX,[0xf4d800]
00e21ec8  e8b3045fff              CALL 0x00412380
00e21ecd  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e21ed5  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e21edd  488d0d660a2d00          LEA RCX,[0x10f294a]
00e21ee4  488908                  MOV qword ptr [RAX],RCX
00e21ee7  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e21eef  488d0d81cf2c00          LEA RCX,[0x10eee77]
00e21ef6  bf05000000              MOV EDI,0x5
00e21efb  488d059e1a1700          LEA RAX,[0xf939a0]
00e21f02  e8595f5fff              CALL 0x00417e60
00e21f07  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e21f0f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e21f17  833dc276470100          CMP dword ptr [0x022995e0],0x0
00e21f1e  6690                    NOP
00e21f20  750a                    JNZ 0x00e21f2c
00e21f22  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e21f2a  eb17                    JMP 0x00e21f43
00e21f2c  e88f1d65ff              CALL 0x00473cc0
00e21f31  488b8c2430030000        MOV RCX,qword ptr [RSP + 0x330]
00e21f39  49890b                  MOV qword ptr [R11],RCX
00e21f3c  488b10                  MOV RDX,qword ptr [RAX]
00e21f3f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e21f43  488908                  MOV qword ptr [RAX],RCX
00e21f46  488d05b3b81200          LEA RAX,[0xf4d800]
00e21f4d  e82e045fff              CALL 0x00412380
00e21f52  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e21f5a  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e21f62  488d0d46d32c00          LEA RCX,[0x10ef2af]
00e21f69  488908                  MOV qword ptr [RAX],RCX
00e21f6c  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e21f74  488d0d3f7b2c00          LEA RCX,[0x10e9aba]
00e21f7b  bf03000000              MOV EDI,0x3
00e21f80  488d05191a1700          LEA RAX,[0xf939a0]
00e21f87  e8d45e5fff              CALL 0x00417e60
00e21f8c  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e21f94  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e21f9c  833d3d76470100          CMP dword ptr [0x022995e0],0x0
00e21fa3  750a                    JNZ 0x00e21faf
00e21fa5  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e21fad  eb17                    JMP 0x00e21fc6
00e21faf  e80c1d65ff              CALL 0x00473cc0
00e21fb4  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00e21fbc  49890b                  MOV qword ptr [R11],RCX
00e21fbf  488b10                  MOV RDX,qword ptr [RAX]
00e21fc2  49895308                MOV qword ptr [R11 + 0x8],RDX
00e21fc6  488908                  MOV qword ptr [RAX],RCX
00e21fc9  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e21fd1  e92f120000              JMP 0x00e23205
00e21fd6  b802000000              MOV EAX,0x2
00e21fdb  b902000000              MOV ECX,0x2
00e21fe0  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e21fe8  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e21ff0  4c8b9c24d00e0000        MOV R11,qword ptr [RSP + 0xed0]
00e21ff8  4c8ba42408020000        MOV R12,qword ptr [RSP + 0x208]
00e22000  4d39e3                  CMP R11,R12
00e22003  7d14                    JGE 0x00e22019
00e22005  4c8bac2428020000        MOV R13,qword ptr [RSP + 0x228]
00e2200d  4d39eb                  CMP R11,R13
00e22010  410f9cc5                SETL R13B
00e22014  4d39e3                  CMP R11,R12
00e22017  eb21                    JMP 0x00e2203a
00e22019  4d89df                  MOV R15,R11
00e2201c  4d29e3                  SUB R11,R12
00e2201f  4889d6                  MOV RSI,RDX
00e22022  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e2202a  4c39da                  CMP RDX,R11
00e2202d  410f9fc5                SETG R13B
00e22031  4d39e7                  CMP R15,R12
00e22034  4889f2                  MOV RDX,RSI
00e22037  4d89fb                  MOV R11,R15
00e2203a  4488ac2406020000        MOV byte ptr [RSP + 0x206],R13B
00e22042  440f11bc2408090000      MOVUPS xmmword ptr [RSP + 0x908],XMM15
00e2204b  488dbc2410090000        LEA RDI,[RSP + 0x910]
00e22053  488d7fd0                LEA RDI,[RDI + -0x30]
00e22057  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e22060  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22065  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2206a  e8f32265ff              CALL 0x00474362
00e2206f  488b6d00                MOV RBP,qword ptr [RBP]
00e22073  0f8d1f010000            JGE 0x00e22198
00e22079  440f11bc24e0090000      MOVUPS xmmword ptr [RSP + 0x9e0],XMM15
00e22082  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e2208a  488d7fd0                LEA RDI,[RDI + -0x30]
00e2208e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e22097  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e220a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e220a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e220aa  e8b32265ff              CALL 0x00474362
00e220af  488b6d00                MOV RBP,qword ptr [RBP]
00e220b3  4c8ba42438020000        MOV R12,qword ptr [RSP + 0x238]
00e220bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e220c0  4d39e3                  CMP R11,R12
00e220c3  0f832c110000            JNC 0x00e231f5
00e220c9  4c8ba42488020000        MOV R12,qword ptr [RSP + 0x288]
00e220d1  4d8b6c2438              MOV R13,qword ptr [R12 + 0x38]
00e220d6  4d8b642440              MOV R12,qword ptr [R12 + 0x40]
00e220db  4d8b6d30                MOV R13,qword ptr [R13 + 0x30]
00e220df  49c1e304                SHL R11,0x4
00e220e3  4c8bbc2498020000        MOV R15,qword ptr [RSP + 0x298]
00e220eb  4b8b3c1f                MOV RDI,qword ptr [R15 + R11*0x1]
00e220ef  4b8b741f08              MOV RSI,qword ptr [R15 + R11*0x1 + 0x8]
00e220f4  4c8d1d304f2d00          LEA R11,[0x10f702b]
00e220fb  4c891c24                MOV qword ptr [RSP],R11
00e220ff  48c744240809000000      MOV qword ptr [RSP + 0x8],0x9
00e22108  4989d0                  MOV R8,RDX
00e2210b  4989c9                  MOV R9,RCX
00e2210e  4989c2                  MOV R10,RAX
00e22111  4c89e0                  MOV RAX,R12
00e22114  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e2211c  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e22124  41ffd5                  CALL R13
00e22127  488b542410              MOV RDX,qword ptr [RSP + 0x10]
00e2212c  48899424e0090000        MOV qword ptr [RSP + 0x9e0],RDX
00e22134  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e2213c  488d742418              LEA RSI,[RSP + 0x18]
00e22141  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22146  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2214b  e83a2565ff              CALL 0x0047468a
00e22150  488b6d00                MOV RBP,qword ptr [RBP]
00e22154  488b9424e0090000        MOV RDX,qword ptr [RSP + 0x9e0]
00e2215c  4889942408090000        MOV qword ptr [RSP + 0x908],RDX
00e22164  488dbc2410090000        LEA RDI,[RSP + 0x910]
00e2216c  488db424e8090000        LEA RSI,[RSP + 0x9e8]
00e22174  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2217d  0f1f00                  NOP dword ptr [RAX]
00e22180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2218a  e8fb2465ff              CALL 0x0047468a
00e2218f  488b6d00                MOV RBP,qword ptr [RBP]
00e22193  e91b010000              JMP 0x00e222b3
00e22198  440f11bc24e0090000      MOVUPS xmmword ptr [RSP + 0x9e0],XMM15
00e221a1  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e221a9  488d7fd0                LEA RDI,[RDI + -0x30]
00e221ad  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e221b6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e221bf  90                      NOP
00e221c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e221c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e221ca  e8932165ff              CALL 0x00474362
00e221cf  488b6d00                MOV RBP,qword ptr [RBP]
00e221d3  4c89d8                  MOV RAX,R11
00e221d6  4c29e0                  SUB RAX,R12
00e221d9  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e221e1  4839c1                  CMP RCX,RAX
00e221e4  0f8606100000            JBE 0x00e231f0
00e221ea  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e221f2  4c8b5a38                MOV R11,qword ptr [RDX + 0x38]
00e221f6  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00e221fa  4d8b5b38                MOV R11,qword ptr [R11 + 0x38]
00e221fe  48c1e004                SHL RAX,0x4
00e22202  4c8ba424a0020000        MOV R12,qword ptr [RSP + 0x2a0]
00e2220a  498b3c04                MOV RDI,qword ptr [R12 + RAX*0x1]
00e2220e  498b740408              MOV RSI,qword ptr [R12 + RAX*0x1 + 0x8]
00e22213  4889d0                  MOV RAX,RDX
00e22216  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e2221e  4989d8                  MOV R8,RBX
00e22221  4c8d0d034e2d00          LEA R9,[0x10f702b]
00e22228  41ba09000000            MOV R10D,0x9
00e2222e  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e22236  41ffd3                  CALL R11
00e22239  488b1424                MOV RDX,qword ptr [RSP]
00e2223d  48899424e0090000        MOV qword ptr [RSP + 0x9e0],RDX
00e22245  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e2224d  488d742408              LEA RSI,[RSP + 0x8]
00e22252  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2225b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e22260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22265  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2226a  e81b2465ff              CALL 0x0047468a
00e2226f  488b6d00                MOV RBP,qword ptr [RBP]
00e22273  488b9424e0090000        MOV RDX,qword ptr [RSP + 0x9e0]
00e2227b  4889942408090000        MOV qword ptr [RSP + 0x908],RDX
00e22283  488dbc2410090000        LEA RDI,[RSP + 0x910]
00e2228b  488db424e8090000        LEA RSI,[RSP + 0x9e8]
00e22293  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2229c  0f1f4000                NOP dword ptr [RAX]
00e222a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e222a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e222aa  e8db2365ff              CALL 0x0047468a
00e222af  488b6d00                MOV RBP,qword ptr [RBP]
00e222b3  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00e222bb  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e222c3  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e222cb  4885c0                  TEST RAX,RAX
00e222ce  0f84e7000000            JZ 0x00e223bb
00e222d4  488bb424d00e0000        MOV RSI,qword ptr [RSP + 0xed0]
00e222dc  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00e222e4  4c39c6                  CMP RSI,R8
00e222e7  0f83f80e0000            JNC 0x00e231e5
00e222ed  4869f6b0000000          IMUL RSI,RSI,0xb0
00e222f4  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00e222fc  498d3c30                LEA RDI,[R8 + RSI*0x1]
00e22300  833dd972470100          CMP dword ptr [0x022995e0],0x0
00e22307  744f                    JZ 0x00e22358
00e22309  4889bc2420030000        MOV qword ptr [RSP + 0x320],RDI
00e22311  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e22319  488d0500b72700          LEA RAX,[0x109da20]
00e22320  4889fb                  MOV RBX,RDI
00e22323  e8d8675fff              CALL 0x00418b00
00e22328  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e22330  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e22338  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00e22340  488bb42468020000        MOV RSI,qword ptr [RSP + 0x268]
00e22348  488bbc2420030000        MOV RDI,qword ptr [RSP + 0x320]
00e22350  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00e22358  488d7ff0                LEA RDI,[RDI + -0x10]
00e2235c  0f1f4000                NOP dword ptr [RAX]
00e22360  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22365  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2236a  e8002065ff              CALL 0x0047436f
00e2236f  488b6d00                MOV RBP,qword ptr [RBP]
00e22373  4989443028              MOV qword ptr [R8 + RSI*0x1 + 0x28],RAX
00e22378  833d6172470100          CMP dword ptr [0x022995e0],0x0
00e2237f  90                      NOP
00e22380  7411                    JZ 0x00e22393
00e22382  e8391965ff              CALL 0x00473cc0
00e22387  49891b                  MOV qword ptr [R11],RBX
00e2238a  498b443030              MOV RAX,qword ptr [R8 + RSI*0x1 + 0x30]
00e2238f  49894308                MOV qword ptr [R11 + 0x8],RAX
00e22393  49895c3030              MOV qword ptr [R8 + RSI*0x1 + 0x30],RBX
00e22398  49894c3038              MOV qword ptr [R8 + RSI*0x1 + 0x38],RCX
00e2239d  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e223a5  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e223ad  488b02                  MOV RAX,qword ptr [RDX]
00e223b0  ffd0                    CALL RAX
00e223b2  4881c4c00e0000          ADD RSP,0xec0
00e223b9  5d                      POP RBP
00e223ba  c3                      RET
00e223bb  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e223c3  4c8b8c2470090000        MOV R9,qword ptr [RSP + 0x970]
00e223cb  4983f806                CMP R8,0x6
00e223cf  0f85bc060000            JNZ 0x00e22a91
00e223d5  41813952454a45          CMP dword ptr [R9],0x454a4552
00e223dc  0f1f4000                NOP dword ptr [RAX]
00e223e0  0f854b020000            JNZ 0x00e22631
00e223e6  66418179044354          CMP word ptr [R9 + 0x4],0x5443
00e223ed  7409                    JZ 0x00e223f8
00e223ef  4983f806                CMP R8,0x6
00e223f3  e93d020000              JMP 0x00e22635
00e223f8  e84352f2ff              CALL 0x00d47640
00e223fd  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e22405  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e2240d  488b8c2488090000        MOV RCX,qword ptr [RSP + 0x988]
00e22415  488b942490090000        MOV RDX,qword ptr [RSP + 0x990]
00e2241d  488bb42498090000        MOV RSI,qword ptr [RSP + 0x998]
00e22425  488d3df4b9cc00          LEA RDI,[0x1aede20]
00e2242c  4889c8                  MOV RAX,RCX
00e2242f  4889d3                  MOV RBX,RDX
00e22432  4889f1                  MOV RCX,RSI
00e22435  be01000000              MOV ESI,0x1
00e2243a  e801fb6eff              CALL 0x00511f40
00e2243f  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00e22447  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00e2244f  488b8c24a0090000        MOV RCX,qword ptr [RSP + 0x9a0]
00e22457  488b9424a8090000        MOV RDX,qword ptr [RSP + 0x9a8]
00e2245f  488bb424b0090000        MOV RSI,qword ptr [RSP + 0x9b0]
00e22467  488d3db2b9cc00          LEA RDI,[0x1aede20]
00e2246e  4889c8                  MOV RAX,RCX
00e22471  4889d3                  MOV RBX,RDX
00e22474  4889f1                  MOV RCX,RSI
00e22477  be01000000              MOV ESI,0x1
00e2247c  0f1f4000                NOP dword ptr [RAX]
00e22480  e8bbfa6eff              CALL 0x00511f40
00e22485  488dbc2458080000        LEA RDI,[RSP + 0x858]
00e2248d  488d358c93ce00          LEA RSI,[0x1b0b820]
00e22494  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2249d  0f1f00                  NOP dword ptr [RAX]
00e224a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e224a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e224aa  e8f72165ff              CALL 0x004746a6
00e224af  488b6d00                MOV RBP,qword ptr [RBP]
00e224b3  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00e224bb  888c2458080000          MOV byte ptr [RSP + 0x858],CL
00e224c2  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e224ca  48898c2470080000        MOV qword ptr [RSP + 0x870],RCX
00e224d2  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e224da  48898c2478080000        MOV qword ptr [RSP + 0x878],RCX
00e224e2  440f11bc2480080000      MOVUPS xmmword ptr [RSP + 0x880],XMM15
00e224eb  488b8c2440090000        MOV RCX,qword ptr [RSP + 0x940]
00e224f3  488b942448090000        MOV RDX,qword ptr [RSP + 0x948]
00e224fb  48898c2498080000        MOV qword ptr [RSP + 0x898],RCX
00e22503  48899424a0080000        MOV qword ptr [RSP + 0x8a0],RDX
00e2250b  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e22513  48898c24b8080000        MOV qword ptr [RSP + 0x8b8],RCX
00e2251b  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e22523  48898c24c0080000        MOV qword ptr [RSP + 0x8c0],RCX
00e2252b  48898424c8080000        MOV qword ptr [RSP + 0x8c8],RAX
00e22533  48899c24d0080000        MOV qword ptr [RSP + 0x8d0],RBX
00e2253b  488b842470090000        MOV RAX,qword ptr [RSP + 0x970]
00e22543  488b8c2478090000        MOV RCX,qword ptr [RSP + 0x978]
00e2254b  48898424d8080000        MOV qword ptr [RSP + 0x8d8],RAX
00e22553  48898c24e0080000        MOV qword ptr [RSP + 0x8e0],RCX
00e2255b  488b842480090000        MOV RAX,qword ptr [RSP + 0x980]
00e22563  48898424e8080000        MOV qword ptr [RSP + 0x8e8],RAX
00e2256b  488b8424c8090000        MOV RAX,qword ptr [RSP + 0x9c8]
00e22573  488b8c24d0090000        MOV RCX,qword ptr [RSP + 0x9d0]
00e2257b  488b9424d8090000        MOV RDX,qword ptr [RSP + 0x9d8]
00e22583  48898424f0080000        MOV qword ptr [RSP + 0x8f0],RAX
00e2258b  48898c24f8080000        MOV qword ptr [RSP + 0x8f8],RCX
00e22593  4889942400090000        MOV qword ptr [RSP + 0x900],RDX
00e2259b  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e225a3  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e225ab  4839c8                  CMP RAX,RCX
00e225ae  0f832c0c0000            JNC 0x00e231e0
00e225b4  4c69c0b0000000          IMUL R8,RAX,0xb0
00e225bb  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e225c3  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e225c7  833d1270470100          CMP dword ptr [0x022995e0],0x0
00e225ce  7427                    JZ 0x00e225f7
00e225d0  4889bc2408030000        MOV qword ptr [RSP + 0x308],RDI
00e225d8  488d0541b42700          LEA RAX,[0x109da20]
00e225df  4889fb                  MOV RBX,RDI
00e225e2  488d8c2458080000        LEA RCX,[RSP + 0x858]
00e225ea  e831655fff              CALL 0x00418b20
00e225ef  488bbc2408030000        MOV RDI,qword ptr [RSP + 0x308]
00e225f7  488db42458080000        LEA RSI,[RSP + 0x858]
00e225ff  90                      NOP
00e22600  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22605  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2260a  e8972065ff              CALL 0x004746a6
00e2260f  488b6d00                MOV RBP,qword ptr [RBP]
00e22613  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e2261b  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e22623  488b02                  MOV RAX,qword ptr [RDX]
00e22626  ffd0                    CALL RAX
00e22628  4881c4c00e0000          ADD RSP,0xec0
00e2262f  5d                      POP RBP
00e22630  c3                      RET
00e22631  4983f806                CMP R8,0x6
00e22635  0f8556040000            JNZ 0x00e22a91
00e2263b  41813952455649          CMP dword ptr [R9],0x49564552
00e22642  0f8549040000            JNZ 0x00e22a91
00e22648  66418179044557          CMP word ptr [R9 + 0x4],0x5745
00e2264f  0f853c040000            JNZ 0x00e22a91
00e22655  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e2265d  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e22665  e8b67eefff              CALL 0x00d1a520
00e2266a  483d18790000            CMP RAX,0x7918
00e22670  0f8dfb010000            JGE 0x00e22871
00e22676  488b842488090000        MOV RAX,qword ptr [RSP + 0x988]
00e2267e  488b9c2490090000        MOV RBX,qword ptr [RSP + 0x990]
00e22686  488b8c2498090000        MOV RCX,qword ptr [RSP + 0x998]
00e2268e  488d3d8bb7cc00          LEA RDI,[0x1aede20]
00e22695  be01000000              MOV ESI,0x1
00e2269a  e8a1f86eff              CALL 0x00511f40
00e2269f  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e226a7  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e226af  488b9424a0090000        MOV RDX,qword ptr [RSP + 0x9a0]
00e226b7  4c8b8424a8090000        MOV R8,qword ptr [RSP + 0x9a8]
00e226bf  488b8c24b0090000        MOV RCX,qword ptr [RSP + 0x9b0]
00e226c7  488d3d52b7cc00          LEA RDI,[0x1aede20]
00e226ce  be01000000              MOV ESI,0x1
00e226d3  4889d0                  MOV RAX,RDX
00e226d6  4c89c3                  MOV RBX,R8
00e226d9  e862f86eff              CALL 0x00511f40
00e226de  488dbc24a8070000        LEA RDI,[RSP + 0x7a8]
00e226e6  488d35e391ce00          LEA RSI,[0x1b0b8d0]
00e226ed  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e226f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e226ff  90                      NOP
00e22700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2270a  e8971f65ff              CALL 0x004746a6
00e2270f  488b6d00                MOV RBP,qword ptr [RBP]
00e22713  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e2271b  889424a8070000          MOV byte ptr [RSP + 0x7a8],DL
00e22722  440f11bc24d0070000      MOVUPS xmmword ptr [RSP + 0x7d0],XMM15
00e2272b  488b942440090000        MOV RDX,qword ptr [RSP + 0x940]
00e22733  4c8b842448090000        MOV R8,qword ptr [RSP + 0x948]
00e2273b  48899424e8070000        MOV qword ptr [RSP + 0x7e8],RDX
00e22743  4c898424f0070000        MOV qword ptr [RSP + 0x7f0],R8
00e2274b  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e22753  4889942408080000        MOV qword ptr [RSP + 0x808],RDX
00e2275b  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e22763  4889942410080000        MOV qword ptr [RSP + 0x810],RDX
00e2276b  4889842418080000        MOV qword ptr [RSP + 0x818],RAX
00e22773  48899c2420080000        MOV qword ptr [RSP + 0x820],RBX
00e2277b  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e22783  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e2278b  4889942428080000        MOV qword ptr [RSP + 0x828],RDX
00e22793  4c89842430080000        MOV qword ptr [RSP + 0x830],R8
00e2279b  488b942480090000        MOV RDX,qword ptr [RSP + 0x980]
00e227a3  4889942438080000        MOV qword ptr [RSP + 0x838],RDX
00e227ab  488b9424c8090000        MOV RDX,qword ptr [RSP + 0x9c8]
00e227b3  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e227bb  4c8b8c24d8090000        MOV R9,qword ptr [RSP + 0x9d8]
00e227c3  4889942440080000        MOV qword ptr [RSP + 0x840],RDX
00e227cb  4c89842448080000        MOV qword ptr [RSP + 0x848],R8
00e227d3  4c898c2450080000        MOV qword ptr [RSP + 0x850],R9
00e227db  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e227e3  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e227eb  4839c8                  CMP RAX,RCX
00e227ee  0f83e6090000            JNC 0x00e231da
00e227f4  4c69c0b0000000          IMUL R8,RAX,0xb0
00e227fb  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e22803  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e22807  833dd26d470100          CMP dword ptr [0x022995e0],0x0
00e2280e  7427                    JZ 0x00e22837
00e22810  4889bc2400030000        MOV qword ptr [RSP + 0x300],RDI
00e22818  488d0501b22700          LEA RAX,[0x109da20]
00e2281f  4889fb                  MOV RBX,RDI
00e22822  488d8c24a8070000        LEA RCX,[RSP + 0x7a8]
00e2282a  e8f1625fff              CALL 0x00418b20
00e2282f  488bbc2400030000        MOV RDI,qword ptr [RSP + 0x300]
00e22837  488db424a8070000        LEA RSI,[RSP + 0x7a8]
00e2283f  90                      NOP
00e22840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22845  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2284a  e8571e65ff              CALL 0x004746a6
00e2284f  488b6d00                MOV RBP,qword ptr [RBP]
00e22853  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e2285b  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e22863  488b02                  MOV RAX,qword ptr [RDX]
00e22866  ffd0                    CALL RAX
00e22868  4881c4c00e0000          ADD RSP,0xec0
00e2286f  5d                      POP RBP
00e22870  c3                      RET
00e22871  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e22879  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e22880  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e22888  488d1d76172f00          LEA RBX,[0x1114005]
00e2288f  b920000000              MOV ECX,0x20
00e22894  488d3d657c1100          LEA RDI,[0xf3a500]
00e2289b  488d3526023f01          LEA RSI,[0x2212ac8]
00e228a2  ffd2                    CALL RDX
00e228a4  488b842488090000        MOV RAX,qword ptr [RSP + 0x988]
00e228ac  488b9c2490090000        MOV RBX,qword ptr [RSP + 0x990]
00e228b4  488b8c2498090000        MOV RCX,qword ptr [RSP + 0x998]
00e228bc  488d3d5db5cc00          LEA RDI,[0x1aede20]
00e228c3  be01000000              MOV ESI,0x1
00e228c8  e873f66eff              CALL 0x00511f40
00e228cd  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e228d5  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e228dd  488b9424a0090000        MOV RDX,qword ptr [RSP + 0x9a0]
00e228e5  4c8b8424a8090000        MOV R8,qword ptr [RSP + 0x9a8]
00e228ed  488b8c24b0090000        MOV RCX,qword ptr [RSP + 0x9b0]
00e228f5  488d3d24b5cc00          LEA RDI,[0x1aede20]
00e228fc  be01000000              MOV ESI,0x1
00e22901  4889d0                  MOV RAX,RDX
00e22904  4c89c3                  MOV RBX,R8
00e22907  e834f66eff              CALL 0x00511f40
00e2290c  488dbc24f8060000        LEA RDI,[RSP + 0x6f8]
00e22914  488d356590ce00          LEA RSI,[0x1b0b980]
00e2291b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e22920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2292a  e8771d65ff              CALL 0x004746a6
00e2292f  488b6d00                MOV RBP,qword ptr [RBP]
00e22933  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e2293b  889424f8060000          MOV byte ptr [RSP + 0x6f8],DL
00e22942  440f11bc2420070000      MOVUPS xmmword ptr [RSP + 0x720],XMM15
00e2294b  488b942440090000        MOV RDX,qword ptr [RSP + 0x940]
00e22953  4c8b842448090000        MOV R8,qword ptr [RSP + 0x948]
00e2295b  4889942438070000        MOV qword ptr [RSP + 0x738],RDX
00e22963  4c89842440070000        MOV qword ptr [RSP + 0x740],R8
00e2296b  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e22973  4889942458070000        MOV qword ptr [RSP + 0x758],RDX
00e2297b  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e22983  4889942460070000        MOV qword ptr [RSP + 0x760],RDX
00e2298b  4889842468070000        MOV qword ptr [RSP + 0x768],RAX
00e22993  48899c2470070000        MOV qword ptr [RSP + 0x770],RBX
00e2299b  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e229a3  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e229ab  4889942478070000        MOV qword ptr [RSP + 0x778],RDX
00e229b3  4c89842480070000        MOV qword ptr [RSP + 0x780],R8
00e229bb  488b942480090000        MOV RDX,qword ptr [RSP + 0x980]
00e229c3  4889942488070000        MOV qword ptr [RSP + 0x788],RDX
00e229cb  488b9424c8090000        MOV RDX,qword ptr [RSP + 0x9c8]
00e229d3  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e229db  4c8b8c24d8090000        MOV R9,qword ptr [RSP + 0x9d8]
00e229e3  4889942490070000        MOV qword ptr [RSP + 0x790],RDX
00e229eb  4c89842498070000        MOV qword ptr [RSP + 0x798],R8
00e229f3  4c898c24a0070000        MOV qword ptr [RSP + 0x7a0],R9
00e229fb  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e22a03  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e22a0b  4839c8                  CMP RAX,RCX
00e22a0e  0f83c1070000            JNC 0x00e231d5
00e22a14  4c69c0b0000000          IMUL R8,RAX,0xb0
00e22a1b  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e22a23  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e22a27  833db26b470100          CMP dword ptr [0x022995e0],0x0
00e22a2e  7427                    JZ 0x00e22a57
00e22a30  4889bc24f8020000        MOV qword ptr [RSP + 0x2f8],RDI
00e22a38  488d05e1af2700          LEA RAX,[0x109da20]
00e22a3f  4889fb                  MOV RBX,RDI
00e22a42  488d8c24f8060000        LEA RCX,[RSP + 0x6f8]
00e22a4a  e8d1605fff              CALL 0x00418b20
00e22a4f  488bbc24f8020000        MOV RDI,qword ptr [RSP + 0x2f8]
00e22a57  488db424f8060000        LEA RSI,[RSP + 0x6f8]
00e22a5f  90                      NOP
00e22a60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22a65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22a6a  e8371c65ff              CALL 0x004746a6
00e22a6f  488b6d00                MOV RBP,qword ptr [RBP]
00e22a73  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e22a7b  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e22a83  488b02                  MOV RAX,qword ptr [RDX]
00e22a86  ffd0                    CALL RAX
00e22a88  4881c4c00e0000          ADD RSP,0xec0
00e22a8f  5d                      POP RBP
00e22a90  c3                      RET
00e22a91  4983f808                CMP R8,0x8
00e22a95  0f851a020000            JNZ 0x00e22cb5
00e22a9b  49ba444154414d41534b    MOV R10,0x4b53414d41544144
00e22aa5  4d3911                  CMP qword ptr [R9],R10
00e22aa8  0f8507020000            JNZ 0x00e22cb5
00e22aae  488b842488090000        MOV RAX,qword ptr [RSP + 0x988]
00e22ab6  488b9c2490090000        MOV RBX,qword ptr [RSP + 0x990]
00e22abe  488b8c2498090000        MOV RCX,qword ptr [RSP + 0x998]
00e22ac6  488d3d53b3cc00          LEA RDI,[0x1aede20]
00e22acd  be01000000              MOV ESI,0x1
00e22ad2  e869f46eff              CALL 0x00511f40
00e22ad7  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e22adf  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e22ae7  488b9424a0090000        MOV RDX,qword ptr [RSP + 0x9a0]
00e22aef  4c8b8424a8090000        MOV R8,qword ptr [RSP + 0x9a8]
00e22af7  488b8c24b0090000        MOV RCX,qword ptr [RSP + 0x9b0]
00e22aff  488d3d1ab3cc00          LEA RDI,[0x1aede20]
00e22b06  be01000000              MOV ESI,0x1
00e22b0b  4889d0                  MOV RAX,RDX
00e22b0e  4c89c3                  MOV RBX,R8
00e22b11  e82af46eff              CALL 0x00511f40
00e22b16  488dbc2448060000        LEA RDI,[RSP + 0x648]
00e22b1e  488d350b8fce00          LEA RSI,[0x1b0ba30]
00e22b25  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22b2a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22b2f  e8721b65ff              CALL 0x004746a6
00e22b34  488b6d00                MOV RBP,qword ptr [RBP]
00e22b38  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e22b40  88942448060000          MOV byte ptr [RSP + 0x648],DL
00e22b47  440f11bc2470060000      MOVUPS xmmword ptr [RSP + 0x670],XMM15
00e22b50  488b942440090000        MOV RDX,qword ptr [RSP + 0x940]
00e22b58  4c8b842448090000        MOV R8,qword ptr [RSP + 0x948]
00e22b60  4889942488060000        MOV qword ptr [RSP + 0x688],RDX
00e22b68  4c89842490060000        MOV qword ptr [RSP + 0x690],R8
00e22b70  488b9424b8090000        MOV RDX,qword ptr [RSP + 0x9b8]
00e22b78  4c8b8424c0090000        MOV R8,qword ptr [RSP + 0x9c0]
00e22b80  4889942498060000        MOV qword ptr [RSP + 0x698],RDX
00e22b88  4c898424a0060000        MOV qword ptr [RSP + 0x6a0],R8
00e22b90  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e22b98  48899424a8060000        MOV qword ptr [RSP + 0x6a8],RDX
00e22ba0  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e22ba8  48899424b0060000        MOV qword ptr [RSP + 0x6b0],RDX
00e22bb0  48898424b8060000        MOV qword ptr [RSP + 0x6b8],RAX
00e22bb8  48899c24c0060000        MOV qword ptr [RSP + 0x6c0],RBX
00e22bc0  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e22bc8  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e22bd0  48899424c8060000        MOV qword ptr [RSP + 0x6c8],RDX
00e22bd8  4c898424d0060000        MOV qword ptr [RSP + 0x6d0],R8
00e22be0  488b942480090000        MOV RDX,qword ptr [RSP + 0x980]
00e22be8  48899424d8060000        MOV qword ptr [RSP + 0x6d8],RDX
00e22bf0  488b9424c8090000        MOV RDX,qword ptr [RSP + 0x9c8]
00e22bf8  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e22c00  4c8b8c24d8090000        MOV R9,qword ptr [RSP + 0x9d8]
00e22c08  48899424e0060000        MOV qword ptr [RSP + 0x6e0],RDX
00e22c10  4c898424e8060000        MOV qword ptr [RSP + 0x6e8],R8
00e22c18  4c898c24f0060000        MOV qword ptr [RSP + 0x6f0],R9
00e22c20  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e22c28  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e22c30  4839c8                  CMP RAX,RCX
00e22c33  0f8397050000            JNC 0x00e231d0
00e22c39  4c69c0b0000000          IMUL R8,RAX,0xb0
00e22c40  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e22c48  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e22c4c  833d8d69470100          CMP dword ptr [0x022995e0],0x0
00e22c53  7427                    JZ 0x00e22c7c
00e22c55  4889bc24f0020000        MOV qword ptr [RSP + 0x2f0],RDI
00e22c5d  488d05bcad2700          LEA RAX,[0x109da20]
00e22c64  4889fb                  MOV RBX,RDI
00e22c67  488d8c2448060000        LEA RCX,[RSP + 0x648]
00e22c6f  e8ac5e5fff              CALL 0x00418b20
00e22c74  488bbc24f0020000        MOV RDI,qword ptr [RSP + 0x2f0]
00e22c7c  488db42448060000        LEA RSI,[RSP + 0x648]
00e22c84  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22c89  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22c8e  e8131a65ff              CALL 0x004746a6
00e22c93  488b6d00                MOV RBP,qword ptr [RBP]
00e22c97  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e22c9f  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e22ca7  488b02                  MOV RAX,qword ptr [RDX]
00e22caa  ffd0                    CALL RAX
00e22cac  4881c4c00e0000          ADD RSP,0xec0
00e22cb3  5d                      POP RBP
00e22cb4  c3                      RET
00e22cb5  4983f807                CMP R8,0x7
00e22cb9  0f8512020000            JNZ 0x00e22ed1
00e22cbf  4181394f425345          CMP dword ptr [R9],0x4553424f
00e22cc6  0f8505020000            JNZ 0x00e22ed1
00e22ccc  66418179045256          CMP word ptr [R9 + 0x4],0x5652
00e22cd3  0f85f8010000            JNZ 0x00e22ed1
00e22cd9  4180790645              CMP byte ptr [R9 + 0x6],0x45
00e22cde  6690                    NOP
00e22ce0  0f85eb010000            JNZ 0x00e22ed1
00e22ce6  488b842488090000        MOV RAX,qword ptr [RSP + 0x988]
00e22cee  488b9c2490090000        MOV RBX,qword ptr [RSP + 0x990]
00e22cf6  488b8c2498090000        MOV RCX,qword ptr [RSP + 0x998]
00e22cfe  488d3d1bb1cc00          LEA RDI,[0x1aede20]
00e22d05  be01000000              MOV ESI,0x1
00e22d0a  e831f26eff              CALL 0x00511f40
00e22d0f  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e22d17  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e22d1f  488b9424a0090000        MOV RDX,qword ptr [RSP + 0x9a0]
00e22d27  4c8b8424a8090000        MOV R8,qword ptr [RSP + 0x9a8]
00e22d2f  488b8c24b0090000        MOV RCX,qword ptr [RSP + 0x9b0]
00e22d37  488d3de2b0cc00          LEA RDI,[0x1aede20]
00e22d3e  be01000000              MOV ESI,0x1
00e22d43  4889d0                  MOV RAX,RDX
00e22d46  4c89c3                  MOV RBX,R8
00e22d49  e8f2f16eff              CALL 0x00511f40
00e22d4e  488dbc2498050000        LEA RDI,[RSP + 0x598]
00e22d56  488d35838dce00          LEA RSI,[0x1b0bae0]
00e22d5d  0f1f00                  NOP dword ptr [RAX]
00e22d60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22d65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22d6a  e8371965ff              CALL 0x004746a6
00e22d6f  488b6d00                MOV RBP,qword ptr [RBP]
00e22d73  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e22d7b  88942498050000          MOV byte ptr [RSP + 0x598],DL
00e22d82  440f11bc24c0050000      MOVUPS xmmword ptr [RSP + 0x5c0],XMM15
00e22d8b  488b942440090000        MOV RDX,qword ptr [RSP + 0x940]
00e22d93  4c8b842448090000        MOV R8,qword ptr [RSP + 0x948]
00e22d9b  48899424d8050000        MOV qword ptr [RSP + 0x5d8],RDX
00e22da3  4c898424e0050000        MOV qword ptr [RSP + 0x5e0],R8
00e22dab  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e22db3  48899424f8050000        MOV qword ptr [RSP + 0x5f8],RDX
00e22dbb  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e22dc3  4889942400060000        MOV qword ptr [RSP + 0x600],RDX
00e22dcb  4889842408060000        MOV qword ptr [RSP + 0x608],RAX
00e22dd3  48899c2410060000        MOV qword ptr [RSP + 0x610],RBX
00e22ddb  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e22de3  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e22deb  4889942418060000        MOV qword ptr [RSP + 0x618],RDX
00e22df3  4c89842420060000        MOV qword ptr [RSP + 0x620],R8
00e22dfb  488b942480090000        MOV RDX,qword ptr [RSP + 0x980]
00e22e03  4889942428060000        MOV qword ptr [RSP + 0x628],RDX
00e22e0b  488b9424c8090000        MOV RDX,qword ptr [RSP + 0x9c8]
00e22e13  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e22e1b  4c8b8c24d8090000        MOV R9,qword ptr [RSP + 0x9d8]
00e22e23  4889942430060000        MOV qword ptr [RSP + 0x630],RDX
00e22e2b  4c89842438060000        MOV qword ptr [RSP + 0x638],R8
00e22e33  4c898c2440060000        MOV qword ptr [RSP + 0x640],R9
00e22e3b  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e22e43  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e22e4b  4839c8                  CMP RAX,RCX
00e22e4e  0f8377030000            JNC 0x00e231cb
00e22e54  4c69c0b0000000          IMUL R8,RAX,0xb0
00e22e5b  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e22e63  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e22e67  833d7267470100          CMP dword ptr [0x022995e0],0x0
00e22e6e  7427                    JZ 0x00e22e97
00e22e70  4889bc24e8020000        MOV qword ptr [RSP + 0x2e8],RDI
00e22e78  488d05a1ab2700          LEA RAX,[0x109da20]
00e22e7f  4889fb                  MOV RBX,RDI
00e22e82  488d8c2498050000        LEA RCX,[RSP + 0x598]
00e22e8a  e8915c5fff              CALL 0x00418b20
00e22e8f  488bbc24e8020000        MOV RDI,qword ptr [RSP + 0x2e8]
00e22e97  488db42498050000        LEA RSI,[RSP + 0x598]
00e22e9f  90                      NOP
00e22ea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22ea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22eaa  e8f71765ff              CALL 0x004746a6
00e22eaf  488b6d00                MOV RBP,qword ptr [RBP]
00e22eb3  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e22ebb  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e22ec3  488b02                  MOV RAX,qword ptr [RDX]
00e22ec6  ffd0                    CALL RAX
00e22ec8  4881c4c00e0000          ADD RSP,0xec0
00e22ecf  5d                      POP RBP
00e22ed0  c3                      RET
00e22ed1  4983f804                CMP R8,0x4
00e22ed5  0f85f6010000            JNZ 0x00e230d1
00e22edb  41813950415353          CMP dword ptr [R9],0x53534150
00e22ee2  0f85e9010000            JNZ 0x00e230d1
00e22ee8  488b842488090000        MOV RAX,qword ptr [RSP + 0x988]
00e22ef0  488b9c2490090000        MOV RBX,qword ptr [RSP + 0x990]
00e22ef8  488b8c2498090000        MOV RCX,qword ptr [RSP + 0x998]
00e22f00  488d3d19afcc00          LEA RDI,[0x1aede20]
00e22f07  be01000000              MOV ESI,0x1
00e22f0c  e82ff06eff              CALL 0x00511f40
00e22f11  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e22f19  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e22f21  488b9424a0090000        MOV RDX,qword ptr [RSP + 0x9a0]
00e22f29  4c8b8424a8090000        MOV R8,qword ptr [RSP + 0x9a8]
00e22f31  488b8c24b0090000        MOV RCX,qword ptr [RSP + 0x9b0]
00e22f39  488d3de0aecc00          LEA RDI,[0x1aede20]
00e22f40  be01000000              MOV ESI,0x1
00e22f45  4889d0                  MOV RAX,RDX
00e22f48  4c89c3                  MOV RBX,R8
00e22f4b  e8f0ef6eff              CALL 0x00511f40
00e22f50  488dbc24e8040000        LEA RDI,[RSP + 0x4e8]
00e22f58  488d35218ace00          LEA RSI,[0x1b0b980]
00e22f5f  90                      NOP
00e22f60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e22f65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e22f6a  e8371765ff              CALL 0x004746a6
00e22f6f  488b6d00                MOV RBP,qword ptr [RBP]
00e22f73  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e22f7b  889424e8040000          MOV byte ptr [RSP + 0x4e8],DL
00e22f82  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00e22f8b  488b942440090000        MOV RDX,qword ptr [RSP + 0x940]
00e22f93  4c8b842448090000        MOV R8,qword ptr [RSP + 0x948]
00e22f9b  4889942428050000        MOV qword ptr [RSP + 0x528],RDX
00e22fa3  4c89842430050000        MOV qword ptr [RSP + 0x530],R8
00e22fab  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e22fb3  4889942448050000        MOV qword ptr [RSP + 0x548],RDX
00e22fbb  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e22fc3  4889942450050000        MOV qword ptr [RSP + 0x550],RDX
00e22fcb  4889842458050000        MOV qword ptr [RSP + 0x558],RAX
00e22fd3  48899c2460050000        MOV qword ptr [RSP + 0x560],RBX
00e22fdb  488b942470090000        MOV RDX,qword ptr [RSP + 0x970]
00e22fe3  4c8b842478090000        MOV R8,qword ptr [RSP + 0x978]
00e22feb  4889942468050000        MOV qword ptr [RSP + 0x568],RDX
00e22ff3  4c89842470050000        MOV qword ptr [RSP + 0x570],R8
00e22ffb  488b942480090000        MOV RDX,qword ptr [RSP + 0x980]
00e23003  4889942478050000        MOV qword ptr [RSP + 0x578],RDX
00e2300b  488b9424c8090000        MOV RDX,qword ptr [RSP + 0x9c8]
00e23013  4c8b8424d0090000        MOV R8,qword ptr [RSP + 0x9d0]
00e2301b  4c8b8c24d8090000        MOV R9,qword ptr [RSP + 0x9d8]
00e23023  4889942480050000        MOV qword ptr [RSP + 0x580],RDX
00e2302b  4c89842488050000        MOV qword ptr [RSP + 0x588],R8
00e23033  4c898c2490050000        MOV qword ptr [RSP + 0x590],R9
00e2303b  488b8424d00e0000        MOV RAX,qword ptr [RSP + 0xed0]
00e23043  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e2304b  4839c8                  CMP RAX,RCX
00e2304e  0f8372010000            JNC 0x00e231c6
00e23054  4c69c0b0000000          IMUL R8,RAX,0xb0
00e2305b  4c8b8c2480020000        MOV R9,qword ptr [RSP + 0x280]
00e23063  4b8d3c01                LEA RDI,[R9 + R8*0x1]
00e23067  833d7265470100          CMP dword ptr [0x022995e0],0x0
00e2306e  7427                    JZ 0x00e23097
00e23070  4889bc24e0020000        MOV qword ptr [RSP + 0x2e0],RDI
00e23078  488d05a1a92700          LEA RAX,[0x109da20]
00e2307f  4889fb                  MOV RBX,RDI
00e23082  488d8c24e8040000        LEA RCX,[RSP + 0x4e8]
00e2308a  e8915a5fff              CALL 0x00418b20
00e2308f  488bbc24e0020000        MOV RDI,qword ptr [RSP + 0x2e0]
00e23097  488db424e8040000        LEA RSI,[RSP + 0x4e8]
00e2309f  90                      NOP
00e230a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e230a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e230aa  e8f71565ff              CALL 0x004746a6
00e230af  488b6d00                MOV RBP,qword ptr [RBP]
00e230b3  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e230bb  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e230c3  488b02                  MOV RAX,qword ptr [RDX]
00e230c6  ffd0                    CALL RAX
00e230c8  4881c4c00e0000          ADD RSP,0xec0
00e230cf  5d                      POP RBP
00e230d0  c3                      RET
00e230d1  488bb424d00e0000        MOV RSI,qword ptr [RSP + 0xed0]
00e230d9  4c8b842430020000        MOV R8,qword ptr [RSP + 0x230]
00e230e1  4c39c6                  CMP RSI,R8
00e230e4  0f83d1000000            JNC 0x00e231bb
00e230ea  4869f6b0000000          IMUL RSI,RSI,0xb0
00e230f1  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00e230f9  498d3c30                LEA RDI,[R8 + RSI*0x1]
00e230fd  833ddc64470100          CMP dword ptr [0x022995e0],0x0
00e23104  744f                    JZ 0x00e23155
00e23106  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e2310e  4889bc24d8020000        MOV qword ptr [RSP + 0x2d8],RDI
00e23116  488d0503a92700          LEA RAX,[0x109da20]
00e2311d  4889fb                  MOV RBX,RDI
00e23120  e8db595fff              CALL 0x00418b00
00e23125  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00e2312d  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e23135  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00e2313d  488bb42468020000        MOV RSI,qword ptr [RSP + 0x268]
00e23145  488bbc24d8020000        MOV RDI,qword ptr [RSP + 0x2d8]
00e2314d  4c8b842480020000        MOV R8,qword ptr [RSP + 0x280]
00e23155  488d7ff0                LEA RDI,[RDI + -0x10]
00e23159  0f1f8000000000          NOP dword ptr [RAX]
00e23160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e23165  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2316a  e8001265ff              CALL 0x0047436f
00e2316f  488b6d00                MOV RBP,qword ptr [RBP]
00e23173  4989443028              MOV qword ptr [R8 + RSI*0x1 + 0x28],RAX
00e23178  833d6164470100          CMP dword ptr [0x022995e0],0x0
00e2317f  90                      NOP
00e23180  7411                    JZ 0x00e23193
00e23182  e8390b65ff              CALL 0x00473cc0
00e23187  49891b                  MOV qword ptr [R11],RBX
00e2318a  498b443030              MOV RAX,qword ptr [R8 + RSI*0x1 + 0x30]
00e2318f  49894308                MOV qword ptr [R11 + 0x8],RAX
00e23193  49895c3030              MOV qword ptr [R8 + RSI*0x1 + 0x30],RBX
00e23198  49894c3038              MOV qword ptr [R8 + RSI*0x1 + 0x38],RCX
00e2319d  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00e231a5  488b9424b80e0000        MOV RDX,qword ptr [RSP + 0xeb8]
00e231ad  488b02                  MOV RAX,qword ptr [RDX]
00e231b0  ffd0                    CALL RAX
00e231b2  4881c4c00e0000          ADD RSP,0xec0
00e231b9  5d                      POP RBP
00e231ba  c3                      RET
00e231bb  4889f0                  MOV RAX,RSI
00e231be  4c89c1                  MOV RCX,R8
00e231c1  e89a0e65ff              CALL 0x00474060
00e231c6  e8950e65ff              CALL 0x00474060
00e231cb  e8900e65ff              CALL 0x00474060
00e231d0  e88b0e65ff              CALL 0x00474060
00e231d5  e8860e65ff              CALL 0x00474060
00e231da  e8810e65ff              CALL 0x00474060
00e231e0  e87b0e65ff              CALL 0x00474060
00e231e5  4889f0                  MOV RAX,RSI
00e231e8  4c89c1                  MOV RCX,R8
00e231eb  e8700e65ff              CALL 0x00474060
00e231f0  e86b0e65ff              CALL 0x00474060
00e231f5  4c89d8                  MOV RAX,R11
00e231f8  4c89e1                  MOV RCX,R12
00e231fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e23200  e85b0e65ff              CALL 0x00474060
00e23205  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e2320d  488b8c24500c0000        MOV RCX,qword ptr [RSP + 0xc50]
00e23215  4885c9                  TEST RCX,RCX
00e23218  742f                    JZ 0x00e23249
00e2321a  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00e23222  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00e2322a  48894e08                MOV qword ptr [RSI + 0x8],RCX
00e2322e  833dab63470100          CMP dword ptr [0x022995e0],0x0
00e23235  740f                    JZ 0x00e23246
00e23237  e8840a65ff              CALL 0x00473cc0
00e2323c  498913                  MOV qword ptr [R11],RDX
00e2323f  488b0e                  MOV RCX,qword ptr [RSI]
00e23242  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e23246  488916                  MOV qword ptr [RSI],RDX
00e23249  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e23251  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e23259  e88279efff              CALL 0x00d1abe0
00e2325e  440f11bc2460040000      MOVUPS xmmword ptr [RSP + 0x460],XMM15
00e23267  488dbc2468040000        LEA RDI,[RSP + 0x468]
00e2326f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e23278  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e23280  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e23285  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2328a  e8f31065ff              CALL 0x00474382
00e2328f  488b6d00                MOV RBP,qword ptr [RBP]
00e23293  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e2329b  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00e2329f  488bb180000000          MOV RSI,qword ptr [RCX + 0x80]
00e232a6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e232aa  4889c7                  MOV RDI,RAX
00e232ad  4889f0                  MOV RAX,RSI
00e232b0  4889de                  MOV RSI,RBX
00e232b3  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e232bb  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e232c3  ffd2                    CALL RDX
00e232c5  488b0c24                MOV RCX,qword ptr [RSP]
00e232c9  48898c2460040000        MOV qword ptr [RSP + 0x460],RCX
00e232d1  488dbc2468040000        LEA RDI,[RSP + 0x468]
00e232d9  488d742408              LEA RSI,[RSP + 0x8]
00e232de  6690                    NOP
00e232e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e232e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e232ea  e8e11365ff              CALL 0x004746d0
00e232ef  488b6d00                MOV RBP,qword ptr [RBP]
00e232f3  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00e232fb  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00e23303  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e2330b  488db42468040000        LEA RSI,[RSP + 0x468]
00e23313  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e2331c  0f1f4000                NOP dword ptr [RAX]
00e23320  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e23325  488d6c24f0              LEA RBP,[RSP + -0x10]
00e2332a  e8a11365ff              CALL 0x004746d0
00e2332f  488b6d00                MOV RBP,qword ptr [RBP]
00e23333  4885c0                  TEST RAX,RAX
00e23336  754e                    JNZ 0x00e23386
00e23338  0fb6942438040000        MOVZX EDX,byte ptr [RSP + 0x438]
00e23340  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00e23348  8816                    MOV byte ptr [RSI],DL
00e2334a  488b942430040000        MOV RDX,qword ptr [RSP + 0x430]
00e23352  4885d2                  TEST RDX,RDX
00e23355  742f                    JZ 0x00e23386
00e23357  488bb42428040000        MOV RSI,qword ptr [RSP + 0x428]
00e2335f  488bbc2450030000        MOV RDI,qword ptr [RSP + 0x350]
00e23367  48895708                MOV qword ptr [RDI + 0x8],RDX
00e2336b  833d6e62470100          CMP dword ptr [0x022995e0],0x0
00e23372  740f                    JZ 0x00e23383
00e23374  e8470965ff              CALL 0x00473cc0
00e23379  498933                  MOV qword ptr [R11],RSI
00e2337c  488b17                  MOV RDX,qword ptr [RDI]
00e2337f  49895308                MOV qword ptr [R11 + 0x8],RDX
00e23383  488937                  MOV qword ptr [RDI],RSI
00e23386  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e2338e  488b7278                MOV RSI,qword ptr [RDX + 0x78]
00e23392  488b8280000000          MOV RAX,qword ptr [RDX + 0x80]
00e23399  488b7628                MOV RSI,qword ptr [RSI + 0x28]
00e2339d  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e233a5  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e233ad  ffd6                    CALL RSI
00e233af  4885db                  TEST RBX,RBX
00e233b2  0f857f000000            JNZ 0x00e23437
00e233b8  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e233c0  488b0d99fd4301          MOV RCX,qword ptr [0x02263160]
00e233c7  488b059afd4301          MOV RAX,qword ptr [0x02263168]
00e233ce  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e233d2  ffd1                    CALL RCX
00e233d4  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e233dc  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00e233e4  488d0d65f52c00          LEA RCX,[0x10f2950]
00e233eb  bf06000000              MOV EDI,0x6
00e233f0  488d05c9911600          LEA RAX,[0xf8c5c0]
00e233f7  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e233ff  90                      NOP
00e23400  e8bb425fff              CALL 0x004176c0
00e23405  488b18                  MOV RBX,qword ptr [RAX]
00e23408  488d05518e1600          LEA RAX,[0xf8c260]
00e2340f  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e23417  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00e2341f  90                      NOP
00e23420  e89b425fff              CALL 0x004176c0
00e23425  4883780800              CMP qword ptr [RAX + 0x8],0x0
00e2342a  750b                    JNZ 0x00e23437
00e2342c  488b942460030000        MOV RDX,qword ptr [RSP + 0x360]
00e23434  c60201                  MOV byte ptr [RDX],0x1
00e23437  488b842418020000        MOV RAX,qword ptr [RSP + 0x218]
00e2343f  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e23447  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00e2344f  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00e23457  e994ebffff              JMP 0x00e21ff0
00e2345c  488908                  MOV qword ptr [RAX],RCX
00e2345f  488d842478030000        LEA RAX,[RSP + 0x378]
00e23467  e8f40f5fff              CALL 0x00414460
00e2346c  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00e23474  4885d2                  TEST RDX,RDX
00e23477  0f8492000000            JZ 0x00e2350f
00e2347d  488b0a                  MOV RCX,qword ptr [RDX]
00e23480  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e23484  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e2348c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e23490  4889b42468020000        MOV qword ptr [RSP + 0x268],RSI
00e23498  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e2349c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e234a4  488b12                  MOV RDX,qword ptr [RDX]
00e234a7  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e234af  488d05ea041700          LEA RAX,[0xf939a0]
00e234b6  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00e234be  6690                    NOP
00e234c0  e89b495fff              CALL 0x00417e60
00e234c5  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e234cd  48895008                MOV qword ptr [RAX + 0x8],RDX
00e234d1  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e234d9  48895010                MOV qword ptr [RAX + 0x10],RDX
00e234dd  833dfc60470100          CMP dword ptr [0x022995e0],0x0
00e234e4  750d                    JNZ 0x00e234f3
00e234e6  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e234ee  e969ffffff              JMP 0x00e2345c
00e234f3  e8c80765ff              CALL 0x00473cc0
00e234f8  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e23500  49890b                  MOV qword ptr [R11],RCX
00e23503  488b10                  MOV RDX,qword ptr [RAX]
00e23506  49895308                MOV qword ptr [R11 + 0x8],RDX
00e2350a  e94dffffff              JMP 0x00e2345c
00e2350f  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00e23517  e9e9fcffff              JMP 0x00e23205
00e2352e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e23533  e808e864ff              CALL 0x00471d40
00e23538  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e2353d  0f1f00                  NOP dword ptr [RAX]
00e23540  e9dbe4ffff              JMP 0x00e21a20
