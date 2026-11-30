// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).Load
// function_id: FUNC-0x7cd0c0
// entry: 0x7cd0c0  body_end(excl): 0x7cd0de
// instructions: 11

007cd0c0  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
007cd0c4  4d85e4                  TEST R12,R12
007cd0c7  7505                    JNZ 0x007cd0ce
007cd0c9  90                      NOP
007cd0ca  488b00                  MOV RAX,qword ptr [RAX]
007cd0cd  c3                      RET
007cd0ce  4c8d6c2408              LEA R13,[RSP + 0x8]
007cd0d3  4d392c24                CMP qword ptr [R12],R13
007cd0d7  75f0                    JNZ 0x007cd0c9
007cd0d9  49892424                MOV qword ptr [R12],RSP
007cd0dd  ebea                    JMP 0x007cd0c9
