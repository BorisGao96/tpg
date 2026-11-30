// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).addSubscriber
// function_id: FUNC-0xd31560
// entry: 0xd31560  body_end(excl): 0xd31728
// instructions: 103

00d31560  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d31564  0f8697010000            JBE 0x00d31701
00d3156a  55                      PUSH RBP
00d3156b  4889e5                  MOV RBP,RSP
00d3156e  4883ec40                SUB RSP,0x40
00d31572  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d31577  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00d3157c  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00d31581  ba01000000              MOV EDX,0x1
00d31586  f00fc15070              XADD.LOCK dword ptr [RAX + 0x70],EDX
00d3158b  488d05aeda2000          LEA RAX,[0xf3f040]
00d31592  bb40000000              MOV EBX,0x40
00d31597  e8648d6dff              CALL 0x0040a300
00d3159c  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d315a1  488d05b8193200          LEA RAX,[0x1052f60]
00d315a8  e8d30d6eff              CALL 0x00412380
00d315ad  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00d315b2  48894818                MOV qword ptr [RAX + 0x18],RCX
00d315b6  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d315bb  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d315bf  833d1a80560100          CMP dword ptr [0x022995e0],0x0
00d315c6  750c                    JNZ 0x00d315d4
00d315c8  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00d315cd  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d315d2  eb1a                    JMP 0x00d315ee
00d315d4  e8072774ff              CALL 0x00473ce0
00d315d9  498913                  MOV qword ptr [R11],RDX
00d315dc  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00d315e1  49897308                MOV qword ptr [R11 + 0x8],RSI
00d315e5  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d315ea  49897b10                MOV qword ptr [R11 + 0x10],RDI
00d315ee  488910                  MOV qword ptr [RAX],RDX
00d315f1  48897008                MOV qword ptr [RAX + 0x8],RSI
00d315f5  48897820                MOV qword ptr [RAX + 0x20],RDI
00d315f9  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d315fe  80797500                CMP byte ptr [RCX + 0x75],0x0
00d31602  743a                    JZ 0x00d3163e
00d31604  488d05f5bd2000          LEA RAX,[0xf3d400]
00d3160b  bb01000000              MOV EBX,0x1
00d31610  e8eb8c6dff              CALL 0x0040a300
00d31615  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3161a  8401                    TEST byte ptr [RCX],AL
00d3161c  833dbd7f560100          CMP dword ptr [0x022995e0],0x0
00d31623  7410                    JZ 0x00d31635
00d31625  e8962674ff              CALL 0x00473cc0
00d3162a  498903                  MOV qword ptr [R11],RAX
00d3162d  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d31631  49895308                MOV qword ptr [R11 + 0x8],RDX
00d31635  48894110                MOV qword ptr [RCX + 0x10],RAX
00d31639  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d3163e  488b4130                MOV RAX,qword ptr [RCX + 0x30]
00d31642  488d5c2418              LEA RBX,[RSP + 0x18]
00d31647  e8948e6dff              CALL 0x0040a4e0
00d3164c  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d31651  488b5178                MOV RDX,qword ptr [RCX + 0x78]
00d31655  4885d2                  TEST RDX,RDX
00d31658  0f8498000000            JZ 0x00d316f6
00d3165e  4889542430              MOV qword ptr [RSP + 0x30],RDX
00d31663  488b542418              MOV RDX,qword ptr [RSP + 0x18]
00d31668  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d3166d  488b19                  MOV RBX,qword ptr [RCX]
00d31670  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00d31675  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d31679  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00d3167e  488d053b582f00          LEA RAX,[0x1026ec0]
00d31685  e8f60c6eff              CALL 0x00412380
00d3168a  488d0daf000000          LEA RCX,[0xd31740]
00d31691  488908                  MOV qword ptr [RAX],RCX
00d31694  833d457f560100          CMP dword ptr [0x022995e0],0x0
00d3169b  7507                    JNZ 0x00d316a4
00d3169d  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d316a2  eb0d                    JMP 0x00d316b1
00d316a4  e8f72574ff              CALL 0x00473ca0
00d316a9  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d316ae  49890b                  MOV qword ptr [R11],RCX
00d316b1  48894808                MOV qword ptr [RAX + 0x8],RCX
00d316b5  488b4c2410              MOV RCX,qword ptr [RSP + 0x10]
00d316ba  48894818                MOV qword ptr [RAX + 0x18],RCX
00d316be  833d1b7f560100          CMP dword ptr [0x022995e0],0x0
00d316c5  750c                    JNZ 0x00d316d3
00d316c7  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d316cc  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d316d1  eb16                    JMP 0x00d316e9
00d316d3  e8e82574ff              CALL 0x00473cc0
00d316d8  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d316dd  49890b                  MOV qword ptr [R11],RCX
00d316e0  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d316e5  49895308                MOV qword ptr [R11 + 0x8],RDX
00d316e9  48894810                MOV qword ptr [RAX + 0x10],RCX
00d316ed  48895020                MOV qword ptr [RAX + 0x20],RDX
00d316f1  e84a6e71ff              CALL 0x00448540
00d316f6  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d316fb  4883c440                ADD RSP,0x40
00d316ff  5d                      POP RBP
00d31700  c3                      RET
00d31701  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d31706  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3170b  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d31710  e8cb0674ff              CALL 0x00471de0
00d31715  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3171a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d3171f  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d31724  e937feffff              JMP 0x00d31560
