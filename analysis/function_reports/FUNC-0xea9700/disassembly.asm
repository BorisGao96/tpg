// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main
// function_id: FUNC-0xea9700
// entry: 0xea9700  body_end(excl): 0xea9c17
// instructions: 244

00ea9700  4c8da424f8fcffff        LEA R12,[RSP + -0x308]
00ea9708  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea970c  0f86fc040000            JBE 0x00ea9c0e
00ea9712  55                      PUSH RBP
00ea9713  4889e5                  MOV RBP,RSP
00ea9716  4881ec80030000          SUB RSP,0x380
00ea971d  66440fd6bc2478030000    MOVQ qword ptr [RSP + 0x378],XMM15
00ea9727  c644242f00              MOV byte ptr [RSP + 0x2f],0x0
00ea972c  e80f6fa1ff              CALL 0x008c0640
00ea9731  488b05289a3b01          MOV RAX,qword ptr [0x02263160]
00ea9738  488b0d299a3b01          MOV RCX,qword ptr [0x02263168]
00ea973f  488b4028                MOV RAX,qword ptr [RAX + 0x28]
00ea9743  4889c2                  MOV RDX,RAX
00ea9746  4889c8                  MOV RAX,RCX
00ea9749  ffd2                    CALL RDX
00ea974b  4889442460              MOV qword ptr [RSP + 0x60],RAX
00ea9750  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00ea9755  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00ea975e  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00ea9767  488d05f76f2500          LEA RAX,[0x1100765]
00ea976e  bb12000000              MOV EBX,0x12
00ea9773  e8a86556ff              CALL 0x0040fd20
00ea9778  488d0d410d0900          LEA RCX,[0xf3a4c0]
00ea977f  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00ea9787  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00ea978f  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00ea9794  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00ea9799  e8826556ff              CALL 0x0040fd20
00ea979e  488d0d1b0d0900          LEA RCX,[0xf3a4c0]
00ea97a5  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00ea97ad  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00ea97b5  488d05a0672400          LEA RAX,[0x10eff5c]
00ea97bc  bb06000000              MOV EBX,0x6
00ea97c1  488d8c24d0000000        LEA RCX,[RSP + 0xd0]
00ea97c9  bf02000000              MOV EDI,0x2
00ea97ce  4889fe                  MOV RSI,RDI
00ea97d1  e8ea6965ff              CALL 0x005001c0
00ea97d6  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00ea97df  440f11bc24f8000000      MOVUPS xmmword ptr [RSP + 0xf8],XMM15
00ea97e8  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00ea97f1  488d0d680d0000          LEA RCX,[0xeaa560]
00ea97f8  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00ea9800  48c784240001000006000000  MOV qword ptr [RSP + 0x100],0x6
00ea980c  488d0d4f672400          LEA RCX,[0x10eff62]
00ea9813  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00ea981b  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00ea9823  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00ea982b  90                      NOP
00ea982c  48c744247800000000      MOV qword ptr [RSP + 0x78],0x0
00ea9835  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00ea983e  488d05bb0c0000          LEA RAX,[0xeaa500]
00ea9845  4889442478              MOV qword ptr [RSP + 0x78],RAX
00ea984a  48c784248800000013000000  MOV qword ptr [RSP + 0x88],0x13
00ea9856  488d05dc822500          LEA RAX,[0x1101b39]
00ea985d  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00ea9865  488b35947e3b01          MOV RSI,qword ptr [0x02261700]
00ea986c  8406                    TEST byte ptr [RSI],AL
00ea986e  488dbc2418010000        LEA RDI,[RSP + 0x118]
00ea9876  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea987f  90                      NOP
00ea9880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea9885  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea988a  e89dac5cff              CALL 0x0047452c
00ea988f  488b6d00                MOV RBP,qword ptr [RBP]
00ea9893  488b8424c0020000        MOV RAX,qword ptr [RSP + 0x2c0]
00ea989b  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00ea98a3  48c784249000000000000000  MOV qword ptr [RSP + 0x90],0x0
00ea98af  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00ea98b8  c68424a800000000        MOV byte ptr [RSP + 0xa8],0x0
00ea98c0  488d15d90b0000          LEA RDX,[0xeaa4a0]
00ea98c7  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00ea98cf  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00ea98d7  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00ea98df  c68424a800000002        MOV byte ptr [RSP + 0xa8],0x2
00ea98e7  440f11bc24b0000000      MOVUPS xmmword ptr [RSP + 0xb0],XMM15
00ea98f0  440f11bc24c0000000      MOVUPS xmmword ptr [RSP + 0xc0],XMM15
00ea98f9  488d8424f0000000        LEA RAX,[RSP + 0xf0]
00ea9901  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00ea9909  488d442478              LEA RAX,[RSP + 0x78]
00ea990e  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00ea9916  488d05d359b100          LEA RAX,[0x19bf2f0]
00ea991d  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00ea9925  488d842490000000        LEA RAX,[RSP + 0x90]
00ea992d  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00ea9935  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00ea993d  bb04000000              MOV EBX,0x4
00ea9942  4889d9                  MOV RCX,RBX
00ea9945  e8164dc3ff              CALL 0x00ade660
00ea994a  4885db                  TEST RBX,RBX
00ea994d  740b                    JZ 0x00ea995a
00ea994f  0f8599020000            JNZ 0x00ea9bee
00ea9955  e998020000              JMP 0x00ea9bf2
00ea995a  4889442450              MOV qword ptr [RSP + 0x50],RAX
00ea995f  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00ea9965  488d0dd40a0000          LEA RCX,[0xeaa440]
00ea996c  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00ea9971  4889442470              MOV qword ptr [RSP + 0x70],RAX
00ea9976  488d4c2468              LEA RCX,[RSP + 0x68]
00ea997b  48898c2478030000        MOV qword ptr [RSP + 0x378],RCX
00ea9983  c644242f01              MOV byte ptr [RSP + 0x2f],0x1
00ea9988  e873b4ffff              CALL 0x00ea4e00
00ea998d  4885db                  TEST RBX,RBX
00ea9990  0f8547020000            JNZ 0x00ea9bdd
00ea9996  4889442448              MOV qword ptr [RSP + 0x48],RAX
00ea999b  488d055e0e2100          LEA RAX,[0x10ba800]
00ea99a2  e8d98956ff              CALL 0x00412380
00ea99a7  4889442440              MOV qword ptr [RSP + 0x40],RAX
00ea99ac  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00ea99b4  488d0d18172400          LEA RCX,[0x10eb0d3]
00ea99bb  488908                  MOV qword ptr [RAX],RCX
00ea99be  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00ea99c3  488b19                  MOV RBX,qword ptr [RCX]
00ea99c6  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00ea99ca  4889542460              MOV qword ptr [RSP + 0x60],RDX
00ea99cf  488d054a980f00          LEA RAX,[0xfa3220]
00ea99d6  e8a56456ff              CALL 0x0040fe80
00ea99db  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea99e0  48894110                MOV qword ptr [RCX + 0x10],RAX
00ea99e4  833df5fb3e0100          CMP dword ptr [0x022995e0],0x0
00ea99eb  7507                    JNZ 0x00ea99f4
00ea99ed  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea99f2  eb15                    JMP 0x00ea9a09
00ea99f4  e8c7a25cff              CALL 0x00473cc0
00ea99f9  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00ea99fe  498913                  MOV qword ptr [R11],RDX
00ea9a01  488b5918                MOV RBX,qword ptr [RCX + 0x18]
00ea9a05  49895b08                MOV qword ptr [R11 + 0x8],RBX
00ea9a09  48895118                MOV qword ptr [RCX + 0x18],RDX
00ea9a0d  488d056c7b1500          LEA RAX,[0x1001580]
00ea9a14  e8678956ff              CALL 0x00412380
00ea9a19  488d0d60080000          LEA RCX,[0xeaa280]
00ea9a20  488908                  MOV qword ptr [RAX],RCX
00ea9a23  833db6fb3e0100          CMP dword ptr [0x022995e0],0x0
00ea9a2a  750c                    JNZ 0x00ea9a38
00ea9a2c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea9a31  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9a36  eb16                    JMP 0x00ea9a4e
00ea9a38  e883a25cff              CALL 0x00473cc0
00ea9a3d  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea9a42  49890b                  MOV qword ptr [R11],RCX
00ea9a45  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9a4a  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea9a4e  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea9a52  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea9a56  e8e5ea59ff              CALL 0x00448540
00ea9a5b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea9a60  e81bfaffff              CALL 0x00ea9480
00ea9a65  4889442430              MOV qword ptr [RSP + 0x30],RAX
00ea9a6a  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00ea9a6f  488d054a220a00          LEA RAX,[0xf4bcc0]
00ea9a76  e8058956ff              CALL 0x00412380
00ea9a7b  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea9a80  488d05f97a1500          LEA RAX,[0x1001580]
00ea9a87  e8f48856ff              CALL 0x00412380
00ea9a8c  488d0d0d060000          LEA RCX,[0xeaa0a0]
00ea9a93  488908                  MOV qword ptr [RAX],RCX
00ea9a96  833d43fb3e0100          CMP dword ptr [0x022995e0],0x0
00ea9a9d  7511                    JNZ 0x00ea9ab0
00ea9a9f  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea9aa4  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9aa9  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9aae  eb26                    JMP 0x00ea9ad6
00ea9ab0  e84ba25cff              CALL 0x00473d00
00ea9ab5  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea9aba  49890b                  MOV qword ptr [R11],RCX
00ea9abd  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9ac2  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea9ac6  49894310                MOV qword ptr [R11 + 0x10],RAX
00ea9aca  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9acf  488b33                  MOV RSI,qword ptr [RBX]
00ea9ad2  49897318                MOV qword ptr [R11 + 0x18],RSI
00ea9ad6  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea9ada  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea9ade  488903                  MOV qword ptr [RBX],RAX
00ea9ae1  488d05f8791500          LEA RAX,[0x10014e0]
00ea9ae8  e8938856ff              CALL 0x00412380
00ea9aed  488d0dac020000          LEA RCX,[0xea9da0]
00ea9af4  488908                  MOV qword ptr [RAX],RCX
00ea9af7  833de2fa3e0100          CMP dword ptr [0x022995e0],0x0
00ea9afe  6690                    NOP
00ea9b00  7511                    JNZ 0x00ea9b13
00ea9b02  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00ea9b07  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9b0c  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9b11  eb27                    JMP 0x00ea9b3a
00ea9b13  e8e8a15cff              CALL 0x00473d00
00ea9b18  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00ea9b1d  49890b                  MOV qword ptr [R11],RCX
00ea9b20  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00ea9b25  49895308                MOV qword ptr [R11 + 0x8],RDX
00ea9b29  49894310                MOV qword ptr [R11 + 0x10],RAX
00ea9b2d  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9b32  488b7308                MOV RSI,qword ptr [RBX + 0x8]
00ea9b36  49897318                MOV qword ptr [R11 + 0x18],RSI
00ea9b3a  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea9b3e  48895010                MOV qword ptr [RAX + 0x10],RDX
00ea9b42  48894308                MOV qword ptr [RBX + 0x8],RAX
00ea9b46  488d0593791500          LEA RAX,[0x10014e0]
00ea9b4d  e82e8856ff              CALL 0x00412380
00ea9b52  488d0dc7000000          LEA RCX,[0xea9c20]
00ea9b59  488908                  MOV qword ptr [RAX],RCX
00ea9b5c  833d7dfa3e0100          CMP dword ptr [0x022995e0],0x0
00ea9b63  7511                    JNZ 0x00ea9b76
00ea9b65  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00ea9b6a  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9b6f  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00ea9b74  eb27                    JMP 0x00ea9b9d
00ea9b76  e885a15cff              CALL 0x00473d00
00ea9b7b  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00ea9b80  498913                  MOV qword ptr [R11],RDX
00ea9b83  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00ea9b88  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea9b8c  49894310                MOV qword ptr [R11 + 0x10],RAX
00ea9b90  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00ea9b95  4c8b4310                MOV R8,qword ptr [RBX + 0x10]
00ea9b99  4d894318                MOV qword ptr [R11 + 0x18],R8
00ea9b9d  48895008                MOV qword ptr [RAX + 0x8],RDX
00ea9ba1  48897010                MOV qword ptr [RAX + 0x10],RSI
00ea9ba5  48894310                MOV qword ptr [RBX + 0x10],RAX
00ea9ba9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00ea9bae  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00ea9bb2  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00ea9bb7  b903000000              MOV ECX,0x3
00ea9bbc  4889cf                  MOV RDI,RCX
00ea9bbf  90                      NOP
00ea9bc0  ffd2                    CALL RDX
00ea9bc2  c644242f00              MOV byte ptr [RSP + 0x2f],0x0
00ea9bc7  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00ea9bcf  488b32                  MOV RSI,qword ptr [RDX]
00ea9bd2  ffd6                    CALL RSI
00ea9bd4  4881c480030000          ADD RSP,0x380
00ea9bdb  5d                      POP RBP
00ea9bdc  c3                      RET
00ea9bdd  7404                    JZ 0x00ea9be3
00ea9bdf  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00ea9be3  4889d8                  MOV RAX,RBX
00ea9be6  4889cb                  MOV RBX,RCX
00ea9be9  e8d22f59ff              CALL 0x0043cbc0
00ea9bee  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00ea9bf2  4889d8                  MOV RAX,RBX
00ea9bf5  4889cb                  MOV RBX,RCX
00ea9bf8  e8c32f59ff              CALL 0x0043cbc0
00ea9c0e  e8cd815cff              CALL 0x00471de0
00ea9c13  e9e8faffff              JMP 0x00ea9700
