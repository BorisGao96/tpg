// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForEvaluate.func1
// function_id: FUNC-0xe447c0
// entry: 0xe447c0  body_end(excl): 0xe449c4
// instructions: 104

00e447c0  4c8d6424b0              LEA R12,[RSP + -0x50]
00e447c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e447c9  0f86d4010000            JBE 0x00e449a3
00e447cf  55                      PUSH RBP
00e447d0  4889e5                  MOV RBP,RSP
00e447d3  4881ecc8000000          SUB RSP,0xc8
00e447da  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e447e2  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e447ea  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e447ee  4889d9                  MOV RCX,RBX
00e447f1  4889c3                  MOV RBX,RAX
00e447f4  4889d0                  MOV RAX,RDX
00e447f7  e8a4260000              CALL 0x00e46ea0
00e447fc  0f1f4000                NOP dword ptr [RAX]
00e44800  4885db                  TEST RBX,RBX
00e44803  0f8491010000            JZ 0x00e4499a
00e44809  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e4480e  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e44813  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00e44818  488b8c24d8000000        MOV RCX,qword ptr [RSP + 0xd8]
00e44820  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e44827  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4482f  ffd2                    CALL RDX
00e44831  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e44835  4889d8                  MOV RAX,RBX
00e44838  ffd1                    CALL RCX
00e4483a  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e4483f  90                      NOP
00e44840  bb0c000000              MOV EBX,0xc
00e44845  488d0551532b00          LEA RAX,[0x10f9b9d]
00e4484c  e8afca8fff              CALL 0x00741300
00e44851  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e44856  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e4485b  488d059e8f1000          LEA RAX,[0xf4d800]
00e44862  e819db5cff              CALL 0x00412380
00e44867  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e4486c  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e44874  488d0d93da2c00          LEA RCX,[0x111230e]
00e4487b  488908                  MOV qword ptr [RAX],RCX
00e4487e  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e44883  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e44888  488b7c2448              MOV RDI,qword ptr [RSP + 0x48]
00e4488d  488d05cc401f00          LEA RAX,[0x1038960]
00e44894  e8c7355dff              CALL 0x00417e60
00e44899  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e448a1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e448a9  833d304d450100          CMP dword ptr [0x022995e0],0x0
00e448b0  7507                    JNZ 0x00e448b9
00e448b2  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e448b7  eb14                    JMP 0x00e448cd
00e448b9  e802f462ff              CALL 0x00473cc0
00e448be  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e448c3  498913                  MOV qword ptr [R11],RDX
00e448c6  488b30                  MOV RSI,qword ptr [RAX]
00e448c9  49897308                MOV qword ptr [R11 + 0x8],RSI
00e448cd  488910                  MOV qword ptr [RAX],RDX
00e448d0  488b1dc1da4101          MOV RBX,qword ptr [0x02262398]
00e448d7  488d05e2a91400          LEA RAX,[0xf8f2c0]
00e448de  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e448e3  e8581c5dff              CALL 0x00416540
00e448e8  488b18                  MOV RBX,qword ptr [RAX]
00e448eb  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e448ef  440f117c2470            MOVUPS xmmword ptr [RSP + 0x70],XMM15
00e448f5  488d7c2478              LEA RDI,[RSP + 0x78]
00e448fa  488d7fd0                LEA RDI,[RDI + -0x30]
00e448fe  6690                    NOP
00e44900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e44905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4490a  e881fa62ff              CALL 0x00474390
00e4490f  488b6d00                MOV RBP,qword ptr [RBP]
00e44913  488d15e6db2a00          LEA RDX,[0x10f2500]
00e4491a  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e44922  48c78424b000000006000000  MOV qword ptr [RSP + 0xb0],0x6
00e4492e  31c0                    XOR EAX,EAX
00e44930  488d3df992ca00          LEA RDI,[0x1aedc30]
00e44937  be01000000              MOV ESI,0x1
00e4493c  4c8b442450              MOV R8,qword ptr [RSP + 0x50]
00e44941  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e44946  e8d54b61ff              CALL 0x00459520
00e4494b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e44953  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e4495b  488d05de172100          LEA RAX,[0x1056140]
00e44962  488d5c2470              LEA RBX,[RSP + 0x70]
00e44967  e854b15cff              CALL 0x0040fac0
00e4496c  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e44974  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e44978  bbc8000000              MOV EBX,0xc8
00e4497d  488d0dbc172100          LEA RCX,[0x1056140]
00e44984  4889c7                  MOV RDI,RAX
00e44987  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4498f  ffd2                    CALL RDX
00e44991  4881c4c8000000          ADD RSP,0xc8
00e44998  5d                      POP RBP
00e44999  c3                      RET
00e4499a  4881c4c8000000          ADD RSP,0xc8
00e449a1  5d                      POP RBP
00e449a2  c3                      RET
00e449a3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e449a8  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e449ad  e88ed362ff              CALL 0x00471d40
00e449b2  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e449b7  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e449bc  0f1f4000                NOP dword ptr [RAX]
00e449c0  e9fbfdffff              JMP 0x00e447c0
