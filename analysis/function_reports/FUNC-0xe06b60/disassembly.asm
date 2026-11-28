// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).streamInit
// function_id: FUNC-0xe06b60
// entry: 0xe06b60  body_end(excl): 0xe06ead
// instructions: 169

00e06b60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e06b64  0f861c030000            JBE 0x00e06e86
00e06b6a  55                      PUSH RBP
00e06b6b  4889e5                  MOV RBP,RSP
00e06b6e  4883ec70                SUB RSP,0x70
00e06b72  48899c2488000000        MOV qword ptr [RSP + 0x88],RBX
00e06b7a  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e06b82  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e06b87  e8d41fffff              CALL 0x00df8b60
00e06b8c  4885c9                  TEST RCX,RCX
00e06b8f  0f859f010000            JNZ 0x00e06d34
00e06b95  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e06b9a  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e06b9f  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e06ba7  4889c7                  MOV RDI,RAX
00e06baa  4889de                  MOV RSI,RBX
00e06bad  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e06bb2  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e06bba  e88121ffff              CALL 0x00df8d40
00e06bbf  90                      NOP
00e06bc0  4885c9                  TEST RCX,RCX
00e06bc3  0f8455010000            JZ 0x00e06d1e
00e06bc9  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e06bce  4889742430              MOV qword ptr [RSP + 0x30],RSI
00e06bd3  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e06bd8  4889f0                  MOV RAX,RSI
00e06bdb  bb0a000000              MOV EBX,0xa
00e06be0  e87b6568ff              CALL 0x0048d160
00e06be5  e8369160ff              CALL 0x0040fd20
00e06bea  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06bf2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06bf9  488d1df8932e00          LEA RBX,[0x10efff8]
00e06c00  488d3db9381300          LEA RDI,[0xf3a4c0]
00e06c07  4889c6                  MOV RSI,RAX
00e06c0a  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06c12  b906000000              MOV ECX,0x6
00e06c17  ffd2                    CALL RDX
00e06c19  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06c21  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06c28  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06c30  488d1db2fd2e00          LEA RBX,[0x10f69e9]
00e06c37  488d3d023a1300          LEA RDI,[0xf3a640]
00e06c3e  488d3503a5ce00          LEA RSI,[0x1af1148]
00e06c45  b909000000              MOV ECX,0x9
00e06c4a  ffd2                    CALL RDX
00e06c4c  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00e06c51  e88a230100              CALL 0x00e18fe0
00e06c56  4889d9                  MOV RCX,RBX
00e06c59  4889c3                  MOV RBX,RAX
00e06c5c  31c0                    XOR EAX,EAX
00e06c5e  6690                    NOP
00e06c60  e89b2b65ff              CALL 0x00459800
00e06c65  e8b69060ff              CALL 0x0040fd20
00e06c6a  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06c72  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06c79  488d1dc7fc2e00          LEA RBX,[0x10f6947]
00e06c80  488d3d39381300          LEA RDI,[0xf3a4c0]
00e06c87  4889c6                  MOV RSI,RAX
00e06c8a  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06c92  b909000000              MOV ECX,0x9
00e06c97  ffd2                    CALL RDX
00e06c99  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e06ca1  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e06ca9  e8b24cf1ff              CALL 0x00d1b960
00e06cae  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e06cb3  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e06cbb  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e06cc3  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e06cc8  e8b3260100              CALL 0x00e19380
00e06ccd  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e06cd3  e8489060ff              CALL 0x0040fd20
00e06cd8  488d0de1371300          LEA RCX,[0xf3a4c0]
00e06cdf  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e06ce4  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e06ce9  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e06cee  488d5c2460              LEA RBX,[RSP + 0x60]
00e06cf3  b901000000              MOV ECX,0x1
00e06cf8  4889cf                  MOV RDI,RCX
00e06cfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e06d00  e83bdcccff              CALL 0x00ad4940
00e06d05  31c0                    XOR EAX,EAX
00e06d07  31db                    XOR EBX,EBX
00e06d09  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e06d0e  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e06d13  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00e06d18  4883c470                ADD RSP,0x70
00e06d1c  5d                      POP RBP
00e06d1d  c3                      RET
00e06d1e  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e06d23  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e06d28  31c9                    XOR ECX,ECX
00e06d2a  31ff                    XOR EDI,EDI
00e06d2c  31f6                    XOR ESI,ESI
00e06d2e  4883c470                ADD RSP,0x70
00e06d32  5d                      POP RBP
00e06d33  c3                      RET
00e06d34  4889742430              MOV qword ptr [RSP + 0x30],RSI
00e06d39  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e06d3e  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e06d43  4889f0                  MOV RAX,RSI
00e06d46  bb0a000000              MOV EBX,0xa
00e06d4b  e8106468ff              CALL 0x0048d160
00e06d50  e8cb8f60ff              CALL 0x0040fd20
00e06d55  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06d5d  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06d64  488d1d8d922e00          LEA RBX,[0x10efff8]
00e06d6b  488d3d4e371300          LEA RDI,[0xf3a4c0]
00e06d72  4889c6                  MOV RSI,RAX
00e06d75  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06d7d  b906000000              MOV ECX,0x6
00e06d82  ffd2                    CALL RDX
00e06d84  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06d8c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06d93  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06d9b  488d1d47fc2e00          LEA RBX,[0x10f69e9]
00e06da2  488d3d97381300          LEA RDI,[0xf3a640]
00e06da9  488d3598a3ce00          LEA RSI,[0x1af1148]
00e06db0  b909000000              MOV ECX,0x9
00e06db5  ffd2                    CALL RDX
00e06db7  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00e06dbc  0f1f4000                NOP dword ptr [RAX]
00e06dc0  e81b220100              CALL 0x00e18fe0
00e06dc5  4889d9                  MOV RCX,RBX
00e06dc8  4889c3                  MOV RBX,RAX
00e06dcb  31c0                    XOR EAX,EAX
00e06dcd  e82e2a65ff              CALL 0x00459800
00e06dd2  e8498f60ff              CALL 0x0040fd20
00e06dd7  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00e06ddf  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e06de6  488d1d5afb2e00          LEA RBX,[0x10f6947]
00e06ded  488d3dcc361300          LEA RDI,[0xf3a4c0]
00e06df4  4889c6                  MOV RSI,RAX
00e06df7  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e06dff  b909000000              MOV ECX,0x9
00e06e04  ffd2                    CALL RDX
00e06e06  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e06e0e  488b9c2490000000        MOV RBX,qword ptr [RSP + 0x90]
00e06e16  e8454bf1ff              CALL 0x00d1b960
00e06e1b  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e06e20  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00e06e28  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e06e30  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e06e35  e846250100              CALL 0x00e19380
00e06e3a  440f117c2460            MOVUPS xmmword ptr [RSP + 0x60],XMM15
00e06e40  e8db8e60ff              CALL 0x0040fd20
00e06e45  488d0d74361300          LEA RCX,[0xf3a4c0]
00e06e4c  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e06e51  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e06e56  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e06e5b  488d5c2460              LEA RBX,[RSP + 0x60]
00e06e60  b901000000              MOV ECX,0x1
00e06e65  4889cf                  MOV RDI,RCX
00e06e68  e8d3daccff              CALL 0x00ad4940
00e06e6d  31c0                    XOR EAX,EAX
00e06e6f  31db                    XOR EBX,EBX
00e06e71  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e06e76  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e06e7b  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00e06e80  4883c470                ADD RSP,0x70
00e06e84  5d                      POP RBP
00e06e85  c3                      RET
00e06e86  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e06e8b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e06e90  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e06e95  e846af66ff              CALL 0x00471de0
00e06e9a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e06e9f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e06ea4  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e06ea9  e9b2fcffff              JMP 0x00e06b60
