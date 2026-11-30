// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.MMApiUserString
// function_id: FUNC-0xd1b360
// entry: 0xd1b360  body_end(excl): 0xd1b408
// instructions: 48

00d1b360  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b364  0f8681000000            JBE 0x00d1b3eb
00d1b36a  55                      PUSH RBP
00d1b36b  4889e5                  MOV RBP,RSP
00d1b36e  4883ec18                SUB RSP,0x18
00d1b372  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b377  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b37c  0f1f4000                NOP dword ptr [RAX]
00d1b380  e83bc1ffff              CALL 0x00d174c0
00d1b385  84c0                    TEST AL,AL
00d1b387  7548                    JNZ 0x00d1b3d1
00d1b389  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b38e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b392  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b397  488d1d5bdf3d00          LEA RBX,[0x10f92f9]
00d1b39e  b90b000000              MOV ECX,0xb
00d1b3a3  ffd2                    CALL RDX
00d1b3a5  84c9                    TEST CL,CL
00d1b3a7  741e                    JZ 0x00d1b3c7
00d1b3a9  4885c0                  TEST RAX,RAX
00d1b3ac  7419                    JZ 0x00d1b3c7
00d1b3ae  488d150bf12100          LEA RDX,[0xf3a4c0]
00d1b3b5  4839d0                  CMP RAX,RDX
00d1b3b8  7521                    JNZ 0x00d1b3db
00d1b3ba  488b03                  MOV RAX,qword ptr [RBX]
00d1b3bd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b3c1  4883c418                ADD RSP,0x18
00d1b3c5  5d                      POP RBP
00d1b3c6  c3                      RET
00d1b3c7  31c0                    XOR EAX,EAX
00d1b3c9  31db                    XOR EBX,EBX
00d1b3cb  4883c418                ADD RSP,0x18
00d1b3cf  5d                      POP RBP
00d1b3d0  c3                      RET
00d1b3d1  31c0                    XOR EAX,EAX
00d1b3d3  31db                    XOR EBX,EBX
00d1b3d5  4883c418                ADD RSP,0x18
00d1b3d9  5d                      POP RBP
00d1b3da  c3                      RET
00d1b3db  4889d3                  MOV RBX,RDX
00d1b3de  488d0d3b972500          LEA RCX,[0xf74b20]
00d1b3e5  e856456fff              CALL 0x0040f940
00d1b3eb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b3f0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b3f5  e8e66975ff              CALL 0x00471de0
00d1b3fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b3ff  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b404  e957ffffff              JMP 0x00d1b360
