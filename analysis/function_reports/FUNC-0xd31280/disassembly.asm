// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).process
// function_id: FUNC-0xd31280
// entry: 0xd31280  body_end(excl): 0xd313c4
// instructions: 78

00d31280  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31284  0f861a010000            JBE 0x00d313a4
00d3128a  55                      PUSH RBP
00d3128b  4889e5                  MOV RBP,RSP
00d3128e  4883ec48                SUB RSP,0x48
00d31292  80781800                CMP byte ptr [RAX + 0x18],0x0
00d31296  0f84ff000000            JZ 0x00d3139b
00d3129c  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00d312a1  488b15200a5301          MOV RDX,qword ptr [0x02261cc8]
00d312a8  488b7338                MOV RSI,qword ptr [RBX + 0x38]
00d312ac  83ba40010000ff          CMP dword ptr [RDX + 0x140],-0x1
00d312b3  7530                    JNZ 0x00d312e5
00d312b5  4889f2                  MOV RDX,RSI
00d312b8  48c1e603                SHL RSI,0x3
00d312bc  4883c605                ADD RSI,0x5
00d312c0  48b8abaaaaaaaaaaaaaa    MOV RAX,-0x5555555555555555
00d312ca  4889d1                  MOV RCX,RDX
00d312cd  48f7ee                  IMUL RSI
00d312d0  488d14ca                LEA RDX,[RDX + RCX*0x8]
00d312d4  488d5205                LEA RDX,[RDX + 0x5]
00d312d8  48c1fa02                SAR RDX,0x2
00d312dc  48c1fe3f                SAR RSI,0x3f
00d312e0  4829f2                  SUB RDX,RSI
00d312e3  eb27                    JMP 0x00d3130c
00d312e5  488d7e02                LEA RDI,[RSI + 0x2]
00d312e9  48b8abaaaaaaaaaaaaaa    MOV RAX,-0x5555555555555555
00d312f3  48f7ef                  IMUL RDI
00d312f6  488d1432                LEA RDX,[RDX + RSI*0x1]
00d312fa  488d5202                LEA RDX,[RDX + 0x2]
00d312fe  48d1fa                  SAR RDX,0x1
00d31301  48c1ff3f                SAR RDI,0x3f
00d31305  4829fa                  SUB RDX,RDI
00d31308  48c1e202                SHL RDX,0x2
00d3130c  4889542438              MOV qword ptr [RSP + 0x38],RDX
00d31311  488d05e8942000          LEA RAX,[0xf3a800]
00d31318  4889d3                  MOV RBX,RDX
00d3131b  4889d9                  MOV RCX,RBX
00d3131e  6690                    NOP
00d31320  e8db4272ff              CALL 0x00455600
00d31325  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d3132a  488b1597095301          MOV RDX,qword ptr [0x02261cc8]
00d31331  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00d31336  488b7e30                MOV RDI,qword ptr [RSI + 0x30]
00d3133a  4c8b4638                MOV R8,qword ptr [RSI + 0x38]
00d3133e  4c8b4e40                MOV R9,qword ptr [RSI + 0x40]
00d31342  4889c3                  MOV RBX,RAX
00d31345  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d3134a  4889d0                  MOV RAX,RDX
00d3134d  4889fa                  MOV RDX,RDI
00d31350  4889cf                  MOV RDI,RCX
00d31353  4889d6                  MOV RSI,RDX
00d31356  e885a478ff              CALL 0x004bb7e0
00d3135b  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00d31360  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00d31365  48895038                MOV qword ptr [RAX + 0x38],RDX
00d31369  48895040                MOV qword ptr [RAX + 0x40],RDX
00d3136d  833d6c82560100          CMP dword ptr [0x022995e0],0x0
00d31374  750a                    JNZ 0x00d31380
00d31376  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d3137b  eb18                    JMP 0x00d31395
00d31380  e83b2974ff              CALL 0x00473cc0
00d31385  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d3138a  49890b                  MOV qword ptr [R11],RCX
00d3138d  488b5030                MOV RDX,qword ptr [RAX + 0x30]
00d31391  49895308                MOV qword ptr [R11 + 0x8],RDX
00d31395  48894830                MOV qword ptr [RAX + 0x30],RCX
00d31399  eb03                    JMP 0x00d3139e
00d3139b  4889d8                  MOV RAX,RBX
00d3139e  4883c448                ADD RSP,0x48
00d313a2  5d                      POP RBP
00d313a3  c3                      RET
00d313a4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d313a9  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d313ae  e82d0a74ff              CALL 0x00471de0
00d313b3  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d313b8  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d313bd  0f1f00                  NOP dword ptr [RAX]
00d313c0  e9bbfeffff              JMP 0x00d31280
