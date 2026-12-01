// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1
// function_id: FUNC-0xe2b3e0
// entry: 0xe2b3e0  body_end(excl): 0xe2b584
// instructions: 90

00e2b3e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e2b3e4  0f8671010000            JBE 0x00e2b55b
00e2b3ea  55                      PUSH RBP
00e2b3eb  4889e5                  MOV RBP,RSP
00e2b3ee  4883ec70                SUB RSP,0x70
00e2b3f2  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e2b3fa  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e2b402  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e2b40a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e2b40e  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e2b413  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e2b417  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e2b41c  0f1f4000                NOP dword ptr [RAX]
00e2b420  e8dbce6aff              CALL 0x004d8300
00e2b425  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e2b42a  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e2b42f  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e2b434  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e2b439  488b32                  MOV RSI,qword ptr [RDX]
00e2b43c  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e2b444  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e2b44c  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e2b454  ffd6                    CALL RSI
00e2b456  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e2b45b  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e2b460  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e2b465  e896ce6aff              CALL 0x004d8300
00e2b46a  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e2b46f  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e2b474  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00e2b479  488d0500612300          LEA RAX,[0x1061580]
00e2b480  e8fb6e5eff              CALL 0x00412380
00e2b485  488d0d14010000          LEA RCX,[0xe2b5a0]
00e2b48c  488908                  MOV qword ptr [RAX],RCX
00e2b48f  833d4ae1460100          CMP dword ptr [0x022995e0],0x0
00e2b496  7508                    JNZ 0x00e2b4a0
00e2b498  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e2b49d  eb0e                    JMP 0x00e2b4ad
00e2b4a0  e8fb8764ff              CALL 0x00473ca0
00e2b4a5  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e2b4aa  49890b                  MOV qword ptr [R11],RCX
00e2b4ad  48894808                MOV qword ptr [RAX + 0x8],RCX
00e2b4b1  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e2b4b6  48894810                MOV qword ptr [RAX + 0x10],RCX
00e2b4ba  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00e2b4bf  48894818                MOV qword ptr [RAX + 0x18],RCX
00e2b4c3  833d16e1460100          CMP dword ptr [0x022995e0],0x0
00e2b4ca  7507                    JNZ 0x00e2b4d3
00e2b4cc  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e2b4d1  eb0d                    JMP 0x00e2b4e0
00e2b4d3  e8c88764ff              CALL 0x00473ca0
00e2b4d8  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e2b4dd  49890b                  MOV qword ptr [R11],RCX
00e2b4e0  48894820                MOV qword ptr [RAX + 0x20],RCX
00e2b4e4  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e2b4e9  48894828                MOV qword ptr [RAX + 0x28],RCX
00e2b4ed  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e2b4f2  48894830                MOV qword ptr [RAX + 0x30],RCX
00e2b4f6  833de3e0460100          CMP dword ptr [0x022995e0],0x0
00e2b4fd  7514                    JNZ 0x00e2b513
00e2b4ff  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e2b504  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e2b50c  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e2b511  eb22                    JMP 0x00e2b535
00e2b513  e8c88764ff              CALL 0x00473ce0
00e2b518  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e2b51d  49890b                  MOV qword ptr [R11],RCX
00e2b520  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e2b528  49895308                MOV qword ptr [R11 + 0x8],RDX
00e2b52c  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e2b531  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e2b535  48894838                MOV qword ptr [RAX + 0x38],RCX
00e2b539  48895040                MOV qword ptr [RAX + 0x40],RDX
00e2b53d  48895848                MOV qword ptr [RAX + 0x48],RBX
00e2b541  e8facf61ff              CALL 0x00448540
00e2b546  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e2b54b  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e2b550  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e2b555  4883c470                ADD RSP,0x70
00e2b559  5d                      POP RBP
00e2b55a  c3                      RET
00e2b55b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e2b560  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e2b565  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e2b56a  e8d16764ff              CALL 0x00471d40
00e2b56f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e2b574  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e2b579  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e2b57e  6690                    NOP
00e2b580  e95bfeffff              JMP 0x00e2b3e0
