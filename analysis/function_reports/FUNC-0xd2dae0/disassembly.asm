// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).readLoop
// function_id: FUNC-0xd2dae0
// entry: 0xd2dae0  body_end(excl): 0xd2dda5
// instructions: 159

00d2dae0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2dae4  0f868a020000            JBE 0x00d2dd74
00d2daea  55                      PUSH RBP
00d2daeb  4889e5                  MOV RBP,RSP
00d2daee  4883ec78                SUB RSP,0x78
00d2daf2  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00d2dafa  48897c2450              MOV qword ptr [RSP + 0x50],RDI
00d2daff  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00d2db04  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d2db09  eb05                    JMP 0x00d2db10
00d2db0b  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d2db10  4889d8                  MOV RAX,RBX
00d2db13  e8881a0000              CALL 0x00d2f5a0
00d2db18  48897c2468              MOV qword ptr [RSP + 0x68],RDI
00d2db1d  4889742470              MOV qword ptr [RSP + 0x70],RSI
00d2db22  4885ff                  TEST RDI,RDI
00d2db25  0f85da010000            JNZ 0x00d2dd05
00d2db2b  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00d2db33  80be9100000000          CMP byte ptr [RSI + 0x91],0x0
00d2db3a  7540                    JNZ 0x00d2db7c
00d2db3c  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00d2db41  7439                    JZ 0x00d2db7c
00d2db43  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d2db48  48895c2420              MOV qword ptr [RSP + 0x20],RBX
00d2db4d  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00d2db52  c6869100000001          MOV byte ptr [RSI + 0x91],0x1
00d2db59  488b5630                MOV RDX,qword ptr [RSI + 0x30]
00d2db5d  488b0a                  MOV RCX,qword ptr [RDX]
00d2db60  4889f0                  MOV RAX,RSI
00d2db63  ffd1                    CALL RCX
00d2db65  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d2db6a  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d2db6f  488b5c2420              MOV RBX,qword ptr [RSP + 0x20]
00d2db74  488bb42488000000        MOV RSI,qword ptr [RSP + 0x88]
00d2db7c  48c744243000000000      MOV qword ptr [RSP + 0x30],0x0
00d2db85  4889cf                  MOV RDI,RCX
00d2db88  4889d9                  MOV RCX,RBX
00d2db8b  4889c3                  MOV RBX,RAX
00d2db8e  4889f0                  MOV RAX,RSI
00d2db91  e80a0a0000              CALL 0x00d2e5a0
00d2db96  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d2db9b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d2dba0  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d2dba5  4885db                  TEST RBX,RBX
00d2dba8  741b                    JZ 0x00d2dbc5
00d2dbaa  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d2dbb2  488d1527b81f00          LEA RDX,[0xf293e0]
00d2dbb9  488d350eb25601          LEA RSI,[0x2298dce]
00d2dbc0  e946ffffff              JMP 0x00d2db0b
00d2dbc5  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d2dbca  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00d2dbce  4885db                  TEST RBX,RBX
00d2dbd1  0f8596000000            JNZ 0x00d2dc6d
00d2dbd7  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00d2dbdd  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d2dbe5  488b5170                MOV RDX,qword ptr [RCX + 0x70]
00d2dbe9  4885d2                  TEST RDX,RDX
00d2dbec  741c                    JZ 0x00d2dc0a
00d2dbee  488d35d9b15601          LEA RSI,[0x2298dce]
00d2dbf5  4839f2                  CMP RDX,RSI
00d2dbf8  7417                    JZ 0x00d2dc11
00d2dbfa  488b7978                MOV RDI,qword ptr [RCX + 0x78]
00d2dbfe  4889542458              MOV qword ptr [RSP + 0x58],RDX
00d2dc03  48897c2460              MOV qword ptr [RSP + 0x60],RDI
00d2dc08  eb0d                    JMP 0x00d2dc17
00d2dc0a  488d35bdb15601          LEA RSI,[0x2298dce]
00d2dc11  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00d2dc17  488d15c2b71f00          LEA RDX,[0xf293e0]
00d2dc1e  6690                    NOP
00d2dc20  4839542458              CMP qword ptr [RSP + 0x58],RDX
00d2dc25  7512                    JNZ 0x00d2dc39
00d2dc27  488b7c2460              MOV RDI,qword ptr [RSP + 0x60]
00d2dc2c  4c8b07                  MOV R8,qword ptr [RDI]
00d2dc2f  4c8b4f08                MOV R9,qword ptr [RDI + 0x8]
00d2dc33  488b7f10                MOV RDI,qword ptr [RDI + 0x10]
00d2dc37  eb08                    JMP 0x00d2dc41
00d2dc39  31ff                    XOR EDI,EDI
00d2dc3b  4531c9                  XOR R9D,R9D
00d2dc3e  4531c0                  XOR R8D,R8D
00d2dc41  4c8b542430              MOV R10,qword ptr [RSP + 0x30]
00d2dc46  4d894a20                MOV qword ptr [R10 + 0x20],R9
00d2dc4a  49897a28                MOV qword ptr [R10 + 0x28],RDI
00d2dc4e  833d8bb9560100          CMP dword ptr [0x022995e0],0x0
00d2dc55  7410                    JZ 0x00d2dc67
00d2dc57  e8646074ff              CALL 0x00473cc0
00d2dc5c  4d8903                  MOV qword ptr [R11],R8
00d2dc5f  498b7a18                MOV RDI,qword ptr [R10 + 0x18]
00d2dc63  49897b08                MOV qword ptr [R11 + 0x8],RDI
00d2dc67  4d894218                MOV qword ptr [R10 + 0x18],R8
00d2dc6b  eb41                    JMP 0x00d2dcae
00d2dc6d  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00d2dc71  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00d2dc75  e846216eff              CALL 0x0040fdc0
00d2dc7a  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00d2dc82  488d7270                LEA RSI,[RDX + 0x70]
00d2dc86  488d1d53b71f00          LEA RBX,[0xf293e0]
00d2dc8d  4889c1                  MOV RCX,RAX
00d2dc90  4889f0                  MOV RAX,RSI
00d2dc93  e868a074ff              CALL 0x00477d00
00d2dc98  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d2dca0  488d1539b71f00          LEA RDX,[0xf293e0]
00d2dca7  488d3520b15601          LEA RSI,[0x2298dce]
00d2dcae  488b7c2430              MOV RDI,qword ptr [RSP + 0x30]
00d2dcb3  48837f2000              CMP qword ptr [RDI + 0x20],0x0
00d2dcb8  751a                    JNZ 0x00d2dcd4
00d2dcba  48837f3800              CMP qword ptr [RDI + 0x38],0x0
00d2dcbf  90                      NOP
00d2dcc0  7512                    JNZ 0x00d2dcd4
00d2dcc2  48837f5000              CMP qword ptr [RDI + 0x50],0x0
00d2dcc7  750b                    JNZ 0x00d2dcd4
00d2dcc9  48837f6800              CMP qword ptr [RDI + 0x68],0x0
00d2dcce  0f8437feffff            JZ 0x00d2db0b
00d2dcd4  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d2dcd9  488d5c2430              LEA RBX,[RSP + 0x30]
00d2dcde  6690                    NOP
00d2dce0  e8fbc76dff              CALL 0x0040a4e0
00d2dce5  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00d2dced  488d15ecb61f00          LEA RDX,[0xf293e0]
00d2dcf4  488d35d3b05601          LEA RSI,[0x2298dce]
00d2dcfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2dd00  e906feffff              JMP 0x00d2db0b
00d2dd05  48393d04515101          CMP qword ptr [0x02242e10],RDI
00d2dd0c  751b                    JNZ 0x00d2dd29
00d2dd0e  488b0d03515101          MOV RCX,qword ptr [0x02242e18]
00d2dd15  4889f8                  MOV RAX,RDI
00d2dd18  4889f3                  MOV RBX,RSI
00d2dd1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d2dd20  e85bac6dff              CALL 0x00408980
00d2dd25  84c0                    TEST AL,AL
00d2dd27  7534                    JNZ 0x00d2dd5d
00d2dd29  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00d2dd31  4883782800              CMP qword ptr [RAX + 0x28],0x0
00d2dd36  7410                    JZ 0x00d2dd48
00d2dd38  c6809100000000          MOV byte ptr [RAX + 0x91],0x0
00d2dd3f  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00d2dd43  488b0a                  MOV RCX,qword ptr [RDX]
00d2dd46  ffd1                    CALL RCX
00d2dd48  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d2dd4d  488d5c2468              LEA RBX,[RSP + 0x68]
00d2dd52  e889c76dff              CALL 0x0040a4e0
00d2dd57  4883c478                ADD RSP,0x78
00d2dd5b  5d                      POP RBP
00d2dd5c  c3                      RET
00d2dd5d  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00d2dd62  488d1d2737dc00          LEA RBX,[0x1af1490]
00d2dd69  e872c76dff              CALL 0x0040a4e0
00d2dd6e  4883c478                ADD RSP,0x78
00d2dd72  5d                      POP RBP
00d2dd73  c3                      RET
00d2dd74  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2dd79  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2dd7e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2dd83  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d2dd88  e8534074ff              CALL 0x00471de0
00d2dd8d  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2dd92  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2dd97  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2dd9c  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d2dda1  e93afdffff              JMP 0x00d2dae0
