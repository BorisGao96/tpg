// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).processEvent.func1
// function_id: FUNC-0xd31f80
// entry: 0xd31f80  body_end(excl): 0xd31f94
// instructions: 8

00d31f80  83f80a                  CMP EAX,0xa
00d31f83  7507                    JNZ 0x00d31f8c
00d31f85  b901000000              MOV ECX,0x1
00d31f8a  eb06                    JMP 0x00d31f92
00d31f8c  83f80d                  CMP EAX,0xd
00d31f8f  0f94c1                  SETZ CL
00d31f92  89c8                    MOV EAX,ECX
00d31f94  c3                      RET
