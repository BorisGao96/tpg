// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func1
// function_id: FUNC-0xe96200
// entry: 0xe96200  body_end(excl): 0xe9642f
// instructions: 121

00e96200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e96204  0f861c020000            JBE 0x00e96426
00e9620a  55                      PUSH RBP
00e9620b  4889e5                  MOV RBP,RSP
00e9620e  4883ec50                SUB RSP,0x50
00e96212  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e96216  4889542448              MOV qword ptr [RSP + 0x48],RDX
00e9621b  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e96220  0f84f0000000            JZ 0x00e96316
00e96226  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e9622a  49837a0806              CMP qword ptr [R10 + 0x8],0x6
00e9622f  0f85e1000000            JNZ 0x00e96316
00e96235  4d8b1a                  MOV R11,qword ptr [R10]
00e96238  41813b73797374          CMP dword ptr [R11],0x74737973
00e9623f  90                      NOP
00e96240  0f85d0000000            JNZ 0x00e96316
00e96246  6641817b04656d          CMP word ptr [R11 + 0x4],0x6d65
00e9624d  0f85c3000000            JNZ 0x00e96316
00e96253  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e96257  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e96260  4d85db                  TEST R11,R11
00e96263  0f849d000000            JZ 0x00e96306
00e96269  41817b10b8cd7807        CMP dword ptr [R11 + 0x10],0x778cdb8
00e96271  0f8586000000            JNZ 0x00e962fd
00e96277  4c8d2542420a00          LEA R12,[0xf3a4c0]
00e9627e  6690                    NOP
00e96280  4d39e3                  CMP R11,R12
00e96283  0f8584000000            JNZ 0x00e9630d
00e96289  498b5218                MOV RDX,qword ptr [R10 + 0x18]
00e9628d  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e96291  488b02                  MOV RAX,qword ptr [RDX]
00e96294  488d0dbd4c2600          LEA RCX,[0x10faf58]
00e9629b  bf0d000000              MOV EDI,0xd
00e962a0  31f6                    XOR ESI,ESI
00e962a2  4531c0                  XOR R8D,R8D
00e962a5  49c7c1ffffffff          MOV R9,-0x1
00e962ac  e8cfe667ff              CALL 0x00514980
00e962b1  e86a9a57ff              CALL 0x0040fd20
00e962b6  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e962bb  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e962c0  0f8654010000            JBE 0x00e9641a
00e962c6  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e962ca  4c8d1def410a00          LEA R11,[0xf3a4c0]
00e962d1  4d895a10                MOV qword ptr [R10 + 0x10],R11
00e962d5  833d0433400100          CMP dword ptr [0x022995e0],0x0
00e962dc  7419                    JZ 0x00e962f7
00e962de  6690                    NOP
00e962e0  e8dbd95dff              CALL 0x00473cc0
00e962e5  498903                  MOV qword ptr [R11],RAX
00e962e8  4d8b6218                MOV R12,qword ptr [R10 + 0x18]
00e962ec  4d896308                MOV qword ptr [R11 + 0x8],R12
00e962f0  4c8d1dc9410a00          LEA R11,[0xf3a4c0]
00e962f7  49894218                MOV qword ptr [R10 + 0x18],RAX
00e962fb  eb20                    JMP 0x00e9631d
00e962fd  4c8d25bc410a00          LEA R12,[0xf3a4c0]
00e96304  eb07                    JMP 0x00e9630d
00e96306  4c8d25b3410a00          LEA R12,[0xf3a4c0]
00e9630d  4c8d1dac410a00          LEA R11,[0xf3a4c0]
00e96314  eb07                    JMP 0x00e9631d
00e96316  4c8d1da3410a00          LEA R11,[0xf3a4c0]
00e9631d  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00e96321  4d85d2                  TEST R10,R10
00e96324  0f84e2000000            JZ 0x00e9640c
00e9632a  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00e9632e  4d6bea70                IMUL R13,R10,0x70
00e96332  4f8b7c2598              MOV R15,qword ptr [R13 + R12*0x1 + -0x68]
00e96337  4b8b442590              MOV RAX,qword ptr [R13 + R12*0x1 + -0x70]
00e9633c  0f1f4000                NOP dword ptr [RAX]
00e96340  4983ff04                CMP R15,0x4
00e96344  0f85c2000000            JNZ 0x00e9640c
00e9634a  813875736572            CMP dword ptr [RAX],0x72657375
00e96350  0f85b6000000            JNZ 0x00e9640c
00e96356  4f8b7c25a0              MOV R15,qword ptr [R13 + R12*0x1 + -0x60]
00e9635b  4f8b6425a8              MOV R12,qword ptr [R13 + R12*0x1 + -0x58]
00e96360  4d85ff                  TEST R15,R15
00e96363  0f84a3000000            JZ 0x00e9640c
00e96369  41817f10b8cd7807        CMP dword ptr [R15 + 0x10],0x778cdb8
00e96371  0f8595000000            JNZ 0x00e9640c
00e96377  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e96380  4d39df                  CMP R15,R11
00e96383  0f8583000000            JNZ 0x00e9640c
00e96389  4c896c2440              MOV qword ptr [RSP + 0x40],R13
00e9638e  498d52ff                LEA RDX,[R10 + -0x1]
00e96392  4889542438              MOV qword ptr [RSP + 0x38],RDX
00e96397  498b5c2408              MOV RBX,qword ptr [R12 + 0x8]
00e9639c  498b0424                MOV RAX,qword ptr [R12]
00e963a0  488d0db14b2600          LEA RCX,[0x10faf58]
00e963a7  bf0d000000              MOV EDI,0xd
00e963ac  31f6                    XOR ESI,ESI
00e963ae  4531c0                  XOR R8D,R8D
00e963b1  49c7c1ffffffff          MOV R9,-0x1
00e963b8  e8c3e567ff              CALL 0x00514980
00e963bd  0f1f00                  NOP dword ptr [RAX]
00e963c0  e85b9957ff              CALL 0x0040fd20
00e963c5  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e963ca  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e963ce  4c8b542438              MOV R10,qword ptr [RSP + 0x38]
00e963d3  4c39d1                  CMP RCX,R10
00e963d6  763a                    JBE 0x00e96412
00e963d8  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e963dc  488d15dd400a00          LEA RDX,[0xf3a4c0]
00e963e3  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e963e8  4889540ba0              MOV qword ptr [RBX + RCX*0x1 + -0x60],RDX
00e963ed  833dec31400100          CMP dword ptr [0x022995e0],0x0
00e963f4  7411                    JZ 0x00e96407
00e963f6  e8c5d85dff              CALL 0x00473cc0
00e963fb  498903                  MOV qword ptr [R11],RAX
00e963fe  488b540ba8              MOV RDX,qword ptr [RBX + RCX*0x1 + -0x58]
00e96403  49895308                MOV qword ptr [R11 + 0x8],RDX
00e96407  4889440ba8              MOV qword ptr [RBX + RCX*0x1 + -0x58],RAX
00e9640c  4883c450                ADD RSP,0x50
00e96410  5d                      POP RBP
00e96411  c3                      RET
00e96412  4c89d0                  MOV RAX,R10
00e96415  e846dc5dff              CALL 0x00474060
00e9641a  31c0                    XOR EAX,EAX
00e9641c  4889c1                  MOV RCX,RAX
00e9641f  90                      NOP
00e96420  e83bdc5dff              CALL 0x00474060
00e96426  e815b95dff              CALL 0x00471d40
00e9642b  e9d0fdffff              JMP 0x00e96200
