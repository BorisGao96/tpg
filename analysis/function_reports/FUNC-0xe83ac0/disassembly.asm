// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateRun
// function_id: FUNC-0xe83ac0
// entry: 0xe83ac0  body_end(excl): 0xe83b21
// instructions: 26

00e83ac0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e83ac4  764a                    JBE 0x00e83b10
00e83ac6  55                      PUSH RBP
00e83ac7  4889e5                  MOV RBP,RSP
00e83aca  4883ec10                SUB RSP,0x10
00e83ace  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e83ad3  488d05064c1500          LEA RAX,[0xfd86e0]
00e83ada  e8a1e858ff              CALL 0x00412380
00e83adf  488d0d5a000000          LEA RCX,[0xe83b40]
00e83ae6  488908                  MOV qword ptr [RAX],RCX
00e83ae9  833df05a410100          CMP dword ptr [0x022995e0],0x0
00e83af0  7507                    JNZ 0x00e83af9
00e83af2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e83af7  eb0d                    JMP 0x00e83b06
00e83af9  e8a2015fff              CALL 0x00473ca0
00e83afe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e83b03  49890b                  MOV qword ptr [R11],RCX
00e83b06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e83b0a  4883c410                ADD RSP,0x10
00e83b0e  5d                      POP RBP
00e83b0f  c3                      RET
00e83b10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e83b15  e8c6e25eff              CALL 0x00471de0
00e83b1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e83b1f  90                      NOP
00e83b20  eb9e                    JMP 0x00e83ac0
