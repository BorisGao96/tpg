// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).report
// function_id: FUNC-0xd1d860
// entry: 0xd1d860  body_end(excl): 0xd1dc67
// instructions: 170

00d1d860  4c8da42428ffffff        LEA R12,[RSP + -0xd8]
00d1d868  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1d86c  0f8692030000            JBE 0x00d1dc04
00d1d872  55                      PUSH RBP
00d1d873  4889e5                  MOV RBP,RSP
00d1d876  4881ec50010000          SUB RSP,0x150
00d1d87d  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00d1d885  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00d1d88d  4889bc24a0000000        MOV qword ptr [RSP + 0xa0],RDI
00d1d895  4c898c2498000000        MOV qword ptr [RSP + 0x98],R9
00d1d89d  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00d1d8a2  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00d1d8a7  4c89442460              MOV qword ptr [RSP + 0x60],R8
00d1d8ac  4889742458              MOV qword ptr [RSP + 0x58],RSI
00d1d8b1  4d85db                  TEST R11,R11
00d1d8b4  7406                    JZ 0x00d1d8bc
00d1d8b6  498b5310                MOV RDX,qword ptr [R11 + 0x10]
00d1d8ba  eb07                    JMP 0x00d1d8c3
00d1d8bc  48c7c2ffffffff          MOV RDX,-0x1
00d1d8c3  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00d1d8cb  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00d1d8cf  4d8b03                  MOV R8,qword ptr [R11]
00d1d8d2  4c89842488000000        MOV qword ptr [RSP + 0x88],R8
00d1d8da  4d8b4b08                MOV R9,qword ptr [R11 + 0x8]
00d1d8de  4c894c2448              MOV qword ptr [RSP + 0x48],R9
00d1d8e3  49bb000000000000f03f    MOV R11,0x3ff0000000000000
00d1d8ed  4c899c2410010000        MOV qword ptr [RSP + 0x110],R11
00d1d8f5  48c784241801000000000000  MOV qword ptr [RSP + 0x118],0x0
00d1d901  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00d1d90a  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00d1d913  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00d1d91c  4c8b18                  MOV R11,qword ptr [RAX]
00d1d91f  4c8b6008                MOV R12,qword ptr [RAX + 0x8]
00d1d923  4c899c2418010000        MOV qword ptr [RSP + 0x118],R11
00d1d92b  4c89a42420010000        MOV qword ptr [RSP + 0x120],R12
00d1d933  488b7018                MOV RSI,qword ptr [RAX + 0x18]
00d1d937  4c8b5810                MOV R11,qword ptr [RAX + 0x10]
00d1d93b  4c899c2428010000        MOV qword ptr [RSP + 0x128],R11
00d1d943  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00d1d94b  4c89842438010000        MOV qword ptr [RSP + 0x138],R8
00d1d953  4c898c2440010000        MOV qword ptr [RSP + 0x140],R9
00d1d95b  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00d1d963  4c8b1d464a5401          MOV R11,qword ptr [0x022623b0]
00d1d96a  f20f10842410010000      MOVSD XMM0,qword ptr [RSP + 0x110]
00d1d973  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00d1d97b  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00d1d983  488bbc2428010000        MOV RDI,qword ptr [RSP + 0x128]
00d1d98b  4989d2                  MOV R10,RDX
00d1d98e  4c89d8                  MOV RAX,R11
00d1d991  e8aabffdff              CALL 0x00cf9940
00d1d996  4885db                  TEST RBX,RBX
00d1d999  0f84c6000000            JZ 0x00d1da65
00d1d99f  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d1d9a7  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d1d9ac  e8cf3bdbff              CALL 0x00ad1580
00d1d9b1  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00d1d9b9  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00d1d9c2  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00d1d9cb  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00d1d9d4  488d0de5ca2100          LEA RCX,[0xf3a4c0]
00d1d9db  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d1d9e3  488d15f668dd00          LEA RDX,[0x1af42e0]
00d1d9ea  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d1d9f2  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d1d9f7  4885d2                  TEST RDX,RDX
00d1d9fa  7406                    JZ 0x00d1da02
00d1d9fc  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00d1da00  eb03                    JMP 0x00d1da05
00d1da02  4889d3                  MOV RBX,RDX
00d1da05  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00d1da0d  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00d1da15  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1da1d  488d053c8d3300          LEA RAX,[0x1056760]
00d1da24  488d9c2410010000        LEA RBX,[RSP + 0x110]
00d1da2c  e88f206fff              CALL 0x0040fac0
00d1da31  488d0d288d3300          LEA RCX,[0x1056760]
00d1da38  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00d1da40  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d1da48  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00d1da50  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00d1da58  b903000000              MOV ECX,0x3
00d1da5d  4889cf                  MOV RDI,RCX
00d1da60  e8db6fdbff              CALL 0x00ad4a40
00d1da65  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00d1da6a  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00d1da6f  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00d1da77  488b7c2468              MOV RDI,qword ptr [RSP + 0x68]
00d1da7c  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00d1da81  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00d1da89  e8b2a17bff              CALL 0x004d7c40
00d1da8e  440f11bc24d8000000      MOVUPS xmmword ptr [RSP + 0xd8],XMM15
00d1da97  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00d1daa0  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00d1daa9  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00d1dab2  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00d1daba  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00d1dac2  4c8b0a                  MOV R9,qword ptr [RDX]
00d1dac5  4c8b5208                MOV R10,qword ptr [RDX + 0x8]
00d1dac9  4c898c24e0000000        MOV qword ptr [RSP + 0xe0],R9
00d1dad1  4c899424e8000000        MOV qword ptr [RSP + 0xe8],R10
00d1dad9  488b7210                MOV RSI,qword ptr [RDX + 0x10]
00d1dadd  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d1dae1  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00d1dae9  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00d1daf1  4c8b8c2488000000        MOV R9,qword ptr [RSP + 0x88]
00d1daf9  4c898c2400010000        MOV qword ptr [RSP + 0x100],R9
00d1db01  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00d1db06  4c89942408010000        MOV qword ptr [RSP + 0x108],R10
00d1db0e  488b059b485401          MOV RAX,qword ptr [0x022623b0]
00d1db15  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00d1db1d  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00d1db25  488bbc24e8000000        MOV RDI,qword ptr [RSP + 0xe8]
00d1db2d  e82ec1fdff              CALL 0x00cf9c60
00d1db32  4885db                  TEST RBX,RBX
00d1db35  0f84c0000000            JZ 0x00d1dbfb
00d1db3b  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d1db40  48898c2490000000        MOV qword ptr [RSP + 0x90],RCX
00d1db48  e8333adbff              CALL 0x00ad1580
00d1db4d  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d1db52  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00d1db5b  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00d1db64  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00d1db6d  488d0d4cc92100          LEA RCX,[0xf3a4c0]
00d1db74  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00d1db7c  488d156d67dd00          LEA RDX,[0x1af42f0]
00d1db83  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00d1db8b  488b542450              MOV RDX,qword ptr [RSP + 0x50]
00d1db90  4885d2                  TEST RDX,RDX
00d1db93  7406                    JZ 0x00d1db9b
00d1db95  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00d1db99  eb03                    JMP 0x00d1db9e
00d1db9b  4889d3                  MOV RBX,RDX
00d1db9e  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00d1dba6  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00d1dbae  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00d1dbb6  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00d1dbbe  488b01                  MOV RAX,qword ptr [RCX]
00d1dbc1  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00d1dbc5  e856216fff              CALL 0x0040fd20
00d1dbca  488d0defc82100          LEA RCX,[0xf3a4c0]
00d1dbd1  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00d1dbd9  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00d1dbe1  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d1dbe6  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00d1dbee  b903000000              MOV ECX,0x3
00d1dbf3  4889cf                  MOV RDI,RCX
00d1dbf6  e8456edbff              CALL 0x00ad4a40
00d1dbfb  4881c450010000          ADD RSP,0x150
00d1dc02  5d                      POP RBP
00d1dc03  c3                      RET
00d1dc04  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1dc09  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d1dc0e  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d1dc13  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d1dc18  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d1dc1d  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d1dc22  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d1dc27  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d1dc2c  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00d1dc31  e8aa4175ff              CALL 0x00471de0
00d1dc36  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1dc3b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1dc40  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d1dc45  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d1dc4a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d1dc4f  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d1dc54  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d1dc59  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d1dc5e  4c8b5c2448              MOV R11,qword ptr [RSP + 0x48]
00d1dc63  e9f8fbffff              JMP 0x00d1d860
