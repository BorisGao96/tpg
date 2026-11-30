// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: sync/atomic::sync/atomic.(*Pointer[net/http.response]).CompareAndSwap
// function_id: FUNC-0x7ccfa0
// entry: 0x7ccfa0  body_end(excl): 0x7ccff9
// instructions: 26

007ccfa0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
007ccfa4  761e                    JBE 0x007ccfc4
007ccfa6  55                      PUSH RBP
007ccfa7  4889e5                  MOV RBP,RSP
007ccfaa  4883ec18                SUB RSP,0x18
007ccfae  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
007ccfb2  4d85e4                  TEST R12,R12
007ccfb5  7532                    JNZ 0x007ccfe9
007ccfb7  8400                    TEST byte ptr [RAX],AL
007ccfb9  e882f5c9ff              CALL 0x0046c540
007ccfbe  4883c418                ADD RSP,0x18
007ccfc2  5d                      POP RBP
007ccfc3  c3                      RET
007ccfc4  4889442408              MOV qword ptr [RSP + 0x8],RAX
007ccfc9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
007ccfce  48894c2418              MOV qword ptr [RSP + 0x18],RCX
007ccfd3  e8084ecaff              CALL 0x00471de0
007ccfd8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
007ccfdd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
007ccfe2  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
007ccfe7  ebb7                    JMP 0x007ccfa0
007ccfe9  4c8d6c2428              LEA R13,[RSP + 0x28]
007ccfee  4d392c24                CMP qword ptr [R12],R13
007ccff2  75c3                    JNZ 0x007ccfb7
007ccff4  49892424                MOV qword ptr [R12],RSP
007ccff8  ebbd                    JMP 0x007ccfb7
