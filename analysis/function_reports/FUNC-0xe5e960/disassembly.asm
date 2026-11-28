// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getModelRedirect
// function_id: FUNC-0xe5e960
// entry: 0xe5e960  body_end(excl): 0xe5ec64
// instructions: 153

00e5e960  4c8da42438feffff        LEA R12,[RSP + -0x1c8]
00e5e968  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5e96c  0f86b6020000            JBE 0x00e5ec28
00e5e972  55                      PUSH RBP
00e5e973  4889e5                  MOV RBP,RSP
00e5e976  4881ec40020000          SUB RSP,0x240
00e5e97d  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e5e985  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e5e98d  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e5e995  4889bc2468020000        MOV qword ptr [RSP + 0x268],RDI
00e5e99d  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e5e9a5  488b93b0000000          MOV RDX,qword ptr [RBX + 0xb0]
00e5e9ac  4889c8                  MOV RAX,RCX
00e5e9af  ffd2                    CALL RDX
00e5e9b1  488d1d2cc22900          LEA RBX,[0x10fabe4]
00e5e9b8  b90d000000              MOV ECX,0xd
00e5e9bd  0f1f00                  NOP dword ptr [RAX]
00e5e9c0  e8fb018eff              CALL 0x0073ebc0
00e5e9c5  4883fb07                CMP RBX,0x7
00e5e9c9  7d04                    JGE 0x00e5e9cf
00e5e9cb  31c9                    XOR ECX,ECX
00e5e9cd  eb33                    JMP 0x00e5ea02
00e5e9cf  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e5e9d7  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e5e9df  488d1df6522900          LEA RBX,[0x10f3cdc]
00e5e9e6  b907000000              MOV ECX,0x7
00e5e9eb  e8908d5aff              CALL 0x00407780
00e5e9f0  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e5e9f8  89c1                    MOV ECX,EAX
00e5e9fa  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e5ea02  84c9                    TEST CL,CL
00e5ea04  741e                    JZ 0x00e5ea24
00e5ea06  4883fb07                CMP RBX,0x7
00e5ea0a  0f820a020000            JC 0x00e5ec1a
00e5ea10  4883c3f9                ADD RBX,-0x7
00e5ea14  4889da                  MOV RDX,RBX
00e5ea17  48f7da                  NEG RDX
00e5ea1a  48c1fa3f                SAR RDX,0x3f
00e5ea1e  83e207                  AND EDX,0x7
00e5ea21  4801d0                  ADD RAX,RDX
00e5ea24  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e5ea2d  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e5ea35  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5ea3e  6690                    NOP
00e5ea40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5ea45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5ea4a  e8335961ff              CALL 0x00474382
00e5ea4f  488b6d00                MOV RBP,qword ptr [RBP]
00e5ea53  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e5ea5b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5ea5f  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e5ea63  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e5ea67  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e5ea6f  4889c7                  MOV RDI,RAX
00e5ea72  4889de                  MOV RSI,RBX
00e5ea75  4889d0                  MOV RAX,RDX
00e5ea78  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e5ea80  41ffd0                  CALL R8
00e5ea83  488b1424                MOV RDX,qword ptr [RSP]
00e5ea87  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e5ea8f  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e5ea97  488d742408              LEA RSI,[RSP + 0x8]
00e5ea9c  0f1f4000                NOP dword ptr [RAX]
00e5eaa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5eaa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5eaaa  e8215c61ff              CALL 0x004746d0
00e5eaaf  488b6d00                MOV RBP,qword ptr [RBP]
00e5eab3  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e5eabb  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e5eac3  488dbc2438010000        LEA RDI,[RSP + 0x138]
00e5eacb  488db424c0010000        LEA RSI,[RSP + 0x1c0]
00e5ead3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5eadc  0f1f4000                NOP dword ptr [RAX]
00e5eae0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5eae5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5eaea  e8e15b61ff              CALL 0x004746d0
00e5eaef  488b6d00                MOV RBP,qword ptr [RBP]
00e5eaf3  4885c0                  TEST RAX,RAX
00e5eaf6  7563                    JNZ 0x00e5eb5b
00e5eaf8  4883bc243001000000      CMP qword ptr [RSP + 0x130],0x0
00e5eb01  7546                    JNZ 0x00e5eb49
00e5eb03  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e5eb0b  488dbc24d0000000        LEA RDI,[RSP + 0xd0]
00e5eb13  488d7fe0                LEA RDI,[RDI + -0x20]
00e5eb17  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5eb20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5eb25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5eb2a  e85c5861ff              CALL 0x0047438b
00e5eb2f  488b6d00                MOV RBP,qword ptr [RBP]
00e5eb33  488d0526d71200          LEA RAX,[0xf8c260]
00e5eb3a  488d8c24d0000000        LEA RCX,[RSP + 0xd0]
00e5eb42  e879565bff              CALL 0x004141c0
00e5eb47  eb56                    JMP 0x00e5eb9f
00e5eb49  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e5eb51  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e5eb59  eb22                    JMP 0x00e5eb7d
00e5eb5b  4889df                  MOV RDI,RBX
00e5eb5e  4889ce                  MOV RSI,RCX
00e5eb61  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e5eb69  4889c1                  MOV RCX,RAX
00e5eb6c  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e5eb74  4881c440020000          ADD RSP,0x240
00e5eb7b  5d                      POP RBP
00e5eb7c  c3                      RET
00e5eb7d  4889c3                  MOV RBX,RAX
00e5eb80  31ff                    XOR EDI,EDI
00e5eb82  31f6                    XOR ESI,ESI
00e5eb84  4889c8                  MOV RAX,RCX
00e5eb87  31c9                    XOR ECX,ECX
00e5eb89  4881c440020000          ADD RSP,0x240
00e5eb90  5d                      POP RBP
00e5eb91  c3                      RET
00e5eb92  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00e5eb9a  e8c1585bff              CALL 0x00414460
00e5eb9f  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e5eba7  4885d2                  TEST RDX,RDX
00e5ebaa  7459                    JZ 0x00e5ec05
00e5ebac  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e5ebb4  488b3e                  MOV RDI,qword ptr [RSI]
00e5ebb7  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e5ebbb  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e5ebc3  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e5ebc7  75c9                    JNZ 0x00e5eb92
00e5ebc9  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00e5ebd1  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e5ebd9  488b1a                  MOV RBX,qword ptr [RDX]
00e5ebdc  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e5ebe4  e8978b5aff              CALL 0x00407780
00e5ebe9  84c0                    TEST AL,AL
00e5ebeb  74a5                    JZ 0x00e5eb92
00e5ebed  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e5ebf5  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e5ebfd  0f1f00                  NOP dword ptr [RAX]
00e5ec00  e978ffffff              JMP 0x00e5eb7d
00e5ec05  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e5ec0d  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e5ec15  e963ffffff              JMP 0x00e5eb7d
00e5ec1a  b807000000              MOV EAX,0x7
00e5ec1f  4889d9                  MOV RCX,RBX
00e5ec22  e8f95461ff              CALL 0x00474120
00e5ec28  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5ec2d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5ec32  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e5ec37  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e5ec3c  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e5ec41  e89a3161ff              CALL 0x00471de0
00e5ec46  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5ec4b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5ec50  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e5ec55  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e5ec5a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e5ec5f  90                      NOP
00e5ec60  e9fbfcffff              JMP 0x00e5e960
