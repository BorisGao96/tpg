// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate
// function_id: FUNC-0xdf9040
// entry: 0xdf9040  body_end(excl): 0xdfbbde
// instructions: 2134

00df9040  4c8da42470fcffff        LEA R12,[RSP + -0x390]
00df9048  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df904c  0f86332b0000            JBE 0x00dfbb85
00df9052  55                      PUSH RBP
00df9053  4889e5                  MOV RBP,RSP
00df9056  4881ec08040000          SUB RSP,0x408
00df905d  48899c24f0040000        MOV qword ptr [RSP + 0x4f0],RBX
00df9065  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00df906d  48898c24f8040000        MOV qword ptr [RSP + 0x4f8],RCX
00df9075  4889b42408050000        MOV qword ptr [RSP + 0x508],RSI
00df907d  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00df9085  4889bc2400050000        MOV qword ptr [RSP + 0x500],RDI
00df908d  488d058cd62b00          LEA RAX,[0x10b6720]
00df9094  e8e79261ff              CALL 0x00412380
00df9099  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00df90a1  833d38054a0100          CMP dword ptr [0x022995e0],0x0
00df90a8  7423                    JZ 0x00df90cd
00df90aa  4889c3                  MOV RBX,RAX
00df90ad  488d8c2418040000        LEA RCX,[RSP + 0x418]
00df90b5  488d0564d62b00          LEA RAX,[0x10b6720]
00df90bc  0f1f4000                NOP dword ptr [RAX]
00df90c0  e85bfa61ff              CALL 0x00418b20
00df90c5  488b842448020000        MOV RAX,qword ptr [RSP + 0x248]
00df90cd  4889c7                  MOV RDI,RAX
00df90d0  488db42418040000        LEA RSI,[RSP + 0x418]
00df90d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00df90e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df90e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df90ea  e89bb567ff              CALL 0x0047468a
00df90ef  488b6d00                MOV RBP,qword ptr [RBP]
00df90f3  bb00100000              MOV EBX,0x1000
00df90f8  488d05415f1400          LEA RAX,[0xf3f040]
00df90ff  90                      NOP
00df9100  e8fb1161ff              CALL 0x0040a300
00df9105  488d05345f1400          LEA RAX,[0xf3f040]
00df910c  bb00100000              MOV EBX,0x1000
00df9111  e8ea1161ff              CALL 0x0040a300
00df9116  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00df911e  bb00100000              MOV EBX,0x1000
00df9123  488d05165f1400          LEA RAX,[0xf3f040]
00df912a  e8d11161ff              CALL 0x0040a300
00df912f  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00df9137  31db                    XOR EBX,EBX
00df9139  488d05c0421400          LEA RAX,[0xf3d400]
00df9140  e8bb1161ff              CALL 0x0040a300
00df9145  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00df914d  31db                    XOR EBX,EBX
00df914f  488d05aa421400          LEA RAX,[0xf3d400]
00df9156  e8a51161ff              CALL 0x0040a300
00df915b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00df9163  488d0556822600          LEA RAX,[0x10613c0]
00df916a  e8119261ff              CALL 0x00412380
00df916f  488d0d6a2a0000          LEA RCX,[0xdfbbe0]
00df9176  488908                  MOV qword ptr [RAX],RCX
00df9179  833d60044a0100          CMP dword ptr [0x022995e0],0x0
00df9180  750a                    JNZ 0x00df918c
00df9182  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00df918a  eb10                    JMP 0x00df919c
00df918c  e80fab67ff              CALL 0x00473ca0
00df9191  488b8c24e8040000        MOV RCX,qword ptr [RSP + 0x4e8]
00df9199  49890b                  MOV qword ptr [R11],RCX
00df919c  48894808                MOV qword ptr [RAX + 0x8],RCX
00df91a0  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00df91a8  48895010                MOV qword ptr [RAX + 0x10],RDX
00df91ac  833d2d044a0100          CMP dword ptr [0x022995e0],0x0
00df91b3  7522                    JNZ 0x00df91d7
00df91b5  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df91bd  488bb42448020000        MOV RSI,qword ptr [RSP + 0x248]
00df91c5  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00df91cd  4c8b842470010000        MOV R8,qword ptr [RSP + 0x170]
00df91d5  eb34                    JMP 0x00df920b
00df91d7  e824ab67ff              CALL 0x00473d00
00df91dc  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df91e4  49891b                  MOV qword ptr [R11],RBX
00df91e7  488bb42448020000        MOV RSI,qword ptr [RSP + 0x248]
00df91ef  49897308                MOV qword ptr [R11 + 0x8],RSI
00df91f3  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00df91fb  49897b10                MOV qword ptr [R11 + 0x10],RDI
00df91ff  4c8b842470010000        MOV R8,qword ptr [RSP + 0x170]
00df9207  4d894318                MOV qword ptr [R11 + 0x18],R8
00df920b  48895818                MOV qword ptr [RAX + 0x18],RBX
00df920f  48897020                MOV qword ptr [RAX + 0x20],RSI
00df9213  48897828                MOV qword ptr [RAX + 0x28],RDI
00df9217  4c894030                MOV qword ptr [RAX + 0x30],R8
00df921b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df9220  e81bf364ff              CALL 0x00448540
00df9225  440f11bc2460020000      MOVUPS xmmword ptr [RSP + 0x260],XMM15
00df922e  440f11bc2470020000      MOVUPS xmmword ptr [RSP + 0x270],XMM15
00df9237  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00df923f  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00df9247  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00df924f  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00df9257  488d842460020000        LEA RAX,[RSP + 0x260]
00df925f  488d9c2438010000        LEA RBX,[RSP + 0x138]
00df9267  31c9                    XOR ECX,ECX
00df9269  31ff                    XOR EDI,EDI
00df926b  be02000000              MOV ESI,0x2
00df9270  41b801000000            MOV R8D,0x1
00df9276  e8056e65ff              CALL 0x00450080
00df927b  48c784242802000000000000  MOV qword ptr [RSP + 0x228],0x0
00df9287  4885c0                  TEST RAX,RAX
00df928a  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df9292  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00df929a  480f44c1                CMOVZ RAX,RCX
00df929e  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00df92a6  31c9                    XOR ECX,ECX
00df92a8  31d2                    XOR EDX,EDX
00df92aa  31db                    XOR EBX,EBX
00df92ac  31f6                    XOR ESI,ESI
00df92ae  488d7c2440              LEA RDI,[RSP + 0x40]
00df92b3  4531c0                  XOR R8D,R8D
00df92b6  4531c9                  XOR R9D,R9D
00df92b9  4531d2                  XOR R10D,R10D
00df92bc  eb2c                    JMP 0x00df92ea
00df92be  4889de                  MOV RSI,RBX
00df92c1  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00df92c6  4c8b8c2478010000        MOV R9,qword ptr [RSP + 0x178]
00df92ce  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00df92d6  4889cb                  MOV RBX,RCX
00df92d9  4889d1                  MOV RCX,RDX
00df92dc  4889fa                  MOV RDX,RDI
00df92df  4889c7                  MOV RDI,RAX
00df92e2  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00df92ea  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00df92f2  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00df92fa  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00df9302  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00df9307  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00df930f  4c89442478              MOV qword ptr [RSP + 0x78],R8
00df9314  4c898c2478010000        MOV qword ptr [RSP + 0x178],R9
00df931c  4c899424e0000000        MOV qword ptr [RSP + 0xe0],R10
00df9324  488d9c2428020000        LEA RBX,[RSP + 0x228]
00df932c  e8ef1e61ff              CALL 0x0040b220
00df9331  84c0                    TEST AL,AL
00df9333  0f8485070000            JZ 0x00df9abe
00df9339  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00df9341  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00df9349  48c784242802000000000000  MOV qword ptr [RSP + 0x228],0x0
00df9355  48837a5007              CMP qword ptr [RDX + 0x50],0x7
00df935a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00df9360  0f855c010000            JNZ 0x00df94c2
00df9366  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00df936a  813e6d657373            CMP dword ptr [RSI],0x7373656d
00df9370  0f8535010000            JNZ 0x00df94ab
00df9376  66817e046167            CMP word ptr [RSI + 0x4],0x6761
00df937c  0f1f4000                NOP dword ptr [RAX]
00df9380  0f850e010000            JNZ 0x00df9494
00df9386  807e0665                CMP byte ptr [RSI + 0x6],0x65
00df938a  741a                    JZ 0x00df93a6
00df938c  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00df9391  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00df9399  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df93a1  e931010000              JMP 0x00df94d7
00df93a6  488d05f3e42900          LEA RAX,[0x10978a0]
00df93ad  e8ce8f61ff              CALL 0x00412380
00df93b2  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00df93ba  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00df93c2  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00df93c6  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00df93ca  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00df93ce  488d3dcbc21100          LEA RDI,[0xf156a0]
00df93d5  4989c0                  MOV R8,RAX
00df93d8  4889d0                  MOV RAX,RDX
00df93db  4889f1                  MOV RCX,RSI
00df93de  4c89c6                  MOV RSI,R8
00df93e1  e81a2072ff              CALL 0x0051b400
00df93e6  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00df93ee  4883790800              CMP qword ptr [RCX + 0x8],0x0
00df93f3  0f8494000000            JZ 0x00df948d
00df93f9  488b11                  MOV RDX,qword ptr [RCX]
00df93fc  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00df9400  4d85c0                  TEST R8,R8
00df9403  7473                    JZ 0x00df9478
00df9405  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00df9409  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00df940d  4181f9b8cd7807          CMP R9D,0x778cdb8
00df9414  752a                    JNZ 0x00df9440
00df9416  4c8d0da3101400          LEA R9,[0xf3a4c0]
00df941d  0f1f00                  NOP dword ptr [RAX]
00df9420  4d39c8                  CMP R8,R9
00df9423  7509                    JNZ 0x00df942e
00df9425  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00df9429  e917250000              JMP 0x00dfb945
00df942e  4c8d0dab0b1300          LEA R9,[0xf29fe0]
00df9435  eb48                    JMP 0x00df947f
00df9440  4181f976de990d          CMP R9D,0xd99de76
00df9447  7526                    JNZ 0x00df946f
00df9449  4c8d0d900b1300          LEA R9,[0xf29fe0]
00df9450  4d39c8                  CMP R8,R9
00df9453  752a                    JNZ 0x00df947f
00df9455  4c8b02                  MOV R8,qword ptr [RDX]
00df9458  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00df945c  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00df9464  31c0                    XOR EAX,EAX
00df9466  31db                    XOR EBX,EBX
00df9468  31f6                    XOR ESI,ESI
00df946a  e9f1240000              JMP 0x00dfb960
00df946f  4c8d0d6a0b1300          LEA R9,[0xf29fe0]
00df9476  eb07                    JMP 0x00df947f
00df9478  4c8d0d610b1300          LEA R9,[0xf29fe0]
00df947f  4c8d0d3a101400          LEA R9,[0xf3a4c0]
00df9486  31d2                    XOR EDX,EDX
00df9488  e9b8240000              JMP 0x00dfb945
00df948d  31c0                    XOR EAX,EAX
00df948f  e9d1210000              JMP 0x00dfb665
00df9494  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00df9499  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00df94a1  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df94a9  eb2c                    JMP 0x00df94d7
00df94ab  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00df94b0  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00df94b8  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df94c0  eb15                    JMP 0x00df94d7
00df94c2  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00df94c7  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00df94cf  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00df94d7  48898c2478010000        MOV qword ptr [RSP + 0x178],RCX
00df94df  4889442478              MOV qword ptr [RSP + 0x78],RAX
00df94e4  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00df94ec  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00df94f4  488bb2c0000000          MOV RSI,qword ptr [RDX + 0xc0]
00df94fb  0fb636                  MOVZX ESI,byte ptr [RSI]
00df94fe  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9506  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df950e  89f1                    MOV ECX,ESI
00df9510  e82bbfffff              CALL 0x00df5440
00df9515  84c0                    TEST AL,AL
00df9517  0f84ab000000            JZ 0x00df95c8
00df951d  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df9522  4885f6                  TEST RSI,RSI
00df9525  0f848b000000            JZ 0x00df95b6
00df952b  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00df9533  48837a5007              CMP qword ptr [RDX + 0x50],0x7
00df9538  752f                    JNZ 0x00df9569
00df953a  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00df953e  4181386d657373          CMP dword ptr [R8],0x7373656d
00df9545  7522                    JNZ 0x00df9569
00df9547  66418178046167          CMP word ptr [R8 + 0x4],0x6761
00df954e  7519                    JNZ 0x00df9569
00df9550  4180780665              CMP byte ptr [R8 + 0x6],0x65
00df9555  7512                    JNZ 0x00df9569
00df9557  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df955f  90                      NOP
00df9560  49f7c003000000          TEST R8,0x3
00df9567  7574                    JNZ 0x00df95dd
00df9569  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00df9571  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00df9579  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00df9581  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00df9589  e872be0200              CALL 0x00e25400
00df958e  4885f6                  TEST RSI,RSI
00df9591  0f8517090000            JNZ 0x00df9eae
00df9597  84c0                    TEST AL,AL
00df9599  0f8528050000            JNZ 0x00df9ac7
00df959f  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00df95a7  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df95ac  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df95b4  eb27                    JMP 0x00df95dd
00df95b6  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00df95be  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df95c6  eb15                    JMP 0x00df95dd
00df95c8  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00df95d0  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df95d5  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df95dd  48837a5003              CMP qword ptr [RDX + 0x50],0x3
00df95e2  7517                    JNZ 0x00df95fb
00df95e4  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00df95e8  66418139656e            CMP word ptr [R9],0x6e65
00df95ee  750b                    JNZ 0x00df95fb
00df95f0  4180790264              CMP byte ptr [R9 + 0x2],0x64
00df95f5  0f845a0a0000            JZ 0x00dfa055
00df95fb  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00df9603  48ffc3                  INC RBX
00df9606  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00df960e  4839d9                  CMP RCX,RBX
00df9611  720a                    JC 0x00df961d
00df9613  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00df961b  eb2e                    JMP 0x00df964b
00df961d  488b8424d8010000        MOV RAX,qword ptr [RSP + 0x1d8]
00df9625  bf01000000              MOV EDI,0x1
00df962a  488d35af7f1800          LEA RSI,[0xf815e0]
00df9631  e8aac065ff              CALL 0x004556e0
00df9636  488b9424d0010000        MOV RDX,qword ptr [RSP + 0x1d0]
00df963e  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df9643  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df964b  833d8eff490100          CMP dword ptr [0x022995e0],0x0
00df9652  7411                    JZ 0x00df9665
00df9654  e867a667ff              CALL 0x00473cc0
00df9659  498913                  MOV qword ptr [R11],RDX
00df965c  488b7cd8f8              MOV RDI,qword ptr [RAX + RBX*0x8 + -0x8]
00df9661  49897b08                MOV qword ptr [R11 + 0x8],RDI
00df9665  488954d8f8              MOV qword ptr [RAX + RBX*0x8 + -0x8],RDX
00df966a  4883fb05                CMP RBX,0x5
00df966e  7f15                    JG 0x00df9685
00df9670  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00df9675  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00df967d  0f1f00                  NOP dword ptr [RAX]
00df9680  e939fcffff              JMP 0x00df92be
00df9685  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00df968d  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00df9695  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00df969d  488d05fce12900          LEA RAX,[0x10978a0]
00df96a4  e8d78c61ff              CALL 0x00412380
00df96a9  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00df96b1  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00df96b9  488b11                  MOV RDX,qword ptr [RCX]
00df96bc  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00df96c0  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00df96c4  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00df96c8  488d3dd1bf1100          LEA RDI,[0xf156a0]
00df96cf  4989c0                  MOV R8,RAX
00df96d2  4889d8                  MOV RAX,RBX
00df96d5  4889f3                  MOV RBX,RSI
00df96d8  4889d1                  MOV RCX,RDX
00df96db  4c89c6                  MOV RSI,R8
00df96de  6690                    NOP
00df96e0  e81b1d72ff              CALL 0x0051b400
00df96e5  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00df96ed  4883790800              CMP qword ptr [RCX + 0x8],0x0
00df96f2  0f8495000000            JZ 0x00df978d
00df96f8  488b11                  MOV RDX,qword ptr [RCX]
00df96fb  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00df96ff  90                      NOP
00df9700  4d85c0                  TEST R8,R8
00df9703  7473                    JZ 0x00df9778
00df9705  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00df9709  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00df970d  4181f9b8cd7807          CMP R9D,0x778cdb8
00df9714  752a                    JNZ 0x00df9740
00df9716  4c8d0da30d1400          LEA R9,[0xf3a4c0]
00df971d  0f1f00                  NOP dword ptr [RAX]
00df9720  4d39c8                  CMP R8,R9
00df9723  7509                    JNZ 0x00df972e
00df9725  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00df9729  e9670f0000              JMP 0x00dfa695
00df972e  4c8d0dab081300          LEA R9,[0xf29fe0]
00df9735  eb48                    JMP 0x00df977f
00df9740  4181f976de990d          CMP R9D,0xd99de76
00df9747  7526                    JNZ 0x00df976f
00df9749  4c8d0d90081300          LEA R9,[0xf29fe0]
00df9750  4d39c8                  CMP R8,R9
00df9753  752a                    JNZ 0x00df977f
00df9755  4c8b02                  MOV R8,qword ptr [RDX]
00df9758  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00df975c  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00df9764  31c0                    XOR EAX,EAX
00df9766  31db                    XOR EBX,EBX
00df9768  31f6                    XOR ESI,ESI
00df976a  e93d0f0000              JMP 0x00dfa6ac
00df976f  4c8d0d6a081300          LEA R9,[0xf29fe0]
00df9776  eb07                    JMP 0x00df977f
00df9778  4c8d0d61081300          LEA R9,[0xf29fe0]
00df977f  4c8d0d3a0d1400          LEA R9,[0xf3a4c0]
00df9786  31d2                    XOR EDX,EDX
00df9788  e9080f0000              JMP 0x00dfa695
00df978d  31c0                    XOR EAX,EAX
00df978f  84c0                    TEST AL,AL
00df9791  0f849d000000            JZ 0x00df9834
00df9797  4883790800              CMP qword ptr [RCX + 0x8],0x0
00df979c  0f1f4000                NOP dword ptr [RAX]
00df97a0  0f86e50e0000            JBE 0x00dfa68b
00df97a6  488b11                  MOV RDX,qword ptr [RCX]
00df97a9  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00df97ad  4d85c0                  TEST R8,R8
00df97b0  7471                    JZ 0x00df9823
00df97b2  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00df97b6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00df97ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00df97c0  4181f9b8cd7807          CMP R9D,0x778cdb8
00df97c7  7439                    JZ 0x00df9802
00df97c9  4181f976de990d          CMP R9D,0xd99de76
00df97d0  7526                    JNZ 0x00df97f8
00df97d2  4c8d0d07081300          LEA R9,[0xf29fe0]
00df97d9  4d39c8                  CMP R8,R9
00df97dc  754c                    JNZ 0x00df982a
00df97de  4c8b02                  MOV R8,qword ptr [RDX]
00df97e1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00df97e5  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00df97ed  31c0                    XOR EAX,EAX
00df97ef  31db                    XOR EBX,EBX
00df97f1  31f6                    XOR ESI,ESI
00df97f3  e9880c0000              JMP 0x00dfa480
00df97f8  4c8d0de1071300          LEA R9,[0xf29fe0]
00df97ff  90                      NOP
00df9800  eb28                    JMP 0x00df982a
00df9802  4c8d0db70c1400          LEA R9,[0xf3a4c0]
00df9809  4d39c8                  CMP R8,R9
00df980c  750c                    JNZ 0x00df981a
00df980e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00df9812  488b12                  MOV RDX,qword ptr [RDX]
00df9815  e92b0c0000              JMP 0x00dfa445
00df981a  4c8d0dbf071300          LEA R9,[0xf29fe0]
00df9821  eb07                    JMP 0x00df982a
00df9823  4c8d0db6071300          LEA R9,[0xf29fe0]
00df982a  4531c0                  XOR R8D,R8D
00df982d  31d2                    XOR EDX,EDX
00df982f  e9110c0000              JMP 0x00dfa445
00df9834  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00df9839  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00df9841  4883790800              CMP qword ptr [RCX + 0x8],0x0
00df9846  0f86ec0b0000            JBE 0x00dfa438
00df984c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00df9851  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00df9859  4c8b01                  MOV R8,qword ptr [RCX]
00df985c  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00df9860  4d85c9                  TEST R9,R9
00df9863  7467                    JZ 0x00df98cc
00df9865  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00df9869  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00df986d  4181fab8cd7807          CMP R10D,0x778cdb8
00df9874  7438                    JZ 0x00df98ae
00df9876  4181fa76de990d          CMP R10D,0xd99de76
00df987d  7526                    JNZ 0x00df98a5
00df987f  4c8d155a071300          LEA R10,[0xf29fe0]
00df9886  4d39d1                  CMP R9,R10
00df9889  7548                    JNZ 0x00df98d3
00df988b  4d8b08                  MOV R9,qword ptr [R8]
00df988e  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00df9892  4c89842430010000        MOV qword ptr [RSP + 0x130],R8
00df989a  31db                    XOR EBX,EBX
00df989c  31f6                    XOR ESI,ESI
00df989e  31ff                    XOR EDI,EDI
00df98a0  e971090000              JMP 0x00dfa216
00df98a5  4c8d1534071300          LEA R10,[0xf29fe0]
00df98ac  eb25                    JMP 0x00df98d3
00df98ae  488d1d0b0c1400          LEA RBX,[0xf3a4c0]
00df98b5  4939d9                  CMP R9,RBX
00df98b8  7509                    JNZ 0x00df98c3
00df98ba  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00df98be  4d8b00                  MOV R8,qword ptr [R8]
00df98c1  eb15                    JMP 0x00df98d8
00df98c3  4c8d1516071300          LEA R10,[0xf29fe0]
00df98ca  eb07                    JMP 0x00df98d3
00df98cc  4c8d150d071300          LEA R10,[0xf29fe0]
00df98d3  31f6                    XOR ESI,ESI
00df98d5  4531c0                  XOR R8D,R8D
00df98d8  4889b42488000000        MOV qword ptr [RSP + 0x88],RSI
00df98e0  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00df98e8  440f11bc24a0020000      MOVUPS xmmword ptr [RSP + 0x2a0],XMM15
00df98f1  488dbc24a8020000        LEA RDI,[RSP + 0x2a8]
00df98f9  488d7fd0                LEA RDI,[RDI + -0x30]
00df98fd  0f1f00                  NOP dword ptr [RAX]
00df9900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df9905  488d6c24f0              LEA RBP,[RSP + -0x10]
00df990a  e881aa67ff              CALL 0x00474390
00df990f  488b6d00                MOV RBP,qword ptr [RBP]
00df9913  488d0566271600          LEA RAX,[0xf5c080]
00df991a  e8618a61ff              CALL 0x00412380
00df991f  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00df9927  48894808                MOV qword ptr [RAX + 0x8],RCX
00df992b  833daefc490100          CMP dword ptr [0x022995e0],0x0
00df9932  750c                    JNZ 0x00df9940
00df9934  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00df993c  eb12                    JMP 0x00df9950
00df9940  e85ba367ff              CALL 0x00473ca0
00df9945  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00df994d  498913                  MOV qword ptr [R11],RDX
00df9950  488910                  MOV qword ptr [RAX],RDX
00df9953  488b942430020000        MOV RDX,qword ptr [RSP + 0x230]
00df995b  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00df9960  0f869f080000            JBE 0x00dfa205
00df9966  488b0a                  MOV RCX,qword ptr [RDX]
00df9969  488b5168                MOV RDX,qword ptr [RCX + 0x68]
00df996d  488b4960                MOV RCX,qword ptr [RCX + 0x60]
00df9971  48895018                MOV qword ptr [RAX + 0x18],RDX
00df9975  833d64fc490100          CMP dword ptr [0x022995e0],0x0
00df997c  740a                    JZ 0x00df9988
00df997e  6690                    NOP
00df9980  e81ba367ff              CALL 0x00473ca0
00df9985  49890b                  MOV qword ptr [R11],RCX
00df9988  48894810                MOV qword ptr [RAX + 0x10],RCX
00df998c  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00df9994  48c78424c802000001000000  MOV qword ptr [RSP + 0x2c8],0x1
00df99a0  48c78424d002000001000000  MOV qword ptr [RSP + 0x2d0],0x1
00df99ac  488d0d6fa32f00          LEA RCX,[0x10f3d22]
00df99b3  48898c24d8020000        MOV qword ptr [RSP + 0x2d8],RCX
00df99bb  48c78424e002000007000000  MOV qword ptr [RSP + 0x2e0],0x7
00df99c7  48898c24e8020000        MOV qword ptr [RSP + 0x2e8],RCX
00df99cf  48c78424f002000007000000  MOV qword ptr [RSP + 0x2f0],0x7
00df99db  488d055ec72500          LEA RAX,[0x1056140]
00df99e2  488d9c24a0020000        LEA RBX,[RSP + 0x2a0]
00df99ea  e8d16061ff              CALL 0x0040fac0
00df99ef  4889c3                  MOV RBX,RAX
00df99f2  488d0547c72500          LEA RAX,[0x1056140]
00df99f9  e8628272ff              CALL 0x00521c60
00df99fe  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00df9a03  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00df9a08  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00df9a10  488d0509c62600          LEA RAX,[0x1066020]
00df9a17  e8648961ff              CALL 0x00412380
00df9a1c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00df9a21  48894838                MOV qword ptr [RAX + 0x38],RCX
00df9a25  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00df9a2a  48894840                MOV qword ptr [RAX + 0x40],RCX
00df9a2e  833dabfb490100          CMP dword ptr [0x022995e0],0x0
00df9a35  750b                    JNZ 0x00df9a42
00df9a37  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00df9a3f  90                      NOP
00df9a40  eb10                    JMP 0x00df9a52
00df9a42  e859a267ff              CALL 0x00473ca0
00df9a47  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00df9a4f  498913                  MOV qword ptr [R11],RDX
00df9a52  48895030                MOV qword ptr [RAX + 0x30],RDX
00df9a56  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00df9a5e  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00df9a62  488b9c2400050000        MOV RBX,qword ptr [RSP + 0x500]
00df9a6a  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00df9a72  4889c7                  MOV RDI,RAX
00df9a75  4889f0                  MOV RAX,RSI
00df9a78  e86374f3ff              CALL 0x00d30ee0
00df9a7d  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00df9a85  48ffc9                  DEC RCX
00df9a88  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00df9a90  4883c008                ADD RAX,0x8
00df9a94  488b9c2428010000        MOV RBX,qword ptr [RSP + 0x128]
00df9a9c  48ffcb                  DEC RBX
00df9a9f  488b742478              MOV RSI,qword ptr [RSP + 0x78]
00df9aa4  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00df9aac  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00df9ab1  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00df9ab9  e900f8ffff              JMP 0x00df92be
00df9abe  4881c408040000          ADD RSP,0x408
00df9ac5  5d                      POP RBP
00df9ac6  c3                      RET
00df9ac7  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9acf  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df9ad7  e8e4d9f1ff              CALL 0x00d174c0
00df9adc  0f1f4000                NOP dword ptr [RAX]
00df9ae0  84c0                    TEST AL,AL
00df9ae2  0f857d010000            JNZ 0x00df9c65
00df9ae8  31c0                    XOR EAX,EAX
00df9aea  bb0a000000              MOV EBX,0xa
00df9aef  e86c3669ff              CALL 0x0048d160
00df9af4  e8276261ff              CALL 0x0040fd20
00df9af9  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9b01  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9b08  488d1de9642f00          LEA RBX,[0x10efff8]
00df9b0f  488d3daa091400          LEA RDI,[0xf3a4c0]
00df9b16  4889c6                  MOV RSI,RAX
00df9b19  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9b21  b906000000              MOV ECX,0x6
00df9b26  ffd2                    CALL RDX
00df9b28  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00df9b30  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00df9b35  e8e66161ff              CALL 0x0040fd20
00df9b3a  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9b42  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9b49  488d1d81532f00          LEA RBX,[0x10eeed1]
00df9b50  488d3d69091400          LEA RDI,[0xf3a4c0]
00df9b57  4889c6                  MOV RSI,RAX
00df9b5a  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9b62  b905000000              MOV ECX,0x5
00df9b67  ffd2                    CALL RDX
00df9b69  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00df9b71  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00df9b76  e8a56161ff              CALL 0x0040fd20
00df9b7b  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9b83  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9b8a  488d1db6cd2f00          LEA RBX,[0x10f6947]
00df9b91  488d3d28091400          LEA RDI,[0xf3a4c0]
00df9b98  4889c6                  MOV RSI,RAX
00df9b9b  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9ba3  b909000000              MOV ECX,0x9
00df9ba8  ffd2                    CALL RDX
00df9baa  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00df9bb2  488b39                  MOV RDI,qword ptr [RCX]
00df9bb5  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00df9bb9  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00df9bc1  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00df9bc9  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00df9bd1  4c8b842478010000        MOV R8,qword ptr [RSP + 0x178]
00df9bd9  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00df9bde  6690                    NOP
00df9be0  e89bb80200              CALL 0x00e25480
00df9be5  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9bed  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df9bf5  e8661df2ff              CALL 0x00d1b960
00df9bfa  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00df9c02  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00df9c0a  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00df9c12  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00df9c1a  e861f70100              CALL 0x00e19380
00df9c1f  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00df9c28  e8f36061ff              CALL 0x0040fd20
00df9c2d  488d0d8c081400          LEA RCX,[0xf3a4c0]
00df9c34  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00df9c3c  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00df9c44  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00df9c4c  488d9c2450020000        LEA RBX,[RSP + 0x250]
00df9c54  bf01000000              MOV EDI,0x1
00df9c59  4889f9                  MOV RCX,RDI
00df9c5c  0f1f4000                NOP dword ptr [RAX]
00df9c60  e8dbaccdff              CALL 0x00ad4940
00df9c65  e8d6d9f4ff              CALL 0x00d47640
00df9c6a  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00df9c72  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00df9c7a  440f11bc2450030000      MOVUPS xmmword ptr [RSP + 0x350],XMM15
00df9c83  488dbc2458030000        LEA RDI,[RSP + 0x358]
00df9c8b  488d7fd0                LEA RDI,[RDI + -0x30]
00df9c8f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df9c98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00df9ca0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df9ca5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df9caa  e8e1a667ff              CALL 0x00474390
00df9caf  488b6d00                MOV RBP,qword ptr [RBP]
00df9cb3  488d05c6231600          LEA RAX,[0xf5c080]
00df9cba  e8c18661ff              CALL 0x00412380
00df9cbf  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00df9cc7  48894808                MOV qword ptr [RAX + 0x8],RCX
00df9ccb  833d0ef9490100          CMP dword ptr [0x022995e0],0x0
00df9cd2  750c                    JNZ 0x00df9ce0
00df9cd4  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00df9cdc  eb12                    JMP 0x00df9cf0
00df9ce0  e8bb9f67ff              CALL 0x00473ca0
00df9ce5  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00df9ced  498913                  MOV qword ptr [R11],RDX
00df9cf0  488910                  MOV qword ptr [RAX],RDX
00df9cf3  48c740180e000000        MOV qword ptr [RAX + 0x18],0xe
00df9cfb  488d0d89203000          LEA RCX,[0x10fbd8b]
00df9d02  48894810                MOV qword ptr [RAX + 0x10],RCX
00df9d06  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00df9d0e  48c784247803000001000000  MOV qword ptr [RSP + 0x378],0x1
00df9d1a  48c784248003000001000000  MOV qword ptr [RSP + 0x380],0x1
00df9d26  488d0df59f2f00          LEA RCX,[0x10f3d22]
00df9d2d  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00df9d35  48c784249003000007000000  MOV qword ptr [RSP + 0x390],0x7
00df9d41  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00df9d49  48c78424a003000007000000  MOV qword ptr [RSP + 0x3a0],0x7
00df9d55  488d05e4c32500          LEA RAX,[0x1056140]
00df9d5c  488d9c2450030000        LEA RBX,[RSP + 0x350]
00df9d64  e8575d61ff              CALL 0x0040fac0
00df9d69  4889c3                  MOV RBX,RAX
00df9d6c  488d05cdc32500          LEA RAX,[0x1056140]
00df9d73  e8e87e72ff              CALL 0x00521c60
00df9d78  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00df9d7d  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00df9d82  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00df9d8a  488d058fc22600          LEA RAX,[0x1066020]
00df9d91  e8ea8561ff              CALL 0x00412380
00df9d96  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00df9d9b  48894838                MOV qword ptr [RAX + 0x38],RCX
00df9d9f  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00df9da4  48894840                MOV qword ptr [RAX + 0x40],RCX
00df9da8  833d31f8490100          CMP dword ptr [0x022995e0],0x0
00df9daf  750f                    JNZ 0x00df9dc0
00df9db1  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00df9db9  eb15                    JMP 0x00df9dd0
00df9dc0  e8db9e67ff              CALL 0x00473ca0
00df9dc5  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00df9dcd  498913                  MOV qword ptr [R11],RDX
00df9dd0  48895030                MOV qword ptr [RAX + 0x30],RDX
00df9dd4  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00df9ddc  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00df9de0  488b9c2400050000        MOV RBX,qword ptr [RSP + 0x500]
00df9de8  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00df9df0  4889c7                  MOV RDI,RAX
00df9df3  4889d0                  MOV RAX,RDX
00df9df6  e8e570f3ff              CALL 0x00d30ee0
00df9dfb  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9e03  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df9e0b  e8501bf2ff              CALL 0x00d1b960
00df9e10  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00df9e18  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00df9e21  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00df9e2a  488d158f061400          LEA RDX,[0xf3a4c0]
00df9e31  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00df9e39  488d3500a0cf00          LEA RSI,[0x1af3e40]
00df9e40  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00df9e48  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00df9e50  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00df9e55  488bbc2480010000        MOV RDI,qword ptr [RSP + 0x180]
00df9e5d  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00df9e65  31c0                    XOR EAX,EAX
00df9e67  e814f665ff              CALL 0x00459480
00df9e6c  e8af5e61ff              CALL 0x0040fd20
00df9e71  488d1548061400          LEA RDX,[0xf3a4c0]
00df9e78  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00df9e80  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00df9e88  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00df9e90  488d9c2480020000        LEA RBX,[RSP + 0x280]
00df9e98  b902000000              MOV ECX,0x2
00df9e9d  4889cf                  MOV RDI,RCX
00df9ea0  e89baacdff              CALL 0x00ad4940
00df9ea5  4881c408040000          ADD RSP,0x408
00df9eac  5d                      POP RBP
00df9ead  c3                      RET
00df9eae  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00df9eb6  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9ebe  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df9ec6  e8f5d5f1ff              CALL 0x00d174c0
00df9ecb  84c0                    TEST AL,AL
00df9ecd  0f8579010000            JNZ 0x00dfa04c
00df9ed3  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00df9edb  bb0a000000              MOV EBX,0xa
00df9ee0  e87b3269ff              CALL 0x0048d160
00df9ee5  e8365e61ff              CALL 0x0040fd20
00df9eea  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9ef2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9ef9  488d1df8602f00          LEA RBX,[0x10efff8]
00df9f00  488d3db9051400          LEA RDI,[0xf3a4c0]
00df9f07  4889c6                  MOV RSI,RAX
00df9f0a  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9f12  b906000000              MOV ECX,0x6
00df9f17  ffd2                    CALL RDX
00df9f19  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9f21  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9f28  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9f30  488d1db2ca2f00          LEA RBX,[0x10f69e9]
00df9f37  488d3d02071400          LEA RDI,[0xf3a640]
00df9f3e  488d350372cf00          LEA RSI,[0x1af1148]
00df9f45  b909000000              MOV ECX,0x9
00df9f4a  ffd2                    CALL RDX
00df9f4c  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00df9f54  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00df9f59  e8c25d61ff              CALL 0x0040fd20
00df9f5e  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9f66  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9f6d  488d1d5d4f2f00          LEA RBX,[0x10eeed1]
00df9f74  488d3d45051400          LEA RDI,[0xf3a4c0]
00df9f7b  4889c6                  MOV RSI,RAX
00df9f7e  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9f86  b905000000              MOV ECX,0x5
00df9f8b  ffd2                    CALL RDX
00df9f8d  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00df9f95  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00df9f9a  e8815d61ff              CALL 0x0040fd20
00df9f9f  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df9fa7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00df9fae  488d1d92c92f00          LEA RBX,[0x10f6947]
00df9fb5  488d3d04051400          LEA RDI,[0xf3a4c0]
00df9fbc  4889c6                  MOV RSI,RAX
00df9fbf  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00df9fc7  b909000000              MOV ECX,0x9
00df9fcc  ffd2                    CALL RDX
00df9fce  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00df9fd6  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00df9fde  6690                    NOP
00df9fe0  e87b19f2ff              CALL 0x00d1b960
00df9fe5  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00df9fed  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00df9ff5  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00df9ffd  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00dfa005  e876f30100              CALL 0x00e19380
00dfa00a  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00dfa013  e8085d61ff              CALL 0x0040fd20
00dfa018  488d0da1041400          LEA RCX,[0xf3a4c0]
00dfa01f  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00dfa027  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00dfa02f  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfa037  488d9c2450020000        LEA RBX,[RSP + 0x250]
00dfa03f  b901000000              MOV ECX,0x1
00dfa044  4889cf                  MOV RDI,RCX
00dfa047  e8f4a8cdff              CALL 0x00ad4940
00dfa04c  4881c408040000          ADD RSP,0x408
00dfa053  5d                      POP RBP
00dfa054  c3                      RET
00dfa055  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfa05d  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfa065  e856d4f1ff              CALL 0x00d174c0
00dfa06a  84c0                    TEST AL,AL
00dfa06c  0f857a010000            JNZ 0x00dfa1ec
00dfa072  31c0                    XOR EAX,EAX
00dfa074  bb0a000000              MOV EBX,0xa
00dfa079  e8e23069ff              CALL 0x0048d160
00dfa07e  6690                    NOP
00dfa080  e89b5c61ff              CALL 0x0040fd20
00dfa085  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00dfa08d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfa094  488d1d5d5f2f00          LEA RBX,[0x10efff8]
00dfa09b  488d3d1e041400          LEA RDI,[0xf3a4c0]
00dfa0a2  4889c6                  MOV RSI,RAX
00dfa0a5  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00dfa0ad  b906000000              MOV ECX,0x6
00dfa0b2  ffd2                    CALL RDX
00dfa0b4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00dfa0bc  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dfa0c1  e85a5c61ff              CALL 0x0040fd20
00dfa0c6  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00dfa0ce  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfa0d5  488d1df54d2f00          LEA RBX,[0x10eeed1]
00dfa0dc  488d3ddd031400          LEA RDI,[0xf3a4c0]
00dfa0e3  4889c6                  MOV RSI,RAX
00dfa0e6  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00dfa0ee  b905000000              MOV ECX,0x5
00dfa0f3  ffd2                    CALL RDX
00dfa0f5  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfa0fd  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfa102  e8195c61ff              CALL 0x0040fd20
00dfa107  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00dfa10f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dfa116  488d1d2ac82f00          LEA RBX,[0x10f6947]
00dfa11d  488d3d9c031400          LEA RDI,[0xf3a4c0]
00dfa124  4889c6                  MOV RSI,RAX
00dfa127  488b8424f8040000        MOV RAX,qword ptr [RSP + 0x4f8]
00dfa12f  b909000000              MOV ECX,0x9
00dfa134  ffd2                    CALL RDX
00dfa136  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00dfa13e  488b39                  MOV RDI,qword ptr [RCX]
00dfa141  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00dfa145  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00dfa14d  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00dfa155  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00dfa15d  4c8b842478010000        MOV R8,qword ptr [RSP + 0x178]
00dfa165  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00dfa16a  e811b30200              CALL 0x00e25480
00dfa16f  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfa177  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfa17f  90                      NOP
00dfa180  e8db17f2ff              CALL 0x00d1b960
00dfa185  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfa18d  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00dfa195  488b8c24f8040000        MOV RCX,qword ptr [RSP + 0x4f8]
00dfa19d  488b8424e8040000        MOV RAX,qword ptr [RSP + 0x4e8]
00dfa1a5  e8d6f10100              CALL 0x00e19380
00dfa1aa  440f11bc2450020000      MOVUPS xmmword ptr [RSP + 0x250],XMM15
00dfa1b3  e8685b61ff              CALL 0x0040fd20
00dfa1b8  488d0d01031400          LEA RCX,[0xf3a4c0]
00dfa1bf  48898c2450020000        MOV qword ptr [RSP + 0x250],RCX
00dfa1c7  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00dfa1cf  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfa1d7  488d9c2450020000        LEA RBX,[RSP + 0x250]
00dfa1df  bf01000000              MOV EDI,0x1
00dfa1e4  4889f9                  MOV RCX,RDI
00dfa1e7  e854a7cdff              CALL 0x00ad4940
00dfa1ec  31c0                    XOR EAX,EAX
00dfa1ee  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfa1f3  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfa1fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfa200  e903070000              JMP 0x00dfa908
00dfa205  31c0                    XOR EAX,EAX
00dfa207  4889c1                  MOV RCX,RAX
00dfa20a  e8519e67ff              CALL 0x00474060
00dfa20f  4983c110                ADD R9,0x10
00dfa213  48ffc3                  INC RBX
00dfa216  4c39c3                  CMP RBX,R8
00dfa219  0f8d32010000            JGE 0x00dfa351
00dfa21f  4d8b19                  MOV R11,qword ptr [R9]
00dfa222  4d85db                  TEST R11,R11
00dfa225  0f841a010000            JZ 0x00dfa345
00dfa22b  4c898c2400020000        MOV qword ptr [RSP + 0x200],R9
00dfa233  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00dfa23b  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00dfa23f  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00dfa243  4181fcb8cd7807          CMP R12D,0x778cdb8
00dfa24a  7579                    JNZ 0x00dfa2c5
00dfa24c  4c8d256d021400          LEA R12,[0xf3a4c0]
00dfa253  4d39e3                  CMP R11,R12
00dfa256  7561                    JNZ 0x00dfa2b9
00dfa258  498b5500                MOV RDX,qword ptr [R13]
00dfa25c  4d8b4508                MOV R8,qword ptr [R13 + 0x8]
00dfa260  31c0                    XOR EAX,EAX
00dfa262  4889fb                  MOV RBX,RDI
00dfa265  4889f1                  MOV RCX,RSI
00dfa268  4889d7                  MOV RDI,RDX
00dfa26b  4c89c6                  MOV RSI,R8
00dfa26e  e80df265ff              CALL 0x00459480
00dfa273  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa27b  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfa283  4c8b842430010000        MOV R8,qword ptr [RSP + 0x130]
00dfa28b  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00dfa293  4c8d1546fd1200          LEA R10,[0xf29fe0]
00dfa29a  4c8d255f251900          LEA R12,[0xf8c800]
00dfa2a1  4889de                  MOV RSI,RBX
00dfa2a4  4889c7                  MOV RDI,RAX
00dfa2a7  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfa2ac  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00dfa2b4  e956ffffff              JMP 0x00dfa20f
00dfa2b9  4c8d2540251900          LEA R12,[0xf8c800]
00dfa2c0  e94affffff              JMP 0x00dfa20f
00dfa2c5  4181fca495a138          CMP R12D,0x38a195a4
00dfa2cc  756a                    JNZ 0x00dfa338
00dfa2ce  4c8d252b251900          LEA R12,[0xf8c800]
00dfa2d5  4d39e3                  CMP R11,R12
00dfa2d8  0f8531ffffff            JNZ 0x00dfa20f
00dfa2de  4889b42410010000        MOV qword ptr [RSP + 0x110],RSI
00dfa2e6  4889bc24f8010000        MOV qword ptr [RSP + 0x1f8],RDI
00dfa2ee  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfa2f6  488d7fe0                LEA RDI,[RDI + -0x20]
00dfa2fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfa300  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfa305  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfa30a  e87ca067ff              CALL 0x0047438b
00dfa30f  488b6d00                MOV RBP,qword ptr [RBP]
00dfa313  4c89e0                  MOV RAX,R12
00dfa316  4c89eb                  MOV RBX,R13
00dfa319  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfa321  e89a9e61ff              CALL 0x004141c0
00dfa326  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00dfa32e  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfa336  eb4e                    JMP 0x00dfa386
00dfa338  4c8d25c1241900          LEA R12,[0xf8c800]
00dfa33f  90                      NOP
00dfa340  e9cafeffff              JMP 0x00dfa20f
00dfa345  4c8d25b4241900          LEA R12,[0xf8c800]
00dfa34c  e9befeffff              JMP 0x00dfa20f
00dfa351  4989f8                  MOV R8,RDI
00dfa354  e97ff5ffff              JMP 0x00df98d8
00dfa359  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00dfa361  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00dfa369  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfa371  e8eaa061ff              CALL 0x00414460
00dfa376  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00dfa37e  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00dfa386  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfa38f  7461                    JZ 0x00dfa3f2
00dfa391  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfa399  4c8b02                  MOV R8,qword ptr [RDX]
00dfa39c  0f1f4000                NOP dword ptr [RAX]
00dfa3a0  4d85c0                  TEST R8,R8
00dfa3a3  7442                    JZ 0x00dfa3e7
00dfa3a5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfa3ad  7526                    JNZ 0x00dfa3d5
00dfa3af  4c8d0d0a011400          LEA R9,[0xf3a4c0]
00dfa3b6  4d39c8                  CMP R8,R9
00dfa3b9  7521                    JNZ 0x00dfa3dc
00dfa3bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfa3bf  488b3a                  MOV RDI,qword ptr [RDX]
00dfa3c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfa3c6  4889cb                  MOV RBX,RCX
00dfa3c9  4889c1                  MOV RCX,RAX
00dfa3cc  31c0                    XOR EAX,EAX
00dfa3ce  e8adf065ff              CALL 0x00459480
00dfa3d3  eb84                    JMP 0x00dfa359
00dfa3d5  4c8d0de4001400          LEA R9,[0xf3a4c0]
00dfa3dc  4889c3                  MOV RBX,RAX
00dfa3df  4889c8                  MOV RAX,RCX
00dfa3e2  e972ffffff              JMP 0x00dfa359
00dfa3e7  4889c3                  MOV RBX,RAX
00dfa3ea  4889c8                  MOV RAX,RCX
00dfa3ed  e967ffffff              JMP 0x00dfa359
00dfa3f2  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfa3fa  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00dfa402  4c8b842430010000        MOV R8,qword ptr [RSP + 0x130]
00dfa40a  4c8b8c2400020000        MOV R9,qword ptr [RSP + 0x200]
00dfa412  4c8d15c7fb1200          LEA R10,[0xf29fe0]
00dfa419  4c8d25e0231900          LEA R12,[0xf8c800]
00dfa420  4889c6                  MOV RSI,RAX
00dfa423  4889cf                  MOV RDI,RCX
00dfa426  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfa42b  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa433  e9d7fdffff              JMP 0x00dfa20f
00dfa438  31c0                    XOR EAX,EAX
00dfa43a  4889c1                  MOV RCX,RAX
00dfa43d  0f1f00                  NOP dword ptr [RAX]
00dfa440  e81b9c67ff              CALL 0x00474060
00dfa445  31c0                    XOR EAX,EAX
00dfa447  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00dfa44f  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfa454  4889d7                  MOV RDI,RDX
00dfa457  4c89c6                  MOV RSI,R8
00dfa45a  e821f065ff              CALL 0x00459480
00dfa45f  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa467  4889c2                  MOV RDX,RAX
00dfa46a  4889d8                  MOV RAX,RBX
00dfa46d  e9cff3ffff              JMP 0x00df9841
00dfa472  4983c010                ADD R8,0x10
00dfa476  48ffc0                  INC RAX
00dfa479  0f1f8000000000          NOP dword ptr [RAX]
00dfa480  4839d0                  CMP RAX,RDX
00dfa483  0f8d28010000            JGE 0x00dfa5b1
00dfa489  4d8b10                  MOV R10,qword ptr [R8]
00dfa48c  4d85d2                  TEST R10,R10
00dfa48f  0f8410010000            JZ 0x00dfa5a5
00dfa495  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfa49d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfa4a5  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfa4a9  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfa4ad  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfa4b4  756f                    JNZ 0x00dfa525
00dfa4b6  4c8d1d03001400          LEA R11,[0xf3a4c0]
00dfa4bd  0f1f00                  NOP dword ptr [RAX]
00dfa4c0  4d39da                  CMP R10,R11
00dfa4c3  754f                    JNZ 0x00dfa514
00dfa4c5  498b3c24                MOV RDI,qword ptr [R12]
00dfa4c9  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfa4ce  31c0                    XOR EAX,EAX
00dfa4d0  4889d9                  MOV RCX,RBX
00dfa4d3  4889f3                  MOV RBX,RSI
00dfa4d6  4889d6                  MOV RSI,RDX
00dfa4d9  e8a2ef65ff              CALL 0x00459480
00dfa4de  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa4e6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfa4ee  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfa4f6  4c8d0de3fa1200          LEA R9,[0xf29fe0]
00dfa4fd  4c8d1dfc221900          LEA R11,[0xf8c800]
00dfa504  4889c6                  MOV RSI,RAX
00dfa507  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfa50f  e95effffff              JMP 0x00dfa472
00dfa514  4c8d1de5221900          LEA R11,[0xf8c800]
00dfa51b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfa520  e94dffffff              JMP 0x00dfa472
00dfa525  4181fba495a138          CMP R11D,0x38a195a4
00dfa52c  756a                    JNZ 0x00dfa598
00dfa52e  4c8d1dcb221900          LEA R11,[0xf8c800]
00dfa535  4d39da                  CMP R10,R11
00dfa538  0f8534ffffff            JNZ 0x00dfa472
00dfa53e  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00dfa546  4889b42490010000        MOV qword ptr [RSP + 0x190],RSI
00dfa54e  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfa556  488d7fe0                LEA RDI,[RDI + -0x20]
00dfa55a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfa560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfa565  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfa56a  e81c9e67ff              CALL 0x0047438b
00dfa56f  488b6d00                MOV RBP,qword ptr [RBP]
00dfa573  4c89d8                  MOV RAX,R11
00dfa576  4c89e3                  MOV RBX,R12
00dfa579  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfa581  e83a9c61ff              CALL 0x004141c0
00dfa586  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00dfa58e  488b8c2490010000        MOV RCX,qword ptr [RSP + 0x190]
00dfa596  eb51                    JMP 0x00dfa5e9
00dfa598  4c8d1d61221900          LEA R11,[0xf8c800]
00dfa59f  90                      NOP
00dfa5a0  e9cdfeffff              JMP 0x00dfa472
00dfa5a5  4c8d1d54221900          LEA R11,[0xf8c800]
00dfa5ac  e9c1feffff              JMP 0x00dfa472
00dfa5b1  4989d8                  MOV R8,RBX
00dfa5b4  4889f2                  MOV RDX,RSI
00dfa5b7  e989feffff              JMP 0x00dfa445
00dfa5bc  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfa5c4  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfa5cc  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfa5d4  e8879e61ff              CALL 0x00414460
00dfa5d9  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfa5e1  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfa5e9  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfa5f2  745e                    JZ 0x00dfa652
00dfa5f4  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfa5fc  4c8b02                  MOV R8,qword ptr [RDX]
00dfa5ff  90                      NOP
00dfa600  4d85c0                  TEST R8,R8
00dfa603  7442                    JZ 0x00dfa647
00dfa605  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfa60d  7526                    JNZ 0x00dfa635
00dfa60f  4c8d0daafe1300          LEA R9,[0xf3a4c0]
00dfa616  4d39c8                  CMP R8,R9
00dfa619  7521                    JNZ 0x00dfa63c
00dfa61b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfa61f  488b3a                  MOV RDI,qword ptr [RDX]
00dfa622  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfa626  4889cb                  MOV RBX,RCX
00dfa629  4889c1                  MOV RCX,RAX
00dfa62c  31c0                    XOR EAX,EAX
00dfa62e  e84dee65ff              CALL 0x00459480
00dfa633  eb87                    JMP 0x00dfa5bc
00dfa635  4c8d0d84fe1300          LEA R9,[0xf3a4c0]
00dfa63c  4889c3                  MOV RBX,RAX
00dfa63f  4889c8                  MOV RAX,RCX
00dfa642  e975ffffff              JMP 0x00dfa5bc
00dfa647  4889c3                  MOV RBX,RAX
00dfa64a  4889c8                  MOV RAX,RCX
00dfa64d  e96affffff              JMP 0x00dfa5bc
00dfa652  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfa65a  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfa662  4c8d0d77f91200          LEA R9,[0xf29fe0]
00dfa669  4c8d1d90211900          LEA R11,[0xf8c800]
00dfa670  4889c3                  MOV RBX,RAX
00dfa673  4889ce                  MOV RSI,RCX
00dfa676  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfa67e  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa686  e9e7fdffff              JMP 0x00dfa472
00dfa68b  31c0                    XOR EAX,EAX
00dfa68d  4889c1                  MOV RCX,RAX
00dfa690  e8cb9967ff              CALL 0x00474060
00dfa695  4885d2                  TEST RDX,RDX
00dfa698  0f95c0                  SETNZ AL
00dfa69b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfa6a0  e9eaf0ffff              JMP 0x00df978f
00dfa6a5  4983c010                ADD R8,0x10
00dfa6a9  48ffc0                  INC RAX
00dfa6ac  4839d0                  CMP RAX,RDX
00dfa6af  0f8d21010000            JGE 0x00dfa7d6
00dfa6b5  4d8b10                  MOV R10,qword ptr [R8]
00dfa6b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dfa6c0  4d85d2                  TEST R10,R10
00dfa6c3  0f8401010000            JZ 0x00dfa7ca
00dfa6c9  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfa6d1  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfa6d9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfa6dd  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfa6e1  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfa6e8  7567                    JNZ 0x00dfa751
00dfa6ea  4c8d1dcffd1300          LEA R11,[0xf3a4c0]
00dfa6f1  4d39da                  CMP R10,R11
00dfa6f4  754f                    JNZ 0x00dfa745
00dfa6f6  498b3c24                MOV RDI,qword ptr [R12]
00dfa6fa  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfa6ff  31c0                    XOR EAX,EAX
00dfa701  4889d9                  MOV RCX,RBX
00dfa704  4889f3                  MOV RBX,RSI
00dfa707  4889d6                  MOV RSI,RDX
00dfa70a  e871ed65ff              CALL 0x00459480
00dfa70f  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa717  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfa71f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfa727  4c8d0db2f81200          LEA R9,[0xf29fe0]
00dfa72e  4c8d1dcb201900          LEA R11,[0xf8c800]
00dfa735  4889c6                  MOV RSI,RAX
00dfa738  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfa740  e960ffffff              JMP 0x00dfa6a5
00dfa745  4c8d1db4201900          LEA R11,[0xf8c800]
00dfa74c  e954ffffff              JMP 0x00dfa6a5
00dfa751  4181fba495a138          CMP R11D,0x38a195a4
00dfa758  7564                    JNZ 0x00dfa7be
00dfa75a  4c8d1d9f201900          LEA R11,[0xf8c800]
00dfa761  4d39da                  CMP R10,R11
00dfa764  0f853bffffff            JNZ 0x00dfa6a5
00dfa76a  48899c2498000000        MOV qword ptr [RSP + 0x98],RBX
00dfa772  4889b42498010000        MOV qword ptr [RSP + 0x198],RSI
00dfa77a  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfa782  488d7fe0                LEA RDI,[RDI + -0x20]
00dfa786  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfa78b  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfa790  e8f69b67ff              CALL 0x0047438b
00dfa795  488b6d00                MOV RBP,qword ptr [RBP]
00dfa799  4c89d8                  MOV RAX,R11
00dfa79c  4c89e3                  MOV RBX,R12
00dfa79f  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfa7a7  e8149a61ff              CALL 0x004141c0
00dfa7ac  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00dfa7b4  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00dfa7bc  eb57                    JMP 0x00dfa815
00dfa7be  4c8d1d3b201900          LEA R11,[0xf8c800]
00dfa7c5  e9dbfeffff              JMP 0x00dfa6a5
00dfa7ca  4c8d1d2f201900          LEA R11,[0xf8c800]
00dfa7d1  e9cffeffff              JMP 0x00dfa6a5
00dfa7d6  4c8d0de3fc1300          LEA R9,[0xf3a4c0]
00dfa7dd  4889da                  MOV RDX,RBX
00dfa7e0  e9b0feffff              JMP 0x00dfa695
00dfa7e5  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfa7ed  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfa7f5  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfa7fd  0f1f00                  NOP dword ptr [RAX]
00dfa800  e85b9c61ff              CALL 0x00414460
00dfa805  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfa80d  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfa815  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfa81e  6690                    NOP
00dfa820  7465                    JZ 0x00dfa887
00dfa822  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfa82a  4c8b02                  MOV R8,qword ptr [RDX]
00dfa82d  4d85c0                  TEST R8,R8
00dfa830  744a                    JZ 0x00dfa87c
00dfa832  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfa83a  752e                    JNZ 0x00dfa86a
00dfa83c  4c8d0d7dfc1300          LEA R9,[0xf3a4c0]
00dfa843  4d39c8                  CMP R8,R9
00dfa846  7529                    JNZ 0x00dfa871
00dfa848  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfa84c  488b3a                  MOV RDI,qword ptr [RDX]
00dfa84f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfa853  4889cb                  MOV RBX,RCX
00dfa856  4889c1                  MOV RCX,RAX
00dfa859  31c0                    XOR EAX,EAX
00dfa85b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfa860  e81bec65ff              CALL 0x00459480
00dfa865  e97bffffff              JMP 0x00dfa7e5
00dfa86a  4c8d0d4ffc1300          LEA R9,[0xf3a4c0]
00dfa871  4889c3                  MOV RBX,RAX
00dfa874  4889c8                  MOV RAX,RCX
00dfa877  e969ffffff              JMP 0x00dfa7e5
00dfa87c  4889c3                  MOV RBX,RAX
00dfa87f  4889c8                  MOV RAX,RCX
00dfa882  e95effffff              JMP 0x00dfa7e5
00dfa887  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfa88f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfa897  4c8d0d42f71200          LEA R9,[0xf29fe0]
00dfa89e  4c8d1d5b1f1900          LEA R11,[0xf8c800]
00dfa8a5  4889c3                  MOV RBX,RAX
00dfa8a8  4889ce                  MOV RSI,RCX
00dfa8ab  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfa8b3  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00dfa8bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfa8c0  e9e0fdffff              JMP 0x00dfa6a5
00dfa8c5  48895030                MOV qword ptr [RAX + 0x30],RDX
00dfa8c9  488b9424e8040000        MOV RDX,qword ptr [RSP + 0x4e8]
00dfa8d1  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00dfa8d5  488b9c2400050000        MOV RBX,qword ptr [RSP + 0x500]
00dfa8dd  488b8c2408050000        MOV RCX,qword ptr [RSP + 0x508]
00dfa8e5  4889c7                  MOV RDI,RAX
00dfa8e8  4889f0                  MOV RAX,RSI
00dfa8eb  e8f065f3ff              CALL 0x00d30ee0
00dfa8f0  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00dfa8f8  48ffc0                  INC RAX
00dfa8fb  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfa900  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfa908  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00dfa90d  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfa915  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00dfa91d  0f1f00                  NOP dword ptr [RAX]
00dfa920  4839d8                  CMP RAX,RBX
00dfa923  0f8dac050000            JGE 0x00dfaed5
00dfa929  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00dfa931  488b8c24d8010000        MOV RCX,qword ptr [RSP + 0x1d8]
00dfa939  488b14c1                MOV RDX,qword ptr [RCX + RAX*0x8]
00dfa93d  48899424e0010000        MOV qword ptr [RSP + 0x1e0],RDX
00dfa945  488d0554cf2900          LEA RAX,[0x10978a0]
00dfa94c  e82f7a61ff              CALL 0x00412380
00dfa951  4889842438020000        MOV qword ptr [RSP + 0x238],RAX
00dfa959  488b8c24e0010000        MOV RCX,qword ptr [RSP + 0x1e0]
00dfa961  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00dfa965  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00dfa969  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00dfa96d  488d3d2cad1100          LEA RDI,[0xf156a0]
00dfa974  4889c6                  MOV RSI,RAX
00dfa977  4889d0                  MOV RAX,RDX
00dfa97a  e8810a72ff              CALL 0x0051b400
00dfa97f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfa987  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfa98c  0f848b000000            JZ 0x00dfaa1d
00dfa992  488b11                  MOV RDX,qword ptr [RCX]
00dfa995  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfa999  4d85c0                  TEST R8,R8
00dfa99c  746a                    JZ 0x00dfaa08
00dfa99e  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfa9a2  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfa9a6  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfa9ad  751f                    JNZ 0x00dfa9ce
00dfa9af  4c8d0d0afb1300          LEA R9,[0xf3a4c0]
00dfa9b6  4d39c8                  CMP R8,R9
00dfa9b9  750a                    JNZ 0x00dfa9c5
00dfa9bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfa9bf  90                      NOP
00dfa9c0  e96a0a0000              JMP 0x00dfb42f
00dfa9c5  4c8d0d14f61200          LEA R9,[0xf29fe0]
00dfa9cc  eb41                    JMP 0x00dfaa0f
00dfa9ce  4181f976de990d          CMP R9D,0xd99de76
00dfa9d5  7528                    JNZ 0x00dfa9ff
00dfa9d7  4c8d0d02f61200          LEA R9,[0xf29fe0]
00dfa9de  6690                    NOP
00dfa9e0  4d39c8                  CMP R8,R9
00dfa9e3  752a                    JNZ 0x00dfaa0f
00dfa9e5  4c8b02                  MOV R8,qword ptr [RDX]
00dfa9e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfa9ec  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfa9f4  31c0                    XOR EAX,EAX
00dfa9f6  31db                    XOR EBX,EBX
00dfa9f8  31f6                    XOR ESI,ESI
00dfa9fa  e9420a0000              JMP 0x00dfb441
00dfa9ff  4c8d0ddaf51200          LEA R9,[0xf29fe0]
00dfaa06  eb07                    JMP 0x00dfaa0f
00dfaa08  4c8d0dd1f51200          LEA R9,[0xf29fe0]
00dfaa0f  4c8d0daafa1300          LEA R9,[0xf3a4c0]
00dfaa16  31d2                    XOR EDX,EDX
00dfaa18  e9120a0000              JMP 0x00dfb42f
00dfaa1d  31c0                    XOR EAX,EAX
00dfaa1f  90                      NOP
00dfaa20  84c0                    TEST AL,AL
00dfaa22  0f8497000000            JZ 0x00dfaabf
00dfaa28  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfaa2d  0f86f2090000            JBE 0x00dfb425
00dfaa33  488b11                  MOV RDX,qword ptr [RCX]
00dfaa36  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfaa3a  4d85c0                  TEST R8,R8
00dfaa3d  746f                    JZ 0x00dfaaae
00dfaa3f  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfaa43  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfaa47  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfaa4e  7438                    JZ 0x00dfaa88
00dfaa50  4181f976de990d          CMP R9D,0xd99de76
00dfaa57  7526                    JNZ 0x00dfaa7f
00dfaa59  4c8d0d80f51200          LEA R9,[0xf29fe0]
00dfaa60  4d39c8                  CMP R8,R9
00dfaa63  7550                    JNZ 0x00dfaab5
00dfaa65  4c8b02                  MOV R8,qword ptr [RDX]
00dfaa68  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfaa6c  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfaa74  31c0                    XOR EAX,EAX
00dfaa76  31db                    XOR EBX,EBX
00dfaa78  31f6                    XOR ESI,ESI
00dfaa7a  e98d070000              JMP 0x00dfb20c
00dfaa7f  4c8d0d5af51200          LEA R9,[0xf29fe0]
00dfaa86  eb2d                    JMP 0x00dfaab5
00dfaa88  4c8d0d31fa1300          LEA R9,[0xf3a4c0]
00dfaa8f  4d39c8                  CMP R8,R9
00dfaa92  7511                    JNZ 0x00dfaaa5
00dfaa94  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00dfaa98  488b12                  MOV RDX,qword ptr [RDX]
00dfaa9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfaaa0  e92e070000              JMP 0x00dfb1d3
00dfaaa5  4c8d0d34f51200          LEA R9,[0xf29fe0]
00dfaaac  eb07                    JMP 0x00dfaab5
00dfaaae  4c8d0d2bf51200          LEA R9,[0xf29fe0]
00dfaab5  4531c0                  XOR R8D,R8D
00dfaab8  31d2                    XOR EDX,EDX
00dfaaba  e914070000              JMP 0x00dfb1d3
00dfaabf  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfaac4  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfaacc  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfaad1  0f86f2060000            JBE 0x00dfb1c9
00dfaad7  4889442460              MOV qword ptr [RSP + 0x60],RAX
00dfaadc  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00dfaae4  4c8b01                  MOV R8,qword ptr [RCX]
00dfaae7  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfaaef  4d8d51ff                LEA R10,[R9 + -0x1]
00dfaaf3  4d8b5860                MOV R11,qword ptr [R8 + 0x60]
00dfaaf7  4d8b4068                MOV R8,qword ptr [R8 + 0x68]
00dfaafb  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfab03  4d39d4                  CMP R12,R10
00dfab06  0f859d010000            JNZ 0x00dfaca9
00dfab0c  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfab14  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfab1c  0f1f4000                NOP dword ptr [RAX]
00dfab20  e8fbf9f1ff              CALL 0x00d1a520
00dfab25  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00dfab2d  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfab35  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfab3d  0f1f00                  NOP dword ptr [RAX]
00dfab40  e89bfdf1ff              CALL 0x00d1a8e0
00dfab45  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfab4d  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfab55  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfab5d  0f1f00                  NOP dword ptr [RAX]
00dfab60  e8bbf9f1ff              CALL 0x00d1a520
00dfab65  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00dfab6d  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfab75  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfab7d  0f1f00                  NOP dword ptr [RAX]
00dfab80  e85bfdf1ff              CALL 0x00d1a8e0
00dfab85  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfab8d  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfab95  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfab9d  0f1f00                  NOP dword ptr [RAX]
00dfaba0  e83bfaf1ff              CALL 0x00d1a5e0
00dfaba5  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00dfabad  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfabb5  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfabbd  0f1f00                  NOP dword ptr [RAX]
00dfabc0  e85bf9f1ff              CALL 0x00d1a520
00dfabc5  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00dfabcd  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfabd5  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfabdd  0f1f00                  NOP dword ptr [RAX]
00dfabe0  e8fbf9f1ff              CALL 0x00d1a5e0
00dfabe5  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00dfabed  488d05ecb72500          LEA RAX,[0x10563e0]
00dfabf4  e8877761ff              CALL 0x00412380
00dfabf9  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00dfac01  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfac05  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfac0d  488908                  MOV qword ptr [RAX],RCX
00dfac10  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00dfac18  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00dfac20  4801d1                  ADD RCX,RDX
00dfac23  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfac27  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00dfac2f  48894818                MOV qword ptr [RAX + 0x18],RCX
00dfac33  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00dfac3b  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00dfac43  4829d1                  SUB RCX,RDX
00dfac46  48894820                MOV qword ptr [RAX + 0x20],RCX
00dfac4a  833d8fe9490100          CMP dword ptr [0x022995e0],0x0
00dfac51  750d                    JNZ 0x00dfac60
00dfac53  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00dfac5b  eb1b                    JMP 0x00dfac78
00dfac60  e85b9067ff              CALL 0x00473cc0
00dfac65  498903                  MOV qword ptr [R11],RAX
00dfac68  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00dfac70  4c8b4250                MOV R8,qword ptr [RDX + 0x50]
00dfac74  4d894308                MOV qword ptr [R11 + 0x8],R8
00dfac78  48894250                MOV qword ptr [RDX + 0x50],RAX
00dfac7c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfac81  4889d1                  MOV RCX,RDX
00dfac84  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfac8c  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfac94  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfac9c  4c8d1d4cfd2e00          LEA R11,[0x10ea9ef]
00dfaca3  41b804000000            MOV R8D,0x4
00dfaca9  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfacae  0f860b050000            JBE 0x00dfb1bf
00dfacb4  4c899c24c8010000        MOV qword ptr [RSP + 0x1c8],R11
00dfacbc  4c898424d0000000        MOV qword ptr [RSP + 0xd0],R8
00dfacc4  4c8b11                  MOV R10,qword ptr [RCX]
00dfacc7  4d8b6a10                MOV R13,qword ptr [R10 + 0x10]
00dfaccb  4d85ed                  TEST R13,R13
00dfacce  7472                    JZ 0x00dfad42
00dfacd0  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00dfacd4  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00dfacd8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dface0  4181ffb8cd7807          CMP R15D,0x778cdb8
00dface7  7439                    JZ 0x00dfad22
00dface9  4181ff76de990d          CMP R15D,0xd99de76
00dfacf0  7526                    JNZ 0x00dfad18
00dfacf2  4c8d3de7f21200          LEA R15,[0xf29fe0]
00dfacf9  4d39fd                  CMP R13,R15
00dfacfc  754b                    JNZ 0x00dfad49
00dfacfe  4d8b2a                  MOV R13,qword ptr [R10]
00dfad01  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00dfad05  4c89942430010000        MOV qword ptr [RSP + 0x130],R10
00dfad0d  31c9                    XOR ECX,ECX
00dfad0f  31db                    XOR EBX,EBX
00dfad11  31f6                    XOR ESI,ESI
00dfad13  e96a020000              JMP 0x00dfaf82
00dfad18  4c8d3dc1f21200          LEA R15,[0xf29fe0]
00dfad1f  90                      NOP
00dfad20  eb27                    JMP 0x00dfad49
00dfad22  488d0d97f71300          LEA RCX,[0xf3a4c0]
00dfad29  4939cd                  CMP R13,RCX
00dfad2c  7509                    JNZ 0x00dfad37
00dfad2e  498b5a08                MOV RBX,qword ptr [R10 + 0x8]
00dfad32  498b32                  MOV RSI,qword ptr [R10]
00dfad35  eb16                    JMP 0x00dfad4d
00dfad37  4c8d3da2f21200          LEA R15,[0xf29fe0]
00dfad3e  6690                    NOP
00dfad40  eb07                    JMP 0x00dfad49
00dfad42  4c8d3d97f21200          LEA R15,[0xf29fe0]
00dfad49  31db                    XOR EBX,EBX
00dfad4b  31f6                    XOR ESI,ESI
00dfad4d  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00dfad55  4889b424a0010000        MOV qword ptr [RSP + 0x1a0],RSI
00dfad5d  440f11bc24f8020000      MOVUPS xmmword ptr [RSP + 0x2f8],XMM15
00dfad66  488dbc2400030000        LEA RDI,[RSP + 0x300]
00dfad6e  488d7fd0                LEA RDI,[RDI + -0x30]
00dfad72  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfad7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfad80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfad85  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfad8a  e8019667ff              CALL 0x00474390
00dfad8f  488b6d00                MOV RBP,qword ptr [RBP]
00dfad93  488d05e6121600          LEA RAX,[0xf5c080]
00dfad9a  e8e17561ff              CALL 0x00412380
00dfad9f  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00dfada7  48894808                MOV qword ptr [RAX + 0x8],RCX
00dfadab  833d2ee8490100          CMP dword ptr [0x022995e0],0x0
00dfadb2  750c                    JNZ 0x00dfadc0
00dfadb4  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfadbc  eb12                    JMP 0x00dfadd0
00dfadc0  e8db8e67ff              CALL 0x00473ca0
00dfadc5  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfadcd  49890b                  MOV qword ptr [R11],RCX
00dfadd0  488908                  MOV qword ptr [RAX],RCX
00dfadd3  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00dfaddb  48894818                MOV qword ptr [RAX + 0x18],RCX
00dfaddf  833dfae7490100          CMP dword ptr [0x022995e0],0x0
00dfade6  750a                    JNZ 0x00dfadf2
00dfade8  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00dfadf0  eb10                    JMP 0x00dfae02
00dfadf2  e8a98e67ff              CALL 0x00473ca0
00dfadf7  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00dfadff  49890b                  MOV qword ptr [R11],RCX
00dfae02  48894810                MOV qword ptr [RAX + 0x10],RCX
00dfae06  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00dfae0e  48c784242003000001000000  MOV qword ptr [RSP + 0x320],0x1
00dfae1a  48c784242803000001000000  MOV qword ptr [RSP + 0x328],0x1
00dfae26  488d0df58e2f00          LEA RCX,[0x10f3d22]
00dfae2d  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00dfae35  48c784243803000007000000  MOV qword ptr [RSP + 0x338],0x7
00dfae41  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00dfae49  48c784244803000007000000  MOV qword ptr [RSP + 0x348],0x7
00dfae55  488d05e4b22500          LEA RAX,[0x1056140]
00dfae5c  488d9c24f8020000        LEA RBX,[RSP + 0x2f8]
00dfae64  e8574c61ff              CALL 0x0040fac0
00dfae69  4889c3                  MOV RBX,RAX
00dfae6c  488d05cdb22500          LEA RAX,[0x1056140]
00dfae73  e8e86d72ff              CALL 0x00521c60
00dfae78  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00dfae7d  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00dfae82  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00dfae8a  488d058fb12600          LEA RAX,[0x1066020]
00dfae91  e8ea7461ff              CALL 0x00412380
00dfae96  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00dfae9b  48894838                MOV qword ptr [RAX + 0x38],RCX
00dfae9f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00dfaea4  48894840                MOV qword ptr [RAX + 0x40],RCX
00dfaea8  833d31e7490100          CMP dword ptr [0x022995e0],0x0
00dfaeaf  750f                    JNZ 0x00dfaec0
00dfaeb1  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfaeb9  e907faffff              JMP 0x00dfa8c5
00dfaec0  e8db8d67ff              CALL 0x00473ca0
00dfaec5  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00dfaecd  498913                  MOV qword ptr [R11],RDX
00dfaed0  e9f0f9ffff              JMP 0x00dfa8c5
00dfaed5  b800e1f505              MOV EAX,0x5f5e100
00dfaeda  e8615a67ff              CALL 0x00470940
00dfaedf  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00dfaee7  488b9c24f8040000        MOV RBX,qword ptr [RSP + 0x4f8]
00dfaeef  e86c0af2ff              CALL 0x00d1b960
00dfaef4  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00dfaefc  440f11bc2480020000      MOVUPS xmmword ptr [RSP + 0x280],XMM15
00dfaf05  440f11bc2490020000      MOVUPS xmmword ptr [RSP + 0x290],XMM15
00dfaf0e  488d0dabf51300          LEA RCX,[0xf3a4c0]
00dfaf15  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00dfaf1d  488d151c8fcf00          LEA RDX,[0x1af3e40]
00dfaf24  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00dfaf2c  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00dfaf31  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00dfaf39  e8e24d61ff              CALL 0x0040fd20
00dfaf3e  488d0d7bf51300          LEA RCX,[0xf3a4c0]
00dfaf45  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00dfaf4d  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00dfaf55  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00dfaf5d  488d9c2480020000        LEA RBX,[RSP + 0x280]
00dfaf65  b902000000              MOV ECX,0x2
00dfaf6a  4889cf                  MOV RDI,RCX
00dfaf6d  e8ce99cdff              CALL 0x00ad4940
00dfaf72  4881c408040000          ADD RSP,0x408
00dfaf79  5d                      POP RBP
00dfaf7a  c3                      RET
00dfaf7b  4983c510                ADD R13,0x10
00dfaf7f  48ffc1                  INC RCX
00dfaf82  4c39d1                  CMP RCX,R10
00dfaf85  0f8dc2fdffff            JGE 0x00dfad4d
00dfaf8b  498b7d00                MOV RDI,qword ptr [R13]
00dfaf8f  4885ff                  TEST RDI,RDI
00dfaf92  74e7                    JZ 0x00dfaf7b
00dfaf94  4c89ac2400020000        MOV qword ptr [RSP + 0x200],R13
00dfaf9c  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00dfafa4  448b7f10                MOV R15D,dword ptr [RDI + 0x10]
00dfafa8  4d8b4d08                MOV R9,qword ptr [R13 + 0x8]
00dfafac  4181ffb8cd7807          CMP R15D,0x778cdb8
00dfafb3  0f8587000000            JNZ 0x00dfb040
00dfafb9  4c8d3d00f51300          LEA R15,[0xf3a4c0]
00dfafc0  4c39ff                  CMP RDI,R15
00dfafc3  756b                    JNZ 0x00dfb030
00dfafc5  498b39                  MOV RDI,qword ptr [R9]
00dfafc8  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00dfafcc  31c0                    XOR EAX,EAX
00dfafce  4889d9                  MOV RCX,RBX
00dfafd1  4889f3                  MOV RBX,RSI
00dfafd4  4889d6                  MOV RSI,RDX
00dfafd7  e8a4e465ff              CALL 0x00459480
00dfafdc  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfafe4  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfafec  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00dfaff4  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfaffc  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00dfb004  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00dfb00c  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfb014  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00dfb01c  4c8d3dbdef1200          LEA R15,[0xf29fe0]
00dfb023  4889c6                  MOV RSI,RAX
00dfb026  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfb02b  e94bffffff              JMP 0x00dfaf7b
00dfb030  4c8d3dc9171900          LEA R15,[0xf8c800]
00dfb037  e983000000              JMP 0x00dfb0bf
00dfb040  4181ffa495a138          CMP R15D,0x38a195a4
00dfb047  756f                    JNZ 0x00dfb0b8
00dfb049  4c8d3db0171900          LEA R15,[0xf8c800]
00dfb050  4c39ff                  CMP RDI,R15
00dfb053  756a                    JNZ 0x00dfb0bf
00dfb055  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00dfb05d  4889b424e8010000        MOV qword ptr [RSP + 0x1e8],RSI
00dfb065  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfb06d  488d7fe0                LEA RDI,[RDI + -0x20]
00dfb071  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfb07a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfb080  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfb085  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfb08a  e8fc9267ff              CALL 0x0047438b
00dfb08f  488b6d00                MOV RBP,qword ptr [RBP]
00dfb093  4c89f8                  MOV RAX,R15
00dfb096  4c89cb                  MOV RBX,R9
00dfb099  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfb0a1  e81a9161ff              CALL 0x004141c0
00dfb0a6  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00dfb0ae  488b8c24e8010000        MOV RCX,qword ptr [RSP + 0x1e8]
00dfb0b6  eb48                    JMP 0x00dfb100
00dfb0b8  4c8d3d41171900          LEA R15,[0xf8c800]
00dfb0bf  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfb0c7  4c8d3d12ef1200          LEA R15,[0xf29fe0]
00dfb0ce  e9a8feffff              JMP 0x00dfaf7b
00dfb0d3  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00dfb0db  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00dfb0e3  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfb0eb  e8709361ff              CALL 0x00414460
00dfb0f0  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dfb0f8  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00dfb100  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfb109  745d                    JZ 0x00dfb168
00dfb10b  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfb113  4c8b02                  MOV R8,qword ptr [RDX]
00dfb116  4d85c0                  TEST R8,R8
00dfb119  7442                    JZ 0x00dfb15d
00dfb11b  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfb123  7526                    JNZ 0x00dfb14b
00dfb125  4c8d0d94f31300          LEA R9,[0xf3a4c0]
00dfb12c  4d39c8                  CMP R8,R9
00dfb12f  7521                    JNZ 0x00dfb152
00dfb131  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfb135  488b3a                  MOV RDI,qword ptr [RDX]
00dfb138  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfb13c  4889cb                  MOV RBX,RCX
00dfb13f  4889c1                  MOV RCX,RAX
00dfb142  31c0                    XOR EAX,EAX
00dfb144  e837e365ff              CALL 0x00459480
00dfb149  eb88                    JMP 0x00dfb0d3
00dfb14b  4c8d0d6ef31300          LEA R9,[0xf3a4c0]
00dfb152  4889c3                  MOV RBX,RAX
00dfb155  4889c8                  MOV RAX,RCX
00dfb158  e976ffffff              JMP 0x00dfb0d3
00dfb15d  4889c3                  MOV RBX,RAX
00dfb160  4889c8                  MOV RAX,RCX
00dfb163  e96bffffff              JMP 0x00dfb0d3
00dfb168  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00dfb170  4c8b8424d0000000        MOV R8,qword ptr [RSP + 0xd0]
00dfb178  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00dfb180  4c8b942430010000        MOV R10,qword ptr [RSP + 0x130]
00dfb188  4c8b9c24c8010000        MOV R11,qword ptr [RSP + 0x1c8]
00dfb190  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00dfb198  4c8bac2400020000        MOV R13,qword ptr [RSP + 0x200]
00dfb1a0  4c8d3d39ee1200          LEA R15,[0xf29fe0]
00dfb1a7  4889c3                  MOV RBX,RAX
00dfb1aa  4889ce                  MOV RSI,RCX
00dfb1ad  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00dfb1b2  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00dfb1ba  e9bcfdffff              JMP 0x00dfaf7b
00dfb1bf  31c0                    XOR EAX,EAX
00dfb1c1  4889c1                  MOV RCX,RAX
00dfb1c4  e8978e67ff              CALL 0x00474060
00dfb1c9  31c0                    XOR EAX,EAX
00dfb1cb  4889c1                  MOV RCX,RAX
00dfb1ce  e88d8e67ff              CALL 0x00474060
00dfb1d3  31c0                    XOR EAX,EAX
00dfb1d5  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00dfb1dd  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfb1e2  4889d7                  MOV RDI,RDX
00dfb1e5  4c89c6                  MOV RSI,R8
00dfb1e8  e893e265ff              CALL 0x00459480
00dfb1ed  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfb1f5  4889c2                  MOV RDX,RAX
00dfb1f8  4889d8                  MOV RAX,RBX
00dfb1fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb200  e9c7f8ffff              JMP 0x00dfaacc
00dfb205  4983c010                ADD R8,0x10
00dfb209  48ffc0                  INC RAX
00dfb20c  4839d0                  CMP RAX,RDX
00dfb20f  0f8d21010000            JGE 0x00dfb336
00dfb215  4d8b10                  MOV R10,qword ptr [R8]
00dfb218  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00dfb220  4d85d2                  TEST R10,R10
00dfb223  0f8401010000            JZ 0x00dfb32a
00dfb229  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfb231  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfb239  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfb23d  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfb241  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfb248  7567                    JNZ 0x00dfb2b1
00dfb24a  4c8d1d6ff21300          LEA R11,[0xf3a4c0]
00dfb251  4d39da                  CMP R10,R11
00dfb254  754f                    JNZ 0x00dfb2a5
00dfb256  498b3c24                MOV RDI,qword ptr [R12]
00dfb25a  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfb25f  31c0                    XOR EAX,EAX
00dfb261  4889d9                  MOV RCX,RBX
00dfb264  4889f3                  MOV RBX,RSI
00dfb267  4889d6                  MOV RSI,RDX
00dfb26a  e811e265ff              CALL 0x00459480
00dfb26f  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfb277  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb27f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb287  4c8d0d52ed1200          LEA R9,[0xf29fe0]
00dfb28e  4c8d1d6b151900          LEA R11,[0xf8c800]
00dfb295  4889c6                  MOV RSI,RAX
00dfb298  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfb2a0  e960ffffff              JMP 0x00dfb205
00dfb2a5  4c8d1d54151900          LEA R11,[0xf8c800]
00dfb2ac  e954ffffff              JMP 0x00dfb205
00dfb2b1  4181fba495a138          CMP R11D,0x38a195a4
00dfb2b8  7564                    JNZ 0x00dfb31e
00dfb2ba  4c8d1d3f151900          LEA R11,[0xf8c800]
00dfb2c1  4d39da                  CMP R10,R11
00dfb2c4  0f853bffffff            JNZ 0x00dfb205
00dfb2ca  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00dfb2d2  4889b424a8010000        MOV qword ptr [RSP + 0x1a8],RSI
00dfb2da  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfb2e2  488d7fe0                LEA RDI,[RDI + -0x20]
00dfb2e6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfb2eb  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfb2f0  e8969067ff              CALL 0x0047438b
00dfb2f5  488b6d00                MOV RBP,qword ptr [RBP]
00dfb2f9  4c89d8                  MOV RAX,R11
00dfb2fc  4c89e3                  MOV RBX,R12
00dfb2ff  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfb307  e8b48e61ff              CALL 0x004141c0
00dfb30c  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00dfb314  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00dfb31c  eb57                    JMP 0x00dfb375
00dfb31e  4c8d1ddb141900          LEA R11,[0xf8c800]
00dfb325  e9dbfeffff              JMP 0x00dfb205
00dfb32a  4c8d1dcf141900          LEA R11,[0xf8c800]
00dfb331  e9cffeffff              JMP 0x00dfb205
00dfb336  4989d8                  MOV R8,RBX
00dfb339  4889f2                  MOV RDX,RSI
00dfb33c  0f1f4000                NOP dword ptr [RAX]
00dfb340  e98efeffff              JMP 0x00dfb1d3
00dfb345  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00dfb34d  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00dfb355  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfb35d  0f1f00                  NOP dword ptr [RAX]
00dfb360  e8fb9061ff              CALL 0x00414460
00dfb365  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00dfb36d  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfb375  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfb37e  6690                    NOP
00dfb380  7465                    JZ 0x00dfb3e7
00dfb382  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfb38a  4c8b02                  MOV R8,qword ptr [RDX]
00dfb38d  4d85c0                  TEST R8,R8
00dfb390  744a                    JZ 0x00dfb3dc
00dfb392  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfb39a  752e                    JNZ 0x00dfb3ca
00dfb39c  4c8d0d1df11300          LEA R9,[0xf3a4c0]
00dfb3a3  4d39c8                  CMP R8,R9
00dfb3a6  7529                    JNZ 0x00dfb3d1
00dfb3a8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfb3ac  488b3a                  MOV RDI,qword ptr [RDX]
00dfb3af  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfb3b3  4889cb                  MOV RBX,RCX
00dfb3b6  4889c1                  MOV RCX,RAX
00dfb3b9  31c0                    XOR EAX,EAX
00dfb3bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb3c0  e8bbe065ff              CALL 0x00459480
00dfb3c5  e97bffffff              JMP 0x00dfb345
00dfb3ca  4c8d0deff01300          LEA R9,[0xf3a4c0]
00dfb3d1  4889c3                  MOV RBX,RAX
00dfb3d4  4889c8                  MOV RAX,RCX
00dfb3d7  e969ffffff              JMP 0x00dfb345
00dfb3dc  4889c3                  MOV RBX,RAX
00dfb3df  4889c8                  MOV RAX,RCX
00dfb3e2  e95effffff              JMP 0x00dfb345
00dfb3e7  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb3ef  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb3f7  4c8d0de2eb1200          LEA R9,[0xf29fe0]
00dfb3fe  4c8d1dfb131900          LEA R11,[0xf8c800]
00dfb405  4889c3                  MOV RBX,RAX
00dfb408  4889ce                  MOV RSI,RCX
00dfb40b  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfb413  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfb41b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb420  e9e0fdffff              JMP 0x00dfb205
00dfb425  31c0                    XOR EAX,EAX
00dfb427  4889c1                  MOV RCX,RAX
00dfb42a  e8318c67ff              CALL 0x00474060
00dfb42f  4885d2                  TEST RDX,RDX
00dfb432  0f95c0                  SETNZ AL
00dfb435  e9e6f5ffff              JMP 0x00dfaa20
00dfb43a  4983c010                ADD R8,0x10
00dfb43e  48ffc0                  INC RAX
00dfb441  4839d0                  CMP RAX,RDX
00dfb444  0f8d27010000            JGE 0x00dfb571
00dfb44a  4d8b10                  MOV R10,qword ptr [R8]
00dfb44d  4d85d2                  TEST R10,R10
00dfb450  0f840f010000            JZ 0x00dfb565
00dfb456  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfb45e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00dfb466  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfb46a  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfb46e  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfb475  756e                    JNZ 0x00dfb4e5
00dfb477  4c8d1d42f01300          LEA R11,[0xf3a4c0]
00dfb47e  6690                    NOP
00dfb480  4d39da                  CMP R10,R11
00dfb483  754f                    JNZ 0x00dfb4d4
00dfb485  498b3c24                MOV RDI,qword ptr [R12]
00dfb489  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfb48e  31c0                    XOR EAX,EAX
00dfb490  4889d9                  MOV RCX,RBX
00dfb493  4889f3                  MOV RBX,RSI
00dfb496  4889d6                  MOV RSI,RDX
00dfb499  e8e2df65ff              CALL 0x00459480
00dfb49e  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfb4a6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb4ae  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb4b6  4c8d0d23eb1200          LEA R9,[0xf29fe0]
00dfb4bd  4c8d1d3c131900          LEA R11,[0xf8c800]
00dfb4c4  4889c6                  MOV RSI,RAX
00dfb4c7  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfb4cf  e966ffffff              JMP 0x00dfb43a
00dfb4d4  4c8d1d25131900          LEA R11,[0xf8c800]
00dfb4db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb4e0  e955ffffff              JMP 0x00dfb43a
00dfb4e5  4181fba495a138          CMP R11D,0x38a195a4
00dfb4ec  756a                    JNZ 0x00dfb558
00dfb4ee  4c8d1d0b131900          LEA R11,[0xf8c800]
00dfb4f5  4d39da                  CMP R10,R11
00dfb4f8  0f853cffffff            JNZ 0x00dfb43a
00dfb4fe  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00dfb506  4889b424b0010000        MOV qword ptr [RSP + 0x1b0],RSI
00dfb50e  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfb516  488d7fe0                LEA RDI,[RDI + -0x20]
00dfb51a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfb520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfb525  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfb52a  e85c8e67ff              CALL 0x0047438b
00dfb52f  488b6d00                MOV RBP,qword ptr [RBP]
00dfb533  4c89d8                  MOV RAX,R11
00dfb536  4c89e3                  MOV RBX,R12
00dfb539  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfb541  e87a8c61ff              CALL 0x004141c0
00dfb546  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00dfb54e  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00dfb556  eb5d                    JMP 0x00dfb5b5
00dfb558  4c8d1da1121900          LEA R11,[0xf8c800]
00dfb55f  90                      NOP
00dfb560  e9d5feffff              JMP 0x00dfb43a
00dfb565  4c8d1d94121900          LEA R11,[0xf8c800]
00dfb56c  e9c9feffff              JMP 0x00dfb43a
00dfb571  4c8d0d48ef1300          LEA R9,[0xf3a4c0]
00dfb578  4889da                  MOV RDX,RBX
00dfb57b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb580  e9aafeffff              JMP 0x00dfb42f
00dfb585  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00dfb58d  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00dfb595  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfb59d  0f1f00                  NOP dword ptr [RAX]
00dfb5a0  e8bb8e61ff              CALL 0x00414460
00dfb5a5  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00dfb5ad  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00dfb5b5  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfb5be  6690                    NOP
00dfb5c0  7465                    JZ 0x00dfb627
00dfb5c2  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfb5ca  4c8b02                  MOV R8,qword ptr [RDX]
00dfb5cd  4d85c0                  TEST R8,R8
00dfb5d0  744a                    JZ 0x00dfb61c
00dfb5d2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfb5da  752e                    JNZ 0x00dfb60a
00dfb5dc  4c8d0dddee1300          LEA R9,[0xf3a4c0]
00dfb5e3  4d39c8                  CMP R8,R9
00dfb5e6  7529                    JNZ 0x00dfb611
00dfb5e8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfb5ec  488b3a                  MOV RDI,qword ptr [RDX]
00dfb5ef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfb5f3  4889cb                  MOV RBX,RCX
00dfb5f6  4889c1                  MOV RCX,RAX
00dfb5f9  31c0                    XOR EAX,EAX
00dfb5fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb600  e87bde65ff              CALL 0x00459480
00dfb605  e97bffffff              JMP 0x00dfb585
00dfb60a  4c8d0dafee1300          LEA R9,[0xf3a4c0]
00dfb611  4889c3                  MOV RBX,RAX
00dfb614  4889c8                  MOV RAX,RCX
00dfb617  e969ffffff              JMP 0x00dfb585
00dfb61c  4889c3                  MOV RBX,RAX
00dfb61f  4889c8                  MOV RAX,RCX
00dfb622  e95effffff              JMP 0x00dfb585
00dfb627  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb62f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb637  4c8d0da2e91200          LEA R9,[0xf29fe0]
00dfb63e  4c8d1dbb111900          LEA R11,[0xf8c800]
00dfb645  4889c3                  MOV RBX,RAX
00dfb648  4889ce                  MOV RSI,RCX
00dfb64b  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00dfb653  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00dfb65b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb660  e9d5fdffff              JMP 0x00dfb43a
00dfb665  84c0                    TEST AL,AL
00dfb667  0f848c000000            JZ 0x00dfb6f9
00dfb66d  4883790800              CMP qword ptr [RCX + 0x8],0x0
00dfb672  0f86c0020000            JBE 0x00dfb938
00dfb678  488b11                  MOV RDX,qword ptr [RCX]
00dfb67b  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00dfb67f  90                      NOP
00dfb680  4d85c0                  TEST R8,R8
00dfb683  7466                    JZ 0x00dfb6eb
00dfb685  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00dfb689  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00dfb68d  4181f9b8cd7807          CMP R9D,0x778cdb8
00dfb694  7435                    JZ 0x00dfb6cb
00dfb696  4181f976de990d          CMP R9D,0xd99de76
00dfb69d  7523                    JNZ 0x00dfb6c2
00dfb69f  4c8d0d3ae91200          LEA R9,[0xf29fe0]
00dfb6a6  4d39c8                  CMP R8,R9
00dfb6a9  7547                    JNZ 0x00dfb6f2
00dfb6ab  4c8b02                  MOV R8,qword ptr [RDX]
00dfb6ae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfb6b2  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00dfb6ba  31c0                    XOR EAX,EAX
00dfb6bc  31c9                    XOR ECX,ECX
00dfb6be  31db                    XOR EBX,EBX
00dfb6c0  eb7e                    JMP 0x00dfb740
00dfb6c2  4c8d0d17e91200          LEA R9,[0xf29fe0]
00dfb6c9  eb27                    JMP 0x00dfb6f2
00dfb6cb  4c8d0deeed1300          LEA R9,[0xf3a4c0]
00dfb6d2  4d39c8                  CMP R8,R9
00dfb6d5  750b                    JNZ 0x00dfb6e2
00dfb6d7  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00dfb6db  488b12                  MOV RDX,qword ptr [RDX]
00dfb6de  6690                    NOP
00dfb6e0  eb34                    JMP 0x00dfb716
00dfb6e2  4c8d0df7e81200          LEA R9,[0xf29fe0]
00dfb6e9  eb07                    JMP 0x00dfb6f2
00dfb6eb  4c8d0deee81200          LEA R9,[0xf29fe0]
00dfb6f2  4531c0                  XOR R8D,R8D
00dfb6f5  31d2                    XOR EDX,EDX
00dfb6f7  eb1d                    JMP 0x00dfb716
00dfb6f9  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfb6fe  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00dfb706  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfb70e  48ffc3                  INC RBX
00dfb711  e9c1ddffff              JMP 0x00df94d7
00dfb716  31c0                    XOR EAX,EAX
00dfb718  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00dfb720  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dfb725  4889d7                  MOV RDI,RDX
00dfb728  4c89c6                  MOV RSI,R8
00dfb72b  e850dd65ff              CALL 0x00459480
00dfb730  4889c1                  MOV RCX,RAX
00dfb733  4889d8                  MOV RAX,RBX
00dfb736  ebce                    JMP 0x00dfb706
00dfb738  4983c010                ADD R8,0x10
00dfb73c  48ffc0                  INC RAX
00dfb73f  90                      NOP
00dfb740  4839d0                  CMP RAX,RDX
00dfb743  0f8d0e010000            JGE 0x00dfb857
00dfb749  4d8b10                  MOV R10,qword ptr [R8]
00dfb74c  4d85d2                  TEST R10,R10
00dfb74f  0f84f6000000            JZ 0x00dfb84b
00dfb755  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfb75d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfb765  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfb769  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfb76d  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfb774  755c                    JNZ 0x00dfb7d2
00dfb776  4c8d1d43ed1300          LEA R11,[0xf3a4c0]
00dfb77d  0f1f00                  NOP dword ptr [RAX]
00dfb780  4d39da                  CMP R10,R11
00dfb783  7541                    JNZ 0x00dfb7c6
00dfb785  498b3c24                MOV RDI,qword ptr [R12]
00dfb789  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00dfb78e  31c0                    XOR EAX,EAX
00dfb790  e8ebdc65ff              CALL 0x00459480
00dfb795  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb79d  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb7a5  4c8d0d34e81200          LEA R9,[0xf29fe0]
00dfb7ac  4c8d1d4d101900          LEA R11,[0xf8c800]
00dfb7b3  4889d9                  MOV RCX,RBX
00dfb7b6  4889c3                  MOV RBX,RAX
00dfb7b9  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfb7c1  e972ffffff              JMP 0x00dfb738
00dfb7c6  4c8d1d33101900          LEA R11,[0xf8c800]
00dfb7cd  e966ffffff              JMP 0x00dfb738
00dfb7d2  4181fba495a138          CMP R11D,0x38a195a4
00dfb7d9  7564                    JNZ 0x00dfb83f
00dfb7db  4c8d1d1e101900          LEA R11,[0xf8c800]
00dfb7e2  4d39da                  CMP R10,R11
00dfb7e5  0f854dffffff            JNZ 0x00dfb738
00dfb7eb  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00dfb7f3  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00dfb7fb  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfb803  488d7fe0                LEA RDI,[RDI + -0x20]
00dfb807  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfb80c  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfb811  e8758b67ff              CALL 0x0047438b
00dfb816  488b6d00                MOV RBP,qword ptr [RBP]
00dfb81a  4c89d8                  MOV RAX,R11
00dfb81d  4c89e3                  MOV RBX,R12
00dfb820  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfb828  e8938961ff              CALL 0x004141c0
00dfb82d  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00dfb835  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00dfb83d  eb56                    JMP 0x00dfb895
00dfb83f  4c8d1dba0f1900          LEA R11,[0xf8c800]
00dfb846  e9edfeffff              JMP 0x00dfb738
00dfb84b  4c8d1dae0f1900          LEA R11,[0xf8c800]
00dfb852  e9e1feffff              JMP 0x00dfb738
00dfb857  4989c8                  MOV R8,RCX
00dfb85a  4889da                  MOV RDX,RBX
00dfb85d  0f1f00                  NOP dword ptr [RAX]
00dfb860  e9b1feffff              JMP 0x00dfb716
00dfb865  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfb86d  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfb875  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfb87d  0f1f00                  NOP dword ptr [RAX]
00dfb880  e8db8b61ff              CALL 0x00414460
00dfb885  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfb88d  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfb895  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfb89e  6690                    NOP
00dfb8a0  7465                    JZ 0x00dfb907
00dfb8a2  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfb8aa  4c8b02                  MOV R8,qword ptr [RDX]
00dfb8ad  4d85c0                  TEST R8,R8
00dfb8b0  744a                    JZ 0x00dfb8fc
00dfb8b2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfb8ba  752e                    JNZ 0x00dfb8ea
00dfb8bc  4c8d0dfdeb1300          LEA R9,[0xf3a4c0]
00dfb8c3  4d39c8                  CMP R8,R9
00dfb8c6  7529                    JNZ 0x00dfb8f1
00dfb8c8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfb8cc  488b3a                  MOV RDI,qword ptr [RDX]
00dfb8cf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfb8d3  4889cb                  MOV RBX,RCX
00dfb8d6  4889c1                  MOV RCX,RAX
00dfb8d9  31c0                    XOR EAX,EAX
00dfb8db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfb8e0  e89bdb65ff              CALL 0x00459480
00dfb8e5  e97bffffff              JMP 0x00dfb865
00dfb8ea  4c8d0dcfeb1300          LEA R9,[0xf3a4c0]
00dfb8f1  4889c3                  MOV RBX,RAX
00dfb8f4  4889c8                  MOV RAX,RCX
00dfb8f7  e969ffffff              JMP 0x00dfb865
00dfb8fc  4889c3                  MOV RBX,RAX
00dfb8ff  4889c8                  MOV RAX,RCX
00dfb902  e95effffff              JMP 0x00dfb865
00dfb907  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb90f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb917  4c8d0dc2e61200          LEA R9,[0xf29fe0]
00dfb91e  4c8d1ddb0e1900          LEA R11,[0xf8c800]
00dfb925  4889cb                  MOV RBX,RCX
00dfb928  4889c1                  MOV RCX,RAX
00dfb92b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfb933  e900feffff              JMP 0x00dfb738
00dfb938  31c0                    XOR EAX,EAX
00dfb93a  4889c1                  MOV RCX,RAX
00dfb93d  0f1f00                  NOP dword ptr [RAX]
00dfb940  e81b8767ff              CALL 0x00474060
00dfb945  4885d2                  TEST RDX,RDX
00dfb948  0f95c0                  SETNZ AL
00dfb94b  e915fdffff              JMP 0x00dfb665
00dfb950  4983c010                ADD R8,0x10
00dfb954  48ffc0                  INC RAX
00dfb957  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfb960  4839d0                  CMP RAX,RDX
00dfb963  0f8d28010000            JGE 0x00dfba91
00dfb969  4d8b10                  MOV R10,qword ptr [R8]
00dfb96c  4d85d2                  TEST R10,R10
00dfb96f  0f8410010000            JZ 0x00dfba85
00dfb975  4c89842400020000        MOV qword ptr [RSP + 0x200],R8
00dfb97d  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00dfb985  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00dfb989  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00dfb98d  4181fbb8cd7807          CMP R11D,0x778cdb8
00dfb994  756f                    JNZ 0x00dfba05
00dfb996  4c8d1d23eb1300          LEA R11,[0xf3a4c0]
00dfb99d  0f1f00                  NOP dword ptr [RAX]
00dfb9a0  4d39da                  CMP R10,R11
00dfb9a3  754f                    JNZ 0x00dfb9f4
00dfb9a5  498b3c24                MOV RDI,qword ptr [R12]
00dfb9a9  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00dfb9ae  31c0                    XOR EAX,EAX
00dfb9b0  4889d9                  MOV RCX,RBX
00dfb9b3  4889f3                  MOV RBX,RSI
00dfb9b6  4889d6                  MOV RSI,RDX
00dfb9b9  e8c2da65ff              CALL 0x00459480
00dfb9be  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfb9c6  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfb9ce  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfb9d6  4c8d0d03e61200          LEA R9,[0xf29fe0]
00dfb9dd  4c8d1d1c0e1900          LEA R11,[0xf8c800]
00dfb9e4  4889c6                  MOV RSI,RAX
00dfb9e7  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfb9ef  e95cffffff              JMP 0x00dfb950
00dfb9f4  4c8d1d050e1900          LEA R11,[0xf8c800]
00dfb9fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfba00  e94bffffff              JMP 0x00dfb950
00dfba05  4181fba495a138          CMP R11D,0x38a195a4
00dfba0c  756a                    JNZ 0x00dfba78
00dfba0e  4c8d1deb0d1900          LEA R11,[0xf8c800]
00dfba15  4d39da                  CMP R10,R11
00dfba18  0f8532ffffff            JNZ 0x00dfb950
00dfba1e  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00dfba26  4889b424c0010000        MOV qword ptr [RSP + 0x1c0],RSI
00dfba2e  488dbc24a8030000        LEA RDI,[RSP + 0x3a8]
00dfba36  488d7fe0                LEA RDI,[RDI + -0x20]
00dfba3a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00dfba40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00dfba45  488d6c24f0              LEA RBP,[RSP + -0x10]
00dfba4a  e83c8967ff              CALL 0x0047438b
00dfba4f  488b6d00                MOV RBP,qword ptr [RBP]
00dfba53  4c89d8                  MOV RAX,R11
00dfba56  4c89e3                  MOV RBX,R12
00dfba59  488d8c24a8030000        LEA RCX,[RSP + 0x3a8]
00dfba61  e85a8761ff              CALL 0x004141c0
00dfba66  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00dfba6e  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00dfba76  eb5d                    JMP 0x00dfbad5
00dfba78  4c8d1d810d1900          LEA R11,[0xf8c800]
00dfba7f  90                      NOP
00dfba80  e9cbfeffff              JMP 0x00dfb950
00dfba85  4c8d1d740d1900          LEA R11,[0xf8c800]
00dfba8c  e9bffeffff              JMP 0x00dfb950
00dfba91  4c8d0d28ea1300          LEA R9,[0xf3a4c0]
00dfba98  4889da                  MOV RDX,RBX
00dfba9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfbaa0  e9a0feffff              JMP 0x00dfb945
00dfbaa5  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00dfbaad  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00dfbab5  488d8424a8030000        LEA RAX,[RSP + 0x3a8]
00dfbabd  0f1f00                  NOP dword ptr [RAX]
00dfbac0  e89b8961ff              CALL 0x00414460
00dfbac5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00dfbacd  488b8c24f0010000        MOV RCX,qword ptr [RSP + 0x1f0]
00dfbad5  4883bc24a803000000      CMP qword ptr [RSP + 0x3a8],0x0
00dfbade  6690                    NOP
00dfbae0  7465                    JZ 0x00dfbb47
00dfbae2  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00dfbaea  4c8b02                  MOV R8,qword ptr [RDX]
00dfbaed  4d85c0                  TEST R8,R8
00dfbaf0  744a                    JZ 0x00dfbb3c
00dfbaf2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00dfbafa  752e                    JNZ 0x00dfbb2a
00dfbafc  4c8d0dbde91300          LEA R9,[0xf3a4c0]
00dfbb03  4d39c8                  CMP R8,R9
00dfbb06  7529                    JNZ 0x00dfbb31
00dfbb08  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00dfbb0c  488b3a                  MOV RDI,qword ptr [RDX]
00dfbb0f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00dfbb13  4889cb                  MOV RBX,RCX
00dfbb16  4889c1                  MOV RCX,RAX
00dfbb19  31c0                    XOR EAX,EAX
00dfbb1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfbb20  e85bd965ff              CALL 0x00459480
00dfbb25  e97bffffff              JMP 0x00dfbaa5
00dfbb2a  4c8d0d8fe91300          LEA R9,[0xf3a4c0]
00dfbb31  4889c3                  MOV RBX,RAX
00dfbb34  4889c8                  MOV RAX,RCX
00dfbb37  e969ffffff              JMP 0x00dfbaa5
00dfbb3c  4889c3                  MOV RBX,RAX
00dfbb3f  4889c8                  MOV RAX,RCX
00dfbb42  e95effffff              JMP 0x00dfbaa5
00dfbb47  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00dfbb4f  4c8b842400020000        MOV R8,qword ptr [RSP + 0x200]
00dfbb57  4c8d0d82e41200          LEA R9,[0xf29fe0]
00dfbb5e  4c8d1d9b0c1900          LEA R11,[0xf8c800]
00dfbb65  4889c3                  MOV RBX,RAX
00dfbb68  4889ce                  MOV RSI,RCX
00dfbb6b  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00dfbb73  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00dfbb7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfbb80  e9cbfdffff              JMP 0x00dfb950
00dfbb85  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00dfbb8d  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00dfbb95  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00dfbb9d  4889bc24f0000000        MOV qword ptr [RSP + 0xf0],RDI
00dfbba5  4889b424f8000000        MOV qword ptr [RSP + 0xf8],RSI
00dfbbad  e82e6267ff              CALL 0x00471de0
00dfbbb2  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00dfbbba  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00dfbbc2  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00dfbbca  488bbc24f0000000        MOV RDI,qword ptr [RSP + 0xf0]
00dfbbd2  488bb424f8000000        MOV RSI,qword ptr [RSP + 0xf8]
00dfbbda  e961d4ffff              JMP 0x00df9040
