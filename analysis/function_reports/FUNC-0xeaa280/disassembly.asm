// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main.func1
// function_id: FUNC-0xeaa280
// entry: 0xeaa280  body_end(excl): 0xeaa437
// instructions: 88

00eaa280  4c8d6424a8              LEA R12,[RSP + -0x58]
00eaa285  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00eaa289  0f869f010000            JBE 0x00eaa42e
00eaa28f  55                      PUSH RBP
00eaa290  4889e5                  MOV RBP,RSP
00eaa293  4881ecd0000000          SUB RSP,0xd0
00eaa29a  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00eaa29e  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00eaa2a2  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00eaa2a7  e8f46090ff              CALL 0x007b03a0
00eaa2ac  4885c0                  TEST RAX,RAX
00eaa2af  7438                    JZ 0x00eaa2e9
00eaa2b1  483905d8833901          CMP qword ptr [0x02242690],RAX
00eaa2b8  7408                    JZ 0x00eaa2c2
00eaa2ba  b901000000              MOV ECX,0x1
00eaa2bf  90                      NOP
00eaa2c0  eb29                    JMP 0x00eaa2eb
00eaa2c2  4889442430              MOV qword ptr [RSP + 0x30],RAX
00eaa2c7  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00eaa2cc  488b0dc5833901          MOV RCX,qword ptr [0x02242698]
00eaa2d3  e8a8e655ff              CALL 0x00408980
00eaa2d8  83f001                  XOR EAX,0x1
00eaa2db  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00eaa2e0  89c1                    MOV ECX,EAX
00eaa2e2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00eaa2e7  eb02                    JMP 0x00eaa2eb
00eaa2e9  31c9                    XOR ECX,ECX
00eaa2eb  84c9                    TEST CL,CL
00eaa2ed  0f8432010000            JZ 0x00eaa425
00eaa2f3  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00eaa2f9  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00eaa2ff  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00eaa305  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00eaa30e  4885c0                  TEST RAX,RAX
00eaa311  7432                    JZ 0x00eaa345
00eaa313  488d0dbe0d2400          LEA RCX,[0x10eb0d8]
00eaa31a  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00eaa31f  48c744245805000000      MOV qword ptr [RSP + 0x58],0x5
00eaa328  c64424601a              MOV byte ptr [RSP + 0x60],0x1a
00eaa32d  7404                    JZ 0x00eaa333
00eaa32f  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00eaa333  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00eaa33b  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00eaa343  eb20                    JMP 0x00eaa365
00eaa345  440f117c2450            MOVUPS xmmword ptr [RSP + 0x50],XMM15
00eaa34b  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00eaa351  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00eaa357  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00eaa360  c64424601b              MOV byte ptr [RSP + 0x60],0x1b
00eaa365  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00eaa36a  0f11842490000000        MOVUPS xmmword ptr [RSP + 0x90],XMM0
00eaa372  0f10442460              MOVUPS XMM0,xmmword ptr [RSP + 0x60]
00eaa377  0f118424a0000000        MOVUPS xmmword ptr [RSP + 0xa0],XMM0
00eaa37f  0f10442470              MOVUPS XMM0,xmmword ptr [RSP + 0x70]
00eaa384  0f118424b0000000        MOVUPS xmmword ptr [RSP + 0xb0],XMM0
00eaa38c  0f10842480000000        MOVUPS XMM0,xmmword ptr [RSP + 0x80]
00eaa394  0f118424c0000000        MOVUPS xmmword ptr [RSP + 0xc0],XMM0
00eaa39c  488d05bd180a00          LEA RAX,[0xf4bc60]
00eaa3a3  e8d87f56ff              CALL 0x00412380
00eaa3a8  833d31f23e0100          CMP dword ptr [0x022995e0],0x0
00eaa3af  7421                    JZ 0x00eaa3d2
00eaa3b1  4889442448              MOV qword ptr [RSP + 0x48],RAX
00eaa3b6  4889c3                  MOV RBX,RAX
00eaa3b9  488d8c2490000000        LEA RCX,[RSP + 0x90]
00eaa3c1  488d0558331c00          LEA RAX,[0x106d720]
00eaa3c8  e853e756ff              CALL 0x00418b20
00eaa3cd  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00eaa3d2  0f10842490000000        MOVUPS XMM0,xmmword ptr [RSP + 0x90]
00eaa3da  0f1100                  MOVUPS xmmword ptr [RAX],XMM0
00eaa3dd  0f108424a0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xa0]
00eaa3e5  0f114010                MOVUPS xmmword ptr [RAX + 0x10],XMM0
00eaa3e9  0f108424b0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xb0]
00eaa3f1  0f114020                MOVUPS xmmword ptr [RAX + 0x20],XMM0
00eaa3f5  0f108424c0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xc0]
00eaa3fd  0f114030                MOVUPS xmmword ptr [RAX + 0x30],XMM0
00eaa401  488d1d77cb2500          LEA RBX,[0x1106f7f]
00eaa408  b917000000              MOV ECX,0x17
00eaa40d  4889c7                  MOV RDI,RAX
00eaa410  be01000000              MOV ESI,0x1
00eaa415  4989f0                  MOV R8,RSI
00eaa418  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00eaa41d  0f1f00                  NOP dword ptr [RAX]
00eaa420  e81b80c2ff              CALL 0x00ad2440
00eaa425  4881c4d0000000          ADD RSP,0xd0
00eaa42c  5d                      POP RBP
00eaa42d  c3                      RET
00eaa42e  e80d795cff              CALL 0x00471d40
00eaa433  e948feffff              JMP 0x00eaa280
