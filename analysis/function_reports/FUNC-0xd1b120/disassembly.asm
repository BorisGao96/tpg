// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ModelString
// function_id: FUNC-0xd1b120
// entry: 0xd1b120  body_end(excl): 0xd1b1c8
// instructions: 48

00d1b120  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1b124  0f8681000000            JBE 0x00d1b1ab
00d1b12a  55                      PUSH RBP
00d1b12b  4889e5                  MOV RBP,RSP
00d1b12e  4883ec18                SUB RSP,0x18
00d1b132  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1b137  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d1b13c  0f1f4000                NOP dword ptr [RAX]
00d1b140  e87bc3ffff              CALL 0x00d174c0
00d1b145  84c0                    TEST AL,AL
00d1b147  7548                    JNZ 0x00d1b191
00d1b149  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1b14e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1b152  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1b157  488d1d643d3d00          LEA RBX,[0x10eeec2]
00d1b15e  b905000000              MOV ECX,0x5
00d1b163  ffd2                    CALL RDX
00d1b165  84c9                    TEST CL,CL
00d1b167  741e                    JZ 0x00d1b187
00d1b169  4885c0                  TEST RAX,RAX
00d1b16c  7419                    JZ 0x00d1b187
00d1b16e  488d154bf32100          LEA RDX,[0xf3a4c0]
00d1b175  4839d0                  CMP RAX,RDX
00d1b178  7521                    JNZ 0x00d1b19b
00d1b17a  488b03                  MOV RAX,qword ptr [RBX]
00d1b17d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d1b181  4883c418                ADD RSP,0x18
00d1b185  5d                      POP RBP
00d1b186  c3                      RET
00d1b187  31c0                    XOR EAX,EAX
00d1b189  31db                    XOR EBX,EBX
00d1b18b  4883c418                ADD RSP,0x18
00d1b18f  5d                      POP RBP
00d1b190  c3                      RET
00d1b191  31c0                    XOR EAX,EAX
00d1b193  31db                    XOR EBX,EBX
00d1b195  4883c418                ADD RSP,0x18
00d1b199  5d                      POP RBP
00d1b19a  c3                      RET
00d1b19b  4889d3                  MOV RBX,RDX
00d1b19e  488d0d7b992500          LEA RCX,[0xf74b20]
00d1b1a5  e896476fff              CALL 0x0040f940
00d1b1ab  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1b1b0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1b1b5  e8266c75ff              CALL 0x00471de0
00d1b1ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1b1bf  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1b1c4  e957ffffff              JMP 0x00d1b120
