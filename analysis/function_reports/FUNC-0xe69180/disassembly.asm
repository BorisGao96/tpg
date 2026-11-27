// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesIDPicture
// function_id: FUNC-0xe69180
// entry: 0xe69180  body_end(excl): 0xe691e1
// instructions: 26

00e69180  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e69184  764a                    JBE 0x00e691d0
00e69186  55                      PUSH RBP
00e69187  4889e5                  MOV RBP,RSP
00e6918a  4883ec10                SUB RSP,0x10
00e6918e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e69193  488d0546f51600          LEA RAX,[0xfd86e0]
00e6919a  e8e1915aff              CALL 0x00412380
00e6919f  488d0d5a000000          LEA RCX,[0xe69200]
00e691a6  488908                  MOV qword ptr [RAX],RCX
00e691a9  833d3004430100          CMP dword ptr [0x022995e0],0x0
00e691b0  7507                    JNZ 0x00e691b9
00e691b2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e691b7  eb0d                    JMP 0x00e691c6
00e691b9  e8e2aa60ff              CALL 0x00473ca0
00e691be  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e691c3  49890b                  MOV qword ptr [R11],RCX
00e691c6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e691ca  4883c410                ADD RSP,0x10
00e691ce  5d                      POP RBP
00e691cf  c3                      RET
00e691d0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e691d5  e8068c60ff              CALL 0x00471de0
00e691da  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e691df  90                      NOP
00e691e0  eb9e                    JMP 0x00e69180
