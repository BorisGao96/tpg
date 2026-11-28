// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEval.func1
// function_id: FUNC-0xdf82c0
// entry: 0xdf82c0  body_end(excl): 0xdf8b49
// instructions: 385

00df82c0  4c8da42470fcffff        LEA R12,[RSP + -0x390]
00df82c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df82cc  0f866a080000            JBE 0x00df8b3c
00df82d2  55                      PUSH RBP
00df82d3  4889e5                  MOV RBP,RSP
00df82d6  4881ec08040000          SUB RSP,0x408
00df82dd  66440fd6bc2400040000    MOVQ qword ptr [RSP + 0x400],XMM15
00df82e7  c644246f00              MOV byte ptr [RSP + 0x6f],0x0
00df82ec  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00df82f0  4889b42428010000        MOV qword ptr [RSP + 0x128],RSI
00df82f8  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00df82fc  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00df8304  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00df8308  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00df8310  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00df8314  4889bc24d0000000        MOV qword ptr [RSP + 0xd0],RDI
00df831c  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00df8320  4c898424c8000000        MOV qword ptr [RSP + 0xc8],R8
00df8328  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00df832c  4889542470              MOV qword ptr [RSP + 0x70],RDX
00df8331  4c8d0d7886bc00          LEA R9,[0x19c09b0]
00df8338  4c898c2400040000        MOV qword ptr [RSP + 0x400],R9
00df8340  c644246f01              MOV byte ptr [RSP + 0x6f],0x1
00df8345  4c8b4e38                MOV R9,qword ptr [RSI + 0x38]
00df8349  410fb609                MOVZX ECX,byte ptr [R9]
00df834d  e8eed0ffff              CALL 0x00df5440
00df8352  84c0                    TEST AL,AL
00df8354  0f840b010000            JZ 0x00df8465
00df835a  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00df8363  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00df836c  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00df8375  488dbc24f0020000        LEA RDI,[RSP + 0x2f0]
00df837d  488d7fd0                LEA RDI,[RDI + -0x30]
00df8381  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df8386  488d6c24f0              LEA RBP,[RSP + -0x10]
00df838b  e8bbbf67ff              CALL 0x0047434b
00df8390  488b6d00                MOV RBP,qword ptr [RBP]
00df8394  488d8424f0020000        LEA RAX,[RSP + 0x2f0]
00df839c  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00df83a4  e8572266ff              CALL 0x0045a600
00df83a9  8984244c010000          MOV dword ptr [RSP + 0x14c],EAX
00df83b0  488d05a93e1900          LEA RAX,[0xf8c260]
00df83b7  488d9c2440010000        LEA RBX,[RSP + 0x140]
00df83bf  488d0d8d212f00          LEA RCX,[0x10ea553]
00df83c6  bf04000000              MOV EDI,0x4
00df83cb  e890fa61ff              CALL 0x00417e60
00df83d0  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00df83d8  833d01124a0100          CMP dword ptr [0x022995e0],0x0
00df83df  90                      NOP
00df83e0  740b                    JZ 0x00df83ed
00df83e2  488b10                  MOV RDX,qword ptr [RAX]
00df83e5  e8b6b867ff              CALL 0x00473ca0
00df83ea  498913                  MOV qword ptr [R11],RDX
00df83ed  488d155f212f00          LEA RDX,[0x10ea553]
00df83f4  488910                  MOV qword ptr [RAX],RDX
00df83f7  488d05623e1900          LEA RAX,[0xf8c260]
00df83fe  488d9c2440010000        LEA RBX,[RSP + 0x140]
00df8406  488d0db56a2f00          LEA RCX,[0x10eeec2]
00df840d  bf05000000              MOV EDI,0x5
00df8412  e849fa61ff              CALL 0x00417e60
00df8417  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00df841f  833dba114a0100          CMP dword ptr [0x022995e0],0x0
00df8426  740b                    JZ 0x00df8433
00df8428  488b10                  MOV RDX,qword ptr [RAX]
00df842b  e870b867ff              CALL 0x00473ca0
00df8430  498913                  MOV qword ptr [R11],RDX
00df8433  488d15d8a02f00          LEA RDX,[0x10f2512]
00df843a  488910                  MOV qword ptr [RAX],RDX
00df843d  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00df8445  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00df8449  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00df844d  4c899424c0000000        MOV qword ptr [RSP + 0xc0],R10
00df8455  31c0                    XOR EAX,EAX
00df8457  31c9                    XOR ECX,ECX
00df8459  488d5c2468              LEA RBX,[RSP + 0x68]
00df845e  31f6                    XOR ESI,ESI
00df8460  e9be000000              JMP 0x00df8523
00df8465  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00df846d  0f1002                  MOVUPS XMM0,xmmword ptr [RDX]
00df8470  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00df8474  0f104210                MOVUPS XMM0,xmmword ptr [RDX + 0x10]
00df8478  0f11442410              MOVUPS xmmword ptr [RSP + 0x10],XMM0
00df847d  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00df8481  0f11442420              MOVUPS xmmword ptr [RSP + 0x20],XMM0
00df8486  0f104230                MOVUPS XMM0,xmmword ptr [RDX + 0x30]
00df848a  0f11442430              MOVUPS xmmword ptr [RSP + 0x30],XMM0
00df848f  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00df8497  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df849f  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df84a7  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00df84af  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00df84b4  e8473e0000              CALL 0x00dfc300
00df84b9  c644246f00              MOV byte ptr [RSP + 0x6f],0x0
00df84be  6690                    NOP
00df84c0  e85b240300              CALL 0x00e2a920
00df84c5  4881c408040000          ADD RSP,0x408
00df84cc  5d                      POP RBP
00df84cd  c3                      RET
00df84ce  488db424e0010000        LEA RSI,[RSP + 0x1e0]
00df84d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df84df  90                      NOP
00df84e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df84e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df84ea  e8efc167ff              CALL 0x004746de
00df84ef  488b6d00                MOV RBP,qword ptr [RBP]
00df84f3  4c8b8c2420010000        MOV R9,qword ptr [RSP + 0x120]
00df84fb  4983c170                ADD R9,0x70
00df84ff  4c8b9c24b8000000        MOV R11,qword ptr [RSP + 0xb8]
00df8507  49ffc3                  INC R11
00df850a  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00df8512  4c8b9424c0000000        MOV R10,qword ptr [RSP + 0xc0]
00df851a  4889de                  MOV RSI,RBX
00df851d  4889c3                  MOV RBX,RAX
00df8520  4c89d8                  MOV RAX,R11
00df8523  4c39d0                  CMP RAX,R10
00df8526  0f8d7e010000            JGE 0x00df86aa
00df852c  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00df8534  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00df853c  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00df8544  4c898c2420010000        MOV qword ptr [RSP + 0x120],R9
00df854c  488dbc2470010000        LEA RDI,[RSP + 0x170]
00df8554  4889f0                  MOV RAX,RSI
00df8557  4c89ce                  MOV RSI,R9
00df855a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00df8560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df8565  488d6c24f0              LEA RBP,[RSP + -0x10]
00df856a  e86fc167ff              CALL 0x004746de
00df856f  488b6d00                MOV RBP,qword ptr [RBP]
00df8573  488dbc24e0010000        LEA RDI,[RSP + 0x1e0]
00df857b  488d7ff0                LEA RDI,[RDI + -0x10]
00df857f  90                      NOP
00df8580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df8585  488d6c24f0              LEA RBP,[RSP + -0x10]
00df858a  e8f7bd67ff              CALL 0x00474386
00df858f  488b6d00                MOV RBP,qword ptr [RBP]
00df8593  488d5001                LEA RDX,[RAX + 0x1]
00df8597  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00df859f  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00df85a7  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00df85af  488d05aa3c1900          LEA RAX,[0xf8c260]
00df85b6  488d9c2440010000        LEA RBX,[RSP + 0x140]
00df85be  6690                    NOP
00df85c0  e8fbf061ff              CALL 0x004176c0
00df85c5  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00df85c9  4c8b00                  MOV R8,qword ptr [RAX]
00df85cc  4c898424e0010000        MOV qword ptr [RSP + 0x1e0],R8
00df85d4  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00df85dc  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00df85e4  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00df85ec  48899424f0010000        MOV qword ptr [RSP + 0x1f0],RDX
00df85f4  4c898424f8010000        MOV qword ptr [RSP + 0x1f8],R8
00df85fc  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00df8604  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00df860c  4839d9                  CMP RCX,RBX
00df860f  720a                    JC 0x00df861b
00df8611  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00df8619  eb19                    JMP 0x00df8634
00df861b  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00df8623  bf01000000              MOV EDI,0x1
00df8628  488d35f1fa2600          LEA RSI,[0x1068120]
00df862f  e8acd065ff              CALL 0x004556e0
00df8634  486bd370                IMUL RDX,RBX,0x70
00df8638  488d3c02                LEA RDI,[RDX + RAX*0x1]
00df863c  488d7f90                LEA RDI,[RDI + -0x70]
00df8640  833d990f4a0100          CMP dword ptr [0x022995e0],0x0
00df8647  0f8481feffff            JZ 0x00df84ce
00df864d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00df8655  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00df865d  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00df8665  4889bc2410010000        MOV qword ptr [RSP + 0x110],RDI
00df866d  488d05acfa2600          LEA RAX,[0x1068120]
00df8674  4889fb                  MOV RBX,RDI
00df8677  488d8c24e0010000        LEA RCX,[RSP + 0x1e0]
00df867f  90                      NOP
00df8680  e89b0462ff              CALL 0x00418b20
00df8685  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00df868d  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00df8695  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00df869d  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00df86a5  e924feffff              JMP 0x00df84ce
00df86aa  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00df86b2  4889df                  MOV RDI,RBX
00df86b5  4989c8                  MOV R8,RCX
00df86b8  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df86c0  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df86c8  e813790200              CALL 0x00e1ffe0
00df86cd  4885f6                  TEST RSI,RSI
00df86d0  0f85dc020000            JNZ 0x00df89b2
00df86d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df86df  90                      NOP
00df86e0  4883fb06                CMP RBX,0x6
00df86e4  0f8544020000            JNZ 0x00df892e
00df86ea  813872656a65            CMP dword ptr [RAX],0x656a6572
00df86f0  0f8538020000            JNZ 0x00df892e
00df86f6  668178046374            CMP word ptr [RAX + 0x4],0x7463
00df86fc  0f1f4000                NOP dword ptr [RAX]
00df8700  0f8528020000            JNZ 0x00df892e
00df8706  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00df870e  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df8716  e8c500f2ff              CALL 0x00d187e0
00df871b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00df8723  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df872b  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00df8733  e8e8eff1ff              CALL 0x00d17720
00df8738  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00df8740  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00df8748  e8f3eef4ff              CALL 0x00d47640
00df874d  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00df8755  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00df875d  488dbc2450020000        LEA RDI,[RSP + 0x250]
00df8765  488d7fe0                LEA RDI,[RDI + -0x20]
00df8769  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df876e  488d6c24f0              LEA RBP,[RSP + -0x10]
00df8773  e8fcbb67ff              CALL 0x00474374
00df8778  488b6d00                MOV RBP,qword ptr [RBP]
00df877c  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00df8784  488b11                  MOV RDX,qword ptr [RCX]
00df8787  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00df878b  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00df8793  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00df879b  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00df87a3  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00df87ab  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00df87b3  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00df87bb  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00df87c3  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00df87cb  488d054e381600          LEA RAX,[0xf5c020]
00df87d2  e8a99b61ff              CALL 0x00412380
00df87d7  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00df87df  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00df87e7  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00df87ef  e82c7561ff              CALL 0x0040fd20
00df87f4  488d0dc51c1400          LEA RCX,[0xf3a4c0]
00df87fb  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00df8803  48894a10                MOV qword ptr [RDX + 0x10],RCX
00df8807  833dd20d4a0100          CMP dword ptr [0x022995e0],0x0
00df880e  7410                    JZ 0x00df8820
00df8810  e8abb467ff              CALL 0x00473cc0
00df8815  498903                  MOV qword ptr [R11],RAX
00df8818  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00df881c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df8820  48894218                MOV qword ptr [RDX + 0x18],RAX
00df8824  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00df882c  833dad0d4a0100          CMP dword ptr [0x022995e0],0x0
00df8833  740c                    JZ 0x00df8841
00df8835  488b4a60                MOV RCX,qword ptr [RDX + 0x60]
00df8839  e862b467ff              CALL 0x00473ca0
00df883e  49890b                  MOV qword ptr [R11],RCX
00df8841  488d0d43353000          LEA RCX,[0x10fbd8b]
00df8848  48894a60                MOV qword ptr [RDX + 0x60],RCX
00df884c  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00df8854  48c784245802000001000000  MOV qword ptr [RSP + 0x258],0x1
00df8860  48c784246002000001000000  MOV qword ptr [RSP + 0x260],0x1
00df886c  488d052df02900          LEA RAX,[0x10978a0]
00df8873  488d9c2450020000        LEA RBX,[RSP + 0x250]
00df887b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df8880  e83b7261ff              CALL 0x0040fac0
00df8885  4889c3                  MOV RBX,RAX
00df8888  488d0511f02900          LEA RAX,[0x10978a0]
00df888f  e8cc9372ff              CALL 0x00521c60
00df8894  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00df8899  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00df88a1  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00df88a9  488d0570d72600          LEA RAX,[0x1066020]
00df88b0  e8cb9a61ff              CALL 0x00412380
00df88b5  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00df88ba  48894838                MOV qword ptr [RAX + 0x38],RCX
00df88be  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df88c6  48894840                MOV qword ptr [RAX + 0x40],RCX
00df88ca  833d0f0d4a0100          CMP dword ptr [0x022995e0],0x0
00df88d1  750d                    JNZ 0x00df88e0
00df88d3  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00df88db  eb13                    JMP 0x00df88f0
00df88e0  e8bbb367ff              CALL 0x00473ca0
00df88e5  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00df88ed  498913                  MOV qword ptr [R11],RDX
00df88f0  48895030                MOV qword ptr [RAX + 0x30],RDX
00df88f4  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00df88fc  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00df8900  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00df8908  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00df890d  4889c7                  MOV RDI,RAX
00df8910  4889d0                  MOV RAX,RDX
00df8913  e8c885f3ff              CALL 0x00d30ee0
00df8918  c644246f00              MOV byte ptr [RSP + 0x6f],0x0
00df891d  0f1f00                  NOP dword ptr [RAX]
00df8920  e8fb1f0300              CALL 0x00e2a920
00df8925  4881c408040000          ADD RSP,0x408
00df892c  5d                      POP RBP
00df892d  c3                      RET
00df892e  4883fb0a                CMP RBX,0xa
00df8932  7571                    JNZ 0x00df89a5
00df8934  48ba736166655f6d6f64    MOV RDX,0x646f6d5f65666173
00df893e  6690                    NOP
00df8940  483910                  CMP qword ptr [RAX],RDX
00df8943  7560                    JNZ 0x00df89a5
00df8945  66817808656c            CMP word ptr [RAX + 0x8],0x6c65
00df894b  7558                    JNZ 0x00df89a5
00df894d  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00df8955  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df895d  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df8965  488d3da8a03100          LEA RDI,[0x1112a14]
00df896c  be1f000000              MOV ESI,0x1f
00df8971  e8ead60100              CALL 0x00e16060
00df8976  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00df897e  48895a08                MOV qword ptr [RDX + 0x8],RBX
00df8982  833d570c4a0100          CMP dword ptr [0x022995e0],0x0
00df8989  740f                    JZ 0x00df899a
00df898b  e830b367ff              CALL 0x00473cc0
00df8990  498903                  MOV qword ptr [R11],RAX
00df8993  4c8b02                  MOV R8,qword ptr [RDX]
00df8996  4d894308                MOV qword ptr [R11 + 0x8],R8
00df899a  488902                  MOV qword ptr [RDX],RAX
00df899d  0f1f00                  NOP dword ptr [RAX]
00df89a0  e9c0faffff              JMP 0x00df8465
00df89a5  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00df89ad  e9b3faffff              JMP 0x00df8465
00df89b2  4c898c2498000000        MOV qword ptr [RSP + 0x98],R9
00df89ba  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00df89c2  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df89ca  e8f1eaf1ff              CALL 0x00d174c0
00df89cf  84c0                    TEST AL,AL
00df89d1  0f8543010000            JNZ 0x00df8b1a
00df89d7  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00df89df  bb0a000000              MOV EBX,0xa
00df89e4  e8774769ff              CALL 0x0048d160
00df89e9  e8327361ff              CALL 0x0040fd20
00df89ee  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00df89f6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df89fd  488d1df4752f00          LEA RBX,[0x10efff8]
00df8a04  488d3db51a1400          LEA RDI,[0xf3a4c0]
00df8a0b  4889c6                  MOV RSI,RAX
00df8a0e  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00df8a16  b906000000              MOV ECX,0x6
00df8a1b  ffd2                    CALL RDX
00df8a1d  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00df8a25  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df8a2c  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00df8a34  488d1daedf2f00          LEA RBX,[0x10f69e9]
00df8a3b  488d3dfe1b1400          LEA RDI,[0xf3a640]
00df8a42  488d35ff86cf00          LEA RSI,[0x1af1148]
00df8a49  b909000000              MOV ECX,0x9
00df8a4e  ffd2                    CALL RDX
00df8a50  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00df8a58  e883050200              CALL 0x00e18fe0
00df8a5d  4889d9                  MOV RCX,RBX
00df8a60  4889c3                  MOV RBX,RAX
00df8a63  31c0                    XOR EAX,EAX
00df8a65  e8960d66ff              CALL 0x00459800
00df8a6a  e8b17261ff              CALL 0x0040fd20
00df8a6f  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00df8a77  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df8a7e  488d1dc2de2f00          LEA RBX,[0x10f6947]
00df8a85  488d3d341a1400          LEA RDI,[0xf3a4c0]
00df8a8c  4889c6                  MOV RSI,RAX
00df8a8f  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00df8a97  b909000000              MOV ECX,0x9
00df8a9c  ffd2                    CALL RDX
00df8a9e  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00df8aa6  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df8aae  e8ad2ef2ff              CALL 0x00d1b960
00df8ab3  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00df8abb  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00df8ac3  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00df8acb  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00df8ad3  e8a8080200              CALL 0x00e19380
00df8ad8  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00df8ae1  e83a7261ff              CALL 0x0040fd20
00df8ae6  488d0dd3191400          LEA RCX,[0xf3a4c0]
00df8aed  48898c2430010000        MOV qword ptr [RSP + 0x130],RCX
00df8af5  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00df8afd  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00df8b05  488d9c2430010000        LEA RBX,[RSP + 0x130]
00df8b0d  b901000000              MOV ECX,0x1
00df8b12  4889cf                  MOV RDI,RCX
00df8b15  e826becdff              CALL 0x00ad4940
00df8b1a  c644246f00              MOV byte ptr [RSP + 0x6f],0x0
00df8b1f  90                      NOP
00df8b20  e8fb1d0300              CALL 0x00e2a920
00df8b25  4881c408040000          ADD RSP,0x408
00df8b2c  5d                      POP RBP
00df8b2d  c3                      RET
00df8b3c  0f1f4000                NOP dword ptr [RAX]
00df8b40  e8fb9167ff              CALL 0x00471d40
00df8b45  e976f7ffff              JMP 0x00df82c0
