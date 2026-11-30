// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func1
// function_id: FUNC-0xd317a0
// entry: 0xd317a0  body_end(excl): 0xd31e11
// instructions: 351

00d317a0  4c8da42468ffffff        LEA R12,[RSP + -0x98]
00d317a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d317ac  0f864c060000            JBE 0x00d31dfe
00d317b2  55                      PUSH RBP
00d317b3  4889e5                  MOV RBP,RSP
00d317b6  4881ec10010000          SUB RSP,0x110
00d317bd  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d317c5  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d317c9  48c78424c800000000000000  MOV qword ptr [RSP + 0xc8],0x0
00d317d5  4c8b4838                MOV R9,qword ptr [RAX + 0x38]
00d317d9  48c78424c000000000000000  MOV qword ptr [RSP + 0xc0],0x0
00d317e5  4c8b5010                MOV R10,qword ptr [RAX + 0x10]
00d317e9  48c78424b800000000000000  MOV qword ptr [RSP + 0xb8],0x0
00d317f5  4c8b5818                MOV R11,qword ptr [RAX + 0x18]
00d317f9  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00d31802  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d3180b  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00d31814  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00d3181d  4889942400010000        MOV qword ptr [RSP + 0x100],RDX
00d31825  488d9424c8000000        LEA RDX,[RSP + 0xc8]
00d3182d  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00d31835  4c898c24f0000000        MOV qword ptr [RSP + 0xf0],R9
00d3183d  488d9424c0000000        LEA RDX,[RSP + 0xc0]
00d31845  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00d3184d  4c899424e0000000        MOV qword ptr [RSP + 0xe0],R10
00d31855  488d9424b8000000        LEA RDX,[RSP + 0xb8]
00d3185d  48899424e8000000        MOV qword ptr [RSP + 0xe8],RDX
00d31865  4c899c24d0000000        MOV qword ptr [RSP + 0xd0],R11
00d3186d  488d5c2470              LEA RBX,[RSP + 0x70]
00d31872  31c9                    XOR ECX,ECX
00d31874  31ff                    XOR EDI,EDI
00d31876  be04000000              MOV ESI,0x4
00d3187b  41b801000000            MOV R8D,0x1
00d31881  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00d31889  e8f2e771ff              CALL 0x00450080
00d3188e  4885c0                  TEST RAX,RAX
00d31891  0f8433010000            JZ 0x00d319ca
00d31897  4883f801                CMP RAX,0x1
00d3189b  7543                    JNZ 0x00d318e0
00d3189d  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d318a5  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00d318ad  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d318b5  80787400                CMP byte ptr [RAX + 0x74],0x0
00d318b9  7414                    JZ 0x00d318cf
00d318bb  488d4858                LEA RCX,[RAX + 0x58]
00d318bf  4889c8                  MOV RAX,RCX
00d318c2  e819deffff              CALL 0x00d2f6e0
00d318c7  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d318cf  488b5048                MOV RDX,qword ptr [RAX + 0x48]
00d318d3  4889542468              MOV qword ptr [RSP + 0x68],RDX
00d318d8  31c9                    XOR ECX,ECX
00d318da  e901050000              JMP 0x00d31de0
00d318e0  4883f802                CMP RAX,0x2
00d318e4  751f                    JNZ 0x00d31905
00d318e6  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d318ee  4c8b8c2420010000        MOV R9,qword ptr [RSP + 0x120]
00d318f6  4d8b5140                MOV R10,qword ptr [R9 + 0x40]
00d318fa  4d8b5948                MOV R11,qword ptr [R9 + 0x48]
00d318fe  31c0                    XOR EAX,EAX
00d31900  e99b010000              JMP 0x00d31aa0
00d31905  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d3190d  488b4850                MOV RCX,qword ptr [RAX + 0x50]
00d31911  488b5848                MOV RBX,qword ptr [RAX + 0x48]
00d31915  48ffc3                  INC RBX
00d31918  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d31920  4c8b4840                MOV R9,qword ptr [RAX + 0x40]
00d31924  4839d9                  CMP RCX,RBX
00d31927  7358                    JNC 0x00d31981
00d31929  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d31931  4c89c8                  MOV RAX,R9
00d31934  bf01000000              MOV EDI,0x1
00d31939  488d3560fd2400          LEA RSI,[0xf816a0]
00d31940  e89b3d72ff              CALL 0x004556e0
00d31945  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00d3194d  48894a50                MOV qword ptr [RDX + 0x50],RCX
00d31951  833d887c560100          CMP dword ptr [0x022995e0],0x0
00d31958  7410                    JZ 0x00d3196a
00d3195a  e8612374ff              CALL 0x00473cc0
00d3195f  498903                  MOV qword ptr [R11],RAX
00d31962  4c8b4a40                MOV R9,qword ptr [RDX + 0x40]
00d31966  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d3196a  48894240                MOV qword ptr [RDX + 0x40],RAX
00d3196e  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d31976  4989c1                  MOV R9,RAX
00d31979  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d31981  48895848                MOV qword ptr [RAX + 0x48],RBX
00d31985  833d547c560100          CMP dword ptr [0x022995e0],0x0
00d3198c  7411                    JZ 0x00d3199f
00d3198e  e82d2374ff              CALL 0x00473cc0
00d31993  498913                  MOV qword ptr [R11],RDX
00d31996  4d8b54d9f8              MOV R10,qword ptr [R9 + RBX*0x8 + -0x8]
00d3199b  4d895308                MOV qword ptr [R11 + 0x8],R10
00d3199f  498954d9f8              MOV qword ptr [R9 + RBX*0x8 + -0x8],RDX
00d319a4  80787400                CMP byte ptr [RAX + 0x74],0x0
00d319a8  0f8417feffff            JZ 0x00d317c5
00d319ae  488d4858                LEA RCX,[RAX + 0x58]
00d319b2  4889d3                  MOV RBX,RDX
00d319b5  4889c8                  MOV RAX,RCX
00d319b8  e8e3deffff              CALL 0x00d2f8a0
00d319bd  488b842420010000        MOV RAX,qword ptr [RSP + 0x120]
00d319c5  e9fbfdffff              JMP 0x00d317c5
00d319ca  31c0                    XOR EAX,EAX
00d319cc  eb03                    JMP 0x00d319d1
00d319ce  48ffc0                  INC RAX
00d319d1  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d319d9  0f1f8000000000          NOP dword ptr [RAX]
00d319e0  48394148                CMP qword ptr [RCX + 0x48],RAX
00d319e4  0f8e8d000000            JLE 0x00d31a77
00d319ea  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d319ef  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00d319f3  488b14c2                MOV RDX,qword ptr [RDX + RAX*0x8]
00d319f7  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d319fb  4889d0                  MOV RAX,RDX
00d319fe  6690                    NOP
00d31a00  e89b936dff              CALL 0x0040ada0
00d31a05  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31a0d  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d31a11  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d31a16  4839d0                  CMP RAX,RDX
00d31a19  737a                    JNC 0x00d31a95
00d31a1b  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00d31a1f  488b14c2                MOV RDX,qword ptr [RDX + RAX*0x8]
00d31a23  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d31a27  4885d2                  TEST RDX,RDX
00d31a2a  74a2                    JZ 0x00d319ce
00d31a2c  4889d0                  MOV RAX,RDX
00d31a2f  488d5c2440              LEA RBX,[RSP + 0x40]
00d31a34  e8a78a6dff              CALL 0x0040a4e0
00d31a39  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31a41  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d31a45  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d31a4a  4839d0                  CMP RAX,RDX
00d31a4d  733e                    JNC 0x00d31a8d
00d31a4f  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00d31a53  488b14c2                MOV RDX,qword ptr [RDX + RAX*0x8]
00d31a57  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d31a5b  4889d0                  MOV RAX,RDX
00d31a5e  6690                    NOP
00d31a60  e83b936dff              CALL 0x0040ada0
00d31a65  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00d31a6a  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31a72  e957ffffff              JMP 0x00d319ce
00d31a77  31c0                    XOR EAX,EAX
00d31a79  874170                  XCHG dword ptr [RCX + 0x70],EAX
00d31a7c  48c7414800000000        MOV qword ptr [RCX + 0x48],0x0
00d31a84  4881c410010000          ADD RSP,0x110
00d31a8b  5d                      POP RBP
00d31a8c  c3                      RET
00d31a8d  4889d1                  MOV RCX,RDX
00d31a90  e8cb2574ff              CALL 0x00474060
00d31a95  4889d1                  MOV RCX,RDX
00d31a98  e8c32574ff              CALL 0x00474060
00d31a9d  48ffc0                  INC RAX
00d31aa0  4c39d8                  CMP RAX,R11
00d31aa3  7d0b                    JGE 0x00d31ab0
00d31aa5  4d8b24c2                MOV R12,qword ptr [R10 + RAX*0x8]
00d31aa9  4939d4                  CMP R12,RDX
00d31aac  75ef                    JNZ 0x00d31a9d
00d31aae  eb07                    JMP 0x00d31ab7
00d31ab0  48c7c0ffffffff          MOV RAX,-0x1
00d31ab7  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d31abf  90                      NOP
00d31ac0  4883f8ff                CMP RAX,-0x1
00d31ac4  0f84e2010000            JZ 0x00d31cac
00d31aca  90                      NOP
00d31acb  bbffffffff              MOV EBX,0xffffffff
00d31ad0  f0410fc15970            XADD.LOCK dword ptr [R9 + 0x70],EBX
00d31ad6  498b4948                MOV RCX,qword ptr [R9 + 0x48]
00d31ada  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d31ae0  4839c8                  CMP RAX,RCX
00d31ae3  0f83b7020000            JNC 0x00d31da0
00d31ae9  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d31aee  498b4940                MOV RCX,qword ptr [R9 + 0x40]
00d31af2  488b0cc1                MOV RCX,qword ptr [RCX + RAX*0x8]
00d31af6  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d31afa  4889c8                  MOV RAX,RCX
00d31afd  0f1f00                  NOP dword ptr [RAX]
00d31b00  e89b926dff              CALL 0x0040ada0
00d31b05  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31b0d  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d31b11  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d31b16  4839d0                  CMP RAX,RDX
00d31b19  0f8376020000            JNC 0x00d31d95
00d31b1f  4c8b4140                MOV R8,qword ptr [RCX + 0x40]
00d31b23  4d8b04c0                MOV R8,qword ptr [R8 + RAX*0x8]
00d31b27  4d8b4010                MOV R8,qword ptr [R8 + 0x10]
00d31b2b  4d85c0                  TEST R8,R8
00d31b2e  7448                    JZ 0x00d31b78
00d31b30  4c89c0                  MOV RAX,R8
00d31b33  488d5c2440              LEA RBX,[RSP + 0x40]
00d31b38  e8a3896dff              CALL 0x0040a4e0
00d31b3d  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31b45  488b5148                MOV RDX,qword ptr [RCX + 0x48]
00d31b49  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d31b4e  4839d0                  CMP RAX,RDX
00d31b51  0f8336020000            JNC 0x00d31d8d
00d31b57  488b5140                MOV RDX,qword ptr [RCX + 0x40]
00d31b5b  488b14c2                MOV RDX,qword ptr [RDX + RAX*0x8]
00d31b5f  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d31b63  4889d0                  MOV RAX,RDX
00d31b66  e835926dff              CALL 0x0040ada0
00d31b6b  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d31b70  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d31b78  488b5150                MOV RDX,qword ptr [RCX + 0x50]
00d31b7c  0f1f4000                NOP dword ptr [RAX]
00d31b80  4839d0                  CMP RAX,RDX
00d31b83  0f87fc010000            JA 0x00d31d85
00d31b89  488b5948                MOV RBX,qword ptr [RCX + 0x48]
00d31b8d  4c8d4001                LEA R8,[RAX + 0x1]
00d31b91  4c39c3                  CMP RBX,R8
00d31b94  0f82db010000            JC 0x00d31d75
00d31b9a  4c8d4bff                LEA R9,[RBX + -0x1]
00d31b9e  4c8b5140                MOV R10,qword ptr [RCX + 0x40]
00d31ba2  4889df                  MOV RDI,RBX
00d31ba5  4829c7                  SUB RDI,RAX
00d31ba8  4989d3                  MOV R11,RDX
00d31bab  4829c2                  SUB RDX,RAX
00d31bae  48ffca                  DEC RDX
00d31bb1  48f7da                  NEG RDX
00d31bb4  49c1e003                SHL R8,0x3
00d31bb8  48c1fa3f                SAR RDX,0x3f
00d31bbc  4c21c2                  AND RDX,R8
00d31bbf  4c01d2                  ADD RDX,R10
00d31bc2  488d77ff                LEA RSI,[RDI + -0x1]
00d31bc6  4d39cb                  CMP R11,R9
00d31bc9  734f                    JNC 0x00d31c1a
00d31bcb  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d31bd0  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d31bd5  4889742458              MOV qword ptr [RSP + 0x58],RSI
00d31bda  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d31be2  4c89d0                  MOV RAX,R10
00d31be5  4c89cb                  MOV RBX,R9
00d31be8  4c89d9                  MOV RCX,R11
00d31beb  4889f7                  MOV RDI,RSI
00d31bee  488d35abfa2400          LEA RSI,[0xf816a0]
00d31bf5  e8e63a72ff              CALL 0x004556e0
00d31bfa  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d31c02  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d31c07  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d31c0c  4989c2                  MOV R10,RAX
00d31c0f  4989cb                  MOV R11,RCX
00d31c12  4989d9                  MOV R9,RBX
00d31c15  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d31c1a  4c895c2468              MOV qword ptr [RSP + 0x68],R11
00d31c1f  4c894c2460              MOV qword ptr [RSP + 0x60],R9
00d31c24  4c899424a8000000        MOV qword ptr [RSP + 0xa8],R10
00d31c2c  4829fb                  SUB RBX,RDI
00d31c2f  4989d8                  MOV R8,RBX
00d31c32  4c29db                  SUB RBX,R11
00d31c35  4c89c9                  MOV RCX,R9
00d31c38  4c29c1                  SUB RCX,R8
00d31c3b  49c1e003                SHL R8,0x3
00d31c3f  48c1fb3f                SAR RBX,0x3f
00d31c43  4c21c3                  AND RBX,R8
00d31c46  4c01d3                  ADD RBX,R10
00d31c49  488d0550fa2400          LEA RAX,[0xf816a0]
00d31c50  4889d7                  MOV RDI,RDX
00d31c53  e808706eff              CALL 0x00418c60
00d31c58  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d31c5d  4c8b842420010000        MOV R8,qword ptr [RSP + 0x120]
00d31c65  49895048                MOV qword ptr [R8 + 0x48],RDX
00d31c69  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d31c6e  49895050                MOV qword ptr [R8 + 0x50],RDX
00d31c72  833d6779560100          CMP dword ptr [0x022995e0],0x0
00d31c79  750a                    JNZ 0x00d31c85
00d31c7b  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d31c83  eb18                    JMP 0x00d31c9d
00d31c85  e8362074ff              CALL 0x00473cc0
00d31c8a  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d31c92  498913                  MOV qword ptr [R11],RDX
00d31c95  4d8b4840                MOV R9,qword ptr [R8 + 0x40]
00d31c99  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d31c9d  49895040                MOV qword ptr [R8 + 0x40],RDX
00d31ca1  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d31ca9  4d89c1                  MOV R9,R8
00d31cac  4d8b9180000000          MOV R10,qword ptr [R9 + 0x80]
00d31cb3  4d85d2                  TEST R10,R10
00d31cb6  0f84b1000000            JZ 0x00d31d6d
00d31cbc  4c899424a0000000        MOV qword ptr [RSP + 0xa0],R10
00d31cc4  498b09                  MOV RCX,qword ptr [R9]
00d31cc7  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d31ccf  498b5108                MOV RDX,qword ptr [R9 + 0x8]
00d31cd3  4889542468              MOV qword ptr [RSP + 0x68],RDX
00d31cd8  488d05e1512f00          LEA RAX,[0x1026ec0]
00d31cdf  90                      NOP
00d31ce0  e89b066eff              CALL 0x00412380
00d31ce5  488d0d34010000          LEA RCX,[0xd31e20]
00d31cec  488908                  MOV qword ptr [RAX],RCX
00d31cef  833dea78560100          CMP dword ptr [0x022995e0],0x0
00d31cf6  750a                    JNZ 0x00d31d02
00d31cf8  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d31d00  eb10                    JMP 0x00d31d12
00d31d02  e8991f74ff              CALL 0x00473ca0
00d31d07  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d31d0f  498913                  MOV qword ptr [R11],RDX
00d31d12  48895008                MOV qword ptr [RAX + 0x8],RDX
00d31d16  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d31d1b  48895018                MOV qword ptr [RAX + 0x18],RDX
00d31d1f  833dba78560100          CMP dword ptr [0x022995e0],0x0
00d31d26  7512                    JNZ 0x00d31d3a
00d31d28  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d31d30  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d31d38  eb1c                    JMP 0x00d31d56
00d31d3a  e8811f74ff              CALL 0x00473cc0
00d31d3f  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00d31d47  498913                  MOV qword ptr [R11],RDX
00d31d4a  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d31d52  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d31d56  48895010                MOV qword ptr [RAX + 0x10],RDX
00d31d5a  48895820                MOV qword ptr [RAX + 0x20],RBX
00d31d5e  6690                    NOP
00d31d60  e8db6771ff              CALL 0x00448540
00d31d65  4c8b8c2420010000        MOV R9,qword ptr [RSP + 0x120]
00d31d6d  4c89c8                  MOV RAX,R9
00d31d70  e950faffff              JMP 0x00d317c5
00d31d75  4c89c0                  MOV RAX,R8
00d31d78  4889d9                  MOV RCX,RBX
00d31d7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d31d80  e89b2374ff              CALL 0x00474120
00d31d85  4889c1                  MOV RCX,RAX
00d31d88  e8532374ff              CALL 0x004740e0
00d31d8d  4889d1                  MOV RCX,RDX
00d31d90  e8cb2274ff              CALL 0x00474060
00d31d95  4889d1                  MOV RCX,RDX
00d31d98  e8c32274ff              CALL 0x00474060
00d31da0  e8bb2274ff              CALL 0x00474060
00d31da5  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d31daa  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d31dae  488b14ca                MOV RDX,qword ptr [RDX + RCX*0x8]
00d31db2  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d31db6  488d9c2490000000        LEA RBX,[RSP + 0x90]
00d31dbe  4889d0                  MOV RAX,RDX
00d31dc1  e81a876dff              CALL 0x0040a4e0
00d31dc6  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d31dcb  48ffc1                  INC RCX
00d31dce  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d31dd3  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d31ddb  4889f0                  MOV RAX,RSI
00d31dde  6690                    NOP
00d31de0  4839d1                  CMP RCX,RDX
00d31de3  0f8ddcf9ffff            JGE 0x00d317c5
00d31de9  488b7048                MOV RSI,qword ptr [RAX + 0x48]
00d31ded  4839f1                  CMP RCX,RSI
00d31df0  72b3                    JC 0x00d31da5
00d31df2  4889c8                  MOV RAX,RCX
00d31df5  4889f1                  MOV RCX,RSI
00d31df8  e8632274ff              CALL 0x00474060
00d31dfe  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d31e03  e8d8ff73ff              CALL 0x00471de0
00d31e08  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d31e0d  e98ef9ffff              JMP 0x00d317a0
