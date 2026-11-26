// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getPromptTokens
// function_id: FUNC-0xe64460
// entry: 0xe64460  body_end(excl): 0xe646b6
// instructions: 114

00e64460  4c8d6424e0              LEA R12,[RSP + -0x20]
00e64465  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e64469  0f86ee010000            JBE 0x00e6465d
00e6446f  55                      PUSH RBP
00e64470  4889e5                  MOV RBP,RSP
00e64473  4881ec98000000          SUB RSP,0x98
00e6447a  4c899424f8000000        MOV qword ptr [RSP + 0xf8],R10
00e64482  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e6448a  4c898c24f0000000        MOV qword ptr [RSP + 0xf0],R9
00e64492  4c898424e8000000        MOV qword ptr [RSP + 0xe8],R8
00e6449a  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e644a2  4889d8                  MOV RAX,RBX
00e644a5  4889cb                  MOV RBX,RCX
00e644a8  e8f35bebff              CALL 0x00d1a0a0
00e644ad  84c0                    TEST AL,AL
00e644af  7504                    JNZ 0x00e644b5
00e644b1  31c0                    XOR EAX,EAX
00e644b3  eb30                    JMP 0x00e644e5
00e644b5  488b8424e8000000        MOV RAX,qword ptr [RSP + 0xe8]
00e644bd  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e644c5  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e644cd  e8ee010000              CALL 0x00e646c0
00e644d2  31ff                    XOR EDI,EDI
00e644d4  31f6                    XOR ESI,ESI
00e644d6  e865da6aff              CALL 0x00511f40
00e644db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e644e0  e83b4a60ff              CALL 0x00468f20
00e644e5  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e644ea  e8b1b75aff              CALL 0x0040fca0
00e644ef  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e644f7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e644fe  488d1dd1692900          LEA RBX,[0x10faed6]
00e64505  488d3d34610d00          LEA RDI,[0xf3a640]
00e6450c  4889c6                  MOV RSI,RAX
00e6450f  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e64517  b90d000000              MOV ECX,0xd
00e6451c  ffd2                    CALL RDX
00e6451e  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e64523  e878b75aff              CALL 0x0040fca0
00e64528  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e64530  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e64537  488d1d33582900          LEA RBX,[0x10f9d71]
00e6453e  488d3dfb600d00          LEA RDI,[0xf3a640]
00e64545  4889c6                  MOV RSI,RAX
00e64548  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e64550  b90c000000              MOV ECX,0xc
00e64555  ffd2                    CALL RDX
00e64557  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e6455f  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e64567  e8f473ebff              CALL 0x00d1b960
00e6456c  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e64571  440f117c2478            MOVUPS xmmword ptr [RSP + 0x78],XMM15
00e64577  440f11bc2488000000      MOVUPS xmmword ptr [RSP + 0x88],XMM15
00e64580  488d0d395f0d00          LEA RCX,[0xf3a4c0]
00e64587  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00e6458c  488d0d3dd5c800          LEA RCX,[0x1af1ad0]
00e64593  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00e6459b  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e645a0  e8fbb65aff              CALL 0x0040fca0
00e645a5  488d0d94600d00          LEA RCX,[0xf3a640]
00e645ac  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00e645b4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e645bc  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e645c1  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e645ca  488b442460              MOV RAX,qword ptr [RSP + 0x60]
00e645cf  31db                    XOR EBX,EBX
00e645d1  31ff                    XOR EDI,EDI
00e645d3  488d742478              LEA RSI,[RSP + 0x78]
00e645d8  41b802000000            MOV R8D,0x2
00e645de  4d89c1                  MOV R9,R8
00e645e1  31c9                    XOR ECX,ECX
00e645e3  e8d812c7ff              CALL 0x00ad58c0
00e645e8  488b8424c8000000        MOV RAX,qword ptr [RSP + 0xc8]
00e645f0  488b9c24d0000000        MOV RBX,qword ptr [RSP + 0xd0]
00e645f8  e86373ebff              CALL 0x00d1b960
00e645fd  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e64602  440f117c2468            MOVUPS xmmword ptr [RSP + 0x68],XMM15
00e64608  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e6460d  e88eb65aff              CALL 0x0040fca0
00e64612  488d0d27600d00          LEA RCX,[0xf3a640]
00e64619  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e6461e  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e64623  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e64628  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e64631  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e64636  31db                    XOR EBX,EBX
00e64638  31c9                    XOR ECX,ECX
00e6463a  31ff                    XOR EDI,EDI
00e6463c  488d742468              LEA RSI,[RSP + 0x68]
00e64641  41b801000000            MOV R8D,0x1
00e64647  4d89c1                  MOV R9,R8
00e6464a  e87112c7ff              CALL 0x00ad58c0
00e6464f  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e64654  4881c498000000          ADD RSP,0x98
00e6465b  5d                      POP RBP
00e6465c  c3                      RET
00e6465d  4889442420              MOV qword ptr [RSP + 0x20],RAX
00e64662  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00e64667  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00e6466c  48897c2438              MOV qword ptr [RSP + 0x38],RDI
00e64671  4889742440              MOV qword ptr [RSP + 0x40],RSI
00e64676  4c89442448              MOV qword ptr [RSP + 0x48],R8
00e6467b  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00e64680  4c89542458              MOV qword ptr [RSP + 0x58],R10
00e64685  e856d760ff              CALL 0x00471de0
00e6468a  488b442420              MOV RAX,qword ptr [RSP + 0x20]
00e6468f  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e64694  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e64699  488b7c2438              MOV RDI,qword ptr [RSP + 0x38]
00e6469e  488b742440              MOV RSI,qword ptr [RSP + 0x40]
00e646a3  4c8b442448              MOV R8,qword ptr [RSP + 0x48]
00e646a8  4c8b4c2450              MOV R9,qword ptr [RSP + 0x50]
00e646ad  4c8b542458              MOV R10,qword ptr [RSP + 0x58]
00e646b2  e9a9fdffff              JMP 0x00e64460
