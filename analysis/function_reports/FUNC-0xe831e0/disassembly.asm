// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForListMessages
// function_id: FUNC-0xe831e0
// entry: 0xe831e0  body_end(excl): 0xe83ab2
// instructions: 413

00e831e0  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00e831e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e831ec  0f8699080000            JBE 0x00e83a8b
00e831f2  55                      PUSH RBP
00e831f3  4889e5                  MOV RBP,RSP
00e831f6  4881eca0010000          SUB RSP,0x1a0
00e831fd  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00e83205  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e8320d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e83214  4889c8                  MOV RAX,RCX
00e83217  ffd2                    CALL RDX
00e83219  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e8321e  6690                    NOP
00e83220  7508                    JNZ 0x00e8322a
00e83222  31c9                    XOR ECX,ECX
00e83224  31db                    XOR EBX,EBX
00e83226  31c0                    XOR EAX,EAX
00e83228  eb42                    JMP 0x00e8326c
00e8322a  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e83232  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e83239  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e83241  ffd2                    CALL RDX
00e83243  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e83247  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e8324b  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e83253  488d0546281200          LEA RAX,[0xfa5aa0]
00e8325a  e821cc58ff              CALL 0x0040fe80
00e8325f  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e83267  e8b4e85fff              CALL 0x00481b20
00e8326c  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e83271  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e83276  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e8327b  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e83283  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e8328a  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e83292  ffd6                    CALL RSI
00e83294  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8329c  488d053d751800          LEA RAX,[0x100a7e0]
00e832a3  e8d8f058ff              CALL 0x00412380
00e832a8  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e832ad  48894808                MOV qword ptr [RAX + 0x8],RCX
00e832b1  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e832b6  48895010                MOV qword ptr [RAX + 0x10],RDX
00e832ba  833d1f63410100          CMP dword ptr [0x022995e0],0x0
00e832c1  7507                    JNZ 0x00e832ca
00e832c3  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e832c8  eb0d                    JMP 0x00e832d7
00e832ca  e8d1095fff              CALL 0x00473ca0
00e832cf  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e832d4  498933                  MOV qword ptr [R11],RSI
00e832d7  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e832dc  488930                  MOV qword ptr [RAX],RSI
00e832df  488d1dba37c700          LEA RBX,[0x1af6aa0]
00e832e6  4889c1                  MOV RCX,RAX
00e832e9  488d05b02c1200          LEA RAX,[0xfa5fa0]
00e832f0  e88bcc58ff              CALL 0x0040ff80
00e832f5  4885c0                  TEST RAX,RAX
00e832f8  7442                    JZ 0x00e8333c
00e832fa  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e83303  488d0d9637c700          LEA RCX,[0x1af6aa0]
00e8330a  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e83312  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e83317  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e8331f  488d05ba6b1800          LEA RAX,[0x1009ee0]
00e83326  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e8332e  e88dc758ff              CALL 0x0040fac0
00e83333  488d0d5e80c700          LEA RCX,[0x1afb398]
00e8333a  eb40                    JMP 0x00e8337c
00e8333c  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e83345  488d0d5437c700          LEA RCX,[0x1af6aa0]
00e8334c  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e83354  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e83359  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e83361  488d0518971700          LEA RAX,[0xffca80]
00e83368  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e83370  e84bc758ff              CALL 0x0040fac0
00e83375  488d0d4480c700          LEA RCX,[0x1afb3c0]
00e8337c  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e83384  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e83388  833d5162410100          CMP dword ptr [0x022995e0],0x0
00e8338f  7410                    JZ 0x00e833a1
00e83391  e82a095fff              CALL 0x00473cc0
00e83396  498903                  MOV qword ptr [R11],RAX
00e83399  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e8339d  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e833a1  48894248                MOV qword ptr [RDX + 0x48],RAX
00e833a5  488d0554361d00          LEA RAX,[0x1056a00]
00e833ac  e8cfef58ff              CALL 0x00412380
00e833b1  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e833b9  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e833c1  488b91b8010000          MOV RDX,qword ptr [RCX + 0x1b8]
00e833c8  488d1d11360900          LEA RBX,[0xf169e0]
00e833cf  4889c6                  MOV RSI,RAX
00e833d2  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e833da  4889f1                  MOV RCX,RSI
00e833dd  ffd2                    CALL RDX
00e833df  90                      NOP
00e833e0  4885c0                  TEST RAX,RAX
00e833e3  0f8412010000            JZ 0x00e834fb
00e833e9  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e833ed  4889d8                  MOV RAX,RBX
00e833f0  ffd1                    CALL RCX
00e833f2  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e833fa  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e833ff  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e83407  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e8340e  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e83416  ffd2                    CALL RDX
00e83418  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e83420  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e83425  488d05f48e0c00          LEA RAX,[0xf4c320]
00e8342c  e84fef58ff              CALL 0x00412380
00e83431  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e83439  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8343e  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e83446  e8d5c858ff              CALL 0x0040fd20
00e8344b  488d0d6e700b00          LEA RCX,[0xf3a4c0]
00e83452  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e8345a  48890a                  MOV qword ptr [RDX],RCX
00e8345d  833d7c61410100          CMP dword ptr [0x022995e0],0x0
00e83464  7410                    JZ 0x00e83476
00e83466  e855085fff              CALL 0x00473cc0
00e8346b  498903                  MOV qword ptr [R11],RAX
00e8346e  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e83472  49897308                MOV qword ptr [R11 + 0x8],RSI
00e83476  48894208                MOV qword ptr [RDX + 0x8],RAX
00e8347a  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e83482  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e83487  e894c858ff              CALL 0x0040fd20
00e8348c  488d0d2d700b00          LEA RCX,[0xf3a4c0]
00e83493  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e8349b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8349f  833d3a61410100          CMP dword ptr [0x022995e0],0x0
00e834a6  7410                    JZ 0x00e834b8
00e834a8  e813085fff              CALL 0x00473cc0
00e834ad  498903                  MOV qword ptr [R11],RAX
00e834b0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e834b4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e834b8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e834bc  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e834c4  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e834cc  4889d1                  MOV RCX,RDX
00e834cf  bf02000000              MOV EDI,0x2
00e834d4  4889fe                  MOV RSI,RDI
00e834d7  e8c489e9ff              CALL 0x00d1bea0
00e834dc  b890010000              MOV EAX,0x190
00e834e1  bbe9030000              MOV EBX,0x3e9
00e834e6  488d0def642900          LEA RCX,[0x11199dc]
00e834ed  bf24000000              MOV EDI,0x24
00e834f2  4881c4a0010000          ADD RSP,0x1a0
00e834f9  5d                      POP RBP
00e834fa  c3                      RET
00e834fb  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e83503  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e8350a  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e83512  ffd2                    CALL RDX
00e83514  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8351c  488d05bd721800          LEA RAX,[0x100a7e0]
00e83523  e858ee58ff              CALL 0x00412380
00e83528  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8352d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e83531  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e83536  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8353a  833d9f60410100          CMP dword ptr [0x022995e0],0x0
00e83541  7507                    JNZ 0x00e8354a
00e83543  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e83548  eb0d                    JMP 0x00e83557
00e8354a  e851075fff              CALL 0x00473ca0
00e8354f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e83554  498913                  MOV qword ptr [R11],RDX
00e83557  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e8355c  488910                  MOV qword ptr [RAX],RDX
00e8355f  488d1d3a35c700          LEA RBX,[0x1af6aa0]
00e83566  4889c1                  MOV RCX,RAX
00e83569  488d05302a1200          LEA RAX,[0xfa5fa0]
00e83570  e80bca58ff              CALL 0x0040ff80
00e83575  4885c0                  TEST RAX,RAX
00e83578  7439                    JZ 0x00e835b3
00e8357a  488d0d1f35c700          LEA RCX,[0x1af6aa0]
00e83581  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e83589  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e8358e  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e83596  488d0543691800          LEA RAX,[0x1009ee0]
00e8359d  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e835a5  e816c558ff              CALL 0x0040fac0
00e835aa  488d0de77dc700          LEA RCX,[0x1afb398]
00e835b1  eb39                    JMP 0x00e835ec
00e835b3  488d0de634c700          LEA RCX,[0x1af6aa0]
00e835ba  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e835c2  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e835c7  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e835cf  488d05aa941700          LEA RAX,[0xffca80]
00e835d6  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e835de  6690                    NOP
00e835e0  e8dbc458ff              CALL 0x0040fac0
00e835e5  488d0dd47dc700          LEA RCX,[0x1afb3c0]
00e835ec  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e835f4  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e835f8  833de15f410100          CMP dword ptr [0x022995e0],0x0
00e835ff  90                      NOP
00e83600  7410                    JZ 0x00e83612
00e83602  e8b9065fff              CALL 0x00473cc0
00e83607  498903                  MOV qword ptr [R11],RAX
00e8360a  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e8360e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e83612  48894248                MOV qword ptr [RDX + 0x48],RAX
00e83616  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e8361e  488b11                  MOV RDX,qword ptr [RCX]
00e83621  4889942458010000        MOV qword ptr [RSP + 0x158],RDX
00e83629  0f104108                MOVUPS XMM0,xmmword ptr [RCX + 0x8]
00e8362d  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00e83635  0f104118                MOVUPS XMM0,xmmword ptr [RCX + 0x18]
00e83639  0f11842470010000        MOVUPS xmmword ptr [RSP + 0x170],XMM0
00e83641  0f104128                MOVUPS XMM0,xmmword ptr [RCX + 0x28]
00e83645  0f11842480010000        MOVUPS xmmword ptr [RSP + 0x180],XMM0
00e8364d  0f104138                MOVUPS XMM0,xmmword ptr [RCX + 0x38]
00e83651  0f11842490010000        MOVUPS xmmword ptr [RSP + 0x190],XMM0
00e83659  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e83662  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00e8366b  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e83674  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e8367d  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e83686  4883bc245801000000      CMP qword ptr [RSP + 0x158],0x0
00e8368f  750c                    JNZ 0x00e8369d
00e83691  48c784245801000014000000  MOV qword ptr [RSP + 0x158],0x14
00e8369d  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e836a5  48ffc9                  DEC RCX
00e836a8  4883f963                CMP RCX,0x63
00e836ac  7666                    JBE 0x00e83714
00e836ae  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e836b6  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e836be  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e836c6  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e836ce  0f10842470010000        MOVUPS XMM0,xmmword ptr [RSP + 0x170]
00e836d6  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e836de  0f10842480010000        MOVUPS XMM0,xmmword ptr [RSP + 0x180]
00e836e6  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e836ee  0f10842490010000        MOVUPS XMM0,xmmword ptr [RSP + 0x190]
00e836f6  0f11842400010000        MOVUPS xmmword ptr [RSP + 0x100],XMM0
00e836fe  b801000000              MOV EAX,0x1
00e83703  b92d000000              MOV ECX,0x2d
00e83708  488d15661b2a00          LEA RDX,[0x1125275]
00e8370f  e913010000              JMP 0x00e83827
00e83714  4883bc246801000000      CMP qword ptr [RSP + 0x168],0x0
00e8371d  751b                    JNZ 0x00e8373a
00e8371f  488d0d516e2600          LEA RCX,[0x10ea577]
00e83726  48898c2460010000        MOV qword ptr [RSP + 0x160],RCX
00e8372e  48c784246801000004000000  MOV qword ptr [RSP + 0x168],0x4
00e8373a  488b8c2468010000        MOV RCX,qword ptr [RSP + 0x168]
00e83742  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e8374a  4883f903                CMP RCX,0x3
00e8374e  7510                    JNZ 0x00e83760
00e83750  66813a6173              CMP word ptr [RDX],0x7361
00e83755  7509                    JNZ 0x00e83760
00e83757  807a0263                CMP byte ptr [RDX + 0x2],0x63
00e8375b  7411                    JZ 0x00e8376e
00e8375d  0f1f00                  NOP dword ptr [RAX]
00e83760  4883f904                CMP RCX,0x4
00e83764  7560                    JNZ 0x00e837c6
00e83766  813a64657363            CMP dword ptr [RDX],0x63736564
00e8376c  7558                    JNZ 0x00e837c6
00e8376e  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e83776  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e8377e  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e83786  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e8378e  0f10842470010000        MOVUPS XMM0,xmmword ptr [RSP + 0x170]
00e83796  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e8379e  0f10842480010000        MOVUPS XMM0,xmmword ptr [RSP + 0x180]
00e837a6  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e837ae  0f10842490010000        MOVUPS XMM0,xmmword ptr [RSP + 0x190]
00e837b6  0f11842400010000        MOVUPS xmmword ptr [RSP + 0x100],XMM0
00e837be  31c0                    XOR EAX,EAX
00e837c0  31c9                    XOR ECX,ECX
00e837c2  31d2                    XOR EDX,EDX
00e837c4  eb61                    JMP 0x00e83827
00e837c6  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e837ce  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e837d6  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e837de  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e837e6  0f10842470010000        MOVUPS XMM0,xmmword ptr [RSP + 0x170]
00e837ee  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e837f6  0f10842480010000        MOVUPS XMM0,xmmword ptr [RSP + 0x180]
00e837fe  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e83806  0f10842490010000        MOVUPS XMM0,xmmword ptr [RSP + 0x190]
00e8380e  0f11842400010000        MOVUPS xmmword ptr [RSP + 0x100],XMM0
00e83816  b801000000              MOV EAX,0x1
00e8381b  b921000000              MOV ECX,0x21
00e83820  488d155b1c2900          LEA RDX,[0x1115482]
00e83827  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e8382f  4889b42410010000        MOV qword ptr [RSP + 0x110],RSI
00e83837  0f108424d0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xd0]
00e8383f  0f11842418010000        MOVUPS xmmword ptr [RSP + 0x118],XMM0
00e83847  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00e8384f  0f11842428010000        MOVUPS xmmword ptr [RSP + 0x128],XMM0
00e83857  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00e8385f  0f11842438010000        MOVUPS xmmword ptr [RSP + 0x138],XMM0
00e83867  0f10842400010000        MOVUPS XMM0,xmmword ptr [RSP + 0x100]
00e8386f  0f11842448010000        MOVUPS xmmword ptr [RSP + 0x148],XMM0
00e83877  84c0                    TEST AL,AL
00e83879  0f84a9000000            JZ 0x00e83928
00e8387f  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00e83884  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e83889  488d05908a0c00          LEA RAX,[0xf4c320]
00e83890  e8ebea58ff              CALL 0x00412380
00e83895  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e8389a  488d0d1f6c0b00          LEA RCX,[0xf3a4c0]
00e838a1  488908                  MOV qword ptr [RAX],RCX
00e838a4  488d1595e1c600          LEA RDX,[0x1af1a40]
00e838ab  48895008                MOV qword ptr [RAX + 0x8],RDX
00e838af  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e838b4  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e838b9  e862c458ff              CALL 0x0040fd20
00e838be  488d0dfb6b0b00          LEA RCX,[0xf3a4c0]
00e838c5  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e838ca  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e838ce  833d0b5d410100          CMP dword ptr [0x022995e0],0x0
00e838d5  7410                    JZ 0x00e838e7
00e838d7  e8e4035fff              CALL 0x00473cc0
00e838dc  498903                  MOV qword ptr [R11],RAX
00e838df  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e838e3  4d894308                MOV qword ptr [R11 + 0x8],R8
00e838e7  48894218                MOV qword ptr [RDX + 0x18],RAX
00e838eb  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e838f3  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00e838fb  4889d1                  MOV RCX,RDX
00e838fe  bf02000000              MOV EDI,0x2
00e83903  4889fe                  MOV RSI,RDI
00e83906  e89585e9ff              CALL 0x00d1bea0
00e8390b  b890010000              MOV EAX,0x190
00e83910  bbe9030000              MOV EBX,0x3e9
00e83915  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e8391a  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e8391f  4881c4a0010000          ADD RSP,0x1a0
00e83926  5d                      POP RBP
00e83927  c3                      RET
00e83928  488d05d1301d00          LEA RAX,[0x1056a00]
00e8392f  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e83937  e884c158ff              CALL 0x0040fac0
00e8393c  4889c3                  MOV RBX,RAX
00e8393f  488d05ba301d00          LEA RAX,[0x1056a00]
00e83946  e815e369ff              CALL 0x00521c60
00e8394b  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e83950  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e83955  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e8395a  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e83962  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e83969  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e83971  ffd2                    CALL RDX
00e83973  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8397b  488d055e6e1800          LEA RAX,[0x100a7e0]
00e83982  e8f9e958ff              CALL 0x00412380
00e83987  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8398c  48894808                MOV qword ptr [RAX + 0x8],RCX
00e83990  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e83995  48894810                MOV qword ptr [RAX + 0x10],RCX
00e83999  833d405c410100          CMP dword ptr [0x022995e0],0x0
00e839a0  7507                    JNZ 0x00e839a9
00e839a2  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e839a7  eb0d                    JMP 0x00e839b6
00e839a9  e8f2025fff              CALL 0x00473ca0
00e839ae  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e839b3  498913                  MOV qword ptr [R11],RDX
00e839b6  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e839bb  488910                  MOV qword ptr [RAX],RDX
00e839be  488d1ddb30c700          LEA RBX,[0x1af6aa0]
00e839c5  4889c1                  MOV RCX,RAX
00e839c8  488d05d1251200          LEA RAX,[0xfa5fa0]
00e839cf  e8acc558ff              CALL 0x0040ff80
00e839d4  4885c0                  TEST RAX,RAX
00e839d7  7439                    JZ 0x00e83a12
00e839d9  488d0dc030c700          LEA RCX,[0x1af6aa0]
00e839e0  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e839e8  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e839ed  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e839f5  488d05e4641800          LEA RAX,[0x1009ee0]
00e839fc  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e83a04  e8b7c058ff              CALL 0x0040fac0
00e83a09  488d0d8879c700          LEA RCX,[0x1afb398]
00e83a10  eb3a                    JMP 0x00e83a4c
00e83a12  488d0d8730c700          LEA RCX,[0x1af6aa0]
00e83a19  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e83a21  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e83a26  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e83a2e  488d054b901700          LEA RAX,[0xffca80]
00e83a35  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e83a3d  0f1f00                  NOP dword ptr [RAX]
00e83a40  e87bc058ff              CALL 0x0040fac0
00e83a45  488d0d7479c700          LEA RCX,[0x1afb3c0]
00e83a4c  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e83a54  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e83a58  833d815b410100          CMP dword ptr [0x022995e0],0x0
00e83a5f  90                      NOP
00e83a60  7410                    JZ 0x00e83a72
00e83a62  e859025fff              CALL 0x00473cc0
00e83a67  498903                  MOV qword ptr [R11],RAX
00e83a6a  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e83a6e  49897308                MOV qword ptr [R11 + 0x8],RSI
00e83a72  48894248                MOV qword ptr [RDX + 0x48],RAX
00e83a76  b8c8000000              MOV EAX,0xc8
00e83a7b  31db                    XOR EBX,EBX
00e83a7d  31c9                    XOR ECX,ECX
00e83a7f  4889df                  MOV RDI,RBX
00e83a82  4881c4a0010000          ADD RSP,0x1a0
00e83a89  5d                      POP RBP
00e83a8a  c3                      RET
00e83a8b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e83a90  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e83a95  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e83a9a  e841e35eff              CALL 0x00471de0
00e83a9f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e83aa4  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e83aa9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e83aae  e92df7ffff              JMP 0x00e831e0
