// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).getDomain
// function_id: FUNC-0xd288c0
// entry: 0xd288c0  body_end(excl): 0xd28984
// instructions: 42

00d288c0  4c8da42478faffff        LEA R12,[RSP + -0x588]
00d288c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d288cc  0f86a6000000            JBE 0x00d28978
00d288d2  55                      PUSH RBP
00d288d3  4889e5                  MOV RBP,RSP
00d288d6  4881ec00060000          SUB RSP,0x600
00d288dd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d288e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d288ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d288ef  e804ba74ff              CALL 0x004742f8
00d288f4  488b6d00                MOV RBP,qword ptr [RBP]
00d288f8  e863e8feff              CALL 0x00d17160
00d288fd  488dbc2400040000        LEA RDI,[RSP + 0x400]
00d28905  4889e6                  MOV RSI,RSP
00d28908  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d2890d  488d6c24f0              LEA RBP,[RSP + -0x10]
00d28912  e869bc74ff              CALL 0x00474580
00d28917  488b6d00                MOV RBP,qword ptr [RBP]
00d2891b  488dbc2400020000        LEA RDI,[RSP + 0x200]
00d28923  488db42400040000        LEA RSI,[RSP + 0x400]
00d2892b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d28930  488d6c24f0              LEA RBP,[RSP + -0x10]
00d28935  e846bc74ff              CALL 0x00474580
00d2893a  488b6d00                MOV RBP,qword ptr [RBP]
00d2893e  6690                    NOP
00d28940  4885c0                  TEST RAX,RAX
00d28943  750d                    JNZ 0x00d28952
00d28945  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00d2894d  4885db                  TEST RBX,RBX
00d28950  7515                    JNZ 0x00d28967
00d28952  488d0578c73d00          LEA RAX,[0x11050d1]
00d28959  bb15000000              MOV EBX,0x15
00d2895e  4881c400060000          ADD RSP,0x600
00d28965  5d                      POP RBP
00d28966  c3                      RET
00d28967  488b8424f0030000        MOV RAX,qword ptr [RSP + 0x3f0]
00d2896f  4881c400060000          ADD RSP,0x600
00d28976  5d                      POP RBP
00d28977  c3                      RET
00d28978  e8639474ff              CALL 0x00471de0
00d2897d  0f1f00                  NOP dword ptr [RAX]
00d28980  e93bffffff              JMP 0x00d288c0
