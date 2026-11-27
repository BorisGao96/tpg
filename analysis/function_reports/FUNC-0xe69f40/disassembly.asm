// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesExtractImageFeature
// function_id: FUNC-0xe69f40
// entry: 0xe69f40  body_end(excl): 0xe69fa1
// instructions: 26

00e69f40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e69f44  764a                    JBE 0x00e69f90
00e69f46  55                      PUSH RBP
00e69f47  4889e5                  MOV RBP,RSP
00e69f4a  4883ec10                SUB RSP,0x10
00e69f4e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e69f53  488d0586e71600          LEA RAX,[0xfd86e0]
00e69f5a  e821845aff              CALL 0x00412380
00e69f5f  488d0d5a000000          LEA RCX,[0xe69fc0]
00e69f66  488908                  MOV qword ptr [RAX],RCX
00e69f69  833d70f6420100          CMP dword ptr [0x022995e0],0x0
00e69f70  7507                    JNZ 0x00e69f79
00e69f72  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69f77  eb0d                    JMP 0x00e69f86
00e69f79  e8229d60ff              CALL 0x00473ca0
00e69f7e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69f83  49890b                  MOV qword ptr [R11],RCX
00e69f86  48894808                MOV qword ptr [RAX + 0x8],RCX
00e69f8a  4883c410                ADD RSP,0x10
00e69f8e  5d                      POP RBP
00e69f8f  c3                      RET
00e69f90  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69f95  e8467e60ff              CALL 0x00471de0
00e69f9a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69f9f  90                      NOP
00e69fa0  eb9e                    JMP 0x00e69f40
