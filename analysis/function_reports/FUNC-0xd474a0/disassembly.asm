// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/images_service/entity::type:.eq.app/internal/web/service/images_service/entity.OpenaiImagesGenerationsParam
// function_id: FUNC-0xd474a0
// entry: 0xd474a0  body_end(excl): 0xd47517
// instructions: 34

00d474a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d474a4  7657                    JBE 0x00d474fd
00d474a6  55                      PUSH RBP
00d474a7  4889e5                  MOV RBP,RSP
00d474aa  4883ec18                SUB RSP,0x18
00d474ae  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00d474b2  48394b08                CMP qword ptr [RBX + 0x8],RCX
00d474b6  751f                    JNZ 0x00d474d7
00d474b8  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d474bd  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d474c2  488b13                  MOV RDX,qword ptr [RBX]
00d474c5  488b30                  MOV RSI,qword ptr [RAX]
00d474c8  4889f0                  MOV RAX,RSI
00d474cb  4889d3                  MOV RBX,RDX
00d474ce  e8ad026cff              CALL 0x00407780
00d474d3  84c0                    TEST AL,AL
00d474d5  7504                    JNZ 0x00d474db
00d474d7  31c0                    XOR EAX,EAX
00d474d9  eb1c                    JMP 0x00d474f7
00d474db  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00d474e0  4883c010                ADD RAX,0x10
00d474e4  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d474e9  4883c310                ADD RBX,0x10
00d474ed  b938000000              MOV ECX,0x38
00d474f2  e889026cff              CALL 0x00407780
00d474f7  4883c418                ADD RSP,0x18
00d474fb  5d                      POP RBP
00d474fc  c3                      RET
00d474fd  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d47502  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d47507  e8d4a872ff              CALL 0x00471de0
00d4750c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d47511  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d47516  eb88                    JMP 0x00d474a0
