// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/code::app/internal/web/code.init
// function_id: FUNC-0xd17600
// entry: 0xd17600  body_end(excl): 0xd17617
// instructions: 9

00d17600  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17604  760b                    JBE 0x00d17611
00d17606  55                      PUSH RBP
00d17607  4889e5                  MOV RBP,RSP
00d1760a  e811000000              CALL 0x00d17620
00d1760f  5d                      POP RBP
00d17610  c3                      RET
00d17611  e8caa775ff              CALL 0x00471de0
00d17616  ebe8                    JMP 0x00d17600
