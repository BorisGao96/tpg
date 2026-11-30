// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.getDomain
// function_id: FUNC-0xd1e5a0
// entry: 0xd1e5a0  body_end(excl): 0xd1e664
// instructions: 42

00d1e5a0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d1e5a8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1e5ac  0f86a6000000            JBE 0x00d1e658
00d1e5b2  55                      PUSH RBP
00d1e5b3  4889e5                  MOV RBP,RSP
00d1e5b6  4881ec00060000          SUB RSP,0x600
00d1e5bd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d1e5c5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e5ca  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e5cf  e8245d75ff              CALL 0x004742f8
00d1e5d4  488b6d00                MOV RBP,qword ptr [RBP]
00d1e5d8  e8838bffff              CALL 0x00d17160
00d1e5dd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d1e5e5  4889e6                  MOV RSI,RSP
00d1e5e8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e5ed  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e5f2  e8895f75ff              CALL 0x00474580
00d1e5f7  488b6d00                MOV RBP,qword ptr [RBP]
00d1e5fb  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d1e603  488db42400040000        LEA RSI,[RSP + 0x400]
00d1e60b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1e610  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1e615  e8665f75ff              CALL 0x00474580
00d1e61a  488b6d00                MOV RBP,qword ptr [RBP]
00d1e61e  6690                    NOP
00d1e620  4885c0                  TEST RAX,RAX
00d1e623  750d                    JNZ 0x00d1e632
00d1e625  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00d1e62d  4885db                  TEST RBX,RBX
00d1e630  7515                    JNZ 0x00d1e647
00d1e632  488d05986a3e00          LEA RAX,[0x11050d1]
00d1e639  bb15000000              MOV EBX,0x15
00d1e63e  4881c400060000          ADD RSP,0x600
00d1e645  5d                      POP RBP
00d1e646  c3                      RET
00d1e647  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00d1e64f  4881c400060000          ADD RSP,0x600
00d1e656  5d                      POP RBP
00d1e657  c3                      RET
00d1e658  e8833775ff              CALL 0x00471de0
00d1e65d  0f1f00                  NOP dword ptr [RAX]
00d1e660  e93bffffff              JMP 0x00d1e5a0
