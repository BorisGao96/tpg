// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewEventStreamReader.func1
// function_id: FUNC-0xd31e80
// entry: 0xd31e80  body_end(excl): 0xd31f77
// instructions: 74

00d31e80  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31e84  0f86bc000000            JBE 0x00d31f46
00d31e8a  55                      PUSH RBP
00d31e8b  4889e5                  MOV RBP,RSP
00d31e8e  4883ec18                SUB RSP,0x18
00d31e92  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d31e97  40887c2440              MOV byte ptr [RSP + 0x40],DIL
00d31e9c  0f1f4000                NOP dword ptr [RAX]
00d31ea0  4084ff                  TEST DIL,DIL
00d31ea3  741a                    JZ 0x00d31ebf
00d31ea5  4885db                  TEST RBX,RBX
00d31ea8  7515                    JNZ 0x00d31ebf
00d31eaa  31c0                    XOR EAX,EAX
00d31eac  31db                    XOR EBX,EBX
00d31eae  4889c1                  MOV RCX,RAX
00d31eb1  4889c7                  MOV RDI,RAX
00d31eb4  31f6                    XOR ESI,ESI
00d31eb6  4989d8                  MOV R8,RBX
00d31eb9  4883c418                ADD RSP,0x18
00d31ebd  5d                      POP RBP
00d31ebe  c3                      RET
00d31ebf  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d31ec4  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00d31ec9  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d31ece  e8cdd4ffff              CALL 0x00d2f3a0
00d31ed3  4885c0                  TEST RAX,RAX
00d31ed6  7c2a                    JL 0x00d31f02
00d31ed8  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d31edd  0f1f00                  NOP dword ptr [RAX]
00d31ee0  4839d0                  CMP RAX,RDX
00d31ee3  7758                    JA 0x00d31f3d
00d31ee5  4c8d0c18                LEA R9,[RAX + RBX*0x1]
00d31ee9  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d31eee  4889c1                  MOV RCX,RAX
00d31ef1  4889d7                  MOV RDI,RDX
00d31ef4  31f6                    XOR ESI,ESI
00d31ef6  4531c0                  XOR R8D,R8D
00d31ef9  4c89c8                  MOV RAX,R9
00d31efc  4883c418                ADD RSP,0x18
00d31f00  5d                      POP RBP
00d31f01  c3                      RET
00d31f02  0fb6542440              MOVZX EDX,byte ptr [RSP + 0x40]
00d31f07  84d2                    TEST DL,DL
00d31f09  741d                    JZ 0x00d31f28
00d31f0b  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d31f10  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d31f15  4889c1                  MOV RCX,RAX
00d31f18  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00d31f1d  31f6                    XOR ESI,ESI
00d31f1f  4531c0                  XOR R8D,R8D
00d31f22  4883c418                ADD RSP,0x18
00d31f26  5d                      POP RBP
00d31f27  c3                      RET
00d31f28  31c0                    XOR EAX,EAX
00d31f2a  31db                    XOR EBX,EBX
00d31f2c  4889c1                  MOV RCX,RAX
00d31f2f  4889c7                  MOV RDI,RAX
00d31f32  31f6                    XOR ESI,ESI
00d31f34  4989d8                  MOV R8,RBX
00d31f37  4883c418                ADD RSP,0x18
00d31f3b  5d                      POP RBP
00d31f3c  c3                      RET
00d31f3d  4889c1                  MOV RCX,RAX
00d31f40  e89b2174ff              CALL 0x004740e0
00d31f46  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d31f4b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d31f50  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d31f55  40887c2420              MOV byte ptr [RSP + 0x20],DIL
00d31f5a  e881fe73ff              CALL 0x00471de0
00d31f5f  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d31f64  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d31f69  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d31f6e  0fb67c2420              MOVZX EDI,byte ptr [RSP + 0x20]
00d31f73  e908ffffff              JMP 0x00d31e80
