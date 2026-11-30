// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).Publish
// function_id: FUNC-0xd30ee0
// entry: 0xd30ee0  body_end(excl): 0xd31024
// instructions: 66

00d30ee0  4c8d6424e8              LEA R12,[RSP + -0x18]
00d30ee5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d30ee9  0f8600010000            JBE 0x00d30fef
00d30eef  55                      PUSH RBP
00d30ef0  4889e5                  MOV RBP,RSP
00d30ef3  4881ec90000000          SUB RSP,0x90
00d30efa  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d30f02  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00d30f07  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00d30f0f  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d30f14  e8e7010000              CALL 0x00d31100
00d30f19  4885c0                  TEST RAX,RAX
00d30f1c  747e                    JZ 0x00d30f9c
00d30f1e  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d30f22  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d30f27  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00d30f2b  4889542440              MOV qword ptr [RSP + 0x40],RDX
00d30f30  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d30f35  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00d30f3a  e841030000              CALL 0x00d31280
00d30f3f  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d30f44  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00d30f4a  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00d30f53  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00d30f58  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d30f60  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d30f65  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d30f6a  488d4c2438              LEA RCX,[RSP + 0x38]
00d30f6f  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d30f74  488d442470              LEA RAX,[RSP + 0x70]
00d30f79  488d5c2430              LEA RBX,[RSP + 0x30]
00d30f7e  31c9                    XOR ECX,ECX
00d30f80  bf01000000              MOV EDI,0x1
00d30f85  4889fe                  MOV RSI,RDI
00d30f88  41b801000000            MOV R8D,0x1
00d30f8e  e8edf071ff              CALL 0x00450080
00d30f93  4881c490000000          ADD RSP,0x90
00d30f9a  5d                      POP RBP
00d30f9b  c3                      RET
00d30f9c  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00d30fa2  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00d30faa  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00d30fb2  e869ed6dff              CALL 0x0040fd20
00d30fb7  488d0d02952000          LEA RCX,[0xf3a4c0]
00d30fbe  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d30fc3  4889442468              MOV qword ptr [RSP + 0x68],RAX
00d30fc8  488d051fe63c00          LEA RAX,[0x10ff5ee]
00d30fcf  bb11000000              MOV EBX,0x11
00d30fd4  488d4c2460              LEA RCX,[RSP + 0x60]
00d30fd9  bf01000000              MOV EDI,0x1
00d30fde  4889fe                  MOV RSI,RDI
00d30fe1  e81ac37cff              CALL 0x004fd300
00d30fe6  4881c490000000          ADD RSP,0x90
00d30fed  5d                      POP RBP
00d30fee  c3                      RET
00d30fef  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d30ff4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d30ff9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d30ffe  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d31003  e8d80d74ff              CALL 0x00471de0
00d31008  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3100d  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d31012  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d31017  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d3101c  0f1f4000                NOP dword ptr [RAX]
00d31020  e9bbfeffff              JMP 0x00d30ee0
