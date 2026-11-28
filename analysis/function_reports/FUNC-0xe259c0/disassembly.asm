// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.needConcat
// function_id: FUNC-0xe259c0
// entry: 0xe259c0  body_end(excl): 0xe25f44
// instructions: 312

00e259c0  4c8da42410ffffff        LEA R12,[RSP + -0xf0]
00e259c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e259cc  0f8646050000            JBE 0x00e25f18
00e259d2  55                      PUSH RBP
00e259d3  4889e5                  MOV RBP,RSP
00e259d6  4881ec68010000          SUB RSP,0x168
00e259dd  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e259e5  4885db                  TEST RBX,RBX
00e259e8  0f8417010000            JZ 0x00e25b05
00e259ee  488b4cd8f8              MOV RCX,qword ptr [RAX + RBX*0x8 + -0x8]
00e259f3  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00e259f7  4889542460              MOV qword ptr [RSP + 0x60],RDX
00e259fc  488b5938                MOV RBX,qword ptr [RCX + 0x38]
00e25a00  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e25a05  488b4940                MOV RCX,qword ptr [RCX + 0x40]
00e25a09  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00e25a0e  488d058b1e2700          LEA RAX,[0x10978a0]
00e25a15  e866c95eff              CALL 0x00412380
00e25a1a  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e25a22  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e25a27  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e25a2c  488d3d6dfc0e00          LEA RDI,[0xf156a0]
00e25a33  4889c6                  MOV RSI,RAX
00e25a36  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e25a3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e25a40  e8bb596fff              CALL 0x0051b400
00e25a45  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e25a4d  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e25a52  0f84a2000000            JZ 0x00e25afa
00e25a58  488b11                  MOV RDX,qword ptr [RCX]
00e25a5b  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e25a5f  4c8d055a4a1100          LEA R8,[0xf3a4c0]
00e25a66  4c39c0                  CMP RAX,R8
00e25a69  7404                    JZ 0x00e25a6f
00e25a6b  31c0                    XOR EAX,EAX
00e25a6d  eb1f                    JMP 0x00e25a8e
00e25a6f  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e25a73  488d0d16bacc00          LEA RCX,[0x1af1490]
00e25a7a  e8412e5eff              CALL 0x004088c0
00e25a7f  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00e25a87  4c8d05324a1100          LEA R8,[0xf3a4c0]
00e25a8e  84c0                    TEST AL,AL
00e25a90  7568                    JNZ 0x00e25afa
00e25a92  4883790800              CMP qword ptr [RCX + 0x8],0x0
00e25a97  0f8670040000            JBE 0x00e25f0d
00e25a9d  488b11                  MOV RDX,qword ptr [RCX]
00e25aa0  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e25aa4  4d85c9                  TEST R9,R9
00e25aa7  744b                    JZ 0x00e25af4
00e25aa9  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e25aad  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e25ab1  4181fab8cd7807          CMP R10D,0x778cdb8
00e25ab8  750e                    JNZ 0x00e25ac8
00e25aba  4d39c1                  CMP R9,R8
00e25abd  7535                    JNZ 0x00e25af4
00e25abf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e25ac3  488b12                  MOV RDX,qword ptr [RDX]
00e25ac6  eb48                    JMP 0x00e25b10
00e25ac8  4181fa76de990d          CMP R10D,0xd99de76
00e25acf  7523                    JNZ 0x00e25af4
00e25ad1  4c8d1508451000          LEA R10,[0xf29fe0]
00e25ad8  4d39d1                  CMP R9,R10
00e25adb  7517                    JNZ 0x00e25af4
00e25add  4c8b0a                  MOV R9,qword ptr [RDX]
00e25ae0  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e25ae4  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e25ae9  31c0                    XOR EAX,EAX
00e25aeb  31c9                    XOR ECX,ECX
00e25aed  31db                    XOR EBX,EBX
00e25aef  e96c020000              JMP 0x00e25d60
00e25af4  31f6                    XOR ESI,ESI
00e25af6  31d2                    XOR EDX,EDX
00e25af8  eb16                    JMP 0x00e25b10
00e25afa  31c0                    XOR EAX,EAX
00e25afc  4881c468010000          ADD RSP,0x168
00e25b03  5d                      POP RBP
00e25b04  c3                      RET
00e25b05  31c0                    XOR EAX,EAX
00e25b07  4881c468010000          ADD RSP,0x168
00e25b0e  5d                      POP RBP
00e25b0f  c3                      RET
00e25b10  4889742438              MOV qword ptr [RSP + 0x38],RSI
00e25b15  4889542468              MOV qword ptr [RSP + 0x68],RDX
00e25b1a  488dbc24e8000000        LEA RDI,[RSP + 0xe8]
00e25b22  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e25b27  488d6c24f0              LEA RBP,[RSP + -0x10]
00e25b2c  e851e864ff              CALL 0x00474382
00e25b31  488b6d00                MOV RBP,qword ptr [RBP]
00e25b35  48c78424f000000001000000  MOV qword ptr [RSP + 0xf0],0x1
00e25b41  4c8d052881cc00          LEA R8,[0x1aedc70]
00e25b48  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00e25b50  48c784240001000002000000  MOV qword ptr [RSP + 0x100],0x2
00e25b5c  4c8d05a9352c00          LEA R8,[0x10e910c]
00e25b63  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e25b6b  48c784241001000005000000  MOV qword ptr [RSP + 0x110],0x5
00e25b77  4c8d0540972c00          LEA R8,[0x10ef2be]
00e25b7e  4c89842408010000        MOV qword ptr [RSP + 0x108],R8
00e25b86  48c784242001000006000000  MOV qword ptr [RSP + 0x120],0x6
00e25b92  488d0ddbcd2c00          LEA RCX,[0x10f2974]
00e25b99  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e25ba1  48c784243001000001000000  MOV qword ptr [RSP + 0x130],0x1
00e25bad  4c8d057c7fcc00          LEA R8,[0x1aedb30]
00e25bb4  4c89842428010000        MOV qword ptr [RSP + 0x128],R8
00e25bbc  48c784244001000002000000  MOV qword ptr [RSP + 0x140],0x2
00e25bc8  4c8d0595352c00          LEA R8,[0x10e9164]
00e25bcf  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00e25bd7  48c784245001000003000000  MOV qword ptr [RSP + 0x150],0x3
00e25be3  4c8d055b3e2c00          LEA R8,[0x10e9a45]
00e25bea  4c89842448010000        MOV qword ptr [RSP + 0x148],R8
00e25bf2  48c784246001000004000000  MOV qword ptr [RSP + 0x160],0x4
00e25bfe  4c8d05ee4d2c00          LEA R8,[0x10ea9f3]
00e25c05  4c89842458010000        MOV qword ptr [RSP + 0x158],R8
00e25c0d  4c8d8424e8000000        LEA R8,[RSP + 0xe8]
00e25c15  31c0                    XOR EAX,EAX
00e25c17  eb0a                    JMP 0x00e25c23
00e25c19  4983c010                ADD R8,0x10
00e25c1d  48ffc0                  INC RAX
00e25c20  4889de                  MOV RSI,RBX
00e25c23  4883f808                CMP RAX,0x8
00e25c27  0f8d96000000            JGE 0x00e25cc3
00e25c2d  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e25c31  4c39ce                  CMP RSI,R9
00e25c34  7c77                    JL 0x00e25cad
00e25c36  4889f3                  MOV RBX,RSI
00e25c39  4c29ce                  SUB RSI,R9
00e25c3c  0f1f4000                NOP dword ptr [RAX]
00e25c40  4839f3                  CMP RBX,RSI
00e25c43  0f8203010000            JC 0x00e25d4c
00e25c49  4989da                  MOV R10,RBX
00e25c4c  4929f2                  SUB R10,RSI
00e25c4f  4d89d3                  MOV R11,R10
00e25c52  49f7da                  NEG R10
00e25c55  49c1fa3f                SAR R10,0x3f
00e25c59  4c21d6                  AND RSI,R10
00e25c5c  4801d6                  ADD RSI,RDX
00e25c5f  90                      NOP
00e25c60  4d39d9                  CMP R9,R11
00e25c63  7404                    JZ 0x00e25c69
00e25c65  31f6                    XOR ESI,ESI
00e25c67  eb39                    JMP 0x00e25ca2
00e25c69  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e25c6e  4c89442478              MOV qword ptr [RSP + 0x78],R8
00e25c73  498b18                  MOV RBX,qword ptr [R8]
00e25c76  4889f0                  MOV RAX,RSI
00e25c79  4c89d9                  MOV RCX,R11
00e25c7c  0f1f4000                NOP dword ptr [RAX]
00e25c80  e8fb1a5eff              CALL 0x00407780
00e25c85  488d0de8cc2c00          LEA RCX,[0x10f2974]
00e25c8c  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e25c91  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e25c96  4c8b442478              MOV R8,qword ptr [RSP + 0x78]
00e25c9b  89c6                    MOV ESI,EAX
00e25c9d  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e25ca2  4084f6                  TEST SIL,SIL
00e25ca5  0f846effffff            JZ 0x00e25c19
00e25cab  eb08                    JMP 0x00e25cb5
00e25cad  4889f3                  MOV RBX,RSI
00e25cb0  e964ffffff              JMP 0x00e25c19
00e25cb5  b801000000              MOV EAX,0x1
00e25cba  4881c468010000          ADD RSP,0x168
00e25cc1  5d                      POP RBP
00e25cc2  c3                      RET
00e25cc3  4889d0                  MOV RAX,RDX
00e25cc6  4889f3                  MOV RBX,RSI
00e25cc9  bf06000000              MOV EDI,0x6
00e25cce  e8cdb16eff              CALL 0x00510ea0
00e25cd3  4889442440              MOV qword ptr [RSP + 0x40],RAX
00e25cd8  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00e25cdd  488d0d2a342c00          LEA RCX,[0x10e910e]
00e25ce4  bf02000000              MOV EDI,0x2
00e25ce9  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e25cee  e8adb16eff              CALL 0x00510ea0
00e25cf3  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e25cf8  4885d2                  TEST RDX,RDX
00e25cfb  7c16                    JL 0x00e25d13
00e25cfd  0f1f00                  NOP dword ptr [RAX]
00e25d00  4839d0                  CMP RAX,RDX
00e25d03  7d0e                    JGE 0x00e25d13
00e25d05  b801000000              MOV EAX,0x1
00e25d0a  4881c468010000          ADD RSP,0x168
00e25d11  5d                      POP RBP
00e25d12  c3                      RET
00e25d13  488d05cf5c2e00          LEA RAX,[0x110b9e9]
00e25d1a  bb1a000000              MOV EBX,0x1a
00e25d1f  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e25d24  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e25d29  e8d2647fff              CALL 0x0061c200
00e25d2e  84c0                    TEST AL,AL
00e25d30  740f                    JZ 0x00e25d41
00e25d32  b801000000              MOV EAX,0x1
00e25d37  4881c468010000          ADD RSP,0x168
00e25d3e  5d                      POP RBP
00e25d3f  90                      NOP
00e25d40  c3                      RET
00e25d41  31c0                    XOR EAX,EAX
00e25d43  4881c468010000          ADD RSP,0x168
00e25d4a  5d                      POP RBP
00e25d4b  c3                      RET
00e25d4c  4889f0                  MOV RAX,RSI
00e25d4f  4889d9                  MOV RCX,RBX
00e25d52  e8c9e364ff              CALL 0x00474120
00e25d57  4983c110                ADD R9,0x10
00e25d5b  48ffc0                  INC RAX
00e25d5e  6690                    NOP
00e25d60  4839d0                  CMP RAX,RDX
00e25d63  0f8de8000000            JGE 0x00e25e51
00e25d69  4d8b11                  MOV R10,qword ptr [R9]
00e25d6c  4d85d2                  TEST R10,R10
00e25d6f  0f84d0000000            JZ 0x00e25e45
00e25d75  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e25d7a  4c894c2478              MOV qword ptr [RSP + 0x78],R9
00e25d7f  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e25d83  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e25d87  4181fbb8cd7807          CMP R11D,0x778cdb8
00e25d8e  7543                    JNZ 0x00e25dd3
00e25d90  4d39c2                  CMP R10,R8
00e25d93  7535                    JNZ 0x00e25dca
00e25d95  498b3c24                MOV RDI,qword ptr [R12]
00e25d99  498b742408              MOV RSI,qword ptr [R12 + 0x8]
00e25d9e  31c0                    XOR EAX,EAX
00e25da0  e8db3663ff              CALL 0x00459480
00e25da5  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e25daa  4c8d050f471100          LEA R8,[0xf3a4c0]
00e25db1  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e25db6  4c8d1d436a1600          LEA R11,[0xf8c800]
00e25dbd  4889d9                  MOV RCX,RBX
00e25dc0  4889c3                  MOV RBX,RAX
00e25dc3  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e25dc8  eb8d                    JMP 0x00e25d57
00e25dca  4c8d1d2f6a1600          LEA R11,[0xf8c800]
00e25dd1  eb84                    JMP 0x00e25d57
00e25dd3  4181fba495a138          CMP R11D,0x38a195a4
00e25dda  7558                    JNZ 0x00e25e34
00e25ddc  4c8d1d1d6a1600          LEA R11,[0xf8c800]
00e25de3  4d39da                  CMP R10,R11
00e25de6  0f856bffffff            JNZ 0x00e25d57
00e25dec  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e25df1  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e25df6  488dbc2488000000        LEA RDI,[RSP + 0x88]
00e25dfe  488d7fe0                LEA RDI,[RDI + -0x20]
00e25e02  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e25e07  488d6c24f0              LEA RBP,[RSP + -0x10]
00e25e0c  e87ae564ff              CALL 0x0047438b
00e25e11  488b6d00                MOV RBP,qword ptr [RBP]
00e25e15  4c89d8                  MOV RAX,R11
00e25e18  4c89e3                  MOV RBX,R12
00e25e1b  488d8c2488000000        LEA RCX,[RSP + 0x88]
00e25e23  e898e35eff              CALL 0x004141c0
00e25e28  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00e25e2d  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e25e32  eb49                    JMP 0x00e25e7d
00e25e34  4c8d1dc5691600          LEA R11,[0xf8c800]
00e25e3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e25e40  e912ffffff              JMP 0x00e25d57
00e25e45  4c8d1db4691600          LEA R11,[0xf8c800]
00e25e4c  e906ffffff              JMP 0x00e25d57
00e25e51  4889ce                  MOV RSI,RCX
00e25e54  4889da                  MOV RDX,RBX
00e25e57  e9b4fcffff              JMP 0x00e25b10
00e25e5c  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e25e61  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e25e66  488d842488000000        LEA RAX,[RSP + 0x88]
00e25e6e  e8ede55eff              CALL 0x00414460
00e25e73  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e25e78  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e25e7d  4883bc248800000000      CMP qword ptr [RSP + 0x88],0x0
00e25e86  745d                    JZ 0x00e25ee5
00e25e88  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e25e90  4c8b02                  MOV R8,qword ptr [RDX]
00e25e93  4d85c0                  TEST R8,R8
00e25e96  743f                    JZ 0x00e25ed7
00e25e98  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e25ea0  7526                    JNZ 0x00e25ec8
00e25ea2  4c8d0d17461100          LEA R9,[0xf3a4c0]
00e25ea9  4d39c8                  CMP R8,R9
00e25eac  7521                    JNZ 0x00e25ecf
00e25eae  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e25eb2  488b3a                  MOV RDI,qword ptr [RDX]
00e25eb5  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e25eb9  4889cb                  MOV RBX,RCX
00e25ebc  4889c1                  MOV RCX,RAX
00e25ebf  31c0                    XOR EAX,EAX
00e25ec1  e8ba3563ff              CALL 0x00459480
00e25ec6  eb94                    JMP 0x00e25e5c
00e25ec8  4c8d0df1451100          LEA R9,[0xf3a4c0]
00e25ecf  4889c3                  MOV RBX,RAX
00e25ed2  4889c8                  MOV RAX,RCX
00e25ed5  eb85                    JMP 0x00e25e5c
00e25ed7  4889c3                  MOV RBX,RAX
00e25eda  4889c8                  MOV RAX,RCX
00e25edd  0f1f00                  NOP dword ptr [RAX]
00e25ee0  e977ffffff              JMP 0x00e25e5c
00e25ee5  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e25eea  4c8d05cf451100          LEA R8,[0xf3a4c0]
00e25ef1  4c8b4c2478              MOV R9,qword ptr [RSP + 0x78]
00e25ef6  4c8d1d03691600          LEA R11,[0xf8c800]
00e25efd  4889cb                  MOV RBX,RCX
00e25f00  4889c1                  MOV RCX,RAX
00e25f03  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e25f08  e94afeffff              JMP 0x00e25d57
00e25f0d  31c0                    XOR EAX,EAX
00e25f0f  4889c1                  MOV RCX,RAX
00e25f12  e849e164ff              CALL 0x00474060
00e25f18  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e25f1d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e25f22  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e25f27  e8b4be64ff              CALL 0x00471de0
00e25f2c  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e25f31  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e25f36  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e25f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e25f40  e97bfaffff              JMP 0x00e259c0
