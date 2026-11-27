// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSamClickMatting
// function_id: FUNC-0xe735a0
// entry: 0xe735a0  body_end(excl): 0xe74498
// instructions: 673

00e735a0  4c8da42468faffff        LEA R12,[RSP + -0x598]
00e735a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e735ac  0f86ba0e0000            JBE 0x00e7446c
00e735b2  55                      PUSH RBP
00e735b3  4889e5                  MOV RBP,RSP
00e735b6  4881ec10060000          SUB RSP,0x610
00e735bd  4889842420060000        MOV qword ptr [RSP + 0x620],RAX
00e735c5  48899c2428060000        MOV qword ptr [RSP + 0x628],RBX
00e735cd  48898c2430060000        MOV qword ptr [RSP + 0x630],RCX
00e735d5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e735dc  4889c8                  MOV RAX,RCX
00e735df  90                      NOP
00e735e0  ffd2                    CALL RDX
00e735e2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e735e7  7508                    JNZ 0x00e735f1
00e735e9  31c9                    XOR ECX,ECX
00e735eb  31db                    XOR EBX,EBX
00e735ed  31c0                    XOR EAX,EAX
00e735ef  eb42                    JMP 0x00e73633
00e735f1  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e735f9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e73600  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e73608  ffd2                    CALL RDX
00e7360a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e7360e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e73612  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e7361a  488d057f241300          LEA RAX,[0xfa5aa0]
00e73621  e85ac859ff              CALL 0x0040fe80
00e73626  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e7362e  e8ede460ff              CALL 0x00481b20
00e73633  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e7363b  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e73643  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e7364b  488b942428060000        MOV RDX,qword ptr [RSP + 0x628]
00e73653  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e7365a  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e73662  ffd6                    CALL RSI
00e73664  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e7366c  488d056d711900          LEA RAX,[0x100a7e0]
00e73673  e808ed59ff              CALL 0x00412380
00e73678  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e73680  48894808                MOV qword ptr [RAX + 0x8],RCX
00e73684  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e7368c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e73690  833d495f420100          CMP dword ptr [0x022995e0],0x0
00e73697  750a                    JNZ 0x00e736a3
00e73699  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e736a1  eb10                    JMP 0x00e736b3
00e736a3  e8f80560ff              CALL 0x00473ca0
00e736a8  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e736b0  498933                  MOV qword ptr [R11],RSI
00e736b3  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e736bb  488930                  MOV qword ptr [RAX],RSI
00e736be  488d1ddb33c800          LEA RBX,[0x1af6aa0]
00e736c5  4889c1                  MOV RCX,RAX
00e736c8  488d05d1281300          LEA RAX,[0xfa5fa0]
00e736cf  e8acc859ff              CALL 0x0040ff80
00e736d4  4885c0                  TEST RAX,RAX
00e736d7  7445                    JZ 0x00e7371e
00e736d9  440f11bc24b0010000      MOVUPS xmmword ptr [RSP + 0x1b0],XMM15
00e736e2  488d0db733c800          LEA RCX,[0x1af6aa0]
00e736e9  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e736f1  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e736f9  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e73701  488d05d8671900          LEA RAX,[0x1009ee0]
00e73708  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e73710  e8abc359ff              CALL 0x0040fac0
00e73715  488d0d7c7cc800          LEA RCX,[0x1afb398]
00e7371c  eb43                    JMP 0x00e73761
00e7371e  440f11bc24a0010000      MOVUPS xmmword ptr [RSP + 0x1a0],XMM15
00e73727  488d0d7233c800          LEA RCX,[0x1af6aa0]
00e7372e  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e73736  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e7373e  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e73746  488d0533931800          LEA RAX,[0xffca80]
00e7374d  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e73755  e866c359ff              CALL 0x0040fac0
00e7375a  488d0d5f7cc800          LEA RCX,[0x1afb3c0]
00e73761  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e73769  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e7376d  833d6c5e420100          CMP dword ptr [0x022995e0],0x0
00e73774  7410                    JZ 0x00e73786
00e73776  e8450560ff              CALL 0x00473cc0
00e7377b  498903                  MOV qword ptr [R11],RAX
00e7377e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e73782  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e73786  48894248                MOV qword ptr [RDX + 0x48],RAX
00e7378a  488d05afc62300          LEA RAX,[0x10afe40]
00e73791  e8eaeb59ff              CALL 0x00412380
00e73796  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e7379e  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e737a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e737ad  488d1dec260a00          LEA RBX,[0xf15ea0]
00e737b4  4889c6                  MOV RSI,RAX
00e737b7  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e737bf  4889f1                  MOV RCX,RSI
00e737c2  ffd2                    CALL RDX
00e737c4  4885c0                  TEST RAX,RAX
00e737c7  0f841e010000            JZ 0x00e738eb
00e737cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e737d1  4889d8                  MOV RAX,RBX
00e737d4  ffd1                    CALL RCX
00e737d6  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e737de  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e737e6  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e737ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e737f5  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e737fd  ffd2                    CALL RDX
00e737ff  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e73807  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e7380f  488d050a8b0d00          LEA RAX,[0xf4c320]
00e73816  e865eb59ff              CALL 0x00412380
00e7381b  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e73823  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e7382b  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e73833  e8e8c459ff              CALL 0x0040fd20
00e73838  488d0d816c0c00          LEA RCX,[0xf3a4c0]
00e7383f  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e73847  48890a                  MOV qword ptr [RDX],RCX
00e7384a  833d8f5d420100          CMP dword ptr [0x022995e0],0x0
00e73851  7410                    JZ 0x00e73863
00e73853  e8680460ff              CALL 0x00473cc0
00e73858  498903                  MOV qword ptr [R11],RAX
00e7385b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e7385f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e73863  48894208                MOV qword ptr [RDX + 0x8],RAX
00e73867  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e7386f  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e73877  e8a4c459ff              CALL 0x0040fd20
00e7387c  488d0d3d6c0c00          LEA RCX,[0xf3a4c0]
00e73883  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e7388b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e7388f  833d4a5d420100          CMP dword ptr [0x022995e0],0x0
00e73896  7410                    JZ 0x00e738a8
00e73898  e8230460ff              CALL 0x00473cc0
00e7389d  498903                  MOV qword ptr [R11],RAX
00e738a0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e738a4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e738a8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e738ac  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e738b4  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e738bc  4889d1                  MOV RCX,RDX
00e738bf  bf02000000              MOV EDI,0x2
00e738c4  4889fe                  MOV RSI,RDI
00e738c7  e8d485eaff              CALL 0x00d1bea0
00e738cc  b890010000              MOV EAX,0x190
00e738d1  bbe9030000              MOV EBX,0x3e9
00e738d6  488d0dff602a00          LEA RCX,[0x11199dc]
00e738dd  bf24000000              MOV EDI,0x24
00e738e2  4881c410060000          ADD RSP,0x610
00e738e9  5d                      POP RBP
00e738ea  c3                      RET
00e738eb  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e738f3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e738fa  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e73902  ffd2                    CALL RDX
00e73904  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e7390c  488d05cd6e1900          LEA RAX,[0x100a7e0]
00e73913  e868ea59ff              CALL 0x00412380
00e73918  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e73920  48894808                MOV qword ptr [RAX + 0x8],RCX
00e73924  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7392c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e73930  833da95c420100          CMP dword ptr [0x022995e0],0x0
00e73937  750a                    JNZ 0x00e73943
00e73939  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e73941  eb10                    JMP 0x00e73953
00e73943  e8580360ff              CALL 0x00473ca0
00e73948  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e73950  498913                  MOV qword ptr [R11],RDX
00e73953  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e7395b  488910                  MOV qword ptr [RAX],RDX
00e7395e  488d1d3b31c800          LEA RBX,[0x1af6aa0]
00e73965  4889c1                  MOV RCX,RAX
00e73968  488d0531261300          LEA RAX,[0xfa5fa0]
00e7396f  e80cc659ff              CALL 0x0040ff80
00e73974  4885c0                  TEST RAX,RAX
00e73977  743c                    JZ 0x00e739b5
00e73979  488d0d2031c800          LEA RCX,[0x1af6aa0]
00e73980  48898c24b0010000        MOV qword ptr [RSP + 0x1b0],RCX
00e73988  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e73990  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e73998  488d0541651900          LEA RAX,[0x1009ee0]
00e7399f  488d9c24b0010000        LEA RBX,[RSP + 0x1b0]
00e739a7  e814c159ff              CALL 0x0040fac0
00e739ac  488d0de579c800          LEA RCX,[0x1afb398]
00e739b3  eb3a                    JMP 0x00e739ef
00e739b5  488d0de430c800          LEA RCX,[0x1af6aa0]
00e739bc  48898c24a0010000        MOV qword ptr [RSP + 0x1a0],RCX
00e739c4  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e739cc  48898c24a8010000        MOV qword ptr [RSP + 0x1a8],RCX
00e739d4  488d05a5901800          LEA RAX,[0xffca80]
00e739db  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e739e3  e8d8c059ff              CALL 0x0040fac0
00e739e8  488d0dd179c800          LEA RCX,[0x1afb3c0]
00e739ef  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e739f7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e739fb  833dde5b420100          CMP dword ptr [0x022995e0],0x0
00e73a02  7410                    JZ 0x00e73a14
00e73a04  e8b70260ff              CALL 0x00473cc0
00e73a09  498903                  MOV qword ptr [R11],RAX
00e73a0c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e73a10  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e73a14  48894248                MOV qword ptr [RDX + 0x48],RAX
00e73a18  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e73a20  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e73a28  e8f370eaff              CALL 0x00d1ab20
00e73a2d  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e73a35  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e73a3d  440f11bc2458030000      MOVUPS xmmword ptr [RSP + 0x358],XMM15
00e73a46  488dbc2460030000        LEA RDI,[RSP + 0x360]
00e73a4e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e73a57  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e73a60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73a65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73a6a  e8130960ff              CALL 0x00474382
00e73a6f  488b6d00                MOV RBP,qword ptr [RBP]
00e73a73  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00e73a7b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e73a7f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e73a83  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e73a87  4889c7                  MOV RDI,RAX
00e73a8a  4889f0                  MOV RAX,RSI
00e73a8d  4889de                  MOV RSI,RBX
00e73a90  488b9c2428060000        MOV RBX,qword ptr [RSP + 0x628]
00e73a98  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e73aa0  ffd2                    CALL RDX
00e73aa2  488b1424                MOV RDX,qword ptr [RSP]
00e73aa6  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00e73aae  488dbc2460030000        LEA RDI,[RSP + 0x360]
00e73ab6  488d742408              LEA RSI,[RSP + 0x8]
00e73abb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e73ac0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73ac5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73aca  e8010c60ff              CALL 0x004746d0
00e73acf  488b6d00                MOV RBP,qword ptr [RBP]
00e73ad3  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00e73adb  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e73ae3  488dbc24d8020000        LEA RDI,[RSP + 0x2d8]
00e73aeb  488db42460030000        LEA RSI,[RSP + 0x360]
00e73af3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e73afc  0f1f4000                NOP dword ptr [RAX]
00e73b00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73b05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73b0a  e8c10b60ff              CALL 0x004746d0
00e73b0f  488b6d00                MOV RBP,qword ptr [RBP]
00e73b13  4885c0                  TEST RAX,RAX
00e73b16  0f85a0000000            JNZ 0x00e73bbc
00e73b1c  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e73b24  4883bea800000000        CMP qword ptr [RSI + 0xa8],0x0
00e73b2c  751f                    JNZ 0x00e73b4d
00e73b2e  488b942400030000        MOV RDX,qword ptr [RSP + 0x300]
00e73b36  4c8b842408030000        MOV R8,qword ptr [RSP + 0x308]
00e73b3e  4c89842408010000        MOV qword ptr [RSP + 0x108],R8
00e73b46  31c0                    XOR EAX,EAX
00e73b48  e9fc070000              JMP 0x00e74349
00e73b4d  488d05cc870d00          LEA RAX,[0xf4c320]
00e73b54  e827e859ff              CALL 0x00412380
00e73b59  488d0d60690c00          LEA RCX,[0xf3a4c0]
00e73b60  488908                  MOV qword ptr [RAX],RCX
00e73b63  488d15a6dec700          LEA RDX,[0x1af1a10]
00e73b6a  48895008                MOV qword ptr [RAX + 0x8],RDX
00e73b6e  48894810                MOV qword ptr [RAX + 0x10],RCX
00e73b72  488d0d87dfc700          LEA RCX,[0x1af1b00]
00e73b79  48894818                MOV qword ptr [RAX + 0x18],RCX
00e73b7d  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e73b85  4889c1                  MOV RCX,RAX
00e73b88  bf02000000              MOV EDI,0x2
00e73b8d  4889fe                  MOV RSI,RDI
00e73b90  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e73b98  e80383eaff              CALL 0x00d1bea0
00e73b9d  b890010000              MOV EAX,0x190
00e73ba2  bbe9030000              MOV EBX,0x3e9
00e73ba7  488d0d35762900          LEA RCX,[0x110b1e3]
00e73bae  bf1a000000              MOV EDI,0x1a
00e73bb3  4881c410060000          ADD RSP,0x610
00e73bba  5d                      POP RBP
00e73bbb  c3                      RET
00e73bbc  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e73bc4  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e73bcc  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e73bd4  488b05d5e73e01          MOV RAX,qword ptr [0x022623b0]
00e73bdb  f20f100545dcc800        MOVSD XMM0,qword ptr [0x01b01828]
00e73be3  488b1d46dcc800          MOV RBX,qword ptr [0x01b01830]
00e73bea  488b0d47dcc800          MOV RCX,qword ptr [0x01b01838]
00e73bf1  488b3d48dcc800          MOV RDI,qword ptr [0x01b01840]
00e73bf8  488b3549dcc800          MOV RSI,qword ptr [0x01b01848]
00e73bff  4c8b054adcc800          MOV R8,qword ptr [0x01b01850]
00e73c06  4c8b0d4bdcc800          MOV R9,qword ptr [0x01b01858]
00e73c0d  4c8b154cdcc800          MOV R10,qword ptr [0x01b01860]
00e73c14  e8275de8ff              CALL 0x00cf9940
00e73c19  488d0500ea1c00          LEA RAX,[0x1042620]
00e73c20  488d9c24d0020000        LEA RBX,[RSP + 0x2d0]
00e73c28  e893be59ff              CALL 0x0040fac0
00e73c2d  4889c3                  MOV RBX,RAX
00e73c30  488d05e9e91c00          LEA RAX,[0x1042620]
00e73c37  e824e06aff              CALL 0x00521c60
00e73c3c  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e73c44  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e73c4c  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e73c54  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e73c5c  0f1f4000                NOP dword ptr [RAX]
00e73c60  e8fb7ceaff              CALL 0x00d1b960
00e73c65  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e73c6d  488dbc2470020000        LEA RDI,[RSP + 0x270]
00e73c75  488d7fe0                LEA RDI,[RDI + -0x20]
00e73c79  0f1f8000000000          NOP dword ptr [RAX]
00e73c80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73c85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73c8a  e8fc0660ff              CALL 0x0047438b
00e73c8f  488b6d00                MOV RBP,qword ptr [RBP]
00e73c93  488d1526680c00          LEA RDX,[0xf3a4c0]
00e73c9a  4889942470020000        MOV qword ptr [RSP + 0x270],RDX
00e73ca2  4c8d1db7dcc700          LEA R11,[0x1af1960]
00e73ca9  4c899c2478020000        MOV qword ptr [RSP + 0x278],R11
00e73cb1  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e73cb9  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e73cc1  31c0                    XOR EAX,EAX
00e73cc3  e8385b5eff              CALL 0x00459800
00e73cc8  e853c059ff              CALL 0x0040fd20
00e73ccd  488d15ec670c00          LEA RDX,[0xf3a4c0]
00e73cd4  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00e73cdc  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e73ce4  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e73cec  4c8d1d8ddcc700          LEA R11,[0x1af1980]
00e73cf3  4c899c2498020000        MOV qword ptr [RSP + 0x298],R11
00e73cfb  4c8b9c24e0000000        MOV R11,qword ptr [RSP + 0xe0]
00e73d03  4d85db                  TEST R11,R11
00e73d06  7406                    JZ 0x00e73d0e
00e73d08  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e73d0c  eb03                    JMP 0x00e73d11
00e73d0e  4c89d8                  MOV RAX,R11
00e73d11  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00e73d19  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e73d21  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e73d29  48899424b0020000        MOV qword ptr [RSP + 0x2b0],RDX
00e73d31  488d0d58dcc700          LEA RCX,[0x1af1990]
00e73d38  48898c24b8020000        MOV qword ptr [RSP + 0x2b8],RCX
00e73d40  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e73d48  e853bf59ff              CALL 0x0040fca0
00e73d4d  488d0dec680c00          LEA RCX,[0xf3a640]
00e73d54  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e73d5c  48898424c8020000        MOV qword ptr [RSP + 0x2c8],RAX
00e73d64  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e73d69  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e73d72  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e73d7a  bb02000000              MOV EBX,0x2
00e73d7f  31ff                    XOR EDI,EDI
00e73d81  488db42470020000        LEA RSI,[RSP + 0x270]
00e73d89  41b806000000            MOV R8D,0x6
00e73d8f  4d89c1                  MOV R9,R8
00e73d92  31c9                    XOR ECX,ECX
00e73d94  e8271bc6ff              CALL 0x00ad58c0
00e73d99  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e73da1  488b16                  MOV RDX,qword ptr [RSI]
00e73da4  4889942408050000        MOV qword ptr [RSP + 0x508],RDX
00e73dac  488d5608                LEA RDX,[RSI + 0x8]
00e73db0  488dbc2410050000        LEA RDI,[RSP + 0x510]
00e73db8  4889f0                  MOV RAX,RSI
00e73dbb  4889d6                  MOV RSI,RDX
00e73dbe  6690                    NOP
00e73dc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73dc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73dca  e8910860ff              CALL 0x00474660
00e73dcf  488b6d00                MOV RBP,qword ptr [RBP]
00e73dd3  4883bc24b805000000      CMP qword ptr [RSP + 0x5b8],0x0
00e73ddc  0f1f4000                NOP dword ptr [RAX]
00e73de0  0f84de000000            JZ 0x00e73ec4
00e73de6  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e73def  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00e73df8  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00e73e01  440f11bc2470040000      MOVUPS xmmword ptr [RSP + 0x470],XMM15
00e73e0a  488dbc2478040000        LEA RDI,[RSP + 0x478]
00e73e12  488d7fd0                LEA RDI,[RDI + -0x30]
00e73e16  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e73e1f  90                      NOP
00e73e20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73e25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73e2a  e84a0560ff              CALL 0x00474379
00e73e2f  488b6d00                MOV RBP,qword ptr [RBP]
00e73e33  488d842470040000        LEA RAX,[RSP + 0x470]
00e73e3b  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e73e43  e8b8675eff              CALL 0x0045a600
00e73e48  898424ec010000          MOV dword ptr [RSP + 0x1ec],EAX
00e73e4f  488d054a861100          LEA RAX,[0xf8c4a0]
00e73e56  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e73e5e  488d0d6c7f2800          LEA RCX,[0x10fbdd1]
00e73e65  bf0e000000              MOV EDI,0xe
00e73e6a  e8f13f5aff              CALL 0x00417e60
00e73e6f  c60001                  MOV byte ptr [RAX],0x1
00e73e72  488d0527861100          LEA RAX,[0xf8c4a0]
00e73e79  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e73e81  488d0d33342900          LEA RCX,[0x11072bb]
00e73e88  bf17000000              MOV EDI,0x17
00e73e8d  e8ce3f5aff              CALL 0x00417e60
00e73e92  c60001                  MOV byte ptr [RAX],0x1
00e73e95  488b8424b8050000        MOV RAX,qword ptr [RSP + 0x5b8]
00e73e9d  488b08                  MOV RCX,qword ptr [RAX]
00e73ea0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e73ea4  488d05f5851100          LEA RAX,[0xf8c4a0]
00e73eab  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e73eb3  e8c83b5aff              CALL 0x00417a80
00e73eb8  84db                    TEST BL,BL
00e73eba  7410                    JZ 0x00e73ecc
00e73ebc  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e73ec4  31c9                    XOR ECX,ECX
00e73ec6  31d2                    XOR EDX,EDX
00e73ec8  31db                    XOR EBX,EBX
00e73eca  eb19                    JMP 0x00e73ee5
00e73ecc  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e73ed4  b901000000              MOV ECX,0x1
00e73ed9  ba19000000              MOV EDX,0x19
00e73ede  488d1de05d2900          LEA RBX,[0x1109cc5]
00e73ee5  84c9                    TEST CL,CL
00e73ee7  0f85e1030000            JNZ 0x00e742ce
00e73eed  80b8a000000000          CMP byte ptr [RAX + 0xa0],0x0
00e73ef4  0f84bf030000            JZ 0x00e742b9
00e73efa  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e73f02  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e73f0a  e8319feaff              CALL 0x00d1de40
00e73f0f  488dbc24e0030000        LEA RDI,[RSP + 0x3e0]
00e73f17  488d7fd0                LEA RDI,[RDI + -0x30]
00e73f1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e73f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73f2a  e84a0460ff              CALL 0x00474379
00e73f2f  488b6d00                MOV RBP,qword ptr [RBP]
00e73f33  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e73f3b  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e73f43  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e73f4b  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00e73f53  488b8c2498010000        MOV RCX,qword ptr [RSP + 0x198]
00e73f5b  488b11                  MOV RDX,qword ptr [RCX]
00e73f5e  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e73f62  48899424f0030000        MOV qword ptr [RSP + 0x3f0],RDX
00e73f6a  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e73f72  48c784241004000001000000  MOV qword ptr [RSP + 0x410],0x1
00e73f7e  48c784242004000000020000  MOV qword ptr [RSP + 0x420],0x200
00e73f8a  48c784241804000000020000  MOV qword ptr [RSP + 0x418],0x200
00e73f96  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e73f9e  48899c2450040000        MOV qword ptr [RSP + 0x450],RBX
00e73fa6  488b8c2420060000        MOV RCX,qword ptr [RSP + 0x620]
00e73fae  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e73fb2  488b4120                MOV RAX,qword ptr [RCX + 0x20]
00e73fb6  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00e73fba  4889e7                  MOV RDI,RSP
00e73fbd  488db424e0030000        LEA RSI,[RSP + 0x3e0]
00e73fc5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e73fca  488d6c24f0              LEA RBP,[RSP + -0x10]
00e73fcf  e8ee0660ff              CALL 0x004746c2
00e73fd4  488b6d00                MOV RBP,qword ptr [RBP]
00e73fd8  488b9c2428060000        MOV RBX,qword ptr [RSP + 0x628]
00e73fe0  4889ca                  MOV RDX,RCX
00e73fe3  488b8c2430060000        MOV RCX,qword ptr [RSP + 0x630]
00e73feb  ffd2                    CALL RDX
00e73fed  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e73ff5  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e73ffd  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e74005  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00e7400d  4885f6                  TEST RSI,RSI
00e74010  0f85bf000000            JNZ 0x00e740d5
00e74016  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e7401e  6690                    NOP
00e74020  4881fa98750000          CMP RDX,0x7598
00e74027  747a                    JZ 0x00e740a3
00e74029  4881fa97750000          CMP RDX,0x7597
00e74030  743f                    JZ 0x00e74071
00e74032  4889f8                  MOV RAX,RDI
00e74035  e866bc59ff              CALL 0x0040fca0
00e7403a  488b8c2428060000        MOV RCX,qword ptr [RSP + 0x628]
00e74042  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e74049  488d1d5c1c2900          LEA RBX,[0x1105cac]
00e74050  488d3de9650c00          LEA RDI,[0xf3a640]
00e74057  4889c6                  MOV RSI,RAX
00e7405a  488b842430060000        MOV RAX,qword ptr [RSP + 0x630]
00e74062  4889ca                  MOV RDX,RCX
00e74065  b916000000              MOV ECX,0x16
00e7406a  ffd2                    CALL RDX
00e7406c  e948020000              JMP 0x00e742b9
00e74071  488b1d20e33e01          MOV RBX,qword ptr [0x02262398]
00e74078  488d0541b21100          LEA RAX,[0xf8f2c0]
00e7407f  b9ee030000              MOV ECX,0x3ee
00e74084  e8b7245aff              CALL 0x00416540
00e74089  488b08                  MOV RCX,qword ptr [RAX]
00e7408c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e74090  b891010000              MOV EAX,0x191
00e74095  bbee030000              MOV EBX,0x3ee
00e7409a  4881c410060000          ADD RSP,0x610
00e740a1  5d                      POP RBP
00e740a2  c3                      RET
00e740a3  488b1deee23e01          MOV RBX,qword ptr [0x02262398]
00e740aa  488d050fb21100          LEA RAX,[0xf8f2c0]
00e740b1  b9ec030000              MOV ECX,0x3ec
00e740b6  e885245aff              CALL 0x00416540
00e740bb  488b08                  MOV RCX,qword ptr [RAX]
00e740be  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e740c2  b891010000              MOV EAX,0x191
00e740c7  bbec030000              MOV EBX,0x3ec
00e740cc  4881c410060000          ADD RSP,0x610
00e740d3  5d                      POP RBP
00e740d4  c3                      RET
00e740d5  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e740dd  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e740e5  4889b424d8000000        MOV qword ptr [RSP + 0xd8],RSI
00e740ed  488b05bce23e01          MOV RAX,qword ptr [0x022623b0]
00e740f4  f20f1005ecd7c800        MOVSD XMM0,qword ptr [0x01b018e8]
00e740fc  488b1dedd7c800          MOV RBX,qword ptr [0x01b018f0]
00e74103  488b0deed7c800          MOV RCX,qword ptr [0x01b018f8]
00e7410a  488b3defd7c800          MOV RDI,qword ptr [0x01b01900]
00e74111  488b35f0d7c800          MOV RSI,qword ptr [0x01b01908]
00e74118  4c8b05f1d7c800          MOV R8,qword ptr [0x01b01910]
00e7411f  4c8b0df2d7c800          MOV R9,qword ptr [0x01b01918]
00e74126  4c8b15f3d7c800          MOV R10,qword ptr [0x01b01920]
00e7412d  e80e58e8ff              CALL 0x00cf9940
00e74132  488d0527b61900          LEA RAX,[0x100f760]
00e74139  488d9c24c0010000        LEA RBX,[RSP + 0x1c0]
00e74141  e87ab959ff              CALL 0x0040fac0
00e74146  4889c3                  MOV RBX,RAX
00e74149  488d0510b61900          LEA RAX,[0x100f760]
00e74150  e80bdb6aff              CALL 0x00521c60
00e74155  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e7415d  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e74165  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e7416d  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e74175  e8e677eaff              CALL 0x00d1b960
00e7417a  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e74182  488dbc2410020000        LEA RDI,[RSP + 0x210]
00e7418a  488d7fe0                LEA RDI,[RDI + -0x20]
00e7418e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e74197  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e741a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e741a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e741aa  e8dc0160ff              CALL 0x0047438b
00e741af  488b6d00                MOV RBP,qword ptr [RBP]
00e741b3  488d1506630c00          LEA RDX,[0xf3a4c0]
00e741ba  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00e741c2  4c8d1d47d9c700          LEA R11,[0x1af1b10]
00e741c9  4c899c2418020000        MOV qword ptr [RSP + 0x218],R11
00e741d1  488b9c2438010000        MOV RBX,qword ptr [RSP + 0x138]
00e741d9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e741e1  31c0                    XOR EAX,EAX
00e741e3  e818565eff              CALL 0x00459800
00e741e8  e833bb59ff              CALL 0x0040fd20
00e741ed  488d15cc620c00          LEA RDX,[0xf3a4c0]
00e741f4  4889942420020000        MOV qword ptr [RSP + 0x220],RDX
00e741fc  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e74204  4889942430020000        MOV qword ptr [RSP + 0x230],RDX
00e7420c  4c8d1d6dd7c700          LEA R11,[0x1af1980]
00e74213  4c899c2438020000        MOV qword ptr [RSP + 0x238],R11
00e7421b  4c8b9c24d8000000        MOV R11,qword ptr [RSP + 0xd8]
00e74223  4d85db                  TEST R11,R11
00e74226  7406                    JZ 0x00e7422e
00e74228  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e7422c  eb03                    JMP 0x00e74231
00e7422e  4c89de                  MOV RSI,R11
00e74231  4889b42440020000        MOV qword ptr [RSP + 0x240],RSI
00e74239  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e74241  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e74249  4889942450020000        MOV qword ptr [RSP + 0x250],RDX
00e74251  488d0d38d7c700          LEA RCX,[0x1af1990]
00e74258  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e74260  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e74268  e833ba59ff              CALL 0x0040fca0
00e7426d  488d0dcc630c00          LEA RCX,[0xf3a640]
00e74274  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e7427c  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e74284  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e74289  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e74292  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00e7429a  bb02000000              MOV EBX,0x2
00e7429f  31c9                    XOR ECX,ECX
00e742a1  31ff                    XOR EDI,EDI
00e742a3  488db42410020000        LEA RSI,[RSP + 0x210]
00e742ab  41b806000000            MOV R8D,0x6
00e742b1  4d89c1                  MOV R9,R8
00e742b4  e80716c6ff              CALL 0x00ad58c0
00e742b9  b8c8000000              MOV EAX,0xc8
00e742be  31db                    XOR EBX,EBX
00e742c0  31c9                    XOR ECX,ECX
00e742c2  4889df                  MOV RDI,RBX
00e742c5  4881c410060000          ADD RSP,0x610
00e742cc  5d                      POP RBP
00e742cd  c3                      RET
00e742ce  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e742d6  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e742de  488d055b850d00          LEA RAX,[0xf4c840]
00e742e5  e896e059ff              CALL 0x00412380
00e742ea  488d0dcf610c00          LEA RCX,[0xf3a4c0]
00e742f1  488908                  MOV qword ptr [RAX],RCX
00e742f4  488d0db5d7c700          LEA RCX,[0x1af1ab0]
00e742fb  48894808                MOV qword ptr [RAX + 0x8],RCX
00e742ff  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e74307  4889c1                  MOV RCX,RAX
00e7430a  bf01000000              MOV EDI,0x1
00e7430f  4889fe                  MOV RSI,RDI
00e74312  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e7431a  e8817beaff              CALL 0x00d1bea0
00e7431f  b890010000              MOV EAX,0x190
00e74324  bbe9030000              MOV EBX,0x3e9
00e74329  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e74331  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00e74339  4881c410060000          ADD RSP,0x610
00e74340  5d                      POP RBP
00e74341  c3                      RET
00e74342  4883c220                ADD RDX,0x20
00e74346  48ffc0                  INC RAX
00e74349  4c39c0                  CMP RAX,R8
00e7434c  7d66                    JGE 0x00e743b4
00e7434e  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e74352  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e74356  75ea                    JNZ 0x00e74342
00e74358  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e74360  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e74368  488b1a                  MOV RBX,qword ptr [RDX]
00e7436b  488b06                  MOV RAX,qword ptr [RSI]
00e7436e  e80d3459ff              CALL 0x00407780
00e74373  84c0                    TEST AL,AL
00e74375  7522                    JNZ 0x00e74399
00e74377  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e7437f  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e74387  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e7438f  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e74397  eba9                    JMP 0x00e74342
00e74399  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e743a1  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e743a9  4c39c2                  CMP RDX,R8
00e743ac  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e743b4  0f8cdff9ffff            JL 0x00e73d99
00e743ba  488d055f7f0d00          LEA RAX,[0xf4c320]
00e743c1  e8badf59ff              CALL 0x00412380
00e743c6  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e743ce  488d0deb600c00          LEA RCX,[0xf3a4c0]
00e743d5  488908                  MOV qword ptr [RAX],RCX
00e743d8  488d1551d6c700          LEA RDX,[0x1af1a30]
00e743df  48895008                MOV qword ptr [RAX + 0x8],RDX
00e743e3  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e743eb  488b1a                  MOV RBX,qword ptr [RDX]
00e743ee  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e743f2  4889d8                  MOV RAX,RBX
00e743f5  4889d3                  MOV RBX,RDX
00e743f8  e823b959ff              CALL 0x0040fd20
00e743fd  488d0dbc600c00          LEA RCX,[0xf3a4c0]
00e74404  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e7440c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e74410  833dc951420100          CMP dword ptr [0x022995e0],0x0
00e74417  7410                    JZ 0x00e74429
00e74419  e8a2f85fff              CALL 0x00473cc0
00e7441e  498903                  MOV qword ptr [R11],RAX
00e74421  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e74425  4d894308                MOV qword ptr [R11 + 0x8],R8
00e74429  48894218                MOV qword ptr [RDX + 0x18],RAX
00e7442d  488b842428060000        MOV RAX,qword ptr [RSP + 0x628]
00e74435  488b9c2430060000        MOV RBX,qword ptr [RSP + 0x630]
00e7443d  4889d1                  MOV RCX,RDX
00e74440  bf02000000              MOV EDI,0x2
00e74445  4889fe                  MOV RSI,RDI
00e74448  e8537aeaff              CALL 0x00d1bea0
00e7444d  b890010000              MOV EAX,0x190
00e74452  bbe9030000              MOV EBX,0x3e9
00e74457  488d0d67f52900          LEA RCX,[0x11139c5]
00e7445e  bf20000000              MOV EDI,0x20
00e74463  4881c410060000          ADD RSP,0x610
00e7446a  5d                      POP RBP
00e7446b  c3                      RET
00e7446c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e74471  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e74476  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e7447b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e74480  e85bd95fff              CALL 0x00471de0
00e74485  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7448a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7448f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e74494  e907f1ffff              JMP 0x00e735a0
