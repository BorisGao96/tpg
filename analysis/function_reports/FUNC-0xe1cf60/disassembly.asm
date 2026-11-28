// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func1
// function_id: FUNC-0xe1cf60
// entry: 0xe1cf60  body_end(excl): 0xe1d72b
// instructions: 395

00e1cf60  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e1cf68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1cf6c  0f869c070000            JBE 0x00e1d70e
00e1cf72  55                      PUSH RBP
00e1cf73  4889e5                  MOV RBP,RSP
00e1cf76  4881ec68010000          SUB RSP,0x168
00e1cf7d  66440fd6bc2460010000    MOVQ qword ptr [RSP + 0x160],XMM15
00e1cf87  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e1cf8f  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e1cf97  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e1cf9c  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1cfa0  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00e1cfa8  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e1cfac  4c89442470              MOV qword ptr [RSP + 0x70],R8
00e1cfb1  4c8b4a18                MOV R9,qword ptr [RDX + 0x18]
00e1cfb5  4c898c24c0000000        MOV qword ptr [RSP + 0xc0],R9
00e1cfbd  4c8b5230                MOV R10,qword ptr [RDX + 0x30]
00e1cfc1  4c899424f8000000        MOV qword ptr [RSP + 0xf8],R10
00e1cfc9  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00e1cfcd  4c899c24e8000000        MOV qword ptr [RSP + 0xe8],R11
00e1cfd5  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e1cfd9  48899424f0000000        MOV qword ptr [RSP + 0xf0],RDX
00e1cfe1  4c8d25483aba00          LEA R12,[0x19c0a30]
00e1cfe8  4c89a42460010000        MOV qword ptr [RSP + 0x160],R12
00e1cff0  c644244f01              MOV byte ptr [RSP + 0x4f],0x1
00e1cff5  488d0d4b992d00          LEA RCX,[0x10f6947]
00e1cffc  bf09000000              MOV EDI,0x9
00e1d001  4c89c0                  MOV RAX,R8
00e1d004  4c89cb                  MOV RBX,R9
00e1d007  e874c0ffff              CALL 0x00e19080
00e1d00c  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e1d014  4889c7                  MOV RDI,RAX
00e1d017  4889de                  MOV RSI,RBX
00e1d01a  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e1d022  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e1d027  e814070000              CALL 0x00e1d740
00e1d02c  84c0                    TEST AL,AL
00e1d02e  0f8413020000            JZ 0x00e1d247
00e1d034  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e1d03c  48c740080f000000        MOV qword ptr [RAX + 0x8],0xf
00e1d044  833d95c5470100          CMP dword ptr [0x022995e0],0x0
00e1d04b  740b                    JZ 0x00e1d058
00e1d04d  488b08                  MOV RCX,qword ptr [RAX]
00e1d050  e84b6c65ff              CALL 0x00473ca0
00e1d055  49890b                  MOV qword ptr [R11],RCX
00e1d058  488d0d06032e00          LEA RCX,[0x10fd365]
00e1d05f  488908                  MOV qword ptr [RAX],RCX
00e1d062  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e1d06a  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e1d072  48894108                MOV qword ptr [RCX + 0x8],RAX
00e1d076  833d63c5470100          CMP dword ptr [0x022995e0],0x0
00e1d07d  750a                    JNZ 0x00e1d089
00e1d07f  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e1d087  eb17                    JMP 0x00e1d0a0
00e1d089  e8326c65ff              CALL 0x00473cc0
00e1d08e  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e1d096  498903                  MOV qword ptr [R11],RAX
00e1d099  488b11                  MOV RDX,qword ptr [RCX]
00e1d09c  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1d0a0  488901                  MOV qword ptr [RCX],RAX
00e1d0a3  e8385d5fff              CALL 0x00412de0
00e1d0a8  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e1d0b0  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1d0b8  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e1d0bd  0f1f00                  NOP dword ptr [RAX]
00e1d0c0  e85ba6efff              CALL 0x00d17720
00e1d0c5  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e1d0cd  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e1d0d5  488d0d0aac2d00          LEA RCX,[0x10f7ce6]
00e1d0dc  bf0a000000              MOV EDI,0xa
00e1d0e1  488d0578f11600          LEA RAX,[0xf8c260]
00e1d0e8  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1d0f0  e86bad5fff              CALL 0x00417e60
00e1d0f5  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e1d0fd  48894808                MOV qword ptr [RAX + 0x8],RCX
00e1d101  833dd8c4470100          CMP dword ptr [0x022995e0],0x0
00e1d108  750a                    JNZ 0x00e1d114
00e1d10a  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e1d112  eb17                    JMP 0x00e1d12b
00e1d114  e8a76b65ff              CALL 0x00473cc0
00e1d119  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e1d121  49890b                  MOV qword ptr [R11],RCX
00e1d124  488b10                  MOV RDX,qword ptr [RAX]
00e1d127  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1d12b  488908                  MOV qword ptr [RAX],RCX
00e1d12e  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e1d133  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1d13b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e1d140  e8dbabefff              CALL 0x00d17d20
00e1d145  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e1d14d  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e1d152  488d0547b51000          LEA RAX,[0xf286a0]
00e1d159  e822525fff              CALL 0x00412380
00e1d15e  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e1d166  488d0d53bc4701          LEA RCX,[0x2298dc0]
00e1d16d  488908                  MOV qword ptr [RAX],RCX
00e1d170  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1d178  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e1d17d  0f1f00                  NOP dword ptr [RAX]
00e1d180  e89babefff              CALL 0x00d17d20
00e1d185  4889d9                  MOV RCX,RBX
00e1d188  4889c3                  MOV RBX,RAX
00e1d18b  31c0                    XOR EAX,EAX
00e1d18d  e82ec863ff              CALL 0x004599c0
00e1d192  488d3dc7b41000          LEA RDI,[0xf28660]
00e1d199  488bb424e0000000        MOV RSI,qword ptr [RSP + 0xe0]
00e1d1a1  e85ae26fff              CALL 0x0051b400
00e1d1a6  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e1d1ae  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e1d1b2  4885d2                  TEST RDX,RDX
00e1d1b5  0f847d000000            JZ 0x00e1d238
00e1d1bb  4c8b01                  MOV R8,qword ptr [RCX]
00e1d1be  486bd270                IMUL RDX,RDX,0x70
00e1d1c2  4e8b4c02a0              MOV R9,qword ptr [RDX + R8*0x1 + -0x60]
00e1d1c7  4a8b5402a8              MOV RDX,qword ptr [RDX + R8*0x1 + -0x58]
00e1d1cc  4d85c9                  TEST R9,R9
00e1d1cf  7456                    JZ 0x00e1d227
00e1d1d1  458b4110                MOV R8D,dword ptr [R9 + 0x10]
00e1d1d5  4181f8b8cd7807          CMP R8D,0x778cdb8
00e1d1dc  7431                    JZ 0x00e1d20f
00e1d1de  6690                    NOP
00e1d1e0  4181f876de990d          CMP R8D,0xd99de76
00e1d1e7  753e                    JNZ 0x00e1d227
00e1d1e9  4c8d05f0cd1000          LEA R8,[0xf29fe0]
00e1d1f0  4d39c1                  CMP R9,R8
00e1d1f3  7532                    JNZ 0x00e1d227
00e1d1f5  4c8b02                  MOV R8,qword ptr [RDX]
00e1d1f8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1d1fc  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00e1d204  31c0                    XOR EAX,EAX
00e1d206  31c9                    XOR ECX,ECX
00e1d208  31db                    XOR EBX,EBX
00e1d20a  e911030000              JMP 0x00e1d520
00e1d20f  488d35aad21100          LEA RSI,[0xf3a4c0]
00e1d216  4939f1                  CMP R9,RSI
00e1d219  750c                    JNZ 0x00e1d227
00e1d21b  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e1d21f  488b12                  MOV RDX,qword ptr [RDX]
00e1d222  e9de020000              JMP 0x00e1d505
00e1d227  488d3592d21100          LEA RSI,[0xf3a4c0]
00e1d22e  4531c0                  XOR R8D,R8D
00e1d231  31d2                    XOR EDX,EDX
00e1d233  e9cd020000              JMP 0x00e1d505
00e1d238  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e1d23d  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e1d245  eb13                    JMP 0x00e1d25a
00e1d247  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e1d24c  e8efc50000              CALL 0x00e29840
00e1d251  4881c468010000          ADD RSP,0x168
00e1d258  5d                      POP RBP
00e1d259  c3                      RET
00e1d25a  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e1d25f  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e1d267  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1d26f  bf08000000              MOV EDI,0x8
00e1d274  488d05e5ef1600          LEA RAX,[0xf8c260]
00e1d27b  488d0d0d842d00          LEA RCX,[0x10f568f]
00e1d282  e8d9ab5fff              CALL 0x00417e60
00e1d287  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e1d28c  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1d290  833d49c3470100          CMP dword ptr [0x022995e0],0x0
00e1d297  750a                    JNZ 0x00e1d2a3
00e1d299  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e1d2a1  eb17                    JMP 0x00e1d2ba
00e1d2a3  e8186a65ff              CALL 0x00473cc0
00e1d2a8  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e1d2b0  49890b                  MOV qword ptr [R11],RCX
00e1d2b3  488b10                  MOV RDX,qword ptr [RAX]
00e1d2b6  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1d2ba  488908                  MOV qword ptr [RAX],RCX
00e1d2bd  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e1d2c2  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1d2ca  e811b2efff              CALL 0x00d184e0
00e1d2cf  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e1d2d7  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e1d2df  488d0deb1b2d00          LEA RCX,[0x10eeed1]
00e1d2e6  bf05000000              MOV EDI,0x5
00e1d2eb  488d056eef1600          LEA RAX,[0xf8c260]
00e1d2f2  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1d2fa  e861ab5fff              CALL 0x00417e60
00e1d2ff  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e1d307  48894808                MOV qword ptr [RAX + 0x8],RCX
00e1d30b  833dcec2470100          CMP dword ptr [0x022995e0],0x0
00e1d312  750c                    JNZ 0x00e1d320
00e1d314  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e1d31c  eb19                    JMP 0x00e1d337
00e1d320  e89b6965ff              CALL 0x00473cc0
00e1d325  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e1d32d  49890b                  MOV qword ptr [R11],RCX
00e1d330  488b10                  MOV RDX,qword ptr [RAX]
00e1d333  49895308                MOV qword ptr [R11 + 0x8],RDX
00e1d337  488908                  MOV qword ptr [RAX],RCX
00e1d33a  488d051fef1600          LEA RAX,[0xf8c260]
00e1d341  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e1d349  e8124970ff              CALL 0x00521c60
00e1d34e  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e1d356  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e1d35b  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e1d360  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e1d367  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e1d36f  ffd2                    CALL RDX
00e1d371  488b88e8000000          MOV RCX,qword ptr [RAX + 0xe8]
00e1d378  4885c9                  TEST RCX,RCX
00e1d37b  7409                    JZ 0x00e1d386
00e1d37d  488b90f0000000          MOV RDX,qword ptr [RAX + 0xf0]
00e1d384  eb0e                    JMP 0x00e1d394
00e1d386  488d0d2334ce00          LEA RCX,[0x1b007b0]
00e1d38d  488d152cba4701          LEA RDX,[0x2298dc0]
00e1d394  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00e1d39c  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e1d3a1  31c0                    XOR EAX,EAX
00e1d3a3  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00e1d3ab  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e1d3b0  e84bc463ff              CALL 0x00459800
00e1d3b5  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e1d3bd  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e1d3c1  488b5250                MOV RDX,qword ptr [RDX + 0x50]
00e1d3c5  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00e1d3cd  4c8b17                  MOV R10,qword ptr [RDI]
00e1d3d0  4c8b5f08                MOV R11,qword ptr [RDI + 0x8]
00e1d3d4  488b7618                MOV RSI,qword ptr [RSI + 0x18]
00e1d3d8  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e1d3e0  31ff                    XOR EDI,EDI
00e1d3e2  4989c0                  MOV R8,RAX
00e1d3e5  4989d9                  MOV R9,RBX
00e1d3e8  4889d0                  MOV RAX,RDX
00e1d3eb  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e1d3f0  4889f2                  MOV RDX,RSI
00e1d3f3  31f6                    XOR ESI,ESI
00e1d3f5  ffd2                    CALL RDX
00e1d3f7  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e1d3ff  488902                  MOV qword ptr [RDX],RAX
00e1d402  833dd7c1470100          CMP dword ptr [0x022995e0],0x0
00e1d409  7410                    JZ 0x00e1d41b
00e1d40b  e8b06865ff              CALL 0x00473cc0
00e1d410  49891b                  MOV qword ptr [R11],RBX
00e1d413  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e1d417  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e1d41b  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e1d41f  488b0a                  MOV RCX,qword ptr [RDX]
00e1d422  4885c9                  TEST RCX,RCX
00e1d425  0f841cfeffff            JZ 0x00e1d247
00e1d42b  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00e1d42f  4889d8                  MOV RAX,RBX
00e1d432  ffd1                    CALL RCX
00e1d434  488d0d4d0a2e00          LEA RCX,[0x10fde88]
00e1d43b  bf10000000              MOV EDI,0x10
00e1d440  e8bb7d6fff              CALL 0x00515200
00e1d445  4885c0                  TEST RAX,RAX
00e1d448  0f8df9fdffff            JGE 0x00e1d247
00e1d44e  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e1d456  488b11                  MOV RDX,qword ptr [RCX]
00e1d459  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00e1d45d  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e1d461  ffd1                    CALL RCX
00e1d463  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e1d46b  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e1d473  488d05a6ee1200          LEA RAX,[0xf4c320]
00e1d47a  e8014f5fff              CALL 0x00412380
00e1d47f  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e1d487  488d0d32d01100          LEA RCX,[0xf3a4c0]
00e1d48e  488908                  MOV qword ptr [RAX],RCX
00e1d491  488d15786bcd00          LEA RDX,[0x1af4010]
00e1d498  48895008                MOV qword ptr [RAX + 0x8],RDX
00e1d49c  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e1d4a4  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e1d4ac  e86f285fff              CALL 0x0040fd20
00e1d4b1  488d0d08d01100          LEA RCX,[0xf3a4c0]
00e1d4b8  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e1d4c0  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e1d4c4  833d15c1470100          CMP dword ptr [0x022995e0],0x0
00e1d4cb  7410                    JZ 0x00e1d4dd
00e1d4cd  e8ee6765ff              CALL 0x00473cc0
00e1d4d2  498903                  MOV qword ptr [R11],RAX
00e1d4d5  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e1d4d9  4d894308                MOV qword ptr [R11 + 0x8],R8
00e1d4dd  48894218                MOV qword ptr [RDX + 0x18],RAX
00e1d4e1  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00e1d4e6  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e1d4ee  4889d1                  MOV RCX,RDX
00e1d4f1  bf02000000              MOV EDI,0x2
00e1d4f6  4889fe                  MOV RSI,RDI
00e1d4f9  e8a2e9efff              CALL 0x00d1bea0
00e1d4fe  6690                    NOP
00e1d500  e942fdffff              JMP 0x00e1d247
00e1d505  4c89c0                  MOV RAX,R8
00e1d508  4889d1                  MOV RCX,RDX
00e1d50b  e94afdffff              JMP 0x00e1d25a
00e1d510  4983c010                ADD R8,0x10
00e1d514  48ffc0                  INC RAX
00e1d517  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1d520  4839d0                  CMP RAX,RDX
00e1d523  0f8d08010000            JGE 0x00e1d631
00e1d529  4d8b08                  MOV R9,qword ptr [R8]
00e1d52c  4d85c9                  TEST R9,R9
00e1d52f  0f84f0000000            JZ 0x00e1d625
00e1d535  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e1d53d  4c898424c8000000        MOV qword ptr [RSP + 0xc8],R8
00e1d545  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e1d549  4d8b5808                MOV R11,qword ptr [R8 + 0x8]
00e1d54d  4181fab8cd7807          CMP R10D,0x778cdb8
00e1d554  7553                    JNZ 0x00e1d5a9
00e1d556  4c8d1563cf1100          LEA R10,[0xf3a4c0]
00e1d55d  0f1f00                  NOP dword ptr [RAX]
00e1d560  4d39d1                  CMP R9,R10
00e1d563  7538                    JNZ 0x00e1d59d
00e1d565  498b3b                  MOV RDI,qword ptr [R11]
00e1d568  498b7308                MOV RSI,qword ptr [R11 + 0x8]
00e1d56c  31c0                    XOR EAX,EAX
00e1d56e  e80dbf63ff              CALL 0x00459480
00e1d573  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1d57b  4c8b8424c8000000        MOV R8,qword ptr [RSP + 0xc8]
00e1d583  4c8d1576f21600          LEA R10,[0xf8c800]
00e1d58a  4889d9                  MOV RCX,RBX
00e1d58d  4889c3                  MOV RBX,RAX
00e1d590  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1d598  e973ffffff              JMP 0x00e1d510
00e1d59d  4c8d155cf21600          LEA R10,[0xf8c800]
00e1d5a4  e967ffffff              JMP 0x00e1d510
00e1d5a9  4181faa495a138          CMP R10D,0x38a195a4
00e1d5b0  7565                    JNZ 0x00e1d617
00e1d5b2  4c8d1547f21600          LEA R10,[0xf8c800]
00e1d5b9  0f1f8000000000          NOP dword ptr [RAX]
00e1d5c0  4d39d1                  CMP R9,R10
00e1d5c3  0f8547ffffff            JNZ 0x00e1d510
00e1d5c9  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e1d5ce  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e1d5d6  488dbc2400010000        LEA RDI,[RSP + 0x100]
00e1d5de  488d7fe0                LEA RDI,[RDI + -0x20]
00e1d5e2  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e1d5e7  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1d5ec  e89a6d65ff              CALL 0x0047438b
00e1d5f1  488b6d00                MOV RBP,qword ptr [RBP]
00e1d5f5  4c89d0                  MOV RAX,R10
00e1d5f8  4c89db                  MOV RBX,R11
00e1d5fb  488d8c2400010000        LEA RCX,[RSP + 0x100]
00e1d603  e8b86b5fff              CALL 0x004141c0
00e1d608  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e1d60d  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e1d615  eb55                    JMP 0x00e1d66c
00e1d617  4c8d15e2f11600          LEA R10,[0xf8c800]
00e1d61e  6690                    NOP
00e1d620  e9ebfeffff              JMP 0x00e1d510
00e1d625  4c8d15d4f11600          LEA R10,[0xf8c800]
00e1d62c  e9dffeffff              JMP 0x00e1d510
00e1d631  488d3588ce1100          LEA RSI,[0xf3a4c0]
00e1d638  4989c8                  MOV R8,RCX
00e1d63b  4889da                  MOV RDX,RBX
00e1d63e  6690                    NOP
00e1d640  e9c0feffff              JMP 0x00e1d505
00e1d645  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e1d64a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e1d652  488d842400010000        LEA RAX,[RSP + 0x100]
00e1d65a  e8016e5fff              CALL 0x00414460
00e1d65f  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e1d664  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e1d66c  4883bc240001000000      CMP qword ptr [RSP + 0x100],0x0
00e1d675  745d                    JZ 0x00e1d6d4
00e1d677  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e1d67f  4c8b02                  MOV R8,qword ptr [RDX]
00e1d682  4d85c0                  TEST R8,R8
00e1d685  7442                    JZ 0x00e1d6c9
00e1d687  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e1d68f  7526                    JNZ 0x00e1d6b7
00e1d691  4c8d0d28ce1100          LEA R9,[0xf3a4c0]
00e1d698  4d39c8                  CMP R8,R9
00e1d69b  7521                    JNZ 0x00e1d6be
00e1d69d  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e1d6a1  488b3a                  MOV RDI,qword ptr [RDX]
00e1d6a4  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e1d6a8  4889cb                  MOV RBX,RCX
00e1d6ab  4889c1                  MOV RCX,RAX
00e1d6ae  31c0                    XOR EAX,EAX
00e1d6b0  e8cbbd63ff              CALL 0x00459480
00e1d6b5  eb8e                    JMP 0x00e1d645
00e1d6b7  4c8d0d02ce1100          LEA R9,[0xf3a4c0]
00e1d6be  4889c3                  MOV RBX,RAX
00e1d6c1  4889c8                  MOV RAX,RCX
00e1d6c4  e97cffffff              JMP 0x00e1d645
00e1d6c9  4889c3                  MOV RBX,RAX
00e1d6cc  4889c8                  MOV RAX,RCX
00e1d6cf  e971ffffff              JMP 0x00e1d645
00e1d6d4  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e1d6dc  4c8b8424c8000000        MOV R8,qword ptr [RSP + 0xc8]
00e1d6e4  4c8d1515f11600          LEA R10,[0xf8c800]
00e1d6eb  4889cb                  MOV RBX,RCX
00e1d6ee  4889c1                  MOV RCX,RAX
00e1d6f1  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e1d6f9  e912feffff              JMP 0x00e1d510
00e1d70e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1d713  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1d718  e8234665ff              CALL 0x00471d40
00e1d71d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1d722  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1d727  e934f8ffff              JMP 0x00e1cf60
