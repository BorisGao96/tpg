// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForEvaluate.func1
// function_id: FUNC-0xe5f3e0
// entry: 0xe5f3e0  body_end(excl): 0xe5f5e4
// instructions: 104

00e5f3e0  4c8d6424b0              LEA R12,[RSP + -0x50]
00e5f3e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5f3e9  0f86d4010000            JBE 0x00e5f5c3
00e5f3ef  55                      PUSH RBP
00e5f3f0  4889e5                  MOV RBP,RSP
00e5f3f3  4881ecc8000000          SUB RSP,0xc8
00e5f3fa  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e5f402  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e5f40a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e5f40e  4889d9                  MOV RCX,RBX
00e5f411  4889c3                  MOV RBX,RAX
00e5f414  4889d0                  MOV RAX,RDX
00e5f417  e8e43f0000              CALL 0x00e63400
00e5f41c  0f1f4000                NOP dword ptr [RAX]
00e5f420  4885db                  TEST RBX,RBX
00e5f423  0f8491010000            JZ 0x00e5f5ba
00e5f429  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5f42e  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e5f433  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00e5f438  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e5f440  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5f447  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e5f44f  ffd2                    CALL RDX
00e5f451  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5f455  4889d8                  MOV RAX,RBX
00e5f458  ffd1                    CALL RCX
00e5f45a  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e5f45f  90                      NOP
00e5f460  bb0c000000              MOV EBX,0xc
00e5f465  488d0531a72900          LEA RAX,[0x10f9b9d]
00e5f46c  e88f1e8eff              CALL 0x00741300
00e5f471  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e5f476  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e5f47b  488d057ee30e00          LEA RAX,[0xf4d800]
00e5f482  e8f92e5bff              CALL 0x00412380
00e5f487  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5f48c  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5f494  488d0d732e2b00          LEA RCX,[0x111230e]
00e5f49b  488908                  MOV qword ptr [RAX],RCX
00e5f49e  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e5f4a3  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5f4a8  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e5f4ad  488d05ac941d00          LEA RAX,[0x1038960]
00e5f4b4  e8a7895bff              CALL 0x00417e60
00e5f4b9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5f4c1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5f4c9  833d10a1430100          CMP dword ptr [0x022995e0],0x0
00e5f4d0  7507                    JNZ 0x00e5f4d9
00e5f4d2  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e5f4d7  eb14                    JMP 0x00e5f4ed
00e5f4d9  e8e24761ff              CALL 0x00473cc0
00e5f4de  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e5f4e3  498913                  MOV qword ptr [R11],RDX
00e5f4e6  488b30                  MOV RSI,qword ptr [RAX]
00e5f4e9  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5f4ed  488910                  MOV qword ptr [RAX],RDX
00e5f4f0  488b1da12e4001          MOV RBX,qword ptr [0x02262398]
00e5f4f7  488d05c2fd1200          LEA RAX,[0xf8f2c0]
00e5f4fe  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e5f503  e838705bff              CALL 0x00416540
00e5f508  488b18                  MOV RBX,qword ptr [RAX]
00e5f50b  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5f50f  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e5f515  488d7c2478              LEA RDI,[RSP + 0x78]
00e5f51a  488d7fd0                LEA RDI,[RDI + -0x30]
00e5f51e  6690                    NOP
00e5f520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5f525  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5f52a  e8614e61ff              CALL 0x00474390
00e5f52f  488b6d00                MOV RBP,qword ptr [RBP]
00e5f533  488d15c62f2900          LEA RDX,[0x10f2500]
00e5f53a  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e5f542  48c78424b000000006000000  MOV qword ptr [RSP + 0xb0],0x6
00e5f54e  31c0                    XOR EAX,EAX
00e5f550  488d3dd9e6c800          LEA RDI,[0x1aedc30]
00e5f557  be01000000              MOV ESI,0x1
00e5f55c  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00e5f561  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e5f566  e8b59f5fff              CALL 0x00459520
00e5f56b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e5f573  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e5f57b  488d05be6b1f00          LEA RAX,[0x1056140]
00e5f582  488d5c2470              LEA RBX,[RSP + 0x70]
00e5f587  e834055bff              CALL 0x0040fac0
00e5f58c  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e5f594  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e5f598  bbc8000000              MOV EBX,0xc8
00e5f59d  488d0d9c6b1f00          LEA RCX,[0x1056140]
00e5f5a4  4889c7                  MOV RDI,RAX
00e5f5a7  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e5f5af  ffd2                    CALL RDX
00e5f5b1  4881c4c8000000          ADD RSP,0xc8
00e5f5b8  5d                      POP RBP
00e5f5b9  c3                      RET
00e5f5ba  4881c4c8000000          ADD RSP,0xc8
00e5f5c1  5d                      POP RBP
00e5f5c2  c3                      RET
00e5f5c3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5f5c8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5f5cd  e86e2761ff              CALL 0x00471d40
00e5f5d2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5f5d7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5f5dc  0f1f4000                NOP dword ptr [RAX]
00e5f5e0  e9fbfdffff              JMP 0x00e5f3e0
