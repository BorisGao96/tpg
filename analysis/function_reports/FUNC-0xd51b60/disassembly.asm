// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1.1
// function_id: FUNC-0xd51b60
// entry: 0xd51b60  body_end(excl): 0xd51b88
// instructions: 13

00d51b60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d51b64  761c                    JBE 0x00d51b82
00d51b66  55                      PUSH RBP
00d51b67  4889e5                  MOV RBP,RSP
00d51b6a  4883ec10                SUB RSP,0x10
00d51b6e  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d51b72  488d5c2410              LEA RBX,[RSP + 0x10]
00d51b77  e864896bff              CALL 0x0040a4e0
00d51b7c  4883c410                ADD RSP,0x10
00d51b80  5d                      POP RBP
00d51b81  c3                      RET
00d51b82  e8b90172ff              CALL 0x00471d40
00d51b87  ebd7                    JMP 0x00d51b60
