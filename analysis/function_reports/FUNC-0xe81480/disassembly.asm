// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForModifyAssistant
// function_id: FUNC-0xe81480
// entry: 0xe81480  body_end(excl): 0xe81b04
// instructions: 325

00e81480  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e81484  0f8670060000            JBE 0x00e81afa
00e8148a  55                      PUSH RBP
00e8148b  4889e5                  MOV RBP,RSP
00e8148e  4883ec58                SUB RSP,0x58
00e81492  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e81498  440f117c2428            MOVUPS xmmword ptr [RSP + 0x28],XMM15
00e8149e  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00e814a4  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00e814aa  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e814af  4885d2                  TEST RDX,RDX
00e814b2  741d                    JZ 0x00e814d1
00e814b4  488b02                  MOV RAX,qword ptr [RDX]
00e814b7  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e814bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e814c0  e85b7a5eff              CALL 0x00468f20
00e814c5  483d00010000            CMP RAX,0x100
00e814cb  0f8fa5050000            JG 0x00e81a76
00e814d1  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e814d9  4885d2                  TEST RDX,RDX
00e814dc  7418                    JZ 0x00e814f6
00e814de  488b02                  MOV RAX,qword ptr [RDX]
00e814e1  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e814e5  e8367a5eff              CALL 0x00468f20
00e814ea  483d00020000            CMP RAX,0x200
00e814f0  0f8ffc040000            JG 0x00e819f2
00e814f6  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e814fe  6690                    NOP
00e81500  4885d2                  TEST RDX,RDX
00e81503  7418                    JZ 0x00e8151d
00e81505  488b02                  MOV RAX,qword ptr [RDX]
00e81508  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e8150c  e80f7a5eff              CALL 0x00468f20
00e81511  483d00e80300            CMP RAX,0x3e800
00e81517  0f8f51040000            JG 0x00e8196e
00e8151d  48837c247006            CMP qword ptr [RSP + 0x70],0x6
00e81523  7c21                    JL 0x00e81546
00e81525  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e8152a  488d1dd50f2700          LEA RBX,[0x10f2506]
00e81531  b906000000              MOV ECX,0x6
00e81536  e8456258ff              CALL 0x00407780
00e8153b  84c0                    TEST AL,AL
00e8153d  7407                    JZ 0x00e81546
00e8153f  ba01000000              MOV EDX,0x1
00e81544  eb25                    JMP 0x00e8156b
00e81546  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e8154b  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e81550  488d0db50f2700          LEA RCX,[0x10f250c]
00e81557  bf06000000              MOV EDI,0x6
00e8155c  0f1f4000                NOP dword ptr [RAX]
00e81560  e89b3c69ff              CALL 0x00515200
00e81565  4885c0                  TEST RAX,RAX
00e81568  0f9dc2                  SETGE DL
00e8156b  84d2                    TEST DL,DL
00e8156d  0f84cb010000            JZ 0x00e8173e
00e81573  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e8157b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e81580  4885d2                  TEST RDX,RDX
00e81583  0f84ad000000            JZ 0x00e81636
00e81589  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e8158d  0f57c9                  XORPS XMM1,XMM1
00e81590  660f2ec1                UCOMISD XMM0,XMM1
00e81594  721c                    JC 0x00e815b2
00e81596  f20f1015daf8c600        MOVSD XMM2,qword ptr [0x01af0e78]
00e8159e  660f2ed0                UCOMISD XMM2,XMM0
00e815a2  720e                    JC 0x00e815b2
00e815a4  4885d2                  TEST RDX,RDX
00e815a7  0f85ac000000            JNZ 0x00e81659
00e815ad  e984000000              JMP 0x00e81636
00e815b2  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e815b7  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e815bc  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e815c1  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e815c6  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e815ce  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e815d3  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e815db  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e815e0  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e815e5  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e815ea  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e815ef  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e815f4  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e815f9  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e815fe  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e81603  488d154ee02800          LEA RDX,[0x110f658]
00e8160a  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e81612  48c78424a80000001d000000  MOV qword ptr [RSP + 0xa8],0x1d
00e8161e  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e81627  41ba01000000            MOV R10D,0x1
00e8162d  4531db                  XOR R11D,R11D
00e81630  4883c458                ADD RSP,0x58
00e81634  5d                      POP RBP
00e81635  c3                      RET
00e81636  488d05c38f0b00          LEA RAX,[0xf3a600]
00e8163d  0f1f00                  NOP dword ptr [RAX]
00e81640  e83b0d59ff              CALL 0x00412380
00e81645  f20f1005c3f8c600        MOVSD XMM0,qword ptr [0x01af0f10]
00e8164d  f20f1100                MOVSD qword ptr [RAX],XMM0
00e81651  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e81659  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e81661  4885d2                  TEST RDX,RDX
00e81664  0f84ad000000            JZ 0x00e81717
00e8166a  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e8166e  0f57c9                  XORPS XMM1,XMM1
00e81671  660f2ec1                UCOMISD XMM0,XMM1
00e81675  721c                    JC 0x00e81693
00e81677  f20f100df9f7c600        MOVSD XMM1,qword ptr [0x01af0e78]
00e8167f  660f2ec8                UCOMISD XMM1,XMM0
00e81683  720e                    JC 0x00e81693
00e81685  4885d2                  TEST RDX,RDX
00e81688  0f8571020000            JNZ 0x00e818ff
00e8168e  e984000000              JMP 0x00e81717
00e81693  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81698  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e8169d  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e816a2  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e816a7  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e816af  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e816b4  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e816bc  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e816c1  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e816c6  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e816cb  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e816d0  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e816d5  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e816da  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e816df  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e816e4  488d15b95b2800          LEA RDX,[0x11072a4]
00e816eb  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e816f3  48c78424a800000017000000  MOV qword ptr [RSP + 0xa8],0x17
00e816ff  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e81708  41ba01000000            MOV R10D,0x1
00e8170e  4531db                  XOR R11D,R11D
00e81711  4883c458                ADD RSP,0x58
00e81715  5d                      POP RBP
00e81716  c3                      RET
00e81717  488d05e28e0b00          LEA RAX,[0xf3a600]
00e8171e  6690                    NOP
00e81720  e85b0c59ff              CALL 0x00412380
00e81725  f20f1005d3f7c600        MOVSD XMM0,qword ptr [0x01af0f00]
00e8172d  f20f1100                MOVSD qword ptr [RAX],XMM0
00e81731  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e81739  e9c1010000              JMP 0x00e818ff
00e8173e  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e81746  4885d2                  TEST RDX,RDX
00e81749  0f84ba000000            JZ 0x00e81809
00e8174f  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e81753  0f57c9                  XORPS XMM1,XMM1
00e81756  660f2ec1                UCOMISD XMM0,XMM1
00e8175a  7229                    JC 0x00e81785
00e8175c  f20f1015bcf7c600        MOVSD XMM2,qword ptr [0x01af0f20]
00e81764  660f2ed0                UCOMISD XMM2,XMM0
00e81768  721b                    JC 0x00e81785
00e8176a  4885d2                  TEST RDX,RDX
00e8176d  0f8496000000            JZ 0x00e81809
00e81773  f20f1005fdf6c600        MOVSD XMM0,qword ptr [0x01af0e78]
00e8177b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e81780  e9a4000000              JMP 0x00e81829
00e81785  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e8178a  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e8178f  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e81794  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81799  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e817a1  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e817a6  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e817ae  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e817b3  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e817b8  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e817bd  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e817c2  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e817c7  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e817cc  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e817d1  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e817d6  488d155ede2800          LEA RDX,[0x110f63b]
00e817dd  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e817e5  48c78424a80000001d000000  MOV qword ptr [RSP + 0xa8],0x1d
00e817f1  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e817fa  41ba01000000            MOV R10D,0x1
00e81800  4531db                  XOR R11D,R11D
00e81803  4883c458                ADD RSP,0x58
00e81807  5d                      POP RBP
00e81808  c3                      RET
00e81809  488d05f08d0b00          LEA RAX,[0xf3a600]
00e81810  e86b0b59ff              CALL 0x00412380
00e81815  f20f10055bf6c600        MOVSD XMM0,qword ptr [0x01af0e78]
00e8181d  f20f1100                MOVSD qword ptr [RAX],XMM0
00e81821  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e81829  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e81831  4885d2                  TEST RDX,RDX
00e81834  0f84a5000000            JZ 0x00e818df
00e8183a  f20f100a                MOVSD XMM1,qword ptr [RDX]
00e8183e  0f57d2                  XORPS XMM2,XMM2
00e81841  660f2eca                UCOMISD XMM1,XMM2
00e81845  7614                    JBE 0x00e8185b
00e81847  660f2ec1                UCOMISD XMM0,XMM1
00e8184b  720e                    JC 0x00e8185b
00e8184d  4885d2                  TEST RDX,RDX
00e81850  0f85a9000000            JNZ 0x00e818ff
00e81856  e984000000              JMP 0x00e818df
00e8185b  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81860  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e81865  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e8186a  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e8186f  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e81877  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e8187c  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e81884  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e81889  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e8188e  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e81893  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e81898  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e8189d  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e818a2  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e818a7  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e818ac  488d1525442800          LEA RDX,[0x1105cd8]
00e818b3  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e818bb  48c78424a800000016000000  MOV qword ptr [RSP + 0xa8],0x16
00e818c7  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e818d0  41ba01000000            MOV R10D,0x1
00e818d6  4531db                  XOR R11D,R11D
00e818d9  4883c458                ADD RSP,0x58
00e818dd  5d                      POP RBP
00e818de  c3                      RET
00e818df  488d051a8d0b00          LEA RAX,[0xf3a600]
00e818e6  e8950a59ff              CALL 0x00412380
00e818eb  f20f100585f5c600        MOVSD XMM0,qword ptr [0x01af0e78]
00e818f3  f20f1100                MOVSD qword ptr [RAX],XMM0
00e818f7  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e818ff  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81904  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e81909  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e8190e  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81913  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e8191b  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e81920  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e81928  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e8192d  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e81932  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e81937  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8193c  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e81941  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e81946  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e8194b  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e81950  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e81959  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e81962  4531d2                  XOR R10D,R10D
00e81965  4531db                  XOR R11D,R11D
00e81968  4883c458                ADD RSP,0x58
00e8196c  5d                      POP RBP
00e8196d  c3                      RET
00e8196e  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81973  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e81978  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e8197d  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81982  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e8198a  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e8198f  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e81997  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e8199c  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e819a1  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e819a6  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e819ab  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e819b0  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e819b5  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e819ba  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e819bf  488d15a5092900          LEA RDX,[0x111236b]
00e819c6  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e819ce  48c78424a80000001f000000  MOV qword ptr [RSP + 0xa8],0x1f
00e819da  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e819e3  41ba01000000            MOV R10D,0x1
00e819e9  4531db                  XOR R11D,R11D
00e819ec  4883c458                ADD RSP,0x58
00e819f0  5d                      POP RBP
00e819f1  c3                      RET
00e819f2  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e819f7  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e819fc  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e81a01  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81a06  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e81a0e  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e81a13  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e81a1b  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e81a20  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e81a25  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e81a2a  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e81a2f  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e81a34  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e81a39  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e81a3e  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e81a43  488d1596672900          LEA RDX,[0x11181e0]
00e81a4a  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e81a52  48c78424a800000023000000  MOV qword ptr [RSP + 0xa8],0x23
00e81a5e  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e81a67  41ba01000000            MOV R10D,0x1
00e81a6d  4531db                  XOR R11D,R11D
00e81a70  4883c458                ADD RSP,0x58
00e81a74  5d                      POP RBP
00e81a75  c3                      RET
00e81a76  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e81a7b  4889542420              MOV qword ptr [RSP + 0x20],RDX
00e81a80  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00e81a85  0f11442428              MOVUPS xmmword ptr [RSP + 0x28],XMM0
00e81a8a  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00e81a92  0f11442438              MOVUPS xmmword ptr [RSP + 0x38],XMM0
00e81a97  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00e81a9f  0f11442448              MOVUPS xmmword ptr [RSP + 0x48],XMM0
00e81aa4  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e81aa9  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e81aae  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e81ab3  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e81ab8  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e81abd  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e81ac2  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e81ac7  488d158dc52800          LEA RDX,[0x110e05b]
00e81ace  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e81ad6  48c78424a80000001c000000  MOV qword ptr [RSP + 0xa8],0x1c
00e81ae2  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e81aeb  41ba01000000            MOV R10D,0x1
00e81af1  4531db                  XOR R11D,R11D
00e81af4  4883c458                ADD RSP,0x58
00e81af8  5d                      POP RBP
00e81af9  c3                      RET
00e81afa  e8e1025fff              CALL 0x00471de0
00e81aff  90                      NOP
00e81b00  e97bf9ffff              JMP 0x00e81480
