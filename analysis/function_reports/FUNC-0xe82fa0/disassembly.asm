// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListMessages.func1
// function_id: FUNC-0xe82fa0
// entry: 0xe82fa0  body_end(excl): 0xe831c4
// instructions: 109

00e82fa0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e82fa5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e82fa9  0f86f4010000            JBE 0x00e831a3
00e82faf  55                      PUSH RBP
00e82fb0  4889e5                  MOV RBP,RSP
00e82fb3  4881eca8000000          SUB RSP,0xa8
00e82fba  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e82fc2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e82fca  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e82fce  4889d9                  MOV RCX,RBX
00e82fd1  4889c3                  MOV RBX,RAX
00e82fd4  4889d0                  MOV RAX,RDX
00e82fd7  e804020000              CALL 0x00e831e0
00e82fdc  0f1f4000                NOP dword ptr [RAX]
00e82fe0  483dc8000000            CMP RAX,0xc8
00e82fe6  0f84ae010000            JZ 0x00e8319a
00e82fec  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e82ff1  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e82ff6  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e82ffb  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e83000  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e83008  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8300f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e83017  ffd2                    CALL RDX
00e83019  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8301d  4889d8                  MOV RAX,RBX
00e83020  ffd1                    CALL RCX
00e83022  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e83027  90                      NOP
00e83028  bb0c000000              MOV EBX,0xc
00e8302d  488d05696b2700          LEA RAX,[0x10f9b9d]
00e83034  e8c7e28bff              CALL 0x00741300
00e83039  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e83041  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e83046  488d05b3a70c00          LEA RAX,[0xf4d800]
00e8304d  e82ef358ff              CALL 0x00412380
00e83052  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e83057  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e8305f  488d0da8f22800          LEA RCX,[0x111230e]
00e83066  488908                  MOV qword ptr [RAX],RCX
00e83069  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e8306e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e83076  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e8307b  488d05de581b00          LEA RAX,[0x1038960]
00e83082  e8d94d59ff              CALL 0x00417e60
00e83087  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8308f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e83097  833d4265410100          CMP dword ptr [0x022995e0],0x0
00e8309e  6690                    NOP
00e830a0  7507                    JNZ 0x00e830a9
00e830a2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e830a7  eb14                    JMP 0x00e830bd
00e830a9  e8120c5fff              CALL 0x00473cc0
00e830ae  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e830b3  49890b                  MOV qword ptr [R11],RCX
00e830b6  488b10                  MOV RDX,qword ptr [RAX]
00e830b9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e830bd  488908                  MOV qword ptr [RAX],RCX
00e830c0  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e830c5  bb0a000000              MOV EBX,0xa
00e830ca  e891a060ff              CALL 0x0048d160
00e830cf  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e830d4  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e830d9  488b0db8f23d01          MOV RCX,qword ptr [0x02262398]
00e830e0  488d05d9c11000          LEA RAX,[0xf8f2c0]
00e830e7  4889cb                  MOV RBX,RCX
00e830ea  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e830ef  e84c3459ff              CALL 0x00416540
00e830f4  488b18                  MOV RBX,qword ptr [RAX]
00e830f7  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e830fb  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e83104  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e8310d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e83112  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e8311a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e8311f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e83127  31c0                    XOR EAX,EAX
00e83129  488d3d00abc600          LEA RDI,[0x1aedc30]
00e83130  be01000000              MOV ESI,0x1
00e83135  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e8313a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e8313f  90                      NOP
00e83140  e8db635dff              CALL 0x00459520
00e83145  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e8314d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e83155  488d0544441400          LEA RAX,[0xfc75a0]
00e8315c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e83164  e857c958ff              CALL 0x0040fac0
00e83169  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e83171  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e83175  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8317a  4889c7                  MOV RDI,RAX
00e8317d  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e83185  4889ca                  MOV RDX,RCX
00e83188  488d0d11441400          LEA RCX,[0xfc75a0]
00e8318f  ffd2                    CALL RDX
00e83191  4881c4a8000000          ADD RSP,0xa8
00e83198  5d                      POP RBP
00e83199  c3                      RET
00e8319a  4881c4a8000000          ADD RSP,0xa8
00e831a1  5d                      POP RBP
00e831a2  c3                      RET
00e831a3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e831a8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e831ad  e88eeb5eff              CALL 0x00471d40
00e831b2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e831b7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e831bc  0f1f4000                NOP dword ptr [RAX]
00e831c0  e9dbfdffff              JMP 0x00e82fa0
