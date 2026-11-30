// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.RequestModelString
// function_id: FUNC-0xd17960
// entry: 0xd17960  body_end(excl): 0xd17a08
// instructions: 48

00d17960  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17964  0f8681000000            JBE 0x00d179eb
00d1796a  55                      PUSH RBP
00d1796b  4889e5                  MOV RBP,RSP
00d1796e  4883ec18                SUB RSP,0x18
00d17972  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d17977  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1797c  0f1f4000                NOP dword ptr [RAX]
00d17980  e83bfbffff              CALL 0x00d174c0
00d17985  84c0                    TEST AL,AL
00d17987  7548                    JNZ 0x00d179d1
00d17989  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1798e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17992  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17997  488d1d5f353e00          LEA RBX,[0x10faefd]
00d1799e  b90d000000              MOV ECX,0xd
00d179a3  ffd2                    CALL RDX
00d179a5  84c9                    TEST CL,CL
00d179a7  741e                    JZ 0x00d179c7
00d179a9  4885c0                  TEST RAX,RAX
00d179ac  7419                    JZ 0x00d179c7
00d179ae  488d150b2b2200          LEA RDX,[0xf3a4c0]
00d179b5  4839d0                  CMP RAX,RDX
00d179b8  7521                    JNZ 0x00d179db
00d179ba  488b03                  MOV RAX,qword ptr [RBX]
00d179bd  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d179c1  4883c418                ADD RSP,0x18
00d179c5  5d                      POP RBP
00d179c6  c3                      RET
00d179c7  31c0                    XOR EAX,EAX
00d179c9  31db                    XOR EBX,EBX
00d179cb  4883c418                ADD RSP,0x18
00d179cf  5d                      POP RBP
00d179d0  c3                      RET
00d179d1  31c0                    XOR EAX,EAX
00d179d3  31db                    XOR EBX,EBX
00d179d5  4883c418                ADD RSP,0x18
00d179d9  5d                      POP RBP
00d179da  c3                      RET
00d179db  4889d3                  MOV RBX,RDX
00d179de  488d0d3bd12500          LEA RCX,[0xf74b20]
00d179e5  e8567f6fff              CALL 0x0040f940
00d179eb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d179f0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d179f5  e8e6a375ff              CALL 0x00471de0
00d179fa  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d179ff  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17a04  e957ffffff              JMP 0x00d17960
