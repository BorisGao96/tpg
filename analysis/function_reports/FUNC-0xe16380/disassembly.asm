// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelParam
// function_id: FUNC-0xe16380
// entry: 0xe16380  body_end(excl): 0xe18fd2
// instructions: 2174

00e16380  4c8da42410f2ffff        LEA R12,[RSP + -0xdf0]
00e16388  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1638c  0f86072c0000            JBE 0x00e18f99
00e16392  55                      PUSH RBP
00e16393  4889e5                  MOV RBP,RSP
00e16396  4881ec680e0000          SUB RSP,0xe68
00e1639d  48898424d00f0000        MOV qword ptr [RSP + 0xfd0],RAX
00e163a5  48898c24e00f0000        MOV qword ptr [RSP + 0xfe0],RCX
00e163ad  48899c24d80f0000        MOV qword ptr [RSP + 0xfd8],RBX
00e163b5  488dbc24680c0000        LEA RDI,[RSP + 0xc68]
00e163bd  0f1f00                  NOP dword ptr [RAX]
00e163c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e163c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e163ca  e829df65ff              CALL 0x004742f8
00e163cf  488b6d00                MOV RBP,qword ptr [RBP]
00e163d3  e8880df0ff              CALL 0x00d17160
00e163d8  488dbc24680c0000        LEA RDI,[RSP + 0xc68]
00e163e0  4889e6                  MOV RSI,RSP
00e163e3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e163e8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e163ed  e88ee165ff              CALL 0x00474580
00e163f2  488b6d00                MOV RBP,qword ptr [RBP]
00e163f6  488dbc24680a0000        LEA RDI,[RSP + 0xa68]
00e163fe  488db424680c0000        LEA RSI,[RSP + 0xc68]
00e16406  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1640b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16410  e86be165ff              CALL 0x00474580
00e16415  488b6d00                MOV RBP,qword ptr [RBP]
00e16419  4885c0                  TEST RAX,RAX
00e1641c  741f                    JZ 0x00e1643d
00e1641e  31c0                    XOR EAX,EAX
00e16420  31c9                    XOR ECX,ECX
00e16422  31d2                    XOR EDX,EDX
00e16424  bb05000000              MOV EBX,0x5
00e16429  f20f100547aacd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e16431  be07000000              MOV ESI,0x7
00e16436  31ff                    XOR EDI,EDI
00e16438  e903020000              JMP 0x00e16640
00e1643d  0fb68c24180c0000        MOVZX ECX,byte ptr [RSP + 0xc18]
00e16445  888c2404020000          MOV byte ptr [RSP + 0x204],CL
00e1644c  0fb69424190c0000        MOVZX EDX,byte ptr [RSP + 0xc19]
00e16454  88942405020000          MOV byte ptr [RSP + 0x205],DL
00e1645b  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e16463  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e1646b  e8f045f0ff              CALL 0x00d1aa60
00e16470  bb0a000000              MOV EBX,0xa
00e16475  e8e66c67ff              CALL 0x0048d160
00e1647a  488b8c24500b0000        MOV RCX,qword ptr [RSP + 0xb50]
00e16482  4889df                  MOV RDI,RBX
00e16485  4889cb                  MOV RBX,RCX
00e16488  4889c1                  MOV RCX,RAX
00e1648b  488d056e601700          LEA RAX,[0xf8c500]
00e16492  e8e91560ff              CALL 0x00417a80
00e16497  84db                    TEST BL,BL
00e16499  7507                    JNZ 0x00e164a2
00e1649b  ba05000000              MOV EDX,0x5
00e164a0  eb4f                    JMP 0x00e164f1
00e164a2  488b08                  MOV RCX,qword ptr [RAX]
00e164a5  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e164ad  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e164b5  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e164bd  0f1f00                  NOP dword ptr [RAX]
00e164c0  e89b14f0ff              CALL 0x00d17960
00e164c5  4889c1                  MOV RCX,RAX
00e164c8  4889df                  MOV RDI,RBX
00e164cb  488d056e5f1700          LEA RAX,[0xf8c440]
00e164d2  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e164da  e8a11560ff              CALL 0x00417a80
00e164df  488b08                  MOV RCX,qword ptr [RAX]
00e164e2  0fb6d3                  MOVZX EDX,BL
00e164e5  4885d2                  TEST RDX,RDX
00e164e8  ba05000000              MOV EDX,0x5
00e164ed  480f45d1                CMOVNZ RDX,RCX
00e164f1  488bb424580f0000        MOV RSI,qword ptr [RSP + 0xf58]
00e164f9  4885f6                  TEST RSI,RSI
00e164fc  7446                    JZ 0x00e16544
00e164fe  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e16502  4885ff                  TEST RDI,RDI
00e16505  7504                    JNZ 0x00e1650b
00e16507  31db                    XOR EBX,EBX
00e16509  eb3b                    JMP 0x00e16546
00e1650b  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e16513  488b0e                  MOV RCX,qword ptr [RSI]
00e16516  488b9c24b80a0000        MOV RBX,qword ptr [RSP + 0xab8]
00e1651e  488d051b5f1700          LEA RAX,[0xf8c440]
00e16525  e8561560ff              CALL 0x00417a80
00e1652a  488b10                  MOV RDX,qword ptr [RAX]
00e1652d  0fb6f3                  MOVZX ESI,BL
00e16530  4885f6                  TEST RSI,RSI
00e16533  488bb42498020000        MOV RSI,qword ptr [RSP + 0x298]
00e1653b  480f45f2                CMOVNZ RSI,RDX
00e1653f  4889f2                  MOV RDX,RSI
00e16542  eb02                    JMP 0x00e16546
00e16544  31db                    XOR EBX,EBX
00e16546  4889942498020000        MOV qword ptr [RSP + 0x298],RDX
00e1654e  889c2406020000          MOV byte ptr [RSP + 0x206],BL
00e16555  488b8c24b00a0000        MOV RCX,qword ptr [RSP + 0xab0]
00e1655d  48898c2428030000        MOV qword ptr [RSP + 0x328],RCX
00e16565  4889d0                  MOV RAX,RDX
00e16568  bb0a000000              MOV EBX,0xa
00e1656d  e8ee6b67ff              CALL 0x0048d160
00e16572  4889c1                  MOV RCX,RAX
00e16575  4889df                  MOV RDI,RBX
00e16578  488d05615e1700          LEA RAX,[0xf8c3e0]
00e1657f  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e16587  e8f41460ff              CALL 0x00417a80
00e1658c  84db                    TEST BL,BL
00e1658e  7406                    JZ 0x00e16596
00e16590  f20f1000                MOVSD XMM0,qword ptr [RAX]
00e16594  eb08                    JMP 0x00e1659e
00e16596  f20f1005daa8cd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e1659e  f20f11842488020000      MOVSD qword ptr [RSP + 0x288],XMM0
00e165a7  488b9424580b0000        MOV RDX,qword ptr [RSP + 0xb58]
00e165af  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e165b7  488b9c24680b0000        MOV RBX,qword ptr [RSP + 0xb68]
00e165bf  488b8c24780e0000        MOV RCX,qword ptr [RSP + 0xe78]
00e165c7  488bbc24800e0000        MOV RDI,qword ptr [RSP + 0xe80]
00e165cf  488d058a5f1700          LEA RAX,[0xf8c560]
00e165d6  e8a51460ff              CALL 0x00417a80
00e165db  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e165e3  4885d2                  TEST RDX,RDX
00e165e6  be07000000              MOV ESI,0x7
00e165eb  480f45f2                CMOVNZ RSI,RDX
00e165ef  84db                    TEST BL,BL
00e165f1  7420                    JZ 0x00e16613
00e165f3  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e165fb  488b08                  MOV RCX,qword ptr [RAX]
00e165fe  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e16602  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e1660a  31c0                    XOR EAX,EAX
00e1660c  31db                    XOR EBX,EBX
00e1660e  e9ee280000              JMP 0x00e18f01
00e16613  31c0                    XOR EAX,EAX
00e16615  0fb68c2405020000        MOVZX ECX,byte ptr [RSP + 0x205]
00e1661d  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16625  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e1662d  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16636  89c7                    MOV EDI,EAX
00e16638  0fb6842404020000        MOVZX EAX,byte ptr [RSP + 0x204]
00e16640  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e16648  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e16650  f20f11842488020000      MOVSD qword ptr [RSP + 0x288],XMM0
00e16659  88942406020000          MOV byte ptr [RSP + 0x206],DL
00e16660  88842404020000          MOV byte ptr [RSP + 0x204],AL
00e16667  888c2405020000          MOV byte ptr [RSP + 0x205],CL
00e1666e  4088bc2407020000        MOV byte ptr [RSP + 0x207],DIL
00e16676  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e1667e  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e16686  e8d512f0ff              CALL 0x00d17960
00e1668b  4883fb0a                CMP RBX,0xa
00e1668f  0f8570020000            JNZ 0x00e16905
00e16695  48ba3336306770742d70    MOV RDX,0x702d747067303633
00e1669f  90                      NOP
00e166a0  483910                  CMP qword ptr [RAX],RDX
00e166a3  0f8547020000            JNZ 0x00e168f0
00e166a9  66817808726f            CMP word ptr [RAX + 0x8],0x6f72
00e166af  0f8526020000            JNZ 0x00e168db
00e166b5  4c8b842460020000        MOV R8,qword ptr [RSP + 0x260]
00e166bd  4c8b8c2498020000        MOV R9,qword ptr [RSP + 0x298]
00e166c5  4d39c8                  CMP R8,R9
00e166c8  7e1b                    JLE 0x00e166e5
00e166ca  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e166d2  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e166db  31c0                    XOR EAX,EAX
00e166dd  0f1f00                  NOP dword ptr [RAX]
00e166e0  e933020000              JMP 0x00e16918
00e166e5  488b8424d00f0000        MOV RAX,qword ptr [RSP + 0xfd0]
00e166ed  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e166f5  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e166fd  488d3d4c152e00          LEA RDI,[0x10f7c50]
00e16704  be0a000000              MOV ESI,0xa
00e16709  e852f9ffff              CALL 0x00e16060
00e1670e  48399c24800e0000        CMP qword ptr [RSP + 0xe80],RBX
00e16716  7418                    JZ 0x00e16730
00e16718  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16720  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16729  31c0                    XOR EAX,EAX
00e1672b  e9e8010000              JMP 0x00e16918
00e16730  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e16738  4889d9                  MOV RCX,RBX
00e1673b  4889d3                  MOV RBX,RDX
00e1673e  6690                    NOP
00e16740  e83b105fff              CALL 0x00407780
00e16745  84c0                    TEST AL,AL
00e16747  751c                    JNZ 0x00e16765
00e16749  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16751  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e1675a  31c0                    XOR EAX,EAX
00e1675c  0f1f4000                NOP dword ptr [RAX]
00e16760  e9b3010000              JMP 0x00e16918
00e16765  488b8424d00f0000        MOV RAX,qword ptr [RSP + 0xfd0]
00e1676d  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e16775  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e1677d  488d3db46b2e00          LEA RDI,[0x10fd338]
00e16784  be0f000000              MOV ESI,0xf
00e16789  e8d2f8ffff              CALL 0x00e16060
00e1678e  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e16796  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e1679e  488b9424d00f0000        MOV RDX,qword ptr [RSP + 0xfd0]
00e167a6  4c8b82a8000000          MOV R8,qword ptr [RDX + 0xa8]
00e167ad  4c8b8ab0000000          MOV R9,qword ptr [RDX + 0xb0]
00e167b4  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e167b8  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e167c0  4889c7                  MOV RDI,RAX
00e167c3  4889de                  MOV RSI,RBX
00e167c6  4c89c8                  MOV RAX,R9
00e167c9  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e167d1  41ffd0                  CALL R8
00e167d4  f20f118424c8020000      MOVSD qword ptr [RSP + 0x2c8],XMM0
00e167dd  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e167e5  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e167ed  e8ce0cf0ff              CALL 0x00d174c0
00e167f2  84c0                    TEST AL,AL
00e167f4  7542                    JNZ 0x00e16838
00e167f6  f20f108424c8020000      MOVSD XMM0,qword ptr [RSP + 0x2c8]
00e167ff  66480f7ec0              MOVQ RAX,XMM0
00e16804  e897945fff              CALL 0x0040fca0
00e16809  488b8c24d80f0000        MOV RCX,qword ptr [RSP + 0xfd8]
00e16811  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e16818  488d1da32a2e00          LEA RBX,[0x10f92c2]
00e1681f  488d3dda3d1200          LEA RDI,[0xf3a600]
00e16826  4889c6                  MOV RSI,RAX
00e16829  488b8424e00f0000        MOV RAX,qword ptr [RSP + 0xfe0]
00e16831  b90b000000              MOV ECX,0xb
00e16836  ffd2                    CALL RDX
00e16838  f20f100508a7cd00        MOVSD XMM0,qword ptr [0x01af0f48]
00e16840  f20f108c24c8020000      MOVSD XMM1,qword ptr [RSP + 0x2c8]
00e16849  660f2ec1                UCOMISD XMM0,XMM1
00e1684d  751a                    JNZ 0x00e16869
00e1684f  7a18                    JP 0x00e16869
00e16851  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16859  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16862  31c0                    XOR EAX,EAX
00e16864  e9af000000              JMP 0x00e16918
00e16869  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16872  660f2ec8                UCOMISD XMM1,XMM0
00e16876  760f                    JBE 0x00e16887
00e16878  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16880  31c0                    XOR EAX,EAX
00e16882  e991000000              JMP 0x00e16918
00e16887  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e1688f  84d2                    TEST DL,DL
00e16891  7521                    JNZ 0x00e168b4
00e16893  4c8b8424a00f0000        MOV R8,qword ptr [RSP + 0xfa0]
00e1689b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e168a0  4d85c0                  TEST R8,R8
00e168a3  740f                    JZ 0x00e168b4
00e168a5  f2410f1010              MOVSD XMM2,qword ptr [R8]
00e168aa  660f2eca                UCOMISD XMM1,XMM2
00e168ae  7604                    JBE 0x00e168b4
00e168b0  31c0                    XOR EAX,EAX
00e168b2  eb64                    JMP 0x00e16918
00e168b4  4c8b8424f8020000        MOV R8,qword ptr [RSP + 0x2f8]
00e168bc  4c898424780e0000        MOV qword ptr [RSP + 0xe78],R8
00e168c4  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00e168cc  4c898424800e0000        MOV qword ptr [RSP + 0xe80],R8
00e168d4  b801000000              MOV EAX,0x1
00e168d9  eb3d                    JMP 0x00e16918
00e168db  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e168e3  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e168ec  31c0                    XOR EAX,EAX
00e168ee  eb28                    JMP 0x00e16918
00e168f0  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e168f8  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16901  31c0                    XOR EAX,EAX
00e16903  eb13                    JMP 0x00e16918
00e16905  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e1690d  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16916  31c0                    XOR EAX,EAX
00e16918  84c0                    TEST AL,AL
00e1691a  7406                    JZ 0x00e16922
00e1691c  31c0                    XOR EAX,EAX
00e1691e  6690                    NOP
00e16920  eb69                    JMP 0x00e1698b
00e16922  4883bc24800e000006      CMP qword ptr [RSP + 0xe80],0x6
00e1692b  7c24                    JL 0x00e16951
00e1692d  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e16935  488d1dcabb2d00          LEA RBX,[0x10f2506]
00e1693c  b906000000              MOV ECX,0x6
00e16941  e83a0e5fff              CALL 0x00407780
00e16946  84c0                    TEST AL,AL
00e16948  7407                    JZ 0x00e16951
00e1694a  ba01000000              MOV EDX,0x1
00e1694f  eb27                    JMP 0x00e16978
00e16951  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e16959  488b9c24800e0000        MOV RBX,qword ptr [RSP + 0xe80]
00e16961  488d0da4bb2d00          LEA RCX,[0x10f250c]
00e16968  bf06000000              MOV EDI,0x6
00e1696d  e88ee86fff              CALL 0x00515200
00e16972  4885c0                  TEST RAX,RAX
00e16975  0f9dc2                  SETGE DL
00e16978  f20f10842488020000      MOVSD XMM0,qword ptr [RSP + 0x288]
00e16981  89d0                    MOV EAX,EDX
00e16983  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e1698b  84c0                    TEST AL,AL
00e1698d  0f84e4000000            JZ 0x00e16a77
00e16993  488b9424d00f0000        MOV RDX,qword ptr [RSP + 0xfd0]
00e1699b  4c8b82a8000000          MOV R8,qword ptr [RDX + 0xa8]
00e169a2  488b82b0000000          MOV RAX,qword ptr [RDX + 0xb0]
00e169a9  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e169ad  488bbc24780e0000        MOV RDI,qword ptr [RSP + 0xe78]
00e169b5  488bb424800e0000        MOV RSI,qword ptr [RSP + 0xe80]
00e169bd  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e169c5  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e169cd  41ffd0                  CALL R8
00e169d0  f20f118424c8020000      MOVSD qword ptr [RSP + 0x2c8],XMM0
00e169d9  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e169e1  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e169e9  e8d20af0ff              CALL 0x00d174c0
00e169ee  84c0                    TEST AL,AL
00e169f0  7542                    JNZ 0x00e16a34
00e169f2  f20f108424c8020000      MOVSD XMM0,qword ptr [RSP + 0x2c8]
00e169fb  66480f7ec0              MOVQ RAX,XMM0
00e16a00  e89b925fff              CALL 0x0040fca0
00e16a05  488b8c24d80f0000        MOV RCX,qword ptr [RSP + 0xfd8]
00e16a0d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e16a14  488d1da7282e00          LEA RBX,[0x10f92c2]
00e16a1b  488d3dde3b1200          LEA RDI,[0xf3a600]
00e16a22  4889c6                  MOV RSI,RAX
00e16a25  488b8424e00f0000        MOV RAX,qword ptr [RSP + 0xfe0]
00e16a2d  b90b000000              MOV ECX,0xb
00e16a32  ffd2                    CALL RDX
00e16a34  f20f108424c8020000      MOVSD XMM0,qword ptr [RSP + 0x2c8]
00e16a3d  f20f108c2488020000      MOVSD XMM1,qword ptr [RSP + 0x288]
00e16a46  660f2ec1                UCOMISD XMM0,XMM1
00e16a4a  0f871a010000            JA 0x00e16b6a
00e16a50  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e16a58  84d2                    TEST DL,DL
00e16a5a  751b                    JNZ 0x00e16a77
00e16a5c  488b9424a00f0000        MOV RDX,qword ptr [RSP + 0xfa0]
00e16a64  4885d2                  TEST RDX,RDX
00e16a67  740e                    JZ 0x00e16a77
00e16a69  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e16a6d  660f2ec1                UCOMISD XMM0,XMM1
00e16a71  0f87f3000000            JA 0x00e16b6a
00e16a77  4883bc24800e00000d      CMP qword ptr [RSP + 0xe80],0xd
00e16a80  0f853c020000            JNZ 0x00e16cc2
00e16a86  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e16a8e  49b83336306770742d70    MOV R8,0x702d747067303633
00e16a98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e16aa0  4c3902                  CMP qword ptr [RDX],R8
00e16aa3  0f8519020000            JNZ 0x00e16cc2
00e16aa9  817a08726f2d32          CMP dword ptr [RDX + 0x8],0x322d6f72
00e16ab0  0f850c020000            JNZ 0x00e16cc2
00e16ab6  807a0c6b                CMP byte ptr [RDX + 0xc],0x6b
00e16aba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e16ac0  0f85fc010000            JNZ 0x00e16cc2
00e16ac6  488b9c24900e0000        MOV RBX,qword ptr [RSP + 0xe90]
00e16ace  4885db                  TEST RBX,RBX
00e16ad1  0f84eb010000            JZ 0x00e16cc2
00e16ad7  488b8424880e0000        MOV RAX,qword ptr [RSP + 0xe88]
00e16adf  488b8c24980e0000        MOV RCX,qword ptr [RSP + 0xe98]
00e16ae7  e8d4925fff              CALL 0x0040fdc0
00e16aec  4889c3                  MOV RBX,RAX
00e16aef  488d05aa1b1100          LEA RAX,[0xf286a0]
00e16af6  e865b170ff              CALL 0x00521c60
00e16afb  488b9424d00f0000        MOV RDX,qword ptr [RSP + 0xfd0]
00e16b03  488bb288000000          MOV RSI,qword ptr [RDX + 0x88]
00e16b0a  488bba90000000          MOV RDI,qword ptr [RDX + 0x90]
00e16b11  488b7620                MOV RSI,qword ptr [RSI + 0x20]
00e16b15  4c8b8424780e0000        MOV R8,qword ptr [RSP + 0xe78]
00e16b1d  4c8b8c24800e0000        MOV R9,qword ptr [RSP + 0xe80]
00e16b25  4989ca                  MOV R10,RCX
00e16b28  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e16b30  4989c3                  MOV R11,RAX
00e16b33  4889f8                  MOV RAX,RDI
00e16b36  4989dc                  MOV R12,RBX
00e16b39  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e16b41  4c89c7                  MOV RDI,R8
00e16b44  4989f5                  MOV R13,RSI
00e16b47  4c89ce                  MOV RSI,R9
00e16b4a  4d89d8                  MOV R8,R11
00e16b4d  4d89e1                  MOV R9,R12
00e16b50  41ffd5                  CALL R13
00e16b53  488b9424c80e0000        MOV RDX,qword ptr [RSP + 0xec8]
00e16b5b  488bb424d00e0000        MOV RSI,qword ptr [RSP + 0xed0]
00e16b63  31c9                    XOR ECX,ECX
00e16b65  e9d6220000              JMP 0x00e18e40
00e16b6a  488d05af571300          LEA RAX,[0xf4c320]
00e16b71  e80ab85fff              CALL 0x00412380
00e16b76  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e16b7e  488d0d3b391200          LEA RCX,[0xf3a4c0]
00e16b85  488908                  MOV qword ptr [RAX],RCX
00e16b88  488d0d71d4cd00          LEA RCX,[0x1af4000]
00e16b8f  48894808                MOV qword ptr [RAX + 0x8],RCX
00e16b93  f20f108424c8020000      MOVSD XMM0,qword ptr [RSP + 0x2c8]
00e16b9c  66480f7ec1              MOVQ RCX,XMM0
00e16ba1  4889c8                  MOV RAX,RCX
00e16ba4  e8f7905fff              CALL 0x0040fca0
00e16ba9  488d0d503a1200          LEA RCX,[0xf3a600]
00e16bb0  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e16bb8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e16bbc  833d1d2a480100          CMP dword ptr [0x022995e0],0x0
00e16bc3  7410                    JZ 0x00e16bd5
00e16bc5  e8f6d065ff              CALL 0x00473cc0
00e16bca  498903                  MOV qword ptr [R11],RAX
00e16bcd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e16bd1  4d894308                MOV qword ptr [R11 + 0x8],R8
00e16bd5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e16bd9  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e16be1  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e16be9  4889d1                  MOV RCX,RDX
00e16bec  bf02000000              MOV EDI,0x2
00e16bf1  4889fe                  MOV RSI,RDI
00e16bf4  e8a752f0ff              CALL 0x00d1bea0
00e16bf9  488b1d98b74401          MOV RBX,qword ptr [0x02262398]
00e16c00  488d05b9861700          LEA RAX,[0xf8f2c0]
00e16c07  b9a2270000              MOV ECX,0x27a2
00e16c0c  e82ff95fff              CALL 0x00416540
00e16c11  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e16c15  4889942408020000        MOV qword ptr [RSP + 0x208],RDX
00e16c1d  4c8b00                  MOV R8,qword ptr [RAX]
00e16c20  4c898424d8020000        MOV qword ptr [RSP + 0x2d8],R8
00e16c28  e8f315c4ff              CALL 0x00a58220
00e16c2d  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00e16c35  488d0544ef1e00          LEA RAX,[0x1005b80]
00e16c3c  0f1f4000                NOP dword ptr [RAX]
00e16c40  e83bb75fff              CALL 0x00412380
00e16c45  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00e16c4d  48895008                MOV qword ptr [RAX + 0x8],RDX
00e16c51  833d8829480100          CMP dword ptr [0x022995e0],0x0
00e16c58  7512                    JNZ 0x00e16c6c
00e16c5a  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e16c62  4c8ba42498030000        MOV R12,qword ptr [RSP + 0x398]
00e16c6a  eb1c                    JMP 0x00e16c88
00e16c6c  e84fd065ff              CALL 0x00473cc0
00e16c71  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00e16c79  498913                  MOV qword ptr [R11],RDX
00e16c7c  4c8ba42498030000        MOV R12,qword ptr [RSP + 0x398]
00e16c84  4d896308                MOV qword ptr [R11 + 0x8],R12
00e16c88  488910                  MOV qword ptr [RAX],RDX
00e16c8b  4c896010                MOV qword ptr [RAX + 0x10],R12
00e16c8f  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e16c97  488b9c24800e0000        MOV RBX,qword ptr [RSP + 0xe80]
00e16c9f  31c9                    XOR ECX,ECX
00e16ca1  31ff                    XOR EDI,EDI
00e16ca3  4889fe                  MOV RSI,RDI
00e16ca6  4c8d0573f8cd00          LEA R8,[0x1af6520]
00e16cad  4989c1                  MOV R9,RAX
00e16cb0  41baa2270000            MOV R10D,0x27a2
00e16cb6  4889d0                  MOV RAX,RDX
00e16cb9  4881c4680e0000          ADD RSP,0xe68
00e16cc0  5d                      POP RBP
00e16cc1  c3                      RET
00e16cc2  488dbc2428090000        LEA RDI,[RSP + 0x928]
00e16cca  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16ccf  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16cd4  e864d665ff              CALL 0x0047433d
00e16cd9  488b6d00                MOV RBP,qword ptr [RBP]
00e16cdd  488b9424d00f0000        MOV RDX,qword ptr [RSP + 0xfd0]
00e16ce5  4c8b4278                MOV R8,qword ptr [RDX + 0x78]
00e16ce9  488b8280000000          MOV RAX,qword ptr [RDX + 0x80]
00e16cf0  498b5020                MOV RDX,qword ptr [R8 + 0x20]
00e16cf4  488bbc24780e0000        MOV RDI,qword ptr [RSP + 0xe78]
00e16cfc  488bb424800e0000        MOV RSI,qword ptr [RSP + 0xe80]
00e16d04  488b9c24d80f0000        MOV RBX,qword ptr [RSP + 0xfd8]
00e16d0c  488b8c24e00f0000        MOV RCX,qword ptr [RSP + 0xfe0]
00e16d14  ffd2                    CALL RDX
00e16d16  488dbc2428090000        LEA RDI,[RSP + 0x928]
00e16d1e  4889e6                  MOV RSI,RSP
00e16d21  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16d26  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16d2b  e8f8d865ff              CALL 0x00474628
00e16d30  488b6d00                MOV RBP,qword ptr [RBP]
00e16d34  488dbc24e8070000        LEA RDI,[RSP + 0x7e8]
00e16d3c  488db42428090000        LEA RSI,[RSP + 0x928]
00e16d44  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16d49  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16d4e  e8d5d865ff              CALL 0x00474628
00e16d53  488b6d00                MOV RBP,qword ptr [RBP]
00e16d57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e16d60  4885c0                  TEST RAX,RAX
00e16d63  0f85dc050000            JNZ 0x00e17345
00e16d69  80bc242208000000        CMP byte ptr [RSP + 0x822],0x0
00e16d71  0f84b9000000            JZ 0x00e16e30
00e16d77  0fb6942404020000        MOVZX EDX,byte ptr [RSP + 0x204]
00e16d7f  90                      NOP
00e16d80  84d2                    TEST DL,DL
00e16d82  0f85a8000000            JNZ 0x00e16e30
00e16d88  0fb6942405020000        MOVZX EDX,byte ptr [RSP + 0x205]
00e16d90  84d2                    TEST DL,DL
00e16d92  0f8598000000            JNZ 0x00e16e30
00e16d98  4883bc24800e000012      CMP qword ptr [RSP + 0xe80],0x12
00e16da1  7d04                    JGE 0x00e16da7
00e16da3  31c0                    XOR EAX,EAX
00e16da5  eb1e                    JMP 0x00e16dc5
00e16da7  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e16daf  488d1d43a22e00          LEA RBX,[0x1100ff9]
00e16db6  b912000000              MOV ECX,0x12
00e16dbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e16dc0  e8bb095fff              CALL 0x00407780
00e16dc5  84c0                    TEST AL,AL
00e16dc7  7407                    JZ 0x00e16dd0
00e16dc9  b801000000              MOV EAX,0x1
00e16dce  eb30                    JMP 0x00e16e00
00e16dd0  4883bc24800e000014      CMP qword ptr [RSP + 0xe80],0x14
00e16dd9  7d04                    JGE 0x00e16ddf
00e16ddb  31c0                    XOR EAX,EAX
00e16ddd  eb21                    JMP 0x00e16e00
00e16ddf  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e16de7  488d1deece2e00          LEA RBX,[0x1103cdc]
00e16dee  b914000000              MOV ECX,0x14
00e16df3  e888095fff              CALL 0x00407780
00e16df8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e16e00  84c0                    TEST AL,AL
00e16e02  0f84cb110000            JZ 0x00e17fd3
00e16e08  488b9424900e0000        MOV RDX,qword ptr [RSP + 0xe90]
00e16e10  4885d2                  TEST RDX,RDX
00e16e13  0f84ba110000            JZ 0x00e17fd3
00e16e19  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e16e21  4c8b9424880e0000        MOV R10,qword ptr [RSP + 0xe88]
00e16e29  31c0                    XOR EAX,EAX
00e16e2b  e9851c0000              JMP 0x00e18ab5
00e16e30  440f11bc24d0050000      MOVUPS xmmword ptr [RSP + 0x5d0],XMM15
00e16e39  488dbc24d8050000        LEA RDI,[RSP + 0x5d8]
00e16e41  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16e46  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16e4b  e804d565ff              CALL 0x00474354
00e16e50  488b6d00                MOV RBP,qword ptr [RBP]
00e16e54  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e16e5c  488b8c24800e0000        MOV RCX,qword ptr [RSP + 0xe80]
00e16e64  48898424d0050000        MOV qword ptr [RSP + 0x5d0],RAX
00e16e6c  48898c24d8050000        MOV qword ptr [RSP + 0x5d8],RCX
00e16e74  488b8424880e0000        MOV RAX,qword ptr [RSP + 0xe88]
00e16e7c  488b8c24900e0000        MOV RCX,qword ptr [RSP + 0xe90]
00e16e84  488b9424980e0000        MOV RDX,qword ptr [RSP + 0xe98]
00e16e8c  48898424e0050000        MOV qword ptr [RSP + 0x5e0],RAX
00e16e94  48898c24e8050000        MOV qword ptr [RSP + 0x5e8],RCX
00e16e9c  48899424f0050000        MOV qword ptr [RSP + 0x5f0],RDX
00e16ea4  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00e16ead  440f11bc2430040000      MOVUPS xmmword ptr [RSP + 0x430],XMM15
00e16eb6  440f11bc2440040000      MOVUPS xmmword ptr [RSP + 0x440],XMM15
00e16ebf  488dbc24d8060000        LEA RDI,[RSP + 0x6d8]
00e16ec7  488d7fd0                LEA RDI,[RDI + -0x30]
00e16ecb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16ed0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16ed5  e871d465ff              CALL 0x0047434b
00e16eda  488b6d00                MOV RBP,qword ptr [RBP]
00e16ede  488d8424d8060000        LEA RAX,[RSP + 0x6d8]
00e16ee6  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00e16eee  e80d3764ff              CALL 0x0045a600
00e16ef3  8984242c040000          MOV dword ptr [RSP + 0x42c],EAX
00e16efa  488d055f531700          LEA RAX,[0xf8c260]
00e16f01  488d9c2420040000        LEA RBX,[RSP + 0x420]
00e16f09  488d0d40ba2d00          LEA RCX,[0x10f2950]
00e16f10  bf06000000              MOV EDI,0x6
00e16f15  e8460f60ff              CALL 0x00417e60
00e16f1a  48c7400840000000        MOV qword ptr [RAX + 0x8],0x40
00e16f22  833db726480100          CMP dword ptr [0x022995e0],0x0
00e16f29  740b                    JZ 0x00e16f36
00e16f2b  488b10                  MOV RDX,qword ptr [RAX]
00e16f2e  e86dcd65ff              CALL 0x00473ca0
00e16f33  498913                  MOV qword ptr [R11],RDX
00e16f36  488d15bcbb3100          LEA RDX,[0x1132af9]
00e16f3d  488910                  MOV qword ptr [RAX],RDX
00e16f40  488d0519531700          LEA RAX,[0xf8c260]
00e16f47  488d9c2420040000        LEA RBX,[RSP + 0x420]
00e16f4f  488d0d0ac63000          LEA RCX,[0x1123560]
00e16f56  bf2b000000              MOV EDI,0x2b
00e16f5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e16f60  e8fb0e60ff              CALL 0x00417e60
00e16f65  48c7400840000000        MOV qword ptr [RAX + 0x8],0x40
00e16f6d  833d6c26480100          CMP dword ptr [0x022995e0],0x0
00e16f74  740b                    JZ 0x00e16f81
00e16f76  488b08                  MOV RCX,qword ptr [RAX]
00e16f79  e822cd65ff              CALL 0x00473ca0
00e16f7e  49890b                  MOV qword ptr [R11],RCX
00e16f81  488d0d71bb3100          LEA RCX,[0x1132af9]
00e16f88  488908                  MOV qword ptr [RAX],RCX
00e16f8b  488dbc24680c0000        LEA RDI,[RSP + 0xc68]
00e16f93  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e16f9c  0f1f4000                NOP dword ptr [RAX]
00e16fa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16fa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16faa  e849d365ff              CALL 0x004742f8
00e16faf  488b6d00                MOV RBP,qword ptr [RBP]
00e16fb3  e8a801f0ff              CALL 0x00d17160
00e16fb8  488dbc24680c0000        LEA RDI,[RSP + 0xc68]
00e16fc0  4889e6                  MOV RSI,RSP
00e16fc3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16fc8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16fcd  e8aed565ff              CALL 0x00474580
00e16fd2  488b6d00                MOV RBP,qword ptr [RBP]
00e16fd6  488dbc24680a0000        LEA RDI,[RSP + 0xa68]
00e16fde  488db424680c0000        LEA RSI,[RSP + 0xc68]
00e16fe6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16feb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e16ff0  e88bd565ff              CALL 0x00474580
00e16ff5  488b6d00                MOV RBP,qword ptr [RBP]
00e16ff9  4885c0                  TEST RAX,RAX
00e16ffc  740a                    JZ 0x00e17008
00e16ffe  488db42420040000        LEA RSI,[RSP + 0x420]
00e17006  eb23                    JMP 0x00e1702b
00e17008  488b9424500c0000        MOV RDX,qword ptr [RSP + 0xc50]
00e17010  4885d2                  TEST RDX,RDX
00e17013  7405                    JZ 0x00e1701a
00e17015  488b32                  MOV RSI,qword ptr [RDX]
00e17018  eb02                    JMP 0x00e1701c
00e1701a  31f6                    XOR ESI,ESI
00e1701c  4885f6                  TEST RSI,RSI
00e1701f  488db42420040000        LEA RSI,[RSP + 0x420]
00e17027  480f4ff2                CMOVG RSI,RDX
00e1702b  488b8c24780e0000        MOV RCX,qword ptr [RSP + 0xe78]
00e17033  488bbc24800e0000        MOV RDI,qword ptr [RSP + 0xe80]
00e1703b  488d051e521700          LEA RAX,[0xf8c260]
00e17042  4889f3                  MOV RBX,RSI
00e17045  e8760660ff              CALL 0x004176c0
00e1704a  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e1704e  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e17056  488b18                  MOV RBX,qword ptr [RAX]
00e17059  48899c2408030000        MOV qword ptr [RSP + 0x308],RBX
00e17061  4883bc24800e00002b      CMP qword ptr [RSP + 0xe80],0x2b
00e1706a  7404                    JZ 0x00e17070
00e1706c  31c0                    XOR EAX,EAX
00e1706e  eb29                    JMP 0x00e17099
00e17070  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e17078  488d1de1c43000          LEA RBX,[0x1123560]
00e1707f  b92b000000              MOV ECX,0x2b
00e17084  e8f7065fff              CALL 0x00407780
00e17089  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e17091  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e17099  84c0                    TEST AL,AL
00e1709b  7407                    JZ 0x00e170a4
00e1709d  b801000000              MOV EAX,0x1
00e170a2  eb3c                    JMP 0x00e170e0
00e170a4  4883bc24800e00001b      CMP qword ptr [RSP + 0xe80],0x1b
00e170ad  7d04                    JGE 0x00e170b3
00e170af  31c0                    XOR EAX,EAX
00e170b1  eb2d                    JMP 0x00e170e0
00e170b3  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e170bb  488d1d6a5f2f00          LEA RBX,[0x110d02c]
00e170c2  b91b000000              MOV ECX,0x1b
00e170c7  e8b4065fff              CALL 0x00407780
00e170cc  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e170d4  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e170dc  0f1f4000                NOP dword ptr [RAX]
00e170e0  84c0                    TEST AL,AL
00e170e2  752f                    JNZ 0x00e17113
00e170e4  4883bc24800e000006      CMP qword ptr [RSP + 0xe80],0x6
00e170ed  0f8581020000            JNZ 0x00e17374
00e170f3  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e170fb  813a7a68696e            CMP dword ptr [RDX],0x6e69687a
00e17101  0f856d020000            JNZ 0x00e17374
00e17107  66817a04616f            CMP word ptr [RDX + 0x4],0x6f61
00e1710d  0f8561020000            JNZ 0x00e17374
00e17113  4885c9                  TEST RCX,RCX
00e17116  0f8489080000            JZ 0x00e179a5
00e1711c  4883bc24e805000000      CMP qword ptr [RSP + 0x5e8],0x0
00e17125  0f84ba000000            JZ 0x00e171e5
00e1712b  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00e17133  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e17138  0f85a7000000            JNZ 0x00e171e5
00e1713e  4c8b12                  MOV R10,qword ptr [RDX]
00e17141  41813a73797374          CMP dword ptr [R10],0x74737973
00e17148  0f8597000000            JNZ 0x00e171e5
00e1714e  6641817a04656d          CMP word ptr [R10 + 0x4],0x6d65
00e17155  0f858a000000            JNZ 0x00e171e5
00e1715b  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e1715f  90                      NOP
00e17160  4d85d2                  TEST R10,R10
00e17163  746a                    JZ 0x00e171cf
00e17165  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e17169  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e1716d  4181fbb8cd7807          CMP R11D,0x778cdb8
00e17174  7438                    JZ 0x00e171ae
00e17176  4181fb76de990d          CMP R11D,0xd99de76
00e1717d  7526                    JNZ 0x00e171a5
00e1717f  4c8d1d5a2e1100          LEA R11,[0xf29fe0]
00e17186  4d39da                  CMP R10,R11
00e17189  754b                    JNZ 0x00e171d6
00e1718b  4c8b12                  MOV R10,qword ptr [RDX]
00e1718e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e17192  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e1719a  31c0                    XOR EAX,EAX
00e1719c  31f6                    XOR ESI,ESI
00e1719e  31ff                    XOR EDI,EDI
00e171a0  e9110c0000              JMP 0x00e17db6
00e171a5  4c8d1d342e1100          LEA R11,[0xf29fe0]
00e171ac  eb28                    JMP 0x00e171d6
00e171ae  4c8d1d0b331200          LEA R11,[0xf3a4c0]
00e171b5  4d39da                  CMP R10,R11
00e171b8  750c                    JNZ 0x00e171c6
00e171ba  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00e171be  488b12                  MOV RDX,qword ptr [RDX]
00e171c1  e97f0b0000              JMP 0x00e17d45
00e171c6  4c8d1d132e1100          LEA R11,[0xf29fe0]
00e171cd  eb07                    JMP 0x00e171d6
00e171cf  4c8d1d0a2e1100          LEA R11,[0xf29fe0]
00e171d6  4531d2                  XOR R10D,R10D
00e171d9  31d2                    XOR EDX,EDX
00e171db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e171e0  e9600b0000              JMP 0x00e17d45
00e171e5  488d05340f2500          LEA RAX,[0x1068120]
00e171ec  bb01000000              MOV EBX,0x1
00e171f1  4889d9                  MOV RCX,RBX
00e171f4  e807e463ff              CALL 0x00455600
00e171f9  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e17201  833dd823480100          CMP dword ptr [0x022995e0],0x0
00e17208  740b                    JZ 0x00e17215
00e1720a  488b08                  MOV RCX,qword ptr [RAX]
00e1720d  e88eca65ff              CALL 0x00473ca0
00e17212  49890b                  MOV qword ptr [R11],RCX
00e17215  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e1721d  488d0deeb22d00          LEA RCX,[0x10f2512]
00e17224  488908                  MOV qword ptr [RAX],RCX
00e17227  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e1722f  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e17237  e8e48a5fff              CALL 0x0040fd20
00e1723c  488d0d7d321200          LEA RCX,[0xf3a4c0]
00e17243  488b942490030000        MOV RDX,qword ptr [RSP + 0x390]
00e1724b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1724f  833d8a23480100          CMP dword ptr [0x022995e0],0x0
00e17256  7410                    JZ 0x00e17268
00e17258  e863ca65ff              CALL 0x00473cc0
00e1725d  498903                  MOV qword ptr [R11],RAX
00e17260  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e17264  4d894308                MOV qword ptr [R11 + 0x8],R8
00e17268  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1726c  488b9c24e8050000        MOV RBX,qword ptr [RSP + 0x5e8]
00e17274  4c8d4301                LEA R8,[RBX + 0x1]
00e17278  488bbc24e0050000        MOV RDI,qword ptr [RSP + 0x5e0]
00e17280  4983f801                CMP R8,0x1
00e17284  7707                    JA 0x00e1728d
00e17286  b801000000              MOV EAX,0x1
00e1728b  eb43                    JMP 0x00e172d0
00e1728d  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e17295  4889bc2488030000        MOV qword ptr [RSP + 0x388],RDI
00e1729d  4889d0                  MOV RAX,RDX
00e172a0  b901000000              MOV ECX,0x1
00e172a5  4889df                  MOV RDI,RBX
00e172a8  488d35710e2500          LEA RSI,[0x1068120]
00e172af  4c89c3                  MOV RBX,R8
00e172b2  e829e463ff              CALL 0x004556e0
00e172b7  488bbc2488030000        MOV RDI,qword ptr [RSP + 0x388]
00e172bf  4989d8                  MOV R8,RBX
00e172c2  4889c2                  MOV RDX,RAX
00e172c5  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e172cd  4889c8                  MOV RAX,RCX
00e172d0  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e172d8  4c898424c0020000        MOV qword ptr [RSP + 0x2c0],R8
00e172e0  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e172e8  498d48ff                LEA RCX,[R8 + -0x1]
00e172ec  4c8d48ff                LEA R9,[RAX + -0x1]
00e172f0  49f7d9                  NEG R9
00e172f3  49c1f93f                SAR R9,0x3f
00e172f7  4183e170                AND R9D,0x70
00e172fb  4901d1                  ADD R9,RDX
00e172fe  4889de                  MOV RSI,RBX
00e17301  4c89cb                  MOV RBX,R9
00e17304  488d05150e2500          LEA RAX,[0x1068120]
00e1730b  e8501960ff              CALL 0x00418c60
00e17310  488b942480030000        MOV RDX,qword ptr [RSP + 0x380]
00e17318  48899424e0050000        MOV qword ptr [RSP + 0x5e0],RDX
00e17320  488b9424c0020000        MOV RDX,qword ptr [RSP + 0x2c0]
00e17328  48899424e8050000        MOV qword ptr [RSP + 0x5e8],RDX
00e17330  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17338  48899424f0050000        MOV qword ptr [RSP + 0x5f0],RDX
00e17340  e960060000              JMP 0x00e179a5
00e17345  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e1734d  4c8b9c24800e0000        MOV R11,qword ptr [RSP + 0xe80]
00e17355  31ff                    XOR EDI,EDI
00e17357  4889fe                  MOV RSI,RDI
00e1735a  4989c0                  MOV R8,RAX
00e1735d  4989d9                  MOV R9,RBX
00e17360  4989ca                  MOV R10,RCX
00e17363  4889d0                  MOV RAX,RDX
00e17366  4c89db                  MOV RBX,R11
00e17369  31c9                    XOR ECX,ECX
00e1736b  4881c4680e0000          ADD RSP,0xe68
00e17372  5d                      POP RBP
00e17373  c3                      RET
00e17374  488b9424a00e0000        MOV RDX,qword ptr [RSP + 0xea0]
00e1737c  0f1f4000                NOP dword ptr [RAX]
00e17380  4885d2                  TEST RDX,RDX
00e17383  7428                    JZ 0x00e173ad
00e17385  4c8b8424a80e0000        MOV R8,qword ptr [RSP + 0xea8]
00e1738d  4c8b8c24b00e0000        MOV R9,qword ptr [RSP + 0xeb0]
00e17395  48899424f8050000        MOV qword ptr [RSP + 0x5f8],RDX
00e1739d  4c89842400060000        MOV qword ptr [RSP + 0x600],R8
00e173a5  4c898c2408060000        MOV qword ptr [RSP + 0x608],R9
00e173ad  488b8424b80e0000        MOV RAX,qword ptr [RSP + 0xeb8]
00e173b5  488d1504311200          LEA RDX,[0xf3a4c0]
00e173bc  0f1f4000                NOP dword ptr [RAX]
00e173c0  4839d0                  CMP RAX,RDX
00e173c3  7528                    JNZ 0x00e173ed
00e173c5  488b9c24c00e0000        MOV RBX,qword ptr [RSP + 0xec0]
00e173cd  488d0dbca0cd00          LEA RCX,[0x1af1490]
00e173d4  e8e7145fff              CALL 0x004088c0
00e173d9  84c0                    TEST AL,AL
00e173db  7409                    JZ 0x00e173e6
00e173dd  488d15dc301200          LEA RDX,[0xf3a4c0]
00e173e4  eb27                    JMP 0x00e1740d
00e173e6  488d15d3301200          LEA RDX,[0xf3a4c0]
00e173ed  4c8b8424b80e0000        MOV R8,qword ptr [RSP + 0xeb8]
00e173f5  4c8b8c24c00e0000        MOV R9,qword ptr [RSP + 0xec0]
00e173fd  4c89842410060000        MOV qword ptr [RSP + 0x610],R8
00e17405  4c898c2418060000        MOV qword ptr [RSP + 0x618],R9
00e1740d  4c8b8424c80e0000        MOV R8,qword ptr [RSP + 0xec8]
00e17415  4d85c0                  TEST R8,R8
00e17418  7422                    JZ 0x00e1743c
00e1741a  4c8b8c24d00e0000        MOV R9,qword ptr [RSP + 0xed0]
00e17422  4c898c24d0020000        MOV qword ptr [RSP + 0x2d0],R9
00e1742a  31c0                    XOR EAX,EAX
00e1742c  31c9                    XOR ECX,ECX
00e1742e  488d1d8b194801          LEA RBX,[0x2298dc0]
00e17435  31f6                    XOR ESI,ESI
00e17437  e964030000              JMP 0x00e177a0
00e1743c  488b8424e00e0000        MOV RAX,qword ptr [RSP + 0xee0]
00e17444  4839d0                  CMP RAX,RDX
00e17447  752b                    JNZ 0x00e17474
00e17449  488b9c24e80e0000        MOV RBX,qword ptr [RSP + 0xee8]
00e17451  488d0d38a0cd00          LEA RCX,[0x1af1490]
00e17458  e863145fff              CALL 0x004088c0
00e1745d  0f1f00                  NOP dword ptr [RAX]
00e17460  84c0                    TEST AL,AL
00e17462  7409                    JZ 0x00e1746d
00e17464  488d1555301200          LEA RDX,[0xf3a4c0]
00e1746b  eb27                    JMP 0x00e17494
00e1746d  488d154c301200          LEA RDX,[0xf3a4c0]
00e17474  488b8c24e00e0000        MOV RCX,qword ptr [RSP + 0xee0]
00e1747c  488bb424e80e0000        MOV RSI,qword ptr [RSP + 0xee8]
00e17484  48898c2438060000        MOV qword ptr [RSP + 0x638],RCX
00e1748c  4889b42440060000        MOV qword ptr [RSP + 0x640],RSI
00e17494  488b8c24180f0000        MOV RCX,qword ptr [RSP + 0xf18]
00e1749c  0f1f4000                NOP dword ptr [RAX]
00e174a0  4885c9                  TEST RCX,RCX
00e174a3  740b                    JZ 0x00e174b0
00e174a5  488b09                  MOV RCX,qword ptr [RCX]
00e174a8  48898c2448060000        MOV qword ptr [RSP + 0x648],RCX
00e174b0  488b8c24f00e0000        MOV RCX,qword ptr [RSP + 0xef0]
00e174b8  4885c9                  TEST RCX,RCX
00e174bb  7408                    JZ 0x00e174c5
00e174bd  48898c2450060000        MOV qword ptr [RSP + 0x650],RCX
00e174c5  488b8c24f80e0000        MOV RCX,qword ptr [RSP + 0xef8]
00e174cd  4885c9                  TEST RCX,RCX
00e174d0  740d                    JZ 0x00e174df
00e174d2  f20f1001                MOVSD XMM0,qword ptr [RCX]
00e174d6  f20f11842458060000      MOVSD qword ptr [RSP + 0x658],XMM0
00e174df  488b8c24780f0000        MOV RCX,qword ptr [RSP + 0xf78]
00e174e7  4885c9                  TEST RCX,RCX
00e174ea  740b                    JZ 0x00e174f7
00e174ec  488b09                  MOV RCX,qword ptr [RCX]
00e174ef  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e174f7  488b8c24280f0000        MOV RCX,qword ptr [RSP + 0xf28]
00e174ff  90                      NOP
00e17500  4885c9                  TEST RCX,RCX
00e17503  740d                    JZ 0x00e17512
00e17505  f20f1001                MOVSD XMM0,qword ptr [RCX]
00e17509  f20f11842468060000      MOVSD qword ptr [RSP + 0x668],XMM0
00e17512  488b8c24200f0000        MOV RCX,qword ptr [RSP + 0xf20]
00e1751a  4885c9                  TEST RCX,RCX
00e1751d  740d                    JZ 0x00e1752c
00e1751f  f20f1001                MOVSD XMM0,qword ptr [RCX]
00e17523  f20f11842470060000      MOVSD qword ptr [RSP + 0x670],XMM0
00e1752c  488b8c24080f0000        MOV RCX,qword ptr [RSP + 0xf08]
00e17534  4885c9                  TEST RCX,RCX
00e17537  740a                    JZ 0x00e17543
00e17539  0fb609                  MOVZX ECX,byte ptr [RCX]
00e1753c  888c2478060000          MOV byte ptr [RSP + 0x678],CL
00e17543  488b8c24100f0000        MOV RCX,qword ptr [RSP + 0xf10]
00e1754b  4885c9                  TEST RCX,RCX
00e1754e  7417                    JZ 0x00e17567
00e17550  488b31                  MOV RSI,qword ptr [RCX]
00e17553  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e17557  4889b42480060000        MOV qword ptr [RSP + 0x680],RSI
00e1755f  48898c2488060000        MOV qword ptr [RSP + 0x688],RCX
00e17567  488b8c24000f0000        MOV RCX,qword ptr [RSP + 0xf00]
00e1756f  4885c9                  TEST RCX,RCX
00e17572  740b                    JZ 0x00e1757f
00e17574  488b09                  MOV RCX,qword ptr [RCX]
00e17577  48898c2490060000        MOV qword ptr [RSP + 0x690],RCX
00e1757f  488b8c24380f0000        MOV RCX,qword ptr [RSP + 0xf38]
00e17587  4885c9                  TEST RCX,RCX
00e1758a  740a                    JZ 0x00e17596
00e1758c  0fb609                  MOVZX ECX,byte ptr [RCX]
00e1758f  888c2498060000          MOV byte ptr [RSP + 0x698],CL
00e17596  488b8c24400f0000        MOV RCX,qword ptr [RSP + 0xf40]
00e1759e  6690                    NOP
00e175a0  4885c9                  TEST RCX,RCX
00e175a3  740b                    JZ 0x00e175b0
00e175a5  488b09                  MOV RCX,qword ptr [RCX]
00e175a8  48898c24a0060000        MOV qword ptr [RSP + 0x6a0],RCX
00e175b0  488b8c24500f0000        MOV RCX,qword ptr [RSP + 0xf50]
00e175b8  4885c9                  TEST RCX,RCX
00e175bb  740b                    JZ 0x00e175c8
00e175bd  488b09                  MOV RCX,qword ptr [RCX]
00e175c0  48898c24a8060000        MOV qword ptr [RSP + 0x6a8],RCX
00e175c8  488b8c24a80f0000        MOV RCX,qword ptr [RSP + 0xfa8]
00e175d0  4885c9                  TEST RCX,RCX
00e175d3  7408                    JZ 0x00e175dd
00e175d5  48898c24b0060000        MOV qword ptr [RSP + 0x6b0],RCX
00e175dd  488b8c24580f0000        MOV RCX,qword ptr [RSP + 0xf58]
00e175e5  4885c9                  TEST RCX,RCX
00e175e8  741c                    JZ 0x00e17606
00e175ea  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e175ee  4885f6                  TEST RSI,RSI
00e175f1  7413                    JZ 0x00e17606
00e175f3  488b09                  MOV RCX,qword ptr [RCX]
00e175f6  48898c24c8060000        MOV qword ptr [RSP + 0x6c8],RCX
00e175fe  4889b424d0060000        MOV qword ptr [RSP + 0x6d0],RSI
00e17606  488d05f30c2a00          LEA RAX,[0x10b8300]
00e1760d  488d9c24d0050000        LEA RBX,[RSP + 0x5d0]
00e17615  e8a6845fff              CALL 0x0040fac0
00e1761a  4889c3                  MOV RBX,RAX
00e1761d  488d05dc0c2a00          LEA RAX,[0x10b8300]
00e17624  e837a670ff              CALL 0x00521c60
00e17629  4885ff                  TEST RDI,RDI
00e1762c  0f8431010000            JZ 0x00e17763
00e17632  4889b42430030000        MOV qword ptr [RSP + 0x330],RSI
00e1763a  4889bc2490020000        MOV qword ptr [RSP + 0x290],RDI
00e17642  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e17646  4889f0                  MOV RAX,RSI
00e17649  ffd1                    CALL RCX
00e1764b  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e17653  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e1765b  488d051e7e1300          LEA RAX,[0xf4f480]
00e17662  e819ad5fff              CALL 0x00412380
00e17667  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00e1766f  488d0d4a2e1200          LEA RCX,[0xf3a4c0]
00e17676  488908                  MOV qword ptr [RAX],RCX
00e17679  488d1570c9cd00          LEA RDX,[0x1af3ff0]
00e17680  48895008                MOV qword ptr [RAX + 0x8],RDX
00e17684  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e1768c  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e17694  e887865fff              CALL 0x0040fd20
00e17699  488d0d202e1200          LEA RCX,[0xf3a4c0]
00e176a0  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e176a8  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e176ac  833d2d1f480100          CMP dword ptr [0x022995e0],0x0
00e176b3  7410                    JZ 0x00e176c5
00e176b5  e806c665ff              CALL 0x00473cc0
00e176ba  498903                  MOV qword ptr [R11],RAX
00e176bd  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e176c1  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e176c5  48894218                MOV qword ptr [RDX + 0x18],RAX
00e176c9  488d05300c2a00          LEA RAX,[0x10b8300]
00e176d0  488d9c24d0050000        LEA RBX,[RSP + 0x5d0]
00e176d8  e8e3835fff              CALL 0x0040fac0
00e176dd  488d0d1c0c2a00          LEA RCX,[0x10b8300]
00e176e4  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e176ec  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e176f0  833de91e480100          CMP dword ptr [0x022995e0],0x0
00e176f7  7410                    JZ 0x00e17709
00e176f9  e8c2c565ff              CALL 0x00473cc0
00e176fe  498903                  MOV qword ptr [R11],RAX
00e17701  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e17705  4d894308                MOV qword ptr [R11 + 0x8],R8
00e17709  48894228                MOV qword ptr [RDX + 0x28],RAX
00e1770d  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e17715  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e1771d  4889d1                  MOV RCX,RDX
00e17720  bf03000000              MOV EDI,0x3
00e17725  4889fe                  MOV RSI,RDI
00e17728  e87347f0ff              CALL 0x00d1bea0
00e1772d  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e17735  488b9c24800e0000        MOV RBX,qword ptr [RSP + 0xe80]
00e1773d  31c9                    XOR ECX,ECX
00e1773f  31ff                    XOR EDI,EDI
00e17741  4889fe                  MOV RSI,RDI
00e17744  4c8b842490020000        MOV R8,qword ptr [RSP + 0x290]
00e1774c  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e17754  41ba88270000            MOV R10D,0x2788
00e1775a  4881c4680e0000          ADD RSP,0xe68
00e17761  5d                      POP RBP
00e17762  c3                      RET
00e17763  488b9424780e0000        MOV RDX,qword ptr [RSP + 0xe78]
00e1776b  4c8b9c24800e0000        MOV R11,qword ptr [RSP + 0xe80]
00e17773  4889df                  MOV RDI,RBX
00e17776  4889ce                  MOV RSI,RCX
00e17779  4531c0                  XOR R8D,R8D
00e1777c  4531c9                  XOR R9D,R9D
00e1777f  4531d2                  XOR R10D,R10D
00e17782  4c89db                  MOV RBX,R11
00e17785  4889c1                  MOV RCX,RAX
00e17788  4889d0                  MOV RAX,RDX
00e1778b  4881c4680e0000          ADD RSP,0xe68
00e17792  5d                      POP RBP
00e17793  c3                      RET
00e17794  4983c030                ADD R8,0x30
00e17798  48ffc0                  INC RAX
00e1779b  4c89d6                  MOV RSI,R10
00e1779e  6690                    NOP
00e177a0  4c39c8                  CMP RAX,R9
00e177a3  0f8ddc010000            JGE 0x00e17985
00e177a9  410f1000                MOVUPS XMM0,xmmword ptr [R8]
00e177ad  0f118424c0030000        MOVUPS xmmword ptr [RSP + 0x3c0],XMM0
00e177b5  410f104010              MOVUPS XMM0,xmmword ptr [R8 + 0x10]
00e177ba  0f118424d0030000        MOVUPS xmmword ptr [RSP + 0x3d0],XMM0
00e177c2  410f104020              MOVUPS XMM0,xmmword ptr [R8 + 0x20]
00e177c7  0f118424e0030000        MOVUPS xmmword ptr [RSP + 0x3e0],XMM0
00e177cf  4c8b9424c8030000        MOV R10,qword ptr [RSP + 0x3c8]
00e177d7  4c8b9c24c0030000        MOV R11,qword ptr [RSP + 0x3c0]
00e177df  90                      NOP
00e177e0  4983fa08                CMP R10,0x8
00e177e4  7511                    JNZ 0x00e177f7
00e177e6  49bc66756e6374696f6e    MOV R12,0x6e6f6974636e7566
00e177f0  4d3923                  CMP qword ptr [R11],R12
00e177f3  7436                    JZ 0x00e1782b
00e177f5  eb0a                    JMP 0x00e17801
00e177f7  49bc66756e6374696f6e    MOV R12,0x6e6f6974636e7566
00e17801  4983fa0a                CMP R10,0xa
00e17805  0f8570010000            JNZ 0x00e1797b
00e1780b  49ba7765625f73656172    MOV R10,0x726165735f626577
00e17815  4d3913                  CMP qword ptr [R11],R10
00e17818  0f8555010000            JNZ 0x00e17973
00e1781e  6641817b086368          CMP word ptr [R11 + 0x8],0x6863
00e17825  0f8540010000            JNZ 0x00e1796b
00e1782b  4c89842490030000        MOV qword ptr [RSP + 0x390],R8
00e17833  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e1783b  4c8d5601                LEA R10,[RSI + 0x1]
00e1783f  90                      NOP
00e17840  4c39d1                  CMP RCX,R10
00e17843  7346                    JNC 0x00e1788b
00e17845  4889d8                  MOV RAX,RBX
00e17848  4c89d3                  MOV RBX,R10
00e1784b  bf01000000              MOV EDI,0x1
00e17850  488d35a9ea2300          LEA RSI,[0x1056300]
00e17857  e884de63ff              CALL 0x004556e0
00e1785c  488d155d2c1200          LEA RDX,[0xf3a4c0]
00e17863  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e1786b  4c8b8c24d0020000        MOV R9,qword ptr [RSP + 0x2d0]
00e17873  49bc66756e6374696f6e    MOV R12,0x6e6f6974636e7566
00e1787d  4989da                  MOV R10,RBX
00e17880  4889c3                  MOV RBX,RAX
00e17883  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e1788b  4f8d1c52                LEA R11,[R10 + R10*0x2]
00e1788f  49c1e304                SHL R11,0x4
00e17893  4d8d2c1b                LEA R13,[R11 + RBX*0x1]
00e17897  4d8d6dd0                LEA R13,[R13 + -0x30]
00e1789b  833d3e1d480100          CMP dword ptr [0x022995e0],0x0
00e178a2  0f8490000000            JZ 0x00e17938
00e178a8  4c899c24b8020000        MOV qword ptr [RSP + 0x2b8],R11
00e178b0  4c89ac2468030000        MOV qword ptr [RSP + 0x368],R13
00e178b8  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00e178c0  4c89942428020000        MOV qword ptr [RSP + 0x228],R10
00e178c8  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e178d0  488d0529ea2300          LEA RAX,[0x1056300]
00e178d7  4c89eb                  MOV RBX,R13
00e178da  488d8c24c0030000        LEA RCX,[RSP + 0x3c0]
00e178e2  e8391260ff              CALL 0x00418b20
00e178e7  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e178ef  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e178f7  488d15c22b1200          LEA RDX,[0xf3a4c0]
00e178fe  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00e17906  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e1790e  4c8b8c24d0020000        MOV R9,qword ptr [RSP + 0x2d0]
00e17916  4c8b942428020000        MOV R10,qword ptr [RSP + 0x228]
00e1791e  4c8b9c24b8020000        MOV R11,qword ptr [RSP + 0x2b8]
00e17926  49bc66756e6374696f6e    MOV R12,0x6e6f6974636e7566
00e17930  4c8bac2468030000        MOV R13,qword ptr [RSP + 0x368]
00e17938  4d8d1c1b                LEA R11,[R11 + RBX*0x1]
00e1793c  4d8d5be0                LEA R11,[R11 + -0x20]
00e17940  0f108424c0030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3c0]
00e17948  410f114500              MOVUPS xmmword ptr [R13],XMM0
00e1794d  0f108424d0030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3d0]
00e17955  410f1103                MOVUPS xmmword ptr [R11],XMM0
00e17959  0f108424e0030000        MOVUPS XMM0,xmmword ptr [RSP + 0x3e0]
00e17961  410f114310              MOVUPS xmmword ptr [R11 + 0x10],XMM0
00e17966  e929feffff              JMP 0x00e17794
00e1796b  4989f2                  MOV R10,RSI
00e1796e  e921feffff              JMP 0x00e17794
00e17973  4989f2                  MOV R10,RSI
00e17976  e919feffff              JMP 0x00e17794
00e1797b  4989f2                  MOV R10,RSI
00e1797e  6690                    NOP
00e17980  e90ffeffff              JMP 0x00e17794
00e17985  48899c2420060000        MOV qword ptr [RSP + 0x620],RBX
00e1798d  4889b42428060000        MOV qword ptr [RSP + 0x628],RSI
00e17995  48898c2430060000        MOV qword ptr [RSP + 0x630],RCX
00e1799d  0f1f00                  NOP dword ptr [RAX]
00e179a0  e997faffff              JMP 0x00e1743c
00e179a5  488b9424e8050000        MOV RDX,qword ptr [RSP + 0x5e8]
00e179ad  4885d2                  TEST RDX,RDX
00e179b0  0f84a6000000            JZ 0x00e17a5c
00e179b6  4c8b8424e0050000        MOV R8,qword ptr [RSP + 0x5e0]
00e179be  4c6bca70                IMUL R9,RDX,0x70
00e179c2  4f8b540198              MOV R10,qword ptr [R9 + R8*0x1 + -0x68]
00e179c7  4f8b5c0190              MOV R11,qword ptr [R9 + R8*0x1 + -0x70]
00e179cc  4983fa04                CMP R10,0x4
00e179d0  0f8586000000            JNZ 0x00e17a5c
00e179d6  41813b75736572          CMP dword ptr [R11],0x72657375
00e179dd  757d                    JNZ 0x00e17a5c
00e179df  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e179e7  4c898c24c0020000        MOV qword ptr [RSP + 0x2c0],R9
00e179ef  4f8b5401a0              MOV R10,qword ptr [R9 + R8*0x1 + -0x60]
00e179f4  4f8b4401a8              MOV R8,qword ptr [R9 + R8*0x1 + -0x58]
00e179f9  4d85d2                  TEST R10,R10
00e179fc  7456                    JZ 0x00e17a54
00e179fe  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e17a02  4181fbb8cd7807          CMP R11D,0x778cdb8
00e17a09  7434                    JZ 0x00e17a3f
00e17a0b  4181fb76de990d          CMP R11D,0xd99de76
00e17a12  7540                    JNZ 0x00e17a54
00e17a14  4c8d1dc5251100          LEA R11,[0xf29fe0]
00e17a1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e17a20  4d39da                  CMP R10,R11
00e17a23  752f                    JNZ 0x00e17a54
00e17a25  4d8b10                  MOV R10,qword ptr [R8]
00e17a28  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e17a2c  4c898424b8020000        MOV qword ptr [RSP + 0x2b8],R8
00e17a34  31c0                    XOR EAX,EAX
00e17a36  31c9                    XOR ECX,ECX
00e17a38  31db                    XOR EBX,EBX
00e17a3a  e9f5000000              JMP 0x00e17b34
00e17a3f  4c8d1d7a2a1200          LEA R11,[0xf3a4c0]
00e17a46  4d39da                  CMP R10,R11
00e17a49  7509                    JNZ 0x00e17a54
00e17a4b  4d8b5008                MOV R10,qword ptr [R8 + 0x8]
00e17a4f  4d8b00                  MOV R8,qword ptr [R8]
00e17a52  eb5b                    JMP 0x00e17aaf
00e17a54  4531d2                  XOR R10D,R10D
00e17a57  4531c0                  XOR R8D,R8D
00e17a5a  eb53                    JMP 0x00e17aaf
00e17a5c  0f1f4000                NOP dword ptr [RAX]
00e17a60  e87bb35fff              CALL 0x00412de0
00e17a65  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e17a6d  4889c3                  MOV RBX,RAX
00e17a70  488d0dd0582e00          LEA RCX,[0x10fd347]
00e17a77  bf0f000000              MOV EDI,0xf
00e17a7c  488d051d4a1700          LEA RAX,[0xf8c4a0]
00e17a83  e8d80360ff              CALL 0x00417e60
00e17a88  c60000                  MOV byte ptr [RAX],0x0
00e17a8b  488d050e4a1700          LEA RAX,[0xf8c4a0]
00e17a92  48898424b8060000        MOV qword ptr [RSP + 0x6b8],RAX
00e17a9a  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e17aa2  48898424c0060000        MOV qword ptr [RSP + 0x6c0],RAX
00e17aaa  e9c5f8ffff              JMP 0x00e17374
00e17aaf  31c0                    XOR EAX,EAX
00e17ab1  4c89c3                  MOV RBX,R8
00e17ab4  4c89d1                  MOV RCX,R10
00e17ab7  488d3d96072e00          LEA RDI,[0x10f8254]
00e17abe  be0a000000              MOV ESI,0xa
00e17ac3  e8b81964ff              CALL 0x00459480
00e17ac8  e853825fff              CALL 0x0040fd20
00e17acd  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17ad5  48ffca                  DEC RDX
00e17ad8  488b8c24e8050000        MOV RCX,qword ptr [RSP + 0x5e8]
00e17ae0  4839d1                  CMP RCX,RDX
00e17ae3  7640                    JBE 0x00e17b25
00e17ae5  488b8c24e0050000        MOV RCX,qword ptr [RSP + 0x5e0]
00e17aed  488d15cc291200          LEA RDX,[0xf3a4c0]
00e17af4  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e17afc  4889540ba0              MOV qword ptr [RBX + RCX*0x1 + -0x60],RDX
00e17b01  833dd81a480100          CMP dword ptr [0x022995e0],0x0
00e17b08  7411                    JZ 0x00e17b1b
00e17b0a  e8b1c165ff              CALL 0x00473cc0
00e17b0f  498903                  MOV qword ptr [R11],RAX
00e17b12  488b740ba8              MOV RSI,qword ptr [RBX + RCX*0x1 + -0x58]
00e17b17  49897308                MOV qword ptr [R11 + 0x8],RSI
00e17b1b  4889440ba8              MOV qword ptr [RBX + RCX*0x1 + -0x58],RAX
00e17b20  e937ffffff              JMP 0x00e17a5c
00e17b25  4889d0                  MOV RAX,RDX
00e17b28  e833c565ff              CALL 0x00474060
00e17b2d  4983c210                ADD R10,0x10
00e17b31  48ffc0                  INC RAX
00e17b34  4c39c0                  CMP RAX,R8
00e17b37  0f8d18010000            JGE 0x00e17c55
00e17b3d  4d8b1a                  MOV R11,qword ptr [R10]
00e17b40  4d85db                  TEST R11,R11
00e17b43  0f8400010000            JZ 0x00e17c49
00e17b49  4c89942490030000        MOV qword ptr [RSP + 0x390],R10
00e17b51  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00e17b59  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e17b5d  4d8b6a08                MOV R13,qword ptr [R10 + 0x8]
00e17b61  4181fcb8cd7807          CMP R12D,0x778cdb8
00e17b68  7561                    JNZ 0x00e17bcb
00e17b6a  4c8d254f291200          LEA R12,[0xf3a4c0]
00e17b71  4d39e3                  CMP R11,R12
00e17b74  7549                    JNZ 0x00e17bbf
00e17b76  498b7d00                MOV RDI,qword ptr [R13]
00e17b7a  498b7508                MOV RSI,qword ptr [R13 + 0x8]
00e17b7e  31c0                    XOR EAX,EAX
00e17b80  e8fb1864ff              CALL 0x00459480
00e17b85  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17b8d  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00e17b95  4c8b8c24c0020000        MOV R9,qword ptr [RSP + 0x2c0]
00e17b9d  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e17ba5  4c8d25544c1700          LEA R12,[0xf8c800]
00e17bac  4889d9                  MOV RCX,RBX
00e17baf  4889c3                  MOV RBX,RAX
00e17bb2  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e17bba  e96effffff              JMP 0x00e17b2d
00e17bbf  4c8d253a4c1700          LEA R12,[0xf8c800]
00e17bc6  e962ffffff              JMP 0x00e17b2d
00e17bcb  4181fca495a138          CMP R12D,0x38a195a4
00e17bd2  7569                    JNZ 0x00e17c3d
00e17bd4  4c8d25254c1700          LEA R12,[0xf8c800]
00e17bdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e17be0  4d39e3                  CMP R11,R12
00e17be3  0f8544ffffff            JNZ 0x00e17b2d
00e17be9  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e17bf1  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e17bf9  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e17c01  488d7fe0                LEA RDI,[RDI + -0x20]
00e17c05  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e17c0a  488d6c24f0              LEA RBP,[RSP + -0x10]
00e17c0f  e877c765ff              CALL 0x0047438b
00e17c14  488b6d00                MOV RBP,qword ptr [RBP]
00e17c18  4c89e0                  MOV RAX,R12
00e17c1b  4c89eb                  MOV RBX,R13
00e17c1e  488d8c2450040000        LEA RCX,[RSP + 0x450]
00e17c26  e895c55fff              CALL 0x004141c0
00e17c2b  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e17c33  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e17c3b  eb58                    JMP 0x00e17c95
00e17c3d  4c8d25bc4b1700          LEA R12,[0xf8c800]
00e17c44  e9e4feffff              JMP 0x00e17b2d
00e17c49  4c8d25b04b1700          LEA R12,[0xf8c800]
00e17c50  e9d8feffff              JMP 0x00e17b2d
00e17c55  4989ca                  MOV R10,RCX
00e17c58  4989d8                  MOV R8,RBX
00e17c5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e17c60  e94afeffff              JMP 0x00e17aaf
00e17c65  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00e17c6d  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e17c75  488d842450040000        LEA RAX,[RSP + 0x450]
00e17c7d  0f1f00                  NOP dword ptr [RAX]
00e17c80  e8dbc75fff              CALL 0x00414460
00e17c85  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e17c8d  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e17c95  4883bc245004000000      CMP qword ptr [RSP + 0x450],0x0
00e17c9e  6690                    NOP
00e17ca0  7465                    JZ 0x00e17d07
00e17ca2  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e17caa  4c8b02                  MOV R8,qword ptr [RDX]
00e17cad  4d85c0                  TEST R8,R8
00e17cb0  744a                    JZ 0x00e17cfc
00e17cb2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e17cba  752e                    JNZ 0x00e17cea
00e17cbc  4c8d0dfd271200          LEA R9,[0xf3a4c0]
00e17cc3  4d39c8                  CMP R8,R9
00e17cc6  7529                    JNZ 0x00e17cf1
00e17cc8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e17ccc  488b3a                  MOV RDI,qword ptr [RDX]
00e17ccf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e17cd3  4889cb                  MOV RBX,RCX
00e17cd6  4889c1                  MOV RCX,RAX
00e17cd9  31c0                    XOR EAX,EAX
00e17cdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e17ce0  e89b1764ff              CALL 0x00459480
00e17ce5  e97bffffff              JMP 0x00e17c65
00e17cea  4c8d0dcf271200          LEA R9,[0xf3a4c0]
00e17cf1  4889c3                  MOV RBX,RAX
00e17cf4  4889c8                  MOV RAX,RCX
00e17cf7  e969ffffff              JMP 0x00e17c65
00e17cfc  4889c3                  MOV RBX,RAX
00e17cff  4889c8                  MOV RAX,RCX
00e17d02  e95effffff              JMP 0x00e17c65
00e17d07  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17d0f  4c8b8424b8020000        MOV R8,qword ptr [RSP + 0x2b8]
00e17d17  4c8b8c24c0020000        MOV R9,qword ptr [RSP + 0x2c0]
00e17d1f  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e17d27  4c8d25d24a1700          LEA R12,[0xf8c800]
00e17d2e  4889cb                  MOV RBX,RCX
00e17d31  4889c1                  MOV RCX,RAX
00e17d34  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e17d3c  0f1f4000                NOP dword ptr [RAX]
00e17d40  e9e8fdffff              JMP 0x00e17b2d
00e17d45  31c0                    XOR EAX,EAX
00e17d47  488d3d931d2d00          LEA RDI,[0x10e9ae1]
00e17d4e  be03000000              MOV ESI,0x3
00e17d53  4989d0                  MOV R8,RDX
00e17d56  4d89d1                  MOV R9,R10
00e17d59  e8c21764ff              CALL 0x00459520
00e17d5e  6690                    NOP
00e17d60  e8bb7f5fff              CALL 0x0040fd20
00e17d65  4883bc24e805000000      CMP qword ptr [RSP + 0x5e8],0x0
00e17d6e  7635                    JBE 0x00e17da5
00e17d70  488b9424e0050000        MOV RDX,qword ptr [RSP + 0x5e0]
00e17d78  4c8d0541271200          LEA R8,[0xf3a4c0]
00e17d7f  4c894210                MOV qword ptr [RDX + 0x10],R8
00e17d83  833d5618480100          CMP dword ptr [0x022995e0],0x0
00e17d8a  7410                    JZ 0x00e17d9c
00e17d8c  e82fbf65ff              CALL 0x00473cc0
00e17d91  498903                  MOV qword ptr [R11],RAX
00e17d94  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e17d98  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e17d9c  48894218                MOV qword ptr [RDX + 0x18],RAX
00e17da0  e900fcffff              JMP 0x00e179a5
00e17da5  31c0                    XOR EAX,EAX
00e17da7  4889c1                  MOV RCX,RAX
00e17daa  e8b1c265ff              CALL 0x00474060
00e17daf  4983c210                ADD R10,0x10
00e17db3  48ffc0                  INC RAX
00e17db6  4839d0                  CMP RAX,RDX
00e17db9  0f8d32010000            JGE 0x00e17ef1
00e17dbf  4d8b22                  MOV R12,qword ptr [R10]
00e17dc2  4d85e4                  TEST R12,R12
00e17dc5  0f841a010000            JZ 0x00e17ee5
00e17dcb  4c89942490030000        MOV qword ptr [RSP + 0x390],R10
00e17dd3  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00e17ddb  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e17de0  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e17de4  4181fdb8cd7807          CMP R13D,0x778cdb8
00e17deb  7578                    JNZ 0x00e17e65
00e17ded  4c8d2dcc261200          LEA R13,[0xf3a4c0]
00e17df4  4d39ec                  CMP R12,R13
00e17df7  755b                    JNZ 0x00e17e54
00e17df9  498b17                  MOV RDX,qword ptr [R15]
00e17dfc  4d8b4708                MOV R8,qword ptr [R15 + 0x8]
00e17e00  31c0                    XOR EAX,EAX
00e17e02  4889fb                  MOV RBX,RDI
00e17e05  4889f1                  MOV RCX,RSI
00e17e08  4889d7                  MOV RDI,RDX
00e17e0b  4c89c6                  MOV RSI,R8
00e17e0e  e86d1664ff              CALL 0x00459480
00e17e13  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e17e1b  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17e23  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e17e2b  4c8d1dae211100          LEA R11,[0xf29fe0]
00e17e32  4c8d2dc7491700          LEA R13,[0xf8c800]
00e17e39  4889de                  MOV RSI,RBX
00e17e3c  4889c7                  MOV RDI,RAX
00e17e3f  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e17e47  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e17e4f  e95bffffff              JMP 0x00e17daf
00e17e54  4c8d2da5491700          LEA R13,[0xf8c800]
00e17e5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e17e60  e94affffff              JMP 0x00e17daf
00e17e65  4181fda495a138          CMP R13D,0x38a195a4
00e17e6c  756a                    JNZ 0x00e17ed8
00e17e6e  4c8d2d8b491700          LEA R13,[0xf8c800]
00e17e75  4d39ec                  CMP R12,R13
00e17e78  0f8531ffffff            JNZ 0x00e17daf
00e17e7e  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e17e86  4889bc2418030000        MOV qword ptr [RSP + 0x318],RDI
00e17e8e  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e17e96  488d7fe0                LEA RDI,[RDI + -0x20]
00e17e9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e17ea0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e17ea5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e17eaa  e8dcc465ff              CALL 0x0047438b
00e17eaf  488b6d00                MOV RBP,qword ptr [RBP]
00e17eb3  4c89e8                  MOV RAX,R13
00e17eb6  4c89fb                  MOV RBX,R15
00e17eb9  488d8c2450040000        LEA RCX,[RSP + 0x450]
00e17ec1  e8fac25fff              CALL 0x004141c0
00e17ec6  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e17ece  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e17ed6  eb51                    JMP 0x00e17f29
00e17ed8  4c8d2d21491700          LEA R13,[0xf8c800]
00e17edf  90                      NOP
00e17ee0  e9cafeffff              JMP 0x00e17daf
00e17ee5  4c8d2d14491700          LEA R13,[0xf8c800]
00e17eec  e9befeffff              JMP 0x00e17daf
00e17ef1  4989f2                  MOV R10,RSI
00e17ef4  4889fa                  MOV RDX,RDI
00e17ef7  e949feffff              JMP 0x00e17d45
00e17efc  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00e17f04  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e17f0c  488d842450040000        LEA RAX,[RSP + 0x450]
00e17f14  e847c55fff              CALL 0x00414460
00e17f19  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e17f21  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e17f29  4883bc245004000000      CMP qword ptr [RSP + 0x450],0x0
00e17f32  745e                    JZ 0x00e17f92
00e17f34  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e17f3c  4c8b02                  MOV R8,qword ptr [RDX]
00e17f3f  90                      NOP
00e17f40  4d85c0                  TEST R8,R8
00e17f43  7442                    JZ 0x00e17f87
00e17f45  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e17f4d  7526                    JNZ 0x00e17f75
00e17f4f  4c8d0d6a251200          LEA R9,[0xf3a4c0]
00e17f56  4d39c8                  CMP R8,R9
00e17f59  7521                    JNZ 0x00e17f7c
00e17f5b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e17f5f  488b3a                  MOV RDI,qword ptr [RDX]
00e17f62  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e17f66  4889cb                  MOV RBX,RCX
00e17f69  4889c1                  MOV RCX,RAX
00e17f6c  31c0                    XOR EAX,EAX
00e17f6e  e80d1564ff              CALL 0x00459480
00e17f73  eb87                    JMP 0x00e17efc
00e17f75  4c8d0d44251200          LEA R9,[0xf3a4c0]
00e17f7c  4889c3                  MOV RBX,RAX
00e17f7f  4889c8                  MOV RAX,RCX
00e17f82  e975ffffff              JMP 0x00e17efc
00e17f87  4889c3                  MOV RBX,RAX
00e17f8a  4889c8                  MOV RAX,RCX
00e17f8d  e96affffff              JMP 0x00e17efc
00e17f92  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e17f9a  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e17fa2  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e17faa  4c8d1d2f201100          LEA R11,[0xf29fe0]
00e17fb1  4c8d2d48481700          LEA R13,[0xf8c800]
00e17fb8  4889c6                  MOV RSI,RAX
00e17fbb  4889cf                  MOV RDI,RCX
00e17fbe  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00e17fc6  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e17fce  e9dcfdffff              JMP 0x00e17daf
00e17fd3  488d05a6621300          LEA RAX,[0xf4e280]
00e17fda  e8a1a35fff              CALL 0x00412380
00e17fdf  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e17fe7  48b95b223c656f643e22    MOV RCX,0x223e646f653c225b
00e17ff1  488908                  MOV qword ptr [RAX],RCX
00e17ff4  c640085d                MOV byte ptr [RAX + 0x8],0x5d
00e17ff8  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e18000  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e18008  e89326f0ff              CALL 0x00d1a6a0
00e1800d  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e18015  488dbc2420050000        LEA RDI,[RSP + 0x520]
00e1801d  488d354c37cf00          LEA RSI,[0x1b0b770]
00e18024  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e18029  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1802e  e873c665ff              CALL 0x004746a6
00e18033  488b6d00                MOV RBP,qword ptr [RBP]
00e18037  488b8c24880e0000        MOV RCX,qword ptr [RSP + 0xe88]
00e1803f  488b9424900e0000        MOV RDX,qword ptr [RSP + 0xe90]
00e18047  488b9c24980e0000        MOV RBX,qword ptr [RSP + 0xe98]
00e1804f  48898c2420050000        MOV qword ptr [RSP + 0x520],RCX
00e18057  4889942428050000        MOV qword ptr [RSP + 0x528],RDX
00e1805f  48899c2430050000        MOV qword ptr [RSP + 0x530],RBX
00e18067  bb09000000              MOV EBX,0x9
00e1806c  4889d9                  MOV RCX,RBX
00e1806f  488b842450030000        MOV RAX,qword ptr [RSP + 0x350]
00e18077  e8447d5fff              CALL 0x0040fdc0
00e1807c  488d0d3d8e1600          LEA RCX,[0xf80ec0]
00e18083  48898c2478050000        MOV qword ptr [RSP + 0x578],RCX
00e1808b  4889842480050000        MOV qword ptr [RSP + 0x580],RAX
00e18093  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e1809b  48899424c8050000        MOV qword ptr [RSP + 0x5c8],RDX
00e180a3  488b9c2410080000        MOV RBX,qword ptr [RSP + 0x810]
00e180ab  488b842408080000        MOV RAX,qword ptr [RSP + 0x808]
00e180b3  4883fb02                CMP RBX,0x2
00e180b7  7509                    JNZ 0x00e180c2
00e180b9  6681385b5d              CMP word ptr [RAX],0x5d5b
00e180be  6690                    NOP
00e180c0  7426                    JZ 0x00e180e8
00e180c2  488b8c2418080000        MOV RCX,qword ptr [RSP + 0x818]
00e180ca  e8f17c5fff              CALL 0x0040fdc0
00e180cf  488d15ea8d1600          LEA RDX,[0xf80ec0]
00e180d6  4889942478050000        MOV qword ptr [RSP + 0x578],RDX
00e180de  4889842480050000        MOV qword ptr [RSP + 0x580],RAX
00e180e6  eb07                    JMP 0x00e180ef
00e180e8  488d15d18d1600          LEA RDX,[0xf80ec0]
00e180ef  488bb424880f0000        MOV RSI,qword ptr [RSP + 0xf88]
00e180f7  4885f6                  TEST RSI,RSI
00e180fa  743c                    JZ 0x00e18138
00e180fc  48833e01                CMP qword ptr [RSI],0x1
00e18100  7436                    JZ 0x00e18138
00e18102  c684244805000001        MOV byte ptr [RSP + 0x548],0x1
00e1810a  f20f1005668dcd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e18112  f20f11842458050000      MOVSD qword ptr [RSP + 0x558],XMM0
00e1811b  48c7842460050000ffffffff  MOV qword ptr [RSP + 0x560],-0x1
00e18127  0f57c0                  XORPS XMM0,XMM0
00e1812a  f20f11842450050000      MOVSD qword ptr [RSP + 0x550],XMM0
00e18133  e9e7000000              JMP 0x00e1821f
00e18138  488bb424f00e0000        MOV RSI,qword ptr [RSP + 0xef0]
00e18140  4885f6                  TEST RSI,RSI
00e18143  7442                    JZ 0x00e18187
00e18145  f20f1006                MOVSD XMM0,qword ptr [RSI]
00e18149  0f57c9                  XORPS XMM1,XMM1
00e1814c  660f2ec1                UCOMISD XMM0,XMM1
00e18150  7538                    JNZ 0x00e1818a
00e18152  7a36                    JP 0x00e1818a
00e18154  c684244805000000        MOV byte ptr [RSP + 0x548],0x0
00e1815c  f20f1005148dcd00        MOVSD XMM0,qword ptr [0x01af0e78]
00e18164  f20f11842458050000      MOVSD qword ptr [RSP + 0x558],XMM0
00e1816d  48c7842460050000ffffffff  MOV qword ptr [RSP + 0x560],-0x1
00e18179  f20f118c2450050000      MOVSD qword ptr [RSP + 0x550],XMM1
00e18182  e998000000              JMP 0x00e1821f
00e18187  0f57c9                  XORPS XMM1,XMM1
00e1818a  c684244805000000        MOV byte ptr [RSP + 0x548],0x0
00e18192  488bb424f00e0000        MOV RSI,qword ptr [RSP + 0xef0]
00e1819a  4885f6                  TEST RSI,RSI
00e1819d  740d                    JZ 0x00e181ac
00e1819f  f20f1006                MOVSD XMM0,qword ptr [RSI]
00e181a3  f20f11842450050000      MOVSD qword ptr [RSP + 0x550],XMM0
00e181ac  488bb424f80e0000        MOV RSI,qword ptr [RSP + 0xef8]
00e181b4  4885f6                  TEST RSI,RSI
00e181b7  7426                    JZ 0x00e181df
00e181b9  f20f1006                MOVSD XMM0,qword ptr [RSI]
00e181bd  f20f11842458050000      MOVSD qword ptr [RSP + 0x558],XMM0
00e181c6  660f2ec1                UCOMISD XMM0,XMM1
00e181ca  7513                    JNZ 0x00e181df
00e181cc  7a11                    JP 0x00e181df
00e181ce  f20f1005828dcd00        MOVSD XMM0,qword ptr [0x01af0f58]
00e181d6  f20f11842458050000      MOVSD qword ptr [RSP + 0x558],XMM0
00e181df  488bb424780f0000        MOV RSI,qword ptr [RSP + 0xf78]
00e181e7  4885f6                  TEST RSI,RSI
00e181ea  7433                    JZ 0x00e1821f
00e181ec  488b36                  MOV RSI,qword ptr [RSI]
00e181ef  4889b42460050000        MOV qword ptr [RSP + 0x560],RSI
00e181f7  4885f6                  TEST RSI,RSI
00e181fa  750c                    JNZ 0x00e18208
00e181fc  48c7842460050000ffffffff  MOV qword ptr [RSP + 0x560],-0x1
00e18208  4883bc246005000064      CMP qword ptr [RSP + 0x560],0x64
00e18211  7e0c                    JLE 0x00e1821f
00e18213  48c784246005000064000000  MOV qword ptr [RSP + 0x560],0x64
00e1821f  488bb424880f0000        MOV RSI,qword ptr [RSP + 0xf88]
00e18227  4885f6                  TEST RSI,RSI
00e1822a  740b                    JZ 0x00e18237
00e1822c  488b36                  MOV RSI,qword ptr [RSI]
00e1822f  4889b42440050000        MOV qword ptr [RSP + 0x540],RSI
00e18237  488bb424c80e0000        MOV RSI,qword ptr [RSP + 0xec8]
00e1823f  90                      NOP
00e18240  4885f6                  TEST RSI,RSI
00e18243  7428                    JZ 0x00e1826d
00e18245  488bbc24d00e0000        MOV RDI,qword ptr [RSP + 0xed0]
00e1824d  4c8b8424d80e0000        MOV R8,qword ptr [RSP + 0xed8]
00e18255  4889b42498050000        MOV qword ptr [RSP + 0x598],RSI
00e1825d  4889bc24a0050000        MOV qword ptr [RSP + 0x5a0],RDI
00e18265  4c898424a8050000        MOV qword ptr [RSP + 0x5a8],R8
00e1826d  488b8424e00e0000        MOV RAX,qword ptr [RSP + 0xee0]
00e18275  488d3544221200          LEA RSI,[0xf3a4c0]
00e1827c  0f1f4000                NOP dword ptr [RAX]
00e18280  4839f0                  CMP RAX,RSI
00e18283  7536                    JNZ 0x00e182bb
00e18285  488b9c24e80e0000        MOV RBX,qword ptr [RSP + 0xee8]
00e1828d  488d0dfc91cd00          LEA RCX,[0x1af1490]
00e18294  e827065fff              CALL 0x004088c0
00e18299  84c0                    TEST AL,AL
00e1829b  7410                    JZ 0x00e182ad
00e1829d  488d151c8c1600          LEA RDX,[0xf80ec0]
00e182a4  488d3515221200          LEA RSI,[0xf3a4c0]
00e182ab  eb2e                    JMP 0x00e182db
00e182ad  488d150c8c1600          LEA RDX,[0xf80ec0]
00e182b4  488d3505221200          LEA RSI,[0xf3a4c0]
00e182bb  488bbc24e00e0000        MOV RDI,qword ptr [RSP + 0xee0]
00e182c3  4c8b8424e80e0000        MOV R8,qword ptr [RSP + 0xee8]
00e182cb  4889bc24b0050000        MOV qword ptr [RSP + 0x5b0],RDI
00e182d3  4c898424b8050000        MOV qword ptr [RSP + 0x5b8],R8
00e182db  488bbc24180f0000        MOV RDI,qword ptr [RSP + 0xf18]
00e182e3  4885ff                  TEST RDI,RDI
00e182e6  740b                    JZ 0x00e182f3
00e182e8  488b3f                  MOV RDI,qword ptr [RDI]
00e182eb  4889bc2468050000        MOV qword ptr [RSP + 0x568],RDI
00e182f3  488bbc24080f0000        MOV RDI,qword ptr [RSP + 0xf08]
00e182fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e18300  4885ff                  TEST RDI,RDI
00e18303  740b                    JZ 0x00e18310
00e18305  0fb63f                  MOVZX EDI,byte ptr [RDI]
00e18308  4088bc2470050000        MOV byte ptr [RSP + 0x570],DIL
00e18310  488bbc24700f0000        MOV RDI,qword ptr [RSP + 0xf70]
00e18318  4885ff                  TEST RDI,RDI
00e1831b  740d                    JZ 0x00e1832a
00e1831d  f20f1007                MOVSD XMM0,qword ptr [RDI]
00e18321  f20f118424c0050000      MOVSD qword ptr [RSP + 0x5c0],XMM0
00e1832a  488bbc24200f0000        MOV RDI,qword ptr [RSP + 0xf20]
00e18332  4885ff                  TEST RDI,RDI
00e18335  740d                    JZ 0x00e18344
00e18337  f20f1007                MOVSD XMM0,qword ptr [RDI]
00e1833b  f20f11842488050000      MOVSD qword ptr [RSP + 0x588],XMM0
00e18344  488bbc24280f0000        MOV RDI,qword ptr [RSP + 0xf28]
00e1834c  4885ff                  TEST RDI,RDI
00e1834f  740d                    JZ 0x00e1835e
00e18351  f20f1007                MOVSD XMM0,qword ptr [RDI]
00e18355  f20f11842490050000      MOVSD qword ptr [RSP + 0x590],XMM0
00e1835e  4883bc24100f000000      CMP qword ptr [RSP + 0xf10],0x0
00e18367  0f8448010000            JZ 0x00e184b5
00e1836d  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e18375  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e1837d  488b942480050000        MOV RDX,qword ptr [RSP + 0x580]
00e18385  4889942438030000        MOV qword ptr [RSP + 0x338],RDX
00e1838d  488d054c1a1100          LEA RAX,[0xf29de0]
00e18394  e8e79f5fff              CALL 0x00412380
00e18399  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e183a1  48c70000000000          MOV qword ptr [RAX],0x0
00e183a8  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e183b0  4885c9                  TEST RCX,RCX
00e183b3  7442                    JZ 0x00e183f7
00e183b5  81791090c5742b          CMP dword ptr [RCX + 0x10],0x2b74c590
00e183bc  7539                    JNZ 0x00e183f7
00e183be  488d15fb8a1600          LEA RDX,[0xf80ec0]
00e183c5  4839d1                  CMP RCX,RDX
00e183c8  752d                    JNZ 0x00e183f7
00e183ca  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00e183d2  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e183d6  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e183da  488b12                  MOV RDX,qword ptr [RDX]
00e183dd  488d3dbcf11000          LEA RDI,[0xf275a0]
00e183e4  4889c6                  MOV RSI,RAX
00e183e7  4889d0                  MOV RAX,RDX
00e183ea  e8113070ff              CALL 0x0051b400
00e183ef  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e183f7  488b9424100f0000        MOV RDX,qword ptr [RSP + 0xf10]
00e183ff  4c8b02                  MOV R8,qword ptr [RDX]
00e18402  4d85c0                  TEST R8,R8
00e18405  0f849a000000            JZ 0x00e184a5
00e1840b  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e1840f  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e18413  4181f9b8cd7807          CMP R9D,0x778cdb8
00e1841a  7544                    JNZ 0x00e18460
00e1841c  488d359d201200          LEA RSI,[0xf3a4c0]
00e18423  4939f0                  CMP R8,RSI
00e18426  7569                    JNZ 0x00e18491
00e18428  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e1842c  488b12                  MOV RDX,qword ptr [RDX]
00e1842f  440f11bc24b0030000      MOVUPS xmmword ptr [RSP + 0x3b0],XMM15
00e18438  4c898424b8030000        MOV qword ptr [RSP + 0x3b8],R8
00e18440  48899424b0030000        MOV qword ptr [RSP + 0x3b0],RDX
00e18448  488d8c24b0030000        LEA RCX,[RSP + 0x3b0]
00e18450  ba01000000              MOV EDX,0x1
00e18455  e907030000              JMP 0x00e18761
00e18460  4181f976de990d          CMP R9D,0xd99de76
00e18467  7528                    JNZ 0x00e18491
00e18469  4c8d0d701b1100          LEA R9,[0xf29fe0]
00e18470  4d39c8                  CMP R8,R9
00e18473  751c                    JNZ 0x00e18491
00e18475  4c8b02                  MOV R8,qword ptr [RDX]
00e18478  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1847c  4889942440020000        MOV qword ptr [RSP + 0x240],RDX
00e18484  31c9                    XOR ECX,ECX
00e18486  31db                    XOR EBX,EBX
00e18488  31f6                    XOR ESI,ESI
00e1848a  31ff                    XOR EDI,EDI
00e1848c  e9e1040000              JMP 0x00e18972
00e18491  488d3528201200          LEA RSI,[0xf3a4c0]
00e18498  31c9                    XOR ECX,ECX
00e1849a  31d2                    XOR EDX,EDX
00e1849c  0f1f4000                NOP dword ptr [RAX]
00e184a0  e9bc020000              JMP 0x00e18761
00e184a5  488d3514201200          LEA RSI,[0xf3a4c0]
00e184ac  31c9                    XOR ECX,ECX
00e184ae  31d2                    XOR EDX,EDX
00e184b0  e9ac020000              JMP 0x00e18761
00e184b5  4883bc24800e000023      CMP qword ptr [RSP + 0xe80],0x23
00e184be  6690                    NOP
00e184c0  7d04                    JGE 0x00e184c6
00e184c2  31c0                    XOR EAX,EAX
00e184c4  eb20                    JMP 0x00e184e6
00e184c6  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e184ce  488d1dec023000          LEA RBX,[0x11187c1]
00e184d5  b923000000              MOV ECX,0x23
00e184da  e8a1f25eff              CALL 0x00407780
00e184df  488d35da1f1200          LEA RSI,[0xf3a4c0]
00e184e6  84c0                    TEST AL,AL
00e184e8  7407                    JZ 0x00e184f1
00e184ea  b801000000              MOV EAX,0x1
00e184ef  eb31                    JMP 0x00e18522
00e184f1  4883bc24800e00001f      CMP qword ptr [RSP + 0xe80],0x1f
00e184fa  7d06                    JGE 0x00e18502
00e184fc  31c0                    XOR EAX,EAX
00e184fe  6690                    NOP
00e18500  eb20                    JMP 0x00e18522
00e18502  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e1850a  488d1d03a52f00          LEA RBX,[0x1112a14]
00e18511  b91f000000              MOV ECX,0x1f
00e18516  e865f25eff              CALL 0x00407780
00e1851b  488d359e1f1200          LEA RSI,[0xf3a4c0]
00e18522  84c0                    TEST AL,AL
00e18524  7407                    JZ 0x00e1852d
00e18526  b801000000              MOV EAX,0x1
00e1852b  eb33                    JMP 0x00e18560
00e1852d  4883bc24800e000016      CMP qword ptr [RSP + 0xe80],0x16
00e18536  7d04                    JGE 0x00e1853c
00e18538  31c0                    XOR EAX,EAX
00e1853a  eb24                    JMP 0x00e18560
00e1853c  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e18544  488d1d8bdf2e00          LEA RBX,[0x11064d6]
00e1854b  b916000000              MOV ECX,0x16
00e18550  e82bf25eff              CALL 0x00407780
00e18555  488d35641f1200          LEA RSI,[0xf3a4c0]
00e1855c  0f1f4000                NOP dword ptr [RAX]
00e18560  84c0                    TEST AL,AL
00e18562  7510                    JNZ 0x00e18574
00e18564  0fb68c2407020000        MOVZX ECX,byte ptr [RSP + 0x207]
00e1856c  84c9                    TEST CL,CL
00e1856e  0f848e000000            JZ 0x00e18602
00e18574  c684244805000000        MOV byte ptr [RSP + 0x548],0x0
00e1857c  f20f10842450080000      MOVSD XMM0,qword ptr [RSP + 0x850]
00e18585  f20f11842450050000      MOVSD qword ptr [RSP + 0x550],XMM0
00e1858e  f20f10842460080000      MOVSD XMM0,qword ptr [RSP + 0x860]
00e18597  f20f11842458050000      MOVSD qword ptr [RSP + 0x558],XMM0
00e185a0  488b8c2458080000        MOV RCX,qword ptr [RSP + 0x858]
00e185a8  48898c2460050000        MOV qword ptr [RSP + 0x560],RCX
00e185b0  f20f10842448080000      MOVSD XMM0,qword ptr [RSP + 0x848]
00e185b9  f20f118424c0050000      MOVSD qword ptr [RSP + 0x5c0],XMM0
00e185c2  f20f10842468080000      MOVSD XMM0,qword ptr [RSP + 0x868]
00e185cb  f20f11842488050000      MOVSD qword ptr [RSP + 0x588],XMM0
00e185d4  f20f10842470080000      MOVSD XMM0,qword ptr [RSP + 0x870]
00e185dd  f20f11842490050000      MOVSD qword ptr [RSP + 0x590],XMM0
00e185e6  48c784244005000001000000  MOV qword ptr [RSP + 0x540],0x1
00e185f2  488b8c2438080000        MOV RCX,qword ptr [RSP + 0x838]
00e185fa  48898c2468050000        MOV qword ptr [RSP + 0x568],RCX
00e18602  488d05b7582900          LEA RAX,[0x10adec0]
00e18609  488d9c2420050000        LEA RBX,[RSP + 0x520]
00e18611  e8aa745fff              CALL 0x0040fac0
00e18616  4889c3                  MOV RBX,RAX
00e18619  488d05a0582900          LEA RAX,[0x10adec0]
00e18620  e83b9670ff              CALL 0x00521c60
00e18625  4885ff                  TEST RDI,RDI
00e18628  0f8435f1ffff            JZ 0x00e17763
00e1862e  4889bc2490020000        MOV qword ptr [RSP + 0x290],RDI
00e18636  4889b42430030000        MOV qword ptr [RSP + 0x330],RSI
00e1863e  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e18642  4889f0                  MOV RAX,RSI
00e18645  ffd1                    CALL RCX
00e18647  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e1864f  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e18657  488d05226e1300          LEA RAX,[0xf4f480]
00e1865e  6690                    NOP
00e18660  e81b9d5fff              CALL 0x00412380
00e18665  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e1866d  488d0d4c1e1200          LEA RCX,[0xf3a4c0]
00e18674  488908                  MOV qword ptr [RAX],RCX
00e18677  488d1572b9cd00          LEA RDX,[0x1af3ff0]
00e1867e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e18682  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e1868a  488b842478030000        MOV RAX,qword ptr [RSP + 0x378]
00e18692  e889765fff              CALL 0x0040fd20
00e18697  488d0d221e1200          LEA RCX,[0xf3a4c0]
00e1869e  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e186a6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e186aa  833d2f0f480100          CMP dword ptr [0x022995e0],0x0
00e186b1  7410                    JZ 0x00e186c3
00e186b3  e808b665ff              CALL 0x00473cc0
00e186b8  498903                  MOV qword ptr [R11],RAX
00e186bb  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e186bf  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e186c3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e186c7  488d05f2572900          LEA RAX,[0x10adec0]
00e186ce  488d9c2420050000        LEA RBX,[RSP + 0x520]
00e186d6  e8e5735fff              CALL 0x0040fac0
00e186db  488d0dde572900          LEA RCX,[0x10adec0]
00e186e2  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e186ea  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e186ee  833deb0e480100          CMP dword ptr [0x022995e0],0x0
00e186f5  7410                    JZ 0x00e18707
00e186f7  e8c4b565ff              CALL 0x00473cc0
00e186fc  498903                  MOV qword ptr [R11],RAX
00e186ff  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e18703  4d894308                MOV qword ptr [R11 + 0x8],R8
00e18707  48894228                MOV qword ptr [RDX + 0x28],RAX
00e1870b  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e18713  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e1871b  4889d1                  MOV RCX,RDX
00e1871e  bf03000000              MOV EDI,0x3
00e18723  4889fe                  MOV RSI,RDI
00e18726  e87537f0ff              CALL 0x00d1bea0
00e1872b  488b8424780e0000        MOV RAX,qword ptr [RSP + 0xe78]
00e18733  488b9c24800e0000        MOV RBX,qword ptr [RSP + 0xe80]
00e1873b  31c9                    XOR ECX,ECX
00e1873d  31ff                    XOR EDI,EDI
00e1873f  4889fe                  MOV RSI,RDI
00e18742  4c8b842490020000        MOV R8,qword ptr [RSP + 0x290]
00e1874a  4c8b8c2430030000        MOV R9,qword ptr [RSP + 0x330]
00e18752  41ba88270000            MOV R10D,0x2788
00e18758  4881c4680e0000          ADD RSP,0xe68
00e1875f  5d                      POP RBP
00e18760  c3                      RET
00e18761  4889942448020000        MOV qword ptr [RSP + 0x248],RDX
00e18769  31db                    XOR EBX,EBX
00e1876b  31ff                    XOR EDI,EDI
00e1876d  4531c0                  XOR R8D,R8D
00e18770  4531c9                  XOR R9D,R9D
00e18773  eb0b                    JMP 0x00e18780
00e18775  4883c110                ADD RCX,0x10
00e18779  48ffc3                  INC RBX
00e1877c  4c89e7                  MOV RDI,R12
00e1877f  90                      NOP
00e18780  4839d3                  CMP RBX,RDX
00e18783  0f8dcd000000            JGE 0x00e18856
00e18789  4c8b5108                MOV R10,qword ptr [RCX + 0x8]
00e1878d  4c8b19                  MOV R11,qword ptr [RCX]
00e18790  4d85d2                  TEST R10,R10
00e18793  0f84b5000000            JZ 0x00e1884e
00e18799  4c8d6701                LEA R12,[RDI + 0x1]
00e1879d  0f1f00                  NOP dword ptr [RAX]
00e187a0  4d39e0                  CMP R8,R12
00e187a3  7373                    JNC 0x00e18818
00e187a5  4c89942418020000        MOV qword ptr [RSP + 0x218],R10
00e187ad  4c899c24e8020000        MOV qword ptr [RSP + 0x2e8],R11
00e187b5  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e187bd  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00e187c5  4c89c8                  MOV RAX,R9
00e187c8  4c89e3                  MOV RBX,R12
00e187cb  4c89c1                  MOV RCX,R8
00e187ce  bf01000000              MOV EDI,0x1
00e187d3  e808cf63ff              CALL 0x004556e0
00e187d8  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e187e0  488d35d91c1200          LEA RSI,[0xf3a4c0]
00e187e7  4c8b942418020000        MOV R10,qword ptr [RSP + 0x218]
00e187ef  4c8b9c24e8020000        MOV R11,qword ptr [RSP + 0x2e8]
00e187f7  4989c1                  MOV R9,RAX
00e187fa  4989dc                  MOV R12,RBX
00e187fd  4989c8                  MOV R8,RCX
00e18800  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e18808  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e18810  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00e18818  4d8d6c24ff              LEA R13,[R12 + -0x1]
00e1881d  49c1e504                SHL R13,0x4
00e18821  4f89542908              MOV qword ptr [R9 + R13*0x1 + 0x8],R10
00e18826  833db30d480100          CMP dword ptr [0x022995e0],0x0
00e1882d  7416                    JZ 0x00e18845
00e1882f  4c89df                  MOV RDI,R11
00e18832  e889b465ff              CALL 0x00473cc0
00e18837  49893b                  MOV qword ptr [R11],RDI
00e1883a  4f8b1429                MOV R10,qword ptr [R9 + R13*0x1]
00e1883e  4d895308                MOV qword ptr [R11 + 0x8],R10
00e18842  4989fb                  MOV R11,RDI
00e18845  4f891c29                MOV qword ptr [R9 + R13*0x1],R11
00e18849  e927ffffff              JMP 0x00e18775
00e1884e  4989fc                  MOV R12,RDI
00e18851  e91fffffff              JMP 0x00e18775
00e18856  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e1885a  488d1c3a                LEA RBX,[RDX + RDI*0x1]
00e1885e  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e18862  4c8b00                  MOV R8,qword ptr [RAX]
00e18865  4839d9                  CMP RCX,RBX
00e18868  7342                    JNC 0x00e188ac
00e1886a  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e18872  4889bc2438020000        MOV qword ptr [RSP + 0x238],RDI
00e1887a  4c898c24f0020000        MOV qword ptr [RSP + 0x2f0],R9
00e18882  4c89c0                  MOV RAX,R8
00e18885  e856ce63ff              CALL 0x004556e0
00e1888a  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e18892  488d35271c1200          LEA RSI,[0xf3a4c0]
00e18899  488bbc2438020000        MOV RDI,qword ptr [RSP + 0x238]
00e188a1  4c8b8c24f0020000        MOV R9,qword ptr [RSP + 0x2f0]
00e188a9  4989c0                  MOV R8,RAX
00e188ac  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e188b4  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e188bc  4c89842460030000        MOV qword ptr [RSP + 0x360],R8
00e188c4  4989d2                  MOV R10,RDX
00e188c7  4829ca                  SUB RDX,RCX
00e188ca  4c29d3                  SUB RBX,R10
00e188cd  49c1e204                SHL R10,0x4
00e188d1  48c1fa3f                SAR RDX,0x3f
00e188d5  4921d2                  AND R10,RDX
00e188d8  4b8d1410                LEA RDX,[R8 + R10*0x1]
00e188dc  4889f0                  MOV RAX,RSI
00e188df  4889fe                  MOV RSI,RDI
00e188e2  4c89cf                  MOV RDI,R9
00e188e5  4989d9                  MOV R9,RBX
00e188e8  4889d3                  MOV RBX,RDX
00e188eb  4c89c9                  MOV RCX,R9
00e188ee  e86d0360ff              CALL 0x00418c60
00e188f3  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e188fb  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e18903  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e18907  488b8c24d0020000        MOV RCX,qword ptr [RSP + 0x2d0]
00e1890f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e18913  833dc60c480100          CMP dword ptr [0x022995e0],0x0
00e1891a  750a                    JNZ 0x00e18926
00e1891c  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e18924  eb17                    JMP 0x00e1893d
00e18926  e895b365ff              CALL 0x00473cc0
00e1892b  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e18933  498903                  MOV qword ptr [R11],RAX
00e18936  488b32                  MOV RSI,qword ptr [RDX]
00e18939  49897308                MOV qword ptr [R11 + 0x8],RSI
00e1893d  488902                  MOV qword ptr [RDX],RAX
00e18940  e87b745fff              CALL 0x0040fdc0
00e18945  488d1594141100          LEA RDX,[0xf29de0]
00e1894c  4889942478050000        MOV qword ptr [RSP + 0x578],RDX
00e18954  4889842480050000        MOV qword ptr [RSP + 0x580],RAX
00e1895c  488d355d1b1200          LEA RSI,[0xf3a4c0]
00e18963  e94dfbffff              JMP 0x00e184b5
00e18968  4983c010                ADD R8,0x10
00e1896c  48ffc1                  INC RCX
00e1896f  4c89df                  MOV RDI,R11
00e18972  4839d1                  CMP RCX,RDX
00e18975  0f8d0b010000            JGE 0x00e18a86
00e1897b  4d8b08                  MOV R9,qword ptr [R8]
00e1897e  6690                    NOP
00e18980  4d85c9                  TEST R9,R9
00e18983  0f84ee000000            JZ 0x00e18a77
00e18989  41817910b8cd7807        CMP dword ptr [R9 + 0x10],0x778cdb8
00e18991  0f85d1000000            JNZ 0x00e18a68
00e18997  4c8d15221b1200          LEA R10,[0xf3a4c0]
00e1899e  6690                    NOP
00e189a0  4d39d1                  CMP R9,R10
00e189a3  0f85c6000000            JNZ 0x00e18a6f
00e189a9  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e189ad  4c8d5f01                LEA R11,[RDI + 0x1]
00e189b1  4d8b21                  MOV R12,qword ptr [R9]
00e189b4  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e189b8  4c39db                  CMP RBX,R11
00e189bb  7376                    JNC 0x00e18a33
00e189bd  4c898c24d0020000        MOV qword ptr [RSP + 0x2d0],R9
00e189c5  4c89a42478030000        MOV qword ptr [RSP + 0x378],R12
00e189cd  4c89842490030000        MOV qword ptr [RSP + 0x390],R8
00e189d5  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e189dd  4889f0                  MOV RAX,RSI
00e189e0  4889d9                  MOV RCX,RBX
00e189e3  bf01000000              MOV EDI,0x1
00e189e8  4c89d6                  MOV RSI,R10
00e189eb  4c89db                  MOV RBX,R11
00e189ee  e8edcc63ff              CALL 0x004556e0
00e189f3  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00e189fb  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e18a03  4c8b8c24d0020000        MOV R9,qword ptr [RSP + 0x2d0]
00e18a0b  4c8d15ae1a1200          LEA R10,[0xf3a4c0]
00e18a12  4c8ba42478030000        MOV R12,qword ptr [RSP + 0x378]
00e18a1a  4889c6                  MOV RSI,RAX
00e18a1d  4989db                  MOV R11,RBX
00e18a20  4889cb                  MOV RBX,RCX
00e18a23  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00e18a2b  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e18a33  4d8d6bff                LEA R13,[R11 + -0x1]
00e18a37  49c1e504                SHL R13,0x4
00e18a3b  4e894c2e08              MOV qword ptr [RSI + R13*0x1 + 0x8],R9
00e18a40  833d990b480100          CMP dword ptr [0x022995e0],0x0
00e18a47  7416                    JZ 0x00e18a5f
00e18a49  4c89df                  MOV RDI,R11
00e18a4c  e86fb265ff              CALL 0x00473cc0
00e18a51  4d8923                  MOV qword ptr [R11],R12
00e18a54  4e8b0c2e                MOV R9,qword ptr [RSI + R13*0x1]
00e18a58  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e18a5c  4989fb                  MOV R11,RDI
00e18a5f  4e89242e                MOV qword ptr [RSI + R13*0x1],R12
00e18a63  e900ffffff              JMP 0x00e18968
00e18a68  4c8d15511a1200          LEA R10,[0xf3a4c0]
00e18a6f  4989fb                  MOV R11,RDI
00e18a72  e9f1feffff              JMP 0x00e18968
00e18a77  4c8d15421a1200          LEA R10,[0xf3a4c0]
00e18a7e  4989fb                  MOV R11,RDI
00e18a81  e9e2feffff              JMP 0x00e18968
00e18a86  4889f1                  MOV RCX,RSI
00e18a89  4889fa                  MOV RDX,RDI
00e18a8c  488d352d1a1200          LEA RSI,[0xf3a4c0]
00e18a93  e9c9fcffff              JMP 0x00e18761
00e18a98  4b89441a18              MOV qword ptr [R10 + R11*0x1 + 0x18],RAX
00e18a9d  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e18aa5  4983c270                ADD R10,0x70
00e18aa9  488d4201                LEA RAX,[RDX + 0x1]
00e18aad  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e18ab5  4839d0                  CMP RAX,RDX
00e18ab8  0f8d15f5ffff            JGE 0x00e17fd3
00e18abe  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e18ac6  4c89942490030000        MOV qword ptr [RSP + 0x390],R10
00e18ace  488dbc24b0040000        LEA RDI,[RSP + 0x4b0]
00e18ad6  4c89d6                  MOV RSI,R10
00e18ad9  0f1f8000000000          NOP dword ptr [RAX]
00e18ae0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e18ae5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e18aea  e8efbb65ff              CALL 0x004746de
00e18aef  488b6d00                MOV RBP,qword ptr [RBP]
00e18af3  4c8b9c24c0040000        MOV R11,qword ptr [RSP + 0x4c0]
00e18afb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e18b00  4d85db                  TEST R11,R11
00e18b03  7473                    JZ 0x00e18b78
00e18b05  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e18b09  4c8bac24c8040000        MOV R13,qword ptr [RSP + 0x4c8]
00e18b11  4181fcb8cd7807          CMP R12D,0x778cdb8
00e18b18  743f                    JZ 0x00e18b59
00e18b1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e18b20  4181fc76de990d          CMP R12D,0xd99de76
00e18b27  7527                    JNZ 0x00e18b50
00e18b29  4c8d25b0141100          LEA R12,[0xf29fe0]
00e18b30  4d39e3                  CMP R11,R12
00e18b33  754a                    JNZ 0x00e18b7f
00e18b35  4d8b5d00                MOV R11,qword ptr [R13]
00e18b39  4d8b6d08                MOV R13,qword ptr [R13 + 0x8]
00e18b3d  4c89ac24c0020000        MOV qword ptr [RSP + 0x2c0],R13
00e18b45  31c9                    XOR ECX,ECX
00e18b47  31db                    XOR EBX,EBX
00e18b49  31f6                    XOR ESI,ESI
00e18b4b  e9d1000000              JMP 0x00e18c21
00e18b50  4c8d2589141100          LEA R12,[0xf29fe0]
00e18b57  eb26                    JMP 0x00e18b7f
00e18b59  4c8d2560191200          LEA R12,[0xf3a4c0]
00e18b60  4d39e3                  CMP R11,R12
00e18b63  750a                    JNZ 0x00e18b6f
00e18b65  4d8b5d08                MOV R11,qword ptr [R13 + 0x8]
00e18b69  4d8b6d00                MOV R13,qword ptr [R13]
00e18b6d  eb16                    JMP 0x00e18b85
00e18b6f  4c8d256a141100          LEA R12,[0xf29fe0]
00e18b76  eb07                    JMP 0x00e18b7f
00e18b78  4c8d2561141100          LEA R12,[0xf29fe0]
00e18b7f  4531db                  XOR R11D,R11D
00e18b82  4531ed                  XOR R13D,R13D
00e18b85  4c89e8                  MOV RAX,R13
00e18b88  4c89db                  MOV RBX,R11
00e18b8b  488d0dca9d2d00          LEA RCX,[0x10f295c]
00e18b92  bf06000000              MOV EDI,0x6
00e18b97  488d3572e42d00          LEA RSI,[0x10f7010]
00e18b9e  41b809000000            MOV R8D,0x9
00e18ba4  49c7c1ffffffff          MOV R9,-0x1
00e18bab  e8d0bd6fff              CALL 0x00514980
00e18bb0  e86b715fff              CALL 0x0040fd20
00e18bb5  488b8c24900e0000        MOV RCX,qword ptr [RSP + 0xe90]
00e18bbd  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00e18bc5  4839ca                  CMP RDX,RCX
00e18bc8  7341                    JNC 0x00e18c0b
00e18bca  4c8b9424880e0000        MOV R10,qword ptr [RSP + 0xe88]
00e18bd2  4c6bda70                IMUL R11,RDX,0x70
00e18bd6  4c8d25e3181200          LEA R12,[0xf3a4c0]
00e18bdd  4f89641a10              MOV qword ptr [R10 + R11*0x1 + 0x10],R12
00e18be2  833df709480100          CMP dword ptr [0x022995e0],0x0
00e18be9  0f84a9feffff            JZ 0x00e18a98
00e18bef  4c89d9                  MOV RCX,R11
00e18bf2  e8c9b065ff              CALL 0x00473cc0
00e18bf7  498903                  MOV qword ptr [R11],RAX
00e18bfa  4d8b6c0a18              MOV R13,qword ptr [R10 + RCX*0x1 + 0x18]
00e18bff  4d896b08                MOV qword ptr [R11 + 0x8],R13
00e18c03  4989cb                  MOV R11,RCX
00e18c06  e98dfeffff              JMP 0x00e18a98
00e18c0b  4889d0                  MOV RAX,RDX
00e18c0e  e84db465ff              CALL 0x00474060
00e18c13  4983c310                ADD R11,0x10
00e18c17  48ffc1                  INC RCX
00e18c1a  4c8d25bf131100          LEA R12,[0xf29fe0]
00e18c21  4c39e9                  CMP RCX,R13
00e18c24  0f8d27010000            JGE 0x00e18d51
00e18c2a  4d8b3b                  MOV R15,qword ptr [R11]
00e18c2d  4d85ff                  TEST R15,R15
00e18c30  0f840f010000            JZ 0x00e18d45
00e18c36  4c899c2440030000        MOV qword ptr [RSP + 0x340],R11
00e18c3e  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e18c46  418b7f10                MOV EDI,dword ptr [R15 + 0x10]
00e18c4a  4d8b4308                MOV R8,qword ptr [R11 + 0x8]
00e18c4e  81ffb8cd7807            CMP EDI,0x778cdb8
00e18c54  7571                    JNZ 0x00e18cc7
00e18c56  4c8d2563181200          LEA R12,[0xf3a4c0]
00e18c5d  0f1f00                  NOP dword ptr [RAX]
00e18c60  4d39e7                  CMP R15,R12
00e18c63  7556                    JNZ 0x00e18cbb
00e18c65  498b38                  MOV RDI,qword ptr [R8]
00e18c68  498b5008                MOV RDX,qword ptr [R8 + 0x8]
00e18c6c  31c0                    XOR EAX,EAX
00e18c6e  4889d9                  MOV RCX,RBX
00e18c71  4889f3                  MOV RBX,RSI
00e18c74  4889d6                  MOV RSI,RDX
00e18c77  e8040864ff              CALL 0x00459480
00e18c7c  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e18c84  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e18c8c  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e18c94  4c8b9c2440030000        MOV R11,qword ptr [RSP + 0x340]
00e18c9c  4c8d255d3b1700          LEA R12,[0xf8c800]
00e18ca3  4c8bac24c0020000        MOV R13,qword ptr [RSP + 0x2c0]
00e18cab  4889c6                  MOV RSI,RAX
00e18cae  488b842480020000        MOV RAX,qword ptr [RSP + 0x280]
00e18cb6  e958ffffff              JMP 0x00e18c13
00e18cbb  4c8d253e3b1700          LEA R12,[0xf8c800]
00e18cc2  e94cffffff              JMP 0x00e18c13
00e18cc7  81ffa495a138            CMP EDI,0x38a195a4
00e18ccd  7569                    JNZ 0x00e18d38
00e18ccf  4c8d252a3b1700          LEA R12,[0xf8c800]
00e18cd6  4d39e7                  CMP R15,R12
00e18cd9  0f8534ffffff            JNZ 0x00e18c13
00e18cdf  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00e18ce7  4889b42420030000        MOV qword ptr [RSP + 0x320],RSI
00e18cef  488dbc2450040000        LEA RDI,[RSP + 0x450]
00e18cf7  488d7fe0                LEA RDI,[RDI + -0x20]
00e18cfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e18d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e18d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e18d0a  e87cb665ff              CALL 0x0047438b
00e18d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e18d13  4c89e0                  MOV RAX,R12
00e18d16  4c89c3                  MOV RBX,R8
00e18d19  488d8c2450040000        LEA RCX,[RSP + 0x450]
00e18d21  e89ab45fff              CALL 0x004141c0
00e18d26  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00e18d2e  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e18d36  eb51                    JMP 0x00e18d89
00e18d38  4c8d25c13a1700          LEA R12,[0xf8c800]
00e18d3f  90                      NOP
00e18d40  e9cefeffff              JMP 0x00e18c13
00e18d45  4c8d25b43a1700          LEA R12,[0xf8c800]
00e18d4c  e9c2feffff              JMP 0x00e18c13
00e18d51  4989db                  MOV R11,RBX
00e18d54  4989f5                  MOV R13,RSI
00e18d57  e929feffff              JMP 0x00e18b85
00e18d5c  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00e18d64  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00e18d6c  488d842450040000        LEA RAX,[RSP + 0x450]
00e18d74  e8e7b65fff              CALL 0x00414460
00e18d79  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e18d81  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e18d89  4883bc245004000000      CMP qword ptr [RSP + 0x450],0x0
00e18d92  745e                    JZ 0x00e18df2
00e18d94  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e18d9c  4c8b02                  MOV R8,qword ptr [RDX]
00e18d9f  90                      NOP
00e18da0  4d85c0                  TEST R8,R8
00e18da3  7442                    JZ 0x00e18de7
00e18da5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e18dad  7526                    JNZ 0x00e18dd5
00e18daf  4c8d0d0a171200          LEA R9,[0xf3a4c0]
00e18db6  4d39c8                  CMP R8,R9
00e18db9  7521                    JNZ 0x00e18ddc
00e18dbb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e18dbf  488b3a                  MOV RDI,qword ptr [RDX]
00e18dc2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e18dc6  4889cb                  MOV RBX,RCX
00e18dc9  4889c1                  MOV RCX,RAX
00e18dcc  31c0                    XOR EAX,EAX
00e18dce  e8ad0664ff              CALL 0x00459480
00e18dd3  eb87                    JMP 0x00e18d5c
00e18dd5  4c8d0de4161200          LEA R9,[0xf3a4c0]
00e18ddc  4889c3                  MOV RBX,RAX
00e18ddf  4889c8                  MOV RAX,RCX
00e18de2  e975ffffff              JMP 0x00e18d5c
00e18de7  4889c3                  MOV RBX,RAX
00e18dea  4889c8                  MOV RAX,RCX
00e18ded  e96affffff              JMP 0x00e18d5c
00e18df2  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00e18dfa  4c8b942490030000        MOV R10,qword ptr [RSP + 0x390]
00e18e02  4c8b9c2440030000        MOV R11,qword ptr [RSP + 0x340]
00e18e0a  4c8d25ef391700          LEA R12,[0xf8c800]
00e18e11  4c8bac24c0020000        MOV R13,qword ptr [RSP + 0x2c0]
00e18e19  4889c3                  MOV RBX,RAX
00e18e1c  4889ce                  MOV RSI,RCX
00e18e1f  488b842480020000        MOV RAX,qword ptr [RSP + 0x280]
00e18e27  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e18e2f  e9dffdffff              JMP 0x00e18c13
00e18e34  4883c230                ADD RDX,0x30
00e18e38  48ffc1                  INC RCX
00e18e3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e18e40  4839f1                  CMP RCX,RSI
00e18e43  7d58                    JGE 0x00e18e9d
00e18e45  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00e18e48  0f118424f0030000        MOVUPS xmmword ptr [RSP + 0x3f0],XMM0
00e18e50  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00e18e54  0f11842400040000        MOVUPS xmmword ptr [RSP + 0x400],XMM0
00e18e5c  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00e18e60  0f11842410040000        MOVUPS xmmword ptr [RSP + 0x410],XMM0
00e18e68  4883bc24f803000008      CMP qword ptr [RSP + 0x3f8],0x8
00e18e71  7519                    JNZ 0x00e18e8c
00e18e73  4c8b8424f0030000        MOV R8,qword ptr [RSP + 0x3f0]
00e18e7b  49b966756e6374696f6e    MOV R9,0x6e6f6974636e7566
00e18e85  4d3908                  CMP qword ptr [R8],R9
00e18e88  75aa                    JNZ 0x00e18e34
00e18e8a  eb0c                    JMP 0x00e18e98
00e18e8c  49b966756e6374696f6e    MOV R9,0x6e6f6974636e7566
00e18e96  eb9c                    JMP 0x00e18e34
00e18e98  4839f1                  CMP RCX,RSI
00e18e9b  eb0a                    JMP 0x00e18ea7
00e18e9d  49b966756e6374696f6e    MOV R9,0x6e6f6974636e7566
00e18ea7  7c0c                    JL 0x00e18eb5
00e18ea9  483d00080000            CMP RAX,0x800
00e18eaf  0f8e0ddeffff            JLE 0x00e16cc2
00e18eb5  488d15afbb2e00          LEA RDX,[0x1104a6b]
00e18ebc  48899424780e0000        MOV qword ptr [RSP + 0xe78],RDX
00e18ec4  48c78424800e000015000000  MOV qword ptr [RSP + 0xe80],0x15
00e18ed0  e9edddffff              JMP 0x00e16cc2
00e18ed5  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e18edd  4883c110                ADD RCX,0x10
00e18ee1  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e18ee9  48ffc7                  INC RDI
00e18eec  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e18ef4  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e18efc  89c3                    MOV EBX,EAX
00e18efe  4889f8                  MOV RAX,RDI
00e18f01  4839d0                  CMP RAX,RDX
00e18f04  0f8d88000000            JGE 0x00e18f92
00e18f0a  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e18f12  889c2407020000          MOV byte ptr [RSP + 0x207],BL
00e18f19  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e18f21  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e18f25  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e18f2d  488b31                  MOV RSI,qword ptr [RCX]
00e18f30  4889b424e0020000        MOV qword ptr [RSP + 0x2e0],RSI
00e18f38  488b8424d80f0000        MOV RAX,qword ptr [RSP + 0xfd8]
00e18f40  488b9c24e00f0000        MOV RBX,qword ptr [RSP + 0xfe0]
00e18f48  e8131ef0ff              CALL 0x00d1ad60
00e18f4d  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e18f55  4839cb                  CMP RBX,RCX
00e18f58  740d                    JZ 0x00e18f67
00e18f5a  0fb6842407020000        MOVZX EAX,byte ptr [RSP + 0x207]
00e18f62  e96effffff              JMP 0x00e18ed5
00e18f67  4889c3                  MOV RBX,RAX
00e18f6a  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e18f72  e809e85eff              CALL 0x00407780
00e18f77  84c0                    TEST AL,AL
00e18f79  740a                    JZ 0x00e18f85
00e18f7b  b801000000              MOV EAX,0x1
00e18f80  e950ffffff              JMP 0x00e18ed5
00e18f85  0fb6842407020000        MOVZX EAX,byte ptr [RSP + 0x207]
00e18f8d  e943ffffff              JMP 0x00e18ed5
00e18f92  89d8                    MOV EAX,EBX
00e18f94  e97cd6ffff              JMP 0x00e16615
00e18f99  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e18fa1  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e18fa9  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e18fb1  e82a8e65ff              CALL 0x00471de0
00e18fb6  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e18fbe  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e18fc6  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e18fce  e9add3ffff              JMP 0x00e16380
