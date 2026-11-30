// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).Swap
// function_id: FUNC-0x7cd000
// entry: 0x7cd000  body_end(excl): 0x7cd04f
// instructions: 24

007cd000  493b6610                CMP RSP,qword ptr [R14 + 0x10]
007cd004  761e                    JBE 0x007cd024
007cd006  55                      PUSH RBP
007cd007  4889e5                  MOV RBP,RSP
007cd00a  4883ec10                SUB RSP,0x10
007cd00e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
007cd012  4d85e4                  TEST R12,R12
007cd015  7528                    JNZ 0x007cd03f
007cd017  8400                    TEST byte ptr [RAX],AL
007cd019  e8e2f4c9ff              CALL 0x0046c500
007cd01e  4883c410                ADD RSP,0x10
007cd022  5d                      POP RBP
007cd023  c3                      RET
007cd024  4889442408              MOV qword ptr [RSP + 0x8],RAX
007cd029  48895c2410              MOV qword ptr [RSP + 0x10],RBX
007cd02e  e8ad4dcaff              CALL 0x00471de0
007cd033  488b442408              MOV RAX,qword ptr [RSP + 0x8]
007cd038  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
007cd03d  ebc1                    JMP 0x007cd000
007cd03f  4c8d6c2420              LEA R13,[RSP + 0x20]
007cd044  4d392c24                CMP qword ptr [R12],R13
007cd048  75cd                    JNZ 0x007cd017
007cd04a  49892424                MOV qword ptr [R12],RSP
007cd04e  ebc7                    JMP 0x007cd017
