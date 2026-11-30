// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream
// function_id: FUNC-0xd51d00
// entry: 0xd51d00  body_end(excl): 0xd538bd
// instructions: 1211

00d51d00  4c8da424b0f2ffff        LEA R12,[RSP + -0xd50]
00d51d08  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d51d0c  0f86521b0000            JBE 0x00d53864
00d51d12  55                      PUSH RBP
00d51d13  4889e5                  MOV RBP,RSP
00d51d16  4881ecc80d0000          SUB RSP,0xdc8
00d51d1d  48899c24e00d0000        MOV qword ptr [RSP + 0xde0],RBX
00d51d25  48898424d80d0000        MOV qword ptr [RSP + 0xdd8],RAX
00d51d2d  4c898424000e0000        MOV qword ptr [RSP + 0xe00],R8
00d51d35  4c898c24080e0000        MOV qword ptr [RSP + 0xe08],R9
00d51d3d  48898c24e80d0000        MOV qword ptr [RSP + 0xde8],RCX
00d51d45  4c899424100e0000        MOV qword ptr [RSP + 0xe10],R10
00d51d4d  4889bc24f00d0000        MOV qword ptr [RSP + 0xdf0],RDI
00d51d55  4889b424f80d0000        MOV qword ptr [RSP + 0xdf8],RSI
00d51d5d  48899c24b0030000        MOV qword ptr [RSP + 0x3b0],RBX
00d51d65  4889d8                  MOV RAX,RBX
00d51d68  4889cb                  MOV RBX,RCX
00d51d6b  e8f09bfcff              CALL 0x00d1b960
00d51d70  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00d51d78  440f11bc24e8030000      MOVUPS xmmword ptr [RSP + 0x3e8],XMM15
00d51d81  440f11bc24f8030000      MOVUPS xmmword ptr [RSP + 0x3f8],XMM15
00d51d8a  488d0d2f871e00          LEA RCX,[0xf3a4c0]
00d51d91  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00d51d99  488d156025da00          LEA RDX,[0x1af4300]
00d51da0  48899424f0030000        MOV qword ptr [RSP + 0x3f0],RDX
00d51da8  488b9c24000e0000        MOV RBX,qword ptr [RSP + 0xe00]
00d51db0  31c0                    XOR EAX,EAX
00d51db2  488b8c24080e0000        MOV RCX,qword ptr [RSP + 0xe08]
00d51dba  e8417a70ff              CALL 0x00459800
00d51dbf  90                      NOP
00d51dc0  e85bdf6bff              CALL 0x0040fd20
00d51dc5  488d0df4861e00          LEA RCX,[0xf3a4c0]
00d51dcc  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00d51dd4  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00d51ddc  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00d51de4  488d9c24e8030000        LEA RBX,[RSP + 0x3e8]
00d51dec  bf02000000              MOV EDI,0x2
00d51df1  4889f9                  MOV RCX,RDI
00d51df4  e8472bd8ff              CALL 0x00ad4940
00d51df9  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d51e01  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d51e09  488d0d673d3a00          LEA RCX,[0x10f5b77]
00d51e10  bf08000000              MOV EDI,0x8
00d51e15  488bb424f00d0000        MOV RSI,qword ptr [RSP + 0xdf0]
00d51e1d  4c8b8424f80d0000        MOV R8,qword ptr [RSP + 0xdf8]
00d51e25  e856d5ffff              CALL 0x00d4f380
00d51e2a  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00d51e32  48899c2460020000        MOV qword ptr [RSP + 0x260],RBX
00d51e3a  4889bc2420020000        MOV qword ptr [RSP + 0x220],RDI
00d51e42  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00d51e4a  be07000000              MOV ESI,0x7
00d51e4f  4c8b8424f00d0000        MOV R8,qword ptr [RSP + 0xdf0]
00d51e57  4c8b8c24f80d0000        MOV R9,qword ptr [RSP + 0xdf8]
00d51e5f  4889c2                  MOV RDX,RAX
00d51e62  31c0                    XOR EAX,EAX
00d51e64  4989da                  MOV R10,RBX
00d51e67  4889d3                  MOV RBX,RDX
00d51e6a  4c89d1                  MOV RCX,R10
00d51e6d  488d3dfc233a00          LEA RDI,[0x10f4270]
00d51e74  e8a77670ff              CALL 0x00459520
00d51e79  488bb42420020000        MOV RSI,qword ptr [RSP + 0x220]
00d51e81  4885f6                  TEST RSI,RSI
00d51e84  743f                    JZ 0x00d51ec5
00d51e86  31c0                    XOR EAX,EAX
00d51e88  488b9c2438030000        MOV RBX,qword ptr [RSP + 0x338]
00d51e90  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00d51e98  488bbc2400030000        MOV RDI,qword ptr [RSP + 0x300]
00d51ea0  4c8d05c9233a00          LEA R8,[0x10f4270]
00d51ea7  41b907000000            MOV R9D,0x7
00d51ead  4c8b9424f00d0000        MOV R10,qword ptr [RSP + 0xdf0]
00d51eb5  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d51ebd  0f1f00                  NOP dword ptr [RAX]
00d51ec0  e81b7770ff              CALL 0x004595e0
00d51ec5  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00d51ecd  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d51ed5  e846de6bff              CALL 0x0040fd20
00d51eda  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d51ee2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d51ee9  488d1d41233a00          LEA RBX,[0x10f4231]
00d51ef0  488d3dc9851e00          LEA RDI,[0xf3a4c0]
00d51ef7  4889c6                  MOV RSI,RAX
00d51efa  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d51f02  b907000000              MOV ECX,0x7
00d51f07  ffd2                    CALL RDX
00d51f09  488dbc2488080000        LEA RDI,[RSP + 0x888]
00d51f11  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d51f1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d51f20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d51f25  488d6c24f0              LEA RBP,[RSP + -0x10]
00d51f2a  e80e2472ff              CALL 0x0047433d
00d51f2f  488b6d00                MOV RBP,qword ptr [RBP]
00d51f33  488b8c24d80d0000        MOV RCX,qword ptr [RSP + 0xdd8]
00d51f3b  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00d51f3f  488b4118                MOV RAX,qword ptr [RCX + 0x18]
00d51f43  488b4a20                MOV RCX,qword ptr [RDX + 0x20]
00d51f47  488b9c24b0030000        MOV RBX,qword ptr [RSP + 0x3b0]
00d51f4f  488bbc24f00d0000        MOV RDI,qword ptr [RSP + 0xdf0]
00d51f57  488bb424f80d0000        MOV RSI,qword ptr [RSP + 0xdf8]
00d51f5f  4889ca                  MOV RDX,RCX
00d51f62  488b8c24e80d0000        MOV RCX,qword ptr [RSP + 0xde8]
00d51f6a  ffd2                    CALL RDX
00d51f6c  488dbc2488080000        LEA RDI,[RSP + 0x888]
00d51f74  4889e6                  MOV RSI,RSP
00d51f77  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d51f80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d51f85  488d6c24f0              LEA RBP,[RSP + -0x10]
00d51f8a  e8992672ff              CALL 0x00474628
00d51f8f  488b6d00                MOV RBP,qword ptr [RBP]
00d51f93  488dbc2448070000        LEA RDI,[RSP + 0x748]
00d51f9b  488db42488080000        LEA RSI,[RSP + 0x888]
00d51fa3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d51fa8  488d6c24f0              LEA RBP,[RSP + -0x10]
00d51fad  e8762672ff              CALL 0x00474628
00d51fb2  488b6d00                MOV RBP,qword ptr [RBP]
00d51fb6  4885c0                  TEST RAX,RAX
00d51fb9  0f85100e0000            JNZ 0x00d52dcf
00d51fbf  488b842460070000        MOV RAX,qword ptr [RSP + 0x760]
00d51fc7  48898424c0020000        MOV qword ptr [RSP + 0x2c0],RAX
00d51fcf  488b8c2458070000        MOV RCX,qword ptr [RSP + 0x758]
00d51fd7  48898c24a0030000        MOV qword ptr [RSP + 0x3a0],RCX
00d51fdf  488dbc24c80b0000        LEA RDI,[RSP + 0xbc8]
00d51fe7  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d51fec  488d6c24f0              LEA RBP,[RSP + -0x10]
00d51ff1  e8022372ff              CALL 0x004742f8
00d51ff6  488b6d00                MOV RBP,qword ptr [RBP]
00d51ffa  e86151fcff              CALL 0x00d17160
00d51fff  488dbc24c80b0000        LEA RDI,[RSP + 0xbc8]
00d52007  4889e6                  MOV RSI,RSP
00d5200a  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d5200f  488d6c24f0              LEA RBP,[RSP + -0x10]
00d52014  e8672572ff              CALL 0x00474580
00d52019  488b6d00                MOV RBP,qword ptr [RBP]
00d5201d  488dbc24c8090000        LEA RDI,[RSP + 0x9c8]
00d52025  488db424c80b0000        LEA RSI,[RSP + 0xbc8]
00d5202d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d52036  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d5203f  90                      NOP
00d52040  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d52045  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5204a  e8312572ff              CALL 0x00474580
00d5204f  488b6d00                MOV RBP,qword ptr [RBP]
00d52053  488b8c24c0020000        MOV RCX,qword ptr [RSP + 0x2c0]
00d5205b  4885c9                  TEST RCX,RCX
00d5205e  4c8b8424f80d0000        MOV R8,qword ptr [RSP + 0xdf8]
00d52066  4c89c7                  MOV RDI,R8
00d52069  4c0f45c1                CMOVNZ R8,RCX
00d5206d  4c89842450020000        MOV qword ptr [RSP + 0x250],R8
00d52075  488bb424f00d0000        MOV RSI,qword ptr [RSP + 0xdf0]
00d5207d  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00d52085  4889f2                  MOV RDX,RSI
00d52088  480f45d1                CMOVNZ RDX,RCX
00d5208c  4889942428030000        MOV qword ptr [RSP + 0x328],RDX
00d52094  4885c0                  TEST RAX,RAX
00d52097  7409                    JZ 0x00d520a2
00d52099  b858020000              MOV EAX,0x258
00d5209e  6690                    NOP
00d520a0  eb57                    JMP 0x00d520f9
00d520a2  488b9c24c00a0000        MOV RBX,qword ptr [RSP + 0xac0]
00d520aa  488d058fa32300          LEA RAX,[0xf8c440]
00d520b1  488d0de0af3b00          LEA RCX,[0x110d098]
00d520b8  bf1b000000              MOV EDI,0x1b
00d520bd  0f1f00                  NOP dword ptr [RAX]
00d520c0  e8bb596cff              CALL 0x00417a80
00d520c5  84db                    TEST BL,BL
00d520c7  7408                    JZ 0x00d520d1
00d520c9  488b10                  MOV RDX,qword ptr [RAX]
00d520cc  4885d2                  TEST RDX,RDX
00d520cf  7f05                    JG 0x00d520d6
00d520d1  ba58020000              MOV EDX,0x258
00d520d6  488bb424f00d0000        MOV RSI,qword ptr [RSP + 0xdf0]
00d520de  488bbc24f80d0000        MOV RDI,qword ptr [RSP + 0xdf8]
00d520e6  4c8b842450020000        MOV R8,qword ptr [RSP + 0x250]
00d520ee  4889d0                  MOV RAX,RDX
00d520f1  488b942428030000        MOV RDX,qword ptr [RSP + 0x328]
00d520f9  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00d52101  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d52109  4889f1                  MOV RCX,RSI
00d5210c  4889d6                  MOV RSI,RDX
00d5210f  49c7c1ffffffff          MOV R9,-0x1
00d52116  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d5211e  6690                    NOP
00d52120  e85b287cff              CALL 0x00514980
00d52125  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d5212d  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00d52135  488d0d3b213a00          LEA RCX,[0x10f4277]
00d5213c  bf07000000              MOV EDI,0x7
00d52141  488b842438030000        MOV RAX,qword ptr [RSP + 0x338]
00d52149  488b9c2460020000        MOV RBX,qword ptr [RSP + 0x260]
00d52151  e8aa307cff              CALL 0x00515200
00d52156  4885c0                  TEST RAX,RAX
00d52159  7d15                    JGE 0x00d52170
00d5215b  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d52163  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d5216b  e99e000000              JMP 0x00d5220e
00d52170  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d52178  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d52180  488d0dd9bad900          LEA RCX,[0x1aedc60]
00d52187  bf01000000              MOV EDI,0x1
00d5218c  e86f307cff              CALL 0x00515200
00d52191  4885c0                  TEST RAX,RAX
00d52194  7d12                    JGE 0x00d521a8
00d52196  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d5219e  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d521a6  eb66                    JMP 0x00d5220e
00d521a8  90                      NOP
00d521a9  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d521b1  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d521b9  488d0da0bad900          LEA RCX,[0x1aedc60]
00d521c0  bf01000000              MOV EDI,0x1
00d521c5  488d352cedd900          LEA RSI,[0x1af0ef8]
00d521cc  4989f8                  MOV R8,RDI
00d521cf  49c7c1ffffffff          MOV R9,-0x1
00d521d6  e8a5277cff              CALL 0x00514980
00d521db  90                      NOP
00d521dc  488b8c2428030000        MOV RCX,qword ptr [RSP + 0x328]
00d521e4  488bbc2450020000        MOV RDI,qword ptr [RSP + 0x250]
00d521ec  4889c6                  MOV RSI,RAX
00d521ef  4989d8                  MOV R8,RBX
00d521f2  49c7c1ffffffff          MOV R9,-0x1
00d521f9  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d52201  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d52209  e872277cff              CALL 0x00514980
00d5220e  48899c2498020000        MOV qword ptr [RSP + 0x298],RBX
00d52216  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00d5221e  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52226  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d5222e  e82d8bfcff              CALL 0x00d1ad60
00d52233  4889842450030000        MOV qword ptr [RSP + 0x350],RAX
00d5223b  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00d52243  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d5224b  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d52253  e80897fcff              CALL 0x00d1b960
00d52258  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00d52260  440f11bc24e8030000      MOVUPS xmmword ptr [RSP + 0x3e8],XMM15
00d52269  440f11bc24f8030000      MOVUPS xmmword ptr [RSP + 0x3f8],XMM15
00d52272  488d0d47821e00          LEA RCX,[0xf3a4c0]
00d52279  48898c24e8030000        MOV qword ptr [RSP + 0x3e8],RCX
00d52281  488d159820da00          LEA RDX,[0x1af4320]
00d52288  48899424f0030000        MOV qword ptr [RSP + 0x3f0],RDX
00d52290  488b9c2498020000        MOV RBX,qword ptr [RSP + 0x298]
00d52298  488b842458030000        MOV RAX,qword ptr [RSP + 0x358]
00d522a0  e87bda6bff              CALL 0x0040fd20
00d522a5  488d0d14821e00          LEA RCX,[0xf3a4c0]
00d522ac  48898c24f8030000        MOV qword ptr [RSP + 0x3f8],RCX
00d522b4  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00d522bc  488b8424a8030000        MOV RAX,qword ptr [RSP + 0x3a8]
00d522c4  488d9c24e8030000        LEA RBX,[RSP + 0x3e8]
00d522cc  bf02000000              MOV EDI,0x2
00d522d1  4889f9                  MOV RCX,RDI
00d522d4  e86726d8ff              CALL 0x00ad4940
00d522d9  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d522e1  488b9c24f80d0000        MOV RBX,qword ptr [RSP + 0xdf8]
00d522e9  e832da6bff              CALL 0x0040fd20
00d522ee  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d522f6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d522fd  488d1d1e5f3a00          LEA RBX,[0x10f8222]
00d52304  488d3db5811e00          LEA RDI,[0xf3a4c0]
00d5230b  4889c6                  MOV RSI,RAX
00d5230e  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d52316  b90a000000              MOV ECX,0xa
00d5231b  ffd2                    CALL RDX
00d5231d  488b842428030000        MOV RAX,qword ptr [RSP + 0x328]
00d52325  488b9c2450020000        MOV RBX,qword ptr [RSP + 0x250]
00d5232d  e8eed96bff              CALL 0x0040fd20
00d52332  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d5233a  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d52341  488d1da66f3a00          LEA RBX,[0x10f92ee]
00d52348  488d3d71811e00          LEA RDI,[0xf3a4c0]
00d5234f  4889c6                  MOV RSI,RAX
00d52352  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d5235a  b90b000000              MOV ECX,0xb
00d5235f  90                      NOP
00d52360  ffd2                    CALL RDX
00d52362  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d5236a  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d52372  e8a98dfcff              CALL 0x00d1b120
00d52377  488b0d32005101          MOV RCX,qword ptr [0x022623b0]
00d5237e  0f1005bbfbda00          MOVUPS XMM0,xmmword ptr [0x01b01f40]
00d52385  0f11842480050000        MOVUPS xmmword ptr [RSP + 0x580],XMM0
00d5238d  0f1005bcfbda00          MOVUPS XMM0,xmmword ptr [0x01b01f50]
00d52394  0f11842490050000        MOVUPS xmmword ptr [RSP + 0x590],XMM0
00d5239c  0f1005bdfbda00          MOVUPS XMM0,xmmword ptr [0x01b01f60]
00d523a3  0f118424a0050000        MOVUPS xmmword ptr [RSP + 0x5a0],XMM0
00d523ab  0f1005befbda00          MOVUPS XMM0,xmmword ptr [0x01b01f70]
00d523b2  0f118424b0050000        MOVUPS xmmword ptr [RSP + 0x5b0],XMM0
00d523ba  488b9424f00d0000        MOV RDX,qword ptr [RSP + 0xdf0]
00d523c2  4889942488050000        MOV qword ptr [RSP + 0x588],RDX
00d523ca  488bb424f80d0000        MOV RSI,qword ptr [RSP + 0xdf8]
00d523d2  4889b42490050000        MOV qword ptr [RSP + 0x590],RSI
00d523da  48898424a8050000        MOV qword ptr [RSP + 0x5a8],RAX
00d523e2  48899c24b0050000        MOV qword ptr [RSP + 0x5b0],RBX
00d523ea  48c78424b805000000000000  MOV qword ptr [RSP + 0x5b8],0x0
00d523f6  f20f10842480050000      MOVSD XMM0,qword ptr [RSP + 0x580]
00d523ff  488bbc2488050000        MOV RDI,qword ptr [RSP + 0x588]
00d52407  4c8b842498050000        MOV R8,qword ptr [RSP + 0x598]
00d5240f  4c8b8c24a0050000        MOV R9,qword ptr [RSP + 0x5a0]
00d52417  4531d2                  XOR R10D,R10D
00d5241a  4989c3                  MOV R11,RAX
00d5241d  4889c8                  MOV RAX,RCX
00d52420  4989dc                  MOV R12,RBX
00d52423  4889fb                  MOV RBX,RDI
00d52426  4889f1                  MOV RCX,RSI
00d52429  4c89c7                  MOV RDI,R8
00d5242c  4c89ce                  MOV RSI,R9
00d5242f  4d89d8                  MOV R8,R11
00d52432  4d89e1                  MOV R9,R12
00d52435  e80675faff              CALL 0x00cf9940
00d5243a  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52442  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d5244a  e89163fcff              CALL 0x00d187e0
00d5244f  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00d52457  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d5245f  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52467  e8b452fcff              CALL 0x00d17720
00d5246c  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00d52474  48899c2418020000        MOV qword ptr [RSP + 0x218],RBX
00d5247c  0f1f4000                NOP dword ptr [RAX]
00d52480  e87b5e78ff              CALL 0x004d8300
00d52485  48898c2498030000        MOV qword ptr [RSP + 0x398],RCX
00d5248d  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00d52495  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00d5249d  48c78424d003000000000000  MOV qword ptr [RSP + 0x3d0],0x0
00d524a9  440f11bc24d8030000      MOVUPS xmmword ptr [RSP + 0x3d8],XMM15
00d524b2  488dbc24c0050000        LEA RDI,[RSP + 0x5c0]
00d524ba  488d7fd0                LEA RDI,[RDI + -0x30]
00d524be  6690                    NOP
00d524c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d524c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d524ca  e8c11e72ff              CALL 0x00474390
00d524cf  488b6d00                MOV RBP,qword ptr [RBP]
00d524d3  488d15e6130000          LEA RDX,[0xd538c0]
00d524da  48899424c0050000        MOV qword ptr [RSP + 0x5c0],RDX
00d524e2  488b942408020000        MOV RDX,qword ptr [RSP + 0x208]
00d524ea  48899424c8050000        MOV qword ptr [RSP + 0x5c8],RDX
00d524f2  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00d524fa  48899424d8050000        MOV qword ptr [RSP + 0x5d8],RDX
00d52502  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d5250a  48899424d0050000        MOV qword ptr [RSP + 0x5d0],RDX
00d52512  488b9424080e0000        MOV RDX,qword ptr [RSP + 0xe08]
00d5251a  48899424e8050000        MOV qword ptr [RSP + 0x5e8],RDX
00d52522  488b9424100e0000        MOV RDX,qword ptr [RSP + 0xe10]
00d5252a  48899424f0050000        MOV qword ptr [RSP + 0x5f0],RDX
00d52532  488b9424000e0000        MOV RDX,qword ptr [RSP + 0xe00]
00d5253a  48899424e0050000        MOV qword ptr [RSP + 0x5e0],RDX
00d52542  488b9424b0030000        MOV RDX,qword ptr [RSP + 0x3b0]
00d5254a  48899424f8050000        MOV qword ptr [RSP + 0x5f8],RDX
00d52552  488bb424e80d0000        MOV RSI,qword ptr [RSP + 0xde8]
00d5255a  4889b42400060000        MOV qword ptr [RSP + 0x600],RSI
00d52562  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00d5256a  4889bc2408060000        MOV qword ptr [RSP + 0x608],RDI
00d52572  31ff                    XOR EDI,EDI
00d52574  488d8424c0050000        LEA RAX,[RSP + 0x5c0]
00d5257c  488d1d5d9fda00          LEA RBX,[0x1afc4e0]
00d52583  488d0d36685401          LEA RCX,[0x2298dc0]
00d5258a  e8d1a3fdff              CALL 0x00d2c960
00d5258f  4885c0                  TEST RAX,RAX
00d52592  0f84da030000            JZ 0x00d52972
00d52598  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d525a0  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00d525a8  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d525ac  4889d8                  MOV RAX,RBX
00d525af  ffd1                    CALL RCX
00d525b1  48898424f0020000        MOV qword ptr [RSP + 0x2f0],RAX
00d525b9  48899c2410020000        MOV qword ptr [RSP + 0x210],RBX
00d525c1  b8ad010000              MOV EAX,0x1ad
00d525c6  e89540a6ff              CALL 0x007b6660
00d525cb  4889c1                  MOV RCX,RAX
00d525ce  4889df                  MOV RDI,RBX
00d525d1  488b8424f0020000        MOV RAX,qword ptr [RSP + 0x2f0]
00d525d9  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d525e1  e81a2c7cff              CALL 0x00515200
00d525e6  4885c0                  TEST RAX,RAX
00d525e9  0f8cf6010000            JL 0x00d527e5
00d525ef  440f11bc24c0030000      MOVUPS xmmword ptr [RSP + 0x3c0],XMM15
00d525f8  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d52600  488b9c24f80d0000        MOV RBX,qword ptr [RSP + 0xdf8]
00d52608  e813d76bff              CALL 0x0040fd20
00d5260d  488d0dac7e1e00          LEA RCX,[0xf3a4c0]
00d52614  48898c24c0030000        MOV qword ptr [RSP + 0x3c0],RCX
00d5261c  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00d52624  488d053c6d3a00          LEA RAX,[0x10f9367]
00d5262b  bb0b000000              MOV EBX,0xb
00d52630  bf01000000              MOV EDI,0x1
00d52635  4889fe                  MOV RSI,RDI
00d52638  488d8c24c0030000        LEA RCX,[RSP + 0x3c0]
00d52640  e87bdb7aff              CALL 0x005001c0
00d52645  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d5264d  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00d52655  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d5265d  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d52661  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d52669  ffd2                    CALL RDX
00d5266b  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00d52673  48899c24a8020000        MOV qword ptr [RSP + 0x2a8],RBX
00d5267b  488d059e9c1f00          LEA RAX,[0xf4c320]
00d52682  e8f9fc6bff              CALL 0x00412380
00d52687  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00d5268f  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d52697  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00d5269f  90                      NOP
00d526a0  e87bd66bff              CALL 0x0040fd20
00d526a5  488d0d147e1e00          LEA RCX,[0xf3a4c0]
00d526ac  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00d526b4  48890a                  MOV qword ptr [RDX],RCX
00d526b7  833d226f540100          CMP dword ptr [0x022995e0],0x0
00d526be  6690                    NOP
00d526c0  7410                    JZ 0x00d526d2
00d526c2  e8f91572ff              CALL 0x00473cc0
00d526c7  498903                  MOV qword ptr [R11],RAX
00d526ca  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d526ce  49897308                MOV qword ptr [R11 + 0x8],RSI
00d526d2  48894208                MOV qword ptr [RDX + 0x8],RAX
00d526d6  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00d526de  488b9c24a8020000        MOV RBX,qword ptr [RSP + 0x2a8]
00d526e6  e835d66bff              CALL 0x0040fd20
00d526eb  488d0dce7d1e00          LEA RCX,[0xf3a4c0]
00d526f2  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00d526fa  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d526fe  833ddb6e540100          CMP dword ptr [0x022995e0],0x0
00d52705  7410                    JZ 0x00d52717
00d52707  e8b41572ff              CALL 0x00473cc0
00d5270c  498903                  MOV qword ptr [R11],RAX
00d5270f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d52713  4d894308                MOV qword ptr [R11 + 0x8],R8
00d52717  48894218                MOV qword ptr [RDX + 0x18],RAX
00d5271b  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52723  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d5272b  4889d1                  MOV RCX,RDX
00d5272e  bf02000000              MOV EDI,0x2
00d52733  4889fe                  MOV RSI,RDI
00d52736  e86597fcff              CALL 0x00d1bea0
00d5273b  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00d52743  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d52747  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d5274f  ffd2                    CALL RDX
00d52751  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d52759  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00d52761  e8ba5ad0ff              CALL 0x00a58220
00d52766  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00d5276e  488d050b342b00          LEA RAX,[0x1005b80]
00d52775  e806fc6bff              CALL 0x00412380
00d5277a  488b942438020000        MOV RDX,qword ptr [RSP + 0x238]
00d52782  48895008                MOV qword ptr [RAX + 0x8],RDX
00d52786  833d536e540100          CMP dword ptr [0x022995e0],0x0
00d5278d  7513                    JNZ 0x00d527a2
00d5278f  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00d52797  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d5279f  90                      NOP
00d527a0  eb1c                    JMP 0x00d527be
00d527a2  e8191572ff              CALL 0x00473cc0
00d527a7  488b942418030000        MOV RDX,qword ptr [RSP + 0x318]
00d527af  498913                  MOV qword ptr [R11],RDX
00d527b2  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d527ba  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d527be  488910                  MOV qword ptr [RAX],RDX
00d527c1  4c894810                MOV qword ptr [RAX + 0x10],R9
00d527c5  31db                    XOR EBX,EBX
00d527c7  4889d9                  MOV RCX,RBX
00d527ca  488d3d4f3dda00          LEA RDI,[0x1af6520]
00d527d1  4889c6                  MOV RSI,RAX
00d527d4  41b89f270000            MOV R8D,0x279f
00d527da  31c0                    XOR EAX,EAX
00d527dc  4881c4c80d0000          ADD RSP,0xdc8
00d527e3  5d                      POP RBP
00d527e4  c3                      RET
00d527e5  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d527ed  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d527f1  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d527f9  ffd2                    CALL RDX
00d527fb  488d0d86b63a00          LEA RCX,[0x10fde88]
00d52802  bf10000000              MOV EDI,0x10
00d52807  e8f4297cff              CALL 0x00515200
00d5280c  4885c0                  TEST RAX,RAX
00d5280f  0f8db4000000            JGE 0x00d528c9
00d52815  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d5281d  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d52821  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d52829  ffd2                    CALL RDX
00d5282b  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d52833  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00d5283b  488d05de9a1f00          LEA RAX,[0xf4c320]
00d52842  e839fb6bff              CALL 0x00412380
00d52847  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d5284f  488d0d6a7c1e00          LEA RCX,[0xf3a4c0]
00d52856  488908                  MOV qword ptr [RAX],RCX
00d52859  488d15f01ada00          LEA RDX,[0x1af4350]
00d52860  48895008                MOV qword ptr [RAX + 0x8],RDX
00d52864  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d5286c  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00d52874  e8a7d46bff              CALL 0x0040fd20
00d52879  488d0d407c1e00          LEA RCX,[0xf3a4c0]
00d52880  488b942478030000        MOV RDX,qword ptr [RSP + 0x378]
00d52888  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d5288c  833d4d6d540100          CMP dword ptr [0x022995e0],0x0
00d52893  7410                    JZ 0x00d528a5
00d52895  e8261472ff              CALL 0x00473cc0
00d5289a  498903                  MOV qword ptr [R11],RAX
00d5289d  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d528a1  4d894308                MOV qword ptr [R11 + 0x8],R8
00d528a5  48894218                MOV qword ptr [RDX + 0x18],RAX
00d528a9  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d528b1  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d528b9  4889d1                  MOV RCX,RDX
00d528bc  bf02000000              MOV EDI,0x2
00d528c1  4889fe                  MOV RSI,RDI
00d528c4  e8d795fcff              CALL 0x00d1bea0
00d528c9  488b8c2458020000        MOV RCX,qword ptr [RSP + 0x258]
00d528d1  488b4918                MOV RCX,qword ptr [RCX + 0x18]
00d528d5  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d528dd  ffd1                    CALL RCX
00d528df  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00d528e7  4889842410030000        MOV qword ptr [RSP + 0x310],RAX
00d528ef  e82c59d0ff              CALL 0x00a58220
00d528f4  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00d528fc  488d057d322b00          LEA RAX,[0x1005b80]
00d52903  e878fa6bff              CALL 0x00412380
00d52908  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d52910  48894808                MOV qword ptr [RAX + 0x8],RCX
00d52914  833dc56c540100          CMP dword ptr [0x022995e0],0x0
00d5291b  7512                    JNZ 0x00d5292f
00d5291d  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d52925  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d5292d  eb1c                    JMP 0x00d5294b
00d5292f  e88c1372ff              CALL 0x00473cc0
00d52934  488b942410030000        MOV RDX,qword ptr [RSP + 0x310]
00d5293c  498913                  MOV qword ptr [R11],RDX
00d5293f  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d52947  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d5294b  488910                  MOV qword ptr [RAX],RDX
00d5294e  4c894810                MOV qword ptr [RAX + 0x10],R9
00d52952  31db                    XOR EBX,EBX
00d52954  4889d9                  MOV RCX,RBX
00d52957  488d3dc23bda00          LEA RDI,[0x1af6520]
00d5295e  4889c6                  MOV RSI,RAX
00d52961  41b89d270000            MOV R8D,0x279d
00d52967  31c0                    XOR EAX,EAX
00d52969  4881c4c80d0000          ADD RSP,0xdc8
00d52970  5d                      POP RBP
00d52971  c3                      RET
00d52972  e8895978ff              CALL 0x004d8300
00d52977  488bbc24b8020000        MOV RDI,qword ptr [RSP + 0x2b8]
00d5297f  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00d52987  4c8b842498030000        MOV R8,qword ptr [RSP + 0x398]
00d5298f  e8ac5278ff              CALL 0x004d7c40
00d52994  4889c1                  MOV RCX,RAX
00d52997  48c1f83f                SAR RAX,0x3f
00d5299b  4889c2                  MOV RDX,RAX
00d5299e  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d529a8  4889d3                  MOV RBX,RDX
00d529ab  48f7e9                  IMUL RCX
00d529ae  48c1fa12                SAR RDX,0x12
00d529b2  4829da                  SUB RDX,RBX
00d529b5  4889d0                  MOV RAX,RDX
00d529b8  e8e3d26bff              CALL 0x0040fca0
00d529bd  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d529c5  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d529cc  488d1d3b583a00          LEA RBX,[0x10f820e]
00d529d3  488d3d267d1e00          LEA RDI,[0xf3a700]
00d529da  4889c6                  MOV RSI,RAX
00d529dd  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d529e5  b90a000000              MOV ECX,0xa
00d529ea  ffd2                    CALL RDX
00d529ec  e80f5978ff              CALL 0x004d8300
00d529f1  488bbc24b8020000        MOV RDI,qword ptr [RSP + 0x2b8]
00d529f9  488bb424b0020000        MOV RSI,qword ptr [RSP + 0x2b0]
00d52a01  4c8b842498030000        MOV R8,qword ptr [RSP + 0x398]
00d52a09  e8325278ff              CALL 0x004d7c40
00d52a0e  488b0d9bf95001          MOV RCX,qword ptr [0x022623b0]
00d52a15  440f11bc2408040000      MOVUPS xmmword ptr [RSP + 0x408],XMM15
00d52a1e  440f11bc2410040000      MOVUPS xmmword ptr [RSP + 0x410],XMM15
00d52a27  440f11bc2420040000      MOVUPS xmmword ptr [RSP + 0x420],XMM15
00d52a30  440f11bc2430040000      MOVUPS xmmword ptr [RSP + 0x430],XMM15
00d52a39  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00d52a41  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d52a49  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00d52a51  488b9424f80d0000        MOV RDX,qword ptr [RSP + 0xdf8]
00d52a59  4889942418040000        MOV qword ptr [RSP + 0x418],RDX
00d52a61  488d3539983a00          LEA RSI,[0x10fc2a1]
00d52a68  4889b42420040000        MOV qword ptr [RSP + 0x420],RSI
00d52a70  48c78424280400000e000000  MOV qword ptr [RSP + 0x428],0xe
00d52a7c  4c8b8c2450030000        MOV R9,qword ptr [RSP + 0x350]
00d52a84  4c898c2430040000        MOV qword ptr [RSP + 0x430],R9
00d52a8c  4c8b942490020000        MOV R10,qword ptr [RSP + 0x290]
00d52a94  4c89942438040000        MOV qword ptr [RSP + 0x438],R10
00d52a9c  488b9c2408040000        MOV RBX,qword ptr [RSP + 0x408]
00d52aa4  488bbc2410040000        MOV RDI,qword ptr [RSP + 0x410]
00d52aac  4c8b842418040000        MOV R8,qword ptr [RSP + 0x418]
00d52ab4  4889c8                  MOV RAX,RCX
00d52ab7  4889f9                  MOV RCX,RDI
00d52aba  4c89c7                  MOV RDI,R8
00d52abd  41b80e000000            MOV R8D,0xe
00d52ac3  e89871faff              CALL 0x00cf9c60
00d52ac8  488d0551763100          LEA RAX,[0x106a120]
00d52acf  e8acf86bff              CALL 0x00412380
00d52ad4  48898424b8030000        MOV qword ptr [RSP + 0x3b8],RAX
00d52adc  488b8c24d0030000        MOV RCX,qword ptr [RSP + 0x3d0]
00d52ae4  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00d52aec  488b9424e0030000        MOV RDX,qword ptr [RSP + 0x3e0]
00d52af4  488d3d65a91c00          LEA RDI,[0xf1d460]
00d52afb  4889c6                  MOV RSI,RAX
00d52afe  4889c8                  MOV RAX,RCX
00d52b01  4889d1                  MOV RCX,RDX
00d52b04  e8f7887cff              CALL 0x0051b400
00d52b09  4885c0                  TEST RAX,RAX
00d52b0c  0f8513010000            JNZ 0x00d52c25
00d52b12  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d52b1a  4c8b5a30                MOV R11,qword ptr [RDX + 0x30]
00d52b1e  6690                    NOP
00d52b20  4c395a58                CMP qword ptr [RDX + 0x58],R11
00d52b24  7e04                    JLE 0x00d52b2a
00d52b26  4c895a58                MOV qword ptr [RDX + 0x58],R11
00d52b2a  48837a0800              CMP qword ptr [RDX + 0x8],0x0
00d52b2f  0f85d1000000            JNZ 0x00d52c06
00d52b35  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52b3d  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d52b45  e87649fcff              CALL 0x00d174c0
00d52b4a  84c0                    TEST AL,AL
00d52b4c  740d                    JZ 0x00d52b5b
00d52b4e  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d52b56  e9ab000000              JMP 0x00d52c06
00d52b5b  488b054ef85001          MOV RAX,qword ptr [0x022623b0]
00d52b62  90                      NOP
00d52b63  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d52b6c  440f11bc2450050000      MOVUPS xmmword ptr [RSP + 0x550],XMM15
00d52b75  440f11bc2460050000      MOVUPS xmmword ptr [RSP + 0x560],XMM15
00d52b7e  440f11bc2470050000      MOVUPS xmmword ptr [RSP + 0x570],XMM15
00d52b87  f20f100de9e2d900        MOVSD XMM1,qword ptr [0x01af0e78]
00d52b8f  f20f118c2440050000      MOVSD qword ptr [RSP + 0x540],XMM1
00d52b98  488b9c24f00d0000        MOV RBX,qword ptr [RSP + 0xdf0]
00d52ba0  48899c2448050000        MOV qword ptr [RSP + 0x548],RBX
00d52ba8  488b8c24f80d0000        MOV RCX,qword ptr [RSP + 0xdf8]
00d52bb0  48898c2450050000        MOV qword ptr [RSP + 0x550],RCX
00d52bb8  488d3d79883a00          LEA RDI,[0x10fb438]
00d52bbf  4889bc2458050000        MOV qword ptr [RSP + 0x558],RDI
00d52bc7  48c78424600500000d000000  MOV qword ptr [RSP + 0x560],0xd
00d52bd3  f20f10842440050000      MOVSD XMM0,qword ptr [RSP + 0x540]
00d52bdc  4c8b842468050000        MOV R8,qword ptr [RSP + 0x568]
00d52be4  4c8b8c2470050000        MOV R9,qword ptr [RSP + 0x570]
00d52bec  4c8b942478050000        MOV R10,qword ptr [RSP + 0x578]
00d52bf4  be0d000000              MOV ESI,0xd
00d52bf9  e8426dfaff              CALL 0x00cf9940
00d52bfe  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d52c06  4c8b1a                  MOV R11,qword ptr [RDX]
00d52c09  4c8b6208                MOV R12,qword ptr [RDX + 0x8]
00d52c0d  4c89a424c0020000        MOV qword ptr [RSP + 0x2c0],R12
00d52c15  31c0                    XOR EAX,EAX
00d52c17  31c9                    XOR ECX,ECX
00d52c19  31db                    XOR EBX,EBX
00d52c1b  31f6                    XOR ESI,ESI
00d52c1d  0f1f00                  NOP dword ptr [RAX]
00d52c20  e902020000              JMP 0x00d52e27
00d52c25  48899c2430030000        MOV qword ptr [RSP + 0x330],RBX
00d52c2d  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d52c35  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d52c39  4889d8                  MOV RAX,RBX
00d52c3c  ffd1                    CALL RCX
00d52c3e  48898424a0030000        MOV qword ptr [RSP + 0x3a0],RAX
00d52c46  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00d52c4e  488d052bc81f00          LEA RAX,[0xf4f480]
00d52c55  e826f76bff              CALL 0x00412380
00d52c5a  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00d52c62  488d0d57781e00          LEA RCX,[0xf3a4c0]
00d52c69  488908                  MOV qword ptr [RAX],RCX
00d52c6c  488d15ed16da00          LEA RDX,[0x1af4360]
00d52c73  48895008                MOV qword ptr [RAX + 0x8],RDX
00d52c77  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d52c7f  488b8424a0030000        MOV RAX,qword ptr [RSP + 0x3a0]
00d52c87  e894d06bff              CALL 0x0040fd20
00d52c8c  488d0d2d781e00          LEA RCX,[0xf3a4c0]
00d52c93  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00d52c9b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d52c9f  833d3a69540100          CMP dword ptr [0x022995e0],0x0
00d52ca6  7410                    JZ 0x00d52cb8
00d52ca8  e8131072ff              CALL 0x00473cc0
00d52cad  498903                  MOV qword ptr [R11],RAX
00d52cb0  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d52cb4  49897308                MOV qword ptr [R11 + 0x8],RSI
00d52cb8  48894218                MOV qword ptr [RDX + 0x18],RAX
00d52cbc  488b9c24d0030000        MOV RBX,qword ptr [RSP + 0x3d0]
00d52cc4  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00d52ccc  31c0                    XOR EAX,EAX
00d52cce  e82d6b70ff              CALL 0x00459800
00d52cd3  e848d06bff              CALL 0x0040fd20
00d52cd8  488d15e1771e00          LEA RDX,[0xf3a4c0]
00d52cdf  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00d52ce7  48895120                MOV qword ptr [RCX + 0x20],RDX
00d52ceb  833dee68540100          CMP dword ptr [0x022995e0],0x0
00d52cf2  7410                    JZ 0x00d52d04
00d52cf4  e8c70f72ff              CALL 0x00473cc0
00d52cf9  498903                  MOV qword ptr [R11],RAX
00d52cfc  488b5128                MOV RDX,qword ptr [RCX + 0x28]
00d52d00  49895308                MOV qword ptr [R11 + 0x8],RDX
00d52d04  48894128                MOV qword ptr [RCX + 0x28],RAX
00d52d08  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d52d10  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d52d18  bf03000000              MOV EDI,0x3
00d52d1d  4889fe                  MOV RSI,RDI
00d52d20  e87b91fcff              CALL 0x00d1bea0
00d52d25  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00d52d2d  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d52d31  488b842430030000        MOV RAX,qword ptr [RSP + 0x330]
00d52d39  ffd2                    CALL RDX
00d52d3b  48899c2428020000        MOV qword ptr [RSP + 0x228],RBX
00d52d43  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00d52d4b  e8d054d0ff              CALL 0x00a58220
00d52d50  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00d52d58  488d05212e2b00          LEA RAX,[0x1005b80]
00d52d5f  90                      NOP
00d52d60  e81bf66bff              CALL 0x00412380
00d52d65  488b942428020000        MOV RDX,qword ptr [RSP + 0x228]
00d52d6d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d52d71  833d6868540100          CMP dword ptr [0x022995e0],0x0
00d52d78  7512                    JNZ 0x00d52d8c
00d52d7a  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d52d82  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d52d8a  eb1c                    JMP 0x00d52da8
00d52d8c  e82f0f72ff              CALL 0x00473cc0
00d52d91  488b942408030000        MOV RDX,qword ptr [RSP + 0x308]
00d52d99  498913                  MOV qword ptr [R11],RDX
00d52d9c  4c8b8c2480030000        MOV R9,qword ptr [RSP + 0x380]
00d52da4  4d894b08                MOV qword ptr [R11 + 0x8],R9
00d52da8  488910                  MOV qword ptr [RAX],RDX
00d52dab  4c894810                MOV qword ptr [RAX + 0x10],R9
00d52daf  31db                    XOR EBX,EBX
00d52db1  4889d9                  MOV RCX,RBX
00d52db4  488d3d6537da00          LEA RDI,[0x1af6520]
00d52dbb  4889c6                  MOV RSI,RAX
00d52dbe  41b89e270000            MOV R8D,0x279e
00d52dc4  31c0                    XOR EAX,EAX
00d52dc6  4881c4c80d0000          ADD RSP,0xdc8
00d52dcd  5d                      POP RBP
00d52dce  c3                      RET
00d52dcf  4889c7                  MOV RDI,RAX
00d52dd2  4889de                  MOV RSI,RBX
00d52dd5  4989c8                  MOV R8,RCX
00d52dd8  31c0                    XOR EAX,EAX
00d52dda  31db                    XOR EBX,EBX
00d52ddc  4889d9                  MOV RCX,RBX
00d52ddf  4881c4c80d0000          ADD RSP,0xdc8
00d52de6  5d                      POP RBP
00d52de7  c3                      RET
00d52de8  4c8b9c2468030000        MOV R11,qword ptr [RSP + 0x368]
00d52df0  4983c310                ADD R11,0x10
00d52df4  488b8424a8020000        MOV RAX,qword ptr [RSP + 0x2a8]
00d52dfc  48ffc0                  INC RAX
00d52dff  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d52e07  4c8ba424c0020000        MOV R12,qword ptr [RSP + 0x2c0]
00d52e0f  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d52e17  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d52e1f  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d52e27  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d52e2f  48899c2448030000        MOV qword ptr [RSP + 0x348],RBX
00d52e37  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d52e40  4c39e0                  CMP RAX,R12
00d52e43  0f8deb020000            JGE 0x00d53134
00d52e49  48898424a8020000        MOV qword ptr [RSP + 0x2a8],RAX
00d52e51  4c899c2468030000        MOV qword ptr [RSP + 0x368],R11
00d52e59  498b5b08                MOV RBX,qword ptr [R11 + 0x8]
00d52e5d  48899c2400020000        MOV qword ptr [RSP + 0x200],RBX
00d52e65  498b03                  MOV RAX,qword ptr [R11]
00d52e68  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00d52e70  488dbc2410060000        LEA RDI,[RSP + 0x610]
00d52e78  488d7fd0                LEA RDI,[RDI + -0x30]
00d52e7c  0f1f4000                NOP dword ptr [RAX]
00d52e80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d52e85  488d6c24f0              LEA RBP,[RSP + -0x10]
00d52e8a  e8ea1472ff              CALL 0x00474379
00d52e8f  488b6d00                MOV RBP,qword ptr [RBP]
00d52e93  488d4e01                LEA RCX,[RSI + 0x1]
00d52e97  48898c24a0020000        MOV qword ptr [RSP + 0x2a0],RCX
00d52e9f  488d1558413a00          LEA RDX,[0x10f6ffe]
00d52ea6  4889942410060000        MOV qword ptr [RSP + 0x610],RDX
00d52eae  48c784241806000009000000  MOV qword ptr [RSP + 0x618],0x9
00d52eba  e861ce6bff              CALL 0x0040fd20
00d52ebf  488d0dfa751e00          LEA RCX,[0xf3a4c0]
00d52ec6  48898c2420060000        MOV qword ptr [RSP + 0x620],RCX
00d52ece  4889842428060000        MOV qword ptr [RSP + 0x628],RAX
00d52ed6  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00d52ede  488b9c24a0020000        MOV RBX,qword ptr [RSP + 0x2a0]
00d52ee6  4839da                  CMP RDX,RBX
00d52ee9  720d                    JC 0x00d52ef8
00d52eeb  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00d52ef3  4889d1                  MOV RCX,RDX
00d52ef6  eb1c                    JMP 0x00d52f14
00d52ef8  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00d52f00  4889d1                  MOV RCX,RDX
00d52f03  bf01000000              MOV EDI,0x1
00d52f08  488d3511f42e00          LEA RSI,[0x1042320]
00d52f0f  e8cc2770ff              CALL 0x004556e0
00d52f14  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00d52f1c  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00d52f24  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d52f2c  488d14db                LEA RDX,[RBX + RBX*0x8]
00d52f30  48c1e204                SHL RDX,0x4
00d52f34  488d3c02                LEA RDI,[RDX + RAX*0x1]
00d52f38  488dbf70ffffff          LEA RDI,[RDI + -0x90]
00d52f3f  833d9a66540100          CMP dword ptr [0x022995e0],0x0
00d52f46  743f                    JZ 0x00d52f87
00d52f48  4889bc2460030000        MOV qword ptr [RSP + 0x360],RDI
00d52f50  488d05c9f32e00          LEA RAX,[0x1042320]
00d52f57  4889fb                  MOV RBX,RDI
00d52f5a  488d8c2410060000        LEA RCX,[RSP + 0x610]
00d52f62  e8b95b6cff              CALL 0x00418b20
00d52f67  488b842448030000        MOV RAX,qword ptr [RSP + 0x348]
00d52f6f  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d52f77  488b9c2480020000        MOV RBX,qword ptr [RSP + 0x280]
00d52f7f  488bbc2460030000        MOV RDI,qword ptr [RSP + 0x360]
00d52f87  488db42410060000        LEA RSI,[RSP + 0x610]
00d52f8f  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d52f98  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d52fa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d52fa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d52faa  e8131772ff              CALL 0x004746c2
00d52faf  488b6d00                MOV RBP,qword ptr [RBP]
00d52fb3  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d52fbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d52fc0  4885d2                  TEST RDX,RDX
00d52fc3  0f85ab000000            JNZ 0x00d53074
00d52fc9  488b05e0f35001          MOV RAX,qword ptr [0x022623b0]
00d52fd0  90                      NOP
00d52fd1  440f11bc2400050000      MOVUPS xmmword ptr [RSP + 0x500],XMM15
00d52fda  440f11bc2410050000      MOVUPS xmmword ptr [RSP + 0x510],XMM15
00d52fe3  440f11bc2420050000      MOVUPS xmmword ptr [RSP + 0x520],XMM15
00d52fec  440f11bc2430050000      MOVUPS xmmword ptr [RSP + 0x530],XMM15
00d52ff5  f20f100d7bded900        MOVSD XMM1,qword ptr [0x01af0e78]
00d52ffd  f20f118c2400050000      MOVSD qword ptr [RSP + 0x500],XMM1
00d53006  488b9c24f00d0000        MOV RBX,qword ptr [RSP + 0xdf0]
00d5300e  48899c2408050000        MOV qword ptr [RSP + 0x508],RBX
00d53016  488b8c24f80d0000        MOV RCX,qword ptr [RSP + 0xdf8]
00d5301e  48898c2410050000        MOV qword ptr [RSP + 0x510],RCX
00d53026  488d3d0b843a00          LEA RDI,[0x10fb438]
00d5302d  4889bc2418050000        MOV qword ptr [RSP + 0x518],RDI
00d53035  48c78424200500000d000000  MOV qword ptr [RSP + 0x520],0xd
00d53041  f20f10842400050000      MOVSD XMM0,qword ptr [RSP + 0x500]
00d5304a  4c8b842428050000        MOV R8,qword ptr [RSP + 0x528]
00d53052  4c8b8c2430050000        MOV R9,qword ptr [RSP + 0x530]
00d5305a  4c8b942438050000        MOV R10,qword ptr [RSP + 0x538]
00d53062  be0d000000              MOV ESI,0xd
00d53067  e8d468faff              CALL 0x00cf9940
00d5306c  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00d53074  488b8424e8020000        MOV RAX,qword ptr [RSP + 0x2e8]
00d5307c  4889d3                  MOV RBX,RDX
00d5307f  90                      NOP
00d53080  e81b2773ff              CALL 0x004857a0
00d53085  84c0                    TEST AL,AL
00d53087  0f855bfdffff            JNZ 0x00d52de8
00d5308d  488b051cf35001          MOV RAX,qword ptr [0x022623b0]
00d53094  440f11bc24c0040000      MOVUPS xmmword ptr [RSP + 0x4c0],XMM15
00d5309d  440f11bc24d0040000      MOVUPS xmmword ptr [RSP + 0x4d0],XMM15
00d530a6  440f11bc24e0040000      MOVUPS xmmword ptr [RSP + 0x4e0],XMM15
00d530af  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00d530b8  f20f100db8ddd900        MOVSD XMM1,qword ptr [0x01af0e78]
00d530c0  f20f118c24c0040000      MOVSD qword ptr [RSP + 0x4c0],XMM1
00d530c9  488b9c24f00d0000        MOV RBX,qword ptr [RSP + 0xdf0]
00d530d1  48899c24c8040000        MOV qword ptr [RSP + 0x4c8],RBX
00d530d9  488b8c24f80d0000        MOV RCX,qword ptr [RSP + 0xdf8]
00d530e1  48898c24d0040000        MOV qword ptr [RSP + 0x4d0],RCX
00d530e9  488d3d3b833a00          LEA RDI,[0x10fb42b]
00d530f0  4889bc24d8040000        MOV qword ptr [RSP + 0x4d8],RDI
00d530f8  48c78424e00400000d000000  MOV qword ptr [RSP + 0x4e0],0xd
00d53104  f20f108424c0040000      MOVSD XMM0,qword ptr [RSP + 0x4c0]
00d5310d  4c8b8424e8040000        MOV R8,qword ptr [RSP + 0x4e8]
00d53115  4c8b8c24f0040000        MOV R9,qword ptr [RSP + 0x4f0]
00d5311d  4c8b9424f8040000        MOV R10,qword ptr [RSP + 0x4f8]
00d53125  be0d000000              MOV ESI,0xd
00d5312a  e81168faff              CALL 0x00cf9940
00d5312f  e9b4fcffff              JMP 0x00d52de8
00d53134  4889b42480020000        MOV qword ptr [RSP + 0x280],RSI
00d5313c  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d53144  4983fb13                CMP R11,0x13
00d53148  7d04                    JGE 0x00d5314e
00d5314a  31c0                    XOR EAX,EAX
00d5314c  eb41                    JMP 0x00d5318f
00d5314e  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d53156  488d1df1ed3a00          LEA RBX,[0x1101f4e]
00d5315d  b913000000              MOV ECX,0x13
00d53162  e819466bff              CALL 0x00407780
00d53167  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d5316f  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d53177  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d5317f  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d53187  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d5318f  84c0                    TEST AL,AL
00d53191  7407                    JZ 0x00d5319a
00d53193  b801000000              MOV EAX,0x1
00d53198  eb53                    JMP 0x00d531ed
00d5319a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d531a0  4983fb15                CMP R11,0x15
00d531a4  7d04                    JGE 0x00d531aa
00d531a6  31c0                    XOR EAX,EAX
00d531a8  eb43                    JMP 0x00d531ed
00d531aa  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d531b2  488d1db2183b00          LEA RBX,[0x1104a6b]
00d531b9  b915000000              MOV ECX,0x15
00d531be  6690                    NOP
00d531c0  e8bb456bff              CALL 0x00407780
00d531c5  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d531cd  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d531d5  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d531dd  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d531e5  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d531ed  84c0                    TEST AL,AL
00d531ef  7407                    JZ 0x00d531f8
00d531f1  b801000000              MOV EAX,0x1
00d531f6  eb4b                    JMP 0x00d53243
00d531f8  4983fb16                CMP R11,0x16
00d531fc  7d04                    JGE 0x00d53202
00d531fe  31c0                    XOR EAX,EAX
00d53200  eb41                    JMP 0x00d53243
00d53202  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d5320a  488d1d852a3b00          LEA RBX,[0x1105c96]
00d53211  b916000000              MOV ECX,0x16
00d53216  e865456bff              CALL 0x00407780
00d5321b  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d53223  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d5322b  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d53233  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d5323b  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d53243  84c0                    TEST AL,AL
00d53245  7407                    JZ 0x00d5324e
00d53247  b801000000              MOV EAX,0x1
00d5324c  eb4b                    JMP 0x00d53299
00d5324e  4983fb13                CMP R11,0x13
00d53252  7d04                    JGE 0x00d53258
00d53254  31c0                    XOR EAX,EAX
00d53256  eb41                    JMP 0x00d53299
00d53258  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d53260  488d1d96f53a00          LEA RBX,[0x11027fd]
00d53267  b913000000              MOV ECX,0x13
00d5326c  e80f456bff              CALL 0x00407780
00d53271  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d53279  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d53281  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d53289  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d53291  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d53299  84c0                    TEST AL,AL
00d5329b  7407                    JZ 0x00d532a4
00d5329d  b801000000              MOV EAX,0x1
00d532a2  eb4b                    JMP 0x00d532ef
00d532a4  4983fb13                CMP R11,0x13
00d532a8  7d04                    JGE 0x00d532ae
00d532aa  31c0                    XOR EAX,EAX
00d532ac  eb41                    JMP 0x00d532ef
00d532ae  488b8424f00d0000        MOV RAX,qword ptr [RSP + 0xdf0]
00d532b6  488d1d53f53a00          LEA RBX,[0x1102810]
00d532bd  b913000000              MOV ECX,0x13
00d532c2  e8b9446bff              CALL 0x00407780
00d532c7  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d532cf  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d532d7  488b9c2448030000        MOV RBX,qword ptr [RSP + 0x348]
00d532df  488bb42480020000        MOV RSI,qword ptr [RSP + 0x280]
00d532e7  4c8b9c24f80d0000        MOV R11,qword ptr [RSP + 0xdf8]
00d532ef  84c0                    TEST AL,AL
00d532f1  7428                    JZ 0x00d5331b
00d532f3  4c8b6240                MOV R12,qword ptr [RDX + 0x40]
00d532f7  4d85e4                  TEST R12,R12
00d532fa  7417                    JZ 0x00d53313
00d532fc  4c8b6a48                MOV R13,qword ptr [RDX + 0x48]
00d53300  4d85ed                  TEST R13,R13
00d53303  7406                    JZ 0x00d5330b
00d53305  488b4a50                MOV RCX,qword ptr [RDX + 0x50]
00d53309  eb16                    JMP 0x00d53321
00d5330b  4989f5                  MOV R13,RSI
00d5330e  4989dc                  MOV R12,RBX
00d53311  eb0e                    JMP 0x00d53321
00d53313  4989f5                  MOV R13,RSI
00d53316  4989dc                  MOV R12,RBX
00d53319  eb06                    JMP 0x00d53321
00d5331b  4989f5                  MOV R13,RSI
00d5331e  4989dc                  MOV R12,RBX
00d53321  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d53329  4c89ac2480020000        MOV qword ptr [RSP + 0x280],R13
00d53331  4c89a42448030000        MOV qword ptr [RSP + 0x348],R12
00d53339  4c8b7a30                MOV R15,qword ptr [RDX + 0x30]
00d5333d  488b056cf05001          MOV RAX,qword ptr [0x022623b0]
00d53344  0f57c9                  XORPS XMM1,XMM1
00d53347  f2490f2acf              CVTSI2SD XMM1,R15
00d5334c  0f1015adebda00          MOVUPS XMM2,xmmword ptr [0x01b01f00]
00d53353  0f11942480040000        MOVUPS xmmword ptr [RSP + 0x480],XMM2
00d5335b  0f1015aeebda00          MOVUPS XMM2,xmmword ptr [0x01b01f10]
00d53362  0f11942490040000        MOVUPS xmmword ptr [RSP + 0x490],XMM2
00d5336a  0f1015afebda00          MOVUPS XMM2,xmmword ptr [0x01b01f20]
00d53371  0f119424a0040000        MOVUPS xmmword ptr [RSP + 0x4a0],XMM2
00d53379  0f1015b0ebda00          MOVUPS XMM2,xmmword ptr [0x01b01f30]
00d53380  0f119424b0040000        MOVUPS xmmword ptr [RSP + 0x4b0],XMM2
00d53388  f20f118c2480040000      MOVSD qword ptr [RSP + 0x480],XMM1
00d53391  4c8bbc24f00d0000        MOV R15,qword ptr [RSP + 0xdf0]
00d53399  4c89bc2488040000        MOV qword ptr [RSP + 0x488],R15
00d533a1  4c899c2490040000        MOV qword ptr [RSP + 0x490],R11
00d533a9  4c8b842450030000        MOV R8,qword ptr [RSP + 0x350]
00d533b1  4c898424a8040000        MOV qword ptr [RSP + 0x4a8],R8
00d533b9  4c8b8c2490020000        MOV R9,qword ptr [RSP + 0x290]
00d533c1  4c898c24b0040000        MOV qword ptr [RSP + 0x4b0],R9
00d533c9  48c78424b804000001000000  MOV qword ptr [RSP + 0x4b8],0x1
00d533d5  f20f10842480040000      MOVSD XMM0,qword ptr [RSP + 0x480]
00d533de  488b9c2488040000        MOV RBX,qword ptr [RSP + 0x488]
00d533e6  488bbc2498040000        MOV RDI,qword ptr [RSP + 0x498]
00d533ee  488bb424a0040000        MOV RSI,qword ptr [RSP + 0x4a0]
00d533f6  41ba01000000            MOV R10D,0x1
00d533fc  4c89d9                  MOV RCX,R11
00d533ff  90                      NOP
00d53400  e83b65faff              CALL 0x00cf9940
00d53405  488b9424b8030000        MOV RDX,qword ptr [RSP + 0x3b8]
00d5340d  4c8b5a38                MOV R11,qword ptr [RDX + 0x38]
00d53411  488b0598ef5001          MOV RAX,qword ptr [0x022623b0]
00d53418  0f57c9                  XORPS XMM1,XMM1
00d5341b  f2490f2acb              CVTSI2SD XMM1,R11
00d53420  0f1015d9eada00          MOVUPS XMM2,xmmword ptr [0x01b01f00]
00d53427  0f11942440040000        MOVUPS xmmword ptr [RSP + 0x440],XMM2
00d5342f  0f1015daeada00          MOVUPS XMM2,xmmword ptr [0x01b01f10]
00d53436  0f11942450040000        MOVUPS xmmword ptr [RSP + 0x450],XMM2
00d5343e  0f1015dbeada00          MOVUPS XMM2,xmmword ptr [0x01b01f20]
00d53445  0f11942460040000        MOVUPS xmmword ptr [RSP + 0x460],XMM2
00d5344d  0f1015dceada00          MOVUPS XMM2,xmmword ptr [0x01b01f30]
00d53454  0f11942470040000        MOVUPS xmmword ptr [RSP + 0x470],XMM2
00d5345c  f20f118c2440040000      MOVSD qword ptr [RSP + 0x440],XMM1
00d53465  4c8b9c24f00d0000        MOV R11,qword ptr [RSP + 0xdf0]
00d5346d  4c899c2448040000        MOV qword ptr [RSP + 0x448],R11
00d53475  488b8c24f80d0000        MOV RCX,qword ptr [RSP + 0xdf8]
00d5347d  48898c2450040000        MOV qword ptr [RSP + 0x450],RCX
00d53485  4c8b842450030000        MOV R8,qword ptr [RSP + 0x350]
00d5348d  4c89842468040000        MOV qword ptr [RSP + 0x468],R8
00d53495  4c8b8c2490020000        MOV R9,qword ptr [RSP + 0x290]
00d5349d  4c898c2470040000        MOV qword ptr [RSP + 0x470],R9
00d534a5  48c784247804000000000000  MOV qword ptr [RSP + 0x478],0x0
00d534b1  f20f10842440040000      MOVSD XMM0,qword ptr [RSP + 0x440]
00d534ba  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00d534c2  488bbc2458040000        MOV RDI,qword ptr [RSP + 0x458]
00d534ca  488bb42460040000        MOV RSI,qword ptr [RSP + 0x460]
00d534d2  4531d2                  XOR R10D,R10D
00d534d5  e86664faff              CALL 0x00cf9940
00d534da  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d534e2  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d534ea  e8f148fcff              CALL 0x00d17de0
00d534ef  4885db                  TEST RBX,RBX
00d534f2  7508                    JNZ 0x00d534fc
00d534f4  31c9                    XOR ECX,ECX
00d534f6  31db                    XOR EBX,EBX
00d534f8  31c0                    XOR EAX,EAX
00d534fa  eb5c                    JMP 0x00d53558
00d534fc  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d53504  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d5350c  e8cf48fcff              CALL 0x00d17de0
00d53511  4889d9                  MOV RCX,RBX
00d53514  4889c3                  MOV RBX,RAX
00d53517  488d8424c8020000        LEA RAX,[RSP + 0x2c8]
00d5351f  90                      NOP
00d53520  e89b6470ff              CALL 0x004599c0
00d53525  e8767e7dff              CALL 0x0052b3a0
00d5352a  84c0                    TEST AL,AL
00d5352c  7508                    JNZ 0x00d53536
00d5352e  31c9                    XOR ECX,ECX
00d53530  31db                    XOR EBX,EBX
00d53532  31c0                    XOR EAX,EAX
00d53534  eb22                    JMP 0x00d53558
00d53536  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d5353e  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d53546  e89548fcff              CALL 0x00d17de0
00d5354b  4889d9                  MOV RCX,RBX
00d5354e  4889c3                  MOV RBX,RAX
00d53551  31c0                    XOR EAX,EAX
00d53553  e8686470ff              CALL 0x004599c0
00d53558  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00d53560  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d53568  4889842420030000        MOV qword ptr [RSP + 0x320],RAX
00d53570  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d53578  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d53580  e83b49fcff              CALL 0x00d17ec0
00d53585  4885db                  TEST RBX,RBX
00d53588  7508                    JNZ 0x00d53592
00d5358a  31c9                    XOR ECX,ECX
00d5358c  31db                    XOR EBX,EBX
00d5358e  31c0                    XOR EAX,EAX
00d53590  eb22                    JMP 0x00d535b4
00d53592  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d5359a  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d535a2  e81949fcff              CALL 0x00d17ec0
00d535a7  4889d9                  MOV RCX,RBX
00d535aa  4889c3                  MOV RBX,RAX
00d535ad  31c0                    XOR EAX,EAX
00d535af  e80c6470ff              CALL 0x004599c0
00d535b4  48898c2470020000        MOV qword ptr [RSP + 0x270],RCX
00d535bc  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d535c4  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d535cc  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d535d4  488b9c24e80d0000        MOV RBX,qword ptr [RSP + 0xde8]
00d535dc  0f1f4000                NOP dword ptr [RAX]
00d535e0  e87b43fcff              CALL 0x00d17960
00d535e5  440f11bc24a0060000      MOVUPS xmmword ptr [RSP + 0x6a0],XMM15
00d535ee  488dbc24a8060000        LEA RDI,[RSP + 0x6a8]
00d535f6  488d7fe0                LEA RDI,[RDI + -0x20]
00d535fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d53600  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d53605  488d6c24f0              LEA RBP,[RSP + -0x10]
00d5360a  e8650d72ff              CALL 0x00474374
00d5360f  488b6d00                MOV RBP,qword ptr [RBP]
00d53613  488b8c2478020000        MOV RCX,qword ptr [RSP + 0x278]
00d5361b  48898c24b8060000        MOV qword ptr [RSP + 0x6b8],RCX
00d53623  488b8c24f8020000        MOV RCX,qword ptr [RSP + 0x2f8]
00d5362b  48898c24c0060000        MOV qword ptr [RSP + 0x6c0],RCX
00d53633  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d5363b  48898c24c8060000        MOV qword ptr [RSP + 0x6c8],RCX
00d53643  48898424d0060000        MOV qword ptr [RSP + 0x6d0],RAX
00d5364b  48899c24d8060000        MOV qword ptr [RSP + 0x6d8],RBX
00d53653  488b8c2448030000        MOV RCX,qword ptr [RSP + 0x348]
00d5365b  48898c24a0060000        MOV qword ptr [RSP + 0x6a0],RCX
00d53663  488b8c2480020000        MOV RCX,qword ptr [RSP + 0x280]
00d5366b  48898c24a8060000        MOV qword ptr [RSP + 0x6a8],RCX
00d53673  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d5367b  48898c24b0060000        MOV qword ptr [RSP + 0x6b0],RCX
00d53683  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00d5368b  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00d5368f  48899424f0060000        MOV qword ptr [RSP + 0x6f0],RDX
00d53697  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d5369b  48899424f8060000        MOV qword ptr [RSP + 0x6f8],RDX
00d536a3  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d536a7  48035138                ADD RDX,qword ptr [RCX + 0x38]
00d536ab  4889942400070000        MOV qword ptr [RSP + 0x700],RDX
00d536b3  488b5158                MOV RDX,qword ptr [RCX + 0x58]
00d536b7  4889942408070000        MOV qword ptr [RSP + 0x708],RDX
00d536bf  488b5130                MOV RDX,qword ptr [RCX + 0x30]
00d536c3  482b5158                SUB RDX,qword ptr [RCX + 0x58]
00d536c7  4889942410070000        MOV qword ptr [RSP + 0x710],RDX
00d536cf  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00d536d7  4889942418070000        MOV qword ptr [RSP + 0x718],RDX
00d536df  488b942440020000        MOV RDX,qword ptr [RSP + 0x240]
00d536e7  4889942420070000        MOV qword ptr [RSP + 0x720],RDX
00d536ef  488b942448020000        MOV RDX,qword ptr [RSP + 0x248]
00d536f7  4889942428070000        MOV qword ptr [RSP + 0x728],RDX
00d536ff  488b942440030000        MOV RDX,qword ptr [RSP + 0x340]
00d53707  4889942430070000        MOV qword ptr [RSP + 0x730],RDX
00d5370f  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d53717  4889942438070000        MOV qword ptr [RSP + 0x738],RDX
00d5371f  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d53727  4889942440070000        MOV qword ptr [RSP + 0x740],RDX
00d5372f  488b4130                MOV RAX,qword ptr [RCX + 0x30]
00d53733  e868c56bff              CALL 0x0040fca0
00d53738  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d53740  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d53747  488d1d88773a00          LEA RBX,[0x10faed6]
00d5374e  488d3deb6e1e00          LEA RDI,[0xf3a640]
00d53755  4889c6                  MOV RSI,RAX
00d53758  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d53760  b90d000000              MOV ECX,0xd
00d53765  ffd2                    CALL RDX
00d53767  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00d5376f  488b4138                MOV RAX,qword ptr [RCX + 0x38]
00d53773  e828c56bff              CALL 0x0040fca0
00d53778  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d53780  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d53787  488d1d0bbe3a00          LEA RBX,[0x10ff599]
00d5378e  488d3dab6e1e00          LEA RDI,[0xf3a640]
00d53795  4889c6                  MOV RSI,RAX
00d53798  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d537a0  b911000000              MOV ECX,0x11
00d537a5  ffd2                    CALL RDX
00d537a7  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00d537af  488b4138                MOV RAX,qword ptr [RCX + 0x38]
00d537b3  48034130                ADD RAX,qword ptr [RCX + 0x30]
00d537b7  e8e4c46bff              CALL 0x0040fca0
00d537bc  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d537c4  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d537cb  488d1d9f653a00          LEA RBX,[0x10f9d71]
00d537d2  488d3d676e1e00          LEA RDI,[0xf3a640]
00d537d9  4889c6                  MOV RSI,RAX
00d537dc  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d537e4  b90c000000              MOV ECX,0xc
00d537e9  ffd2                    CALL RDX
00d537eb  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00d537f3  488b4158                MOV RAX,qword ptr [RCX + 0x58]
00d537f7  e8a4c46bff              CALL 0x0040fca0
00d537fc  488b8c24b0030000        MOV RCX,qword ptr [RSP + 0x3b0]
00d53804  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00d5380b  488d1d91423b00          LEA RBX,[0x1107aa3]
00d53812  488d3d276e1e00          LEA RDI,[0xf3a640]
00d53819  4889c6                  MOV RSI,RAX
00d5381c  488b8424e80d0000        MOV RAX,qword ptr [RSP + 0xde8]
00d53824  4889ca                  MOV RDX,RCX
00d53827  b917000000              MOV ECX,0x17
00d5382c  ffd2                    CALL RDX
00d5382e  488d052bb03200          LEA RAX,[0x107e860]
00d53835  488d9c24a0060000        LEA RBX,[RSP + 0x6a0]
00d5383d  0f1f00                  NOP dword ptr [RAX]
00d53840  e87bc26bff              CALL 0x0040fac0
00d53845  4889c3                  MOV RBX,RAX
00d53848  488d0511b03200          LEA RAX,[0x107e860]
00d5384f  e80ce47cff              CALL 0x00521c60
00d53854  31ff                    XOR EDI,EDI
00d53856  31f6                    XOR ESI,ESI
00d53858  4531c0                  XOR R8D,R8D
00d5385b  4881c4c80d0000          ADD RSP,0xdc8
00d53862  5d                      POP RBP
00d53863  c3                      RET
00d53864  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d53869  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d5386e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d53873  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d53878  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d5387d  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d53882  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d53887  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d5388c  e84fe571ff              CALL 0x00471de0
00d53891  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d53896  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d5389b  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d538a0  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d538a5  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d538aa  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d538af  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d538b4  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d538b9  e942e4ffff              JMP 0x00d51d00
