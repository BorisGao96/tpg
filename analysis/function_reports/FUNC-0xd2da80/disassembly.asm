// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).startReadLoop.func1
// function_id: FUNC-0xd2da80
// entry: 0xd2da80  body_end(excl): 0xd2dacb
// instructions: 24

00d2da80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2da84  762c                    JBE 0x00d2dab2
00d2da86  55                      PUSH RBP
00d2da87  4889e5                  MOV RBP,RSP
00d2da8a  4883ec20                SUB RSP,0x20
00d2da8e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d2da92  4d85e4                  TEST R12,R12
00d2da95  7522                    JNZ 0x00d2dab9
00d2da97  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00d2da9b  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00d2da9f  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00d2daa3  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00d2daa7  e834000000              CALL 0x00d2dae0
00d2daac  4883c420                ADD RSP,0x20
00d2dab0  5d                      POP RBP
00d2dab1  c3                      RET
00d2dab2  e8894274ff              CALL 0x00471d40
00d2dab7  ebc7                    JMP 0x00d2da80
00d2dab9  4c8d6c2430              LEA R13,[RSP + 0x30]
00d2dabe  6690                    NOP
00d2dac0  4d392c24                CMP qword ptr [R12],R13
00d2dac4  75d1                    JNZ 0x00d2da97
00d2dac6  49892424                MOV qword ptr [R12],RSP
00d2daca  ebcb                    JMP 0x00d2da97
