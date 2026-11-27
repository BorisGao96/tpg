// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesInPaint
// function_id: FUNC-0xe699c0
// entry: 0xe699c0  body_end(excl): 0xe69a21
// instructions: 26

00e699c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e699c4  764a                    JBE 0x00e69a10
00e699c6  55                      PUSH RBP
00e699c7  4889e5                  MOV RBP,RSP
00e699ca  4883ec10                SUB RSP,0x10
00e699ce  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e699d3  488d0506ed1600          LEA RAX,[0xfd86e0]
00e699da  e8a1895aff              CALL 0x00412380
00e699df  488d0d5a000000          LEA RCX,[0xe69a40]
00e699e6  488908                  MOV qword ptr [RAX],RCX
00e699e9  833df0fb420100          CMP dword ptr [0x022995e0],0x0
00e699f0  7507                    JNZ 0x00e699f9
00e699f2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e699f7  eb0d                    JMP 0x00e69a06
00e699f9  e8a2a260ff              CALL 0x00473ca0
00e699fe  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e69a03  49890b                  MOV qword ptr [R11],RCX
00e69a06  48894808                MOV qword ptr [RAX + 0x8],RCX
00e69a0a  4883c410                ADD RSP,0x10
00e69a0e  5d                      POP RBP
00e69a0f  c3                      RET
00e69a10  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e69a15  e8c68360ff              CALL 0x00471de0
00e69a1a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e69a1f  90                      NOP
00e69a20  eb9e                    JMP 0x00e699c0
