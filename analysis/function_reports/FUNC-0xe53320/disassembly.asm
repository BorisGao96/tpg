// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForProxies
// function_id: FUNC-0xe53320
// entry: 0xe53320  body_end(excl): 0xe533f8
// instructions: 51

00e53320  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e53324  0f86a7000000            JBE 0x00e533d1
00e5332a  55                      PUSH RBP
00e5332b  4889e5                  MOV RBP,RSP
00e5332e  4883ec28                SUB RSP,0x28
00e53332  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e53337  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00e5333c  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e53343  4889c8                  MOV RAX,RCX
00e53346  ffd2                    CALL RDX
00e53348  488b4010                MOV RAX,qword ptr [RAX + 0x10]
00e5334c  e8afc073ff              CALL 0x0058f400
00e53351  488d1d1f232a00          LEA RBX,[0x10f5677]
00e53358  b908000000              MOV ECX,0x8
00e5335d  0f1f00                  NOP dword ptr [RAX]
00e53360  e89ba873ff              CALL 0x0058dc00
00e53365  4885db                  TEST RBX,RBX
00e53368  751f                    JNZ 0x00e53389
00e5336a  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e5336f  488bb288000000          MOV RSI,qword ptr [RDX + 0x88]
00e53376  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e5337b  488d1dfd222a00          LEA RBX,[0x10f567f]
00e53382  b908000000              MOV ECX,0x8
00e53387  ffd6                    CALL RSI
00e53389  4885db                  TEST RBX,RBX
00e5338c  7431                    JZ 0x00e533bf
00e5338e  e88dc95bff              CALL 0x0040fd20
00e53393  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e53398  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e5339f  488d1d1cbb2900          LEA RBX,[0x10eeec2]
00e533a6  488d3d13710e00          LEA RDI,[0xf3a4c0]
00e533ad  4889c6                  MOV RSI,RAX
00e533b0  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e533b5  4889ca                  MOV RDX,RCX
00e533b8  b905000000              MOV ECX,0x5
00e533bd  ffd2                    CALL RDX
00e533bf  b8c8000000              MOV EAX,0xc8
00e533c4  31db                    XOR EBX,EBX
00e533c6  31c9                    XOR ECX,ECX
00e533c8  4889df                  MOV RDI,RBX
00e533cb  4883c428                ADD RSP,0x28
00e533cf  5d                      POP RBP
00e533d0  c3                      RET
00e533d1  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e533d6  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e533db  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e533e0  e8fbe961ff              CALL 0x00471de0
00e533e5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e533ea  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e533ef  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e533f4  e927ffffff              JMP 0x00e53320
