// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitProxyParam.func1
// function_id: FUNC-0xe5b8a0
// entry: 0xe5b8a0  body_end(excl): 0xe5bf84
// instructions: 346

00e5b8a0  4c8da42458ffffff        LEA R12,[RSP + -0xa8]
00e5b8a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5b8ac  0f86b4060000            JBE 0x00e5bf66
00e5b8b2  55                      PUSH RBP
00e5b8b3  4889e5                  MOV RBP,RSP
00e5b8b6  4881ec20010000          SUB RSP,0x120
00e5b8bd  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e5b8c5  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e5b8cd  488b88b0000000          MOV RCX,qword ptr [RAX + 0xb0]
00e5b8d4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e5b8d8  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e5b8e0  4889d8                  MOV RAX,RBX
00e5b8e3  ffd1                    CALL RCX
00e5b8e5  488d1d91e42900          LEA RBX,[0x10f9d7d]
00e5b8ec  b90c000000              MOV ECX,0xc
00e5b8f1  e8ca328eff              CALL 0x0073ebc0
00e5b8f6  4885db                  TEST RBX,RBX
00e5b8f9  0f8594000000            JNZ 0x00e5b993
00e5b8ff  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5b907  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00e5b90e  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5b916  ffd2                    CALL RDX
00e5b918  488d1d789d2900          LEA RBX,[0x10f5697]
00e5b91f  b908000000              MOV ECX,0x8
00e5b924  e897328eff              CALL 0x0073ebc0
00e5b929  4885db                  TEST RBX,RBX
00e5b92c  7565                    JNZ 0x00e5b993
00e5b92e  e80d71f9ff              CALL 0x00df2a40
00e5b933  0f100424                MOVUPS XMM0,xmmword ptr [RSP]
00e5b937  0f1144247c              MOVUPS xmmword ptr [RSP + 0x7c],XMM0
00e5b93c  0f1044247c              MOVUPS XMM0,xmmword ptr [RSP + 0x7c]
00e5b941  0f1144246c              MOVUPS xmmword ptr [RSP + 0x6c],XMM0
00e5b946  440f11bc248c000000      MOVUPS xmmword ptr [RSP + 0x8c],XMM15
00e5b94f  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e5b958  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e5b961  0f1044246c              MOVUPS XMM0,xmmword ptr [RSP + 0x6c]
00e5b966  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00e5b96a  488d84248c000000        LEA RAX,[RSP + 0x8c]
00e5b972  bb24000000              MOV EBX,0x24
00e5b977  4889d9                  MOV RCX,RBX
00e5b97a  e8816df9ff              CALL 0x00df2700
00e5b97f  31c0                    XOR EAX,EAX
00e5b981  488d9c248c000000        LEA RBX,[RSP + 0x8c]
00e5b989  b924000000              MOV ECX,0x24
00e5b98e  e86dde5fff              CALL 0x00459800
00e5b993  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5b998  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e5b9a0  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5b9a8  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00e5b9ac  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5b9b4  ffd2                    CALL RDX
00e5b9b6  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e5b9be  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e5b9c3  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5b9cb  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00e5b9d2  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5b9da  ffd2                    CALL RDX
00e5b9dc  488d1d6daf2900          LEA RBX,[0x10f6950]
00e5b9e3  b909000000              MOV ECX,0x9
00e5b9e8  e8d3318eff              CALL 0x0073ebc0
00e5b9ed  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e5b9f2  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e5b9fa  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5ba02  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5ba09  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5ba11  ffd2                    CALL RDX
00e5ba13  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00e5ba17  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e5ba1f  90                      NOP
00e5ba20  488d0529af2900          LEA RAX,[0x10f6950]
00e5ba27  bb09000000              MOV EBX,0x9
00e5ba2c  e8cf588eff              CALL 0x00741300
00e5ba31  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00e5ba39  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e5ba3e  488d05bb1d0f00          LEA RAX,[0xf4d800]
00e5ba45  e836695bff              CALL 0x00412380
00e5ba4a  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e5ba4f  4885c9                  TEST RCX,RCX
00e5ba52  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e5ba57  480f45d1                CMOVNZ RDX,RCX
00e5ba5b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e5ba5f  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e5ba67  488b942418010000        MOV RDX,qword ptr [RSP + 0x118]
00e5ba6f  480f45ca                CMOVNZ RCX,RDX
00e5ba73  833d66db430100          CMP dword ptr [0x022995e0],0x0
00e5ba7a  740c                    JZ 0x00e5ba88
00e5ba7c  0f1f4000                NOP dword ptr [RAX]
00e5ba80  e81b8261ff              CALL 0x00473ca0
00e5ba85  49890b                  MOV qword ptr [R11],RCX
00e5ba88  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e5ba90  488908                  MOV qword ptr [RAX],RCX
00e5ba93  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e5ba9b  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e5baa3  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e5baa8  488d05b1ce1d00          LEA RAX,[0x1038960]
00e5baaf  e8acc35bff              CALL 0x00417e60
00e5bab4  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5babc  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5bac4  833d15db430100          CMP dword ptr [0x022995e0],0x0
00e5bacb  750a                    JNZ 0x00e5bad7
00e5bacd  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5bad5  eb17                    JMP 0x00e5baee
00e5bad7  e8e48161ff              CALL 0x00473cc0
00e5badc  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5bae4  49890b                  MOV qword ptr [R11],RCX
00e5bae7  488b10                  MOV RDX,qword ptr [RAX]
00e5baea  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5baee  488908                  MOV qword ptr [RAX],RCX
00e5baf1  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5baf9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5bb00  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bb08  ffd2                    CALL RDX
00e5bb0a  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00e5bb0e  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e5bb16  90                      NOP
00e5bb17  488d055fe22900          LEA RAX,[0x10f9d7d]
00e5bb1e  bb0c000000              MOV EBX,0xc
00e5bb23  e8d8578eff              CALL 0x00741300
00e5bb28  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e5bb30  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e5bb35  488d05c41c0f00          LEA RAX,[0xf4d800]
00e5bb3c  0f1f4000                NOP dword ptr [RAX]
00e5bb40  e83b685bff              CALL 0x00412380
00e5bb45  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e5bb4a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5bb4e  833d8bda430100          CMP dword ptr [0x022995e0],0x0
00e5bb55  750b                    JNZ 0x00e5bb62
00e5bb57  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e5bb5f  90                      NOP
00e5bb60  eb10                    JMP 0x00e5bb72
00e5bb62  e8398161ff              CALL 0x00473ca0
00e5bb67  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e5bb6f  498913                  MOV qword ptr [R11],RDX
00e5bb72  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e5bb7a  488910                  MOV qword ptr [RAX],RDX
00e5bb7d  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e5bb85  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e5bb8d  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e5bb92  488d05c7cd1d00          LEA RAX,[0x1038960]
00e5bb99  e8c2c25bff              CALL 0x00417e60
00e5bb9e  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5bba6  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5bbae  833d2bda430100          CMP dword ptr [0x022995e0],0x0
00e5bbb5  750b                    JNZ 0x00e5bbc2
00e5bbb7  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e5bbbf  90                      NOP
00e5bbc0  eb17                    JMP 0x00e5bbd9
00e5bbc2  e8f98061ff              CALL 0x00473cc0
00e5bbc7  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e5bbcf  49890b                  MOV qword ptr [R11],RCX
00e5bbd2  488b10                  MOV RDX,qword ptr [RAX]
00e5bbd5  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5bbd9  488908                  MOV qword ptr [RAX],RCX
00e5bbdc  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bbe4  488b91b0000000          MOV RDX,qword ptr [RCX + 0xb0]
00e5bbeb  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bbf3  ffd2                    CALL RDX
00e5bbf5  488d1de8ef2900          LEA RBX,[0x10fabe4]
00e5bbfc  b90d000000              MOV ECX,0xd
00e5bc01  e8ba2f8eff              CALL 0x0073ebc0
00e5bc06  4883fb07                CMP RBX,0x7
00e5bc0a  7d04                    JGE 0x00e5bc10
00e5bc0c  31c9                    XOR ECX,ECX
00e5bc0e  eb30                    JMP 0x00e5bc40
00e5bc10  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e5bc15  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e5bc1d  488d1db8802900          LEA RBX,[0x10f3cdc]
00e5bc24  b907000000              MOV ECX,0x7
00e5bc29  e852bb5aff              CALL 0x00407780
00e5bc2e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e5bc33  89c1                    MOV ECX,EAX
00e5bc35  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e5bc3d  0f1f00                  NOP dword ptr [RAX]
00e5bc40  84c9                    TEST CL,CL
00e5bc42  741e                    JZ 0x00e5bc62
00e5bc44  4883fb07                CMP RBX,0x7
00e5bc48  0f8205030000            JC 0x00e5bf53
00e5bc4e  4883c3f9                ADD RBX,-0x7
00e5bc52  4889d9                  MOV RCX,RBX
00e5bc55  48f7d9                  NEG RCX
00e5bc58  48c1f93f                SAR RCX,0x3f
00e5bc5c  83e107                  AND ECX,0x7
00e5bc5f  4801c8                  ADD RAX,RCX
00e5bc62  e8b9405bff              CALL 0x0040fd20
00e5bc67  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bc6f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5bc76  488d1d66802900          LEA RBX,[0x10f3ce3]
00e5bc7d  488d3d3ce80d00          LEA RDI,[0xf3a4c0]
00e5bc84  4889c6                  MOV RSI,RAX
00e5bc87  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bc8f  b907000000              MOV ECX,0x7
00e5bc94  ffd2                    CALL RDX
00e5bc96  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bc9e  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5bca5  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bcad  ffd2                    CALL RDX
00e5bcaf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e5bcb3  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00e5bcb7  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00e5bcbb  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e5bcc3  4885d2                  TEST RDX,RDX
00e5bcc6  7504                    JNZ 0x00e5bccc
00e5bcc8  31c0                    XOR EAX,EAX
00e5bcca  eb2b                    JMP 0x00e5bcf7
00e5bccc  4889542438              MOV qword ptr [RSP + 0x38],RDX
00e5bcd1  488d040a                LEA RAX,[RDX + RCX*0x1]
00e5bcd5  488d40ff                LEA RAX,[RAX + -0x1]
00e5bcd9  488d1d0451c900          LEA RBX,[0x1af0de4]
00e5bce0  b901000000              MOV ECX,0x1
00e5bce5  e896ba5aff              CALL 0x00407780
00e5bcea  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5bcf2  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e5bcf7  84c0                    TEST AL,AL
00e5bcf9  740f                    JZ 0x00e5bd0a
00e5bcfb  488d72ff                LEA RSI,[RDX + -0x1]
00e5bcff  90                      NOP
00e5bd00  4839f2                  CMP RDX,RSI
00e5bd03  7308                    JNC 0x00e5bd0d
00e5bd05  e941020000              JMP 0x00e5bf4b
00e5bd0a  4889d6                  MOV RSI,RDX
00e5bd0d  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e5bd12  488d0547051300          LEA RAX,[0xf8c260]
00e5bd19  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e5bd21  4889f7                  MOV RDI,RSI
00e5bd24  e857bd5bff              CALL 0x00417a80
00e5bd29  488b10                  MOV RDX,qword ptr [RAX]
00e5bd2c  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e5bd30  84db                    TEST BL,BL
00e5bd32  756c                    JNZ 0x00e5bda0
00e5bd34  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bd3c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5bd43  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bd4b  ffd2                    CALL RDX
00e5bd4d  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00e5bd51  e8aa3673ff              CALL 0x0058f400
00e5bd56  488d1d1a992900          LEA RBX,[0x10f5677]
00e5bd5d  b908000000              MOV ECX,0x8
00e5bd62  e8991e73ff              CALL 0x0058dc00
00e5bd67  4885db                  TEST RBX,RBX
00e5bd6a  752e                    JNZ 0x00e5bd9a
00e5bd6c  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bd74  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5bd7b  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bd83  ffd2                    CALL RDX
00e5bd85  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00e5bd89  488d1def982900          LEA RBX,[0x10f567f]
00e5bd90  b908000000              MOV ECX,0x8
00e5bd95  e8262e8eff              CALL 0x0073ebc0
00e5bd9a  4889de                  MOV RSI,RBX
00e5bd9d  4889c2                  MOV RDX,RAX
00e5bda0  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00e5bda5  4883f90d                CMP RCX,0xd
00e5bda9  7562                    JNZ 0x00e5be0d
00e5bdab  48b92f76312f616c6c73    MOV RCX,0x736c6c612f31762f
00e5bdb5  488bbc24b8000000        MOV RDI,qword ptr [RSP + 0xb8]
00e5bdbd  0f1f00                  NOP dword ptr [RAX]
00e5bdc0  48390f                  CMP qword ptr [RDI],RCX
00e5bdc3  7548                    JNZ 0x00e5be0d
00e5bdc5  817f0865617263          CMP dword ptr [RDI + 0x8],0x63726165
00e5bdcc  753f                    JNZ 0x00e5be0d
00e5bdce  807f0c68                CMP byte ptr [RDI + 0xc],0x68
00e5bdd2  7539                    JNZ 0x00e5be0d
00e5bdd4  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5bddc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5bde3  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5bdeb  ffd2                    CALL RDX
00e5bded  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00e5bdf1  e80a3673ff              CALL 0x0058f400
00e5bdf6  488d1d5ee72800          LEA RBX,[0x10ea55b]
00e5bdfd  b904000000              MOV ECX,0x4
00e5be02  e8f91d73ff              CALL 0x0058dc00
00e5be07  4889de                  MOV RSI,RBX
00e5be0a  4889c2                  MOV RDX,RAX
00e5be0d  4885f6                  TEST RSI,RSI
00e5be10  0f842c010000            JZ 0x00e5bf42
00e5be16  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e5be1b  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e5be23  4889d0                  MOV RAX,RDX
00e5be26  4889f3                  MOV RBX,RSI
00e5be29  e8f23e5bff              CALL 0x0040fd20
00e5be2e  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5be36  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5be3d  488d1d7e302900          LEA RBX,[0x10eeec2]
00e5be44  488d3d75e60d00          LEA RDI,[0xf3a4c0]
00e5be4b  4889c6                  MOV RSI,RAX
00e5be4e  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5be56  b905000000              MOV ECX,0x5
00e5be5b  ffd2                    CALL RDX
00e5be5d  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e5be65  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00e5be6c  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00e5be74  ffd1                    CALL RCX
00e5be76  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00e5be7a  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e5be82  90                      NOP
00e5be83  488d05f5972900          LEA RAX,[0x10f567f]
00e5be8a  bb08000000              MOV EBX,0x8
00e5be8f  e86c548eff              CALL 0x00741300
00e5be94  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e5be9c  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e5bea1  488d0558190f00          LEA RAX,[0xf4d800]
00e5bea8  e8d3645bff              CALL 0x00412380
00e5bead  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e5beb2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5beb6  833d23d7430100          CMP dword ptr [0x022995e0],0x0
00e5bebd  750a                    JNZ 0x00e5bec9
00e5bebf  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e5bec7  eb10                    JMP 0x00e5bed9
00e5bec9  e8d27d61ff              CALL 0x00473ca0
00e5bece  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e5bed6  498913                  MOV qword ptr [R11],RDX
00e5bed9  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e5bee1  488910                  MOV qword ptr [RAX],RDX
00e5bee4  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e5beec  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e5bef4  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e5bef9  488d0560ca1d00          LEA RAX,[0x1038960]
00e5bf00  e85bbf5bff              CALL 0x00417e60
00e5bf05  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5bf0d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5bf15  833dc4d6430100          CMP dword ptr [0x022995e0],0x0
00e5bf1c  750a                    JNZ 0x00e5bf28
00e5bf1e  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e5bf26  eb17                    JMP 0x00e5bf3f
00e5bf28  e8937d61ff              CALL 0x00473cc0
00e5bf2d  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e5bf35  49890b                  MOV qword ptr [R11],RCX
00e5bf38  488b10                  MOV RDX,qword ptr [RAX]
00e5bf3b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5bf3f  488908                  MOV qword ptr [RAX],RCX
00e5bf42  4881c420010000          ADD RSP,0x120
00e5bf49  5d                      POP RBP
00e5bf4a  c3                      RET
00e5bf4b  4889f1                  MOV RCX,RSI
00e5bf4e  e84d8161ff              CALL 0x004740a0
00e5bf53  b807000000              MOV EAX,0x7
00e5bf58  4889d9                  MOV RCX,RBX
00e5bf5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5bf60  e8bb8161ff              CALL 0x00474120
00e5bf66  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5bf6b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5bf70  e8cb5d61ff              CALL 0x00471d40
00e5bf75  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5bf7a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5bf7f  90                      NOP
00e5bf80  e91bf9ffff              JMP 0x00e5b8a0
