// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).RemoveStream
// function_id: FUNC-0xd30ce0
// entry: 0xd30ce0  body_end(excl): 0xd30e04
// instructions: 62

00d30ce0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d30ce4  0f86f1000000            JBE 0x00d30ddb
00d30cea  55                      PUSH RBP
00d30ceb  4889e5                  MOV RBP,RSP
00d30cee  4883ec48                SUB RSP,0x48
00d30cf2  66440fd67c2440          MOVQ qword ptr [RSP + 0x40],XMM15
00d30cf9  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d30cfe  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d30d03  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d30d08  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30d0d  8400                    TEST byte ptr [RAX],AL
00d30d0f  488d5038                LEA RDX,[RAX + 0x38]
00d30d13  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d30d18  4889d0                  MOV RAX,RDX
00d30d1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d30d20  e85bf574ff              CALL 0x00480280
00d30d25  440f117c2430            MOVUPS xmmword ptr [RSP + 0x30],XMM15
00d30d2b  488d0dee000000          LEA RCX,[0xd30e20]
00d30d32  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d30d37  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d30d3c  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00d30d41  488d4c2430              LEA RCX,[RSP + 0x30]
00d30d46  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d30d4b  c644242701              MOV byte ptr [RSP + 0x27],0x1
00d30d50  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d30d55  488b5930                MOV RBX,qword ptr [RCX + 0x30]
00d30d59  488d0580b92500          LEA RAX,[0xf8c6e0]
00d30d60  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d30d65  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d30d6a  e851696eff              CALL 0x004176c0
00d30d6f  48833800                CMP qword ptr [RAX],0x0
00d30d73  7446                    JZ 0x00d30dbb
00d30d75  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d30d7a  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d30d7e  488d055bb92500          LEA RAX,[0xf8c6e0]
00d30d85  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d30d8a  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d30d8f  e82c696eff              CALL 0x004176c0
00d30d94  488b00                  MOV RAX,qword ptr [RAX]
00d30d97  e824070000              CALL 0x00d314c0
00d30d9c  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00d30da1  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d30da5  488d0534b92500          LEA RAX,[0xf8c6e0]
00d30dac  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00d30db1  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d30db6  e8c5746eff              CALL 0x00418280
00d30dbb  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30dc0  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00d30dc5  488b02                  MOV RAX,qword ptr [RDX]
00d30dc8  ffd0                    CALL RAX
00d30dca  4883c448                ADD RSP,0x48
00d30dce  5d                      POP RBP
00d30dcf  c3                      RET
00d30ddb  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d30de0  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d30de5  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d30dea  e8f10f74ff              CALL 0x00471de0
00d30def  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d30df4  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d30df9  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d30dfe  6690                    NOP
00d30e00  e9dbfeffff              JMP 0x00d30ce0
