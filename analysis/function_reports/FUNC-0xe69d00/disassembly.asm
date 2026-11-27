// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesInfer.func1
// function_id: FUNC-0xe69d00
// entry: 0xe69d00  body_end(excl): 0xe69f24
// instructions: 109

00e69d00  4c8d6424d0              LEA R12,[RSP + -0x30]
00e69d05  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e69d09  0f86f4010000            JBE 0x00e69f03
00e69d0f  55                      PUSH RBP
00e69d10  4889e5                  MOV RBP,RSP
00e69d13  4881eca8000000          SUB RSP,0xa8
00e69d1a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e69d22  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e69d2a  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e69d2e  4889d9                  MOV RCX,RBX
00e69d31  4889c3                  MOV RBX,RAX
00e69d34  4889d0                  MOV RAX,RDX
00e69d37  e824810000              CALL 0x00e71e60
00e69d3c  0f1f4000                NOP dword ptr [RAX]
00e69d40  483dc8000000            CMP RAX,0xc8
00e69d46  0f84ae010000            JZ 0x00e69efa
00e69d4c  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e69d51  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e69d56  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e69d5b  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e69d60  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69d68  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e69d6f  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69d77  ffd2                    CALL RDX
00e69d79  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e69d7d  4889d8                  MOV RAX,RBX
00e69d80  ffd1                    CALL RCX
00e69d82  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e69d87  90                      NOP
00e69d88  bb0c000000              MOV EBX,0xc
00e69d8d  488d0509fe2800          LEA RAX,[0x10f9b9d]
00e69d94  e867758dff              CALL 0x00741300
00e69d99  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e69da1  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e69da6  488d05533a0e00          LEA RAX,[0xf4d800]
00e69dad  e8ce855aff              CALL 0x00412380
00e69db2  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e69db7  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e69dbf  488d0d48852a00          LEA RCX,[0x111230e]
00e69dc6  488908                  MOV qword ptr [RAX],RCX
00e69dc9  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e69dce  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e69dd6  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e69ddb  488d057eeb1c00          LEA RAX,[0x1038960]
00e69de2  e879e05aff              CALL 0x00417e60
00e69de7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e69def  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e69df7  833de2f7420100          CMP dword ptr [0x022995e0],0x0
00e69dfe  6690                    NOP
00e69e00  7507                    JNZ 0x00e69e09
00e69e02  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69e07  eb14                    JMP 0x00e69e1d
00e69e09  e8b29e60ff              CALL 0x00473cc0
00e69e0e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e69e13  49890b                  MOV qword ptr [R11],RCX
00e69e16  488b10                  MOV RDX,qword ptr [RAX]
00e69e19  49895308                MOV qword ptr [R11 + 0x8],RDX
00e69e1d  488908                  MOV qword ptr [RAX],RCX
00e69e20  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e69e25  bb0a000000              MOV EBX,0xa
00e69e2a  e8313362ff              CALL 0x0048d160
00e69e2f  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e69e34  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e69e39  488b0d58853f01          MOV RCX,qword ptr [0x02262398]
00e69e40  488d0579541200          LEA RAX,[0xf8f2c0]
00e69e47  4889cb                  MOV RBX,RCX
00e69e4a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e69e4f  e8ecc65aff              CALL 0x00416540
00e69e54  488b18                  MOV RBX,qword ptr [RAX]
00e69e57  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e69e5b  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e69e64  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e69e6d  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e69e72  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e69e7a  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e69e7f  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e69e87  31c0                    XOR EAX,EAX
00e69e89  488d3da03dc800          LEA RDI,[0x1aedc30]
00e69e90  be01000000              MOV ESI,0x1
00e69e95  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e69e9a  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00e69e9f  90                      NOP
00e69ea0  e87bf65eff              CALL 0x00459520
00e69ea5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e69ead  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00e69eb5  488d05e4d61500          LEA RAX,[0xfc75a0]
00e69ebc  488d9c2488000000        LEA RBX,[RSP + 0x88]
00e69ec4  e8f75b5aff              CALL 0x0040fac0
00e69ec9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e69ed1  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e69ed5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e69eda  4889c7                  MOV RDI,RAX
00e69edd  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e69ee5  4889ca                  MOV RDX,RCX
00e69ee8  488d0db1d61500          LEA RCX,[0xfc75a0]
00e69eef  ffd2                    CALL RDX
00e69ef1  4881c4a8000000          ADD RSP,0xa8
00e69ef8  5d                      POP RBP
00e69ef9  c3                      RET
00e69efa  4881c4a8000000          ADD RSP,0xa8
00e69f01  5d                      POP RBP
00e69f02  c3                      RET
00e69f03  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69f08  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e69f0d  e82e7e60ff              CALL 0x00471d40
00e69f12  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69f17  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e69f1c  0f1f4000                NOP dword ptr [RAX]
00e69f20  e9dbfdffff              JMP 0x00e69d00
