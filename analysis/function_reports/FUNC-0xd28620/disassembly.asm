// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.trimHtml
// function_id: FUNC-0xd28620
// entry: 0xd28620  body_end(excl): 0xd28784
// instructions: 81

00d28620  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d28624  0f8638010000            JBE 0x00d28762
00d2862a  55                      PUSH RBP
00d2862b  4889e5                  MOV RBP,RSP
00d2862e  4883ec38                SUB RSP,0x38
00d28632  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d28637  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d2863c  90                      NOP
00d2863d  b9d4000000              MOV ECX,0xd4
00d28642  31ff                    XOR EDI,EDI
00d28644  488d05f21d3d00          LEA RAX,[0x10fa43d]
00d2864b  bb0c000000              MOV EBX,0xc
00d28650  e84b258fff              CALL 0x0061aba0
00d28655  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d2865a  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d2865f  488d3d2284c900          LEA RDI,[0x19c0a88]
00d28666  e8f53f8fff              CALL 0x0061c660
00d2866b  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d28670  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d28675  90                      NOP
00d28676  b9d4000000              MOV ECX,0xd4
00d2867b  31ff                    XOR EDI,EDI
00d2867d  488d052a1e3e00          LEA RAX,[0x110a4ae]
00d28684  bb19000000              MOV EBX,0x19
00d28689  e812258fff              CALL 0x0061aba0
00d2868e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d28693  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d28698  31ff                    XOR EDI,EDI
00d2869a  31f6                    XOR ESI,ESI
00d2869c  0f1f4000                NOP dword ptr [RAX]
00d286a0  e81b3c8fff              CALL 0x0061c2c0
00d286a5  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d286aa  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d286af  90                      NOP
00d286b0  b9d4000000              MOV ECX,0xd4
00d286b5  31ff                    XOR EDI,EDI
00d286b7  488d057c4a3e00          LEA RAX,[0x110d13a]
00d286be  bb1b000000              MOV EBX,0x1b
00d286c3  e8d8248fff              CALL 0x0061aba0
00d286c8  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d286cd  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d286d2  31ff                    XOR EDI,EDI
00d286d4  31f6                    XOR ESI,ESI
00d286d6  e8e53b8fff              CALL 0x0061c2c0
00d286db  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d286e0  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d286e5  90                      NOP
00d286e6  b9d4000000              MOV ECX,0xd4
00d286eb  31ff                    XOR EDI,EDI
00d286ed  488d05491d3d00          LEA RAX,[0x10fa43d]
00d286f4  bb0c000000              MOV EBX,0xc
00d286f9  e8a2248fff              CALL 0x0061aba0
00d286fe  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d28703  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d28708  488d3d4987dc00          LEA RDI,[0x1af0e58]
00d2870f  be01000000              MOV ESI,0x1
00d28714  e8a73b8fff              CALL 0x0061c2c0
00d28719  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d2871e  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d28723  90                      NOP
00d28724  b9d4000000              MOV ECX,0xd4
00d28729  31ff                    XOR EDI,EDI
00d2872b  488d0584a23c00          LEA RAX,[0x10f29b6]
00d28732  bb06000000              MOV EBX,0x6
00d28737  e864248fff              CALL 0x0061aba0
00d2873c  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d28741  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d28746  488d3d0b87dc00          LEA RDI,[0x1af0e58]
00d2874d  be01000000              MOV ESI,0x1
00d28752  e8693b8fff              CALL 0x0061c2c0
00d28757  e824c07eff              CALL 0x00514780
00d2875c  4883c438                ADD RSP,0x38
00d28760  5d                      POP RBP
00d28761  c3                      RET
00d28762  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d28767  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2876c  e86f9674ff              CALL 0x00471de0
00d28771  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d28776  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2877b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d28780  e99bfeffff              JMP 0x00d28620
