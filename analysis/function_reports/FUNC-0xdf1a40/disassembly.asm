// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools.func1.1
// function_id: FUNC-0xdf1a40
// entry: 0xdf1a40  body_end(excl): 0xdf1b14
// instructions: 48

00df1a40  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00df1a44  0f86c1000000            JBE 0x00df1b0b
00df1a4a  55                      PUSH RBP
00df1a4b  4889e5                  MOV RBP,RSP
00df1a4e  4883ec68                SUB RSP,0x68
00df1a52  488d442478              LEA RAX,[RSP + 0x78]
00df1a57  e8a4b864ff              CALL 0x0043d300
00df1a5c  0f1f4000                NOP dword ptr [RAX]
00df1a60  4885c0                  TEST RAX,RAX
00df1a63  0f849c000000            JZ 0x00df1b05
00df1a69  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00df1a6e  4889442420              MOV qword ptr [RSP + 0x20],RAX
00df1a73  e808fbcdff              CALL 0x00ad1580
00df1a78  4889442428              MOV qword ptr [RSP + 0x28],RAX
00df1a7d  0f1f00                  NOP dword ptr [RAX]
00df1a80  e87b26ccff              CALL 0x00ab4100
00df1a85  440f117c2438            MOVUPS xmmword ptr [RSP + 0x38],XMM15
00df1a8b  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00df1a91  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00df1a97  488d0d228a1400          LEA RCX,[0xf3a4c0]
00df1a9e  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00df1aa3  488d15b601d000          LEA RDX,[0x1af1c60]
00df1aaa  4889542440              MOV qword ptr [RSP + 0x40],RDX
00df1aaf  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00df1ab4  4889542448              MOV qword ptr [RSP + 0x48],RDX
00df1ab9  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00df1abe  4889542450              MOV qword ptr [RSP + 0x50],RDX
00df1ac3  4889c2                  MOV RDX,RAX
00df1ac6  31c0                    XOR EAX,EAX
00df1ac8  4889de                  MOV RSI,RBX
00df1acb  4889d3                  MOV RBX,RDX
00df1ace  4889f1                  MOV RCX,RSI
00df1ad1  e82a7d66ff              CALL 0x00459800
00df1ad6  e845e261ff              CALL 0x0040fd20
00df1adb  488d0dde891400          LEA RCX,[0xf3a4c0]
00df1ae2  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00df1ae7  4889442460              MOV qword ptr [RSP + 0x60],RAX
00df1aec  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00df1af1  488d5c2438              LEA RBX,[RSP + 0x38]
00df1af6  b903000000              MOV ECX,0x3
00df1afb  4889cf                  MOV RDI,RCX
00df1afe  6690                    NOP
00df1b00  e83b2fceff              CALL 0x00ad4a40
00df1b05  4883c468                ADD RSP,0x68
00df1b09  5d                      POP RBP
00df1b0a  c3                      RET
00df1b0b  e8d00268ff              CALL 0x00471de0
00df1b10  e92bffffff              JMP 0x00df1a40
