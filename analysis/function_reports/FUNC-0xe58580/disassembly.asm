// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForImagesV2
// function_id: FUNC-0xe58580
// entry: 0xe58580  body_end(excl): 0xe59267
// instructions: 524

00e58580  4c8da42470fbffff        LEA R12,[RSP + -0x490]
00e58588  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5858c  0f86900c0000            JBE 0x00e59222
00e58592  55                      PUSH RBP
00e58593  4889e5                  MOV RBP,RSP
00e58596  4881ec08050000          SUB RSP,0x508
00e5859d  4889842418050000        MOV qword ptr [RSP + 0x518],RAX
00e585a5  4889b42438050000        MOV qword ptr [RSP + 0x538],RSI
00e585ad  4889bc2430050000        MOV qword ptr [RSP + 0x530],RDI
00e585b5  48898c2428050000        MOV qword ptr [RSP + 0x528],RCX
00e585bd  48899c2420050000        MOV qword ptr [RSP + 0x520],RBX
00e585c5  4889d8                  MOV RAX,RBX
00e585c8  4889cb                  MOV RBX,RCX
00e585cb  e85025ecff              CALL 0x00d1ab20
00e585d0  440f11bc2480040000      MOVUPS xmmword ptr [RSP + 0x480],XMM15
00e585d9  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e585e1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e585e6  488d6c24f0              LEA RBP,[RSP + -0x10]
00e585eb  e892bd61ff              CALL 0x00474382
00e585f0  488b6d00                MOV RBP,qword ptr [RBP]
00e585f4  488b8c2418050000        MOV RCX,qword ptr [RSP + 0x518]
00e585fc  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e58600  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e58604  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e58608  4889c7                  MOV RDI,RAX
00e5860b  4889f0                  MOV RAX,RSI
00e5860e  4889de                  MOV RSI,RBX
00e58611  488b9c2420050000        MOV RBX,qword ptr [RSP + 0x520]
00e58619  488b8c2428050000        MOV RCX,qword ptr [RSP + 0x528]
00e58621  ffd2                    CALL RDX
00e58623  488b1424                MOV RDX,qword ptr [RSP]
00e58627  4889942480040000        MOV qword ptr [RSP + 0x480],RDX
00e5862f  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e58637  488d742408              LEA RSI,[RSP + 0x8]
00e5863c  0f1f4000                NOP dword ptr [RAX]
00e58640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e58645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5864a  e881c061ff              CALL 0x004746d0
00e5864f  488b6d00                MOV RBP,qword ptr [RBP]
00e58653  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e5865b  48899424f8030000        MOV qword ptr [RSP + 0x3f8],RDX
00e58663  488dbc2400040000        LEA RDI,[RSP + 0x400]
00e5866b  488db42488040000        LEA RSI,[RSP + 0x488]
00e58673  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5867c  0f1f4000                NOP dword ptr [RAX]
00e58680  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e58685  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5868a  e841c061ff              CALL 0x004746d0
00e5868f  488b6d00                MOV RBP,qword ptr [RBP]
00e58693  4885c0                  TEST RAX,RAX
00e58696  0f842e020000            JZ 0x00e588ca
00e5869c  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e586a4  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e586ac  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e586b4  488b05f59c4001          MOV RAX,qword ptr [0x022623b0]
00e586bb  f20f10056591ca00        MOVSD XMM0,qword ptr [0x01b01828]
00e586c3  488b1d6691ca00          MOV RBX,qword ptr [0x01b01830]
00e586ca  488b0d6791ca00          MOV RCX,qword ptr [0x01b01838]
00e586d1  488b3d6891ca00          MOV RDI,qword ptr [0x01b01840]
00e586d8  488b356991ca00          MOV RSI,qword ptr [0x01b01848]
00e586df  4c8b056a91ca00          MOV R8,qword ptr [0x01b01850]
00e586e6  4c8b0d6b91ca00          MOV R9,qword ptr [0x01b01858]
00e586ed  4c8b156c91ca00          MOV R10,qword ptr [0x01b01860]
00e586f4  e84712eaff              CALL 0x00cf9940
00e586f9  488d05209f1e00          LEA RAX,[0x1042620]
00e58700  488d9c24f8030000        LEA RBX,[RSP + 0x3f8]
00e58708  e8b3735bff              CALL 0x0040fac0
00e5870d  4889c3                  MOV RBX,RAX
00e58710  488d05099f1e00          LEA RAX,[0x1042620]
00e58717  e844956cff              CALL 0x00521c60
00e5871c  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e58724  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e5872c  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e58734  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e5873c  0f1f4000                NOP dword ptr [RAX]
00e58740  e81b32ecff              CALL 0x00d1b960
00e58745  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e5874d  488dbc2478030000        LEA RDI,[RSP + 0x378]
00e58755  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5875e  6690                    NOP
00e58760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e58765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5876a  e813bc61ff              CALL 0x00474382
00e5876f  488b6d00                MOV RBP,qword ptr [RBP]
00e58773  488d15461d0e00          LEA RDX,[0xf3a4c0]
00e5877a  4889942478030000        MOV qword ptr [RSP + 0x378],RDX
00e58782  4c8d1dd791c900          LEA R11,[0x1af1960]
00e58789  4c899c2480030000        MOV qword ptr [RSP + 0x380],R11
00e58791  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e58799  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e587a1  31c0                    XOR EAX,EAX
00e587a3  e8581060ff              CALL 0x00459800
00e587a8  e873755bff              CALL 0x0040fd20
00e587ad  488d150c1d0e00          LEA RDX,[0xf3a4c0]
00e587b4  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00e587bc  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e587c4  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e587cc  4c8d1d9d91c900          LEA R11,[0x1af1970]
00e587d3  4c899c24a0030000        MOV qword ptr [RSP + 0x3a0],R11
00e587db  488b842430050000        MOV RAX,qword ptr [RSP + 0x530]
00e587e3  488b9c2438050000        MOV RBX,qword ptr [RSP + 0x538]
00e587eb  e830755bff              CALL 0x0040fd20
00e587f0  488d15c91c0e00          LEA RDX,[0xf3a4c0]
00e587f7  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e587ff  48898424b0030000        MOV qword ptr [RSP + 0x3b0],RAX
00e58807  48899424b8030000        MOV qword ptr [RSP + 0x3b8],RDX
00e5880f  4c8d1d6a91c900          LEA R11,[0x1af1980]
00e58816  4c899c24c0030000        MOV qword ptr [RSP + 0x3c0],R11
00e5881e  4c8b9c24e8000000        MOV R11,qword ptr [RSP + 0xe8]
00e58826  4d85db                  TEST R11,R11
00e58829  7406                    JZ 0x00e58831
00e5882b  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e5882f  eb03                    JMP 0x00e58834
00e58831  4c89d8                  MOV RAX,R11
00e58834  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e5883c  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e58844  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e5884c  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e58854  488d0d3591c900          LEA RCX,[0x1af1990]
00e5885b  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e58863  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e5886b  e830745bff              CALL 0x0040fca0
00e58870  488d0dc91d0e00          LEA RCX,[0xf3a640]
00e58877  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00e5887f  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00e58887  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e5888c  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e58895  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5889d  bb02000000              MOV EBX,0x2
00e588a2  31c9                    XOR ECX,ECX
00e588a4  31ff                    XOR EDI,EDI
00e588a6  488db42478030000        LEA RSI,[RSP + 0x378]
00e588ae  41b808000000            MOV R8D,0x8
00e588b4  4d89c1                  MOV R9,R8
00e588b7  e804d0c7ff              CALL 0x00ad58c0
00e588bc  bb0d000000              MOV EBX,0xd
00e588c1  488d051b262a00          LEA RAX,[0x10faee3]
00e588c8  eb15                    JMP 0x00e588df
00e588ca  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e588d2  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e588da  e86155ecff              CALL 0x00d1de40
00e588df  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e588e7  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e588ef  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e588f7  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e588ff  90                      NOP
00e58900  e85b21ecff              CALL 0x00d1aa60
00e58905  bb0a000000              MOV EBX,0xa
00e5890a  e8514863ff              CALL 0x0048d160
00e5890f  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e58917  48890c24                MOV qword ptr [RSP],RCX
00e5891b  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e58923  48894c2408              MOV qword ptr [RSP + 0x8],RCX
00e58928  488b8c2438050000        MOV RCX,qword ptr [RSP + 0x538]
00e58930  488d3dc185c900          LEA RDI,[0x1af0ef8]
00e58937  be01000000              MOV ESI,0x1
00e5893c  4989c0                  MOV R8,RAX
00e5893f  4989d9                  MOV R9,RBX
00e58942  4989fa                  MOV R10,RDI
00e58945  4989f3                  MOV R11,RSI
00e58948  31c0                    XOR EAX,EAX
00e5894a  488b9c2430050000        MOV RBX,qword ptr [RSP + 0x530]
00e58952  e8890d60ff              CALL 0x004596e0
00e58957  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e5895f  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e58967  488b8c2418050000        MOV RCX,qword ptr [RSP + 0x518]
00e5896f  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e58973  488b7110                MOV RSI,qword ptr [RCX + 0x10]
00e58977  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e5897b  4889f0                  MOV RAX,RSI
00e5897e  6690                    NOP
00e58980  ffd2                    CALL RDX
00e58982  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e5898a  bbfd010000              MOV EBX,0x1fd
00e5898f  488d053c6f2e00          LEA RAX,[0x113f8d2]
00e58996  e8a549b5ff              CALL 0x009ad340
00e5899b  440f11bc2498010000      MOVUPS xmmword ptr [RSP + 0x198],XMM15
00e589a4  440f11bc24a8010000      MOVUPS xmmword ptr [RSP + 0x1a8],XMM15
00e589ad  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e589b5  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e589bd  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e589c5  48b9005847f80d000000    MOV RCX,0xdf8475800
00e589cf  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e589d7  48c78424b001000010270000  MOV qword ptr [RSP + 0x1b0],0x2710
00e589e3  488b8c2420050000        MOV RCX,qword ptr [RSP + 0x520]
00e589eb  488b9148010000          MOV RDX,qword ptr [RCX + 0x148]
00e589f2  488b842428050000        MOV RAX,qword ptr [RSP + 0x528]
00e589fa  ffd2                    CALL RDX
00e589fc  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00e58a04  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e58a0c  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e58a14  4889bc24a8020000        MOV qword ptr [RSP + 0x2a8],RDI
00e58a1c  4889b424b0020000        MOV qword ptr [RSP + 0x2b0],RSI
00e58a24  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e58a2c  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e58a34  0f10842498020000        MOVUPS XMM0,xmmword ptr [RSP + 0x298]
00e58a3c  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e58a44  0f108424a8020000        MOVUPS XMM0,xmmword ptr [RSP + 0x2a8]
00e58a4c  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e58a54  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e58a5c  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e58a64  488d842498010000        LEA RAX,[RSP + 0x198]
00e58a6c  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e58a74  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e58a7c  0f1f4000                NOP dword ptr [RAX]
00e58a80  e85bf8ffff              CALL 0x00e582e0
00e58a85  4885db                  TEST RBX,RBX
00e58a88  0f84e8040000            JZ 0x00e58f76
00e58a8e  888424b7000000          MOV byte ptr [RSP + 0xb7],AL
00e58a95  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00e58a9d  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e58aa5  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e58aad  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e58ab5  e8a62eecff              CALL 0x00d1b960
00e58aba  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e58ac2  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00e58acb  440f11bc2408030000      MOVUPS xmmword ptr [RSP + 0x308],XMM15
00e58ad4  440f11bc2418030000      MOVUPS xmmword ptr [RSP + 0x318],XMM15
00e58add  440f11bc2428030000      MOVUPS xmmword ptr [RSP + 0x328],XMM15
00e58ae6  488d0dd3190e00          LEA RCX,[0xf3a4c0]
00e58aed  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e58af5  488d15b48ec900          LEA RDX,[0x1af19b0]
00e58afc  4889942400030000        MOV qword ptr [RSP + 0x300],RDX
00e58b04  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e58b0c  4885d2                  TEST RDX,RDX
00e58b0f  7406                    JZ 0x00e58b17
00e58b11  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e58b15  eb03                    JMP 0x00e58b1a
00e58b17  4889d3                  MOV RBX,RDX
00e58b1a  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00e58b22  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e58b2a  4889942410030000        MOV qword ptr [RSP + 0x310],RDX
00e58b32  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e58b3a  488d157f8ec900          LEA RDX,[0x1af19c0]
00e58b41  4889942420030000        MOV qword ptr [RSP + 0x320],RDX
00e58b49  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e58b51  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e58b59  e8c2715bff              CALL 0x0040fd20
00e58b5e  488d0d5b190e00          LEA RCX,[0xf3a4c0]
00e58b65  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e58b6d  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00e58b75  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e58b7a  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e58b83  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e58b8b  bb02000000              MOV EBX,0x2
00e58b90  31ff                    XOR EDI,EDI
00e58b92  488db424f8020000        LEA RSI,[RSP + 0x2f8]
00e58b9a  41b804000000            MOV R8D,0x4
00e58ba0  4d89c1                  MOV R9,R8
00e58ba3  31c9                    XOR ECX,ECX
00e58ba5  e816cdc7ff              CALL 0x00ad58c0
00e58baa  488b8c2420050000        MOV RCX,qword ptr [RSP + 0x520]
00e58bb2  488b9148010000          MOV RDX,qword ptr [RCX + 0x148]
00e58bb9  488b842428050000        MOV RAX,qword ptr [RSP + 0x528]
00e58bc1  ffd2                    CALL RDX
00e58bc3  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e58bcb  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00e58bd3  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e58bdb  4889bc2480020000        MOV qword ptr [RSP + 0x280],RDI
00e58be3  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00e58beb  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e58bf3  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e58bfb  0f10842470020000        MOVUPS XMM0,xmmword ptr [RSP + 0x270]
00e58c03  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e58c0b  0f10842480020000        MOVUPS XMM0,xmmword ptr [RSP + 0x280]
00e58c13  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e58c1b  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e58c23  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e58c2b  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e58c33  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e58c37  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e58c3f  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e58c47  e87460b2ff              CALL 0x0097ecc0
00e58c4c  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e58c50  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00e58c54  488b7050                MOV RSI,qword ptr [RAX + 0x50]
00e58c58  488b7830                MOV RDI,qword ptr [RAX + 0x30]
00e58c5c  0f1f4000                NOP dword ptr [RAX]
00e58c60  4885c9                  TEST RCX,RCX
00e58c63  0f8430010000            JZ 0x00e58d99
00e58c69  4889bc2408010000        MOV qword ptr [RSP + 0x108],RDI
00e58c71  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e58c79  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00e58c81  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e58c89  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e58c91  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e58c99  e8c22cecff              CALL 0x00d1b960
00e58c9e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e58ca6  440f11bc24b8020000      MOVUPS xmmword ptr [RSP + 0x2b8],XMM15
00e58caf  440f11bc24c8020000      MOVUPS xmmword ptr [RSP + 0x2c8],XMM15
00e58cb8  440f11bc24d8020000      MOVUPS xmmword ptr [RSP + 0x2d8],XMM15
00e58cc1  440f11bc24e8020000      MOVUPS xmmword ptr [RSP + 0x2e8],XMM15
00e58cca  488d0def170e00          LEA RCX,[0xf3a4c0]
00e58cd1  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e58cd9  488d15f08cc900          LEA RDX,[0x1af19d0]
00e58ce0  48899424c0020000        MOV qword ptr [RSP + 0x2c0],RDX
00e58ce8  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e58cf0  4885d2                  TEST RDX,RDX
00e58cf3  7404                    JZ 0x00e58cf9
00e58cf5  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e58cf9  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00e58d01  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e58d09  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e58d11  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00e58d19  488d15c08cc900          LEA RDX,[0x1af19e0]
00e58d20  48899424e0020000        MOV qword ptr [RSP + 0x2e0],RDX
00e58d28  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e58d30  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e58d38  e8e36f5bff              CALL 0x0040fd20
00e58d3d  488d0d7c170e00          LEA RCX,[0xf3a4c0]
00e58d44  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00e58d4c  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00e58d54  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e58d59  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e58d62  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e58d6a  bb02000000              MOV EBX,0x2
00e58d6f  31ff                    XOR EDI,EDI
00e58d71  488db424b8020000        LEA RSI,[RSP + 0x2b8]
00e58d79  41b804000000            MOV R8D,0x4
00e58d7f  4d89c1                  MOV R9,R8
00e58d82  31c9                    XOR ECX,ECX
00e58d84  e837cbc7ff              CALL 0x00ad58c0
00e58d89  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e58d91  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e58d99  4883fe04                CMP RSI,0x4
00e58d9d  751e                    JNZ 0x00e58dbd
00e58d9f  813a6e6f6e65            CMP dword ptr [RDX],0x656e6f6e
00e58da5  0f84c3010000            JZ 0x00e58f6e
00e58dab  4883fe04                CMP RSI,0x4
00e58daf  750c                    JNZ 0x00e58dbd
00e58db1  813a7a736574            CMP dword ptr [RDX],0x7465737a
00e58db7  0f84b1010000            JZ 0x00e58f6e
00e58dbd  488b8c2418050000        MOV RCX,qword ptr [RSP + 0x518]
00e58dc5  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e58dc9  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e58dcd  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e58dd1  ffd1                    CALL RCX
00e58dd3  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e58ddb  488b8c2420050000        MOV RCX,qword ptr [RSP + 0x520]
00e58de3  488b9148010000          MOV RDX,qword ptr [RCX + 0x148]
00e58dea  488b842428050000        MOV RAX,qword ptr [RSP + 0x528]
00e58df2  ffd2                    CALL RDX
00e58df4  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e58dfc  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e58e04  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00e58e0c  4889bc2458020000        MOV qword ptr [RSP + 0x258],RDI
00e58e14  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e58e1c  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e58e24  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e58e2c  0f10842448020000        MOVUPS XMM0,xmmword ptr [RSP + 0x248]
00e58e34  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e58e3c  0f10842458020000        MOVUPS XMM0,xmmword ptr [RSP + 0x258]
00e58e44  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e58e4c  440f11bc2488010000      MOVUPS xmmword ptr [RSP + 0x188],XMM15
00e58e55  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e58e5d  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e58e65  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e58e6d  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e58e75  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e58e7d  488b4308                MOV RAX,qword ptr [RBX + 0x8]
00e58e81  488b9c2418020000        MOV RBX,qword ptr [RSP + 0x218]
00e58e89  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e58e91  488dbc2488010000        LEA RDI,[RSP + 0x188]
00e58e99  41b801000000            MOV R8D,0x1
00e58e9f  4889f1                  MOV RCX,RSI
00e58ea2  4c89c6                  MOV RSI,R8
00e58ea5  e8b626b2ff              CALL 0x0097b560
00e58eaa  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e58eae  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00e58eb2  4885c9                  TEST RCX,RCX
00e58eb5  0f84b3000000            JZ 0x00e58f6e
00e58ebb  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e58ec3  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e58ecb  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e58ed3  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e58edb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e58ee0  e87b2aecff              CALL 0x00d1b960
00e58ee5  440f11bc24f8010000      MOVUPS xmmword ptr [RSP + 0x1f8],XMM15
00e58eee  440f11bc2408020000      MOVUPS xmmword ptr [RSP + 0x208],XMM15
00e58ef7  488d0dc2150e00          LEA RCX,[0xf3a4c0]
00e58efe  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e58f06  488d15e38ac900          LEA RDX,[0x1af19f0]
00e58f0d  4889942400020000        MOV qword ptr [RSP + 0x200],RDX
00e58f15  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e58f1d  0f1f00                  NOP dword ptr [RAX]
00e58f20  4885d2                  TEST RDX,RDX
00e58f23  7404                    JZ 0x00e58f29
00e58f25  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e58f29  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e58f31  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e58f39  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e58f41  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e58f46  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e58f4f  bb02000000              MOV EBX,0x2
00e58f54  31c9                    XOR ECX,ECX
00e58f56  31ff                    XOR EDI,EDI
00e58f58  488db424f8010000        LEA RSI,[RSP + 0x1f8]
00e58f60  41b802000000            MOV R8D,0x2
00e58f66  4d89c1                  MOV R9,R8
00e58f69  e852c9c7ff              CALL 0x00ad58c0
00e58f6e  0fb68424b7000000        MOVZX EAX,byte ptr [RSP + 0xb7]
00e58f76  84c0                    TEST AL,AL
00e58f78  0f848f020000            JZ 0x00e5920d
00e58f7e  488b0d2b944001          MOV RCX,qword ptr [0x022623b0]
00e58f85  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e58f8d  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e58f95  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e58f9d  0f1f00                  NOP dword ptr [RAX]
00e58fa0  e8fb1fecff              CALL 0x00d1afa0
00e58fa5  440f11bc2438030000      MOVUPS xmmword ptr [RSP + 0x338],XMM15
00e58fae  440f11bc2448030000      MOVUPS xmmword ptr [RSP + 0x348],XMM15
00e58fb7  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00e58fc0  440f11bc2468030000      MOVUPS xmmword ptr [RSP + 0x368],XMM15
00e58fc9  f20f1005a77ec900        MOVSD XMM0,qword ptr [0x01af0e78]
00e58fd1  f20f11842438030000      MOVSD qword ptr [RSP + 0x338],XMM0
00e58fda  488d0d800c2b00          LEA RCX,[0x1109c61]
00e58fe1  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e58fe9  48c784244803000019000000  MOV qword ptr [RSP + 0x348],0x19
00e58ff5  b908000000              MOV ECX,0x8
00e58ffa  4889c7                  MOV RDI,RAX
00e58ffd  4889de                  MOV RSI,RBX
00e59000  31c0                    XOR EAX,EAX
00e59002  488d1d66c62900          LEA RBX,[0x10f566f]
00e59009  e8720460ff              CALL 0x00459480
00e5900e  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e59016  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e5901e  4c8d052d092900          LEA R8,[0x10e9952]
00e59025  4c89842460030000        MOV qword ptr [RSP + 0x360],R8
00e5902d  48c784246803000003000000  MOV qword ptr [RSP + 0x368],0x3
00e59039  f20f10842438030000      MOVSD XMM0,qword ptr [RSP + 0x338]
00e59042  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e5904a  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e59052  4c8b942470030000        MOV R10,qword ptr [RSP + 0x370]
00e5905a  4889c7                  MOV RDI,RAX
00e5905d  4889de                  MOV RSI,RBX
00e59060  41b903000000            MOV R9D,0x3
00e59066  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e5906e  4889cb                  MOV RBX,RCX
00e59071  4889d1                  MOV RCX,RDX
00e59074  e8c708eaff              CALL 0x00cf9940
00e59079  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e59081  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e59089  e8d228ecff              CALL 0x00d1b960
00e5908e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e59096  488b9c2428050000        MOV RBX,qword ptr [RSP + 0x528]
00e5909e  488b842420050000        MOV RAX,qword ptr [RSP + 0x520]
00e590a6  e855c9eeff              CALL 0x00d45a00
00e590ab  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e590b3  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e590bb  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e590c4  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00e590cd  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e590d5  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e590dd  0f1f00                  NOP dword ptr [RAX]
00e590e0  e83b6c5bff              CALL 0x0040fd20
00e590e5  488d0dd4130e00          LEA RCX,[0xf3a4c0]
00e590ec  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e590f4  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e590fc  b810270000              MOV EAX,0x2710
00e59101  e89a6b5bff              CALL 0x0040fca0
00e59106  488d0df3150e00          LEA RCX,[0xf3a700]
00e5910d  48898c24c8010000        MOV qword ptr [RSP + 0x1c8],RCX
00e59115  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e5911d  488d05f65a2d00          LEA RAX,[0x112ec1a]
00e59124  bb39000000              MOV EBX,0x39
00e59129  488d8c24b8010000        LEA RCX,[RSP + 0x1b8]
00e59131  bf02000000              MOV EDI,0x2
00e59136  4889fe                  MOV RSI,RDI
00e59139  e882706aff              CALL 0x005001c0
00e5913e  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e59146  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e5914e  440f11bc24d8010000      MOVUPS xmmword ptr [RSP + 0x1d8],XMM15
00e59157  440f11bc24e8010000      MOVUPS xmmword ptr [RSP + 0x1e8],XMM15
00e59160  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e59168  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e59170  e8ab6b5bff              CALL 0x0040fd20
00e59175  488d0d44130e00          LEA RCX,[0xf3a4c0]
00e5917c  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e59184  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e5918c  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e59194  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e5919c  0f1f4000                NOP dword ptr [RAX]
00e591a0  e87b6b5bff              CALL 0x0040fd20
00e591a5  488d0d14130e00          LEA RCX,[0xf3a4c0]
00e591ac  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e591b4  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e591bc  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e591c1  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e591ca  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00e591d2  31db                    XOR EBX,EBX
00e591d4  31c9                    XOR ECX,ECX
00e591d6  31ff                    XOR EDI,EDI
00e591d8  488db424d8010000        LEA RSI,[RSP + 0x1d8]
00e591e0  41b802000000            MOV R8D,0x2
00e591e6  4d89c1                  MOV R9,R8
00e591e9  e8d2c6c7ff              CALL 0x00ad58c0
00e591ee  b8ad010000              MOV EAX,0x1ad
00e591f3  bbed030000              MOV EBX,0x3ed
00e591f8  488d0d50652c00          LEA RCX,[0x111f74f]
00e591ff  bf28000000              MOV EDI,0x28
00e59204  4881c408050000          ADD RSP,0x508
00e5920b  5d                      POP RBP
00e5920c  c3                      RET
00e5920d  b8c8000000              MOV EAX,0xc8
00e59212  31db                    XOR EBX,EBX
00e59214  31c9                    XOR ECX,ECX
00e59216  4889df                  MOV RDI,RBX
00e59219  4881c408050000          ADD RSP,0x508
00e59220  5d                      POP RBP
00e59221  c3                      RET
00e59222  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e59227  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5922c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e59231  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e59236  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e5923b  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e59240  e89b8b61ff              CALL 0x00471de0
00e59245  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5924a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5924f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e59254  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e59259  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e5925e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e59263  e918f3ffff              JMP 0x00e58580
