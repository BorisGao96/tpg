// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForModerations.func1
// function_id: FUNC-0xe53480
// entry: 0xe53480  body_end(excl): 0xe53753
// instructions: 129

00e53480  4c8d642498              LEA R12,[RSP + -0x68]
00e53485  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e53489  0f86a7020000            JBE 0x00e53736
00e5348f  55                      PUSH RBP
00e53490  4889e5                  MOV RBP,RSP
00e53493  4881ece0000000          SUB RSP,0xe0
00e5349a  66440fd6bc24d8000000    MOVQ qword ptr [RSP + 0xd8],XMM15
00e534a4  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e534ac  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e534b4  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e534b9  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e534bd  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e534c2  e8394e68ff              CALL 0x004d8300
00e534c7  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e534d0  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e534d9  488d1580020000          LEA RDX,[0xe53760]
00e534e0  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e534e8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e534f0  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e534f8  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e53500  488d8424b8000000        LEA RAX,[RSP + 0xb8]
00e53508  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e53510  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00e53515  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e5351a  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e53522  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e5352a  e831030000              CALL 0x00e53860
00e5352f  483dc8000000            CMP RAX,0xc8
00e53535  0f84d2010000            JZ 0x00e5370d
00e5353b  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e53540  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e53545  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e5354a  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e5354f  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e53557  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5355e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e53566  ffd2                    CALL RDX
00e53568  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5356c  4889d8                  MOV RAX,RBX
00e5356f  ffd1                    CALL RCX
00e53571  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e53579  90                      NOP
00e5357a  bb0c000000              MOV EBX,0xc
00e5357f  488d0517662a00          LEA RAX,[0x10f9b9d]
00e53586  e875dd8eff              CALL 0x00741300
00e5358b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e53593  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e53598  488d0561a20f00          LEA RAX,[0xf4d800]
00e5359f  90                      NOP
00e535a0  e8dbed5bff              CALL 0x00412380
00e535a5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e535ad  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e535b5  488d0d52ed2b00          LEA RCX,[0x111230e]
00e535bc  488908                  MOV qword ptr [RAX],RCX
00e535bf  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e535c7  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e535cf  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e535d4  488d0585531e00          LEA RAX,[0x1038960]
00e535db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e535e0  e87b485cff              CALL 0x00417e60
00e535e5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e535ed  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e535f5  833de45f440100          CMP dword ptr [0x022995e0],0x0
00e535fc  750a                    JNZ 0x00e53608
00e535fe  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e53606  eb17                    JMP 0x00e5361f
00e53608  e8b30662ff              CALL 0x00473cc0
00e5360d  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e53615  49890b                  MOV qword ptr [R11],RCX
00e53618  488b10                  MOV RDX,qword ptr [RAX]
00e5361b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5361f  488908                  MOV qword ptr [RAX],RCX
00e53622  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e53627  bb0a000000              MOV EBX,0xa
00e5362c  e82f9b63ff              CALL 0x0048d160
00e53631  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e53636  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e5363b  488b0d56ed4001          MOV RCX,qword ptr [0x02262398]
00e53642  488d0577bc1300          LEA RAX,[0xf8f2c0]
00e53649  4889cb                  MOV RBX,RCX
00e5364c  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e53651  e8ea2e5cff              CALL 0x00416540
00e53656  488b18                  MOV RBX,qword ptr [RAX]
00e53659  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5365d  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e53666  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e5366f  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e53674  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00e5367c  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e53681  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e53689  31c0                    XOR EAX,EAX
00e5368b  488d3d9ea5c900          LEA RDI,[0x1aedc30]
00e53692  be01000000              MOV ESI,0x1
00e53697  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e5369c  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e536a1  e87a5e60ff              CALL 0x00459520
00e536a6  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e536ae  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e536b6  488d05e33e1700          LEA RAX,[0xfc75a0]
00e536bd  488d9c2498000000        LEA RBX,[RSP + 0x98]
00e536c5  e8f6c35bff              CALL 0x0040fac0
00e536ca  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e536d2  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e536d6  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e536db  4889c7                  MOV RDI,RAX
00e536de  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e536e6  4889ca                  MOV RDX,RCX
00e536e9  488d0db03e1700          LEA RCX,[0xfc75a0]
00e536f0  ffd2                    CALL RDX
00e536f2  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e536f7  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e536ff  488b0a                  MOV RCX,qword ptr [RDX]
00e53702  ffd1                    CALL RCX
00e53704  4881c4e0000000          ADD RSP,0xe0
00e5370b  5d                      POP RBP
00e5370c  c3                      RET
00e5370d  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e53712  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e5371a  488b02                  MOV RAX,qword ptr [RDX]
00e5371d  ffd0                    CALL RAX
00e5371f  4881c4e0000000          ADD RSP,0xe0
00e53726  5d                      POP RBP
00e53727  c3                      RET
00e53736  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5373b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e53740  e8fbe561ff              CALL 0x00471d40
00e53745  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5374a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5374f  e92cfdffff              JMP 0x00e53480
