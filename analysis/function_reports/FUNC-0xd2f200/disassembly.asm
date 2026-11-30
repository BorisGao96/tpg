// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewEventStreamReader
// function_id: FUNC-0xd2f200
// entry: 0xd2f200  body_end(excl): 0xd2f399
// instructions: 93

00d2f200  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f204  0f8668010000            JBE 0x00d2f372
00d2f20a  55                      PUSH RBP
00d2f20b  4889e5                  MOV RBP,RSP
00d2f20e  4883ec30                SUB RSP,0x30
00d2f212  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d2f217  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d2f21c  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d2f221  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00d2f226  90                      NOP
00d2f227  488d0572743600          LEA RAX,[0x10966a0]
00d2f22e  e84d316eff              CALL 0x00412380
00d2f233  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d2f238  488908                  MOV qword ptr [RAX],RCX
00d2f23b  833d9ea3560100          CMP dword ptr [0x022995e0],0x0
00d2f242  7507                    JNZ 0x00d2f24b
00d2f244  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00d2f249  eb0d                    JMP 0x00d2f258
00d2f24b  e8504a74ff              CALL 0x00473ca0
00d2f250  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00d2f255  498913                  MOV qword ptr [R11],RDX
00d2f258  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d2f25d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d2f261  488d15700ac900          LEA RDX,[0x19bfcd8]
00d2f268  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2f26c  48c7401800000100        MOV qword ptr [RAX + 0x18],0x10000
00d2f274  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d2f279  4885d2                  TEST RDX,RDX
00d2f27c  7d07                    JGE 0x00d2f285
00d2f27e  b900100000              MOV ECX,0x1000
00d2f283  eb13                    JMP 0x00d2f298
00d2f285  4881fa00100000          CMP RDX,0x1000
00d2f28c  7d05                    JGE 0x00d2f293
00d2f28e  4889d1                  MOV RCX,RDX
00d2f291  eb05                    JMP 0x00d2f298
00d2f293  b900100000              MOV ECX,0x1000
00d2f298  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2f29d  488d055cb52000          LEA RAX,[0xf3a800]
00d2f2a4  4889cb                  MOV RBX,RCX
00d2f2a7  e8546372ff              CALL 0x00455600
00d2f2ac  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d2f2b1  807a7800                CMP byte ptr [RDX + 0x78],0x0
00d2f2b5  0f85a3000000            JNZ 0x00d2f35e
00d2f2bb  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2f2c0  48894a40                MOV qword ptr [RDX + 0x40],RCX
00d2f2c4  48894a48                MOV qword ptr [RDX + 0x48],RCX
00d2f2c8  833d11a3560100          CMP dword ptr [0x022995e0],0x0
00d2f2cf  7410                    JZ 0x00d2f2e1
00d2f2d1  e8ea4974ff              CALL 0x00473cc0
00d2f2d6  498903                  MOV qword ptr [R11],RAX
00d2f2d9  488b4a38                MOV RCX,qword ptr [RDX + 0x38]
00d2f2dd  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d2f2e1  48894238                MOV qword ptr [RDX + 0x38],RAX
00d2f2e5  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2f2ea  48894a18                MOV qword ptr [RDX + 0x18],RCX
00d2f2ee  90                      NOP
00d2f2ef  807a7800                CMP byte ptr [RDX + 0x78],0x0
00d2f2f3  7556                    JNZ 0x00d2f34b
00d2f2f5  833de4a2560100          CMP dword ptr [0x022995e0],0x0
00d2f2fc  740c                    JZ 0x00d2f30a
00d2f2fe  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00d2f302  e8994974ff              CALL 0x00473ca0
00d2f307  49890b                  MOV qword ptr [R11],RCX
00d2f30a  488d0dbf09c900          LEA RCX,[0x19bfcd0]
00d2f311  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d2f315  488d0584242900          LEA RAX,[0xfc17a0]
00d2f31c  0f1f4000                NOP dword ptr [RAX]
00d2f320  e85b306eff              CALL 0x00412380
00d2f325  833db4a2560100          CMP dword ptr [0x022995e0],0x0
00d2f32c  7507                    JNZ 0x00d2f335
00d2f32e  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d2f333  eb0d                    JMP 0x00d2f342
00d2f335  e8664974ff              CALL 0x00473ca0
00d2f33a  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d2f33f  49890b                  MOV qword ptr [R11],RCX
00d2f342  488908                  MOV qword ptr [RAX],RCX
00d2f345  4883c430                ADD RSP,0x30
00d2f349  5d                      POP RBP
00d2f34a  c3                      RET
00d2f34b  488d056eb12000          LEA RAX,[0xf3a4c0]
00d2f352  488d1d5729dc00          LEA RBX,[0x1af1cb0]
00d2f359  e862d870ff              CALL 0x0043cbc0
00d2f35e  488d055bb12000          LEA RAX,[0xf3a4c0]
00d2f365  488d1d3429dc00          LEA RBX,[0x1af1ca0]
00d2f36c  e84fd870ff              CALL 0x0043cbc0
00d2f372  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f377  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2f37c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2f381  e85a2a74ff              CALL 0x00471de0
00d2f386  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f38b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2f390  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2f395  e966feffff              JMP 0x00d2f200
