// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).StreamExists
// function_id: FUNC-0xd30e80
// entry: 0xd30e80  body_end(excl): 0xd30ec8
// instructions: 20

00d30e80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d30e84  761e                    JBE 0x00d30ea4
00d30e86  55                      PUSH RBP
00d30e87  4889e5                  MOV RBP,RSP
00d30e8a  4883ec18                SUB RSP,0x18
00d30e8e  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d30e93  e868020000              CALL 0x00d31100
00d30e98  4885c0                  TEST RAX,RAX
00d30e9b  0f95c0                  SETNZ AL
00d30e9e  4883c418                ADD RSP,0x18
00d30ea2  5d                      POP RBP
00d30ea3  c3                      RET
00d30ea4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d30ea9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d30eae  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d30eb3  e8280f74ff              CALL 0x00471de0
00d30eb8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d30ebd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d30ec2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d30ec7  ebb7                    JMP 0x00d30e80
