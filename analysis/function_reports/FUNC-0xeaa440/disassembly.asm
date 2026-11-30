// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: main::main.main.func9
// function_id: FUNC-0xeaa440
// entry: 0xeaa440  body_end(excl): 0xeaa482
// instructions: 21

00eaa440  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00eaa444  7625                    JBE 0x00eaa46b
00eaa446  55                      PUSH RBP
00eaa447  4889e5                  MOV RBP,RSP
00eaa44a  4883ec08                SUB RSP,0x8
00eaa44e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00eaa452  4d85e4                  TEST R12,R12
00eaa455  751b                    JNZ 0x00eaa472
00eaa457  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00eaa45b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00eaa460  e87b80c2ff              CALL 0x00ad24e0
00eaa465  4883c408                ADD RSP,0x8
00eaa469  5d                      POP RBP
00eaa46a  c3                      RET
00eaa46b  e8d0785cff              CALL 0x00471d40
00eaa470  ebce                    JMP 0x00eaa440
00eaa472  4c8d6c2418              LEA R13,[RSP + 0x18]
00eaa477  4d392c24                CMP qword ptr [R12],R13
00eaa47b  75da                    JNZ 0x00eaa457
00eaa47d  49892424                MOV qword ptr [R12],RSP
00eaa481  ebd4                    JMP 0x00eaa457
