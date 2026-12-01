// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveImageForm
// function_id: FUNC-0xd49160
// entry: 0xd49160  body_end(excl): 0xd497e5
// instructions: 372

00d49160  4c8d6424d8              LEA R12,[RSP + -0x28]
00d49165  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d49169  0f8613060000            JBE 0x00d49782
00d4916f  55                      PUSH RBP
00d49170  4889e5                  MOV RBP,RSP
00d49173  4881eca0000000          SUB RSP,0xa0
00d4917a  4c899c24f0000000        MOV qword ptr [RSP + 0xf0],R11
00d49182  4c898424d8000000        MOV qword ptr [RSP + 0xd8],R8
00d4918a  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d49192  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00d4919a  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d491a2  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00d491aa  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00d491b2  4c899424e8000000        MOV qword ptr [RSP + 0xe8],R10
00d491ba  488d05dfa72400          LEA RAX,[0xf939a0]
00d491c1  4c89cb                  MOV RBX,R9
00d491c4  e8978a7dff              CALL 0x00521c60
00d491c9  4885ff                  TEST RDI,RDI
00d491cc  0f859f050000            JNZ 0x00d49771
00d491d2  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d491d7  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d491dc  0f1f4000                NOP dword ptr [RAX]
00d491e0  e8fb9b6cff              CALL 0x00412de0
00d491e5  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d491ed  90                      NOP
00d491ee  4889c3                  MOV RBX,RAX
00d491f1  488d0d48073a00          LEA RCX,[0x10e9940]
00d491f8  bf03000000              MOV EDI,0x3
00d491fd  488d05bc173000          LEA RAX,[0x104a9c0]
00d49204  e857ec6cff              CALL 0x00417e60
00d49209  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4920d  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d49211  48ffc3                  INC RBX
00d49214  488b10                  MOV RDX,qword ptr [RAX]
00d49217  4839d9                  CMP RCX,RBX
00d4921a  734c                    JNC 0x00d49268
00d4921c  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d49224  4889d0                  MOV RAX,RDX
00d49227  bf01000000              MOV EDI,0x1
00d4922c  488d358d121f00          LEA RSI,[0xf3a4c0]
00d49233  e8a8c470ff              CALL 0x004556e0
00d49238  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00d49240  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d49244  833d9503550100          CMP dword ptr [0x022995e0],0x0
00d4924b  740f                    JZ 0x00d4925c
00d4924d  e86eaa72ff              CALL 0x00473cc0
00d49252  498903                  MOV qword ptr [R11],RAX
00d49255  488b32                  MOV RSI,qword ptr [RDX]
00d49258  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4925c  488902                  MOV qword ptr [RDX],RAX
00d4925f  4889c1                  MOV RCX,RAX
00d49262  4889d0                  MOV RAX,RDX
00d49265  4889ca                  MOV RDX,RCX
00d49268  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4926c  488d73ff                LEA RSI,[RBX + -0x1]
00d49270  48c1e604                SHL RSI,0x4
00d49274  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00d4927c  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d49281  833d5803550100          CMP dword ptr [0x022995e0],0x0
00d49288  750a                    JNZ 0x00d49294
00d4928a  4c8b8424b0000000        MOV R8,qword ptr [RSP + 0xb0]
00d49292  eb18                    JMP 0x00d492ac
00d49294  e827aa72ff              CALL 0x00473cc0
00d49299  4c8b8424b0000000        MOV R8,qword ptr [RSP + 0xb0]
00d492a1  4d8903                  MOV qword ptr [R11],R8
00d492a4  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d492a8  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d492ac  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d492b0  90                      NOP
00d492b1  488d0508173000          LEA RAX,[0x104a9c0]
00d492b8  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d492c0  488d0d98c13a00          LEA RCX,[0x10f545f]
00d492c7  bf08000000              MOV EDI,0x8
00d492cc  e88feb6cff              CALL 0x00417e60
00d492d1  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d492d5  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d492d9  48ffc3                  INC RBX
00d492dc  488b10                  MOV RDX,qword ptr [RAX]
00d492df  90                      NOP
00d492e0  4839d9                  CMP RCX,RBX
00d492e3  7350                    JNC 0x00d49335
00d492e5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d492ed  4889d0                  MOV RAX,RDX
00d492f0  bf01000000              MOV EDI,0x1
00d492f5  488d35c4111f00          LEA RSI,[0xf3a4c0]
00d492fc  0f1f4000                NOP dword ptr [RAX]
00d49300  e8dbc370ff              CALL 0x004556e0
00d49305  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d4930d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d49311  833dc802550100          CMP dword ptr [0x022995e0],0x0
00d49318  740f                    JZ 0x00d49329
00d4931a  e8a1a972ff              CALL 0x00473cc0
00d4931f  498903                  MOV qword ptr [R11],RAX
00d49322  488b32                  MOV RSI,qword ptr [RDX]
00d49325  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49329  488902                  MOV qword ptr [RDX],RAX
00d4932c  4889c1                  MOV RCX,RAX
00d4932f  4889d0                  MOV RAX,RDX
00d49332  4889ca                  MOV RDX,RCX
00d49335  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49339  488d73ff                LEA RSI,[RBX + -0x1]
00d4933d  48c1e604                SHL RSI,0x4
00d49341  4c8b8424c8000000        MOV R8,qword ptr [RSP + 0xc8]
00d49349  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d4934e  833d8b02550100          CMP dword ptr [0x022995e0],0x0
00d49355  750b                    JNZ 0x00d49362
00d49357  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00d4935f  90                      NOP
00d49360  eb18                    JMP 0x00d4937a
00d49362  e859a972ff              CALL 0x00473cc0
00d49367  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00d4936f  4d8903                  MOV qword ptr [R11],R8
00d49372  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d49376  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d4937a  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d4937e  90                      NOP
00d4937f  488d053a163000          LEA RAX,[0x104a9c0]
00d49386  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4938e  488d0d4baf3a00          LEA RCX,[0x10f42e0]
00d49395  bf07000000              MOV EDI,0x7
00d4939a  e8c1ea6cff              CALL 0x00417e60
00d4939f  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d493a3  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d493a7  48ffc3                  INC RBX
00d493aa  488b10                  MOV RDX,qword ptr [RAX]
00d493ad  4839d9                  CMP RCX,RBX
00d493b0  734c                    JNC 0x00d493fe
00d493b2  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d493ba  4889d0                  MOV RAX,RDX
00d493bd  bf01000000              MOV EDI,0x1
00d493c2  488d35f7101f00          LEA RSI,[0xf3a4c0]
00d493c9  e812c370ff              CALL 0x004556e0
00d493ce  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d493d6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d493da  833dff01550100          CMP dword ptr [0x022995e0],0x0
00d493e1  740f                    JZ 0x00d493f2
00d493e3  e8d8a872ff              CALL 0x00473cc0
00d493e8  498903                  MOV qword ptr [R11],RAX
00d493eb  488b32                  MOV RSI,qword ptr [RDX]
00d493ee  49897308                MOV qword ptr [R11 + 0x8],RSI
00d493f2  488902                  MOV qword ptr [RDX],RAX
00d493f5  4889c1                  MOV RCX,RAX
00d493f8  4889d0                  MOV RAX,RDX
00d493fb  4889ca                  MOV RDX,RCX
00d493fe  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49402  488d73ff                LEA RSI,[RBX + -0x1]
00d49406  48c1e604                SHL RSI,0x4
00d4940a  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00d49412  48897c3208              MOV qword ptr [RDX + RSI*0x1 + 0x8],RDI
00d49417  833dc201550100          CMP dword ptr [0x022995e0],0x0
00d4941e  6690                    NOP
00d49420  750a                    JNZ 0x00d4942c
00d49422  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00d4942a  eb18                    JMP 0x00d49444
00d4942c  e88fa872ff              CALL 0x00473cc0
00d49431  488bbc24d0000000        MOV RDI,qword ptr [RSP + 0xd0]
00d49439  49893b                  MOV qword ptr [R11],RDI
00d4943c  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d49440  4d894308                MOV qword ptr [R11 + 0x8],R8
00d49444  48893c32                MOV qword ptr [RDX + RSI*0x1],RDI
00d49448  31c0                    XOR EAX,EAX
00d4944a  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d4944f  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d49454  e8a70371ff              CALL 0x00459800
00d49459  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d4945e  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d49463  488d0d28233b00          LEA RCX,[0x10fb792]
00d4946a  bf0d000000              MOV EDI,0xd
00d4946f  488d054a153000          LEA RAX,[0x104a9c0]
00d49476  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4947e  6690                    NOP
00d49480  e8dbe96cff              CALL 0x00417e60
00d49485  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d49489  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d4948d  48ffc3                  INC RBX
00d49490  488b10                  MOV RDX,qword ptr [RAX]
00d49493  4839d9                  CMP RCX,RBX
00d49496  7346                    JNC 0x00d494de
00d49498  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d4949d  4889d0                  MOV RAX,RDX
00d494a0  bf01000000              MOV EDI,0x1
00d494a5  488d3514101f00          LEA RSI,[0xf3a4c0]
00d494ac  e82fc270ff              CALL 0x004556e0
00d494b1  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d494b6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d494ba  833d1f01550100          CMP dword ptr [0x022995e0],0x0
00d494c1  740f                    JZ 0x00d494d2
00d494c3  e8f8a772ff              CALL 0x00473cc0
00d494c8  498903                  MOV qword ptr [R11],RAX
00d494cb  488b32                  MOV RSI,qword ptr [RDX]
00d494ce  49897308                MOV qword ptr [R11 + 0x8],RSI
00d494d2  488902                  MOV qword ptr [RDX],RAX
00d494d5  4889c1                  MOV RCX,RAX
00d494d8  4889d0                  MOV RAX,RDX
00d494db  4889ca                  MOV RDX,RCX
00d494de  48895808                MOV qword ptr [RAX + 0x8],RBX
00d494e2  488d73ff                LEA RSI,[RBX + -0x1]
00d494e6  48c1e604                SHL RSI,0x4
00d494ea  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00d494ef  4c89443208              MOV qword ptr [RDX + RSI*0x1 + 0x8],R8
00d494f4  833de500550100          CMP dword ptr [0x022995e0],0x0
00d494fb  7507                    JNZ 0x00d49504
00d494fd  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d49502  eb15                    JMP 0x00d49519
00d49504  e8b7a772ff              CALL 0x00473cc0
00d49509  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d4950e  4d8903                  MOV qword ptr [R11],R8
00d49511  4c8b0c32                MOV R9,qword ptr [RDX + RSI*0x1]
00d49515  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d49519  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d4951d  90                      NOP
00d4951e  488d059b143000          LEA RAX,[0x104a9c0]
00d49525  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4952d  488d0dbade3a00          LEA RCX,[0x10f73ee]
00d49534  bf09000000              MOV EDI,0x9
00d49539  e822e96cff              CALL 0x00417e60
00d4953e  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d49542  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d49546  48ffc3                  INC RBX
00d49549  488b10                  MOV RDX,qword ptr [RAX]
00d4954c  4839d9                  CMP RCX,RBX
00d4954f  734a                    JNC 0x00d4959b
00d49551  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d49556  4889d0                  MOV RAX,RDX
00d49559  bf01000000              MOV EDI,0x1
00d4955e  488d355b0f1f00          LEA RSI,[0xf3a4c0]
00d49565  e876c170ff              CALL 0x004556e0
00d4956a  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00d4956f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d49573  833d6600550100          CMP dword ptr [0x022995e0],0x0
00d4957a  7413                    JZ 0x00d4958f
00d4957c  0f1f4000                NOP dword ptr [RAX]
00d49580  e83ba772ff              CALL 0x00473cc0
00d49585  498903                  MOV qword ptr [R11],RAX
00d49588  488b32                  MOV RSI,qword ptr [RDX]
00d4958b  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4958f  488902                  MOV qword ptr [RDX],RAX
00d49592  4889c1                  MOV RCX,RAX
00d49595  4889d0                  MOV RAX,RDX
00d49598  4889ca                  MOV RDX,RCX
00d4959b  48895808                MOV qword ptr [RAX + 0x8],RBX
00d4959f  488d73ff                LEA RSI,[RBX + -0x1]
00d495a3  48c1e604                SHL RSI,0x4
00d495a7  48c744320804000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x4
00d495b0  833d2900550100          CMP dword ptr [0x022995e0],0x0
00d495b7  740f                    JZ 0x00d495c8
00d495b9  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d495bd  0f1f00                  NOP dword ptr [RAX]
00d495c0  e8dba672ff              CALL 0x00473ca0
00d495c5  4d8903                  MOV qword ptr [R11],R8
00d495c8  4c8d050c093a00          LEA R8,[0x10e9edb]
00d495cf  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d495d3  90                      NOP
00d495d4  488d05e5133000          LEA RAX,[0x104a9c0]
00d495db  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d495e3  488d0d0dde3a00          LEA RCX,[0x10f73f7]
00d495ea  bf09000000              MOV EDI,0x9
00d495ef  e86ce86cff              CALL 0x00417e60
00d495f4  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d495f8  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d495fc  48ffc3                  INC RBX
00d495ff  488b10                  MOV RDX,qword ptr [RAX]
00d49602  4839d9                  CMP RCX,RBX
00d49605  734b                    JNC 0x00d49652
00d49607  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d4960c  4889d0                  MOV RAX,RDX
00d4960f  bf01000000              MOV EDI,0x1
00d49614  488d35a50e1f00          LEA RSI,[0xf3a4c0]
00d4961b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d49620  e8bbc070ff              CALL 0x004556e0
00d49625  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d4962a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4962e  833dabff540100          CMP dword ptr [0x022995e0],0x0
00d49635  740f                    JZ 0x00d49646
00d49637  e884a672ff              CALL 0x00473cc0
00d4963c  498903                  MOV qword ptr [R11],RAX
00d4963f  488b32                  MOV RSI,qword ptr [RDX]
00d49642  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49646  488902                  MOV qword ptr [RDX],RAX
00d49649  4889c1                  MOV RCX,RAX
00d4964c  4889d0                  MOV RAX,RDX
00d4964f  4889ca                  MOV RDX,RCX
00d49652  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49656  488d73ff                LEA RSI,[RBX + -0x1]
00d4965a  48c1e604                SHL RSI,0x4
00d4965e  48c744320804000000      MOV qword ptr [RDX + RSI*0x1 + 0x8],0x4
00d49667  833d72ff540100          CMP dword ptr [0x022995e0],0x0
00d4966e  740c                    JZ 0x00d4967c
00d49670  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d49674  e827a672ff              CALL 0x00473ca0
00d49679  4d8903                  MOV qword ptr [R11],R8
00d4967c  4c8d0558083a00          LEA R8,[0x10e9edb]
00d49683  4c890432                MOV qword ptr [RDX + RSI*0x1],R8
00d49687  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d4968f  4885d2                  TEST RDX,RDX
00d49692  0f84c4000000            JZ 0x00d4975c
00d49698  90                      NOP
00d49699  488d0520133000          LEA RAX,[0x104a9c0]
00d496a0  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d496a8  488d0d75003b00          LEA RCX,[0x10f9724]
00d496af  bf0b000000              MOV EDI,0xb
00d496b4  e8a7e76cff              CALL 0x00417e60
00d496b9  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d496bd  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d496c1  48ffc3                  INC RBX
00d496c4  488b10                  MOV RDX,qword ptr [RAX]
00d496c7  4839d9                  CMP RCX,RBX
00d496ca  7346                    JNC 0x00d49712
00d496cc  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d496d1  4889d0                  MOV RAX,RDX
00d496d4  bf01000000              MOV EDI,0x1
00d496d9  488d35e00d1f00          LEA RSI,[0xf3a4c0]
00d496e0  e8fbbf70ff              CALL 0x004556e0
00d496e5  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d496ea  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d496ee  833debfe540100          CMP dword ptr [0x022995e0],0x0
00d496f5  740f                    JZ 0x00d49706
00d496f7  e8c4a572ff              CALL 0x00473cc0
00d496fc  498903                  MOV qword ptr [R11],RAX
00d496ff  488b32                  MOV RSI,qword ptr [RDX]
00d49702  49897308                MOV qword ptr [R11 + 0x8],RSI
00d49706  488902                  MOV qword ptr [RDX],RAX
00d49709  4889c1                  MOV RCX,RAX
00d4970c  4889d0                  MOV RAX,RDX
00d4970f  4889ca                  MOV RDX,RCX
00d49712  48895808                MOV qword ptr [RAX + 0x8],RBX
00d49716  488d73ff                LEA RSI,[RBX + -0x1]
00d4971a  48c1e604                SHL RSI,0x4
00d4971e  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00d49726  48897c3208              MOV qword ptr [RDX + RSI*0x1 + 0x8],RDI
00d4972b  833daefe540100          CMP dword ptr [0x022995e0],0x0
00d49732  750c                    JNZ 0x00d49740
00d49734  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00d4973c  eb1a                    JMP 0x00d49758
00d49740  e87ba572ff              CALL 0x00473cc0
00d49745  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00d4974d  49893b                  MOV qword ptr [R11],RDI
00d49750  4c8b0432                MOV R8,qword ptr [RDX + RSI*0x1]
00d49754  4d894308                MOV qword ptr [R11 + 0x8],R8
00d49758  48893c32                MOV qword ptr [RDX + RSI*0x1],RDI
00d4975c  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d49764  31db                    XOR EBX,EBX
00d49766  31c9                    XOR ECX,ECX
00d49768  4881c4a0000000          ADD RSP,0xa0
00d4976f  5d                      POP RBP
00d49770  c3                      RET
00d49771  31c0                    XOR EAX,EAX
00d49773  4889fb                  MOV RBX,RDI
00d49776  4889f1                  MOV RCX,RSI
00d49779  4881c4a0000000          ADD RSP,0xa0
00d49780  5d                      POP RBP
00d49781  c3                      RET
00d49782  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d49787  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4978c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d49791  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d49796  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4979b  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d497a0  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d497a5  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d497aa  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00d497af  e82c8672ff              CALL 0x00471de0
00d497b4  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d497b9  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d497be  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d497c3  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d497c8  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d497cd  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d497d2  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d497d7  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d497dc  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d497e1  e97af9ffff              JMP 0x00d49160
