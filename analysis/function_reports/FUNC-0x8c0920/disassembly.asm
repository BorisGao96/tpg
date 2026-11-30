// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/configs::app/configs.init
// function_id: FUNC-0x8c0920
// entry: 0x8c0920  body_end(excl): 0x8c0969
// instructions: 19

008c0920  493b6610                CMP RSP,qword ptr [R14 + 0x10]
008c0924  763d                    JBE 0x008c0963
008c0926  55                      PUSH RBP
008c0927  4889e5                  MOV RBP,RSP
008c092a  4883ec10                SUB RSP,0x10
008c092e  488d050b497c00          LEA RAX,[0x1085240]
008c0935  e8461ab5ff              CALL 0x00412380
008c093a  833d9f8c9d0100          CMP dword ptr [0x022995e0],0x0
008c0941  7413                    JZ 0x008c0956
008c0943  e87833bbff              CALL 0x00473cc0
008c0948  498903                  MOV qword ptr [R11],RAX
008c094b  488b0dae0d9a01          MOV RCX,qword ptr [0x02261700]
008c0952  49894b08                MOV qword ptr [R11 + 0x8],RCX
008c0956  488905a30d9a01          MOV qword ptr [0x02261700],RAX
008c095d  4883c410                ADD RSP,0x10
008c0961  5d                      POP RBP
008c0962  c3                      RET
008c0963  e87814bbff              CALL 0x00471de0
008c0968  ebb6                    JMP 0x008c0920
