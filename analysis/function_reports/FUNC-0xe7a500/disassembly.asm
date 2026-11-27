// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForAudioSpeech
// function_id: FUNC-0xe7a500
// entry: 0xe7a500  body_end(excl): 0xe7a561
// instructions: 26

00e7a500  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e7a504  764a                    JBE 0x00e7a550
00e7a506  55                      PUSH RBP
00e7a507  4889e5                  MOV RBP,RSP
00e7a50a  4883ec10                SUB RSP,0x10
00e7a50e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e7a513  488d05c6e11500          LEA RAX,[0xfd86e0]
00e7a51a  e8617e59ff              CALL 0x00412380
00e7a51f  488d0d5a000000          LEA RCX,[0xe7a580]
00e7a526  488908                  MOV qword ptr [RAX],RCX
00e7a529  833db0f0410100          CMP dword ptr [0x022995e0],0x0
00e7a530  7507                    JNZ 0x00e7a539
00e7a532  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7a537  eb0d                    JMP 0x00e7a546
00e7a539  e862975fff              CALL 0x00473ca0
00e7a53e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e7a543  49890b                  MOV qword ptr [R11],RCX
00e7a546  48894808                MOV qword ptr [RAX + 0x8],RCX
00e7a54a  4883c410                ADD RSP,0x10
00e7a54e  5d                      POP RBP
00e7a54f  c3                      RET
00e7a550  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e7a555  e886785fff              CALL 0x00471de0
00e7a55a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e7a55f  90                      NOP
00e7a560  eb9e                    JMP 0x00e7a500
