// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run
// function_id: FUNC-0xd313e0
// entry: 0xd313e0  body_end(excl): 0xd31451
// instructions: 29

00d313e0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d313e4  765b                    JBE 0x00d31441
00d313e6  55                      PUSH RBP
00d313e7  4889e5                  MOV RBP,RSP
00d313ea  4883ec10                SUB RSP,0x10
00d313ee  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d313f3  488d0586102d00          LEA RAX,[0x1002480]
00d313fa  e8810f6eff              CALL 0x00412380
00d313ff  488d0d5a000000          LEA RCX,[0xd31460]
00d31406  488908                  MOV qword ptr [RAX],RCX
00d31409  488d0db8e8c800          LEA RCX,[0x19bfcc8]
00d31410  48894808                MOV qword ptr [RAX + 0x8],RCX
00d31414  833dc581560100          CMP dword ptr [0x022995e0],0x0
00d3141b  7507                    JNZ 0x00d31424
00d3141d  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d31422  eb0d                    JMP 0x00d31431
00d31424  e8772874ff              CALL 0x00473ca0
00d31429  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d3142e  49890b                  MOV qword ptr [R11],RCX
00d31431  48894810                MOV qword ptr [RAX + 0x10],RCX
00d31435  e8067171ff              CALL 0x00448540
00d3143a  4883c410                ADD RSP,0x10
00d3143e  5d                      POP RBP
00d3143f  90                      NOP
00d31440  c3                      RET
00d31441  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d31446  e8950974ff              CALL 0x00471de0
00d3144b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d31450  eb8e                    JMP 0x00d313e0
