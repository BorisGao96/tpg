// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).Store
// function_id: FUNC-0x7cd060
// entry: 0x7cd060  body_end(excl): 0x7cd0af
// instructions: 24

007cd060  493b6610                CMP RSP,qword ptr [R14 + 0x10]
007cd064  761e                    JBE 0x007cd084
007cd066  55                      PUSH RBP
007cd067  4889e5                  MOV RBP,RSP
007cd06a  4883ec10                SUB RSP,0x10
007cd06e  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
007cd072  4d85e4                  TEST R12,R12
007cd075  7528                    JNZ 0x007cd09f
007cd077  8400                    TEST byte ptr [RAX],AL
007cd079  e842f4c9ff              CALL 0x0046c4c0
007cd07e  4883c410                ADD RSP,0x10
007cd082  5d                      POP RBP
007cd083  c3                      RET
007cd084  4889442408              MOV qword ptr [RSP + 0x8],RAX
007cd089  48895c2410              MOV qword ptr [RSP + 0x10],RBX
007cd08e  e84d4dcaff              CALL 0x00471de0
007cd093  488b442408              MOV RAX,qword ptr [RSP + 0x8]
007cd098  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
007cd09d  ebc1                    JMP 0x007cd060
007cd09f  4c8d6c2420              LEA R13,[RSP + 0x20]
007cd0a4  4d392c24                CMP qword ptr [R12],R13
007cd0a8  75cd                    JNZ 0x007cd077
007cd0aa  49892424                MOV qword ptr [R12],RSP
007cd0ae  ebc7                    JMP 0x007cd077
