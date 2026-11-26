// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidate.func1
// function_id: FUNC-0xe5ed00
// entry: 0xe5ed00  body_end(excl): 0xe5f09e
// instructions: 166

00e5ed00  4c8d642480              LEA R12,[RSP + -0x80]
00e5ed05  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e5ed09  0f8672030000            JBE 0x00e5f081
00e5ed0f  55                      PUSH RBP
00e5ed10  4889e5                  MOV RBP,RSP
00e5ed13  4881ecf8000000          SUB RSP,0xf8
00e5ed1a  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e5ed22  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e5ed2a  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e5ed2e  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e5ed36  e8c59567ff              CALL 0x004d8300
00e5ed3b  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e5ed43  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e5ed48  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e5ed50  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e5ed58  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e5ed60  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e5ed68  e893080000              CALL 0x00e5f600
00e5ed6d  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e5ed72  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e5ed77  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e5ed7c  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e5ed84  e8779567ff              CALL 0x004d8300
00e5ed89  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e5ed8e  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00e5ed96  4c8b8424c0000000        MOV R8,qword ptr [RSP + 0xc0]
00e5ed9e  6690                    NOP
00e5eda0  e89b8e67ff              CALL 0x004d7c40
00e5eda5  4889c1                  MOV RCX,RAX
00e5eda8  48c1f83f                SAR RAX,0x3f
00e5edac  4889c2                  MOV RDX,RAX
00e5edaf  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e5edb9  4889d3                  MOV RBX,RDX
00e5edbc  48f7e9                  IMUL RCX
00e5edbf  48c1fa12                SAR RDX,0x12
00e5edc3  4829da                  SUB RDX,RBX
00e5edc6  4889d0                  MOV RAX,RDX
00e5edc9  e8d20e5bff              CALL 0x0040fca0
00e5edce  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5edd6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e5eddd  488d1d31312a00          LEA RBX,[0x1101f15]
00e5ede4  488d3d15b90d00          LEA RDI,[0xf3a700]
00e5edeb  4889c6                  MOV RSI,RAX
00e5edee  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5edf6  b913000000              MOV ECX,0x13
00e5edfb  ffd2                    CALL RDX
00e5edfd  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e5ee02  483dc8000000            CMP RAX,0xc8
00e5ee08  0f8469020000            JZ 0x00e5f077
00e5ee0e  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5ee16  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e5ee1d  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5ee25  ffd2                    CALL RDX
00e5ee27  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e5ee2b  4889d8                  MOV RAX,RBX
00e5ee2e  ffd1                    CALL RCX
00e5ee30  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e5ee38  90                      NOP
00e5ee39  bb0c000000              MOV EBX,0xc
00e5ee3e  488d0558ad2900          LEA RAX,[0x10f9b9d]
00e5ee45  e8b6248eff              CALL 0x00741300
00e5ee4a  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e5ee52  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e5ee57  488d05a2e90e00          LEA RAX,[0xf4d800]
00e5ee5e  6690                    NOP
00e5ee60  e81b355bff              CALL 0x00412380
00e5ee65  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e5ee6d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e5ee75  488d0d92342b00          LEA RCX,[0x111230e]
00e5ee7c  488908                  MOV qword ptr [RAX],RCX
00e5ee7f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e5ee87  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e5ee8f  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e5ee94  488d05c59a1d00          LEA RAX,[0x1038960]
00e5ee9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e5eea0  e8bb8f5bff              CALL 0x00417e60
00e5eea5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e5eead  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e5eeb5  833d24a7430100          CMP dword ptr [0x022995e0],0x0
00e5eebc  750a                    JNZ 0x00e5eec8
00e5eebe  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5eec6  eb17                    JMP 0x00e5eedf
00e5eec8  e8f34d61ff              CALL 0x00473cc0
00e5eecd  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e5eed5  49890b                  MOV qword ptr [R11],RCX
00e5eed8  488b10                  MOV RDX,qword ptr [RAX]
00e5eedb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e5eedf  488908                  MOV qword ptr [RAX],RCX
00e5eee2  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e5eee7  bb0a000000              MOV EBX,0xa
00e5eeec  e86fe262ff              CALL 0x0048d160
00e5eef1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e5eef9  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e5eefe  488b0d93344001          MOV RCX,qword ptr [0x02262398]
00e5ef05  488d05b4031300          LEA RAX,[0xf8f2c0]
00e5ef0c  4889cb                  MOV RBX,RCX
00e5ef0f  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e5ef14  e827765bff              CALL 0x00416540
00e5ef19  488b18                  MOV RBX,qword ptr [RAX]
00e5ef1c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e5ef20  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00e5ef29  440f11bc24e8000000      MOVUPS xmmword ptr [RSP + 0xe8],XMM15
00e5ef32  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e5ef3a  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e5ef42  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e5ef47  48899424e0000000        MOV qword ptr [RSP + 0xe0],RDX
00e5ef4f  31c0                    XOR EAX,EAX
00e5ef51  488d3dd8ecc800          LEA RDI,[0x1aedc30]
00e5ef58  be01000000              MOV ESI,0x1
00e5ef5d  4c8b842498000000        MOV R8,qword ptr [RSP + 0x98]
00e5ef65  4c8b4c2458              MOV R9,qword ptr [RSP + 0x58]
00e5ef6a  e8b1a55fff              CALL 0x00459520
00e5ef6f  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e5ef77  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e5ef7f  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5ef87  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5ef8f  e8ccc9ebff              CALL 0x00d1b960
00e5ef94  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e5ef9c  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e5efa4  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e5efac  4c8b8c24e8000000        MOV R9,qword ptr [RSP + 0xe8]
00e5efb4  4c8b9424f0000000        MOV R10,qword ptr [RSP + 0xf0]
00e5efbc  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e5efc4  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e5efc9  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00e5efce  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e5efd6  e8c5a2ffff              CALL 0x00e592a0
00e5efdb  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e5efe4  e8370d5bff              CALL 0x0040fd20
00e5efe9  488d0dd0b40d00          LEA RCX,[0xf3a4c0]
00e5eff0  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e5eff8  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e5f000  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e5f005  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e5f00e  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e5f016  31db                    XOR EBX,EBX
00e5f018  31c9                    XOR ECX,ECX
00e5f01a  31ff                    XOR EDI,EDI
00e5f01c  488db424c8000000        LEA RSI,[RSP + 0xc8]
00e5f024  41b801000000            MOV R8D,0x1
00e5f02a  4d89c1                  MOV R9,R8
00e5f02d  e88e68c7ff              CALL 0x00ad58c0
00e5f032  488d0567851600          LEA RAX,[0xfc75a0]
00e5f039  488d9c24d8000000        LEA RBX,[RSP + 0xd8]
00e5f041  e87a0a5bff              CALL 0x0040fac0
00e5f046  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e5f04e  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e5f052  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e5f057  4889c7                  MOV RDI,RAX
00e5f05a  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00e5f062  4889ca                  MOV RDX,RCX
00e5f065  488d0d34851600          LEA RCX,[0xfc75a0]
00e5f06c  ffd2                    CALL RDX
00e5f06e  4881c4f8000000          ADD RSP,0xf8
00e5f075  5d                      POP RBP
00e5f076  c3                      RET
00e5f077  4881c4f8000000          ADD RSP,0xf8
00e5f07e  5d                      POP RBP
00e5f07f  90                      NOP
00e5f080  c3                      RET
00e5f081  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e5f086  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5f08b  e8b02c61ff              CALL 0x00471d40
00e5f090  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e5f095  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5f09a  e961fcffff              JMP 0x00e5ed00
