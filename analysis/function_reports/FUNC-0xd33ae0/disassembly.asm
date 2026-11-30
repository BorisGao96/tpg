// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.glob..func1
// function_id: FUNC-0xd33ae0
// entry: 0xd33ae0  body_end(excl): 0xd33b99
// instructions: 39

00d33ae0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d33ae4  0f86a6000000            JBE 0x00d33b90
00d33aea  55                      PUSH RBP
00d33aeb  4889e5                  MOV RBP,RSP
00d33aee  4883ec20                SUB RSP,0x20
00d33af2  488b05d7eb5001          MOV RAX,qword ptr [0x022426d0]
00d33af9  488d150037dc00          LEA RDX,[0x1af7200]
00d33b00  4839d0                  CMP RAX,RDX
00d33b03  7577                    JNZ 0x00d33b7c
00d33b05  488b05cceb5001          MOV RAX,qword ptr [0x022426d8]
00d33b0c  e88f7fa8ff              CALL 0x007bbaa0
00d33b11  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d33b16  488d0503183900          LEA RAX,[0x10c5320]
00d33b1d  0f1f00                  NOP dword ptr [RAX]
00d33b20  e85be86dff              CALL 0x00412380
00d33b25  c680a000000001          MOV byte ptr [RAX + 0xa0],0x1
00d33b2c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d33b31  8401                    TEST byte ptr [RCX],AL
00d33b33  833da65a560100          CMP dword ptr [0x022995e0],0x0
00d33b3a  7422                    JZ 0x00d33b5e
00d33b3c  0f1f4000                NOP dword ptr [RAX]
00d33b40  e89b0174ff              CALL 0x00473ce0
00d33b45  498903                  MOV qword ptr [R11],RAX
00d33b48  488b91a0000000          MOV RDX,qword ptr [RCX + 0xa0]
00d33b4f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d33b53  488b9180000000          MOV RDX,qword ptr [RCX + 0x80]
00d33b5a  49895310                MOV qword ptr [R11 + 0x10],RDX
00d33b5e  488981a0000000          MOV qword ptr [RCX + 0xa0],RAX
00d33b65  488d1504d7c800          LEA RDX,[0x19c1270]
00d33b6c  48899180000000          MOV qword ptr [RCX + 0x80],RDX
00d33b73  4889c8                  MOV RAX,RCX
00d33b76  4883c420                ADD RSP,0x20
00d33b7a  5d                      POP RBP
00d33b7b  c3                      RET
00d33b7c  488b1d8536dc00          MOV RBX,qword ptr [0x01af7208]
00d33b83  488d0d96fb2600          LEA RCX,[0xfa3720]
00d33b8a  e871be6dff              CALL 0x0040fa00
00d33b90  e84be273ff              CALL 0x00471de0
00d33b95  e946ffffff              JMP 0x00d33ae0
