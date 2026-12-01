// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.GetImageType
// function_id: FUNC-0xd45a00
// entry: 0xd45a00  body_end(excl): 0xd45ab5
// instructions: 47

00d45a00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d45a04  0f868e000000            JBE 0x00d45a98
00d45a0a  55                      PUSH RBP
00d45a0b  4889e5                  MOV RBP,RSP
00d45a0e  4883ec20                SUB RSP,0x20
00d45a12  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00d45a17  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d45a1c  0f1f4000                NOP dword ptr [RAX]
00d45a20  e89b1afdff              CALL 0x00d174c0
00d45a25  84c0                    TEST AL,AL
00d45a27  755d                    JNZ 0x00d45a86
00d45a29  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d45a2e  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00d45a35  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d45a3a  ffd1                    CALL RCX
00d45a3c  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d45a40  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d45a44  488b7940                MOV RDI,qword ptr [RCX + 0x40]
00d45a48  488b1d59c95101          MOV RBX,qword ptr [0x022623a8]
00d45a4f  488d050a682400          LEA RAX,[0xf8c260]
00d45a56  4889d1                  MOV RCX,RDX
00d45a59  e822206dff              CALL 0x00417a80
00d45a5e  6690                    NOP
00d45a60  84db                    TEST BL,BL
00d45a62  7410                    JZ 0x00d45a74
00d45a64  488b08                  MOV RCX,qword ptr [RAX]
00d45a67  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d45a6b  4889c8                  MOV RAX,RCX
00d45a6e  4883c420                ADD RSP,0x20
00d45a72  5d                      POP RBP
00d45a73  c3                      RET
00d45a74  488d05bc003b00          LEA RAX,[0x10f5b37]
00d45a7b  bb08000000              MOV EBX,0x8
00d45a80  4883c420                ADD RSP,0x20
00d45a84  5d                      POP RBP
00d45a85  c3                      RET
00d45a86  488d05aa003b00          LEA RAX,[0x10f5b37]
00d45a8d  bb08000000              MOV EBX,0x8
00d45a92  4883c420                ADD RSP,0x20
00d45a96  5d                      POP RBP
00d45a97  c3                      RET
00d45a98  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d45a9d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d45aa2  e839c372ff              CALL 0x00471de0
00d45aa7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d45aac  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d45ab1  e94affffff              JMP 0x00d45a00
