// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/log::app/internal/pkg/log.init
// function_id: FUNC-0xd1c460
// entry: 0xd1c460  body_end(excl): 0xd1c49a
// instructions: 16

00d1c460  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1c464  762e                    JBE 0x00d1c494
00d1c466  55                      PUSH RBP
00d1c467  4889e5                  MOV RBP,RSP
00d1c46a  e871696fff              CALL 0x00412de0
00d1c46f  833d6ad1570100          CMP dword ptr [0x022995e0],0x0
00d1c476  7413                    JZ 0x00d1c48b
00d1c478  e8437875ff              CALL 0x00473cc0
00d1c47d  498903                  MOV qword ptr [R11],RAX
00d1c480  488b0d095f5401          MOV RCX,qword ptr [0x02262390]
00d1c487  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1c48b  488905fe5e5401          MOV qword ptr [0x02262390],RAX
00d1c492  5d                      POP RBP
00d1c493  c3                      RET
00d1c494  e8475975ff              CALL 0x00471de0
00d1c499  ebc5                    JMP 0x00d1c460
