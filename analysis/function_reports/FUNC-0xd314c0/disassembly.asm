// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).close
// function_id: FUNC-0xd314c0
// entry: 0xd314c0  body_end(excl): 0xd31512
// instructions: 23

00d314c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d314c4  763c                    JBE 0x00d31502
00d314c6  55                      PUSH RBP
00d314c7  4889e5                  MOV RBP,RSP
00d314ca  4883ec20                SUB RSP,0x20
00d314ce  8400                    TEST byte ptr [RAX],AL
00d314d0  440f117c2410            MOVUPS xmmword ptr [RSP + 0x10],XMM15
00d314d6  488d0d43000000          LEA RCX,[0xd31520]
00d314dd  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00d314e2  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d314e7  8b4820                  MOV ECX,dword ptr [RAX + 0x20]
00d314ea  85c9                    TEST ECX,ECX
00d314ec  750e                    JNZ 0x00d314fc
00d314ee  4883c020                ADD RAX,0x20
00d314f2  488d5c2410              LEA RBX,[RSP + 0x10]
00d314f7  e884db74ff              CALL 0x0047f080
00d314fc  4883c420                ADD RSP,0x20
00d31500  5d                      POP RBP
00d31501  c3                      RET
00d31502  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d31507  e8d40874ff              CALL 0x00471de0
00d3150c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d31511  ebad                    JMP 0x00d314c0
