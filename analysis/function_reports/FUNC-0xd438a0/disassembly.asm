// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/robot_repo::app/internal/web/repository/api_repo/robot_repo.(*repo).SendMessage
// function_id: FUNC-0xd438a0
// entry: 0xd438a0  body_end(excl): 0xd44225
// instructions: 468

00d438a0  4c8da42438ffffff        LEA R12,[RSP + -0xc8]
00d438a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d438ac  0f8610090000            JBE 0x00d441c2
00d438b2  55                      PUSH RBP
00d438b3  4889e5                  MOV RBP,RSP
00d438b6  4881ec40010000          SUB RSP,0x140
00d438bd  66440fd6bc2438010000    MOVQ qword ptr [RSP + 0x138],XMM15
00d438c7  4c89942488010000        MOV qword ptr [RSP + 0x188],R10
00d438cf  4c899c2490010000        MOV qword ptr [RSP + 0x190],R11
00d438d7  4889b42470010000        MOV qword ptr [RSP + 0x170],RSI
00d438df  4c898c2480010000        MOV qword ptr [RSP + 0x180],R9
00d438e7  4c89842478010000        MOV qword ptr [RSP + 0x178],R8
00d438ef  4889bc2468010000        MOV qword ptr [RSP + 0x168],RDI
00d438f7  c644244600              MOV byte ptr [RSP + 0x46],0x0
00d438fc  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d43905  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d4390e  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d43917  488d15a26b1f00          LEA RDX,[0xf3a4c0]
00d4391e  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00d43926  4c8d25b31fdb00          LEA R12,[0x1af58e0]
00d4392d  4c89a42420010000        MOV qword ptr [RSP + 0x120],R12
00d43935  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00d4393d  4c8d25ac1fdb00          LEA R12,[0x1af58f0]
00d43944  4c89a42430010000        MOV qword ptr [RSP + 0x130],R12
00d4394c  488d05a72a3d00          LEA RAX,[0x11163fa]
00d43953  bb21000000              MOV EBX,0x21
00d43958  488d8c2418010000        LEA RCX,[RSP + 0x118]
00d43960  bf02000000              MOV EDI,0x2
00d43965  4889fe                  MOV RSI,RDI
00d43968  e853c87bff              CALL 0x005001c0
00d4396d  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d43975  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d4397a  488b15dff75101          MOV RDX,qword ptr [0x02263160]
00d43981  4c8b05e0f75101          MOV R8,qword ptr [0x02263168]
00d43988  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d4398c  4c89c0                  MOV RAX,R8
00d4398f  ffd2                    CALL RDX
00d43991  88442447                MOV byte ptr [RSP + 0x47],AL
00d43995  488d05c4142d00          LEA RAX,[0x1014e60]
00d4399c  0f1f4000                NOP dword ptr [RAX]
00d439a0  e8dbe96cff              CALL 0x00412380
00d439a5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d439ad  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00d439b5  488d15a36b3a00          LEA RDX,[0x10ea55f]
00d439bc  488910                  MOV qword ptr [RAX],RDX
00d439bf  488d053a9e2000          LEA RAX,[0xf4d800]
00d439c6  e8b5e96cff              CALL 0x00412380
00d439cb  0fb6542447              MOVZX EDX,byte ptr [RSP + 0x47]
00d439d0  0fb6d2                  MOVZX EDX,DL
00d439d3  4885d2                  TEST RDX,RDX
00d439d6  488b942490010000        MOV RDX,qword ptr [RSP + 0x190]
00d439de  41b810000000            MOV R8D,0x10
00d439e4  490f45d0                CMOVNZ RDX,R8
00d439e8  48895008                MOV qword ptr [RAX + 0x8],RDX
00d439ec  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00d439f4  4c8d052db33b00          LEA R8,[0x10fed28]
00d439fb  490f45d0                CMOVNZ RDX,R8
00d439ff  833dda5b550100          CMP dword ptr [0x022995e0],0x0
00d43a06  7408                    JZ 0x00d43a10
00d43a08  e8930273ff              CALL 0x00473ca0
00d43a0d  498913                  MOV qword ptr [R11],RDX
00d43a10  488910                  MOV qword ptr [RAX],RDX
00d43a13  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d43a1b  48c7411801000000        MOV qword ptr [RCX + 0x18],0x1
00d43a23  48c7412001000000        MOV qword ptr [RCX + 0x20],0x1
00d43a2b  833dae5b550100          CMP dword ptr [0x022995e0],0x0
00d43a32  7410                    JZ 0x00d43a44
00d43a34  e8870273ff              CALL 0x00473cc0
00d43a39  498903                  MOV qword ptr [R11],RAX
00d43a3c  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d43a40  49895308                MOV qword ptr [R11 + 0x8],RDX
00d43a44  48894110                MOV qword ptr [RCX + 0x10],RAX
00d43a48  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d43a51  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d43a5a  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00d43a62  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00d43a6a  e8b1c26cff              CALL 0x0040fd20
00d43a6f  488d0d4a6a1f00          LEA RCX,[0xf3a4c0]
00d43a76  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d43a7e  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d43a86  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00d43a8e  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00d43a96  e885c26cff              CALL 0x0040fd20
00d43a9b  488d0d1e6a1f00          LEA RCX,[0xf3a4c0]
00d43aa2  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d43aaa  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d43ab2  488d05e3473f00          LEA RAX,[0x113829c]
00d43ab9  bb5a000000              MOV EBX,0x5a
00d43abe  bf02000000              MOV EDI,0x2
00d43ac3  4889fe                  MOV RSI,RDI
00d43ac6  488d8c2418010000        LEA RCX,[RSP + 0x118]
00d43ace  e8edc67bff              CALL 0x005001c0
00d43ad3  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d43adb  48895930                MOV qword ptr [RCX + 0x30],RBX
00d43adf  833dfa5a550100          CMP dword ptr [0x022995e0],0x0
00d43ae6  7410                    JZ 0x00d43af8
00d43ae8  e8d30173ff              CALL 0x00473cc0
00d43aed  498903                  MOV qword ptr [R11],RAX
00d43af0  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d43af4  49895308                MOV qword ptr [R11 + 0x8],RDX
00d43af8  48894128                MOV qword ptr [RCX + 0x28],RAX
00d43afc  488d059d971d00          LEA RAX,[0xf1d2a0]
00d43b03  4889cb                  MOV RBX,RCX
00d43b06  e855e17dff              CALL 0x00521c60
00d43b0b  4885ff                  TEST RDI,RDI
00d43b0e  0f8596020000            JNZ 0x00d43daa
00d43b14  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d43b1c  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d43b21  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d43b26  90                      NOP
00d43b27  488d05726d2c00          LEA RAX,[0x100a8a0]
00d43b2e  e84de86cff              CALL 0x00412380
00d43b33  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d43b38  48894808                MOV qword ptr [RAX + 0x8],RCX
00d43b3c  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00d43b41  48894810                MOV qword ptr [RAX + 0x10],RCX
00d43b45  833d945a550100          CMP dword ptr [0x022995e0],0x0
00d43b4c  750a                    JNZ 0x00d43b58
00d43b4e  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d43b56  eb10                    JMP 0x00d43b68
00d43b58  e8430173ff              CALL 0x00473ca0
00d43b5d  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d43b65  498913                  MOV qword ptr [R11],RDX
00d43b68  488910                  MOV qword ptr [RAX],RDX
00d43b6b  48c7401800000000        MOV qword ptr [RAX + 0x18],0x0
00d43b73  48c74020ffffffff        MOV qword ptr [RAX + 0x20],-0x1
00d43b7b  90                      NOP
00d43b7c  488d1d3d525501          LEA RBX,[0x2298dc0]
00d43b83  488d0d6d633a00          LEA RCX,[0x10e9ef7]
00d43b8a  bf04000000              MOV EDI,0x4
00d43b8f  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00d43b97  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00d43b9c  4c8d0ddd2edb00          LEA R9,[0x1af6a80]
00d43ba3  4989c2                  MOV R10,RAX
00d43ba6  488d0503ccdb00          LEA RAX,[0x1b007b0]
00d43bad  e8cecda5ff              CALL 0x007a0980
00d43bb2  4885db                  TEST RBX,RBX
00d43bb5  0f85cb010000            JNZ 0x00d43d86
00d43bbb  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00d43bc3  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d43bcb  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d43bd0  488b4838                MOV RCX,qword ptr [RAX + 0x38]
00d43bd4  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00d43bdc  90                      NOP
00d43bdd  bb0d000000              MOV EBX,0xd
00d43be2  488d05fb6f3b00          LEA RAX,[0x10fabe4]
00d43be9  e812d79fff              CALL 0x00741300
00d43bee  4889c1                  MOV RCX,RAX
00d43bf1  4889df                  MOV RDI,RBX
00d43bf4  488d05654d2f00          LEA RAX,[0x1038960]
00d43bfb  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d43c03  e858426dff              CALL 0x00417e60
00d43c08  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d43c0c  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d43c10  48ffc3                  INC RBX
00d43c13  488b10                  MOV RDX,qword ptr [RAX]
00d43c16  4839d9                  CMP RCX,RBX
00d43c19  734c                    JNC 0x00d43c67
00d43c1b  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d43c23  4889d0                  MOV RAX,RDX
00d43c26  bf01000000              MOV EDI,0x1
00d43c2b  488d358e681f00          LEA RSI,[0xf3a4c0]
00d43c32  e8a91a71ff              CALL 0x004556e0
00d43c37  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00d43c3f  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d43c43  833d9659550100          CMP dword ptr [0x022995e0],0x0
00d43c4a  740f                    JZ 0x00d43c5b
00d43c4c  e86f0073ff              CALL 0x00473cc0
00d43c51  498903                  MOV qword ptr [R11],RAX
00d43c54  488b0a                  MOV RCX,qword ptr [RDX]
00d43c57  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d43c5b  488902                  MOV qword ptr [RDX],RAX
00d43c5e  4889c1                  MOV RCX,RAX
00d43c61  4889d0                  MOV RAX,RDX
00d43c64  4889ca                  MOV RDX,RCX
00d43c67  48895808                MOV qword ptr [RAX + 0x8],RBX
00d43c6b  488d4bff                LEA RCX,[RBX + -0x1]
00d43c6f  48c1e104                SHL RCX,0x4
00d43c73  48c7440a083e000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x3e
00d43c7c  833d5d59550100          CMP dword ptr [0x022995e0],0x0
00d43c83  740c                    JZ 0x00d43c91
00d43c85  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d43c89  e8120073ff              CALL 0x00473ca0
00d43c8e  498933                  MOV qword ptr [R11],RSI
00d43c91  488d35d9e03e00          LEA RSI,[0x1131d71]
00d43c98  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d43c9c  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00d43ca4  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d43ca8  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00d43cb0  488d05e65e3b00          LEA RAX,[0x10f9b9d]
00d43cb7  bb0c000000              MOV EBX,0xc
00d43cbc  0f1f4000                NOP dword ptr [RAX]
00d43cc0  e83bd69fff              CALL 0x00741300
00d43cc5  4889c1                  MOV RCX,RAX
00d43cc8  4889df                  MOV RDI,RBX
00d43ccb  488d058e4c2f00          LEA RAX,[0x1038960]
00d43cd2  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00d43cda  e881416dff              CALL 0x00417e60
00d43cdf  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d43ce3  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d43ce7  48ffc3                  INC RBX
00d43cea  488b10                  MOV RDX,qword ptr [RAX]
00d43ced  4839d9                  CMP RCX,RBX
00d43cf0  734c                    JNC 0x00d43d3e
00d43cf2  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d43cfa  4889d0                  MOV RAX,RDX
00d43cfd  bf01000000              MOV EDI,0x1
00d43d02  488d35b7671f00          LEA RSI,[0xf3a4c0]
00d43d09  e8d21971ff              CALL 0x004556e0
00d43d0e  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d43d16  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d43d1a  833dbf58550100          CMP dword ptr [0x022995e0],0x0
00d43d21  740f                    JZ 0x00d43d32
00d43d23  e898ff72ff              CALL 0x00473cc0
00d43d28  498903                  MOV qword ptr [R11],RAX
00d43d2b  488b0a                  MOV RCX,qword ptr [RDX]
00d43d2e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d43d32  488902                  MOV qword ptr [RDX],RAX
00d43d35  4889c1                  MOV RCX,RAX
00d43d38  4889d0                  MOV RAX,RDX
00d43d3b  4889ca                  MOV RDX,RCX
00d43d3e  48895808                MOV qword ptr [RAX + 0x8],RBX
00d43d42  488d4bff                LEA RCX,[RBX + -0x1]
00d43d46  48c1e104                SHL RCX,0x4
00d43d4a  48c7440a0810000000      MOV qword ptr [RDX + RCX*0x1 + 0x8],0x10
00d43d53  833d8658550100          CMP dword ptr [0x022995e0],0x0
00d43d5a  740c                    JZ 0x00d43d68
00d43d5c  488b340a                MOV RSI,qword ptr [RDX + RCX*0x1]
00d43d60  e83bff72ff              CALL 0x00473ca0
00d43d65  498933                  MOV qword ptr [R11],RSI
00d43d68  488d3519a43b00          LEA RSI,[0x10fe188]
00d43d6f  4889340a                MOV qword ptr [RDX + RCX*0x1],RSI
00d43d73  31c0                    XOR EAX,EAX
00d43d75  31c9                    XOR ECX,ECX
00d43d77  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00d43d7c  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d43d84  eb5c                    JMP 0x00d43de2
00d43d86  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00d43d8e  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00d43d96  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d43d9e  4889cb                  MOV RBX,RCX
00d43da1  4881c440010000          ADD RSP,0x140
00d43da8  5d                      POP RBP
00d43da9  c3                      RET
00d43daa  4889bc24e0000000        MOV qword ptr [RSP + 0xe0],RDI
00d43db2  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00d43dba  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d43dc2  4889f3                  MOV RBX,RSI
00d43dc5  4881c440010000          ADD RSP,0x140
00d43dcc  5d                      POP RBP
00d43dcd  c3                      RET
00d43dce  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00d43dd3  48ffc6                  INC RSI
00d43dd6  4889da                  MOV RDX,RBX
00d43dd9  4889cb                  MOV RBX,RCX
00d43ddc  4889c1                  MOV RCX,RAX
00d43ddf  4889f0                  MOV RAX,RSI
00d43de2  4883f803                CMP RAX,0x3
00d43de6  7d2e                    JGE 0x00d43e16
00d43de8  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d43ded  488b057cd94f01          MOV RAX,qword ptr [0x02241770]
00d43df4  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00d43dfc  0f1f4000                NOP dword ptr [RAX]
00d43e00  e85bdba1ff              CALL 0x00761960
00d43e05  4885db                  TEST RBX,RBX
00d43e08  75c4                    JNZ 0x00d43dce
00d43e0a  48817810f4010000        CMP qword ptr [RAX + 0x10],0x1f4
00d43e12  7dba                    JGE 0x00d43dce
00d43e14  eb0a                    JMP 0x00d43e20
00d43e16  4889c8                  MOV RAX,RCX
00d43e19  4889d9                  MOV RCX,RBX
00d43e1c  4889d3                  MOV RBX,RDX
00d43e1f  90                      NOP
00d43e20  4885c0                  TEST RAX,RAX
00d43e23  7456                    JZ 0x00d43e7b
00d43e25  488b7048                MOV RSI,qword ptr [RAX + 0x48]
00d43e29  488b7840                MOV RDI,qword ptr [RAX + 0x40]
00d43e2d  8407                    TEST byte ptr [RDI],AL
00d43e2f  48c784240001000000000000  MOV qword ptr [RSP + 0x100],0x0
00d43e3b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00d43e44  4c8d05f5030000          LEA R8,[0xd44240]
00d43e4b  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00d43e53  4889bc2408010000        MOV qword ptr [RSP + 0x108],RDI
00d43e5b  4889b42410010000        MOV qword ptr [RSP + 0x110],RSI
00d43e63  488db42400010000        LEA RSI,[RSP + 0x100]
00d43e6b  4889b42438010000        MOV qword ptr [RSP + 0x138],RSI
00d43e73  c644244601              MOV byte ptr [RSP + 0x46],0x1
00d43e78  4885c0                  TEST RAX,RAX
00d43e7b  400f95c6                SETNZ SIL
00d43e7f  90                      NOP
00d43e80  4885db                  TEST RBX,RBX
00d43e83  7444                    JZ 0x00d43ec9
00d43e85  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00d43e8d  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00d43e95  40f6c601                TEST SIL,0x1
00d43e99  7415                    JZ 0x00d43eb0
00d43e9b  83e6fe                  AND ESI,0xfffffffe
00d43e9e  4088742446              MOV byte ptr [RSP + 0x46],SIL
00d43ea3  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d43eab  488b02                  MOV RAX,qword ptr [RDX]
00d43eae  ffd0                    CALL RAX
00d43eb0  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d43eb8  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d43ec0  4881c440010000          ADD RSP,0x140
00d43ec7  5d                      POP RBP
00d43ec8  c3                      RET
00d43ec9  4088742447              MOV byte ptr [RSP + 0x47],SIL
00d43ece  48817810c8000000        CMP qword ptr [RAX + 0x10],0xc8
00d43ed6  0f8497000000            JZ 0x00d43f73
00d43edc  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00d43ee5  488b08                  MOV RCX,qword ptr [RAX]
00d43ee8  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d43eec  4889c8                  MOV RAX,RCX
00d43eef  e82cbe6cff              CALL 0x0040fd20
00d43ef4  488d0dc5651f00          LEA RCX,[0xf3a4c0]
00d43efb  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00d43f03  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00d43f0b  488d0551413c00          LEA RAX,[0x1108063]
00d43f12  bb17000000              MOV EBX,0x17
00d43f17  488d8c24f0000000        LEA RCX,[RSP + 0xf0]
00d43f1f  bf01000000              MOV EDI,0x1
00d43f24  4889fe                  MOV RSI,RDI
00d43f27  e8d4937bff              CALL 0x004fd300
00d43f2c  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d43f34  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d43f3c  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00d43f41  f6c101                  TEST CL,0x1
00d43f44  7414                    JZ 0x00d43f5a
00d43f46  83e1fe                  AND ECX,0xfffffffe
00d43f49  884c2446                MOV byte ptr [RSP + 0x46],CL
00d43f4d  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d43f55  488b02                  MOV RAX,qword ptr [RDX]
00d43f58  ffd0                    CALL RAX
00d43f5a  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d43f62  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d43f6a  4881c440010000          ADD RSP,0x140
00d43f71  5d                      POP RBP
00d43f72  c3                      RET
00d43f73  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00d43f77  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00d43f7b  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d43f83  488d05161b2600          LEA RAX,[0xfa5aa0]
00d43f8a  e8f1be6cff              CALL 0x0040fe80
00d43f8f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d43f97  e884db73ff              CALL 0x00481b20
00d43f9c  0f1f4000                NOP dword ptr [RAX]
00d43fa0  4885ff                  TEST RDI,RDI
00d43fa3  7447                    JZ 0x00d43fec
00d43fa5  4889bc24e0000000        MOV qword ptr [RSP + 0xe0],RDI
00d43fad  4889b424e8000000        MOV qword ptr [RSP + 0xe8],RSI
00d43fb5  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00d43fba  f6c101                  TEST CL,0x1
00d43fbd  7414                    JZ 0x00d43fd3
00d43fbf  83e1fe                  AND ECX,0xfffffffe
00d43fc2  884c2446                MOV byte ptr [RSP + 0x46],CL
00d43fc6  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d43fce  488b02                  MOV RAX,qword ptr [RDX]
00d43fd1  ffd0                    CALL RAX
00d43fd3  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d43fdb  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d43fe3  4881c440010000          ADD RSP,0x140
00d43fea  5d                      POP RBP
00d43feb  c3                      RET
00d43fec  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d43ff4  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d43ff9  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d43ffe  488d05bbef2a00          LEA RAX,[0xff2fc0]
00d44005  e876e36cff              CALL 0x00412380
00d4400a  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d44012  48c7400800000000        MOV qword ptr [RAX + 0x8],0x0
00d4401a  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d4401f  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d44024  488d3d35921d00          LEA RDI,[0xf1d260]
00d4402b  4889c6                  MOV RSI,RAX
00d4402e  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d44036  e8c5737dff              CALL 0x0051b400
00d4403b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d44040  4885c0                  TEST RAX,RAX
00d44043  7447                    JZ 0x00d4408c
00d44045  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d4404d  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d44055  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00d4405a  f6c101                  TEST CL,0x1
00d4405d  7414                    JZ 0x00d44073
00d4405f  83e1fe                  AND ECX,0xfffffffe
00d44062  884c2446                MOV byte ptr [RSP + 0x46],CL
00d44066  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d4406e  488b02                  MOV RAX,qword ptr [RDX]
00d44071  ffd0                    CALL RAX
00d44073  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d4407b  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d44083  4881c440010000          ADD RSP,0x140
00d4408a  5d                      POP RBP
00d4408b  c3                      RET
00d4408c  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d44094  48833900                CMP qword ptr [RCX],0x0
00d44098  7541                    JNZ 0x00d440db
00d4409a  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d440a3  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00d440a8  f6c101                  TEST CL,0x1
00d440ab  7415                    JZ 0x00d440c2
00d440ad  83e1fe                  AND ECX,0xfffffffe
00d440b0  884c2446                MOV byte ptr [RSP + 0x46],CL
00d440b4  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d440bc  488b02                  MOV RAX,qword ptr [RDX]
00d440bf  90                      NOP
00d440c0  ffd0                    CALL RAX
00d440c2  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d440ca  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d440d2  4881c440010000          ADD RSP,0x140
00d440d9  5d                      POP RBP
00d440da  c3                      RET
00d440db  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00d440e4  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00d440ed  488b01                  MOV RAX,qword ptr [RCX]
00d440f0  e8abbb6cff              CALL 0x0040fca0
00d440f5  488d0d44651f00          LEA RCX,[0xf3a640]
00d440fc  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00d44104  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00d4410c  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00d44114  488b4108                MOV RAX,qword ptr [RCX + 0x8]
00d44118  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00d4411c  0f1f4000                NOP dword ptr [RAX]
00d44120  e8fbbb6cff              CALL 0x0040fd20
00d44125  488d0d94631f00          LEA RCX,[0xf3a4c0]
00d4412c  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00d44134  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00d4413c  488d05fcac3c00          LEA RAX,[0x110ee3f]
00d44143  bb1c000000              MOV EBX,0x1c
00d44148  488d8c2418010000        LEA RCX,[RSP + 0x118]
00d44150  bf02000000              MOV EDI,0x2
00d44155  4889fe                  MOV RSI,RDI
00d44158  e8a3917bff              CALL 0x004fd300
00d4415d  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00d44165  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00d4416d  0fb64c2447              MOVZX ECX,byte ptr [RSP + 0x47]
00d44172  f6c101                  TEST CL,0x1
00d44175  7414                    JZ 0x00d4418b
00d44177  83e1fe                  AND ECX,0xfffffffe
00d4417a  884c2446                MOV byte ptr [RSP + 0x46],CL
00d4417e  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00d44186  488b02                  MOV RAX,qword ptr [RDX]
00d44189  ffd0                    CALL RAX
00d4418b  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00d44193  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00d4419b  4881c440010000          ADD RSP,0x140
00d441a2  5d                      POP RBP
00d441a3  c3                      RET
00d441c2  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d441c7  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d441cc  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d441d1  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d441d6  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d441db  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d441e0  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d441e5  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d441ea  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00d441ef  e8ecdb72ff              CALL 0x00471de0
00d441f4  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d441f9  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d441fe  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d44203  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d44208  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d4420d  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d44212  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d44217  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d4421c  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d44221  e97af6ffff              JMP 0x00d438a0
