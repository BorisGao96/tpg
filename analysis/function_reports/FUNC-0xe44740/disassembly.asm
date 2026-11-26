// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForEvaluate
// function_id: FUNC-0xe44740
// entry: 0xe44740  body_end(excl): 0xe447a1
// instructions: 26

00e44740  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e44744  764a                    JBE 0x00e44790
00e44746  55                      PUSH RBP
00e44747  4889e5                  MOV RBP,RSP
00e4474a  4883ec10                SUB RSP,0x10
00e4474e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e44753  488d05863f1900          LEA RAX,[0xfd86e0]
00e4475a  e821dc5cff              CALL 0x00412380
00e4475f  488d0d5a000000          LEA RCX,[0xe447c0]
00e44766  488908                  MOV qword ptr [RAX],RCX
00e44769  833d704e450100          CMP dword ptr [0x022995e0],0x0
00e44770  7507                    JNZ 0x00e44779
00e44772  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e44777  eb0d                    JMP 0x00e44786
00e44779  e822f562ff              CALL 0x00473ca0
00e4477e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00e44783  49890b                  MOV qword ptr [R11],RCX
00e44786  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4478a  4883c410                ADD RSP,0x10
00e4478e  5d                      POP RBP
00e4478f  c3                      RET
00e44790  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e44795  e846d662ff              CALL 0x00471de0
00e4479a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e4479f  90                      NOP
00e447a0  eb9e                    JMP 0x00e44740
