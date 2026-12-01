// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.init
// function_id: FUNC-0xd45ac0
// entry: 0xd45ac0  body_end(excl): 0xd45ad7
// instructions: 9

00d45ac0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d45ac4  760b                    JBE 0x00d45ad1
00d45ac6  55                      PUSH RBP
00d45ac7  4889e5                  MOV RBP,RSP
00d45aca  e811000000              CALL 0x00d45ae0
00d45acf  5d                      POP RBP
00d45ad0  c3                      RET
00d45ad1  e80ac372ff              CALL 0x00471de0
00d45ad6  ebe8                    JMP 0x00d45ac0
