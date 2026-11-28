// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processMain
// function_id: FUNC-0xe07040
// entry: 0xe07040  body_end(excl): 0xe0d524
// instructions: 4712

00e07040  4989e4                  MOV R12,RSP
00e07043  4981ec50110000          SUB R12,0x1150
00e0704a  0f825b640000            JC 0x00e0d4ab
00e07050  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e07054  0f8651640000            JBE 0x00e0d4ab
00e0705a  55                      PUSH RBP
00e0705b  4889e5                  MOV RBP,RSP
00e0705e  4881ecc8110000          SUB RSP,0x11c8
00e07065  4c89842458130000        MOV qword ptr [RSP + 0x1358],R8
00e0706d  4c898c2460130000        MOV qword ptr [RSP + 0x1360],R9
00e07075  4889842430130000        MOV qword ptr [RSP + 0x1330],RAX
00e0707d  48899c2438130000        MOV qword ptr [RSP + 0x1338],RBX
00e07085  48898c2440130000        MOV qword ptr [RSP + 0x1340],RCX
00e0708d  4889b42410080000        MOV qword ptr [RSP + 0x810],RSI
00e07095  4889d8                  MOV RAX,RBX
00e07098  4889cb                  MOV RBX,RCX
00e0709b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e070a0  e8bb3cf1ff              CALL 0x00d1ad60
00e070a5  48899c2458040000        MOV qword ptr [RSP + 0x458],RBX
00e070ad  4889842480070000        MOV qword ptr [RSP + 0x780],RAX
00e070b5  440f11bc2480080000      MOVUPS xmmword ptr [RSP + 0x880],XMM15
00e070be  440f11bc2490080000      MOVUPS xmmword ptr [RSP + 0x890],XMM15
00e070c7  440f11bc24a0080000      MOVUPS xmmword ptr [RSP + 0x8a0],XMM15
00e070d0  488dbc24b80a0000        LEA RDI,[RSP + 0xab8]
00e070d8  488d7fd0                LEA RDI,[RDI + -0x30]
00e070dc  0f1f4000                NOP dword ptr [RAX]
00e070e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e070e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e070ea  e88ad266ff              CALL 0x00474379
00e070ef  488b6d00                MOV RBP,qword ptr [RBP]
00e070f3  488d8c24b80a0000        LEA RCX,[RSP + 0xab8]
00e070fb  48898c2490080000        MOV qword ptr [RSP + 0x890],RCX
00e07103  e8f83465ff              CALL 0x0045a600
00e07108  8984248c080000          MOV dword ptr [RSP + 0x88c],EAX
00e0710f  48c784241808000000000000  MOV qword ptr [RSP + 0x818],0x0
00e0711b  b801000000              MOV EAX,0x1
00e07120  31c9                    XOR ECX,ECX
00e07122  31d2                    XOR EDX,EDX
00e07124  31db                    XOR EBX,EBX
00e07126  31f6                    XOR ESI,ESI
00e07128  31ff                    XOR EDI,EDI
00e0712a  4c8d842400020000        LEA R8,[RSP + 0x200]
00e07132  4531c9                  XOR R9D,R9D
00e07135  41ba01000000            MOV R10D,0x1
00e0713b  4531db                  XOR R11D,R11D
00e0713e  4531e4                  XOR R12D,R12D
00e07141  4531ed                  XOR R13D,R13D
00e07144  4531ff                  XOR R15D,R15D
00e07147  31c0                    XOR EAX,EAX
00e07149  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e07151  31c0                    XOR EAX,EAX
00e07153  88842407020000          MOV byte ptr [RSP + 0x207],AL
00e0715a  31c9                    XOR ECX,ECX
00e0715c  48898c2488060000        MOV qword ptr [RSP + 0x688],RCX
00e07164  31c9                    XOR ECX,ECX
00e07166  48898c2480060000        MOV qword ptr [RSP + 0x680],RCX
00e0716e  31c9                    XOR ECX,ECX
00e07170  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e07178  31c9                    XOR ECX,ECX
00e0717a  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e07182  31c9                    XOR ECX,ECX
00e07184  48898c2478060000        MOV qword ptr [RSP + 0x678],RCX
00e0718c  b801000000              MOV EAX,0x1
00e07191  31c9                    XOR ECX,ECX
00e07193  eb5b                    JMP 0x00e071f0
00e07195  4c89d2                  MOV RDX,R10
00e07198  4531d2                  XOR R10D,R10D
00e0719b  4c8b9c24d8020000        MOV R11,qword ptr [RSP + 0x2d8]
00e071a3  4c8ba424d0020000        MOV R12,qword ptr [RSP + 0x2d0]
00e071ab  4c8bac24a0060000        MOV R13,qword ptr [RSP + 0x6a0]
00e071b3  4c8bbc24c0020000        MOV R15,qword ptr [RSP + 0x2c0]
00e071bb  4989c3                  MOV R11,RAX
00e071be  89f0                    MOV EAX,ESI
00e071c0  4c89c6                  MOV RSI,R8
00e071c3  4d89d8                  MOV R8,R11
00e071c6  4c8b9c24d8020000        MOV R11,qword ptr [RSP + 0x2d8]
00e071ce  4989cb                  MOV R11,RCX
00e071d1  4c89c9                  MOV RCX,R9
00e071d4  4d89d9                  MOV R9,R11
00e071d7  4c8b9c24d8020000        MOV R11,qword ptr [RSP + 0x2d8]
00e071df  4989db                  MOV R11,RBX
00e071e2  4889fb                  MOV RBX,RDI
00e071e5  4c89df                  MOV RDI,R11
00e071e8  4c8b9c24d8020000        MOV R11,qword ptr [RSP + 0x2d8]
00e071f0  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e071f8  4889b42460060000        MOV qword ptr [RSP + 0x660],RSI
00e07200  4c898c2430040000        MOV qword ptr [RSP + 0x430],R9
00e07208  4889bc2428040000        MOV qword ptr [RSP + 0x428],RDI
00e07210  4c89842458070000        MOV qword ptr [RSP + 0x758],R8
00e07218  48898c24c0030000        MOV qword ptr [RSP + 0x3c0],RCX
00e07220  4889942418070000        MOV qword ptr [RSP + 0x718],RDX
00e07228  4c89bc24c0020000        MOV qword ptr [RSP + 0x2c0],R15
00e07230  4c89ac24a0060000        MOV qword ptr [RSP + 0x6a0],R13
00e07238  4c899c24d8020000        MOV qword ptr [RSP + 0x2d8],R11
00e07240  4c89a424d0020000        MOV qword ptr [RSP + 0x2d0],R12
00e07248  4488942405020000        MOV byte ptr [RSP + 0x205],R10B
00e07250  88842406020000          MOV byte ptr [RSP + 0x206],AL
00e07257  488b842410080000        MOV RAX,qword ptr [RSP + 0x810]
00e0725f  488d9c2418080000        LEA RBX,[RSP + 0x818]
00e07267  e8b43f60ff              CALL 0x0040b220
00e0726c  84c0                    TEST AL,AL
00e0726e  0f84940c0000            JZ 0x00e07f08
00e07274  488b942418080000        MOV RDX,qword ptr [RSP + 0x818]
00e0727c  4889942420070000        MOV qword ptr [RSP + 0x720],RDX
00e07284  48c784241808000000000000  MOV qword ptr [RSP + 0x818],0x0
00e07290  0fb6b42405020000        MOVZX ESI,byte ptr [RSP + 0x205]
00e07298  4084f6                  TEST SIL,SIL
00e0729b  751a                    JNZ 0x00e072b7
00e0729d  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00e072a5  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00e072ad  488b8c24a0060000        MOV RCX,qword ptr [RSP + 0x6a0]
00e072b5  eb05                    JMP 0x00e072bc
00e072b7  e844106dff              CALL 0x004d8300
00e072bc  48898c24a0060000        MOV qword ptr [RSP + 0x6a0],RCX
00e072c4  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00e072cc  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00e072d4  488b942420070000        MOV RDX,qword ptr [RSP + 0x720]
00e072dc  48837a5007              CMP qword ptr [RDX + 0x50],0x7
00e072e1  0f850b020000            JNZ 0x00e074f2
00e072e7  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e072eb  813e6d657373            CMP dword ptr [RSI],0x7373656d
00e072f1  0f85b8010000            JNZ 0x00e074af
00e072f7  66817e046167            CMP word ptr [RSI + 0x4],0x6761
00e072fd  0f1f00                  NOP dword ptr [RAX]
00e07300  0f8563010000            JNZ 0x00e07469
00e07306  807e0665                CMP byte ptr [RSI + 0x6],0x65
00e0730a  7446                    JZ 0x00e07352
00e0730c  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e07314  488bbc2480060000        MOV RDI,qword ptr [RSP + 0x680]
00e0731c  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e07324  4c8b8c2488060000        MOV R9,qword ptr [RSP + 0x688]
00e0732c  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e07334  4c8b9c2420040000        MOV R11,qword ptr [RSP + 0x420]
00e0733c  4c8ba42478060000        MOV R12,qword ptr [RSP + 0x678]
00e07344  440fb6ac2407020000      MOVZX R13D,byte ptr [RSP + 0x207]
00e0734d  e9e1010000              JMP 0x00e07533
00e07352  488d0547052900          LEA RAX,[0x10978a0]
00e07359  e822b060ff              CALL 0x00412380
00e0735e  4889842440080000        MOV qword ptr [RSP + 0x840],RAX
00e07366  488b8c2420070000        MOV RCX,qword ptr [RSP + 0x720]
00e0736e  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00e07372  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00e07376  488b7140                MOV RSI,qword ptr [RCX + 0x40]
00e0737a  488d3d1fe31000          LEA RDI,[0xf156a0]
00e07381  4989c0                  MOV R8,RAX
00e07384  4889d0                  MOV RAX,RDX
00e07387  4889f1                  MOV RCX,RSI
00e0738a  4c89c6                  MOV RSI,R8
00e0738d  e86e4071ff              CALL 0x0051b400
00e07392  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0739a  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0739f  90                      NOP
00e073a0  0f848e000000            JZ 0x00e07434
00e073a6  488b11                  MOV RDX,qword ptr [RCX]
00e073a9  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e073ad  4d85c0                  TEST R8,R8
00e073b0  7471                    JZ 0x00e07423
00e073b2  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e073b6  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e073ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e073c0  4181f9b8cd7807          CMP R9D,0x778cdb8
00e073c7  7439                    JZ 0x00e07402
00e073c9  4181f976de990d          CMP R9D,0xd99de76
00e073d0  7526                    JNZ 0x00e073f8
00e073d2  4c8d0d072c1200          LEA R9,[0xf29fe0]
00e073d9  4d39c8                  CMP R8,R9
00e073dc  754c                    JNZ 0x00e0742a
00e073de  4c8b02                  MOV R8,qword ptr [RDX]
00e073e1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e073e5  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e073ed  31c0                    XOR EAX,EAX
00e073ef  31db                    XOR EBX,EBX
00e073f1  31f6                    XOR ESI,ESI
00e073f3  e9a85e0000              JMP 0x00e0d2a0
00e073f8  4c8d0de12b1200          LEA R9,[0xf29fe0]
00e073ff  90                      NOP
00e07400  eb28                    JMP 0x00e0742a
00e07402  4c8d0db7301300          LEA R9,[0xf3a4c0]
00e07409  4d39c8                  CMP R8,R9
00e0740c  750c                    JNZ 0x00e0741a
00e0740e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e07412  488b12                  MOV RDX,qword ptr [RDX]
00e07415  e9ab5d0000              JMP 0x00e0d1c5
00e0741a  4c8d0dbf2b1200          LEA R9,[0xf29fe0]
00e07421  eb07                    JMP 0x00e0742a
00e07423  4c8d0db62b1200          LEA R9,[0xf29fe0]
00e0742a  4531c0                  XOR R8D,R8D
00e0742d  31d2                    XOR EDX,EDX
00e0742f  e9915d0000              JMP 0x00e0d1c5
00e07434  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0743c  488b942480060000        MOV RDX,qword ptr [RSP + 0x680]
00e07444  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e0744c  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00e07454  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e0745c  4c8b842478060000        MOV R8,qword ptr [RSP + 0x678]
00e07464  e9f5480000              JMP 0x00e0bd5e
00e07469  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e07471  488bbc2480060000        MOV RDI,qword ptr [RSP + 0x680]
00e07479  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e07481  4c8b8c2488060000        MOV R9,qword ptr [RSP + 0x688]
00e07489  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e07491  4c8b9c2420040000        MOV R11,qword ptr [RSP + 0x420]
00e07499  4c8ba42478060000        MOV R12,qword ptr [RSP + 0x678]
00e074a1  440fb6ac2407020000      MOVZX R13D,byte ptr [RSP + 0x207]
00e074aa  e984000000              JMP 0x00e07533
00e074af  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e074b7  488bbc2480060000        MOV RDI,qword ptr [RSP + 0x680]
00e074bf  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e074c7  4c8b8c2488060000        MOV R9,qword ptr [RSP + 0x688]
00e074cf  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e074d7  4c8b9c2420040000        MOV R11,qword ptr [RSP + 0x420]
00e074df  4c8ba42478060000        MOV R12,qword ptr [RSP + 0x678]
00e074e7  440fb6ac2407020000      MOVZX R13D,byte ptr [RSP + 0x207]
00e074f0  eb41                    JMP 0x00e07533
00e074f2  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e074fa  488bbc2480060000        MOV RDI,qword ptr [RSP + 0x680]
00e07502  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e0750a  4c8b8c2488060000        MOV R9,qword ptr [RSP + 0x688]
00e07512  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e0751a  4c8b9c2420040000        MOV R11,qword ptr [RSP + 0x420]
00e07522  4c8ba42478060000        MOV R12,qword ptr [RSP + 0x678]
00e0752a  440fb6ac2407020000      MOVZX R13D,byte ptr [RSP + 0x207]
00e07533  4c899424b0020000        MOV qword ptr [RSP + 0x2b0],R10
00e0753b  4c89a42478060000        MOV qword ptr [RSP + 0x678],R12
00e07543  4889b424b8020000        MOV qword ptr [RSP + 0x2b8],RSI
00e0754b  4889bc2480060000        MOV qword ptr [RSP + 0x680],RDI
00e07553  4c898c2488060000        MOV qword ptr [RSP + 0x688],R9
00e0755b  4c898424c0020000        MOV qword ptr [RSP + 0x2c0],R8
00e07563  4c899c2420040000        MOV qword ptr [RSP + 0x420],R11
00e0756b  4488ac2407020000        MOV byte ptr [RSP + 0x207],R13B
00e07573  488b9424f0120000        MOV RDX,qword ptr [RSP + 0x12f0]
00e0757b  0fb60a                  MOVZX ECX,byte ptr [RDX]
00e0757e  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07586  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0758e  e8addefeff              CALL 0x00df5440
00e07593  84c0                    TEST AL,AL
00e07595  0f848f000000            JZ 0x00e0762a
00e0759b  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e075a3  4885d2                  TEST RDX,RDX
00e075a6  7470                    JZ 0x00e07618
00e075a8  4c8b8c2420070000        MOV R9,qword ptr [RSP + 0x720]
00e075b0  4983795007              CMP qword ptr [R9 + 0x50],0x7
00e075b5  7532                    JNZ 0x00e075e9
00e075b7  4d8b5148                MOV R10,qword ptr [R9 + 0x48]
00e075bb  41813a6d657373          CMP dword ptr [R10],0x7373656d
00e075c2  7525                    JNZ 0x00e075e9
00e075c4  6641817a046167          CMP word ptr [R10 + 0x4],0x6761
00e075cb  751c                    JNZ 0x00e075e9
00e075cd  41807a0665              CMP byte ptr [R10 + 0x6],0x65
00e075d2  7515                    JNZ 0x00e075e9
00e075d4  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e075dc  0f1f4000                NOP dword ptr [RAX]
00e075e0  49f7c203000000          TEST R10,0x3
00e075e7  7559                    JNZ 0x00e07642
00e075e9  488d0550301300          LEA RAX,[0xf3a640]
00e075f0  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00e075f8  4889d9                  MOV RCX,RBX
00e075fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e07600  e8fbdf64ff              CALL 0x00455600
00e07605  4889842408080000        MOV qword ptr [RSP + 0x808],RAX
00e0760d  31c9                    XOR ECX,ECX
00e0760f  31d2                    XOR EDX,EDX
00e07611  31db                    XOR EBX,EBX
00e07613  e9af280000              JMP 0x00e09ec7
00e07618  4c8b8c2420070000        MOV R9,qword ptr [RSP + 0x720]
00e07620  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e07628  eb18                    JMP 0x00e07642
00e0762a  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e07632  4c8b8c2420070000        MOV R9,qword ptr [RSP + 0x720]
00e0763a  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e07642  4983795003              CMP qword ptr [R9 + 0x50],0x3
00e07647  751d                    JNZ 0x00e07666
00e07649  4d8b5948                MOV R11,qword ptr [R9 + 0x48]
00e0764d  6641813b656e            CMP word ptr [R11],0x6e65
00e07653  7511                    JNZ 0x00e07666
00e07655  41807b0264              CMP byte ptr [R11 + 0x2],0x64
00e0765a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e07660  0f84ab080000            JZ 0x00e07f11
00e07666  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0766e  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e07676  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0767e  488bbc2458070000        MOV RDI,qword ptr [RSP + 0x758]
00e07686  488bb42428040000        MOV RSI,qword ptr [RSP + 0x428]
00e0768e  4c8b842430040000        MOV R8,qword ptr [RSP + 0x430]
00e07696  e8c5e80100              CALL 0x00e25f60
00e0769b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e076a0  4885ff                  TEST RDI,RDI
00e076a3  0f85ed080000            JNZ 0x00e07f96
00e076a9  0fb6942407020000        MOVZX EDX,byte ptr [RSP + 0x207]
00e076b1  84d2                    TEST DL,DL
00e076b3  7430                    JZ 0x00e076e5
00e076b5  488bbc2488020000        MOV RDI,qword ptr [RSP + 0x288]
00e076bd  4c8b842460060000        MOV R8,qword ptr [RSP + 0x660]
00e076c5  4c8b8c24c0030000        MOV R9,qword ptr [RSP + 0x3c0]
00e076cd  0fb6b42406020000        MOVZX ESI,byte ptr [RSP + 0x206]
00e076d5  4c8b942418070000        MOV R10,qword ptr [RSP + 0x718]
00e076dd  0f1f00                  NOP dword ptr [RAX]
00e076e0  e9b0faffff              JMP 0x00e07195
00e076e5  48898c24a8040000        MOV qword ptr [RSP + 0x4a8],RCX
00e076ed  48899c24a0040000        MOV qword ptr [RSP + 0x4a0],RBX
00e076f5  4889842450070000        MOV qword ptr [RSP + 0x750],RAX
00e076fd  0f1f00                  NOP dword ptr [RAX]
00e07700  4883fb14                CMP RBX,0x14
00e07704  7f77                    JG 0x00e0777d
00e07706  488bb424f0120000        MOV RSI,qword ptr [RSP + 0x12f0]
00e0770e  803e00                  CMP byte ptr [RSI],0x0
00e07711  7506                    JNZ 0x00e07719
00e07713  4883fb01                CMP RBX,0x1
00e07717  7f64                    JG 0x00e0777d
00e07719  4885db                  TEST RBX,RBX
00e0771c  7432                    JZ 0x00e07750
00e0771e  0fb6b42406020000        MOVZX ESI,byte ptr [RSP + 0x206]
00e07726  4084f6                  TEST SIL,SIL
00e07729  7552                    JNZ 0x00e0777d
00e0772b  488bbc2488020000        MOV RDI,qword ptr [RSP + 0x288]
00e07733  4c8b842460060000        MOV R8,qword ptr [RSP + 0x660]
00e0773b  4c8b8c24c0030000        MOV R9,qword ptr [RSP + 0x3c0]
00e07743  4c8b942418070000        MOV R10,qword ptr [RSP + 0x718]
00e0774b  e945faffff              JMP 0x00e07195
00e07750  488bbc2488020000        MOV RDI,qword ptr [RSP + 0x288]
00e07758  4c8b842460060000        MOV R8,qword ptr [RSP + 0x660]
00e07760  4c8b8c24c0030000        MOV R9,qword ptr [RSP + 0x3c0]
00e07768  0fb6b42406020000        MOVZX ESI,byte ptr [RSP + 0x206]
00e07770  4c8b942418070000        MOV R10,qword ptr [RSP + 0x718]
00e07778  e918faffff              JMP 0x00e07195
00e0777d  488d051c012900          LEA RAX,[0x10978a0]
00e07784  e8f7ab60ff              CALL 0x00412380
00e07789  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e07791  4885c9                  TEST RCX,RCX
00e07794  0f8631130000            JBE 0x00e08acb
00e0779a  4889842430080000        MOV qword ptr [RSP + 0x830],RAX
00e077a2  488b942450070000        MOV RDX,qword ptr [RSP + 0x750]
00e077aa  4c8b02                  MOV R8,qword ptr [RDX]
00e077ad  4d8b4830                MOV R9,qword ptr [R8 + 0x30]
00e077b1  498b5838                MOV RBX,qword ptr [R8 + 0x38]
00e077b5  498b4840                MOV RCX,qword ptr [R8 + 0x40]
00e077b9  488d3de0de1000          LEA RDI,[0xf156a0]
00e077c0  4889c6                  MOV RSI,RAX
00e077c3  4c89c8                  MOV RAX,R9
00e077c6  e8353c71ff              CALL 0x0051b400
00e077cb  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e077d3  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e077d8  0f848d000000            JZ 0x00e0786b
00e077de  488b13                  MOV RDX,qword ptr [RBX]
00e077e1  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e077e5  4d85c0                  TEST R8,R8
00e077e8  7470                    JZ 0x00e0785a
00e077ea  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e077ee  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e077f2  4181f9b8cd7807          CMP R9D,0x778cdb8
00e077f9  743d                    JZ 0x00e07838
00e077fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e07800  4181f976de990d          CMP R9D,0xd99de76
00e07807  7526                    JNZ 0x00e0782f
00e07809  4c8d0dd0271200          LEA R9,[0xf29fe0]
00e07810  4d39c8                  CMP R8,R9
00e07813  754c                    JNZ 0x00e07861
00e07815  4c8b02                  MOV R8,qword ptr [RDX]
00e07818  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0781c  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e07824  31c0                    XOR EAX,EAX
00e07826  31c9                    XOR ECX,ECX
00e07828  31f6                    XOR ESI,ESI
00e0782a  e991100000              JMP 0x00e088c0
00e0782f  4c8d0daa271200          LEA R9,[0xf29fe0]
00e07836  eb29                    JMP 0x00e07861
00e07838  4c8d0d812c1300          LEA R9,[0xf3a4c0]
00e0783f  90                      NOP
00e07840  4d39c8                  CMP R8,R9
00e07843  750c                    JNZ 0x00e07851
00e07845  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e07849  488b12                  MOV RDX,qword ptr [RDX]
00e0784c  e936100000              JMP 0x00e08887
00e07851  4c8d0d88271200          LEA R9,[0xf29fe0]
00e07858  eb07                    JMP 0x00e07861
00e0785a  4c8d0d7f271200          LEA R9,[0xf29fe0]
00e07861  4531c0                  XOR R8D,R8D
00e07864  31d2                    XOR EDX,EDX
00e07866  e91c100000              JMP 0x00e08887
00e0786b  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00e07873  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e0787b  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e07883  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e0788b  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e07893  84d2                    TEST DL,DL
00e07895  0f84a3020000            JZ 0x00e07b3e
00e0789b  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e078a3  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e078ab  e83005f1ff              CALL 0x00d17de0
00e078b0  4885db                  TEST RBX,RBX
00e078b3  7508                    JNZ 0x00e078bd
00e078b5  31c0                    XOR EAX,EAX
00e078b7  31c9                    XOR ECX,ECX
00e078b9  31db                    XOR EBX,EBX
00e078bb  eb5b                    JMP 0x00e07918
00e078bd  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e078c5  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e078cd  e80e05f1ff              CALL 0x00d17de0
00e078d2  4889d9                  MOV RCX,RBX
00e078d5  4889c3                  MOV RBX,RAX
00e078d8  488d8424b8040000        LEA RAX,[RSP + 0x4b8]
00e078e0  e8db2065ff              CALL 0x004599c0
00e078e5  e8b63a72ff              CALL 0x0052b3a0
00e078ea  84c0                    TEST AL,AL
00e078ec  7508                    JNZ 0x00e078f6
00e078ee  31c0                    XOR EAX,EAX
00e078f0  31c9                    XOR ECX,ECX
00e078f2  31db                    XOR EBX,EBX
00e078f4  eb22                    JMP 0x00e07918
00e078f6  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e078fe  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07906  e8d504f1ff              CALL 0x00d17de0
00e0790b  4889d9                  MOV RCX,RBX
00e0790e  4889c3                  MOV RBX,RAX
00e07911  31c0                    XOR EAX,EAX
00e07913  e8a82065ff              CALL 0x004599c0
00e07918  48898c2460030000        MOV qword ptr [RSP + 0x360],RCX
00e07920  48899c2438030000        MOV qword ptr [RSP + 0x338],RBX
00e07928  48898424f0060000        MOV qword ptr [RSP + 0x6f0],RAX
00e07930  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07938  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07940  e87b05f1ff              CALL 0x00d17ec0
00e07945  4885db                  TEST RBX,RBX
00e07948  7508                    JNZ 0x00e07952
00e0794a  31c0                    XOR EAX,EAX
00e0794c  31c9                    XOR ECX,ECX
00e0794e  31db                    XOR EBX,EBX
00e07950  eb22                    JMP 0x00e07974
00e07952  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0795a  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07962  e85905f1ff              CALL 0x00d17ec0
00e07967  4889d9                  MOV RCX,RBX
00e0796a  4889c3                  MOV RBX,RAX
00e0796d  31c0                    XOR EAX,EAX
00e0796f  e84c2065ff              CALL 0x004599c0
00e07974  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e0797c  48899c24d0030000        MOV qword ptr [RSP + 0x3d0],RBX
00e07984  4889842428070000        MOV qword ptr [RSP + 0x728],RAX
00e0798c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07994  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0799c  0f1f4000                NOP dword ptr [RAX]
00e079a0  e87b2bf1ff              CALL 0x00d1a520
00e079a5  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e079ad  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e079b5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e079bd  0f1f00                  NOP dword ptr [RAX]
00e079c0  e85b2bf1ff              CALL 0x00d1a520
00e079c5  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e079cd  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e079d5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e079dd  0f1f00                  NOP dword ptr [RAX]
00e079e0  e8fb2bf1ff              CALL 0x00d1a5e0
00e079e5  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e079ed  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e079f5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e079fd  0f1f00                  NOP dword ptr [RAX]
00e07a00  e81b2bf1ff              CALL 0x00d1a520
00e07a05  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e07a0d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07a15  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07a1d  0f1f00                  NOP dword ptr [RAX]
00e07a20  e8bb2bf1ff              CALL 0x00d1a5e0
00e07a25  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e07a2d  488d05ace92400          LEA RAX,[0x10563e0]
00e07a34  e847a960ff              CALL 0x00412380
00e07a39  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e07a41  48894808                MOV qword ptr [RAX + 0x8],RCX
00e07a45  48c70001000000          MOV qword ptr [RAX],0x1
00e07a4c  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e07a54  48ffc1                  INC RCX
00e07a57  48894810                MOV qword ptr [RAX + 0x10],RCX
00e07a5b  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e07a63  48894818                MOV qword ptr [RAX + 0x18],RCX
00e07a67  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e07a6f  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e07a77  4829d1                  SUB RCX,RDX
00e07a7a  48894820                MOV qword ptr [RAX + 0x20],RCX
00e07a7e  833d5b1b490100          CMP dword ptr [0x022995e0],0x0
00e07a85  750a                    JNZ 0x00e07a91
00e07a87  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e07a8f  eb18                    JMP 0x00e07aa9
00e07a91  e82ac266ff              CALL 0x00473cc0
00e07a96  498903                  MOV qword ptr [R11],RAX
00e07a99  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e07aa1  488b4b50                MOV RCX,qword ptr [RBX + 0x50]
00e07aa5  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e07aa9  48894350                MOV qword ptr [RBX + 0x50],RAX
00e07aad  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e07ab5  48894b60                MOV qword ptr [RBX + 0x60],RCX
00e07ab9  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e07ac1  48894b68                MOV qword ptr [RBX + 0x68],RCX
00e07ac5  833d141b490100          CMP dword ptr [0x022995e0],0x0
00e07acc  750a                    JNZ 0x00e07ad8
00e07ace  488b8c24f0060000        MOV RCX,qword ptr [RSP + 0x6f0]
00e07ad6  eb18                    JMP 0x00e07af0
00e07ad8  e8e3c166ff              CALL 0x00473cc0
00e07add  488b8c24f0060000        MOV RCX,qword ptr [RSP + 0x6f0]
00e07ae5  49890b                  MOV qword ptr [R11],RCX
00e07ae8  488b5358                MOV RDX,qword ptr [RBX + 0x58]
00e07aec  49895308                MOV qword ptr [R11 + 0x8],RDX
00e07af0  48894b58                MOV qword ptr [RBX + 0x58],RCX
00e07af4  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00e07afc  48894b78                MOV qword ptr [RBX + 0x78],RCX
00e07b00  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00e07b08  48898b80000000          MOV qword ptr [RBX + 0x80],RCX
00e07b0f  833dca1a490100          CMP dword ptr [0x022995e0],0x0
00e07b16  750a                    JNZ 0x00e07b22
00e07b18  488b8c2428070000        MOV RCX,qword ptr [RSP + 0x728]
00e07b20  eb18                    JMP 0x00e07b3a
00e07b22  e899c166ff              CALL 0x00473cc0
00e07b27  488b8c2428070000        MOV RCX,qword ptr [RSP + 0x728]
00e07b2f  49890b                  MOV qword ptr [R11],RCX
00e07b32  488b5370                MOV RDX,qword ptr [RBX + 0x70]
00e07b36  49895308                MOV qword ptr [R11 + 0x8],RDX
00e07b3a  48894b70                MOV qword ptr [RBX + 0x70],RCX
00e07b3e  488d055bfd2800          LEA RAX,[0x10978a0]
00e07b45  e8767f60ff              CALL 0x0040fac0
00e07b4a  4889c3                  MOV RBX,RAX
00e07b4d  488d054cfd2800          LEA RAX,[0x10978a0]
00e07b54  e807a171ff              CALL 0x00521c60
00e07b59  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e07b61  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e07b69  4889842438060000        MOV qword ptr [RSP + 0x638],RAX
00e07b71  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e07b79  0f1f8000000000          NOP dword ptr [RAX]
00e07b80  84d2                    TEST DL,DL
00e07b82  0f8459020000            JZ 0x00e07de1
00e07b88  e873076dff              CALL 0x004d8300
00e07b8d  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e07b95  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e07b9d  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e07ba5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07bad  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07bb5  e8660ef1ff              CALL 0x00d18a20
00e07bba  4889c7                  MOV RDI,RAX
00e07bbd  4889de                  MOV RSI,RBX
00e07bc0  4989c8                  MOV R8,RCX
00e07bc3  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e07bcb  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e07bd3  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e07bdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e07be0  e85b006dff              CALL 0x004d7c40
00e07be5  4889c1                  MOV RCX,RAX
00e07be8  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e07bf2  48f7e9                  IMUL RCX
00e07bf5  48c1fa12                SAR RDX,0x12
00e07bf9  48c1f93f                SAR RCX,0x3f
00e07bfd  4829ca                  SUB RDX,RCX
00e07c00  4889d0                  MOV RAX,RDX
00e07c03  e8988060ff              CALL 0x0040fca0
00e07c08  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e07c10  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e07c17  488d1d96273000          LEA RBX,[0x110a3b4]
00e07c1e  488d3ddb2a1300          LEA RDI,[0xf3a700]
00e07c25  4889c6                  MOV RSI,RAX
00e07c28  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e07c30  b919000000              MOV ECX,0x19
00e07c35  ffd2                    CALL RDX
00e07c37  e8c4066dff              CALL 0x004d8300
00e07c3c  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e07c44  488bb424d8020000        MOV RSI,qword ptr [RSP + 0x2d8]
00e07c4c  4c8b8424a0060000        MOV R8,qword ptr [RSP + 0x6a0]
00e07c54  e8e7ff6cff              CALL 0x004d7c40
00e07c59  4889c1                  MOV RCX,RAX
00e07c5c  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e07c66  48f7e9                  IMUL RCX
00e07c69  48c1fa12                SAR RDX,0x12
00e07c6d  48c1f93f                SAR RCX,0x3f
00e07c71  4829ca                  SUB RDX,RCX
00e07c74  4889d0                  MOV RAX,RDX
00e07c77  e8248060ff              CALL 0x0040fca0
00e07c7c  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e07c84  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e07c8b  488d1d347f2f00          LEA RBX,[0x10ffbc6]
00e07c92  488d3d672a1300          LEA RDI,[0xf3a700]
00e07c99  4889c6                  MOV RSI,RAX
00e07c9c  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e07ca4  b911000000              MOV ECX,0x11
00e07ca9  ffd2                    CALL RDX
00e07cab  e850066dff              CALL 0x004d8300
00e07cb0  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e07cb8  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e07cc0  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e07cc8  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07cd0  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07cd8  e8430df1ff              CALL 0x00d18a20
00e07cdd  4889c7                  MOV RDI,RAX
00e07ce0  4889de                  MOV RSI,RBX
00e07ce3  4989c8                  MOV R8,RCX
00e07ce6  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e07cee  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e07cf6  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e07cfe  6690                    NOP
00e07d00  e83bff6cff              CALL 0x004d7c40
00e07d05  488b8c24d8110000        MOV RCX,qword ptr [RSP + 0x11d8]
00e07d0d  488b9424e0110000        MOV RDX,qword ptr [RSP + 0x11e0]
00e07d15  488b1d94a64501          MOV RBX,qword ptr [0x022623b0]
00e07d1c  440f11bc24b0080000      MOVUPS xmmword ptr [RSP + 0x8b0],XMM15
00e07d25  440f11bc24b8080000      MOVUPS xmmword ptr [RSP + 0x8b8],XMM15
00e07d2e  440f11bc24c8080000      MOVUPS xmmword ptr [RSP + 0x8c8],XMM15
00e07d37  440f11bc24d8080000      MOVUPS xmmword ptr [RSP + 0x8d8],XMM15
00e07d40  48898424b0080000        MOV qword ptr [RSP + 0x8b0],RAX
00e07d48  48898c24b8080000        MOV qword ptr [RSP + 0x8b8],RCX
00e07d50  48899424c0080000        MOV qword ptr [RSP + 0x8c0],RDX
00e07d58  488d3569bf2f00          LEA RSI,[0x1103cc8]
00e07d5f  4889b424c8080000        MOV qword ptr [RSP + 0x8c8],RSI
00e07d67  48c78424d008000014000000  MOV qword ptr [RSP + 0x8d0],0x14
00e07d73  4c8b8c2480070000        MOV R9,qword ptr [RSP + 0x780]
00e07d7b  4c898c24d8080000        MOV qword ptr [RSP + 0x8d8],R9
00e07d83  4c8b942458040000        MOV R10,qword ptr [RSP + 0x458]
00e07d8b  4c899424e0080000        MOV qword ptr [RSP + 0x8e0],R10
00e07d93  488b8424b0080000        MOV RAX,qword ptr [RSP + 0x8b0]
00e07d9b  488b8c24b8080000        MOV RCX,qword ptr [RSP + 0x8b8]
00e07da3  488bbc24c0080000        MOV RDI,qword ptr [RSP + 0x8c0]
00e07dab  41b814000000            MOV R8D,0x14
00e07db1  4889c2                  MOV RDX,RAX
00e07db4  4889d8                  MOV RAX,RBX
00e07db7  4889d3                  MOV RBX,RDX
00e07dba  e8a11eefff              CALL 0x00cf9c60
00e07dbf  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00e07dc7  84c0                    TEST AL,AL
00e07dc9  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e07dd1  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e07dd9  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e07de1  7407                    JZ 0x00e07dea
00e07de3  31d2                    XOR EDX,EDX
00e07de5  e9360a0000              JMP 0x00e08820
00e07dea  488d052fe22500          LEA RAX,[0x1066020]
00e07df1  e88aa560ff              CALL 0x00412380
00e07df6  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e07dfe  48894838                MOV qword ptr [RAX + 0x38],RCX
00e07e02  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e07e0a  48895040                MOV qword ptr [RAX + 0x40],RDX
00e07e0e  488b9424a8040000        MOV RDX,qword ptr [RSP + 0x4a8]
00e07e16  48ffca                  DEC RDX
00e07e19  4889942430040000        MOV qword ptr [RSP + 0x430],RDX
00e07e21  48f7da                  NEG RDX
00e07e24  48c1fa3f                SAR RDX,0x3f
00e07e28  83e208                  AND EDX,0x8
00e07e2b  488bb42450070000        MOV RSI,qword ptr [RSP + 0x750]
00e07e33  4801f2                  ADD RDX,RSI
00e07e36  4889942458070000        MOV qword ptr [RSP + 0x758],RDX
00e07e3e  833d9b17490100          CMP dword ptr [0x022995e0],0x0
00e07e45  750a                    JNZ 0x00e07e51
00e07e47  488bb42438060000        MOV RSI,qword ptr [RSP + 0x638]
00e07e4f  eb10                    JMP 0x00e07e61
00e07e51  e84abe66ff              CALL 0x00473ca0
00e07e56  488bb42438060000        MOV RSI,qword ptr [RSP + 0x638]
00e07e5e  498933                  MOV qword ptr [R11],RSI
00e07e61  48897030                MOV qword ptr [RAX + 0x30],RSI
00e07e65  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e07e6d  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e07e71  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e07e79  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e07e81  4889c7                  MOV RDI,RAX
00e07e84  4c89c0                  MOV RAX,R8
00e07e87  e85490f2ff              CALL 0x00d30ee0
00e07e8c  31c0                    XOR EAX,EAX
00e07e8e  488b9c2438060000        MOV RBX,qword ptr [RSP + 0x638]
00e07e96  488b8c2438020000        MOV RCX,qword ptr [RSP + 0x238]
00e07e9e  6690                    NOP
00e07ea0  e85b1965ff              CALL 0x00459800
00e07ea5  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e07ead  4889c7                  MOV RDI,RAX
00e07eb0  4889de                  MOV RSI,RBX
00e07eb3  31c0                    XOR EAX,EAX
00e07eb5  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e07ebd  0f1f00                  NOP dword ptr [RAX]
00e07ec0  e8bb1565ff              CALL 0x00459480
00e07ec5  488b9424a0040000        MOV RDX,qword ptr [RSP + 0x4a0]
00e07ecd  48ffca                  DEC RDX
00e07ed0  488bbc2488020000        MOV RDI,qword ptr [RSP + 0x288]
00e07ed8  4c8b842460060000        MOV R8,qword ptr [RSP + 0x660]
00e07ee0  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00e07ee8  4989d9                  MOV R9,RBX
00e07eeb  31f6                    XOR ESI,ESI
00e07eed  4989c2                  MOV R10,RAX
00e07ef0  488b842458070000        MOV RAX,qword ptr [RSP + 0x758]
00e07ef8  4889d3                  MOV RBX,RDX
00e07efb  0fb6942407020000        MOVZX EDX,byte ptr [RSP + 0x207]
00e07f03  e98df2ffff              JMP 0x00e07195
00e07f08  4881c4c8110000          ADD RSP,0x11c8
00e07f0f  5d                      POP RBP
00e07f10  c3                      RET
00e07f11  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07f19  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07f21  e89af5f0ff              CALL 0x00d174c0
00e07f26  84c0                    TEST AL,AL
00e07f28  753d                    JNZ 0x00e07f67
00e07f2a  488bbc24d8110000        MOV RDI,qword ptr [RSP + 0x11d8]
00e07f32  488bb424e0110000        MOV RSI,qword ptr [RSP + 0x11e0]
00e07f3a  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e07f42  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e07f4a  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e07f52  4c8b842480060000        MOV R8,qword ptr [RSP + 0x680]
00e07f5a  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e07f62  e819d50100              CALL 0x00e25480
00e07f67  31c0                    XOR EAX,EAX
00e07f69  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e07f71  488b942460060000        MOV RDX,qword ptr [RSP + 0x660]
00e07f79  0fb69c2406020000        MOVZX EBX,byte ptr [RSP + 0x206]
00e07f81  488bb424c0030000        MOV RSI,qword ptr [RSP + 0x3c0]
00e07f89  488bbc2418070000        MOV RDI,qword ptr [RSP + 0x718]
00e07f91  e9c90b0000              JMP 0x00e08b5f
00e07f96  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07f9e  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07fa6  e815f5f0ff              CALL 0x00d174c0
00e07fab  84c0                    TEST AL,AL
00e07fad  753d                    JNZ 0x00e07fec
00e07faf  488bbc24d8110000        MOV RDI,qword ptr [RSP + 0x11d8]
00e07fb7  488bb424e0110000        MOV RSI,qword ptr [RSP + 0x11e0]
00e07fbf  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e07fc7  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e07fcf  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e07fd7  4c8b842480060000        MOV R8,qword ptr [RSP + 0x680]
00e07fdf  4c8b8c24b8020000        MOV R9,qword ptr [RSP + 0x2b8]
00e07fe7  e894d40100              CALL 0x00e25480
00e07fec  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e07ff4  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e07ffc  0f1f4000                NOP dword ptr [RAX]
00e08000  e8dbfdf0ff              CALL 0x00d17de0
00e08005  4885db                  TEST RBX,RBX
00e08008  7508                    JNZ 0x00e08012
00e0800a  31c9                    XOR ECX,ECX
00e0800c  31db                    XOR EBX,EBX
00e0800e  31c0                    XOR EAX,EAX
00e08010  eb60                    JMP 0x00e08072
00e08012  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0801a  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08022  e8b9fdf0ff              CALL 0x00d17de0
00e08027  4889d9                  MOV RCX,RBX
00e0802a  4889c3                  MOV RBX,RAX
00e0802d  488d8424d8040000        LEA RAX,[RSP + 0x4d8]
00e08035  e8861965ff              CALL 0x004599c0
00e0803a  e8613372ff              CALL 0x0052b3a0
00e0803f  90                      NOP
00e08040  84c0                    TEST AL,AL
00e08042  7508                    JNZ 0x00e0804c
00e08044  31c9                    XOR ECX,ECX
00e08046  31db                    XOR EBX,EBX
00e08048  31c0                    XOR EAX,EAX
00e0804a  eb26                    JMP 0x00e08072
00e0804c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08054  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0805c  0f1f4000                NOP dword ptr [RAX]
00e08060  e87bfdf0ff              CALL 0x00d17de0
00e08065  4889d9                  MOV RCX,RBX
00e08068  4889c3                  MOV RBX,RAX
00e0806b  31c0                    XOR EAX,EAX
00e0806d  e84e1965ff              CALL 0x004599c0
00e08072  48898c2468030000        MOV qword ptr [RSP + 0x368],RCX
00e0807a  48899c2440030000        MOV qword ptr [RSP + 0x340],RBX
00e08082  48898424f8060000        MOV qword ptr [RSP + 0x6f8],RAX
00e0808a  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08092  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0809a  e821fef0ff              CALL 0x00d17ec0
00e0809f  90                      NOP
00e080a0  4885db                  TEST RBX,RBX
00e080a3  7508                    JNZ 0x00e080ad
00e080a5  31c9                    XOR ECX,ECX
00e080a7  31db                    XOR EBX,EBX
00e080a9  31c0                    XOR EAX,EAX
00e080ab  eb25                    JMP 0x00e080d2
00e080ad  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e080b5  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e080bd  0f1f00                  NOP dword ptr [RAX]
00e080c0  e8fbfdf0ff              CALL 0x00d17ec0
00e080c5  4889d9                  MOV RCX,RBX
00e080c8  4889c3                  MOV RBX,RAX
00e080cb  31c0                    XOR EAX,EAX
00e080cd  e8ee1865ff              CALL 0x004599c0
00e080d2  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00e080da  48899c24d8030000        MOV qword ptr [RSP + 0x3d8],RBX
00e080e2  4889842430070000        MOV qword ptr [RSP + 0x730],RAX
00e080ea  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e080f2  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e080fa  e8e106f1ff              CALL 0x00d187e0
00e080ff  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e08107  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0810f  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08117  e804f6f0ff              CALL 0x00d17720
00e0811c  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e08124  48899c24a8040000        MOV qword ptr [RSP + 0x4a8],RBX
00e0812c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08134  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0813c  0f1f4000                NOP dword ptr [RAX]
00e08140  e81bf8f0ff              CALL 0x00d17960
00e08145  48898424f8070000        MOV qword ptr [RSP + 0x7f8],RAX
00e0814d  48899c24a0040000        MOV qword ptr [RSP + 0x4a0],RBX
00e08155  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0815d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08165  e8b623f1ff              CALL 0x00d1a520
00e0816a  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e08172  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0817a  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08182  e85927f1ff              CALL 0x00d1a8e0
00e08187  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e0818f  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08197  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0819f  90                      NOP
00e081a0  e87b23f1ff              CALL 0x00d1a520
00e081a5  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e081ad  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e081b5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e081bd  0f1f00                  NOP dword ptr [RAX]
00e081c0  e81b27f1ff              CALL 0x00d1a8e0
00e081c5  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e081cd  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e081d5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e081dd  0f1f00                  NOP dword ptr [RAX]
00e081e0  e8fb23f1ff              CALL 0x00d1a5e0
00e081e5  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e081ed  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e081f5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e081fd  0f1f00                  NOP dword ptr [RAX]
00e08200  e81b23f1ff              CALL 0x00d1a520
00e08205  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e0820d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08215  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0821d  0f1f00                  NOP dword ptr [RAX]
00e08220  e8bb23f1ff              CALL 0x00d1a5e0
00e08225  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e0822d  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e08235  4801d1                  ADD RCX,RDX
00e08238  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00e08240  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00e08248  4829c2                  SUB RDX,RAX
00e0824b  4889942480040000        MOV qword ptr [RSP + 0x480],RDX
00e08253  488dbc24480b0000        LEA RDI,[RSP + 0xb48]
00e0825b  488d7fe0                LEA RDI,[RDI + -0x20]
00e0825f  90                      NOP
00e08260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e08265  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0826a  e805c166ff              CALL 0x00474374
00e0826f  488b6d00                MOV RBP,qword ptr [RBP]
00e08273  488bb424b0040000        MOV RSI,qword ptr [RSP + 0x4b0]
00e0827b  4889b424600b0000        MOV qword ptr [RSP + 0xb60],RSI
00e08283  488bb42400080000        MOV RSI,qword ptr [RSP + 0x800]
00e0828b  4889b424680b0000        MOV qword ptr [RSP + 0xb68],RSI
00e08293  488bb424a8040000        MOV RSI,qword ptr [RSP + 0x4a8]
00e0829b  4889b424700b0000        MOV qword ptr [RSP + 0xb70],RSI
00e082a3  488bb424f8070000        MOV RSI,qword ptr [RSP + 0x7f8]
00e082ab  4889b424780b0000        MOV qword ptr [RSP + 0xb78],RSI
00e082b3  488bb424a0040000        MOV RSI,qword ptr [RSP + 0x4a0]
00e082bb  4889b424800b0000        MOV qword ptr [RSP + 0xb80],RSI
00e082c3  488d05563d1500          LEA RAX,[0xf5c020]
00e082ca  e8b1a060ff              CALL 0x00412380
00e082cf  488d0dea211300          LEA RCX,[0xf3a4c0]
00e082d6  48894810                MOV qword ptr [RAX + 0x10],RCX
00e082da  488d15efbcce00          LEA RDX,[0x1af3fd0]
00e082e1  48895018                MOV qword ptr [RAX + 0x18],RDX
00e082e5  48898424480b0000        MOV qword ptr [RSP + 0xb48],RAX
00e082ed  48c78424500b000001000000  MOV qword ptr [RSP + 0xb50],0x1
00e082f9  48c78424580b000001000000  MOV qword ptr [RSP + 0xb58],0x1
00e08305  488d05d4e02400          LEA RAX,[0x10563e0]
00e0830c  e86fa060ff              CALL 0x00412380
00e08311  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e08319  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0831d  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e08325  488908                  MOV qword ptr [RAX],RCX
00e08328  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e08330  48894810                MOV qword ptr [RAX + 0x10],RCX
00e08334  488b8c2478040000        MOV RCX,qword ptr [RSP + 0x478]
00e0833c  48894818                MOV qword ptr [RAX + 0x18],RCX
00e08340  488b8c2480040000        MOV RCX,qword ptr [RSP + 0x480]
00e08348  48894820                MOV qword ptr [RAX + 0x20],RCX
00e0834c  48898424980b0000        MOV qword ptr [RSP + 0xb98],RAX
00e08354  488b8c24f8060000        MOV RCX,qword ptr [RSP + 0x6f8]
00e0835c  48898c24a00b0000        MOV qword ptr [RSP + 0xba0],RCX
00e08364  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00e0836c  48898c24a80b0000        MOV qword ptr [RSP + 0xba8],RCX
00e08374  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e0837c  48898c24b00b0000        MOV qword ptr [RSP + 0xbb0],RCX
00e08384  488b8c2430070000        MOV RCX,qword ptr [RSP + 0x730]
00e0838c  48898c24b80b0000        MOV qword ptr [RSP + 0xbb8],RCX
00e08394  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e0839c  48898c24c00b0000        MOV qword ptr [RSP + 0xbc0],RCX
00e083a4  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00e083ac  48898c24c80b0000        MOV qword ptr [RSP + 0xbc8],RCX
00e083b4  31c0                    XOR EAX,EAX
00e083b6  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e083be  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e083c6  488d3db3d23100          LEA RDI,[0x1125680]
00e083cd  be2d000000              MOV ESI,0x2d
00e083d2  e8a91065ff              CALL 0x00459480
00e083d7  4889842460060000        MOV qword ptr [RSP + 0x660],RAX
00e083df  48899c2488020000        MOV qword ptr [RSP + 0x288],RBX
00e083e7  488d05b2f42800          LEA RAX,[0x10978a0]
00e083ee  488d9c24480b0000        LEA RBX,[RSP + 0xb48]
00e083f6  e8c57660ff              CALL 0x0040fac0
00e083fb  4889c3                  MOV RBX,RAX
00e083fe  488d059bf42800          LEA RAX,[0x10978a0]
00e08405  e8569871ff              CALL 0x00521c60
00e0840a  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e08412  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00e0841a  4889842440060000        MOV qword ptr [RSP + 0x640],RAX
00e08422  488d05f7db2500          LEA RAX,[0x1066020]
00e08429  e8529f60ff              CALL 0x00412380
00e0842e  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e08436  48894838                MOV qword ptr [RAX + 0x38],RCX
00e0843a  488b942460020000        MOV RDX,qword ptr [RSP + 0x260]
00e08442  48895040                MOV qword ptr [RAX + 0x40],RDX
00e08446  833d9311490100          CMP dword ptr [0x022995e0],0x0
00e0844d  750a                    JNZ 0x00e08459
00e0844f  488b942440060000        MOV RDX,qword ptr [RSP + 0x640]
00e08457  eb10                    JMP 0x00e08469
00e08459  e842b866ff              CALL 0x00473ca0
00e0845e  488b942440060000        MOV RDX,qword ptr [RSP + 0x640]
00e08466  498913                  MOV qword ptr [R11],RDX
00e08469  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0846d  488bb42430130000        MOV RSI,qword ptr [RSP + 0x1330]
00e08475  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e08479  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e08481  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e08489  4889c7                  MOV RDI,RAX
00e0848c  4c89c0                  MOV RAX,R8
00e0848f  e84c8af2ff              CALL 0x00d30ee0
00e08494  31c0                    XOR EAX,EAX
00e08496  488b9c2440060000        MOV RBX,qword ptr [RSP + 0x640]
00e0849e  488b8c2440020000        MOV RCX,qword ptr [RSP + 0x240]
00e084a6  e8551365ff              CALL 0x00459800
00e084ab  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e084b3  4889c7                  MOV RDI,RAX
00e084b6  4889de                  MOV RSI,RBX
00e084b9  31c0                    XOR EAX,EAX
00e084bb  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e084c3  e8b80f65ff              CALL 0x00459480
00e084c8  4889842418070000        MOV qword ptr [RSP + 0x718],RAX
00e084d0  48899c24c0030000        MOV qword ptr [RSP + 0x3c0],RBX
00e084d8  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e084e0  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e084e8  e8d3eff0ff              CALL 0x00d174c0
00e084ed  84c0                    TEST AL,AL
00e084ef  0f85d2010000            JNZ 0x00e086c7
00e084f5  31c0                    XOR EAX,EAX
00e084f7  bb0a000000              MOV EBX,0xa
00e084fc  0f1f4000                NOP dword ptr [RAX]
00e08500  e85b4c68ff              CALL 0x0048d160
00e08505  e8167860ff              CALL 0x0040fd20
00e0850a  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e08512  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e08519  488d1dd87a2e00          LEA RBX,[0x10efff8]
00e08520  488d3d991f1300          LEA RDI,[0xf3a4c0]
00e08527  4889c6                  MOV RSI,RAX
00e0852a  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e08532  b906000000              MOV ECX,0x6
00e08537  ffd2                    CALL RDX
00e08539  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e08541  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e08549  e8d27760ff              CALL 0x0040fd20
00e0854e  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e08556  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0855d  488d1d6d692e00          LEA RBX,[0x10eeed1]
00e08564  488d3d551f1300          LEA RDI,[0xf3a4c0]
00e0856b  4889c6                  MOV RSI,RAX
00e0856e  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e08576  b905000000              MOV ECX,0x5
00e0857b  ffd2                    CALL RDX
00e0857d  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e08585  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00e0858d  e88e7760ff              CALL 0x0040fd20
00e08592  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0859a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e085a1  488d1d9fe32e00          LEA RBX,[0x10f6947]
00e085a8  488d3d111f1300          LEA RDI,[0xf3a4c0]
00e085af  4889c6                  MOV RSI,RAX
00e085b2  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e085ba  b909000000              MOV ECX,0x9
00e085bf  90                      NOP
00e085c0  ffd2                    CALL RDX
00e085c2  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e085ca  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e085d2  e8497760ff              CALL 0x0040fd20
00e085d7  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e085df  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e085e6  488d1d61762f00          LEA RBX,[0x10ffc4e]
00e085ed  488d3dcc1e1300          LEA RDI,[0xf3a4c0]
00e085f4  4889c6                  MOV RSI,RAX
00e085f7  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e085ff  b911000000              MOV ECX,0x11
00e08604  ffd2                    CALL RDX
00e08606  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e0860e  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e08616  e8057760ff              CALL 0x0040fd20
00e0861b  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e08623  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0862a  488d1df6d42e00          LEA RBX,[0x10f5b27]
00e08631  488d3d881e1300          LEA RDI,[0xf3a4c0]
00e08638  4889c6                  MOV RSI,RAX
00e0863b  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e08643  b908000000              MOV ECX,0x8
00e08648  ffd2                    CALL RDX
00e0864a  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08652  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0865a  e80133f1ff              CALL 0x00d1b960
00e0865f  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e08667  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0866f  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e08677  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0867f  90                      NOP
00e08680  e8fb0c0100              CALL 0x00e19380
00e08685  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e0868e  e88d7660ff              CALL 0x0040fd20
00e08693  488d0d261e1300          LEA RCX,[0xf3a4c0]
00e0869a  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e086a2  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e086aa  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e086b2  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e086ba  bf01000000              MOV EDI,0x1
00e086bf  4889f9                  MOV RCX,RDI
00e086c2  e879c2ccff              CALL 0x00ad4940
00e086c7  488d05d24a1400          LEA RAX,[0xf4d1a0]
00e086ce  e8ad9c60ff              CALL 0x00412380
00e086d3  48898424e8070000        MOV qword ptr [RSP + 0x7e8],RAX
00e086db  c7005b444f4e            MOV dword ptr [RAX],0x4e4f445b
00e086e1  66c74004455d            MOV word ptr [RAX + 0x4],0x5d45
00e086e7  488d0532d92500          LEA RAX,[0x1066020]
00e086ee  e88d9c60ff              CALL 0x00412380
00e086f3  48c7403806000000        MOV qword ptr [RAX + 0x38],0x6
00e086fb  48c7404006000000        MOV qword ptr [RAX + 0x40],0x6
00e08703  833dd60e490100          CMP dword ptr [0x022995e0],0x0
00e0870a  750a                    JNZ 0x00e08716
00e0870c  488b9424e8070000        MOV RDX,qword ptr [RSP + 0x7e8]
00e08714  eb10                    JMP 0x00e08726
00e08716  e885b566ff              CALL 0x00473ca0
00e0871b  488b9424e8070000        MOV RDX,qword ptr [RSP + 0x7e8]
00e08723  498913                  MOV qword ptr [R11],RDX
00e08726  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0872a  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e08732  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e08736  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0873e  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e08746  4889c7                  MOV RDI,RAX
00e08749  4889d0                  MOV RAX,RDX
00e0874c  e88f87f2ff              CALL 0x00d30ee0
00e08751  b800e1f505              MOV EAX,0x5f5e100
00e08756  e8e58166ff              CALL 0x00470940
00e0875b  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08763  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0876b  e8f031f1ff              CALL 0x00d1b960
00e08770  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e08778  440f11bc2460080000      MOVUPS xmmword ptr [RSP + 0x860],XMM15
00e08781  440f11bc2470080000      MOVUPS xmmword ptr [RSP + 0x870],XMM15
00e0878a  488d152f1d1300          LEA RDX,[0xf3a4c0]
00e08791  4889942460080000        MOV qword ptr [RSP + 0x860],RDX
00e08799  488d3520b8ce00          LEA RSI,[0x1af3fc0]
00e087a0  4889b42468080000        MOV qword ptr [RSP + 0x868],RSI
00e087a8  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00e087b0  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e087b8  e8637560ff              CALL 0x0040fd20
00e087bd  488d15fc1c1300          LEA RDX,[0xf3a4c0]
00e087c4  4889942470080000        MOV qword ptr [RSP + 0x870],RDX
00e087cc  4889842478080000        MOV qword ptr [RSP + 0x878],RAX
00e087d4  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e087dc  488d9c2460080000        LEA RBX,[RSP + 0x860]
00e087e4  b902000000              MOV ECX,0x2
00e087e9  4889cf                  MOV RDI,RCX
00e087ec  e84fc1ccff              CALL 0x00ad4940
00e087f1  4881c4c8110000          ADD RSP,0x11c8
00e087f8  5d                      POP RBP
00e087f9  c3                      RET
00e087fa  488b942498030000        MOV RDX,qword ptr [RSP + 0x398]
00e08802  48ffc2                  INC RDX
00e08805  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e0880d  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e08815  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e0881d  0f1f00                  NOP dword ptr [RAX]
00e08820  4881fa2c010000          CMP RDX,0x12c
00e08827  0f8dbdf5ffff            JGE 0x00e07dea
00e0882d  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e08835  b880969800              MOV EAX,0x989680
00e0883a  e8018166ff              CALL 0x00470940
00e0883f  488b8c2430130000        MOV RCX,qword ptr [RSP + 0x1330]
00e08847  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e0884b  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e08853  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0885b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e08860  e89b88f2ff              CALL 0x00d31100
00e08865  4885c0                  TEST RAX,RAX
00e08868  7490                    JZ 0x00e087fa
00e0886a  488b842438060000        MOV RAX,qword ptr [RSP + 0x638]
00e08872  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00e0887a  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00e08882  e963f5ffff              JMP 0x00e07dea
00e08887  31c0                    XOR EAX,EAX
00e08889  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e08891  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e08899  4889d7                  MOV RDI,RDX
00e0889c  4c89c6                  MOV RSI,R8
00e0889f  90                      NOP
00e088a0  e8db0b65ff              CALL 0x00459480
00e088a5  4889c1                  MOV RCX,RAX
00e088a8  4889d8                  MOV RAX,RBX
00e088ab  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e088b3  e9c3efffff              JMP 0x00e0787b
00e088b8  4983c010                ADD R8,0x10
00e088bc  48ffc0                  INC RAX
00e088bf  90                      NOP
00e088c0  4839d0                  CMP RAX,RDX
00e088c3  0f8d28010000            JGE 0x00e089f1
00e088c9  4d8b10                  MOV R10,qword ptr [R8]
00e088cc  4d85d2                  TEST R10,R10
00e088cf  0f8410010000            JZ 0x00e089e5
00e088d5  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e088dd  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e088e5  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e088e9  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e088ed  4181fbb8cd7807          CMP R11D,0x778cdb8
00e088f4  756f                    JNZ 0x00e08965
00e088f6  4c8d1dc31b1300          LEA R11,[0xf3a4c0]
00e088fd  0f1f00                  NOP dword ptr [RAX]
00e08900  4d39da                  CMP R10,R11
00e08903  754f                    JNZ 0x00e08954
00e08905  498b3c24                MOV RDI,qword ptr [R12]
00e08909  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e0890e  31c0                    XOR EAX,EAX
00e08910  4889f3                  MOV RBX,RSI
00e08913  4889d6                  MOV RSI,RDX
00e08916  e8650b65ff              CALL 0x00459480
00e0891b  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e08923  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0892b  4c8d0dae161200          LEA R9,[0xf29fe0]
00e08932  4c8d1dc73e1800          LEA R11,[0xf8c800]
00e08939  4889d9                  MOV RCX,RBX
00e0893c  4889c6                  MOV RSI,RAX
00e0893f  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e08947  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e0894f  e964ffffff              JMP 0x00e088b8
00e08954  4c8d1da53e1800          LEA R11,[0xf8c800]
00e0895b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e08960  e953ffffff              JMP 0x00e088b8
00e08965  4181fba495a138          CMP R11D,0x38a195a4
00e0896c  756a                    JNZ 0x00e089d8
00e0896e  4c8d1d8b3e1800          LEA R11,[0xf8c800]
00e08975  4d39da                  CMP R10,R11
00e08978  0f853affffff            JNZ 0x00e088b8
00e0897e  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e08986  4889b424b0060000        MOV qword ptr [RSP + 0x6b0],RSI
00e0898e  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e08996  488d7fe0                LEA RDI,[RDI + -0x20]
00e0899a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e089a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e089a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e089aa  e8dcb966ff              CALL 0x0047438b
00e089af  488b6d00                MOV RBP,qword ptr [RBP]
00e089b3  4c89d8                  MOV RAX,R11
00e089b6  4c89e3                  MOV RBX,R12
00e089b9  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e089c1  e8fab760ff              CALL 0x004141c0
00e089c6  488b8424f8020000        MOV RAX,qword ptr [RSP + 0x2f8]
00e089ce  488b8c24b0060000        MOV RCX,qword ptr [RSP + 0x6b0]
00e089d6  eb51                    JMP 0x00e08a29
00e089d8  4c8d1d213e1800          LEA R11,[0xf8c800]
00e089df  90                      NOP
00e089e0  e9d3feffff              JMP 0x00e088b8
00e089e5  4c8d1d143e1800          LEA R11,[0xf8c800]
00e089ec  e9c7feffff              JMP 0x00e088b8
00e089f1  4989c8                  MOV R8,RCX
00e089f4  4889f2                  MOV RDX,RSI
00e089f7  e98bfeffff              JMP 0x00e08887
00e089fc  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e08a04  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e08a0c  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e08a14  e847ba60ff              CALL 0x00414460
00e08a19  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e08a21  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e08a29  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e08a32  745e                    JZ 0x00e08a92
00e08a34  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e08a3c  4c8b02                  MOV R8,qword ptr [RDX]
00e08a3f  90                      NOP
00e08a40  4d85c0                  TEST R8,R8
00e08a43  7442                    JZ 0x00e08a87
00e08a45  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e08a4d  7526                    JNZ 0x00e08a75
00e08a4f  4c8d0d6a1a1300          LEA R9,[0xf3a4c0]
00e08a56  4d39c8                  CMP R8,R9
00e08a59  7521                    JNZ 0x00e08a7c
00e08a5b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e08a5f  488b3a                  MOV RDI,qword ptr [RDX]
00e08a62  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e08a66  4889cb                  MOV RBX,RCX
00e08a69  4889c1                  MOV RCX,RAX
00e08a6c  31c0                    XOR EAX,EAX
00e08a6e  e80d0a65ff              CALL 0x00459480
00e08a73  eb87                    JMP 0x00e089fc
00e08a75  4c8d0d441a1300          LEA R9,[0xf3a4c0]
00e08a7c  4889c3                  MOV RBX,RAX
00e08a7f  4889c8                  MOV RAX,RCX
00e08a82  e975ffffff              JMP 0x00e089fc
00e08a87  4889c3                  MOV RBX,RAX
00e08a8a  4889c8                  MOV RAX,RCX
00e08a8d  e96affffff              JMP 0x00e089fc
00e08a92  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e08a9a  488b9c2430080000        MOV RBX,qword ptr [RSP + 0x830]
00e08aa2  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e08aaa  4c8d0d2f151200          LEA R9,[0xf29fe0]
00e08ab1  4c8d1d483d1800          LEA R11,[0xf8c800]
00e08ab8  4889ce                  MOV RSI,RCX
00e08abb  4889c1                  MOV RCX,RAX
00e08abe  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e08ac6  e9edfdffff              JMP 0x00e088b8
00e08acb  31c0                    XOR EAX,EAX
00e08acd  4889c1                  MOV RCX,RAX
00e08ad0  e88bb566ff              CALL 0x00474060
00e08ad5  48895030                MOV qword ptr [RAX + 0x30],RDX
00e08ad9  488bb42430130000        MOV RSI,qword ptr [RSP + 0x1330]
00e08ae1  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e08ae5  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e08aed  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e08af5  4889c7                  MOV RDI,RAX
00e08af8  4c89c0                  MOV RAX,R8
00e08afb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e08b00  e8db83f2ff              CALL 0x00d30ee0
00e08b05  31c0                    XOR EAX,EAX
00e08b07  488b9c2450060000        MOV RBX,qword ptr [RSP + 0x650]
00e08b0f  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e08b17  e8e40c65ff              CALL 0x00459800
00e08b1c  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e08b24  4889c7                  MOV RDI,RAX
00e08b27  4889de                  MOV RSI,RBX
00e08b2a  31c0                    XOR EAX,EAX
00e08b2c  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e08b34  e8470965ff              CALL 0x00459480
00e08b39  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e08b41  48ffc2                  INC RDX
00e08b44  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e08b4c  4889de                  MOV RSI,RBX
00e08b4f  4889c7                  MOV RDI,RAX
00e08b52  4889d0                  MOV RAX,RDX
00e08b55  488b942460060000        MOV RDX,qword ptr [RSP + 0x660]
00e08b5d  31db                    XOR EBX,EBX
00e08b5f  4889bc2418070000        MOV qword ptr [RSP + 0x718],RDI
00e08b67  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e08b6f  4889b424c0030000        MOV qword ptr [RSP + 0x3c0],RSI
00e08b77  889c2406020000          MOV byte ptr [RSP + 0x206],BL
00e08b7e  4889942460060000        MOV qword ptr [RSP + 0x660],RDX
00e08b86  4c8b842428040000        MOV R8,qword ptr [RSP + 0x428]
00e08b8e  4c39c0                  CMP RAX,R8
00e08b91  0f8d31070000            JGE 0x00e092c8
00e08b97  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e08b9f  488b8c2458070000        MOV RCX,qword ptr [RSP + 0x758]
00e08ba7  488b14c1                MOV RDX,qword ptr [RCX + RAX*0x8]
00e08bab  4889942460070000        MOV qword ptr [RSP + 0x760],RDX
00e08bb3  488d05e6ec2800          LEA RAX,[0x10978a0]
00e08bba  e8c19760ff              CALL 0x00412380
00e08bbf  4889842438080000        MOV qword ptr [RSP + 0x838],RAX
00e08bc7  488b8c2460070000        MOV RCX,qword ptr [RSP + 0x760]
00e08bcf  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00e08bd3  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00e08bd7  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00e08bdb  488d3dbeca1000          LEA RDI,[0xf156a0]
00e08be2  4889c6                  MOV RSI,RAX
00e08be5  4889d0                  MOV RAX,RDX
00e08be8  e8132871ff              CALL 0x0051b400
00e08bed  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e08bf5  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e08bfa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e08c00  0f848e000000            JZ 0x00e08c94
00e08c06  488b13                  MOV RDX,qword ptr [RBX]
00e08c09  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e08c0d  4d85c0                  TEST R8,R8
00e08c10  7471                    JZ 0x00e08c83
00e08c12  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e08c16  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e08c1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e08c20  4181f9b8cd7807          CMP R9D,0x778cdb8
00e08c27  7439                    JZ 0x00e08c62
00e08c29  4181f976de990d          CMP R9D,0xd99de76
00e08c30  7526                    JNZ 0x00e08c58
00e08c32  4c8d0da7131200          LEA R9,[0xf29fe0]
00e08c39  4d39c8                  CMP R8,R9
00e08c3c  754c                    JNZ 0x00e08c8a
00e08c3e  4c8b02                  MOV R8,qword ptr [RDX]
00e08c41  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e08c45  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e08c4d  31c0                    XOR EAX,EAX
00e08c4f  31c9                    XOR ECX,ECX
00e08c51  31f6                    XOR ESI,ESI
00e08c53  e94e100000              JMP 0x00e09ca6
00e08c58  4c8d0d81131200          LEA R9,[0xf29fe0]
00e08c5f  90                      NOP
00e08c60  eb28                    JMP 0x00e08c8a
00e08c62  4c8d0d57181300          LEA R9,[0xf3a4c0]
00e08c69  4d39c8                  CMP R8,R9
00e08c6c  750c                    JNZ 0x00e08c7a
00e08c6e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e08c72  488b12                  MOV RDX,qword ptr [RDX]
00e08c75  e9f50f0000              JMP 0x00e09c6f
00e08c7a  4c8d0d5f131200          LEA R9,[0xf29fe0]
00e08c81  eb07                    JMP 0x00e08c8a
00e08c83  4c8d0d56131200          LEA R9,[0xf29fe0]
00e08c8a  4531c0                  XOR R8D,R8D
00e08c8d  31d2                    XOR EDX,EDX
00e08c8f  e9db0f0000              JMP 0x00e09c6f
00e08c94  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00e08c9c  488b8c2460060000        MOV RCX,qword ptr [RSP + 0x660]
00e08ca4  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e08cac  48898c2460060000        MOV qword ptr [RSP + 0x660],RCX
00e08cb4  488b942428040000        MOV RDX,qword ptr [RSP + 0x428]
00e08cbc  488d72ff                LEA RSI,[RDX + -0x1]
00e08cc0  488bbc2488030000        MOV RDI,qword ptr [RSP + 0x388]
00e08cc8  4839f7                  CMP RDI,RSI
00e08ccb  7411                    JZ 0x00e08cde
00e08ccd  0fb6b42406020000        MOVZX ESI,byte ptr [RSP + 0x206]
00e08cd5  4084f6                  TEST SIL,SIL
00e08cd8  0f84ef020000            JZ 0x00e08fcd
00e08cde  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08ce6  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08cee  e8edf0f0ff              CALL 0x00d17de0
00e08cf3  4885db                  TEST RBX,RBX
00e08cf6  750a                    JNZ 0x00e08d02
00e08cf8  31c0                    XOR EAX,EAX
00e08cfa  31c9                    XOR ECX,ECX
00e08cfc  31db                    XOR EBX,EBX
00e08cfe  6690                    NOP
00e08d00  eb5b                    JMP 0x00e08d5d
00e08d02  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08d0a  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08d12  e8c9f0f0ff              CALL 0x00d17de0
00e08d17  4889d9                  MOV RCX,RBX
00e08d1a  4889c3                  MOV RBX,RAX
00e08d1d  488d8424f8040000        LEA RAX,[RSP + 0x4f8]
00e08d25  e8960c65ff              CALL 0x004599c0
00e08d2a  e8712672ff              CALL 0x0052b3a0
00e08d2f  84c0                    TEST AL,AL
00e08d31  7508                    JNZ 0x00e08d3b
00e08d33  31c0                    XOR EAX,EAX
00e08d35  31c9                    XOR ECX,ECX
00e08d37  31db                    XOR EBX,EBX
00e08d39  eb22                    JMP 0x00e08d5d
00e08d3b  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08d43  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08d4b  e890f0f0ff              CALL 0x00d17de0
00e08d50  4889d9                  MOV RCX,RBX
00e08d53  4889c3                  MOV RBX,RAX
00e08d56  31c0                    XOR EAX,EAX
00e08d58  e8630c65ff              CALL 0x004599c0
00e08d5d  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e08d65  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00e08d6d  4889842400070000        MOV qword ptr [RSP + 0x700],RAX
00e08d75  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08d7d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08d85  e836f1f0ff              CALL 0x00d17ec0
00e08d8a  4885db                  TEST RBX,RBX
00e08d8d  7508                    JNZ 0x00e08d97
00e08d8f  31c0                    XOR EAX,EAX
00e08d91  31c9                    XOR ECX,ECX
00e08d93  31db                    XOR EBX,EBX
00e08d95  eb22                    JMP 0x00e08db9
00e08d97  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08d9f  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08da7  e814f1f0ff              CALL 0x00d17ec0
00e08dac  4889d9                  MOV RCX,RBX
00e08daf  4889c3                  MOV RBX,RAX
00e08db2  31c0                    XOR EAX,EAX
00e08db4  e8070c65ff              CALL 0x004599c0
00e08db9  48898c2408040000        MOV qword ptr [RSP + 0x408],RCX
00e08dc1  48899c24e0030000        MOV qword ptr [RSP + 0x3e0],RBX
00e08dc9  4889842438070000        MOV qword ptr [RSP + 0x738],RAX
00e08dd1  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08dd9  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08de1  e83a17f1ff              CALL 0x00d1a520
00e08de6  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e08dee  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08df6  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08dfe  6690                    NOP
00e08e00  e8db1af1ff              CALL 0x00d1a8e0
00e08e05  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e08e0d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08e15  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08e1d  0f1f00                  NOP dword ptr [RAX]
00e08e20  e8fb16f1ff              CALL 0x00d1a520
00e08e25  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e08e2d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08e35  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08e3d  0f1f00                  NOP dword ptr [RAX]
00e08e40  e89b1af1ff              CALL 0x00d1a8e0
00e08e45  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e08e4d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08e55  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08e5d  0f1f00                  NOP dword ptr [RAX]
00e08e60  e87b17f1ff              CALL 0x00d1a5e0
00e08e65  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e08e6d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08e75  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08e7d  0f1f00                  NOP dword ptr [RAX]
00e08e80  e89b16f1ff              CALL 0x00d1a520
00e08e85  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e08e8d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e08e95  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e08e9d  0f1f00                  NOP dword ptr [RAX]
00e08ea0  e83b17f1ff              CALL 0x00d1a5e0
00e08ea5  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e08ead  488d052cd52400          LEA RAX,[0x10563e0]
00e08eb4  e8c79460ff              CALL 0x00412380
00e08eb9  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e08ec1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e08ec5  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e08ecd  488908                  MOV qword ptr [RAX],RCX
00e08ed0  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e08ed8  488b942498040000        MOV RDX,qword ptr [RSP + 0x498]
00e08ee0  4801d1                  ADD RCX,RDX
00e08ee3  48894810                MOV qword ptr [RAX + 0x10],RCX
00e08ee7  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e08eef  48894818                MOV qword ptr [RAX + 0x18],RCX
00e08ef3  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e08efb  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e08f03  4829d1                  SUB RCX,RDX
00e08f06  48894820                MOV qword ptr [RAX + 0x20],RCX
00e08f0a  833dcf06490100          CMP dword ptr [0x022995e0],0x0
00e08f11  750d                    JNZ 0x00e08f20
00e08f13  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e08f1b  eb1b                    JMP 0x00e08f38
00e08f20  e89bad66ff              CALL 0x00473cc0
00e08f25  498903                  MOV qword ptr [R11],RAX
00e08f28  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e08f30  488b4b50                MOV RCX,qword ptr [RBX + 0x50]
00e08f34  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e08f38  48894350                MOV qword ptr [RBX + 0x50],RAX
00e08f3c  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00e08f44  48894b60                MOV qword ptr [RBX + 0x60],RCX
00e08f48  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e08f50  48894b68                MOV qword ptr [RBX + 0x68],RCX
00e08f54  833d8506490100          CMP dword ptr [0x022995e0],0x0
00e08f5b  750a                    JNZ 0x00e08f67
00e08f5d  488b8c2400070000        MOV RCX,qword ptr [RSP + 0x700]
00e08f65  eb18                    JMP 0x00e08f7f
00e08f67  e854ad66ff              CALL 0x00473cc0
00e08f6c  488b8c2400070000        MOV RCX,qword ptr [RSP + 0x700]
00e08f74  49890b                  MOV qword ptr [R11],RCX
00e08f77  488b5358                MOV RDX,qword ptr [RBX + 0x58]
00e08f7b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e08f7f  48894b58                MOV qword ptr [RBX + 0x58],RCX
00e08f83  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e08f8b  48894b78                MOV qword ptr [RBX + 0x78],RCX
00e08f8f  488b8c2408040000        MOV RCX,qword ptr [RSP + 0x408]
00e08f97  48898b80000000          MOV qword ptr [RBX + 0x80],RCX
00e08f9e  833d3b06490100          CMP dword ptr [0x022995e0],0x0
00e08fa5  750a                    JNZ 0x00e08fb1
00e08fa7  488b8c2438070000        MOV RCX,qword ptr [RSP + 0x738]
00e08faf  eb18                    JMP 0x00e08fc9
00e08fb1  e80aad66ff              CALL 0x00473cc0
00e08fb6  488b8c2438070000        MOV RCX,qword ptr [RSP + 0x738]
00e08fbe  49890b                  MOV qword ptr [R11],RCX
00e08fc1  488b5370                MOV RDX,qword ptr [RBX + 0x70]
00e08fc5  49895308                MOV qword ptr [R11 + 0x8],RDX
00e08fc9  48894b70                MOV qword ptr [RBX + 0x70],RCX
00e08fcd  488d05cce82800          LEA RAX,[0x10978a0]
00e08fd4  e8e76a60ff              CALL 0x0040fac0
00e08fd9  4889c3                  MOV RBX,RAX
00e08fdc  488d05bde82800          LEA RAX,[0x10978a0]
00e08fe3  e8788c71ff              CALL 0x00521c60
00e08fe8  48899c2450020000        MOV qword ptr [RSP + 0x250],RBX
00e08ff0  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00e08ff8  4889842450060000        MOV qword ptr [RSP + 0x650],RAX
00e09000  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e09008  84d2                    TEST DL,DL
00e0900a  0f845b020000            JZ 0x00e0926b
00e09010  e8ebf26cff              CALL 0x004d8300
00e09015  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e0901d  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e09025  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e0902d  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e09035  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0903d  0f1f00                  NOP dword ptr [RAX]
00e09040  e8dbf9f0ff              CALL 0x00d18a20
00e09045  4889c7                  MOV RDI,RAX
00e09048  4889de                  MOV RSI,RBX
00e0904b  4989c8                  MOV R8,RCX
00e0904e  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e09056  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e0905e  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e09066  e8d5eb6cff              CALL 0x004d7c40
00e0906b  4889c1                  MOV RCX,RAX
00e0906e  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e09078  48f7e9                  IMUL RCX
00e0907b  48c1fa12                SAR RDX,0x12
00e0907f  48c1f93f                SAR RCX,0x3f
00e09083  4829ca                  SUB RDX,RCX
00e09086  4889d0                  MOV RAX,RDX
00e09089  e8126c60ff              CALL 0x0040fca0
00e0908e  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e09096  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0909d  488d1d10133000          LEA RBX,[0x110a3b4]
00e090a4  488d3d55161300          LEA RDI,[0xf3a700]
00e090ab  4889c6                  MOV RSI,RAX
00e090ae  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e090b6  b919000000              MOV ECX,0x19
00e090bb  ffd2                    CALL RDX
00e090bd  0f1f00                  NOP dword ptr [RAX]
00e090c0  e83bf26cff              CALL 0x004d8300
00e090c5  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e090cd  488bb424d8020000        MOV RSI,qword ptr [RSP + 0x2d8]
00e090d5  4c8b8424a0060000        MOV R8,qword ptr [RSP + 0x6a0]
00e090dd  0f1f00                  NOP dword ptr [RAX]
00e090e0  e85beb6cff              CALL 0x004d7c40
00e090e5  4889c1                  MOV RCX,RAX
00e090e8  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e090f2  48f7e9                  IMUL RCX
00e090f5  48c1fa12                SAR RDX,0x12
00e090f9  48c1f93f                SAR RCX,0x3f
00e090fd  4829ca                  SUB RDX,RCX
00e09100  4889d0                  MOV RAX,RDX
00e09103  e8986b60ff              CALL 0x0040fca0
00e09108  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e09110  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e09117  488d1da86a2f00          LEA RBX,[0x10ffbc6]
00e0911e  488d3ddb151300          LEA RDI,[0xf3a700]
00e09125  4889c6                  MOV RSI,RAX
00e09128  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e09130  b911000000              MOV ECX,0x11
00e09135  ffd2                    CALL RDX
00e09137  e8c4f16cff              CALL 0x004d8300
00e0913c  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e09144  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e0914c  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e09154  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0915c  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09164  e8b7f8f0ff              CALL 0x00d18a20
00e09169  4889c7                  MOV RDI,RAX
00e0916c  4889de                  MOV RSI,RBX
00e0916f  4989c8                  MOV R8,RCX
00e09172  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e0917a  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e09182  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e0918a  e8b1ea6cff              CALL 0x004d7c40
00e0918f  488b8c24d8110000        MOV RCX,qword ptr [RSP + 0x11d8]
00e09197  488b9424e0110000        MOV RDX,qword ptr [RSP + 0x11e0]
00e0919f  488b1d0a924501          MOV RBX,qword ptr [0x022623b0]
00e091a6  440f11bc2420090000      MOVUPS xmmword ptr [RSP + 0x920],XMM15
00e091af  440f11bc2428090000      MOVUPS xmmword ptr [RSP + 0x928],XMM15
00e091b8  440f11bc2438090000      MOVUPS xmmword ptr [RSP + 0x938],XMM15
00e091c1  440f11bc2448090000      MOVUPS xmmword ptr [RSP + 0x948],XMM15
00e091ca  4889842420090000        MOV qword ptr [RSP + 0x920],RAX
00e091d2  48898c2428090000        MOV qword ptr [RSP + 0x928],RCX
00e091da  4889942430090000        MOV qword ptr [RSP + 0x930],RDX
00e091e2  488d35dfaa2f00          LEA RSI,[0x1103cc8]
00e091e9  4889b42438090000        MOV qword ptr [RSP + 0x938],RSI
00e091f1  48c784244009000014000000  MOV qword ptr [RSP + 0x940],0x14
00e091fd  4c8b8c2480070000        MOV R9,qword ptr [RSP + 0x780]
00e09205  4c898c2448090000        MOV qword ptr [RSP + 0x948],R9
00e0920d  4c8b942458040000        MOV R10,qword ptr [RSP + 0x458]
00e09215  4c89942450090000        MOV qword ptr [RSP + 0x950],R10
00e0921d  488b842420090000        MOV RAX,qword ptr [RSP + 0x920]
00e09225  488b8c2428090000        MOV RCX,qword ptr [RSP + 0x928]
00e0922d  488bbc2430090000        MOV RDI,qword ptr [RSP + 0x930]
00e09235  41b814000000            MOV R8D,0x14
00e0923b  4889c2                  MOV RDX,RAX
00e0923e  4889d8                  MOV RAX,RBX
00e09241  4889d3                  MOV RBX,RDX
00e09244  e8170aefff              CALL 0x00cf9c60
00e09249  0fb6842406020000        MOVZX EAX,byte ptr [RSP + 0x206]
00e09251  84c0                    TEST AL,AL
00e09253  488b842450060000        MOV RAX,qword ptr [RSP + 0x650]
00e0925b  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e09263  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e0926b  7407                    JZ 0x00e09274
00e0926d  31d2                    XOR EDX,EDX
00e0926f  e999090000              JMP 0x00e09c0d
00e09274  488d05a5cd2500          LEA RAX,[0x1066020]
00e0927b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e09280  e8fb9060ff              CALL 0x00412380
00e09285  488b8c2450020000        MOV RCX,qword ptr [RSP + 0x250]
00e0928d  48894838                MOV qword ptr [RAX + 0x38],RCX
00e09291  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00e09299  48895040                MOV qword ptr [RAX + 0x40],RDX
00e0929d  833d3c03490100          CMP dword ptr [0x022995e0],0x0
00e092a4  750d                    JNZ 0x00e092b3
00e092a6  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00e092ae  e922f8ffff              JMP 0x00e08ad5
00e092b3  e8e8a966ff              CALL 0x00473ca0
00e092b8  488b942450060000        MOV RDX,qword ptr [RSP + 0x650]
00e092c0  498913                  MOV qword ptr [R11],RDX
00e092c3  e90df8ffff              JMP 0x00e08ad5
00e092c8  84db                    TEST BL,BL
00e092ca  0f8439020000            JZ 0x00e09509
00e092d0  e82bf06cff              CALL 0x004d8300
00e092d5  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e092dd  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e092e5  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e092ed  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e092f5  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e092fd  0f1f00                  NOP dword ptr [RAX]
00e09300  e81bf7f0ff              CALL 0x00d18a20
00e09305  4889c7                  MOV RDI,RAX
00e09308  4889de                  MOV RSI,RBX
00e0930b  4989c8                  MOV R8,RCX
00e0930e  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e09316  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e0931e  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e09326  e815e96cff              CALL 0x004d7c40
00e0932b  4889c1                  MOV RCX,RAX
00e0932e  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e09338  48f7e9                  IMUL RCX
00e0933b  48c1fa12                SAR RDX,0x12
00e0933f  48c1f93f                SAR RCX,0x3f
00e09343  4829ca                  SUB RDX,RCX
00e09346  4889d0                  MOV RAX,RDX
00e09349  e8526960ff              CALL 0x0040fca0
00e0934e  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e09356  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0935d  488d1d50103000          LEA RBX,[0x110a3b4]
00e09364  488d3d95131300          LEA RDI,[0xf3a700]
00e0936b  4889c6                  MOV RSI,RAX
00e0936e  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e09376  b919000000              MOV ECX,0x19
00e0937b  ffd2                    CALL RDX
00e0937d  0f1f00                  NOP dword ptr [RAX]
00e09380  e87bef6cff              CALL 0x004d8300
00e09385  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00e0938d  488bb424d8020000        MOV RSI,qword ptr [RSP + 0x2d8]
00e09395  4c8b8424a0060000        MOV R8,qword ptr [RSP + 0x6a0]
00e0939d  0f1f00                  NOP dword ptr [RAX]
00e093a0  e89be86cff              CALL 0x004d7c40
00e093a5  4889c1                  MOV RCX,RAX
00e093a8  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e093b2  48f7e9                  IMUL RCX
00e093b5  48c1fa12                SAR RDX,0x12
00e093b9  48c1f93f                SAR RCX,0x3f
00e093bd  4829ca                  SUB RDX,RCX
00e093c0  4889d0                  MOV RAX,RDX
00e093c3  e8d86860ff              CALL 0x0040fca0
00e093c8  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e093d0  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e093d7  488d1de8672f00          LEA RBX,[0x10ffbc6]
00e093de  488d3d1b131300          LEA RDI,[0xf3a700]
00e093e5  4889c6                  MOV RSI,RAX
00e093e8  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e093f0  b911000000              MOV ECX,0x11
00e093f5  ffd2                    CALL RDX
00e093f7  e804ef6cff              CALL 0x004d8300
00e093fc  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00e09404  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00e0940c  48898c24e0070000        MOV qword ptr [RSP + 0x7e0],RCX
00e09414  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0941c  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09424  e8f7f5f0ff              CALL 0x00d18a20
00e09429  4889c7                  MOV RDI,RAX
00e0942c  4889de                  MOV RSI,RBX
00e0942f  4989c8                  MOV R8,RCX
00e09432  488b842468040000        MOV RAX,qword ptr [RSP + 0x468]
00e0943a  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00e09442  488b8c24e0070000        MOV RCX,qword ptr [RSP + 0x7e0]
00e0944a  e8f1e76cff              CALL 0x004d7c40
00e0944f  488b8c24d8110000        MOV RCX,qword ptr [RSP + 0x11d8]
00e09457  488b9424e0110000        MOV RDX,qword ptr [RSP + 0x11e0]
00e0945f  488b1d4a8f4501          MOV RBX,qword ptr [0x022623b0]
00e09466  440f11bc24e8080000      MOVUPS xmmword ptr [RSP + 0x8e8],XMM15
00e0946f  440f11bc24f0080000      MOVUPS xmmword ptr [RSP + 0x8f0],XMM15
00e09478  440f11bc2400090000      MOVUPS xmmword ptr [RSP + 0x900],XMM15
00e09481  440f11bc2410090000      MOVUPS xmmword ptr [RSP + 0x910],XMM15
00e0948a  48898424e8080000        MOV qword ptr [RSP + 0x8e8],RAX
00e09492  48898c24f0080000        MOV qword ptr [RSP + 0x8f0],RCX
00e0949a  48899424f8080000        MOV qword ptr [RSP + 0x8f8],RDX
00e094a2  488d351fa82f00          LEA RSI,[0x1103cc8]
00e094a9  4889b42400090000        MOV qword ptr [RSP + 0x900],RSI
00e094b1  48c784240809000014000000  MOV qword ptr [RSP + 0x908],0x14
00e094bd  4c8b8c2480070000        MOV R9,qword ptr [RSP + 0x780]
00e094c5  4c898c2410090000        MOV qword ptr [RSP + 0x910],R9
00e094cd  4c8b942458040000        MOV R10,qword ptr [RSP + 0x458]
00e094d5  4c89942418090000        MOV qword ptr [RSP + 0x918],R10
00e094dd  488b8424e8080000        MOV RAX,qword ptr [RSP + 0x8e8]
00e094e5  488b8c24f0080000        MOV RCX,qword ptr [RSP + 0x8f0]
00e094ed  488bbc24f8080000        MOV RDI,qword ptr [RSP + 0x8f8]
00e094f5  41b814000000            MOV R8D,0x14
00e094fb  4889c2                  MOV RDX,RAX
00e094fe  4889d8                  MOV RAX,RBX
00e09501  4889d3                  MOV RBX,RDX
00e09504  e85707efff              CALL 0x00cf9c60
00e09509  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e09511  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09519  e8a2dff0ff              CALL 0x00d174c0
00e0951e  6690                    NOP
00e09520  84c0                    TEST AL,AL
00e09522  740f                    JZ 0x00e09533
00e09524  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00e0952c  84c9                    TEST CL,CL
00e0952e  e9de010000              JMP 0x00e09711
00e09533  31c0                    XOR EAX,EAX
00e09535  bb0a000000              MOV EBX,0xa
00e0953a  e8213c68ff              CALL 0x0048d160
00e0953f  90                      NOP
00e09540  e8db6760ff              CALL 0x0040fd20
00e09545  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0954d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e09554  488d1d9d6a2e00          LEA RBX,[0x10efff8]
00e0955b  488d3d5e0f1300          LEA RDI,[0xf3a4c0]
00e09562  4889c6                  MOV RSI,RAX
00e09565  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0956d  b906000000              MOV ECX,0x6
00e09572  ffd2                    CALL RDX
00e09574  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e0957c  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e09584  e8976760ff              CALL 0x0040fd20
00e09589  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e09591  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e09598  488d1d32592e00          LEA RBX,[0x10eeed1]
00e0959f  488d3d1a0f1300          LEA RDI,[0xf3a4c0]
00e095a6  4889c6                  MOV RSI,RAX
00e095a9  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e095b1  b905000000              MOV ECX,0x5
00e095b6  ffd2                    CALL RDX
00e095b8  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e095c0  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00e095c8  e8536760ff              CALL 0x0040fd20
00e095cd  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e095d5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e095dc  488d1d64d32e00          LEA RBX,[0x10f6947]
00e095e3  488d3dd60e1300          LEA RDI,[0xf3a4c0]
00e095ea  4889c6                  MOV RSI,RAX
00e095ed  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e095f5  b909000000              MOV ECX,0x9
00e095fa  ffd2                    CALL RDX
00e095fc  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e09604  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e0960c  e80f6760ff              CALL 0x0040fd20
00e09611  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e09619  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e09620  488d1d27662f00          LEA RBX,[0x10ffc4e]
00e09627  488d3d920e1300          LEA RDI,[0xf3a4c0]
00e0962e  4889c6                  MOV RSI,RAX
00e09631  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e09639  b911000000              MOV ECX,0x11
00e0963e  6690                    NOP
00e09640  ffd2                    CALL RDX
00e09642  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e0964a  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e09652  e8c96660ff              CALL 0x0040fd20
00e09657  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0965f  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e09666  488d1dbac42e00          LEA RBX,[0x10f5b27]
00e0966d  488d3d4c0e1300          LEA RDI,[0xf3a4c0]
00e09674  4889c6                  MOV RSI,RAX
00e09677  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0967f  b908000000              MOV ECX,0x8
00e09684  ffd2                    CALL RDX
00e09686  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0968e  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09696  e8c522f1ff              CALL 0x00d1b960
00e0969b  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e096a3  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e096ab  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e096b3  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e096bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e096c0  e8bbfc0000              CALL 0x00e19380
00e096c5  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e096ce  e84d6660ff              CALL 0x0040fd20
00e096d3  488d0de60d1300          LEA RCX,[0xf3a4c0]
00e096da  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e096e2  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e096ea  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e096f2  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e096fa  bf01000000              MOV EDI,0x1
00e096ff  4889f9                  MOV RCX,RDI
00e09702  e839b2ccff              CALL 0x00ad4940
00e09707  0fb68c2406020000        MOVZX ECX,byte ptr [RSP + 0x206]
00e0970f  84c9                    TEST CL,CL
00e09711  7407                    JZ 0x00e0971a
00e09713  31c0                    XOR EAX,EAX
00e09715  e986040000              JMP 0x00e09ba0
00e0971a  488b8c24a8120000        MOV RCX,qword ptr [RSP + 0x12a8]
00e09722  4885c9                  TEST RCX,RCX
00e09725  0f84ea020000            JZ 0x00e09a15
00e0972b  803900                  CMP byte ptr [RCX],0x0
00e0972e  7515                    JNZ 0x00e09745
00e09730  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e09738  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e09740  e9e0020000              JMP 0x00e09a25
00e09745  488dbc24e80b0000        LEA RDI,[RSP + 0xbe8]
00e0974d  488d7fe0                LEA RDI,[RDI + -0x20]
00e09751  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0975a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e09760  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e09765  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0976a  e805ac66ff              CALL 0x00474374
00e0976f  488b6d00                MOV RBP,qword ptr [RBP]
00e09773  488d0d46f64801          LEA RCX,[0x2298dc0]
00e0977a  48898c24e80b0000        MOV qword ptr [RSP + 0xbe8],RCX
00e09782  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0978a  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09792  e889dff0ff              CALL 0x00d17720
00e09797  48898424080c0000        MOV qword ptr [RSP + 0xc08],RAX
00e0979f  48899c24100c0000        MOV qword ptr [RSP + 0xc10],RBX
00e097a7  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e097af  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e097b7  e8a4e1f0ff              CALL 0x00d17960
00e097bc  48898424180c0000        MOV qword ptr [RSP + 0xc18],RAX
00e097c4  48899c24200c0000        MOV qword ptr [RSP + 0xc20],RBX
00e097cc  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e097d4  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e097dc  0f1f4000                NOP dword ptr [RAX]
00e097e0  e8fbeff0ff              CALL 0x00d187e0
00e097e5  48898424000c0000        MOV qword ptr [RSP + 0xc00],RAX
00e097ed  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e097f5  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e097fd  0f1f00                  NOP dword ptr [RAX]
00e09800  e81b0df1ff              CALL 0x00d1a520
00e09805  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00e0980d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09815  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0981d  0f1f00                  NOP dword ptr [RAX]
00e09820  e8bb10f1ff              CALL 0x00d1a8e0
00e09825  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e0982d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09835  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0983d  0f1f00                  NOP dword ptr [RAX]
00e09840  e8db0cf1ff              CALL 0x00d1a520
00e09845  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e0984d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09855  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0985d  0f1f00                  NOP dword ptr [RAX]
00e09860  e87b10f1ff              CALL 0x00d1a8e0
00e09865  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0986d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09875  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0987d  0f1f00                  NOP dword ptr [RAX]
00e09880  e85b0df1ff              CALL 0x00d1a5e0
00e09885  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e0988d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09895  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0989d  0f1f00                  NOP dword ptr [RAX]
00e098a0  e87b0cf1ff              CALL 0x00d1a520
00e098a5  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e098ad  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e098b5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e098bd  0f1f00                  NOP dword ptr [RAX]
00e098c0  e81b0df1ff              CALL 0x00d1a5e0
00e098c5  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e098cd  488d050ccb2400          LEA RAX,[0x10563e0]
00e098d4  e8a78a60ff              CALL 0x00412380
00e098d9  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e098e1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e098e5  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e098ed  488908                  MOV qword ptr [RAX],RCX
00e098f0  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e098f8  488b942498040000        MOV RDX,qword ptr [RSP + 0x498]
00e09900  4801d1                  ADD RCX,RDX
00e09903  48894810                MOV qword ptr [RAX + 0x10],RCX
00e09907  488b8c2490040000        MOV RCX,qword ptr [RSP + 0x490]
00e0990f  48894818                MOV qword ptr [RAX + 0x18],RCX
00e09913  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e0991b  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00e09923  4829d1                  SUB RCX,RDX
00e09926  48894820                MOV qword ptr [RAX + 0x20],RCX
00e0992a  48898424380c0000        MOV qword ptr [RSP + 0xc38],RAX
00e09932  488d0567df2800          LEA RAX,[0x10978a0]
00e09939  488d9c24e80b0000        LEA RBX,[RSP + 0xbe8]
00e09941  e87a6160ff              CALL 0x0040fac0
00e09946  4889c3                  MOV RBX,RAX
00e09949  488d0550df2800          LEA RAX,[0x10978a0]
00e09950  e80b8371ff              CALL 0x00521c60
00e09955  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e0995d  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00e09965  4889842448060000        MOV qword ptr [RSP + 0x648],RAX
00e0996d  488d05acc62500          LEA RAX,[0x1066020]
00e09974  e8078a60ff              CALL 0x00412380
00e09979  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e09981  48894838                MOV qword ptr [RAX + 0x38],RCX
00e09985  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e0998d  48895040                MOV qword ptr [RAX + 0x40],RDX
00e09991  833d48fc480100          CMP dword ptr [0x022995e0],0x0
00e09998  750a                    JNZ 0x00e099a4
00e0999a  488b942448060000        MOV RDX,qword ptr [RSP + 0x648]
00e099a2  eb10                    JMP 0x00e099b4
00e099a4  e8f7a266ff              CALL 0x00473ca0
00e099a9  488b942448060000        MOV RDX,qword ptr [RSP + 0x648]
00e099b1  498913                  MOV qword ptr [R11],RDX
00e099b4  48895030                MOV qword ptr [RAX + 0x30],RDX
00e099b8  488bb42430130000        MOV RSI,qword ptr [RSP + 0x1330]
00e099c0  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e099c4  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e099cc  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e099d4  4889c7                  MOV RDI,RAX
00e099d7  4c89c0                  MOV RAX,R8
00e099da  e80175f2ff              CALL 0x00d30ee0
00e099df  31c0                    XOR EAX,EAX
00e099e1  488b9c2448060000        MOV RBX,qword ptr [RSP + 0x648]
00e099e9  488b8c2448020000        MOV RCX,qword ptr [RSP + 0x248]
00e099f1  e80afe64ff              CALL 0x00459800
00e099f6  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e099fe  4889c7                  MOV RDI,RAX
00e09a01  4889de                  MOV RSI,RBX
00e09a04  31c0                    XOR EAX,EAX
00e09a06  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e09a0e  e86dfa64ff              CALL 0x00459480
00e09a13  eb10                    JMP 0x00e09a25
00e09a15  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e09a1d  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e09a25  48899c24c0030000        MOV qword ptr [RSP + 0x3c0],RBX
00e09a2d  4889842418070000        MOV qword ptr [RSP + 0x718],RAX
00e09a35  488d0564371400          LEA RAX,[0xf4d1a0]
00e09a3c  0f1f4000                NOP dword ptr [RAX]
00e09a40  e83b8960ff              CALL 0x00412380
00e09a45  48898424d8070000        MOV qword ptr [RSP + 0x7d8],RAX
00e09a4d  c7005b444f4e            MOV dword ptr [RAX],0x4e4f445b
00e09a53  66c74004455d            MOV word ptr [RAX + 0x4],0x5d45
00e09a59  488d05c0c52500          LEA RAX,[0x1066020]
00e09a60  e81b8960ff              CALL 0x00412380
00e09a65  48c7403806000000        MOV qword ptr [RAX + 0x38],0x6
00e09a6d  48c7404006000000        MOV qword ptr [RAX + 0x40],0x6
00e09a75  833d64fb480100          CMP dword ptr [0x022995e0],0x0
00e09a7c  750a                    JNZ 0x00e09a88
00e09a7e  488b9424d8070000        MOV RDX,qword ptr [RSP + 0x7d8]
00e09a86  eb10                    JMP 0x00e09a98
00e09a88  e813a266ff              CALL 0x00473ca0
00e09a8d  488b9424d8070000        MOV RDX,qword ptr [RSP + 0x7d8]
00e09a95  498913                  MOV qword ptr [R11],RDX
00e09a98  48895030                MOV qword ptr [RAX + 0x30],RDX
00e09a9c  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e09aa4  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e09aa8  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e09ab0  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e09ab8  4889c7                  MOV RDI,RAX
00e09abb  4889d0                  MOV RAX,RDX
00e09abe  6690                    NOP
00e09ac0  e81b74f2ff              CALL 0x00d30ee0
00e09ac5  31c0                    XOR EAX,EAX
00e09ac7  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e09acf  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e09ad7  488d3d788e2e00          LEA RDI,[0x10f2956]
00e09ade  be06000000              MOV ESI,0x6
00e09ae3  e898f964ff              CALL 0x00459480
00e09ae8  b800e1f505              MOV EAX,0x5f5e100
00e09aed  e84e6e66ff              CALL 0x00470940
00e09af2  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e09afa  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e09b02  e8591ef1ff              CALL 0x00d1b960
00e09b07  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e09b0f  440f11bc2460080000      MOVUPS xmmword ptr [RSP + 0x860],XMM15
00e09b18  440f11bc2470080000      MOVUPS xmmword ptr [RSP + 0x870],XMM15
00e09b21  488d1598091300          LEA RDX,[0xf3a4c0]
00e09b28  4889942460080000        MOV qword ptr [RSP + 0x860],RDX
00e09b30  488d3589a4ce00          LEA RSI,[0x1af3fc0]
00e09b37  4889b42468080000        MOV qword ptr [RSP + 0x868],RSI
00e09b3f  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00e09b47  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e09b4f  e8cc6160ff              CALL 0x0040fd20
00e09b54  488d1565091300          LEA RDX,[0xf3a4c0]
00e09b5b  4889942470080000        MOV qword ptr [RSP + 0x870],RDX
00e09b63  4889842478080000        MOV qword ptr [RSP + 0x878],RAX
00e09b6b  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e09b73  488d9c2460080000        LEA RBX,[RSP + 0x860]
00e09b7b  b902000000              MOV ECX,0x2
00e09b80  4889cf                  MOV RDI,RCX
00e09b83  e8b8adccff              CALL 0x00ad4940
00e09b88  4881c4c8110000          ADD RSP,0x11c8
00e09b8f  5d                      POP RBP
00e09b90  c3                      RET
00e09b91  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00e09b99  48ffc0                  INC RAX
00e09b9c  0f1f4000                NOP dword ptr [RAX]
00e09ba0  483d2c010000            CMP RAX,0x12c
00e09ba6  0f8d6efbffff            JGE 0x00e0971a
00e09bac  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00e09bb4  b880969800              MOV EAX,0x989680
00e09bb9  e8826d66ff              CALL 0x00470940
00e09bbe  488b8c2430130000        MOV RCX,qword ptr [RSP + 0x1330]
00e09bc6  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e09bca  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e09bd2  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e09bda  e82175f2ff              CALL 0x00d31100
00e09bdf  90                      NOP
00e09be0  4885c0                  TEST RAX,RAX
00e09be3  74ac                    JZ 0x00e09b91
00e09be5  e930fbffff              JMP 0x00e0971a
00e09bea  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e09bf2  48ffc2                  INC RDX
00e09bf5  488b842450060000        MOV RAX,qword ptr [RSP + 0x650]
00e09bfd  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e09c05  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e09c0d  4881fa2c010000          CMP RDX,0x12c
00e09c14  0f8d5af6ffff            JGE 0x00e09274
00e09c1a  48899424a8030000        MOV qword ptr [RSP + 0x3a8],RDX
00e09c22  b880969800              MOV EAX,0x989680
00e09c27  e8146d66ff              CALL 0x00470940
00e09c2c  488b8c2430130000        MOV RCX,qword ptr [RSP + 0x1330]
00e09c34  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e09c38  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e09c40  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e09c48  e8b374f2ff              CALL 0x00d31100
00e09c4d  4885c0                  TEST RAX,RAX
00e09c50  7498                    JZ 0x00e09bea
00e09c52  488b842450060000        MOV RAX,qword ptr [RSP + 0x650]
00e09c5a  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e09c62  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00e09c6a  e905f6ffff              JMP 0x00e09274
00e09c6f  31c0                    XOR EAX,EAX
00e09c71  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e09c79  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e09c81  4889d7                  MOV RDI,RDX
00e09c84  4c89c6                  MOV RSI,R8
00e09c87  e8f4f764ff              CALL 0x00459480
00e09c8c  4889c1                  MOV RCX,RAX
00e09c8f  4889d8                  MOV RAX,RBX
00e09c92  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e09c9a  e905f0ffff              JMP 0x00e08ca4
00e09c9f  4983c010                ADD R8,0x10
00e09ca3  48ffc0                  INC RAX
00e09ca6  4839d0                  CMP RAX,RDX
00e09ca9  0f8d22010000            JGE 0x00e09dd1
00e09caf  4d8b10                  MOV R10,qword ptr [R8]
00e09cb2  4d85d2                  TEST R10,R10
00e09cb5  0f840a010000            JZ 0x00e09dc5
00e09cbb  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e09cc3  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e09ccb  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e09ccf  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e09cd3  4181fbb8cd7807          CMP R11D,0x778cdb8
00e09cda  7569                    JNZ 0x00e09d45
00e09cdc  4c8d1ddd071300          LEA R11,[0xf3a4c0]
00e09ce3  4d39da                  CMP R10,R11
00e09ce6  754f                    JNZ 0x00e09d37
00e09ce8  498b3c24                MOV RDI,qword ptr [R12]
00e09cec  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e09cf1  31c0                    XOR EAX,EAX
00e09cf3  4889f3                  MOV RBX,RSI
00e09cf6  4889d6                  MOV RSI,RDX
00e09cf9  e882f764ff              CALL 0x00459480
00e09cfe  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e09d06  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e09d0e  4c8d0dcb021200          LEA R9,[0xf29fe0]
00e09d15  4c8d1de42a1800          LEA R11,[0xf8c800]
00e09d1c  4889d9                  MOV RCX,RBX
00e09d1f  4889c6                  MOV RSI,RAX
00e09d22  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e09d2a  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e09d32  e968ffffff              JMP 0x00e09c9f
00e09d37  4c8d1dc22a1800          LEA R11,[0xf8c800]
00e09d3e  6690                    NOP
00e09d40  e95affffff              JMP 0x00e09c9f
00e09d45  4181fba495a138          CMP R11D,0x38a195a4
00e09d4c  756a                    JNZ 0x00e09db8
00e09d4e  4c8d1dab2a1800          LEA R11,[0xf8c800]
00e09d55  4d39da                  CMP R10,R11
00e09d58  0f8541ffffff            JNZ 0x00e09c9f
00e09d5e  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e09d66  4889b424b8060000        MOV qword ptr [RSP + 0x6b8],RSI
00e09d6e  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e09d76  488d7fe0                LEA RDI,[RDI + -0x20]
00e09d7a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e09d80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e09d85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e09d8a  e8fca566ff              CALL 0x0047438b
00e09d8f  488b6d00                MOV RBP,qword ptr [RBP]
00e09d93  4c89d8                  MOV RAX,R11
00e09d96  4c89e3                  MOV RBX,R12
00e09d99  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e09da1  e81aa460ff              CALL 0x004141c0
00e09da6  488b842400030000        MOV RAX,qword ptr [RSP + 0x300]
00e09dae  488b8c24b8060000        MOV RCX,qword ptr [RSP + 0x6b8]
00e09db6  eb51                    JMP 0x00e09e09
00e09db8  4c8d1d412a1800          LEA R11,[0xf8c800]
00e09dbf  90                      NOP
00e09dc0  e9dafeffff              JMP 0x00e09c9f
00e09dc5  4c8d1d342a1800          LEA R11,[0xf8c800]
00e09dcc  e9cefeffff              JMP 0x00e09c9f
00e09dd1  4989c8                  MOV R8,RCX
00e09dd4  4889f2                  MOV RDX,RSI
00e09dd7  e993feffff              JMP 0x00e09c6f
00e09ddc  48899c24a0040000        MOV qword ptr [RSP + 0x4a0],RBX
00e09de4  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e09dec  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e09df4  e867a660ff              CALL 0x00414460
00e09df9  488b8424a0040000        MOV RAX,qword ptr [RSP + 0x4a0]
00e09e01  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e09e09  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e09e12  745e                    JZ 0x00e09e72
00e09e14  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e09e1c  4c8b02                  MOV R8,qword ptr [RDX]
00e09e1f  90                      NOP
00e09e20  4d85c0                  TEST R8,R8
00e09e23  7442                    JZ 0x00e09e67
00e09e25  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e09e2d  7526                    JNZ 0x00e09e55
00e09e2f  4c8d0d8a061300          LEA R9,[0xf3a4c0]
00e09e36  4d39c8                  CMP R8,R9
00e09e39  7521                    JNZ 0x00e09e5c
00e09e3b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e09e3f  488b3a                  MOV RDI,qword ptr [RDX]
00e09e42  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e09e46  4889cb                  MOV RBX,RCX
00e09e49  4889c1                  MOV RCX,RAX
00e09e4c  31c0                    XOR EAX,EAX
00e09e4e  e82df664ff              CALL 0x00459480
00e09e53  eb87                    JMP 0x00e09ddc
00e09e55  4c8d0d64061300          LEA R9,[0xf3a4c0]
00e09e5c  4889c3                  MOV RBX,RAX
00e09e5f  4889c8                  MOV RAX,RCX
00e09e62  e975ffffff              JMP 0x00e09ddc
00e09e67  4889c3                  MOV RBX,RAX
00e09e6a  4889c8                  MOV RAX,RCX
00e09e6d  e96affffff              JMP 0x00e09ddc
00e09e72  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e09e7a  488b9c2438080000        MOV RBX,qword ptr [RSP + 0x838]
00e09e82  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e09e8a  4c8d0d4f011200          LEA R9,[0xf29fe0]
00e09e91  4c8d1d68291800          LEA R11,[0xf8c800]
00e09e98  4889ce                  MOV RSI,RCX
00e09e9b  4889c1                  MOV RCX,RAX
00e09e9e  488b8424a8040000        MOV RAX,qword ptr [RSP + 0x4a8]
00e09ea6  e9f4fdffff              JMP 0x00e09c9f
00e09eab  4c8b8424f0020000        MOV R8,qword ptr [RSP + 0x2f0]
00e09eb3  49ffc0                  INC R8
00e09eb6  4889c2                  MOV RDX,RAX
00e09eb9  4889cb                  MOV RBX,RCX
00e09ebc  488b842408080000        MOV RAX,qword ptr [RSP + 0x808]
00e09ec4  4c89c1                  MOV RCX,R8
00e09ec7  4c8b842428040000        MOV R8,qword ptr [RSP + 0x428]
00e09ecf  4c39c1                  CMP RCX,R8
00e09ed2  0f8d23010000            JGE 0x00e09ffb
00e09ed8  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00e09ee0  48899c2430060000        MOV qword ptr [RSP + 0x630],RBX
00e09ee8  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e09ef0  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e09ef8  488b1cca                MOV RBX,qword ptr [RDX + RCX*0x8]
00e09efc  48899c2418060000        MOV qword ptr [RSP + 0x618],RBX
00e09f04  488d0595d92800          LEA RAX,[0x10978a0]
00e09f0b  e8708460ff              CALL 0x00412380
00e09f10  4889842428080000        MOV qword ptr [RSP + 0x828],RAX
00e09f18  488b8c2418060000        MOV RCX,qword ptr [RSP + 0x618]
00e09f20  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00e09f24  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00e09f28  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00e09f2c  488d3d6db71000          LEA RDI,[0xf156a0]
00e09f33  4889c6                  MOV RSI,RAX
00e09f36  4889d0                  MOV RAX,RDX
00e09f39  e8c21471ff              CALL 0x0051b400
00e09f3e  488b8c2428080000        MOV RCX,qword ptr [RSP + 0x828]
00e09f46  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e09f4b  0f8495000000            JZ 0x00e09fe6
00e09f51  488b11                  MOV RDX,qword ptr [RCX]
00e09f54  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e09f58  4d85c0                  TEST R8,R8
00e09f5b  7471                    JZ 0x00e09fce
00e09f5d  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e09f61  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e09f65  4181f9b8cd7807          CMP R9D,0x778cdb8
00e09f6c  743a                    JZ 0x00e09fa8
00e09f6e  4181f976de990d          CMP R9D,0xd99de76
00e09f75  7528                    JNZ 0x00e09f9f
00e09f77  4c8d0d62001200          LEA R9,[0xf29fe0]
00e09f7e  6690                    NOP
00e09f80  4d39c8                  CMP R8,R9
00e09f83  7550                    JNZ 0x00e09fd5
00e09f85  4c8b02                  MOV R8,qword ptr [RDX]
00e09f88  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e09f8c  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e09f94  31c0                    XOR EAX,EAX
00e09f96  31db                    XOR EBX,EBX
00e09f98  31f6                    XOR ESI,ESI
00e09f9a  e9ad1b0000              JMP 0x00e0bb4c
00e09f9f  4c8d0d3a001200          LEA R9,[0xf29fe0]
00e09fa6  eb2d                    JMP 0x00e09fd5
00e09fa8  4c8d0d11051300          LEA R9,[0xf3a4c0]
00e09faf  4d39c8                  CMP R8,R9
00e09fb2  7511                    JNZ 0x00e09fc5
00e09fb4  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e09fb8  488b12                  MOV RDX,qword ptr [RDX]
00e09fbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e09fc0  e900180000              JMP 0x00e0b7c5
00e09fc5  4c8d0d14001200          LEA R9,[0xf29fe0]
00e09fcc  eb07                    JMP 0x00e09fd5
00e09fce  4c8d0d0b001200          LEA R9,[0xf29fe0]
00e09fd5  4c8d0de4041300          LEA R9,[0xf3a4c0]
00e09fdc  4531c0                  XOR R8D,R8D
00e09fdf  31d2                    XOR EDX,EDX
00e09fe1  e9df170000              JMP 0x00e0b7c5
00e09fe6  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00e09fee  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e09ff6  e9b0feffff              JMP 0x00e09eab
00e09ffb  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0a003  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0a00b  4889df                  MOV RDI,RBX
00e0a00e  4889d6                  MOV RSI,RDX
00e0a011  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0a019  e8e2b30100              CALL 0x00e25400
00e0a01e  6690                    NOP
00e0a020  4885f6                  TEST RSI,RSI
00e0a023  0f85a6060000            JNZ 0x00e0a6cf
00e0a029  84c0                    TEST AL,AL
00e0a02b  7521                    JNZ 0x00e0a04e
00e0a02d  84db                    TEST BL,BL
00e0a02f  0f84520b0000            JZ 0x00e0ab87
00e0a035  488b942408080000        MOV RDX,qword ptr [RSP + 0x808]
00e0a03d  488bb42428040000        MOV RSI,qword ptr [RSP + 0x428]
00e0a045  31c0                    XOR EAX,EAX
00e0a047  31db                    XOR EBX,EBX
00e0a049  e9610b0000              JMP 0x00e0abaf
00e0a04e  e8edd5f3ff              CALL 0x00d47640
00e0a053  4889842490060000        MOV qword ptr [RSP + 0x690],RAX
00e0a05b  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00e0a063  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a06b  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a073  e848d4f0ff              CALL 0x00d174c0
00e0a078  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0a080  84c0                    TEST AL,AL
00e0a082  0f8524020000            JNZ 0x00e0a2ac
00e0a088  31c0                    XOR EAX,EAX
00e0a08a  bb0a000000              MOV EBX,0xa
00e0a08f  e8cc3068ff              CALL 0x0048d160
00e0a094  e8875c60ff              CALL 0x0040fd20
00e0a099  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a0a1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a0a8  488d1d495f2e00          LEA RBX,[0x10efff8]
00e0a0af  488d3d0a041300          LEA RDI,[0xf3a4c0]
00e0a0b6  4889c6                  MOV RSI,RAX
00e0a0b9  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a0c1  b906000000              MOV ECX,0x6
00e0a0c6  ffd2                    CALL RDX
00e0a0c8  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e0a0d0  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e0a0d8  e8435c60ff              CALL 0x0040fd20
00e0a0dd  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a0e5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a0ec  488d1dde4d2e00          LEA RBX,[0x10eeed1]
00e0a0f3  488d3dc6031300          LEA RDI,[0xf3a4c0]
00e0a0fa  4889c6                  MOV RSI,RAX
00e0a0fd  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a105  b905000000              MOV ECX,0x5
00e0a10a  ffd2                    CALL RDX
00e0a10c  31c0                    XOR EAX,EAX
00e0a10e  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e0a116  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e0a11e  488bbc2490060000        MOV RDI,qword ptr [RSP + 0x690]
00e0a126  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00e0a12e  e84df364ff              CALL 0x00459480
00e0a133  e8e85b60ff              CALL 0x0040fd20
00e0a138  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a140  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a147  488d1df9c72e00          LEA RBX,[0x10f6947]
00e0a14e  488d3d6b031300          LEA RDI,[0xf3a4c0]
00e0a155  4889c6                  MOV RSI,RAX
00e0a158  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a160  b909000000              MOV ECX,0x9
00e0a165  ffd2                    CALL RDX
00e0a167  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e0a16f  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e0a177  e8a45b60ff              CALL 0x0040fd20
00e0a17c  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a184  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a18b  488d1dbc5a2f00          LEA RBX,[0x10ffc4e]
00e0a192  488d3d27031300          LEA RDI,[0xf3a4c0]
00e0a199  4889c6                  MOV RSI,RAX
00e0a19c  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a1a4  b911000000              MOV ECX,0x11
00e0a1a9  ffd2                    CALL RDX
00e0a1ab  488bbc24d8110000        MOV RDI,qword ptr [RSP + 0x11d8]
00e0a1b3  488bb424e0110000        MOV RSI,qword ptr [RSP + 0x11e0]
00e0a1bb  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0a1c3  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0a1cb  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0a1d3  4c8b842478060000        MOV R8,qword ptr [RSP + 0x678]
00e0a1db  4c8b8c24b0020000        MOV R9,qword ptr [RSP + 0x2b0]
00e0a1e3  e898b20100              CALL 0x00e25480
00e0a1e8  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e0a1f0  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e0a1f8  e8235b60ff              CALL 0x0040fd20
00e0a1fd  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a205  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a20c  488d1d14b92e00          LEA RBX,[0x10f5b27]
00e0a213  488d3da6021300          LEA RDI,[0xf3a4c0]
00e0a21a  4889c6                  MOV RSI,RAX
00e0a21d  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a225  b908000000              MOV ECX,0x8
00e0a22a  ffd2                    CALL RDX
00e0a22c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a234  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a23c  0f1f4000                NOP dword ptr [RAX]
00e0a240  e81b17f1ff              CALL 0x00d1b960
00e0a245  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e0a24d  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0a255  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0a25d  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0a265  e816f10000              CALL 0x00e19380
00e0a26a  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e0a273  e8a85a60ff              CALL 0x0040fd20
00e0a278  488d0d41021300          LEA RCX,[0xf3a4c0]
00e0a27f  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e0a287  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e0a28f  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0a297  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e0a29f  bf01000000              MOV EDI,0x1
00e0a2a4  4889f9                  MOV RCX,RDI
00e0a2a7  e894a6ccff              CALL 0x00ad4940
00e0a2ac  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a2b4  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a2bc  0f1f4000                NOP dword ptr [RAX]
00e0a2c0  e81bdbf0ff              CALL 0x00d17de0
00e0a2c5  4885db                  TEST RBX,RBX
00e0a2c8  7508                    JNZ 0x00e0a2d2
00e0a2ca  31c9                    XOR ECX,ECX
00e0a2cc  31db                    XOR EBX,EBX
00e0a2ce  31c0                    XOR EAX,EAX
00e0a2d0  eb60                    JMP 0x00e0a332
00e0a2d2  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a2da  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a2e2  e8f9daf0ff              CALL 0x00d17de0
00e0a2e7  4889d9                  MOV RCX,RBX
00e0a2ea  4889c3                  MOV RBX,RAX
00e0a2ed  488d842438050000        LEA RAX,[RSP + 0x538]
00e0a2f5  e8c6f664ff              CALL 0x004599c0
00e0a2fa  e8a11072ff              CALL 0x0052b3a0
00e0a2ff  90                      NOP
00e0a300  84c0                    TEST AL,AL
00e0a302  7508                    JNZ 0x00e0a30c
00e0a304  31c9                    XOR ECX,ECX
00e0a306  31db                    XOR EBX,EBX
00e0a308  31c0                    XOR EAX,EAX
00e0a30a  eb26                    JMP 0x00e0a332
00e0a30c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a314  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a31c  0f1f4000                NOP dword ptr [RAX]
00e0a320  e8bbdaf0ff              CALL 0x00d17de0
00e0a325  4889d9                  MOV RCX,RBX
00e0a328  4889c3                  MOV RBX,RAX
00e0a32b  31c0                    XOR EAX,EAX
00e0a32d  e88ef664ff              CALL 0x004599c0
00e0a332  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00e0a33a  48899c2450030000        MOV qword ptr [RSP + 0x350],RBX
00e0a342  4889842408070000        MOV qword ptr [RSP + 0x708],RAX
00e0a34a  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a352  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a35a  e861dbf0ff              CALL 0x00d17ec0
00e0a35f  90                      NOP
00e0a360  4885db                  TEST RBX,RBX
00e0a363  7508                    JNZ 0x00e0a36d
00e0a365  31c9                    XOR ECX,ECX
00e0a367  31db                    XOR EBX,EBX
00e0a369  31c0                    XOR EAX,EAX
00e0a36b  eb25                    JMP 0x00e0a392
00e0a36d  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a375  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a37d  0f1f00                  NOP dword ptr [RAX]
00e0a380  e83bdbf0ff              CALL 0x00d17ec0
00e0a385  4889d9                  MOV RCX,RBX
00e0a388  4889c3                  MOV RBX,RAX
00e0a38b  31c0                    XOR EAX,EAX
00e0a38d  e82ef664ff              CALL 0x004599c0
00e0a392  48898c2410040000        MOV qword ptr [RSP + 0x410],RCX
00e0a39a  48899c24e8030000        MOV qword ptr [RSP + 0x3e8],RBX
00e0a3a2  4889842440070000        MOV qword ptr [RSP + 0x740],RAX
00e0a3aa  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a3b2  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a3ba  e8a1d5f0ff              CALL 0x00d17960
00e0a3bf  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0a3c7  48899c24b0040000        MOV qword ptr [RSP + 0x4b0],RBX
00e0a3cf  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a3d7  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a3df  90                      NOP
00e0a3e0  e83b01f1ff              CALL 0x00d1a520
00e0a3e5  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e0a3ed  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a3f5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a3fd  0f1f00                  NOP dword ptr [RAX]
00e0a400  e8db04f1ff              CALL 0x00d1a8e0
00e0a405  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e0a40d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a415  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a41d  0f1f00                  NOP dword ptr [RAX]
00e0a420  e8fb00f1ff              CALL 0x00d1a520
00e0a425  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0a42d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a435  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a43d  0f1f00                  NOP dword ptr [RAX]
00e0a440  e89b04f1ff              CALL 0x00d1a8e0
00e0a445  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e0a44d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a455  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a45d  0f1f00                  NOP dword ptr [RAX]
00e0a460  e87b01f1ff              CALL 0x00d1a5e0
00e0a465  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e0a46d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a475  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a47d  0f1f00                  NOP dword ptr [RAX]
00e0a480  e89b00f1ff              CALL 0x00d1a520
00e0a485  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e0a48d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a495  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a49d  0f1f00                  NOP dword ptr [RAX]
00e0a4a0  e83b01f1ff              CALL 0x00d1a5e0
00e0a4a5  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e0a4ad  488dbc24880c0000        LEA RDI,[RSP + 0xc88]
00e0a4b5  488d7fe0                LEA RDI,[RDI + -0x20]
00e0a4b9  0f1f8000000000          NOP dword ptr [RAX]
00e0a4c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0a4c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0a4ca  e8a59e66ff              CALL 0x00474374
00e0a4cf  488b6d00                MOV RBP,qword ptr [RBP]
00e0a4d3  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0a4db  48898c24b80c0000        MOV qword ptr [RSP + 0xcb8],RCX
00e0a4e3  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0a4eb  48898c24c00c0000        MOV qword ptr [RSP + 0xcc0],RCX
00e0a4f3  488d05261b1500          LEA RAX,[0xf5c020]
00e0a4fa  e8817e60ff              CALL 0x00412380
00e0a4ff  48898424d0070000        MOV qword ptr [RSP + 0x7d0],RAX
00e0a507  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e0a50f  488b842490060000        MOV RAX,qword ptr [RSP + 0x690]
00e0a517  e8045860ff              CALL 0x0040fd20
00e0a51c  488d0d9dff1200          LEA RCX,[0xf3a4c0]
00e0a523  488b9424d0070000        MOV RDX,qword ptr [RSP + 0x7d0]
00e0a52b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e0a52f  488bb42498040000        MOV RSI,qword ptr [RSP + 0x498]
00e0a537  488bbc2490040000        MOV RDI,qword ptr [RSP + 0x490]
00e0a53f  4801fe                  ADD RSI,RDI
00e0a542  488bbc2480040000        MOV RDI,qword ptr [RSP + 0x480]
00e0a54a  4c8b842478040000        MOV R8,qword ptr [RSP + 0x478]
00e0a552  4c29c7                  SUB RDI,R8
00e0a555  833d84f0480100          CMP dword ptr [0x022995e0],0x0
00e0a55c  7412                    JZ 0x00e0a570
00e0a55e  6690                    NOP
00e0a560  e85b9766ff              CALL 0x00473cc0
00e0a565  498903                  MOV qword ptr [R11],RAX
00e0a568  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e0a56c  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e0a570  4889b424b0040000        MOV qword ptr [RSP + 0x4b0],RSI
00e0a578  4889bc2498040000        MOV qword ptr [RSP + 0x498],RDI
00e0a580  48894218                MOV qword ptr [RDX + 0x18],RAX
00e0a584  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00e0a58c  833d4df0480100          CMP dword ptr [0x022995e0],0x0
00e0a593  740c                    JZ 0x00e0a5a1
00e0a595  488b5a60                MOV RBX,qword ptr [RDX + 0x60]
00e0a599  e8029766ff              CALL 0x00473ca0
00e0a59e  49891b                  MOV qword ptr [R11],RBX
00e0a5a1  488d0de3172f00          LEA RCX,[0x10fbd8b]
00e0a5a8  48894a60                MOV qword ptr [RDX + 0x60],RCX
00e0a5ac  48899424880c0000        MOV qword ptr [RSP + 0xc88],RDX
00e0a5b4  48c78424900c000001000000  MOV qword ptr [RSP + 0xc90],0x1
00e0a5c0  48c78424980c000001000000  MOV qword ptr [RSP + 0xc98],0x1
00e0a5cc  488d050dbe2400          LEA RAX,[0x10563e0]
00e0a5d3  e8a87d60ff              CALL 0x00412380
00e0a5d8  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e0a5e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0a5e4  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e0a5ec  488908                  MOV qword ptr [RAX],RCX
00e0a5ef  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0a5f7  48894810                MOV qword ptr [RAX + 0x10],RCX
00e0a5fb  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e0a603  48894818                MOV qword ptr [RAX + 0x18],RCX
00e0a607  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e0a60f  48894820                MOV qword ptr [RAX + 0x20],RCX
00e0a613  48898424d80c0000        MOV qword ptr [RSP + 0xcd8],RAX
00e0a61b  488b8c2408070000        MOV RCX,qword ptr [RSP + 0x708]
00e0a623  48898c24e00c0000        MOV qword ptr [RSP + 0xce0],RCX
00e0a62b  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00e0a633  48898c24e80c0000        MOV qword ptr [RSP + 0xce8],RCX
00e0a63b  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00e0a643  48898c24f00c0000        MOV qword ptr [RSP + 0xcf0],RCX
00e0a64b  488b8c2440070000        MOV RCX,qword ptr [RSP + 0x740]
00e0a653  48898c24f80c0000        MOV qword ptr [RSP + 0xcf8],RCX
00e0a65b  488b8c24e8030000        MOV RCX,qword ptr [RSP + 0x3e8]
00e0a663  48898c24000d0000        MOV qword ptr [RSP + 0xd00],RCX
00e0a66b  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00e0a673  48898c24080d0000        MOV qword ptr [RSP + 0xd08],RCX
00e0a67b  488d051ed22800          LEA RAX,[0x10978a0]
00e0a682  488d9c24880c0000        LEA RBX,[RSP + 0xc88]
00e0a68a  e8315460ff              CALL 0x0040fac0
00e0a68f  4889c3                  MOV RBX,RAX
00e0a692  488d0507d22800          LEA RAX,[0x10978a0]
00e0a699  e8c27571ff              CALL 0x00521c60
00e0a69e  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00e0a6a6  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00e0a6ae  4889842468060000        MOV qword ptr [RSP + 0x668],RAX
00e0a6b6  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e0a6be  6690                    NOP
00e0a6c0  84d2                    TEST DL,DL
00e0a6c2  0f843f020000            JZ 0x00e0a907
00e0a6c8  31d2                    XOR EDX,EDX
00e0a6ca  e951040000              JMP 0x00e0ab20
00e0a6cf  4c898c24c8030000        MOV qword ptr [RSP + 0x3c8],R9
00e0a6d7  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a6df  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a6e7  e8d4cdf0ff              CALL 0x00d174c0
00e0a6ec  84c0                    TEST AL,AL
00e0a6ee  0f850a020000            JNZ 0x00e0a8fe
00e0a6f4  488b8424c8030000        MOV RAX,qword ptr [RSP + 0x3c8]
00e0a6fc  bb0a000000              MOV EBX,0xa
00e0a701  e85a2a68ff              CALL 0x0048d160
00e0a706  e8155660ff              CALL 0x0040fd20
00e0a70b  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a713  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a71a  488d1dd7582e00          LEA RBX,[0x10efff8]
00e0a721  488d3d98fd1200          LEA RDI,[0xf3a4c0]
00e0a728  4889c6                  MOV RSI,RAX
00e0a72b  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a733  b906000000              MOV ECX,0x6
00e0a738  ffd2                    CALL RDX
00e0a73a  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a742  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a749  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a751  488d1d91c22e00          LEA RBX,[0x10f69e9]
00e0a758  488d3de1fe1200          LEA RDI,[0xf3a640]
00e0a75f  488d35e269ce00          LEA RSI,[0x1af1148]
00e0a766  b909000000              MOV ECX,0x9
00e0a76b  ffd2                    CALL RDX
00e0a76d  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e0a775  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e0a77d  0f1f00                  NOP dword ptr [RAX]
00e0a780  e89b5560ff              CALL 0x0040fd20
00e0a785  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a78d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a794  488d1d36472e00          LEA RBX,[0x10eeed1]
00e0a79b  488d3d1efd1200          LEA RDI,[0xf3a4c0]
00e0a7a2  4889c6                  MOV RSI,RAX
00e0a7a5  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a7ad  b905000000              MOV ECX,0x5
00e0a7b2  ffd2                    CALL RDX
00e0a7b4  488b842460060000        MOV RAX,qword ptr [RSP + 0x660]
00e0a7bc  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00e0a7c4  e8575560ff              CALL 0x0040fd20
00e0a7c9  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a7d1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a7d8  488d1d68c12e00          LEA RBX,[0x10f6947]
00e0a7df  488d3ddafc1200          LEA RDI,[0xf3a4c0]
00e0a7e6  4889c6                  MOV RSI,RAX
00e0a7e9  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a7f1  b909000000              MOV ECX,0x9
00e0a7f6  ffd2                    CALL RDX
00e0a7f8  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e0a800  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e0a808  e8135560ff              CALL 0x0040fd20
00e0a80d  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a815  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a81c  488d1d2b542f00          LEA RBX,[0x10ffc4e]
00e0a823  488d3d96fc1200          LEA RDI,[0xf3a4c0]
00e0a82a  4889c6                  MOV RSI,RAX
00e0a82d  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a835  b911000000              MOV ECX,0x11
00e0a83a  ffd2                    CALL RDX
00e0a83c  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e0a844  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e0a84c  e8cf5460ff              CALL 0x0040fd20
00e0a851  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0a859  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0a860  488d1dc0b22e00          LEA RBX,[0x10f5b27]
00e0a867  488d3d52fc1200          LEA RDI,[0xf3a4c0]
00e0a86e  4889c6                  MOV RSI,RAX
00e0a871  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0a879  b908000000              MOV ECX,0x8
00e0a87e  6690                    NOP
00e0a880  ffd2                    CALL RDX
00e0a882  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0a88a  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0a892  e8c910f1ff              CALL 0x00d1b960
00e0a897  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e0a89f  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0a8a7  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0a8af  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0a8b7  e8c4ea0000              CALL 0x00e19380
00e0a8bc  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e0a8c5  e8565460ff              CALL 0x0040fd20
00e0a8ca  488d0deffb1200          LEA RCX,[0xf3a4c0]
00e0a8d1  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e0a8d9  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e0a8e1  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0a8e9  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e0a8f1  b901000000              MOV ECX,0x1
00e0a8f6  4889cf                  MOV RDI,RCX
00e0a8f9  e842a0ccff              CALL 0x00ad4940
00e0a8fe  4881c4c8110000          ADD RSP,0x11c8
00e0a905  5d                      POP RBP
00e0a906  c3                      RET
00e0a907  488d0512b72500          LEA RAX,[0x1066020]
00e0a90e  e86d7a60ff              CALL 0x00412380
00e0a913  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e0a91b  48894838                MOV qword ptr [RAX + 0x38],RCX
00e0a91f  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e0a927  48895040                MOV qword ptr [RAX + 0x40],RDX
00e0a92b  833daeec480100          CMP dword ptr [0x022995e0],0x0
00e0a932  750c                    JNZ 0x00e0a940
00e0a934  488b942468060000        MOV RDX,qword ptr [RSP + 0x668]
00e0a93c  eb12                    JMP 0x00e0a950
00e0a940  e85b9366ff              CALL 0x00473ca0
00e0a945  488b942468060000        MOV RDX,qword ptr [RSP + 0x668]
00e0a94d  498913                  MOV qword ptr [R11],RDX
00e0a950  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0a954  488bb42430130000        MOV RSI,qword ptr [RSP + 0x1330]
00e0a95c  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e0a960  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0a968  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0a970  4889c7                  MOV RDI,RAX
00e0a973  4c89c0                  MOV RAX,R8
00e0a976  e86565f2ff              CALL 0x00d30ee0
00e0a97b  488d051e281400          LEA RAX,[0xf4d1a0]
00e0a982  e8f97960ff              CALL 0x00412380
00e0a987  48898424c8070000        MOV qword ptr [RSP + 0x7c8],RAX
00e0a98f  c7005b444f4e            MOV dword ptr [RAX],0x4e4f445b
00e0a995  66c74004455d            MOV word ptr [RAX + 0x4],0x5d45
00e0a99b  488d057eb62500          LEA RAX,[0x1066020]
00e0a9a2  e8d97960ff              CALL 0x00412380
00e0a9a7  48c7403806000000        MOV qword ptr [RAX + 0x38],0x6
00e0a9af  48c7404006000000        MOV qword ptr [RAX + 0x40],0x6
00e0a9b7  833d22ec480100          CMP dword ptr [0x022995e0],0x0
00e0a9be  6690                    NOP
00e0a9c0  750a                    JNZ 0x00e0a9cc
00e0a9c2  488b9424c8070000        MOV RDX,qword ptr [RSP + 0x7c8]
00e0a9ca  eb10                    JMP 0x00e0a9dc
00e0a9cc  e8cf9266ff              CALL 0x00473ca0
00e0a9d1  488b9424c8070000        MOV RDX,qword ptr [RSP + 0x7c8]
00e0a9d9  498913                  MOV qword ptr [R11],RDX
00e0a9dc  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0a9e0  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e0a9e8  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e0a9ec  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0a9f4  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0a9fc  4889c7                  MOV RDI,RAX
00e0a9ff  4889d0                  MOV RAX,RDX
00e0aa02  e8d964f2ff              CALL 0x00d30ee0
00e0aa07  b800e1f505              MOV EAX,0x5f5e100
00e0aa0c  e82f5f66ff              CALL 0x00470940
00e0aa11  31c0                    XOR EAX,EAX
00e0aa13  488b9c2468060000        MOV RBX,qword ptr [RSP + 0x668]
00e0aa1b  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00e0aa23  e8d8ed64ff              CALL 0x00459800
00e0aa28  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e0aa30  4889c7                  MOV RDI,RAX
00e0aa33  4889de                  MOV RSI,RBX
00e0aa36  31c0                    XOR EAX,EAX
00e0aa38  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e0aa40  e83bea64ff              CALL 0x00459480
00e0aa45  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0aa4d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0aa55  e8060ff1ff              CALL 0x00d1b960
00e0aa5a  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e0aa62  440f11bc2460080000      MOVUPS xmmword ptr [RSP + 0x860],XMM15
00e0aa6b  440f11bc2470080000      MOVUPS xmmword ptr [RSP + 0x870],XMM15
00e0aa74  488d1545fa1200          LEA RDX,[0xf3a4c0]
00e0aa7b  4889942460080000        MOV qword ptr [RSP + 0x860],RDX
00e0aa83  488d353695ce00          LEA RSI,[0x1af3fc0]
00e0aa8a  4889b42468080000        MOV qword ptr [RSP + 0x868],RSI
00e0aa92  488b9c2460060000        MOV RBX,qword ptr [RSP + 0x660]
00e0aa9a  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00e0aaa2  488bbc2490060000        MOV RDI,qword ptr [RSP + 0x690]
00e0aaaa  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00e0aab2  31c0                    XOR EAX,EAX
00e0aab4  e8c7e964ff              CALL 0x00459480
00e0aab9  e8625260ff              CALL 0x0040fd20
00e0aabe  488d15fbf91200          LEA RDX,[0xf3a4c0]
00e0aac5  4889942470080000        MOV qword ptr [RSP + 0x870],RDX
00e0aacd  4889842478080000        MOV qword ptr [RSP + 0x878],RAX
00e0aad5  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0aadd  488d9c2460080000        LEA RBX,[RSP + 0x860]
00e0aae5  b902000000              MOV ECX,0x2
00e0aaea  4889cf                  MOV RDI,RCX
00e0aaed  e84e9eccff              CALL 0x00ad4940
00e0aaf2  4881c4c8110000          ADD RSP,0x11c8
00e0aaf9  5d                      POP RBP
00e0aafa  c3                      RET
00e0aafb  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00e0ab03  48ffc2                  INC RDX
00e0ab06  488b842468060000        MOV RAX,qword ptr [RSP + 0x668]
00e0ab0e  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e0ab16  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00e0ab1e  6690                    NOP
00e0ab20  4881fa2c010000          CMP RDX,0x12c
00e0ab27  0f8ddafdffff            JGE 0x00e0a907
00e0ab2d  48899424b0030000        MOV qword ptr [RSP + 0x3b0],RDX
00e0ab35  b880969800              MOV EAX,0x989680
00e0ab3a  e8015e66ff              CALL 0x00470940
00e0ab3f  488b8c2430130000        MOV RCX,qword ptr [RSP + 0x1330]
00e0ab47  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e0ab4b  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0ab53  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0ab5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0ab60  e89b65f2ff              CALL 0x00d31100
00e0ab65  4885c0                  TEST RAX,RAX
00e0ab68  7491                    JZ 0x00e0aafb
00e0ab6a  488b842468060000        MOV RAX,qword ptr [RSP + 0x668]
00e0ab72  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00e0ab7a  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00e0ab82  e980fdffff              JMP 0x00e0a907
00e0ab87  488b9424b0020000        MOV RDX,qword ptr [RSP + 0x2b0]
00e0ab8f  4c8b8c2420070000        MOV R9,qword ptr [RSP + 0x720]
00e0ab97  4c8b942420040000        MOV R10,qword ptr [RSP + 0x420]
00e0ab9f  90                      NOP
00e0aba0  e99dcaffff              JMP 0x00e07642
00e0aba5  4c8b04c2                MOV R8,qword ptr [RDX + RAX*0x8]
00e0aba9  48ffc0                  INC RAX
00e0abac  4c01c3                  ADD RBX,R8
00e0abaf  4839f0                  CMP RAX,RSI
00e0abb2  7cf1                    JL 0x00e0aba5
00e0abb4  4889bc24e0020000        MOV qword ptr [RSP + 0x2e0],RDI
00e0abbc  48898c24a8060000        MOV qword ptr [RSP + 0x6a8],RCX
00e0abc4  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00e0abcc  4889c8                  MOV RAX,RCX
00e0abcf  4889fb                  MOV RBX,RDI
00e0abd2  e849e365ff              CALL 0x00468f20
00e0abd7  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00e0abdf  90                      NOP
00e0abe0  4839c8                  CMP RAX,RCX
00e0abe3  740a                    JZ 0x00e0abef
00e0abe5  4c8b942428040000        MOV R10,qword ptr [RSP + 0x428]
00e0abed  eb98                    JMP 0x00e0ab87
00e0abef  488d842498050000        LEA RAX,[RSP + 0x598]
00e0abf7  488b9c24a8060000        MOV RBX,qword ptr [RSP + 0x6a8]
00e0abff  488b8c24e0020000        MOV RCX,qword ptr [RSP + 0x2e0]
00e0ac07  e874ee64ff              CALL 0x00459a80
00e0ac0c  48899c2420020000        MOV qword ptr [RSP + 0x220],RBX
00e0ac14  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e0ac1c  4889842428060000        MOV qword ptr [RSP + 0x628],RAX
00e0ac24  31d2                    XOR EDX,EDX
00e0ac26  31f6                    XOR ESI,ESI
00e0ac28  eb23                    JMP 0x00e0ac4d
00e0ac2a  48ffc2                  INC RDX
00e0ac2d  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e0ac35  488b8c2428020000        MOV RCX,qword ptr [RSP + 0x228]
00e0ac3d  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e0ac45  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00e0ac4d  4c8b942428040000        MOV R10,qword ptr [RSP + 0x428]
00e0ac55  4c39d2                  CMP RDX,R10
00e0ac58  0f8d29ffffff            JGE 0x00e0ab87
00e0ac5e  48899424e8020000        MOV qword ptr [RSP + 0x2e8],RDX
00e0ac66  4889b42478020000        MOV qword ptr [RSP + 0x278],RSI
00e0ac6e  488d052bcc2800          LEA RAX,[0x10978a0]
00e0ac75  e8067760ff              CALL 0x00412380
00e0ac7a  4889842420080000        MOV qword ptr [RSP + 0x820],RAX
00e0ac82  488b8c24e8020000        MOV RCX,qword ptr [RSP + 0x2e8]
00e0ac8a  488b942458070000        MOV RDX,qword ptr [RSP + 0x758]
00e0ac92  488b1cca                MOV RBX,qword ptr [RDX + RCX*0x8]
00e0ac96  488b7330                MOV RSI,qword ptr [RBX + 0x30]
00e0ac9a  488b7b38                MOV RDI,qword ptr [RBX + 0x38]
00e0ac9e  488b5b40                MOV RBX,qword ptr [RBX + 0x40]
00e0aca2  4989c0                  MOV R8,RAX
00e0aca5  4889f0                  MOV RAX,RSI
00e0aca8  4989d9                  MOV R9,RBX
00e0acab  4889fb                  MOV RBX,RDI
00e0acae  4c89c9                  MOV RCX,R9
00e0acb1  488d3de8a91000          LEA RDI,[0xf156a0]
00e0acb8  4c89c6                  MOV RSI,R8
00e0acbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0acc0  e83b0771ff              CALL 0x0051b400
00e0acc5  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0accd  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0acd2  0f848f000000            JZ 0x00e0ad67
00e0acd8  488b13                  MOV RDX,qword ptr [RBX]
00e0acdb  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0acdf  90                      NOP
00e0ace0  4d85c0                  TEST R8,R8
00e0ace3  746a                    JZ 0x00e0ad4f
00e0ace5  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0ace9  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0aced  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0acf4  7438                    JZ 0x00e0ad2e
00e0acf6  4181f976de990d          CMP R9D,0xd99de76
00e0acfd  7526                    JNZ 0x00e0ad25
00e0acff  4c8d0ddaf21100          LEA R9,[0xf29fe0]
00e0ad06  4d39c8                  CMP R8,R9
00e0ad09  754b                    JNZ 0x00e0ad56
00e0ad0b  4c8b02                  MOV R8,qword ptr [RDX]
00e0ad0e  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0ad12  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e0ad1a  31c0                    XOR EAX,EAX
00e0ad1c  31c9                    XOR ECX,ECX
00e0ad1e  31f6                    XOR ESI,ESI
00e0ad20  e97b080000              JMP 0x00e0b5a0
00e0ad25  4c8d0db4f21100          LEA R9,[0xf29fe0]
00e0ad2c  eb28                    JMP 0x00e0ad56
00e0ad2e  4c8d0d8bf71200          LEA R9,[0xf3a4c0]
00e0ad35  4d39c8                  CMP R8,R9
00e0ad38  750c                    JNZ 0x00e0ad46
00e0ad3a  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e0ad3e  488b12                  MOV RDX,qword ptr [RDX]
00e0ad41  e9ef070000              JMP 0x00e0b535
00e0ad46  4c8d0d93f21100          LEA R9,[0xf29fe0]
00e0ad4d  eb07                    JMP 0x00e0ad56
00e0ad4f  4c8d0d8af21100          LEA R9,[0xf29fe0]
00e0ad56  4c8d0d63f71200          LEA R9,[0xf3a4c0]
00e0ad5d  4531c0                  XOR R8D,R8D
00e0ad60  31d2                    XOR EDX,EDX
00e0ad62  e9ce070000              JMP 0x00e0b535
00e0ad67  31c0                    XOR EAX,EAX
00e0ad69  84c0                    TEST AL,AL
00e0ad6b  0f846e010000            JZ 0x00e0aedf
00e0ad71  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0ad76  0f86af070000            JBE 0x00e0b52b
00e0ad7c  488b13                  MOV RDX,qword ptr [RBX]
00e0ad7f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e0ad83  4d85c0                  TEST R8,R8
00e0ad86  0f8587000000            JNZ 0x00e0ae13
00e0ad8c  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0ad90  4d85c0                  TEST R8,R8
00e0ad93  746e                    JZ 0x00e0ae03
00e0ad95  458b4810                MOV R9D,dword ptr [R8 + 0x10]
00e0ad99  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e0ad9d  0f1f00                  NOP dword ptr [RAX]
00e0ada0  4181f9b8cd7807          CMP R9D,0x778cdb8
00e0ada7  7439                    JZ 0x00e0ade2
00e0ada9  4181f976de990d          CMP R9D,0xd99de76
00e0adb0  7526                    JNZ 0x00e0add8
00e0adb2  4c8d0d27f21100          LEA R9,[0xf29fe0]
00e0adb9  4d39c8                  CMP R8,R9
00e0adbc  754c                    JNZ 0x00e0ae0a
00e0adbe  4c8b02                  MOV R8,qword ptr [RDX]
00e0adc1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0adc5  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e0adcd  31c0                    XOR EAX,EAX
00e0adcf  31c9                    XOR ECX,ECX
00e0add1  31f6                    XOR ESI,ESI
00e0add3  e94b050000              JMP 0x00e0b323
00e0add8  4c8d0d01f21100          LEA R9,[0xf29fe0]
00e0addf  90                      NOP
00e0ade0  eb28                    JMP 0x00e0ae0a
00e0ade2  488d0dd7f61200          LEA RCX,[0xf3a4c0]
00e0ade9  4939c8                  CMP R8,RCX
00e0adec  750c                    JNZ 0x00e0adfa
00e0adee  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0adf2  488b12                  MOV RDX,qword ptr [RDX]
00e0adf5  e9a5010000              JMP 0x00e0af9f
00e0adfa  4c8d0ddff11100          LEA R9,[0xf29fe0]
00e0ae01  eb07                    JMP 0x00e0ae0a
00e0ae03  4c8d0dd6f11100          LEA R9,[0xf29fe0]
00e0ae0a  31f6                    XOR ESI,ESI
00e0ae0c  31d2                    XOR EDX,EDX
00e0ae0e  e98c010000              JMP 0x00e0af9f
00e0ae13  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e0ae17  4c89c3                  MOV RBX,R8
00e0ae1a  e801e165ff              CALL 0x00468f20
00e0ae1f  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e0ae27  488d1401                LEA RDX,[RCX + RAX*0x1]
00e0ae2b  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e0ae33  4839d7                  CMP RDI,RDX
00e0ae36  0f8258010000            JC 0x00e0af94
00e0ae3c  0f1f4000                NOP dword ptr [RAX]
00e0ae40  4839d1                  CMP RCX,RDX
00e0ae43  0f8740010000            JA 0x00e0af89
00e0ae49  4889fa                  MOV RDX,RDI
00e0ae4c  4829ca                  SUB RDX,RCX
00e0ae4f  4889d6                  MOV RSI,RDX
00e0ae52  48f7da                  NEG RDX
00e0ae55  48c1e102                SHL RCX,0x2
00e0ae59  48c1fa3f                SAR RDX,0x3f
00e0ae5d  4821d1                  AND RCX,RDX
00e0ae60  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e0ae68  488d1c11                LEA RBX,[RCX + RDX*0x1]
00e0ae6c  4889c1                  MOV RCX,RAX
00e0ae6f  31c0                    XOR EAX,EAX
00e0ae71  4889f7                  MOV RDI,RSI
00e0ae74  e8a7ed64ff              CALL 0x00459c20
00e0ae79  488b942420080000        MOV RDX,qword ptr [RSP + 0x820]
00e0ae81  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0ae86  0f86f3000000            JBE 0x00e0af7f
00e0ae8c  488b32                  MOV RSI,qword ptr [RDX]
00e0ae8f  48895e28                MOV qword ptr [RSI + 0x28],RBX
00e0ae93  833d46e7480100          CMP dword ptr [0x022995e0],0x0
00e0ae9a  7414                    JZ 0x00e0aeb0
00e0ae9c  0f1f4000                NOP dword ptr [RAX]
00e0aea0  e81b8e66ff              CALL 0x00473cc0
00e0aea5  498903                  MOV qword ptr [R11],RAX
00e0aea8  488b7e20                MOV RDI,qword ptr [RSI + 0x20]
00e0aeac  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0aeb0  48894620                MOV qword ptr [RSI + 0x20],RAX
00e0aeb4  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0aeb9  0f86b6000000            JBE 0x00e0af75
00e0aebf  488b0a                  MOV RCX,qword ptr [RDX]
00e0aec2  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e0aec6  488b5928                MOV RBX,qword ptr [RCX + 0x28]
00e0aeca  e851e065ff              CALL 0x00468f20
00e0aecf  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e0aed7  4801c1                  ADD RCX,RAX
00e0aeda  e986000000              JMP 0x00e0af65
00e0aedf  488b842478020000        MOV RAX,qword ptr [RSP + 0x278]
00e0aee7  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e0aeef  488d05aac92800          LEA RAX,[0x10978a0]
00e0aef6  e8c54b60ff              CALL 0x0040fac0
00e0aefb  4889c3                  MOV RBX,RAX
00e0aefe  488d059bc92800          LEA RAX,[0x10978a0]
00e0af05  e8566d71ff              CALL 0x00521c60
00e0af0a  4885ff                  TEST RDI,RDI
00e0af0d  7416                    JZ 0x00e0af25
00e0af0f  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e0af17  488bbc2458070000        MOV RDI,qword ptr [RSP + 0x758]
00e0af1f  90                      NOP
00e0af20  e905fdffff              JMP 0x00e0ac2a
00e0af25  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e0af2d  488bbc2458070000        MOV RDI,qword ptr [RSP + 0x758]
00e0af35  4c8b14d7                MOV R10,qword ptr [RDI + RDX*0x8]
00e0af39  49895a38                MOV qword ptr [R10 + 0x38],RBX
00e0af3d  49894a40                MOV qword ptr [R10 + 0x40],RCX
00e0af41  833d98e6480100          CMP dword ptr [0x022995e0],0x0
00e0af48  7410                    JZ 0x00e0af5a
00e0af4a  e8718d66ff              CALL 0x00473cc0
00e0af4f  498903                  MOV qword ptr [R11],RAX
00e0af52  4d8b6230                MOV R12,qword ptr [R10 + 0x30]
00e0af56  4d896308                MOV qword ptr [R11 + 0x8],R12
00e0af5a  49894230                MOV qword ptr [R10 + 0x30],RAX
00e0af5e  6690                    NOP
00e0af60  e9c5fcffff              JMP 0x00e0ac2a
00e0af65  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0af6d  4889c8                  MOV RAX,RCX
00e0af70  e972ffffff              JMP 0x00e0aee7
00e0af75  31c0                    XOR EAX,EAX
00e0af77  4889c1                  MOV RCX,RAX
00e0af7a  e8e19066ff              CALL 0x00474060
00e0af7f  31c0                    XOR EAX,EAX
00e0af81  4889c1                  MOV RCX,RAX
00e0af84  e8d79066ff              CALL 0x00474060
00e0af89  4889c8                  MOV RAX,RCX
00e0af8c  4889d1                  MOV RCX,RDX
00e0af8f  e88c9166ff              CALL 0x00474120
00e0af94  4889d1                  MOV RCX,RDX
00e0af97  4889fa                  MOV RDX,RDI
00e0af9a  e8419166ff              CALL 0x004740e0
00e0af9f  4889d0                  MOV RAX,RDX
00e0afa2  4889f3                  MOV RBX,RSI
00e0afa5  e876df65ff              CALL 0x00468f20
00e0afaa  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e0afb2  488d1401                LEA RDX,[RCX + RAX*0x1]
00e0afb6  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e0afbe  6690                    NOP
00e0afc0  4839d7                  CMP RDI,RDX
00e0afc3  0f8248030000            JC 0x00e0b311
00e0afc9  4839d1                  CMP RCX,RDX
00e0afcc  0f8734030000            JA 0x00e0b306
00e0afd2  4889fa                  MOV RDX,RDI
00e0afd5  4829ca                  SUB RDX,RCX
00e0afd8  4889d6                  MOV RSI,RDX
00e0afdb  48f7da                  NEG RDX
00e0afde  48c1e102                SHL RCX,0x2
00e0afe2  48c1fa3f                SAR RDX,0x3f
00e0afe6  4821d1                  AND RCX,RDX
00e0afe9  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e0aff1  488d1c11                LEA RBX,[RCX + RDX*0x1]
00e0aff5  4889c1                  MOV RCX,RAX
00e0aff8  31c0                    XOR EAX,EAX
00e0affa  4889f7                  MOV RDI,RSI
00e0affd  0f1f00                  NOP dword ptr [RAX]
00e0b000  e81bec64ff              CALL 0x00459c20
00e0b005  e8164d60ff              CALL 0x0040fd20
00e0b00a  488b942420080000        MOV RDX,qword ptr [RSP + 0x820]
00e0b012  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0b017  0f86df020000            JBE 0x00e0b2fc
00e0b01d  4c8b02                  MOV R8,qword ptr [RDX]
00e0b020  4c8d0d99f41200          LEA R9,[0xf3a4c0]
00e0b027  4d894810                MOV qword ptr [R8 + 0x10],R9
00e0b02b  833daee5480100          CMP dword ptr [0x022995e0],0x0
00e0b032  7410                    JZ 0x00e0b044
00e0b034  e8878c66ff              CALL 0x00473cc0
00e0b039  498903                  MOV qword ptr [R11],RAX
00e0b03c  4d8b5018                MOV R10,qword ptr [R8 + 0x18]
00e0b040  4d895308                MOV qword ptr [R11 + 0x8],R10
00e0b044  49894018                MOV qword ptr [R8 + 0x18],RAX
00e0b048  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0b04d  0f869f020000            JBE 0x00e0b2f2
00e0b053  4c8b02                  MOV R8,qword ptr [RDX]
00e0b056  4d8b5010                MOV R10,qword ptr [R8 + 0x10]
00e0b05a  4d85d2                  TEST R10,R10
00e0b05d  745d                    JZ 0x00e0b0bc
00e0b05f  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0b063  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e0b067  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0b06e  7435                    JZ 0x00e0b0a5
00e0b070  4181fb76de990d          CMP R11D,0xd99de76
00e0b077  7523                    JNZ 0x00e0b09c
00e0b079  4c8d1d60ef1100          LEA R11,[0xf29fe0]
00e0b080  4d39da                  CMP R10,R11
00e0b083  753e                    JNZ 0x00e0b0c3
00e0b085  4d8b10                  MOV R10,qword ptr [R8]
00e0b088  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e0b08c  4c898424b0040000        MOV qword ptr [RSP + 0x4b0],R8
00e0b094  31c0                    XOR EAX,EAX
00e0b096  31c9                    XOR ECX,ECX
00e0b098  31db                    XOR EBX,EBX
00e0b09a  eb50                    JMP 0x00e0b0ec
00e0b09c  4c8d1d3def1100          LEA R11,[0xf29fe0]
00e0b0a3  eb1e                    JMP 0x00e0b0c3
00e0b0a5  4d39ca                  CMP R10,R9
00e0b0a8  7509                    JNZ 0x00e0b0b3
00e0b0aa  498b4808                MOV RCX,qword ptr [R8 + 0x8]
00e0b0ae  498b30                  MOV RSI,qword ptr [R8]
00e0b0b1  eb14                    JMP 0x00e0b0c7
00e0b0b3  4c8d1d26ef1100          LEA R11,[0xf29fe0]
00e0b0ba  eb07                    JMP 0x00e0b0c3
00e0b0bc  4c8d1d1def1100          LEA R11,[0xf29fe0]
00e0b0c3  31c9                    XOR ECX,ECX
00e0b0c5  31f6                    XOR ESI,ESI
00e0b0c7  4889f0                  MOV RAX,RSI
00e0b0ca  4889cb                  MOV RBX,RCX
00e0b0cd  e84ede65ff              CALL 0x00468f20
00e0b0d2  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00e0b0da  4801c1                  ADD RCX,RAX
00e0b0dd  0f1f00                  NOP dword ptr [RAX]
00e0b0e0  e980feffff              JMP 0x00e0af65
00e0b0e5  4983c210                ADD R10,0x10
00e0b0e9  48ffc0                  INC RAX
00e0b0ec  4c39c0                  CMP RAX,R8
00e0b0ef  0f8d20010000            JGE 0x00e0b215
00e0b0f5  4d8b22                  MOV R12,qword ptr [R10]
00e0b0f8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0b100  4d85e4                  TEST R12,R12
00e0b103  0f8400010000            JZ 0x00e0b209
00e0b109  4c89942408080000        MOV qword ptr [RSP + 0x808],R10
00e0b111  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0b119  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e0b11e  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e0b122  4181fdb8cd7807          CMP R13D,0x778cdb8
00e0b129  755f                    JNZ 0x00e0b18a
00e0b12b  4d39cc                  CMP R12,R9
00e0b12e  754e                    JNZ 0x00e0b17e
00e0b130  498b3f                  MOV RDI,qword ptr [R15]
00e0b133  498b7708                MOV RSI,qword ptr [R15 + 0x8]
00e0b137  31c0                    XOR EAX,EAX
00e0b139  e842e364ff              CALL 0x00459480
00e0b13e  488b942420080000        MOV RDX,qword ptr [RSP + 0x820]
00e0b146  4c8b8424b0040000        MOV R8,qword ptr [RSP + 0x4b0]
00e0b14e  4c8d0d6bf31200          LEA R9,[0xf3a4c0]
00e0b155  4c8b942408080000        MOV R10,qword ptr [RSP + 0x808]
00e0b15d  4c8d1d7cee1100          LEA R11,[0xf29fe0]
00e0b164  4c8d2d95161800          LEA R13,[0xf8c800]
00e0b16b  4889d9                  MOV RCX,RBX
00e0b16e  4889c3                  MOV RBX,RAX
00e0b171  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b179  e967ffffff              JMP 0x00e0b0e5
00e0b17e  4c8d2d7b161800          LEA R13,[0xf8c800]
00e0b185  e95bffffff              JMP 0x00e0b0e5
00e0b18a  4181fda495a138          CMP R13D,0x38a195a4
00e0b191  756a                    JNZ 0x00e0b1fd
00e0b193  4c8d2d66161800          LEA R13,[0xf8c800]
00e0b19a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0b1a0  4d39ec                  CMP R12,R13
00e0b1a3  0f853cffffff            JNZ 0x00e0b0e5
00e0b1a9  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e0b1b1  48899c24c0060000        MOV qword ptr [RSP + 0x6c0],RBX
00e0b1b9  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0b1c1  488d7fe0                LEA RDI,[RDI + -0x20]
00e0b1c5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0b1ca  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0b1cf  e8b79166ff              CALL 0x0047438b
00e0b1d4  488b6d00                MOV RBP,qword ptr [RBP]
00e0b1d8  4c89e8                  MOV RAX,R13
00e0b1db  4c89fb                  MOV RBX,R15
00e0b1de  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0b1e6  e8d58f60ff              CALL 0x004141c0
00e0b1eb  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e0b1f3  488b8c24c0060000        MOV RCX,qword ptr [RSP + 0x6c0]
00e0b1fb  eb4d                    JMP 0x00e0b24a
00e0b1fd  4c8d2dfc151800          LEA R13,[0xf8c800]
00e0b204  e9dcfeffff              JMP 0x00e0b0e5
00e0b209  4c8d2df0151800          LEA R13,[0xf8c800]
00e0b210  e9d0feffff              JMP 0x00e0b0e5
00e0b215  4889de                  MOV RSI,RBX
00e0b218  e9aafeffff              JMP 0x00e0b0c7
00e0b21d  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0b225  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0b22d  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0b235  e8269260ff              CALL 0x00414460
00e0b23a  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0b242  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0b24a  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0b253  745d                    JZ 0x00e0b2b2
00e0b255  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0b25d  4c8b02                  MOV R8,qword ptr [RDX]
00e0b260  4d85c0                  TEST R8,R8
00e0b263  7442                    JZ 0x00e0b2a7
00e0b265  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0b26d  7526                    JNZ 0x00e0b295
00e0b26f  4c8d0d4af21200          LEA R9,[0xf3a4c0]
00e0b276  4d39c8                  CMP R8,R9
00e0b279  7521                    JNZ 0x00e0b29c
00e0b27b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0b27f  488b3a                  MOV RDI,qword ptr [RDX]
00e0b282  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0b286  4889cb                  MOV RBX,RCX
00e0b289  4889c1                  MOV RCX,RAX
00e0b28c  31c0                    XOR EAX,EAX
00e0b28e  e8ede164ff              CALL 0x00459480
00e0b293  eb88                    JMP 0x00e0b21d
00e0b295  4c8d0d24f21200          LEA R9,[0xf3a4c0]
00e0b29c  4889c3                  MOV RBX,RAX
00e0b29f  4889c8                  MOV RAX,RCX
00e0b2a2  e976ffffff              JMP 0x00e0b21d
00e0b2a7  4889c3                  MOV RBX,RAX
00e0b2aa  4889c8                  MOV RAX,RCX
00e0b2ad  e96bffffff              JMP 0x00e0b21d
00e0b2b2  488b942420080000        MOV RDX,qword ptr [RSP + 0x820]
00e0b2ba  4c8b8424b0040000        MOV R8,qword ptr [RSP + 0x4b0]
00e0b2c2  4c8d0df7f11200          LEA R9,[0xf3a4c0]
00e0b2c9  4c8b942408080000        MOV R10,qword ptr [RSP + 0x808]
00e0b2d1  4c8d1d08ed1100          LEA R11,[0xf29fe0]
00e0b2d8  4c8d2d21151800          LEA R13,[0xf8c800]
00e0b2df  4889cb                  MOV RBX,RCX
00e0b2e2  4889c1                  MOV RCX,RAX
00e0b2e5  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b2ed  e9f3fdffff              JMP 0x00e0b0e5
00e0b2f2  31c0                    XOR EAX,EAX
00e0b2f4  4889c1                  MOV RCX,RAX
00e0b2f7  e8648d66ff              CALL 0x00474060
00e0b2fc  31c0                    XOR EAX,EAX
00e0b2fe  4889c1                  MOV RCX,RAX
00e0b301  e85a8d66ff              CALL 0x00474060
00e0b306  4889c8                  MOV RAX,RCX
00e0b309  4889d1                  MOV RCX,RDX
00e0b30c  e80f8e66ff              CALL 0x00474120
00e0b311  4889d1                  MOV RCX,RDX
00e0b314  4889fa                  MOV RDX,RDI
00e0b317  e8c48d66ff              CALL 0x004740e0
00e0b31c  4983c010                ADD R8,0x10
00e0b320  48ffc0                  INC RAX
00e0b323  4839d0                  CMP RAX,RDX
00e0b326  0f8d25010000            JGE 0x00e0b451
00e0b32c  4d8b10                  MOV R10,qword ptr [R8]
00e0b32f  4d85d2                  TEST R10,R10
00e0b332  0f840d010000            JZ 0x00e0b445
00e0b338  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e0b340  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0b348  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0b34c  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e0b350  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0b357  756c                    JNZ 0x00e0b3c5
00e0b359  4c8d1d60f11200          LEA R11,[0xf3a4c0]
00e0b360  4d39da                  CMP R10,R11
00e0b363  754f                    JNZ 0x00e0b3b4
00e0b365  498b3c24                MOV RDI,qword ptr [R12]
00e0b369  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e0b36e  31c0                    XOR EAX,EAX
00e0b370  4889f3                  MOV RBX,RSI
00e0b373  4889d6                  MOV RSI,RDX
00e0b376  e805e164ff              CALL 0x00459480
00e0b37b  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0b383  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b38b  4c8d0d4eec1100          LEA R9,[0xf29fe0]
00e0b392  4c8d1d67141800          LEA R11,[0xf8c800]
00e0b399  4889d9                  MOV RCX,RBX
00e0b39c  4889c6                  MOV RSI,RAX
00e0b39f  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b3a7  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0b3af  e968ffffff              JMP 0x00e0b31c
00e0b3b4  4c8d1d45141800          LEA R11,[0xf8c800]
00e0b3bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0b3c0  e957ffffff              JMP 0x00e0b31c
00e0b3c5  4181fba495a138          CMP R11D,0x38a195a4
00e0b3cc  756a                    JNZ 0x00e0b438
00e0b3ce  4c8d1d2b141800          LEA R11,[0xf8c800]
00e0b3d5  4d39da                  CMP R10,R11
00e0b3d8  0f853effffff            JNZ 0x00e0b31c
00e0b3de  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e0b3e6  4889b424c8060000        MOV qword ptr [RSP + 0x6c8],RSI
00e0b3ee  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0b3f6  488d7fe0                LEA RDI,[RDI + -0x20]
00e0b3fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0b400  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0b405  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0b40a  e87c8f66ff              CALL 0x0047438b
00e0b40f  488b6d00                MOV RBP,qword ptr [RBP]
00e0b413  4c89d8                  MOV RAX,R11
00e0b416  4c89e3                  MOV RBX,R12
00e0b419  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0b421  e89a8d60ff              CALL 0x004141c0
00e0b426  488b842410030000        MOV RAX,qword ptr [RSP + 0x310]
00e0b42e  488b8c24c8060000        MOV RCX,qword ptr [RSP + 0x6c8]
00e0b436  eb51                    JMP 0x00e0b489
00e0b438  4c8d1dc1131800          LEA R11,[0xf8c800]
00e0b43f  90                      NOP
00e0b440  e9d7feffff              JMP 0x00e0b31c
00e0b445  4c8d1db4131800          LEA R11,[0xf8c800]
00e0b44c  e9cbfeffff              JMP 0x00e0b31c
00e0b451  4889f2                  MOV RDX,RSI
00e0b454  4889ce                  MOV RSI,RCX
00e0b457  e943fbffff              JMP 0x00e0af9f
00e0b45c  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0b464  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0b46c  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0b474  e8e78f60ff              CALL 0x00414460
00e0b479  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0b481  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0b489  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0b492  745e                    JZ 0x00e0b4f2
00e0b494  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0b49c  4c8b02                  MOV R8,qword ptr [RDX]
00e0b49f  90                      NOP
00e0b4a0  4d85c0                  TEST R8,R8
00e0b4a3  7442                    JZ 0x00e0b4e7
00e0b4a5  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0b4ad  7526                    JNZ 0x00e0b4d5
00e0b4af  4c8d0d0af01200          LEA R9,[0xf3a4c0]
00e0b4b6  4d39c8                  CMP R8,R9
00e0b4b9  7521                    JNZ 0x00e0b4dc
00e0b4bb  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0b4bf  488b3a                  MOV RDI,qword ptr [RDX]
00e0b4c2  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0b4c6  4889cb                  MOV RBX,RCX
00e0b4c9  4889c1                  MOV RCX,RAX
00e0b4cc  31c0                    XOR EAX,EAX
00e0b4ce  e8addf64ff              CALL 0x00459480
00e0b4d3  eb87                    JMP 0x00e0b45c
00e0b4d5  4c8d0de4ef1200          LEA R9,[0xf3a4c0]
00e0b4dc  4889c3                  MOV RBX,RAX
00e0b4df  4889c8                  MOV RAX,RCX
00e0b4e2  e975ffffff              JMP 0x00e0b45c
00e0b4e7  4889c3                  MOV RBX,RAX
00e0b4ea  4889c8                  MOV RAX,RCX
00e0b4ed  e96affffff              JMP 0x00e0b45c
00e0b4f2  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0b4fa  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0b502  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b50a  4c8d0dcfea1100          LEA R9,[0xf29fe0]
00e0b511  4c8d1de8121800          LEA R11,[0xf8c800]
00e0b518  4889ce                  MOV RSI,RCX
00e0b51b  4889c1                  MOV RCX,RAX
00e0b51e  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b526  e9f1fdffff              JMP 0x00e0b31c
00e0b52b  31c0                    XOR EAX,EAX
00e0b52d  4889c1                  MOV RCX,RAX
00e0b530  e82b8b66ff              CALL 0x00474060
00e0b535  48837b0800              CMP qword ptr [RBX + 0x8],0x0
00e0b53a  7650                    JBE 0x00e0b58c
00e0b53c  4c8b0b                  MOV R9,qword ptr [RBX]
00e0b53f  4d8b5120                MOV R10,qword ptr [R9 + 0x20]
00e0b543  498b4928                MOV RCX,qword ptr [R9 + 0x28]
00e0b547  488d842418050000        LEA RAX,[RSP + 0x518]
00e0b54f  4889d7                  MOV RDI,RDX
00e0b552  4c89c6                  MOV RSI,R8
00e0b555  4c89d3                  MOV RBX,R10
00e0b558  e823df64ff              CALL 0x00459480
00e0b55d  0f1f00                  NOP dword ptr [RAX]
00e0b560  e8bbd965ff              CALL 0x00468f20
00e0b565  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00e0b56d  4c8d0402                LEA R8,[RDX + RAX*0x1]
00e0b571  4c8b8c2420020000        MOV R9,qword ptr [RSP + 0x220]
00e0b579  4d39c1                  CMP R9,R8
00e0b57c  0f9dc0                  SETGE AL
00e0b57f  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0b587  e9ddf7ffff              JMP 0x00e0ad69
00e0b58c  31c0                    XOR EAX,EAX
00e0b58e  4889c1                  MOV RCX,RAX
00e0b591  e8ca8a66ff              CALL 0x00474060
00e0b596  4983c010                ADD R8,0x10
00e0b59a  48ffc0                  INC RAX
00e0b59d  0f1f00                  NOP dword ptr [RAX]
00e0b5a0  4839d0                  CMP RAX,RDX
00e0b5a3  0f8d28010000            JGE 0x00e0b6d1
00e0b5a9  4d8b10                  MOV R10,qword ptr [R8]
00e0b5ac  4d85d2                  TEST R10,R10
00e0b5af  0f8410010000            JZ 0x00e0b6c5
00e0b5b5  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e0b5bd  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0b5c5  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0b5c9  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e0b5cd  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0b5d4  756f                    JNZ 0x00e0b645
00e0b5d6  4c8d1de3ee1200          LEA R11,[0xf3a4c0]
00e0b5dd  0f1f00                  NOP dword ptr [RAX]
00e0b5e0  4d39da                  CMP R10,R11
00e0b5e3  754f                    JNZ 0x00e0b634
00e0b5e5  498b3c24                MOV RDI,qword ptr [R12]
00e0b5e9  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e0b5ee  31c0                    XOR EAX,EAX
00e0b5f0  4889f3                  MOV RBX,RSI
00e0b5f3  4889d6                  MOV RSI,RDX
00e0b5f6  e885de64ff              CALL 0x00459480
00e0b5fb  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0b603  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b60b  4c8d0dcee91100          LEA R9,[0xf29fe0]
00e0b612  4c8d1de7111800          LEA R11,[0xf8c800]
00e0b619  4889d9                  MOV RCX,RBX
00e0b61c  4889c6                  MOV RSI,RAX
00e0b61f  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b627  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0b62f  e962ffffff              JMP 0x00e0b596
00e0b634  4c8d1dc5111800          LEA R11,[0xf8c800]
00e0b63b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0b640  e951ffffff              JMP 0x00e0b596
00e0b645  4181fba495a138          CMP R11D,0x38a195a4
00e0b64c  756a                    JNZ 0x00e0b6b8
00e0b64e  4c8d1dab111800          LEA R11,[0xf8c800]
00e0b655  4d39da                  CMP R10,R11
00e0b658  0f8538ffffff            JNZ 0x00e0b596
00e0b65e  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e0b666  4889b424d0060000        MOV qword ptr [RSP + 0x6d0],RSI
00e0b66e  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0b676  488d7fe0                LEA RDI,[RDI + -0x20]
00e0b67a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0b680  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0b685  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0b68a  e8fc8c66ff              CALL 0x0047438b
00e0b68f  488b6d00                MOV RBP,qword ptr [RBP]
00e0b693  4c89d8                  MOV RAX,R11
00e0b696  4c89e3                  MOV RBX,R12
00e0b699  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0b6a1  e81a8b60ff              CALL 0x004141c0
00e0b6a6  488b842418030000        MOV RAX,qword ptr [RSP + 0x318]
00e0b6ae  488b8c24d0060000        MOV RCX,qword ptr [RSP + 0x6d0]
00e0b6b6  eb5d                    JMP 0x00e0b715
00e0b6b8  4c8d1d41111800          LEA R11,[0xf8c800]
00e0b6bf  90                      NOP
00e0b6c0  e9d1feffff              JMP 0x00e0b596
00e0b6c5  4c8d1d34111800          LEA R11,[0xf8c800]
00e0b6cc  e9c5feffff              JMP 0x00e0b596
00e0b6d1  4c8d0de8ed1200          LEA R9,[0xf3a4c0]
00e0b6d8  4989c8                  MOV R8,RCX
00e0b6db  4889f2                  MOV RDX,RSI
00e0b6de  6690                    NOP
00e0b6e0  e950feffff              JMP 0x00e0b535
00e0b6e5  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0b6ed  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0b6f5  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0b6fd  0f1f00                  NOP dword ptr [RAX]
00e0b700  e85b8d60ff              CALL 0x00414460
00e0b705  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0b70d  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0b715  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0b71e  6690                    NOP
00e0b720  7465                    JZ 0x00e0b787
00e0b722  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0b72a  4c8b02                  MOV R8,qword ptr [RDX]
00e0b72d  4d85c0                  TEST R8,R8
00e0b730  744a                    JZ 0x00e0b77c
00e0b732  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0b73a  752e                    JNZ 0x00e0b76a
00e0b73c  4c8d0d7ded1200          LEA R9,[0xf3a4c0]
00e0b743  4d39c8                  CMP R8,R9
00e0b746  7529                    JNZ 0x00e0b771
00e0b748  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0b74c  488b3a                  MOV RDI,qword ptr [RDX]
00e0b74f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0b753  4889cb                  MOV RBX,RCX
00e0b756  4889c1                  MOV RCX,RAX
00e0b759  31c0                    XOR EAX,EAX
00e0b75b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0b760  e81bdd64ff              CALL 0x00459480
00e0b765  e97bffffff              JMP 0x00e0b6e5
00e0b76a  4c8d0d4fed1200          LEA R9,[0xf3a4c0]
00e0b771  4889c3                  MOV RBX,RAX
00e0b774  4889c8                  MOV RAX,RCX
00e0b777  e969ffffff              JMP 0x00e0b6e5
00e0b77c  4889c3                  MOV RBX,RAX
00e0b77f  4889c8                  MOV RAX,RCX
00e0b782  e95effffff              JMP 0x00e0b6e5
00e0b787  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0b78f  488b9c2420080000        MOV RBX,qword ptr [RSP + 0x820]
00e0b797  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b79f  4c8d0d3ae81100          LEA R9,[0xf29fe0]
00e0b7a6  4c8d1d53101800          LEA R11,[0xf8c800]
00e0b7ad  4889ce                  MOV RSI,RCX
00e0b7b0  4889c1                  MOV RCX,RAX
00e0b7b3  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b7bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0b7c0  e9d1fdffff              JMP 0x00e0b596
00e0b7c5  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0b7ca  0f866a030000            JBE 0x00e0bb3a
00e0b7d0  4c8b09                  MOV R9,qword ptr [RCX]
00e0b7d3  498b5920                MOV RBX,qword ptr [R9 + 0x20]
00e0b7d7  4d8b4928                MOV R9,qword ptr [R9 + 0x28]
00e0b7db  488d842458050000        LEA RAX,[RSP + 0x558]
00e0b7e3  4889d7                  MOV RDI,RDX
00e0b7e6  4c89c6                  MOV RSI,R8
00e0b7e9  4c89c9                  MOV RCX,R9
00e0b7ec  e88fdc64ff              CALL 0x00459480
00e0b7f1  e82ad765ff              CALL 0x00468f20
00e0b7f6  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e0b7fe  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b806  498904d0                MOV qword ptr [R8 + RDX*0x8],RAX
00e0b80a  4c8b8c2428080000        MOV R9,qword ptr [RSP + 0x828]
00e0b812  4983790800              CMP qword ptr [R9 + 0x8],0x0
00e0b817  0f8613030000            JBE 0x00e0bb30
00e0b81d  4d8b11                  MOV R10,qword ptr [R9]
00e0b820  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e0b824  4d85db                  TEST R11,R11
00e0b827  746e                    JZ 0x00e0b897
00e0b829  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e0b82d  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e0b831  4181fcb8cd7807          CMP R12D,0x778cdb8
00e0b838  743e                    JZ 0x00e0b878
00e0b83a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0b840  4181fc76de990d          CMP R12D,0xd99de76
00e0b847  7526                    JNZ 0x00e0b86f
00e0b849  4c8d2590e71100          LEA R12,[0xf29fe0]
00e0b850  4d39e3                  CMP R11,R12
00e0b853  7549                    JNZ 0x00e0b89e
00e0b855  4d8b1a                  MOV R11,qword ptr [R10]
00e0b858  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e0b85c  4c899424b0040000        MOV qword ptr [RSP + 0x4b0],R10
00e0b864  31c0                    XOR EAX,EAX
00e0b866  31c9                    XOR ECX,ECX
00e0b868  31db                    XOR EBX,EBX
00e0b86a  e987000000              JMP 0x00e0b8f6
00e0b86f  4c8d256ae71100          LEA R12,[0xf29fe0]
00e0b876  eb26                    JMP 0x00e0b89e
00e0b878  4c8d2541ec1200          LEA R12,[0xf3a4c0]
00e0b87f  90                      NOP
00e0b880  4d39e3                  CMP R11,R12
00e0b883  7509                    JNZ 0x00e0b88e
00e0b885  4d8b5a08                MOV R11,qword ptr [R10 + 0x8]
00e0b889  4d8b12                  MOV R10,qword ptr [R10]
00e0b88c  eb1d                    JMP 0x00e0b8ab
00e0b88e  4c8d254be71100          LEA R12,[0xf29fe0]
00e0b895  eb07                    JMP 0x00e0b89e
00e0b897  4c8d2542e71100          LEA R12,[0xf29fe0]
00e0b89e  4c8d251bec1200          LEA R12,[0xf3a4c0]
00e0b8a5  4531db                  XOR R11D,R11D
00e0b8a8  4531d2                  XOR R10D,R10D
00e0b8ab  4983790800              CMP qword ptr [R9 + 0x8],0x0
00e0b8b0  7633                    JBE 0x00e0b8e5
00e0b8b2  498b11                  MOV RDX,qword ptr [R9]
00e0b8b5  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00e0b8b9  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00e0b8bd  31c0                    XOR EAX,EAX
00e0b8bf  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e0b8c7  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00e0b8cf  4d89d0                  MOV R8,R10
00e0b8d2  4d89d9                  MOV R9,R11
00e0b8d5  e846dc64ff              CALL 0x00459520
00e0b8da  4889c1                  MOV RCX,RAX
00e0b8dd  4889d8                  MOV RAX,RBX
00e0b8e0  e9c6e5ffff              JMP 0x00e09eab
00e0b8e5  31c0                    XOR EAX,EAX
00e0b8e7  4889c1                  MOV RCX,RAX
00e0b8ea  e8718766ff              CALL 0x00474060
00e0b8ef  4983c310                ADD R11,0x10
00e0b8f3  48ffc0                  INC RAX
00e0b8f6  4c39d0                  CMP RAX,R10
00e0b8f9  0f8d32010000            JGE 0x00e0ba31
00e0b8ff  4d8b2b                  MOV R13,qword ptr [R11]
00e0b902  4d85ed                  TEST R13,R13
00e0b905  0f841a010000            JZ 0x00e0ba25
00e0b90b  4c899c24c0070000        MOV qword ptr [RSP + 0x7c0],R11
00e0b913  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0b91b  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e0b91f  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e0b923  4181ffb8cd7807          CMP R15D,0x778cdb8
00e0b92a  7574                    JNZ 0x00e0b9a0
00e0b92c  4c8d3d8deb1200          LEA R15,[0xf3a4c0]
00e0b933  4d39fd                  CMP R13,R15
00e0b936  7557                    JNZ 0x00e0b98f
00e0b938  488b3e                  MOV RDI,qword ptr [RSI]
00e0b93b  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e0b93f  31c0                    XOR EAX,EAX
00e0b941  e83adb64ff              CALL 0x00459480
00e0b946  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e0b94e  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0b956  4c8b8c2428080000        MOV R9,qword ptr [RSP + 0x828]
00e0b95e  4c8b9424b0040000        MOV R10,qword ptr [RSP + 0x4b0]
00e0b966  4c8b9c24c0070000        MOV R11,qword ptr [RSP + 0x7c0]
00e0b96e  4c8d256be61100          LEA R12,[0xf29fe0]
00e0b975  4c8d3d840e1800          LEA R15,[0xf8c800]
00e0b97c  4889d9                  MOV RCX,RBX
00e0b97f  4889c3                  MOV RBX,RAX
00e0b982  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0b98a  e960ffffff              JMP 0x00e0b8ef
00e0b98f  4c8d3d6a0e1800          LEA R15,[0xf8c800]
00e0b996  e954ffffff              JMP 0x00e0b8ef
00e0b9a0  4181ffa495a138          CMP R15D,0x38a195a4
00e0b9a7  756f                    JNZ 0x00e0ba18
00e0b9a9  4c8d3d500e1800          LEA R15,[0xf8c800]
00e0b9b0  4d39fd                  CMP R13,R15
00e0b9b3  0f8536ffffff            JNZ 0x00e0b8ef
00e0b9b9  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e0b9c1  48899c24d8060000        MOV qword ptr [RSP + 0x6d8],RBX
00e0b9c9  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0b9d1  488d7fe0                LEA RDI,[RDI + -0x20]
00e0b9d5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0b9de  6690                    NOP
00e0b9e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0b9e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0b9ea  e89c8966ff              CALL 0x0047438b
00e0b9ef  488b6d00                MOV RBP,qword ptr [RBP]
00e0b9f3  4c89f8                  MOV RAX,R15
00e0b9f6  4889f3                  MOV RBX,RSI
00e0b9f9  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0ba01  e8ba8760ff              CALL 0x004141c0
00e0ba06  488b842420030000        MOV RAX,qword ptr [RSP + 0x320]
00e0ba0e  488b8c24d8060000        MOV RCX,qword ptr [RSP + 0x6d8]
00e0ba16  eb5d                    JMP 0x00e0ba75
00e0ba18  4c8d3de10d1800          LEA R15,[0xf8c800]
00e0ba1f  90                      NOP
00e0ba20  e9cafeffff              JMP 0x00e0b8ef
00e0ba25  4c8d3dd40d1800          LEA R15,[0xf8c800]
00e0ba2c  e9befeffff              JMP 0x00e0b8ef
00e0ba31  4c8d2588ea1200          LEA R12,[0xf3a4c0]
00e0ba38  4989cb                  MOV R11,RCX
00e0ba3b  4989da                  MOV R10,RBX
00e0ba3e  6690                    NOP
00e0ba40  e966feffff              JMP 0x00e0b8ab
00e0ba45  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0ba4d  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0ba55  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0ba5d  0f1f00                  NOP dword ptr [RAX]
00e0ba60  e8fb8960ff              CALL 0x00414460
00e0ba65  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0ba6d  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0ba75  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0ba7e  6690                    NOP
00e0ba80  7465                    JZ 0x00e0bae7
00e0ba82  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0ba8a  4c8b02                  MOV R8,qword ptr [RDX]
00e0ba8d  4d85c0                  TEST R8,R8
00e0ba90  744a                    JZ 0x00e0badc
00e0ba92  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0ba9a  752e                    JNZ 0x00e0baca
00e0ba9c  4c8d0d1dea1200          LEA R9,[0xf3a4c0]
00e0baa3  4d39c8                  CMP R8,R9
00e0baa6  7529                    JNZ 0x00e0bad1
00e0baa8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0baac  488b3a                  MOV RDI,qword ptr [RDX]
00e0baaf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0bab3  4889cb                  MOV RBX,RCX
00e0bab6  4889c1                  MOV RCX,RAX
00e0bab9  31c0                    XOR EAX,EAX
00e0babb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0bac0  e8bbd964ff              CALL 0x00459480
00e0bac5  e97bffffff              JMP 0x00e0ba45
00e0baca  4c8d0defe91200          LEA R9,[0xf3a4c0]
00e0bad1  4889c3                  MOV RBX,RAX
00e0bad4  4889c8                  MOV RAX,RCX
00e0bad7  e969ffffff              JMP 0x00e0ba45
00e0badc  4889c3                  MOV RBX,RAX
00e0badf  4889c8                  MOV RAX,RCX
00e0bae2  e95effffff              JMP 0x00e0ba45
00e0bae7  488b9424f0020000        MOV RDX,qword ptr [RSP + 0x2f0]
00e0baef  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0baf7  4c8b8c2428080000        MOV R9,qword ptr [RSP + 0x828]
00e0baff  4c8b9424b0040000        MOV R10,qword ptr [RSP + 0x4b0]
00e0bb07  4c8b9c24c0070000        MOV R11,qword ptr [RSP + 0x7c0]
00e0bb0f  4c8d25cae41100          LEA R12,[0xf29fe0]
00e0bb16  4c8d3de30c1800          LEA R15,[0xf8c800]
00e0bb1d  4889cb                  MOV RBX,RCX
00e0bb20  4889c1                  MOV RCX,RAX
00e0bb23  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0bb2b  e9bffdffff              JMP 0x00e0b8ef
00e0bb30  31c0                    XOR EAX,EAX
00e0bb32  4889c1                  MOV RCX,RAX
00e0bb35  e8268566ff              CALL 0x00474060
00e0bb3a  31c0                    XOR EAX,EAX
00e0bb3c  4889c1                  MOV RCX,RAX
00e0bb3f  90                      NOP
00e0bb40  e81b8566ff              CALL 0x00474060
00e0bb45  4983c010                ADD R8,0x10
00e0bb49  48ffc0                  INC RAX
00e0bb4c  4839d0                  CMP RAX,RDX
00e0bb4f  0f8d21010000            JGE 0x00e0bc76
00e0bb55  4d8b10                  MOV R10,qword ptr [R8]
00e0bb58  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0bb60  4d85d2                  TEST R10,R10
00e0bb63  0f8401010000            JZ 0x00e0bc6a
00e0bb69  4c898424c0070000        MOV qword ptr [RSP + 0x7c0],R8
00e0bb71  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0bb79  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0bb7d  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e0bb81  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0bb88  7567                    JNZ 0x00e0bbf1
00e0bb8a  4c8d1d2fe91200          LEA R11,[0xf3a4c0]
00e0bb91  4d39da                  CMP R10,R11
00e0bb94  754f                    JNZ 0x00e0bbe5
00e0bb96  498b3c24                MOV RDI,qword ptr [R12]
00e0bb9a  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e0bb9f  31c0                    XOR EAX,EAX
00e0bba1  4889d9                  MOV RCX,RBX
00e0bba4  4889f3                  MOV RBX,RSI
00e0bba7  4889d6                  MOV RSI,RDX
00e0bbaa  e8d1d864ff              CALL 0x00459480
00e0bbaf  488b8c2428080000        MOV RCX,qword ptr [RSP + 0x828]
00e0bbb7  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0bbbf  4c8b8424c0070000        MOV R8,qword ptr [RSP + 0x7c0]
00e0bbc7  4c8d0d12e41100          LEA R9,[0xf29fe0]
00e0bbce  4c8d1d2b0c1800          LEA R11,[0xf8c800]
00e0bbd5  4889c6                  MOV RSI,RAX
00e0bbd8  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0bbe0  e960ffffff              JMP 0x00e0bb45
00e0bbe5  4c8d1d140c1800          LEA R11,[0xf8c800]
00e0bbec  e954ffffff              JMP 0x00e0bb45
00e0bbf1  4181fba495a138          CMP R11D,0x38a195a4
00e0bbf8  7564                    JNZ 0x00e0bc5e
00e0bbfa  4c8d1dff0b1800          LEA R11,[0xf8c800]
00e0bc01  4d39da                  CMP R10,R11
00e0bc04  0f853bffffff            JNZ 0x00e0bb45
00e0bc0a  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00e0bc12  4889b424e0060000        MOV qword ptr [RSP + 0x6e0],RSI
00e0bc1a  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0bc22  488d7fe0                LEA RDI,[RDI + -0x20]
00e0bc26  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0bc2b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0bc30  e8568766ff              CALL 0x0047438b
00e0bc35  488b6d00                MOV RBP,qword ptr [RBP]
00e0bc39  4c89d8                  MOV RAX,R11
00e0bc3c  4c89e3                  MOV RBX,R12
00e0bc3f  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0bc47  e8748560ff              CALL 0x004141c0
00e0bc4c  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e0bc54  488b8c24e0060000        MOV RCX,qword ptr [RSP + 0x6e0]
00e0bc5c  eb57                    JMP 0x00e0bcb5
00e0bc5e  4c8d1d9b0b1800          LEA R11,[0xf8c800]
00e0bc65  e9dbfeffff              JMP 0x00e0bb45
00e0bc6a  4c8d1d8f0b1800          LEA R11,[0xf8c800]
00e0bc71  e9cffeffff              JMP 0x00e0bb45
00e0bc76  4c8d0d43e81200          LEA R9,[0xf3a4c0]
00e0bc7d  4989d8                  MOV R8,RBX
00e0bc80  4889f2                  MOV RDX,RSI
00e0bc83  e93dfbffff              JMP 0x00e0b7c5
00e0bc88  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0bc90  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0bc98  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0bca0  e8bb8760ff              CALL 0x00414460
00e0bca5  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0bcad  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0bcb5  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0bcbe  6690                    NOP
00e0bcc0  7463                    JZ 0x00e0bd25
00e0bcc2  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0bcca  4c8b02                  MOV R8,qword ptr [RDX]
00e0bccd  4d85c0                  TEST R8,R8
00e0bcd0  7447                    JZ 0x00e0bd19
00e0bcd2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0bcda  752b                    JNZ 0x00e0bd07
00e0bcdc  4c8d0ddde71200          LEA R9,[0xf3a4c0]
00e0bce3  4d39c8                  CMP R8,R9
00e0bce6  7526                    JNZ 0x00e0bd0e
00e0bce8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0bcec  488b3a                  MOV RDI,qword ptr [RDX]
00e0bcef  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0bcf3  4889cb                  MOV RBX,RCX
00e0bcf6  4889c1                  MOV RCX,RAX
00e0bcf9  31c0                    XOR EAX,EAX
00e0bcfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0bd00  e87bd764ff              CALL 0x00459480
00e0bd05  eb81                    JMP 0x00e0bc88
00e0bd07  4c8d0db2e71200          LEA R9,[0xf3a4c0]
00e0bd0e  4889c3                  MOV RBX,RAX
00e0bd11  4889c8                  MOV RAX,RCX
00e0bd14  e96fffffff              JMP 0x00e0bc88
00e0bd19  4889c3                  MOV RBX,RAX
00e0bd1c  4889c8                  MOV RAX,RCX
00e0bd1f  90                      NOP
00e0bd20  e963ffffff              JMP 0x00e0bc88
00e0bd25  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0bd2d  4c8b8424c0070000        MOV R8,qword ptr [RSP + 0x7c0]
00e0bd35  4c8d0da4e21100          LEA R9,[0xf29fe0]
00e0bd3c  4c8d1dbd0a1800          LEA R11,[0xf8c800]
00e0bd43  4889c3                  MOV RBX,RAX
00e0bd46  4889ce                  MOV RSI,RCX
00e0bd49  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0bd51  488b8c2428080000        MOV RCX,qword ptr [RSP + 0x828]
00e0bd59  e9e7fdffff              JMP 0x00e0bb45
00e0bd5e  4889b424b0020000        MOV qword ptr [RSP + 0x2b0],RSI
00e0bd66  4c89842478060000        MOV qword ptr [RSP + 0x678],R8
00e0bd6e  4889bc24c0020000        MOV qword ptr [RSP + 0x2c0],RDI
00e0bd76  48899c2488060000        MOV qword ptr [RSP + 0x688],RBX
00e0bd7e  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e0bd86  4889942480060000        MOV qword ptr [RSP + 0x680],RDX
00e0bd8e  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0bd93  0f848c000000            JZ 0x00e0be25
00e0bd99  4c8b09                  MOV R9,qword ptr [RCX]
00e0bd9c  4983795000              CMP qword ptr [R9 + 0x50],0x0
00e0bda1  750e                    JNZ 0x00e0bdb1
00e0bda3  440fb68c2407020000      MOVZX R9D,byte ptr [RSP + 0x207]
00e0bdac  e97d000000              JMP 0x00e0be2e
00e0bdb1  488d05080d1200          LEA RAX,[0xf2cac0]
00e0bdb8  e8c36560ff              CALL 0x00412380
00e0bdbd  48c70000000000          MOV qword ptr [RAX],0x0
00e0bdc4  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0bdcc  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0bdd1  0f86e4130000            JBE 0x00e0d1bb
00e0bdd7  4889842448080000        MOV qword ptr [RSP + 0x848],RAX
00e0bddf  488b11                  MOV RDX,qword ptr [RCX]
00e0bde2  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e0bde6  488b5a50                MOV RBX,qword ptr [RDX + 0x50]
00e0bdea  488b5258                MOV RDX,qword ptr [RDX + 0x58]
00e0bdee  488d3d0b0d1200          LEA RDI,[0xf2cb00]
00e0bdf5  4889c6                  MOV RSI,RAX
00e0bdf8  4c89c0                  MOV RAX,R8
00e0bdfb  4889d1                  MOV RCX,RDX
00e0bdfe  6690                    NOP
00e0be00  e8fbf570ff              CALL 0x0051b400
00e0be05  488b942448080000        MOV RDX,qword ptr [RSP + 0x848]
00e0be0d  4c8b02                  MOV R8,qword ptr [RDX]
00e0be10  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0be14  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e0be1c  31c0                    XOR EAX,EAX
00e0be1e  6690                    NOP
00e0be20  e99b100000              JMP 0x00e0cec0
00e0be25  440fb68c2407020000      MOVZX R9D,byte ptr [RSP + 0x207]
00e0be2e  4584c9                  TEST R9B,R9B
00e0be31  7478                    JZ 0x00e0beab
00e0be33  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e0be38  7465                    JZ 0x00e0be9f
00e0be3a  4c8b11                  MOV R10,qword ptr [RCX]
00e0be3d  49837a680a              CMP qword ptr [R10 + 0x68],0xa
00e0be42  754f                    JNZ 0x00e0be93
00e0be44  4d8b5260                MOV R10,qword ptr [R10 + 0x60]
00e0be48  49bb746f6f6c5f63616c    MOV R11,0x6c61635f6c6f6f74
00e0be52  4d391a                  CMP qword ptr [R10],R11
00e0be55  755e                    JNZ 0x00e0beb5
00e0be57  6641817a086c73          CMP word ptr [R10 + 0x8],0x736c
00e0be5e  6690                    NOP
00e0be60  7553                    JNZ 0x00e0beb5
00e0be62  488b8c2480080000        MOV RCX,qword ptr [RSP + 0x880]
00e0be6a  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e0be72  488d0567622300          LEA RAX,[0x10420e0]
00e0be79  31db                    XOR EBX,EBX
00e0be7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0be80  e87b9764ff              CALL 0x00455600
00e0be85  31c9                    XOR ECX,ECX
00e0be87  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e0be8f  31db                    XOR EBX,EBX
00e0be91  eb6d                    JMP 0x00e0bf00
00e0be93  49bb746f6f6c5f63616c    MOV R11,0x6c61635f6c6f6f74
00e0be9d  eb16                    JMP 0x00e0beb5
00e0be9f  49bb746f6f6c5f63616c    MOV R11,0x6c61635f6c6f6f74
00e0bea9  eb0a                    JMP 0x00e0beb5
00e0beab  49bb746f6f6c5f63616c    MOV R11,0x6c61635f6c6f6f74
00e0beb5  4c8bbc2420040000        MOV R15,qword ptr [RSP + 0x420]
00e0bebd  49ffc7                  INC R15
00e0bec0  4889c6                  MOV RSI,RAX
00e0bec3  4889d7                  MOV RDI,RDX
00e0bec6  4c8b8424c0020000        MOV R8,qword ptr [RSP + 0x2c0]
00e0bece  4c8b9424b0020000        MOV R10,qword ptr [RSP + 0x2b0]
00e0bed6  4d89fb                  MOV R11,R15
00e0bed9  4c8ba42478060000        MOV R12,qword ptr [RSP + 0x678]
00e0bee1  4589cd                  MOV R13D,R9D
00e0bee4  4989d9                  MOV R9,RBX
00e0bee7  e947b6ffff              JMP 0x00e07533
00e0beec  498d7001                LEA RSI,[R8 + 0x1]
00e0bef0  4889ca                  MOV RDX,RCX
00e0bef3  4889f1                  MOV RCX,RSI
00e0bef6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0beff  90                      NOP
00e0bf00  48398c2480080000        CMP qword ptr [RSP + 0x880],RCX
00e0bf08  0f8e1c020000            JLE 0x00e0c12a
00e0bf0e  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e0bf16  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00e0bf1e  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00e0bf26  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e0bf2e  488d050b7a1800          LEA RAX,[0xf93940]
00e0bf35  488d9c2480080000        LEA RBX,[RSP + 0x880]
00e0bf3d  0f1f00                  NOP dword ptr [RAX]
00e0bf40  e89ba760ff              CALL 0x004166e0
00e0bf45  84db                    TEST BL,BL
00e0bf47  0f84b8010000            JZ 0x00e0c105
00e0bf4d  488b10                  MOV RDX,qword ptr [RAX]
00e0bf50  4c8b4238                MOV R8,qword ptr [RDX + 0x38]
00e0bf54  4d89c1                  MOV R9,R8
00e0bf57  49f7d8                  NEG R8
00e0bf5a  4c8b5240                MOV R10,qword ptr [RDX + 0x40]
00e0bf5e  6690                    NOP
00e0bf60  4d39c2                  CMP R10,R8
00e0bf63  0f871f0f0000            JA 0x00e0ce88
00e0bf69  440f11bc24a0090000      MOVUPS xmmword ptr [RSP + 0x9a0],XMM15
00e0bf72  440f11bc24a8090000      MOVUPS xmmword ptr [RSP + 0x9a8],XMM15
00e0bf7b  440f11bc24b8090000      MOVUPS xmmword ptr [RSP + 0x9b8],XMM15
00e0bf84  440f11bc24c8090000      MOVUPS xmmword ptr [RSP + 0x9c8],XMM15
00e0bf8d  440f11bc24d8090000      MOVUPS xmmword ptr [RSP + 0x9d8],XMM15
00e0bf96  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e0bf9e  48ffc3                  INC RBX
00e0bfa1  4c8b02                  MOV R8,qword ptr [RDX]
00e0bfa4  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00e0bfa8  4c898424c0090000        MOV qword ptr [RSP + 0x9c0],R8
00e0bfb0  4c899c24c8090000        MOV qword ptr [RSP + 0x9c8],R11
00e0bfb8  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e0bfbc  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00e0bfc0  4c898424d8090000        MOV qword ptr [RSP + 0x9d8],R8
00e0bfc8  4c899c24e0090000        MOV qword ptr [RSP + 0x9e0],R11
00e0bfd0  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e0bfd8  4c898424d0090000        MOV qword ptr [RSP + 0x9d0],R8
00e0bfe0  4c8b5a20                MOV R11,qword ptr [RDX + 0x20]
00e0bfe4  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e0bfe8  4c899c24a0090000        MOV qword ptr [RSP + 0x9a0],R11
00e0bff0  48899424a8090000        MOV qword ptr [RSP + 0x9a8],RDX
00e0bff8  4c898c24b0090000        MOV qword ptr [RSP + 0x9b0],R9
00e0c000  4c899424b8090000        MOV qword ptr [RSP + 0x9b8],R10
00e0c008  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e0c010  4839d9                  CMP RCX,RBX
00e0c013  720a                    JC 0x00e0c01f
00e0c015  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00e0c01d  eb21                    JMP 0x00e0c040
00e0c01f  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00e0c027  bf01000000              MOV EDI,0x1
00e0c02c  488d35ad602300          LEA RSI,[0x10420e0]
00e0c033  e8a89664ff              CALL 0x004556e0
00e0c038  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e0c040  488d14db                LEA RDX,[RBX + RBX*0x8]
00e0c044  488d34d0                LEA RSI,[RAX + RDX*0x8]
00e0c048  488d76b8                LEA RSI,[RSI + -0x48]
00e0c04c  833d8dd5480100          CMP dword ptr [0x022995e0],0x0
00e0c053  745f                    JZ 0x00e0c0b4
00e0c055  48899424b0040000        MOV qword ptr [RSP + 0x4b0],RDX
00e0c05d  48898424b8070000        MOV qword ptr [RSP + 0x7b8],RAX
00e0c065  48899c2478040000        MOV qword ptr [RSP + 0x478],RBX
00e0c06d  48898c2470040000        MOV qword ptr [RSP + 0x470],RCX
00e0c075  488d0564602300          LEA RAX,[0x10420e0]
00e0c07c  4889f3                  MOV RBX,RSI
00e0c07f  488d8c24a0090000        LEA RCX,[RSP + 0x9a0]
00e0c087  e894ca60ff              CALL 0x00418b20
00e0c08c  488b8424b8070000        MOV RAX,qword ptr [RSP + 0x7b8]
00e0c094  488b8c2470040000        MOV RCX,qword ptr [RSP + 0x470]
00e0c09c  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0c0a4  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00e0c0ac  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e0c0b4  488d34d0                LEA RSI,[RAX + RDX*0x8]
00e0c0b8  488d76c0                LEA RSI,[RSI + -0x40]
00e0c0bc  488d3cd0                LEA RDI,[RAX + RDX*0x8]
00e0c0c0  488d7fe0                LEA RDI,[RDI + -0x20]
00e0c0c4  4c8b8c24a0090000        MOV R9,qword ptr [RSP + 0x9a0]
00e0c0cc  4c894cd0b8              MOV qword ptr [RAX + RDX*0x8 + -0x48],R9
00e0c0d1  0f108424a8090000        MOVUPS XMM0,xmmword ptr [RSP + 0x9a8]
00e0c0d9  0f1106                  MOVUPS xmmword ptr [RSI],XMM0
00e0c0dc  0f108424b8090000        MOVUPS XMM0,xmmword ptr [RSP + 0x9b8]
00e0c0e4  0f114610                MOVUPS xmmword ptr [RSI + 0x10],XMM0
00e0c0e8  0f108424c8090000        MOVUPS XMM0,xmmword ptr [RSP + 0x9c8]
00e0c0f0  0f1107                  MOVUPS xmmword ptr [RDI],XMM0
00e0c0f3  0f108424d8090000        MOVUPS XMM0,xmmword ptr [RSP + 0x9d8]
00e0c0fb  0f114710                MOVUPS xmmword ptr [RDI + 0x10],XMM0
00e0c0ff  90                      NOP
00e0c100  e9e7fdffff              JMP 0x00e0beec
00e0c105  4c8b842490030000        MOV R8,qword ptr [RSP + 0x390]
00e0c10d  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e0c115  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e0c11d  488b842420060000        MOV RAX,qword ptr [RSP + 0x620]
00e0c125  e9c2fdffff              JMP 0x00e0beec
00e0c12a  4889d1                  MOV RCX,RDX
00e0c12d  e88e3c60ff              CALL 0x0040fdc0
00e0c132  4889c3                  MOV RBX,RAX
00e0c135  488d0584091200          LEA RAX,[0xf2cac0]
00e0c13c  0f1f4000                NOP dword ptr [RAX]
00e0c140  e81b5b71ff              CALL 0x00521c60
00e0c145  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00e0c14d  488d7ff0                LEA RDI,[RDI + -0x10]
00e0c151  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0c15a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0c160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c165  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c16a  e8178266ff              CALL 0x00474386
00e0c16f  488b6d00                MOV RBP,qword ptr [RBP]
00e0c173  488d1584ae2e00          LEA RDX,[0x10f6ffe]
00e0c17a  48899424480a0000        MOV qword ptr [RSP + 0xa48],RDX
00e0c182  48c78424500a000009000000  MOV qword ptr [RSP + 0xa50],0x9
00e0c18e  48898424900a0000        MOV qword ptr [RSP + 0xa90],RAX
00e0c196  48899c24980a0000        MOV qword ptr [RSP + 0xa98],RBX
00e0c19e  48898c24a00a0000        MOV qword ptr [RSP + 0xaa0],RCX
00e0c1a6  488b35d3a74301          MOV RSI,qword ptr [0x02246980]
00e0c1ad  4889b42478070000        MOV qword ptr [RSP + 0x778],RSI
00e0c1b5  488b3dcca74301          MOV RDI,qword ptr [0x02246988]
00e0c1bc  4889bc2448040000        MOV qword ptr [RSP + 0x448],RDI
00e0c1c4  4c8b05c5a74301          MOV R8,qword ptr [0x02246990]
00e0c1cb  4c89842450040000        MOV qword ptr [RSP + 0x450],R8
00e0c1d3  488dbc24c80f0000        LEA RDI,[RSP + 0xfc8]
00e0c1db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0c1e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c1e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c1ea  e8098166ff              CALL 0x004742f8
00e0c1ef  488b6d00                MOV RBP,qword ptr [RBP]
00e0c1f3  e868aff0ff              CALL 0x00d17160
00e0c1f8  488dbc24c80f0000        LEA RDI,[RSP + 0xfc8]
00e0c200  4889e6                  MOV RSI,RSP
00e0c203  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c208  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c20d  e86e8366ff              CALL 0x00474580
00e0c212  488b6d00                MOV RBP,qword ptr [RBP]
00e0c216  488dbc24c80d0000        LEA RDI,[RSP + 0xdc8]
00e0c21e  488db424c80f0000        LEA RSI,[RSP + 0xfc8]
00e0c226  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c22b  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c230  e84b8366ff              CALL 0x00474580
00e0c235  488b6d00                MOV RBP,qword ptr [RBP]
00e0c239  4885c0                  TEST RAX,RAX
00e0c23c  741a                    JZ 0x00e0c258
00e0c23e  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e0c246  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e0c24e  488b9c2478070000        MOV RBX,qword ptr [RSP + 0x778]
00e0c256  eb34                    JMP 0x00e0c28c
00e0c258  488b8c24400f0000        MOV RCX,qword ptr [RSP + 0xf40]
00e0c260  4885c9                  TEST RCX,RCX
00e0c263  7412                    JZ 0x00e0c277
00e0c265  488b9424480f0000        MOV RDX,qword ptr [RSP + 0xf48]
00e0c26d  488b9c24380f0000        MOV RBX,qword ptr [RSP + 0xf38]
00e0c275  eb15                    JMP 0x00e0c28c
00e0c277  488b1d02a74301          MOV RBX,qword ptr [0x02246980]
00e0c27e  488b0d03a74301          MOV RCX,qword ptr [0x02246988]
00e0c285  488b1504a74301          MOV RDX,qword ptr [0x02246990]
00e0c28c  4889942450040000        MOV qword ptr [RSP + 0x450],RDX
00e0c294  48898c2448040000        MOV qword ptr [RSP + 0x448],RCX
00e0c29c  48899c2478070000        MOV qword ptr [RSP + 0x778],RBX
00e0c2a4  488d05b55e1400          LEA RAX,[0xf52160]
00e0c2ab  e8d06060ff              CALL 0x00412380
00e0c2b0  833d29d3480100          CMP dword ptr [0x022995e0],0x0
00e0c2b7  7427                    JZ 0x00e0c2e0
00e0c2b9  48898424b0070000        MOV qword ptr [RSP + 0x7b0],RAX
00e0c2c1  4889c3                  MOV RBX,RAX
00e0c2c4  488d8c24480a0000        LEA RCX,[RSP + 0xa48]
00e0c2cc  488d054dbe2500          LEA RAX,[0x1068120]
00e0c2d3  e848c860ff              CALL 0x00418b20
00e0c2d8  488b8424b0070000        MOV RAX,qword ptr [RSP + 0x7b0]
00e0c2e0  4889c7                  MOV RDI,RAX
00e0c2e3  488db424480a0000        LEA RSI,[RSP + 0xa48]
00e0c2eb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c2f0  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c2f5  e8e48366ff              CALL 0x004746de
00e0c2fa  488b6d00                MOV RBP,qword ptr [RBP]
00e0c2fe  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e0c306  4c8b5a78                MOV R11,qword ptr [RDX + 0x78]
00e0c30a  4c8ba280000000          MOV R12,qword ptr [RDX + 0x80]
00e0c311  4d8b5b40                MOV R11,qword ptr [R11 + 0x40]
00e0c315  4c8bac2478070000        MOV R13,qword ptr [RSP + 0x778]
00e0c31d  4c892c24                MOV qword ptr [RSP],R13
00e0c321  4c8bac2448040000        MOV R13,qword ptr [RSP + 0x448]
00e0c329  4c896c2408              MOV qword ptr [RSP + 0x8],R13
00e0c32e  4c8bac2450040000        MOV R13,qword ptr [RSP + 0x450]
00e0c336  4c896c2410              MOV qword ptr [RSP + 0x10],R13
00e0c33b  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0c343  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0c34b  4889c7                  MOV RDI,RAX
00e0c34e  be01000000              MOV ESI,0x1
00e0c353  4989f0                  MOV R8,RSI
00e0c356  4c8d0de2972e00          LEA R9,[0x10f5b3f]
00e0c35d  41ba08000000            MOV R10D,0x8
00e0c363  4c89e0                  MOV RAX,R12
00e0c366  41ffd3                  CALL R11
00e0c369  4889842470070000        MOV qword ptr [RSP + 0x770],RAX
00e0c371  48899c2440040000        MOV qword ptr [RSP + 0x440],RBX
00e0c379  488d05a0a52400          LEA RAX,[0x1056920]
00e0c380  e8fb5f60ff              CALL 0x00412380
00e0c385  4889842498060000        MOV qword ptr [RSP + 0x698],RAX
00e0c38d  488d05cc5d1400          LEA RAX,[0xf52160]
00e0c394  e8e75f60ff              CALL 0x00412380
00e0c399  833d40d2480100          CMP dword ptr [0x022995e0],0x0
00e0c3a0  742b                    JZ 0x00e0c3cd
00e0c3a2  48898424a8070000        MOV qword ptr [RSP + 0x7a8],RAX
00e0c3aa  4889c3                  MOV RBX,RAX
00e0c3ad  488d8c24480a0000        LEA RCX,[RSP + 0xa48]
00e0c3b5  488d0564bd2500          LEA RAX,[0x1068120]
00e0c3bc  0f1f4000                NOP dword ptr [RAX]
00e0c3c0  e85bc760ff              CALL 0x00418b20
00e0c3c5  488b8424a8070000        MOV RAX,qword ptr [RSP + 0x7a8]
00e0c3cd  4889c7                  MOV RDI,RAX
00e0c3d0  488db424480a0000        LEA RSI,[RSP + 0xa48]
00e0c3d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e0c3e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0c3e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0c3ea  e8ef8266ff              CALL 0x004746de
00e0c3ef  488b6d00                MOV RBP,qword ptr [RBP]
00e0c3f3  488b8c2498060000        MOV RCX,qword ptr [RSP + 0x698]
00e0c3fb  48c7414801000000        MOV qword ptr [RCX + 0x48],0x1
00e0c403  48c7415001000000        MOV qword ptr [RCX + 0x50],0x1
00e0c40b  833dced1480100          CMP dword ptr [0x022995e0],0x0
00e0c412  7410                    JZ 0x00e0c424
00e0c414  e8a77866ff              CALL 0x00473cc0
00e0c419  498903                  MOV qword ptr [R11],RAX
00e0c41c  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00e0c420  49895308                MOV qword ptr [R11 + 0x8],RDX
00e0c424  48894140                MOV qword ptr [RCX + 0x40],RAX
00e0c428  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e0c430  4885d2                  TEST RDX,RDX
00e0c433  7410                    JZ 0x00e0c445
00e0c435  488bb42470070000        MOV RSI,qword ptr [RSP + 0x770]
00e0c43d  0f1f00                  NOP dword ptr [RAX]
00e0c440  e99a000000              JMP 0x00e0c4df
00e0c445  488bb42470070000        MOV RSI,qword ptr [RSP + 0x770]
00e0c44d  4885f6                  TEST RSI,RSI
00e0c450  0f8489000000            JZ 0x00e0c4df
00e0c456  488b7e28                MOV RDI,qword ptr [RSI + 0x28]
00e0c45a  4c8b4620                MOV R8,qword ptr [RSI + 0x20]
00e0c45e  48897908                MOV qword ptr [RCX + 0x8],RDI
00e0c462  833d77d1480100          CMP dword ptr [0x022995e0],0x0
00e0c469  740f                    JZ 0x00e0c47a
00e0c46b  e8507866ff              CALL 0x00473cc0
00e0c470  4d8903                  MOV qword ptr [R11],R8
00e0c473  488b39                  MOV RDI,qword ptr [RCX]
00e0c476  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0c47a  4c8901                  MOV qword ptr [RCX],R8
00e0c47d  488b7e48                MOV RDI,qword ptr [RSI + 0x48]
00e0c481  4c8b4640                MOV R8,qword ptr [RSI + 0x40]
00e0c485  48897918                MOV qword ptr [RCX + 0x18],RDI
00e0c489  833d50d1480100          CMP dword ptr [0x022995e0],0x0
00e0c490  7410                    JZ 0x00e0c4a2
00e0c492  e8297866ff              CALL 0x00473cc0
00e0c497  4d8903                  MOV qword ptr [R11],R8
00e0c49a  488b7910                MOV RDI,qword ptr [RCX + 0x10]
00e0c49e  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0c4a2  4c894110                MOV qword ptr [RCX + 0x10],R8
00e0c4a6  488b7e58                MOV RDI,qword ptr [RSI + 0x58]
00e0c4aa  4c8b4660                MOV R8,qword ptr [RSI + 0x60]
00e0c4ae  4c8b4e50                MOV R9,qword ptr [RSI + 0x50]
00e0c4b2  48897928                MOV qword ptr [RCX + 0x28],RDI
00e0c4b6  4c894130                MOV qword ptr [RCX + 0x30],R8
00e0c4ba  833d1fd1480100          CMP dword ptr [0x022995e0],0x0
00e0c4c1  7410                    JZ 0x00e0c4d3
00e0c4c3  e8f87766ff              CALL 0x00473cc0
00e0c4c8  4d890b                  MOV qword ptr [R11],R9
00e0c4cb  488b7920                MOV RDI,qword ptr [RCX + 0x20]
00e0c4cf  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0c4d3  4c894920                MOV qword ptr [RCX + 0x20],R9
00e0c4d7  488b7e78                MOV RDI,qword ptr [RSI + 0x78]
00e0c4db  48897938                MOV qword ptr [RCX + 0x38],RDI
00e0c4df  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c4e7  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c4ef  e8ccaff0ff              CALL 0x00d174c0
00e0c4f4  84c0                    TEST AL,AL
00e0c4f6  740d                    JZ 0x00e0c505
00e0c4f8  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e0c500  4885d2                  TEST RDX,RDX
00e0c503  eb40                    JMP 0x00e0c545
00e0c505  488b942438130000        MOV RDX,qword ptr [RSP + 0x1338]
00e0c50d  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e0c514  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c51c  488d1d65302f00          LEA RBX,[0x10ff588]
00e0c523  b911000000              MOV ECX,0x11
00e0c528  488d3db19b1000          LEA RDI,[0xf160e0]
00e0c52f  488bb42498060000        MOV RSI,qword ptr [RSP + 0x698]
00e0c537  41ffd0                  CALL R8
00e0c53a  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00e0c542  4885d2                  TEST RDX,RDX
00e0c545  0f85e0060000            JNZ 0x00e0cc2b
00e0c54b  488b942470070000        MOV RDX,qword ptr [RSP + 0x770]
00e0c553  4885d2                  TEST RDX,RDX
00e0c556  0f84cf060000            JZ 0x00e0cc2b
00e0c55c  48837a2805              CMP qword ptr [RDX + 0x28],0x5
00e0c561  0f85c4060000            JNZ 0x00e0cc2b
00e0c567  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00e0c56b  813e424c4f43            CMP dword ptr [RSI],0x434f4c42
00e0c571  0f85b4060000            JNZ 0x00e0cc2b
00e0c577  807e044b                CMP byte ptr [RSI + 0x4],0x4b
00e0c57b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0c580  0f85a5060000            JNZ 0x00e0cc2b
00e0c586  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e0c58a  48898c2438040000        MOV qword ptr [RSP + 0x438],RCX
00e0c592  488b7240                MOV RSI,qword ptr [RDX + 0x40]
00e0c596  4889b42468070000        MOV qword ptr [RSP + 0x768],RSI
00e0c59e  488b7a38                MOV RDI,qword ptr [RDX + 0x38]
00e0c5a2  4889bc24b0040000        MOV qword ptr [RSP + 0x4b0],RDI
00e0c5aa  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00e0c5ae  4889942400080000        MOV qword ptr [RSP + 0x800],RDX
00e0c5b6  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c5be  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c5c6  e8f5aef0ff              CALL 0x00d174c0
00e0c5cb  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0c5d3  4885c9                  TEST RCX,RCX
00e0c5d6  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00e0c5de  480f45d1                CMOVNZ RDX,RCX
00e0c5e2  4889942438040000        MOV qword ptr [RSP + 0x438],RDX
00e0c5ea  488b8c2468070000        MOV RCX,qword ptr [RSP + 0x768]
00e0c5f2  488bb42400080000        MOV RSI,qword ptr [RSP + 0x800]
00e0c5fa  480f45ce                CMOVNZ RCX,RSI
00e0c5fe  48898c2468070000        MOV qword ptr [RSP + 0x768],RCX
00e0c606  84c0                    TEST AL,AL
00e0c608  0f850b020000            JNZ 0x00e0c819
00e0c60e  31c0                    XOR EAX,EAX
00e0c610  bb0a000000              MOV EBX,0xa
00e0c615  e8460b68ff              CALL 0x0048d160
00e0c61a  e8013760ff              CALL 0x0040fd20
00e0c61f  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0c627  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0c62e  488d1dc3392e00          LEA RBX,[0x10efff8]
00e0c635  488d3d84de1200          LEA RDI,[0xf3a4c0]
00e0c63c  4889c6                  MOV RSI,RAX
00e0c63f  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c647  b906000000              MOV ECX,0x6
00e0c64c  ffd2                    CALL RDX
00e0c64e  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e0c656  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00e0c65e  6690                    NOP
00e0c660  e8bb3660ff              CALL 0x0040fd20
00e0c665  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0c66d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0c674  488d1d56282e00          LEA RBX,[0x10eeed1]
00e0c67b  488d3d3ede1200          LEA RDI,[0xf3a4c0]
00e0c682  4889c6                  MOV RSI,RAX
00e0c685  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c68d  b905000000              MOV ECX,0x5
00e0c692  ffd2                    CALL RDX
00e0c694  488b842468070000        MOV RAX,qword ptr [RSP + 0x768]
00e0c69c  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e0c6a4  e8773660ff              CALL 0x0040fd20
00e0c6a9  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0c6b1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0c6b8  488d1d88a22e00          LEA RBX,[0x10f6947]
00e0c6bf  488d3dfadd1200          LEA RDI,[0xf3a4c0]
00e0c6c6  4889c6                  MOV RSI,RAX
00e0c6c9  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c6d1  b909000000              MOV ECX,0x9
00e0c6d6  ffd2                    CALL RDX
00e0c6d8  488b842488060000        MOV RAX,qword ptr [RSP + 0x688]
00e0c6e0  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e0c6e8  e8333660ff              CALL 0x0040fd20
00e0c6ed  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0c6f5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0c6fc  488d1d4b352f00          LEA RBX,[0x10ffc4e]
00e0c703  488d3db6dd1200          LEA RDI,[0xf3a4c0]
00e0c70a  4889c6                  MOV RSI,RAX
00e0c70d  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c715  b911000000              MOV ECX,0x11
00e0c71a  ffd2                    CALL RDX
00e0c71c  488bbc24d8110000        MOV RDI,qword ptr [RSP + 0x11d8]
00e0c724  488bb424e0110000        MOV RSI,qword ptr [RSP + 0x11e0]
00e0c72c  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0c734  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0c73c  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0c744  4c8b842478060000        MOV R8,qword ptr [RSP + 0x678]
00e0c74c  4c8b8c24b0020000        MOV R9,qword ptr [RSP + 0x2b0]
00e0c754  e8278d0100              CALL 0x00e25480
00e0c759  488b842418070000        MOV RAX,qword ptr [RSP + 0x718]
00e0c761  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e0c769  e8b23560ff              CALL 0x0040fd20
00e0c76e  488b8c2438130000        MOV RCX,qword ptr [RSP + 0x1338]
00e0c776  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0c77d  488d1da3932e00          LEA RBX,[0x10f5b27]
00e0c784  488d3d35dd1200          LEA RDI,[0xf3a4c0]
00e0c78b  4889c6                  MOV RSI,RAX
00e0c78e  488b842440130000        MOV RAX,qword ptr [RSP + 0x1340]
00e0c796  b908000000              MOV ECX,0x8
00e0c79b  ffd2                    CALL RDX
00e0c79d  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c7a5  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c7ad  e8aef1f0ff              CALL 0x00d1b960
00e0c7b2  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e0c7ba  488b9c2438130000        MOV RBX,qword ptr [RSP + 0x1338]
00e0c7c2  488b8c2440130000        MOV RCX,qword ptr [RSP + 0x1340]
00e0c7ca  488b842430130000        MOV RAX,qword ptr [RSP + 0x1330]
00e0c7d2  e8a9cb0000              CALL 0x00e19380
00e0c7d7  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e0c7e0  e83b3560ff              CALL 0x0040fd20
00e0c7e5  488d0dd4dc1200          LEA RCX,[0xf3a4c0]
00e0c7ec  48898c2450080000        MOV qword ptr [RSP + 0x850],RCX
00e0c7f4  4889842458080000        MOV qword ptr [RSP + 0x858],RAX
00e0c7fc  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0c804  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e0c80c  bf01000000              MOV EDI,0x1
00e0c811  4889f9                  MOV RCX,RDI
00e0c814  e82781ccff              CALL 0x00ad4940
00e0c819  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c821  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c829  e8b2b5f0ff              CALL 0x00d17de0
00e0c82e  4885db                  TEST RBX,RBX
00e0c831  7508                    JNZ 0x00e0c83b
00e0c833  31c9                    XOR ECX,ECX
00e0c835  31db                    XOR EBX,EBX
00e0c837  31c0                    XOR EAX,EAX
00e0c839  eb5d                    JMP 0x00e0c898
00e0c83b  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c843  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c84b  e890b5f0ff              CALL 0x00d17de0
00e0c850  4889d9                  MOV RCX,RBX
00e0c853  4889c3                  MOV RBX,RAX
00e0c856  488d842478050000        LEA RAX,[RSP + 0x578]
00e0c85e  6690                    NOP
00e0c860  e85bd164ff              CALL 0x004599c0
00e0c865  e836eb71ff              CALL 0x0052b3a0
00e0c86a  84c0                    TEST AL,AL
00e0c86c  7508                    JNZ 0x00e0c876
00e0c86e  31c9                    XOR ECX,ECX
00e0c870  31db                    XOR EBX,EBX
00e0c872  31c0                    XOR EAX,EAX
00e0c874  eb22                    JMP 0x00e0c898
00e0c876  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c87e  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c886  e855b5f0ff              CALL 0x00d17de0
00e0c88b  4889d9                  MOV RCX,RBX
00e0c88e  4889c3                  MOV RBX,RAX
00e0c891  31c0                    XOR EAX,EAX
00e0c893  e828d164ff              CALL 0x004599c0
00e0c898  48898c2480030000        MOV qword ptr [RSP + 0x380],RCX
00e0c8a0  48899c2458030000        MOV qword ptr [RSP + 0x358],RBX
00e0c8a8  4889842410070000        MOV qword ptr [RSP + 0x710],RAX
00e0c8b0  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c8b8  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c8c0  e8fbb5f0ff              CALL 0x00d17ec0
00e0c8c5  4885db                  TEST RBX,RBX
00e0c8c8  7508                    JNZ 0x00e0c8d2
00e0c8ca  31c9                    XOR ECX,ECX
00e0c8cc  31db                    XOR EBX,EBX
00e0c8ce  31c0                    XOR EAX,EAX
00e0c8d0  eb22                    JMP 0x00e0c8f4
00e0c8d2  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c8da  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c8e2  e8d9b5f0ff              CALL 0x00d17ec0
00e0c8e7  4889d9                  MOV RCX,RBX
00e0c8ea  4889c3                  MOV RBX,RAX
00e0c8ed  31c0                    XOR EAX,EAX
00e0c8ef  e8ccd064ff              CALL 0x004599c0
00e0c8f4  48898c2418040000        MOV qword ptr [RSP + 0x418],RCX
00e0c8fc  48899c24f0030000        MOV qword ptr [RSP + 0x3f0],RBX
00e0c904  4889842448070000        MOV qword ptr [RSP + 0x748],RAX
00e0c90c  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c914  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c91c  0f1f4000                NOP dword ptr [RAX]
00e0c920  e83bb0f0ff              CALL 0x00d17960
00e0c925  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0c92d  48899c24b0040000        MOV qword ptr [RSP + 0x4b0],RBX
00e0c935  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c93d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c945  e8d6dbf0ff              CALL 0x00d1a520
00e0c94a  48898424a8040000        MOV qword ptr [RSP + 0x4a8],RAX
00e0c952  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c95a  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c962  e879dff0ff              CALL 0x00d1a8e0
00e0c967  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e0c96f  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c977  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c97f  90                      NOP
00e0c980  e89bdbf0ff              CALL 0x00d1a520
00e0c985  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0c98d  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c995  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c99d  0f1f00                  NOP dword ptr [RAX]
00e0c9a0  e83bdff0ff              CALL 0x00d1a8e0
00e0c9a5  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e0c9ad  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c9b5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c9bd  0f1f00                  NOP dword ptr [RAX]
00e0c9c0  e81bdcf0ff              CALL 0x00d1a5e0
00e0c9c5  4889842488040000        MOV qword ptr [RSP + 0x488],RAX
00e0c9cd  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c9d5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c9dd  0f1f00                  NOP dword ptr [RAX]
00e0c9e0  e83bdbf0ff              CALL 0x00d1a520
00e0c9e5  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00e0c9ed  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0c9f5  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0c9fd  0f1f00                  NOP dword ptr [RAX]
00e0ca00  e8dbdbf0ff              CALL 0x00d1a5e0
00e0ca05  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00e0ca0d  488dbc24280d0000        LEA RDI,[RSP + 0xd28]
00e0ca15  488d7fe0                LEA RDI,[RDI + -0x20]
00e0ca19  0f1f8000000000          NOP dword ptr [RAX]
00e0ca20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0ca25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0ca2a  e8457966ff              CALL 0x00474374
00e0ca2f  488b6d00                MOV RBP,qword ptr [RBP]
00e0ca33  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0ca3b  48898c24580d0000        MOV qword ptr [RSP + 0xd58],RCX
00e0ca43  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0ca4b  48898c24600d0000        MOV qword ptr [RSP + 0xd60],RCX
00e0ca53  488d05c6f51400          LEA RAX,[0xf5c020]
00e0ca5a  e8215960ff              CALL 0x00412380
00e0ca5f  48898424a0070000        MOV qword ptr [RSP + 0x7a0],RAX
00e0ca67  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00e0ca6f  488b842468070000        MOV RAX,qword ptr [RSP + 0x768]
00e0ca77  e8a43260ff              CALL 0x0040fd20
00e0ca7c  488d0d3dda1200          LEA RCX,[0xf3a4c0]
00e0ca83  488b9424a0070000        MOV RDX,qword ptr [RSP + 0x7a0]
00e0ca8b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e0ca8f  488bb42498040000        MOV RSI,qword ptr [RSP + 0x498]
00e0ca97  488bbc2490040000        MOV RDI,qword ptr [RSP + 0x490]
00e0ca9f  4801fe                  ADD RSI,RDI
00e0caa2  488bbc2480040000        MOV RDI,qword ptr [RSP + 0x480]
00e0caaa  4c8b842478040000        MOV R8,qword ptr [RSP + 0x478]
00e0cab2  4c29c7                  SUB RDI,R8
00e0cab5  833d24cb480100          CMP dword ptr [0x022995e0],0x0
00e0cabc  7412                    JZ 0x00e0cad0
00e0cabe  6690                    NOP
00e0cac0  e8fb7166ff              CALL 0x00473cc0
00e0cac5  498903                  MOV qword ptr [R11],RAX
00e0cac8  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e0cacc  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e0cad0  4889b424b0040000        MOV qword ptr [RSP + 0x4b0],RSI
00e0cad8  4889bc2498040000        MOV qword ptr [RSP + 0x498],RDI
00e0cae0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e0cae4  48c742680e000000        MOV qword ptr [RDX + 0x68],0xe
00e0caec  833dedca480100          CMP dword ptr [0x022995e0],0x0
00e0caf3  740c                    JZ 0x00e0cb01
00e0caf5  488b5a60                MOV RBX,qword ptr [RDX + 0x60]
00e0caf9  e8a27166ff              CALL 0x00473ca0
00e0cafe  49891b                  MOV qword ptr [R11],RBX
00e0cb01  488d0d83f22e00          LEA RCX,[0x10fbd8b]
00e0cb08  48894a60                MOV qword ptr [RDX + 0x60],RCX
00e0cb0c  48899424280d0000        MOV qword ptr [RSP + 0xd28],RDX
00e0cb14  48c78424300d000001000000  MOV qword ptr [RSP + 0xd30],0x1
00e0cb20  48c78424380d000001000000  MOV qword ptr [RSP + 0xd38],0x1
00e0cb2c  488d05ad982400          LEA RAX,[0x10563e0]
00e0cb33  e8485860ff              CALL 0x00412380
00e0cb38  488b8c24a8040000        MOV RCX,qword ptr [RSP + 0x4a8]
00e0cb40  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0cb44  488b8c24a0040000        MOV RCX,qword ptr [RSP + 0x4a0]
00e0cb4c  488908                  MOV qword ptr [RAX],RCX
00e0cb4f  488b8c24b0040000        MOV RCX,qword ptr [RSP + 0x4b0]
00e0cb57  48894810                MOV qword ptr [RAX + 0x10],RCX
00e0cb5b  488b8c2488040000        MOV RCX,qword ptr [RSP + 0x488]
00e0cb63  48894818                MOV qword ptr [RAX + 0x18],RCX
00e0cb67  488b8c2498040000        MOV RCX,qword ptr [RSP + 0x498]
00e0cb6f  48894820                MOV qword ptr [RAX + 0x20],RCX
00e0cb73  48898424780d0000        MOV qword ptr [RSP + 0xd78],RAX
00e0cb7b  488b8c2410070000        MOV RCX,qword ptr [RSP + 0x710]
00e0cb83  48898c24800d0000        MOV qword ptr [RSP + 0xd80],RCX
00e0cb8b  488b8c2458030000        MOV RCX,qword ptr [RSP + 0x358]
00e0cb93  48898c24880d0000        MOV qword ptr [RSP + 0xd88],RCX
00e0cb9b  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00e0cba3  48898c24900d0000        MOV qword ptr [RSP + 0xd90],RCX
00e0cbab  488b8c2448070000        MOV RCX,qword ptr [RSP + 0x748]
00e0cbb3  48898c24980d0000        MOV qword ptr [RSP + 0xd98],RCX
00e0cbbb  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00e0cbc3  48898c24a00d0000        MOV qword ptr [RSP + 0xda0],RCX
00e0cbcb  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e0cbd3  48898c24a80d0000        MOV qword ptr [RSP + 0xda8],RCX
00e0cbdb  488d05beac2800          LEA RAX,[0x10978a0]
00e0cbe2  488d9c24280d0000        LEA RBX,[RSP + 0xd28]
00e0cbea  e8d12e60ff              CALL 0x0040fac0
00e0cbef  4889c3                  MOV RBX,RAX
00e0cbf2  488d05a7ac2800          LEA RAX,[0x10978a0]
00e0cbf9  e8625071ff              CALL 0x00521c60
00e0cbfe  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00e0cc06  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e0cc0e  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00e0cc16  0fb6942406020000        MOVZX EDX,byte ptr [RSP + 0x206]
00e0cc1e  6690                    NOP
00e0cc20  84d2                    TEST DL,DL
00e0cc22  7449                    JZ 0x00e0cc6d
00e0cc24  31d2                    XOR EDX,EDX
00e0cc26  e9f9010000              JMP 0x00e0ce24
00e0cc2b  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0cc33  488b942480060000        MOV RDX,qword ptr [RSP + 0x680]
00e0cc3b  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e0cc43  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00e0cc4b  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e0cc53  4c8b842478060000        MOV R8,qword ptr [RSP + 0x678]
00e0cc5b  49bb746f6f6c5f63616c    MOV R11,0x6c61635f6c6f6f74
00e0cc65  4531c9                  XOR R9D,R9D
00e0cc68  e948f2ffff              JMP 0x00e0beb5
00e0cc6d  488d05ac932500          LEA RAX,[0x1066020]
00e0cc74  e8075760ff              CALL 0x00412380
00e0cc79  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e0cc81  48894838                MOV qword ptr [RAX + 0x38],RCX
00e0cc85  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00e0cc8d  48895040                MOV qword ptr [RAX + 0x40],RDX
00e0cc91  833d48c9480100          CMP dword ptr [0x022995e0],0x0
00e0cc98  750a                    JNZ 0x00e0cca4
00e0cc9a  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e0cca2  eb10                    JMP 0x00e0ccb4
00e0cca4  e8f76f66ff              CALL 0x00473ca0
00e0cca9  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e0ccb1  498913                  MOV qword ptr [R11],RDX
00e0ccb4  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0ccb8  488bb42430130000        MOV RSI,qword ptr [RSP + 0x1330]
00e0ccc0  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00e0ccc4  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0cccc  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0ccd4  4889c7                  MOV RDI,RAX
00e0ccd7  4c89c0                  MOV RAX,R8
00e0ccda  e80142f2ff              CALL 0x00d30ee0
00e0ccdf  488d05ba041400          LEA RAX,[0xf4d1a0]
00e0cce6  e8955660ff              CALL 0x00412380
00e0cceb  4889842498070000        MOV qword ptr [RSP + 0x798],RAX
00e0ccf3  c7005b444f4e            MOV dword ptr [RAX],0x4e4f445b
00e0ccf9  66c74004455d            MOV word ptr [RAX + 0x4],0x5d45
00e0ccff  488d051a932500          LEA RAX,[0x1066020]
00e0cd06  e8755660ff              CALL 0x00412380
00e0cd0b  48c7403806000000        MOV qword ptr [RAX + 0x38],0x6
00e0cd13  48c7404006000000        MOV qword ptr [RAX + 0x40],0x6
00e0cd1b  833dbec8480100          CMP dword ptr [0x022995e0],0x0
00e0cd22  750a                    JNZ 0x00e0cd2e
00e0cd24  488b942498070000        MOV RDX,qword ptr [RSP + 0x798]
00e0cd2c  eb10                    JMP 0x00e0cd3e
00e0cd2e  e86d6f66ff              CALL 0x00473ca0
00e0cd33  488b942498070000        MOV RDX,qword ptr [RSP + 0x798]
00e0cd3b  498913                  MOV qword ptr [R11],RDX
00e0cd3e  48895030                MOV qword ptr [RAX + 0x30],RDX
00e0cd42  488b942430130000        MOV RDX,qword ptr [RSP + 0x1330]
00e0cd4a  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e0cd4e  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0cd56  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0cd5e  4889c7                  MOV RDI,RAX
00e0cd61  4889d0                  MOV RAX,RDX
00e0cd64  e87741f2ff              CALL 0x00d30ee0
00e0cd69  b800e1f505              MOV EAX,0x5f5e100
00e0cd6e  e8cd3b66ff              CALL 0x00470940
00e0cd73  31c0                    XOR EAX,EAX
00e0cd75  488b9c2470060000        MOV RBX,qword ptr [RSP + 0x670]
00e0cd7d  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e0cd85  e876ca64ff              CALL 0x00459800
00e0cd8a  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00e0cd92  4889c7                  MOV RDI,RAX
00e0cd95  4889de                  MOV RSI,RBX
00e0cd98  31c0                    XOR EAX,EAX
00e0cd9a  488b9c2418070000        MOV RBX,qword ptr [RSP + 0x718]
00e0cda2  e8d9c664ff              CALL 0x00459480
00e0cda7  488b842438130000        MOV RAX,qword ptr [RSP + 0x1338]
00e0cdaf  488b9c2440130000        MOV RBX,qword ptr [RSP + 0x1340]
00e0cdb7  e8a4ebf0ff              CALL 0x00d1b960
00e0cdbc  440f11bc2450080000      MOVUPS xmmword ptr [RSP + 0x850],XMM15
00e0cdc5  488d15f4d61200          LEA RDX,[0xf3a4c0]
00e0cdcc  4889942450080000        MOV qword ptr [RSP + 0x850],RDX
00e0cdd4  488d15d571ce00          LEA RDX,[0x1af3fb0]
00e0cddb  4889942458080000        MOV qword ptr [RSP + 0x858],RDX
00e0cde3  488d9c2450080000        LEA RBX,[RSP + 0x850]
00e0cdeb  b901000000              MOV ECX,0x1
00e0cdf0  4889cf                  MOV RDI,RCX
00e0cdf3  e8487bccff              CALL 0x00ad4940
00e0cdf8  4881c4c8110000          ADD RSP,0x11c8
00e0cdff  5d                      POP RBP
00e0ce00  c3                      RET
00e0ce01  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e0ce09  48ffc2                  INC RDX
00e0ce0c  488b842470060000        MOV RAX,qword ptr [RSP + 0x670]
00e0ce14  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e0ce1c  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e0ce24  4881fa2c010000          CMP RDX,0x12c
00e0ce2b  0f8d3cfeffff            JGE 0x00e0cc6d
00e0ce31  48899424b8030000        MOV qword ptr [RSP + 0x3b8],RDX
00e0ce39  b880969800              MOV EAX,0x989680
00e0ce3e  6690                    NOP
00e0ce40  e8fb3a66ff              CALL 0x00470940
00e0ce45  488b8c2430130000        MOV RCX,qword ptr [RSP + 0x1330]
00e0ce4d  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00e0ce51  488b9c2458130000        MOV RBX,qword ptr [RSP + 0x1358]
00e0ce59  488b8c2460130000        MOV RCX,qword ptr [RSP + 0x1360]
00e0ce61  e89a42f2ff              CALL 0x00d31100
00e0ce66  4885c0                  TEST RAX,RAX
00e0ce69  7496                    JZ 0x00e0ce01
00e0ce6b  488b842470060000        MOV RAX,qword ptr [RSP + 0x670]
00e0ce73  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e0ce7b  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00e0ce83  e9e5fdffff              JMP 0x00e0cc6d
00e0ce88  4d85c9                  TEST R9,R9
00e0ce8b  7405                    JZ 0x00e0ce92
00e0ce8d  e8cebe65ff              CALL 0x00468d60
00e0ce92  e809bf65ff              CALL 0x00468da0
00e0ce97  48895638                MOV qword ptr [RSI + 0x38],RDX
00e0ce9b  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0cea3  4983c048                ADD R8,0x48
00e0cea7  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0ceaf  48ffc0                  INC RAX
00e0ceb2  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0ceba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0cec0  4839d0                  CMP RAX,RDX
00e0cec3  0f8d9c020000            JGE 0x00e0d165
00e0cec9  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0ced1  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e0ced9  498b10                  MOV RDX,qword ptr [R8]
00e0cedc  4889942458090000        MOV qword ptr [RSP + 0x958],RDX
00e0cee4  410f104008              MOVUPS XMM0,xmmword ptr [R8 + 0x8]
00e0cee9  0f11842460090000        MOVUPS xmmword ptr [RSP + 0x960],XMM0
00e0cef1  410f104018              MOVUPS XMM0,xmmword ptr [R8 + 0x18]
00e0cef6  0f11842470090000        MOVUPS xmmword ptr [RSP + 0x970],XMM0
00e0cefe  410f104028              MOVUPS XMM0,xmmword ptr [R8 + 0x28]
00e0cf03  0f11842480090000        MOVUPS xmmword ptr [RSP + 0x980],XMM0
00e0cf0b  410f104038              MOVUPS XMM0,xmmword ptr [R8 + 0x38]
00e0cf10  0f11842490090000        MOVUPS xmmword ptr [RSP + 0x990],XMM0
00e0cf18  488b8c2488090000        MOV RCX,qword ptr [RSP + 0x988]
00e0cf20  488d05196a1800          LEA RAX,[0xf93940]
00e0cf27  488d9c2480080000        LEA RBX,[RSP + 0x880]
00e0cf2f  e8ac9760ff              CALL 0x004166e0
00e0cf34  84db                    TEST BL,BL
00e0cf36  0f85de000000            JNZ 0x00e0d01a
00e0cf3c  488d055d552300          LEA RAX,[0x10424a0]
00e0cf43  e8385460ff              CALL 0x00412380
00e0cf48  488b8c2480090000        MOV RCX,qword ptr [RSP + 0x980]
00e0cf50  488b942478090000        MOV RDX,qword ptr [RSP + 0x978]
00e0cf58  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0cf5c  833d7dc6480100          CMP dword ptr [0x022995e0],0x0
00e0cf63  7408                    JZ 0x00e0cf6d
00e0cf65  e8366d66ff              CALL 0x00473ca0
00e0cf6a  498913                  MOV qword ptr [R11],RDX
00e0cf6d  488910                  MOV qword ptr [RAX],RDX
00e0cf70  488b942498090000        MOV RDX,qword ptr [RSP + 0x998]
00e0cf78  488bb42490090000        MOV RSI,qword ptr [RSP + 0x990]
00e0cf80  48895018                MOV qword ptr [RAX + 0x18],RDX
00e0cf84  833d55c6480100          CMP dword ptr [0x022995e0],0x0
00e0cf8b  7408                    JZ 0x00e0cf95
00e0cf8d  e80e6d66ff              CALL 0x00473ca0
00e0cf92  498933                  MOV qword ptr [R11],RSI
00e0cf95  48897010                MOV qword ptr [RAX + 0x10],RSI
00e0cf99  488b942460090000        MOV RDX,qword ptr [RSP + 0x960]
00e0cfa1  488bb42458090000        MOV RSI,qword ptr [RSP + 0x958]
00e0cfa9  48895028                MOV qword ptr [RAX + 0x28],RDX
00e0cfad  833d2cc6480100          CMP dword ptr [0x022995e0],0x0
00e0cfb4  7408                    JZ 0x00e0cfbe
00e0cfb6  e8e56c66ff              CALL 0x00473ca0
00e0cfbb  498933                  MOV qword ptr [R11],RSI
00e0cfbe  4889842490070000        MOV qword ptr [RSP + 0x790],RAX
00e0cfc6  48897020                MOV qword ptr [RAX + 0x20],RSI
00e0cfca  488b8c2488090000        MOV RCX,qword ptr [RSP + 0x988]
00e0cfd2  488d9c2480080000        LEA RBX,[RSP + 0x880]
00e0cfda  488d055f691800          LEA RAX,[0xf93940]
00e0cfe1  e89a9860ff              CALL 0x00416880
00e0cfe6  8400                    TEST byte ptr [RAX],AL
00e0cfe8  833df1c5480100          CMP dword ptr [0x022995e0],0x0
00e0cfef  750f                    JNZ 0x00e0d000
00e0cff1  488b942490070000        MOV RDX,qword ptr [RSP + 0x790]
00e0cff9  eb1c                    JMP 0x00e0d017
00e0d000  e8bb6c66ff              CALL 0x00473cc0
00e0d005  488b942490070000        MOV RDX,qword ptr [RSP + 0x790]
00e0d00d  498913                  MOV qword ptr [R11],RDX
00e0d010  488b30                  MOV RSI,qword ptr [RAX]
00e0d013  49897308                MOV qword ptr [R11 + 0x8],RSI
00e0d017  488910                  MOV qword ptr [RAX],RDX
00e0d01a  488b8c2488090000        MOV RCX,qword ptr [RSP + 0x988]
00e0d022  488d0517691800          LEA RAX,[0xf93940]
00e0d029  488d9c2480080000        LEA RBX,[RSP + 0x880]
00e0d031  e80a9560ff              CALL 0x00416540
00e0d036  488b10                  MOV RDX,qword ptr [RAX]
00e0d039  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00e0d03d  488d7a30                LEA RDI,[RDX + 0x30]
00e0d041  488b8c2470090000        MOV RCX,qword ptr [RSP + 0x970]
00e0d049  488b9c2468090000        MOV RBX,qword ptr [RSP + 0x968]
00e0d051  90                      NOP
00e0d052  4885f6                  TEST RSI,RSI
00e0d055  740e                    JZ 0x00e0d065
00e0d057  4839fe                  CMP RSI,RDI
00e0d05a  7426                    JZ 0x00e0d082
00e0d05c  0f1f4000                NOP dword ptr [RAX]
00e0d060  e943010000              JMP 0x00e0d1a8
00e0d065  833d74c5480100          CMP dword ptr [0x022995e0],0x0
00e0d06c  7410                    JZ 0x00e0d07e
00e0d06e  e84d6c66ff              CALL 0x00473cc0
00e0d073  49893b                  MOV qword ptr [R11],RDI
00e0d076  4c8b4230                MOV R8,qword ptr [RDX + 0x30]
00e0d07a  4d894308                MOV qword ptr [R11 + 0x8],R8
00e0d07e  48897a30                MOV qword ptr [RDX + 0x30],RDI
00e0d082  4889942490070000        MOV qword ptr [RSP + 0x790],RDX
00e0d08a  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e0d08e  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00e0d092  4e8d1409                LEA R10,[RCX + R9*0x1]
00e0d096  488b4238                MOV RAX,qword ptr [RDX + 0x38]
00e0d09a  4d39d0                  CMP R8,R10
00e0d09d  734b                    JNC 0x00e0d0ea
00e0d09f  4c898c2490040000        MOV qword ptr [RSP + 0x490],R9
00e0d0a7  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e0d0af  48899c2458060000        MOV qword ptr [RSP + 0x658],RBX
00e0d0b7  4c89d3                  MOV RBX,R10
00e0d0ba  4889cf                  MOV RDI,RCX
00e0d0bd  488d353cd71200          LEA RSI,[0xf3a800]
00e0d0c4  4c89c1                  MOV RCX,R8
00e0d0c7  e8148664ff              CALL 0x004556e0
00e0d0cc  4c8b8c2490040000        MOV R9,qword ptr [RSP + 0x490]
00e0d0d4  4989c8                  MOV R8,RCX
00e0d0d7  4989da                  MOV R10,RBX
00e0d0da  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00e0d0e2  488b9c2458060000        MOV RBX,qword ptr [RSP + 0x658]
00e0d0ea  4c89842490040000        MOV qword ptr [RSP + 0x490],R8
00e0d0f2  4c89942488040000        MOV qword ptr [RSP + 0x488],R10
00e0d0fa  4889842488070000        MOV qword ptr [RSP + 0x788],RAX
00e0d102  4a8d1408                LEA RDX,[RAX + R9*0x1]
00e0d106  4889d0                  MOV RAX,RDX
00e0d109  e8527966ff              CALL 0x00474a60
00e0d10e  488b942488040000        MOV RDX,qword ptr [RSP + 0x488]
00e0d116  488bb42490070000        MOV RSI,qword ptr [RSP + 0x790]
00e0d11e  48895640                MOV qword ptr [RSI + 0x40],RDX
00e0d122  488b942490040000        MOV RDX,qword ptr [RSP + 0x490]
00e0d12a  48895648                MOV qword ptr [RSI + 0x48],RDX
00e0d12e  833dabc4480100          CMP dword ptr [0x022995e0],0x0
00e0d135  750e                    JNZ 0x00e0d145
00e0d137  488b942488070000        MOV RDX,qword ptr [RSP + 0x788]
00e0d13f  90                      NOP
00e0d140  e952fdffff              JMP 0x00e0ce97
00e0d145  e8766b66ff              CALL 0x00473cc0
00e0d14a  488b942488070000        MOV RDX,qword ptr [RSP + 0x788]
00e0d152  498913                  MOV qword ptr [R11],RDX
00e0d155  488b7e38                MOV RDI,qword ptr [RSI + 0x38]
00e0d159  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e0d15d  0f1f00                  NOP dword ptr [RAX]
00e0d160  e932fdffff              JMP 0x00e0ce97
00e0d165  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0d16d  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0d175  488b942480060000        MOV RDX,qword ptr [RSP + 0x680]
00e0d17d  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e0d185  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00e0d18d  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e0d195  4c8b842478060000        MOV R8,qword ptr [RSP + 0x678]
00e0d19d  41b901000000            MOV R9D,0x1
00e0d1a3  e986ecffff              JMP 0x00e0be2e
00e0d1a8  488d0511d31200          LEA RAX,[0xf3a4c0]
00e0d1af  488d1d2a42ce00          LEA RBX,[0x1af13e0]
00e0d1b6  e805fa62ff              CALL 0x0043cbc0
00e0d1bb  31c0                    XOR EAX,EAX
00e0d1bd  4889c1                  MOV RCX,RAX
00e0d1c0  e89b6e66ff              CALL 0x00474060
00e0d1c5  31c0                    XOR EAX,EAX
00e0d1c7  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e0d1cf  488b8c24b8020000        MOV RCX,qword ptr [RSP + 0x2b8]
00e0d1d7  4889d7                  MOV RDI,RDX
00e0d1da  4c89c6                  MOV RSI,R8
00e0d1dd  0f1f00                  NOP dword ptr [RAX]
00e0d1e0  e89bc264ff              CALL 0x00459480
00e0d1e5  488b942440080000        MOV RDX,qword ptr [RSP + 0x840]
00e0d1ed  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00e0d1f2  0f8692000000            JBE 0x00e0d28a
00e0d1f8  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00e0d200  4889842480060000        MOV qword ptr [RSP + 0x680],RAX
00e0d208  4c8b02                  MOV R8,qword ptr [RDX]
00e0d20b  498b7820                MOV RDI,qword ptr [R8 + 0x20]
00e0d20f  498b7028                MOV RSI,qword ptr [R8 + 0x28]
00e0d213  31c0                    XOR EAX,EAX
00e0d215  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e0d21d  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00e0d225  e856c264ff              CALL 0x00459480
00e0d22a  4889842488060000        MOV qword ptr [RSP + 0x688],RAX
00e0d232  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e0d23a  4889d9                  MOV RCX,RBX
00e0d23d  488bbc2480060000        MOV RDI,qword ptr [RSP + 0x680]
00e0d245  488bb424b8020000        MOV RSI,qword ptr [RSP + 0x2b8]
00e0d24d  4889c3                  MOV RBX,RAX
00e0d250  31c0                    XOR EAX,EAX
00e0d252  e829c264ff              CALL 0x00459480
00e0d257  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0d25f  488b942480060000        MOV RDX,qword ptr [RSP + 0x680]
00e0d267  4889de                  MOV RSI,RBX
00e0d26a  488bbc24c0020000        MOV RDI,qword ptr [RSP + 0x2c0]
00e0d272  4989c0                  MOV R8,RAX
00e0d275  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e0d27d  488b9c2488060000        MOV RBX,qword ptr [RSP + 0x688]
00e0d285  e9d4eaffff              JMP 0x00e0bd5e
00e0d28a  31c0                    XOR EAX,EAX
00e0d28c  4889c1                  MOV RCX,RAX
00e0d28f  e8cc6d66ff              CALL 0x00474060
00e0d294  4983c010                ADD R8,0x10
00e0d298  48ffc0                  INC RAX
00e0d29b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0d2a0  4839d0                  CMP RAX,RDX
00e0d2a3  0f8d28010000            JGE 0x00e0d3d1
00e0d2a9  4d8b10                  MOV R10,qword ptr [R8]
00e0d2ac  4d85d2                  TEST R10,R10
00e0d2af  0f8410010000            JZ 0x00e0d3c5
00e0d2b5  4c89842408080000        MOV qword ptr [RSP + 0x808],R8
00e0d2bd  4889842498040000        MOV qword ptr [RSP + 0x498],RAX
00e0d2c5  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e0d2c9  4d8b6008                MOV R12,qword ptr [R8 + 0x8]
00e0d2cd  4181fbb8cd7807          CMP R11D,0x778cdb8
00e0d2d4  756f                    JNZ 0x00e0d345
00e0d2d6  4c8d1de3d11200          LEA R11,[0xf3a4c0]
00e0d2dd  0f1f00                  NOP dword ptr [RAX]
00e0d2e0  4d39da                  CMP R10,R11
00e0d2e3  754f                    JNZ 0x00e0d334
00e0d2e5  498b3c24                MOV RDI,qword ptr [R12]
00e0d2e9  498b542408              MOV RDX,qword ptr [R12 + 0x8]
00e0d2ee  31c0                    XOR EAX,EAX
00e0d2f0  4889d9                  MOV RCX,RBX
00e0d2f3  4889f3                  MOV RBX,RSI
00e0d2f6  4889d6                  MOV RSI,RDX
00e0d2f9  e882c164ff              CALL 0x00459480
00e0d2fe  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0d306  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0d30e  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0d316  4c8d0dc3cc1100          LEA R9,[0xf29fe0]
00e0d31d  4c8d1ddcf41700          LEA R11,[0xf8c800]
00e0d324  4889c6                  MOV RSI,RAX
00e0d327  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0d32f  e960ffffff              JMP 0x00e0d294
00e0d334  4c8d1dc5f41700          LEA R11,[0xf8c800]
00e0d33b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e0d340  e94fffffff              JMP 0x00e0d294
00e0d345  4181fba495a138          CMP R11D,0x38a195a4
00e0d34c  756a                    JNZ 0x00e0d3b8
00e0d34e  4c8d1dabf41700          LEA R11,[0xf8c800]
00e0d355  4d39da                  CMP R10,R11
00e0d358  0f8536ffffff            JNZ 0x00e0d294
00e0d35e  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e0d366  4889b424e8060000        MOV qword ptr [RSP + 0x6e8],RSI
00e0d36e  488dbc24e8090000        LEA RDI,[RSP + 0x9e8]
00e0d376  488d7fe0                LEA RDI,[RDI + -0x20]
00e0d37a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e0d380  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e0d385  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0d38a  e8fc6f66ff              CALL 0x0047438b
00e0d38f  488b6d00                MOV RBP,qword ptr [RBP]
00e0d393  4c89d8                  MOV RAX,R11
00e0d396  4c89e3                  MOV RBX,R12
00e0d399  488d8c24e8090000        LEA RCX,[RSP + 0x9e8]
00e0d3a1  e81a6e60ff              CALL 0x004141c0
00e0d3a6  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00e0d3ae  488b8c24e8060000        MOV RCX,qword ptr [RSP + 0x6e8]
00e0d3b6  eb51                    JMP 0x00e0d409
00e0d3b8  4c8d1d41f41700          LEA R11,[0xf8c800]
00e0d3bf  90                      NOP
00e0d3c0  e9cffeffff              JMP 0x00e0d294
00e0d3c5  4c8d1d34f41700          LEA R11,[0xf8c800]
00e0d3cc  e9c3feffff              JMP 0x00e0d294
00e0d3d1  4989d8                  MOV R8,RBX
00e0d3d4  4889f2                  MOV RDX,RSI
00e0d3d7  e9e9fdffff              JMP 0x00e0d1c5
00e0d3dc  48899c2490040000        MOV qword ptr [RSP + 0x490],RBX
00e0d3e4  4889842400080000        MOV qword ptr [RSP + 0x800],RAX
00e0d3ec  488d8424e8090000        LEA RAX,[RSP + 0x9e8]
00e0d3f4  e8677060ff              CALL 0x00414460
00e0d3f9  488b842490040000        MOV RAX,qword ptr [RSP + 0x490]
00e0d401  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0d409  4883bc24e809000000      CMP qword ptr [RSP + 0x9e8],0x0
00e0d412  745e                    JZ 0x00e0d472
00e0d414  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00e0d41c  4c8b02                  MOV R8,qword ptr [RDX]
00e0d41f  90                      NOP
00e0d420  4d85c0                  TEST R8,R8
00e0d423  7442                    JZ 0x00e0d467
00e0d425  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e0d42d  7526                    JNZ 0x00e0d455
00e0d42f  4c8d0d8ad01200          LEA R9,[0xf3a4c0]
00e0d436  4d39c8                  CMP R8,R9
00e0d439  7521                    JNZ 0x00e0d45c
00e0d43b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0d43f  488b3a                  MOV RDI,qword ptr [RDX]
00e0d442  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e0d446  4889cb                  MOV RBX,RCX
00e0d449  4889c1                  MOV RCX,RAX
00e0d44c  31c0                    XOR EAX,EAX
00e0d44e  e82dc064ff              CALL 0x00459480
00e0d453  eb87                    JMP 0x00e0d3dc
00e0d455  4c8d0d64d01200          LEA R9,[0xf3a4c0]
00e0d45c  4889c3                  MOV RBX,RAX
00e0d45f  4889c8                  MOV RAX,RCX
00e0d462  e975ffffff              JMP 0x00e0d3dc
00e0d467  4889c3                  MOV RBX,RAX
00e0d46a  4889c8                  MOV RAX,RCX
00e0d46d  e96affffff              JMP 0x00e0d3dc
00e0d472  488b9424b0040000        MOV RDX,qword ptr [RSP + 0x4b0]
00e0d47a  4c8b842408080000        MOV R8,qword ptr [RSP + 0x808]
00e0d482  4c8d0d57cb1100          LEA R9,[0xf29fe0]
00e0d489  4c8d1d70f31700          LEA R11,[0xf8c800]
00e0d490  4889c3                  MOV RBX,RAX
00e0d493  4889ce                  MOV RSI,RCX
00e0d496  488b842498040000        MOV RAX,qword ptr [RSP + 0x498]
00e0d49e  488b8c2440080000        MOV RCX,qword ptr [RSP + 0x840]
00e0d4a6  e9e9fdffff              JMP 0x00e0d294
00e0d4ab  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e0d4b3  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e0d4bb  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e0d4c3  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e0d4cb  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e0d4d3  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e0d4db  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e0d4e3  e8f84866ff              CALL 0x00471de0
00e0d4e8  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e0d4f0  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e0d4f8  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e0d500  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e0d508  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e0d510  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e0d518  4c8b8c2490010000        MOV R9,qword ptr [RSP + 0x190]
00e0d520  e91b9bffff              JMP 0x00e07040
