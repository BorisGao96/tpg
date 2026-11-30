// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main.func3
// function_id: FUNC-0xea9da0
// entry: 0xea9da0  body_end(excl): 0xeaa08b
// instructions: 138

00ea9da0  4c8da42428ffffff        LEA R12,[RSP + -0xd8]
00ea9da8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea9dac  0f86d0020000            JBE 0x00eaa082
00ea9db2  55                      PUSH RBP
00ea9db3  4889e5                  MOV RBP,RSP
00ea9db6  4881ec50010000          SUB RSP,0x150
00ea9dbd  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea9dc1  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00ea9dc5  4885db                  TEST RBX,RBX
00ea9dc8  0f84ab020000            JZ 0x00eaa079
00ea9dce  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00ea9dd3  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00ea9dd7  488b5b20                MOV RBX,qword ptr [RBX + 0x20]
00ea9ddb  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00ea9ddf  4889542438              MOV qword ptr [RSP + 0x38],RDX
00ea9de4  ffd3                    CALL RBX
00ea9de6  4885c0                  TEST RAX,RAX
00ea9de9  0f8426010000            JZ 0x00ea9f15
00ea9def  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00ea9df8  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00ea9e01  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00ea9e0a  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00ea9e13  488d0dbe122400          LEA RCX,[0x10eb0d8]
00ea9e1a  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00ea9e22  48c784249800000005000000  MOV qword ptr [RSP + 0x98],0x5
00ea9e2e  c68424a00000001a        MOV byte ptr [RSP + 0xa0],0x1a
00ea9e36  7404                    JZ 0x00ea9e3c
00ea9e38  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00ea9e3c  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00ea9e44  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00ea9e4c  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00ea9e54  0f11842410010000        MOVUPS xmmword ptr [RSP + 0x110],XMM0
00ea9e5c  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00ea9e64  0f11842420010000        MOVUPS xmmword ptr [RSP + 0x120],XMM0
00ea9e6c  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00ea9e74  0f11842430010000        MOVUPS xmmword ptr [RSP + 0x130],XMM0
00ea9e7c  0f108424c0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xc0]
00ea9e84  0f11842440010000        MOVUPS xmmword ptr [RSP + 0x140],XMM0
00ea9e8c  488d05cd1d0a00          LEA RAX,[0xf4bc60]
00ea9e93  e8e88456ff              CALL 0x00412380
00ea9e98  833d41f73e0100          CMP dword ptr [0x022995e0],0x0
00ea9e9f  90                      NOP
00ea9ea0  7421                    JZ 0x00ea9ec3
00ea9ea2  4889442448              MOV qword ptr [RSP + 0x48],RAX
00ea9ea7  4889c3                  MOV RBX,RAX
00ea9eaa  488d8c2410010000        LEA RCX,[RSP + 0x110]
00ea9eb2  488d0567381c00          LEA RAX,[0x106d720]
00ea9eb9  e862ec56ff              CALL 0x00418b20
00ea9ebe  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00ea9ec3  0f10842410010000        MOVUPS XMM0,xmmword ptr [RSP + 0x110]
00ea9ecb  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00ea9ece  0f10842420010000        MOVUPS XMM0,xmmword ptr [RSP + 0x120]
00ea9ed6  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00ea9eda  0f10842430010000        MOVUPS XMM0,xmmword ptr [RSP + 0x130]
00ea9ee2  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00ea9ee6  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00ea9eee  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00ea9ef2  488d1dc40c2500          LEA RBX,[0x10fabbd]
00ea9ef9  b90d000000              MOV ECX,0xd
00ea9efe  4889c7                  MOV RDI,RAX
00ea9f01  be01000000              MOV ESI,0x1
00ea9f06  4989f0                  MOV R8,RSI
00ea9f09  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00ea9f0e  e84d83c2ff              CALL 0x00ad2260
00ea9f13  eb1d                    JMP 0x00ea9f32
00ea9f15  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00ea9f1a  488d1d37532500          LEA RBX,[0x10ff258]
00ea9f21  b911000000              MOV ECX,0x11
00ea9f26  31ff                    XOR EDI,EDI
00ea9f28  31f6                    XOR ESI,ESI
00ea9f2a  4989f0                  MOV R8,RSI
00ea9f2d  e8ee81c2ff              CALL 0x00ad2120
00ea9f32  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00ea9f37  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00ea9f3b  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00ea9f3f  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00ea9f43  ffd1                    CALL RCX
00ea9f45  4885c0                  TEST RAX,RAX
00ea9f48  0f840e010000            JZ 0x00eaa05c
00ea9f4e  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00ea9f54  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00ea9f5a  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00ea9f60  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00ea9f69  488d0d68112400          LEA RCX,[0x10eb0d8]
00ea9f70  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00ea9f75  48c744245805000000      MOV qword ptr [RSP + 0x58],0x5
00ea9f7e  c64424601a              MOV byte ptr [RSP + 0x60],0x1a
00ea9f83  7404                    JZ 0x00ea9f89
00ea9f85  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00ea9f89  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00ea9f91  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00ea9f99  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00ea9f9e  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00ea9fa6  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00ea9fab  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00ea9fb3  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00ea9fb8  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00ea9fc0  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00ea9fc8  0f11842400010000        MOVUPS xmmword ptr [RSP + 0x100],XMM0
00ea9fd0  488d05891c0a00          LEA RAX,[0xf4bc60]
00ea9fd7  e8a48356ff              CALL 0x00412380
00ea9fdc  833dfdf53e0100          CMP dword ptr [0x022995e0],0x0
00ea9fe3  7425                    JZ 0x00eaa00a
00ea9fe5  4889442440              MOV qword ptr [RSP + 0x40],RAX
00ea9fea  4889c3                  MOV RBX,RAX
00ea9fed  488d8c24d0000000        LEA RCX,[RSP + 0xd0]
00ea9ff5  488d0524371c00          LEA RAX,[0x106d720]
00ea9ffc  0f1f4000                NOP dword ptr [RAX]
00eaa000  e81beb56ff              CALL 0x00418b20
00eaa005  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00eaa00a  0f108424d0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xd0]
00eaa012  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00eaa015  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00eaa01d  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00eaa021  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00eaa029  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00eaa02d  0f10842400010000        MOVUPS XMM0,xmmword ptr [RSP + 0x100]
00eaa035  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00eaa039  488d1d8a0b2500          LEA RBX,[0x10fabca]
00eaa040  b90d000000              MOV ECX,0xd
00eaa045  4889c7                  MOV RDI,RAX
00eaa048  be01000000              MOV ESI,0x1
00eaa04d  4989f0                  MOV R8,RSI
00eaa050  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00eaa055  e80682c2ff              CALL 0x00ad2260
00eaa05a  eb1d                    JMP 0x00eaa079
00eaa05c  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00eaa061  488d1d01522500          LEA RBX,[0x10ff269]
00eaa068  b911000000              MOV ECX,0x11
00eaa06d  31ff                    XOR EDI,EDI
00eaa06f  31f6                    XOR ESI,ESI
00eaa071  4989f0                  MOV R8,RSI
00eaa074  e8a780c2ff              CALL 0x00ad2120
00eaa079  4881c450010000          ADD RSP,0x150
00eaa080  5d                      POP RBP
00eaa081  c3                      RET
00eaa082  e8b97c5cff              CALL 0x00471d40
00eaa087  e914fdffff              JMP 0x00ea9da0
