// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream
// function_id: FUNC-0xe048e0
// entry: 0xe048e0  body_end(excl): 0xe05bad
// instructions: 888

00e048e0  4c8da42498fdffff        LEA R12,[RSP + -0x268]
00e048e8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e048ec  0f8682120000            JBE 0x00e05b74
00e048f2  55                      PUSH RBP
00e048f3  4889e5                  MOV RBP,RSP
00e048f6  4881ece0020000          SUB RSP,0x2e0
00e048fd  48899c2450040000        MOV qword ptr [RSP + 0x450],RBX
00e04905  48898c2458040000        MOV qword ptr [RSP + 0x458],RCX
00e0490d  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00e04915  488d05c4102c00          LEA RAX,[0x10c59e0]
00e0491c  0f1f4000                NOP dword ptr [RAX]
00e04920  e85bda60ff              CALL 0x00412380
00e04925  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00e0492d  833dac4c490100          CMP dword ptr [0x022995e0],0x0
00e04934  741f                    JZ 0x00e04955
00e04936  4889c3                  MOV RBX,RAX
00e04939  488d8c24f0020000        LEA RCX,[RSP + 0x2f0]
00e04941  488d0598102c00          LEA RAX,[0x10c59e0]
00e04948  e8d34161ff              CALL 0x00418b20
00e0494d  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00e04955  488b8c24f0020000        MOV RCX,qword ptr [RSP + 0x2f0]
00e0495d  488908                  MOV qword ptr [RAX],RCX
00e04960  488d7808                LEA RDI,[RAX + 0x8]
00e04964  4889bc2440020000        MOV qword ptr [RSP + 0x240],RDI
00e0496c  488db424f8020000        LEA RSI,[RSP + 0x2f8]
00e04974  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e0497d  0f1f00                  NOP dword ptr [RAX]
00e04980  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e04985  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0498a  e88bfc66ff              CALL 0x0047461a
00e0498f  488b6d00                MOV RBP,qword ptr [RBP]
00e04993  488d0586a02300          LEA RAX,[0x103ea20]
00e0499a  e8e1d960ff              CALL 0x00412380
00e0499f  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00e049a7  488d05b29b1e00          LEA RAX,[0xfee560]
00e049ae  e8cdd960ff              CALL 0x00412380
00e049b3  48898424a0020000        MOV qword ptr [RSP + 0x2a0],RAX
00e049bb  440f117808              MOVUPS xmmword ptr [RAX + 0x8],XMM15
00e049c0  488d05f95a1300          LEA RAX,[0xf3a4c0]
00e049c7  e8b4d960ff              CALL 0x00412380
00e049cc  4889842448020000        MOV qword ptr [RSP + 0x248],RAX
00e049d4  48c70000000000          MOV qword ptr [RAX],0x0
00e049db  488d05de5a1300          LEA RAX,[0xf3a4c0]
00e049e2  e899d960ff              CALL 0x00412380
00e049e7  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e049ef  48c70000000000          MOV qword ptr [RAX],0x0
00e049f6  488d05231f1a00          LEA RAX,[0xfa6920]
00e049fd  0f1f00                  NOP dword ptr [RAX]
00e04a00  e87bd960ff              CALL 0x00412380
00e04a05  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e04a0d  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e04a11  488d05081f1a00          LEA RAX,[0xfa6920]
00e04a18  e863d960ff              CALL 0x00412380
00e04a1d  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e04a25  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e04a29  488d05f01e1a00          LEA RAX,[0xfa6920]
00e04a30  e84bd960ff              CALL 0x00412380
00e04a35  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e04a3d  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e04a41  488d05f85b1300          LEA RAX,[0xf3a640]
00e04a48  e833d960ff              CALL 0x00412380
00e04a4d  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e04a55  488d05e45b1300          LEA RAX,[0xf3a640]
00e04a5c  0f1f4000                NOP dword ptr [RAX]
00e04a60  e81bd960ff              CALL 0x00412380
00e04a65  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e04a6d  488d05cc5b1300          LEA RAX,[0xf3a640]
00e04a74  e807d960ff              CALL 0x00412380
00e04a79  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00e04a81  bb00100000              MOV EBX,0x1000
00e04a86  488d05b3a51300          LEA RAX,[0xf3f040]
00e04a8d  e86e5860ff              CALL 0x0040a300
00e04a92  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e04a9a  bb01000000              MOV EBX,0x1
00e04a9f  488d055a891300          LEA RAX,[0xf3d400]
00e04aa6  e8555860ff              CALL 0x0040a300
00e04aab  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e04ab3  bb00100000              MOV EBX,0x1000
00e04ab8  488d0581a51300          LEA RAX,[0xf3f040]
00e04abf  90                      NOP
00e04ac0  e83b5860ff              CALL 0x0040a300
00e04ac5  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e04acd  bb01000000              MOV EBX,0x1
00e04ad2  488d0527891300          LEA RAX,[0xf3d400]
00e04ad9  e8225860ff              CALL 0x0040a300
00e04ade  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e04ae6  e815386dff              CALL 0x004d8300
00e04aeb  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e04af3  48899c24c8010000        MOV qword ptr [RSP + 0x1c8],RBX
00e04afb  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e04b03  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e04b0b  4c8b4250                MOV R8,qword ptr [RDX + 0x50]
00e04b0f  488b842458040000        MOV RAX,qword ptr [RSP + 0x458]
00e04b17  41ffd0                  CALL R8
00e04b1a  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e04b22  488d1defedd000          LEA RBX,[0x1b13918]
00e04b29  4889c1                  MOV RCX,RAX
00e04b2c  488bbc24a8020000        MOV RDI,qword ptr [RSP + 0x2a8]
00e04b34  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e04b3c  0f1f4000                NOP dword ptr [RAX]
00e04b40  e89ba7ffff              CALL 0x00dff2e0
00e04b45  48899c24c0010000        MOV qword ptr [RSP + 0x1c0],RBX
00e04b4d  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e04b55  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e04b5d  4889bc24b8010000        MOV qword ptr [RSP + 0x1b8],RDI
00e04b65  e896376dff              CALL 0x004d8300
00e04b6a  488bbc24d0010000        MOV RDI,qword ptr [RSP + 0x1d0]
00e04b72  488bb424c8010000        MOV RSI,qword ptr [RSP + 0x1c8]
00e04b7a  4c8b842438020000        MOV R8,qword ptr [RSP + 0x238]
00e04b82  e8b9306dff              CALL 0x004d7c40
00e04b87  4889c1                  MOV RCX,RAX
00e04b8a  48c1f83f                SAR RAX,0x3f
00e04b8e  4889c2                  MOV RDX,RAX
00e04b91  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e04b9b  4889d3                  MOV RBX,RDX
00e04b9e  48f7e9                  IMUL RCX
00e04ba1  48c1fa12                SAR RDX,0x12
00e04ba5  4829da                  SUB RDX,RBX
00e04ba8  4889d0                  MOV RAX,RDX
00e04bab  e8f0b060ff              CALL 0x0040fca0
00e04bb0  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e04bb8  488b11                  MOV RDX,qword ptr [RCX]
00e04bbb  488d1d3a872f00          LEA RBX,[0x10fd2fc]
00e04bc2  488d3d375b1300          LEA RDI,[0xf3a700]
00e04bc9  4889c6                  MOV RSI,RAX
00e04bcc  4889d0                  MOV RAX,RDX
00e04bcf  b90f000000              MOV ECX,0xf
00e04bd4  e8e7edd8ff              CALL 0x00b939c0
00e04bd9  488b8c24c0010000        MOV RCX,qword ptr [RSP + 0x1c0]
00e04be1  4885c9                  TEST RCX,RCX
00e04be4  0f849e000000            JZ 0x00e04c88
00e04bea  488b8424a0020000        MOV RAX,qword ptr [RSP + 0x2a0]
00e04bf2  488908                  MOV qword ptr [RAX],RCX
00e04bf5  e82636c5ff              CALL 0x00a58220
00e04bfa  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e04c02  488d05770f2000          LEA RAX,[0x1005b80]
00e04c09  e872d760ff              CALL 0x00412380
00e04c0e  488b8c24b8010000        MOV RCX,qword ptr [RSP + 0x1b8]
00e04c16  48894808                MOV qword ptr [RAX + 0x8],RCX
00e04c1a  833dbf49490100          CMP dword ptr [0x022995e0],0x0
00e04c21  7512                    JNZ 0x00e04c35
00e04c23  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e04c2b  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e04c33  eb1c                    JMP 0x00e04c51
00e04c35  e886f066ff              CALL 0x00473cc0
00e04c3a  488b942418020000        MOV RDX,qword ptr [RSP + 0x218]
00e04c42  498913                  MOV qword ptr [R11],RDX
00e04c45  488bb42430020000        MOV RSI,qword ptr [RSP + 0x230]
00e04c4d  49897308                MOV qword ptr [R11 + 0x8],RSI
00e04c51  488910                  MOV qword ptr [RAX],RDX
00e04c54  48897010                MOV qword ptr [RAX + 0x10],RSI
00e04c58  488d15c118cf00          LEA RDX,[0x1af6520]
00e04c5f  488bb424a0020000        MOV RSI,qword ptr [RSP + 0x2a0]
00e04c67  48895608                MOV qword ptr [RSI + 0x8],RDX
00e04c6b  833d6e49490100          CMP dword ptr [0x022995e0],0x0
00e04c72  7410                    JZ 0x00e04c84
00e04c74  e847f066ff              CALL 0x00473cc0
00e04c79  498903                  MOV qword ptr [R11],RAX
00e04c7c  488b5610                MOV RDX,qword ptr [RSI + 0x10]
00e04c80  49895308                MOV qword ptr [R11 + 0x8],RDX
00e04c84  48894610                MOV qword ptr [RSI + 0x10],RAX
00e04c88  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e04c90  488d1d29581300          LEA RBX,[0xf3a4c0]
00e04c97  488d0df2f1ce00          LEA RCX,[0x1af3e90]
00e04c9e  6690                    NOP
00e04ca0  e87b8567ff              CALL 0x0047d220
00e04ca5  888c249f010000          MOV byte ptr [RSP + 0x19f],CL
00e04cac  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e04cb4  488d1d05581300          LEA RBX,[0xf3a4c0]
00e04cbb  488d0dbef1ce00          LEA RCX,[0x1af3e80]
00e04cc2  e8598567ff              CALL 0x0047d220
00e04cc7  0fb694249f010000        MOVZX EDX,byte ptr [RSP + 0x19f]
00e04ccf  84d2                    TEST DL,DL
00e04cd1  0f8437010000            JZ 0x00e04e0e
00e04cd7  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00e04cdf  488b9c2458040000        MOV RBX,qword ptr [RSP + 0x458]
00e04ce7  e8d427f1ff              CALL 0x00d174c0
00e04cec  84c0                    TEST AL,AL
00e04cee  0f85f7000000            JNZ 0x00e04deb
00e04cf4  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e04cfc  bb0a000000              MOV EBX,0xa
00e04d01  e85a8468ff              CALL 0x0048d160
00e04d06  e815b060ff              CALL 0x0040fd20
00e04d0b  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e04d13  488b11                  MOV RDX,qword ptr [RCX]
00e04d16  488d1ddbb22e00          LEA RBX,[0x10efff8]
00e04d1d  488d3d9c571300          LEA RDI,[0xf3a4c0]
00e04d24  4889c6                  MOV RSI,RAX
00e04d27  4889d0                  MOV RAX,RDX
00e04d2a  b906000000              MOV ECX,0x6
00e04d2f  e88cecd8ff              CALL 0x00b939c0
00e04d34  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e04d3c  0f1f4000                NOP dword ptr [RAX]
00e04d40  e85baf60ff              CALL 0x0040fca0
00e04d45  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e04d4d  488b11                  MOV RDX,qword ptr [RCX]
00e04d50  488d1d921c2f00          LEA RBX,[0x10f69e9]
00e04d57  488d3de2581300          LEA RDI,[0xf3a640]
00e04d5e  4889c6                  MOV RSI,RAX
00e04d61  4889d0                  MOV RAX,RDX
00e04d64  b909000000              MOV ECX,0x9
00e04d69  e852ecd8ff              CALL 0x00b939c0
00e04d6e  488d05a3ebd000          LEA RAX,[0x1b13918]
00e04d75  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e04d7d  0f1f00                  NOP dword ptr [RAX]
00e04d80  e8db6bf1ff              CALL 0x00d1b960
00e04d85  4889842428020000        MOV qword ptr [RSP + 0x228],RAX
00e04d8d  488d1d84ebd000          LEA RBX,[0x1b13918]
00e04d94  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e04d9c  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e04da4  e8d7450100              CALL 0x00e19380
00e04da9  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00e04db2  e869af60ff              CALL 0x0040fd20
00e04db7  488d0d02571300          LEA RCX,[0xf3a4c0]
00e04dbe  48898c24b0020000        MOV qword ptr [RSP + 0x2b0],RCX
00e04dc6  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e04dce  488b842428020000        MOV RAX,qword ptr [RSP + 0x228]
00e04dd6  488d9c24b0020000        LEA RBX,[RSP + 0x2b0]
00e04dde  b901000000              MOV ECX,0x1
00e04de3  4889cf                  MOV RDI,RCX
00e04de6  e855fbccff              CALL 0x00ad4940
00e04deb  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e04df3  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e04df7  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e04dfb  4c8b02                  MOV R8,qword ptr [RDX]
00e04dfe  31c0                    XOR EAX,EAX
00e04e00  31db                    XOR EBX,EBX
00e04e02  4889d9                  MOV RCX,RBX
00e04e05  4881c4e0020000          ADD RSP,0x2e0
00e04e0c  5d                      POP RBP
00e04e0d  c3                      RET
00e04e0e  888c249e010000          MOV byte ptr [RSP + 0x19e],CL
00e04e15  488d05a4f72700          LEA RAX,[0x10845c0]
00e04e1c  0f1f4000                NOP dword ptr [RAX]
00e04e20  e85bd560ff              CALL 0x00412380
00e04e25  488d0d54190000          LEA RCX,[0xe06780]
00e04e2c  488908                  MOV qword ptr [RAX],RCX
00e04e2f  833daa47490100          CMP dword ptr [0x022995e0],0x0
00e04e36  7542                    JNZ 0x00e04e7a
00e04e38  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e04e40  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e04e48  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e04e50  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00e04e58  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e04e60  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e04e68  4c8b8c24a8020000        MOV R9,qword ptr [RSP + 0x2a8]
00e04e70  4c8b9424a0020000        MOV R10,qword ptr [RSP + 0x2a0]
00e04e78  eb64                    JMP 0x00e04ede
00e04e7a  e801ef66ff              CALL 0x00473d80
00e04e7f  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e04e87  49890b                  MOV qword ptr [R11],RCX
00e04e8a  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e04e92  49895308                MOV qword ptr [R11 + 0x8],RDX
00e04e96  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e04e9e  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e04ea2  488bb42478020000        MOV RSI,qword ptr [RSP + 0x278]
00e04eaa  49897318                MOV qword ptr [R11 + 0x18],RSI
00e04eae  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e04eb6  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e04eba  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e04ec2  4d894328                MOV qword ptr [R11 + 0x28],R8
00e04ec6  4c8b8c24a8020000        MOV R9,qword ptr [RSP + 0x2a8]
00e04ece  4d894b30                MOV qword ptr [R11 + 0x30],R9
00e04ed2  4c8b9424a0020000        MOV R10,qword ptr [RSP + 0x2a0]
00e04eda  4d895338                MOV qword ptr [R11 + 0x38],R10
00e04ede  48894808                MOV qword ptr [RAX + 0x8],RCX
00e04ee2  48895010                MOV qword ptr [RAX + 0x10],RDX
00e04ee6  48895818                MOV qword ptr [RAX + 0x18],RBX
00e04eea  48897020                MOV qword ptr [RAX + 0x20],RSI
00e04eee  48897828                MOV qword ptr [RAX + 0x28],RDI
00e04ef2  4c894030                MOV qword ptr [RAX + 0x30],R8
00e04ef6  4c894838                MOV qword ptr [RAX + 0x38],R9
00e04efa  4c895040                MOV qword ptr [RAX + 0x40],R10
00e04efe  6690                    NOP
00e04f00  e83b3664ff              CALL 0x00448540
00e04f05  488d05b4f62700          LEA RAX,[0x10845c0]
00e04f0c  e86fd460ff              CALL 0x00412380
00e04f11  488d0d88140000          LEA RCX,[0xe063a0]
00e04f18  488908                  MOV qword ptr [RAX],RCX
00e04f1b  833dbe46490100          CMP dword ptr [0x022995e0],0x0
00e04f22  7542                    JNZ 0x00e04f66
00e04f24  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e04f2c  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e04f34  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00e04f3c  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00e04f44  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e04f4c  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e04f54  4c8b8c24a8020000        MOV R9,qword ptr [RSP + 0x2a8]
00e04f5c  4c8b9424a0020000        MOV R10,qword ptr [RSP + 0x2a0]
00e04f64  eb64                    JMP 0x00e04fca
00e04f66  e815ee66ff              CALL 0x00473d80
00e04f6b  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e04f73  49890b                  MOV qword ptr [R11],RCX
00e04f76  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e04f7e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e04f82  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00e04f8a  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e04f8e  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00e04f96  49897318                MOV qword ptr [R11 + 0x18],RSI
00e04f9a  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e04fa2  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e04fa6  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e04fae  4d894328                MOV qword ptr [R11 + 0x28],R8
00e04fb2  4c8b8c24a8020000        MOV R9,qword ptr [RSP + 0x2a8]
00e04fba  4d894b30                MOV qword ptr [R11 + 0x30],R9
00e04fbe  4c8b9424a0020000        MOV R10,qword ptr [RSP + 0x2a0]
00e04fc6  4d895338                MOV qword ptr [R11 + 0x38],R10
00e04fca  48894808                MOV qword ptr [RAX + 0x8],RCX
00e04fce  48895010                MOV qword ptr [RAX + 0x10],RDX
00e04fd2  48895818                MOV qword ptr [RAX + 0x18],RBX
00e04fd6  48897020                MOV qword ptr [RAX + 0x20],RSI
00e04fda  48897828                MOV qword ptr [RAX + 0x28],RDI
00e04fde  4c894030                MOV qword ptr [RAX + 0x30],R8
00e04fe2  4c894838                MOV qword ptr [RAX + 0x38],R9
00e04fe6  4c895040                MOV qword ptr [RAX + 0x40],R10
00e04fea  e8513564ff              CALL 0x00448540
00e04fef  488d05eafa2800          LEA RAX,[0x1094ae0]
00e04ff6  e885d360ff              CALL 0x00412380
00e04ffb  488d0d5e110000          LEA RCX,[0xe06160]
00e05002  488908                  MOV qword ptr [RAX],RCX
00e05005  833dd445490100          CMP dword ptr [0x022995e0],0x0
00e0500c  750a                    JNZ 0x00e05018
00e0500e  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e05016  eb10                    JMP 0x00e05028
00e05018  e883ec66ff              CALL 0x00473ca0
00e0501d  488b8c24a8020000        MOV RCX,qword ptr [RSP + 0x2a8]
00e05025  49890b                  MOV qword ptr [R11],RCX
00e05028  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0502c  0fb694249e010000        MOVZX EDX,byte ptr [RSP + 0x19e]
00e05034  885010                  MOV byte ptr [RAX + 0x10],DL
00e05037  833da245490100          CMP dword ptr [0x022995e0],0x0
00e0503e  6690                    NOP
00e05040  7542                    JNZ 0x00e05084
00e05042  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e0504a  488bb42490020000        MOV RSI,qword ptr [RSP + 0x290]
00e05052  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e0505a  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e05062  4c8b8c2498020000        MOV R9,qword ptr [RSP + 0x298]
00e0506a  4c8b942400020000        MOV R10,qword ptr [RSP + 0x200]
00e05072  4c8ba42410020000        MOV R12,qword ptr [RSP + 0x210]
00e0507a  4c8bac24a0020000        MOV R13,qword ptr [RSP + 0x2a0]
00e05082  eb64                    JMP 0x00e050e8
00e05084  e8f7ec66ff              CALL 0x00473d80
00e05089  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e05091  49891b                  MOV qword ptr [R11],RBX
00e05094  488bb42490020000        MOV RSI,qword ptr [RSP + 0x290]
00e0509c  49897308                MOV qword ptr [R11 + 0x8],RSI
00e050a0  488bbc2448040000        MOV RDI,qword ptr [RSP + 0x448]
00e050a8  49897b10                MOV qword ptr [R11 + 0x10],RDI
00e050ac  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e050b4  4d894318                MOV qword ptr [R11 + 0x18],R8
00e050b8  4c8b8c2498020000        MOV R9,qword ptr [RSP + 0x298]
00e050c0  4d894b20                MOV qword ptr [R11 + 0x20],R9
00e050c4  4c8b942400020000        MOV R10,qword ptr [RSP + 0x200]
00e050cc  4d895328                MOV qword ptr [R11 + 0x28],R10
00e050d0  4c8ba42410020000        MOV R12,qword ptr [RSP + 0x210]
00e050d8  4d896330                MOV qword ptr [R11 + 0x30],R12
00e050dc  4c8bac24a0020000        MOV R13,qword ptr [RSP + 0x2a0]
00e050e4  4d896b38                MOV qword ptr [R11 + 0x38],R13
00e050e8  48895818                MOV qword ptr [RAX + 0x18],RBX
00e050ec  48897020                MOV qword ptr [RAX + 0x20],RSI
00e050f0  48897828                MOV qword ptr [RAX + 0x28],RDI
00e050f4  4c894030                MOV qword ptr [RAX + 0x30],R8
00e050f8  4c894838                MOV qword ptr [RAX + 0x38],R9
00e050fc  4c895040                MOV qword ptr [RAX + 0x40],R10
00e05100  4c896048                MOV qword ptr [RAX + 0x48],R12
00e05104  4c896850                MOV qword ptr [RAX + 0x50],R13
00e05108  e8333464ff              CALL 0x00448540
00e0510d  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e05115  488d1dfce7d000          LEA RBX,[0x1b13918]
00e0511c  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e05124  e8371a0000              CALL 0x00e06b60
00e05129  4885c9                  TEST RCX,RCX
00e0512c  757d                    JNZ 0x00e051ab
00e0512e  48899c24a8010000        MOV qword ptr [RSP + 0x1a8],RBX
00e05136  48898424e8010000        MOV qword ptr [RSP + 0x1e8],RAX
00e0513e  488d05dbe21f00          LEA RAX,[0x1003420]
00e05145  e836d260ff              CALL 0x00412380
00e0514a  488d0d4f0d0000          LEA RCX,[0xe05ea0]
00e05151  488908                  MOV qword ptr [RAX],RCX
00e05154  488b8c2450040000        MOV RCX,qword ptr [RSP + 0x450]
00e0515c  48894808                MOV qword ptr [RAX + 0x8],RCX
00e05160  833d7944490100          CMP dword ptr [0x022995e0],0x0
00e05167  7517                    JNZ 0x00e05180
00e05169  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e05171  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e05179  eb21                    JMP 0x00e0519c
00e05180  e83beb66ff              CALL 0x00473cc0
00e05185  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e0518d  498913                  MOV qword ptr [R11],RDX
00e05190  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00e05198  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e0519c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e051a0  48895818                MOV qword ptr [RAX + 0x18],RBX
00e051a4  e8973364ff              CALL 0x00448540
00e051a9  eb19                    JMP 0x00e051c4
00e051ab  31c0                    XOR EAX,EAX
00e051ad  31db                    XOR EBX,EBX
00e051af  4989f0                  MOV R8,RSI
00e051b2  4889fe                  MOV RSI,RDI
00e051b5  4889cf                  MOV RDI,RCX
00e051b8  4889d9                  MOV RCX,RBX
00e051bb  4881c4e0020000          ADD RSP,0x2e0
00e051c2  5d                      POP RBP
00e051c3  c3                      RET
00e051c4  b880969800              MOV EAX,0x989680
00e051c9  e872b766ff              CALL 0x00470940
00e051ce  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e051d6  488d1de3521300          LEA RBX,[0xf3a4c0]
00e051dd  488d0d4cedce00          LEA RCX,[0x1af3f30]
00e051e4  e8378067ff              CALL 0x0047d220
00e051e9  888c2498010000          MOV byte ptr [RSP + 0x198],CL
00e051f0  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e051f8  488d1dc1521300          LEA RBX,[0xf3a4c0]
00e051ff  488d0d9aecce00          LEA RCX,[0x1af3ea0]
00e05206  e8158067ff              CALL 0x0047d220
00e0520b  888c2496010000          MOV byte ptr [RSP + 0x196],CL
00e05212  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e0521a  488d1d9f521300          LEA RBX,[0xf3a4c0]
00e05221  488d0d88ecce00          LEA RCX,[0x1af3eb0]
00e05228  e8f37f67ff              CALL 0x0047d220
00e0522d  888c2497010000          MOV byte ptr [RSP + 0x197],CL
00e05234  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e0523c  488d1d7d521300          LEA RBX,[0xf3a4c0]
00e05243  488d0d86ecce00          LEA RCX,[0x1af3ed0]
00e0524a  e8d17f67ff              CALL 0x0047d220
00e0524f  888c249d010000          MOV byte ptr [RSP + 0x19d],CL
00e05256  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e0525e  488d1d5b521300          LEA RBX,[0xf3a4c0]
00e05265  488d0d84ecce00          LEA RCX,[0x1af3ef0]
00e0526c  e8af7f67ff              CALL 0x0047d220
00e05271  888c2499010000          MOV byte ptr [RSP + 0x199],CL
00e05278  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e05280  488d1d39521300          LEA RBX,[0xf3a4c0]
00e05287  488d0d52ecce00          LEA RCX,[0x1af3ee0]
00e0528e  e88d7f67ff              CALL 0x0047d220
00e05293  888c249b010000          MOV byte ptr [RSP + 0x19b],CL
00e0529a  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e052a2  488d1d17521300          LEA RBX,[0xf3a4c0]
00e052a9  488d0d10ecce00          LEA RCX,[0x1af3ec0]
00e052b0  e86b7f67ff              CALL 0x0047d220
00e052b5  888c249c010000          MOV byte ptr [RSP + 0x19c],CL
00e052bc  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e052c4  488d1df5511300          LEA RBX,[0xf3a4c0]
00e052cb  488d0d2eecce00          LEA RCX,[0x1af3f00]
00e052d2  e8497f67ff              CALL 0x0047d220
00e052d7  888c249a010000          MOV byte ptr [RSP + 0x19a],CL
00e052de  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00e052e6  488d1dd3511300          LEA RBX,[0xf3a4c0]
00e052ed  488d0d1cecce00          LEA RCX,[0x1af3f10]
00e052f4  e8277f67ff              CALL 0x0047d220
00e052f9  0fb6942498010000        MOVZX EDX,byte ptr [RSP + 0x198]
00e05301  84d2                    TEST DL,DL
00e05303  0f8548080000            JNZ 0x00e05b51
00e05309  0fb694249d010000        MOVZX EDX,byte ptr [RSP + 0x19d]
00e05311  84d2                    TEST DL,DL
00e05313  0f8538080000            JNZ 0x00e05b51
00e05319  0f1f8000000000          NOP dword ptr [RAX]
00e05320  84c9                    TEST CL,CL
00e05322  0f8529080000            JNZ 0x00e05b51
00e05328  0fb694249e010000        MOVZX EDX,byte ptr [RSP + 0x19e]
00e05330  84d2                    TEST DL,DL
00e05332  0f848cfeffff            JZ 0x00e051c4
00e05338  440fb6842496010000      MOVZX R8D,byte ptr [RSP + 0x196]
00e05341  4584c0                  TEST R8B,R8B
00e05344  0f8527060000            JNZ 0x00e05971
00e0534a  84d2                    TEST DL,DL
00e0534c  0f8472feffff            JZ 0x00e051c4
00e05352  440fb68c2497010000      MOVZX R9D,byte ptr [RSP + 0x197]
00e0535b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e05360  4584c9                  TEST R9B,R9B
00e05363  741b                    JZ 0x00e05380
00e05365  440fb6942499010000      MOVZX R10D,byte ptr [RSP + 0x199]
00e0536e  4584d2                  TEST R10B,R10B
00e05371  0f8596000000            JNZ 0x00e0540d
00e05377  84d2                    TEST DL,DL
00e05379  eb07                    JMP 0x00e05382
00e05380  84d2                    TEST DL,DL
00e05382  0f843cfeffff            JZ 0x00e051c4
00e05388  4584c9                  TEST R9B,R9B
00e0538b  7413                    JZ 0x00e053a0
00e0538d  440fb684249b010000      MOVZX R8D,byte ptr [RSP + 0x19b]
00e05396  4584c0                  TEST R8B,R8B
00e05399  7579                    JNZ 0x00e05414
00e0539b  84d2                    TEST DL,DL
00e0539d  eb03                    JMP 0x00e053a2
00e053a0  84d2                    TEST DL,DL
00e053a2  0f841cfeffff            JZ 0x00e051c4
00e053a8  4584c9                  TEST R9B,R9B
00e053ab  7438                    JZ 0x00e053e5
00e053ad  0fb68c249c010000        MOVZX ECX,byte ptr [RSP + 0x19c]
00e053b5  84c9                    TEST CL,CL
00e053b7  7504                    JNZ 0x00e053bd
00e053b9  84d2                    TEST DL,DL
00e053bb  eb2a                    JMP 0x00e053e7
00e053bd  31c0                    XOR EAX,EAX
00e053bf  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e053c7  e8946760ff              CALL 0x0040bb60
00e053cc  84c0                    TEST AL,AL
00e053ce  0f8569010000            JNZ 0x00e0553d
00e053d4  0fb694249e010000        MOVZX EDX,byte ptr [RSP + 0x19e]
00e053dc  0f1f4000                NOP dword ptr [RAX]
00e053e0  e9dffdffff              JMP 0x00e051c4
00e053e5  84d2                    TEST DL,DL
00e053e7  0f84d7fdffff            JZ 0x00e051c4
00e053ed  4584c9                  TEST R9B,R9B
00e053f0  0f84cefdffff            JZ 0x00e051c4
00e053f6  0fb68c249a010000        MOVZX ECX,byte ptr [RSP + 0x19a]
00e053fe  6690                    NOP
00e05400  84c9                    TEST CL,CL
00e05402  0f84bcfdffff            JZ 0x00e051c4
00e05408  e95a020000              JMP 0x00e05667
00e0540d  84d2                    TEST DL,DL
00e0540f  e971050000              JMP 0x00e05985
00e05414  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e0541c  488b02                  MOV RAX,qword ptr [RDX]
00e0541f  90                      NOP
00e05420  488d1d31932f00          LEA RBX,[0x10fe758]
00e05427  b910000000              MOV ECX,0x10
00e0542c  488d3d8d501300          LEA RDI,[0xf3a4c0]
00e05433  488d3526ebce00          LEA RSI,[0x1af3f60]
00e0543a  e881e5d8ff              CALL 0x00b939c0
00e0543f  488d05fadd1f00          LEA RAX,[0x1003240]
00e05446  e835cf60ff              CALL 0x00412380
00e0544b  488d158e090000          LEA RDX,[0xe05de0]
00e05452  488910                  MOV qword ptr [RAX],RDX
00e05455  833d8441490100          CMP dword ptr [0x022995e0],0x0
00e0545c  750a                    JNZ 0x00e05468
00e0545e  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05466  eb10                    JMP 0x00e05478
00e05468  e833e866ff              CALL 0x00473ca0
00e0546d  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05475  49890b                  MOV qword ptr [R11],RCX
00e05478  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0547c  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e05484  48895010                MOV qword ptr [RAX + 0x10],RDX
00e05488  833d5141490100          CMP dword ptr [0x022995e0],0x0
00e0548f  750f                    JNZ 0x00e054a0
00e05491  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e05499  eb15                    JMP 0x00e054b0
00e054a0  e8fbe766ff              CALL 0x00473ca0
00e054a5  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e054ad  498913                  MOV qword ptr [R11],RDX
00e054b0  48895018                MOV qword ptr [RAX + 0x18],RDX
00e054b4  e8873064ff              CALL 0x00448540
00e054b9  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e054c1  488b09                  MOV RCX,qword ptr [RCX]
00e054c4  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e054cc  4c8b02                  MOV R8,qword ptr [RDX]
00e054cf  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e054d3  48890c24                MOV qword ptr [RSP],RCX
00e054d7  488d7c2408              LEA RDI,[RSP + 0x8]
00e054dc  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e054e4  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e054e9  488d6c24f0              LEA RBP,[RSP + -0x10]
00e054ee  e827f166ff              CALL 0x0047461a
00e054f3  488b6d00                MOV RBP,qword ptr [RBP]
00e054f7  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e054ff  488d1d12e4d000          LEA RBX,[0x1b13918]
00e05506  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e0550e  488bbc24e8010000        MOV RDI,qword ptr [RSP + 0x1e8]
00e05516  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e0551e  6690                    NOP
00e05520  e8dbb8ffff              CALL 0x00e00e00
00e05525  31c0                    XOR EAX,EAX
00e05527  31db                    XOR EBX,EBX
00e05529  4889d9                  MOV RCX,RBX
00e0552c  31ff                    XOR EDI,EDI
00e0552e  4889c6                  MOV RSI,RAX
00e05531  4989c8                  MOV R8,RCX
00e05534  4881c4e0020000          ADD RSP,0x2e0
00e0553b  5d                      POP RBP
00e0553c  c3                      RET
00e0553d  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e05545  488b02                  MOV RAX,qword ptr [RDX]
00e05548  90                      NOP
00e05549  488d1d08922f00          LEA RBX,[0x10fe758]
00e05550  b910000000              MOV ECX,0x10
00e05555  488d3d644f1300          LEA RDI,[0xf3a4c0]
00e0555c  488d350deace00          LEA RSI,[0x1af3f70]
00e05563  e858e4d8ff              CALL 0x00b939c0
00e05568  488d05d1dc1f00          LEA RAX,[0x1003240]
00e0556f  e80cce60ff              CALL 0x00412380
00e05574  488d1505080000          LEA RDX,[0xe05d80]
00e0557b  488910                  MOV qword ptr [RAX],RDX
00e0557e  833d5b40490100          CMP dword ptr [0x022995e0],0x0
00e05585  750a                    JNZ 0x00e05591
00e05587  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e0558f  eb10                    JMP 0x00e055a1
00e05591  e80ae766ff              CALL 0x00473ca0
00e05596  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e0559e  49890b                  MOV qword ptr [R11],RCX
00e055a1  48894808                MOV qword ptr [RAX + 0x8],RCX
00e055a5  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e055ad  48895010                MOV qword ptr [RAX + 0x10],RDX
00e055b1  833d2840490100          CMP dword ptr [0x022995e0],0x0
00e055b8  750a                    JNZ 0x00e055c4
00e055ba  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e055c2  eb10                    JMP 0x00e055d4
00e055c4  e8d7e666ff              CALL 0x00473ca0
00e055c9  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e055d1  498913                  MOV qword ptr [R11],RDX
00e055d4  48895018                MOV qword ptr [RAX + 0x18],RDX
00e055d8  e8632f64ff              CALL 0x00448540
00e055dd  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e055e5  488b09                  MOV RCX,qword ptr [RCX]
00e055e8  48890c24                MOV qword ptr [RSP],RCX
00e055ec  488d7c2408              LEA RDI,[RSP + 0x8]
00e055f1  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e055f9  0f1f8000000000          NOP dword ptr [RAX]
00e05600  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e05605  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0560a  e80bf066ff              CALL 0x0047461a
00e0560f  488b6d00                MOV RBP,qword ptr [RBP]
00e05613  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e0561b  488d1df6e2d000          LEA RBX,[0x1b13918]
00e05622  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e0562a  488bbc2400020000        MOV RDI,qword ptr [RSP + 0x200]
00e05632  488bb42410020000        MOV RSI,qword ptr [RSP + 0x210]
00e0563a  4c8b8424e8010000        MOV R8,qword ptr [RSP + 0x1e8]
00e05642  4c8b8c24a8010000        MOV R9,qword ptr [RSP + 0x1a8]
00e0564a  e8f1190000              CALL 0x00e07040
00e0564f  31c0                    XOR EAX,EAX
00e05651  31db                    XOR EBX,EBX
00e05653  4889d9                  MOV RCX,RBX
00e05656  31ff                    XOR EDI,EDI
00e05658  4889c6                  MOV RSI,RAX
00e0565b  4989c8                  MOV R8,RCX
00e0565e  4881c4e0020000          ADD RSP,0x2e0
00e05665  5d                      POP RBP
00e05666  c3                      RET
00e05667  488d05b2121a00          LEA RAX,[0xfa6920]
00e0566e  e80dcd60ff              CALL 0x00412380
00e05673  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e0567b  440f1138                MOVUPS xmmword ptr [RAX],XMM15
00e0567f  488d05ba4f1300          LEA RAX,[0xf3a640]
00e05686  e8f5cc60ff              CALL 0x00412380
00e0568b  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00e05693  bb01000000              MOV EBX,0x1
00e05698  488d05617d1300          LEA RAX,[0xf3d400]
00e0569f  90                      NOP
00e056a0  e85b4c60ff              CALL 0x0040a300
00e056a5  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e056ad  488d058c692800          LEA RAX,[0x108c040]
00e056b4  e8c7cc60ff              CALL 0x00412380
00e056b9  488d0d60050000          LEA RCX,[0xe05c20]
00e056c0  488908                  MOV qword ptr [RAX],RCX
00e056c3  833d163f490100          CMP dword ptr [0x022995e0],0x0
00e056ca  754a                    JNZ 0x00e05716
00e056cc  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e056d4  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e056dc  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e056e4  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e056ec  488bbc24a8020000        MOV RDI,qword ptr [RSP + 0x2a8]
00e056f4  4c8b842498020000        MOV R8,qword ptr [RSP + 0x298]
00e056fc  4c8b8c24f8010000        MOV R9,qword ptr [RSP + 0x1f8]
00e05704  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e0570c  4c8ba424f0010000        MOV R12,qword ptr [RSP + 0x1f0]
00e05714  eb74                    JMP 0x00e0578a
00e05716  e865e666ff              CALL 0x00473d80
00e0571b  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e05723  49890b                  MOV qword ptr [R11],RCX
00e05726  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e0572e  49895308                MOV qword ptr [R11 + 0x8],RDX
00e05732  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00e0573a  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e0573e  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00e05746  49897318                MOV qword ptr [R11 + 0x18],RSI
00e0574a  488bbc24a8020000        MOV RDI,qword ptr [RSP + 0x2a8]
00e05752  49897b20                MOV qword ptr [R11 + 0x20],RDI
00e05756  4c8b842498020000        MOV R8,qword ptr [RSP + 0x298]
00e0575e  4d894328                MOV qword ptr [R11 + 0x28],R8
00e05762  4c8b8c24f8010000        MOV R9,qword ptr [RSP + 0x1f8]
00e0576a  4d894b30                MOV qword ptr [R11 + 0x30],R9
00e0576e  4c8b942408020000        MOV R10,qword ptr [RSP + 0x208]
00e05776  4d895338                MOV qword ptr [R11 + 0x38],R10
00e0577a  e821e566ff              CALL 0x00473ca0
00e0577f  4c8ba424f0010000        MOV R12,qword ptr [RSP + 0x1f0]
00e05787  4d8923                  MOV qword ptr [R11],R12
00e0578a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0578e  48895010                MOV qword ptr [RAX + 0x10],RDX
00e05792  48895818                MOV qword ptr [RAX + 0x18],RBX
00e05796  48897020                MOV qword ptr [RAX + 0x20],RSI
00e0579a  48897828                MOV qword ptr [RAX + 0x28],RDI
00e0579e  4c894030                MOV qword ptr [RAX + 0x30],R8
00e057a2  4c894838                MOV qword ptr [RAX + 0x38],R9
00e057a6  4c895040                MOV qword ptr [RAX + 0x40],R10
00e057aa  4c896048                MOV qword ptr [RAX + 0x48],R12
00e057ae  e88d2d64ff              CALL 0x00448540
00e057b3  440f11bc24c0020000      MOVUPS xmmword ptr [RSP + 0x2c0],XMM15
00e057bc  440f11bc24d0020000      MOVUPS xmmword ptr [RSP + 0x2d0],XMM15
00e057c5  488b8c24f8010000        MOV RCX,qword ptr [RSP + 0x1f8]
00e057cd  48898c24d0020000        MOV qword ptr [RSP + 0x2d0],RCX
00e057d5  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e057dd  48899424c0020000        MOV qword ptr [RSP + 0x2c0],RDX
00e057e5  488d8424c0020000        LEA RAX,[RSP + 0x2c0]
00e057ed  488d9c24d8010000        LEA RBX,[RSP + 0x1d8]
00e057f5  31ff                    XOR EDI,EDI
00e057f7  be02000000              MOV ESI,0x2
00e057fc  41b801000000            MOV R8D,0x1
00e05802  31c9                    XOR ECX,ECX
00e05804  e877a864ff              CALL 0x00450080
00e05809  4885c0                  TEST RAX,RAX
00e0580c  0f8435010000            JZ 0x00e05947
00e05812  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e0581a  488b02                  MOV RAX,qword ptr [RDX]
00e0581d  90                      NOP
00e0581e  488d1d338f2f00          LEA RBX,[0x10fe758]
00e05825  b910000000              MOV ECX,0x10
00e0582a  488d3d8f4c1300          LEA RDI,[0xf3a4c0]
00e05831  488d3548e7ce00          LEA RSI,[0x1af3f80]
00e05838  e883e1d8ff              CALL 0x00b939c0
00e0583d  488d05fcd91f00          LEA RAX,[0x1003240]
00e05844  e837cb60ff              CALL 0x00412380
00e05849  488d1570030000          LEA RDX,[0xe05bc0]
00e05850  488910                  MOV qword ptr [RAX],RDX
00e05853  833d863d490100          CMP dword ptr [0x022995e0],0x0
00e0585a  750a                    JNZ 0x00e05866
00e0585c  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05864  eb10                    JMP 0x00e05876
00e05866  e835e466ff              CALL 0x00473ca0
00e0586b  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05873  49890b                  MOV qword ptr [R11],RCX
00e05876  48894808                MOV qword ptr [RAX + 0x8],RCX
00e0587a  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e05882  48895010                MOV qword ptr [RAX + 0x10],RDX
00e05886  833d533d490100          CMP dword ptr [0x022995e0],0x0
00e0588d  750a                    JNZ 0x00e05899
00e0588f  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e05897  eb10                    JMP 0x00e058a9
00e05899  e802e466ff              CALL 0x00473ca0
00e0589e  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e058a6  498913                  MOV qword ptr [R11],RDX
00e058a9  48895018                MOV qword ptr [RAX + 0x18],RDX
00e058ad  e88e2c64ff              CALL 0x00448540
00e058b2  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e058ba  488b09                  MOV RCX,qword ptr [RCX]
00e058bd  48890c24                MOV qword ptr [RSP],RCX
00e058c1  488d7c2408              LEA RDI,[RSP + 0x8]
00e058c6  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e058ce  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e058d7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e058e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e058e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e058ea  e82bed66ff              CALL 0x0047461a
00e058ef  488b6d00                MOV RBP,qword ptr [RBP]
00e058f3  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e058fb  488d1d16e0d000          LEA RBX,[0x1b13918]
00e05902  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e0590a  488bbc24f8010000        MOV RDI,qword ptr [RSP + 0x1f8]
00e05912  488bb42408020000        MOV RSI,qword ptr [RSP + 0x208]
00e0591a  4c8b8424e8010000        MOV R8,qword ptr [RSP + 0x1e8]
00e05922  4c8b8c24a8010000        MOV R9,qword ptr [RSP + 0x1a8]
00e0592a  e811170000              CALL 0x00e07040
00e0592f  31c0                    XOR EAX,EAX
00e05931  31db                    XOR EBX,EBX
00e05933  4889d9                  MOV RCX,RBX
00e05936  31ff                    XOR EDI,EDI
00e05938  4889c6                  MOV RSI,RAX
00e0593b  4989c8                  MOV R8,RCX
00e0593e  4881c4e0020000          ADD RSP,0x2e0
00e05945  5d                      POP RBP
00e05946  c3                      RET
00e05947  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00e0594f  4c8b02                  MOV R8,qword ptr [RDX]
00e05952  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e0595a  488b3a                  MOV RDI,qword ptr [RDX]
00e0595d  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e05961  31c0                    XOR EAX,EAX
00e05963  31db                    XOR EBX,EBX
00e05965  4889d9                  MOV RCX,RBX
00e05968  4881c4e0020000          ADD RSP,0x2e0
00e0596f  5d                      POP RBP
00e05970  c3                      RET
00e05971  84d2                    TEST DL,DL
00e05973  440fb68c2497010000      MOVZX R9D,byte ptr [RSP + 0x197]
00e0597c  440fb6942499010000      MOVZX R10D,byte ptr [RSP + 0x199]
00e05985  746e                    JZ 0x00e059f5
00e05987  4584c0                  TEST R8B,R8B
00e0598a  750f                    JNZ 0x00e0599b
00e0598c  84d2                    TEST DL,DL
00e0598e  ba00000000              MOV EDX,0x0
00e05993  41b800000000            MOV R8D,0x0
00e05999  eb65                    JMP 0x00e05a00
00e0599b  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e059a3  488b02                  MOV RAX,qword ptr [RDX]
00e059a6  90                      NOP
00e059a7  488d1daa8d2f00          LEA RBX,[0x10fe758]
00e059ae  b910000000              MOV ECX,0x10
00e059b3  488d3d064b1300          LEA RDI,[0xf3a4c0]
00e059ba  488d357fe5ce00          LEA RSI,[0x1af3f40]
00e059c1  e8fadfd8ff              CALL 0x00b939c0
00e059c6  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00e059ce  4c8b02                  MOV R8,qword ptr [RDX]
00e059d1  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e059d5  440fb68c249e010000      MOVZX R9D,byte ptr [RSP + 0x19e]
00e059de  4584c9                  TEST R9B,R9B
00e059e1  440fb68c2497010000      MOVZX R9D,byte ptr [RSP + 0x197]
00e059ea  440fb6942499010000      MOVZX R10D,byte ptr [RSP + 0x199]
00e059f3  eb0b                    JMP 0x00e05a00
00e059f5  ba00000000              MOV EDX,0x0
00e059fa  41b800000000            MOV R8D,0x0
00e05a00  7444                    JZ 0x00e05a46
00e05a02  4584c9                  TEST R9B,R9B
00e05a05  743f                    JZ 0x00e05a46
00e05a07  4584d2                  TEST R10B,R10B
00e05a0a  743a                    JZ 0x00e05a46
00e05a0c  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e05a14  488b02                  MOV RAX,qword ptr [RDX]
00e05a17  90                      NOP
00e05a18  488d1d398d2f00          LEA RBX,[0x10fe758]
00e05a1f  b910000000              MOV ECX,0x10
00e05a24  488d3d954a1300          LEA RDI,[0xf3a4c0]
00e05a2b  488d351ee5ce00          LEA RSI,[0x1af3f50]
00e05a32  e889dfd8ff              CALL 0x00b939c0
00e05a37  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e05a3f  4c8b02                  MOV R8,qword ptr [RDX]
00e05a42  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e05a46  48899424a0010000        MOV qword ptr [RSP + 0x1a0],RDX
00e05a4e  4c898424e0010000        MOV qword ptr [RSP + 0x1e0],R8
00e05a56  488d05e3d71f00          LEA RAX,[0x1003240]
00e05a5d  0f1f00                  NOP dword ptr [RAX]
00e05a60  e81bc960ff              CALL 0x00412380
00e05a65  488d0dd4030000          LEA RCX,[0xe05e40]
00e05a6c  488908                  MOV qword ptr [RAX],RCX
00e05a6f  833d6a3b490100          CMP dword ptr [0x022995e0],0x0
00e05a76  750a                    JNZ 0x00e05a82
00e05a78  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05a80  eb10                    JMP 0x00e05a92
00e05a82  e819e266ff              CALL 0x00473ca0
00e05a87  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00e05a8f  49890b                  MOV qword ptr [R11],RCX
00e05a92  48894808                MOV qword ptr [RAX + 0x8],RCX
00e05a96  488b942450040000        MOV RDX,qword ptr [RSP + 0x450]
00e05a9e  48895010                MOV qword ptr [RAX + 0x10],RDX
00e05aa2  833d373b490100          CMP dword ptr [0x022995e0],0x0
00e05aa9  750a                    JNZ 0x00e05ab5
00e05aab  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e05ab3  eb10                    JMP 0x00e05ac5
00e05ab5  e8e6e166ff              CALL 0x00473ca0
00e05aba  488b942458040000        MOV RDX,qword ptr [RSP + 0x458]
00e05ac2  498913                  MOV qword ptr [R11],RDX
00e05ac5  48895018                MOV qword ptr [RAX + 0x18],RDX
00e05ac9  e8722a64ff              CALL 0x00448540
00e05ace  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00e05ad6  488b09                  MOV RCX,qword ptr [RCX]
00e05ad9  48890c24                MOV qword ptr [RSP],RCX
00e05add  488d7c2408              LEA RDI,[RSP + 0x8]
00e05ae2  488bb42440020000        MOV RSI,qword ptr [RSP + 0x240]
00e05aea  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e05aef  488d6c24f0              LEA RBP,[RSP + -0x10]
00e05af4  e821eb66ff              CALL 0x0047461a
00e05af9  488b6d00                MOV RBP,qword ptr [RBP]
00e05afd  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00e05b05  488d1d0cded000          LEA RBX,[0x1b13918]
00e05b0c  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00e05b14  488bbc24e8010000        MOV RDI,qword ptr [RSP + 0x1e8]
00e05b1c  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e05b24  4c8b8424e0010000        MOV R8,qword ptr [RSP + 0x1e0]
00e05b2c  4c8b8c24a0010000        MOV R9,qword ptr [RSP + 0x1a0]
00e05b34  e827a3ffff              CALL 0x00dffe60
00e05b39  31c0                    XOR EAX,EAX
00e05b3b  31db                    XOR EBX,EBX
00e05b3d  4889d9                  MOV RCX,RBX
00e05b40  31ff                    XOR EDI,EDI
00e05b42  4889c6                  MOV RSI,RAX
00e05b45  4989c8                  MOV R8,RCX
00e05b48  4881c4e0020000          ADD RSP,0x2e0
00e05b4f  5d                      POP RBP
00e05b50  c3                      RET
00e05b51  488b9424a0020000        MOV RDX,qword ptr [RSP + 0x2a0]
00e05b59  488b7a08                MOV RDI,qword ptr [RDX + 0x8]
00e05b5d  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00e05b61  4c8b02                  MOV R8,qword ptr [RDX]
00e05b64  31c0                    XOR EAX,EAX
00e05b66  31db                    XOR EBX,EBX
00e05b68  4889d9                  MOV RCX,RBX
00e05b6b  4881c4e0020000          ADD RSP,0x2e0
00e05b72  5d                      POP RBP
00e05b73  c3                      RET
00e05b74  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e05b7c  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e05b84  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e05b8c  e84fc266ff              CALL 0x00471de0
00e05b91  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e05b99  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e05ba1  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e05ba9  e932edffff              JMP 0x00e048e0
