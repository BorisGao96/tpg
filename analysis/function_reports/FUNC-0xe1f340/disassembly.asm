// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.messagesDataMask
// function_id: FUNC-0xe1f340
// entry: 0xe1f340  body_end(excl): 0xe1f93c
// instructions: 315

00e1f340  4c8da424b0feffff        LEA R12,[RSP + -0x150]
00e1f348  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1f34c  0f869b050000            JBE 0x00e1f8ed
00e1f352  55                      PUSH RBP
00e1f353  4889e5                  MOV RBP,RSP
00e1f356  4881ecc8010000          SUB RSP,0x1c8
00e1f35d  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e1f365  4889b424f8010000        MOV qword ptr [RSP + 0x1f8],RSI
00e1f36d  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00e1f375  4c898c2408020000        MOV qword ptr [RSP + 0x208],R9
00e1f37d  48899c24e0010000        MOV qword ptr [RSP + 0x1e0],RBX
00e1f385  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e1f38d  4889bc24f0010000        MOV qword ptr [RSP + 0x1f0],RDI
00e1f395  4889c2                  MOV RDX,RAX
00e1f398  4531d2                  XOR R10D,R10D
00e1f39b  eb0d                    JMP 0x00e1f3aa
00e1f39d  4883c270                ADD RDX,0x70
00e1f3a1  49ffc2                  INC R10
00e1f3a4  4c89e6                  MOV RSI,R12
00e1f3a7  4c89df                  MOV RDI,R11
00e1f3aa  4c39d3                  CMP RBX,R10
00e1f3ad  0f8e73010000            JLE 0x00e1f526
00e1f3b3  4989fb                  MOV R11,RDI
00e1f3b6  488dbc2458010000        LEA RDI,[RSP + 0x158]
00e1f3be  4989f4                  MOV R12,RSI
00e1f3c1  4889d6                  MOV RSI,RDX
00e1f3c4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1f3c9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1f3ce  e80b5365ff              CALL 0x004746de
00e1f3d3  488b6d00                MOV RBP,qword ptr [RBP]
00e1f3d7  4c8bac2468010000        MOV R13,qword ptr [RSP + 0x168]
00e1f3df  90                      NOP
00e1f3e0  4d85ed                  TEST R13,R13
00e1f3e3  0f8431010000            JZ 0x00e1f51a
00e1f3e9  4c89542440              MOV qword ptr [RSP + 0x40],R10
00e1f3ee  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e1f3f6  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e1f3fa  488bb42470010000        MOV RSI,qword ptr [RSP + 0x170]
00e1f402  4181ffb8cd7807          CMP R15D,0x778cdb8
00e1f409  0f85d6000000            JNZ 0x00e1f4e5
00e1f40f  4c8d3daab01100          LEA R15,[0xf3a4c0]
00e1f416  4d39fd                  CMP R13,R15
00e1f419  0f85b7000000            JNZ 0x00e1f4d6
00e1f41f  496bd270                IMUL RDX,R10,0x70
00e1f423  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e1f428  488b06                  MOV RAX,qword ptr [RSI]
00e1f42b  488b5e08                MOV RBX,qword ptr [RSI + 0x8]
00e1f42f  4c89d9                  MOV RCX,R11
00e1f432  4c89e7                  MOV RDI,R12
00e1f435  4c89c6                  MOV RSI,R8
00e1f438  4d89c8                  MOV R8,R9
00e1f43b  49c7c1ffffffff          MOV R9,-0x1
00e1f442  e839556fff              CALL 0x00514980
00e1f447  e8d4085fff              CALL 0x0040fd20
00e1f44c  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e1f451  4c8d1568b01100          LEA R10,[0xf3a4c0]
00e1f458  4c8b9c24d8010000        MOV R11,qword ptr [RSP + 0x1d8]
00e1f460  4d89541310              MOV qword ptr [R11 + RDX*0x1 + 0x10],R10
00e1f465  833d74a1470100          CMP dword ptr [0x022995e0],0x0
00e1f46c  7417                    JZ 0x00e1f485
00e1f46e  4c89d9                  MOV RCX,R11
00e1f471  e84a4865ff              CALL 0x00473cc0
00e1f476  498903                  MOV qword ptr [R11],RAX
00e1f479  4c8b641118              MOV R12,qword ptr [RCX + RDX*0x1 + 0x18]
00e1f47e  4d896308                MOV qword ptr [R11 + 0x8],R12
00e1f482  4989cb                  MOV R11,RCX
00e1f485  4989441318              MOV qword ptr [R11 + RDX*0x1 + 0x18],RAX
00e1f48a  4c89d8                  MOV RAX,R11
00e1f48d  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e1f495  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1f49d  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00e1f4a5  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00e1f4ad  4c8b8c2408020000        MOV R9,qword ptr [RSP + 0x208]
00e1f4b5  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e1f4ba  4c8b9c24f0010000        MOV R11,qword ptr [RSP + 0x1f0]
00e1f4c2  4c8ba424f8010000        MOV R12,qword ptr [RSP + 0x1f8]
00e1f4ca  4c8d3d0fab1000          LEA R15,[0xf29fe0]
00e1f4d1  e9c7feffff              JMP 0x00e1f39d
00e1f4d6  4c8d3d03ab1000          LEA R15,[0xf29fe0]
00e1f4dd  0f1f00                  NOP dword ptr [RAX]
00e1f4e0  e9b8feffff              JMP 0x00e1f39d
00e1f4e5  4181ff76de990d          CMP R15D,0xd99de76
00e1f4ec  7520                    JNZ 0x00e1f50e
00e1f4ee  4c8d3debaa1000          LEA R15,[0xf29fe0]
00e1f4f5  4d39fd                  CMP R13,R15
00e1f4f8  0f859ffeffff            JNZ 0x00e1f39d
00e1f4fe  4c8b2e                  MOV R13,qword ptr [RSI]
00e1f501  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e1f505  4889742460              MOV qword ptr [RSP + 0x60],RSI
00e1f50a  31ff                    XOR EDI,EDI
00e1f50c  eb32                    JMP 0x00e1f540
00e1f50e  4c8d3dcbaa1000          LEA R15,[0xf29fe0]
00e1f515  e983feffff              JMP 0x00e1f39d
00e1f51a  4c8d3dbfaa1000          LEA R15,[0xf29fe0]
00e1f521  e977feffff              JMP 0x00e1f39d
00e1f526  4881c4c8010000          ADD RSP,0x1c8
00e1f52d  5d                      POP RBP
00e1f52e  c3                      RET
00e1f52f  4983c510                ADD R13,0x10
00e1f533  48ffc7                  INC RDI
00e1f536  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00e1f53e  6690                    NOP
00e1f540  4839f7                  CMP RDI,RSI
00e1f543  0f8d54feffff            JGE 0x00e1f39d
00e1f549  498b4500                MOV RAX,qword ptr [R13]
00e1f54d  4885c0                  TEST RAX,RAX
00e1f550  74dd                    JZ 0x00e1f52f
00e1f552  817810a495a138          CMP dword ptr [RAX + 0x10],0x38a195a4
00e1f559  75d4                    JNZ 0x00e1f52f
00e1f55b  4c8d159ed21600          LEA R10,[0xf8c800]
00e1f562  4c39d0                  CMP RAX,R10
00e1f565  7542                    JNZ 0x00e1f5a9
00e1f567  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e1f56c  4c89ac2480000000        MOV qword ptr [RSP + 0x80],R13
00e1f574  498b5d08                MOV RBX,qword ptr [R13 + 0x8]
00e1f578  488dbc24f8000000        LEA RDI,[RSP + 0xf8]
00e1f580  488d7fe0                LEA RDI,[RDI + -0x20]
00e1f584  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1f589  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1f58e  e8f84d65ff              CALL 0x0047438b
00e1f593  488b6d00                MOV RBP,qword ptr [RBP]
00e1f597  4c89d0                  MOV RAX,R10
00e1f59a  488d8c24f8000000        LEA RCX,[RSP + 0xf8]
00e1f5a2  e8194c5fff              CALL 0x004141c0
00e1f5a7  eb1c                    JMP 0x00e1f5c5
00e1f5a9  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e1f5ae  e97cffffff              JMP 0x00e1f52f
00e1f5b3  488d8424f8000000        LEA RAX,[RSP + 0xf8]
00e1f5bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1f5c0  e89b4e5fff              CALL 0x00414460
00e1f5c5  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e1f5cd  4885d2                  TEST RDX,RDX
00e1f5d0  0f8494000000            JZ 0x00e1f66a
00e1f5d6  48837a0804              CMP qword ptr [RDX + 0x8],0x4
00e1f5db  75d6                    JNZ 0x00e1f5b3
00e1f5dd  488b12                  MOV RDX,qword ptr [RDX]
00e1f5e0  813a74657874            CMP dword ptr [RDX],0x74786574
00e1f5e6  75cb                    JNZ 0x00e1f5b3
00e1f5e8  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e1f5f0  4c8b12                  MOV R10,qword ptr [RDX]
00e1f5f3  4d85d2                  TEST R10,R10
00e1f5f6  7464                    JZ 0x00e1f65c
00e1f5f8  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e1f5fc  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1f600  4181fbb8cd7807          CMP R11D,0x778cdb8
00e1f607  7435                    JZ 0x00e1f63e
00e1f609  4181fb76de990d          CMP R11D,0xd99de76
00e1f610  7523                    JNZ 0x00e1f635
00e1f612  4c8d1dc7a91000          LEA R11,[0xf29fe0]
00e1f619  4d39da                  CMP R10,R11
00e1f61c  7545                    JNZ 0x00e1f663
00e1f61e  4c8b12                  MOV R10,qword ptr [RDX]
00e1f621  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1f625  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e1f62a  31c0                    XOR EAX,EAX
00e1f62c  31c9                    XOR ECX,ECX
00e1f62e  31db                    XOR EBX,EBX
00e1f630  e9d7000000              JMP 0x00e1f70c
00e1f635  4c8d1da4a91000          LEA R11,[0xf29fe0]
00e1f63c  eb25                    JMP 0x00e1f663
00e1f63e  4c8d1d7bae1100          LEA R11,[0xf3a4c0]
00e1f645  4d39da                  CMP R10,R11
00e1f648  7509                    JNZ 0x00e1f653
00e1f64a  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00e1f64e  488b12                  MOV RDX,qword ptr [RDX]
00e1f651  eb72                    JMP 0x00e1f6c5
00e1f653  4c8d1d86a91000          LEA R11,[0xf29fe0]
00e1f65a  eb07                    JMP 0x00e1f663
00e1f65c  4c8d1d7da91000          LEA R11,[0xf29fe0]
00e1f663  4531d2                  XOR R10D,R10D
00e1f666  31d2                    XOR EDX,EDX
00e1f668  eb5b                    JMP 0x00e1f6c5
00e1f66a  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00e1f672  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1f67a  488b9c24e0010000        MOV RBX,qword ptr [RSP + 0x1e0]
00e1f682  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00e1f687  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e1f68c  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00e1f694  4c8b8c2408020000        MOV R9,qword ptr [RSP + 0x208]
00e1f69c  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e1f6a1  4c8b9c24f0010000        MOV R11,qword ptr [RSP + 0x1f0]
00e1f6a9  4c8ba424f8010000        MOV R12,qword ptr [RSP + 0x1f8]
00e1f6b1  4c8bac2480000000        MOV R13,qword ptr [RSP + 0x80]
00e1f6b9  4c8d3d20a91000          LEA R15,[0xf29fe0]
00e1f6c0  e96afeffff              JMP 0x00e1f52f
00e1f6c5  4889d0                  MOV RAX,RDX
00e1f6c8  4c89d3                  MOV RBX,R10
00e1f6cb  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00e1f6d3  488bbc24f8010000        MOV RDI,qword ptr [RSP + 0x1f8]
00e1f6db  488bb42400020000        MOV RSI,qword ptr [RSP + 0x200]
00e1f6e3  4c8b842408020000        MOV R8,qword ptr [RSP + 0x208]
00e1f6eb  49c7c1ffffffff          MOV R9,-0x1
00e1f6f2  e889526fff              CALL 0x00514980
00e1f6f7  e824065fff              CALL 0x0040fd20
00e1f6fc  0f1f4000                NOP dword ptr [RAX]
00e1f700  e9aefeffff              JMP 0x00e1f5b3
00e1f705  4983c210                ADD R10,0x10
00e1f709  48ffc0                  INC RAX
00e1f70c  4839d0                  CMP RAX,RDX
00e1f70f  0f8d15010000            JGE 0x00e1f82a
00e1f715  4d8b22                  MOV R12,qword ptr [R10]
00e1f718  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1f720  4d85e4                  TEST R12,R12
00e1f723  0f84f5000000            JZ 0x00e1f81e
00e1f729  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e1f72e  4c89542478              MOV qword ptr [RSP + 0x78],R10
00e1f733  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e1f738  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e1f73c  0f1f4000                NOP dword ptr [RAX]
00e1f740  4181fdb8cd7807          CMP R13D,0x778cdb8
00e1f747  7557                    JNZ 0x00e1f7a0
00e1f749  4c8d2d70ad1100          LEA R13,[0xf3a4c0]
00e1f750  4d39ec                  CMP R12,R13
00e1f753  7538                    JNZ 0x00e1f78d
00e1f755  498b3f                  MOV RDI,qword ptr [R15]
00e1f758  498b7708                MOV RSI,qword ptr [R15 + 0x8]
00e1f75c  31c0                    XOR EAX,EAX
00e1f75e  6690                    NOP
00e1f760  e81b9d63ff              CALL 0x00459480
00e1f765  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e1f76a  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e1f76f  4c8d1d6aa81000          LEA R11,[0xf29fe0]
00e1f776  4c8d2d83d01600          LEA R13,[0xf8c800]
00e1f77d  4889d9                  MOV RCX,RBX
00e1f780  4889c3                  MOV RBX,RAX
00e1f783  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e1f788  e978ffffff              JMP 0x00e1f705
00e1f78d  4c8d2d6cd01600          LEA R13,[0xf8c800]
00e1f794  e96cffffff              JMP 0x00e1f705
00e1f7a0  4181fda495a138          CMP R13D,0x38a195a4
00e1f7a7  7569                    JNZ 0x00e1f812
00e1f7a9  4c8d2d50d01600          LEA R13,[0xf8c800]
00e1f7b0  4d39ec                  CMP R12,R13
00e1f7b3  0f854cffffff            JNZ 0x00e1f705
00e1f7b9  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e1f7be  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e1f7c3  488dbc2498000000        LEA RDI,[RSP + 0x98]
00e1f7cb  488d7fe0                LEA RDI,[RDI + -0x20]
00e1f7cf  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1f7d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e1f7e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1f7e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1f7ea  e89c4b65ff              CALL 0x0047438b
00e1f7ef  488b6d00                MOV RBP,qword ptr [RBP]
00e1f7f3  4c89e8                  MOV RAX,R13
00e1f7f6  4c89fb                  MOV RBX,R15
00e1f7f9  488d8c2498000000        LEA RCX,[RSP + 0x98]
00e1f801  e8ba495fff              CALL 0x004141c0
00e1f806  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e1f80b  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e1f810  eb4a                    JMP 0x00e1f85c
00e1f812  4c8d2de7cf1600          LEA R13,[0xf8c800]
00e1f819  e9e7feffff              JMP 0x00e1f705
00e1f81e  4c8d2ddbcf1600          LEA R13,[0xf8c800]
00e1f825  e9dbfeffff              JMP 0x00e1f705
00e1f82a  4989ca                  MOV R10,RCX
00e1f82d  4889da                  MOV RDX,RBX
00e1f830  e990feffff              JMP 0x00e1f6c5
00e1f835  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e1f83a  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e1f842  488d842498000000        LEA RAX,[RSP + 0x98]
00e1f84a  e8114c5fff              CALL 0x00414460
00e1f84f  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e1f854  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e1f85c  4883bc249800000000      CMP qword ptr [RSP + 0x98],0x0
00e1f865  745e                    JZ 0x00e1f8c5
00e1f867  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e1f86f  4c8b02                  MOV R8,qword ptr [RDX]
00e1f872  4d85c0                  TEST R8,R8
00e1f875  7443                    JZ 0x00e1f8ba
00e1f877  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1f87f  90                      NOP
00e1f880  7526                    JNZ 0x00e1f8a8
00e1f882  4c8d0d37ac1100          LEA R9,[0xf3a4c0]
00e1f889  4d39c8                  CMP R8,R9
00e1f88c  7521                    JNZ 0x00e1f8af
00e1f88e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1f892  488b3a                  MOV RDI,qword ptr [RDX]
00e1f895  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1f899  4889cb                  MOV RBX,RCX
00e1f89c  4889c1                  MOV RCX,RAX
00e1f89f  31c0                    XOR EAX,EAX
00e1f8a1  e8da9b63ff              CALL 0x00459480
00e1f8a6  eb8d                    JMP 0x00e1f835
00e1f8a8  4c8d0d11ac1100          LEA R9,[0xf3a4c0]
00e1f8af  4889c3                  MOV RBX,RAX
00e1f8b2  4889c8                  MOV RAX,RCX
00e1f8b5  e97bffffff              JMP 0x00e1f835
00e1f8ba  4889c3                  MOV RBX,RAX
00e1f8bd  4889c8                  MOV RAX,RCX
00e1f8c0  e970ffffff              JMP 0x00e1f835
00e1f8c5  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e1f8ca  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e1f8cf  4c8d1d0aa71000          LEA R11,[0xf29fe0]
00e1f8d6  4c8d2d23cf1600          LEA R13,[0xf8c800]
00e1f8dd  4889cb                  MOV RBX,RCX
00e1f8e0  4889c1                  MOV RCX,RAX
00e1f8e3  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e1f8e8  e918feffff              JMP 0x00e1f705
00e1f8ed  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1f8f2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1f8f7  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e1f8fc  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e1f901  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e1f906  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e1f90b  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e1f910  e8cb2465ff              CALL 0x00471de0
00e1f915  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1f91a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1f91f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e1f924  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e1f929  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e1f92e  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e1f933  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e1f938  e903faffff              JMP 0x00e1f340
