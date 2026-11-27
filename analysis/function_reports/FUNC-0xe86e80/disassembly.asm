// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkProxyModelPermission
// function_id: FUNC-0xe86e80
// entry: 0xe86e80  body_end(excl): 0xe872ed
// instructions: 217

00e86e80  4c8da42450feffff        LEA R12,[RSP + -0x1b0]
00e86e88  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e86e8c  0f8634040000            JBE 0x00e872c6
00e86e92  55                      PUSH RBP
00e86e93  4889e5                  MOV RBP,RSP
00e86e96  4881ec28020000          SUB RSP,0x228
00e86e9d  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00e86ea5  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e86ead  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e86eb5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e86ebc  4889c8                  MOV RAX,RCX
00e86ebf  90                      NOP
00e86ec0  ffd2                    CALL RDX
00e86ec2  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e86eca  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00e86ece  488d1daae72600          LEA RBX,[0x10f567f]
00e86ed5  4889c8                  MOV RAX,RCX
00e86ed8  b908000000              MOV ECX,0x8
00e86edd  0f1f00                  NOP dword ptr [RAX]
00e86ee0  e8db7c8bff              CALL 0x0073ebc0
00e86ee5  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e86eed  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e86ef5  e886d868ff              CALL 0x00514780
00e86efa  4885db                  TEST RBX,RBX
00e86efd  7415                    JZ 0x00e86f14
00e86eff  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e86f07  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e86f0f  e92c010000              JMP 0x00e87040
00e86f14  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e86f1c  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e86f20  e8db8470ff              CALL 0x0058f400
00e86f25  488d1d4be72600          LEA RBX,[0x10f5677]
00e86f2c  b908000000              MOV ECX,0x8
00e86f31  e8ca6c70ff              CALL 0x0058dc00
00e86f36  4885db                  TEST RBX,RBX
00e86f39  0f8401010000            JZ 0x00e87040
00e86f3f  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e86f47  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e86f4f  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e86f57  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00e86f5b  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e86f63  90                      NOP
00e86f64  488d0514e72600          LEA RAX,[0x10f567f]
00e86f6b  bb08000000              MOV EBX,0x8
00e86f70  e88ba38bff              CALL 0x00741300
00e86f75  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e86f7d  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e86f85  488d0574680c00          LEA RAX,[0xf4d800]
00e86f8c  e8efb358ff              CALL 0x00412380
00e86f91  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e86f99  48894808                MOV qword ptr [RAX + 0x8],RCX
00e86f9d  833d3c26410100          CMP dword ptr [0x022995e0],0x0
00e86fa4  750a                    JNZ 0x00e86fb0
00e86fa6  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e86fae  eb10                    JMP 0x00e86fc0
00e86fb0  e8ebcc5eff              CALL 0x00473ca0
00e86fb5  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e86fbd  498913                  MOV qword ptr [R11],RDX
00e86fc0  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e86fc8  488910                  MOV qword ptr [RAX],RDX
00e86fcb  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e86fd3  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e86fdb  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00e86fe3  488d0576191b00          LEA RAX,[0x1038960]
00e86fea  e8710e59ff              CALL 0x00417e60
00e86fef  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e86ff7  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e86fff  833dda25410100          CMP dword ptr [0x022995e0],0x0
00e87006  750a                    JNZ 0x00e87012
00e87008  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e87010  eb17                    JMP 0x00e87029
00e87012  e8a9cc5eff              CALL 0x00473cc0
00e87017  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e8701f  498913                  MOV qword ptr [R11],RDX
00e87022  488b30                  MOV RSI,qword ptr [RAX]
00e87025  49897308                MOV qword ptr [R11 + 0x8],RSI
00e87029  488910                  MOV qword ptr [RAX],RDX
00e8702c  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e87034  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e8703c  0f1f4000                NOP dword ptr [RAX]
00e87040  4885db                  TEST RBX,RBX
00e87043  0f844b010000            JZ 0x00e87194
00e87049  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e87051  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e87059  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e87061  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e87069  e8b23ae9ff              CALL 0x00d1ab20
00e8706e  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e87077  488dbc24a8010000        LEA RDI,[RSP + 0x1a8]
00e8707f  90                      NOP
00e87080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87085  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8708a  e8f3d25eff              CALL 0x00474382
00e8708f  488b6d00                MOV RBP,qword ptr [RBP]
00e87093  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e8709b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e8709f  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00e870a3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e870a7  4889c7                  MOV RDI,RAX
00e870aa  4889de                  MOV RSI,RBX
00e870ad  4889c8                  MOV RAX,RCX
00e870b0  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00e870b8  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e870c0  ffd2                    CALL RDX
00e870c2  488b1424                MOV RDX,qword ptr [RSP]
00e870c6  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e870ce  488dbc24a8010000        LEA RDI,[RSP + 0x1a8]
00e870d6  488d742408              LEA RSI,[RSP + 0x8]
00e870db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e870e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e870e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e870ea  e8e1d55eff              CALL 0x004746d0
00e870ef  488b6d00                MOV RBP,qword ptr [RBP]
00e870f3  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e870fb  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00e87103  488dbc2420010000        LEA RDI,[RSP + 0x120]
00e8710b  488db424a8010000        LEA RSI,[RSP + 0x1a8]
00e87113  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8711c  0f1f4000                NOP dword ptr [RAX]
00e87120  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e87125  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8712a  e8a1d55eff              CALL 0x004746d0
00e8712f  488b6d00                MOV RBP,qword ptr [RBP]
00e87133  4885c0                  TEST RAX,RAX
00e87136  7524                    JNZ 0x00e8715c
00e87138  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e87140  488bb42450010000        MOV RSI,qword ptr [RSP + 0x150]
00e87148  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e87150  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e87158  31c0                    XOR EAX,EAX
00e8715a  eb54                    JMP 0x00e871b0
00e8715c  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e87164  488b1d2db23d01          MOV RBX,qword ptr [0x02262398]
00e8716b  488d054e811000          LEA RAX,[0xf8f2c0]
00e87172  e8c9f358ff              CALL 0x00416540
00e87177  488b08                  MOV RCX,qword ptr [RAX]
00e8717a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e8717e  b8f4010000              MOV EAX,0x1f4
00e87183  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e8718b  4881c428020000          ADD RSP,0x228
00e87192  5d                      POP RBP
00e87193  c3                      RET
00e87194  b8c8000000              MOV EAX,0xc8
00e87199  31db                    XOR EBX,EBX
00e8719b  31c9                    XOR ECX,ECX
00e8719d  4889df                  MOV RDI,RBX
00e871a0  4881c428020000          ADD RSP,0x228
00e871a7  5d                      POP RBP
00e871a8  c3                      RET
00e871a9  4883c220                ADD RDX,0x20
00e871ad  48ffc0                  INC RAX
00e871b0  4839f0                  CMP RAX,RSI
00e871b3  7d62                    JGE 0x00e87217
00e871b5  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e871b9  75ee                    JNZ 0x00e871a9
00e871bb  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e871c3  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00e871cb  488b1a                  MOV RBX,qword ptr [RDX]
00e871ce  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e871d6  e8a50558ff              CALL 0x00407780
00e871db  84c0                    TEST AL,AL
00e871dd  7523                    JNZ 0x00e87202
00e871df  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e871e7  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e871ef  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e871f7  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e871ff  90                      NOP
00e87200  eba7                    JMP 0x00e871a9
00e87202  b8c8000000              MOV EAX,0xc8
00e87207  31db                    XOR EBX,EBX
00e87209  31c9                    XOR ECX,ECX
00e8720b  4889df                  MOV RDI,RBX
00e8720e  4881c428020000          ADD RSP,0x228
00e87215  5d                      POP RBP
00e87216  c3                      RET
00e87217  488d0502510c00          LEA RAX,[0xf4c320]
00e8721e  6690                    NOP
00e87220  e85bb158ff              CALL 0x00412380
00e87225  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e8722d  488d0d8c320b00          LEA RCX,[0xf3a4c0]
00e87234  488908                  MOV qword ptr [RAX],RCX
00e87237  488d15f2a7c600          LEA RDX,[0x1af1a30]
00e8723e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e87242  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e8724a  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e87252  e8c98a58ff              CALL 0x0040fd20
00e87257  488d0d62320b00          LEA RCX,[0xf3a4c0]
00e8725e  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e87266  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8726a  833d6f23410100          CMP dword ptr [0x022995e0],0x0
00e87271  7410                    JZ 0x00e87283
00e87273  e848ca5eff              CALL 0x00473cc0
00e87278  498903                  MOV qword ptr [R11],RAX
00e8727b  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e8727f  4d894308                MOV qword ptr [R11 + 0x8],R8
00e87283  48894218                MOV qword ptr [RDX + 0x18],RAX
00e87287  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e8728f  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00e87297  4889d1                  MOV RCX,RDX
00e8729a  bf02000000              MOV EDI,0x2
00e8729f  4889fe                  MOV RSI,RDI
00e872a2  e8f94be9ff              CALL 0x00d1bea0
00e872a7  b890010000              MOV EAX,0x190
00e872ac  bbe9030000              MOV EBX,0x3e9
00e872b1  488d0dddd72700          LEA RCX,[0x1104a95]
00e872b8  bf15000000              MOV EDI,0x15
00e872bd  4881c428020000          ADD RSP,0x228
00e872c4  5d                      POP RBP
00e872c5  c3                      RET
00e872c6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e872cb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e872d0  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e872d5  e806ab5eff              CALL 0x00471de0
00e872da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e872df  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e872e4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e872e9  e992fbffff              JMP 0x00e86e80
