// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).streamServerRun
// function_id: FUNC-0xe06ec0
// entry: 0xe06ec0  body_end(excl): 0xe07029
// instructions: 80

00e06ec0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e06ec4  0f8638010000            JBE 0x00e07002
00e06eca  55                      PUSH RBP
00e06ecb  4889e5                  MOV RBP,RSP
00e06ece  4883ec58                SUB RSP,0x58
00e06ed2  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e06ed7  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e06edc  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e06ee1  488b9368010000          MOV RDX,qword ptr [RBX + 0x168]
00e06ee8  4889c8                  MOV RAX,RCX
00e06eeb  ffd2                    CALL RDX
00e06eed  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e06ef1  4889d8                  MOV RAX,RBX
00e06ef4  ffd1                    CALL RCX
00e06ef6  4889442428              MOV qword ptr [RSP + 0x28],RAX
00e06efb  90                      NOP
00e06efc  bb11000000              MOV EBX,0x11
00e06f01  488d05248d2f00          LEA RAX,[0x10ffc2c]
00e06f08  e8f3a393ff              CALL 0x00741300
00e06f0d  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00e06f12  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e06f17  488d05e2681400          LEA RAX,[0xf4d800]
00e06f1e  6690                    NOP
00e06f20  e85bb460ff              CALL 0x00412380
00e06f25  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e06f2a  48c7400802000000        MOV qword ptr [RAX + 0x8],0x2
00e06f32  488d0d29222e00          LEA RCX,[0x10e9162]
00e06f39  488908                  MOV qword ptr [RAX],RCX
00e06f3c  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e06f41  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e06f46  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e06f4b  488d050e1a2300          LEA RAX,[0x1038960]
00e06f52  e8090f61ff              CALL 0x00417e60
00e06f57  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e06f5f  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e06f67  833d7226490100          CMP dword ptr [0x022995e0],0x0
00e06f6e  7507                    JNZ 0x00e06f77
00e06f70  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e06f75  eb14                    JMP 0x00e06f8b
00e06f77  e844cd66ff              CALL 0x00473cc0
00e06f7c  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e06f81  49890b                  MOV qword ptr [R11],RCX
00e06f84  488b10                  MOV RDX,qword ptr [RAX]
00e06f87  49895308                MOV qword ptr [R11 + 0x8],RDX
00e06f8b  488908                  MOV qword ptr [RAX],RCX
00e06f8e  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e06f93  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e06f9a  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e06f9f  90                      NOP
00e06fa0  ffd2                    CALL RDX
00e06fa2  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e06fa7  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e06fac  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e06fb1  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00e06fb8  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e06fbd  ffd1                    CALL RCX
00e06fbf  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e06fc4  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e06fc9  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e06fcd  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00e06fd2  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e06fd7  488d05c28a1b00          LEA RAX,[0xfbfaa0]
00e06fde  6690                    NOP
00e06fe0  e89b8e60ff              CALL 0x0040fe80
00e06fe5  4889c3                  MOV RBX,RAX
00e06fe8  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e06fed  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e06ff2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00e06ff7  e88489f2ff              CALL 0x00d2f980
00e06ffc  4883c458                ADD RSP,0x58
00e07000  5d                      POP RBP
00e07001  c3                      RET
00e07002  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e07007  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e0700c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e07011  e8caad66ff              CALL 0x00471de0
00e07016  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e0701b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e07020  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e07025  e996feffff              JMP 0x00e06ec0
