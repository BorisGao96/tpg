// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).close.func1
// function_id: FUNC-0xd31520
// entry: 0xd31520  body_end(excl): 0xd31547
// instructions: 13

00d31520  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31524  761b                    JBE 0x00d31541
00d31526  55                      PUSH RBP
00d31527  4889e5                  MOV RBP,RSP
00d3152a  4883ec08                SUB RSP,0x8
00d3152e  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d31532  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00d31536  e865986dff              CALL 0x0040ada0
00d3153b  4883c408                ADD RSP,0x8
00d3153f  5d                      POP RBP
00d31540  c3                      RET
00d31541  e8fa0774ff              CALL 0x00471d40
00d31546  ebd8                    JMP 0x00d31520
