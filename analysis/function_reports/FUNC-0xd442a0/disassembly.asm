// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/robot_repo::type:.eq.app/internal/web/repository/api_repo/robot_repo.gResponse
// function_id: FUNC-0xd442a0
// entry: 0xd442a0  body_end(excl): 0xd442f7
// instructions: 26

00d442a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d442a4  7637                    JBE 0x00d442dd
00d442a6  55                      PUSH RBP
00d442a7  4889e5                  MOV RBP,RSP
00d442aa  4883ec18                SUB RSP,0x18
00d442ae  488b10                  MOV RDX,qword ptr [RAX]
00d442b1  483913                  CMP qword ptr [RBX],RDX
00d442b4  751f                    JNZ 0x00d442d5
00d442b6  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d442ba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d442c0  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d442c4  750f                    JNZ 0x00d442d5
00d442c6  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d442ca  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d442ce  e8ad346cff              CALL 0x00407780
00d442d3  eb02                    JMP 0x00d442d7
00d442d5  31c0                    XOR EAX,EAX
00d442d7  4883c418                ADD RSP,0x18
00d442db  5d                      POP RBP
00d442dc  c3                      RET
00d442dd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d442e2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d442e7  e8f4da72ff              CALL 0x00471de0
00d442ec  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d442f1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d442f6  eba8                    JMP 0x00d442a0
