// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).DisableLog.func1
// function_id: FUNC-0xea2140
// entry: 0xea2140  body_end(excl): 0xea2185
// instructions: 20

00ea2140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00ea2144  7625                    JBE 0x00ea216b
00ea2146  55                      PUSH RBP
00ea2147  4889e5                  MOV RBP,RSP
00ea214a  4883ec08                SUB RSP,0x8
00ea214e  4889442418              MOV qword ptr [RSP + 0x18],RAX
00ea2153  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00ea2158  488b8800020000          MOV RCX,qword ptr [RAX + 0x200]
00ea215f  90                      NOP
00ea2160  4889d8                  MOV RAX,RBX
00ea2163  ffd1                    CALL RCX
00ea2165  4883c408                ADD RSP,0x8
00ea2169  5d                      POP RBP
00ea216a  c3                      RET
00ea216b  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea2170  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea2175  e866fc5cff              CALL 0x00471de0
00ea217a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea217f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea2184  ebba                    JMP 0x00ea2140
