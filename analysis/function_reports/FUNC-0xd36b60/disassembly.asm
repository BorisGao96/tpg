// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.3
// function_id: FUNC-0xd36b60
// entry: 0xd36b60  body_end(excl): 0xd36b88
// instructions: 13

00d36b60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36b64  761c                    JBE 0x00d36b82
00d36b66  55                      PUSH RBP
00d36b67  4889e5                  MOV RBP,RSP
00d36b6a  4883ec10                SUB RSP,0x10
00d36b6e  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d36b72  488d5c2410              LEA RBX,[RSP + 0x10]
00d36b77  e864396dff              CALL 0x0040a4e0
00d36b7c  4883c410                ADD RSP,0x10
00d36b80  5d                      POP RBP
00d36b81  c3                      RET
00d36b82  e8b9b173ff              CALL 0x00471d40
00d36b87  ebd7                    JMP 0x00d36b60
