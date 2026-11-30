// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.getWriter
// function_id: FUNC-0xdf16c0
// entry: 0xdf16c0  body_end(excl): 0xdf1701
// instructions: 19

00df16c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00df16c4  7633                    JBE 0x00df16f9
00df16c6  55                      PUSH RBP
00df16c7  4889e5                  MOV RBP,RSP
00df16ca  4883ec10                SUB RSP,0x10
00df16ce  90                      NOP
00df16cf  8b0deb7d4a01            MOV ECX,dword ptr [0x022994c0]
00df16d5  85c9                    TEST ECX,ECX
00df16d7  7513                    JNZ 0x00df16ec
00df16d9  488d05e07d4a01          LEA RAX,[0x22994c0]
00df16e0  488d1d99fbbc00          LEA RBX,[0x19c1280]
00df16e7  e894d968ff              CALL 0x0047f080
00df16ec  488b0555144701          MOV RAX,qword ptr [0x02262b48]
00df16f3  4883c410                ADD RSP,0x10
00df16f7  5d                      POP RBP
00df16f8  c3                      RET
00df16f9  e8e20668ff              CALL 0x00471de0
00df16fe  6690                    NOP
00df1700  ebbe                    JMP 0x00df16c0
