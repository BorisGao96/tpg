// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getWebSearchResult
// function_id: FUNC-0xe96440
// entry: 0xe96440  body_end(excl): 0xe968c9
// instructions: 236

00e96440  4c8da42400ffffff        LEA R12,[RSP + -0x100]
00e96448  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9644c  0f8614040000            JBE 0x00e96866
00e96452  55                      PUSH RBP
00e96453  4889e5                  MOV RBP,RSP
00e96456  4881ec78010000          SUB RSP,0x178
00e9645d  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00e96465  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e9646d  4889bc24a0010000        MOV qword ptr [RSP + 0x1a0],RDI
00e96475  4c898424b0010000        MOV qword ptr [RSP + 0x1b0],R8
00e9647d  4c899c24c8010000        MOV qword ptr [RSP + 0x1c8],R11
00e96485  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00e9648c  488b8090000000          MOV RAX,qword ptr [RAX + 0x90]
00e96493  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e96497  ffd2                    CALL RDX
00e96499  4885ff                  TEST RDI,RDI
00e9649c  751d                    JNZ 0x00e964bb
00e9649e  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e964a3  31c9                    XOR ECX,ECX
00e964a5  31d2                    XOR EDX,EDX
00e964a7  488d742448              LEA RSI,[RSP + 0x48]
00e964ac  31ff                    XOR EDI,EDI
00e964ae  4531c0                  XOR R8D,R8D
00e964b1  4c8d4c2448              LEA R9,[RSP + 0x48]
00e964b6  4531d2                  XOR R10D,R10D
00e964b9  eb25                    JMP 0x00e964e0
00e964bb  31c0                    XOR EAX,EAX
00e964bd  31db                    XOR EBX,EBX
00e964bf  4881c478010000          ADD RSP,0x178
00e964c6  5d                      POP RBP
00e964c7  c3                      RET
00e964c8  4e891c26                MOV qword ptr [RSI + R12*0x1],R11
00e964cc  4883c020                ADD RAX,0x20
00e964d0  48ffc1                  INC RCX
00e964d3  4c8b5c2468              MOV R11,qword ptr [RSP + 0x68]
00e964d8  4889df                  MOV RDI,RBX
00e964db  4c89db                  MOV RBX,R11
00e964de  6690                    NOP
00e964e0  4839cb                  CMP RBX,RCX
00e964e3  0f8eaf010000            JLE 0x00e96698
00e964e9  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e964f1  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e964f9  49ffc2                  INC R10
00e964fc  4c8b18                  MOV R11,qword ptr [RAX]
00e964ff  4c899c2458010000        MOV qword ptr [RSP + 0x158],R11
00e96507  4c8b6010                MOV R12,qword ptr [RAX + 0x10]
00e9650b  4c8b6808                MOV R13,qword ptr [RAX + 0x8]
00e9650f  4c89ac24a0000000        MOV qword ptr [RSP + 0xa0],R13
00e96517  4c8b7818                MOV R15,qword ptr [RAX + 0x18]
00e9651b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e96520  4d39d0                  CMP R8,R10
00e96523  0f838c000000            JNC 0x00e965b5
00e96529  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00e96531  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e96536  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e9653b  4c89a42450010000        MOV qword ptr [RSP + 0x150],R12
00e96543  4c89bc2498000000        MOV qword ptr [RSP + 0x98],R15
00e9654b  4c89c8                  MOV RAX,R9
00e9654e  4c89d3                  MOV RBX,R10
00e96551  4c89c1                  MOV RCX,R8
00e96554  bf01000000              MOV EDI,0x1
00e96559  488d35603f0a00          LEA RSI,[0xf3a4c0]
00e96560  e87bf15bff              CALL 0x004556e0
00e96565  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e9656a  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e96572  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00e96577  4c8b9c2458010000        MOV R11,qword ptr [RSP + 0x158]
00e9657f  4c8ba42450010000        MOV R12,qword ptr [RSP + 0x150]
00e96587  4c8bac24a0000000        MOV R13,qword ptr [RSP + 0xa0]
00e9658f  4c8bbc2498000000        MOV R15,qword ptr [RSP + 0x98]
00e96597  4989c1                  MOV R9,RAX
00e9659a  4989da                  MOV R10,RBX
00e9659d  4989c8                  MOV R8,RCX
00e965a0  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e965a8  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e965b0  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e965b5  4c89842480000000        MOV qword ptr [RSP + 0x80],R8
00e965bd  498d5aff                LEA RBX,[R10 + -0x1]
00e965c1  48c1e304                SHL RBX,0x4
00e965c5  4d897c1908              MOV qword ptr [R9 + RBX*0x1 + 0x8],R15
00e965ca  833d0f30400100          CMP dword ptr [0x022995e0],0x0
00e965d1  741e                    JZ 0x00e965f1
00e965d3  4d89df                  MOV R15,R11
00e965d6  e8e5d65dff              CALL 0x00473cc0
00e965db  4d8923                  MOV qword ptr [R11],R12
00e965de  4d8b0419                MOV R8,qword ptr [R9 + RBX*0x1]
00e965e2  4d894308                MOV qword ptr [R11 + 0x8],R8
00e965e6  4c8b842480000000        MOV R8,qword ptr [RSP + 0x80]
00e965ee  4d89fb                  MOV R11,R15
00e965f1  4d892419                MOV qword ptr [R9 + RBX*0x1],R12
00e965f5  488d5f01                LEA RBX,[RDI + 0x1]
00e965f9  4839da                  CMP RDX,RBX
00e965fc  7362                    JNC 0x00e96660
00e965fe  4c898c2448010000        MOV qword ptr [RSP + 0x148],R9
00e96606  4c89542478              MOV qword ptr [RSP + 0x78],R10
00e9660b  4889f0                  MOV RAX,RSI
00e9660e  4889d1                  MOV RCX,RDX
00e96611  bf01000000              MOV EDI,0x1
00e96616  488d35a33e0a00          LEA RSI,[0xf3a4c0]
00e9661d  0f1f00                  NOP dword ptr [RAX]
00e96620  e8bbf05bff              CALL 0x004556e0
00e96625  4c8b842480000000        MOV R8,qword ptr [RSP + 0x80]
00e9662d  4c8b8c2448010000        MOV R9,qword ptr [RSP + 0x148]
00e96635  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e9663a  4c8b9c2458010000        MOV R11,qword ptr [RSP + 0x158]
00e96642  4c8bac24a0000000        MOV R13,qword ptr [RSP + 0xa0]
00e9664a  4889c6                  MOV RSI,RAX
00e9664d  4889ca                  MOV RDX,RCX
00e96650  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e96658  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e96660  4c8d63ff                LEA R12,[RBX + -0x1]
00e96664  49c1e404                SHL R12,0x4
00e96668  4e896c2608              MOV qword ptr [RSI + R12*0x1 + 0x8],R13
00e9666d  833d6c2f400100          CMP dword ptr [0x022995e0],0x0
00e96674  0f844efeffff            JZ 0x00e964c8
00e9667a  4c89df                  MOV RDI,R11
00e9667d  0f1f00                  NOP dword ptr [RAX]
00e96680  e83bd65dff              CALL 0x00473cc0
00e96685  49893b                  MOV qword ptr [R11],RDI
00e96688  4e8b2c26                MOV R13,qword ptr [RSI + R12*0x1]
00e9668c  4d896b08                MOV qword ptr [R11 + 0x8],R13
00e96690  4989fb                  MOV R11,RDI
00e96693  e930feffff              JMP 0x00e964c8
00e96698  4c89542478              MOV qword ptr [RSP + 0x78],R10
00e9669d  31c0                    XOR EAX,EAX
00e9669f  488b8c24c8010000        MOV RCX,qword ptr [RSP + 0x1c8]
00e966a7  31d2                    XOR EDX,EDX
00e966a9  31db                    XOR EBX,EBX
00e966ab  e906010000              JMP 0x00e967b6
00e966b0  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e966b8  488d4601                LEA RAX,[RSI + 0x1]
00e966bc  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e966c4  bb0a000000              MOV EBX,0xa
00e966c9  e8926a5fff              CALL 0x0048d160
00e966ce  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e966d3  488d3d8e75c500          LEA RDI,[0x1aedc68]
00e966da  be01000000              MOV ESI,0x1
00e966df  4989c0                  MOV R8,RAX
00e966e2  4989d9                  MOV R9,RBX
00e966e5  4c8d152c75c500          LEA R10,[0x1aedc18]
00e966ec  4989f3                  MOV R11,RSI
00e966ef  31c0                    XOR EAX,EAX
00e966f1  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e966f9  e8e22e5cff              CALL 0x004595e0
00e966fe  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e96706  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e9670b  440f11bc2468010000      MOVUPS xmmword ptr [RSP + 0x168],XMM15
00e96714  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e9671c  488b7c2450              MOV RDI,qword ptr [RSP + 0x50]
00e96721  31c0                    XOR EAX,EAX
00e96723  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00e9672b  e8f0345cff              CALL 0x00459c20
00e96730  e8eb9557ff              CALL 0x0040fd20
00e96735  488d0d843d0a00          LEA RCX,[0xf3a4c0]
00e9673c  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00e96744  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e9674c  488d05a6872500          LEA RAX,[0x10eeef9]
00e96753  bb05000000              MOV EBX,0x5
00e96758  bf01000000              MOV EDI,0x1
00e9675d  4889fe                  MOV RSI,RDI
00e96760  488d8c2468010000        LEA RCX,[RSP + 0x168]
00e96768  e8539a66ff              CALL 0x005001c0
00e9676d  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e96772  4889c7                  MOV RDI,RAX
00e96775  4889de                  MOV RSI,RBX
00e96778  31c0                    XOR EAX,EAX
00e9677a  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e96782  e8f92c5cff              CALL 0x00459480
00e96787  4c8b8c2460010000        MOV R9,qword ptr [RSP + 0x160]
00e9678f  4983c110                ADD R9,0x10
00e96793  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e96798  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e967a0  4829d1                  SUB RCX,RDX
00e967a3  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e967a8  4889da                  MOV RDX,RBX
00e967ab  4889c3                  MOV RBX,RAX
00e967ae  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e967b6  4c39d0                  CMP RAX,R10
00e967b9  0f8d89000000            JGE 0x00e96848
00e967bf  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e967c7  4889542470              MOV qword ptr [RSP + 0x70],RDX
00e967cc  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e967d4  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e967d9  4c898c2460010000        MOV qword ptr [RSP + 0x160],R9
00e967e1  498b19                  MOV RBX,qword ptr [R9]
00e967e4  498b4908                MOV RCX,qword ptr [R9 + 0x8]
00e967e8  488d8424b0000000        LEA RAX,[RSP + 0xb0]
00e967f0  e88b325cff              CALL 0x00459a80
00e967f5  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e967fa  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e96802  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00e96807  4839d3                  CMP RBX,RDX
00e9680a  7e1f                    JLE 0x00e9682b
00e9680c  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e96814  4885f6                  TEST RSI,RSI
00e96817  7f22                    JG 0x00e9683b
00e96819  4839d3                  CMP RBX,RDX
00e9681c  7e15                    JLE 0x00e96833
00e9681e  6690                    NOP
00e96820  4839d1                  CMP RCX,RDX
00e96823  0f8387feffff            JNC 0x00e966b0
00e96829  eb2c                    JMP 0x00e96857
00e9682b  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00e96833  4889da                  MOV RDX,RBX
00e96836  e975feffff              JMP 0x00e966b0
00e9683b  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e96840  488b9c2440010000        MOV RBX,qword ptr [RSP + 0x140]
00e96848  4889d8                  MOV RAX,RBX
00e9684b  4889d3                  MOV RBX,RDX
00e9684e  4881c478010000          ADD RSP,0x178
00e96855  5d                      POP RBP
00e96856  c3                      RET
00e96857  4889c8                  MOV RAX,RCX
00e9685a  4889d1                  MOV RCX,RDX
00e9685d  4889c2                  MOV RDX,RAX
00e96860  e87bd85dff              CALL 0x004740e0
00e96866  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9686b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e96870  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e96875  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e9687a  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e9687f  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e96884  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e96889  4c89542440              MOV qword ptr [RSP + 0x40],R10
00e9688e  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00e96893  e848b55dff              CALL 0x00471de0
00e96898  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9689d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e968a2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e968a7  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e968ac  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e968b1  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e968b6  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e968bb  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00e968c0  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00e968c5  e976fbffff              JMP 0x00e96440
