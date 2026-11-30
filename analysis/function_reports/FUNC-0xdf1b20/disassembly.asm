// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.getWriter.func1
// function_id: FUNC-0xdf1b20
// entry: 0xdf1b20  body_end(excl): 0xdf1bfd
// instructions: 46

00df1b20  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00df1b24  0f86ca000000            JBE 0x00df1bf4
00df1b2a  55                      PUSH RBP
00df1b2b  4889e5                  MOV RBP,RSP
00df1b2e  4883ec48                SUB RSP,0x48
00df1b32  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00df1b38  48c74424400e000000      MOV qword ptr [RSP + 0x40],0xe
00df1b41  488d159dab3000          LEA RDX,[0x10fc6e5]
00df1b48  4889542438              MOV qword ptr [RSP + 0x38],RDX
00df1b4d  488d0528782f00          LEA RAX,[0x10e937c]
00df1b54  bb03000000              MOV EBX,0x3
00df1b59  488d4c2438              LEA RCX,[RSP + 0x38]
00df1b5e  bf01000000              MOV EDI,0x1
00df1b63  4889fe                  MOV RSI,RDI
00df1b66  e8d502ffff              CALL 0x00de1e40
00df1b6b  4889442430              MOV qword ptr [RSP + 0x30],RAX
00df1b70  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00df1b75  488d0564082d00          LEA RAX,[0x10c23e0]
00df1b7c  0f1f4000                NOP dword ptr [RAX]
00df1b80  e8fb0762ff              CALL 0x00412380
00df1b85  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00df1b8a  488910                  MOV qword ptr [RAX],RDX
00df1b8d  833d4c7a4a0100          CMP dword ptr [0x022995e0],0x0
00df1b94  750a                    JNZ 0x00df1ba0
00df1b96  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df1b9b  eb10                    JMP 0x00df1bad
00df1ba0  e8fb2068ff              CALL 0x00473ca0
00df1ba5  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00df1baa  49890b                  MOV qword ptr [R11],RCX
00df1bad  48894808                MOV qword ptr [RAX + 0x8],RCX
00df1bb1  48c7401812000000        MOV qword ptr [RAX + 0x18],0x12
00df1bb9  488d0d69fa3000          LEA RCX,[0x1101629]
00df1bc0  48894810                MOV qword ptr [RAX + 0x10],RCX
00df1bc4  c680c000000001          MOV byte ptr [RAX + 0xc0],0x1
00df1bcb  833d0e7a4a0100          CMP dword ptr [0x022995e0],0x0
00df1bd2  7413                    JZ 0x00df1be7
00df1bd4  e8e72068ff              CALL 0x00473cc0
00df1bd9  498903                  MOV qword ptr [R11],RAX
00df1bdc  488b0d650f4701          MOV RCX,qword ptr [0x02262b48]
00df1be3  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df1be7  4889055a0f4701          MOV qword ptr [0x02262b48],RAX
00df1bee  4883c448                ADD RSP,0x48
00df1bf2  5d                      POP RBP
00df1bf3  c3                      RET
00df1bf4  e8e70168ff              CALL 0x00471de0
00df1bf9  e922ffffff              JMP 0x00df1b20
