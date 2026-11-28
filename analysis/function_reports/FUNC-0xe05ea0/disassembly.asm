// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func4
// function_id: FUNC-0xe05ea0
// entry: 0xe05ea0  body_end(excl): 0xe0615d
// instructions: 140

00e05ea0  4c8d6424c0              LEA R12,[RSP + -0x40]
00e05ea5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e05ea9  0f86a5020000            JBE 0x00e06154
00e05eaf  55                      PUSH RBP
00e05eb0  4889e5                  MOV RBP,RSP
00e05eb3  4881ecb8000000          SUB RSP,0xb8
00e05eba  66440fd6bc24b0000000    MOVQ qword ptr [RSP + 0xb0],XMM15
00e05ec4  c644242700              MOV byte ptr [RSP + 0x27],0x0
00e05ec9  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e05ecd  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e05ed1  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e05ed5  4889542430              MOV qword ptr [RSP + 0x30],RDX
00e05eda  488d1d1fabbb00          LEA RBX,[0x19c0a00]
00e05ee1  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e05ee9  c644242701              MOV byte ptr [RSP + 0x27],0x1
00e05eee  488b8940010000          MOV RCX,qword ptr [RCX + 0x140]
00e05ef5  ffd1                    CALL RCX
00e05ef7  488b88e8000000          MOV RCX,qword ptr [RAX + 0xe8]
00e05efe  6690                    NOP
00e05f00  4885c9                  TEST RCX,RCX
00e05f03  7409                    JZ 0x00e05f0e
00e05f05  488b90f0000000          MOV RDX,qword ptr [RAX + 0xf0]
00e05f0c  eb0e                    JMP 0x00e05f1c
00e05f0e  488d0d9ba8cf00          LEA RCX,[0x1b007b0]
00e05f15  488d15a42e4901          LEA RDX,[0x2298dc0]
00e05f1c  488b4920                MOV RCX,qword ptr [RCX + 0x20]
00e05f20  4889d0                  MOV RAX,RDX
00e05f23  ffd1                    CALL RCX
00e05f25  31db                    XOR EBX,EBX
00e05f27  e8d45260ff              CALL 0x0040b200
00e05f2c  488d05e5d9d000          LEA RAX,[0x1b13918]
00e05f33  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e05f38  e8a325f1ff              CALL 0x00d184e0
00e05f3d  0f1f00                  NOP dword ptr [RAX]
00e05f40  4885db                  TEST RBX,RBX
00e05f43  0f85ea010000            JNZ 0x00e06133
00e05f49  488d05c8d9d000          LEA RAX,[0x1b13918]
00e05f50  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e05f55  e8065af1ff              CALL 0x00d1b960
00e05f5a  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e05f5f  90                      NOP
00e05f60  e89b236dff              CALL 0x004d8300
00e05f65  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e05f6a  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e05f6f  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e05f74  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e05f79  480fbae13f              BT RCX,0x3f
00e05f7e  6690                    NOP
00e05f80  731a                    JNC 0x00e05f9c
00e05f82  4889ca                  MOV RDX,RCX
00e05f85  48d1e1                  SHL RCX,0x1
00e05f88  48c1e91f                SHR RCX,0x1f
00e05f8c  48be807fb1d70d000000    MOV RSI,0xdd7b17f80
00e05f96  488d1c31                LEA RBX,[RCX + RSI*0x1]
00e05f9a  eb03                    JMP 0x00e05f9f
00e05f9c  4889ca                  MOV RDX,RCX
00e05f9f  4869cbe8030000          IMUL RCX,RBX,0x3e8
00e05fa6  81e2ffffff3f            AND EDX,0x3fffffff
00e05fac  4863d2                  MOVSXD RDX,EDX
00e05faf  4889d6                  MOV RSI,RDX
00e05fb2  48c1fa3f                SAR RDX,0x3f
00e05fb6  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e05fc0  4889d3                  MOV RBX,RDX
00e05fc3  48f7ee                  IMUL RSI
00e05fc6  48c1fa12                SAR RDX,0x12
00e05fca  4829da                  SUB RDX,RBX
00e05fcd  4801d1                  ADD RCX,RDX
00e05fd0  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00e05fd5  488d053cd9d000          LEA RAX,[0x1b13918]
00e05fdc  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e05fe1  e83a2af1ff              CALL 0x00d18a20
00e05fe6  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e05feb  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e05ff0  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e05ff5  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e05ffa  480fbae13f              BT RCX,0x3f
00e05fff  90                      NOP
00e06000  731a                    JNC 0x00e0601c
00e06002  4889ca                  MOV RDX,RCX
00e06005  48d1e1                  SHL RCX,0x1
00e06008  48c1e91f                SHR RCX,0x1f
00e0600c  48be807fb1d70d000000    MOV RSI,0xdd7b17f80
00e06016  488d1c0e                LEA RBX,[RSI + RCX*0x1]
00e0601a  eb03                    JMP 0x00e0601f
00e0601c  4889ca                  MOV RDX,RCX
00e0601f  4869cbe8030000          IMUL RCX,RBX,0x3e8
00e06026  81e2ffffff3f            AND EDX,0x3fffffff
00e0602c  4863d2                  MOVSXD RDX,EDX
00e0602f  4889d3                  MOV RBX,RDX
00e06032  48c1fa3f                SAR RDX,0x3f
00e06036  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e06040  4889d6                  MOV RSI,RDX
00e06043  48f7eb                  IMUL RBX
00e06046  48c1fa12                SAR RDX,0x12
00e0604a  4829f2                  SUB RDX,RSI
00e0604d  4801d1                  ADD RCX,RDX
00e06050  488b442428              MOV RAX,qword ptr [RSP + 0x28]
00e06055  4829c8                  SUB RAX,RCX
00e06058  440f11bc2490000000      MOVUPS xmmword ptr [RSP + 0x90],XMM15
00e06061  440f11bc24a0000000      MOVUPS xmmword ptr [RSP + 0xa0],XMM15
00e0606a  488d0d4f441300          LEA RCX,[0xf3a4c0]
00e06071  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00e06079  488d1510dfce00          LEA RDX,[0x1af3f90]
00e06080  4889942498000000        MOV qword ptr [RSP + 0x98],RDX
00e06088  e8139c60ff              CALL 0x0040fca0
00e0608d  488d0d6c461300          LEA RCX,[0xf3a700]
00e06094  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e0609c  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e060a4  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e060a9  488d9c2490000000        LEA RBX,[RSP + 0x90]
00e060b1  b902000000              MOV ECX,0x2
00e060b6  4889cf                  MOV RDI,RCX
00e060b9  e802e7ccff              CALL 0x00ad47c0
00e060be  4889442438              MOV qword ptr [RSP + 0x38],RAX
00e060c3  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e060c8  488d0549d8d000          LEA RAX,[0x1b13918]
00e060cf  e88c4cf1ff              CALL 0x00d1ad60
00e060d4  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e060da  440f11bc2480000000      MOVUPS xmmword ptr [RSP + 0x80],XMM15
00e060e3  488d0dd6431300          LEA RCX,[0xf3a4c0]
00e060ea  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e060ef  488d15aadece00          LEA RDX,[0x1af3fa0]
00e060f6  4889542478              MOV qword ptr [RSP + 0x78],RDX
00e060fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e06100  e81b9c60ff              CALL 0x0040fd20
00e06105  488d0db4431300          LEA RCX,[0xf3a4c0]
00e0610c  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00e06114  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e0611c  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e06121  488d5c2470              LEA RBX,[RSP + 0x70]
00e06126  b902000000              MOV ECX,0x2
00e0612b  4889cf                  MOV RDI,RCX
00e0612e  e80de8ccff              CALL 0x00ad4940
00e06133  c644242700              MOV byte ptr [RSP + 0x27],0x0
00e06138  e8e33e0200              CALL 0x00e2a020
00e0613d  4881c4b8000000          ADD RSP,0xb8
00e06144  5d                      POP RBP
00e06145  c3                      RET
00e06154  e8e7bb66ff              CALL 0x00471d40
00e06159  e942fdffff              JMP 0x00e05ea0
