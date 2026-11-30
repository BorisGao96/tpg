// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools.func1
// function_id: FUNC-0xdf17c0
// entry: 0xdf17c0  body_end(excl): 0xdf1a29
// instructions: 119

00df17c0  4c8da42448ffffff        LEA R12,[RSP + -0xb8]
00df17c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df17cc  0f864a020000            JBE 0x00df1a1c
00df17d2  55                      PUSH RBP
00df17d3  4889e5                  MOV RBP,RSP
00df17d6  4881ec30010000          SUB RSP,0x130
00df17dd  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00df17e6  c644243700              MOV byte ptr [RSP + 0x37],0x0
00df17eb  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00df17ef  4889442458              MOV qword ptr [RSP + 0x58],RAX
00df17f4  488b4a10                MOV RCX,qword ptr [RDX + 0x10]
00df17f8  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00df17fd  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00df1801  4889542440              MOV qword ptr [RSP + 0x40],RDX
00df1806  488d1d6bfabc00          LEA RBX,[0x19c1278]
00df180d  48899c2428010000        MOV qword ptr [RSP + 0x128],RBX
00df1815  c644243701              MOV byte ptr [RSP + 0x37],0x1
00df181a  e861fdcdff              CALL 0x00ad1580
00df181f  4889442450              MOV qword ptr [RSP + 0x50],RAX
00df1824  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00df182a  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00df182f  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00df1834  31c0                    XOR EAX,EAX
00df1836  e8c57f66ff              CALL 0x00459800
00df183b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00df1840  e8dbe461ff              CALL 0x0040fd20
00df1845  488d0d748c1400          LEA RCX,[0xf3a4c0]
00df184c  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00df1851  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00df1859  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00df185e  488d1d0dd93300          LEA RBX,[0x112f172]
00df1865  488d7c2478              LEA RDI,[RSP + 0x78]
00df186a  be01000000              MOV ESI,0x1
00df186f  4989f0                  MOV R8,RSI
00df1872  b939000000              MOV ECX,0x39
00df1877  e86434ceff              CALL 0x00ad4ce0
00df187c  488d052defd000          LEA RAX,[0x1b007b0]
00df1883  488d1d36754a01          LEA RBX,[0x2298dc0]
00df188a  48b900f2052a01000000    MOV RCX,0x12a05f200
00df1894  e8c7d174ff              CALL 0x0053ea60
00df1899  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00df189e  4889442470              MOV qword ptr [RSP + 0x70],RAX
00df18a3  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00df18ab  c644243703              MOV byte ptr [RSP + 0x37],0x3
00df18b0  e80bfeffff              CALL 0x00df16c0
00df18b5  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00df18be  488dbc2490000000        LEA RDI,[RSP + 0x90]
00df18c6  488d7fd0                LEA RDI,[RDI + -0x30]
00df18ca  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df18cf  488d6c24f0              LEA RBP,[RSP + -0x10]
00df18d4  e8a02a68ff              CALL 0x00474379
00df18d9  488b6d00                MOV RBP,qword ptr [RBP]
00df18dd  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00df18e2  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00df18ea  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00df18ef  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00df18f7  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00df18fc  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00df1904  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00df1909  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00df190e  488dbc2488000000        LEA RDI,[RSP + 0x88]
00df1916  be01000000              MOV ESI,0x1
00df191b  4989f0                  MOV R8,RSI
00df191e  6690                    NOP
00df1920  e85bafffff              CALL 0x00dec880
00df1925  4885c0                  TEST RAX,RAX
00df1928  0f8480000000            JZ 0x00df19ae
00df192e  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00df1933  4889442448              MOV qword ptr [RSP + 0x48],RAX
00df1938  e843fccdff              CALL 0x00ad1580
00df193d  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00df1943  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00df1948  4885c9                  TEST RCX,RCX
00df194b  7406                    JZ 0x00df1953
00df194d  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00df1951  eb03                    JMP 0x00df1956
00df1953  4889ca                  MOV RDX,RCX
00df1956  4889542478              MOV qword ptr [RSP + 0x78],RDX
00df195b  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00df1960  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00df1968  488d1dddbf3200          LEA RBX,[0x111d94c]
00df196f  b926000000              MOV ECX,0x26
00df1974  488d7c2478              LEA RDI,[RSP + 0x78]
00df1979  be01000000              MOV ESI,0x1
00df197e  4989f0                  MOV R8,RSI
00df1981  e89a34ceff              CALL 0x00ad4e20
00df1986  c644243701              MOV byte ptr [RSP + 0x37],0x1
00df198b  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00df1993  4c8b0a                  MOV R9,qword ptr [RDX]
00df1996  41ffd1                  CALL R9
00df1999  c644243700              MOV byte ptr [RSP + 0x37],0x0
00df199e  6690                    NOP
00df19a0  e89b000000              CALL 0x00df1a40
00df19a5  4881c430010000          ADD RSP,0x130
00df19ac  5d                      POP RBP
00df19ad  c3                      RET
00df19ae  e8cdfbcdff              CALL 0x00ad1580
00df19b3  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00df19b9  488d0d008b1400          LEA RCX,[0xf3a4c0]
00df19c0  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00df19c5  488d0d7440d000          LEA RCX,[0x1af5a40]
00df19cc  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00df19d4  488d5c2478              LEA RBX,[RSP + 0x78]
00df19d9  b901000000              MOV ECX,0x1
00df19de  4889cf                  MOV RDI,RCX
00df19e1  e85a2fceff              CALL 0x00ad4940
00df19e6  c644243701              MOV byte ptr [RSP + 0x37],0x1
00df19eb  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00df19f3  488b02                  MOV RAX,qword ptr [RDX]
00df19f6  ffd0                    CALL RAX
00df19f8  c644243700              MOV byte ptr [RSP + 0x37],0x0
00df19fd  0f1f00                  NOP dword ptr [RAX]
00df1a00  e83b000000              CALL 0x00df1a40
00df1a05  4881c430010000          ADD RSP,0x130
00df1a0c  5d                      POP RBP
00df1a0d  c3                      RET
00df1a1c  0f1f4000                NOP dword ptr [RAX]
00df1a20  e81b0368ff              CALL 0x00471d40
00df1a25  e996fdffff              JMP 0x00df17c0
