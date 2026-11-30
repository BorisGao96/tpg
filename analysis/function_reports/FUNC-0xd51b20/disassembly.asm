// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1.2
// function_id: FUNC-0xd51b20
// entry: 0xd51b20  body_end(excl): 0xd51b48
// instructions: 13

00d51b20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d51b24  761c                    JBE 0x00d51b42
00d51b26  55                      PUSH RBP
00d51b27  4889e5                  MOV RBP,RSP
00d51b2a  4883ec10                SUB RSP,0x10
00d51b2e  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d51b32  488d5c2410              LEA RBX,[RSP + 0x10]
00d51b37  e8a4896bff              CALL 0x0040a4e0
00d51b3c  4883c410                ADD RSP,0x10
00d51b40  5d                      POP RBP
00d51b41  c3                      RET
00d51b42  e8f90172ff              CALL 0x00471d40
00d51b47  ebd7                    JMP 0x00d51b20
