// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main.func2
// function_id: FUNC-0xeaa0a0
// entry: 0xeaa0a0  body_end(excl): 0xeaa278
// instructions: 87

00eaa0a0  4c8d6424a0              LEA R12,[RSP + -0x60]
00eaa0a5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00eaa0a9  0f86c0010000            JBE 0x00eaa26f
00eaa0af  55                      PUSH RBP
00eaa0b0  4889e5                  MOV RBP,RSP
00eaa0b3  4881ecd8000000          SUB RSP,0xd8
00eaa0ba  66440fd6bc24d0000000    MOVQ qword ptr [RSP + 0xd0],XMM15
00eaa0c4  c644243700              MOV byte ptr [RSP + 0x37],0x0
00eaa0c9  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00eaa0cd  4889742438              MOV qword ptr [RSP + 0x38],RSI
00eaa0d2  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00eaa0d6  4889542440              MOV qword ptr [RSP + 0x40],RDX
00eaa0db  488d05ce66c500          LEA RAX,[0x1b007b0]
00eaa0e2  488d1dd7ec3e01          LEA RBX,[0x2298dc0]
00eaa0e9  48b900e40b5402000000    MOV RCX,0x2540be400
00eaa0f3  e8684969ff              CALL 0x0053ea60
00eaa0f8  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00eaa100  c644243701              MOV byte ptr [RSP + 0x37],0x1
00eaa105  4889d9                  MOV RCX,RBX
00eaa108  4889c3                  MOV RBX,RAX
00eaa10b  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00eaa110  e88b5890ff              CALL 0x007af9a0
00eaa115  4885c0                  TEST RAX,RAX
00eaa118  0f840a010000            JZ 0x00eaa228
00eaa11e  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00eaa124  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00eaa12a  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00eaa130  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00eaa139  488d0d980f2400          LEA RCX,[0x10eb0d8]
00eaa140  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00eaa145  48c744245805000000      MOV qword ptr [RSP + 0x58],0x5
00eaa14e  c64424601a              MOV byte ptr [RSP + 0x60],0x1a
00eaa153  7404                    JZ 0x00eaa159
00eaa155  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00eaa159  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00eaa161  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00eaa169  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00eaa16e  0f11842490000000        MOVUPS xmmword ptr [RSP + 0x90],XMM0
00eaa176  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00eaa17b  0f118424a0000000        MOVUPS xmmword ptr [RSP + 0xa0],XMM0
00eaa183  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00eaa188  0f118424b0000000        MOVUPS xmmword ptr [RSP + 0xb0],XMM0
00eaa190  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00eaa198  0f118424c0000000        MOVUPS xmmword ptr [RSP + 0xc0],XMM0
00eaa1a0  488d05b91a0a00          LEA RAX,[0xf4bc60]
00eaa1a7  e8d48156ff              CALL 0x00412380
00eaa1ac  833d2df43e0100          CMP dword ptr [0x022995e0],0x0
00eaa1b3  7421                    JZ 0x00eaa1d6
00eaa1b5  4889442448              MOV qword ptr [RSP + 0x48],RAX
00eaa1ba  4889c3                  MOV RBX,RAX
00eaa1bd  488d8c2490000000        LEA RCX,[RSP + 0x90]
00eaa1c5  488d0554351c00          LEA RAX,[0x106d720]
00eaa1cc  e84fe956ff              CALL 0x00418b20
00eaa1d1  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00eaa1d6  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00eaa1de  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00eaa1e1  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00eaa1e9  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00eaa1ed  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00eaa1f5  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00eaa1f9  0f108424c0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xc0]
00eaa201  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00eaa205  488d1d53792500          LEA RBX,[0x1101b5f]
00eaa20c  b913000000              MOV ECX,0x13
00eaa211  4889c7                  MOV RDI,RAX
00eaa214  be01000000              MOV ESI,0x1
00eaa219  4989f0                  MOV R8,RSI
00eaa21c  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00eaa221  e83a80c2ff              CALL 0x00ad2260
00eaa226  eb1d                    JMP 0x00eaa245
00eaa228  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00eaa22d  488d1d34cd2500          LEA RBX,[0x1106f68]
00eaa234  b917000000              MOV ECX,0x17
00eaa239  31ff                    XOR EDI,EDI
00eaa23b  31f6                    XOR ESI,ESI
00eaa23d  4989f0                  MOV R8,RSI
00eaa240  e8db7ec2ff              CALL 0x00ad2120
00eaa245  c644243700              MOV byte ptr [RSP + 0x37],0x0
00eaa24a  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00eaa252  488b02                  MOV RAX,qword ptr [RDX]
00eaa255  ffd0                    CALL RAX
00eaa257  4881c4d8000000          ADD RSP,0xd8
00eaa25e  5d                      POP RBP
00eaa25f  90                      NOP
00eaa260  c3                      RET
00eaa26f  e8cc7a5cff              CALL 0x00471d40
00eaa274  e927feffff              JMP 0x00eaa0a0
