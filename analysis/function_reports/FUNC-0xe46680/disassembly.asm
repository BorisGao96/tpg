// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).freqLimitFunc
// function_id: FUNC-0xe46680
// entry: 0xe46680  body_end(excl): 0xe46e97
// instructions: 382

00e46680  4c8d6424a8              LEA R12,[RSP + -0x58]
00e46685  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e46689  0f86a5070000            JBE 0x00e46e34
00e4668f  55                      PUSH RBP
00e46690  4889e5                  MOV RBP,RSP
00e46693  4881ecd0000000          SUB RSP,0xd0
00e4669a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e466a2  4c89942440010000        MOV qword ptr [RSP + 0x140],R10
00e466aa  4c899c2448010000        MOV qword ptr [RSP + 0x148],R11
00e466b2  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e466ba  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e466c2  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00e466ca  4c898c2438010000        MOV qword ptr [RSP + 0x138],R9
00e466d2  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00e466da  4889bc2420010000        MOV qword ptr [RSP + 0x120],RDI
00e466e2  31c0                    XOR EAX,EAX
00e466e4  488d1d16672b00          LEA RBX,[0x10fce01]
00e466eb  b90f000000              MOV ECX,0xf
00e466f0  e88b2d61ff              CALL 0x00459480
00e466f5  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e466fa  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e46702  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e4670a  488d3d363e2a00          LEA RDI,[0x10ea547]
00e46711  be04000000              MOV ESI,0x4
00e46716  31c0                    XOR EAX,EAX
00e46718  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e46720  e85b2d61ff              CALL 0x00459480
00e46725  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e4672d  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e46731  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e46735  4d8b80a0000000          MOV R8,qword ptr [R8 + 0xa0]
00e4673c  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e46741  f20f10052fa7ca00        MOVSD XMM0,qword ptr [0x01af0e78]
00e46749  4889c7                  MOV RDI,RAX
00e4674c  4889de                  MOV RSI,RBX
00e4674f  4c89c8                  MOV RAX,R9
00e46752  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e4675a  41ffd0                  CALL R8
00e4675d  f20f11442468            MOVSD qword ptr [RSP + 0x68],XMM0
00e46763  31c0                    XOR EAX,EAX
00e46765  488d1d95662b00          LEA RBX,[0x10fce01]
00e4676c  b90f000000              MOV ECX,0xf
00e46771  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e46779  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e46781  e8fa2c61ff              CALL 0x00459480
00e46786  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e4678e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e46792  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e46796  4d8b8088000000          MOV R8,qword ptr [R8 + 0x88]
00e4679d  4889d9                  MOV RCX,RBX
00e467a0  4889c3                  MOV RBX,RAX
00e467a3  4c89c8                  MOV RAX,R9
00e467a6  41ffd0                  CALL R8
00e467a9  4885db                  TEST RBX,RBX
00e467ac  7555                    JNZ 0x00e46803
00e467ae  4883f8ff                CMP RAX,-0x1
00e467b2  754f                    JNZ 0x00e46803
00e467b4  31c0                    XOR EAX,EAX
00e467b6  488d1d44662b00          LEA RBX,[0x10fce01]
00e467bd  b90f000000              MOV ECX,0xf
00e467c2  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e467ca  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e467d2  e8a92c61ff              CALL 0x00459480
00e467d7  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e467df  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e467e3  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e467e7  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00e467eb  4889d9                  MOV RCX,RBX
00e467ee  48bf005847f80d000000    MOV RDI,0xdf8475800
00e467f8  4889c3                  MOV RBX,RAX
00e467fb  4c89c8                  MOV RAX,R9
00e467fe  6690                    NOP
00e46800  41ffd0                  CALL R8
00e46803  31c0                    XOR EAX,EAX
00e46805  488d1df5652b00          LEA RBX,[0x10fce01]
00e4680c  b90f000000              MOV ECX,0xf
00e46811  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e46819  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e46821  e85a2c61ff              CALL 0x00459480
00e46826  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4682e  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e46833  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e4683b  488d3d093d2a00          LEA RDI,[0x10ea54b]
00e46842  be04000000              MOV ESI,0x4
00e46847  31c0                    XOR EAX,EAX
00e46849  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e46851  e82a2c61ff              CALL 0x00459480
00e46856  f20f10442468            MOVSD XMM0,qword ptr [RSP + 0x68]
00e4685c  f2480f2cd0              CVTTSD2SI RDX,XMM0
00e46861  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e46866  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e4686e  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e46872  4d8b5010                MOV R10,qword ptr [R8 + 0x10]
00e46876  4d8b89a0000000          MOV R9,qword ptr [R9 + 0xa0]
00e4687d  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00e46885  0f57c9                  XORPS XMM1,XMM1
00e46888  f2490f2acb              CVTSI2SD XMM1,R11
00e4688d  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e46892  4889c7                  MOV RDI,RAX
00e46895  4889de                  MOV RSI,RBX
00e46898  4c89d0                  MOV RAX,R10
00e4689b  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e468a3  0f10c1                  MOVUPS XMM0,XMM1
00e468a6  41ffd1                  CALL R9
00e468a9  f20f11442458            MOVSD qword ptr [RSP + 0x58],XMM0
00e468af  31c0                    XOR EAX,EAX
00e468b1  488d1d49652b00          LEA RBX,[0x10fce01]
00e468b8  b90f000000              MOV ECX,0xf
00e468bd  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e468c5  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e468cd  e8ae2b61ff              CALL 0x00459480
00e468d2  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e468da  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e468de  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e468e2  4d8b8088000000          MOV R8,qword ptr [R8 + 0x88]
00e468e9  4889d9                  MOV RCX,RBX
00e468ec  4889c3                  MOV RBX,RAX
00e468ef  4c89c8                  MOV RAX,R9
00e468f2  41ffd0                  CALL R8
00e468f5  0f57c0                  XORPS XMM0,XMM0
00e468f8  f20f104c2468            MOVSD XMM1,qword ptr [RSP + 0x68]
00e468fe  660f2ec1                UCOMISD XMM0,XMM1
00e46902  ba00000000              MOV EDX,0x0
00e46907  4c8b442460              MOV R8,qword ptr [RSP + 0x60]
00e4690c  490f45d0                CMOVNZ RDX,R8
00e46910  490f4ad0                CMOVP RDX,R8
00e46914  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e46919  4885db                  TEST RBX,RBX
00e4691c  755a                    JNZ 0x00e46978
00e4691e  6690                    NOP
00e46920  4883f8ff                CMP RAX,-0x1
00e46924  7552                    JNZ 0x00e46978
00e46926  31c0                    XOR EAX,EAX
00e46928  488d1dd2642b00          LEA RBX,[0x10fce01]
00e4692f  b90f000000              MOV ECX,0xf
00e46934  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e4693c  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e46944  e8372b61ff              CALL 0x00459480
00e46949  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e46951  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e46955  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e46959  4d8b4038                MOV R8,qword ptr [R8 + 0x38]
00e4695d  4889d9                  MOV RCX,RBX
00e46960  48bf005847f80d000000    MOV RDI,0xdf8475800
00e4696a  4889c3                  MOV RBX,RAX
00e4696d  4c89c8                  MOV RAX,R9
00e46970  41ffd0                  CALL R8
00e46973  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e46978  4889d0                  MOV RAX,RDX
00e4697b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e46980  e81b935cff              CALL 0x0040fca0
00e46985  f20f10442458            MOVSD XMM0,qword ptr [RSP + 0x58]
00e4698b  f2480f2cc8              CVTTSD2SI RCX,XMM0
00e46990  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e46995  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e4699d  488b9a70010000          MOV RBX,qword ptr [RDX + 0x170]
00e469a4  488d3d953c0f00          LEA RDI,[0xf3a640]
00e469ab  4889c6                  MOV RSI,RAX
00e469ae  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e469b6  4989d8                  MOV R8,RBX
00e469b9  488d1d35232b00          LEA RBX,[0x10f8cf5]
00e469c0  b90b000000              MOV ECX,0xb
00e469c5  41ffd0                  CALL R8
00e469c8  f20f10442458            MOVSD XMM0,qword ptr [RSP + 0x58]
00e469ce  0f57c9                  XORPS XMM1,XMM1
00e469d1  660f2ec1                UCOMISD XMM0,XMM1
00e469d5  b800000000              MOV EAX,0x0
00e469da  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e469df  480f45c1                CMOVNZ RAX,RCX
00e469e3  480f4ac1                CMOVP RAX,RCX
00e469e7  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e469ec  e8af925cff              CALL 0x0040fca0
00e469f1  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e469f9  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e46a00  488d1df9222b00          LEA RBX,[0x10f8d00]
00e46a07  488d3d323c0f00          LEA RDI,[0xf3a640]
00e46a0e  4889c6                  MOV RSI,RAX
00e46a11  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e46a19  b90b000000              MOV ECX,0xb
00e46a1e  6690                    NOP
00e46a20  ffd2                    CALL RDX
00e46a22  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e46a2a  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e46a2f  4839d1                  CMP RCX,RDX
00e46a32  7c16                    JL 0x00e46a4a
00e46a34  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e46a3c  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e46a41  4d39c8                  CMP R8,R9
00e46a44  0f8dd5030000            JGE 0x00e46e1f
00e46a4a  31c0                    XOR EAX,EAX
00e46a4c  488d1dae632b00          LEA RBX,[0x10fce01]
00e46a53  b90f000000              MOV ECX,0xf
00e46a58  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e46a60  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e46a68  e8132a61ff              CALL 0x00459480
00e46a6d  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e46a75  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e46a7a  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e46a82  488d3dbe3a2a00          LEA RDI,[0x10ea547]
00e46a89  be04000000              MOV ESI,0x4
00e46a8e  31c0                    XOR EAX,EAX
00e46a90  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e46a98  e8e32961ff              CALL 0x00459480
00e46a9d  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e46aa5  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e46aa9  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e46aad  4d8b80a0000000          MOV R8,qword ptr [R8 + 0xa0]
00e46ab4  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e46ab9  f20f100587a4ca00        MOVSD XMM0,qword ptr [0x01af0f48]
00e46ac1  4889c7                  MOV RDI,RAX
00e46ac4  4889de                  MOV RSI,RBX
00e46ac7  4c89c8                  MOV RAX,R9
00e46aca  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e46ad2  41ffd0                  CALL R8
00e46ad5  31c0                    XOR EAX,EAX
00e46ad7  488d1d23632b00          LEA RBX,[0x10fce01]
00e46ade  b90f000000              MOV ECX,0xf
00e46ae3  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00e46aeb  488bb42428010000        MOV RSI,qword ptr [RSP + 0x128]
00e46af3  e8882961ff              CALL 0x00459480
00e46af8  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e46b00  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e46b05  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e46b0d  488d3d373a2a00          LEA RDI,[0x10ea54b]
00e46b14  be04000000              MOV ESI,0x4
00e46b19  31c0                    XOR EAX,EAX
00e46b1b  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e46b23  e8582961ff              CALL 0x00459480
00e46b28  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e46b30  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e46b34  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e46b38  4d8b80a0000000          MOV R8,qword ptr [R8 + 0xa0]
00e46b3f  4c8b8c2440010000        MOV R9,qword ptr [RSP + 0x140]
00e46b47  49f7d9                  NEG R9
00e46b4a  0f57c0                  XORPS XMM0,XMM0
00e46b4d  f2490f2ac1              CVTSI2SD XMM0,R9
00e46b52  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e46b57  4889c7                  MOV RDI,RAX
00e46b5a  4889de                  MOV RSI,RBX
00e46b5d  4889d0                  MOV RAX,RDX
00e46b60  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e46b68  41ffd0                  CALL R8
00e46b6b  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e46b73  4c8b442460              MOV R8,qword ptr [RSP + 0x60]
00e46b78  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e46b80  4c39c2                  CMP RDX,R8
00e46b83  0f8c53010000            JL 0x00e46cdc
00e46b89  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e46b91  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00e46b96  4c39c2                  CMP RDX,R8
00e46b99  0f8d80020000            JGE 0x00e46e1f
00e46b9f  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e46ba7  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e46bae  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e46bb6  488d1dadf02b00          LEA RBX,[0x1105c6a]
00e46bbd  b916000000              MOV ECX,0x16
00e46bc2  488d3df7380f00          LEA RDI,[0xf3a4c0]
00e46bc9  488d3570adca00          LEA RSI,[0x1af1940]
00e46bd0  41ffd0                  CALL R8
00e46bd3  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e46bdb  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e46be3  e8784dedff              CALL 0x00d1b960
00e46be8  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e46bed  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e46bf6  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00e46bff  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e46c04  e897905cff              CALL 0x0040fca0
00e46c09  488d15f03a0f00          LEA RDX,[0xf3a700]
00e46c10  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e46c18  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e46c20  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e46c28  e873905cff              CALL 0x0040fca0
00e46c2d  488d15cc3a0f00          LEA RDX,[0xf3a700]
00e46c34  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e46c3c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e46c44  488d053acd2c00          LEA RAX,[0x1113985]
00e46c4b  bb20000000              MOV EBX,0x20
00e46c50  488d8c24b0000000        LEA RCX,[RSP + 0xb0]
00e46c58  bf02000000              MOV EDI,0x2
00e46c5d  4889fe                  MOV RSI,RDI
00e46c60  e85b956bff              CALL 0x005001c0
00e46c65  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e46c6e  e8ad905cff              CALL 0x0040fd20
00e46c73  488d1546380f00          LEA RDX,[0xf3a4c0]
00e46c7a  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e46c82  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e46c8a  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e46c8f  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e46c98  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e46c9d  31db                    XOR EBX,EBX
00e46c9f  31c9                    XOR ECX,ECX
00e46ca1  31ff                    XOR EDI,EDI
00e46ca3  488db42490000000        LEA RSI,[RSP + 0x90]
00e46cab  41b801000000            MOV R8D,0x1
00e46cb1  4d89c1                  MOV R9,R8
00e46cb4  e807ecc8ff              CALL 0x00ad58c0
00e46cb9  b8ad010000              MOV EAX,0x1ad
00e46cbe  bbed030000              MOV EBX,0x3ed
00e46cc3  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e46ccb  488bbc2400010000        MOV RDI,qword ptr [RSP + 0x100]
00e46cd3  4881c4d0000000          ADD RSP,0xd0
00e46cda  5d                      POP RBP
00e46cdb  c3                      RET
00e46cdc  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e46ce4  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e46ceb  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e46cf3  488d1d70ef2b00          LEA RBX,[0x1105c6a]
00e46cfa  b916000000              MOV ECX,0x16
00e46cff  488d3dba370f00          LEA RDI,[0xf3a4c0]
00e46d06  488d3523acca00          LEA RSI,[0x1af1930]
00e46d0d  41ffd0                  CALL R8
00e46d10  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e46d18  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e46d20  e83b4cedff              CALL 0x00d1b960
00e46d25  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e46d2d  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e46d36  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00e46d3f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e46d44  e8578f5cff              CALL 0x0040fca0
00e46d49  488d15b0390f00          LEA RDX,[0xf3a700]
00e46d50  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e46d58  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e46d60  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e46d68  e8338f5cff              CALL 0x0040fca0
00e46d6d  488d158c390f00          LEA RDX,[0xf3a700]
00e46d74  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e46d7c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e46d84  488d0554a02c00          LEA RAX,[0x1110ddf]
00e46d8b  bb1e000000              MOV EBX,0x1e
00e46d90  488d8c24b0000000        LEA RCX,[RSP + 0xb0]
00e46d98  bf02000000              MOV EDI,0x2
00e46d9d  4889fe                  MOV RSI,RDI
00e46da0  e81b946bff              CALL 0x005001c0
00e46da5  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e46dae  e86d8f5cff              CALL 0x0040fd20
00e46db3  488d1506370f00          LEA RDX,[0xf3a4c0]
00e46dba  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e46dc2  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e46dca  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e46dcf  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e46dd8  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e46de0  31db                    XOR EBX,EBX
00e46de2  31c9                    XOR ECX,ECX
00e46de4  31ff                    XOR EDI,EDI
00e46de6  488db424a0000000        LEA RSI,[RSP + 0xa0]
00e46dee  41b801000000            MOV R8D,0x1
00e46df4  4d89c1                  MOV R9,R8
00e46df7  e8c4eac8ff              CALL 0x00ad58c0
00e46dfc  b8ad010000              MOV EAX,0x1ad
00e46e01  bbed030000              MOV EBX,0x3ed
00e46e06  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e46e0e  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00e46e16  4881c4d0000000          ADD RSP,0xd0
00e46e1d  5d                      POP RBP
00e46e1e  c3                      RET
00e46e1f  b8c8000000              MOV EAX,0xc8
00e46e24  31db                    XOR EBX,EBX
00e46e26  31c9                    XOR ECX,ECX
00e46e28  4889df                  MOV RDI,RBX
00e46e2b  4881c4d0000000          ADD RSP,0xd0
00e46e32  5d                      POP RBP
00e46e33  c3                      RET
00e46e34  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e46e39  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e46e3e  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e46e43  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e46e48  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e46e4d  4c89442458              MOV qword ptr [RSP + 0x58],R8
00e46e52  4c894c2460              MOV qword ptr [RSP + 0x60],R9
00e46e57  4c89542468              MOV qword ptr [RSP + 0x68],R10
00e46e5c  4c895c2470              MOV qword ptr [RSP + 0x70],R11
00e46e61  e87aaf62ff              CALL 0x00471de0
00e46e66  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00e46e6b  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e46e70  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e46e75  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e46e7a  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e46e7f  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e46e84  4c8b4c2460              MOV R9,qword ptr [RSP + 0x60]
00e46e89  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00e46e8e  4c8b5c2470              MOV R11,qword ptr [RSP + 0x70]
00e46e93  e9e8f7ffff              JMP 0x00e46680
