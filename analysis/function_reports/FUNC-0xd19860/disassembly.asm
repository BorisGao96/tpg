// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.VectorCostInt
// function_id: FUNC-0xd19860
// entry: 0xd19860  body_end(excl): 0xd19904
// instructions: 47

00d19860  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19864  0f867c000000            JBE 0x00d198e6
00d1986a  55                      PUSH RBP
00d1986b  4889e5                  MOV RBP,RSP
00d1986e  4883ec18                SUB RSP,0x18
00d19872  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19877  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1987c  0f1f4000                NOP dword ptr [RAX]
00d19880  e83bdcffff              CALL 0x00d174c0
00d19885  84c0                    TEST AL,AL
00d19887  7542                    JNZ 0x00d198cb
00d19889  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1988e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19892  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19897  488d1d3afa3d00          LEA RBX,[0x10f92d8]
00d1989e  b90b000000              MOV ECX,0xb
00d198a3  ffd2                    CALL RDX
00d198a5  84c9                    TEST CL,CL
00d198a7  741a                    JZ 0x00d198c3
00d198a9  4885c0                  TEST RAX,RAX
00d198ac  7415                    JZ 0x00d198c3
00d198ae  488d154b0e2200          LEA RDX,[0xf3a700]
00d198b5  4839d0                  CMP RAX,RDX
00d198b8  7519                    JNZ 0x00d198d3
00d198ba  488b03                  MOV RAX,qword ptr [RBX]
00d198bd  4883c418                ADD RSP,0x18
00d198c1  5d                      POP RBP
00d198c2  c3                      RET
00d198c3  31c0                    XOR EAX,EAX
00d198c5  4883c418                ADD RSP,0x18
00d198c9  5d                      POP RBP
00d198ca  c3                      RET
00d198cb  31c0                    XOR EAX,EAX
00d198cd  4883c418                ADD RSP,0x18
00d198d1  5d                      POP RBP
00d198d2  c3                      RET
00d198d3  4889d3                  MOV RBX,RDX
00d198d6  488d0d43b22500          LEA RCX,[0xf74b20]
00d198dd  0f1f00                  NOP dword ptr [RAX]
00d198e0  e85b606fff              CALL 0x0040f940
00d198e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d198eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d198f0  e8eb8475ff              CALL 0x00471de0
00d198f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d198fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d198ff  90                      NOP
00d19900  e95bffffff              JMP 0x00d19860
