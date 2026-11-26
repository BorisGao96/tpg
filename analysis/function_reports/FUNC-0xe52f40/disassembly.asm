// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForProxy.func1
// function_id: FUNC-0xe52f40
// entry: 0xe52f40  body_end(excl): 0xe53213
// instructions: 129

00e52f40  4c8d642498              LEA R12,[RSP + -0x68]
00e52f45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e52f49  0f86a7020000            JBE 0x00e531f6
00e52f4f  55                      PUSH RBP
00e52f50  4889e5                  MOV RBP,RSP
00e52f53  4881ece0000000          SUB RSP,0xe0
00e52f5a  66440fd6bc24d8000000    MOVQ qword ptr [RSP + 0xd8],XMM15
00e52f64  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e52f6c  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e52f74  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e52f79  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e52f7d  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e52f82  e8795368ff              CALL 0x004d8300
00e52f87  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e52f90  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e52f99  488d1580020000          LEA RDX,[0xe53220]
00e52fa0  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e52fa8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e52fb0  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e52fb8  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e52fc0  488d8424b8000000        LEA RAX,[RSP + 0xb8]
00e52fc8  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e52fd0  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00e52fd5  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e52fda  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e52fe2  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e52fea  e831030000              CALL 0x00e53320
00e52fef  483dc8000000            CMP RAX,0xc8
00e52ff5  0f84d2010000            JZ 0x00e531cd
00e52ffb  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e53000  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e53005  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e5300a  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e5300f  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e53017  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5301e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e53026  ffd2                    CALL RDX
00e53028  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5302c  4889d8                  MOV RAX,RBX
00e5302f  ffd1                    CALL RCX
00e53031  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e53039  90                      NOP
00e5303a  bb0c000000              MOV EBX,0xc
00e5303f  488d05576b2a00          LEA RAX,[0x10f9b9d]
00e53046  e8b5e28eff              CALL 0x00741300
00e5304b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e53053  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e53058  488d05a1a70f00          LEA RAX,[0xf4d800]
00e5305f  90                      NOP
00e53060  e81bf35bff              CALL 0x00412380
00e53065  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e5306d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e53075  488d0d92f22b00          LEA RCX,[0x111230e]
00e5307c  488908                  MOV qword ptr [RAX],RCX
00e5307f  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e53087  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e5308f  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e53094  488d05c5581e00          LEA RAX,[0x1038960]
00e5309b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e530a0  e8bb4d5cff              CALL 0x00417e60
00e530a5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e530ad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e530b5  833d2465440100          CMP dword ptr [0x022995e0],0x0
00e530bc  750a                    JNZ 0x00e530c8
00e530be  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e530c6  eb17                    JMP 0x00e530df
00e530c8  e8f30b62ff              CALL 0x00473cc0
00e530cd  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e530d5  49890b                  MOV qword ptr [R11],RCX
00e530d8  488b10                  MOV RDX,qword ptr [RAX]
00e530db  49895308                MOV qword ptr [R11 + 0x8],RDX
00e530df  488908                  MOV qword ptr [RAX],RCX
00e530e2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e530e7  bb0a000000              MOV EBX,0xa
00e530ec  e86fa063ff              CALL 0x0048d160
00e530f1  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e530f6  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e530fb  488b0d96f24001          MOV RCX,qword ptr [0x02262398]
00e53102  488d05b7c11300          LEA RAX,[0xf8f2c0]
00e53109  4889cb                  MOV RBX,RCX
00e5310c  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e53111  e82a345cff              CALL 0x00416540
00e53116  488b18                  MOV RBX,qword ptr [RAX]
00e53119  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5311d  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e53126  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e5312f  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e53134  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00e5313c  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e53141  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e53149  31c0                    XOR EAX,EAX
00e5314b  488d3ddeaac900          LEA RDI,[0x1aedc30]
00e53152  be01000000              MOV ESI,0x1
00e53157  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e5315c  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e53161  e8ba6360ff              CALL 0x00459520
00e53166  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e5316e  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e53176  488d0523441700          LEA RAX,[0xfc75a0]
00e5317d  488d9c2498000000        LEA RBX,[RSP + 0x98]
00e53185  e836c95bff              CALL 0x0040fac0
00e5318a  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e53192  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e53196  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e5319b  4889c7                  MOV RDI,RAX
00e5319e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e531a6  4889ca                  MOV RDX,RCX
00e531a9  488d0df0431700          LEA RCX,[0xfc75a0]
00e531b0  ffd2                    CALL RDX
00e531b2  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e531b7  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e531bf  488b0a                  MOV RCX,qword ptr [RDX]
00e531c2  ffd1                    CALL RCX
00e531c4  4881c4e0000000          ADD RSP,0xe0
00e531cb  5d                      POP RBP
00e531cc  c3                      RET
00e531cd  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e531d2  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e531da  488b02                  MOV RAX,qword ptr [RDX]
00e531dd  ffd0                    CALL RAX
00e531df  4881c4e0000000          ADD RSP,0xe0
00e531e6  5d                      POP RBP
00e531e7  c3                      RET
00e531f6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e531fb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e53200  e83beb61ff              CALL 0x00471d40
00e53205  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5320a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5320f  e92cfdffff              JMP 0x00e52f40
