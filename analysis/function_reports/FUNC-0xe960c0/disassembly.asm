// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func2
// function_id: FUNC-0xe960c0
// entry: 0xe960c0  body_end(excl): 0xe961e4
// instructions: 69

00e960c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e960c4  0f860c010000            JBE 0x00e961d6
00e960ca  55                      PUSH RBP
00e960cb  4889e5                  MOV RBP,RSP
00e960ce  4883ec20                SUB RSP,0x20
00e960d2  66440fd67c2418          MOVQ qword ptr [RSP + 0x18],XMM15
00e960d9  c644241700              MOV byte ptr [RSP + 0x17],0x0
00e960de  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e960e2  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e960e6  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00e960ea  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e960ee  488d3dab9bb200          LEA RDI,[0x19bfca0]
00e960f5  48897c2418              MOV qword ptr [RSP + 0x18],RDI
00e960fa  c644241701              MOV byte ptr [RSP + 0x17],0x1
00e960ff  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00e96103  488b09                  MOV RCX,qword ptr [RCX]
00e96106  4883ff06                CMP RDI,0x6
00e9610a  7514                    JNZ 0x00e96120
00e9610c  8139616c7761            CMP dword ptr [RCX],0x61776c61
00e96112  750c                    JNZ 0x00e96120
00e96114  668179047973            CMP word ptr [RCX + 0x4],0x7379
00e9611a  7409                    JZ 0x00e96125
00e9611c  0f1f4000                NOP dword ptr [RAX]
00e96120  4885ff                  TEST RDI,RDI
00e96123  7528                    JNZ 0x00e9614d
00e96125  48c7460806000000        MOV qword ptr [RSI + 0x8],0x6
00e9612d  833dac34400100          CMP dword ptr [0x022995e0],0x0
00e96134  740b                    JZ 0x00e96141
00e96136  488b0e                  MOV RCX,qword ptr [RSI]
00e96139  e862db5dff              CALL 0x00473ca0
00e9613e  49890b                  MOV qword ptr [R11],RCX
00e96141  488d0df4c32500          LEA RCX,[0x10f253c]
00e96148  48890e                  MOV qword ptr [RSI],RCX
00e9614b  eb34                    JMP 0x00e96181
00e9614d  4883ff04                CMP RDI,0x4
00e96151  752e                    JNZ 0x00e96181
00e96153  81396e6f6e65            CMP dword ptr [RCX],0x656e6f6e
00e96159  7526                    JNZ 0x00e96181
00e9615b  48c7460803000000        MOV qword ptr [RSI + 0x8],0x3
00e96163  833d7634400100          CMP dword ptr [0x022995e0],0x0
00e9616a  740b                    JZ 0x00e96177
00e9616c  488b0e                  MOV RCX,qword ptr [RSI]
00e9616f  e82cdb5dff              CALL 0x00473ca0
00e96174  49890b                  MOV qword ptr [R11],RCX
00e96177  488d0de6372500          LEA RCX,[0x10e9964]
00e9617e  48890e                  MOV qword ptr [RSI],RCX
00e96181  48837e0803              CMP qword ptr [RSI + 0x8],0x3
00e96186  751f                    JNZ 0x00e961a7
00e96188  488b0e                  MOV RCX,qword ptr [RSI]
00e9618b  6681396c6c              CMP word ptr [RCX],0x6c6c
00e96190  7515                    JNZ 0x00e961a7
00e96192  8079026d                CMP byte ptr [RCX + 0x2],0x6d
00e96196  750f                    JNZ 0x00e961a7
00e96198  488d1d1977c500          LEA RBX,[0x1aed8b8]
00e9619f  90                      NOP
00e961a0  e83b4357ff              CALL 0x0040a4e0
00e961a5  eb0f                    JMP 0x00e961b6
00e961a7  4889d0                  MOV RAX,RDX
00e961aa  488d1d0777c500          LEA RBX,[0x1aed8b8]
00e961b1  e82a4357ff              CALL 0x0040a4e0
00e961b6  c644241700              MOV byte ptr [RSP + 0x17],0x0
00e961bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e961c0  e8fbb00000              CALL 0x00ea12c0
00e961c5  4883c420                ADD RSP,0x20
00e961c9  5d                      POP RBP
00e961ca  c3                      RET
00e961d6  e865bb5dff              CALL 0x00471d40
00e961db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e961e0  e9dbfeffff              JMP 0x00e960c0
