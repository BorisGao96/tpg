// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateThreadAndRun
// function_id: FUNC-0xe85d00
// entry: 0xe85d00  body_end(excl): 0xe86071
// instructions: 218

00e85d00  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e85d04  0f865e030000            JBE 0x00e86068
00e85d0a  55                      PUSH RBP
00e85d0b  4889e5                  MOV RBP,RSP
00e85d0e  4883ec20                SUB RSP,0x20
00e85d12  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85d1a  488d7fe0                LEA RDI,[RDI + -0x20]
00e85d1e  6690                    NOP
00e85d20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85d25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85d2a  e85ce65eff              CALL 0x0047438b
00e85d2f  488b6d00                MOV RBP,qword ptr [RBP]
00e85d33  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e85d38  4885d2                  TEST RDX,RDX
00e85d3b  7414                    JZ 0x00e85d51
00e85d3d  488b02                  MOV RAX,qword ptr [RDX]
00e85d40  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e85d44  e8d7315eff              CALL 0x00468f20
00e85d49  483d00e80300            CMP RAX,0x3e800
00e85d4f  7f0e                    JG 0x00e85d5f
00e85d51  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e85d56  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e85d5b  31c0                    XOR EAX,EAX
00e85d5d  eb45                    JMP 0x00e85da4
00e85d5f  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85d67  488d742430              LEA RSI,[RSP + 0x30]
00e85d6c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85d71  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85d76  e871e95eff              CALL 0x004746ec
00e85d7b  488b6d00                MOV RBP,qword ptr [RBP]
00e85d7f  b801000000              MOV EAX,0x1
00e85d84  488d1d29852900          LEA RBX,[0x111e2b4]
00e85d8b  b927000000              MOV ECX,0x27
00e85d90  31ff                    XOR EDI,EDI
00e85d92  31f6                    XOR ESI,ESI
00e85d94  4531c0                  XOR R8D,R8D
00e85d97  4883c420                ADD RSP,0x20
00e85d9b  5d                      POP RBP
00e85d9c  c3                      RET
00e85d9d  498d5220                LEA RDX,[R10 + 0x20]
00e85da1  48ffc0                  INC RAX
00e85da4  4c39c8                  CMP RAX,R9
00e85da7  0f8d84000000            JGE 0x00e85e31
00e85dad  4989d2                  MOV R10,RDX
00e85db0  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00e85db4  488b12                  MOV RDX,qword ptr [RDX]
00e85db7  4983fb04                CMP R11,0x4
00e85dbb  7508                    JNZ 0x00e85dc5
00e85dbd  813a75736572            CMP dword ptr [RDX],0x72657375
00e85dc3  741f                    JZ 0x00e85de4
00e85dc5  4983fb09                CMP R11,0x9
00e85dc9  7525                    JNZ 0x00e85df0
00e85dcb  49bb617373697374616e    MOV R11,0x6e61747369737361
00e85dd5  4c391a                  CMP qword ptr [RDX],R11
00e85dd8  7516                    JNZ 0x00e85df0
00e85dda  807a0874                CMP byte ptr [RDX + 0x8],0x74
00e85dde  6690                    NOP
00e85de0  74bb                    JZ 0x00e85d9d
00e85de2  eb0c                    JMP 0x00e85df0
00e85de4  49bb617373697374616e    MOV R11,0x6e61747369737361
00e85dee  ebad                    JMP 0x00e85d9d
00e85df0  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85df8  488d742430              LEA RSI,[RSP + 0x30]
00e85dfd  0f1f00                  NOP dword ptr [RAX]
00e85e00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85e05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85e0a  e8dde85eff              CALL 0x004746ec
00e85e0f  488b6d00                MOV RBP,qword ptr [RBP]
00e85e13  b801000000              MOV EAX,0x1
00e85e18  488d1d256b2900          LEA RBX,[0x111c944]
00e85e1f  b926000000              MOV ECX,0x26
00e85e24  31ff                    XOR EDI,EDI
00e85e26  31f6                    XOR ESI,ESI
00e85e28  4531c0                  XOR R8D,R8D
00e85e2b  4883c420                ADD RSP,0x20
00e85e2f  5d                      POP RBP
00e85e30  c3                      RET
00e85e31  48837c246006            CMP qword ptr [RSP + 0x60],0x6
00e85e37  7c21                    JL 0x00e85e5a
00e85e39  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e85e3e  488d1dc1c62600          LEA RBX,[0x10f2506]
00e85e45  b906000000              MOV ECX,0x6
00e85e4a  e8311958ff              CALL 0x00407780
00e85e4f  84c0                    TEST AL,AL
00e85e51  7407                    JZ 0x00e85e5a
00e85e53  ba01000000              MOV EDX,0x1
00e85e58  eb26                    JMP 0x00e85e80
00e85e5a  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e85e5f  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e85e64  488d0da1c62600          LEA RCX,[0x10f250c]
00e85e6b  bf06000000              MOV EDI,0x6
00e85e70  e88bf368ff              CALL 0x00515200
00e85e75  4885c0                  TEST RAX,RAX
00e85e78  0f9dc2                  SETGE DL
00e85e7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e85e80  84d2                    TEST DL,DL
00e85e82  0f84d4000000            JZ 0x00e85f5c
00e85e88  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e85e8d  4885d2                  TEST RDX,RDX
00e85e90  745f                    JZ 0x00e85ef1
00e85e92  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e85e96  0f57c9                  XORPS XMM1,XMM1
00e85e99  660f2ec1                UCOMISD XMM0,XMM1
00e85e9d  720e                    JC 0x00e85ead
00e85e9f  f20f1015d1afc600        MOVSD XMM2,qword ptr [0x01af0e78]
00e85ea7  660f2ed0                UCOMISD XMM2,XMM0
00e85eab  734f                    JNC 0x00e85efc
00e85ead  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85eb5  488d742430              LEA RSI,[RSP + 0x30]
00e85eba  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e85ec0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85ec5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85eca  e81de85eff              CALL 0x004746ec
00e85ecf  488b6d00                MOV RBP,qword ptr [RBP]
00e85ed3  b801000000              MOV EAX,0x1
00e85ed8  488d1d79972800          LEA RBX,[0x110f658]
00e85edf  b91d000000              MOV ECX,0x1d
00e85ee4  31ff                    XOR EDI,EDI
00e85ee6  31f6                    XOR ESI,ESI
00e85ee8  4531c0                  XOR R8D,R8D
00e85eeb  4883c420                ADD RSP,0x20
00e85eef  5d                      POP RBP
00e85ef0  c3                      RET
00e85ef1  0f57c9                  XORPS XMM1,XMM1
00e85ef4  f20f10157cafc600        MOVSD XMM2,qword ptr [0x01af0e78]
00e85efc  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e85f01  4885d2                  TEST RDX,RDX
00e85f04  0f842a010000            JZ 0x00e86034
00e85f0a  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e85f0e  660f2ec1                UCOMISD XMM0,XMM1
00e85f12  720a                    JC 0x00e85f1e
00e85f14  660f2ed0                UCOMISD XMM2,XMM0
00e85f18  0f8316010000            JNC 0x00e86034
00e85f1e  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85f26  488d742430              LEA RSI,[RSP + 0x30]
00e85f2b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85f30  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85f35  e8b2e75eff              CALL 0x004746ec
00e85f3a  488b6d00                MOV RBP,qword ptr [RBP]
00e85f3e  b801000000              MOV EAX,0x1
00e85f43  488d1d5a132800          LEA RBX,[0x11072a4]
00e85f4a  b917000000              MOV ECX,0x17
00e85f4f  31ff                    XOR EDI,EDI
00e85f51  31f6                    XOR ESI,ESI
00e85f53  4531c0                  XOR R8D,R8D
00e85f56  4883c420                ADD RSP,0x20
00e85f5a  5d                      POP RBP
00e85f5b  c3                      RET
00e85f5c  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e85f61  4885d2                  TEST RDX,RDX
00e85f64  746b                    JZ 0x00e85fd1
00e85f66  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e85f6a  0f57c9                  XORPS XMM1,XMM1
00e85f6d  660f2ec1                UCOMISD XMM0,XMM1
00e85f71  720f                    JC 0x00e85f82
00e85f73  f20f1015a5afc600        MOVSD XMM2,qword ptr [0x01af0f20]
00e85f7b  660f2ed0                UCOMISD XMM2,XMM0
00e85f7f  90                      NOP
00e85f80  7352                    JNC 0x00e85fd4
00e85f82  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85f8a  488d742430              LEA RSI,[RSP + 0x30]
00e85f8f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e85f98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e85fa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85fa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e85faa  e83de75eff              CALL 0x004746ec
00e85faf  488b6d00                MOV RBP,qword ptr [RBP]
00e85fb3  b801000000              MOV EAX,0x1
00e85fb8  488d1d7c962800          LEA RBX,[0x110f63b]
00e85fbf  b91d000000              MOV ECX,0x1d
00e85fc4  31ff                    XOR EDI,EDI
00e85fc6  31f6                    XOR ESI,ESI
00e85fc8  4531c0                  XOR R8D,R8D
00e85fcb  4883c420                ADD RSP,0x20
00e85fcf  5d                      POP RBP
00e85fd0  c3                      RET
00e85fd1  0f57c9                  XORPS XMM1,XMM1
00e85fd4  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e85fd9  4885d2                  TEST RDX,RDX
00e85fdc  7456                    JZ 0x00e86034
00e85fde  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e85fe2  660f2ec1                UCOMISD XMM0,XMM1
00e85fe6  760e                    JBE 0x00e85ff6
00e85fe8  f20f100d88aec600        MOVSD XMM1,qword ptr [0x01af0e78]
00e85ff0  660f2ec8                UCOMISD XMM1,XMM0
00e85ff4  733e                    JNC 0x00e86034
00e85ff6  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e85ffe  488d742430              LEA RSI,[RSP + 0x30]
00e86003  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e86008  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8600d  e8dae65eff              CALL 0x004746ec
00e86012  488b6d00                MOV RBP,qword ptr [RBP]
00e86016  b801000000              MOV EAX,0x1
00e8601b  488d1db6fc2700          LEA RBX,[0x1105cd8]
00e86022  b916000000              MOV ECX,0x16
00e86027  31ff                    XOR EDI,EDI
00e86029  31f6                    XOR ESI,ESI
00e8602b  4531c0                  XOR R8D,R8D
00e8602e  4883c420                ADD RSP,0x20
00e86032  5d                      POP RBP
00e86033  c3                      RET
00e86034  488dbc2490000000        LEA RDI,[RSP + 0x90]
00e8603c  488d742430              LEA RSI,[RSP + 0x30]
00e86041  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e86046  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8604b  e89ce65eff              CALL 0x004746ec
00e86050  488b6d00                MOV RBP,qword ptr [RBP]
00e86054  31c0                    XOR EAX,EAX
00e86056  31db                    XOR EBX,EBX
00e86058  31c9                    XOR ECX,ECX
00e8605a  31ff                    XOR EDI,EDI
00e8605c  4889de                  MOV RSI,RBX
00e8605f  4989c8                  MOV R8,RCX
00e86062  4883c420                ADD RSP,0x20
00e86066  5d                      POP RBP
00e86067  c3                      RET
00e86068  e873bd5eff              CALL 0x00471de0
00e8606d  e98efcffff              JMP 0x00e85d00
