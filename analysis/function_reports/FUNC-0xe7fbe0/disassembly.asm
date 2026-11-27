// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListAssistants.func1
// function_id: FUNC-0xe7fbe0
// entry: 0xe7fbe0  body_end(excl): 0xe7fe04
// instructions: 109

00e7fbe0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e7fbe5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7fbe9  0f86f4010000            JBE 0x00e7fde3
00e7fbef  55                      PUSH RBP
00e7fbf0  4889e5                  MOV RBP,RSP
00e7fbf3  4881eca8000000          SUB RSP,0xa8
00e7fbfa  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e7fc02  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e7fc0a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e7fc0e  4889d9                  MOV RCX,RBX
00e7fc11  4889c3                  MOV RBX,RAX
00e7fc14  4889d0                  MOV RAX,RDX
00e7fc17  e804020000              CALL 0x00e7fe20
00e7fc1c  0f1f4000                NOP dword ptr [RAX]
00e7fc20  483dc8000000            CMP RAX,0xc8
00e7fc26  0f84ae010000            JZ 0x00e7fdda
00e7fc2c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e7fc31  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e7fc36  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e7fc3b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e7fc40  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7fc48  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7fc4f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7fc57  ffd2                    CALL RDX
00e7fc59  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7fc5d  4889d8                  MOV RAX,RBX
00e7fc60  ffd1                    CALL RCX
00e7fc62  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e7fc67  90                      NOP
00e7fc68  bb0c000000              MOV EBX,0xc
00e7fc6d  488d05299f2700          LEA RAX,[0x10f9b9d]
00e7fc74  e887168cff              CALL 0x00741300
00e7fc79  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7fc81  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7fc86  488d0573db0c00          LEA RAX,[0xf4d800]
00e7fc8d  e8ee2659ff              CALL 0x00412380
00e7fc92  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e7fc97  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7fc9f  488d0d68262900          LEA RCX,[0x111230e]
00e7fca6  488908                  MOV qword ptr [RAX],RCX
00e7fca9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e7fcae  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e7fcb6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e7fcbb  488d059e8c1b00          LEA RAX,[0x1038960]
00e7fcc2  e8998159ff              CALL 0x00417e60
00e7fcc7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7fccf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7fcd7  833d0299410100          CMP dword ptr [0x022995e0],0x0
00e7fcde  6690                    NOP
00e7fce0  7507                    JNZ 0x00e7fce9
00e7fce2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7fce7  eb14                    JMP 0x00e7fcfd
00e7fce9  e8d23f5fff              CALL 0x00473cc0
00e7fcee  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e7fcf3  49890b                  MOV qword ptr [R11],RCX
00e7fcf6  488b10                  MOV RDX,qword ptr [RAX]
00e7fcf9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7fcfd  488908                  MOV qword ptr [RAX],RCX
00e7fd00  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e7fd05  bb0a000000              MOV EBX,0xa
00e7fd0a  e851d460ff              CALL 0x0048d160
00e7fd0f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7fd14  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e7fd19  488b0d78263e01          MOV RCX,qword ptr [0x02262398]
00e7fd20  488d0599f51000          LEA RAX,[0xf8f2c0]
00e7fd27  4889cb                  MOV RBX,RCX
00e7fd2a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e7fd2f  e80c6859ff              CALL 0x00416540
00e7fd34  488b18                  MOV RBX,qword ptr [RAX]
00e7fd37  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7fd3b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e7fd44  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7fd4d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e7fd52  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e7fd5a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e7fd5f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e7fd67  31c0                    XOR EAX,EAX
00e7fd69  488d3dc0dec600          LEA RDI,[0x1aedc30]
00e7fd70  be01000000              MOV ESI,0x1
00e7fd75  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e7fd7a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e7fd7f  90                      NOP
00e7fd80  e89b975dff              CALL 0x00459520
00e7fd85  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e7fd8d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e7fd95  488d0504781400          LEA RAX,[0xfc75a0]
00e7fd9c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e7fda4  e817fd58ff              CALL 0x0040fac0
00e7fda9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e7fdb1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7fdb5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e7fdba  4889c7                  MOV RDI,RAX
00e7fdbd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e7fdc5  4889ca                  MOV RDX,RCX
00e7fdc8  488d0dd1771400          LEA RCX,[0xfc75a0]
00e7fdcf  ffd2                    CALL RDX
00e7fdd1  4881c4a8000000          ADD RSP,0xa8
00e7fdd8  5d                      POP RBP
00e7fdd9  c3                      RET
00e7fdda  4881c4a8000000          ADD RSP,0xa8
00e7fde1  5d                      POP RBP
00e7fde2  c3                      RET
00e7fde3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7fde8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7fded  e84e1f5fff              CALL 0x00471d40
00e7fdf2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7fdf7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7fdfc  0f1f4000                NOP dword ptr [RAX]
00e7fe00  e9dbfdffff              JMP 0x00e7fbe0
