// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/log::app/internal/pkg/log.New
// function_id: FUNC-0xd1c0c0
// entry: 0xd1c0c0  body_end(excl): 0xd1c3e6
// instructions: 152

00d1c0c0  4c8da42448ffffff        LEA R12,[RSP + -0xb8]
00d1c0c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1c0cc  0f86f7020000            JBE 0x00d1c3c9
00d1c0d2  55                      PUSH RBP
00d1c0d3  4889e5                  MOV RBP,RSP
00d1c0d6  4881ec30010000          SUB RSP,0x130
00d1c0dd  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00d1c0e5  66440fd6bc2428010000    MOVQ qword ptr [RSP + 0x128],XMM15
00d1c0ef  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00d1c0f7  c644246700              MOV byte ptr [RSP + 0x67],0x0
00d1c0fc  48c744247000000000      MOV qword ptr [RSP + 0x70],0x0
00d1c105  440f11bc2498000000      MOVUPS xmmword ptr [RSP + 0x98],XMM15
00d1c10e  e80d3c6fff              CALL 0x0040fd20
00d1c113  488d0da6e32100          LEA RCX,[0xf3a4c0]
00d1c11a  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d1c122  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d1c12a  488d05f47e3f00          LEA RAX,[0x1114025]
00d1c131  bb20000000              MOV EBX,0x20
00d1c136  488d8c2498000000        LEA RCX,[RSP + 0x98]
00d1c13e  bf01000000              MOV EDI,0x1
00d1c143  4889fe                  MOV RSI,RDI
00d1c146  e875407eff              CALL 0x005001c0
00d1c14b  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d1c153  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d1c158  488b0d31625401          MOV RCX,qword ptr [0x02262390]
00d1c15f  4889df                  MOV RDI,RBX
00d1c162  4889cb                  MOV RBX,RCX
00d1c165  4889c1                  MOV RCX,RAX
00d1c168  488d0571772700          LEA RAX,[0xf938e0]
00d1c16f  e80cb96fff              CALL 0x00417a80
00d1c174  84db                    TEST BL,BL
00d1c176  0f8517020000            JNZ 0x00d1c393
00d1c17c  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00d1c184  4885d2                  TEST RDX,RDX
00d1c187  0f84f1010000            JZ 0x00d1c37e
00d1c18d  90                      NOP
00d1c18e  31c0                    XOR EAX,EAX
00d1c190  488d1579cf5701          LEA RDX,[0x2299110]
00d1c197  be01000000              MOV ESI,0x1
00d1c19c  f00fb132                CMPXCHG.LOCK dword ptr [RDX],ESI
00d1c1a0  0f94c2                  SETZ DL
00d1c1a3  84d2                    TEST DL,DL
00d1c1a5  750c                    JNZ 0x00d1c1b3
00d1c1a7  488d0562cf5701          LEA RAX,[0x2299110]
00d1c1ae  e8cd2a76ff              CALL 0x0047ec80
00d1c1b3  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00d1c1bc  488d153d020000          LEA RDX,[0xd1c400]
00d1c1c3  4889942488000000        MOV qword ptr [RSP + 0x88],RDX
00d1c1cb  488d153ecf5701          LEA RDX,[0x2299110]
00d1c1d2  4889942490000000        MOV qword ptr [RSP + 0x90],RDX
00d1c1da  488d942488000000        LEA RDX,[RSP + 0x88]
00d1c1e2  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00d1c1ea  c644246701              MOV byte ptr [RSP + 0x67],0x1
00d1c1ef  488b1d9a615401          MOV RBX,qword ptr [0x02262390]
00d1c1f6  488d05e3762700          LEA RAX,[0xf938e0]
00d1c1fd  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d1c205  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d1c20a  e871b86fff              CALL 0x00417a80
00d1c20f  84db                    TEST BL,BL
00d1c211  7428                    JZ 0x00d1c23b
00d1c213  488b00                  MOV RAX,qword ptr [RAX]
00d1c216  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d1c21b  c644246700              MOV byte ptr [RSP + 0x67],0x0
00d1c220  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d1c228  488b02                  MOV RAX,qword ptr [RDX]
00d1c22b  ffd0                    CALL RAX
00d1c22d  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d1c232  4881c430010000          ADD RSP,0x130
00d1c239  5d                      POP RBP
00d1c23a  c3                      RET
00d1c23b  488dbc24c8000000        LEA RDI,[RSP + 0xc8]
00d1c243  488d358e9fde00          LEA RSI,[0x1b061d8]
00d1c24a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1c24f  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1c254  e8938475ff              CALL 0x004746ec
00d1c259  488b6d00                MOV RBP,qword ptr [RBP]
00d1c25d  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d1c265  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d1c26d  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d1c272  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00d1c27a  4889e7                  MOV RDI,RSP
00d1c27d  488db424c8000000        LEA RSI,[RSP + 0xc8]
00d1c285  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1c28a  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1c28f  e8588475ff              CALL 0x004746ec
00d1c294  488b6d00                MOV RBP,qword ptr [RBP]
00d1c298  e86322dcff              CALL 0x00ade500
00d1c29d  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00d1c2a6  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00d1c2af  488d0dda46ca00          LEA RCX,[0x19c0990]
00d1c2b6  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d1c2be  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00d1c2c6  488d05bb46ca00          LEA RAX,[0x19c0988]
00d1c2cd  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d1c2d5  488d05a446ca00          LEA RAX,[0x19c0980]
00d1c2dc  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00d1c2e4  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00d1c2ec  bb04000000              MOV EBX,0x4
00d1c2f1  4889d9                  MOV RCX,RBX
00d1c2f4  e86723dcff              CALL 0x00ade660
00d1c2f9  0f1f8000000000          NOP dword ptr [RAX]
00d1c300  4885db                  TEST RBX,RBX
00d1c303  0f859b000000            JNZ 0x00d1c3a4
00d1c309  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d1c30e  488b1d7b605401          MOV RBX,qword ptr [0x02262390]
00d1c315  488d05c4752700          LEA RAX,[0xf938e0]
00d1c31c  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d1c324  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d1c329  e832bb6fff              CALL 0x00417e60
00d1c32e  8400                    TEST byte ptr [RAX],AL
00d1c330  833da9d2570100          CMP dword ptr [0x022995e0],0x0
00d1c337  7509                    JNZ 0x00d1c342
00d1c339  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d1c33e  6690                    NOP
00d1c340  eb14                    JMP 0x00d1c356
00d1c342  e8797975ff              CALL 0x00473cc0
00d1c347  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00d1c34c  49890b                  MOV qword ptr [R11],RCX
00d1c34f  488b18                  MOV RBX,qword ptr [RAX]
00d1c352  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d1c356  488908                  MOV qword ptr [RAX],RCX
00d1c359  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d1c35e  c644246700              MOV byte ptr [RSP + 0x67],0x0
00d1c363  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00d1c36b  488b02                  MOV RAX,qword ptr [RDX]
00d1c36e  ffd0                    CALL RAX
00d1c370  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d1c375  4881c430010000          ADD RSP,0x130
00d1c37c  5d                      POP RBP
00d1c37d  c3                      RET
00d1c37e  6690                    NOP
00d1c380  e87b51dbff              CALL 0x00ad1500
00d1c385  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d1c38a  4881c430010000          ADD RSP,0x130
00d1c391  5d                      POP RBP
00d1c392  c3                      RET
00d1c393  488b00                  MOV RAX,qword ptr [RAX]
00d1c396  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d1c39b  4881c430010000          ADD RSP,0x130
00d1c3a2  5d                      POP RBP
00d1c3a3  c3                      RET
00d1c3a4  7404                    JZ 0x00d1c3aa
00d1c3a6  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1c3aa  4889d8                  MOV RAX,RBX
00d1c3ad  4889cb                  MOV RBX,RCX
00d1c3b0  e80b0872ff              CALL 0x0043cbc0
00d1c3c9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1c3ce  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1c3d3  e8085a75ff              CALL 0x00471de0
00d1c3d8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1c3dd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1c3e2  e9d9fcffff              JMP 0x00d1c0c0
