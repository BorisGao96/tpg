// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByRetrieval.func1
// function_id: FUNC-0xe91fc0
// entry: 0xe91fc0  body_end(excl): 0xe921ef
// instructions: 121

00e91fc0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e91fc4  0f861c020000            JBE 0x00e921e6
00e91fca  55                      PUSH RBP
00e91fcb  4889e5                  MOV RBP,RSP
00e91fce  4883ec50                SUB RSP,0x50
00e91fd2  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e91fd6  4889542448              MOV qword ptr [RSP + 0x48],RDX
00e91fdb  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e91fe0  0f84f0000000            JZ 0x00e920d6
00e91fe6  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e91fea  49837a0806              CMP qword ptr [R10 + 0x8],0x6
00e91fef  0f85e1000000            JNZ 0x00e920d6
00e91ff5  4d8b1a                  MOV R11,qword ptr [R10]
00e91ff8  41813b73797374          CMP dword ptr [R11],0x74737973
00e91fff  90                      NOP
00e92000  0f85d0000000            JNZ 0x00e920d6
00e92006  6641817b04656d          CMP word ptr [R11 + 0x4],0x6d65
00e9200d  0f85c3000000            JNZ 0x00e920d6
00e92013  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e92017  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e92020  4d85db                  TEST R11,R11
00e92023  0f849d000000            JZ 0x00e920c6
00e92029  41817b10b8cd7807        CMP dword ptr [R11 + 0x10],0x778cdb8
00e92031  0f8586000000            JNZ 0x00e920bd
00e92037  4c8d2582840a00          LEA R12,[0xf3a4c0]
00e9203e  6690                    NOP
00e92040  4d39e3                  CMP R11,R12
00e92043  0f8584000000            JNZ 0x00e920cd
00e92049  498b5218                MOV RDX,qword ptr [R10 + 0x18]
00e9204d  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e92051  488b02                  MOV RAX,qword ptr [RDX]
00e92054  488d0dfd8e2600          LEA RCX,[0x10faf58]
00e9205b  bf0d000000              MOV EDI,0xd
00e92060  31f6                    XOR ESI,ESI
00e92062  4531c0                  XOR R8D,R8D
00e92065  49c7c1ffffffff          MOV R9,-0x1
00e9206c  e80f2968ff              CALL 0x00514980
00e92071  e8aadc57ff              CALL 0x0040fd20
00e92076  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e9207b  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e92080  0f8654010000            JBE 0x00e921da
00e92086  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e9208a  4c8d1d2f840a00          LEA R11,[0xf3a4c0]
00e92091  4d895a10                MOV qword ptr [R10 + 0x10],R11
00e92095  833d4475400100          CMP dword ptr [0x022995e0],0x0
00e9209c  7419                    JZ 0x00e920b7
00e9209e  6690                    NOP
00e920a0  e81b1c5eff              CALL 0x00473cc0
00e920a5  498903                  MOV qword ptr [R11],RAX
00e920a8  4d8b6218                MOV R12,qword ptr [R10 + 0x18]
00e920ac  4d896308                MOV qword ptr [R11 + 0x8],R12
00e920b0  4c8d1d09840a00          LEA R11,[0xf3a4c0]
00e920b7  49894218                MOV qword ptr [R10 + 0x18],RAX
00e920bb  eb20                    JMP 0x00e920dd
00e920bd  4c8d25fc830a00          LEA R12,[0xf3a4c0]
00e920c4  eb07                    JMP 0x00e920cd
00e920c6  4c8d25f3830a00          LEA R12,[0xf3a4c0]
00e920cd  4c8d1dec830a00          LEA R11,[0xf3a4c0]
00e920d4  eb07                    JMP 0x00e920dd
00e920d6  4c8d1de3830a00          LEA R11,[0xf3a4c0]
00e920dd  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00e920e1  4d85d2                  TEST R10,R10
00e920e4  0f84e2000000            JZ 0x00e921cc
00e920ea  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00e920ee  4d6bea70                IMUL R13,R10,0x70
00e920f2  4f8b7c2598              MOV R15,qword ptr [R13 + R12*0x1 + -0x68]
00e920f7  4b8b442590              MOV RAX,qword ptr [R13 + R12*0x1 + -0x70]
00e920fc  0f1f4000                NOP dword ptr [RAX]
00e92100  4983ff04                CMP R15,0x4
00e92104  0f85c2000000            JNZ 0x00e921cc
00e9210a  813875736572            CMP dword ptr [RAX],0x72657375
00e92110  0f85b6000000            JNZ 0x00e921cc
00e92116  4f8b7c25a0              MOV R15,qword ptr [R13 + R12*0x1 + -0x60]
00e9211b  4f8b6425a8              MOV R12,qword ptr [R13 + R12*0x1 + -0x58]
00e92120  4d85ff                  TEST R15,R15
00e92123  0f84a3000000            JZ 0x00e921cc
00e92129  41817f10b8cd7807        CMP dword ptr [R15 + 0x10],0x778cdb8
00e92131  0f8595000000            JNZ 0x00e921cc
00e92137  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e92140  4d39df                  CMP R15,R11
00e92143  0f8583000000            JNZ 0x00e921cc
00e92149  4c896c2440              MOV qword ptr [RSP + 0x40],R13
00e9214e  498d52ff                LEA RDX,[R10 + -0x1]
00e92152  4889542438              MOV qword ptr [RSP + 0x38],RDX
00e92157  498b5c2408              MOV RBX,qword ptr [R12 + 0x8]
00e9215c  498b0424                MOV RAX,qword ptr [R12]
00e92160  488d0df18d2600          LEA RCX,[0x10faf58]
00e92167  bf0d000000              MOV EDI,0xd
00e9216c  31f6                    XOR ESI,ESI
00e9216e  4531c0                  XOR R8D,R8D
00e92171  49c7c1ffffffff          MOV R9,-0x1
00e92178  e8032868ff              CALL 0x00514980
00e9217d  0f1f00                  NOP dword ptr [RAX]
00e92180  e89bdb57ff              CALL 0x0040fd20
00e92185  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e9218a  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e9218e  4c8b542438              MOV R10,qword ptr [RSP + 0x38]
00e92193  4c39d1                  CMP RCX,R10
00e92196  763a                    JBE 0x00e921d2
00e92198  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00e9219c  488d151d830a00          LEA RDX,[0xf3a4c0]
00e921a3  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e921a8  4889540ba0              MOV qword ptr [RBX + RCX*0x1 + -0x60],RDX
00e921ad  833d2c74400100          CMP dword ptr [0x022995e0],0x0
00e921b4  7411                    JZ 0x00e921c7
00e921b6  e8051b5eff              CALL 0x00473cc0
00e921bb  498903                  MOV qword ptr [R11],RAX
00e921be  488b540ba8              MOV RDX,qword ptr [RBX + RCX*0x1 + -0x58]
00e921c3  49895308                MOV qword ptr [R11 + 0x8],RDX
00e921c7  4889440ba8              MOV qword ptr [RBX + RCX*0x1 + -0x58],RAX
00e921cc  4883c450                ADD RSP,0x50
00e921d0  5d                      POP RBP
00e921d1  c3                      RET
00e921d2  4c89d0                  MOV RAX,R10
00e921d5  e8861e5eff              CALL 0x00474060
00e921da  31c0                    XOR EAX,EAX
00e921dc  4889c1                  MOV RCX,RAX
00e921df  90                      NOP
00e921e0  e87b1e5eff              CALL 0x00474060
00e921e6  e855fb5dff              CALL 0x00471d40
00e921eb  e9d0fdffff              JMP 0x00e91fc0
