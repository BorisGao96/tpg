// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).getApiResult
// function_id: FUNC-0xd4cf60
// entry: 0xd4cf60  body_end(excl): 0xd4dd1a
// instructions: 640

00d4cf60  4c8da42448ffffff        LEA R12,[RSP + -0xb8]
00d4cf68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4cf6c  0f866d0d0000            JBE 0x00d4dcdf
00d4cf72  55                      PUSH RBP
00d4cf73  4889e5                  MOV RBP,RSP
00d4cf76  4881ec30010000          SUB RSP,0x130
00d4cf7d  66440fd6bc2428010000    MOVQ qword ptr [RSP + 0x128],XMM15
00d4cf87  4889b42460010000        MOV qword ptr [RSP + 0x160],RSI
00d4cf8f  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d4cf97  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00d4cf9f  4889bc2458010000        MOV qword ptr [RSP + 0x158],RDI
00d4cfa7  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4cfac  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4cfb1  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4cfb6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4cfbf  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4cfc8  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4cfd1  e80aa9ffff              CALL 0x00d478e0
00d4cfd6  4889d9                  MOV RCX,RBX
00d4cfd9  488d3dbfba3e00          LEA RDI,[0x1138a9f]
00d4cfe0  be61000000              MOV ESI,0x61
00d4cfe5  4889c3                  MOV RBX,RAX
00d4cfe8  31c0                    XOR EAX,EAX
00d4cfea  e891c470ff              CALL 0x00459480
00d4cfef  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d4cff7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d4d000  4881f900040000          CMP RCX,0x400
00d4d007  7e1a                    JLE 0x00d4d023
00d4d009  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00d4d011  488d3c11                LEA RDI,[RCX + RDX*0x1]
00d4d015  488dbf00fcffff          LEA RDI,[RDI + -0x400]
00d4d01c  b900040000              MOV ECX,0x400
00d4d021  eb08                    JMP 0x00d4d02b
00d4d023  488bbc2458010000        MOV RDI,qword ptr [RSP + 0x158]
00d4d02b  4885c9                  TEST RCX,RCX
00d4d02e  7425                    JZ 0x00d4d055
00d4d030  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d4d035  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d4d03d  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d4d042  4889bc24f8000000        MOV qword ptr [RSP + 0xf8],RDI
00d4d04a  4883f901                CMP RCX,0x1
00d4d04e  7555                    JNZ 0x00d4d0a5
00d4d050  803f0a                  CMP byte ptr [RDI],0xa
00d4d053  7550                    JNZ 0x00d4d0a5
00d4d055  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4d05a  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4d05f  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4d068  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4d071  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4d07a  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d07f  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d084  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d08c  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d094  31f6                    XOR ESI,ESI
00d4d096  4531c0                  XOR R8D,R8D
00d4d099  4531c9                  XOR R9D,R9D
00d4d09c  4881c430010000          ADD RSP,0x130
00d4d0a3  5d                      POP RBP
00d4d0a4  c3                      RET
00d4d0a5  488d05d4723b00          LEA RAX,[0x1104380]
00d4d0ac  bb14000000              MOV EBX,0x14
00d4d0b1  e86aa4ffff              CALL 0x00d47520
00d4d0b6  488d1d03bd5401          LEA RBX,[0x2298dc0]
00d4d0bd  4889c1                  MOV RCX,RAX
00d4d0c0  488d05e936db00          LEA RAX,[0x1b007b0]
00d4d0c7  e894197fff              CALL 0x0053ea60
00d4d0cc  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d4d0d4  c644243701              MOV byte ptr [RSP + 0x37],0x1
00d4d0d9  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d4d0e1  488b7c2440              MOV RDI,qword ptr [RSP + 0x40]
00d4d0e6  488d350ace3900          LEA RSI,[0x10e9ef7]
00d4d0ed  41b804000000            MOV R8D,0x4
00d4d0f3  e848b1fbff              CALL 0x00d08240
00d4d0f8  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d4d100  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d4d104  488b4938                MOV RCX,qword ptr [RCX + 0x38]
00d4d108  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d4d110  90                      NOP
00d4d111  90                      NOP
00d4d112  bb0c000000              MOV EBX,0xc
00d4d117  488d057fca3a00          LEA RAX,[0x10f9b9d]
00d4d11e  6690                    NOP
00d4d120  e8db419fff              CALL 0x00741300
00d4d125  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4d12d  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4d132  488d05c7062000          LEA RAX,[0xf4d800]
00d4d139  e842526cff              CALL 0x00412380
00d4d13e  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d4d146  48c740080a000000        MOV qword ptr [RAX + 0x8],0xa
00d4d14e  488d0de7aa3a00          LEA RCX,[0x10f7c3c]
00d4d155  488908                  MOV qword ptr [RAX],RCX
00d4d158  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d4d160  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00d4d168  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d4d16d  488d05ecb72e00          LEA RAX,[0x1038960]
00d4d174  e8e7ac6cff              CALL 0x00417e60
00d4d179  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00d4d181  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00d4d189  833d50c4540100          CMP dword ptr [0x022995e0],0x0
00d4d190  750e                    JNZ 0x00d4d1a0
00d4d192  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4d19a  eb1b                    JMP 0x00d4d1b7
00d4d1a0  e81b6b72ff              CALL 0x00473cc0
00d4d1a5  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d4d1ad  49890b                  MOV qword ptr [R11],RCX
00d4d1b0  488b10                  MOV RDX,qword ptr [RAX]
00d4d1b3  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4d1b7  488908                  MOV qword ptr [RAX],RCX
00d4d1ba  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4d1c2  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d4d1c7  e8542b6cff              CALL 0x0040fd20
00d4d1cc  488d1dedd21e00          LEA RBX,[0xf3a4c0]
00d4d1d3  4889c1                  MOV RCX,RAX
00d4d1d6  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d4d1de  6690                    NOP
00d4d1e0  e89bb3fbff              CALL 0x00d08580
00d4d1e5  488b0de4544f01          MOV RCX,qword ptr [0x022426d0]
00d4d1ec  488b15e5544f01          MOV RDX,qword ptr [0x022426d8]
00d4d1f3  48894858                MOV qword ptr [RAX + 0x58],RCX
00d4d1f7  833de2c3540100          CMP dword ptr [0x022995e0],0x0
00d4d1fe  6690                    NOP
00d4d200  7410                    JZ 0x00d4d212
00d4d202  e8b96a72ff              CALL 0x00473cc0
00d4d207  498913                  MOV qword ptr [R11],RDX
00d4d20a  488b4860                MOV RCX,qword ptr [RAX + 0x60]
00d4d20e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4d212  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d4d217  48895060                MOV qword ptr [RAX + 0x60],RDX
00d4d21b  48c78424a800000000000000  MOV qword ptr [RSP + 0xa8],0x0
00d4d227  488d05b2cd2800          LEA RAX,[0xfd9fe0]
00d4d22e  e84d516cff              CALL 0x00412380
00d4d233  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4d23b  488d0d7e85fdff          LEA RCX,[0xd257c0]
00d4d242  488908                  MOV qword ptr [RAX],RCX
00d4d245  488d05b45e2a00          LEA RAX,[0xff3100]
00d4d24c  e82f516cff              CALL 0x00412380
00d4d251  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d4d256  48894808                MOV qword ptr [RAX + 0x8],RCX
00d4d25a  833d7fc3540100          CMP dword ptr [0x022995e0],0x0
00d4d261  750a                    JNZ 0x00d4d26d
00d4d263  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4d26b  eb10                    JMP 0x00d4d27d
00d4d26d  e82e6a72ff              CALL 0x00473ca0
00d4d272  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00d4d27a  498913                  MOV qword ptr [R11],RDX
00d4d27d  488910                  MOV qword ptr [RAX],RDX
00d4d280  48c7401810000000        MOV qword ptr [RAX + 0x18],0x10
00d4d288  488d15a91a3b00          LEA RDX,[0x10fed38]
00d4d28f  48895010                MOV qword ptr [RAX + 0x10],RDX
00d4d293  833d46c3540100          CMP dword ptr [0x022995e0],0x0
00d4d29a  750a                    JNZ 0x00d4d2a6
00d4d29c  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4d2a4  eb18                    JMP 0x00d4d2be
00d4d2a6  e8156a72ff              CALL 0x00473cc0
00d4d2ab  498903                  MOV qword ptr [R11],RAX
00d4d2ae  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00d4d2b6  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00d4d2ba  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4d2be  48894208                MOV qword ptr [RDX + 0x8],RAX
00d4d2c2  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00d4d2ca  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d4d2cf  488b9a90000000          MOV RBX,qword ptr [RDX + 0x90]
00d4d2d6  4c8d4301                LEA R8,[RBX + 0x1]
00d4d2da  488b8a98000000          MOV RCX,qword ptr [RDX + 0x98]
00d4d2e1  488b8288000000          MOV RAX,qword ptr [RDX + 0x88]
00d4d2e8  4c39c1                  CMP RCX,R8
00d4d2eb  7321                    JNC 0x00d4d30e
00d4d2ed  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4d2f2  4c89c3                  MOV RBX,R8
00d4d2f5  bf01000000              MOV EDI,0x1
00d4d2fa  488d351f752300          LEA RSI,[0xf84820]
00d4d301  e8da8370ff              CALL 0x004556e0
00d4d306  4989d8                  MOV R8,RBX
00d4d309  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4d30e  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d4d313  4c89442460              MOV qword ptr [RSP + 0x60],R8
00d4d318  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d4d320  4889da                  MOV RDX,RBX
00d4d323  4829cb                  SUB RBX,RCX
00d4d326  4929d0                  SUB R8,RDX
00d4d329  48c1e203                SHL RDX,0x3
00d4d32d  48c1fb3f                SAR RBX,0x3f
00d4d331  4821d3                  AND RBX,RDX
00d4d334  4801c3                  ADD RBX,RAX
00d4d337  488dbc24a8000000        LEA RDI,[RSP + 0xa8]
00d4d33f  be01000000              MOV ESI,0x1
00d4d344  488d05d5742300          LEA RAX,[0xf84820]
00d4d34b  4c89c1                  MOV RCX,R8
00d4d34e  e80db96cff              CALL 0x00418c60
00d4d353  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d4d358  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d4d35d  48899090000000          MOV qword ptr [RAX + 0x90],RDX
00d4d364  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00d4d369  48899098000000          MOV qword ptr [RAX + 0x98],RDX
00d4d370  833d69c2540100          CMP dword ptr [0x022995e0],0x0
00d4d377  750a                    JNZ 0x00d4d383
00d4d379  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4d381  eb1b                    JMP 0x00d4d39e
00d4d383  e8386972ff              CALL 0x00473cc0
00d4d388  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d4d390  49890b                  MOV qword ptr [R11],RCX
00d4d393  488b9088000000          MOV RDX,qword ptr [RAX + 0x88]
00d4d39a  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4d39e  48898888000000          MOV qword ptr [RAX + 0x88],RCX
00d4d3a5  e8b6d1fbff              CALL 0x00d0a560
00d4d3aa  4885ff                  TEST RDI,RDI
00d4d3ad  0f8489010000            JZ 0x00d4d53c
00d4d3b3  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d4d3b8  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d4d3c0  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d4d3c4  4889f0                  MOV RAX,RSI
00d4d3c7  ffd1                    CALL RCX
00d4d3c9  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4d3d1  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4d3d6  488d05a3202000          LEA RAX,[0xf4f480]
00d4d3dd  0f1f00                  NOP dword ptr [RAX]
00d4d3e0  e89b4f6cff              CALL 0x00412380
00d4d3e5  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d4d3ed  488d0dccd01e00          LEA RCX,[0xf3a4c0]
00d4d3f4  488908                  MOV qword ptr [RAX],RCX
00d4d3f7  488d159285da00          LEA RDX,[0x1af5990]
00d4d3fe  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4d402  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4d407  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d4d40f  e80c296cff              CALL 0x0040fd20
00d4d414  488d0da5d01e00          LEA RCX,[0xf3a4c0]
00d4d41b  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4d423  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4d427  833db2c1540100          CMP dword ptr [0x022995e0],0x0
00d4d42e  7410                    JZ 0x00d4d440
00d4d430  e88b6872ff              CALL 0x00473cc0
00d4d435  498903                  MOV qword ptr [R11],RAX
00d4d438  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4d43c  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4d440  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4d444  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4d44c  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d4d451  e8ca286cff              CALL 0x0040fd20
00d4d456  488d0d63d01e00          LEA RCX,[0xf3a4c0]
00d4d45d  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d4d465  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4d469  833d70c1540100          CMP dword ptr [0x022995e0],0x0
00d4d470  7410                    JZ 0x00d4d482
00d4d472  e8496872ff              CALL 0x00473cc0
00d4d477  498903                  MOV qword ptr [R11],RAX
00d4d47a  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d4d47e  4d894308                MOV qword ptr [R11 + 0x8],R8
00d4d482  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4d486  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d4d48e  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d4d496  4889d1                  MOV RCX,RDX
00d4d499  bf03000000              MOV EDI,0x3
00d4d49e  4889fe                  MOV RSI,RDI
00d4d4a1  e8fae9fcff              CALL 0x00d1bea0
00d4d4a6  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d4d4ab  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d4d4b3  488d0ddfea3b00          LEA RCX,[0x110bf99]
00d4d4ba  bf1a000000              MOV EDI,0x1a
00d4d4bf  90                      NOP
00d4d4c0  e87b9dd0ff              CALL 0x00a57240
00d4d4c5  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4d4ca  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4d4cf  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4d4d8  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d4d4e0  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00d4d4e8  48c7442438b0270000      MOV qword ptr [RSP + 0x38],0x27b0
00d4d4f1  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4d4f6  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4d4fe  4c8b02                  MOV R8,qword ptr [RDX]
00d4d501  41ffd0                  CALL R8
00d4d504  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4d509  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4d511  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d516  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d51b  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d523  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4d52b  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d533  4881c430010000          ADD RSP,0x130
00d4d53a  5d                      POP RBP
00d4d53b  c3                      RET
00d4d53c  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d4d541  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d4d546  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d4d54e  488d056b2f1e00          LEA RAX,[0xf304c0]
00d4d555  e8264e6cff              CALL 0x00412380
00d4d55a  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d4d562  488d0d57b85401          LEA RCX,[0x2298dc0]
00d4d569  488908                  MOV qword ptr [RAX],RCX
00d4d56c  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d4d571  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d4d576  488d3d832f1e00          LEA RDI,[0xf30500]
00d4d57d  4889c6                  MOV RSI,RAX
00d4d580  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d4d588  e873de7cff              CALL 0x0051b400
00d4d58d  4885c0                  TEST RAX,RAX
00d4d590  0f85fe040000            JNZ 0x00d4da94
00d4d596  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00d4d59e  48837e0800              CMP qword ptr [RSI + 0x8],0x0
00d4d5a3  0f84dd020000            JZ 0x00d4d886
00d4d5a9  488b0e                  MOV RCX,qword ptr [RSI]
00d4d5ac  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00d4d5b0  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00d4d5b4  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d4d5b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d4d5c0  4885db                  TEST RBX,RBX
00d4d5c3  0f8447020000            JZ 0x00d4d810
00d4d5c9  4883fb64                CMP RBX,0x64
00d4d5cd  0f84c7010000            JZ 0x00d4d79a
00d4d5d3  4883fb01                CMP RBX,0x1
00d4d5d7  0f8446010000            JZ 0x00d4d723
00d4d5dd  488d059c1e2000          LEA RAX,[0xf4f480]
00d4d5e4  e8974d6cff              CALL 0x00412380
00d4d5e9  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d4d5f1  488d0dc8ce1e00          LEA RCX,[0xf3a4c0]
00d4d5f8  488908                  MOV qword ptr [RAX],RCX
00d4d5fb  488d15ae83da00          LEA RDX,[0x1af59b0]
00d4d602  48895008                MOV qword ptr [RAX + 0x8],RDX
00d4d606  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d4d60b  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4d613  e808276cff              CALL 0x0040fd20
00d4d618  488d0da1ce1e00          LEA RCX,[0xf3a4c0]
00d4d61f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d4d627  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d4d62b  833daebf540100          CMP dword ptr [0x022995e0],0x0
00d4d632  7410                    JZ 0x00d4d644
00d4d634  e8876672ff              CALL 0x00473cc0
00d4d639  498903                  MOV qword ptr [R11],RAX
00d4d63c  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d4d640  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4d644  48894218                MOV qword ptr [RDX + 0x18],RAX
00d4d648  31c0                    XOR EAX,EAX
00d4d64a  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4d652  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4d657  e8a4c170ff              CALL 0x00459800
00d4d65c  0f1f4000                NOP dword ptr [RAX]
00d4d660  e8bb266cff              CALL 0x0040fd20
00d4d665  488d1554ce1e00          LEA RDX,[0xf3a4c0]
00d4d66c  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d4d674  48895120                MOV qword ptr [RCX + 0x20],RDX
00d4d678  833d61bf540100          CMP dword ptr [0x022995e0],0x0
00d4d67f  90                      NOP
00d4d680  7410                    JZ 0x00d4d692
00d4d682  e8396672ff              CALL 0x00473cc0
00d4d687  498903                  MOV qword ptr [R11],RAX
00d4d68a  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d4d68e  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4d692  48894128                MOV qword ptr [RCX + 0x28],RAX
00d4d696  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d4d69e  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d4d6a6  bf03000000              MOV EDI,0x3
00d4d6ab  4889fe                  MOV RSI,RDI
00d4d6ae  e8ede7fcff              CALL 0x00d1bea0
00d4d6b3  c644243601              MOV byte ptr [RSP + 0x36],0x1
00d4d6b8  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4d6bd  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4d6c6  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4d6cf  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4d6d8  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4d6dd  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4d6e5  4c8b02                  MOV R8,qword ptr [RDX]
00d4d6e8  41ffd0                  CALL R8
00d4d6eb  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4d6f0  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4d6f8  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d6fd  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d702  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d70a  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d712  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4d71a  4881c430010000          ADD RSP,0x130
00d4d721  5d                      POP RBP
00d4d722  c3                      RET
00d4d723  c644243601              MOV byte ptr [RSP + 0x36],0x1
00d4d728  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4d72d  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d4d735  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00d4d73d  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4d746  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4d74f  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4d754  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4d75c  488b02                  MOV RAX,qword ptr [RDX]
00d4d75f  90                      NOP
00d4d760  ffd0                    CALL RAX
00d4d762  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4d767  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4d76f  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d774  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d779  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d781  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d789  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4d791  4881c430010000          ADD RSP,0x130
00d4d798  5d                      POP RBP
00d4d799  c3                      RET
00d4d79a  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4d79f  c644243501              MOV byte ptr [RSP + 0x35],0x1
00d4d7a4  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d4d7ac  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00d4d7b4  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4d7bd  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4d7c6  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4d7cb  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4d7d3  488b02                  MOV RAX,qword ptr [RDX]
00d4d7d6  ffd0                    CALL RAX
00d4d7d8  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4d7dd  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4d7e5  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d7ea  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d7ef  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d7f7  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d7ff  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4d807  4881c430010000          ADD RSP,0x130
00d4d80e  5d                      POP RBP
00d4d80f  c3                      RET
00d4d810  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4d815  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4d81a  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d4d822  4889b42420010000        MOV qword ptr [RSP + 0x120],RSI
00d4d82a  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d4d833  48c744243800000000      MOV qword ptr [RSP + 0x38],0x0
00d4d83c  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4d841  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4d849  488b02                  MOV RAX,qword ptr [RDX]
00d4d84c  ffd0                    CALL RAX
00d4d84e  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4d853  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4d85b  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4d860  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4d865  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4d86d  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4d875  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4d87d  4881c430010000          ADD RSP,0x130
00d4d884  5d                      POP RBP
00d4d885  c3                      RET
00d4d886  31c0                    XOR EAX,EAX
00d4d888  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4d890  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d4d895  e826c170ff              CALL 0x004599c0
00d4d89a  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4d8a2  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4d8a7  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d4d8ac  488d058d1c2000          LEA RAX,[0xf4f540]
00d4d8b3  e8c84a6cff              CALL 0x00412380
00d4d8b8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d4d8c0  488d15f9cb1e00          LEA RDX,[0xf3a4c0]
00d4d8c7  488910                  MOV qword ptr [RAX],RDX
00d4d8ca  488d35cf80da00          LEA RSI,[0x1af59a0]
00d4d8d1  48897008                MOV qword ptr [RAX + 0x8],RSI
00d4d8d5  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4d8dd  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4d8e2  31c0                    XOR EAX,EAX
00d4d8e4  e817bf70ff              CALL 0x00459800
00d4d8e9  e832246cff              CALL 0x0040fd20
00d4d8ee  488d15cbcb1e00          LEA RDX,[0xf3a4c0]
00d4d8f5  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00d4d8fd  48895610                MOV qword ptr [RSI + 0x10],RDX
00d4d901  833dd8bc540100          CMP dword ptr [0x022995e0],0x0
00d4d908  7410                    JZ 0x00d4d91a
00d4d90a  e8b16372ff              CALL 0x00473cc0
00d4d90f  498903                  MOV qword ptr [R11],RAX
00d4d912  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d4d916  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4d91a  48894618                MOV qword ptr [RSI + 0x18],RAX
00d4d91e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4d926  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d4d92b  e8f0236cff              CALL 0x0040fd20
00d4d930  488d0d89cb1e00          LEA RCX,[0xf3a4c0]
00d4d937  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00d4d93f  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4d943  833d96bc540100          CMP dword ptr [0x022995e0],0x0
00d4d94a  7410                    JZ 0x00d4d95c
00d4d94c  e86f6372ff              CALL 0x00473cc0
00d4d951  498903                  MOV qword ptr [R11],RAX
00d4d954  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d4d958  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4d95c  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4d960  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d4d968  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4d96d  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d4d972  e849246cff              CALL 0x0040fdc0
00d4d977  488d1562ba1d00          LEA RDX,[0xf293e0]
00d4d97e  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00d4d986  48895130                MOV qword ptr [RCX + 0x30],RDX
00d4d98a  833d4fbc540100          CMP dword ptr [0x022995e0],0x0
00d4d991  7410                    JZ 0x00d4d9a3
00d4d993  e8286372ff              CALL 0x00473cc0
00d4d998  498903                  MOV qword ptr [R11],RAX
00d4d99b  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d4d99f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4d9a3  48894138                MOV qword ptr [RCX + 0x38],RAX
00d4d9a7  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d4d9af  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d4d9b7  bf04000000              MOV EDI,0x4
00d4d9bc  4889fe                  MOV RSI,RDI
00d4d9bf  90                      NOP
00d4d9c0  e8dbe4fcff              CALL 0x00d1bea0
00d4d9c5  e856a8d0ff              CALL 0x00a58220
00d4d9ca  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d4d9d2  488d05a7812b00          LEA RAX,[0x1005b80]
00d4d9d9  e8a2496cff              CALL 0x00412380
00d4d9de  48c7400825000000        MOV qword ptr [RAX + 0x8],0x25
00d4d9e6  488d1578e63c00          LEA RDX,[0x111c065]
00d4d9ed  488910                  MOV qword ptr [RAX],RDX
00d4d9f0  833de9bb540100          CMP dword ptr [0x022995e0],0x0
00d4d9f7  750a                    JNZ 0x00d4da03
00d4d9f9  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4da01  eb10                    JMP 0x00d4da13
00d4da03  e8986272ff              CALL 0x00473ca0
00d4da08  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4da10  49890b                  MOV qword ptr [R11],RCX
00d4da13  48894810                MOV qword ptr [RAX + 0x10],RCX
00d4da17  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4da1c  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4da21  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4da2a  488d0def8ada00          LEA RCX,[0x1af6520]
00d4da31  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d4da39  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4da41  48c7442438b1270000      MOV qword ptr [RSP + 0x38],0x27b1
00d4da4a  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4da4f  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4da57  488b02                  MOV RAX,qword ptr [RDX]
00d4da5a  ffd0                    CALL RAX
00d4da5c  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4da61  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4da69  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4da6e  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4da73  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4da7b  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4da83  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4da8b  4881c430010000          ADD RSP,0x130
00d4da92  5d                      POP RBP
00d4da93  c3                      RET
00d4da94  31c0                    XOR EAX,EAX
00d4da96  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00d4da9e  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d4daa3  e818bf70ff              CALL 0x004599c0
00d4daa8  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d4dab0  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d4dab5  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d4daba  488d057f1a2000          LEA RAX,[0xf4f540]
00d4dac1  e8ba486cff              CALL 0x00412380
00d4dac6  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d4dace  488d15ebc91e00          LEA RDX,[0xf3a4c0]
00d4dad5  488910                  MOV qword ptr [RAX],RDX
00d4dad8  488d35c17eda00          LEA RSI,[0x1af59a0]
00d4dadf  48897008                MOV qword ptr [RAX + 0x8],RSI
00d4dae3  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d4daeb  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d4daf0  31c0                    XOR EAX,EAX
00d4daf2  e809bd70ff              CALL 0x00459800
00d4daf7  e824226cff              CALL 0x0040fd20
00d4dafc  488d15bdc91e00          LEA RDX,[0xf3a4c0]
00d4db03  488bb424b0000000        MOV RSI,qword ptr [RSP + 0xb0]
00d4db0b  48895610                MOV qword ptr [RSI + 0x10],RDX
00d4db0f  833dcaba540100          CMP dword ptr [0x022995e0],0x0
00d4db16  7410                    JZ 0x00d4db28
00d4db18  e8a36172ff              CALL 0x00473cc0
00d4db1d  498903                  MOV qword ptr [R11],RAX
00d4db20  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00d4db24  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d4db28  48894618                MOV qword ptr [RSI + 0x18],RAX
00d4db2c  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00d4db34  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00d4db39  e8e2216cff              CALL 0x0040fd20
00d4db3e  488d0d7bc91e00          LEA RCX,[0xf3a4c0]
00d4db45  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d4db4d  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d4db51  833d88ba540100          CMP dword ptr [0x022995e0],0x0
00d4db58  7410                    JZ 0x00d4db6a
00d4db5a  e8616172ff              CALL 0x00473cc0
00d4db5f  498903                  MOV qword ptr [R11],RAX
00d4db62  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00d4db66  49897308                MOV qword ptr [R11 + 0x8],RSI
00d4db6a  48894228                MOV qword ptr [RDX + 0x28],RAX
00d4db6e  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00d4db76  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00d4db7b  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d4db80  e83b226cff              CALL 0x0040fdc0
00d4db85  488d1554b81d00          LEA RDX,[0xf293e0]
00d4db8c  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00d4db94  48895130                MOV qword ptr [RCX + 0x30],RDX
00d4db98  833d41ba540100          CMP dword ptr [0x022995e0],0x0
00d4db9f  90                      NOP
00d4dba0  7410                    JZ 0x00d4dbb2
00d4dba2  e8196172ff              CALL 0x00473cc0
00d4dba7  498903                  MOV qword ptr [R11],RAX
00d4dbaa  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d4dbae  49895308                MOV qword ptr [R11 + 0x8],RDX
00d4dbb2  48894138                MOV qword ptr [RCX + 0x38],RAX
00d4dbb6  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00d4dbbe  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00d4dbc6  bf04000000              MOV EDI,0x4
00d4dbcb  4889fe                  MOV RSI,RDI
00d4dbce  e8cde2fcff              CALL 0x00d1bea0
00d4dbd3  e848a6d0ff              CALL 0x00a58220
00d4dbd8  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d4dbe0  488d05997f2b00          LEA RAX,[0x1005b80]
00d4dbe7  e894476cff              CALL 0x00412380
00d4dbec  48c7400825000000        MOV qword ptr [RAX + 0x8],0x25
00d4dbf4  488d156ae43c00          LEA RDX,[0x111c065]
00d4dbfb  488910                  MOV qword ptr [RAX],RDX
00d4dbfe  833ddbb9540100          CMP dword ptr [0x022995e0],0x0
00d4dc05  750a                    JNZ 0x00d4dc11
00d4dc07  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4dc0f  eb10                    JMP 0x00d4dc21
00d4dc11  e88a6072ff              CALL 0x00473ca0
00d4dc16  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00d4dc1e  49890b                  MOV qword ptr [R11],RCX
00d4dc21  48894810                MOV qword ptr [RAX + 0x10],RCX
00d4dc25  c644243600              MOV byte ptr [RSP + 0x36],0x0
00d4dc2a  c644243500              MOV byte ptr [RSP + 0x35],0x0
00d4dc2f  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4dc38  488d0de188da00          LEA RCX,[0x1af6520]
00d4dc3f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d4dc47  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d4dc4f  48c7442438b1270000      MOV qword ptr [RSP + 0x38],0x27b1
00d4dc58  c644243700              MOV byte ptr [RSP + 0x37],0x0
00d4dc5d  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d4dc65  488b02                  MOV RAX,qword ptr [RDX]
00d4dc68  ffd0                    CALL RAX
00d4dc6a  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4dc6f  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00d4dc77  0fb6442436              MOVZX EAX,byte ptr [RSP + 0x36]
00d4dc7c  0fb65c2435              MOVZX EBX,byte ptr [RSP + 0x35]
00d4dc81  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00d4dc89  488bbc2420010000        MOV RDI,qword ptr [RSP + 0x120]
00d4dc91  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00d4dc99  4881c430010000          ADD RSP,0x130
00d4dca0  5d                      POP RBP
00d4dca1  c3                      RET
00d4dcdf  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4dce4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4dce9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4dcee  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d4dcf3  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d4dcf8  e8e34072ff              CALL 0x00471de0
00d4dcfd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4dd02  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4dd07  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d4dd0c  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4dd11  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4dd16  e945f2ffff              JMP 0x00d4cf60
