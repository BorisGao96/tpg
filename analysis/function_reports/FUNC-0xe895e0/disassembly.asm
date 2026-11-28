// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessPrompt.func1
// function_id: FUNC-0xe895e0
// entry: 0xe895e0  body_end(excl): 0xe8997e
// instructions: 166

00e895e0  4c8d642480              LEA R12,[RSP + -0x80]
00e895e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e895e9  0f8672030000            JBE 0x00e89961
00e895ef  55                      PUSH RBP
00e895f0  4889e5                  MOV RBP,RSP
00e895f3  4881ecf8000000          SUB RSP,0xf8
00e895fa  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e89602  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e8960a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e8960e  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e89616  e8e5ec64ff              CALL 0x004d8300
00e8961b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e89623  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e89628  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e89630  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e89638  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e89640  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e89648  e833030000              CALL 0x00e89980
00e8964d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e89652  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e89657  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e8965c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e89664  e897ec64ff              CALL 0x004d8300
00e89669  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e8966e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e89676  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00e8967e  6690                    NOP
00e89680  e8bbe564ff              CALL 0x004d7c40
00e89685  4889c1                  MOV RCX,RAX
00e89688  48c1f83f                SAR RAX,0x3f
00e8968c  4889c2                  MOV RDX,RAX
00e8968f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e89699  4889d3                  MOV RBX,RDX
00e8969c  48f7e9                  IMUL RCX
00e8969f  48c1fa12                SAR RDX,0x12
00e896a3  4829da                  SUB RDX,RBX
00e896a6  4889d0                  MOV RAX,RDX
00e896a9  e8f26558ff              CALL 0x0040fca0
00e896ae  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e896b6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e896bd  488d1d9d882700          LEA RBX,[0x1101f61]
00e896c4  488d3d35100b00          LEA RDI,[0xf3a700]
00e896cb  4889c6                  MOV RSI,RAX
00e896ce  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e896d6  b913000000              MOV ECX,0x13
00e896db  ffd2                    CALL RDX
00e896dd  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e896e2  483dc8000000            CMP RAX,0xc8
00e896e8  0f8469020000            JZ 0x00e89957
00e896ee  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e896f6  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e896fd  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e89705  ffd2                    CALL RDX
00e89707  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e8970b  4889d8                  MOV RAX,RBX
00e8970e  ffd1                    CALL RCX
00e89710  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e89718  90                      NOP
00e89719  bb0c000000              MOV EBX,0xc
00e8971e  488d0578042700          LEA RAX,[0x10f9b9d]
00e89725  e8d67b8bff              CALL 0x00741300
00e8972a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e89732  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e89737  488d05c2400c00          LEA RAX,[0xf4d800]
00e8973e  6690                    NOP
00e89740  e83b8c58ff              CALL 0x00412380
00e89745  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e8974d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e89755  488d0db28b2800          LEA RCX,[0x111230e]
00e8975c  488908                  MOV qword ptr [RAX],RCX
00e8975f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e89767  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e8976f  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e89774  488d05e5f11a00          LEA RAX,[0x1038960]
00e8977b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e89780  e8dbe658ff              CALL 0x00417e60
00e89785  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e8978d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e89795  833d44fe400100          CMP dword ptr [0x022995e0],0x0
00e8979c  750a                    JNZ 0x00e897a8
00e8979e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e897a6  eb17                    JMP 0x00e897bf
00e897a8  e813a55eff              CALL 0x00473cc0
00e897ad  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e897b5  49890b                  MOV qword ptr [R11],RCX
00e897b8  488b10                  MOV RDX,qword ptr [RAX]
00e897bb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e897bf  488908                  MOV qword ptr [RAX],RCX
00e897c2  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e897c7  bb0a000000              MOV EBX,0xa
00e897cc  e88f3960ff              CALL 0x0048d160
00e897d1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e897d9  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e897de  488b0db38b3d01          MOV RCX,qword ptr [0x02262398]
00e897e5  488d05d45a1000          LEA RAX,[0xf8f2c0]
00e897ec  4889cb                  MOV RBX,RCX
00e897ef  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e897f4  e847cd58ff              CALL 0x00416540
00e897f9  488b18                  MOV RBX,qword ptr [RAX]
00e897fc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e89800  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e89809  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e89812  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e8981a  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e89822  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e89827  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e8982f  31c0                    XOR EAX,EAX
00e89831  488d3df843c600          LEA RDI,[0x1aedc30]
00e89838  be01000000              MOV ESI,0x1
00e8983d  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e89845  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e8984a  e8d1fc5cff              CALL 0x00459520
00e8984f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e89857  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e8985f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e89867  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e8986f  e8ec20e9ff              CALL 0x00d1b960
00e89874  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8987c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e89884  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e8988c  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00e89894  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00e8989c  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e898a4  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e898a9  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e898ae  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e898b6  e8e5f9fcff              CALL 0x00e592a0
00e898bb  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e898c4  e8576458ff              CALL 0x0040fd20
00e898c9  488d0df00b0b00          LEA RCX,[0xf3a4c0]
00e898d0  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e898d8  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e898e0  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e898e5  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e898ee  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e898f6  31db                    XOR EBX,EBX
00e898f8  31c9                    XOR ECX,ECX
00e898fa  31ff                    XOR EDI,EDI
00e898fc  488db424c8000000        LEA RSI,[RSP + 0xc8]
00e89904  41b801000000            MOV R8D,0x1
00e8990a  4d89c1                  MOV R9,R8
00e8990d  e8aebfc4ff              CALL 0x00ad58c0
00e89912  488d0587dc1300          LEA RAX,[0xfc75a0]
00e89919  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e89921  e89a6158ff              CALL 0x0040fac0
00e89926  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e8992e  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e89932  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e89937  4889c7                  MOV RDI,RAX
00e8993a  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e89942  4889ca                  MOV RDX,RCX
00e89945  488d0d54dc1300          LEA RCX,[0xfc75a0]
00e8994c  ffd2                    CALL RDX
00e8994e  4881c4f8000000          ADD RSP,0xf8
00e89955  5d                      POP RBP
00e89956  c3                      RET
00e89957  4881c4f8000000          ADD RSP,0xf8
00e8995e  5d                      POP RBP
00e8995f  90                      NOP
00e89960  c3                      RET
00e89961  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e89966  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e8996b  e8d0835eff              CALL 0x00471d40
00e89970  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e89975  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8997a  e961fcffff              JMP 0x00e895e0
