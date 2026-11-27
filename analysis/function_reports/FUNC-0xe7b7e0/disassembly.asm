// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesInfer
// function_id: FUNC-0xe7b7e0
// entry: 0xe7b7e0  body_end(excl): 0xe7bad3
// instructions: 141

00e7b7e0  4c8da42400feffff        LEA R12,[RSP + -0x200]
00e7b7e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7b7ec  0f86d8020000            JBE 0x00e7baca
00e7b7f2  55                      PUSH RBP
00e7b7f3  4889e5                  MOV RBP,RSP
00e7b7f6  4881ec78020000          SUB RSP,0x278
00e7b7fd  4883bc24b002000000      CMP qword ptr [RSP + 0x2b0],0x0
00e7b806  0f84dc000000            JZ 0x00e7b8e8
00e7b80c  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00e7b815  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e7b81e  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e7b827  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e7b830  488dbc24e8010000        LEA RDI,[RSP + 0x1e8]
00e7b838  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b83c  0f1f4000                NOP dword ptr [RAX]
00e7b840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b845  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b84a  e82a8b5fff              CALL 0x00474379
00e7b84f  488b6d00                MOV RBP,qword ptr [RBP]
00e7b853  488d8424e0010000        LEA RAX,[RSP + 0x1e0]
00e7b85b  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e7b863  e898ed5dff              CALL 0x0045a600
00e7b868  8984248c000000          MOV dword ptr [RSP + 0x8c],EAX
00e7b86f  488d052a0c1100          LEA RAX,[0xf8c4a0]
00e7b876  488d9c2480000000        LEA RBX,[RSP + 0x80]
00e7b87e  488d0d6a362700          LEA RCX,[0x10eeeef]
00e7b885  bf05000000              MOV EDI,0x5
00e7b88a  e8d1c559ff              CALL 0x00417e60
00e7b88f  c60001                  MOV byte ptr [RAX],0x1
00e7b892  488d05070c1100          LEA RAX,[0xf8c4a0]
00e7b899  488d9c2480000000        LEA RBX,[RSP + 0x80]
00e7b8a1  488d0dbc472700          LEA RCX,[0x10f0064]
00e7b8a8  bf06000000              MOV EDI,0x6
00e7b8ad  e8aec559ff              CALL 0x00417e60
00e7b8b2  c60001                  MOV byte ptr [RAX],0x1
00e7b8b5  488b8424b0020000        MOV RAX,qword ptr [RSP + 0x2b0]
00e7b8bd  488b08                  MOV RCX,qword ptr [RAX]
00e7b8c0  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b8c4  488d05d50b1100          LEA RAX,[0xf8c4a0]
00e7b8cb  488d9c2480000000        LEA RBX,[RSP + 0x80]
00e7b8d3  e8a8c159ff              CALL 0x00417a80
00e7b8d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e7b8e0  84db                    TEST BL,BL
00e7b8e2  0f84c8010000            JZ 0x00e7bab0
00e7b8e8  4883bc24d002000000      CMP qword ptr [RSP + 0x2d0],0x0
00e7b8f1  0f849a000000            JZ 0x00e7b991
00e7b8f7  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00e7b8fd  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e7b903  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e7b909  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e7b912  488dbc2450010000        LEA RDI,[RSP + 0x150]
00e7b91a  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b91e  6690                    NOP
00e7b920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b92a  e84a8a5fff              CALL 0x00474379
00e7b92f  488b6d00                MOV RBP,qword ptr [RBP]
00e7b933  488d842448010000        LEA RAX,[RSP + 0x148]
00e7b93b  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e7b940  e8bbec5dff              CALL 0x0045a600
00e7b945  8944245c                MOV dword ptr [RSP + 0x5c],EAX
00e7b949  488d05500b1100          LEA RAX,[0xf8c4a0]
00e7b950  488d5c2450              LEA RBX,[RSP + 0x50]
00e7b955  488d0d45e42700          LEA RCX,[0x10f9da1]
00e7b95c  bf0c000000              MOV EDI,0xc
00e7b961  e8fac459ff              CALL 0x00417e60
00e7b966  c60001                  MOV byte ptr [RAX],0x1
00e7b969  488b8424d0020000        MOV RAX,qword ptr [RSP + 0x2d0]
00e7b971  488b08                  MOV RCX,qword ptr [RAX]
00e7b974  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7b978  488d05210b1100          LEA RAX,[0xf8c4a0]
00e7b97f  488d5c2450              LEA RBX,[RSP + 0x50]
00e7b984  e8f7c059ff              CALL 0x00417a80
00e7b989  84db                    TEST BL,BL
00e7b98b  0f8405010000            JZ 0x00e7ba96
00e7b991  4883bc24d802000000      CMP qword ptr [RSP + 0x2d8],0x0
00e7b99a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e7b9a0  0f84c7000000            JZ 0x00e7ba6d
00e7b9a6  440f117c2420            MOVUPS xmmword ptr [RSP + 0x20],XMM15
00e7b9ac  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00e7b9b2  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00e7b9b8  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00e7b9c1  488dbc24b8000000        LEA RDI,[RSP + 0xb8]
00e7b9c9  488d7fd0                LEA RDI,[RDI + -0x30]
00e7b9cd  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b9d6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e7b9df  90                      NOP
00e7b9e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e7b9e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e7b9ea  e88a895fff              CALL 0x00474379
00e7b9ef  488b6d00                MOV RBP,qword ptr [RBP]
00e7b9f3  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00e7b9fb  4889442430              MOV qword ptr [RSP + 0x30],RAX
00e7ba00  e8fbeb5dff              CALL 0x0045a600
00e7ba05  8944242c                MOV dword ptr [RSP + 0x2c],EAX
00e7ba09  488d05900a1100          LEA RAX,[0xf8c4a0]
00e7ba10  488d5c2420              LEA RBX,[RSP + 0x20]
00e7ba15  488d0d839c2700          LEA RCX,[0x10f569f]
00e7ba1c  bf08000000              MOV EDI,0x8
00e7ba21  e83ac459ff              CALL 0x00417e60
00e7ba26  c60001                  MOV byte ptr [RAX],0x1
00e7ba29  488d05700a1100          LEA RAX,[0xf8c4a0]
00e7ba30  488d5c2420              LEA RBX,[RSP + 0x20]
00e7ba35  488d0da4342700          LEA RCX,[0x10eeee0]
00e7ba3c  bf05000000              MOV EDI,0x5
00e7ba41  e81ac459ff              CALL 0x00417e60
00e7ba46  c60001                  MOV byte ptr [RAX],0x1
00e7ba49  488b8424d8020000        MOV RAX,qword ptr [RSP + 0x2d8]
00e7ba51  488b08                  MOV RCX,qword ptr [RAX]
00e7ba54  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e7ba58  488d05410a1100          LEA RAX,[0xf8c4a0]
00e7ba5f  488d5c2420              LEA RBX,[RSP + 0x20]
00e7ba64  e817c059ff              CALL 0x00417a80
00e7ba69  84db                    TEST BL,BL
00e7ba6b  740f                    JZ 0x00e7ba7c
00e7ba6d  31c0                    XOR EAX,EAX
00e7ba6f  31db                    XOR EBX,EBX
00e7ba71  31c9                    XOR ECX,ECX
00e7ba73  4881c478020000          ADD RSP,0x278
00e7ba7a  5d                      POP RBP
00e7ba7b  c3                      RET
00e7ba7c  b801000000              MOV EAX,0x1
00e7ba81  488d1dd14f2800          LEA RBX,[0x1100a59]
00e7ba88  b912000000              MOV ECX,0x12
00e7ba8d  4881c478020000          ADD RSP,0x278
00e7ba94  5d                      POP RBP
00e7ba95  c3                      RET
00e7ba96  b801000000              MOV EAX,0x1
00e7ba9b  488d1d3ce22800          LEA RBX,[0x1109cde]
00e7baa2  b919000000              MOV ECX,0x19
00e7baa7  4881c478020000          ADD RSP,0x278
00e7baae  5d                      POP RBP
00e7baaf  c3                      RET
00e7bab0  b801000000              MOV EAX,0x1
00e7bab5  488d1d74a22800          LEA RBX,[0x1105d30]
00e7babc  b916000000              MOV ECX,0x16
00e7bac1  4881c478020000          ADD RSP,0x278
00e7bac8  5d                      POP RBP
00e7bac9  c3                      RET
00e7baca  e811635fff              CALL 0x00471de0
00e7bacf  e90cfdffff              JMP 0x00e7b7e0
