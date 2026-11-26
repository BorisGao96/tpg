// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*SlidingWindowLimiter).Limit
// function_id: FUNC-0xe582e0
// entry: 0xe582e0  body_end(excl): 0xe5856e
// instructions: 133

00e582e0  4c8d6424e8              LEA R12,[RSP + -0x18]
00e582e5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e582e9  0f8644020000            JBE 0x00e58533
00e582ef  55                      PUSH RBP
00e582f0  4889e5                  MOV RBP,RSP
00e582f3  4881ec90000000          SUB RSP,0x90
00e582fa  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e58302  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00e5830a  4889b424c0000000        MOV qword ptr [RSP + 0xc0],RSI
00e58312  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e5831a  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e58322  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e58326  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e58330  4989d1                  MOV R9,RDX
00e58333  48f7ea                  IMUL RDX
00e58336  48c1fa12                SAR RDX,0x12
00e5833a  49c1f93f                SAR R9,0x3f
00e5833e  4c29ca                  SUB RDX,R9
00e58341  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e58346  e8b5ff67ff              CALL 0x004d8300
00e5834b  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e58350  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e58358  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e58360  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e58365  480fbae13f              BT RCX,0x3f
00e5836a  731a                    JNC 0x00e58386
00e5836c  4889ca                  MOV RDX,RCX
00e5836f  48d1e1                  SHL RCX,0x1
00e58372  48c1e91f                SHR RCX,0x1f
00e58376  48be807fb1d70d000000    MOV RSI,0xdd7b17f80
00e58380  488d1c31                LEA RBX,[RCX + RSI*0x1]
00e58384  eb03                    JMP 0x00e58389
00e58386  4889ca                  MOV RDX,RCX
00e58389  4869cbe8030000          IMUL RCX,RBX,0x3e8
00e58390  81e2ffffff3f            AND EDX,0x3fffffff
00e58396  4863d2                  MOVSXD RDX,EDX
00e58399  4889d3                  MOV RBX,RDX
00e5839c  48c1fa3f                SAR RDX,0x3f
00e583a0  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e583aa  4889d6                  MOV RSI,RDX
00e583ad  48f7eb                  IMUL RBX
00e583b0  48c1fa12                SAR RDX,0x12
00e583b4  4829f2                  SUB RDX,RSI
00e583b7  4801d1                  ADD RCX,RDX
00e583ba  48ba0028d3ed7cc7ffff    MOV RDX,-0x3883122cd800
00e583c4  4801d1                  ADD RCX,RDX
00e583c7  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e583cc  488d052d540f00          LEA RAX,[0xf4d800]
00e583d3  e8a89f5bff              CALL 0x00412380
00e583d8  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e583e0  48894808                MOV qword ptr [RAX + 0x8],RCX
00e583e4  833df511440100          CMP dword ptr [0x022995e0],0x0
00e583eb  750a                    JNZ 0x00e583f7
00e583ed  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e583f5  eb10                    JMP 0x00e58407
00e583f7  e8a4b861ff              CALL 0x00473ca0
00e583fc  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e58404  49890b                  MOV qword ptr [R11],RCX
00e58407  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e5840c  488908                  MOV qword ptr [RAX],RCX
00e5840f  488d056a700f00          LEA RAX,[0xf4f480]
00e58416  e8659f5bff              CALL 0x00412380
00e5841b  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e58420  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e58425  e876785bff              CALL 0x0040fca0
00e5842a  488d0dcf220e00          LEA RCX,[0xf3a700]
00e58431  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e58436  48890a                  MOV qword ptr [RDX],RCX
00e58439  833da011440100          CMP dword ptr [0x022995e0],0x0
00e58440  7410                    JZ 0x00e58452
00e58442  e879b861ff              CALL 0x00473cc0
00e58447  498903                  MOV qword ptr [R11],RAX
00e5844a  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e5844e  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e58452  48894208                MOV qword ptr [RDX + 0x8],RAX
00e58456  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e5845e  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00e58462  e839785bff              CALL 0x0040fca0
00e58467  488d0d92220e00          LEA RCX,[0xf3a700]
00e5846e  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e58473  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e58477  833d6211440100          CMP dword ptr [0x022995e0],0x0
00e5847e  6690                    NOP
00e58480  7410                    JZ 0x00e58492
00e58482  e839b861ff              CALL 0x00473cc0
00e58487  498903                  MOV qword ptr [R11],RAX
00e5848a  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e5848e  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e58492  48894218                MOV qword ptr [RDX + 0x18],RAX
00e58496  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e5849b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e584a0  e8fb775bff              CALL 0x0040fca0
00e584a5  488d0d54220e00          LEA RCX,[0xf3a700]
00e584ac  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e584b1  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e584b5  833d2411440100          CMP dword ptr [0x022995e0],0x0
00e584bc  7412                    JZ 0x00e584d0
00e584be  6690                    NOP
00e584c0  e8fbb761ff              CALL 0x00473cc0
00e584c5  498903                  MOV qword ptr [R11],RAX
00e584c8  4c8b6228                MOV R12,qword ptr [RDX + 0x28]
00e584cc  4d896308                MOV qword ptr [R11 + 0x8],R12
00e584d0  48894228                MOV qword ptr [RDX + 0x28],RAX
00e584d4  4c8b9c24a0000000        MOV R11,qword ptr [RSP + 0xa0]
00e584dc  498b4308                MOV RAX,qword ptr [R11 + 0x8]
00e584e0  498b33                  MOV RSI,qword ptr [R11]
00e584e3  48891424                MOV qword ptr [RSP],RDX
00e584e7  48c744240803000000      MOV qword ptr [RSP + 0x8],0x3
00e584f0  48c744241003000000      MOV qword ptr [RSP + 0x10],0x3
00e584f9  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e58501  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e58509  488d3d0885ca00          LEA RDI,[0x1b00a18]
00e58510  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e58515  41b901000000            MOV R9D,0x1
00e5851b  4d89ca                  MOV R10,R9
00e5851e  6690                    NOP
00e58520  e8fb4fb5ff              CALL 0x009ad520
00e58525  e8165cb1ff              CALL 0x0096e140
00e5852a  4881c490000000          ADD RSP,0x90
00e58531  5d                      POP RBP
00e58532  c3                      RET
00e58533  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e58538  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e5853d  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e58542  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e58547  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e5854c  e88f9861ff              CALL 0x00471de0
00e58551  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e58556  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e5855b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e58560  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e58565  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e5856a  e971fdffff              JMP 0x00e582e0
