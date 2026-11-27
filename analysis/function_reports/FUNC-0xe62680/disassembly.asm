// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForOpenaiImagesGenerations.func1
// function_id: FUNC-0xe62680
// entry: 0xe62680  body_end(excl): 0xe628a4
// instructions: 109

00e62680  4c8d6424d0              LEA R12,[RSP + -0x30]
00e62685  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e62689  0f86f4010000            JBE 0x00e62883
00e6268f  55                      PUSH RBP
00e62690  4889e5                  MOV RBP,RSP
00e62693  4881eca8000000          SUB RSP,0xa8
00e6269a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e626a2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e626aa  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e626ae  4889d9                  MOV RCX,RBX
00e626b1  4889c3                  MOV RBX,RAX
00e626b4  4889d0                  MOV RAX,RDX
00e626b7  e804020000              CALL 0x00e628c0
00e626bc  0f1f4000                NOP dword ptr [RAX]
00e626c0  483dc8000000            CMP RAX,0xc8
00e626c6  0f84ae010000            JZ 0x00e6287a
00e626cc  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e626d1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e626d6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e626db  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e626e0  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e626e8  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e626ef  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e626f7  ffd2                    CALL RDX
00e626f9  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e626fd  4889d8                  MOV RAX,RBX
00e62700  ffd1                    CALL RCX
00e62702  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e62707  90                      NOP
00e62708  bb0c000000              MOV EBX,0xc
00e6270d  488d0589742900          LEA RAX,[0x10f9b9d]
00e62714  e8e7eb8dff              CALL 0x00741300
00e62719  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e62721  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e62726  488d05d3b00e00          LEA RAX,[0xf4d800]
00e6272d  e84efc5aff              CALL 0x00412380
00e62732  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e62737  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e6273f  488d0dc8fb2a00          LEA RCX,[0x111230e]
00e62746  488908                  MOV qword ptr [RAX],RCX
00e62749  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e6274e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e62756  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e6275b  488d05fe611d00          LEA RAX,[0x1038960]
00e62762  e8f9565bff              CALL 0x00417e60
00e62767  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e6276f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e62777  833d626e430100          CMP dword ptr [0x022995e0],0x0
00e6277e  6690                    NOP
00e62780  7507                    JNZ 0x00e62789
00e62782  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e62787  eb14                    JMP 0x00e6279d
00e62789  e8321561ff              CALL 0x00473cc0
00e6278e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e62793  49890b                  MOV qword ptr [R11],RCX
00e62796  488b10                  MOV RDX,qword ptr [RAX]
00e62799  49895308                MOV qword ptr [R11 + 0x8],RDX
00e6279d  488908                  MOV qword ptr [RAX],RCX
00e627a0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e627a5  bb0a000000              MOV EBX,0xa
00e627aa  e8b1a962ff              CALL 0x0048d160
00e627af  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e627b4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e627b9  488b0dd8fb3f01          MOV RCX,qword ptr [0x02262398]
00e627c0  488d05f9ca1200          LEA RAX,[0xf8f2c0]
00e627c7  4889cb                  MOV RBX,RCX
00e627ca  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e627cf  e86c3d5bff              CALL 0x00416540
00e627d4  488b18                  MOV RBX,qword ptr [RAX]
00e627d7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e627db  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e627e4  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e627ed  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e627f2  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e627fa  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e627ff  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e62807  31c0                    XOR EAX,EAX
00e62809  488d3d20b4c800          LEA RDI,[0x1aedc30]
00e62810  be01000000              MOV ESI,0x1
00e62815  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e6281a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e6281f  90                      NOP
00e62820  e8fb6c5fff              CALL 0x00459520
00e62825  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e6282d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e62835  488d05644d1600          LEA RAX,[0xfc75a0]
00e6283c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e62844  e877d25aff              CALL 0x0040fac0
00e62849  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e62851  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e62855  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e6285a  4889c7                  MOV RDI,RAX
00e6285d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e62865  4889ca                  MOV RDX,RCX
00e62868  488d0d314d1600          LEA RCX,[0xfc75a0]
00e6286f  ffd2                    CALL RDX
00e62871  4881c4a8000000          ADD RSP,0xa8
00e62878  5d                      POP RBP
00e62879  c3                      RET
00e6287a  4881c4a8000000          ADD RSP,0xa8
00e62881  5d                      POP RBP
00e62882  c3                      RET
00e62883  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e62888  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e6288d  e8aef460ff              CALL 0x00471d40
00e62892  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e62897  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e6289c  0f1f4000                NOP dword ptr [RAX]
00e628a0  e9dbfdffff              JMP 0x00e62680
