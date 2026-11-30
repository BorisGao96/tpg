// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsOpenLocationSuffixBool
// function_id: FUNC-0xd19fe0
// entry: 0xd19fe0  body_end(excl): 0xd1a084
// instructions: 47

00d19fe0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19fe4  0f867c000000            JBE 0x00d1a066
00d19fea  55                      PUSH RBP
00d19feb  4889e5                  MOV RBP,RSP
00d19fee  4883ec18                SUB RSP,0x18
00d19ff2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19ff7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19ffc  0f1f4000                NOP dword ptr [RAX]
00d1a000  e8bbd4ffff              CALL 0x00d174c0
00d1a005  84c0                    TEST AL,AL
00d1a007  7542                    JNZ 0x00d1a04b
00d1a009  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1a00e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d1a012  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1a017  488d1d27d33e00          LEA RBX,[0x1107345]
00d1a01e  b917000000              MOV ECX,0x17
00d1a023  ffd2                    CALL RDX
00d1a025  84c9                    TEST CL,CL
00d1a027  741a                    JZ 0x00d1a043
00d1a029  4885c0                  TEST RAX,RAX
00d1a02c  7415                    JZ 0x00d1a043
00d1a02e  488d15cb042200          LEA RDX,[0xf3a500]
00d1a035  4839d0                  CMP RAX,RDX
00d1a038  7519                    JNZ 0x00d1a053
00d1a03a  0fb603                  MOVZX EAX,byte ptr [RBX]
00d1a03d  4883c418                ADD RSP,0x18
00d1a041  5d                      POP RBP
00d1a042  c3                      RET
00d1a043  31c0                    XOR EAX,EAX
00d1a045  4883c418                ADD RSP,0x18
00d1a049  5d                      POP RBP
00d1a04a  c3                      RET
00d1a04b  31c0                    XOR EAX,EAX
00d1a04d  4883c418                ADD RSP,0x18
00d1a051  5d                      POP RBP
00d1a052  c3                      RET
00d1a053  4889d3                  MOV RBX,RDX
00d1a056  488d0dc3aa2500          LEA RCX,[0xf74b20]
00d1a05d  0f1f00                  NOP dword ptr [RAX]
00d1a060  e8db586fff              CALL 0x0040f940
00d1a066  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1a06b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1a070  e86b7d75ff              CALL 0x00471de0
00d1a075  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1a07a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1a07f  90                      NOP
00d1a080  e95bffffff              JMP 0x00d19fe0
