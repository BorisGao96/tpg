// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::type:.eq.app/internal/web/service/chat_service/entity.ReplyResponse
// function_id: FUNC-0xd33a80
// entry: 0xd33a80  body_end(excl): 0xd33ad7
// instructions: 26

00d33a80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d33a84  7637                    JBE 0x00d33abd
00d33a86  55                      PUSH RBP
00d33a87  4889e5                  MOV RBP,RSP
00d33a8a  4883ec18                SUB RSP,0x18
00d33a8e  488b10                  MOV RDX,qword ptr [RAX]
00d33a91  483913                  CMP qword ptr [RBX],RDX
00d33a94  751f                    JNZ 0x00d33ab5
00d33a96  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00d33a9a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d33aa0  48394b10                CMP qword ptr [RBX + 0x10],RCX
00d33aa4  750f                    JNZ 0x00d33ab5
00d33aa6  488b5b08                MOV RBX,qword ptr [RBX + 0x8]
00d33aaa  488b4008                MOV RAX,qword ptr [RAX + 0x8]
00d33aae  e8cd3c6dff              CALL 0x00407780
00d33ab3  eb02                    JMP 0x00d33ab7
00d33ab5  31c0                    XOR EAX,EAX
00d33ab7  4883c418                ADD RSP,0x18
00d33abb  5d                      POP RBP
00d33abc  c3                      RET
00d33abd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d33ac2  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d33ac7  e814e373ff              CALL 0x00471de0
00d33acc  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d33ad1  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d33ad6  eba8                    JMP 0x00d33a80
