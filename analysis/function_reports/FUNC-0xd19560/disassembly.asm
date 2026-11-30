// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamValidateCostInt
// function_id: FUNC-0xd19560
// entry: 0xd19560  body_end(excl): 0xd19604
// instructions: 47

00d19560  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19564  0f867c000000            JBE 0x00d195e6
00d1956a  55                      PUSH RBP
00d1956b  4889e5                  MOV RBP,RSP
00d1956e  4883ec18                SUB RSP,0x18
00d19572  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19577  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d1957c  0f1f4000                NOP dword ptr [RAX]
00d19580  e83bdfffff              CALL 0x00d174c0
00d19585  84c0                    TEST AL,AL
00d19587  7542                    JNZ 0x00d195cb
00d19589  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1958e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19592  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19597  488d1d77893e00          LEA RBX,[0x1101f15]
00d1959e  b913000000              MOV ECX,0x13
00d195a3  ffd2                    CALL RDX
00d195a5  84c9                    TEST CL,CL
00d195a7  741a                    JZ 0x00d195c3
00d195a9  4885c0                  TEST RAX,RAX
00d195ac  7415                    JZ 0x00d195c3
00d195ae  488d154b112200          LEA RDX,[0xf3a700]
00d195b5  4839d0                  CMP RAX,RDX
00d195b8  7519                    JNZ 0x00d195d3
00d195ba  488b03                  MOV RAX,qword ptr [RBX]
00d195bd  4883c418                ADD RSP,0x18
00d195c1  5d                      POP RBP
00d195c2  c3                      RET
00d195c3  31c0                    XOR EAX,EAX
00d195c5  4883c418                ADD RSP,0x18
00d195c9  5d                      POP RBP
00d195ca  c3                      RET
00d195cb  31c0                    XOR EAX,EAX
00d195cd  4883c418                ADD RSP,0x18
00d195d1  5d                      POP RBP
00d195d2  c3                      RET
00d195d3  4889d3                  MOV RBX,RDX
00d195d6  488d0d43b52500          LEA RCX,[0xf74b20]
00d195dd  0f1f00                  NOP dword ptr [RAX]
00d195e0  e85b636fff              CALL 0x0040f940
00d195e6  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d195eb  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d195f0  e8eb8775ff              CALL 0x00471de0
00d195f5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d195fa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d195ff  90                      NOP
00d19600  e95bffffff              JMP 0x00d19560
