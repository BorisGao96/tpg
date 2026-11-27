// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForListRuns
// function_id: FUNC-0xe86080
// entry: 0xe86080  body_end(excl): 0xe860e1
// instructions: 26

00e86080  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e86084  764a                    JBE 0x00e860d0
00e86086  55                      PUSH RBP
00e86087  4889e5                  MOV RBP,RSP
00e8608a  4883ec10                SUB RSP,0x10
00e8608e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e86093  488d0546261500          LEA RAX,[0xfd86e0]
00e8609a  e8e1c258ff              CALL 0x00412380
00e8609f  488d0d5a000000          LEA RCX,[0xe86100]
00e860a6  488908                  MOV qword ptr [RAX],RCX
00e860a9  833d3035410100          CMP dword ptr [0x022995e0],0x0
00e860b0  7507                    JNZ 0x00e860b9
00e860b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e860b7  eb0d                    JMP 0x00e860c6
00e860b9  e8e2db5eff              CALL 0x00473ca0
00e860be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e860c3  49890b                  MOV qword ptr [R11],RCX
00e860c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e860ca  4883c410                ADD RSP,0x10
00e860ce  5d                      POP RBP
00e860cf  c3                      RET
00e860d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e860d5  e806bd5eff              CALL 0x00471de0
00e860da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e860df  90                      NOP
00e860e0  eb9e                    JMP 0x00e86080
