// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParam
// function_id: FUNC-0xe5f600
// entry: 0xe5f600  body_end(excl): 0xe60bcb
// instructions: 1026

00e5f600  4989e4                  MOV R12,RSP
00e5f603  4981ec28100000          SUB R12,0x1028
00e5f60a  0f8294150000            JC 0x00e60ba4
00e5f610  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5f614  0f868a150000            JBE 0x00e60ba4
00e5f61a  55                      PUSH RBP
00e5f61b  4889e5                  MOV RBP,RSP
00e5f61e  4881eca0100000          SUB RSP,0x10a0
00e5f625  48899c24b8100000        MOV qword ptr [RSP + 0x10b8],RBX
00e5f62d  48898c24c0100000        MOV qword ptr [RSP + 0x10c0],RCX
00e5f635  48898424b0100000        MOV qword ptr [RSP + 0x10b0],RAX
00e5f63d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e5f644  4889c8                  MOV RAX,RCX
00e5f647  ffd2                    CALL RDX
00e5f649  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e5f64e  7508                    JNZ 0x00e5f658
00e5f650  31c9                    XOR ECX,ECX
00e5f652  31db                    XOR EBX,EBX
00e5f654  31c0                    XOR EAX,EAX
00e5f656  eb42                    JMP 0x00e5f69a
00e5f658  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e5f660  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5f667  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e5f66f  ffd2                    CALL RDX
00e5f671  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e5f675  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e5f679  48898c24c0030000        MOV qword ptr [RSP + 0x3c0],RCX
00e5f681  488d0518641400          LEA RAX,[0xfa5aa0]
00e5f688  e8f3075bff              CALL 0x0040fe80
00e5f68d  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e5f695  e8862462ff              CALL 0x00481b20
00e5f69a  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e5f6a2  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e5f6aa  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e5f6b2  488b9424b8100000        MOV RDX,qword ptr [RSP + 0x10b8]
00e5f6ba  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e5f6c1  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e5f6c9  ffd6                    CALL RSI
00e5f6cb  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e5f6d3  488d0506b11a00          LEA RAX,[0x100a7e0]
00e5f6da  e8a12c5bff              CALL 0x00412380
00e5f6df  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e5f6e7  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5f6eb  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00e5f6f3  48895010                MOV qword ptr [RAX + 0x10],RDX
00e5f6f7  833de29e430100          CMP dword ptr [0x022995e0],0x0
00e5f6fe  6690                    NOP
00e5f700  750a                    JNZ 0x00e5f70c
00e5f702  488bb42488030000        MOV RSI,qword ptr [RSP + 0x388]
00e5f70a  eb10                    JMP 0x00e5f71c
00e5f70c  e88f4561ff              CALL 0x00473ca0
00e5f711  488bb42488030000        MOV RSI,qword ptr [RSP + 0x388]
00e5f719  498933                  MOV qword ptr [R11],RSI
00e5f71c  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e5f724  488930                  MOV qword ptr [RAX],RSI
00e5f727  488d1d7273c900          LEA RBX,[0x1af6aa0]
00e5f72e  4889c1                  MOV RCX,RAX
00e5f731  488d0568681400          LEA RAX,[0xfa5fa0]
00e5f738  e843085bff              CALL 0x0040ff80
00e5f73d  0f1f00                  NOP dword ptr [RAX]
00e5f740  4885c0                  TEST RAX,RAX
00e5f743  7449                    JZ 0x00e5f78e
00e5f745  440f11bc24e0030000      MOVUPS xmmword ptr [RSP + 0x3e0],XMM15
00e5f74e  488d0d4b73c900          LEA RCX,[0x1af6aa0]
00e5f755  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e5f75d  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e5f765  48899424e8030000        MOV qword ptr [RSP + 0x3e8],RDX
00e5f76d  488d056ca71a00          LEA RAX,[0x1009ee0]
00e5f774  488d9c24e0030000        LEA RBX,[RSP + 0x3e0]
00e5f77c  0f1f4000                NOP dword ptr [RAX]
00e5f780  e83b035bff              CALL 0x0040fac0
00e5f785  488d0d0cbcc900          LEA RCX,[0x1afb398]
00e5f78c  eb43                    JMP 0x00e5f7d1
00e5f78e  440f11bc24d0030000      MOVUPS xmmword ptr [RSP + 0x3d0],XMM15
00e5f797  488d0d0273c900          LEA RCX,[0x1af6aa0]
00e5f79e  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e5f7a6  488b942448030000        MOV RDX,qword ptr [RSP + 0x348]
00e5f7ae  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e5f7b6  488d05c3d21900          LEA RAX,[0xffca80]
00e5f7bd  488d9c24d0030000        LEA RBX,[RSP + 0x3d0]
00e5f7c5  e8f6025bff              CALL 0x0040fac0
00e5f7ca  488d0defbbc900          LEA RCX,[0x1afb3c0]
00e5f7d1  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e5f7d9  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5f7dd  833dfc9d430100          CMP dword ptr [0x022995e0],0x0
00e5f7e4  7410                    JZ 0x00e5f7f6
00e5f7e6  e8d54461ff              CALL 0x00473cc0
00e5f7eb  498903                  MOV qword ptr [R11],RAX
00e5f7ee  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5f7f2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5f7f6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5f7fa  488d05df612600          LEA RAX,[0x10c59e0]
00e5f801  e87a2b5bff              CALL 0x00412380
00e5f806  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00e5f80e  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e5f816  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e5f81d  488d1d3c5f0b00          LEA RBX,[0xf15760]
00e5f824  4889c6                  MOV RSI,RAX
00e5f827  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e5f82f  4889f1                  MOV RCX,RSI
00e5f832  ffd2                    CALL RDX
00e5f834  4885c0                  TEST RAX,RAX
00e5f837  0f841e010000            JZ 0x00e5f95b
00e5f83d  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e5f841  4889d8                  MOV RAX,RBX
00e5f844  ffd1                    CALL RCX
00e5f846  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00e5f84e  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00e5f856  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e5f85e  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e5f865  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e5f86d  ffd2                    CALL RDX
00e5f86f  48898424b0030000        MOV qword ptr [RSP + 0x3b0],RAX
00e5f877  48899c2428030000        MOV qword ptr [RSP + 0x328],RBX
00e5f87f  488d059aca0e00          LEA RAX,[0xf4c320]
00e5f886  e8f52a5bff              CALL 0x00412380
00e5f88b  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00e5f893  488b9c2430030000        MOV RBX,qword ptr [RSP + 0x330]
00e5f89b  488b8424c0030000        MOV RAX,qword ptr [RSP + 0x3c0]
00e5f8a3  e878045bff              CALL 0x0040fd20
00e5f8a8  488d0d11ac0d00          LEA RCX,[0xf3a4c0]
00e5f8af  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e5f8b7  48890a                  MOV qword ptr [RDX],RCX
00e5f8ba  833d1f9d430100          CMP dword ptr [0x022995e0],0x0
00e5f8c1  7410                    JZ 0x00e5f8d3
00e5f8c3  e8f84361ff              CALL 0x00473cc0
00e5f8c8  498903                  MOV qword ptr [R11],RAX
00e5f8cb  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e5f8cf  49897308                MOV qword ptr [R11 + 0x8],RSI
00e5f8d3  48894208                MOV qword ptr [RDX + 0x8],RAX
00e5f8d7  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00e5f8df  488b9c2428030000        MOV RBX,qword ptr [RSP + 0x328]
00e5f8e7  e834045bff              CALL 0x0040fd20
00e5f8ec  488d0dcdab0d00          LEA RCX,[0xf3a4c0]
00e5f8f3  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00e5f8fb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5f8ff  833dda9c430100          CMP dword ptr [0x022995e0],0x0
00e5f906  7410                    JZ 0x00e5f918
00e5f908  e8b34361ff              CALL 0x00473cc0
00e5f90d  498903                  MOV qword ptr [R11],RAX
00e5f910  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5f914  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5f918  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5f91c  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5f924  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5f92c  4889d1                  MOV RCX,RDX
00e5f92f  bf02000000              MOV EDI,0x2
00e5f934  4889fe                  MOV RSI,RDI
00e5f937  e864c5ebff              CALL 0x00d1bea0
00e5f93c  b890010000              MOV EAX,0x190
00e5f941  bbe9030000              MOV EBX,0x3e9
00e5f946  488d0d8fa02b00          LEA RCX,[0x11199dc]
00e5f94d  bf24000000              MOV EDI,0x24
00e5f952  4881c4a0100000          ADD RSP,0x10a0
00e5f959  5d                      POP RBP
00e5f95a  c3                      RET
00e5f95b  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e5f963  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e5f96a  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e5f972  ffd2                    CALL RDX
00e5f974  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e5f97c  488d055dae1a00          LEA RAX,[0x100a7e0]
00e5f983  e8f8295bff              CALL 0x00412380
00e5f988  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e5f990  48894808                MOV qword ptr [RAX + 0x8],RCX
00e5f994  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e5f99c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5f9a0  833d399c430100          CMP dword ptr [0x022995e0],0x0
00e5f9a7  750a                    JNZ 0x00e5f9b3
00e5f9a9  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e5f9b1  eb10                    JMP 0x00e5f9c3
00e5f9b3  e8e84261ff              CALL 0x00473ca0
00e5f9b8  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e5f9c0  498913                  MOV qword ptr [R11],RDX
00e5f9c3  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00e5f9cb  488910                  MOV qword ptr [RAX],RDX
00e5f9ce  488d1dcb70c900          LEA RBX,[0x1af6aa0]
00e5f9d5  4889c1                  MOV RCX,RAX
00e5f9d8  488d05c1651400          LEA RAX,[0xfa5fa0]
00e5f9df  90                      NOP
00e5f9e0  e89b055bff              CALL 0x0040ff80
00e5f9e5  4885c0                  TEST RAX,RAX
00e5f9e8  743c                    JZ 0x00e5fa26
00e5f9ea  488d0daf70c900          LEA RCX,[0x1af6aa0]
00e5f9f1  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e5f9f9  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e5fa01  48899424e8030000        MOV qword ptr [RSP + 0x3e8],RDX
00e5fa09  488d05d0a41a00          LEA RAX,[0x1009ee0]
00e5fa10  488d9c24e0030000        LEA RBX,[RSP + 0x3e0]
00e5fa18  e8a3005bff              CALL 0x0040fac0
00e5fa1d  488d0d74b9c900          LEA RCX,[0x1afb398]
00e5fa24  eb3a                    JMP 0x00e5fa60
00e5fa26  488d0d7370c900          LEA RCX,[0x1af6aa0]
00e5fa2d  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e5fa35  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00e5fa3d  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e5fa45  488d0534d01900          LEA RAX,[0xffca80]
00e5fa4c  488d9c24d0030000        LEA RBX,[RSP + 0x3d0]
00e5fa54  e867005bff              CALL 0x0040fac0
00e5fa59  488d0d60b9c900          LEA RCX,[0x1afb3c0]
00e5fa60  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e5fa68  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e5fa6c  833d6d9b430100          CMP dword ptr [0x022995e0],0x0
00e5fa73  7410                    JZ 0x00e5fa85
00e5fa75  e8464261ff              CALL 0x00473cc0
00e5fa7a  498903                  MOV qword ptr [R11],RAX
00e5fa7d  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e5fa81  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e5fa85  48894248                MOV qword ptr [RDX + 0x48],RAX
00e5fa89  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5fa91  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5fa99  e882b0ebff              CALL 0x00d1ab20
00e5fa9e  440f11bc2448050000      MOVUPS xmmword ptr [RSP + 0x548],XMM15
00e5faa7  488dbc2450050000        LEA RDI,[RSP + 0x550]
00e5faaf  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5fab8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e5fac0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fac5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5faca  e8b34861ff              CALL 0x00474382
00e5facf  488b6d00                MOV RBP,qword ptr [RBP]
00e5fad3  488b8c24b0100000        MOV RCX,qword ptr [RSP + 0x10b0]
00e5fadb  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e5fadf  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e5fae3  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e5fae7  4889c7                  MOV RDI,RAX
00e5faea  4889f0                  MOV RAX,RSI
00e5faed  4889de                  MOV RSI,RBX
00e5faf0  488b9c24b8100000        MOV RBX,qword ptr [RSP + 0x10b8]
00e5faf8  488b8c24c0100000        MOV RCX,qword ptr [RSP + 0x10c0]
00e5fb00  ffd2                    CALL RDX
00e5fb02  488b1424                MOV RDX,qword ptr [RSP]
00e5fb06  4889942448050000        MOV qword ptr [RSP + 0x548],RDX
00e5fb0e  488dbc2450050000        LEA RDI,[RSP + 0x550]
00e5fb16  488d742408              LEA RSI,[RSP + 0x8]
00e5fb1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5fb20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fb25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fb2a  e8a14b61ff              CALL 0x004746d0
00e5fb2f  488b6d00                MOV RBP,qword ptr [RBP]
00e5fb33  488b942448050000        MOV RDX,qword ptr [RSP + 0x548]
00e5fb3b  48899424c0040000        MOV qword ptr [RSP + 0x4c0],RDX
00e5fb43  488dbc24c8040000        LEA RDI,[RSP + 0x4c8]
00e5fb4b  488db42450050000        LEA RSI,[RSP + 0x550]
00e5fb53  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5fb5c  0f1f4000                NOP dword ptr [RAX]
00e5fb60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fb65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fb6a  e8614b61ff              CALL 0x004746d0
00e5fb6f  488b6d00                MOV RBP,qword ptr [RBP]
00e5fb73  4885c0                  TEST RAX,RAX
00e5fb76  0f85a8000000            JNZ 0x00e5fc24
00e5fb7c  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e5fb84  488b9618010000          MOV RDX,qword ptr [RSI + 0x118]
00e5fb8b  4885d2                  TEST RDX,RDX
00e5fb8e  7478                    JZ 0x00e5fc08
00e5fb90  803a00                  CMP byte ptr [RDX],0x0
00e5fb93  7573                    JNZ 0x00e5fc08
00e5fb95  488d0584c70e00          LEA RAX,[0xf4c320]
00e5fb9c  0f1f4000                NOP dword ptr [RAX]
00e5fba0  e8db275bff              CALL 0x00412380
00e5fba5  488d0d14a90d00          LEA RCX,[0xf3a4c0]
00e5fbac  488908                  MOV qword ptr [RAX],RCX
00e5fbaf  488d155a1ec900          LEA RDX,[0x1af1a10]
00e5fbb6  48895008                MOV qword ptr [RAX + 0x8],RDX
00e5fbba  48894810                MOV qword ptr [RAX + 0x10],RCX
00e5fbbe  488d0d5b1ec900          LEA RCX,[0x1af1a20]
00e5fbc5  48894818                MOV qword ptr [RAX + 0x18],RCX
00e5fbc9  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5fbd1  4889c1                  MOV RCX,RAX
00e5fbd4  bf02000000              MOV EDI,0x2
00e5fbd9  4889fe                  MOV RSI,RDI
00e5fbdc  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5fbe4  e8b7c2ebff              CALL 0x00d1bea0
00e5fbe9  b890010000              MOV EAX,0x190
00e5fbee  bbe9030000              MOV EBX,0x3e9
00e5fbf3  488d0d9bb52a00          LEA RCX,[0x110b195]
00e5fbfa  bf1a000000              MOV EDI,0x1a
00e5fbff  4881c4a0100000          ADD RSP,0x10a0
00e5fc06  5d                      POP RBP
00e5fc07  c3                      RET
00e5fc08  488b9424f0040000        MOV RDX,qword ptr [RSP + 0x4f0]
00e5fc10  4c8b8424f8040000        MOV R8,qword ptr [RSP + 0x4f8]
00e5fc18  4c89842430030000        MOV qword ptr [RSP + 0x330],R8
00e5fc20  31c0                    XOR EAX,EAX
00e5fc22  eb3f                    JMP 0x00e5fc63
00e5fc24  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e5fc2c  488b1d65274001          MOV RBX,qword ptr [0x02262398]
00e5fc33  488d0586f61200          LEA RAX,[0xf8f2c0]
00e5fc3a  e801695bff              CALL 0x00416540
00e5fc3f  488b08                  MOV RCX,qword ptr [RAX]
00e5fc42  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e5fc46  b8f4010000              MOV EAX,0x1f4
00e5fc4b  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e5fc53  4881c4a0100000          ADD RSP,0x10a0
00e5fc5a  5d                      POP RBP
00e5fc5b  c3                      RET
00e5fc5c  4883c220                ADD RDX,0x20
00e5fc60  48ffc0                  INC RAX
00e5fc63  4c39c0                  CMP RAX,R8
00e5fc66  0f8de7000000            JGE 0x00e5fd53
00e5fc6c  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e5fc74  48899424a0030000        MOV qword ptr [RSP + 0x3a0],RDX
00e5fc7c  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e5fc80  4c898c2420030000        MOV qword ptr [RSP + 0x320],R9
00e5fc88  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00e5fc8c  488b1a                  MOV RBX,qword ptr [RDX]
00e5fc8f  48899c24c0030000        MOV qword ptr [RSP + 0x3c0],RBX
00e5fc97  4c39c9                  CMP RCX,R9
00e5fc9a  7406                    JZ 0x00e5fca2
00e5fc9c  31c9                    XOR ECX,ECX
00e5fc9e  6690                    NOP
00e5fca0  eb3e                    JMP 0x00e5fce0
00e5fca2  488b06                  MOV RAX,qword ptr [RSI]
00e5fca5  e8d67a5aff              CALL 0x00407780
00e5fcaa  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e5fcb2  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e5fcba  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e5fcc2  4c8b842430030000        MOV R8,qword ptr [RSP + 0x330]
00e5fcca  4c8b8c2420030000        MOV R9,qword ptr [RSP + 0x320]
00e5fcd2  89c1                    MOV ECX,EAX
00e5fcd4  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e5fcdc  0f1f4000                NOP dword ptr [RAX]
00e5fce0  84c9                    TEST CL,CL
00e5fce2  7407                    JZ 0x00e5fceb
00e5fce4  b901000000              MOV ECX,0x1
00e5fce9  eb5d                    JMP 0x00e5fd48
00e5fceb  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5fcf3  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5fcfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5fd00  e85b7cebff              CALL 0x00d17960
00e5fd05  488b8c2420030000        MOV RCX,qword ptr [RSP + 0x320]
00e5fd0d  4839cb                  CMP RBX,RCX
00e5fd10  7404                    JZ 0x00e5fd16
00e5fd12  31c0                    XOR EAX,EAX
00e5fd14  eb10                    JMP 0x00e5fd26
00e5fd16  4889d9                  MOV RCX,RBX
00e5fd19  488b9c24c0030000        MOV RBX,qword ptr [RSP + 0x3c0]
00e5fd21  e85a7a5aff              CALL 0x00407780
00e5fd26  488b9424a0030000        MOV RDX,qword ptr [RSP + 0x3a0]
00e5fd2e  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e5fd36  4c8b842430030000        MOV R8,qword ptr [RSP + 0x330]
00e5fd3e  89c1                    MOV ECX,EAX
00e5fd40  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00e5fd48  84c9                    TEST CL,CL
00e5fd4a  0f840cffffff            JZ 0x00e5fc5c
00e5fd50  4c39c0                  CMP RAX,R8
00e5fd53  0f8d940d0000            JGE 0x00e60aed
00e5fd59  440f11bc24480b0000      MOVUPS xmmword ptr [RSP + 0xb48],XMM15
00e5fd62  488dbc24500b0000        LEA RDI,[RSP + 0xb50]
00e5fd6a  488d7fd0                LEA RDI,[RDI + -0x30]
00e5fd6e  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5fd77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5fd80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fd85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fd8a  e8a54561ff              CALL 0x00474334
00e5fd8f  488b6d00                MOV RBP,qword ptr [RBP]
00e5fd93  488b16                  MOV RDX,qword ptr [RSI]
00e5fd96  48891424                MOV qword ptr [RSP],RDX
00e5fd9a  488d5608                LEA RDX,[RSI + 0x8]
00e5fd9e  488d7c2408              LEA RDI,[RSP + 0x8]
00e5fda3  4889d6                  MOV RSI,RDX
00e5fda6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fdab  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fdb0  e8654861ff              CALL 0x0047461a
00e5fdb5  488b6d00                MOV RBP,qword ptr [RBP]
00e5fdb9  488b9c24b8100000        MOV RBX,qword ptr [RSP + 0x10b8]
00e5fdc1  488b8c24c0100000        MOV RCX,qword ptr [RSP + 0x10c0]
00e5fdc9  488b8424b0100000        MOV RAX,qword ptr [RSP + 0x10b0]
00e5fdd1  e80a4f0000              CALL 0x00e64ce0
00e5fdd6  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e5fdde  48899424480b0000        MOV qword ptr [RSP + 0xb48],RDX
00e5fde6  488db42460010000        LEA RSI,[RSP + 0x160]
00e5fdee  4889fa                  MOV RDX,RDI
00e5fdf1  488dbc24500b0000        LEA RDI,[RSP + 0xb50]
00e5fdf9  0f1f8000000000          NOP dword ptr [RAX]
00e5fe00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fe05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fe0a  e80b4861ff              CALL 0x0047461a
00e5fe0f  488b6d00                MOV RBP,qword ptr [RBP]
00e5fe13  4c8b8c24480b0000        MOV R9,qword ptr [RSP + 0xb48]
00e5fe1b  4c898c24f0090000        MOV qword ptr [RSP + 0x9f0],R9
00e5fe23  488dbc24f8090000        LEA RDI,[RSP + 0x9f8]
00e5fe2b  488db424500b0000        LEA RSI,[RSP + 0xb50]
00e5fe33  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5fe3c  0f1f4000                NOP dword ptr [RAX]
00e5fe40  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5fe45  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5fe4a  e8cb4761ff              CALL 0x0047461a
00e5fe4f  488b6d00                MOV RBP,qword ptr [RBP]
00e5fe53  4885d2                  TEST RDX,RDX
00e5fe56  0f85560c0000            JNZ 0x00e60ab2
00e5fe5c  0f1f4000                NOP dword ptr [RAX]
00e5fe60  84c0                    TEST AL,AL
00e5fe62  0f84c2000000            JZ 0x00e5ff2a
00e5fe68  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00e5fe70  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e5fe78  488d05a1c40e00          LEA RAX,[0xf4c320]
00e5fe7f  90                      NOP
00e5fe80  e8fb245bff              CALL 0x00412380
00e5fe85  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00e5fe8d  488d0d2ca60d00          LEA RCX,[0xf3a4c0]
00e5fe94  488908                  MOV qword ptr [RAX],RCX
00e5fe97  488d15a21bc900          LEA RDX,[0x1af1a40]
00e5fe9e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e5fea2  488b9c24c8020000        MOV RBX,qword ptr [RSP + 0x2c8]
00e5feaa  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e5feb2  e869fe5aff              CALL 0x0040fd20
00e5feb7  488d0d02a60d00          LEA RCX,[0xf3a4c0]
00e5febe  488b942498030000        MOV RDX,qword ptr [RSP + 0x398]
00e5fec6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e5feca  833d0f97430100          CMP dword ptr [0x022995e0],0x0
00e5fed1  7410                    JZ 0x00e5fee3
00e5fed3  e8e83d61ff              CALL 0x00473cc0
00e5fed8  498903                  MOV qword ptr [R11],RAX
00e5fedb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5fedf  4d894308                MOV qword ptr [R11 + 0x8],R8
00e5fee3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e5fee7  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5feef  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5fef7  4889d1                  MOV RCX,RDX
00e5fefa  bf02000000              MOV EDI,0x2
00e5feff  4889fe                  MOV RSI,RDI
00e5ff02  e899bfebff              CALL 0x00d1bea0
00e5ff07  b890010000              MOV EAX,0x190
00e5ff0c  bbe9030000              MOV EBX,0x3e9
00e5ff11  488b8c2468030000        MOV RCX,qword ptr [RSP + 0x368]
00e5ff19  488bbc24c8020000        MOV RDI,qword ptr [RSP + 0x2c8]
00e5ff21  4881c4a0100000          ADD RSP,0x10a0
00e5ff28  5d                      POP RBP
00e5ff29  c3                      RET
00e5ff2a  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e5ff32  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e5ff3a  e8e1a5ebff              CALL 0x00d1a520
00e5ff3f  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e5ff47  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e5ff4f  4883790806              CMP qword ptr [RCX + 0x8],0x6
00e5ff54  7c27                    JL 0x00e5ff7d
00e5ff56  488b01                  MOV RAX,qword ptr [RCX]
00e5ff59  488d1da6252900          LEA RBX,[0x10f2506]
00e5ff60  b906000000              MOV ECX,0x6
00e5ff65  e816785aff              CALL 0x00407780
00e5ff6a  84c0                    TEST AL,AL
00e5ff6c  7407                    JZ 0x00e5ff75
00e5ff6e  ba01000000              MOV EDX,0x1
00e5ff73  eb2b                    JMP 0x00e5ffa0
00e5ff75  488b8c24c8030000        MOV RCX,qword ptr [RSP + 0x3c8]
00e5ff7d  488b01                  MOV RAX,qword ptr [RCX]
00e5ff80  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e5ff84  bf06000000              MOV EDI,0x6
00e5ff89  488d0d7c252900          LEA RCX,[0x10f250c]
00e5ff90  e86b526bff              CALL 0x00515200
00e5ff95  4885c0                  TEST RAX,RAX
00e5ff98  0f9dc2                  SETGE DL
00e5ff9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5ffa0  84d2                    TEST DL,DL
00e5ffa2  0f840e010000            JZ 0x00e600b6
00e5ffa8  488dbc24b0080000        LEA RDI,[RSP + 0x8b0]
00e5ffb0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e5ffb9  0f1f8000000000          NOP dword ptr [RAX]
00e5ffc0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e5ffc5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e5ffca  e86e4361ff              CALL 0x0047433d
00e5ffcf  488b6d00                MOV RBP,qword ptr [RBP]
00e5ffd3  488b9424b0100000        MOV RDX,qword ptr [RSP + 0x10b0]
00e5ffdb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e5ffdf  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e5ffe3  498b5020                MOV RDX,qword ptr [R8 + 0x20]
00e5ffe7  4c8b8424c8030000        MOV R8,qword ptr [RSP + 0x3c8]
00e5ffef  498b38                  MOV RDI,qword ptr [R8]
00e5fff2  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e5fff6  488b9c24b8100000        MOV RBX,qword ptr [RSP + 0x10b8]
00e5fffe  488b8c24c0100000        MOV RCX,qword ptr [RSP + 0x10c0]
00e60006  ffd2                    CALL RDX
00e60008  488dbc24b0080000        LEA RDI,[RSP + 0x8b0]
00e60010  4889e6                  MOV RSI,RSP
00e60013  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6001c  0f1f4000                NOP dword ptr [RAX]
00e60020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e60025  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6002a  e8f94561ff              CALL 0x00474628
00e6002f  488b6d00                MOV RBP,qword ptr [RBP]
00e60033  488dbc2470070000        LEA RDI,[RSP + 0x770]
00e6003b  488db424b0080000        LEA RSI,[RSP + 0x8b0]
00e60043  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e60048  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6004d  e8d64561ff              CALL 0x00474628
00e60052  488b6d00                MOV RBP,qword ptr [RBP]
00e60056  4885c0                  TEST RAX,RAX
00e60059  7523                    JNZ 0x00e6007e
00e6005b  488b942458080000        MOV RDX,qword ptr [RSP + 0x858]
00e60063  488bb42450080000        MOV RSI,qword ptr [RSP + 0x850]
00e6006b  4c8b8424e8020000        MOV R8,qword ptr [RSP + 0x2e8]
00e60073  4989d1                  MOV R9,RDX
00e60076  4c29c2                  SUB RDX,R8
00e60079  e9b0020000              JMP 0x00e6032e
00e6007e  48898c24f8020000        MOV qword ptr [RSP + 0x2f8],RCX
00e60086  488b1d0b234001          MOV RBX,qword ptr [0x02262398]
00e6008d  488d052cf21200          LEA RAX,[0xf8f2c0]
00e60094  e8a7645bff              CALL 0x00416540
00e60099  488b08                  MOV RCX,qword ptr [RAX]
00e6009c  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e600a0  b8f4010000              MOV EAX,0x1f4
00e600a5  488b9c24f8020000        MOV RBX,qword ptr [RSP + 0x2f8]
00e600ad  4881c4a0100000          ADD RSP,0x10a0
00e600b4  5d                      POP RBP
00e600b5  c3                      RET
00e600b6  440f11bc2490040000      MOVUPS xmmword ptr [RSP + 0x490],XMM15
00e600bf  440f11bc24a0040000      MOVUPS xmmword ptr [RSP + 0x4a0],XMM15
00e600c8  440f11bc24b0040000      MOVUPS xmmword ptr [RSP + 0x4b0],XMM15
00e600d1  488dbc24a0060000        LEA RDI,[RSP + 0x6a0]
00e600d9  488d7fd0                LEA RDI,[RDI + -0x30]
00e600dd  0f1f00                  NOP dword ptr [RAX]
00e600e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e600e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e600ea  e8734261ff              CALL 0x00474362
00e600ef  488b6d00                MOV RBP,qword ptr [RBP]
00e600f3  488d8424a0060000        LEA RAX,[RSP + 0x6a0]
00e600fb  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00e60103  e8f8a45fff              CALL 0x0045a600
00e60108  8984249c040000          MOV dword ptr [RSP + 0x49c],EAX
00e6010f  440f11bc2460040000      MOVUPS xmmword ptr [RSP + 0x460],XMM15
00e60118  440f11bc2470040000      MOVUPS xmmword ptr [RSP + 0x470],XMM15
00e60121  440f11bc2480040000      MOVUPS xmmword ptr [RSP + 0x480],XMM15
00e6012a  488dbc24d0050000        LEA RDI,[RSP + 0x5d0]
00e60132  488d7fd0                LEA RDI,[RDI + -0x30]
00e60136  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e6013f  90                      NOP
00e60140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e60145  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6014a  e8134261ff              CALL 0x00474362
00e6014f  488b6d00                MOV RBP,qword ptr [RBP]
00e60153  488d8424d0050000        LEA RAX,[RSP + 0x5d0]
00e6015b  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00e60163  e898a45fff              CALL 0x0045a600
00e60168  8984246c040000          MOV dword ptr [RSP + 0x46c],EAX
00e6016f  488dbc24a00e0000        LEA RDI,[RSP + 0xea0]
00e60177  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e60180  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e60185  488d6c24f0              LEA RBP,[RSP + -0x10]
00e6018a  e8694161ff              CALL 0x004742f8
00e6018f  488b6d00                MOV RBP,qword ptr [RBP]
00e60193  e8c86febff              CALL 0x00d17160
00e60198  488dbc24a00e0000        LEA RDI,[RSP + 0xea0]
00e601a0  4889e6                  MOV RSI,RSP
00e601a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e601a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e601ad  e8ce4361ff              CALL 0x00474580
00e601b2  488b6d00                MOV RBP,qword ptr [RBP]
00e601b6  488dbc24a00c0000        LEA RDI,[RSP + 0xca0]
00e601be  488db424a00e0000        LEA RSI,[RSP + 0xea0]
00e601c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e601cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e601d0  e8ab4361ff              CALL 0x00474580
00e601d5  488b6d00                MOV RBP,qword ptr [RBP]
00e601d9  4885c0                  TEST RAX,RAX
00e601dc  7412                    JZ 0x00e601f0
00e601de  488d942460040000        LEA RDX,[RSP + 0x460]
00e601e6  488d842490040000        LEA RAX,[RSP + 0x490]
00e601ee  eb60                    JMP 0x00e60250
00e601f0  488b9c24380d0000        MOV RBX,qword ptr [RSP + 0xd38]
00e601f8  48899c2470030000        MOV qword ptr [RSP + 0x370],RBX
00e60200  488d05f9c21200          LEA RAX,[0xf8c500]
00e60207  488d0d639b2900          LEA RCX,[0x10f9d71]
00e6020e  bf0c000000              MOV EDI,0xc
00e60213  e8a8745bff              CALL 0x004176c0
00e60218  488b10                  MOV RDX,qword ptr [RAX]
00e6021b  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e60223  488d05d6c21200          LEA RAX,[0xf8c500]
00e6022a  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e60232  488d0d9dac2900          LEA RCX,[0x10faed6]
00e60239  bf0d000000              MOV EDI,0xd
00e6023e  6690                    NOP
00e60240  e87b745bff              CALL 0x004176c0
00e60245  488b10                  MOV RDX,qword ptr [RAX]
00e60248  488b842480030000        MOV RAX,qword ptr [RSP + 0x380]
00e60250  4889942478030000        MOV qword ptr [RSP + 0x378],RDX
00e60258  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e60260  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e60268  488b0e                  MOV RCX,qword ptr [RSI]
00e6026b  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e6026f  4889d3                  MOV RBX,RDX
00e60272  488d05c7c11200          LEA RAX,[0xf8c440]
00e60279  e842745bff              CALL 0x004176c0
00e6027e  48833800                CMP qword ptr [RAX],0x0
00e60282  7f07                    JG 0x00e6028b
00e60284  ba00040000              MOV EDX,0x400
00e60289  eb26                    JMP 0x00e602b1
00e6028b  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e60293  488b0a                  MOV RCX,qword ptr [RDX]
00e60296  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e6029a  488d059fc11200          LEA RAX,[0xf8c440]
00e602a1  488b9c2478030000        MOV RBX,qword ptr [RSP + 0x378]
00e602a9  e812745bff              CALL 0x004176c0
00e602ae  488b10                  MOV RDX,qword ptr [RAX]
00e602b1  48899424d0020000        MOV qword ptr [RSP + 0x2d0],RDX
00e602b9  488bb424c8030000        MOV RSI,qword ptr [RSP + 0x3c8]
00e602c1  488b0e                  MOV RCX,qword ptr [RSI]
00e602c4  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00e602c8  488d0571c11200          LEA RAX,[0xf8c440]
00e602cf  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e602d7  e8e4735bff              CALL 0x004176c0
00e602dc  48833800                CMP qword ptr [RAX],0x0
00e602e0  7f07                    JG 0x00e602e9
00e602e2  ba00080000              MOV EDX,0x800
00e602e7  eb26                    JMP 0x00e6030f
00e602e9  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e602f1  488b0a                  MOV RCX,qword ptr [RDX]
00e602f4  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e602f8  488d0541c11200          LEA RAX,[0xf8c440]
00e602ff  488b9c2480030000        MOV RBX,qword ptr [RSP + 0x380]
00e60307  e8b4735bff              CALL 0x004176c0
00e6030c  488b10                  MOV RDX,qword ptr [RAX]
00e6030f  4c8b8424e8020000        MOV R8,qword ptr [RSP + 0x2e8]
00e60317  4989d1                  MOV R9,RDX
00e6031a  4d29c1                  SUB R9,R8
00e6031d  488bb424d0020000        MOV RSI,qword ptr [RSP + 0x2d0]
00e60325  4889d0                  MOV RAX,RDX
00e60328  4c89ca                  MOV RDX,R9
00e6032b  4989c1                  MOV R9,RAX
00e6032e  4c8b9424c8030000        MOV R10,qword ptr [RSP + 0x3c8]
00e60336  4d8b9aa0000000          MOV R11,qword ptr [R10 + 0xa0]
00e6033d  0f1f00                  NOP dword ptr [RAX]
00e60340  4d85db                  TEST R11,R11
00e60343  7403                    JZ 0x00e60348
00e60345  498b13                  MOV RDX,qword ptr [R11]
00e60348  4d8b9a88000000          MOV R11,qword ptr [R10 + 0x88]
00e6034f  4d85db                  TEST R11,R11
00e60352  7405                    JZ 0x00e60359
00e60354  4d8b1b                  MOV R11,qword ptr [R11]
00e60357  eb06                    JMP 0x00e6035f
00e60359  41bb01000000            MOV R11D,0x1
00e6035f  4c899c24d8020000        MOV qword ptr [RSP + 0x2d8],R11
00e60367  4c898c24e0020000        MOV qword ptr [RSP + 0x2e0],R9
00e6036f  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e60377  4889b424f0020000        MOV qword ptr [RSP + 0x2f0],RSI
00e6037f  90                      NOP
00e60380  4939f0                  CMP R8,RSI
00e60383  0f8eb8000000            JLE 0x00e60441
00e60389  49837a0806              CMP qword ptr [R10 + 0x8],0x6
00e6038e  7d04                    JGE 0x00e60394
00e60390  31c0                    XOR EAX,EAX
00e60392  eb44                    JMP 0x00e603d8
00e60394  498b02                  MOV RAX,qword ptr [R10]
00e60397  488d1d68212900          LEA RBX,[0x10f2506]
00e6039e  b906000000              MOV ECX,0x6
00e603a3  e8d8735aff              CALL 0x00407780
00e603a8  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00e603b0  488bb424f0020000        MOV RSI,qword ptr [RSP + 0x2f0]
00e603b8  4c8b8424e8020000        MOV R8,qword ptr [RSP + 0x2e8]
00e603c0  4c8b8c24e0020000        MOV R9,qword ptr [RSP + 0x2e0]
00e603c8  4c8b9424c8030000        MOV R10,qword ptr [RSP + 0x3c8]
00e603d0  4c8b9c24d8020000        MOV R11,qword ptr [RSP + 0x2d8]
00e603d8  84c0                    TEST AL,AL
00e603da  7525                    JNZ 0x00e60401
00e603dc  498b02                  MOV RAX,qword ptr [R10]
00e603df  498b5a08                MOV RBX,qword ptr [R10 + 0x8]
00e603e3  488d0d22212900          LEA RCX,[0x10f250c]
00e603ea  bf06000000              MOV EDI,0x6
00e603ef  e80c4e6bff              CALL 0x00515200
00e603f4  4885c0                  TEST RAX,RAX
00e603f7  7c48                    JL 0x00e60441
00e603f9  488bb424f0020000        MOV RSI,qword ptr [RSP + 0x2f0]
00e60401  4889f0                  MOV RAX,RSI
00e60404  bb0a000000              MOV EBX,0xa
00e60409  e852cd62ff              CALL 0x0048d160
00e6040e  b931000000              MOV ECX,0x31
00e60413  4889c7                  MOV RDI,RAX
00e60416  4889de                  MOV RSI,RBX
00e60419  31c0                    XOR EAX,EAX
00e6041b  488d1dd8852c00          LEA RBX,[0x11289fa]
00e60422  e859905fff              CALL 0x00459480
00e60427  4889c1                  MOV RCX,RAX
00e6042a  4889df                  MOV RDI,RBX
00e6042d  b890010000              MOV EAX,0x190
00e60432  bbe9030000              MOV EBX,0x3e9
00e60437  4881c4a0100000          ADD RSP,0x10a0
00e6043e  5d                      POP RBP
00e6043f  90                      NOP
00e60440  c3                      RET
00e60441  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60449  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e60451  e8caa3ebff              CALL 0x00d1a820
00e60456  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e6045e  6690                    NOP
00e60460  4839c8                  CMP RAX,RCX
00e60463  0f8eb0000000            JLE 0x00e60519
00e60469  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60471  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e60479  e8e2b4ebff              CALL 0x00d1b960
00e6047e  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e60486  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e6048e  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60496  e885a3ebff              CALL 0x00d1a820
00e6049b  440f11bc2410040000      MOVUPS xmmword ptr [RSP + 0x410],XMM15
00e604a4  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00e604ad  488d0d0ca00d00          LEA RCX,[0xf3a4c0]
00e604b4  48898c2410040000        MOV qword ptr [RSP + 0x410],RCX
00e604bc  488d158d15c900          LEA RDX,[0x1af1a50]
00e604c3  4889942418040000        MOV qword ptr [RSP + 0x418],RDX
00e604cb  e8d0f75aff              CALL 0x0040fca0
00e604d0  488d0d69a10d00          LEA RCX,[0xf3a640]
00e604d7  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e604df  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00e604e7  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e604ec  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e604f5  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e604fd  31db                    XOR EBX,EBX
00e604ff  31ff                    XOR EDI,EDI
00e60501  488db42410040000        LEA RSI,[RSP + 0x410]
00e60509  41b802000000            MOV R8D,0x2
00e6050f  4d89c1                  MOV R9,R8
00e60512  31c9                    XOR ECX,ECX
00e60514  e8a753c7ff              CALL 0x00ad58c0
00e60519  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e60521  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e60529  4801f2                  ADD RDX,RSI
00e6052c  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e60534  4839d0                  CMP RAX,RDX
00e60537  7c10                    JL 0x00e60549
00e60539  0f1f8000000000          NOP dword ptr [RAX]
00e60540  4885f6                  TEST RSI,RSI
00e60543  0f8fa6000000            JG 0x00e605ef
00e60549  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e60551  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e60556  7d04                    JGE 0x00e6055c
00e60558  31c9                    XOR ECX,ECX
00e6055a  eb2e                    JMP 0x00e6058a
00e6055c  488b02                  MOV RAX,qword ptr [RDX]
00e6055f  488d1da01f2900          LEA RBX,[0x10f2506]
00e60566  b906000000              MOV ECX,0x6
00e6056b  e810725aff              CALL 0x00407780
00e60570  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e60578  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e60580  89c1                    MOV ECX,EAX
00e60582  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e6058a  84c9                    TEST CL,CL
00e6058c  7525                    JNZ 0x00e605b3
00e6058e  488b02                  MOV RAX,qword ptr [RDX]
00e60591  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e60595  488d0d701f2900          LEA RCX,[0x10f250c]
00e6059c  bf06000000              MOV EDI,0x6
00e605a1  e85a4c6bff              CALL 0x00515200
00e605a6  4885c0                  TEST RAX,RAX
00e605a9  7c44                    JL 0x00e605ef
00e605ab  488b8424e0020000        MOV RAX,qword ptr [RSP + 0x2e0]
00e605b3  bb0a000000              MOV EBX,0xa
00e605b8  e8a3cb62ff              CALL 0x0048d160
00e605bd  b956000000              MOV ECX,0x56
00e605c2  4889c7                  MOV RDI,RAX
00e605c5  4889de                  MOV RSI,RBX
00e605c8  31c0                    XOR EAX,EAX
00e605ca  488d1dad772d00          LEA RBX,[0x1137d7e]
00e605d1  e8aa8e5fff              CALL 0x00459480
00e605d6  4889c1                  MOV RCX,RAX
00e605d9  4889df                  MOV RDI,RBX
00e605dc  b890010000              MOV EAX,0x190
00e605e1  bbe9030000              MOV EBX,0x3e9
00e605e6  4881c4a0100000          ADD RSP,0x10a0
00e605ed  5d                      POP RBP
00e605ee  c3                      RET
00e605ef  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e605f7  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e605ff  90                      NOP
00e60600  e81ba2ebff              CALL 0x00d1a820
00e60605  488b8c2408030000        MOV RCX,qword ptr [RSP + 0x308]
00e6060d  488d1401                LEA RDX,[RCX + RAX*0x1]
00e60611  488bb424e0020000        MOV RSI,qword ptr [RSP + 0x2e0]
00e60619  0f1f8000000000          NOP dword ptr [RAX]
00e60620  4839d6                  CMP RSI,RDX
00e60623  0f8db0000000            JGE 0x00e606d9
00e60629  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60631  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e60639  e822b3ebff              CALL 0x00d1b960
00e6063e  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e60646  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e6064e  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60656  e8c5a1ebff              CALL 0x00d1a820
00e6065b  440f11bc24f0030000      MOVUPS xmmword ptr [RSP + 0x3f0],XMM15
00e60664  440f11bc2400040000      MOVUPS xmmword ptr [RSP + 0x400],XMM15
00e6066d  488d0d4c9e0d00          LEA RCX,[0xf3a4c0]
00e60674  48898c24f0030000        MOV qword ptr [RSP + 0x3f0],RCX
00e6067c  488d0dcd13c900          LEA RCX,[0x1af1a50]
00e60683  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00e6068b  e810f65aff              CALL 0x0040fca0
00e60690  488d0da99f0d00          LEA RCX,[0xf3a640]
00e60697  48898c2400040000        MOV qword ptr [RSP + 0x400],RCX
00e6069f  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00e606a7  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e606ac  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e606b5  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00e606bd  31db                    XOR EBX,EBX
00e606bf  31ff                    XOR EDI,EDI
00e606c1  488db424f0030000        LEA RSI,[RSP + 0x3f0]
00e606c9  41b802000000            MOV R8D,0x2
00e606cf  4d89c1                  MOV R9,R8
00e606d2  31c9                    XOR ECX,ECX
00e606d4  e8e751c7ff              CALL 0x00ad58c0
00e606d9  440f11bc2430040000      MOVUPS xmmword ptr [RSP + 0x430],XMM15
00e606e2  440f11bc2440040000      MOVUPS xmmword ptr [RSP + 0x440],XMM15
00e606eb  440f11bc2450040000      MOVUPS xmmword ptr [RSP + 0x450],XMM15
00e606f4  488d05a5bd1200          LEA RAX,[0xf8c4a0]
00e606fb  bb09000000              MOV EBX,0x9
00e60700  488d8c2430040000        LEA RCX,[RSP + 0x430]
00e60708  e853275bff              CALL 0x00412e60
00e6070d  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00e60715  4889c3                  MOV RBX,RAX
00e60718  488d0d59752900          LEA RCX,[0x10f7c78]
00e6071f  bf0a000000              MOV EDI,0xa
00e60724  488d0575bd1200          LEA RAX,[0xf8c4a0]
00e6072b  e830775bff              CALL 0x00417e60
00e60730  c60001                  MOV byte ptr [RAX],0x1
00e60733  488d0566bd1200          LEA RAX,[0xf8c4a0]
00e6073a  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e60742  488d0d39752900          LEA RCX,[0x10f7c82]
00e60749  bf0a000000              MOV EDI,0xa
00e6074e  e80d775bff              CALL 0x00417e60
00e60753  c60001                  MOV byte ptr [RAX],0x1
00e60756  488d0543bd1200          LEA RAX,[0xf8c4a0]
00e6075d  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e60765  488d0d20752900          LEA RCX,[0x10f7c8c]
00e6076c  bf0a000000              MOV EDI,0xa
00e60771  e8ea765bff              CALL 0x00417e60
00e60776  c60001                  MOV byte ptr [RAX],0x1
00e60779  488d0520bd1200          LEA RAX,[0xf8c4a0]
00e60780  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e60788  488d0d07752900          LEA RCX,[0x10f7c96]
00e6078f  bf0a000000              MOV EDI,0xa
00e60794  e8c7765bff              CALL 0x00417e60
00e60799  c60001                  MOV byte ptr [RAX],0x1
00e6079c  488d05fdbc1200          LEA RAX,[0xf8c4a0]
00e607a3  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e607ab  488d0dee742900          LEA RCX,[0x10f7ca0]
00e607b2  bf0a000000              MOV EDI,0xa
00e607b7  e8a4765bff              CALL 0x00417e60
00e607bc  c60001                  MOV byte ptr [RAX],0x1
00e607bf  488d05dabc1200          LEA RAX,[0xf8c4a0]
00e607c6  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e607ce  488d0dd5742900          LEA RCX,[0x10f7caa]
00e607d5  bf0a000000              MOV EDI,0xa
00e607da  e881765bff              CALL 0x00417e60
00e607df  c60001                  MOV byte ptr [RAX],0x1
00e607e2  488d05b7bc1200          LEA RAX,[0xf8c4a0]
00e607e9  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e607f1  488d0dbc742900          LEA RCX,[0x10f7cb4]
00e607f8  bf0a000000              MOV EDI,0xa
00e607fd  0f1f00                  NOP dword ptr [RAX]
00e60800  e85b765bff              CALL 0x00417e60
00e60805  c60001                  MOV byte ptr [RAX],0x1
00e60808  488d0591bc1200          LEA RAX,[0xf8c4a0]
00e6080f  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e60817  488d0da0742900          LEA RCX,[0x10f7cbe]
00e6081e  bf0a000000              MOV EDI,0xa
00e60823  e838765bff              CALL 0x00417e60
00e60828  c60001                  MOV byte ptr [RAX],0x1
00e6082b  488d056ebc1200          LEA RAX,[0xf8c4a0]
00e60832  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e6083a  488d0d87742900          LEA RCX,[0x10f7cc8]
00e60841  bf0a000000              MOV EDI,0xa
00e60846  e815765bff              CALL 0x00417e60
00e6084b  c60001                  MOV byte ptr [RAX],0x1
00e6084e  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e60856  488b92e0000000          MOV RDX,qword ptr [RDX + 0xe0]
00e6085d  0f1f00                  NOP dword ptr [RAX]
00e60860  4885d2                  TEST RDX,RDX
00e60863  7458                    JZ 0x00e608bd
00e60865  488b0a                  MOV RCX,qword ptr [RDX]
00e60868  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e6086c  488d052dbc1200          LEA RAX,[0xf8c4a0]
00e60873  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00e6087b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e60880  e8fb715bff              CALL 0x00417a80
00e60885  84db                    TEST BL,BL
00e60887  7434                    JZ 0x00e608bd
00e60889  488b9424b8100000        MOV RDX,qword ptr [RSP + 0x10b8]
00e60891  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e60898  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e608a0  488d1d2b742900          LEA RBX,[0x10f7cd2]
00e608a7  b90a000000              MOV ECX,0xa
00e608ac  488d3d4d9c0d00          LEA RDI,[0xf3a500]
00e608b3  488d350e223b01          LEA RSI,[0x2212ac8]
00e608ba  41ffd0                  CALL R8
00e608bd  488b842408030000        MOV RAX,qword ptr [RSP + 0x308]
00e608c5  e8d6f35aff              CALL 0x0040fca0
00e608ca  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e608d2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e608d9  488d1d67012a00          LEA RBX,[0x1100a47]
00e608e0  488d3d599d0d00          LEA RDI,[0xf3a640]
00e608e7  4889c6                  MOV RSI,RAX
00e608ea  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e608f2  b912000000              MOV ECX,0x12
00e608f7  ffd2                    CALL RDX
00e608f9  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00e60901  e89af35aff              CALL 0x0040fca0
00e60906  488b8c24b8100000        MOV RCX,qword ptr [RSP + 0x10b8]
00e6090e  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e60915  488d1d0c162a00          LEA RBX,[0x1101f28]
00e6091c  488d3d1d9d0d00          LEA RDI,[0xf3a640]
00e60923  4889c6                  MOV RSI,RAX
00e60926  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e6092e  b913000000              MOV ECX,0x13
00e60933  ffd2                    CALL RDX
00e60935  488d05a4502600          LEA RAX,[0x10c59e0]
00e6093c  488d9c24f0090000        LEA RBX,[RSP + 0x9f0]
00e60944  e877f15aff              CALL 0x0040fac0
00e60949  4889c3                  MOV RBX,RAX
00e6094c  488d058d502600          LEA RAX,[0x10c59e0]
00e60953  e808136cff              CALL 0x00521c60
00e60958  48899c2410030000        MOV qword ptr [RSP + 0x310],RBX
00e60960  48898c2418030000        MOV qword ptr [RSP + 0x318],RCX
00e60968  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00e60970  488b9424b8100000        MOV RDX,qword ptr [RSP + 0x10b8]
00e60978  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e6097f  488b8424c0100000        MOV RAX,qword ptr [RSP + 0x10c0]
00e60987  ffd2                    CALL RDX
00e60989  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00e60991  488d05489e1a00          LEA RAX,[0x100a7e0]
00e60998  e8e3195bff              CALL 0x00412380
00e6099d  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e609a5  48894808                MOV qword ptr [RAX + 0x8],RCX
00e609a9  488b8c2418030000        MOV RCX,qword ptr [RSP + 0x318]
00e609b1  48894810                MOV qword ptr [RAX + 0x10],RCX
00e609b5  833d248c430100          CMP dword ptr [0x022995e0],0x0
00e609bc  750a                    JNZ 0x00e609c8
00e609be  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e609c6  eb10                    JMP 0x00e609d8
00e609c8  e8d33261ff              CALL 0x00473ca0
00e609cd  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e609d5  498913                  MOV qword ptr [R11],RDX
00e609d8  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e609e0  488910                  MOV qword ptr [RAX],RDX
00e609e3  488d1db660c900          LEA RBX,[0x1af6aa0]
00e609ea  4889c1                  MOV RCX,RAX
00e609ed  488d05ac551400          LEA RAX,[0xfa5fa0]
00e609f4  e887f55aff              CALL 0x0040ff80
00e609f9  4885c0                  TEST RAX,RAX
00e609fc  743c                    JZ 0x00e60a3a
00e609fe  488d0d9b60c900          LEA RCX,[0x1af6aa0]
00e60a05  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e60a0d  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e60a15  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00e60a1d  488d05bc941a00          LEA RAX,[0x1009ee0]
00e60a24  488d9c24e0030000        LEA RBX,[RSP + 0x3e0]
00e60a2c  e88ff05aff              CALL 0x0040fac0
00e60a31  488d0d60a9c900          LEA RCX,[0x1afb398]
00e60a38  eb3a                    JMP 0x00e60a74
00e60a3a  488d0d5f60c900          LEA RCX,[0x1af6aa0]
00e60a41  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e60a49  488b8c2438030000        MOV RCX,qword ptr [RSP + 0x338]
00e60a51  48898c24d8030000        MOV qword ptr [RSP + 0x3d8],RCX
00e60a59  488d0520c01900          LEA RAX,[0xffca80]
00e60a60  488d9c24d0030000        LEA RBX,[RSP + 0x3d0]
00e60a68  e853f05aff              CALL 0x0040fac0
00e60a6d  488d0d4ca9c900          LEA RCX,[0x1afb3c0]
00e60a74  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00e60a7c  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e60a80  833d598b430100          CMP dword ptr [0x022995e0],0x0
00e60a87  7410                    JZ 0x00e60a99
00e60a89  e8323261ff              CALL 0x00473cc0
00e60a8e  498903                  MOV qword ptr [R11],RAX
00e60a91  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e60a95  49897308                MOV qword ptr [R11 + 0x8],RSI
00e60a99  48894248                MOV qword ptr [RDX + 0x48],RAX
00e60a9d  b8c8000000              MOV EAX,0xc8
00e60aa2  31db                    XOR EBX,EBX
00e60aa4  31c9                    XOR ECX,ECX
00e60aa6  4889df                  MOV RDI,RBX
00e60aa9  4881c4a0100000          ADD RSP,0x10a0
00e60ab0  5d                      POP RBP
00e60ab1  c3                      RET
00e60ab2  4c89842400030000        MOV qword ptr [RSP + 0x300],R8
00e60aba  488b1dd7184001          MOV RBX,qword ptr [0x02262398]
00e60ac1  488d05f8e71200          LEA RAX,[0xf8f2c0]
00e60ac8  4c89c1                  MOV RCX,R8
00e60acb  e8705a5bff              CALL 0x00416540
00e60ad0  488b08                  MOV RCX,qword ptr [RAX]
00e60ad3  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e60ad7  b8f4010000              MOV EAX,0x1f4
00e60adc  488b9c2400030000        MOV RBX,qword ptr [RSP + 0x300]
00e60ae4  4881c4a0100000          ADD RSP,0x10a0
00e60aeb  5d                      POP RBP
00e60aec  c3                      RET
00e60aed  488d052cb80e00          LEA RAX,[0xf4c320]
00e60af4  e887185bff              CALL 0x00412380
00e60af9  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00e60b01  488d0db8990d00          LEA RCX,[0xf3a4c0]
00e60b08  488908                  MOV qword ptr [RAX],RCX
00e60b0b  488d151e0fc900          LEA RDX,[0x1af1a30]
00e60b12  48895008                MOV qword ptr [RAX + 0x8],RDX
00e60b16  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00e60b1e  488b1a                  MOV RBX,qword ptr [RDX]
00e60b21  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e60b25  4889d8                  MOV RAX,RBX
00e60b28  4889d3                  MOV RBX,RDX
00e60b2b  e8f0f15aff              CALL 0x0040fd20
00e60b30  488d0d89990d00          LEA RCX,[0xf3a4c0]
00e60b37  488b942490030000        MOV RDX,qword ptr [RSP + 0x390]
00e60b3f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e60b43  833d968a430100          CMP dword ptr [0x022995e0],0x0
00e60b4a  7410                    JZ 0x00e60b5c
00e60b4c  e86f3161ff              CALL 0x00473cc0
00e60b51  498903                  MOV qword ptr [R11],RAX
00e60b54  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e60b58  4d894308                MOV qword ptr [R11 + 0x8],R8
00e60b5c  48894218                MOV qword ptr [RDX + 0x18],RAX
00e60b60  488b8424b8100000        MOV RAX,qword ptr [RSP + 0x10b8]
00e60b68  488b9c24c0100000        MOV RBX,qword ptr [RSP + 0x10c0]
00e60b70  4889d1                  MOV RCX,RDX
00e60b73  bf02000000              MOV EDI,0x2
00e60b78  4889fe                  MOV RSI,RDI
00e60b7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e60b80  e81bb3ebff              CALL 0x00d1bea0
00e60b85  b890010000              MOV EAX,0x190
00e60b8a  bbe9030000              MOV EBX,0x3e9
00e60b8f  488d0d2f2e2b00          LEA RCX,[0x11139c5]
00e60b96  bf20000000              MOV EDI,0x20
00e60b9b  4881c4a0100000          ADD RSP,0x10a0
00e60ba2  5d                      POP RBP
00e60ba3  c3                      RET
00e60ba4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e60ba9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e60bae  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e60bb3  e8281261ff              CALL 0x00471de0
00e60bb8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e60bbd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e60bc2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e60bc7  e934eaffff              JMP 0x00e5f600
