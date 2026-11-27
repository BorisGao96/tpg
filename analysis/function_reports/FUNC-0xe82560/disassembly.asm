// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForCreateMessage
// function_id: FUNC-0xe82560
// entry: 0xe82560  body_end(excl): 0xe825c1
// instructions: 26

00e82560  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e82564  764a                    JBE 0x00e825b0
00e82566  55                      PUSH RBP
00e82567  4889e5                  MOV RBP,RSP
00e8256a  4883ec10                SUB RSP,0x10
00e8256e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e82573  488d0566611500          LEA RAX,[0xfd86e0]
00e8257a  e801fe58ff              CALL 0x00412380
00e8257f  488d0d5a000000          LEA RCX,[0xe825e0]
00e82586  488908                  MOV qword ptr [RAX],RCX
00e82589  833d5070410100          CMP dword ptr [0x022995e0],0x0
00e82590  7507                    JNZ 0x00e82599
00e82592  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e82597  eb0d                    JMP 0x00e825a6
00e82599  e802175fff              CALL 0x00473ca0
00e8259e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e825a3  49890b                  MOV qword ptr [R11],RCX
00e825a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00e825aa  4883c410                ADD RSP,0x10
00e825ae  5d                      POP RBP
00e825af  c3                      RET
00e825b0  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e825b5  e826f85eff              CALL 0x00471de0
00e825ba  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e825bf  90                      NOP
00e825c0  eb9e                    JMP 0x00e82560
