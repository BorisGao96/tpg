// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/audio_service/entity::app/internal/web/service/audio_service/entity.init
// function_id: FUNC-0xd1cca0
// entry: 0xd1cca0  body_end(excl): 0xd1cd2a
// instructions: 32

00d1cca0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d1cca4  767b                    JBE 0x00d1cd21
00d1cca6  55                      PUSH RBP
00d1cca7  4889e5                  MOV RBP,RSP
00d1ccaa  4883ec28                SUB RSP,0x28
00d1ccae  e82d616fff              CALL 0x00412de0
00d1ccb3  4889442420              MOV qword ptr [RSP + 0x20],RAX
00d1ccb8  4889c3                  MOV RBX,RAX
00d1ccbb  488d0dc61a3e00          LEA RCX,[0x10fe788]
00d1ccc2  bf10000000              MOV EDI,0x10
00d1ccc7  488d0592f52600          LEA RAX,[0xf8c260]
00d1ccce  e88db16fff              CALL 0x00417e60
00d1ccd3  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00d1ccdb  833dfec8570100          CMP dword ptr [0x022995e0],0x0
00d1cce2  7507                    JNZ 0x00d1cceb
00d1cce4  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d1cce9  eb1f                    JMP 0x00d1cd0a
00d1cceb  488b08                  MOV RCX,qword ptr [RAX]
00d1ccee  e8ed6f75ff              CALL 0x00473ce0
00d1ccf3  49890b                  MOV qword ptr [R11],RCX
00d1ccf6  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d1ccfb  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d1ccff  488b159a565401          MOV RDX,qword ptr [0x022623a0]
00d1cd06  49895310                MOV qword ptr [R11 + 0x10],RDX
00d1cd0a  488d15275c3d00          LEA RDX,[0x10f2938]
00d1cd11  488910                  MOV qword ptr [RAX],RDX
00d1cd14  48890d85565401          MOV qword ptr [0x022623a0],RCX
00d1cd1b  4883c428                ADD RSP,0x28
00d1cd1f  5d                      POP RBP
00d1cd20  c3                      RET
00d1cd21  e8ba5075ff              CALL 0x00471de0
00d1cd26  e975ffffff              JMP 0x00d1cca0
