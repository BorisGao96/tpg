// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IpString
// function_id: FUNC-0xd177e0
// entry: 0xd177e0  body_end(excl): 0xd17888
// instructions: 48

00d177e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d177e4  0f8681000000            JBE 0x00d1786b
00d177ea  55                      PUSH RBP
00d177eb  4889e5                  MOV RBP,RSP
00d177ee  4883ec18                SUB RSP,0x18
00d177f2  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d177f7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d177fc  0f1f4000                NOP dword ptr [RAX]
00d17800  e8bbfcffff              CALL 0x00d174c0
00d17805  84c0                    TEST AL,AL
00d17807  7548                    JNZ 0x00d17851
00d17809  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1780e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d17812  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d17817  488d1d46163d00          LEA RBX,[0x10e8e64]
00d1781e  b902000000              MOV ECX,0x2
00d17823  ffd2                    CALL RDX
00d17825  84c9                    TEST CL,CL
00d17827  741e                    JZ 0x00d17847
00d17829  4885c0                  TEST RAX,RAX
00d1782c  7419                    JZ 0x00d17847
00d1782e  488d158b2c2200          LEA RDX,[0xf3a4c0]
00d17835  4839d0                  CMP RAX,RDX
00d17838  7521                    JNZ 0x00d1785b
00d1783a  488b03                  MOV RAX,qword ptr [RBX]
00d1783d  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d17841  4883c418                ADD RSP,0x18
00d17845  5d                      POP RBP
00d17846  c3                      RET
00d17847  31c0                    XOR EAX,EAX
00d17849  31db                    XOR EBX,EBX
00d1784b  4883c418                ADD RSP,0x18
00d1784f  5d                      POP RBP
00d17850  c3                      RET
00d17851  31c0                    XOR EAX,EAX
00d17853  31db                    XOR EBX,EBX
00d17855  4883c418                ADD RSP,0x18
00d17859  5d                      POP RBP
00d1785a  c3                      RET
00d1785b  4889d3                  MOV RBX,RDX
00d1785e  488d0dbbd22500          LEA RCX,[0xf74b20]
00d17865  e8d6806fff              CALL 0x0040f940
00d1786b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d17870  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d17875  e866a575ff              CALL 0x00471de0
00d1787a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1787f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d17884  e957ffffff              JMP 0x00d177e0
