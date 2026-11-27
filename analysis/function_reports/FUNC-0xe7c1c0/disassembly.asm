// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1
// function_id: FUNC-0xe7c1c0
// entry: 0xe7c1c0  body_end(excl): 0xe7c493
// instructions: 129

00e7c1c0  4c8d642498              LEA R12,[RSP + -0x68]
00e7c1c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e7c1c9  0f86a7020000            JBE 0x00e7c476
00e7c1cf  55                      PUSH RBP
00e7c1d0  4889e5                  MOV RBP,RSP
00e7c1d3  4881ece0000000          SUB RSP,0xe0
00e7c1da  66440fd6bc24d8000000    MOVQ qword ptr [RSP + 0xd8],XMM15
00e7c1e4  48899c24f8000000        MOV qword ptr [RSP + 0xf8],RBX
00e7c1ec  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e7c1f4  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e7c1f9  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e7c1fd  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e7c202  e8f9c065ff              CALL 0x004d8300
00e7c207  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e7c210  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e7c219  488d1580020000          LEA RDX,[0xe7c4a0]
00e7c220  48899424b8000000        MOV qword ptr [RSP + 0xb8],RDX
00e7c228  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e7c230  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e7c238  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e7c240  488d8424b8000000        LEA RAX,[RSP + 0xb8]
00e7c248  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e7c250  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00e7c255  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e7c25a  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e7c262  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e7c26a  e831030000              CALL 0x00e7c5a0
00e7c26f  483dc8000000            CMP RAX,0xc8
00e7c275  0f84d2010000            JZ 0x00e7c44d
00e7c27b  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e7c280  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e7c285  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e7c28a  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e7c28f  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7c297  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e7c29e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e7c2a6  ffd2                    CALL RDX
00e7c2a8  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e7c2ac  4889d8                  MOV RAX,RBX
00e7c2af  ffd1                    CALL RCX
00e7c2b1  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e7c2b9  90                      NOP
00e7c2ba  bb0c000000              MOV EBX,0xc
00e7c2bf  488d05d7d82700          LEA RAX,[0x10f9b9d]
00e7c2c6  e835508cff              CALL 0x00741300
00e7c2cb  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e7c2d3  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e7c2d8  488d0521150d00          LEA RAX,[0xf4d800]
00e7c2df  90                      NOP
00e7c2e0  e89b6059ff              CALL 0x00412380
00e7c2e5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e7c2ed  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e7c2f5  488d0d12602900          LEA RCX,[0x111230e]
00e7c2fc  488908                  MOV qword ptr [RAX],RCX
00e7c2ff  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00e7c307  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e7c30f  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00e7c314  488d0545c61b00          LEA RAX,[0x1038960]
00e7c31b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e7c320  e83bbb59ff              CALL 0x00417e60
00e7c325  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e7c32d  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e7c335  833da4d2410100          CMP dword ptr [0x022995e0],0x0
00e7c33c  750a                    JNZ 0x00e7c348
00e7c33e  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e7c346  eb17                    JMP 0x00e7c35f
00e7c348  e873795fff              CALL 0x00473cc0
00e7c34d  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e7c355  49890b                  MOV qword ptr [R11],RCX
00e7c358  488b10                  MOV RDX,qword ptr [RAX]
00e7c35b  49895308                MOV qword ptr [R11 + 0x8],RDX
00e7c35f  488908                  MOV qword ptr [RAX],RCX
00e7c362  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e7c367  bb0a000000              MOV EBX,0xa
00e7c36c  e8ef0d61ff              CALL 0x0048d160
00e7c371  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e7c376  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e7c37b  488b0d16603e01          MOV RCX,qword ptr [0x02262398]
00e7c382  488d05372f1100          LEA RAX,[0xf8f2c0]
00e7c389  4889cb                  MOV RBX,RCX
00e7c38c  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e7c391  e8aaa159ff              CALL 0x00416540
00e7c396  488b18                  MOV RBX,qword ptr [RAX]
00e7c399  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e7c39d  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00e7c3a6  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e7c3af  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e7c3b4  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00e7c3bc  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e7c3c1  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e7c3c9  31c0                    XOR EAX,EAX
00e7c3cb  488d3d5e18c700          LEA RDI,[0x1aedc30]
00e7c3d2  be01000000              MOV ESI,0x1
00e7c3d7  4c8b442470              MOV R8,qword ptr [RSP + 0x70]
00e7c3dc  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e7c3e1  e83ad15dff              CALL 0x00459520
00e7c3e6  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e7c3ee  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e7c3f6  488d05a3b11400          LEA RAX,[0xfc75a0]
00e7c3fd  488d9c2498000000        LEA RBX,[RSP + 0x98]
00e7c405  e8b63659ff              CALL 0x0040fac0
00e7c40a  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e7c412  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e7c416  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e7c41b  4889c7                  MOV RDI,RAX
00e7c41e  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e7c426  4889ca                  MOV RDX,RCX
00e7c429  488d0d70b11400          LEA RCX,[0xfc75a0]
00e7c430  ffd2                    CALL RDX
00e7c432  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e7c437  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e7c43f  488b0a                  MOV RCX,qword ptr [RDX]
00e7c442  ffd1                    CALL RCX
00e7c444  4881c4e0000000          ADD RSP,0xe0
00e7c44b  5d                      POP RBP
00e7c44c  c3                      RET
00e7c44d  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e7c452  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e7c45a  488b02                  MOV RAX,qword ptr [RDX]
00e7c45d  ffd0                    CALL RAX
00e7c45f  4881c4e0000000          ADD RSP,0xe0
00e7c466  5d                      POP RBP
00e7c467  c3                      RET
00e7c476  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7c47b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e7c480  e8bb585fff              CALL 0x00471d40
00e7c485  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7c48a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e7c48f  e92cfdffff              JMP 0x00e7c1c0
