// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessSensitiveInputReject
// function_id: FUNC-0xe00e00
// entry: 0xe00e00  body_end(excl): 0xe01753
// instructions: 404

00e00e00  4c8da42418feffff        LEA R12,[RSP + -0x1e8]
00e00e08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e00e0c  0f86c8080000            JBE 0x00e016da
00e00e12  55                      PUSH RBP
00e00e13  4889e5                  MOV RBP,RSP
00e00e16  4881ec60020000          SUB RSP,0x260
00e00e1d  4889bc24e0030000        MOV qword ptr [RSP + 0x3e0],RDI
00e00e25  4c898c24f8030000        MOV qword ptr [RSP + 0x3f8],R9
00e00e2d  4889b424e8030000        MOV qword ptr [RSP + 0x3e8],RSI
00e00e35  48899c24d0030000        MOV qword ptr [RSP + 0x3d0],RBX
00e00e3d  4c898424f0030000        MOV qword ptr [RSP + 0x3f0],R8
00e00e45  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00e00e4d  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e00e55  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e00e5d  4c8b942478020000        MOV R10,qword ptr [RSP + 0x278]
00e00e65  4889d7                  MOV RDI,RDX
00e00e68  4c89d6                  MOV RSI,R10
00e00e6b  e810460200              CALL 0x00e25480
00e00e70  b8d0070000              MOV EAX,0x7d0
00e00e75  e8a60d87ff              CALL 0x00671c20
00e00e7a  4869c040420f00          IMUL RAX,RAX,0xf4240
00e00e81  e8bafa66ff              CALL 0x00470940
00e00e86  488d8424f0000000        LEA RAX,[RSP + 0xf0]
00e00e8e  488b9c24f0030000        MOV RBX,qword ptr [RSP + 0x3f0]
00e00e96  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00e00e9e  6690                    NOP
00e00ea0  e8db8b65ff              CALL 0x00459a80
00e00ea5  4885db                  TEST RBX,RBX
00e00ea8  0f8494060000            JZ 0x00e01542
00e00eae  486318                  MOVSXD RBX,dword ptr [RAX]
00e00eb1  31c0                    XOR EAX,EAX
00e00eb3  e8488f65ff              CALL 0x00459e00
00e00eb8  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e00ec0  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e00ec8  e8538066ff              CALL 0x00468f20
00e00ecd  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e00ed5  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00edd  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00ee5  e8766af1ff              CALL 0x00d17960
00e00eea  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e00ef2  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e00efa  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00f02  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f0a  e8d178f1ff              CALL 0x00d187e0
00e00f0f  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e00f17  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f1f  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00f27  e8f467f1ff              CALL 0x00d17720
00e00f2c  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e00f34  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e00f3c  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00f44  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f4c  e8cf95f1ff              CALL 0x00d1a520
00e00f51  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e00f59  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f61  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00f69  e87299f1ff              CALL 0x00d1a8e0
00e00f6e  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e00f76  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f7e  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00f86  e89595f1ff              CALL 0x00d1a520
00e00f8b  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e00f93  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00f9b  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00fa3  e83899f1ff              CALL 0x00d1a8e0
00e00fa8  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e00fb0  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00fb8  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00fc0  e81b96f1ff              CALL 0x00d1a5e0
00e00fc5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e00fcd  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00fd5  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00fdd  0f1f00                  NOP dword ptr [RAX]
00e00fe0  e83b95f1ff              CALL 0x00d1a520
00e00fe5  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e00fed  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00ff5  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e00ffd  0f1f00                  NOP dword ptr [RAX]
00e01000  e8db95f1ff              CALL 0x00d1a5e0
00e01005  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e0100a  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e01012  488d7fe0                LEA RDI,[RDI + -0x20]
00e01016  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0101f  90                      NOP
00e01020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e01025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0102a  e8453367ff              CALL 0x00474374
00e0102f  488b6d00                MOV RBP,qword ptr [RBP]
00e01033  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e0103b  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e01043  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e0104b  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e01053  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e0105b  48898c24d8010000        MOV qword ptr [RSP + 0x1d8],RCX
00e01063  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e0106b  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e01073  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e0107b  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e01083  488d0596af1500          LEA RAX,[0xf5c020]
00e0108a  e8f11261ff              CALL 0x00412380
00e0108f  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e01097  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e0109f  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e010a7  e874ec60ff              CALL 0x0040fd20
00e010ac  488d0d0d941300          LEA RCX,[0xf3a4c0]
00e010b3  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e010bb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e010bf  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00e010c7  488bbc2490000000        MOV RDI,qword ptr [RSP + 0x90]
00e010cf  4801fe                  ADD RSI,RDI
00e010d2  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e010da  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e010df  4c29c7                  SUB RDI,R8
00e010e2  833df784490100          CMP dword ptr [0x022995e0],0x0
00e010e9  7410                    JZ 0x00e010fb
00e010eb  e8d02b67ff              CALL 0x00473cc0
00e010f0  498903                  MOV qword ptr [R11],RAX
00e010f3  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e010f7  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e010fb  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00e01103  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00e0110b  48894218                MOV qword ptr [RDX + 0x18],RAX
00e0110f  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00e01117  833dc284490100          CMP dword ptr [0x022995e0],0x0
00e0111e  6690                    NOP
00e01120  740c                    JZ 0x00e0112e
00e01122  488b5a60                MOV RBX,qword ptr [RDX + 0x60]
00e01126  e8752b67ff              CALL 0x00473ca0
00e0112b  49891b                  MOV qword ptr [R11],RBX
00e0112e  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e01136  48ffc9                  DEC RCX
00e01139  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e0113e  488d1d46ac2f00          LEA RBX,[0x10fbd8b]
00e01145  48895a60                MOV qword ptr [RDX + 0x60],RBX
00e01149  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e01151  48c78424c801000001000000  MOV qword ptr [RSP + 0x1c8],0x1
00e0115d  48c78424d001000001000000  MOV qword ptr [RSP + 0x1d0],0x1
00e01169  488d0570522500          LEA RAX,[0x10563e0]
00e01170  e80b1261ff              CALL 0x00412380
00e01175  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e0117d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e01181  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e01189  488908                  MOV qword ptr [RAX],RCX
00e0118c  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e01194  48894810                MOV qword ptr [RAX + 0x10],RCX
00e01198  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e011a0  48894818                MOV qword ptr [RAX + 0x18],RCX
00e011a4  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e011ac  48894820                MOV qword ptr [RAX + 0x20],RCX
00e011b0  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e011b8  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e011c0  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e011c8  e8537d66ff              CALL 0x00468f20
00e011cd  488d48ff                LEA RCX,[RAX + -0x1]
00e011d1  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e011d6  4839d1                  CMP RCX,RDX
00e011d9  0f856b020000            JNZ 0x00e0144a
00e011df  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e011e7  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e011ef  e8ec6bf1ff              CALL 0x00d17de0
00e011f4  4885db                  TEST RBX,RBX
00e011f7  7509                    JNZ 0x00e01202
00e011f9  31c9                    XOR ECX,ECX
00e011fb  31db                    XOR EBX,EBX
00e011fd  31c0                    XOR EAX,EAX
00e011ff  90                      NOP
00e01200  eb5b                    JMP 0x00e0125d
00e01202  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e0120a  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e01212  e8c96bf1ff              CALL 0x00d17de0
00e01217  4889d9                  MOV RCX,RBX
00e0121a  4889c3                  MOV RBX,RAX
00e0121d  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00e01225  e8968765ff              CALL 0x004599c0
00e0122a  e871a172ff              CALL 0x0052b3a0
00e0122f  84c0                    TEST AL,AL
00e01231  7508                    JNZ 0x00e0123b
00e01233  31c9                    XOR ECX,ECX
00e01235  31db                    XOR EBX,EBX
00e01237  31c0                    XOR EAX,EAX
00e01239  eb22                    JMP 0x00e0125d
00e0123b  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01243  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e0124b  e8906bf1ff              CALL 0x00d17de0
00e01250  4889d9                  MOV RCX,RBX
00e01253  4889c3                  MOV RBX,RAX
00e01256  31c0                    XOR EAX,EAX
00e01258  e8638765ff              CALL 0x004599c0
00e0125d  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e01262  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e01267  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e0126f  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01277  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e0127f  90                      NOP
00e01280  e83b6cf1ff              CALL 0x00d17ec0
00e01285  4885db                  TEST RBX,RBX
00e01288  7508                    JNZ 0x00e01292
00e0128a  31db                    XOR EBX,EBX
00e0128c  31c9                    XOR ECX,ECX
00e0128e  31c0                    XOR EAX,EAX
00e01290  eb22                    JMP 0x00e012b4
00e01292  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e0129a  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e012a2  e8196cf1ff              CALL 0x00d17ec0
00e012a7  4889d9                  MOV RCX,RBX
00e012aa  4889c3                  MOV RBX,RAX
00e012ad  31c0                    XOR EAX,EAX
00e012af  e80c8765ff              CALL 0x004599c0
00e012b4  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e012b9  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e012be  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e012c6  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e012ce  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e012d6  e84592f1ff              CALL 0x00d1a520
00e012db  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e012e3  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e012eb  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e012f3  e8e895f1ff              CALL 0x00d1a8e0
00e012f8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e01300  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e01308  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01310  e80b92f1ff              CALL 0x00d1a520
00e01315  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e0131d  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e01325  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e0132d  e8ae95f1ff              CALL 0x00d1a8e0
00e01332  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e0133a  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e01342  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e0134a  e89192f1ff              CALL 0x00d1a5e0
00e0134f  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e01357  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e0135f  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01367  e8b491f1ff              CALL 0x00d1a520
00e0136c  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e01374  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e0137c  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01384  e85792f1ff              CALL 0x00d1a5e0
00e01389  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e01391  488d0548502500          LEA RAX,[0x10563e0]
00e01398  e8e30f61ff              CALL 0x00412380
00e0139d  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e013a5  48894808                MOV qword ptr [RAX + 0x8],RCX
00e013a9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e013b1  488908                  MOV qword ptr [RAX],RCX
00e013b4  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e013bc  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e013c4  4801d1                  ADD RCX,RDX
00e013c7  48894810                MOV qword ptr [RAX + 0x10],RCX
00e013cb  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e013d3  48894818                MOV qword ptr [RAX + 0x18],RCX
00e013d7  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e013df  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e013e7  4829d1                  SUB RCX,RDX
00e013ea  48894820                MOV qword ptr [RAX + 0x20],RCX
00e013ee  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e013f6  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e013fe  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e01406  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e0140b  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e01413  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e01418  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e01420  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e01428  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e01430  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e01435  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e0143d  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e01442  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e0144a  488d054f642900          LEA RAX,[0x10978a0]
00e01451  488d9c24c0010000        LEA RBX,[RSP + 0x1c0]
00e01459  e862e660ff              CALL 0x0040fac0
00e0145e  4889c3                  MOV RBX,RAX
00e01461  488d0538642900          LEA RAX,[0x10978a0]
00e01468  e8f30772ff              CALL 0x00521c60
00e0146d  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e01472  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e01477  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e0147f  488d059a4b2600          LEA RAX,[0x1066020]
00e01486  e8f50e61ff              CALL 0x00412380
00e0148b  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e01490  48894838                MOV qword ptr [RAX + 0x38],RCX
00e01494  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e01499  48895040                MOV qword ptr [RAX + 0x40],RDX
00e0149d  833d3c81490100          CMP dword ptr [0x022995e0],0x0
00e014a4  750a                    JNZ 0x00e014b0
00e014a6  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e014ae  eb10                    JMP 0x00e014c0
00e014b0  e8eb2767ff              CALL 0x00473ca0
00e014b5  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e014bd  498913                  MOV qword ptr [R11],RDX
00e014c0  48895030                MOV qword ptr [RAX + 0x30],RDX
00e014c4  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e014cc  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e014d0  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e014d8  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e014e0  4889c7                  MOV RDI,RAX
00e014e3  4c89c0                  MOV RAX,R8
00e014e6  e8f5f9f2ff              CALL 0x00d30ee0
00e014eb  31c0                    XOR EAX,EAX
00e014ed  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e014f5  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e014fa  e8018365ff              CALL 0x00459800
00e014ff  31c9                    XOR ECX,ECX
00e01501  4889c7                  MOV RDI,RAX
00e01504  4889de                  MOV RSI,RBX
00e01507  31c0                    XOR EAX,EAX
00e01509  31db                    XOR EBX,EBX
00e0150b  e8707f65ff              CALL 0x00459480
00e01510  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e01518  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e0151d  b864000000              MOV EAX,0x64
00e01522  e8f90687ff              CALL 0x00671c20
00e01527  4869c040420f00          IMUL RAX,RAX,0xf4240
00e0152e  e80df466ff              CALL 0x00470940
00e01533  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e01538  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e01540  eb04                    JMP 0x00e01546
00e01542  31c0                    XOR EAX,EAX
00e01544  31c9                    XOR ECX,ECX
00e01546  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e0154b  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e01553  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e0155b  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01563  e8585ff1ff              CALL 0x00d174c0
00e01568  84c0                    TEST AL,AL
00e0156a  0f8549010000            JNZ 0x00e016b9
00e01570  31c0                    XOR EAX,EAX
00e01572  bb0a000000              MOV EBX,0xa
00e01577  e8e4bb68ff              CALL 0x0048d160
00e0157c  0f1f4000                NOP dword ptr [RAX]
00e01580  e89be760ff              CALL 0x0040fd20
00e01585  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e0158d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e01594  488d1d5dea2e00          LEA RBX,[0x10efff8]
00e0159b  488d3d1e8f1300          LEA RDI,[0xf3a4c0]
00e015a2  4889c6                  MOV RSI,RAX
00e015a5  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e015ad  b906000000              MOV ECX,0x6
00e015b2  ffd2                    CALL RDX
00e015b4  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00e015bc  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00e015c4  e857e760ff              CALL 0x0040fd20
00e015c9  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e015d1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e015d8  488d1d68532f00          LEA RBX,[0x10f6947]
00e015df  488d3dda8e1300          LEA RDI,[0xf3a4c0]
00e015e6  4889c6                  MOV RSI,RAX
00e015e9  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e015f1  b909000000              MOV ECX,0x9
00e015f6  ffd2                    CALL RDX
00e015f8  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e01600  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e01605  e816e760ff              CALL 0x0040fd20
00e0160a  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e01612  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e01619  488d1d07452f00          LEA RBX,[0x10f5b27]
00e01620  488d3d998e1300          LEA RDI,[0xf3a4c0]
00e01627  4889c6                  MOV RSI,RAX
00e0162a  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e01632  b908000000              MOV ECX,0x8
00e01637  ffd2                    CALL RDX
00e01639  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e01641  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e01649  e812a3f1ff              CALL 0x00d1b960
00e0164e  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e01656  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00e0165e  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e01666  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e0166e  e80d7d0100              CALL 0x00e19380
00e01673  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00e0167c  0f1f4000                NOP dword ptr [RAX]
00e01680  e89be660ff              CALL 0x0040fd20
00e01685  488d0d348e1300          LEA RCX,[0xf3a4c0]
00e0168c  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e01694  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e0169c  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e016a4  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e016ac  b901000000              MOV ECX,0x1
00e016b1  4889cf                  MOV RDI,RCX
00e016b4  e88732cdff              CALL 0x00ad4940
00e016b9  b864000000              MOV EAX,0x64
00e016be  6690                    NOP
00e016c0  e85b0587ff              CALL 0x00671c20
00e016c5  4869c040420f00          IMUL RAX,RAX,0xf4240
00e016cc  e86ff266ff              CALL 0x00470940
00e016d1  4881c460020000          ADD RSP,0x260
00e016d8  5d                      POP RBP
00e016d9  c3                      RET
00e016da  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e016e2  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e016ea  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e016f2  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e016fa  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e01702  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e0170a  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e01712  e8c90667ff              CALL 0x00471de0
00e01717  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e0171f  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e01727  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e0172f  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e01737  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e0173f  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e01747  4c8b8c2490010000        MOV R9,qword ptr [RSP + 0x190]
00e0174f  e9acf6ffff              JMP 0x00e00e00
