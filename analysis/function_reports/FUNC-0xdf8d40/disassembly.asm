// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).setStreamParams
// function_id: FUNC-0xdf8d40
// entry: 0xdf8d40  body_end(excl): 0xdf9024
// instructions: 157

00df8d40  4c8da42488feffff        LEA R12,[RSP + -0x178]
00df8d48  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df8d4c  0f8697020000            JBE 0x00df8fe9
00df8d52  55                      PUSH RBP
00df8d53  4889e5                  MOV RBP,RSP
00df8d56  4881ecf0010000          SUB RSP,0x1f0
00df8d5d  48899c2408020000        MOV qword ptr [RSP + 0x208],RBX
00df8d65  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00df8d6d  4889bc2418020000        MOV qword ptr [RSP + 0x218],RDI
00df8d75  4889b42420020000        MOV qword ptr [RSP + 0x220],RSI
00df8d7d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00df8d84  4889c8                  MOV RAX,RCX
00df8d87  ffd2                    CALL RDX
00df8d89  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00df8d8d  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00df8d91  4889542440              MOV qword ptr [RSP + 0x40],RDX
00df8d96  488b4968                MOV RCX,qword ptr [RCX + 0x68]
00df8d9a  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00df8d9f  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00df8da5  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00df8dae  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00df8db7  488dbc24a0000000        LEA RDI,[RSP + 0xa0]
00df8dbf  488d7fd0                LEA RDI,[RDI + -0x30]
00df8dc3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df8dc8  488d6c24f0              LEA RBP,[RSP + -0x10]
00df8dcd  e862b567ff              CALL 0x00474334
00df8dd2  488b6d00                MOV RBP,qword ptr [RBP]
00df8dd6  488d9c24a0000000        LEA RBX,[RSP + 0xa0]
00df8dde  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00df8de6  e8151866ff              CALL 0x0045a600
00df8deb  8944247c                MOV dword ptr [RSP + 0x7c],EAX
00df8def  488d442470              LEA RAX,[RSP + 0x70]
00df8df4  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00df8df9  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df8dfe  6690                    NOP
00df8e00  e87b5179ff              CALL 0x0058df80
00df8e05  4885c0                  TEST RAX,RAX
00df8e08  0f84d9000000            JZ 0x00df8ee7
00df8e0e  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00df8e13  4889442430              MOV qword ptr [RSP + 0x30],RAX
00df8e18  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00df8e1c  4889d8                  MOV RAX,RBX
00df8e1f  90                      NOP
00df8e20  ffd1                    CALL RCX
00df8e22  4889442468              MOV qword ptr [RSP + 0x68],RAX
00df8e27  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00df8e2c  488d05ed341500          LEA RAX,[0xf4c320]
00df8e33  e8489561ff              CALL 0x00412380
00df8e38  4889442460              MOV qword ptr [RSP + 0x60],RAX
00df8e3d  488d0d7c161400          LEA RCX,[0xf3a4c0]
00df8e44  488908                  MOV qword ptr [RAX],RCX
00df8e47  488d15e2afcf00          LEA RDX,[0x1af3e30]
00df8e4e  48895008                MOV qword ptr [RAX + 0x8],RDX
00df8e52  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00df8e57  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00df8e5c  0f1f4000                NOP dword ptr [RAX]
00df8e60  e8bb6e61ff              CALL 0x0040fd20
00df8e65  488d0d54161400          LEA RCX,[0xf3a4c0]
00df8e6c  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00df8e71  48894a10                MOV qword ptr [RDX + 0x10],RCX
00df8e75  833d64074a0100          CMP dword ptr [0x022995e0],0x0
00df8e7c  7412                    JZ 0x00df8e90
00df8e7e  6690                    NOP
00df8e80  e83bae67ff              CALL 0x00473cc0
00df8e85  498903                  MOV qword ptr [R11],RAX
00df8e88  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00df8e8c  4d894308                MOV qword ptr [R11 + 0x8],R8
00df8e90  48894218                MOV qword ptr [RDX + 0x18],RAX
00df8e94  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00df8e9c  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00df8ea4  4889d1                  MOV RCX,RDX
00df8ea7  bf02000000              MOV EDI,0x2
00df8eac  4889fe                  MOV RSI,RDI
00df8eaf  e8ec2ff2ff              CALL 0x00d1bea0
00df8eb4  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00df8eb9  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00df8ebe  488d0dce583100          LEA RCX,[0x110e793]
00df8ec5  bf1c000000              MOV EDI,0x1c
00df8eca  e871e3c5ff              CALL 0x00a57240
00df8ecf  4889c1                  MOV RCX,RAX
00df8ed2  4889df                  MOV RDI,RBX
00df8ed5  be7f270000              MOV ESI,0x277f
00df8eda  31c0                    XOR EAX,EAX
00df8edc  31db                    XOR EBX,EBX
00df8ede  4881c4f0010000          ADD RSP,0x1f0
00df8ee5  5d                      POP RBP
00df8ee6  c3                      RET
00df8ee7  90                      NOP
00df8ee8  488d0511491500          LEA RAX,[0xf4d800]
00df8eef  e88c9461ff              CALL 0x00412380
00df8ef4  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00df8efc  48894808                MOV qword ptr [RAX + 0x8],RCX
00df8f00  833dd9064a0100          CMP dword ptr [0x022995e0],0x0
00df8f07  750a                    JNZ 0x00df8f13
00df8f09  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00df8f11  eb10                    JMP 0x00df8f23
00df8f13  e888ad67ff              CALL 0x00473ca0
00df8f18  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00df8f20  498913                  MOV qword ptr [R11],RDX
00df8f23  4889442458              MOV qword ptr [RSP + 0x58],RAX
00df8f28  488910                  MOV qword ptr [RAX],RDX
00df8f2b  488d5c2470              LEA RBX,[RSP + 0x70]
00df8f30  488d0dbb702f00          LEA RCX,[0x10efff2]
00df8f37  bf06000000              MOV EDI,0x6
00df8f3c  488d057d1a2500          LEA RAX,[0x104a9c0]
00df8f43  e818ef61ff              CALL 0x00417e60
00df8f48  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00df8f50  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00df8f58  833d81064a0100          CMP dword ptr [0x022995e0],0x0
00df8f5f  90                      NOP
00df8f60  7507                    JNZ 0x00df8f69
00df8f62  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df8f67  eb14                    JMP 0x00df8f7d
00df8f69  e852ad67ff              CALL 0x00473cc0
00df8f6e  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df8f73  49890b                  MOV qword ptr [R11],RCX
00df8f76  488b10                  MOV RDX,qword ptr [RAX]
00df8f79  49895308                MOV qword ptr [R11 + 0x8],RDX
00df8f7d  488908                  MOV qword ptr [RAX],RCX
00df8f80  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00df8f88  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00df8f8f  488b842410020000        MOV RAX,qword ptr [RSP + 0x210]
00df8f97  ffd1                    CALL RCX
00df8f99  4889442450              MOV qword ptr [RSP + 0x50],RAX
00df8f9e  488d442470              LEA RAX,[RSP + 0x70]
00df8fa3  e8585279ff              CALL 0x0058e200
00df8fa8  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00df8fad  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00df8fb1  48895968                MOV qword ptr [RCX + 0x68],RBX
00df8fb5  833d24064a0100          CMP dword ptr [0x022995e0],0x0
00df8fbc  7412                    JZ 0x00df8fd0
00df8fbe  6690                    NOP
00df8fc0  e8fbac67ff              CALL 0x00473cc0
00df8fc5  498903                  MOV qword ptr [R11],RAX
00df8fc8  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00df8fcc  49895308                MOV qword ptr [R11 + 0x8],RDX
00df8fd0  48894160                MOV qword ptr [RCX + 0x60],RAX
00df8fd4  31c0                    XOR EAX,EAX
00df8fd6  31db                    XOR EBX,EBX
00df8fd8  31c9                    XOR ECX,ECX
00df8fda  4889c7                  MOV RDI,RAX
00df8fdd  4889de                  MOV RSI,RBX
00df8fe0  4881c4f0010000          ADD RSP,0x1f0
00df8fe7  5d                      POP RBP
00df8fe8  c3                      RET
00df8fe9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df8fee  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df8ff3  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00df8ff8  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00df8ffd  4889742428              MOV qword ptr [RSP + 0x28],RSI
00df9002  e8d98d67ff              CALL 0x00471de0
00df9007  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df900c  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df9011  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00df9016  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00df901b  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00df9020  e91bfdffff              JMP 0x00df8d40
