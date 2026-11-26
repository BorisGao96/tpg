// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesDoodle.func1
// function_id: FUNC-0xe4c4a0
// entry: 0xe4c4a0  body_end(excl): 0xe4ccea
// instructions: 384

00e4c4a0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e4c4a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4c4ac  0f861b080000            JBE 0x00e4cccd
00e4c4b2  55                      PUSH RBP
00e4c4b3  4889e5                  MOV RBP,RSP
00e4c4b6  4881ec68010000          SUB RSP,0x168
00e4c4bd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4c4c5  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e4c4cd  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e4c4d4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e4c4d8  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e4c4e0  4889d8                  MOV RAX,RBX
00e4c4e3  ffd1                    CALL RCX
00e4c4e5  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4c4ea  7508                    JNZ 0x00e4c4f4
00e4c4ec  31c9                    XOR ECX,ECX
00e4c4ee  31db                    XOR EBX,EBX
00e4c4f0  31c0                    XOR EAX,EAX
00e4c4f2  eb42                    JMP 0x00e4c536
00e4c4f4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c4fc  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4c503  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c50b  ffd2                    CALL RDX
00e4c50d  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e4c511  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e4c515  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e4c51d  488d057c951500          LEA RAX,[0xfa5aa0]
00e4c524  e857395cff              CALL 0x0040fe80
00e4c529  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e4c531  e8ea5563ff              CALL 0x00481b20
00e4c536  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e4c53b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e4c540  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e4c548  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4c550  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4c557  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c55f  90                      NOP
00e4c560  ffd6                    CALL RSI
00e4c562  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4c56a  488d056fe21b00          LEA RAX,[0x100a7e0]
00e4c571  e80a5e5cff              CALL 0x00412380
00e4c576  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4c57b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4c57f  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e4c584  48895010                MOV qword ptr [RAX + 0x10],RDX
00e4c588  833d51d0440100          CMP dword ptr [0x022995e0],0x0
00e4c58f  750f                    JNZ 0x00e4c5a0
00e4c591  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4c599  eb15                    JMP 0x00e4c5b0
00e4c5a0  e8fb7662ff              CALL 0x00473ca0
00e4c5a5  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e4c5ad  498933                  MOV qword ptr [R11],RSI
00e4c5b0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e4c5b8  488930                  MOV qword ptr [RAX],RSI
00e4c5bb  488d1ddea4ca00          LEA RBX,[0x1af6aa0]
00e4c5c2  4889c1                  MOV RCX,RAX
00e4c5c5  488d05d4991500          LEA RAX,[0xfa5fa0]
00e4c5cc  e8af395cff              CALL 0x0040ff80
00e4c5d1  4885c0                  TEST RAX,RAX
00e4c5d4  7445                    JZ 0x00e4c61b
00e4c5d6  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e4c5df  488d0dbaa4ca00          LEA RCX,[0x1af6aa0]
00e4c5e6  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4c5ee  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4c5f6  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e4c5fe  488d05dbd81b00          LEA RAX,[0x1009ee0]
00e4c605  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4c60d  e8ae345cff              CALL 0x0040fac0
00e4c612  488d0d7fedca00          LEA RCX,[0x1afb398]
00e4c619  eb43                    JMP 0x00e4c65e
00e4c61b  440f11bc2408010000      MOVUPS xmmword ptr [RSP + 0x108],XMM15
00e4c624  488d0d75a4ca00          LEA RCX,[0x1af6aa0]
00e4c62b  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4c633  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e4c63b  4889942410010000        MOV qword ptr [RSP + 0x110],RDX
00e4c643  488d0536041b00          LEA RAX,[0xffca80]
00e4c64a  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4c652  e869345cff              CALL 0x0040fac0
00e4c657  488d0d62edca00          LEA RCX,[0x1afb3c0]
00e4c65e  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4c666  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4c66a  833d6fcf440100          CMP dword ptr [0x022995e0],0x0
00e4c671  7410                    JZ 0x00e4c683
00e4c673  e8487662ff              CALL 0x00473cc0
00e4c678  498903                  MOV qword ptr [R11],RAX
00e4c67b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4c67f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e4c683  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4c687  488d0532252300          LEA RAX,[0x107ebc0]
00e4c68e  e8ed5c5cff              CALL 0x00412380
00e4c693  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e4c69b  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c6a3  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4c6aa  488d1d6f950c00          LEA RBX,[0xf15c20]
00e4c6b1  4889c6                  MOV RSI,RAX
00e4c6b4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c6bc  4889f1                  MOV RCX,RSI
00e4c6bf  90                      NOP
00e4c6c0  ffd2                    CALL RDX
00e4c6c2  4885c0                  TEST RAX,RAX
00e4c6c5  0f84b9020000            JZ 0x00e4c984
00e4c6cb  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e4c6cf  4889d8                  MOV RAX,RBX
00e4c6d2  ffd1                    CALL RCX
00e4c6d4  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4c6dc  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4c6e4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c6ec  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e4c6f3  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c6fb  ffd2                    CALL RDX
00e4c6fd  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4c705  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e4c70a  488d050ffc0f00          LEA RAX,[0xf4c320]
00e4c711  e86a5c5cff              CALL 0x00412380
00e4c716  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e4c71e  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e4c726  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4c72e  e8ed355cff              CALL 0x0040fd20
00e4c733  488d0d86dd0e00          LEA RCX,[0xf3a4c0]
00e4c73a  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4c742  48890a                  MOV qword ptr [RDX],RCX
00e4c745  833d94ce440100          CMP dword ptr [0x022995e0],0x0
00e4c74c  7410                    JZ 0x00e4c75e
00e4c74e  e86d7562ff              CALL 0x00473cc0
00e4c753  498903                  MOV qword ptr [R11],RAX
00e4c756  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4c75a  49897308                MOV qword ptr [R11 + 0x8],RSI
00e4c75e  48894208                MOV qword ptr [RDX + 0x8],RAX
00e4c762  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e4c76a  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e4c76f  e8ac355cff              CALL 0x0040fd20
00e4c774  488d0d45dd0e00          LEA RCX,[0xf3a4c0]
00e4c77b  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e4c783  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4c787  833d52ce440100          CMP dword ptr [0x022995e0],0x0
00e4c78e  7410                    JZ 0x00e4c7a0
00e4c790  e82b7562ff              CALL 0x00473cc0
00e4c795  498903                  MOV qword ptr [R11],RAX
00e4c798  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4c79c  4d894308                MOV qword ptr [R11 + 0x8],R8
00e4c7a0  48894218                MOV qword ptr [RDX + 0x18],RAX
00e4c7a4  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4c7ac  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e4c7b4  4889d1                  MOV RCX,RDX
00e4c7b7  bf02000000              MOV EDI,0x2
00e4c7bc  4889fe                  MOV RSI,RDI
00e4c7bf  90                      NOP
00e4c7c0  e8dbf6ecff              CALL 0x00d1bea0
00e4c7c5  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e4c7cd  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e4c7d4  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c7dc  41ffd0                  CALL R8
00e4c7df  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e4c7e3  4889d8                  MOV RAX,RBX
00e4c7e6  ffd2                    CALL RDX
00e4c7e8  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e4c7f0  90                      NOP
00e4c7f1  bb0c000000              MOV EBX,0xc
00e4c7f6  488d05a0d32a00          LEA RAX,[0x10f9b9d]
00e4c7fd  0f1f00                  NOP dword ptr [RAX]
00e4c800  e8fb4a8fff              CALL 0x00741300
00e4c805  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4c80d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4c815  488d05e40f1000          LEA RAX,[0xf4d800]
00e4c81c  0f1f4000                NOP dword ptr [RAX]
00e4c820  e85b5b5cff              CALL 0x00412380
00e4c825  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e4c82d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4c835  488d15d25a2c00          LEA RDX,[0x111230e]
00e4c83c  488910                  MOV qword ptr [RAX],RDX
00e4c83f  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e4c847  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4c84f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4c857  488d0502c11e00          LEA RAX,[0x1038960]
00e4c85e  6690                    NOP
00e4c860  e8fbb55cff              CALL 0x00417e60
00e4c865  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4c86d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4c875  833d64cd440100          CMP dword ptr [0x022995e0],0x0
00e4c87c  750a                    JNZ 0x00e4c888
00e4c87e  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4c886  eb17                    JMP 0x00e4c89f
00e4c888  e8337462ff              CALL 0x00473cc0
00e4c88d  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e4c895  49890b                  MOV qword ptr [R11],RCX
00e4c898  488b10                  MOV RDX,qword ptr [RAX]
00e4c89b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4c89f  488908                  MOV qword ptr [RAX],RCX
00e4c8a2  b8e9030000              MOV EAX,0x3e9
00e4c8a7  bb0a000000              MOV EBX,0xa
00e4c8ac  e8af0864ff              CALL 0x0048d160
00e4c8b1  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e4c8b9  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4c8be  488b0dd35a4101          MOV RCX,qword ptr [0x02262398]
00e4c8c5  488d05f4291400          LEA RAX,[0xf8f2c0]
00e4c8cc  4889cb                  MOV RBX,RCX
00e4c8cf  b9e9030000              MOV ECX,0x3e9
00e4c8d4  e8679c5cff              CALL 0x00416540
00e4c8d9  488b18                  MOV RBX,qword ptr [RAX]
00e4c8dc  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4c8e0  440f11bc2448010000      MOVUPS xmmword ptr [RSP + 0x148],XMM15
00e4c8e9  440f11bc2458010000      MOVUPS xmmword ptr [RSP + 0x158],XMM15
00e4c8f2  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e4c8fa  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4c902  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4c907  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e4c90f  31c0                    XOR EAX,EAX
00e4c911  488d3d1813ca00          LEA RDI,[0x1aedc30]
00e4c918  be01000000              MOV ESI,0x1
00e4c91d  4c8d05b8d02c00          LEA R8,[0x11199dc]
00e4c924  41b924000000            MOV R9D,0x24
00e4c92a  e8f1cb60ff              CALL 0x00459520
00e4c92f  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e4c937  48899c2460010000        MOV qword ptr [RSP + 0x160],RBX
00e4c93f  488d055aac1700          LEA RAX,[0xfc75a0]
00e4c946  488d9c2448010000        LEA RBX,[RSP + 0x148]
00e4c94e  e86d315cff              CALL 0x0040fac0
00e4c953  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c95b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4c95f  bb90010000              MOV EBX,0x190
00e4c964  4889c7                  MOV RDI,RAX
00e4c967  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c96f  4889ca                  MOV RDX,RCX
00e4c972  488d0d27ac1700          LEA RCX,[0xfc75a0]
00e4c979  ffd2                    CALL RDX
00e4c97b  4881c468010000          ADD RSP,0x168
00e4c982  5d                      POP RBP
00e4c983  c3                      RET
00e4c984  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4c98c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e4c993  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4c99b  ffd2                    CALL RDX
00e4c99d  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4c9a5  488d0534de1b00          LEA RAX,[0x100a7e0]
00e4c9ac  e8cf595cff              CALL 0x00412380
00e4c9b1  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e4c9b6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4c9ba  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e4c9bf  48894810                MOV qword ptr [RAX + 0x10],RCX
00e4c9c3  833d16cc440100          CMP dword ptr [0x022995e0],0x0
00e4c9ca  750a                    JNZ 0x00e4c9d6
00e4c9cc  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4c9d4  eb10                    JMP 0x00e4c9e6
00e4c9d6  e8c57262ff              CALL 0x00473ca0
00e4c9db  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e4c9e3  498913                  MOV qword ptr [R11],RDX
00e4c9e6  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e4c9ee  488910                  MOV qword ptr [RAX],RDX
00e4c9f1  488d1da8a0ca00          LEA RBX,[0x1af6aa0]
00e4c9f8  4889c1                  MOV RCX,RAX
00e4c9fb  488d059e951500          LEA RAX,[0xfa5fa0]
00e4ca02  e879355cff              CALL 0x0040ff80
00e4ca07  4885c0                  TEST RAX,RAX
00e4ca0a  743c                    JZ 0x00e4ca48
00e4ca0c  488d0d8da0ca00          LEA RCX,[0x1af6aa0]
00e4ca13  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e4ca1b  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4ca23  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e4ca2b  488d05aed41b00          LEA RAX,[0x1009ee0]
00e4ca32  488d9c2418010000        LEA RBX,[RSP + 0x118]
00e4ca3a  e881305cff              CALL 0x0040fac0
00e4ca3f  488d0d52e9ca00          LEA RCX,[0x1afb398]
00e4ca46  eb3a                    JMP 0x00e4ca82
00e4ca48  488d0d51a0ca00          LEA RCX,[0x1af6aa0]
00e4ca4f  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e4ca57  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e4ca5f  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4ca67  488d0512001b00          LEA RAX,[0xffca80]
00e4ca6e  488d9c2408010000        LEA RBX,[RSP + 0x108]
00e4ca76  e845305cff              CALL 0x0040fac0
00e4ca7b  488d0d3ee9ca00          LEA RCX,[0x1afb3c0]
00e4ca82  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e4ca8a  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4ca8e  833d4bcb440100          CMP dword ptr [0x022995e0],0x0
00e4ca95  7410                    JZ 0x00e4caa7
00e4ca97  e8247262ff              CALL 0x00473cc0
00e4ca9c  498903                  MOV qword ptr [R11],RAX
00e4ca9f  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e4caa3  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e4caa7  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4caab  48c744246001000000      MOV qword ptr [RSP + 0x60],0x1
00e4cab4  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e4cabc  488b3a                  MOV RDI,qword ptr [RDX]
00e4cabf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4cac3  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e4cacb  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e4cad3  488b8c2480010000        MOV RCX,qword ptr [RSP + 0x180]
00e4cadb  4c8d442460              LEA R8,[RSP + 0x60]
00e4cae0  e8dbcfffff              CALL 0x00e49ac0
00e4cae5  483dc8000000            CMP RAX,0xc8
00e4caeb  0f84d3010000            JZ 0x00e4ccc4
00e4caf1  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e4caf6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e4cafe  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e4cb03  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e4cb08  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4cb10  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e4cb17  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4cb1f  90                      NOP
00e4cb20  ffd2                    CALL RDX
00e4cb22  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e4cb26  4889d8                  MOV RAX,RBX
00e4cb29  ffd1                    CALL RCX
00e4cb2b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e4cb33  90                      NOP
00e4cb34  bb0c000000              MOV EBX,0xc
00e4cb39  488d055dd02a00          LEA RAX,[0x10f9b9d]
00e4cb40  e8bb478fff              CALL 0x00741300
00e4cb45  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4cb4d  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e4cb55  488d05a40c1000          LEA RAX,[0xf4d800]
00e4cb5c  0f1f4000                NOP dword ptr [RAX]
00e4cb60  e81b585cff              CALL 0x00412380
00e4cb65  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e4cb6d  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4cb75  488d0d92572c00          LEA RCX,[0x111230e]
00e4cb7c  488908                  MOV qword ptr [RAX],RCX
00e4cb7f  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e4cb87  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e4cb8f  488bbc2480000000        MOV RDI,qword ptr [RSP + 0x80]
00e4cb97  488d05c2bd1e00          LEA RAX,[0x1038960]
00e4cb9e  6690                    NOP
00e4cba0  e8bbb25cff              CALL 0x00417e60
00e4cba5  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e4cbad  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e4cbb5  833d24ca440100          CMP dword ptr [0x022995e0],0x0
00e4cbbc  750a                    JNZ 0x00e4cbc8
00e4cbbe  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4cbc6  eb17                    JMP 0x00e4cbdf
00e4cbc8  e8f37062ff              CALL 0x00473cc0
00e4cbcd  488b8c24d0000000        MOV RCX,qword ptr [RSP + 0xd0]
00e4cbd5  49890b                  MOV qword ptr [R11],RCX
00e4cbd8  488b10                  MOV RDX,qword ptr [RAX]
00e4cbdb  49895308                MOV qword ptr [R11 + 0x8],RDX
00e4cbdf  488908                  MOV qword ptr [RAX],RCX
00e4cbe2  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e4cbe7  bb0a000000              MOV EBX,0xa
00e4cbec  e86f0564ff              CALL 0x0048d160
00e4cbf1  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e4cbf9  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e4cbfe  488b0d93574101          MOV RCX,qword ptr [0x02262398]
00e4cc05  488d05b4261400          LEA RAX,[0xf8f2c0]
00e4cc0c  4889cb                  MOV RBX,RCX
00e4cc0f  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e4cc14  e827995cff              CALL 0x00416540
00e4cc19  488b18                  MOV RBX,qword ptr [RAX]
00e4cc1c  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e4cc20  440f11bc2428010000      MOVUPS xmmword ptr [RSP + 0x128],XMM15
00e4cc29  440f11bc2438010000      MOVUPS xmmword ptr [RSP + 0x138],XMM15
00e4cc32  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4cc3a  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e4cc42  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e4cc47  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e4cc4f  31c0                    XOR EAX,EAX
00e4cc51  488d3dd80fca00          LEA RDI,[0x1aedc30]
00e4cc58  be01000000              MOV ESI,0x1
00e4cc5d  4c8b8424a8000000        MOV R8,qword ptr [RSP + 0xa8]
00e4cc65  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e4cc6a  e8b1c860ff              CALL 0x00459520
00e4cc6f  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e4cc77  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4cc7f  488d051aa91700          LEA RAX,[0xfc75a0]
00e4cc86  488d9c2428010000        LEA RBX,[RSP + 0x128]
00e4cc8e  e82d2e5cff              CALL 0x0040fac0
00e4cc93  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e4cc9b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e4cc9f  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e4cca4  4889c7                  MOV RDI,RAX
00e4cca7  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e4ccaf  4889ca                  MOV RDX,RCX
00e4ccb2  488d0de7a81700          LEA RCX,[0xfc75a0]
00e4ccb9  ffd2                    CALL RDX
00e4ccbb  4881c468010000          ADD RSP,0x168
00e4ccc2  5d                      POP RBP
00e4ccc3  c3                      RET
00e4ccc4  4881c468010000          ADD RSP,0x168
00e4cccb  5d                      POP RBP
00e4cccc  c3                      RET
00e4cccd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e4ccd2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4ccd7  e8645062ff              CALL 0x00471d40
00e4ccdc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4cce1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e4cce6  e9b5f7ffff              JMP 0x00e4c4a0
