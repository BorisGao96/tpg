// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkFunctionParamExist
// function_id: FUNC-0xe65820
// entry: 0xe65820  body_end(excl): 0xe659cf
// instructions: 98

00e65820  4c8d6424e8              LEA R12,[RSP + -0x18]
00e65825  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e65829  0f8697010000            JBE 0x00e659c6
00e6582f  55                      PUSH RBP
00e65830  4889e5                  MOV RBP,RSP
00e65833  4881ec90000000          SUB RSP,0x90
00e6583a  488d05bf1a1800          LEA RAX,[0xfe7300]
00e65841  e83acb5aff              CALL 0x00412380
00e65846  48c70000000000          MOV qword ptr [RAX],0x0
00e6584d  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00e65855  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e6585d  488d159c6f1200          LEA RDX,[0xf8c800]
00e65864  4839d1                  CMP RCX,RDX
00e65867  750a                    JNZ 0x00e65873
00e65869  488b8c2410010000        MOV RCX,qword ptr [RSP + 0x110]
00e65871  eb05                    JMP 0x00e65878
00e65873  b900000000              MOV ECX,0x0
00e65878  0f8584000000            JNZ 0x00e65902
00e6587e  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e65883  4889d0                  MOV RAX,RDX
00e65886  4889cb                  MOV RBX,RCX
00e65889  e8d2c36bff              CALL 0x00521c60
00e6588e  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e65893  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e65898  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00e6589d  0f1f00                  NOP dword ptr [RAX]
00e658a0  e8fb5a6cff              CALL 0x0052b3a0
00e658a5  84c0                    TEST AL,AL
00e658a7  7459                    JZ 0x00e65902
00e658a9  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e658ae  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e658b3  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e658b8  488d3d21950a00          LEA RDI,[0xf0ede0]
00e658bf  488b742458              MOV RSI,qword ptr [RSP + 0x58]
00e658c4  e8375b6bff              CALL 0x0051b400
00e658c9  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e658ce  48837a0808              CMP qword ptr [RDX + 0x8],0x8
00e658d3  752d                    JNZ 0x00e65902
00e658d5  488b32                  MOV RSI,qword ptr [RDX]
00e658d8  48bf66756e6374696f6e    MOV RDI,0x6e6f6974636e7566
00e658e2  48393e                  CMP qword ptr [RSI],RDI
00e658e5  751b                    JNZ 0x00e65902
00e658e7  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00e658ef  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e658f7  4c89442440              MOV qword ptr [RSP + 0x40],R8
00e658fc  31c0                    XOR EAX,EAX
00e658fe  6690                    NOP
00e65900  eb1e                    JMP 0x00e65920
00e65902  b801000000              MOV EAX,0x1
00e65907  4881c490000000          ADD RSP,0x90
00e6590e  5d                      POP RBP
00e6590f  c3                      RET
00e65910  4883c630                ADD RSI,0x30
00e65914  48ffc0                  INC RAX
00e65917  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e65920  4c39c0                  CMP RAX,R8
00e65923  0f8d92000000            JGE 0x00e659bb
00e65929  0f1006                  MOVUPS XMM0,xmmword ptr [RSI]
00e6592c  0f11442460              MOVUPS xmmword ptr [RSP + 0x60],XMM0
00e65931  0f104610                MOVUPS XMM0,xmmword ptr [RSI + 0x10]
00e65935  0f11442470              MOVUPS xmmword ptr [RSP + 0x70],XMM0
00e6593a  0f104620                MOVUPS XMM0,xmmword ptr [RSI + 0x20]
00e6593e  0f11842480000000        MOVUPS xmmword ptr [RSP + 0x80],XMM0
00e65946  48837c246808            CMP qword ptr [RSP + 0x68],0x8
00e6594c  75c2                    JNZ 0x00e65910
00e6594e  4c8b4c2460              MOV R9,qword ptr [RSP + 0x60]
00e65953  493939                  CMP qword ptr [R9],RDI
00e65956  75b8                    JNZ 0x00e65910
00e65958  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00e6595d  498b4908                MOV RCX,qword ptr [R9 + 0x8]
00e65961  48394a18                CMP qword ptr [RDX + 0x18],RCX
00e65965  7404                    JZ 0x00e6596b
00e65967  31c9                    XOR ECX,ECX
00e65969  eb3a                    JMP 0x00e659a5
00e6596b  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e65970  4889742450              MOV qword ptr [RSP + 0x50],RSI
00e65975  498b01                  MOV RAX,qword ptr [R9]
00e65978  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e6597c  0f1f4000                NOP dword ptr [RAX]
00e65980  e8fb1d5aff              CALL 0x00407780
00e65985  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e6598a  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00e6598f  48bf66756e6374696f6e    MOV RDI,0x6e6f6974636e7566
00e65999  4c8b442440              MOV R8,qword ptr [RSP + 0x40]
00e6599e  89c1                    MOV ECX,EAX
00e659a0  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e659a5  84c9                    TEST CL,CL
00e659a7  0f8463ffffff            JZ 0x00e65910
00e659ad  b801000000              MOV EAX,0x1
00e659b2  4881c490000000          ADD RSP,0x90
00e659b9  5d                      POP RBP
00e659ba  c3                      RET
00e659bb  31c0                    XOR EAX,EAX
00e659bd  4881c490000000          ADD RSP,0x90
00e659c4  5d                      POP RBP
00e659c5  c3                      RET
00e659c6  e815c460ff              CALL 0x00471de0
00e659cb  e950feffff              JMP 0x00e65820
