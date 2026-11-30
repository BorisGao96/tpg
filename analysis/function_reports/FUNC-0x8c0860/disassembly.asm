// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/configs::app/configs.checkConfigValidation
// function_id: FUNC-0x8c0860
// entry: 0x8c0860  body_end(excl): 0x8c08a7
// instructions: 19

008c0860  493b6610                CMP RSP,qword ptr [R14 + 0x10]
008c0864  763b                    JBE 0x008c08a1
008c0866  55                      PUSH RBP
008c0867  4889e5                  MOV RBP,RSP
008c086a  4883ec28                SUB RSP,0x28
008c086e  31c0                    XOR EAX,EAX
008c0870  31db                    XOR EBX,EBX
008c0872  4889d9                  MOV RCX,RBX
008c0875  e886bbd7ff              CALL 0x0063c400
008c087a  488b357f0e9a01          MOV RSI,qword ptr [0x02261700]
008c0881  488d1d28ff2301          LEA RBX,[0x1b007b0]
008c0888  488d0d31859d01          LEA RCX,[0x2298dc0]
008c088f  488d3d0ac26400          LEA RDI,[0xf0caa0]
008c0896  e845dbd7ff              CALL 0x0063e3e0
008c089b  4883c428                ADD RSP,0x28
008c089f  5d                      POP RBP
008c08a0  c3                      RET
008c08a1  e83a15bbff              CALL 0x00471de0
008c08a6  ebb8                    JMP 0x008c0860
