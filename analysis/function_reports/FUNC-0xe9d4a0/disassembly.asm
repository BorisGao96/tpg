// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval
// function_id: FUNC-0xe9d4a0
// entry: 0xe9d4a0  body_end(excl): 0xe9df84
// instructions: 533

00e9d4a0  4c8da42448ffffff        LEA R12,[RSP + -0xb8]
00e9d4a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9d4ac  0f86a70a0000            JBE 0x00e9df59
00e9d4b2  55                      PUSH RBP
00e9d4b3  4889e5                  MOV RBP,RSP
00e9d4b6  4881ec30010000          SUB RSP,0x130
00e9d4bd  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e9d4c5  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00e9d4cd  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e9d4d5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e9d4dc  4889c8                  MOV RAX,RCX
00e9d4df  90                      NOP
00e9d4e0  ffd2                    CALL RDX
00e9d4e2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e9d4e7  7508                    JNZ 0x00e9d4f1
00e9d4e9  31c9                    XOR ECX,ECX
00e9d4eb  31db                    XOR EBX,EBX
00e9d4ed  31c0                    XOR EAX,EAX
00e9d4ef  eb42                    JMP 0x00e9d533
00e9d4f1  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e9d4f9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e9d500  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9d508  ffd2                    CALL RDX
00e9d50a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e9d50e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e9d512  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e9d51a  488d057f851000          LEA RAX,[0xfa5aa0]
00e9d521  e85a2957ff              CALL 0x0040fe80
00e9d526  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e9d52e  e8ed455eff              CALL 0x00481b20
00e9d533  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e9d538  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e9d53d  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e9d545  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9d54d  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e9d554  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9d55c  ffd6                    CALL RSI
00e9d55e  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e9d566  488d0573d21600          LEA RAX,[0x100a7e0]
00e9d56d  e80e4e57ff              CALL 0x00412380
00e9d572  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e9d577  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9d57b  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e9d580  48895010                MOV qword ptr [RAX + 0x10],RDX
00e9d584  833d55c03f0100          CMP dword ptr [0x022995e0],0x0
00e9d58b  750a                    JNZ 0x00e9d597
00e9d58d  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e9d595  eb10                    JMP 0x00e9d5a7
00e9d597  e804675dff              CALL 0x00473ca0
00e9d59c  488bb42490000000        MOV RSI,qword ptr [RSP + 0x90]
00e9d5a4  498933                  MOV qword ptr [R11],RSI
00e9d5a7  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e9d5ac  488930                  MOV qword ptr [RAX],RSI
00e9d5af  488d1dea94c500          LEA RBX,[0x1af6aa0]
00e9d5b6  4889c1                  MOV RCX,RAX
00e9d5b9  488d05e0891000          LEA RAX,[0xfa5fa0]
00e9d5c0  e8bb2957ff              CALL 0x0040ff80
00e9d5c5  4885c0                  TEST RAX,RAX
00e9d5c8  7444                    JZ 0x00e9d60e
00e9d5ca  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e9d5d3  488d0dc694c500          LEA RCX,[0x1af6aa0]
00e9d5da  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e9d5e2  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e9d5e7  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e9d5ef  488d05eac81600          LEA RAX,[0x1009ee0]
00e9d5f6  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e9d5fe  6690                    NOP
00e9d600  e8bb2457ff              CALL 0x0040fac0
00e9d605  488d0d8cddc500          LEA RCX,[0x1afb398]
00e9d60c  eb40                    JMP 0x00e9d64e
00e9d60e  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e9d617  488d0d8294c500          LEA RCX,[0x1af6aa0]
00e9d61e  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e9d626  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e9d62b  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00e9d633  488d0546f41500          LEA RAX,[0xffca80]
00e9d63a  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00e9d642  e8792457ff              CALL 0x0040fac0
00e9d647  488d0d72ddc500          LEA RCX,[0x1afb3c0]
00e9d64e  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e9d656  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e9d65a  833d7fbf3f0100          CMP dword ptr [0x022995e0],0x0
00e9d661  7410                    JZ 0x00e9d673
00e9d663  e858665dff              CALL 0x00473cc0
00e9d668  498903                  MOV qword ptr [R11],RAX
00e9d66b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e9d66f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e9d673  48894248                MOV qword ptr [RDX + 0x48],RAX
00e9d677  488d0562832200          LEA RAX,[0x10c59e0]
00e9d67e  6690                    NOP
00e9d680  e8fb4c57ff              CALL 0x00412380
00e9d685  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e9d68d  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e9d695  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e9d69c  488d1dbd800700          LEA RBX,[0xf15760]
00e9d6a3  4889c6                  MOV RSI,RAX
00e9d6a6  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9d6ae  4889f1                  MOV RCX,RSI
00e9d6b1  ffd2                    CALL RDX
00e9d6b3  4885c0                  TEST RAX,RAX
00e9d6b6  0f8419010000            JZ 0x00e9d7d5
00e9d6bc  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e9d6c0  4889d8                  MOV RAX,RBX
00e9d6c3  ffd1                    CALL RCX
00e9d6c5  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e9d6cd  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e9d6d2  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e9d6da  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e9d6e1  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9d6e9  ffd2                    CALL RDX
00e9d6eb  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e9d6f3  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e9d6f8  488d0521ec0a00          LEA RAX,[0xf4c320]
00e9d6ff  90                      NOP
00e9d700  e87b4c57ff              CALL 0x00412380
00e9d705  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e9d70d  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e9d712  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e9d71a  e8012657ff              CALL 0x0040fd20
00e9d71f  488d0d9acd0900          LEA RCX,[0xf3a4c0]
00e9d726  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e9d72e  48890a                  MOV qword ptr [RDX],RCX
00e9d731  833da8be3f0100          CMP dword ptr [0x022995e0],0x0
00e9d738  7410                    JZ 0x00e9d74a
00e9d73a  e881655dff              CALL 0x00473cc0
00e9d73f  498903                  MOV qword ptr [R11],RAX
00e9d742  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e9d746  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9d74a  48894208                MOV qword ptr [RDX + 0x8],RAX
00e9d74e  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e9d756  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e9d75b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9d760  e8bb2557ff              CALL 0x0040fd20
00e9d765  488d0d54cd0900          LEA RCX,[0xf3a4c0]
00e9d76c  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e9d774  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e9d778  833d61be3f0100          CMP dword ptr [0x022995e0],0x0
00e9d77f  90                      NOP
00e9d780  7410                    JZ 0x00e9d792
00e9d782  e839655dff              CALL 0x00473cc0
00e9d787  498903                  MOV qword ptr [R11],RAX
00e9d78a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e9d78e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9d792  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9d796  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9d79e  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e9d7a6  4889d1                  MOV RCX,RDX
00e9d7a9  bf02000000              MOV EDI,0x2
00e9d7ae  4889fe                  MOV RSI,RDI
00e9d7b1  e8eae6e7ff              CALL 0x00d1bea0
00e9d7b6  b890010000              MOV EAX,0x190
00e9d7bb  bbe9030000              MOV EBX,0x3e9
00e9d7c0  488d0d15c22700          LEA RCX,[0x11199dc]
00e9d7c7  bf24000000              MOV EDI,0x24
00e9d7cc  4881c430010000          ADD RSP,0x130
00e9d7d3  5d                      POP RBP
00e9d7d4  c3                      RET
00e9d7d5  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e9d7dd  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e9d7e4  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9d7ec  ffd2                    CALL RDX
00e9d7ee  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e9d7f6  488d05e3cf1600          LEA RAX,[0x100a7e0]
00e9d7fd  0f1f00                  NOP dword ptr [RAX]
00e9d800  e87b4b57ff              CALL 0x00412380
00e9d805  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e9d80a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9d80e  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e9d813  48894810                MOV qword ptr [RAX + 0x10],RCX
00e9d817  833dc2bd3f0100          CMP dword ptr [0x022995e0],0x0
00e9d81e  6690                    NOP
00e9d820  750a                    JNZ 0x00e9d82c
00e9d822  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9d82a  eb10                    JMP 0x00e9d83c
00e9d82c  e86f645dff              CALL 0x00473ca0
00e9d831  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9d839  498913                  MOV qword ptr [R11],RDX
00e9d83c  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e9d841  488910                  MOV qword ptr [RAX],RDX
00e9d844  488d1d5592c500          LEA RBX,[0x1af6aa0]
00e9d84b  4889c1                  MOV RCX,RAX
00e9d84e  488d054b871000          LEA RAX,[0xfa5fa0]
00e9d855  e8262757ff              CALL 0x0040ff80
00e9d85a  4885c0                  TEST RAX,RAX
00e9d85d  7439                    JZ 0x00e9d898
00e9d85f  488d0d3a92c500          LEA RCX,[0x1af6aa0]
00e9d866  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e9d86e  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e9d873  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e9d87b  488d055ec61600          LEA RAX,[0x1009ee0]
00e9d882  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e9d88a  e8312257ff              CALL 0x0040fac0
00e9d88f  488d0d02dbc500          LEA RCX,[0x1afb398]
00e9d896  eb37                    JMP 0x00e9d8cf
00e9d898  488d0d0192c500          LEA RCX,[0x1af6aa0]
00e9d89f  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e9d8a7  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e9d8ac  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00e9d8b4  488d05c5f11500          LEA RAX,[0xffca80]
00e9d8bb  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00e9d8c3  e8f82157ff              CALL 0x0040fac0
00e9d8c8  488d0df1dac500          LEA RCX,[0x1afb3c0]
00e9d8cf  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e9d8d7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e9d8db  833dfebc3f0100          CMP dword ptr [0x022995e0],0x0
00e9d8e2  7410                    JZ 0x00e9d8f4
00e9d8e4  e8d7635dff              CALL 0x00473cc0
00e9d8e9  498903                  MOV qword ptr [R11],RAX
00e9d8ec  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e9d8f0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e9d8f4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e9d8f8  488d05e1802200          LEA RAX,[0x10c59e0]
00e9d8ff  90                      NOP
00e9d900  e87b4a57ff              CALL 0x00412380
00e9d905  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e9d90d  488d05cc802200          LEA RAX,[0x10c59e0]
00e9d914  e8674a57ff              CALL 0x00412380
00e9d919  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e9d921  488d05f88f1000          LEA RAX,[0xfa6920]
00e9d928  e8534a57ff              CALL 0x00412380
00e9d92d  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e9d935  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e9d939  488d05e08f1000          LEA RAX,[0xfa6920]
00e9d940  e83b4a57ff              CALL 0x00412380
00e9d945  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e9d94d  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e9d951  488d05e8cc0900          LEA RAX,[0xf3a640]
00e9d958  e8234a57ff              CALL 0x00412380
00e9d95d  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e9d965  488d05d4cc0900          LEA RAX,[0xf3a640]
00e9d96c  e80f4a57ff              CALL 0x00412380
00e9d971  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e9d979  bb01000000              MOV EBX,0x1
00e9d97e  488d057bf50900          LEA RAX,[0xf3cf00]
00e9d985  e876c956ff              CALL 0x0040a300
00e9d98a  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e9d98f  bb01000000              MOV EBX,0x1
00e9d994  488d0565f50900          LEA RAX,[0xf3cf00]
00e9d99b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9d9a0  e85bc956ff              CALL 0x0040a300
00e9d9a5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e9d9ad  bb01000000              MOV EBX,0x1
00e9d9b2  488d0547f50900          LEA RAX,[0xf3cf00]
00e9d9b9  e842c956ff              CALL 0x0040a300
00e9d9be  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e9d9c6  488d05d3c81d00          LEA RAX,[0x107a2a0]
00e9d9cd  e8ae4957ff              CALL 0x00412380
00e9d9d2  488d0dc7090000          LEA RCX,[0xe9e3a0]
00e9d9d9  488908                  MOV qword ptr [RAX],RCX
00e9d9dc  833dfdbb3f0100          CMP dword ptr [0x022995e0],0x0
00e9d9e3  752a                    JNZ 0x00e9da0f
00e9d9e5  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9d9ed  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9d9f5  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9d9fd  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e9da05  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e9da0d  eb40                    JMP 0x00e9da4f
00e9da0f  e80c635dff              CALL 0x00473d20
00e9da14  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9da1c  49890b                  MOV qword ptr [R11],RCX
00e9da1f  488b9424b8000000        MOV RDX,qword ptr [RSP + 0xb8]
00e9da27  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9da2b  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e9da33  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e9da37  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e9da3f  49897318                MOV qword ptr [R11 + 0x18],RSI
00e9da43  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e9da4b  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e9da4f  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9da53  48895010                MOV qword ptr [RAX + 0x10],RDX
00e9da57  48895818                MOV qword ptr [RAX + 0x18],RBX
00e9da5b  48897020                MOV qword ptr [RAX + 0x20],RSI
00e9da5f  48897828                MOV qword ptr [RAX + 0x28],RDI
00e9da63  4c8b842448010000        MOV R8,qword ptr [RSP + 0x148]
00e9da6b  4c894030                MOV qword ptr [RAX + 0x30],R8
00e9da6f  833d6abb3f0100          CMP dword ptr [0x022995e0],0x0
00e9da76  750f                    JNZ 0x00e9da87
00e9da78  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e9da80  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e9da85  eb19                    JMP 0x00e9daa0
00e9da87  e834625dff              CALL 0x00473cc0
00e9da8c  4c8b8c2450010000        MOV R9,qword ptr [RSP + 0x150]
00e9da94  4d890b                  MOV qword ptr [R11],R9
00e9da97  4c8b542478              MOV R10,qword ptr [RSP + 0x78]
00e9da9c  4d895308                MOV qword ptr [R11 + 0x8],R10
00e9daa0  4c894838                MOV qword ptr [RAX + 0x38],R9
00e9daa4  4c895040                MOV qword ptr [RAX + 0x40],R10
00e9daa8  e893aa5aff              CALL 0x00448540
00e9daad  488d058c681e00          LEA RAX,[0x1084340]
00e9dab4  e8c74857ff              CALL 0x00412380
00e9dab9  488d0de0040000          LEA RCX,[0xe9dfa0]
00e9dac0  488908                  MOV qword ptr [RAX],RCX
00e9dac3  833d16bb3f0100          CMP dword ptr [0x022995e0],0x0
00e9daca  752a                    JNZ 0x00e9daf6
00e9dacc  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9dad4  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e9dadc  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e9dae4  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e9daec  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e9daf4  eb40                    JMP 0x00e9db36
00e9daf6  e825625dff              CALL 0x00473d20
00e9dafb  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9db03  49890b                  MOV qword ptr [R11],RCX
00e9db06  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e9db0e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e9db12  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e9db1a  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e9db1e  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e9db26  49897318                MOV qword ptr [R11 + 0x18],RSI
00e9db2a  488bbc2440010000        MOV RDI,qword ptr [RSP + 0x140]
00e9db32  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e9db36  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9db3a  48895010                MOV qword ptr [RAX + 0x10],RDX
00e9db3e  48895818                MOV qword ptr [RAX + 0x18],RBX
00e9db42  48897020                MOV qword ptr [RAX + 0x20],RSI
00e9db46  48897828                MOV qword ptr [RAX + 0x28],RDI
00e9db4a  488bbc2448010000        MOV RDI,qword ptr [RSP + 0x148]
00e9db52  48897830                MOV qword ptr [RAX + 0x30],RDI
00e9db56  833d83ba3f0100          CMP dword ptr [0x022995e0],0x0
00e9db5d  751a                    JNZ 0x00e9db79
00e9db5f  4c8b842450010000        MOV R8,qword ptr [RSP + 0x150]
00e9db67  4c8b8c2480000000        MOV R9,qword ptr [RSP + 0x80]
00e9db6f  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9db77  eb28                    JMP 0x00e9dba1
00e9db79  e862615dff              CALL 0x00473ce0
00e9db7e  4c8b842450010000        MOV R8,qword ptr [RSP + 0x150]
00e9db86  4d8903                  MOV qword ptr [R11],R8
00e9db89  4c8b8c2480000000        MOV R9,qword ptr [RSP + 0x80]
00e9db91  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e9db95  4c8b942488000000        MOV R10,qword ptr [RSP + 0x88]
00e9db9d  4d895310                MOV qword ptr [R11 + 0x10],R10
00e9dba1  4c894038                MOV qword ptr [RAX + 0x38],R8
00e9dba5  4c894840                MOV qword ptr [RAX + 0x40],R9
00e9dba9  4c895048                MOV qword ptr [RAX + 0x48],R10
00e9dbad  e88ea95aff              CALL 0x00448540
00e9dbb2  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e9dbbb  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e9dbc4  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e9dbcc  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e9dbd4  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e9dbdc  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e9dbe4  488d842410010000        LEA RAX,[RSP + 0x110]
00e9dbec  488d5c2448              LEA RBX,[RSP + 0x48]
00e9dbf1  31c9                    XOR ECX,ECX
00e9dbf3  31ff                    XOR EDI,EDI
00e9dbf5  be02000000              MOV ESI,0x2
00e9dbfa  41b801000000            MOV R8D,0x1
00e9dc00  e87b245bff              CALL 0x00450080
00e9dc05  4885c0                  TEST RAX,RAX
00e9dc08  750c                    JNZ 0x00e9dc16
00e9dc0a  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e9dc0f  31db                    XOR EBX,EBX
00e9dc11  e8ead556ff              CALL 0x0040b200
00e9dc16  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e9dc1e  488b12                  MOV RDX,qword ptr [RDX]
00e9dc21  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e9dc29  488b36                  MOV RSI,qword ptr [RSI]
00e9dc2c  488bbc24e0000000        MOV RDI,qword ptr [RSP + 0xe0]
00e9dc34  488b3f                  MOV RDI,qword ptr [RDI]
00e9dc37  4885d2                  TEST RDX,RDX
00e9dc3a  740d                    JZ 0x00e9dc49
00e9dc3c  4c8b8424e8000000        MOV R8,qword ptr [RSP + 0xe8]
00e9dc44  498b38                  MOV RDI,qword ptr [R8]
00e9dc47  eb03                    JMP 0x00e9dc4c
00e9dc49  4889f2                  MOV RDX,RSI
00e9dc4c  4885d2                  TEST RDX,RDX
00e9dc4f  0f84b9000000            JZ 0x00e9dd0e
00e9dc55  4881ff84270000          CMP RDI,0x2784
00e9dc5c  744b                    JZ 0x00e9dca9
00e9dc5e  6690                    NOP
00e9dc60  4881ff85270000          CMP RDI,0x2785
00e9dc67  7440                    JZ 0x00e9dca9
00e9dc69  4881ff87270000          CMP RDI,0x2787
00e9dc70  7437                    JZ 0x00e9dca9
00e9dc72  4881ff78270000          CMP RDI,0x2778
00e9dc79  742e                    JZ 0x00e9dca9
00e9dc7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9dc80  4881ffa9270000          CMP RDI,0x27a9
00e9dc87  7420                    JZ 0x00e9dca9
00e9dc89  4881ffaa270000          CMP RDI,0x27aa
00e9dc90  7417                    JZ 0x00e9dca9
00e9dc92  4881ff79270000          CMP RDI,0x2779
00e9dc99  740e                    JZ 0x00e9dca9
00e9dc9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9dca0  4881ff86270000          CMP RDI,0x2786
00e9dca7  7530                    JNZ 0x00e9dcd9
00e9dca9  488b1de8463c01          MOV RBX,qword ptr [0x02262398]
00e9dcb0  488d0509160f00          LEA RAX,[0xf8f2c0]
00e9dcb7  4889f9                  MOV RCX,RDI
00e9dcba  e8818857ff              CALL 0x00416540
00e9dcbf  488b08                  MOV RCX,qword ptr [RAX]
00e9dcc2  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e9dcc6  b890010000              MOV EAX,0x190
00e9dccb  bbe9030000              MOV EBX,0x3e9
00e9dcd0  4881c430010000          ADD RSP,0x130
00e9dcd7  5d                      POP RBP
00e9dcd8  c3                      RET
00e9dcd9  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00e9dcde  488b1db3463c01          MOV RBX,qword ptr [0x02262398]
00e9dce5  488d05d4150f00          LEA RAX,[0xf8f2c0]
00e9dcec  4889f9                  MOV RCX,RDI
00e9dcef  e84c8857ff              CALL 0x00416540
00e9dcf4  488b08                  MOV RCX,qword ptr [RAX]
00e9dcf7  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e9dcfb  b8f4010000              MOV EAX,0x1f4
00e9dd00  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e9dd05  4881c430010000          ADD RSP,0x130
00e9dd0c  5d                      POP RBP
00e9dd0d  c3                      RET
00e9dd0e  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9dd16  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e9dd1e  6690                    NOP
00e9dd20  e83bc1e7ff              CALL 0x00d19e60
00e9dd25  84c0                    TEST AL,AL
00e9dd27  746c                    JZ 0x00e9dd95
00e9dd29  833db0b83f0100          CMP dword ptr [0x022995e0],0x0
00e9dd30  741c                    JZ 0x00e9dd4e
00e9dd32  488d05a77c2200          LEA RAX,[0x10c59e0]
00e9dd39  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9dd41  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e9dd49  e8d2ad57ff              CALL 0x00418b20
00e9dd4e  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e9dd56  488b0e                  MOV RCX,qword ptr [RSI]
00e9dd59  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9dd61  48890f                  MOV qword ptr [RDI],RCX
00e9dd64  488d4f08                LEA RCX,[RDI + 0x8]
00e9dd68  4883c608                ADD RSI,0x8
00e9dd6c  4889f8                  MOV RAX,RDI
00e9dd6f  4889cf                  MOV RDI,RCX
00e9dd72  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9dd7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e9dd80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9dd85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9dd8a  e88b685dff              CALL 0x0047461a
00e9dd8f  488b6d00                MOV RBP,qword ptr [RBP]
00e9dd93  eb5e                    JMP 0x00e9ddf3
00e9dd95  833d44b83f0100          CMP dword ptr [0x022995e0],0x0
00e9dd9c  741c                    JZ 0x00e9ddba
00e9dd9e  488d053b7c2200          LEA RAX,[0x10c59e0]
00e9dda5  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e9ddad  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e9ddb5  e866ad57ff              CALL 0x00418b20
00e9ddba  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e9ddc2  488b0e                  MOV RCX,qword ptr [RSI]
00e9ddc5  488bbc24c8000000        MOV RDI,qword ptr [RSP + 0xc8]
00e9ddcd  48890f                  MOV qword ptr [RDI],RCX
00e9ddd0  488d4f08                LEA RCX,[RDI + 0x8]
00e9ddd4  4883c608                ADD RSI,0x8
00e9ddd8  4889f8                  MOV RAX,RDI
00e9dddb  4889cf                  MOV RDI,RCX
00e9ddde  6690                    NOP
00e9dde0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e9dde5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9ddea  e82b685dff              CALL 0x0047461a
00e9ddef  488b6d00                MOV RBP,qword ptr [RBP]
00e9ddf3  4889c3                  MOV RBX,RAX
00e9ddf6  488d05e37b2200          LEA RAX,[0x10c59e0]
00e9ddfd  0f1f00                  NOP dword ptr [RAX]
00e9de00  e8bb1c57ff              CALL 0x0040fac0
00e9de05  4889c3                  MOV RBX,RAX
00e9de08  488d05d17b2200          LEA RAX,[0x10c59e0]
00e9de0f  e84c3e68ff              CALL 0x00521c60
00e9de14  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e9de19  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e9de1e  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e9de26  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e9de2e  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e9de35  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e9de3d  ffd2                    CALL RDX
00e9de3f  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e9de47  488d0592c91600          LEA RAX,[0x100a7e0]
00e9de4e  e82d4557ff              CALL 0x00412380
00e9de53  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e9de58  48894808                MOV qword ptr [RAX + 0x8],RCX
00e9de5c  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e9de61  48894810                MOV qword ptr [RAX + 0x10],RCX
00e9de65  833d74b73f0100          CMP dword ptr [0x022995e0],0x0
00e9de6c  750a                    JNZ 0x00e9de78
00e9de6e  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9de76  eb10                    JMP 0x00e9de88
00e9de78  e8235e5dff              CALL 0x00473ca0
00e9de7d  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e9de85  498913                  MOV qword ptr [R11],RDX
00e9de88  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e9de8d  488910                  MOV qword ptr [RAX],RDX
00e9de90  488d1d098cc500          LEA RBX,[0x1af6aa0]
00e9de97  4889c1                  MOV RCX,RAX
00e9de9a  488d05ff801000          LEA RAX,[0xfa5fa0]
00e9dea1  e8da2057ff              CALL 0x0040ff80
00e9dea6  4885c0                  TEST RAX,RAX
00e9dea9  7439                    JZ 0x00e9dee4
00e9deab  488d0dee8bc500          LEA RCX,[0x1af6aa0]
00e9deb2  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e9deba  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e9debf  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e9dec7  488d0512c01600          LEA RAX,[0x1009ee0]
00e9dece  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e9ded6  e8e51b57ff              CALL 0x0040fac0
00e9dedb  488d0db6d4c500          LEA RCX,[0x1afb398]
00e9dee2  eb37                    JMP 0x00e9df1b
00e9dee4  488d0db58bc500          LEA RCX,[0x1af6aa0]
00e9deeb  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e9def3  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e9def8  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e9df00  488d0579eb1500          LEA RAX,[0xffca80]
00e9df07  488d9c24f0000000        LEA RBX,[RSP + 0xf0]
00e9df0f  e8ac1b57ff              CALL 0x0040fac0
00e9df14  488d0da5d4c500          LEA RCX,[0x1afb3c0]
00e9df1b  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00e9df23  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e9df27  833db2b63f0100          CMP dword ptr [0x022995e0],0x0
00e9df2e  7410                    JZ 0x00e9df40
00e9df30  e88b5d5dff              CALL 0x00473cc0
00e9df35  498903                  MOV qword ptr [R11],RAX
00e9df38  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e9df3c  49897308                MOV qword ptr [R11 + 0x8],RSI
00e9df40  48894248                MOV qword ptr [RDX + 0x48],RAX
00e9df44  b8c8000000              MOV EAX,0xc8
00e9df49  31db                    XOR EBX,EBX
00e9df4b  31c9                    XOR ECX,ECX
00e9df4d  4889df                  MOV RDI,RBX
00e9df50  4881c430010000          ADD RSP,0x130
00e9df57  5d                      POP RBP
00e9df58  c3                      RET
00e9df59  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e9df5e  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e9df63  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e9df68  e8733e5dff              CALL 0x00471de0
00e9df6d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e9df72  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e9df77  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e9df7c  0f1f4000                NOP dword ptr [RAX]
00e9df80  e91bf5ffff              JMP 0x00e9d4a0
