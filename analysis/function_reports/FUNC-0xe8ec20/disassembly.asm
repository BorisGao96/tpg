// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessRetrieval.func1
// function_id: FUNC-0xe8ec20
// entry: 0xe8ec20  body_end(excl): 0xe8ee96
// instructions: 122

00e8ec20  4c8d6424c8              LEA R12,[RSP + -0x38]
00e8ec25  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8ec29  0f864a020000            JBE 0x00e8ee79
00e8ec2f  55                      PUSH RBP
00e8ec30  4889e5                  MOV RBP,RSP
00e8ec33  4881ecb0000000          SUB RSP,0xb0
00e8ec3a  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e8ec42  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e8ec4a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e8ec4e  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e8ec53  e8a89664ff              CALL 0x004d8300
00e8ec58  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e8ec60  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e8ec65  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e8ec6a  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e8ec6f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e8ec77  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e8ec7f  90                      NOP
00e8ec80  e81b020000              CALL 0x00e8eea0
00e8ec85  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e8ec8a  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e8ec8f  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00e8ec94  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e8ec99  e8629664ff              CALL 0x004d8300
00e8ec9e  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00e8eca3  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00e8eca8  4c8b842488000000        MOV R8,qword ptr [RSP + 0x88]
00e8ecb0  e88b8f64ff              CALL 0x004d7c40
00e8ecb5  4889c1                  MOV RCX,RAX
00e8ecb8  48c1f83f                SAR RAX,0x3f
00e8ecbc  4889c2                  MOV RDX,RAX
00e8ecbf  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e8ecc9  4889d3                  MOV RBX,RDX
00e8eccc  48f7e9                  IMUL RCX
00e8eccf  48c1fa12                SAR RDX,0x12
00e8ecd3  4829da                  SUB RDX,RBX
00e8ecd6  4889d0                  MOV RAX,RDX
00e8ecd9  e8c20f58ff              CALL 0x0040fca0
00e8ecde  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e8ece6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e8eced  488d1d68702700          LEA RBX,[0x1105d5c]
00e8ecf4  488d3d05ba0a00          LEA RDI,[0xf3a700]
00e8ecfb  4889c6                  MOV RSI,RAX
00e8ecfe  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e8ed06  b916000000              MOV ECX,0x16
00e8ed0b  ffd2                    CALL RDX
00e8ed0d  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e8ed12  483dc8000000            CMP RAX,0xc8
00e8ed18  0f8452010000            JZ 0x00e8ee70
00e8ed1e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e8ed26  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e8ed2d  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e8ed35  ffd2                    CALL RDX
00e8ed37  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8ed3b  4889d8                  MOV RAX,RBX
00e8ed3e  6690                    NOP
00e8ed40  ffd1                    CALL RCX
00e8ed42  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e8ed47  90                      NOP
00e8ed48  bb0c000000              MOV EBX,0xc
00e8ed4d  488d0549ae2600          LEA RAX,[0x10f9b9d]
00e8ed54  e8a7258bff              CALL 0x00741300
00e8ed59  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e8ed61  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e8ed66  488d0593ea0b00          LEA RAX,[0xf4d800]
00e8ed6d  e80e3658ff              CALL 0x00412380
00e8ed72  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e8ed77  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e8ed7f  488d0d88352800          LEA RCX,[0x111230e]
00e8ed86  488908                  MOV qword ptr [RAX],RCX
00e8ed89  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e8ed8e  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e8ed96  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e8ed9b  488d05be9b1a00          LEA RAX,[0x1038960]
00e8eda2  e8b99058ff              CALL 0x00417e60
00e8eda7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8edaf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e8edb7  833d22a8400100          CMP dword ptr [0x022995e0],0x0
00e8edbe  6690                    NOP
00e8edc0  7507                    JNZ 0x00e8edc9
00e8edc2  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e8edc7  eb14                    JMP 0x00e8eddd
00e8edc9  e8f24e5eff              CALL 0x00473cc0
00e8edce  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e8edd3  49890b                  MOV qword ptr [R11],RCX
00e8edd6  488b10                  MOV RDX,qword ptr [RAX]
00e8edd9  49895308                MOV qword ptr [R11 + 0x8],RDX
00e8eddd  488908                  MOV qword ptr [RAX],RCX
00e8ede0  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e8ede5  bb0a000000              MOV EBX,0xa
00e8edea  e871e35fff              CALL 0x0048d160
00e8edef  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e8edf8  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e8ee01  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8ee09  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00e8ee11  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e8ee16  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e8ee1e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8ee23  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e8ee2b  488d056e871300          LEA RAX,[0xfc75a0]
00e8ee32  488d9c2490000000        LEA RBX,[RSP + 0x90]
00e8ee3a  e8810c58ff              CALL 0x0040fac0
00e8ee3f  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e8ee47  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e8ee4b  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e8ee50  4889c7                  MOV RDI,RAX
00e8ee53  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e8ee5b  4889ca                  MOV RDX,RCX
00e8ee5e  488d0d3b871300          LEA RCX,[0xfc75a0]
00e8ee65  ffd2                    CALL RDX
00e8ee67  4881c4b0000000          ADD RSP,0xb0
00e8ee6e  5d                      POP RBP
00e8ee6f  c3                      RET
00e8ee70  4881c4b0000000          ADD RSP,0xb0
00e8ee77  5d                      POP RBP
00e8ee78  c3                      RET
00e8ee79  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e8ee7e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8ee83  e8b82e5eff              CALL 0x00471d40
00e8ee88  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e8ee8d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8ee92  e989fdffff              JMP 0x00e8ec20
