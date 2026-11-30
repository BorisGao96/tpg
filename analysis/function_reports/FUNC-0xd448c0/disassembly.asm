// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.(*repo).GetResult
// function_id: FUNC-0xd448c0
// entry: 0xd448c0  body_end(excl): 0xd456a9
// instructions: 640

00d448c0  4c8da42460feffff        LEA R12,[RSP + -0x1a0]
00d448c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d448cc  0f867e0d0000            JBE 0x00d45650
00d448d2  55                      PUSH RBP
00d448d3  4889e5                  MOV RBP,RSP
00d448d6  4881ec18020000          SUB RSP,0x218
00d448dd  66440fd6bc2410020000    MOVQ qword ptr [RSP + 0x210],XMM15
00d448e7  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00d448ef  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00d448f7  4889bc2440020000        MOV qword ptr [RSP + 0x240],RDI
00d448ff  4889b42448020000        MOV qword ptr [RSP + 0x248],RSI
00d44907  4c89942460020000        MOV qword ptr [RSP + 0x260],R10
00d4490f  4c898c2458020000        MOV qword ptr [RSP + 0x258],R9
00d44917  4c89842450020000        MOV qword ptr [RSP + 0x250],R8
00d4491f  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00d44924  48c784247001000000000000  MOV qword ptr [RSP + 0x170],0x0
00d44930  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d44939  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d44942  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00d4494b  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00d44952  4889c8                  MOV RAX,RCX
00d44955  ffd2                    CALL RDX
00d44957  488b4038                MOV RAX,qword ptr [RAX + 0x38]
00d4495b  488d1d81843b00          LEA RBX,[0x10fcde3]
00d44962  b90f000000              MOV ECX,0xf
00d44967  e854a29fff              CALL 0x0073ebc0
00d4496c  90                      NOP
00d4496d  488d0d8490da00          LEA RCX,[0x1aed9f8]
00d44974  bf01000000              MOV EDI,0x1
00d44979  31f6                    XOR ESI,ESI
00d4497b  49c7c0ffffffff          MOV R8,-0x1
00d44982  e8b9cd7cff              CALL 0x00511740
00d44987  4885db                  TEST RBX,RBX
00d4498a  7409                    JZ 0x00d44995
00d4498c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d44990  488b00                  MOV RAX,qword ptr [RAX]
00d44993  eb04                    JMP 0x00d44999
00d44995  31c9                    XOR ECX,ECX
00d44997  31c0                    XOR EAX,EAX
00d44999  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d449a1  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d449a9  e8b2fcffff              CALL 0x00d44660
00d449ae  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d449b6  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d449be  b906000000              MOV ECX,0x6
00d449c3  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00d449cb  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00d449d3  e8086784ff              CALL 0x0058b0e0
00d449d8  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d449e0  488d3dc7fc3e00          LEA RDI,[0x11346ae]
00d449e7  be44000000              MOV ESI,0x44
00d449ec  4c8d0520603a00          LEA R8,[0x10eaa13]
00d449f3  41b904000000            MOV R9D,0x4
00d449f9  4989c2                  MOV R10,RAX
00d449fc  4989db                  MOV R11,RBX
00d449ff  31c0                    XOR EAX,EAX
00d44a01  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d44a09  e8d24b71ff              CALL 0x004595e0
00d44a0e  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d44a16  4885c9                  TEST RCX,RCX
00d44a19  7461                    JZ 0x00d44a7c
00d44a1b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d44a20  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d44a28  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00d44a30  4889cb                  MOV RBX,RCX
00d44a33  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d44a3b  488d3dde93da00          LEA RDI,[0x1aede20]
00d44a42  be01000000              MOV ESI,0x1
00d44a47  e8f4d47cff              CALL 0x00511f40
00d44a4c  b906000000              MOV ECX,0x6
00d44a51  e88a6684ff              CALL 0x0058b0e0
00d44a56  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d44a5b  488d3d8b503a00          LEA RDI,[0x10e9aed]
00d44a62  be03000000              MOV ESI,0x3
00d44a67  4989c0                  MOV R8,RAX
00d44a6a  4989d9                  MOV R9,RBX
00d44a6d  31c0                    XOR EAX,EAX
00d44a6f  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d44a77  e8a44a71ff              CALL 0x00459520
00d44a7c  4c8b8c2490000000        MOV R9,qword ptr [RSP + 0x90]
00d44a84  4d85c9                  TEST R9,R9
00d44a87  7421                    JZ 0x00d44aaa
00d44a89  4889d9                  MOV RCX,RBX
00d44a8c  488d3d5d503a00          LEA RDI,[0x10e9af0]
00d44a93  be03000000              MOV ESI,0x3
00d44a98  4c8b8424e8000000        MOV R8,qword ptr [RSP + 0xe8]
00d44aa0  4889c3                  MOV RBX,RAX
00d44aa3  31c0                    XOR EAX,EAX
00d44aa5  e8764a71ff              CALL 0x00459520
00d44aaa  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d44aaf  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d44ab7  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00d44abf  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d44ac7  e8542cfdff              CALL 0x00d17720
00d44acc  4885db                  TEST RBX,RBX
00d44acf  7511                    JNZ 0x00d44ae2
00d44ad1  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d44ad6  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d44ade  6690                    NOP
00d44ae0  eb3b                    JMP 0x00d44b1d
00d44ae2  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00d44aea  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d44af2  e8292cfdff              CALL 0x00d17720
00d44af7  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d44afc  488d3df2a73a00          LEA RDI,[0x10ef2f5]
00d44b03  be05000000              MOV ESI,0x5
00d44b08  4989c0                  MOV R8,RAX
00d44b0b  4989d9                  MOV R9,RBX
00d44b0e  31c0                    XOR EAX,EAX
00d44b10  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00d44b18  e8034a71ff              CALL 0x00459520
00d44b1d  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d44b22  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d44b2a  e8d13779ff              CALL 0x004d8300
00d44b2f  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d44b37  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00d44b3f  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d44b47  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00d44b4f  90                      NOP
00d44b50  90                      NOP
00d44b51  480fbae03f              BT RAX,0x3f
00d44b56  7328                    JNC 0x00d44b80
00d44b58  48d1e0                  SHL RAX,0x1
00d44b5b  48c1e81f                SHR RAX,0x1f
00d44b5f  48ba807fb1d70d000000    MOV RDX,0xdd7b17f80
00d44b69  4801c2                  ADD RDX,RAX
00d44b6c  4889942490010000        MOV qword ptr [RSP + 0x190],RDX
00d44b74  4881a42488010000ffffff3f  AND qword ptr [RSP + 0x188],0x3fffffff
00d44b80  48c784249801000000000000  MOV qword ptr [RSP + 0x198],0x0
00d44b8c  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00d44b94  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00d44b9c  31c9                    XOR ECX,ECX
00d44b9e  488d3da4a73c00          LEA RDI,[0x110f349]
00d44ba5  be1d000000              MOV ESI,0x1d
00d44baa  e8b19d78ff              CALL 0x004ce960
00d44baf  48899c24a0000000        MOV qword ptr [RSP + 0xa0],RBX
00d44bb7  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d44bbf  488d05cd683b00          LEA RAX,[0x10fb493]
00d44bc6  bb0d000000              MOV EBX,0xd
00d44bcb  e870f9ffff              CALL 0x00d44540
00d44bd0  488d1de9415501          LEA RBX,[0x2298dc0]
00d44bd7  4889c1                  MOV RCX,RAX
00d44bda  488d05cfbbdb00          LEA RAX,[0x1b007b0]
00d44be1  e87a9e7fff              CALL 0x0053ea60
00d44be6  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00d44bee  c644244f01              MOV byte ptr [RSP + 0x4f],0x1
00d44bf3  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00d44bfb  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d44c00  488d355d473a00          LEA RSI,[0x10e9364]
00d44c07  41b803000000            MOV R8D,0x3
00d44c0d  e82e36fcff              CALL 0x00d08240
00d44c12  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d44c1a  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d44c1e  90                      NOP
00d44c1f  488b5238                MOV RDX,qword ptr [RDX + 0x38]
00d44c23  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00d44c2b  90                      NOP
00d44c2c  bb04000000              MOV EBX,0x4
00d44c31  488d05ef523a00          LEA RAX,[0x10e9f27]
00d44c38  e8c3c69fff              CALL 0x00741300
00d44c3d  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d44c45  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d44c4d  488d05ac8b2000          LEA RAX,[0xf4d800]
00d44c54  e827d76cff              CALL 0x00412380
00d44c59  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00d44c61  48895008                MOV qword ptr [RAX + 0x8],RDX
00d44c65  833d7449550100          CMP dword ptr [0x022995e0],0x0
00d44c6c  750a                    JNZ 0x00d44c78
00d44c6e  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d44c76  eb10                    JMP 0x00d44c88
00d44c78  e823f072ff              CALL 0x00473ca0
00d44c7d  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d44c85  498933                  MOV qword ptr [R11],RSI
00d44c88  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00d44c90  488930                  MOV qword ptr [RAX],RSI
00d44c93  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d44c9b  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d44ca3  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d44cab  488d05ae3c2f00          LEA RAX,[0x1038960]
00d44cb2  e8a9316dff              CALL 0x00417e60
00d44cb7  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d44cbf  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d44cc7  833d1249550100          CMP dword ptr [0x022995e0],0x0
00d44cce  750a                    JNZ 0x00d44cda
00d44cd0  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d44cd8  eb17                    JMP 0x00d44cf1
00d44cda  e8e1ef72ff              CALL 0x00473cc0
00d44cdf  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d44ce7  498913                  MOV qword ptr [R11],RDX
00d44cea  4c8b20                  MOV R12,qword ptr [RAX]
00d44ced  4d896308                MOV qword ptr [R11 + 0x8],R12
00d44cf1  488910                  MOV qword ptr [RAX],RDX
00d44cf4  488d05e5f03b00          LEA RAX,[0x1103de0]
00d44cfb  bb14000000              MOV EBX,0x14
00d44d00  488d0d00b13d00          LEA RCX,[0x111fe07]
00d44d07  bf28000000              MOV EDI,0x28
00d44d0c  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d44d14  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00d44d1c  4c8d0dfe6d3c00          LEA R9,[0x110bb21]
00d44d23  41ba1a000000            MOV R10D,0x1a
00d44d29  e852f9ffff              CALL 0x00d44680
00d44d2e  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d44d33  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d44d3b  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d44d43  4c8b5a10                MOV R11,qword ptr [RDX + 0x10]
00d44d47  4d8b5b38                MOV R11,qword ptr [R11 + 0x38]
00d44d4b  4c899c24f0000000        MOV qword ptr [RSP + 0xf0],R11
00d44d53  90                      NOP
00d44d54  488d05895e3b00          LEA RAX,[0x10fabe4]
00d44d5b  bb0d000000              MOV EBX,0xd
00d44d60  e89bc59fff              CALL 0x00741300
00d44d65  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d44d6d  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d44d75  488d05848a2000          LEA RAX,[0xf4d800]
00d44d7c  0f1f4000                NOP dword ptr [RAX]
00d44d80  e8fbd56cff              CALL 0x00412380
00d44d85  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d44d8a  48895008                MOV qword ptr [RAX + 0x8],RDX
00d44d8e  833d4b48550100          CMP dword ptr [0x022995e0],0x0
00d44d95  750b                    JNZ 0x00d44da2
00d44d97  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d44d9f  90                      NOP
00d44da0  eb10                    JMP 0x00d44db2
00d44da2  e8f9ee72ff              CALL 0x00473ca0
00d44da7  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d44daf  498913                  MOV qword ptr [R11],RDX
00d44db2  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d44dba  488910                  MOV qword ptr [RAX],RDX
00d44dbd  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00d44dc5  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00d44dcd  488bbc24b0000000        MOV RDI,qword ptr [RSP + 0xb0]
00d44dd5  488d05843b2f00          LEA RAX,[0x1038960]
00d44ddc  0f1f4000                NOP dword ptr [RAX]
00d44de0  e87b306dff              CALL 0x00417e60
00d44de5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d44ded  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d44df5  833de447550100          CMP dword ptr [0x022995e0],0x0
00d44dfc  750a                    JNZ 0x00d44e08
00d44dfe  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d44e06  eb17                    JMP 0x00d44e1f
00d44e08  e8b3ee72ff              CALL 0x00473cc0
00d44e0d  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00d44e15  49890b                  MOV qword ptr [R11],RCX
00d44e18  488b10                  MOV RDX,qword ptr [RAX]
00d44e1b  49895308                MOV qword ptr [R11 + 0x8],RDX
00d44e1f  488908                  MOV qword ptr [RAX],RCX
00d44e22  90                      NOP
00d44e23  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d44e2b  48c7417801000000        MOV qword ptr [RCX + 0x78],0x1
00d44e33  488b1596d84f01          MOV RDX,qword ptr [0x022426d0]
00d44e3a  488b1d97d84f01          MOV RBX,qword ptr [0x022426d8]
00d44e41  48895158                MOV qword ptr [RCX + 0x58],RDX
00d44e45  833d9447550100          CMP dword ptr [0x022995e0],0x0
00d44e4c  7410                    JZ 0x00d44e5e
00d44e4e  e86dee72ff              CALL 0x00473cc0
00d44e53  49891b                  MOV qword ptr [R11],RBX
00d44e56  488b5160                MOV RDX,qword ptr [RCX + 0x60]
00d44e5a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d44e5e  48895960                MOV qword ptr [RCX + 0x60],RBX
00d44e62  48c784241001000000000000  MOV qword ptr [RSP + 0x110],0x0
00d44e6e  488d056b512900          LEA RAX,[0xfd9fe0]
00d44e75  e806d56cff              CALL 0x00412380
00d44e7a  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00d44e82  488d0d3709feff          LEA RCX,[0xd257c0]
00d44e89  488908                  MOV qword ptr [RAX],RCX
00d44e8c  488d056de22a00          LEA RAX,[0xff3100]
00d44e93  e8e8d46cff              CALL 0x00412380
00d44e98  48c7400844000000        MOV qword ptr [RAX + 0x8],0x44
00d44ea0  488d0d07f83e00          LEA RCX,[0x11346ae]
00d44ea7  488908                  MOV qword ptr [RAX],RCX
00d44eaa  48c740180d000000        MOV qword ptr [RAX + 0x18],0xd
00d44eb2  488d0dda653b00          LEA RCX,[0x10fb493]
00d44eb9  48894810                MOV qword ptr [RAX + 0x10],RCX
00d44ebd  833d1c47550100          CMP dword ptr [0x022995e0],0x0
00d44ec4  750a                    JNZ 0x00d44ed0
00d44ec6  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d44ece  eb18                    JMP 0x00d44ee8
00d44ed0  e8ebed72ff              CALL 0x00473cc0
00d44ed5  498903                  MOV qword ptr [R11],RAX
00d44ed8  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d44ee0  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d44ee4  4d894308                MOV qword ptr [R11 + 0x8],R8
00d44ee8  48894208                MOV qword ptr [RDX + 0x8],RAX
00d44eec  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00d44ef4  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00d44efc  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d44f03  4c8d4301                LEA R8,[RBX + 0x1]
00d44f07  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d44f0e  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d44f15  4c39c1                  CMP RCX,R8
00d44f18  7327                    JNC 0x00d44f41
00d44f1a  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d44f22  4c89c3                  MOV RBX,R8
00d44f25  bf01000000              MOV EDI,0x1
00d44f2a  488d35eff82300          LEA RSI,[0xf84820]
00d44f31  e8aa0771ff              CALL 0x004556e0
00d44f36  4989d8                  MOV R8,RBX
00d44f39  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d44f41  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00d44f49  4c898424a8000000        MOV qword ptr [RSP + 0xa8],R8
00d44f51  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d44f59  4889da                  MOV RDX,RBX
00d44f5c  4829cb                  SUB RBX,RCX
00d44f5f  4929d0                  SUB R8,RDX
00d44f62  48c1e203                SHL RDX,0x3
00d44f66  48c1fb3f                SAR RBX,0x3f
00d44f6a  4821da                  AND RDX,RBX
00d44f6d  488d1c10                LEA RBX,[RAX + RDX*0x1]
00d44f71  488dbc2410010000        LEA RDI,[RSP + 0x110]
00d44f79  be01000000              MOV ESI,0x1
00d44f7e  488d059bf82300          LEA RAX,[0xf84820]
00d44f85  4c89c1                  MOV RCX,R8
00d44f88  e8d33c6dff              CALL 0x00418c60
00d44f8d  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d44f95  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00d44f9d  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d44fa4  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d44fac  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d44fb3  833d2646550100          CMP dword ptr [0x022995e0],0x0
00d44fba  750a                    JNZ 0x00d44fc6
00d44fbc  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d44fc4  eb1b                    JMP 0x00d44fe1
00d44fc6  e8f5ec72ff              CALL 0x00473cc0
00d44fcb  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00d44fd3  49890b                  MOV qword ptr [R11],RCX
00d44fd6  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d44fdd  49895308                MOV qword ptr [R11 + 0x8],RDX
00d44fe1  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d44fe8  e87355fcff              CALL 0x00d0a560
00d44fed  4885ff                  TEST RDI,RDI
00d44ff0  0f8499010000            JZ 0x00d4518f
00d44ff6  4889bc2498000000        MOV qword ptr [RSP + 0x98],RDI
00d44ffe  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00d45006  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4500a  4889f0                  MOV RAX,RSI
00d4500d  ffd1                    CALL RCX
00d4500f  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d45017  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d4501f  488d055aa42000          LEA RAX,[0xf4f480]
00d45026  e855d36cff              CALL 0x00412380
00d4502b  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d45033  488d0d86541f00          LEA RCX,[0xf3a4c0]
00d4503a  488908                  MOV qword ptr [RAX],RCX
00d4503d  488d15dcf8da00          LEA RDX,[0x1af4920]
00d45044  48895008                MOV qword ptr [RAX + 0x8],RDX
00d45048  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d45050  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00d45058  e8c3ac6cff              CALL 0x0040fd20
00d4505d  488d0d5c541f00          LEA RCX,[0xf3a4c0]
00d45064  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4506c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d45070  833d6945550100          CMP dword ptr [0x022995e0],0x0
00d45077  7410                    JZ 0x00d45089
00d45079  e842ec72ff              CALL 0x00473cc0
00d4507e  498903                  MOV qword ptr [R11],RAX
00d45081  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d45085  49897308                MOV qword ptr [R11 + 0x8],RSI
00d45089  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4508d  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00d45095  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4509a  e881ac6cff              CALL 0x0040fd20
00d4509f  488d0d1a541f00          LEA RCX,[0xf3a4c0]
00d450a6  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d450ae  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d450b2  833d2745550100          CMP dword ptr [0x022995e0],0x0
00d450b9  7415                    JZ 0x00d450d0
00d450bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d450c0  e8fbeb72ff              CALL 0x00473cc0
00d450c5  498903                  MOV qword ptr [R11],RAX
00d450c8  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d450cc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d450d0  48894228                MOV qword ptr [RDX + 0x28],RAX
00d450d4  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00d450dc  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d450e4  4889d1                  MOV RCX,RDX
00d450e7  bf03000000              MOV EDI,0x3
00d450ec  4889fe                  MOV RSI,RDI
00d450ef  e8ac6dfdff              CALL 0x00d1bea0
00d450f4  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d450fc  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d45104  488d0dd5533c00          LEA RCX,[0x110a4e0]
00d4510b  bf19000000              MOV EDI,0x19
00d45110  e82b21d1ff              CALL 0x00a57240
00d45115  488d15a43c5501          LEA RDX,[0x2298dc0]
00d4511c  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d45124  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d4512d  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d45135  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00d4513d  48c744245089270000      MOV qword ptr [RSP + 0x50],0x2789
00d45146  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00d4514b  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d45153  4c8b02                  MOV R8,qword ptr [RDX]
00d45156  41ffd0                  CALL R8
00d45159  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d4515e  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d45166  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d4516e  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d45176  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d4517e  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00d45186  4881c418020000          ADD RSP,0x218
00d4518d  5d                      POP RBP
00d4518e  c3                      RET
00d4518f  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d45197  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d4519f  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d451a7  488d0572802800          LEA RAX,[0xfcd220]
00d451ae  e8cdd16cff              CALL 0x00412380
00d451b3  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00d451bb  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d451c3  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d451cb  488d3d4e8e1d00          LEA RDI,[0xf1e020]
00d451d2  4889c6                  MOV RSI,RAX
00d451d5  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d451dd  0f1f00                  NOP dword ptr [RAX]
00d451e0  e81b627dff              CALL 0x0051b400
00d451e5  4885c0                  TEST RAX,RAX
00d451e8  0f8599000000            JNZ 0x00d45287
00d451ee  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00d451f6  4c8b4120                MOV R8,qword ptr [RCX + 0x20]
00d451fa  4c8b09                  MOV R9,qword ptr [RCX]
00d451fd  4c8b5108                MOV R10,qword ptr [RCX + 0x8]
00d45201  4d85c0                  TEST R8,R8
00d45204  7464                    JZ 0x00d4526a
00d45206  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d4520a  4c8b5968                MOV R11,qword ptr [RCX + 0x68]
00d4520e  4c8b6160                MOV R12,qword ptr [RCX + 0x60]
00d45212  4983fb07                CMP R11,0x7
00d45216  751c                    JNZ 0x00d45234
00d45218  41813c2477656174        CMP dword ptr [R12],0x74616577
00d45220  7512                    JNZ 0x00d45234
00d45222  6641817c24046865        CMP word ptr [R12 + 0x4],0x6568
00d4522a  7508                    JNZ 0x00d45234
00d4522c  41807c240672            CMP byte ptr [R12 + 0x6],0x72
00d45232  743c                    JZ 0x00d45270
00d45234  4983fb09                CMP R11,0x9
00d45238  7528                    JNZ 0x00d45262
00d4523a  49bb706f656d5f636172    MOV R11,0x7261635f6d656f70
00d45244  4d391c24                CMP qword ptr [R12],R11
00d45248  7510                    JNZ 0x00d4525a
00d4524a  41807c240864            CMP byte ptr [R12 + 0x8],0x64
00d45250  741e                    JZ 0x00d45270
00d45252  4c89c9                  MOV RCX,R9
00d45255  4d89d0                  MOV R8,R10
00d45258  eb16                    JMP 0x00d45270
00d4525a  4c89c9                  MOV RCX,R9
00d4525d  4d89d0                  MOV R8,R10
00d45260  eb0e                    JMP 0x00d45270
00d45262  4c89c9                  MOV RCX,R9
00d45265  4d89d0                  MOV R8,R10
00d45268  eb06                    JMP 0x00d45270
00d4526a  4c89c9                  MOV RCX,R9
00d4526d  4d89d0                  MOV R8,R10
00d45270  4c89442478              MOV qword ptr [RSP + 0x78],R8
00d45275  31c0                    XOR EAX,EAX
00d45277  31d2                    XOR EDX,EDX
00d45279  488d1d403b5501          LEA RBX,[0x2298dc0]
00d45280  31f6                    XOR ESI,ESI
00d45282  e9c5010000              JMP 0x00d4544c
00d45287  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00d4528f  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d45297  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d4529b  4889d8                  MOV RAX,RBX
00d4529e  6690                    NOP
00d452a0  ffd1                    CALL RCX
00d452a2  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d452aa  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00d452b2  488d05c7a12000          LEA RAX,[0xf4f480]
00d452b9  e8c2d06cff              CALL 0x00412380
00d452be  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d452c6  488d0df3511f00          LEA RCX,[0xf3a4c0]
00d452cd  488908                  MOV qword ptr [RAX],RCX
00d452d0  488d1559f6da00          LEA RDX,[0x1af4930]
00d452d7  48895008                MOV qword ptr [RAX + 0x8],RDX
00d452db  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d452e3  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00d452eb  e830aa6cff              CALL 0x0040fd20
00d452f0  488d0dc9511f00          LEA RCX,[0xf3a4c0]
00d452f7  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00d452ff  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d45303  833dd642550100          CMP dword ptr [0x022995e0],0x0
00d4530a  7410                    JZ 0x00d4531c
00d4530c  e8afe972ff              CALL 0x00473cc0
00d45311  498903                  MOV qword ptr [R11],RAX
00d45314  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d45318  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4531c  48894218                MOV qword ptr [RDX + 0x18],RAX
00d45320  31c0                    XOR EAX,EAX
00d45322  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00d4532a  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d45332  e8c94471ff              CALL 0x00459800
00d45337  e8e4a96cff              CALL 0x0040fd20
00d4533c  488d157d511f00          LEA RDX,[0xf3a4c0]
00d45343  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d4534b  48895120                MOV qword ptr [RCX + 0x20],RDX
00d4534f  833d8a42550100          CMP dword ptr [0x022995e0],0x0
00d45356  7410                    JZ 0x00d45368
00d45358  e863e972ff              CALL 0x00473cc0
00d4535d  498903                  MOV qword ptr [R11],RAX
00d45360  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d45364  49895308                MOV qword ptr [R11 + 0x8],RDX
00d45368  48894128                MOV qword ptr [RCX + 0x28],RAX
00d4536c  488b842430020000        MOV RAX,qword ptr [RSP + 0x230]
00d45374  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d4537c  bf03000000              MOV EDI,0x3
00d45381  4889fe                  MOV RSI,RDI
00d45384  e8176bfdff              CALL 0x00d1bea0
00d45389  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d45391  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00d45399  488d0d5c503d00          LEA RCX,[0x111a3fc]
00d453a0  bf24000000              MOV EDI,0x24
00d453a5  e8961ed1ff              CALL 0x00a57240
00d453aa  488d150f3a5501          LEA RDX,[0x2298dc0]
00d453b1  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d453b9  440f11bc2478010000      MOVUPS xmmword ptr [RSP + 0x178],XMM15
00d453c2  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d453ca  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00d453d2  48c74424508a270000      MOV qword ptr [RSP + 0x50],0x278a
00d453db  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00d453e0  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d453e8  4c8b02                  MOV R8,qword ptr [RDX]
00d453eb  41ffd0                  CALL R8
00d453ee  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d453f3  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d453fb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d45403  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d4540b  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d45413  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00d4541b  4881c418020000          ADD RSP,0x218
00d45422  5d                      POP RBP
00d45423  c3                      RET
00d45424  4c8b8c2418010000        MOV R9,qword ptr [RSP + 0x118]
00d4542c  4983c170                ADD R9,0x70
00d45430  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00d45438  48ffc0                  INC RAX
00d4543b  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00d45440  4889f3                  MOV RBX,RSI
00d45443  4889d6                  MOV RSI,RDX
00d45446  4889ca                  MOV RDX,RCX
00d45449  4c89c9                  MOV RCX,R9
00d4544c  4c39c0                  CMP RAX,R8
00d4544f  0f8d45010000            JGE 0x00d4559a
00d45455  4889542470              MOV qword ptr [RSP + 0x70],RDX
00d4545a  48899c24d8000000        MOV qword ptr [RSP + 0xd8],RBX
00d45462  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d4546a  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d45472  488dbc24a0010000        LEA RDI,[RSP + 0x1a0]
00d4547a  4889f0                  MOV RAX,RSI
00d4547d  4889ce                  MOV RSI,RCX
00d45480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d45485  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4548a  e84ff272ff              CALL 0x004746de
00d4548f  488b6d00                MOV RBP,qword ptr [RBP]
00d45493  488d5001                LEA RDX,[RAX + 0x1]
00d45497  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d4549f  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00d454a7  488b9c24d8010000        MOV RBX,qword ptr [RSP + 0x1d8]
00d454af  4c8b8424a0010000        MOV R8,qword ptr [RSP + 0x1a0]
00d454b7  4c898424c8000000        MOV qword ptr [RSP + 0xc8],R8
00d454bf  4c8b8c24a8010000        MOV R9,qword ptr [RSP + 0x1a8]
00d454c7  4c894c2460              MOV qword ptr [RSP + 0x60],R9
00d454cc  e8ef010000              CALL 0x00d456c0
00d454d1  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d454d6  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00d454de  6690                    NOP
00d454e0  4839d1                  CMP RCX,RDX
00d454e3  720a                    JC 0x00d454ef
00d454e5  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00d454ed  eb42                    JMP 0x00d45531
00d454ef  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d454f7  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00d454ff  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00d45507  4889d3                  MOV RBX,RDX
00d4550a  bf01000000              MOV EDI,0x1
00d4550f  488d35aae42a00          LEA RSI,[0xff39c0]
00d45516  e8c50171ff              CALL 0x004556e0
00d4551b  4889c6                  MOV RSI,RAX
00d4551e  4889da                  MOV RDX,RBX
00d45521  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00d45529  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d45531  4c8d42ff                LEA R8,[RDX + -0x1]
00d45535  49c1e005                SHL R8,0x5
00d45539  4c8b4c2460              MOV R9,qword ptr [RSP + 0x60]
00d4553e  4e894c0608              MOV qword ptr [RSI + R8*0x1 + 0x8],R9
00d45543  4a895c0618              MOV qword ptr [RSI + R8*0x1 + 0x18],RBX
00d45548  833d9140550100          CMP dword ptr [0x022995e0],0x0
00d4554f  750f                    JNZ 0x00d45560
00d45551  4c8b8c24c8000000        MOV R9,qword ptr [RSP + 0xc8]
00d45559  eb2a                    JMP 0x00d45585
00d45560  e89be772ff              CALL 0x00473d00
00d45565  4c8b8c24c8000000        MOV R9,qword ptr [RSP + 0xc8]
00d4556d  4d890b                  MOV qword ptr [R11],R9
00d45570  4e8b1406                MOV R10,qword ptr [RSI + R8*0x1]
00d45574  4d895308                MOV qword ptr [R11 + 0x8],R10
00d45578  49894310                MOV qword ptr [R11 + 0x10],RAX
00d4557c  4e8b540610              MOV R10,qword ptr [RSI + R8*0x1 + 0x10]
00d45581  4d895318                MOV qword ptr [R11 + 0x18],R10
00d45585  4e890c06                MOV qword ptr [RSI + R8*0x1],R9
00d45589  4a89440610              MOV qword ptr [RSI + R8*0x1 + 0x10],RAX
00d4558e  4883fa1e                CMP RDX,0x1e
00d45592  0f8c8cfeffff            JL 0x00d45424
00d45598  eb09                    JMP 0x00d455a3
00d4559a  4889d1                  MOV RCX,RDX
00d4559d  4889f2                  MOV RDX,RSI
00d455a0  4889de                  MOV RSI,RBX
00d455a3  4889b42470010000        MOV qword ptr [RSP + 0x170],RSI
00d455ab  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00d455b3  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00d455bb  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d455c4  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00d455cd  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00d455d2  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d455da  488b02                  MOV RAX,qword ptr [RDX]
00d455dd  ffd0                    CALL RAX
00d455df  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00d455e4  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00d455ec  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00d455f4  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00d455fc  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00d45604  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00d4560c  4881c418020000          ADD RSP,0x218
00d45613  5d                      POP RBP
00d45614  c3                      RET
00d45650  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d45655  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4565a  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4565f  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d45664  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d45669  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4566e  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d45673  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d45678  e863c772ff              CALL 0x00471de0
00d4567d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d45682  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d45687  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4568c  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d45691  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d45696  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d4569b  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d456a0  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d456a5  e916f2ffff              JMP 0x00d448c0
