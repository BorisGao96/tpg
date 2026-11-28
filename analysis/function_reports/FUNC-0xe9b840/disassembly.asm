// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultNew.func1
// function_id: FUNC-0xe9b840
// entry: 0xe9b840  body_end(excl): 0xe9ba4a
// instructions: 94

00e9b840  4c8d6424b8              LEA R12,[RSP + -0x48]
00e9b845  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9b849  0f86f2010000            JBE 0x00e9ba41
00e9b84f  55                      PUSH RBP
00e9b850  4889e5                  MOV RBP,RSP
00e9b853  4881ecc0000000          SUB RSP,0xc0
00e9b85a  66440fd6bc24b8000000    MOVQ qword ptr [RSP + 0xb8],XMM15
00e9b864  c644246700              MOV byte ptr [RSP + 0x67],0x0
00e9b869  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e9b86d  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e9b872  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e9b876  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e9b87e  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e9b882  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e9b88a  488b7220                MOV RSI,qword ptr [RDX + 0x20]
00e9b88e  4889742468              MOV qword ptr [RSP + 0x68],RSI
00e9b893  488b7a40                MOV RDI,qword ptr [RDX + 0x40]
00e9b897  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00e9b89f  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e9b8a3  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e9b8a8  4c8b4a50                MOV R9,qword ptr [RDX + 0x50]
00e9b8ac  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00e9b8b4  48837a3001              CMP qword ptr [RDX + 0x30],0x1
00e9b8b9  488d15f4e12700          LEA RDX,[0x1119ab4]
00e9b8c0  4c8d1511e22700          LEA R10,[0x1119ad8]
00e9b8c7  490f4fd2                CMOVG RDX,R10
00e9b8cb  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e9b8d3  4c8d158e43b200          LEA R10,[0x19bfc68]
00e9b8da  4c899424b8000000        MOV qword ptr [RSP + 0xb8],R10
00e9b8e2  c644246701              MOV byte ptr [RSP + 0x67],0x1
00e9b8e7  e814ca63ff              CALL 0x004d8300
00e9b8ec  48bf0000420769350900    MOV RDI,0x9356907420000
00e9b8f6  e8c5c163ff              CALL 0x004d7ac0
00e9b8fb  488d3dbe662600          LEA RDI,[0x1101fc0]
00e9b902  be13000000              MOV ESI,0x13
00e9b907  e8543063ff              CALL 0x004ce960
00e9b90c  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e9b914  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e9b91c  488d05fd680b00          LEA RAX,[0xf52220]
00e9b923  e8586a57ff              CALL 0x00412380
00e9b928  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e9b92d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9b931  833da8dc3f0100          CMP dword ptr [0x022995e0],0x0
00e9b938  750a                    JNZ 0x00e9b944
00e9b93a  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e9b942  eb10                    JMP 0x00e9b954
00e9b944  e857835dff              CALL 0x00473ca0
00e9b949  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e9b951  498913                  MOV qword ptr [R11],RDX
00e9b954  488910                  MOV qword ptr [RAX],RDX
00e9b957  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e9b95c  48895018                MOV qword ptr [RAX + 0x18],RDX
00e9b960  833d79dc3f0100          CMP dword ptr [0x022995e0],0x0
00e9b967  750a                    JNZ 0x00e9b973
00e9b969  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e9b971  eb10                    JMP 0x00e9b983
00e9b973  e828835dff              CALL 0x00473ca0
00e9b978  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e9b980  498913                  MOV qword ptr [R11],RDX
00e9b983  48895010                MOV qword ptr [RAX + 0x10],RDX
00e9b987  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e9b98f  48895028                MOV qword ptr [RAX + 0x28],RDX
00e9b993  833d46dc3f0100          CMP dword ptr [0x022995e0],0x0
00e9b99a  750a                    JNZ 0x00e9b9a6
00e9b99c  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e9b9a4  eb10                    JMP 0x00e9b9b6
00e9b9a6  e8f5825dff              CALL 0x00473ca0
00e9b9ab  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e9b9b3  498913                  MOV qword ptr [R11],RDX
00e9b9b6  48895020                MOV qword ptr [RAX + 0x20],RDX
00e9b9ba  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9b9c2  4c8b6278                MOV R12,qword ptr [RDX + 0x78]
00e9b9c6  488b9280000000          MOV RDX,qword ptr [RDX + 0x80]
00e9b9cd  4d8b642418              MOV R12,qword ptr [R12 + 0x18]
00e9b9d2  48890424                MOV qword ptr [RSP],RAX
00e9b9d6  48c744240801000000      MOV qword ptr [RSP + 0x8],0x1
00e9b9df  48c744241001000000      MOV qword ptr [RSP + 0x10],0x1
00e9b9e8  4889d0                  MOV RAX,RDX
00e9b9eb  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e9b9f0  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e9b9f8  488d3d91e02700          LEA RDI,[0x1119a90]
00e9b9ff  be24000000              MOV ESI,0x24
00e9ba04  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00e9ba0c  4989f1                  MOV R9,RSI
00e9ba0f  4c8d15be902600          LEA R10,[0x1104ad4]
00e9ba16  41bb15000000            MOV R11D,0x15
00e9ba1c  41ffd4                  CALL R12
00e9ba1f  c644246700              MOV byte ptr [RSP + 0x67],0x0
00e9ba24  e857560000              CALL 0x00ea1080
00e9ba29  4881c4c0000000          ADD RSP,0xc0
00e9ba30  5d                      POP RBP
00e9ba31  c3                      RET
00e9ba41  e8fa625dff              CALL 0x00471d40
00e9ba46  e9f5fdffff              JMP 0x00e9b840
