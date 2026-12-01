// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitiveImage
// function_id: FUNC-0xd4aac0
// entry: 0xd4aac0  body_end(excl): 0xd4bd78
// instructions: 824

00d4aac0  4c8da424c0f8ffff        LEA R12,[RSP + -0x740]
00d4aac8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4aacc  0f861d120000            JBE 0x00d4bcef
00d4aad2  55                      PUSH RBP
00d4aad3  4889e5                  MOV RBP,RSP
00d4aad6  4881ecb8070000          SUB RSP,0x7b8
00d4aadd  66440fd6bc24b0070000    MOVQ qword ptr [RSP + 0x7b0],XMM15
00d4aae7  4c899424d8080000        MOV qword ptr [RSP + 0x8d8],R10
00d4aaef  4c898c24d0080000        MOV qword ptr [RSP + 0x8d0],R9
00d4aaf7  4889b424c0080000        MOV qword ptr [RSP + 0x8c0],RSI
00d4aaff  4c89842448030000        MOV qword ptr [RSP + 0x348],R8
00d4ab07  4889bc24b8080000        MOV qword ptr [RSP + 0x8b8],RDI
00d4ab0f  48898c24b0080000        MOV qword ptr [RSP + 0x8b0],RCX
00d4ab17  48899c24a8080000        MOV qword ptr [RSP + 0x8a8],RBX
00d4ab1f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4ab27  440f11bc24c8070000      MOVUPS xmmword ptr [RSP + 0x7c8],XMM15
00d4ab30  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00d4ab38  488d7fd0                LEA RDI,[RDI + -0x30]
00d4ab3c  0f1f4000                NOP dword ptr [RAX]
00d4ab40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4ab45  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4ab4a  e8139872ff              CALL 0x00474362
00d4ab4f  488b6d00                MOV RBP,qword ptr [RBP]
00d4ab53  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00d4ab5c  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d4ab68  4889d8                  MOV RAX,RBX
00d4ab6b  4889cb                  MOV RBX,RCX
00d4ab6e  e82df5fcff              CALL 0x00d1a0a0
00d4ab73  88842406020000          MOV byte ptr [RSP + 0x206],AL
00d4ab7a  488dbc24b0050000        LEA RDI,[RSP + 0x5b0]
00d4ab82  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4ab87  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4ab8c  e8679772ff              CALL 0x004742f8
00d4ab91  488b6d00                MOV RBP,qword ptr [RBP]
00d4ab95  e8c6c5fcff              CALL 0x00d17160
00d4ab9a  488dbc24b0050000        LEA RDI,[RSP + 0x5b0]
00d4aba2  4889e6                  MOV RSI,RSP
00d4aba5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4abaa  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4abaf  e8cc9972ff              CALL 0x00474580
00d4abb4  488b6d00                MOV RBP,qword ptr [RBP]
00d4abb8  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00d4abc0  0fb6c9                  MOVZX ECX,CL
00d4abc3  488dbc24b0030000        LEA RDI,[RSP + 0x3b0]
00d4abcb  488db424b0050000        LEA RSI,[RSP + 0x5b0]
00d4abd3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4abdc  0f1f4000                NOP dword ptr [RAX]
00d4abe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4abe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4abea  e8919972ff              CALL 0x00474580
00d4abef  488b6d00                MOV RBP,qword ptr [RBP]
00d4abf3  4885c9                  TEST RCX,RCX
00d4abf6  b915000000              MOV ECX,0x15
00d4abfb  ba00000000              MOV EDX,0x0
00d4ac00  480f45ca                CMOVNZ RCX,RDX
00d4ac04  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00d4ac0c  488d3502a93b00          LEA RSI,[0x1105515]
00d4ac13  41b800000000            MOV R8D,0x0
00d4ac19  490f45f0                CMOVNZ RSI,R8
00d4ac1d  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00d4ac25  4885c0                  TEST RAX,RAX
00d4ac28  7420                    JZ 0x00d4ac4a
00d4ac2a  41ba07000000            MOV R10D,0x7
00d4ac30  4c8d1d82903a00          LEA R11,[0x10f3cb9]
00d4ac37  bf07000000              MOV EDI,0x7
00d4ac3c  4c8d0d76903a00          LEA R9,[0x10f3cb9]
00d4ac43  31d2                    XOR EDX,EDX
00d4ac45  4531c0                  XOR R8D,R8D
00d4ac48  eb6a                    JMP 0x00d4acb4
00d4ac4a  488bbc2458050000        MOV RDI,qword ptr [RSP + 0x558]
00d4ac52  4c8b8c2450050000        MOV R9,qword ptr [RSP + 0x550]
00d4ac5a  4c8b942470050000        MOV R10,qword ptr [RSP + 0x570]
00d4ac62  4c8b9c2468050000        MOV R11,qword ptr [RSP + 0x568]
00d4ac6a  4c8ba42480050000        MOV R12,qword ptr [RSP + 0x580]
00d4ac72  4c8bac2478050000        MOV R13,qword ptr [RSP + 0x578]
00d4ac7a  4885ff                  TEST RDI,RDI
00d4ac7d  480f45d7                CMOVNZ RDX,RDI
00d4ac81  4d0f45c1                CMOVNZ R8,R9
00d4ac85  4d85d2                  TEST R10,R10
00d4ac88  bf07000000              MOV EDI,0x7
00d4ac8d  490f45fa                CMOVNZ RDI,R10
00d4ac91  4c8d0d21903a00          LEA R9,[0x10f3cb9]
00d4ac98  4d0f45cb                CMOVNZ R9,R11
00d4ac9c  4d85e4                  TEST R12,R12
00d4ac9f  41ba07000000            MOV R10D,0x7
00d4aca5  4d0f45d4                CMOVNZ R10,R12
00d4aca9  4c8d1d09903a00          LEA R11,[0x10f3cb9]
00d4acb0  4d0f45dd                CMOVNZ R11,R13
00d4acb4  4889bc2450020000        MOV qword ptr [RSP + 0x250],RDI
00d4acbc  4c898c24d8020000        MOV qword ptr [RSP + 0x2d8],R9
00d4acc4  4c89942440020000        MOV qword ptr [RSP + 0x240],R10
00d4accc  4c899c24b0020000        MOV qword ptr [RSP + 0x2b0],R11
00d4acd4  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00d4acdc  4c89842498020000        MOV qword ptr [RSP + 0x298],R8
00d4ace4  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4acec  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4acf4  e827cdfcff              CALL 0x00d17a20
00d4acf9  4885db                  TEST RBX,RBX
00d4acfc  7512                    JNZ 0x00d4ad10
00d4acfe  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d4ad06  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4ad0e  eb15                    JMP 0x00d4ad25
00d4ad10  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4ad18  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4ad20  e8fbccfcff              CALL 0x00d17a20
00d4ad25  48898424d8020000        MOV qword ptr [RSP + 0x2d8],RAX
00d4ad2d  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00d4ad35  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4ad3d  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4ad45  e816cffcff              CALL 0x00d17c60
00d4ad4a  4885db                  TEST RBX,RBX
00d4ad4d  7513                    JNZ 0x00d4ad62
00d4ad4f  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ad57  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ad5f  90                      NOP
00d4ad60  eb15                    JMP 0x00d4ad77
00d4ad62  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4ad6a  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4ad72  e8e9cefcff              CALL 0x00d17c60
00d4ad77  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d4ad7f  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d4ad87  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4ad8f  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4ad97  e844f2fcff              CALL 0x00d19fe0
00d4ad9c  0f1f4000                NOP dword ptr [RAX]
00d4ada0  84c0                    TEST AL,AL
00d4ada2  0f84e1000000            JZ 0x00d4ae89
00d4ada8  488b9424d8080000        MOV RDX,qword ptr [RSP + 0x8d8]
00d4adb0  4883fa09                CMP RDX,0x9
00d4adb4  0f85bd000000            JNZ 0x00d4ae77
00d4adba  4c8b8424d0080000        MOV R8,qword ptr [RSP + 0x8d0]
00d4adc2  4d8b08                  MOV R9,qword ptr [R8]
00d4adc5  49ba7470675f6170695f    MOV R10,0x5f6970615f677074
00d4adcf  4d39d1                  CMP R9,R10
00d4add2  7536                    JNZ 0x00d4ae0a
00d4add4  4180780831              CMP byte ptr [R8 + 0x8],0x31
00d4add9  7407                    JZ 0x00d4ade2
00d4addb  4883fa09                CMP RDX,0x9
00d4addf  90                      NOP
00d4ade0  eb2c                    JMP 0x00d4ae0e
00d4ade2  31c0                    XOR EAX,EAX
00d4ade4  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00d4adec  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d4adf4  488d3debe33900          LEA RDI,[0x10e91e6]
00d4adfb  be02000000              MOV ESI,0x2
00d4ae00  e87be670ff              CALL 0x00459480
00d4ae05  e98f000000              JMP 0x00d4ae99
00d4ae0a  4883fa09                CMP RDX,0x9
00d4ae0e  7555                    JNZ 0x00d4ae65
00d4ae10  4d39d1                  CMP R9,R10
00d4ae13  753e                    JNZ 0x00d4ae53
00d4ae15  4180780832              CMP byte ptr [R8 + 0x8],0x32
00d4ae1a  7412                    JZ 0x00d4ae2e
00d4ae1c  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ae24  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ae2c  eb6b                    JMP 0x00d4ae99
00d4ae2e  31c0                    XOR EAX,EAX
00d4ae30  488b9c24b0020000        MOV RBX,qword ptr [RSP + 0x2b0]
00d4ae38  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00d4ae40  488d3da1e33900          LEA RDI,[0x10e91e8]
00d4ae47  be02000000              MOV ESI,0x2
00d4ae4c  e82fe670ff              CALL 0x00459480
00d4ae51  eb46                    JMP 0x00d4ae99
00d4ae53  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ae5b  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ae63  eb34                    JMP 0x00d4ae99
00d4ae65  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ae6d  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ae75  eb22                    JMP 0x00d4ae99
00d4ae77  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ae7f  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ae87  eb10                    JMP 0x00d4ae99
00d4ae89  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d4ae91  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00d4ae99  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d4aea1  48898424b0020000        MOV qword ptr [RSP + 0x2b0],RAX
00d4aea9  488d0570f13100          LEA RAX,[0x106a020]
00d4aeb0  e8cb746cff              CALL 0x00412380
00d4aeb5  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d4aebd  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4aec5  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4aecd  e80eccfcff              CALL 0x00d17ae0
00d4aed2  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4aeda  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4aee2  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4aeea  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4aef2  e8a9ccfcff              CALL 0x00d17ba0
00d4aef7  4889c1                  MOV RCX,RAX
00d4aefa  4889df                  MOV RDI,RBX
00d4aefd  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4af05  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4af0d  e84edaffff              CALL 0x00d48960
00d4af12  488b8c24b0020000        MOV RCX,qword ptr [RSP + 0x2b0]
00d4af1a  488bbc2440020000        MOV RDI,qword ptr [RSP + 0x240]
00d4af22  488bb424b8080000        MOV RSI,qword ptr [RSP + 0x8b8]
00d4af2a  4c8b8424c0080000        MOV R8,qword ptr [RSP + 0x8c0]
00d4af32  4c8b8c2448030000        MOV R9,qword ptr [RSP + 0x348]
00d4af3a  4989c2                  MOV R10,RAX
00d4af3d  4989db                  MOV R11,RBX
00d4af40  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00d4af48  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d4af50  e80be2ffff              CALL 0x00d49160
00d4af55  4885db                  TEST RBX,RBX
00d4af58  0f8477010000            JZ 0x00d4b0d5
00d4af5e  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d4af66  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00d4af6e  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d4af72  4889c8                  MOV RAX,RCX
00d4af75  ffd2                    CALL RDX
00d4af77  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4af7f  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4af87  488d05f2442000          LEA RAX,[0xf4f480]
00d4af8e  e8ed736cff              CALL 0x00412380
00d4af93  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d4af9b  488d0d1ef51e00          LEA RCX,[0xf3a4c0]
00d4afa2  488908                  MOV qword ptr [RAX],RCX
00d4afa5  488d15a4a9da00          LEA RDX,[0x1af5950]
00d4afac  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4afb0  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4afb8  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4afc0  e85b4d6cff              CALL 0x0040fd20
00d4afc5  488d0df4f41e00          LEA RCX,[0xf3a4c0]
00d4afcc  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d4afd4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4afd8  833d01e6540100          CMP dword ptr [0x022995e0],0x0
00d4afdf  90                      NOP
00d4afe0  7410                    JZ 0x00d4aff2
00d4afe2  e8d98c72ff              CALL 0x00473cc0
00d4afe7  498903                  MOV qword ptr [R11],RAX
00d4afea  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4afee  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4aff2  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4aff6  488b8424b8080000        MOV RAX,qword ptr [RSP + 0x8b8]
00d4affe  488b9c24c0080000        MOV RBX,qword ptr [RSP + 0x8c0]
00d4b006  e8154d6cff              CALL 0x0040fd20
00d4b00b  488d0daef41e00          LEA RCX,[0xf3a4c0]
00d4b012  488b942438030000        MOV RDX,qword ptr [RSP + 0x338]
00d4b01a  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4b01e  833dbbe5540100          CMP dword ptr [0x022995e0],0x0
00d4b025  7410                    JZ 0x00d4b037
00d4b027  e8948c72ff              CALL 0x00473cc0
00d4b02c  498903                  MOV qword ptr [R11],RAX
00d4b02f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4b033  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4b037  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4b03b  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4b043  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4b04b  4889d1                  MOV RCX,RDX
00d4b04e  bf03000000              MOV EDI,0x3
00d4b053  4889fe                  MOV RSI,RDI
00d4b056  e8450efdff              CALL 0x00d1bea0
00d4b05b  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d4b063  488b16                  MOV RDX,qword ptr [RSI]
00d4b066  48899424c8070000        MOV qword ptr [RSP + 0x7c8],RDX
00d4b06e  4883c608                ADD RSI,0x8
00d4b072  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00d4b07a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d4b080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4b085  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4b08a  e8fb9572ff              CALL 0x0047468a
00d4b08f  488b6d00                MOV RBP,qword ptr [RBP]
00d4b093  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d4b09b  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00d4b0a3  488b9c24d0020000        MOV RBX,qword ptr [RSP + 0x2d0]
00d4b0ab  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00d4b0b3  48c7842408020000b0270000  MOV qword ptr [RSP + 0x208],0x27b0
00d4b0bf  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d4b0c7  b9b0270000              MOV ECX,0x27b0
00d4b0cc  4881c4b8070000          ADD RSP,0x7b8
00d4b0d3  5d                      POP RBP
00d4b0d4  c3                      RET
00d4b0d5  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d4b0dd  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4b0e5  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4b0ed  e82ec6fcff              CALL 0x00d17720
00d4b0f2  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00d4b0fa  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00d4b102  488d0d7ea53a00          LEA RCX,[0x10f5687]
00d4b109  bf08000000              MOV EDI,0x8
00d4b10e  488d05abf82f00          LEA RAX,[0x104a9c0]
00d4b115  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00d4b11d  0f1f00                  NOP dword ptr [RAX]
00d4b120  e83bcd6cff              CALL 0x00417e60
00d4b125  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4b129  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4b12d  48ffc3                  INC RBX
00d4b130  488b10                  MOV RDX,qword ptr [RAX]
00d4b133  4839d9                  CMP RCX,RBX
00d4b136  734c                    JNC 0x00d4b184
00d4b138  4889842430030000        MOV qword ptr [RSP + 0x330],RAX
00d4b140  4889d0                  MOV RAX,RDX
00d4b143  bf01000000              MOV EDI,0x1
00d4b148  488d3571f31e00          LEA RSI,[0xf3a4c0]
00d4b14f  e88ca570ff              CALL 0x004556e0
00d4b154  488b942430030000        MOV RDX,qword ptr [RSP + 0x330]
00d4b15c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4b160  833d79e4540100          CMP dword ptr [0x022995e0],0x0
00d4b167  740f                    JZ 0x00d4b178
00d4b169  e8528b72ff              CALL 0x00473cc0
00d4b16e  498903                  MOV qword ptr [R11],RAX
00d4b171  488b32                  MOV RSI,qword ptr [RDX]
00d4b174  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4b178  488902                  MOV qword ptr [RDX],RAX
00d4b17b  4889c1                  MOV RCX,RAX
00d4b17e  4889d0                  MOV RAX,RDX
00d4b181  4889ca                  MOV RDX,RCX
00d4b184  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4b188  488d73ff                LEA RSI,[RBX + -0x1]
00d4b18c  48c1e604                SHL RSI,0x4
00d4b190  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00d4b198  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d4b19d  833d3ce4540100          CMP dword ptr [0x022995e0],0x0
00d4b1a4  750a                    JNZ 0x00d4b1b0
00d4b1a6  4c8b842488020000        MOV R8,qword ptr [RSP + 0x288]
00d4b1ae  eb18                    JMP 0x00d4b1c8
00d4b1b0  e80b8b72ff              CALL 0x00473cc0
00d4b1b5  4c8b842488020000        MOV R8,qword ptr [RSP + 0x288]
00d4b1bd  4d8903                  MOV qword ptr [R11],R8
00d4b1c0  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d4b1c4  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d4b1c8  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d4b1cc  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4b1d4  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4b1dc  488d0d89913b00          LEA RCX,[0x110436c]
00d4b1e3  bf14000000              MOV EDI,0x14
00d4b1e8  e873c5ffff              CALL 0x00d47760
00d4b1ed  440f11bc2470030000      MOVUPS xmmword ptr [RSP + 0x370],XMM15
00d4b1f6  4889d9                  MOV RCX,RBX
00d4b1f9  488bbc2490020000        MOV RDI,qword ptr [RSP + 0x290]
00d4b201  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00d4b209  4889c3                  MOV RBX,RAX
00d4b20c  31c0                    XOR EAX,EAX
00d4b20e  e86de270ff              CALL 0x00459480
00d4b213  e8084b6cff              CALL 0x0040fd20
00d4b218  488d15a1f21e00          LEA RDX,[0xf3a4c0]
00d4b21f  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00d4b227  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d4b22f  488d0522de3900          LEA RAX,[0x10e9058]
00d4b236  bb02000000              MOV EBX,0x2
00d4b23b  488d8c2470030000        LEA RCX,[RSP + 0x370]
00d4b243  bf01000000              MOV EDI,0x1
00d4b248  4889fe                  MOV RSI,RDI
00d4b24b  e8704f7bff              CALL 0x005001c0
00d4b250  90                      NOP
00d4b251  488d0d27433a00          LEA RCX,[0x10ef57f]
00d4b258  bf05000000              MOV EDI,0x5
00d4b25d  488d355a7b3a00          LEA RSI,[0x10f2dbe]
00d4b264  41b806000000            MOV R8D,0x6
00d4b26a  49c7c1ffffffff          MOV R9,-0x1
00d4b271  e80a977cff              CALL 0x00514980
00d4b276  48898424e0020000        MOV qword ptr [RSP + 0x2e0],RAX
00d4b27e  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d4b286  488d05df903b00          LEA RAX,[0x110436c]
00d4b28d  bb14000000              MOV EBX,0x14
00d4b292  e889c2ffff              CALL 0x00d47520
00d4b297  488d1d22db5401          LEA RBX,[0x2298dc0]
00d4b29e  4889c1                  MOV RCX,RAX
00d4b2a1  488d050855db00          LEA RAX,[0x1b007b0]
00d4b2a8  e8b3377fff              CALL 0x0053ea60
00d4b2ad  48898c24b0070000        MOV qword ptr [RSP + 0x7b0],RCX
00d4b2b5  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d4b2bd  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00d4b2c5  488bbc2458020000        MOV RDI,qword ptr [RSP + 0x258]
00d4b2cd  488d3523ec3900          LEA RSI,[0x10e9ef7]
00d4b2d4  41b804000000            MOV R8D,0x4
00d4b2da  e861cffbff              CALL 0x00d08240
00d4b2df  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00d4b2e7  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00d4b2ef  e80c2f84ff              CALL 0x0058e200
00d4b2f4  e8274a6cff              CALL 0x0040fd20
00d4b2f9  488d1dc0f11e00          LEA RBX,[0xf3a4c0]
00d4b300  4889c1                  MOV RCX,RAX
00d4b303  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d4b30b  e870d2fbff              CALL 0x00d08580
00d4b310  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00d4b318  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d4b31c  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4b320  48899424c8020000        MOV qword ptr [RSP + 0x2c8],RDX
00d4b328  90                      NOP
00d4b329  90                      NOP
00d4b32a  bb0c000000              MOV EBX,0xc
00d4b32f  488d0567e83a00          LEA RAX,[0x10f9b9d]
00d4b336  e8c55f9fff              CALL 0x00741300
00d4b33b  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4b343  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b34b  488d05ae242000          LEA RAX,[0xf4d800]
00d4b352  e829706cff              CALL 0x00412380
00d4b357  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d4b35f  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d4b367  488d15579d3c00          LEA RDX,[0x11150c5]
00d4b36e  488910                  MOV qword ptr [RAX],RDX
00d4b371  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00d4b379  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4b381  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4b389  488d05d0d52e00          LEA RAX,[0x1038960]
00d4b390  e8cbca6cff              CALL 0x00417e60
00d4b395  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4b39d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4b3a5  833d34e2540100          CMP dword ptr [0x022995e0],0x0
00d4b3ac  750a                    JNZ 0x00d4b3b8
00d4b3ae  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d4b3b6  eb17                    JMP 0x00d4b3cf
00d4b3b8  e8038972ff              CALL 0x00473cc0
00d4b3bd  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d4b3c5  498913                  MOV qword ptr [R11],RDX
00d4b3c8  4c8b00                  MOV R8,qword ptr [RAX]
00d4b3cb  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4b3cf  488910                  MOV qword ptr [RAX],RDX
00d4b3d2  31c0                    XOR EAX,EAX
00d4b3d4  488d1d01893a00          LEA RBX,[0x10f3cdc]
00d4b3db  b907000000              MOV ECX,0x7
00d4b3e0  488bbc2498020000        MOV RDI,qword ptr [RSP + 0x298]
00d4b3e8  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00d4b3f0  e88be070ff              CALL 0x00459480
00d4b3f5  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d4b3fd  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00d4b405  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d4b40d  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00d4b411  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00d4b415  4c898424c0020000        MOV qword ptr [RSP + 0x2c0],R8
00d4b41d  90                      NOP
00d4b41e  488d05bff73a00          LEA RAX,[0x10fabe4]
00d4b425  bb0d000000              MOV EBX,0xd
00d4b42a  e8d15e9fff              CALL 0x00741300
00d4b42f  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4b437  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b43f  488d05ba232000          LEA RAX,[0xf4d800]
00d4b446  e8356f6cff              CALL 0x00412380
00d4b44b  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00d4b453  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4b457  833d82e1540100          CMP dword ptr [0x022995e0],0x0
00d4b45e  6690                    NOP
00d4b460  750a                    JNZ 0x00d4b46c
00d4b462  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d4b46a  eb10                    JMP 0x00d4b47c
00d4b46c  e82f8872ff              CALL 0x00473ca0
00d4b471  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d4b479  498913                  MOV qword ptr [R11],RDX
00d4b47c  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d4b484  488910                  MOV qword ptr [RAX],RDX
00d4b487  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d4b48f  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4b497  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4b49f  488d05bad42e00          LEA RAX,[0x1038960]
00d4b4a6  e8b5c96cff              CALL 0x00417e60
00d4b4ab  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4b4b3  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4b4bb  833d1ee1540100          CMP dword ptr [0x022995e0],0x0
00d4b4c2  750a                    JNZ 0x00d4b4ce
00d4b4c4  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d4b4cc  eb17                    JMP 0x00d4b4e5
00d4b4ce  e8ed8772ff              CALL 0x00473cc0
00d4b4d3  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00d4b4db  49890b                  MOV qword ptr [R11],RCX
00d4b4de  488b10                  MOV RDX,qword ptr [RAX]
00d4b4e1  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4b4e5  488908                  MOV qword ptr [RAX],RCX
00d4b4e8  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4b4f0  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4b4f8  e8e3f6fcff              CALL 0x00d1abe0
00d4b4fd  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d4b505  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d4b50d  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00d4b515  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d4b519  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d4b51d  48899424b8020000        MOV qword ptr [RSP + 0x2b8],RDX
00d4b525  90                      NOP
00d4b526  488d05dc083b00          LEA RAX,[0x10fbe09]
00d4b52d  bb0e000000              MOV EBX,0xe
00d4b532  e8c95d9fff              CALL 0x00741300
00d4b537  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4b53f  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b547  488d05b2222000          LEA RAX,[0xf4d800]
00d4b54e  e82d6e6cff              CALL 0x00412380
00d4b553  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d4b55b  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4b55f  833d7ae0540100          CMP dword ptr [0x022995e0],0x0
00d4b566  750a                    JNZ 0x00d4b572
00d4b568  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d4b570  eb10                    JMP 0x00d4b582
00d4b572  e8298772ff              CALL 0x00473ca0
00d4b577  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d4b57f  498913                  MOV qword ptr [R11],RDX
00d4b582  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d4b58a  488910                  MOV qword ptr [RAX],RDX
00d4b58d  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00d4b595  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d4b59d  488bbc2468020000        MOV RDI,qword ptr [RSP + 0x268]
00d4b5a5  488d05b4d32e00          LEA RAX,[0x1038960]
00d4b5ac  e8afc86cff              CALL 0x00417e60
00d4b5b1  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4b5b9  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4b5c1  833d18e0540100          CMP dword ptr [0x022995e0],0x0
00d4b5c8  750a                    JNZ 0x00d4b5d4
00d4b5ca  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d4b5d2  eb17                    JMP 0x00d4b5eb
00d4b5d4  e8e78672ff              CALL 0x00473cc0
00d4b5d9  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00d4b5e1  49890b                  MOV qword ptr [R11],RCX
00d4b5e4  488b10                  MOV RDX,qword ptr [RAX]
00d4b5e7  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4b5eb  488908                  MOV qword ptr [RAX],RCX
00d4b5ee  488b0ddb704f01          MOV RCX,qword ptr [0x022426d0]
00d4b5f5  488b15dc704f01          MOV RDX,qword ptr [0x022426d8]
00d4b5fc  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00d4b604  48894b58                MOV qword ptr [RBX + 0x58],RCX
00d4b608  833dd1df540100          CMP dword ptr [0x022995e0],0x0
00d4b60f  7410                    JZ 0x00d4b621
00d4b611  e8aa8672ff              CALL 0x00473cc0
00d4b616  498913                  MOV qword ptr [R11],RDX
00d4b619  488b4b60                MOV RCX,qword ptr [RBX + 0x60]
00d4b61d  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4b621  48895360                MOV qword ptr [RBX + 0x60],RDX
00d4b625  48c784245003000000000000  MOV qword ptr [RSP + 0x350],0x0
00d4b631  488d05a8e92800          LEA RAX,[0xfd9fe0]
00d4b638  e8436d6cff              CALL 0x00412380
00d4b63d  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d4b645  488d0d74a1fdff          LEA RCX,[0xd257c0]
00d4b64c  488908                  MOV qword ptr [RAX],RCX
00d4b64f  488d05aa7a2a00          LEA RAX,[0xff3100]
00d4b656  e8256d6cff              CALL 0x00412380
00d4b65b  48c7400814000000        MOV qword ptr [RAX + 0x8],0x14
00d4b663  488d0dee8c3b00          LEA RCX,[0x1104358]
00d4b66a  488908                  MOV qword ptr [RAX],RCX
00d4b66d  48c7401810000000        MOV qword ptr [RAX + 0x18],0x10
00d4b675  488d0dbc363b00          LEA RCX,[0x10fed38]
00d4b67c  48894810                MOV qword ptr [RAX + 0x10],RCX
00d4b680  833d59df540100          CMP dword ptr [0x022995e0],0x0
00d4b687  750a                    JNZ 0x00d4b693
00d4b689  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d4b691  eb18                    JMP 0x00d4b6ab
00d4b693  e8288672ff              CALL 0x00473cc0
00d4b698  498903                  MOV qword ptr [R11],RAX
00d4b69b  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d4b6a3  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d4b6a7  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4b6ab  48894208                MOV qword ptr [RDX + 0x8],RAX
00d4b6af  4889942450030000        MOV qword ptr [RSP + 0x350],RDX
00d4b6b7  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d4b6bf  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d4b6c6  4c8d4301                LEA R8,[RBX + 0x1]
00d4b6ca  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4b6d1  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d4b6d8  4c39c1                  CMP RCX,R8
00d4b6db  7327                    JNC 0x00d4b704
00d4b6dd  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b6e5  4c89c3                  MOV RBX,R8
00d4b6e8  bf01000000              MOV EDI,0x1
00d4b6ed  488d352c912300          LEA RSI,[0xf84820]
00d4b6f4  e8e79f70ff              CALL 0x004556e0
00d4b6f9  4989d8                  MOV R8,RBX
00d4b6fc  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4b704  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00d4b70c  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00d4b714  4889842400030000        MOV qword ptr [RSP + 0x300],RAX
00d4b71c  4929d8                  SUB R8,RBX
00d4b71f  4989d9                  MOV R9,RBX
00d4b722  4829cb                  SUB RBX,RCX
00d4b725  49c1e103                SHL R9,0x3
00d4b729  48c1fb3f                SAR RBX,0x3f
00d4b72d  4921d9                  AND R9,RBX
00d4b730  4a8d1c08                LEA RBX,[RAX + R9*0x1]
00d4b734  488dbc2450030000        LEA RDI,[RSP + 0x350]
00d4b73c  be01000000              MOV ESI,0x1
00d4b741  488d05d8902300          LEA RAX,[0xf84820]
00d4b748  4c89c1                  MOV RCX,R8
00d4b74b  e810d56cff              CALL 0x00418c60
00d4b750  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00d4b758  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00d4b760  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d4b767  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d4b76f  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d4b776  833d63de540100          CMP dword ptr [0x022995e0],0x0
00d4b77d  750a                    JNZ 0x00d4b789
00d4b77f  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d4b787  eb1b                    JMP 0x00d4b7a4
00d4b789  e8328572ff              CALL 0x00473cc0
00d4b78e  488b8c2400030000        MOV RCX,qword ptr [RSP + 0x300]
00d4b796  49890b                  MOV qword ptr [R11],RCX
00d4b799  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4b7a0  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4b7a4  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d4b7ab  e8b0edfbff              CALL 0x00d0a560
00d4b7b0  4885ff                  TEST RDI,RDI
00d4b7b3  0f849d010000            JZ 0x00d4b956
00d4b7b9  4889b424d0020000        MOV qword ptr [RSP + 0x2d0],RSI
00d4b7c1  4889bc2448020000        MOV qword ptr [RSP + 0x248],RDI
00d4b7c9  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4b7cd  4889f0                  MOV RAX,RSI
00d4b7d0  ffd1                    CALL RCX
00d4b7d2  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4b7da  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b7e2  488d05973c2000          LEA RAX,[0xf4f480]
00d4b7e9  e8926b6cff              CALL 0x00412380
00d4b7ee  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d4b7f6  488d0dc3ec1e00          LEA RCX,[0xf3a4c0]
00d4b7fd  488908                  MOV qword ptr [RAX],RCX
00d4b800  488d1529a1da00          LEA RDX,[0x1af5930]
00d4b807  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4b80b  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4b813  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4b81b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4b820  e8fb446cff              CALL 0x0040fd20
00d4b825  488d0d94ec1e00          LEA RCX,[0xf3a4c0]
00d4b82c  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d4b834  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4b838  833da1dd540100          CMP dword ptr [0x022995e0],0x0
00d4b83f  90                      NOP
00d4b840  7410                    JZ 0x00d4b852
00d4b842  e8798472ff              CALL 0x00473cc0
00d4b847  498903                  MOV qword ptr [R11],RAX
00d4b84a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4b84e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4b852  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4b856  488b8424b8080000        MOV RAX,qword ptr [RSP + 0x8b8]
00d4b85e  488b9c24c0080000        MOV RBX,qword ptr [RSP + 0x8c0]
00d4b866  e8b5446cff              CALL 0x0040fd20
00d4b86b  488d0d4eec1e00          LEA RCX,[0xf3a4c0]
00d4b872  488b9424f8020000        MOV RDX,qword ptr [RSP + 0x2f8]
00d4b87a  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4b87e  833d5bdd540100          CMP dword ptr [0x022995e0],0x0
00d4b885  7410                    JZ 0x00d4b897
00d4b887  e8348472ff              CALL 0x00473cc0
00d4b88c  498903                  MOV qword ptr [R11],RAX
00d4b88f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4b893  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4b897  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4b89b  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4b8a3  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4b8ab  4889d1                  MOV RCX,RDX
00d4b8ae  bf03000000              MOV EDI,0x3
00d4b8b3  4889fe                  MOV RSI,RDI
00d4b8b6  e8e505fdff              CALL 0x00d1bea0
00d4b8bb  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d4b8c3  488b16                  MOV RDX,qword ptr [RSI]
00d4b8c6  48899424c8070000        MOV qword ptr [RSP + 0x7c8],RDX
00d4b8ce  4883c608                ADD RSI,0x8
00d4b8d2  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00d4b8da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d4b8e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4b8e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4b8ea  e89b8d72ff              CALL 0x0047468a
00d4b8ef  488b6d00                MOV RBP,qword ptr [RBP]
00d4b8f3  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d4b8fb  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00d4b903  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d4b90b  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00d4b913  48c7842408020000b0270000  MOV qword ptr [RSP + 0x208],0x27b0
00d4b91f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4b927  488b9424b0070000        MOV RDX,qword ptr [RSP + 0x7b0]
00d4b92f  4c8b02                  MOV R8,qword ptr [RDX]
00d4b932  41ffd0                  CALL R8
00d4b935  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4b93d  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d4b945  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00d4b94d  4881c4b8070000          ADD RSP,0x7b8
00d4b954  5d                      POP RBP
00d4b955  c3                      RET
00d4b956  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00d4b95e  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d4b966  488d3db3191d00          LEA RDI,[0xf1d320]
00d4b96d  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d4b975  e886fa7cff              CALL 0x0051b400
00d4b97a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d4b980  4885c0                  TEST RAX,RAX
00d4b983  0f84ed010000            JZ 0x00d4bb76
00d4b989  48899c24d0020000        MOV qword ptr [RSP + 0x2d0],RBX
00d4b991  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00d4b999  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d4b99d  4889d8                  MOV RAX,RBX
00d4b9a0  ffd1                    CALL RCX
00d4b9a2  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d4b9aa  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d4b9b2  488d05873b2000          LEA RAX,[0xf4f540]
00d4b9b9  e8c2696cff              CALL 0x00412380
00d4b9be  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d4b9c6  488d0df3ea1e00          LEA RCX,[0xf3a4c0]
00d4b9cd  488908                  MOV qword ptr [RAX],RCX
00d4b9d0  488d15399fda00          LEA RDX,[0x1af5910]
00d4b9d7  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4b9db  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00d4b9e3  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d4b9eb  e830436cff              CALL 0x0040fd20
00d4b9f0  488d0dc9ea1e00          LEA RCX,[0xf3a4c0]
00d4b9f7  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d4b9ff  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4ba03  833dd6db540100          CMP dword ptr [0x022995e0],0x0
00d4ba0a  7410                    JZ 0x00d4ba1c
00d4ba0c  e8af8272ff              CALL 0x00473cc0
00d4ba11  498903                  MOV qword ptr [R11],RAX
00d4ba14  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4ba18  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4ba1c  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4ba20  488b8424b8080000        MOV RAX,qword ptr [RSP + 0x8b8]
00d4ba28  488b9c24c0080000        MOV RBX,qword ptr [RSP + 0x8c0]
00d4ba30  e8eb426cff              CALL 0x0040fd20
00d4ba35  488d0d84ea1e00          LEA RCX,[0xf3a4c0]
00d4ba3c  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00d4ba44  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4ba48  833d91db540100          CMP dword ptr [0x022995e0],0x0
00d4ba4f  7410                    JZ 0x00d4ba61
00d4ba51  e86a8272ff              CALL 0x00473cc0
00d4ba56  498903                  MOV qword ptr [R11],RAX
00d4ba59  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d4ba5d  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4ba61  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4ba65  31c0                    XOR EAX,EAX
00d4ba67  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00d4ba6f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d4ba77  e884dd70ff              CALL 0x00459800
00d4ba7c  0f1f4000                NOP dword ptr [RAX]
00d4ba80  e89b426cff              CALL 0x0040fd20
00d4ba85  488d1534ea1e00          LEA RDX,[0xf3a4c0]
00d4ba8c  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00d4ba94  48895130                MOV qword ptr [RCX + 0x30],RDX
00d4ba98  833d41db540100          CMP dword ptr [0x022995e0],0x0
00d4ba9f  90                      NOP
00d4baa0  7410                    JZ 0x00d4bab2
00d4baa2  e8198272ff              CALL 0x00473cc0
00d4baa7  498903                  MOV qword ptr [R11],RAX
00d4baaa  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d4baae  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4bab2  48894138                MOV qword ptr [RCX + 0x38],RAX
00d4bab6  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4babe  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4bac6  bf04000000              MOV EDI,0x4
00d4bacb  4889fe                  MOV RSI,RDI
00d4bace  e8cd03fdff              CALL 0x00d1bea0
00d4bad3  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d4badb  488b16                  MOV RDX,qword ptr [RSI]
00d4bade  48899424c8070000        MOV qword ptr [RSP + 0x7c8],RDX
00d4bae6  4883c608                ADD RSI,0x8
00d4baea  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00d4baf2  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4bafb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4bb00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4bb05  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4bb0a  e87b8b72ff              CALL 0x0047468a
00d4bb0f  488b6d00                MOV RBP,qword ptr [RBP]
00d4bb13  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d4bb1b  4889942460030000        MOV qword ptr [RSP + 0x360],RDX
00d4bb23  488b9424d0020000        MOV RDX,qword ptr [RSP + 0x2d0]
00d4bb2b  4889942468030000        MOV qword ptr [RSP + 0x368],RDX
00d4bb33  48c7842408020000b1270000  MOV qword ptr [RSP + 0x208],0x27b1
00d4bb3f  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4bb47  488b9424b0070000        MOV RDX,qword ptr [RSP + 0x7b0]
00d4bb4f  4c8b02                  MOV R8,qword ptr [RDX]
00d4bb52  41ffd0                  CALL R8
00d4bb55  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4bb5d  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d4bb65  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00d4bb6d  4881c4b8070000          ADD RSP,0x7b8
00d4bb74  5d                      POP RBP
00d4bb75  c3                      RET
00d4bb76  488b8424a8080000        MOV RAX,qword ptr [RSP + 0x8a8]
00d4bb7e  488b9c24b0080000        MOV RBX,qword ptr [RSP + 0x8b0]
00d4bb86  e8d5fdfcff              CALL 0x00d1b960
00d4bb8b  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d4bb93  440f11bc2480030000      MOVUPS xmmword ptr [RSP + 0x380],XMM15
00d4bb9c  440f11bc2490030000      MOVUPS xmmword ptr [RSP + 0x390],XMM15
00d4bba5  440f11bc24a0030000      MOVUPS xmmword ptr [RSP + 0x3a0],XMM15
00d4bbae  488d0d0be91e00          LEA RCX,[0xf3a4c0]
00d4bbb5  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00d4bbbd  488d157c9dda00          LEA RDX,[0x1af5940]
00d4bbc4  4889942488030000        MOV qword ptr [RSP + 0x388],RDX
00d4bbcc  488b9c24c0080000        MOV RBX,qword ptr [RSP + 0x8c0]
00d4bbd4  488b8424b8080000        MOV RAX,qword ptr [RSP + 0x8b8]
00d4bbdc  0f1f4000                NOP dword ptr [RAX]
00d4bbe0  e83b416cff              CALL 0x0040fd20
00d4bbe5  488d0dd4e81e00          LEA RCX,[0xf3a4c0]
00d4bbec  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00d4bbf4  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00d4bbfc  31c0                    XOR EAX,EAX
00d4bbfe  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00d4bc06  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00d4bc0e  e8eddb70ff              CALL 0x00459800
00d4bc13  e808416cff              CALL 0x0040fd20
00d4bc18  488d0da1e81e00          LEA RCX,[0xf3a4c0]
00d4bc1f  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d4bc27  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00d4bc2f  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d4bc37  488d9c2480030000        LEA RBX,[RSP + 0x380]
00d4bc3f  b903000000              MOV ECX,0x3
00d4bc44  4889cf                  MOV RDI,RCX
00d4bc47  e8f48cd8ff              CALL 0x00ad4940
00d4bc4c  488bb42458030000        MOV RSI,qword ptr [RSP + 0x358]
00d4bc54  488b0e                  MOV RCX,qword ptr [RSI]
00d4bc57  48898c24c8070000        MOV qword ptr [RSP + 0x7c8],RCX
00d4bc5f  4883c608                ADD RSI,0x8
00d4bc63  488dbc24d0070000        LEA RDI,[RSP + 0x7d0]
00d4bc6b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4bc70  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4bc75  e8108a72ff              CALL 0x0047468a
00d4bc7a  488b6d00                MOV RBP,qword ptr [RBP]
00d4bc7e  440f11bc2460030000      MOVUPS xmmword ptr [RSP + 0x360],XMM15
00d4bc87  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d4bc93  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d4bc9b  488b9424b0070000        MOV RDX,qword ptr [RSP + 0x7b0]
00d4bca3  488b0a                  MOV RCX,qword ptr [RDX]
00d4bca6  ffd1                    CALL RCX
00d4bca8  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d4bcb0  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d4bcb8  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00d4bcc0  4881c4b8070000          ADD RSP,0x7b8
00d4bcc7  5d                      POP RBP
00d4bcc8  c3                      RET
00d4bcef  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4bcf7  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d4bcff  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00d4bd07  4889bc24f8000000        MOV qword ptr [RSP + 0xf8],RDI
00d4bd0f  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d4bd17  4c89842408010000        MOV qword ptr [RSP + 0x108],R8
00d4bd1f  4c898c2410010000        MOV qword ptr [RSP + 0x110],R9
00d4bd27  4c89942418010000        MOV qword ptr [RSP + 0x118],R10
00d4bd2f  e8ac6072ff              CALL 0x00471de0
00d4bd34  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d4bd3c  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d4bd44  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d4bd4c  488bbc24f8000000        MOV RDI,qword ptr [RSP + 0xf8]
00d4bd54  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00d4bd5c  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00d4bd64  4c8b8c2410010000        MOV R9,qword ptr [RSP + 0x110]
00d4bd6c  4c8b942418010000        MOV R10,qword ptr [RSP + 0x118]
00d4bd74  e947edffff              JMP 0x00d4aac0
