// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEval.func1
// function_id: FUNC-0xdfee60
// entry: 0xdfee60  body_end(excl): 0xdff2d7
// instructions: 215

00dfee60  4c8d6424a8              LEA R12,[RSP + -0x58]
00dfee65  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00dfee69  0f865f040000            JBE 0x00dff2ce
00dfee6f  55                      PUSH RBP
00dfee70  4889e5                  MOV RBP,RSP
00dfee73  4881ecd0000000          SUB RSP,0xd0
00dfee7a  66440fd6bc24c8000000    MOVQ qword ptr [RSP + 0xc8],XMM15
00dfee84  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00dfee8c  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00dfee91  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00dfee95  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00dfee9d  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00dfeea1  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00dfeea6  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00dfeeaa  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00dfeeb2  488b7268                MOV RSI,qword ptr [RDX + 0x68]
00dfeeb6  4889b42490000000        MOV qword ptr [RSP + 0x90],RSI
00dfeebe  488b7a60                MOV RDI,qword ptr [RDX + 0x60]
00dfeec2  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00dfeeca  4c8d05ef1abc00          LEA R8,[0x19c09c0]
00dfeed1  4c898424c8000000        MOV qword ptr [RSP + 0xc8],R8
00dfeed9  c644245f01              MOV byte ptr [RSP + 0x5f],0x1
00dfeede  0f104220                MOVUPS XMM0,xmmword ptr [RDX + 0x20]
00dfeee2  0f110424                MOVUPS xmmword ptr [RSP],XMM0
00dfeee6  0f104230                MOVUPS XMM0,xmmword ptr [RDX + 0x30]
00dfeeea  0f11442410              MOVUPS xmmword ptr [RSP + 0x10],XMM0
00dfeeef  0f104240                MOVUPS XMM0,xmmword ptr [RDX + 0x40]
00dfeef3  0f11442420              MOVUPS xmmword ptr [RSP + 0x20],XMM0
00dfeef8  0f104250                MOVUPS XMM0,xmmword ptr [RDX + 0x50]
00dfeefc  0f11442430              MOVUPS xmmword ptr [RSP + 0x30],XMM0
00dfef01  e8ba670100              CALL 0x00e156c0
00dfef06  4885ff                  TEST RDI,RDI
00dfef09  0f8549020000            JNZ 0x00dff158
00dfef0f  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00dfef17  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00dfef1c  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00dfef21  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00dfef29  48837a2806              CMP qword ptr [RDX + 0x28],0x6
00dfef2e  7c28                    JL 0x00dfef58
00dfef30  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00dfef34  488d1dcb352f00          LEA RBX,[0x10f2506]
00dfef3b  b906000000              MOV ECX,0x6
00dfef40  e83b8860ff              CALL 0x00407780
00dfef45  84c0                    TEST AL,AL
00dfef47  7407                    JZ 0x00dfef50
00dfef49  ba01000000              MOV EDX,0x1
00dfef4e  eb27                    JMP 0x00dfef77
00dfef50  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00dfef58  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00dfef5c  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00dfef60  488d0da5352f00          LEA RCX,[0x10f250c]
00dfef67  bf06000000              MOV EDI,0x6
00dfef6c  e88f6271ff              CALL 0x00515200
00dfef71  4885c0                  TEST RAX,RAX
00dfef74  0f9dc2                  SETGE DL
00dfef77  84d2                    TEST DL,DL
00dfef79  7460                    JZ 0x00dfefdb
00dfef7b  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00dfef83  4c8b6218                MOV R12,qword ptr [RDX + 0x18]
00dfef87  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00dfef8b  4d8b642420              MOV R12,qword ptr [R12 + 0x20]
00dfef90  4c8bac24b0000000        MOV R13,qword ptr [RSP + 0xb0]
00dfef98  498b7d20                MOV RDI,qword ptr [R13 + 0x20]
00dfef9c  498b7528                MOV RSI,qword ptr [R13 + 0x28]
00dfefa0  4c8bac2490000000        MOV R13,qword ptr [RSP + 0x90]
00dfefa8  4c892c24                MOV qword ptr [RSP],R13
00dfefac  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dfefb1  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00dfefb9  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00dfefc1  4c8b4c2460              MOV R9,qword ptr [RSP + 0x60]
00dfefc6  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00dfefcb  4c8b9c2488000000        MOV R11,qword ptr [RSP + 0x88]
00dfefd3  41ffd4                  CALL R12
00dfefd6  4885c0                  TEST RAX,RAX
00dfefd9  7513                    JNZ 0x00dfefee
00dfefdb  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00dfefe0  e8fbb60200              CALL 0x00e2a6e0
00dfefe5  4881c4d0000000          ADD RSP,0xd0
00dfefec  5d                      POP RBP
00dfefed  c3                      RET
00dfefee  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00dfeff3  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dfeff8  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00dff000  e8bb84f1ff              CALL 0x00d174c0
00dff005  84c0                    TEST AL,AL
00dff007  0f8538010000            JNZ 0x00dff145
00dff00d  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00dff012  bb0a000000              MOV EBX,0xa
00dff017  e844e168ff              CALL 0x0048d160
00dff01c  0f1f4000                NOP dword ptr [RAX]
00dff020  e8fb0c61ff              CALL 0x0040fd20
00dff025  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff02a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff031  488d1dc00f2f00          LEA RBX,[0x10efff8]
00dff038  488d3d81b41300          LEA RDI,[0xf3a4c0]
00dff03f  4889c6                  MOV RSI,RAX
00dff042  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff04a  b906000000              MOV ECX,0x6
00dff04f  ffd2                    CALL RDX
00dff051  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff056  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff05d  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff065  488d1d7d792f00          LEA RBX,[0x10f69e9]
00dff06c  488d3dcdb51300          LEA RDI,[0xf3a640]
00dff073  488d35ce20cf00          LEA RSI,[0x1af1148]
00dff07a  b909000000              MOV ECX,0x9
00dff07f  90                      NOP
00dff080  ffd2                    CALL RDX
00dff082  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00dff087  e8549f0100              CALL 0x00e18fe0
00dff08c  4889d9                  MOV RCX,RBX
00dff08f  4889c3                  MOV RBX,RAX
00dff092  31c0                    XOR EAX,EAX
00dff094  e867a765ff              CALL 0x00459800
00dff099  e8820c61ff              CALL 0x0040fd20
00dff09e  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff0a3  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff0aa  488d1d96782f00          LEA RBX,[0x10f6947]
00dff0b1  488d3d08b41300          LEA RDI,[0xf3a4c0]
00dff0b8  4889c6                  MOV RSI,RAX
00dff0bb  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff0c3  b909000000              MOV ECX,0x9
00dff0c8  ffd2                    CALL RDX
00dff0ca  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dff0cf  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00dff0d7  e884c8f1ff              CALL 0x00d1b960
00dff0dc  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00dff0e4  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dff0e9  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00dff0f1  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00dff0f9  e882a20100              CALL 0x00e19380
00dff0fe  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00dff107  e8140c61ff              CALL 0x0040fd20
00dff10c  488d0dadb31300          LEA RCX,[0xf3a4c0]
00dff113  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00dff11b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00dff123  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00dff12b  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00dff133  b901000000              MOV ECX,0x1
00dff138  4889cf                  MOV RDI,RCX
00dff13b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dff140  e8fb57cdff              CALL 0x00ad4940
00dff145  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00dff14a  e891b50200              CALL 0x00e2a6e0
00dff14f  4881c4d0000000          ADD RSP,0xd0
00dff156  5d                      POP RBP
00dff157  c3                      RET
00dff158  4c89442470              MOV qword ptr [RSP + 0x70],R8
00dff15d  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dff162  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00dff16a  e85183f1ff              CALL 0x00d174c0
00dff16f  84c0                    TEST AL,AL
00dff171  0f8532010000            JNZ 0x00dff2a9
00dff177  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00dff17c  bb0a000000              MOV EBX,0xa
00dff181  e8dadf68ff              CALL 0x0048d160
00dff186  e8950b61ff              CALL 0x0040fd20
00dff18b  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff190  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff197  488d1d5a0e2f00          LEA RBX,[0x10efff8]
00dff19e  488d3d1bb31300          LEA RDI,[0xf3a4c0]
00dff1a5  4889c6                  MOV RSI,RAX
00dff1a8  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff1b0  b906000000              MOV ECX,0x6
00dff1b5  ffd2                    CALL RDX
00dff1b7  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff1bc  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff1c3  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff1cb  488d1d17782f00          LEA RBX,[0x10f69e9]
00dff1d2  488d3d67b41300          LEA RDI,[0xf3a640]
00dff1d9  488d35681fcf00          LEA RSI,[0x1af1148]
00dff1e0  b909000000              MOV ECX,0x9
00dff1e5  ffd2                    CALL RDX
00dff1e7  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00dff1ec  e8ef9d0100              CALL 0x00e18fe0
00dff1f1  4889d9                  MOV RCX,RBX
00dff1f4  4889c3                  MOV RBX,RAX
00dff1f7  31c0                    XOR EAX,EAX
00dff1f9  e802a665ff              CALL 0x00459800
00dff1fe  6690                    NOP
00dff200  e81b0b61ff              CALL 0x0040fd20
00dff205  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00dff20a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00dff211  488d1d2f772f00          LEA RBX,[0x10f6947]
00dff218  488d3da1b21300          LEA RDI,[0xf3a4c0]
00dff21f  4889c6                  MOV RSI,RAX
00dff222  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00dff22a  b909000000              MOV ECX,0x9
00dff22f  ffd2                    CALL RDX
00dff231  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00dff236  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00dff23e  6690                    NOP
00dff240  e81bc7f1ff              CALL 0x00d1b960
00dff245  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00dff24d  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00dff252  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00dff25a  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00dff262  e819a10100              CALL 0x00e19380
00dff267  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00dff270  e8ab0a61ff              CALL 0x0040fd20
00dff275  488d0d44b21300          LEA RCX,[0xf3a4c0]
00dff27c  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00dff284  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00dff28c  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00dff294  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00dff29c  b901000000              MOV ECX,0x1
00dff2a1  4889cf                  MOV RDI,RCX
00dff2a4  e89756cdff              CALL 0x00ad4940
00dff2a9  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00dff2ae  e82db40200              CALL 0x00e2a6e0
00dff2b3  4881c4d0000000          ADD RSP,0xd0
00dff2ba  5d                      POP RBP
00dff2bb  c3                      RET
00dff2ce  e86d2a67ff              CALL 0x00471d40
00dff2d3  e988fbffff              JMP 0x00dfee60
