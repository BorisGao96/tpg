// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateMessage.func1
// function_id: FUNC-0xe825e0
// entry: 0xe825e0  body_end(excl): 0xe82804
// instructions: 109

00e825e0  4c8d6424d0              LEA R12,[RSP + -0x30]
00e825e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e825e9  0f86f4010000            JBE 0x00e827e3
00e825ef  55                      PUSH RBP
00e825f0  4889e5                  MOV RBP,RSP
00e825f3  4881eca8000000          SUB RSP,0xa8
00e825fa  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e82602  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e8260a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e8260e  4889d9                  MOV RCX,RBX
00e82611  4889c3                  MOV RBX,RAX
00e82614  4889d0                  MOV RAX,RDX
00e82617  e804020000              CALL 0x00e82820
00e8261c  0f1f4000                NOP dword ptr [RAX]
00e82620  483dc8000000            CMP RAX,0xc8
00e82626  0f84ae010000            JZ 0x00e827da
00e8262c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e82631  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e82636  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e8263b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e82640  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e82648  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8264f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e82657  ffd2                    CALL RDX
00e82659  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8265d  4889d8                  MOV RAX,RBX
00e82660  ffd1                    CALL RCX
00e82662  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e82667  90                      NOP
00e82668  bb0c000000              MOV EBX,0xc
00e8266d  488d0529752700          LEA RAX,[0x10f9b9d]
00e82674  e887ec8bff              CALL 0x00741300
00e82679  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e82681  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e82686  488d0573b10c00          LEA RAX,[0xf4d800]
00e8268d  e8eefc58ff              CALL 0x00412380
00e82692  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e82697  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e8269f  488d0d68fc2800          LEA RCX,[0x111230e]
00e826a6  488908                  MOV qword ptr [RAX],RCX
00e826a9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e826ae  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e826b6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e826bb  488d059e621b00          LEA RAX,[0x1038960]
00e826c2  e8995759ff              CALL 0x00417e60
00e826c7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e826cf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e826d7  833d026f410100          CMP dword ptr [0x022995e0],0x0
00e826de  6690                    NOP
00e826e0  7507                    JNZ 0x00e826e9
00e826e2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e826e7  eb14                    JMP 0x00e826fd
00e826e9  e8d2155fff              CALL 0x00473cc0
00e826ee  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e826f3  49890b                  MOV qword ptr [R11],RCX
00e826f6  488b10                  MOV RDX,qword ptr [RAX]
00e826f9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e826fd  488908                  MOV qword ptr [RAX],RCX
00e82700  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e82705  bb0a000000              MOV EBX,0xa
00e8270a  e851aa60ff              CALL 0x0048d160
00e8270f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e82714  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e82719  488b0d78fc3d01          MOV RCX,qword ptr [0x02262398]
00e82720  488d0599cb1000          LEA RAX,[0xf8f2c0]
00e82727  4889cb                  MOV RBX,RCX
00e8272a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e8272f  e80c3e59ff              CALL 0x00416540
00e82734  488b18                  MOV RBX,qword ptr [RAX]
00e82737  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e8273b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e82744  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e8274d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e82752  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e8275a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e8275f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e82767  31c0                    XOR EAX,EAX
00e82769  488d3dc0b4c600          LEA RDI,[0x1aedc30]
00e82770  be01000000              MOV ESI,0x1
00e82775  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e8277a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e8277f  90                      NOP
00e82780  e89b6d5dff              CALL 0x00459520
00e82785  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e8278d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e82795  488d05044e1400          LEA RAX,[0xfc75a0]
00e8279c  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e827a4  e817d358ff              CALL 0x0040fac0
00e827a9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e827b1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e827b5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e827ba  4889c7                  MOV RDI,RAX
00e827bd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e827c5  4889ca                  MOV RDX,RCX
00e827c8  488d0dd14d1400          LEA RCX,[0xfc75a0]
00e827cf  ffd2                    CALL RDX
00e827d1  4881c4a8000000          ADD RSP,0xa8
00e827d8  5d                      POP RBP
00e827d9  c3                      RET
00e827da  4881c4a8000000          ADD RSP,0xa8
00e827e1  5d                      POP RBP
00e827e2  c3                      RET
00e827e3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e827e8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e827ed  e84ef55eff              CALL 0x00471d40
00e827f2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e827f7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e827fc  0f1f4000                NOP dword ptr [RAX]
00e82800  e9dbfdffff              JMP 0x00e825e0
