// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/util::app/internal/pkg/util.ContextIsNil
// function_id: FUNC-0xd174c0
// entry: 0xd174c0  body_end(excl): 0xd175eb
// instructions: 93

00d174c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d174c4  0f8604010000            JBE 0x00d175ce
00d174ca  55                      PUSH RBP
00d174cb  4889e5                  MOV RBP,RSP
00d174ce  4883ec38                SUB RSP,0x38
00d174d2  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d174d7  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d174dc  0f1f4000                NOP dword ptr [RAX]
00d174e0  4885c0                  TEST RAX,RAX
00d174e3  0f84da000000            JZ 0x00d175c3
00d174e9  7404                    JZ 0x00d174ef
00d174eb  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d174ef  4885c0                  TEST RAX,RAX
00d174f2  7442                    JZ 0x00d17536
00d174f4  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d174f9  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d174fe  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d17503  4885d2                  TEST RDX,RDX
00d17506  7424                    JZ 0x00d1752c
00d17508  440fb64217              MOVZX R8D,byte ptr [RDX + 0x17]
00d1750d  4589c1                  MOV R9D,R8D
00d17510  4183e01f                AND R8D,0x1f
00d17514  4d89c2                  MOV R10,R8
00d17517  490fbae807              BTS R8,0x7
00d1751c  90                      NOP
00d1751d  4c8b5c2430              MOV R11,qword ptr [RSP + 0x30]
00d17522  41f6c120                TEST R9B,0x20
00d17526  4d0f44d0                CMOVZ R10,R8
00d1752a  eb12                    JMP 0x00d1753e
00d1752c  4531d2                  XOR R10D,R10D
00d1752f  31d2                    XOR EDX,EDX
00d17531  4531db                  XOR R11D,R11D
00d17534  eb08                    JMP 0x00d1753e
00d17536  4531d2                  XOR R10D,R10D
00d17539  31d2                    XOR EDX,EDX
00d1753b  4531db                  XOR R11D,R11D
00d1753e  4c89d1                  MOV RCX,R10
00d17541  4183e21f                AND R10D,0x1f
00d17545  90                      NOP
00d17546  4983fa16                CMP R10,0x16
00d1754a  7511                    JNZ 0x00d1755d
00d1754c  4889d0                  MOV RAX,RDX
00d1754f  4c89db                  MOV RBX,R11
00d17552  e8c91379ff              CALL 0x004a8920
00d17557  4889c2                  MOV RDX,RAX
00d1755a  4989db                  MOV R11,RBX
00d1755d  4989c8                  MOV R8,RCX
00d17560  4183e01f                AND R8D,0x1f
00d17564  90                      NOP
00d17565  4983f819                CMP R8,0x19
00d17569  7550                    JNZ 0x00d175bb
00d1756b  4889d0                  MOV RAX,RDX
00d1756e  4c89db                  MOV RBX,R11
00d17571  488d3d3f253d00          LEA RDI,[0x10e9ab7]
00d17578  be03000000              MOV ESI,0x3
00d1757d  0f1f00                  NOP dword ptr [RAX]
00d17580  e89b1b79ff              CALL 0x004a9120
00d17585  4889ca                  MOV RDX,RCX
00d17588  83e11f                  AND ECX,0x1f
00d1758b  90                      NOP
00d1758c  4883f916                CMP RCX,0x16
00d17590  7521                    JNZ 0x00d175b3
00d17592  0fbae209                BT EDX,0x9
00d17596  7304                    JNC 0x00d1759c
00d17598  31c9                    XOR ECX,ECX
00d1759a  eb0f                    JMP 0x00d175ab
00d1759c  0fbae207                BT EDX,0x7
00d175a0  7303                    JNC 0x00d175a5
00d175a2  488b1b                  MOV RBX,qword ptr [RBX]
00d175a5  4885db                  TEST RBX,RBX
00d175a8  0f94c1                  SETZ CL
00d175ab  89c8                    MOV EAX,ECX
00d175ad  4883c438                ADD RSP,0x38
00d175b1  5d                      POP RBP
00d175b2  c3                      RET
00d175b3  31c0                    XOR EAX,EAX
00d175b5  4883c438                ADD RSP,0x38
00d175b9  5d                      POP RBP
00d175ba  c3                      RET
00d175bb  31c0                    XOR EAX,EAX
00d175bd  4883c438                ADD RSP,0x38
00d175c1  5d                      POP RBP
00d175c2  c3                      RET
00d175c3  b801000000              MOV EAX,0x1
00d175c8  4883c438                ADD RSP,0x38
00d175cc  5d                      POP RBP
00d175cd  c3                      RET
00d175ce  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d175d3  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d175d8  e803a875ff              CALL 0x00471de0
00d175dd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d175e2  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d175e7  e9d4feffff              JMP 0x00d174c0
