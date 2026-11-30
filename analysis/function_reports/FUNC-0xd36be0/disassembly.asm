// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.1
// function_id: FUNC-0xd36be0
// entry: 0xd36be0  body_end(excl): 0xd36c08
// instructions: 13

00d36be0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36be4  761c                    JBE 0x00d36c02
00d36be6  55                      PUSH RBP
00d36be7  4889e5                  MOV RBP,RSP
00d36bea  4883ec10                SUB RSP,0x10
00d36bee  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d36bf2  488d5c2410              LEA RBX,[RSP + 0x10]
00d36bf7  e8e4386dff              CALL 0x0040a4e0
00d36bfc  4883c410                ADD RSP,0x10
00d36c00  5d                      POP RBP
00d36c01  c3                      RET
00d36c02  e839b173ff              CALL 0x00471d40
00d36c07  ebd7                    JMP 0x00d36be0
