// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).getStream
// function_id: FUNC-0xd31100
// entry: 0xd31100  body_end(excl): 0xd31206
// instructions: 57

00d31100  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31104  0f86d5000000            JBE 0x00d311df
00d3110a  55                      PUSH RBP
00d3110b  4889e5                  MOV RBP,RSP
00d3110e  4883ec48                SUB RSP,0x48
00d31112  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d31117  66440fd67c2440          MOVQ qword ptr [RSP + 0x40],XMM15
00d3111e  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d31123  48c744242800000000      MOV qword ptr [RSP + 0x28],0x0
00d3112c  ba01000000              MOV EDX,0x1
00d31131  f00fc15048              XADD.LOCK dword ptr [RAX + 0x48],EDX
00d31136  ffc2                    INC EDX
00d31138  85d2                    TEST EDX,EDX
00d3113a  7d2e                    JGE 0x00d3116a
00d3113c  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d31141  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d31146  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d3114b  488d5044                LEA RDX,[RAX + 0x44]
00d3114f  31db                    XOR EBX,EBX
00d31151  31c9                    XOR ECX,ECX
00d31153  4889d0                  MOV RAX,RDX
00d31156  e845e873ff              CALL 0x0046f9a0
00d3115b  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d31160  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00d31165  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d3116a  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00d31170  488d15a9000000          LEA RDX,[0xd31220]
00d31177  4889542430              MOV qword ptr [RSP + 0x30],RDX
00d3117c  488d5038                LEA RDX,[RAX + 0x38]
00d31180  4889542438              MOV qword ptr [RSP + 0x38],RDX
00d31185  488d542430              LEA RDX,[RSP + 0x30]
00d3118a  4889542440              MOV qword ptr [RSP + 0x40],RDX
00d3118f  c644242701              MOV byte ptr [RSP + 0x27],0x1
00d31194  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d31198  488d0541b52500          LEA RAX,[0xf8c6e0]
00d3119f  4889cf                  MOV RDI,RCX
00d311a2  4889d9                  MOV RCX,RBX
00d311a5  4889d3                  MOV RBX,RDX
00d311a8  e813656eff              CALL 0x004176c0
00d311ad  488b10                  MOV RDX,qword ptr [RAX]
00d311b0  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d311b5  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d311ba  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d311bf  488b32                  MOV RSI,qword ptr [RDX]
00d311c2  ffd6                    CALL RSI
00d311c4  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d311c9  4883c448                ADD RSP,0x48
00d311cd  5d                      POP RBP
00d311ce  c3                      RET
00d311df  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d311e4  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d311e9  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d311ee  e8ed0b74ff              CALL 0x00471de0
00d311f3  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d311f8  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d311fd  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d31202  e9f9feffff              JMP 0x00d31100
