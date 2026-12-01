// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getAuthHeader
// function_id: FUNC-0xd4e880
// entry: 0xd4e880  body_end(excl): 0xd4f024
// instructions: 364

00d4e880  4c8da42418feffff        LEA R12,[RSP + -0x1e8]
00d4e888  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4e88c  0f8653070000            JBE 0x00d4efe5
00d4e892  55                      PUSH RBP
00d4e893  4889e5                  MOV RBP,RSP
00d4e896  4881ec60020000          SUB RSP,0x260
00d4e89d  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d4e8a5  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00d4e8ad  4889bc2488020000        MOV qword ptr [RSP + 0x288],RDI
00d4e8b5  4889b42490020000        MOV qword ptr [RSP + 0x290],RSI
00d4e8bd  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d4e8c5  e8369a78ff              CALL 0x004d8300
00d4e8ca  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d4e8d2  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00d4e8da  48898c2458010000        MOV qword ptr [RSP + 0x158],RCX
00d4e8e2  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d4e8ea  90                      NOP
00d4e8eb  480fbae03f              BT RAX,0x3f
00d4e8f0  7315                    JNC 0x00d4e907
00d4e8f2  48d1e0                  SHL RAX,0x1
00d4e8f5  48c1e81f                SHR RAX,0x1f
00d4e8f9  48b9807fb1d70d000000    MOV RCX,0xdd7b17f80
00d4e903  488d1c08                LEA RBX,[RAX + RCX*0x1]
00d4e907  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d4e910  48b900096e88f1ffffff    MOV RCX,-0xe7791f700
00d4e91a  488d0419                LEA RAX,[RCX + RBX*0x1]
00d4e91e  6690                    NOP
00d4e920  e87b136cff              CALL 0x0040fca0
00d4e925  488d0dd4bd1e00          LEA RCX,[0xf3a700]
00d4e92c  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d4e934  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d4e93c  488d05c1a73900          LEA RAX,[0x10e9104]
00d4e943  bb02000000              MOV EBX,0x2
00d4e948  488d8c2420010000        LEA RCX,[RSP + 0x120]
00d4e950  bf01000000              MOV EDI,0x1
00d4e955  4889fe                  MOV RSI,RDI
00d4e958  e863187bff              CALL 0x005001c0
00d4e95d  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d4e965  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d4e96a  e8919978ff              CALL 0x004d8300
00d4e96f  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d4e977  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00d4e97f  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00d4e987  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d4e98f  480fbae13f              BT RCX,0x3f
00d4e994  731a                    JNC 0x00d4e9b0
00d4e996  4889ca                  MOV RDX,RCX
00d4e999  48d1e1                  SHL RCX,0x1
00d4e99c  48c1e91f                SHR RCX,0x1f
00d4e9a0  48be807fb1d70d000000    MOV RSI,0xdd7b17f80
00d4e9aa  488d1c31                LEA RBX,[RCX + RSI*0x1]
00d4e9ae  eb03                    JMP 0x00d4e9b3
00d4e9b0  4889ca                  MOV RDX,RCX
00d4e9b3  4869cb00ca9a3b          IMUL RCX,RBX,0x3b9aca00
00d4e9ba  81e2ffffff3f            AND EDX,0x3fffffff
00d4e9c0  4863d2                  MOVSXD RDX,EDX
00d4e9c3  4801d1                  ADD RCX,RDX
00d4e9c6  48ba00001a3deb03b2a1    MOV RDX,-0x5e4dfc14c2e60000
00d4e9d0  488d040a                LEA RAX,[RDX + RCX*0x1]
00d4e9d4  e8c73092ff              CALL 0x00671aa0
00d4e9d9  b827230000              MOV EAX,0x2327
00d4e9de  6690                    NOP
00d4e9e0  e83b3292ff              CALL 0x00671c20
00d4e9e5  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d4e9ee  4805e8030000            ADD RAX,0x3e8
00d4e9f4  e8a7126cff              CALL 0x0040fca0
00d4e9f9  488d0d40bc1e00          LEA RCX,[0xf3a640]
00d4ea00  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00d4ea08  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d4ea10  488d05eda63900          LEA RAX,[0x10e9104]
00d4ea17  bb02000000              MOV EBX,0x2
00d4ea1c  488d8c2420010000        LEA RCX,[RSP + 0x120]
00d4ea24  bf01000000              MOV EDI,0x1
00d4ea29  4889fe                  MOV RSI,RDI
00d4ea2c  e88f177bff              CALL 0x005001c0
00d4ea31  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d4ea39  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d4ea3e  488dbc2490010000        LEA RDI,[RSP + 0x190]
00d4ea46  488d7fe0                LEA RDI,[RDI + -0x20]
00d4ea4a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4ea4f  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4ea54  e8325972ff              CALL 0x0047438b
00d4ea59  488b6d00                MOV RBP,qword ptr [RBP]
00d4ea5d  488d8c2490010000        LEA RCX,[RSP + 0x190]
00d4ea65  488d05f4d72300          LEA RAX,[0xf8c260]
00d4ea6c  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d4ea74  e847576cff              CALL 0x004141c0
00d4ea79  31c0                    XOR EAX,EAX
00d4ea7b  31c9                    XOR ECX,ECX
00d4ea7d  31d2                    XOR EDX,EDX
00d4ea7f  90                      NOP
00d4ea80  eb2b                    JMP 0x00d4eaad
00d4ea82  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00d4ea8a  48891431                MOV qword ptr [RCX + RSI*0x1],RDX
00d4ea8e  488d842490010000        LEA RAX,[RSP + 0x190]
00d4ea96  e8c5596cff              CALL 0x00414460
00d4ea9b  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d4eaa0  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4eaa8  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d4eaad  4c8b842490010000        MOV R8,qword ptr [RSP + 0x190]
00d4eab5  4d85c0                  TEST R8,R8
00d4eab8  0f8487000000            JZ 0x00d4eb45
00d4eabe  488d5a01                LEA RBX,[RDX + 0x1]
00d4eac2  498b10                  MOV RDX,qword ptr [R8]
00d4eac5  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00d4eac9  4839d8                  CMP RAX,RBX
00d4eacc  733d                    JNC 0x00d4eb0b
00d4eace  4c89442468              MOV qword ptr [RSP + 0x68],R8
00d4ead3  48899424e8000000        MOV qword ptr [RSP + 0xe8],RDX
00d4eadb  bf01000000              MOV EDI,0x1
00d4eae0  488d35d9b91e00          LEA RSI,[0xf3a4c0]
00d4eae7  4889c2                  MOV RDX,RAX
00d4eaea  4889c8                  MOV RAX,RCX
00d4eaed  4889d1                  MOV RCX,RDX
00d4eaf0  e8eb6b70ff              CALL 0x004556e0
00d4eaf5  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d4eafd  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00d4eb02  4889ce                  MOV RSI,RCX
00d4eb05  4889c1                  MOV RCX,RAX
00d4eb08  4889f0                  MOV RAX,RSI
00d4eb0b  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d4eb10  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d4eb15  488d73ff                LEA RSI,[RBX + -0x1]
00d4eb19  48c1e604                SHL RSI,0x4
00d4eb1d  4c89443108              MOV qword ptr [RCX + RSI*0x1 + 0x8],R8
00d4eb22  833db7aa540100          CMP dword ptr [0x022995e0],0x0
00d4eb29  0f8453ffffff            JZ 0x00d4ea82
00d4eb2f  e88c5172ff              CALL 0x00473cc0
00d4eb34  498913                  MOV qword ptr [R11],RDX
00d4eb37  488b3c31                MOV RDI,qword ptr [RCX + RSI*0x1]
00d4eb3b  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d4eb3f  90                      NOP
00d4eb40  e93dffffff              JMP 0x00d4ea82
00d4eb45  4889542450              MOV qword ptr [RSP + 0x50],RDX
00d4eb4a  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00d4eb52  4889d3                  MOV RBX,RDX
00d4eb55  4889c2                  MOV RDX,RAX
00d4eb58  4889c8                  MOV RAX,RCX
00d4eb5b  4889d1                  MOV RCX,RDX
00d4eb5e  6690                    NOP
00d4eb60  e85b126cff              CALL 0x0040fdc0
00d4eb65  4889c3                  MOV RBX,RAX
00d4eb68  488d0571f7da00          LEA RAX,[0x1afe2e0]
00d4eb6f  e8ace376ff              CALL 0x004bcf20
00d4eb74  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00d4eb7c  31c0                    XOR EAX,EAX
00d4eb7e  31c9                    XOR ECX,ECX
00d4eb80  31db                    XOR EBX,EBX
00d4eb82  e919010000              JMP 0x00d4eca0
00d4eb87  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d4eb8f  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d4eb97  488b32                  MOV RSI,qword ptr [RDX]
00d4eb9a  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00d4eba2  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00d4eba6  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d4ebab  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d4ebb4  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d4ebbd  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d4ebc6  4889d8                  MOV RAX,RBX
00d4ebc9  4889cb                  MOV RBX,RCX
00d4ebcc  e84f116cff              CALL 0x0040fd20
00d4ebd1  488d0de8b81e00          LEA RCX,[0xf3a4c0]
00d4ebd8  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00d4ebe0  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00d4ebe8  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d4ebf0  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d4ebf5  e826116cff              CALL 0x0040fd20
00d4ebfa  488d0dbfb81e00          LEA RCX,[0xf3a4c0]
00d4ec01  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00d4ec09  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00d4ec11  488d0548d62300          LEA RAX,[0xf8c260]
00d4ec18  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d4ec20  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d4ec25  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d4ec2d  e88e8a6cff              CALL 0x004176c0
00d4ec32  488b08                  MOV RCX,qword ptr [RAX]
00d4ec35  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4ec39  4889c8                  MOV RAX,RCX
00d4ec3c  0f1f4000                NOP dword ptr [RAX]
00d4ec40  e8db106cff              CALL 0x0040fd20
00d4ec45  488d0d74b81e00          LEA RCX,[0xf3a4c0]
00d4ec4c  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00d4ec54  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d4ec5c  488d05515a3a00          LEA RAX,[0x10f46b4]
00d4ec63  bb07000000              MOV EBX,0x7
00d4ec68  bf03000000              MOV EDI,0x3
00d4ec6d  4889fe                  MOV RSI,RDI
00d4ec70  488d8c2460010000        LEA RCX,[RSP + 0x160]
00d4ec78  e843157bff              CALL 0x005001c0
00d4ec7d  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00d4ec85  4883c210                ADD RDX,0x10
00d4ec89  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d4ec91  48ffc1                  INC RCX
00d4ec94  4889c6                  MOV RSI,RAX
00d4ec97  4889c8                  MOV RAX,RCX
00d4ec9a  4889d9                  MOV RCX,RBX
00d4ec9d  4889f3                  MOV RBX,RSI
00d4eca0  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d4eca5  4839f0                  CMP RAX,RSI
00d4eca8  0f8cd9feffff            JL 0x00d4eb87
00d4ecae  4889d8                  MOV RAX,RBX
00d4ecb1  4889cb                  MOV RBX,RCX
00d4ecb4  e887030000              CALL 0x00d4f040
00d4ecb9  4889d9                  MOV RCX,RBX
00d4ecbc  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00d4ecc4  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00d4ecc9  4889c3                  MOV RBX,RAX
00d4eccc  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00d4ecd4  e8a7a770ff              CALL 0x00459480
00d4ecd9  e862030000              CALL 0x00d4f040
00d4ecde  488dbc24f0010000        LEA RDI,[RSP + 0x1f0]
00d4ece6  488d7ff0                LEA RDI,[RDI + -0x10]
00d4ecea  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4ecef  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4ecf4  e88d5672ff              CALL 0x00474386
00d4ecf9  488b6d00                MOV RBP,qword ptr [RBP]
00d4ecfd  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00d4ed05  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00d4ed0d  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d4ed15  48899424f0010000        MOV qword ptr [RSP + 0x1f0],RDX
00d4ed1d  48c784240802000001000000  MOV qword ptr [RSP + 0x208],0x1
00d4ed29  488d35c8ebd900          LEA RSI,[0x1aed8f8]
00d4ed30  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00d4ed38  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00d4ed3d  4889bc2418020000        MOV qword ptr [RSP + 0x218],RDI
00d4ed45  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00d4ed4d  4c89842410020000        MOV qword ptr [RSP + 0x210],R8
00d4ed55  48c784242802000001000000  MOV qword ptr [RSP + 0x228],0x1
00d4ed61  4889b42420020000        MOV qword ptr [RSP + 0x220],RSI
00d4ed69  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00d4ed6e  4c898c2438020000        MOV qword ptr [RSP + 0x238],R9
00d4ed76  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00d4ed7e  4c89942430020000        MOV qword ptr [RSP + 0x230],R10
00d4ed86  48c784244802000001000000  MOV qword ptr [RSP + 0x248],0x1
00d4ed92  4889b42440020000        MOV qword ptr [RSP + 0x240],RSI
00d4ed9a  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00d4eda2  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d4edaa  488d842488000000        LEA RAX,[RSP + 0x88]
00d4edb2  488d9c24f0010000        LEA RBX,[RSP + 0x1f0]
00d4edba  b907000000              MOV ECX,0x7
00d4edbf  4889cf                  MOV RDI,RCX
00d4edc2  e879a470ff              CALL 0x00459240
00d4edc7  4889d9                  MOV RCX,RBX
00d4edca  4889c3                  MOV RBX,RAX
00d4edcd  31c0                    XOR EAX,EAX
00d4edcf  e8ecab70ff              CALL 0x004599c0
00d4edd4  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d4eddc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d4ede4  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d4ede9  31c0                    XOR EAX,EAX
00d4edeb  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00d4edf3  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00d4edfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4ee00  e8bbab70ff              CALL 0x004599c0
00d4ee05  4889c7                  MOV RDI,RAX
00d4ee08  4889de                  MOV RSI,RBX
00d4ee0b  4989c8                  MOV R8,RCX
00d4ee0e  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00d4ee16  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d4ee1e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d4ee23  e8b8020000              CALL 0x00d4f0e0
00d4ee28  488b15992e5101          MOV RDX,qword ptr [0x02261cc8]
00d4ee2f  4889cf                  MOV RDI,RCX
00d4ee32  4889d9                  MOV RCX,RBX
00d4ee35  4889c3                  MOV RBX,RAX
00d4ee38  4889d0                  MOV RAX,RDX
00d4ee3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4ee40  e83bcc76ff              CALL 0x004bba80
00d4ee45  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00d4ee4d  488d3ddcedd900          LEA RDI,[0x1aedc30]
00d4ee54  be01000000              MOV ESI,0x1
00d4ee59  4989c0                  MOV R8,RAX
00d4ee5c  4989d9                  MOV R9,RBX
00d4ee5f  31c0                    XOR EAX,EAX
00d4ee61  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00d4ee69  e8b2a670ff              CALL 0x00459520
00d4ee6e  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4ee76  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d4ee7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d4ee80  e85b3f6cff              CALL 0x00412de0
00d4ee85  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d4ee8d  4889c3                  MOV RBX,RAX
00d4ee90  488d0dc8713a00          LEA RCX,[0x10f605f]
00d4ee97  bf08000000              MOV EDI,0x8
00d4ee9c  488d05bdd32300          LEA RAX,[0xf8c260]
00d4eea3  e8b88f6cff              CALL 0x00417e60
00d4eea8  48c7400803000000        MOV qword ptr [RAX + 0x8],0x3
00d4eeb0  833d29a7540100          CMP dword ptr [0x022995e0],0x0
00d4eeb7  740f                    JZ 0x00d4eec8
00d4eeb9  488b10                  MOV RDX,qword ptr [RAX]
00d4eebc  0f1f4000                NOP dword ptr [RAX]
00d4eec0  e8db4d72ff              CALL 0x00473ca0
00d4eec5  498913                  MOV qword ptr [R11],RDX
00d4eec8  488d1583a43900          LEA RDX,[0x10e9352]
00d4eecf  488910                  MOV qword ptr [RAX],RDX
00d4eed2  488d0587d32300          LEA RAX,[0xf8c260]
00d4eed9  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4eee1  488d0dfcbc3a00          LEA RCX,[0x10fabe4]
00d4eee8  bf0d000000              MOV EDI,0xd
00d4eeed  e86e8f6cff              CALL 0x00417e60
00d4eef2  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d4eef7  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4eefb  833ddea6540100          CMP dword ptr [0x022995e0],0x0
00d4ef02  750a                    JNZ 0x00d4ef0e
00d4ef04  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4ef0c  eb17                    JMP 0x00d4ef25
00d4ef0e  e8ad4d72ff              CALL 0x00473cc0
00d4ef13  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4ef1b  498913                  MOV qword ptr [R11],RDX
00d4ef1e  488b30                  MOV RSI,qword ptr [RAX]
00d4ef21  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4ef25  488910                  MOV qword ptr [RAX],RDX
00d4ef28  488d0531d32300          LEA RAX,[0xf8c260]
00d4ef2f  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4ef37  488d0dc2843a00          LEA RCX,[0x10f7400]
00d4ef3e  bf09000000              MOV EDI,0x9
00d4ef43  e8188f6cff              CALL 0x00417e60
00d4ef48  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00d4ef4d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4ef51  833d88a6540100          CMP dword ptr [0x022995e0],0x0
00d4ef58  750a                    JNZ 0x00d4ef64
00d4ef5a  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4ef62  eb17                    JMP 0x00d4ef7b
00d4ef64  e8574d72ff              CALL 0x00473cc0
00d4ef69  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4ef71  498913                  MOV qword ptr [R11],RDX
00d4ef74  488b30                  MOV RSI,qword ptr [RAX]
00d4ef77  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4ef7b  488910                  MOV qword ptr [RAX],RDX
00d4ef7e  488d05dbd22300          LEA RAX,[0xf8c260]
00d4ef85  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4ef8d  488d0dd3703a00          LEA RCX,[0x10f6067]
00d4ef94  bf08000000              MOV EDI,0x8
00d4ef99  e8c28e6cff              CALL 0x00417e60
00d4ef9e  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d4efa3  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4efa7  833d32a6540100          CMP dword ptr [0x022995e0],0x0
00d4efae  750a                    JNZ 0x00d4efba
00d4efb0  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d4efb8  eb17                    JMP 0x00d4efd1
00d4efba  e8014d72ff              CALL 0x00473cc0
00d4efbf  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d4efc7  49890b                  MOV qword ptr [R11],RCX
00d4efca  488b10                  MOV RDX,qword ptr [RAX]
00d4efcd  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4efd1  488908                  MOV qword ptr [RAX],RCX
00d4efd4  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4efdc  4881c460020000          ADD RSP,0x260
00d4efe3  5d                      POP RBP
00d4efe4  c3                      RET
00d4efe5  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4efea  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4efef  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4eff4  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4eff9  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4effe  6690                    NOP
00d4f000  e8db2d72ff              CALL 0x00471de0
00d4f005  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4f00a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4f00f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4f014  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4f019  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4f01e  6690                    NOP
00d4f020  e95bf8ffff              JMP 0x00d4e880
