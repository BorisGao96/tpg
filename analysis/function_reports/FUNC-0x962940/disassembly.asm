// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/docs::app/docs.init.0
// function_id: FUNC-0x962940
// entry: 0x962940  body_end(excl): 0x962975
// instructions: 15

00962940  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00962944  7629                    JBE 0x0096296f
00962946  55                      PUSH RBP
00962947  4889e5                  MOV RBP,RSP
0096294a  4883ec20                SUB RSP,0x20
0096294e  488b3d0bee8d01          MOV RDI,qword ptr [0x02241760]
00962955  488b4768                MOV RAX,qword ptr [RDI + 0x68]
00962959  488b5f70                MOV RBX,qword ptr [RDI + 0x70]
0096295d  488d0d9c3b1901          LEA RCX,[0x1af6500]
00962964  e8b7f0ffff              CALL 0x00961a20
00962969  4883c420                ADD RSP,0x20
0096296d  5d                      POP RBP
0096296e  c3                      RET
0096296f  e86cf4b0ff              CALL 0x00471de0
00962974  ebca                    JMP 0x00962940
