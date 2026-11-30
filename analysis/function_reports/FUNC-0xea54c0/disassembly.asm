// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router::app/internal/router.NewHTTPServer.func1.1
// function_id: FUNC-0xea54c0
// entry: 0xea54c0  body_end(excl): 0xea5513
// instructions: 24

00ea54c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea54c4  7647                    JBE 0x00ea550d
00ea54c6  55                      PUSH RBP
00ea54c7  4889e5                  MOV RBP,RSP
00ea54ca  4883ec38                SUB RSP,0x38
00ea54ce  488d442448              LEA RAX,[RSP + 0x48]
00ea54d3  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea54d7  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00ea54dc  0f1f4000                NOP dword ptr [RAX]
00ea54e0  e81b7e59ff              CALL 0x0043d300
00ea54e5  4885c0                  TEST RAX,RAX
00ea54e8  741d                    JZ 0x00ea5507
00ea54ea  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00ea54ef  488d1d4fcb2600          LEA RBX,[0x1112045]
00ea54f6  b91f000000              MOV ECX,0x1f
00ea54fb  31ff                    XOR EDI,EDI
00ea54fd  31f6                    XOR ESI,ESI
00ea54ff  4989f0                  MOV R8,RSI
00ea5502  e839cfc2ff              CALL 0x00ad2440
00ea5507  4883c438                ADD RSP,0x38
00ea550b  5d                      POP RBP
00ea550c  c3                      RET
00ea550d  e82ec85cff              CALL 0x00471d40
00ea5512  ebac                    JMP 0x00ea54c0
