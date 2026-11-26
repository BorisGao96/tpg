// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimit.func1
// function_id: FUNC-0xe443a0
// entry: 0xe443a0  body_end(excl): 0xe4473e
// instructions: 166

00e443a0  4c8d642480              LEA R12,[RSP + -0x80]
00e443a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e443a9  0f8672030000            JBE 0x00e44721
00e443af  55                      PUSH RBP
00e443b0  4889e5                  MOV RBP,RSP
00e443b3  4881ecf8000000          SUB RSP,0xf8
00e443ba  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e443c2  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e443ca  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e443ce  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e443d6  e8253f69ff              CALL 0x004d8300
00e443db  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e443e3  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e443e8  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e443f0  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e443f8  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e44400  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e44408  e8130f0000              CALL 0x00e45320
00e4440d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e44412  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e44417  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4441c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e44424  e8d73e69ff              CALL 0x004d8300
00e44429  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e4442e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e44436  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00e4443e  6690                    NOP
00e44440  e8fb3769ff              CALL 0x004d7c40
00e44445  4889c1                  MOV RCX,RAX
00e44448  48c1f83f                SAR RAX,0x3f
00e4444c  4889c2                  MOV RDX,RAX
00e4444f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e44459  4889d3                  MOV RBX,RDX
00e4445c  48f7e9                  IMUL RCX
00e4445f  48c1fa12                SAR RDX,0x12
00e44463  4829da                  SUB RDX,RBX
00e44466  4889d0                  MOV RAX,RDX
00e44469  e832b85cff              CALL 0x0040fca0
00e4446e  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e44476  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e4447d  488d1d50892b00          LEA RBX,[0x10fcdd4]
00e44484  488d3d75620f00          LEA RDI,[0xf3a700]
00e4448b  4889c6                  MOV RSI,RAX
00e4448e  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e44496  b90f000000              MOV ECX,0xf
00e4449b  ffd2                    CALL RDX
00e4449d  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e444a2  483dc8000000            CMP RAX,0xc8
00e444a8  0f8469020000            JZ 0x00e44717
00e444ae  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e444b6  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e444bd  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e444c5  ffd2                    CALL RDX
00e444c7  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e444cb  4889d8                  MOV RAX,RBX
00e444ce  ffd1                    CALL RCX
00e444d0  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e444d8  90                      NOP
00e444d9  bb0c000000              MOV EBX,0xc
00e444de  488d05b8562b00          LEA RAX,[0x10f9b9d]
00e444e5  e816ce8fff              CALL 0x00741300
00e444ea  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e444f2  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e444f7  488d0502931000          LEA RAX,[0xf4d800]
00e444fe  6690                    NOP
00e44500  e87bde5cff              CALL 0x00412380
00e44505  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e4450d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e44515  488d0df2dd2c00          LEA RCX,[0x111230e]
00e4451c  488908                  MOV qword ptr [RAX],RCX
00e4451f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e44527  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e4452f  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e44534  488d0525441f00          LEA RAX,[0x1038960]
00e4453b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e44540  e81b395dff              CALL 0x00417e60
00e44545  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4454d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e44555  833d8450450100          CMP dword ptr [0x022995e0],0x0
00e4455c  750a                    JNZ 0x00e44568
00e4455e  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e44566  eb17                    JMP 0x00e4457f
00e44568  e853f762ff              CALL 0x00473cc0
00e4456d  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e44575  49890b                  MOV qword ptr [R11],RCX
00e44578  488b10                  MOV RDX,qword ptr [RAX]
00e4457b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4457f  488908                  MOV qword ptr [RAX],RCX
00e44582  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e44587  bb0a000000              MOV EBX,0xa
00e4458c  e8cf8b64ff              CALL 0x0048d160
00e44591  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e44599  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e4459e  488b0df3dd4101          MOV RCX,qword ptr [0x02262398]
00e445a5  488d0514ad1400          LEA RAX,[0xf8f2c0]
00e445ac  4889cb                  MOV RBX,RCX
00e445af  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e445b4  e8871f5dff              CALL 0x00416540
00e445b9  488b18                  MOV RBX,qword ptr [RAX]
00e445bc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e445c0  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e445c9  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e445d2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e445da  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e445e2  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e445e7  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e445ef  31c0                    XOR EAX,EAX
00e445f1  488d3d3896ca00          LEA RDI,[0x1aedc30]
00e445f8  be01000000              MOV ESI,0x1
00e445fd  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e44605  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e4460a  e8114f61ff              CALL 0x00459520
00e4460f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e44617  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e4461f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e44627  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e4462f  e82c73edff              CALL 0x00d1b960
00e44634  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4463c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e44644  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e4464c  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00e44654  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00e4465c  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e44664  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e44669  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e4466e  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e44676  e8254c0100              CALL 0x00e592a0
00e4467b  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e44684  e897b65cff              CALL 0x0040fd20
00e44689  488d0d305e0f00          LEA RCX,[0xf3a4c0]
00e44690  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e44698  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e446a0  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e446a5  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e446ae  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e446b6  31db                    XOR EBX,EBX
00e446b8  31c9                    XOR ECX,ECX
00e446ba  31ff                    XOR EDI,EDI
00e446bc  488db424c8000000        LEA RSI,[RSP + 0xc8]
00e446c4  41b801000000            MOV R8D,0x1
00e446ca  4d89c1                  MOV R9,R8
00e446cd  e8ee11c9ff              CALL 0x00ad58c0
00e446d2  488d05c72e1800          LEA RAX,[0xfc75a0]
00e446d9  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e446e1  e8dab35cff              CALL 0x0040fac0
00e446e6  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e446ee  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e446f2  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e446f7  4889c7                  MOV RDI,RAX
00e446fa  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e44702  4889ca                  MOV RDX,RCX
00e44705  488d0d942e1800          LEA RCX,[0xfc75a0]
00e4470c  ffd2                    CALL RDX
00e4470e  4881c4f8000000          ADD RSP,0xf8
00e44715  5d                      POP RBP
00e44716  c3                      RET
00e44717  4881c4f8000000          ADD RSP,0xf8
00e4471e  5d                      POP RBP
00e4471f  90                      NOP
00e44720  c3                      RET
00e44721  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e44726  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4472b  e810d662ff              CALL 0x00471d40
00e44730  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e44735  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4473a  e961fcffff              JMP 0x00e443a0
