// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitive
// function_id: FUNC-0xd49800
// entry: 0xd49800  body_end(excl): 0xd4aab8
// instructions: 824

00d49800  4c8da424c8f8ffff        LEA R12,[RSP + -0x738]
00d49808  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4980c  0f861d120000            JBE 0x00d4aa2f
00d49812  55                      PUSH RBP
00d49813  4889e5                  MOV RBP,RSP
00d49816  4881ecb0070000          SUB RSP,0x7b0
00d4981d  66440fd6bc24a8070000    MOVQ qword ptr [RSP + 0x7a8],XMM15
00d49827  4c899424e0080000        MOV qword ptr [RSP + 0x8e0],R10
00d4982f  4889b424c8080000        MOV qword ptr [RSP + 0x8c8],RSI
00d49837  4c898c24d8080000        MOV qword ptr [RSP + 0x8d8],R9
00d4983f  4c898424d0080000        MOV qword ptr [RSP + 0x8d0],R8
00d49847  4889bc24c0080000        MOV qword ptr [RSP + 0x8c0],RDI
00d4984f  48898c24b8080000        MOV qword ptr [RSP + 0x8b8],RCX
00d49857  48899c24b0080000        MOV qword ptr [RSP + 0x8b0],RBX
00d4985f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d49867  440f11bc24d0070000      MOVUPS xmmword ptr [RSP + 0x7d0],XMM15
00d49870  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d49878  488d7fd0                LEA RDI,[RDI + -0x30]
00d4987c  0f1f4000                NOP dword ptr [RAX]
00d49880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d49885  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4988a  e8d3aa72ff              CALL 0x00474362
00d4988f  488b6d00                MOV RBP,qword ptr [RBP]
00d49893  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00d4989c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d498a8  4889d8                  MOV RAX,RBX
00d498ab  4889cb                  MOV RBX,RCX
00d498ae  e8ed07fdff              CALL 0x00d1a0a0
00d498b3  88842406020000          MOV byte ptr [RSP + 0x206],AL
00d498ba  488dbc24a8050000        LEA RDI,[RSP + 0x5a8]
00d498c2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d498c7  488d6c24f0              LEA RBP,[RSP + -0x10]
00d498cc  e827aa72ff              CALL 0x004742f8
00d498d1  488b6d00                MOV RBP,qword ptr [RBP]
00d498d5  e886d8fcff              CALL 0x00d17160
00d498da  488dbc24a8050000        LEA RDI,[RSP + 0x5a8]
00d498e2  4889e6                  MOV RSI,RSP
00d498e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d498ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d498ef  e88cac72ff              CALL 0x00474580
00d498f4  488b6d00                MOV RBP,qword ptr [RBP]
00d498f8  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00d49900  0fb6c9                  MOVZX ECX,CL
00d49903  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00d4990b  488db424a8050000        LEA RSI,[RSP + 0x5a8]
00d49913  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4991c  0f1f4000                NOP dword ptr [RAX]
00d49920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d49925  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4992a  e851ac72ff              CALL 0x00474580
00d4992f  488b6d00                MOV RBP,qword ptr [RBP]
00d49933  4885c9                  TEST RCX,RCX
00d49936  b914000000              MOV ECX,0x14
00d4993b  ba00000000              MOV EDX,0x0
00d49940  480f45ca                CMOVNZ RCX,RDX
00d49944  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d4994c  488d3505aa3b00          LEA RSI,[0x1104358]
00d49953  41b800000000            MOV R8D,0x0
00d49959  490f45f0                CMOVNZ RSI,R8
00d4995d  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00d49965  4885c0                  TEST RAX,RAX
00d49968  7420                    JZ 0x00d4998a
00d4996a  41ba07000000            MOV R10D,0x7
00d49970  4c8d1d42a33a00          LEA R11,[0x10f3cb9]
00d49977  bf07000000              MOV EDI,0x7
00d4997c  4c8d0d36a33a00          LEA R9,[0x10f3cb9]
00d49983  31d2                    XOR EDX,EDX
00d49985  4531c0                  XOR R8D,R8D
00d49988  eb6a                    JMP 0x00d499f4
00d4998a  488bbc2450050000        MOV RDI,qword ptr [RSP + 0x550]
00d49992  4c8b8c2448050000        MOV R9,qword ptr [RSP + 0x548]
00d4999a  4c8b942468050000        MOV R10,qword ptr [RSP + 0x568]
00d499a2  4c8b9c2460050000        MOV R11,qword ptr [RSP + 0x560]
00d499aa  4c8ba42478050000        MOV R12,qword ptr [RSP + 0x578]
00d499b2  4c8bac2470050000        MOV R13,qword ptr [RSP + 0x570]
00d499ba  4885ff                  TEST RDI,RDI
00d499bd  480f45d7                CMOVNZ RDX,RDI
00d499c1  4d0f45c1                CMOVNZ R8,R9
00d499c5  4d85d2                  TEST R10,R10
00d499c8  bf07000000              MOV EDI,0x7
00d499cd  490f45fa                CMOVNZ RDI,R10
00d499d1  4c8d0de1a23a00          LEA R9,[0x10f3cb9]
00d499d8  4d0f45cb                CMOVNZ R9,R11
00d499dc  4d85e4                  TEST R12,R12
00d499df  41ba07000000            MOV R10D,0x7
00d499e5  4d0f45d4                CMOVNZ R10,R12
00d499e9  4c8d1dc9a23a00          LEA R11,[0x10f3cb9]
00d499f0  4d0f45dd                CMOVNZ R11,R13
00d499f4  4889bc2450020000        MOV qword ptr [RSP + 0x250],RDI
00d499fc  4c898c24d8020000        MOV qword ptr [RSP + 0x2d8],R9
00d49a04  4c89942440020000        MOV qword ptr [RSP + 0x240],R10
00d49a0c  4c899c24b0020000        MOV qword ptr [RSP + 0x2b0],R11
00d49a14  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d49a1c  4c89842498020000        MOV qword ptr [RSP + 0x298],R8
00d49a24  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49a2c  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49a34  e8e7dffcff              CALL 0x00d17a20
00d49a39  4885db                  TEST RBX,RBX
00d49a3c  7512                    JNZ 0x00d49a50
00d49a3e  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d49a46  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d49a4e  eb15                    JMP 0x00d49a65
00d49a50  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49a58  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49a60  e8bbdffcff              CALL 0x00d17a20
00d49a65  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d49a6d  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d49a75  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49a7d  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49a85  e8d6e1fcff              CALL 0x00d17c60
00d49a8a  4885db                  TEST RBX,RBX
00d49a8d  7513                    JNZ 0x00d49aa2
00d49a8f  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49a97  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49a9f  90                      NOP
00d49aa0  eb15                    JMP 0x00d49ab7
00d49aa2  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49aaa  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49ab2  e8a9e1fcff              CALL 0x00d17c60
00d49ab7  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d49abf  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d49ac7  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49acf  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49ad7  e80405fdff              CALL 0x00d19fe0
00d49adc  0f1f4000                NOP dword ptr [RAX]
00d49ae0  84c0                    TEST AL,AL
00d49ae2  0f84e1000000            JZ 0x00d49bc9
00d49ae8  488b9424c8070000        MOV RDX,qword ptr [RSP + 0x7c8]
00d49af0  4883fa09                CMP RDX,0x9
00d49af4  0f85bd000000            JNZ 0x00d49bb7
00d49afa  4c8b8424c0070000        MOV R8,qword ptr [RSP + 0x7c0]
00d49b02  4d8b08                  MOV R9,qword ptr [R8]
00d49b05  49ba7470675f6170695f    MOV R10,0x5f6970615f677074
00d49b0f  4d39d1                  CMP R9,R10
00d49b12  7536                    JNZ 0x00d49b4a
00d49b14  4180780831              CMP byte ptr [R8 + 0x8],0x31
00d49b19  7407                    JZ 0x00d49b22
00d49b1b  4883fa09                CMP RDX,0x9
00d49b1f  90                      NOP
00d49b20  eb2c                    JMP 0x00d49b4e
00d49b22  31c0                    XOR EAX,EAX
00d49b24  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00d49b2c  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d49b34  488d3dabf63900          LEA RDI,[0x10e91e6]
00d49b3b  be02000000              MOV ESI,0x2
00d49b40  e83bf970ff              CALL 0x00459480
00d49b45  e98f000000              JMP 0x00d49bd9
00d49b4a  4883fa09                CMP RDX,0x9
00d49b4e  7555                    JNZ 0x00d49ba5
00d49b50  4d39d1                  CMP R9,R10
00d49b53  753e                    JNZ 0x00d49b93
00d49b55  4180780832              CMP byte ptr [R8 + 0x8],0x32
00d49b5a  7412                    JZ 0x00d49b6e
00d49b5c  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49b64  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49b6c  eb6b                    JMP 0x00d49bd9
00d49b6e  31c0                    XOR EAX,EAX
00d49b70  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00d49b78  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d49b80  488d3d61f63900          LEA RDI,[0x10e91e8]
00d49b87  be02000000              MOV ESI,0x2
00d49b8c  e8eff870ff              CALL 0x00459480
00d49b91  eb46                    JMP 0x00d49bd9
00d49b93  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49b9b  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49ba3  eb34                    JMP 0x00d49bd9
00d49ba5  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49bad  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49bb5  eb22                    JMP 0x00d49bd9
00d49bb7  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49bbf  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49bc7  eb10                    JMP 0x00d49bd9
00d49bc9  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d49bd1  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d49bd9  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d49be1  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d49be9  488d0530043200          LEA RAX,[0x106a020]
00d49bf0  e88b876cff              CALL 0x00412380
00d49bf5  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00d49bfd  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49c05  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49c0d  e8cedefcff              CALL 0x00d17ae0
00d49c12  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d49c1a  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d49c22  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49c2a  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49c32  e869dffcff              CALL 0x00d17ba0
00d49c37  4889c1                  MOV RCX,RAX
00d49c3a  4889df                  MOV RDI,RBX
00d49c3d  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d49c45  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d49c4d  e80eedffff              CALL 0x00d48960
00d49c52  48890424                MOV qword ptr [RSP],RAX
00d49c56  48895c2408              MOV qword ptr [RSP + 0x8],RBX
00d49c5b  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d49c63  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d49c6b  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d49c73  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00d49c7b  488bb424c0080000        MOV RSI,qword ptr [RSP + 0x8c0]
00d49c83  4c8b8424c8080000        MOV R8,qword ptr [RSP + 0x8c8]
00d49c8b  4c8b8c24d0080000        MOV R9,qword ptr [RSP + 0x8d0]
00d49c93  4c8b9424d8080000        MOV R10,qword ptr [RSP + 0x8d8]
00d49c9b  4c8b9c24e0080000        MOV R11,qword ptr [RSP + 0x8e0]
00d49ca3  e818eeffff              CALL 0x00d48ac0
00d49ca8  4885db                  TEST RBX,RBX
00d49cab  0f8470010000            JZ 0x00d49e21
00d49cb1  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00d49cb9  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d49cc1  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d49cc5  4889c8                  MOV RAX,RCX
00d49cc8  ffd2                    CALL RDX
00d49cca  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d49cd2  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d49cda  488d059f572000          LEA RAX,[0xf4f480]
00d49ce1  e89a866cff              CALL 0x00412380
00d49ce6  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d49cee  488d0dcb071f00          LEA RCX,[0xf3a4c0]
00d49cf5  488908                  MOV qword ptr [RAX],RCX
00d49cf8  488d1521bcda00          LEA RDX,[0x1af5920]
00d49cff  48895008                MOV qword ptr [RAX + 0x8],RDX
00d49d03  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d49d0b  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d49d13  e808606cff              CALL 0x0040fd20
00d49d18  488d0da1071f00          LEA RCX,[0xf3a4c0]
00d49d1f  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d49d27  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d49d2b  833daef8540100          CMP dword ptr [0x022995e0],0x0
00d49d32  7410                    JZ 0x00d49d44
00d49d34  e8879f72ff              CALL 0x00473cc0
00d49d39  498903                  MOV qword ptr [R11],RAX
00d49d3c  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d49d40  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49d44  48894218                MOV qword ptr [RDX + 0x18],RAX
00d49d48  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00d49d50  488b9c24c8080000        MOV RBX,qword ptr [RSP + 0x8c8]
00d49d58  e8c35f6cff              CALL 0x0040fd20
00d49d5d  488d0d5c071f00          LEA RCX,[0xf3a4c0]
00d49d64  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d49d6c  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d49d70  833d69f8540100          CMP dword ptr [0x022995e0],0x0
00d49d77  7410                    JZ 0x00d49d89
00d49d79  e8429f72ff              CALL 0x00473cc0
00d49d7e  498903                  MOV qword ptr [R11],RAX
00d49d81  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d49d85  4d894308                MOV qword ptr [R11 + 0x8],R8
00d49d89  48894228                MOV qword ptr [RDX + 0x28],RAX
00d49d8d  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49d95  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49d9d  4889d1                  MOV RCX,RDX
00d49da0  bf03000000              MOV EDI,0x3
00d49da5  4889fe                  MOV RSI,RDI
00d49da8  e8f320fdff              CALL 0x00d1bea0
00d49dad  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d49db5  488b16                  MOV RDX,qword ptr [RSI]
00d49db8  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00d49dc0  4883c608                ADD RSI,0x8
00d49dc4  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d49dcc  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d49dd1  488d6c24f0              LEA RBP,[RSP + -0x10]
00d49dd6  e8afa872ff              CALL 0x0047468a
00d49ddb  488b6d00                MOV RBP,qword ptr [RBP]
00d49ddf  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d49de7  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00d49def  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00d49df7  48899c2460030000        MOV qword ptr [RSP + 0x360],RBX
00d49dff  48c7842408020000b0270000  MOV qword ptr [RSP + 0x208],0x27b0
00d49e0b  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d49e13  b9b0270000              MOV ECX,0x27b0
00d49e18  4881c4b0070000          ADD RSP,0x7b0
00d49e1f  5d                      POP RBP
00d49e20  c3                      RET
00d49e21  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d49e29  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49e31  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49e39  e8e2d8fcff              CALL 0x00d17720
00d49e3e  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d49e46  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d49e4e  488d0d32b83a00          LEA RCX,[0x10f5687]
00d49e55  bf08000000              MOV EDI,0x8
00d49e5a  488d055f0b3000          LEA RAX,[0x104a9c0]
00d49e61  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00d49e69  e8f2df6cff              CALL 0x00417e60
00d49e6e  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d49e72  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d49e76  48ffc3                  INC RBX
00d49e79  488b10                  MOV RDX,qword ptr [RAX]
00d49e7c  0f1f4000                NOP dword ptr [RAX]
00d49e80  4839d9                  CMP RCX,RBX
00d49e83  7350                    JNC 0x00d49ed5
00d49e85  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d49e8d  4889d0                  MOV RAX,RDX
00d49e90  bf01000000              MOV EDI,0x1
00d49e95  488d3524061f00          LEA RSI,[0xf3a4c0]
00d49e9c  0f1f4000                NOP dword ptr [RAX]
00d49ea0  e83bb870ff              CALL 0x004556e0
00d49ea5  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00d49ead  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d49eb1  833d28f7540100          CMP dword ptr [0x022995e0],0x0
00d49eb8  740f                    JZ 0x00d49ec9
00d49eba  e8019e72ff              CALL 0x00473cc0
00d49ebf  498903                  MOV qword ptr [R11],RAX
00d49ec2  488b32                  MOV RSI,qword ptr [RDX]
00d49ec5  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49ec9  488902                  MOV qword ptr [RDX],RAX
00d49ecc  4889c1                  MOV RCX,RAX
00d49ecf  4889d0                  MOV RAX,RDX
00d49ed2  4889ca                  MOV RDX,RCX
00d49ed5  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49ed9  488d73ff                LEA RSI,[RBX + -0x1]
00d49edd  48c1e604                SHL RSI,0x4
00d49ee1  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00d49ee9  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d49eee  833debf6540100          CMP dword ptr [0x022995e0],0x0
00d49ef5  750b                    JNZ 0x00d49f02
00d49ef7  4c8b842488020000        MOV R8,qword ptr [RSP + 0x288]
00d49eff  90                      NOP
00d49f00  eb18                    JMP 0x00d49f1a
00d49f02  e8b99d72ff              CALL 0x00473cc0
00d49f07  4c8b842488020000        MOV R8,qword ptr [RSP + 0x288]
00d49f0f  4d8903                  MOV qword ptr [R11],R8
00d49f12  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d49f16  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d49f1a  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d49f1e  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d49f26  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d49f2e  488d0d37a43b00          LEA RCX,[0x110436c]
00d49f35  bf14000000              MOV EDI,0x14
00d49f3a  e821d8ffff              CALL 0x00d47760
00d49f3f  440f11bc2468030000      MOVUPS xmmword ptr [RSP + 0x368],XMM15
00d49f48  4889d9                  MOV RCX,RBX
00d49f4b  488bbc2490020000        MOV RDI,qword ptr [RSP + 0x290]
00d49f53  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00d49f5b  4889c3                  MOV RBX,RAX
00d49f5e  31c0                    XOR EAX,EAX
00d49f60  e81bf570ff              CALL 0x00459480
00d49f65  e8b65d6cff              CALL 0x0040fd20
00d49f6a  488d154f051f00          LEA RDX,[0xf3a4c0]
00d49f71  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00d49f79  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00d49f81  488d05d0f03900          LEA RAX,[0x10e9058]
00d49f88  bb02000000              MOV EBX,0x2
00d49f8d  488d8c2468030000        LEA RCX,[RSP + 0x368]
00d49f95  bf01000000              MOV EDI,0x1
00d49f9a  4889fe                  MOV RSI,RDI
00d49f9d  0f1f00                  NOP dword ptr [RAX]
00d49fa0  e81b627bff              CALL 0x005001c0
00d49fa5  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d49fad  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d49fb5  488d05b0a33b00          LEA RAX,[0x110436c]
00d49fbc  bb14000000              MOV EBX,0x14
00d49fc1  e85ad5ffff              CALL 0x00d47520
00d49fc6  488d1df3ed5401          LEA RBX,[0x2298dc0]
00d49fcd  4889c1                  MOV RCX,RAX
00d49fd0  488d05d967db00          LEA RAX,[0x1b007b0]
00d49fd7  e8844a7fff              CALL 0x0053ea60
00d49fdc  48898c24a8070000        MOV qword ptr [RSP + 0x7a8],RCX
00d49fe4  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d49fec  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00d49ff4  488bbc2458020000        MOV RDI,qword ptr [RSP + 0x258]
00d49ffc  488d35f4fe3900          LEA RSI,[0x10e9ef7]
00d4a003  41b804000000            MOV R8D,0x4
00d4a009  e832e2fbff              CALL 0x00d08240
00d4a00e  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00d4a016  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00d4a01e  6690                    NOP
00d4a020  e8db4184ff              CALL 0x0058e200
00d4a025  e8f65c6cff              CALL 0x0040fd20
00d4a02a  488d1d8f041f00          LEA RBX,[0xf3a4c0]
00d4a031  4889c1                  MOV RCX,RAX
00d4a034  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d4a03c  0f1f4000                NOP dword ptr [RAX]
00d4a040  e83be5fbff              CALL 0x00d08580
00d4a045  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d4a04d  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d4a051  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4a055  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00d4a05d  90                      NOP
00d4a05e  90                      NOP
00d4a05f  bb0c000000              MOV EBX,0xc
00d4a064  488d0532fb3a00          LEA RAX,[0x10f9b9d]
00d4a06b  e890729fff              CALL 0x00741300
00d4a070  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4a078  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a080  488d0579372000          LEA RAX,[0xf4d800]
00d4a087  e8f4826cff              CALL 0x00412380
00d4a08c  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d4a094  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d4a09c  488d1522b03c00          LEA RDX,[0x11150c5]
00d4a0a3  488910                  MOV qword ptr [RAX],RDX
00d4a0a6  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00d4a0ae  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4a0b6  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4a0be  488d059be82e00          LEA RAX,[0x1038960]
00d4a0c5  e896dd6cff              CALL 0x00417e60
00d4a0ca  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4a0d2  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4a0da  833dfff4540100          CMP dword ptr [0x022995e0],0x0
00d4a0e1  750a                    JNZ 0x00d4a0ed
00d4a0e3  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d4a0eb  eb17                    JMP 0x00d4a104
00d4a0ed  e8ce9b72ff              CALL 0x00473cc0
00d4a0f2  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d4a0fa  498913                  MOV qword ptr [R11],RDX
00d4a0fd  4c8b00                  MOV R8,qword ptr [RAX]
00d4a100  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4a104  488910                  MOV qword ptr [RAX],RDX
00d4a107  31c0                    XOR EAX,EAX
00d4a109  488d1dcc9b3a00          LEA RBX,[0x10f3cdc]
00d4a110  b907000000              MOV ECX,0x7
00d4a115  488bbc2498020000        MOV RDI,qword ptr [RSP + 0x298]
00d4a11d  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00d4a125  e856f370ff              CALL 0x00459480
00d4a12a  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d4a132  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d4a13a  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d4a142  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d4a146  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d4a14a  4c898424c0020000        MOV qword ptr [RSP + 0x2c0],R8
00d4a152  90                      NOP
00d4a153  488d058a0a3b00          LEA RAX,[0x10fabe4]
00d4a15a  bb0d000000              MOV EBX,0xd
00d4a15f  90                      NOP
00d4a160  e89b719fff              CALL 0x00741300
00d4a165  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4a16d  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a175  488d0584362000          LEA RAX,[0xf4d800]
00d4a17c  0f1f4000                NOP dword ptr [RAX]
00d4a180  e8fb816cff              CALL 0x00412380
00d4a185  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00d4a18d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4a191  833d48f4540100          CMP dword ptr [0x022995e0],0x0
00d4a198  750a                    JNZ 0x00d4a1a4
00d4a19a  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d4a1a2  eb10                    JMP 0x00d4a1b4
00d4a1a4  e8f79a72ff              CALL 0x00473ca0
00d4a1a9  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d4a1b1  498913                  MOV qword ptr [R11],RDX
00d4a1b4  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d4a1bc  488910                  MOV qword ptr [RAX],RDX
00d4a1bf  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d4a1c7  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4a1cf  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4a1d7  488d0582e72e00          LEA RAX,[0x1038960]
00d4a1de  6690                    NOP
00d4a1e0  e87bdc6cff              CALL 0x00417e60
00d4a1e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4a1ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4a1f5  833de4f3540100          CMP dword ptr [0x022995e0],0x0
00d4a1fc  750a                    JNZ 0x00d4a208
00d4a1fe  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d4a206  eb17                    JMP 0x00d4a21f
00d4a208  e8b39a72ff              CALL 0x00473cc0
00d4a20d  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d4a215  49890b                  MOV qword ptr [R11],RCX
00d4a218  488b10                  MOV RDX,qword ptr [RAX]
00d4a21b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4a21f  488908                  MOV qword ptr [RAX],RCX
00d4a222  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d4a22a  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d4a232  e8a909fdff              CALL 0x00d1abe0
00d4a237  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d4a23f  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d4a247  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00d4a24f  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d4a253  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4a257  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00d4a25f  90                      NOP
00d4a260  488d05a21b3b00          LEA RAX,[0x10fbe09]
00d4a267  bb0e000000              MOV EBX,0xe
00d4a26c  e88f709fff              CALL 0x00741300
00d4a271  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4a279  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a281  488d0578352000          LEA RAX,[0xf4d800]
00d4a288  e8f3806cff              CALL 0x00412380
00d4a28d  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d4a295  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4a299  833d40f3540100          CMP dword ptr [0x022995e0],0x0
00d4a2a0  750a                    JNZ 0x00d4a2ac
00d4a2a2  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d4a2aa  eb10                    JMP 0x00d4a2bc
00d4a2ac  e8ef9972ff              CALL 0x00473ca0
00d4a2b1  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d4a2b9  498913                  MOV qword ptr [R11],RDX
00d4a2bc  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d4a2c4  488910                  MOV qword ptr [RAX],RDX
00d4a2c7  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00d4a2cf  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4a2d7  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4a2df  488d057ae62e00          LEA RAX,[0x1038960]
00d4a2e6  e875db6cff              CALL 0x00417e60
00d4a2eb  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4a2f3  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4a2fb  833ddef2540100          CMP dword ptr [0x022995e0],0x0
00d4a302  750a                    JNZ 0x00d4a30e
00d4a304  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d4a30c  eb17                    JMP 0x00d4a325
00d4a30e  e8ad9972ff              CALL 0x00473cc0
00d4a313  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d4a31b  49890b                  MOV qword ptr [R11],RCX
00d4a31e  488b10                  MOV RDX,qword ptr [RAX]
00d4a321  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4a325  488908                  MOV qword ptr [RAX],RCX
00d4a328  488b0da1834f01          MOV RCX,qword ptr [0x022426d0]
00d4a32f  488b15a2834f01          MOV RDX,qword ptr [0x022426d8]
00d4a336  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d4a33e  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d4a342  833d97f2540100          CMP dword ptr [0x022995e0],0x0
00d4a349  7410                    JZ 0x00d4a35b
00d4a34b  e8709972ff              CALL 0x00473cc0
00d4a350  498913                  MOV qword ptr [R11],RDX
00d4a353  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d4a357  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4a35b  48895360                MOV qword ptr [RBX + 0x60],RDX
00d4a35f  48c784244803000000000000  MOV qword ptr [RSP + 0x348],0x0
00d4a36b  488d056efc2800          LEA RAX,[0xfd9fe0]
00d4a372  e809806cff              CALL 0x00412380
00d4a377  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d4a37f  488d0d3ab4fdff          LEA RCX,[0xd257c0]
00d4a386  488908                  MOV qword ptr [RAX],RCX
00d4a389  488d05708d2a00          LEA RAX,[0xff3100]
00d4a390  e8eb7f6cff              CALL 0x00412380
00d4a395  48c7400814000000        MOV qword ptr [RAX + 0x8],0x14
00d4a39d  488d0db49f3b00          LEA RCX,[0x1104358]
00d4a3a4  488908                  MOV qword ptr [RAX],RCX
00d4a3a7  48c7401810000000        MOV qword ptr [RAX + 0x18],0x10
00d4a3af  488d0d82493b00          LEA RCX,[0x10fed38]
00d4a3b6  48894810                MOV qword ptr [RAX + 0x10],RCX
00d4a3ba  833d1ff2540100          CMP dword ptr [0x022995e0],0x0
00d4a3c1  750a                    JNZ 0x00d4a3cd
00d4a3c3  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d4a3cb  eb18                    JMP 0x00d4a3e5
00d4a3cd  e8ee9872ff              CALL 0x00473cc0
00d4a3d2  498903                  MOV qword ptr [R11],RAX
00d4a3d5  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d4a3dd  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d4a3e1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4a3e5  48894208                MOV qword ptr [RDX + 0x8],RAX
00d4a3e9  4889942448030000        MOV qword ptr [RSP + 0x348],RDX
00d4a3f1  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d4a3f9  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d4a400  4c8d4301                LEA R8,[RBX + 0x1]
00d4a404  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4a40b  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d4a412  4c39c1                  CMP RCX,R8
00d4a415  7327                    JNC 0x00d4a43e
00d4a417  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a41f  4c89c3                  MOV RBX,R8
00d4a422  bf01000000              MOV EDI,0x1
00d4a427  488d35f2a32300          LEA RSI,[0xf84820]
00d4a42e  e8adb270ff              CALL 0x004556e0
00d4a433  4989d8                  MOV R8,RBX
00d4a436  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4a43e  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00d4a446  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00d4a44e  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d4a456  4929d8                  SUB R8,RBX
00d4a459  4989d9                  MOV R9,RBX
00d4a45c  4829cb                  SUB RBX,RCX
00d4a45f  49c1e103                SHL R9,0x3
00d4a463  48c1fb3f                SAR RBX,0x3f
00d4a467  4921d9                  AND R9,RBX
00d4a46a  4a8d1c08                LEA RBX,[RAX + R9*0x1]
00d4a46e  488dbc2448030000        LEA RDI,[RSP + 0x348]
00d4a476  be01000000              MOV ESI,0x1
00d4a47b  488d059ea32300          LEA RAX,[0xf84820]
00d4a482  4c89c1                  MOV RCX,R8
00d4a485  e8d6e76cff              CALL 0x00418c60
00d4a48a  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00d4a492  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d4a49a  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d4a4a1  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d4a4a9  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d4a4b0  833d29f1540100          CMP dword ptr [0x022995e0],0x0
00d4a4b7  750a                    JNZ 0x00d4a4c3
00d4a4b9  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d4a4c1  eb1b                    JMP 0x00d4a4de
00d4a4c3  e8f89772ff              CALL 0x00473cc0
00d4a4c8  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d4a4d0  49890b                  MOV qword ptr [R11],RCX
00d4a4d3  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4a4da  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4a4de  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d4a4e5  e87600fcff              CALL 0x00d0a560
00d4a4ea  4885ff                  TEST RDI,RDI
00d4a4ed  0f84a3010000            JZ 0x00d4a696
00d4a4f3  4889b424d0020000        MOV qword ptr [RSP + 0x2d0],RSI
00d4a4fb  4889bc2448020000        MOV qword ptr [RSP + 0x248],RDI
00d4a503  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4a507  4889f0                  MOV RAX,RSI
00d4a50a  ffd1                    CALL RCX
00d4a50c  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4a514  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a51c  488d055d4f2000          LEA RAX,[0xf4f480]
00d4a523  e8587e6cff              CALL 0x00412380
00d4a528  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d4a530  488d0d89ff1e00          LEA RCX,[0xf3a4c0]
00d4a537  488908                  MOV qword ptr [RAX],RCX
00d4a53a  488d15efb3da00          LEA RDX,[0x1af5930]
00d4a541  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4a545  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4a54d  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4a555  e8c6576cff              CALL 0x0040fd20
00d4a55a  488d0d5fff1e00          LEA RCX,[0xf3a4c0]
00d4a561  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d4a569  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4a56d  833d6cf0540100          CMP dword ptr [0x022995e0],0x0
00d4a574  7410                    JZ 0x00d4a586
00d4a576  e8459772ff              CALL 0x00473cc0
00d4a57b  498903                  MOV qword ptr [R11],RAX
00d4a57e  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4a582  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4a586  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4a58a  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00d4a592  488b9c24c8080000        MOV RBX,qword ptr [RSP + 0x8c8]
00d4a59a  e881576cff              CALL 0x0040fd20
00d4a59f  488d0d1aff1e00          LEA RCX,[0xf3a4c0]
00d4a5a6  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d4a5ae  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4a5b2  833d27f0540100          CMP dword ptr [0x022995e0],0x0
00d4a5b9  7415                    JZ 0x00d4a5d0
00d4a5bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4a5c0  e8fb9672ff              CALL 0x00473cc0
00d4a5c5  498903                  MOV qword ptr [R11],RAX
00d4a5c8  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4a5cc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4a5d0  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4a5d4  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d4a5dc  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d4a5e4  4889d1                  MOV RCX,RDX
00d4a5e7  bf03000000              MOV EDI,0x3
00d4a5ec  4889fe                  MOV RSI,RDI
00d4a5ef  e8ac18fdff              CALL 0x00d1bea0
00d4a5f4  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d4a5fc  488b16                  MOV RDX,qword ptr [RSI]
00d4a5ff  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00d4a607  4883c608                ADD RSI,0x8
00d4a60b  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d4a613  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4a61c  0f1f4000                NOP dword ptr [RAX]
00d4a620  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4a625  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4a62a  e85ba072ff              CALL 0x0047468a
00d4a62f  488b6d00                MOV RBP,qword ptr [RBP]
00d4a633  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d4a63b  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00d4a643  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d4a64b  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00d4a653  48c7842408020000b0270000  MOV qword ptr [RSP + 0x208],0x27b0
00d4a65f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4a667  488b9424a8070000        MOV RDX,qword ptr [RSP + 0x7a8]
00d4a66f  4c8b02                  MOV R8,qword ptr [RDX]
00d4a672  41ffd0                  CALL R8
00d4a675  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4a67d  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4a685  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00d4a68d  4881c4b0070000          ADD RSP,0x7b0
00d4a694  5d                      POP RBP
00d4a695  c3                      RET
00d4a696  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00d4a69e  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d4a6a6  488d3d732c1d00          LEA RDI,[0xf1d320]
00d4a6ad  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d4a6b5  e8460d7dff              CALL 0x0051b400
00d4a6ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d4a6c0  4885c0                  TEST RAX,RAX
00d4a6c3  0f84ed010000            JZ 0x00d4a8b6
00d4a6c9  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d4a6d1  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00d4a6d9  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d4a6dd  4889d8                  MOV RAX,RBX
00d4a6e0  ffd1                    CALL RCX
00d4a6e2  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4a6ea  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4a6f2  488d05474e2000          LEA RAX,[0xf4f540]
00d4a6f9  e8827c6cff              CALL 0x00412380
00d4a6fe  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d4a706  488d0db3fd1e00          LEA RCX,[0xf3a4c0]
00d4a70d  488908                  MOV qword ptr [RAX],RCX
00d4a710  488d15f9b1da00          LEA RDX,[0x1af5910]
00d4a717  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4a71b  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4a723  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4a72b  e8f0556cff              CALL 0x0040fd20
00d4a730  488d0d89fd1e00          LEA RCX,[0xf3a4c0]
00d4a737  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d4a73f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4a743  833d96ee540100          CMP dword ptr [0x022995e0],0x0
00d4a74a  7410                    JZ 0x00d4a75c
00d4a74c  e86f9572ff              CALL 0x00473cc0
00d4a751  498903                  MOV qword ptr [R11],RAX
00d4a754  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4a758  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4a75c  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4a760  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00d4a768  488b9c24c8080000        MOV RBX,qword ptr [RSP + 0x8c8]
00d4a770  e8ab556cff              CALL 0x0040fd20
00d4a775  488d0d44fd1e00          LEA RCX,[0xf3a4c0]
00d4a77c  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d4a784  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4a788  833d51ee540100          CMP dword ptr [0x022995e0],0x0
00d4a78f  7410                    JZ 0x00d4a7a1
00d4a791  e82a9572ff              CALL 0x00473cc0
00d4a796  498903                  MOV qword ptr [R11],RAX
00d4a799  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d4a79d  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4a7a1  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4a7a5  31c0                    XOR EAX,EAX
00d4a7a7  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00d4a7af  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d4a7b7  e844f070ff              CALL 0x00459800
00d4a7bc  0f1f4000                NOP dword ptr [RAX]
00d4a7c0  e85b556cff              CALL 0x0040fd20
00d4a7c5  488d15f4fc1e00          LEA RDX,[0xf3a4c0]
00d4a7cc  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d4a7d4  48895130                MOV qword ptr [RCX + 0x30],RDX
00d4a7d8  833d01ee540100          CMP dword ptr [0x022995e0],0x0
00d4a7df  90                      NOP
00d4a7e0  7410                    JZ 0x00d4a7f2
00d4a7e2  e8d99472ff              CALL 0x00473cc0
00d4a7e7  498903                  MOV qword ptr [R11],RAX
00d4a7ea  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d4a7ee  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4a7f2  48894138                MOV qword ptr [RCX + 0x38],RAX
00d4a7f6  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d4a7fe  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d4a806  bf04000000              MOV EDI,0x4
00d4a80b  4889fe                  MOV RSI,RDI
00d4a80e  e88d16fdff              CALL 0x00d1bea0
00d4a813  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d4a81b  488b16                  MOV RDX,qword ptr [RSI]
00d4a81e  48899424d0070000        MOV qword ptr [RSP + 0x7d0],RDX
00d4a826  4883c608                ADD RSI,0x8
00d4a82a  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d4a832  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4a83b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4a840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4a845  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4a84a  e83b9e72ff              CALL 0x0047468a
00d4a84f  488b6d00                MOV RBP,qword ptr [RBP]
00d4a853  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d4a85b  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00d4a863  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d4a86b  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00d4a873  48c7842408020000b1270000  MOV qword ptr [RSP + 0x208],0x27b1
00d4a87f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4a887  488b9424a8070000        MOV RDX,qword ptr [RSP + 0x7a8]
00d4a88f  4c8b02                  MOV R8,qword ptr [RDX]
00d4a892  41ffd0                  CALL R8
00d4a895  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4a89d  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4a8a5  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00d4a8ad  4881c4b0070000          ADD RSP,0x7b0
00d4a8b4  5d                      POP RBP
00d4a8b5  c3                      RET
00d4a8b6  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00d4a8be  488b9c24b8080000        MOV RBX,qword ptr [RSP + 0x8b8]
00d4a8c6  e89510fdff              CALL 0x00d1b960
00d4a8cb  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d4a8d3  440f11bc2478030000      MOVUPS xmmword ptr [RSP + 0x378],XMM15
00d4a8dc  440f11bc2488030000      MOVUPS xmmword ptr [RSP + 0x388],XMM15
00d4a8e5  440f11bc2498030000      MOVUPS xmmword ptr [RSP + 0x398],XMM15
00d4a8ee  488d0dcbfb1e00          LEA RCX,[0xf3a4c0]
00d4a8f5  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00d4a8fd  488d153cb0da00          LEA RDX,[0x1af5940]
00d4a904  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00d4a90c  488b9c24c8080000        MOV RBX,qword ptr [RSP + 0x8c8]
00d4a914  488b8424c0080000        MOV RAX,qword ptr [RSP + 0x8c0]
00d4a91c  0f1f4000                NOP dword ptr [RAX]
00d4a920  e8fb536cff              CALL 0x0040fd20
00d4a925  488d0d94fb1e00          LEA RCX,[0xf3a4c0]
00d4a92c  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00d4a934  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00d4a93c  31c0                    XOR EAX,EAX
00d4a93e  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00d4a946  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d4a94e  e8adee70ff              CALL 0x00459800
00d4a953  e8c8536cff              CALL 0x0040fd20
00d4a958  488d0d61fb1e00          LEA RCX,[0xf3a4c0]
00d4a95f  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00d4a967  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d4a96f  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d4a977  488d9c2478030000        LEA RBX,[RSP + 0x378]
00d4a97f  b903000000              MOV ECX,0x3
00d4a984  4889cf                  MOV RDI,RCX
00d4a987  e8b49fd8ff              CALL 0x00ad4940
00d4a98c  488bb42450030000        MOV RSI,qword ptr [RSP + 0x350]
00d4a994  488b0e                  MOV RCX,qword ptr [RSI]
00d4a997  48898c24d0070000        MOV qword ptr [RSP + 0x7d0],RCX
00d4a99f  4883c608                ADD RSI,0x8
00d4a9a3  488dbc24d8070000        LEA RDI,[RSP + 0x7d8]
00d4a9ab  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4a9b0  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4a9b5  e8d09c72ff              CALL 0x0047468a
00d4a9ba  488b6d00                MOV RBP,qword ptr [RBP]
00d4a9be  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00d4a9c7  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d4a9d3  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4a9db  488b9424a8070000        MOV RDX,qword ptr [RSP + 0x7a8]
00d4a9e3  488b0a                  MOV RCX,qword ptr [RDX]
00d4a9e6  ffd1                    CALL RCX
00d4a9e8  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4a9f0  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d4a9f8  488b9c2460030000        MOV RBX,qword ptr [RSP + 0x360]
00d4aa00  4881c4b0070000          ADD RSP,0x7b0
00d4aa07  5d                      POP RBP
00d4aa08  c3                      RET
00d4aa2f  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4aa37  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00d4aa3f  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00d4aa47  4889bc2408010000        MOV qword ptr [RSP + 0x108],RDI
00d4aa4f  4889b42410010000        MOV qword ptr [RSP + 0x110],RSI
00d4aa57  4c89842418010000        MOV qword ptr [RSP + 0x118],R8
00d4aa5f  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00d4aa67  4c89942428010000        MOV qword ptr [RSP + 0x128],R10
00d4aa6f  e86c7372ff              CALL 0x00471de0
00d4aa74  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d4aa7c  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4aa84  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00d4aa8c  488bbc2408010000        MOV RDI,qword ptr [RSP + 0x108]
00d4aa94  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00d4aa9c  4c8b842418010000        MOV R8,qword ptr [RSP + 0x118]
00d4aaa4  4c8b8c2420010000        MOV R9,qword ptr [RSP + 0x120]
00d4aaac  4c8b942428010000        MOV R10,qword ptr [RSP + 0x128]
00d4aab4  e947edffff              JMP 0x00d49800
