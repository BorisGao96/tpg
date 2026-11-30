// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/configs::app/configs.Init.func1
// function_id: FUNC-0x8c08c0
// entry: 0x8c08c0  body_end(excl): 0x8c090c
// instructions: 22

008c08c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
008c08c4  7640                    JBE 0x008c0906
008c08c6  55                      PUSH RBP
008c08c7  4889e5                  MOV RBP,RSP
008c08ca  4883ec30                SUB RSP,0x30
008c08ce  488b0d2b0e9a01          MOV RCX,qword ptr [0x02261700]
008c08d5  488b050c129a01          MOV RAX,qword ptr [0x02261ae8]
008c08dc  488d1dbdc16400          LEA RBX,[0xf0caa0]
008c08e3  31ff                    XOR EDI,EDI
008c08e5  31f6                    XOR ESI,ESI
008c08e7  4989f0                  MOV R8,RSI
008c08ea  e8d1bfffff              CALL 0x008bc8c0
008c08ef  4885c0                  TEST RAX,RAX
008c08f2  7506                    JNZ 0x008c08fa
008c08f4  4883c430                ADD RSP,0x30
008c08f8  5d                      POP RBP
008c08f9  c3                      RET
008c08fa  7404                    JZ 0x008c0900
008c08fc  488b4008                MOV RAX,qword ptr [RAX + 0x8]
008c0900  e8bbc2b7ff              CALL 0x0043cbc0
008c0906  e8d514bbff              CALL 0x00471de0
008c090b  ebb3                    JMP 0x008c08c0
