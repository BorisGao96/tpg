// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/configs::app/configs.Init
// function_id: FUNC-0x8c0640
// entry: 0x8c0640  body_end(excl): 0x8c0849
// instructions: 121

008c0640  493b6610                CMP RSP,qword ptr [R14 + 0x10]
008c0644  0f86f1010000            JBE 0x008c083b
008c064a  55                      PUSH RBP
008c064b  4889e5                  MOV RBP,RSP
008c064e  4883ec48                SUB RSP,0x48
008c0652  488b05ef119a01          MOV RAX,qword ptr [0x02261848]
008c0659  90                      NOP
008c065a  488d1dab738300          LEA RBX,[0x10f7a0c]
008c0661  b90a000000              MOV ECX,0xa
008c0666  488d3d50a88400          LEA RDI,[0x110aebd]
008c066d  be1a000000              MOV ESI,0x1a
008c0672  4c8d0528d98600          LEA R8,[0x112dfa1]
008c0679  41b938000000            MOV R9D,0x38
008c067f  90                      NOP
008c0680  e8bb56c7ff              CALL 0x00535d40
008c0685  4889442440              MOV qword ptr [RSP + 0x40],RAX
008c068a  488b15b7119a01          MOV RDX,qword ptr [0x02261848]
008c0691  90                      NOP
008c0692  488d1d7d738300          LEA RBX,[0x10f7a16]
008c0699  b90a000000              MOV ECX,0xa
008c069e  488d3d32988200          LEA RDI,[0x10e9ed7]
008c06a5  be04000000              MOV ESI,0x4
008c06aa  4c8d0568398700          LEA R8,[0x1134019]
008c06b1  41b943000000            MOV R9D,0x43
008c06b7  4889d0                  MOV RAX,RDX
008c06ba  e88156c7ff              CALL 0x00535d40
008c06bf  488b0de23d9a01          MOV RCX,qword ptr [0x022644a8]
008c06c6  90                      NOP
008c06c7  4883f901                CMP RCX,0x1
008c06cb  0f825d010000            JC 0x008c082e
008c06d1  4889442438              MOV qword ptr [RSP + 0x38],RAX
008c06d6  488b056b119a01          MOV RAX,qword ptr [0x02261848]
008c06dd  48ffc9                  DEC RCX
008c06e0  488b15b93d9a01          MOV RDX,qword ptr [0x022644a0]
008c06e7  488b3dc23d9a01          MOV RDI,qword ptr [0x022644b0]
008c06ee  48ffcf                  DEC RDI
008c06f1  4889fe                  MOV RSI,RDI
008c06f4  48f7de                  NEG RSI
008c06f7  48c1fe3f                SAR RSI,0x3f
008c06fb  83e610                  AND ESI,0x10
008c06fe  488d1c32                LEA RBX,[RDX + RSI*0x1]
008c0702  e8596cc7ff              CALL 0x00537360
008c0707  488b542440              MOV RDX,qword ptr [RSP + 0x40]
008c070c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
008c0710  4885f6                  TEST RSI,RSI
008c0713  742b                    JZ 0x008c0740
008c0715  488b0dcc139a01          MOV RCX,qword ptr [0x02261ae8]
008c071c  488b12                  MOV RDX,qword ptr [RDX]
008c071f  48897168                MOV qword ptr [RCX + 0x68],RSI
008c0723  833db68e9d0100          CMP dword ptr [0x022995e0],0x0
008c072a  7410                    JZ 0x008c073c
008c072c  e88f35bbff              CALL 0x00473cc0
008c0731  498913                  MOV qword ptr [R11],RDX
008c0734  488b5960                MOV RBX,qword ptr [RCX + 0x60]
008c0738  49895b08                MOV qword ptr [R11 + 0x8],RBX
008c073c  48895160                MOV qword ptr [RCX + 0x60],RDX
008c0740  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
008c0745  488b5108                MOV RDX,qword ptr [RCX + 0x8]
008c0749  4885d2                  TEST RDX,RDX
008c074c  742b                    JZ 0x008c0779
008c074e  488b1d93139a01          MOV RBX,qword ptr [0x02261ae8]
008c0755  488b09                  MOV RCX,qword ptr [RCX]
008c0758  48895378                MOV qword ptr [RBX + 0x78],RDX
008c075c  833d7d8e9d0100          CMP dword ptr [0x022995e0],0x0
008c0763  7410                    JZ 0x008c0775
008c0765  e85635bbff              CALL 0x00473cc0
008c076a  49890b                  MOV qword ptr [R11],RCX
008c076d  488b5370                MOV RDX,qword ptr [RBX + 0x70]
008c0771  49895308                MOV qword ptr [R11 + 0x8],RDX
008c0775  48894b70                MOV qword ptr [RBX + 0x70],RCX
008c0779  488b0568139a01          MOV RAX,qword ptr [0x02261ae8]
008c0780  e83be3ffff              CALL 0x008beac0
008c0785  4885c0                  TEST RAX,RAX
008c0788  740b                    JZ 0x008c0795
008c078a  0f8595000000            JNZ 0x008c0825
008c0790  e994000000              JMP 0x008c0829
008c0795  488b0d640f9a01          MOV RCX,qword ptr [0x02261700]
008c079c  488b0545139a01          MOV RAX,qword ptr [0x02261ae8]
008c07a3  488d1df6c26400          LEA RBX,[0xf0caa0]
008c07aa  31ff                    XOR EDI,EDI
008c07ac  31f6                    XOR ESI,ESI
008c07ae  4989f0                  MOV R8,RSI
008c07b1  e80ac1ffff              CALL 0x008bc8c0
008c07b6  4885c0                  TEST RAX,RAX
008c07b9  7404                    JZ 0x008c07bf
008c07bb  755b                    JNZ 0x008c0818
008c07bd  eb61                    JMP 0x008c0820
008c07bf  90                      NOP
008c07c0  e89b000000              CALL 0x008c0860
008c07c5  4885c0                  TEST RAX,RAX
008c07c8  7543                    JNZ 0x008c080d
008c07ca  488b0517139a01          MOV RAX,qword ptr [0x02261ae8]
008c07d1  90                      NOP
008c07d2  e8c9a2ffff              CALL 0x008baaa0
008c07d7  488b0d0a139a01          MOV RCX,qword ptr [0x02261ae8]
008c07de  8401                    TEST byte ptr [RCX],AL
008c07e0  90                      NOP
008c07e1  833df88d9d0100          CMP dword ptr [0x022995e0],0x0
008c07e8  740f                    JZ 0x008c07f9
008c07ea  488b8188010000          MOV RAX,qword ptr [RCX + 0x188]
008c07f1  e8aa34bbff              CALL 0x00473ca0
008c07f6  498903                  MOV qword ptr [R11],RAX
008c07f9  488d0508eb0f01          LEA RAX,[0x19bf308]
008c0800  48898188010000          MOV qword ptr [RCX + 0x188],RAX
008c0807  4883c448                ADD RSP,0x48
008c080b  5d                      POP RBP
008c080c  c3                      RET
008c080d  7404                    JZ 0x008c0813
008c080f  488b4008                MOV RAX,qword ptr [RAX + 0x8]
008c0813  e8a8c3b7ff              CALL 0x0043cbc0
008c0818  488b4008                MOV RAX,qword ptr [RAX + 0x8]
008c081c  0f1f4000                NOP dword ptr [RAX]
008c0820  e89bc3b7ff              CALL 0x0043cbc0
008c0825  488b4008                MOV RAX,qword ptr [RAX + 0x8]
008c0829  e892c3b7ff              CALL 0x0043cbc0
008c082e  b801000000              MOV EAX,0x1
008c0833  31c9                    XOR ECX,ECX
008c0835  e8e638bbff              CALL 0x00474120
008c083b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
008c0840  e89b15bbff              CALL 0x00471de0
008c0845  e9f6fdffff              JMP 0x008c0640
