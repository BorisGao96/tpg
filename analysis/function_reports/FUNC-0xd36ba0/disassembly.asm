// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.2
// function_id: FUNC-0xd36ba0
// entry: 0xd36ba0  body_end(excl): 0xd36bc8
// instructions: 13

00d36ba0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d36ba4  761c                    JBE 0x00d36bc2
00d36ba6  55                      PUSH RBP
00d36ba7  4889e5                  MOV RBP,RSP
00d36baa  4883ec10                SUB RSP,0x10
00d36bae  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d36bb2  488d5c2410              LEA RBX,[RSP + 0x10]
00d36bb7  e824396dff              CALL 0x0040a4e0
00d36bbc  4883c410                ADD RSP,0x10
00d36bc0  5d                      POP RBP
00d36bc1  c3                      RET
00d36bc2  e879b173ff              CALL 0x00471d40
00d36bc7  ebd7                    JMP 0x00d36ba0
