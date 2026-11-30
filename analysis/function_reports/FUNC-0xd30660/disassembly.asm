// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).ServeHTTP.func1
// function_id: FUNC-0xd30660
// entry: 0xd30660  body_end(excl): 0xd30749
// instructions: 59

00d30660  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d30664  0f86d1000000            JBE 0x00d3073b
00d3066a  55                      PUSH RBP
00d3066b  4889e5                  MOV RBP,RSP
00d3066e  4883ec48                SUB RSP,0x48
00d30672  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d30676  488b99e8000000          MOV RBX,qword ptr [RCX + 0xe8]
00d3067d  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d30681  4889742438              MOV qword ptr [RSP + 0x38],RSI
00d30686  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00d3068a  48897c2430              MOV qword ptr [RSP + 0x30],RDI
00d3068f  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d30693  4c89442428              MOV qword ptr [RSP + 0x28],R8
00d30698  4c8b4a30                MOV R9,qword ptr [RDX + 0x30]
00d3069c  4c894c2418              MOV qword ptr [RSP + 0x18],R9
00d306a1  4885db                  TEST RBX,RBX
00d306a4  7409                    JZ 0x00d306af
00d306a6  488b89f0000000          MOV RCX,qword ptr [RCX + 0xf0]
00d306ad  eb0e                    JMP 0x00d306bd
00d306af  488d1dfa00dd00          LEA RBX,[0x1b007b0]
00d306b6  488d0d03875601          LEA RCX,[0x2298dc0]
00d306bd  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00d306c1  4889542420              MOV qword ptr [RSP + 0x20],RDX
00d306c6  488b5b20                MOV RBX,qword ptr [RBX + 0x20]
00d306ca  4889c8                  MOV RAX,RCX
00d306cd  ffd3                    CALL RBX
00d306cf  31db                    XOR EBX,EBX
00d306d1  e82aab6dff              CALL 0x0040b200
00d306d6  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d306db  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d306e0  488b01                  MOV RAX,qword ptr [RCX]
00d306e3  488d5c2440              LEA RBX,[RSP + 0x40]
00d306e8  e8f39d6dff              CALL 0x0040a4e0
00d306ed  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d306f2  488b4110                MOV RAX,qword ptr [RCX + 0x10]
00d306f6  4885c0                  TEST RAX,RAX
00d306f9  740a                    JZ 0x00d30705
00d306fb  31db                    XOR EBX,EBX
00d306fd  0f1f00                  NOP dword ptr [RAX]
00d30700  e8fbaa6dff              CALL 0x0040b200
00d30705  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d3070a  80781a00                CMP byte ptr [RAX + 0x1a],0x0
00d3070e  7425                    JZ 0x00d30735
00d30710  80781b00                CMP byte ptr [RAX + 0x1b],0x0
00d30714  751f                    JNZ 0x00d30735
00d30716  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d3071b  8b5270                  MOV EDX,dword ptr [RDX + 0x70]
00d3071e  4863d2                  MOVSXD RDX,EDX
00d30721  4885d2                  TEST RDX,RDX
00d30724  750f                    JNZ 0x00d30735
00d30726  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d3072b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d30730  e8ab050000              CALL 0x00d30ce0
00d30735  4883c448                ADD RSP,0x48
00d30739  5d                      POP RBP
00d3073a  c3                      RET
00d3073b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d30740  e8fb1574ff              CALL 0x00471d40
00d30745  e916ffffff              JMP 0x00d30660
