// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.New
// function_id: FUNC-0xea02e0
// entry: 0xea02e0  body_end(excl): 0xea0918
// instructions: 336

00ea02e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea02e4  0f8604060000            JBE 0x00ea08ee
00ea02ea  55                      PUSH RBP
00ea02eb  4889e5                  MOV RBP,RSP
00ea02ee  4883ec78                SUB RSP,0x78
00ea02f2  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00ea02fa  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00ea02ff  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00ea0307  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00ea030f  90                      NOP
00ea0310  488d0509741200          LEA RAX,[0xfc7720]
00ea0317  e8642057ff              CALL 0x00412380
00ea031c  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea0321  488908                  MOV qword ptr [RAX],RCX
00ea0324  833db5923f0100          CMP dword ptr [0x022995e0],0x0
00ea032b  750a                    JNZ 0x00ea0337
00ea032d  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea0335  eb10                    JMP 0x00ea0347
00ea0337  e864395dff              CALL 0x00473ca0
00ea033c  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea0344  498913                  MOV qword ptr [R11],RDX
00ea0347  4889442468              MOV qword ptr [RSP + 0x68],RAX
00ea034c  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0350  488d05c9731200          LEA RAX,[0xfc7720]
00ea0357  e8242057ff              CALL 0x00412380
00ea035c  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea0361  488908                  MOV qword ptr [RAX],RCX
00ea0364  833d75923f0100          CMP dword ptr [0x022995e0],0x0
00ea036b  750a                    JNZ 0x00ea0377
00ea036d  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea0375  eb10                    JMP 0x00ea0387
00ea0377  e824395dff              CALL 0x00473ca0
00ea037c  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea0384  498913                  MOV qword ptr [R11],RDX
00ea0387  4889442460              MOV qword ptr [RSP + 0x60],RAX
00ea038c  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0390  488d05097c1200          LEA RAX,[0xfc7fa0]
00ea0397  e8e41f57ff              CALL 0x00412380
00ea039c  488d0da554c600          LEA RCX,[0x1b05848]
00ea03a3  488908                  MOV qword ptr [RAX],RCX
00ea03a6  833d33923f0100          CMP dword ptr [0x022995e0],0x0
00ea03ad  7507                    JNZ 0x00ea03b6
00ea03af  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00ea03b4  eb0d                    JMP 0x00ea03c3
00ea03b6  e8e5385dff              CALL 0x00473ca0
00ea03bb  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00ea03c0  498913                  MOV qword ptr [R11],RDX
00ea03c3  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea03c8  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea03cc  488d058deb1400          LEA RAX,[0xfeef60]
00ea03d3  e8a81f57ff              CALL 0x00412380
00ea03d8  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea03dd  488908                  MOV qword ptr [RAX],RCX
00ea03e0  833df9913f0100          CMP dword ptr [0x022995e0],0x0
00ea03e7  750a                    JNZ 0x00ea03f3
00ea03e9  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea03f1  eb10                    JMP 0x00ea0403
00ea03f3  e8a8385dff              CALL 0x00473ca0
00ea03f8  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea0400  498913                  MOV qword ptr [R11],RDX
00ea0403  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0407  488d1d3a54c600          LEA RBX,[0x1b05848]
00ea040e  48895810                MOV qword ptr [RAX + 0x10],RBX
00ea0412  833dc7913f0100          CMP dword ptr [0x022995e0],0x0
00ea0419  7507                    JNZ 0x00ea0422
00ea041b  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00ea0420  eb0d                    JMP 0x00ea042f
00ea0422  e879385dff              CALL 0x00473ca0
00ea0427  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00ea042c  498933                  MOV qword ptr [R11],RSI
00ea042f  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea0434  48897018                MOV qword ptr [RAX + 0x18],RSI
00ea0438  488d05e1721200          LEA RAX,[0xfc7720]
00ea043f  90                      NOP
00ea0440  e83b1f57ff              CALL 0x00412380
00ea0445  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea044a  488908                  MOV qword ptr [RAX],RCX
00ea044d  833d8c913f0100          CMP dword ptr [0x022995e0],0x0
00ea0454  750c                    JNZ 0x00ea0462
00ea0456  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea045e  6690                    NOP
00ea0460  eb10                    JMP 0x00ea0472
00ea0462  e839385dff              CALL 0x00473ca0
00ea0467  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea046f  498913                  MOV qword ptr [R11],RDX
00ea0472  4889442448              MOV qword ptr [RSP + 0x48],RAX
00ea0477  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea047b  488d059ee41400          LEA RAX,[0xfee920]
00ea0482  e8f91e57ff              CALL 0x00412380
00ea0487  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea048c  488908                  MOV qword ptr [RAX],RCX
00ea048f  833d4a913f0100          CMP dword ptr [0x022995e0],0x0
00ea0496  750a                    JNZ 0x00ea04a2
00ea0498  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea04a0  eb10                    JMP 0x00ea04b2
00ea04a2  e8f9375dff              CALL 0x00473ca0
00ea04a7  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea04af  498913                  MOV qword ptr [R11],RDX
00ea04b2  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea04b6  488d1d8b53c600          LEA RBX,[0x1b05848]
00ea04bd  48895810                MOV qword ptr [RAX + 0x10],RBX
00ea04c1  833d18913f0100          CMP dword ptr [0x022995e0],0x0
00ea04c8  7507                    JNZ 0x00ea04d1
00ea04ca  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00ea04cf  eb0d                    JMP 0x00ea04de
00ea04d1  e8ca375dff              CALL 0x00473ca0
00ea04d6  488b742468              MOV RSI,qword ptr [RSP + 0x68]
00ea04db  498933                  MOV qword ptr [R11],RSI
00ea04de  4889442440              MOV qword ptr [RSP + 0x40],RAX
00ea04e3  48897018                MOV qword ptr [RAX + 0x18],RSI
00ea04e7  488d05b2761200          LEA RAX,[0xfc7ba0]
00ea04ee  e88d1e57ff              CALL 0x00412380
00ea04f3  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea04f8  488908                  MOV qword ptr [RAX],RCX
00ea04fb  833dde903f0100          CMP dword ptr [0x022995e0],0x0
00ea0502  750a                    JNZ 0x00ea050e
00ea0504  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea050c  eb10                    JMP 0x00ea051e
00ea050e  e88d375dff              CALL 0x00473ca0
00ea0513  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea051b  498913                  MOV qword ptr [R11],RDX
00ea051e  4889442438              MOV qword ptr [RSP + 0x38],RAX
00ea0523  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0527  488d0572791200          LEA RAX,[0xfc7ea0]
00ea052e  e84d1e57ff              CALL 0x00412380
00ea0533  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea0538  488908                  MOV qword ptr [RAX],RCX
00ea053b  833d9e903f0100          CMP dword ptr [0x022995e0],0x0
00ea0542  750a                    JNZ 0x00ea054e
00ea0544  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea054c  eb10                    JMP 0x00ea055e
00ea054e  e84d375dff              CALL 0x00473ca0
00ea0553  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea055b  498913                  MOV qword ptr [R11],RDX
00ea055e  4889442430              MOV qword ptr [RSP + 0x30],RAX
00ea0563  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0567  488d0532781200          LEA RAX,[0xfc7da0]
00ea056e  e80d1e57ff              CALL 0x00412380
00ea0573  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea0578  488908                  MOV qword ptr [RAX],RCX
00ea057b  833d5e903f0100          CMP dword ptr [0x022995e0],0x0
00ea0582  750a                    JNZ 0x00ea058e
00ea0584  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea058c  eb10                    JMP 0x00ea059e
00ea058e  e80d375dff              CALL 0x00473ca0
00ea0593  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea059b  498913                  MOV qword ptr [R11],RDX
00ea059e  4889442428              MOV qword ptr [RSP + 0x28],RAX
00ea05a3  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea05a7  488d0572781200          LEA RAX,[0xfc7e20]
00ea05ae  e8cd1d57ff              CALL 0x00412380
00ea05b3  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea05b8  488908                  MOV qword ptr [RAX],RCX
00ea05bb  833d1e903f0100          CMP dword ptr [0x022995e0],0x0
00ea05c2  750a                    JNZ 0x00ea05ce
00ea05c4  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea05cc  eb10                    JMP 0x00ea05de
00ea05ce  e8cd365dff              CALL 0x00473ca0
00ea05d3  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea05db  498913                  MOV qword ptr [R11],RDX
00ea05de  4889442420              MOV qword ptr [RSP + 0x20],RAX
00ea05e3  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea05e7  488d0532761200          LEA RAX,[0xfc7c20]
00ea05ee  e88d1d57ff              CALL 0x00412380
00ea05f3  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea05f8  488908                  MOV qword ptr [RAX],RCX
00ea05fb  833dde8f3f0100          CMP dword ptr [0x022995e0],0x0
00ea0602  750a                    JNZ 0x00ea060e
00ea0604  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea060c  eb10                    JMP 0x00ea061e
00ea060e  e88d365dff              CALL 0x00473ca0
00ea0613  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea061b  498913                  MOV qword ptr [R11],RDX
00ea061e  4889442418              MOV qword ptr [RSP + 0x18],RAX
00ea0623  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0627  488d05f2761200          LEA RAX,[0xfc7d20]
00ea062e  e84d1d57ff              CALL 0x00412380
00ea0633  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea0638  488908                  MOV qword ptr [RAX],RCX
00ea063b  833d9e8f3f0100          CMP dword ptr [0x022995e0],0x0
00ea0642  750a                    JNZ 0x00ea064e
00ea0644  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea064c  eb10                    JMP 0x00ea065e
00ea064e  e84d365dff              CALL 0x00473ca0
00ea0653  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00ea065b  498913                  MOV qword ptr [R11],RDX
00ea065e  4889442410              MOV qword ptr [RSP + 0x10],RAX
00ea0663  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea0667  488d05b25f2000          LEA RAX,[0x10a6620]
00ea066e  e80d1d57ff              CALL 0x00412380
00ea0673  833d668f3f0100          CMP dword ptr [0x022995e0],0x0
00ea067a  750a                    JNZ 0x00ea0686
00ea067c  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00ea0684  eb10                    JMP 0x00ea0696
00ea0686  e815365dff              CALL 0x00473ca0
00ea068b  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00ea0693  49890b                  MOV qword ptr [R11],RCX
00ea0696  488908                  MOV qword ptr [RAX],RCX
00ea0699  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00ea069e  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea06a2  833d378f3f0100          CMP dword ptr [0x022995e0],0x0
00ea06a9  750a                    JNZ 0x00ea06b5
00ea06ab  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00ea06b3  eb10                    JMP 0x00ea06c5
00ea06b5  e8e6355dff              CALL 0x00473ca0
00ea06ba  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00ea06c2  49890b                  MOV qword ptr [R11],RCX
00ea06c5  48894810                MOV qword ptr [RAX + 0x10],RCX
00ea06c9  488d0d7851c600          LEA RCX,[0x1b05848]
00ea06d0  48894818                MOV qword ptr [RAX + 0x18],RCX
00ea06d4  833d058f3f0100          CMP dword ptr [0x022995e0],0x0
00ea06db  7507                    JNZ 0x00ea06e4
00ea06dd  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea06e2  eb0d                    JMP 0x00ea06f1
00ea06e4  e8b7355dff              CALL 0x00473ca0
00ea06e9  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea06ee  498913                  MOV qword ptr [R11],RDX
00ea06f1  48895020                MOV qword ptr [RAX + 0x20],RDX
00ea06f5  488d1544e2c500          LEA RDX,[0x1afe940]
00ea06fc  48895028                MOV qword ptr [RAX + 0x28],RDX
00ea0700  833dd98e3f0100          CMP dword ptr [0x022995e0],0x0
00ea0707  7507                    JNZ 0x00ea0710
00ea0709  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00ea070e  eb0d                    JMP 0x00ea071d
00ea0710  e88b355dff              CALL 0x00473ca0
00ea0715  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00ea071a  498913                  MOV qword ptr [R11],RDX
00ea071d  48895030                MOV qword ptr [RAX + 0x30],RDX
00ea0721  488d15a8afc500          LEA RDX,[0x1afb6d0]
00ea0728  48895038                MOV qword ptr [RAX + 0x38],RDX
00ea072c  488d158d863f01          LEA RDX,[0x2298dc0]
00ea0733  48895040                MOV qword ptr [RAX + 0x40],RDX
00ea0737  488d15baafc500          LEA RDX,[0x1afb6f8]
00ea073e  48895048                MOV qword ptr [RAX + 0x48],RDX
00ea0742  833d978e3f0100          CMP dword ptr [0x022995e0],0x0
00ea0749  7507                    JNZ 0x00ea0752
00ea074b  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea0750  eb0d                    JMP 0x00ea075f
00ea0752  e849355dff              CALL 0x00473ca0
00ea0757  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea075c  498913                  MOV qword ptr [R11],RDX
00ea075f  48895050                MOV qword ptr [RAX + 0x50],RDX
00ea0763  48894858                MOV qword ptr [RAX + 0x58],RCX
00ea0767  833d728e3f0100          CMP dword ptr [0x022995e0],0x0
00ea076e  7507                    JNZ 0x00ea0777
00ea0770  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00ea0775  eb0d                    JMP 0x00ea0784
00ea0777  e824355dff              CALL 0x00473ca0
00ea077c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00ea0781  49890b                  MOV qword ptr [R11],RCX
00ea0784  48894860                MOV qword ptr [RAX + 0x60],RCX
00ea0788  488d0dc102c600          LEA RCX,[0x1b00a50]
00ea078f  48894868                MOV qword ptr [RAX + 0x68],RCX
00ea0793  833d468e3f0100          CMP dword ptr [0x022995e0],0x0
00ea079a  7507                    JNZ 0x00ea07a3
00ea079c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea07a1  eb0d                    JMP 0x00ea07b0
00ea07a3  e8f8345dff              CALL 0x00473ca0
00ea07a8  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea07ad  49890b                  MOV qword ptr [R11],RCX
00ea07b0  48894870                MOV qword ptr [RAX + 0x70],RCX
00ea07b4  488d0dcd02c600          LEA RCX,[0x1b00a88]
00ea07bb  48894878                MOV qword ptr [RAX + 0x78],RCX
00ea07bf  833d1a8e3f0100          CMP dword ptr [0x022995e0],0x0
00ea07c6  7507                    JNZ 0x00ea07cf
00ea07c8  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00ea07cd  eb0d                    JMP 0x00ea07dc
00ea07cf  e8cc345dff              CALL 0x00473ca0
00ea07d4  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00ea07d9  49890b                  MOV qword ptr [R11],RCX
00ea07dc  48898880000000          MOV qword ptr [RAX + 0x80],RCX
00ea07e3  488d0d36afc500          LEA RCX,[0x1afb720]
00ea07ea  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00ea07f1  833de88d3f0100          CMP dword ptr [0x022995e0],0x0
00ea07f8  7508                    JNZ 0x00ea0802
00ea07fa  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea07ff  90                      NOP
00ea0800  eb0d                    JMP 0x00ea080f
00ea0802  e899345dff              CALL 0x00473ca0
00ea0807  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea080c  49890b                  MOV qword ptr [R11],RCX
00ea080f  48898890000000          MOV qword ptr [RAX + 0x90],RCX
00ea0816  488d0d2bafc500          LEA RCX,[0x1afb748]
00ea081d  48898898000000          MOV qword ptr [RAX + 0x98],RCX
00ea0824  833db58d3f0100          CMP dword ptr [0x022995e0],0x0
00ea082b  7507                    JNZ 0x00ea0834
00ea082d  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00ea0832  eb0d                    JMP 0x00ea0841
00ea0834  e867345dff              CALL 0x00473ca0
00ea0839  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00ea083e  49890b                  MOV qword ptr [R11],RCX
00ea0841  488988a0000000          MOV qword ptr [RAX + 0xa0],RCX
00ea0848  488d0d21afc500          LEA RCX,[0x1afb770]
00ea084f  488988a8000000          MOV qword ptr [RAX + 0xa8],RCX
00ea0856  833d838d3f0100          CMP dword ptr [0x022995e0],0x0
00ea085d  7507                    JNZ 0x00ea0866
00ea085f  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea0864  eb0d                    JMP 0x00ea0873
00ea0866  e835345dff              CALL 0x00473ca0
00ea086b  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00ea0870  49890b                  MOV qword ptr [R11],RCX
00ea0873  488988b0000000          MOV qword ptr [RAX + 0xb0],RCX
00ea087a  488d0d17afc500          LEA RCX,[0x1afb798]
00ea0881  488988b8000000          MOV qword ptr [RAX + 0xb8],RCX
00ea0888  833d518d3f0100          CMP dword ptr [0x022995e0],0x0
00ea088f  7507                    JNZ 0x00ea0898
00ea0891  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00ea0896  eb0d                    JMP 0x00ea08a5
00ea0898  e803345dff              CALL 0x00473ca0
00ea089d  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00ea08a2  49890b                  MOV qword ptr [R11],RCX
00ea08a5  488988c0000000          MOV qword ptr [RAX + 0xc0],RCX
00ea08ac  488d0dbde0c500          LEA RCX,[0x1afe970]
00ea08b3  488988c8000000          MOV qword ptr [RAX + 0xc8],RCX
00ea08ba  833d1f8d3f0100          CMP dword ptr [0x022995e0],0x0
00ea08c1  7507                    JNZ 0x00ea08ca
00ea08c3  488b4c2410              MOV RCX,qword ptr [RSP + 0x10]
00ea08c8  eb0d                    JMP 0x00ea08d7
00ea08ca  e8d1335dff              CALL 0x00473ca0
00ea08cf  488b4c2410              MOV RCX,qword ptr [RSP + 0x10]
00ea08d4  49890b                  MOV qword ptr [R11],RCX
00ea08d7  488988d0000000          MOV qword ptr [RAX + 0xd0],RCX
00ea08de  4889c3                  MOV RBX,RAX
00ea08e1  488d050035c700          LEA RAX,[0x1b13de8]
00ea08e8  4883c478                ADD RSP,0x78
00ea08ec  5d                      POP RBP
00ea08ed  c3                      RET
00ea08ee  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea08f3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea08f8  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00ea08fd  0f1f00                  NOP dword ptr [RAX]
00ea0900  e8db145dff              CALL 0x00471de0
00ea0905  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea090a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea090f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00ea0914  e9c7f9ffff              JMP 0x00ea02e0
