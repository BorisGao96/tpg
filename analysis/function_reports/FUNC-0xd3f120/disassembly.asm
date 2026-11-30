// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).DeleteFile
// function_id: FUNC-0xd3f120
// entry: 0xd3f120  body_end(excl): 0xd3fc56
// instructions: 493

00d3f120  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00d3f128  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d3f12c  0f86e90a0000            JBE 0x00d3fc1b
00d3f132  55                      PUSH RBP
00d3f133  4889e5                  MOV RBP,RSP
00d3f136  4881eca0010000          SUB RSP,0x1a0
00d3f13d  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00d3f145  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00d3f14e  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00d3f156  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00d3f15e  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3f163  48c784242801000000000000  MOV qword ptr [RSP + 0x128],0x0
00d3f16f  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d3f178  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3f181  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3f18a  31c0                    XOR EAX,EAX
00d3f18c  488d1d46723d00          LEA RBX,[0x11163d9]
00d3f193  b921000000              MOV ECX,0x21
00d3f198  e8e3a271ff              CALL 0x00459480
00d3f19d  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d3f1a2  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00d3f1aa  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3f1b2  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3f1ba  e8a1c7fdff              CALL 0x00d1b960
00d3f1bf  4889842410010000        MOV qword ptr [RSP + 0x110],RAX
00d3f1c7  440f11bc2470010000      MOVUPS xmmword ptr [RSP + 0x170],XMM15
00d3f1d0  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00d3f1d9  488d15e0b21f00          LEA RDX,[0xf3a4c0]
00d3f1e0  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00d3f1e8  4c8d05d165db00          LEA R8,[0x1af57c0]
00d3f1ef  4c89842478010000        MOV qword ptr [RSP + 0x178],R8
00d3f1f7  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d3f1fc  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d3f204  e8170b6dff              CALL 0x0040fd20
00d3f209  488d15b0b21f00          LEA RDX,[0xf3a4c0]
00d3f210  4889942480010000        MOV qword ptr [RSP + 0x180],RDX
00d3f218  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00d3f220  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00d3f228  488d9c2470010000        LEA RBX,[RSP + 0x170]
00d3f230  b902000000              MOV ECX,0x2
00d3f235  4889cf                  MOV RDI,RCX
00d3f238  e80357d9ff              CALL 0x00ad4940
00d3f23d  488d05dcee2f00          LEA RAX,[0x103e120]
00d3f244  e837316dff              CALL 0x00412380
00d3f249  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d3f251  90                      NOP
00d3f252  488d1d679b5501          LEA RBX,[0x2298dc0]
00d3f259  488d0d88323b00          LEA RCX,[0x10f24e8]
00d3f260  bf06000000              MOV EDI,0x6
00d3f265  488bb42498000000        MOV RSI,qword ptr [RSP + 0x98]
00d3f26d  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00d3f272  4531c9                  XOR R9D,R9D
00d3f275  4531d2                  XOR R10D,R10D
00d3f278  488d053115dc00          LEA RAX,[0x1b007b0]
00d3f27f  90                      NOP
00d3f280  e8fb16a6ff              CALL 0x007a0980
00d3f285  4885db                  TEST RBX,RBX
00d3f288  0f842f010000            JZ 0x00d3f3bd
00d3f28e  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d3f293  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d3f29b  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3f29f  4889c8                  MOV RAX,RCX
00d3f2a2  ffd2                    CALL RDX
00d3f2a4  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3f2ac  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3f2b1  488d0568d02000          LEA RAX,[0xf4c320]
00d3f2b8  e8c3306dff              CALL 0x00412380
00d3f2bd  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00d3f2c5  488d0df4b11f00          LEA RCX,[0xf3a4c0]
00d3f2cc  488908                  MOV qword ptr [RAX],RCX
00d3f2cf  488d15fa64db00          LEA RDX,[0x1af57d0]
00d3f2d6  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3f2da  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3f2df  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3f2e7  e8340a6dff              CALL 0x0040fd20
00d3f2ec  488d0dcdb11f00          LEA RCX,[0xf3a4c0]
00d3f2f3  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00d3f2fb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3f2ff  833ddaa2550100          CMP dword ptr [0x022995e0],0x0
00d3f306  7410                    JZ 0x00d3f318
00d3f308  e8b34973ff              CALL 0x00473cc0
00d3f30d  498903                  MOV qword ptr [R11],RAX
00d3f310  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3f314  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3f318  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3f31c  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3f324  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3f32c  4889d1                  MOV RCX,RDX
00d3f32f  bf02000000              MOV EDI,0x2
00d3f334  4889fe                  MOV RSI,RDI
00d3f337  e864cbfdff              CALL 0x00d1bea0
00d3f33c  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d3f341  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d3f349  488d0d66de3e00          LEA RCX,[0x112d1b6]
00d3f350  bf36000000              MOV EDI,0x36
00d3f355  e8e67ed1ff              CALL 0x00a57240
00d3f35a  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3f363  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3f36f  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3f377  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3f37f  48c74424483c2a0000      MOV qword ptr [RSP + 0x48],0x2a3c
00d3f388  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3f390  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3f398  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3f3a0  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3f3a8  4889de                  MOV RSI,RBX
00d3f3ab  41b83c2a0000            MOV R8D,0x2a3c
00d3f3b1  4889d3                  MOV RBX,RDX
00d3f3b4  4881c4a0010000          ADD RSP,0x1a0
00d3f3bb  5d                      POP RBP
00d3f3bc  c3                      RET
00d3f3bd  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d3f3c5  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d3f3c9  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d3f3d1  90                      NOP
00d3f3d2  bb0d000000              MOV EBX,0xd
00d3f3d7  488d0506b83b00          LEA RAX,[0x10fabe4]
00d3f3de  6690                    NOP
00d3f3e0  e81b1fa0ff              CALL 0x00741300
00d3f3e5  4889c1                  MOV RCX,RAX
00d3f3e8  4889df                  MOV RDI,RBX
00d3f3eb  488d056e952f00          LEA RAX,[0x1038960]
00d3f3f2  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d3f3fa  e8618a6dff              CALL 0x00417e60
00d3f3ff  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d3f403  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d3f407  48ffc3                  INC RBX
00d3f40a  488b10                  MOV RDX,qword ptr [RAX]
00d3f40d  4839d9                  CMP RCX,RBX
00d3f410  734c                    JNC 0x00d3f45e
00d3f412  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d3f41a  4889d0                  MOV RAX,RDX
00d3f41d  bf01000000              MOV EDI,0x1
00d3f422  488d3597b01f00          LEA RSI,[0xf3a4c0]
00d3f429  e8b26271ff              CALL 0x004556e0
00d3f42e  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00d3f436  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3f43a  833d9fa1550100          CMP dword ptr [0x022995e0],0x0
00d3f441  740f                    JZ 0x00d3f452
00d3f443  e8784873ff              CALL 0x00473cc0
00d3f448  498903                  MOV qword ptr [R11],RAX
00d3f44b  488b0a                  MOV RCX,qword ptr [RDX]
00d3f44e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d3f452  488902                  MOV qword ptr [RDX],RAX
00d3f455  4889c1                  MOV RCX,RAX
00d3f458  4889d0                  MOV RAX,RDX
00d3f45b  4889ca                  MOV RDX,RCX
00d3f45e  48895808                MOV qword ptr [RAX + 0x8],RBX
00d3f462  488d4bff                LEA RCX,[RBX + -0x1]
00d3f466  48c1e104                SHL RCX,0x4
00d3f46a  48c7440a083a000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3a
00d3f473  833d66a1550100          CMP dword ptr [0x022995e0],0x0
00d3f47a  740c                    JZ 0x00d3f488
00d3f47c  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d3f480  e81b4873ff              CALL 0x00473ca0
00d3f485  498933                  MOV qword ptr [R11],RSI
00d3f488  488d35b1053f00          LEA RSI,[0x112fa40]
00d3f48f  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d3f493  90                      NOP
00d3f494  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00d3f49c  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d3f4a4  e8b724a2ff              CALL 0x00761960
00d3f4a9  4885db                  TEST RBX,RBX
00d3f4ac  0f85fe050000            JNZ 0x00d3fab0
00d3f4b2  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d3f4ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d3f4c0  0f84ab030000            JZ 0x00d3f871
00d3f4c6  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d3f4ce  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3f4d2  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3f4d6  8402                    TEST byte ptr [RDX],AL
00d3f4d8  48c784245801000000000000  MOV qword ptr [RSP + 0x158],0x0
00d3f4e4  440f11bc2460010000      MOVUPS xmmword ptr [RSP + 0x160],XMM15
00d3f4ed  488d35cc070000          LEA RSI,[0xd3fcc0]
00d3f4f4  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00d3f4fc  4889942460010000        MOV qword ptr [RSP + 0x160],RDX
00d3f504  48898c2468010000        MOV qword ptr [RSP + 0x168],RCX
00d3f50c  488d8c2458010000        LEA RCX,[RSP + 0x158]
00d3f514  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00d3f51c  c644244701              MOV byte ptr [RSP + 0x47],0x1
00d3f521  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3f525  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3f529  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00d3f531  488d0568652600          LEA RAX,[0xfa5aa0]
00d3f538  e843096dff              CALL 0x0040fe80
00d3f53d  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00d3f545  e8d62574ff              CALL 0x00481b20
00d3f54a  4885ff                  TEST RDI,RDI
00d3f54d  0f8449010000            JZ 0x00d3f69c
00d3f553  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d3f558  4889b424b0000000        MOV qword ptr [RSP + 0xb0],RSI
00d3f560  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3f564  4889f0                  MOV RAX,RSI
00d3f567  ffd1                    CALL RCX
00d3f569  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3f571  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3f576  488d05a3cd2000          LEA RAX,[0xf4c320]
00d3f57d  0f1f00                  NOP dword ptr [RAX]
00d3f580  e8fb2d6dff              CALL 0x00412380
00d3f585  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00d3f58d  488d0d2caf1f00          LEA RCX,[0xf3a4c0]
00d3f594  488908                  MOV qword ptr [RAX],RCX
00d3f597  488d155262db00          LEA RDX,[0x1af57f0]
00d3f59e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3f5a2  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3f5a7  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3f5af  e86c076dff              CALL 0x0040fd20
00d3f5b4  488d0d05af1f00          LEA RCX,[0xf3a4c0]
00d3f5bb  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00d3f5c3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3f5c7  833d12a0550100          CMP dword ptr [0x022995e0],0x0
00d3f5ce  7410                    JZ 0x00d3f5e0
00d3f5d0  e8eb4673ff              CALL 0x00473cc0
00d3f5d5  498903                  MOV qword ptr [R11],RAX
00d3f5d8  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3f5dc  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3f5e0  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3f5e4  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3f5ec  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3f5f4  4889d1                  MOV RCX,RDX
00d3f5f7  bf02000000              MOV EDI,0x2
00d3f5fc  4889fe                  MOV RSI,RDI
00d3f5ff  90                      NOP
00d3f600  e89bc8fdff              CALL 0x00d1bea0
00d3f605  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d3f60a  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d3f612  488d0d80653e00          LEA RCX,[0x1125b99]
00d3f619  bf2d000000              MOV EDI,0x2d
00d3f61e  6690                    NOP
00d3f620  e81b7cd1ff              CALL 0x00a57240
00d3f625  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3f62e  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3f63a  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3f642  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3f64a  48c74424483e2a0000      MOV qword ptr [RSP + 0x48],0x2a3e
00d3f653  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3f658  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d3f660  4c8b02                  MOV R8,qword ptr [RDX]
00d3f663  41ffd0                  CALL R8
00d3f666  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3f66b  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3f673  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3f67b  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3f683  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3f68b  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3f693  4881c4a0010000          ADD RSP,0x1a0
00d3f69a  5d                      POP RBP
00d3f69b  c3                      RET
00d3f69c  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d3f6a4  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00d3f6a9  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d3f6b1  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d3f6b5  e8a66fa7ff              CALL 0x007b6660
00d3f6ba  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3f6c2  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3f6c7  488d05b2fd2000          LEA RAX,[0xf4f480]
00d3f6ce  e8ad2c6dff              CALL 0x00412380
00d3f6d3  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00d3f6db  488d0ddead1f00          LEA RCX,[0xf3a4c0]
00d3f6e2  488908                  MOV qword ptr [RAX],RCX
00d3f6e5  488d151461db00          LEA RDX,[0x1af5800]
00d3f6ec  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3f6f0  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3f6f5  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3f6fd  0f1f00                  NOP dword ptr [RAX]
00d3f700  e81b066dff              CALL 0x0040fd20
00d3f705  488d0db4ad1f00          LEA RCX,[0xf3a4c0]
00d3f70c  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00d3f714  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3f718  833dc19e550100          CMP dword ptr [0x022995e0],0x0
00d3f71f  90                      NOP
00d3f720  7410                    JZ 0x00d3f732
00d3f722  e8994573ff              CALL 0x00473cc0
00d3f727  498903                  MOV qword ptr [R11],RAX
00d3f72a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d3f72e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d3f732  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3f736  31c0                    XOR EAX,EAX
00d3f738  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00d3f740  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d3f745  e8b6a071ff              CALL 0x00459800
00d3f74a  e8d1056dff              CALL 0x0040fd20
00d3f74f  488d156aad1f00          LEA RDX,[0xf3a4c0]
00d3f756  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00d3f75e  48895120                MOV qword ptr [RCX + 0x20],RDX
00d3f762  833d779e550100          CMP dword ptr [0x022995e0],0x0
00d3f769  7410                    JZ 0x00d3f77b
00d3f76b  e8504573ff              CALL 0x00473cc0
00d3f770  498903                  MOV qword ptr [R11],RAX
00d3f773  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d3f777  49895308                MOV qword ptr [R11 + 0x8],RDX
00d3f77b  48894128                MOV qword ptr [RCX + 0x28],RAX
00d3f77f  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3f787  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3f78f  bf03000000              MOV EDI,0x3
00d3f794  4889fe                  MOV RSI,RDI
00d3f797  e804c7fdff              CALL 0x00d1bea0
00d3f79c  0f1f4000                NOP dword ptr [RAX]
00d3f7a0  e87b8ad1ff              CALL 0x00a58220
00d3f7a5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d3f7ad  488d05cc632c00          LEA RAX,[0x1005b80]
00d3f7b4  e8c72b6dff              CALL 0x00412380
00d3f7b9  48c7400832000000        MOV qword ptr [RAX + 0x8],0x32
00d3f7c1  488d1559a93e00          LEA RDX,[0x112a121]
00d3f7c8  488910                  MOV qword ptr [RAX],RDX
00d3f7cb  833d0e9e550100          CMP dword ptr [0x022995e0],0x0
00d3f7d2  750c                    JNZ 0x00d3f7e0
00d3f7d4  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d3f7dc  eb12                    JMP 0x00d3f7f0
00d3f7e0  e8bb4473ff              CALL 0x00473ca0
00d3f7e5  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d3f7ed  49890b                  MOV qword ptr [R11],RCX
00d3f7f0  48894810                MOV qword ptr [RAX + 0x10],RCX
00d3f7f4  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3f7fd  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3f809  488d0d106ddb00          LEA RCX,[0x1af6520]
00d3f810  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d3f818  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d3f820  48c74424483e2a0000      MOV qword ptr [RSP + 0x48],0x2a3e
00d3f829  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3f82e  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00d3f836  488b02                  MOV RAX,qword ptr [RDX]
00d3f839  ffd0                    CALL RAX
00d3f83b  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3f840  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3f848  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3f850  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3f858  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3f860  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3f868  4881c4a0010000          ADD RSP,0x1a0
00d3f86f  5d                      POP RBP
00d3f870  c3                      RET
00d3f871  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3f875  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00d3f879  8402                    TEST byte ptr [RDX],AL
00d3f87b  48c784244001000000000000  MOV qword ptr [RSP + 0x140],0x0
00d3f887  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00d3f890  488d35c9030000          LEA RSI,[0xd3fc60]
00d3f897  4889b42440010000        MOV qword ptr [RSP + 0x140],RSI
00d3f89f  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d3f8a7  48898c2450010000        MOV qword ptr [RSP + 0x150],RCX
00d3f8af  488d8c2440010000        LEA RCX,[RSP + 0x140]
00d3f8b7  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00d3f8bf  c644244702              MOV byte ptr [RSP + 0x47],0x2
00d3f8c4  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d3f8c8  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d3f8cc  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d3f8d4  488d05c5612600          LEA RAX,[0xfa5aa0]
00d3f8db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d3f8e0  e89b056dff              CALL 0x0040fe80
00d3f8e5  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d3f8ed  e82e2274ff              CALL 0x00481b20
00d3f8f2  4885ff                  TEST RDI,RDI
00d3f8f5  0f8443010000            JZ 0x00d3fa3e
00d3f8fb  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d3f900  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00d3f908  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00d3f90c  4889f0                  MOV RAX,RSI
00d3f90f  ffd1                    CALL RCX
00d3f911  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3f919  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3f91e  488d05fbc92000          LEA RAX,[0xf4c320]
00d3f925  e8562a6dff              CALL 0x00412380
00d3f92a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d3f932  488d0d87ab1f00          LEA RCX,[0xf3a4c0]
00d3f939  488908                  MOV qword ptr [RAX],RCX
00d3f93c  488d15ad5edb00          LEA RDX,[0x1af57f0]
00d3f943  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3f947  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3f94c  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3f954  e8c7036dff              CALL 0x0040fd20
00d3f959  488d0d60ab1f00          LEA RCX,[0xf3a4c0]
00d3f960  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00d3f968  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3f96c  833d6d9c550100          CMP dword ptr [0x022995e0],0x0
00d3f973  7410                    JZ 0x00d3f985
00d3f975  e8464373ff              CALL 0x00473cc0
00d3f97a  498903                  MOV qword ptr [R11],RAX
00d3f97d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3f981  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3f985  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3f989  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3f991  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3f999  4889d1                  MOV RCX,RDX
00d3f99c  bf02000000              MOV EDI,0x2
00d3f9a1  4889fe                  MOV RSI,RDI
00d3f9a4  e8f7c4fdff              CALL 0x00d1bea0
00d3f9a9  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3f9ae  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3f9b6  488d0ddc613e00          LEA RCX,[0x1125b99]
00d3f9bd  bf2d000000              MOV EDI,0x2d
00d3f9c2  e87978d1ff              CALL 0x00a57240
00d3f9c7  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3f9d0  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3f9dc  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3f9e4  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3f9ec  48c74424483e2a0000      MOV qword ptr [RSP + 0x48],0x2a3e
00d3f9f5  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3f9fa  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d3fa02  4c8b02                  MOV R8,qword ptr [RDX]
00d3fa05  41ffd0                  CALL R8
00d3fa08  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3fa0d  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3fa15  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3fa1d  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3fa25  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3fa2d  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3fa35  4881c4a0010000          ADD RSP,0x1a0
00d3fa3c  5d                      POP RBP
00d3fa3d  c3                      RET
00d3fa3e  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00d3fa46  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00d3fa4e  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00d3fa56  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d3fa5f  48c744244800000000      MOV qword ptr [RSP + 0x48],0x0
00d3fa68  c644244700              MOV byte ptr [RSP + 0x47],0x0
00d3fa6d  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d3fa75  488b02                  MOV RAX,qword ptr [RDX]
00d3fa78  ffd0                    CALL RAX
00d3fa7a  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00d3fa7f  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3fa87  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3fa8f  488b9c2430010000        MOV RBX,qword ptr [RSP + 0x130]
00d3fa97  488bb42420010000        MOV RSI,qword ptr [RSP + 0x120]
00d3fa9f  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3faa7  4881c4a0010000          ADD RSP,0x1a0
00d3faae  5d                      POP RBP
00d3faaf  c3                      RET
00d3fab0  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d3fab5  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00d3fabd  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00d3fac1  4889c8                  MOV RAX,RCX
00d3fac4  ffd2                    CALL RDX
00d3fac6  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00d3face  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d3fad3  488d0546c82000          LEA RAX,[0xf4c320]
00d3fada  e8a1286dff              CALL 0x00412380
00d3fadf  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d3fae7  488d0dd2a91f00          LEA RCX,[0xf3a4c0]
00d3faee  488908                  MOV qword ptr [RAX],RCX
00d3faf1  488d15e85cdb00          LEA RDX,[0x1af57e0]
00d3faf8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3fafc  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d3fb01  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00d3fb09  e812026dff              CALL 0x0040fd20
00d3fb0e  488d0daba91f00          LEA RCX,[0xf3a4c0]
00d3fb15  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d3fb1d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d3fb21  833db89a550100          CMP dword ptr [0x022995e0],0x0
00d3fb28  7410                    JZ 0x00d3fb3a
00d3fb2a  e8914173ff              CALL 0x00473cc0
00d3fb2f  498903                  MOV qword ptr [R11],RAX
00d3fb32  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d3fb36  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3fb3a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3fb3e  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00d3fb46  488b9c24c0010000        MOV RBX,qword ptr [RSP + 0x1c0]
00d3fb4e  4889d1                  MOV RCX,RDX
00d3fb51  bf02000000              MOV EDI,0x2
00d3fb56  4889fe                  MOV RSI,RDI
00d3fb59  e842c3fdff              CALL 0x00d1bea0
00d3fb5e  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00d3fb63  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00d3fb6b  488d0d5cc73e00          LEA RCX,[0x112c2ce]
00d3fb72  bf35000000              MOV EDI,0x35
00d3fb77  e8c476d1ff              CALL 0x00a57240
00d3fb7c  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d3fb85  48c784243801000000000000  MOV qword ptr [RSP + 0x138],0x0
00d3fb91  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00d3fb99  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00d3fba1  48c74424483d2a0000      MOV qword ptr [RSP + 0x48],0x2a3d
00d3fbaa  488bbc2418010000        MOV RDI,qword ptr [RSP + 0x118]
00d3fbb2  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00d3fbba  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00d3fbc2  488b842428010000        MOV RAX,qword ptr [RSP + 0x128]
00d3fbca  4889de                  MOV RSI,RBX
00d3fbcd  41b83d2a0000            MOV R8D,0x2a3d
00d3fbd3  4889d3                  MOV RBX,RDX
00d3fbd6  4881c4a0010000          ADD RSP,0x1a0
00d3fbdd  5d                      POP RBP
00d3fbde  c3                      RET
00d3fc1b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3fc20  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3fc25  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d3fc2a  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d3fc2f  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d3fc34  e8a72173ff              CALL 0x00471de0
00d3fc39  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3fc3e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3fc43  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3fc48  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3fc4d  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d3fc52  e9c9f4ffff              JMP 0x00d3f120
