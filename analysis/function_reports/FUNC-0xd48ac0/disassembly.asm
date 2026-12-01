// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveForm
// function_id: FUNC-0xd48ac0
// entry: 0xd48ac0  body_end(excl): 0xd49145
// instructions: 373

00d48ac0  4c8d6424d8              LEA R12,[RSP + -0x28]
00d48ac5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d48ac9  0f8613060000            JBE 0x00d490e2
00d48acf  55                      PUSH RBP
00d48ad0  4889e5                  MOV RBP,RSP
00d48ad3  4881eca0000000          SUB RSP,0xa0
00d48ada  4c898c24f0000000        MOV qword ptr [RSP + 0xf0],R9
00d48ae2  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00d48aea  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00d48af2  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d48afa  4889bc24d8000000        MOV qword ptr [RSP + 0xd8],RDI
00d48b02  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00d48b0a  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d48b12  4c89c8                  MOV RAX,R9
00d48b15  4c89d3                  MOV RBX,R10
00d48b18  4c89d9                  MOV RCX,R11
00d48b1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d48b20  e89b726cff              CALL 0x0040fdc0
00d48b25  4889c3                  MOV RBX,RAX
00d48b28  488d05b1121e00          LEA RAX,[0xf29de0]
00d48b2f  e82c917dff              CALL 0x00521c60
00d48b34  4885ff                  TEST RDI,RDI
00d48b37  0f8594050000            JNZ 0x00d490d1
00d48b3d  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d48b42  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d48b47  e894a26cff              CALL 0x00412de0
00d48b4c  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d48b54  90                      NOP
00d48b55  4889c3                  MOV RBX,RAX
00d48b58  488d0de10d3a00          LEA RCX,[0x10e9940]
00d48b5f  bf03000000              MOV EDI,0x3
00d48b64  488d05551e3000          LEA RAX,[0x104a9c0]
00d48b6b  e8f0f26cff              CALL 0x00417e60
00d48b70  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48b74  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48b78  48ffc3                  INC RBX
00d48b7b  488b10                  MOV RDX,qword ptr [RAX]
00d48b7e  6690                    NOP
00d48b80  4839d9                  CMP RCX,RBX
00d48b83  7350                    JNC 0x00d48bd5
00d48b85  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d48b8d  4889d0                  MOV RAX,RDX
00d48b90  bf01000000              MOV EDI,0x1
00d48b95  488d3524191f00          LEA RSI,[0xf3a4c0]
00d48b9c  0f1f4000                NOP dword ptr [RAX]
00d48ba0  e83bcb70ff              CALL 0x004556e0
00d48ba5  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d48bad  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48bb1  833d280a550100          CMP dword ptr [0x022995e0],0x0
00d48bb8  740f                    JZ 0x00d48bc9
00d48bba  e801b172ff              CALL 0x00473cc0
00d48bbf  498903                  MOV qword ptr [R11],RAX
00d48bc2  488b32                  MOV RSI,qword ptr [RDX]
00d48bc5  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48bc9  488902                  MOV qword ptr [RDX],RAX
00d48bcc  4889c1                  MOV RCX,RAX
00d48bcf  4889d0                  MOV RAX,RDX
00d48bd2  4889ca                  MOV RDX,RCX
00d48bd5  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48bd9  488d73ff                LEA RSI,[RBX + -0x1]
00d48bdd  48c1e604                SHL RSI,0x4
00d48be1  4c8b8424c8000000        MOV R8,qword ptr [RSP + 0xc8]
00d48be9  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d48bee  833deb09550100          CMP dword ptr [0x022995e0],0x0
00d48bf5  750b                    JNZ 0x00d48c02
00d48bf7  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00d48bff  90                      NOP
00d48c00  eb18                    JMP 0x00d48c1a
00d48c02  e8b9b072ff              CALL 0x00473cc0
00d48c07  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00d48c0f  4d8903                  MOV qword ptr [R11],R8
00d48c12  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d48c16  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d48c1a  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d48c1e  90                      NOP
00d48c1f  488d059a1d3000          LEA RAX,[0x104a9c0]
00d48c26  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d48c2e  488d0d2ac83a00          LEA RCX,[0x10f545f]
00d48c35  bf08000000              MOV EDI,0x8
00d48c3a  e821f26cff              CALL 0x00417e60
00d48c3f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48c43  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48c47  48ffc3                  INC RBX
00d48c4a  488b10                  MOV RDX,qword ptr [RAX]
00d48c4d  4839d9                  CMP RCX,RBX
00d48c50  734c                    JNC 0x00d48c9e
00d48c52  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d48c5a  4889d0                  MOV RAX,RDX
00d48c5d  bf01000000              MOV EDI,0x1
00d48c62  488d3557181f00          LEA RSI,[0xf3a4c0]
00d48c69  e872ca70ff              CALL 0x004556e0
00d48c6e  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d48c76  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48c7a  833d5f09550100          CMP dword ptr [0x022995e0],0x0
00d48c81  740f                    JZ 0x00d48c92
00d48c83  e838b072ff              CALL 0x00473cc0
00d48c88  498903                  MOV qword ptr [R11],RAX
00d48c8b  488b32                  MOV RSI,qword ptr [RDX]
00d48c8e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48c92  488902                  MOV qword ptr [RDX],RAX
00d48c95  4889c1                  MOV RCX,RAX
00d48c98  4889d0                  MOV RAX,RDX
00d48c9b  4889ca                  MOV RDX,RCX
00d48c9e  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48ca2  488d73ff                LEA RSI,[RBX + -0x1]
00d48ca6  48c1e604                SHL RSI,0x4
00d48caa  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00d48cb2  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d48cb7  833d2209550100          CMP dword ptr [0x022995e0],0x0
00d48cbe  6690                    NOP
00d48cc0  750a                    JNZ 0x00d48ccc
00d48cc2  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00d48cca  eb18                    JMP 0x00d48ce4
00d48ccc  e8efaf72ff              CALL 0x00473cc0
00d48cd1  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00d48cd9  4d8903                  MOV qword ptr [R11],R8
00d48cdc  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d48ce0  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d48ce4  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d48ce8  90                      NOP
00d48ce9  488d05d01c3000          LEA RAX,[0x104a9c0]
00d48cf0  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d48cf8  488d0de1b53a00          LEA RCX,[0x10f42e0]
00d48cff  bf07000000              MOV EDI,0x7
00d48d04  e857f16cff              CALL 0x00417e60
00d48d09  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48d0d  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48d11  48ffc3                  INC RBX
00d48d14  488b10                  MOV RDX,qword ptr [RAX]
00d48d17  4839d9                  CMP RCX,RBX
00d48d1a  734c                    JNC 0x00d48d68
00d48d1c  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d48d24  4889d0                  MOV RAX,RDX
00d48d27  bf01000000              MOV EDI,0x1
00d48d2c  488d358d171f00          LEA RSI,[0xf3a4c0]
00d48d33  e8a8c970ff              CALL 0x004556e0
00d48d38  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d48d40  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48d44  833d9508550100          CMP dword ptr [0x022995e0],0x0
00d48d4b  740f                    JZ 0x00d48d5c
00d48d4d  e86eaf72ff              CALL 0x00473cc0
00d48d52  498903                  MOV qword ptr [R11],RAX
00d48d55  488b32                  MOV RSI,qword ptr [RDX]
00d48d58  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48d5c  488902                  MOV qword ptr [RDX],RAX
00d48d5f  4889c1                  MOV RCX,RAX
00d48d62  4889d0                  MOV RAX,RDX
00d48d65  4889ca                  MOV RDX,RCX
00d48d68  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48d6c  488d73ff                LEA RSI,[RBX + -0x1]
00d48d70  48c1e604                SHL RSI,0x4
00d48d74  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00d48d7c  48897c3208              MOV qword ptr [RDX + RSI*0x1 + 0x8],RDI
00d48d81  833d5808550100          CMP dword ptr [0x022995e0],0x0
00d48d88  750a                    JNZ 0x00d48d94
00d48d8a  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00d48d92  eb18                    JMP 0x00d48dac
00d48d94  e827af72ff              CALL 0x00473cc0
00d48d99  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00d48da1  49893b                  MOV qword ptr [R11],RDI
00d48da4  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d48da8  4d894308                MOV qword ptr [R11 + 0x8],R8
00d48dac  48893c32                MOV qword ptr [RDX + RSI*0x1],RDI
00d48db0  31c0                    XOR EAX,EAX
00d48db2  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d48db7  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d48dbc  0f1f4000                NOP dword ptr [RAX]
00d48dc0  e83b0a71ff              CALL 0x00459800
00d48dc5  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d48dca  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d48dcf  488d0da3193b00          LEA RCX,[0x10fa779]
00d48dd6  bf0c000000              MOV EDI,0xc
00d48ddb  488d05de1b3000          LEA RAX,[0x104a9c0]
00d48de2  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d48dea  e871f06cff              CALL 0x00417e60
00d48def  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48df3  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48df7  48ffc3                  INC RBX
00d48dfa  488b10                  MOV RDX,qword ptr [RAX]
00d48dfd  0f1f00                  NOP dword ptr [RAX]
00d48e00  4839d9                  CMP RCX,RBX
00d48e03  7346                    JNC 0x00d48e4b
00d48e05  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d48e0a  4889d0                  MOV RAX,RDX
00d48e0d  bf01000000              MOV EDI,0x1
00d48e12  488d35a7161f00          LEA RSI,[0xf3a4c0]
00d48e19  e8c2c870ff              CALL 0x004556e0
00d48e1e  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d48e23  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48e27  833db207550100          CMP dword ptr [0x022995e0],0x0
00d48e2e  740f                    JZ 0x00d48e3f
00d48e30  e88bae72ff              CALL 0x00473cc0
00d48e35  498903                  MOV qword ptr [R11],RAX
00d48e38  488b32                  MOV RSI,qword ptr [RDX]
00d48e3b  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48e3f  488902                  MOV qword ptr [RDX],RAX
00d48e42  4889c1                  MOV RCX,RAX
00d48e45  4889d0                  MOV RAX,RDX
00d48e48  4889ca                  MOV RDX,RCX
00d48e4b  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48e4f  488d73ff                LEA RSI,[RBX + -0x1]
00d48e53  48c1e604                SHL RSI,0x4
00d48e57  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d48e5c  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d48e61  833d7807550100          CMP dword ptr [0x022995e0],0x0
00d48e68  7507                    JNZ 0x00d48e71
00d48e6a  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d48e6f  eb15                    JMP 0x00d48e86
00d48e71  e84aae72ff              CALL 0x00473cc0
00d48e76  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d48e7b  4d8903                  MOV qword ptr [R11],R8
00d48e7e  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d48e82  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d48e86  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d48e8a  90                      NOP
00d48e8b  488d052e1b3000          LEA RAX,[0x104a9c0]
00d48e92  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d48e9a  488d0d4de53a00          LEA RCX,[0x10f73ee]
00d48ea1  bf09000000              MOV EDI,0x9
00d48ea6  e8b5ef6cff              CALL 0x00417e60
00d48eab  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48eaf  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48eb3  48ffc3                  INC RBX
00d48eb6  488b10                  MOV RDX,qword ptr [RAX]
00d48eb9  4839d9                  CMP RCX,RBX
00d48ebc  7346                    JNC 0x00d48f04
00d48ebe  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d48ec3  4889d0                  MOV RAX,RDX
00d48ec6  bf01000000              MOV EDI,0x1
00d48ecb  488d35ee151f00          LEA RSI,[0xf3a4c0]
00d48ed2  e809c870ff              CALL 0x004556e0
00d48ed7  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d48edc  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48ee0  833df906550100          CMP dword ptr [0x022995e0],0x0
00d48ee7  740f                    JZ 0x00d48ef8
00d48ee9  e8d2ad72ff              CALL 0x00473cc0
00d48eee  498903                  MOV qword ptr [R11],RAX
00d48ef1  488b32                  MOV RSI,qword ptr [RDX]
00d48ef4  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48ef8  488902                  MOV qword ptr [RDX],RAX
00d48efb  4889c1                  MOV RCX,RAX
00d48efe  4889d0                  MOV RAX,RDX
00d48f01  4889ca                  MOV RDX,RCX
00d48f04  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48f08  488d73ff                LEA RSI,[RBX + -0x1]
00d48f0c  48c1e604                SHL RSI,0x4
00d48f10  48c744320804000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x4
00d48f19  833dc006550100          CMP dword ptr [0x022995e0],0x0
00d48f20  740c                    JZ 0x00d48f2e
00d48f22  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d48f26  e875ad72ff              CALL 0x00473ca0
00d48f2b  4d8903                  MOV qword ptr [R11],R8
00d48f2e  4c8d05a60f3a00          LEA R8,[0x10e9edb]
00d48f35  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d48f39  90                      NOP
00d48f3a  488d057f1a3000          LEA RAX,[0x104a9c0]
00d48f41  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d48f49  488d0da7e43a00          LEA RCX,[0x10f73f7]
00d48f50  bf09000000              MOV EDI,0x9
00d48f55  e806ef6cff              CALL 0x00417e60
00d48f5a  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d48f5e  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d48f62  48ffc3                  INC RBX
00d48f65  488b10                  MOV RDX,qword ptr [RAX]
00d48f68  4839d9                  CMP RCX,RBX
00d48f6b  7346                    JNC 0x00d48fb3
00d48f6d  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d48f72  4889d0                  MOV RAX,RDX
00d48f75  bf01000000              MOV EDI,0x1
00d48f7a  488d353f151f00          LEA RSI,[0xf3a4c0]
00d48f81  e85ac770ff              CALL 0x004556e0
00d48f86  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d48f8b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d48f8f  833d4a06550100          CMP dword ptr [0x022995e0],0x0
00d48f96  740f                    JZ 0x00d48fa7
00d48f98  e823ad72ff              CALL 0x00473cc0
00d48f9d  498903                  MOV qword ptr [R11],RAX
00d48fa0  488b32                  MOV RSI,qword ptr [RDX]
00d48fa3  49897308                MOV qword ptr [R11 + 0x8],RSI
00d48fa7  488902                  MOV qword ptr [RDX],RAX
00d48faa  4889c1                  MOV RCX,RAX
00d48fad  4889d0                  MOV RAX,RDX
00d48fb0  4889ca                  MOV RDX,RCX
00d48fb3  48895808                MOV qword ptr [RAX + 0x8],RBX
00d48fb7  488d73ff                LEA RSI,[RBX + -0x1]
00d48fbb  48c1e604                SHL RSI,0x4
00d48fbf  48c744320804000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x4
00d48fc8  833d1106550100          CMP dword ptr [0x022995e0],0x0
00d48fcf  740c                    JZ 0x00d48fdd
00d48fd1  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d48fd5  e8c6ac72ff              CALL 0x00473ca0
00d48fda  4d8903                  MOV qword ptr [R11],R8
00d48fdd  4c8d05f70e3a00          LEA R8,[0x10e9edb]
00d48fe4  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d48fe8  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d48ff0  4885d2                  TEST RDX,RDX
00d48ff3  0f84c3000000            JZ 0x00d490bc
00d48ff9  90                      NOP
00d48ffa  488d05bf193000          LEA RAX,[0x104a9c0]
00d49001  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d49009  488d0d14073b00          LEA RCX,[0x10f9724]
00d49010  bf0b000000              MOV EDI,0xb
00d49015  e846ee6cff              CALL 0x00417e60
00d4901a  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4901e  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d49022  48ffc3                  INC RBX
00d49025  488b10                  MOV RDX,qword ptr [RAX]
00d49028  4839d9                  CMP RCX,RBX
00d4902b  7346                    JNC 0x00d49073
00d4902d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d49032  4889d0                  MOV RAX,RDX
00d49035  bf01000000              MOV EDI,0x1
00d4903a  488d357f141f00          LEA RSI,[0xf3a4c0]
00d49041  e89ac670ff              CALL 0x004556e0
00d49046  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d4904b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4904f  833d8a05550100          CMP dword ptr [0x022995e0],0x0
00d49056  740f                    JZ 0x00d49067
00d49058  e863ac72ff              CALL 0x00473cc0
00d4905d  498903                  MOV qword ptr [R11],RAX
00d49060  488b32                  MOV RSI,qword ptr [RDX]
00d49063  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49067  488902                  MOV qword ptr [RDX],RAX
00d4906a  4889c1                  MOV RCX,RAX
00d4906d  4889d0                  MOV RAX,RDX
00d49070  4889ca                  MOV RDX,RCX
00d49073  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49077  488d73ff                LEA RSI,[RBX + -0x1]
00d4907b  48c1e604                SHL RSI,0x4
00d4907f  488bbc24b8000000        MOV RDI,qword ptr [RSP + 0xb8]
00d49087  48897c3208              MOV qword ptr [RDX + RSI*0x1 + 0x8],RDI
00d4908c  833d4d05550100          CMP dword ptr [0x022995e0],0x0
00d49093  750b                    JNZ 0x00d490a0
00d49095  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d4909d  eb19                    JMP 0x00d490b8
00d490a0  e81bac72ff              CALL 0x00473cc0
00d490a5  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d490ad  49893b                  MOV qword ptr [R11],RDI
00d490b0  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d490b4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d490b8  48893c32                MOV qword ptr [RDX + RSI*0x1],RDI
00d490bc  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d490c4  31db                    XOR EBX,EBX
00d490c6  31c9                    XOR ECX,ECX
00d490c8  4881c4a0000000          ADD RSP,0xa0
00d490cf  5d                      POP RBP
00d490d0  c3                      RET
00d490d1  31c0                    XOR EAX,EAX
00d490d3  4889fb                  MOV RBX,RDI
00d490d6  4889f1                  MOV RCX,RSI
00d490d9  4881c4a0000000          ADD RSP,0xa0
00d490e0  5d                      POP RBP
00d490e1  c3                      RET
00d490e2  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d490e7  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00d490ec  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00d490f1  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00d490f6  4889742438              MOV qword ptr [RSP + 0x38],RSI
00d490fb  4c89442440              MOV qword ptr [RSP + 0x40],R8
00d49100  4c894c2448              MOV qword ptr [RSP + 0x48],R9
00d49105  4c89542450              MOV qword ptr [RSP + 0x50],R10
00d4910a  4c895c2458              MOV qword ptr [RSP + 0x58],R11
00d4910f  e8cc8c72ff              CALL 0x00471de0
00d49114  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d49119  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d4911e  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d49123  488b7c2430              MOV RDI,qword ptr [RSP + 0x30]
00d49128  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00d4912d  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d49132  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00d49137  4c8b542450              MOV R10,qword ptr [RSP + 0x50]
00d4913c  4c8b5c2458              MOV R11,qword ptr [RSP + 0x58]
00d49141  e97af9ffff              JMP 0x00d48ac0
