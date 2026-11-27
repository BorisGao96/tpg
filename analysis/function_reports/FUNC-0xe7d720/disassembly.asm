// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesOcr
// function_id: FUNC-0xe7d720
// entry: 0xe7d720  body_end(excl): 0xe7d781
// instructions: 26

00e7d720  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7d724  764a                    JBE 0x00e7d770
00e7d726  55                      PUSH RBP
00e7d727  4889e5                  MOV RBP,RSP
00e7d72a  4883ec10                SUB RSP,0x10
00e7d72e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7d733  488d05a6af1500          LEA RAX,[0xfd86e0]
00e7d73a  e8414c59ff              CALL 0x00412380
00e7d73f  488d0d5a000000          LEA RCX,[0xe7d7a0]
00e7d746  488908                  MOV qword ptr [RAX],RCX
00e7d749  833d90be410100          CMP dword ptr [0x022995e0],0x0
00e7d750  7507                    JNZ 0x00e7d759
00e7d752  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d757  eb0d                    JMP 0x00e7d766
00e7d759  e842655fff              CALL 0x00473ca0
00e7d75e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7d763  49890b                  MOV qword ptr [R11],RCX
00e7d766  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7d76a  4883c410                ADD RSP,0x10
00e7d76e  5d                      POP RBP
00e7d76f  c3                      RET
00e7d770  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7d775  e866465fff              CALL 0x00471de0
00e7d77a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7d77f  90                      NOP
00e7d780  eb9e                    JMP 0x00e7d720
