// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.resolveAppMetadata
// function_id: FUNC-0xe44160
// entry: 0xe44160  body_end(excl): 0xe442e4
// instructions: 102

00e44160  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e44164  0f8647010000            JBE 0x00e442b1
00e4416a  55                      PUSH RBP
00e4416b  4889e5                  MOV RBP,RSP
00e4416e  4883ec40                SUB RSP,0x40
00e44172  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e44177  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4417c  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e44181  4885c0                  TEST RAX,RAX
00e44184  0f8411010000            JZ 0x00e4429b
00e4418a  4885ff                  TEST RDI,RDI
00e4418d  0f8408010000            JZ 0x00e4429b
00e44193  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e44198  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e4419d  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00e441a2  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e441a7  31c0                    XOR EAX,EAX
00e441a9  488d1da41a2c00          LEA RBX,[0x1105c54]
00e441b0  4889fe                  MOV RSI,RDI
00e441b3  4889cf                  MOV RDI,RCX
00e441b6  b916000000              MOV ECX,0x16
00e441bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e441c0  e8bb5261ff              CALL 0x00459480
00e441c5  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00e441ca  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e441ce  4889d9                  MOV RCX,RBX
00e441d1  4889c3                  MOV RBX,RAX
00e441d4  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e441d9  ffd2                    CALL RDX
00e441db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e441e0  4885c9                  TEST RCX,RCX
00e441e3  7505                    JNZ 0x00e441ea
00e441e5  4885db                  TEST RBX,RBX
00e441e8  751a                    JNZ 0x00e44204
00e441ea  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e441ef  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e441f4  31c9                    XOR ECX,ECX
00e441f6  31ff                    XOR EDI,EDI
00e441f8  4889ce                  MOV RSI,RCX
00e441fb  4989f8                  MOV R8,RDI
00e441fe  4883c440                ADD RSP,0x40
00e44202  5d                      POP RBP
00e44203  c3                      RET
00e44204  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e44209  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e4420e  488d058b541c00          LEA RAX,[0x10096a0]
00e44215  e866e15cff              CALL 0x00412380
00e4421a  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e4421f  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e44224  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00e44229  31c0                    XOR EAX,EAX
00e4422b  e8905761ff              CALL 0x004599c0
00e44230  488d3de9ab0c00          LEA RDI,[0xf0ee20]
00e44237  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00e4423c  0f1f4000                NOP dword ptr [RAX]
00e44240  e8bb716dff              CALL 0x0051b400
00e44245  4885c0                  TEST RAX,RAX
00e44248  741a                    JZ 0x00e44264
00e4424a  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e4424f  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e44254  31c9                    XOR ECX,ECX
00e44256  31ff                    XOR EDI,EDI
00e44258  4889ce                  MOV RSI,RCX
00e4425b  4989f8                  MOV R8,RDI
00e4425e  4883c440                ADD RSP,0x40
00e44262  5d                      POP RBP
00e44263  c3                      RET
00e44264  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e44269  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e4426d  4c8b12                  MOV R10,qword ptr [RDX]
00e44270  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e44274  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e44278  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00e4427c  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e44280  4d85c9                  TEST R9,R9
00e44283  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e44288  490f45d9                CMOVNZ RBX,R9
00e4428c  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e44291  490f45c2                CMOVNZ RAX,R10
00e44295  4883c440                ADD RSP,0x40
00e44299  5d                      POP RBP
00e4429a  c3                      RET
00e4429b  4889c8                  MOV RAX,RCX
00e4429e  4889fb                  MOV RBX,RDI
00e442a1  31c9                    XOR ECX,ECX
00e442a3  31ff                    XOR EDI,EDI
00e442a5  4889ce                  MOV RSI,RCX
00e442a8  4989f8                  MOV R8,RDI
00e442ab  4883c440                ADD RSP,0x40
00e442af  5d                      POP RBP
00e442b0  c3                      RET
00e442b1  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e442b6  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e442bb  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e442c0  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e442c5  e816db62ff              CALL 0x00471de0
00e442ca  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e442cf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e442d4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e442d9  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e442de  6690                    NOP
00e442e0  e97bfeffff              JMP 0x00e44160
