// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventStreamReader).ReadEvent
// function_id: FUNC-0xd2f5a0
// entry: 0xd2f5a0  body_end(excl): 0xd2f6ce
// instructions: 85

00d2f5a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f5a4  0f8610010000            JBE 0x00d2f6ba
00d2f5aa  55                      PUSH RBP
00d2f5ab  4889e5                  MOV RBP,RSP
00d2f5ae  4883ec30                SUB RSP,0x30
00d2f5b2  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d2f5b7  488b08                  MOV RCX,qword ptr [RAX]
00d2f5ba  4889c8                  MOV RAX,RCX
00d2f5bd  0f1f00                  NOP dword ptr [RAX]
00d2f5c0  e85b9b87ff              CALL 0x005a9120
00d2f5c5  84c0                    TEST AL,AL
00d2f5c7  0f85cf000000            JNZ 0x00d2f69c
00d2f5cd  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d2f5d2  488b12                  MOV RDX,qword ptr [RDX]
00d2f5d5  488b4260                MOV RAX,qword ptr [RDX + 0x60]
00d2f5d9  0f1f8000000000          NOP dword ptr [RAX]
00d2f5e0  48390529385101          CMP qword ptr [0x02242e10],RAX
00d2f5e7  7527                    JNZ 0x00d2f610
00d2f5e9  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d2f5ee  488b5a68                MOV RBX,qword ptr [RDX + 0x68]
00d2f5f2  488b0d1f385101          MOV RCX,qword ptr [0x02242e18]
00d2f5f9  e882936dff              CALL 0x00408980
00d2f5fe  6690                    NOP
00d2f600  84c0                    TEST AL,AL
00d2f602  7407                    JZ 0x00d2f60b
00d2f604  4531c0                  XOR R8D,R8D
00d2f607  31d2                    XOR EDX,EDX
00d2f609  eb0d                    JMP 0x00d2f618
00d2f60b  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d2f610  4c8b4260                MOV R8,qword ptr [RDX + 0x60]
00d2f614  488b5268                MOV RDX,qword ptr [RDX + 0x68]
00d2f618  4d85c0                  TEST R8,R8
00d2f61b  7464                    JZ 0x00d2f681
00d2f61d  0f1f00                  NOP dword ptr [RAX]
00d2f620  4c3905292d5101          CMP qword ptr [0x02242350],R8
00d2f627  752a                    JNZ 0x00d2f653
00d2f629  4889542420              MOV qword ptr [RSP + 0x20],RDX
00d2f62e  4c89442418              MOV qword ptr [RSP + 0x18],R8
00d2f633  488b0d1e2d5101          MOV RCX,qword ptr [0x02242358]
00d2f63a  4c89c0                  MOV RAX,R8
00d2f63d  4889d3                  MOV RBX,RDX
00d2f640  e83b936dff              CALL 0x00408980
00d2f645  84c0                    TEST AL,AL
00d2f647  751d                    JNZ 0x00d2f666
00d2f649  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d2f64e  4c8b442418              MOV R8,qword ptr [RSP + 0x18]
00d2f653  31c0                    XOR EAX,EAX
00d2f655  31db                    XOR EBX,EBX
00d2f657  4889d9                  MOV RCX,RBX
00d2f65a  4c89c7                  MOV RDI,R8
00d2f65d  4889d6                  MOV RSI,RDX
00d2f660  4883c430                ADD RSP,0x30
00d2f664  5d                      POP RBP
00d2f665  c3                      RET
00d2f666  488b3da3375101          MOV RDI,qword ptr [0x02242e10]
00d2f66d  488b35a4375101          MOV RSI,qword ptr [0x02242e18]
00d2f674  31c0                    XOR EAX,EAX
00d2f676  31db                    XOR EBX,EBX
00d2f678  4889d9                  MOV RCX,RBX
00d2f67b  4883c430                ADD RSP,0x30
00d2f67f  5d                      POP RBP
00d2f680  c3                      RET
00d2f681  488b3d88375101          MOV RDI,qword ptr [0x02242e10]
00d2f688  488b3589375101          MOV RSI,qword ptr [0x02242e18]
00d2f68f  31c0                    XOR EAX,EAX
00d2f691  31db                    XOR EBX,EBX
00d2f693  4889d9                  MOV RCX,RBX
00d2f696  4883c430                ADD RSP,0x30
00d2f69a  5d                      POP RBP
00d2f69b  c3                      RET
00d2f69c  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d2f6a1  488b12                  MOV RDX,qword ptr [RDX]
00d2f6a4  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d2f6a8  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00d2f6ac  488b4a30                MOV RCX,qword ptr [RDX + 0x30]
00d2f6b0  31ff                    XOR EDI,EDI
00d2f6b2  31f6                    XOR ESI,ESI
00d2f6b4  4883c430                ADD RSP,0x30
00d2f6b8  5d                      POP RBP
00d2f6b9  c3                      RET
00d2f6ba  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f6bf  90                      NOP
00d2f6c0  e81b2774ff              CALL 0x00471de0
00d2f6c5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f6ca  e9d1feffff              JMP 0x00d2f5a0
