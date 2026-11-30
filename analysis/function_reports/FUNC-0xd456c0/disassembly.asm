// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.trimHtml
// function_id: FUNC-0xd456c0
// entry: 0xd456c0  body_end(excl): 0xd45824
// instructions: 81

00d456c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d456c4  0f8638010000            JBE 0x00d45802
00d456ca  55                      PUSH RBP
00d456cb  4889e5                  MOV RBP,RSP
00d456ce  4883ec38                SUB RSP,0x38
00d456d2  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00d456d7  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d456dc  90                      NOP
00d456dd  b9d4000000              MOV ECX,0xd4
00d456e2  31ff                    XOR EDI,EDI
00d456e4  488d05524d3b00          LEA RAX,[0x10fa43d]
00d456eb  bb0c000000              MOV EBX,0xc
00d456f0  e8ab548dff              CALL 0x0061aba0
00d456f5  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00d456fa  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00d456ff  488d3d82b3c700          LEA RDI,[0x19c0a88]
00d45706  e8556f8dff              CALL 0x0061c660
00d4570b  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d45710  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d45715  90                      NOP
00d45716  b9d4000000              MOV ECX,0xd4
00d4571b  31ff                    XOR EDI,EDI
00d4571d  488d058a4d3c00          LEA RAX,[0x110a4ae]
00d45724  bb19000000              MOV EBX,0x19
00d45729  e872548dff              CALL 0x0061aba0
00d4572e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d45733  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d45738  31ff                    XOR EDI,EDI
00d4573a  31f6                    XOR ESI,ESI
00d4573c  0f1f4000                NOP dword ptr [RAX]
00d45740  e87b6b8dff              CALL 0x0061c2c0
00d45745  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d4574a  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d4574f  90                      NOP
00d45750  b9d4000000              MOV ECX,0xd4
00d45755  31ff                    XOR EDI,EDI
00d45757  488d05dc793c00          LEA RAX,[0x110d13a]
00d4575e  bb1b000000              MOV EBX,0x1b
00d45763  e838548dff              CALL 0x0061aba0
00d45768  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d4576d  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d45772  31ff                    XOR EDI,EDI
00d45774  31f6                    XOR ESI,ESI
00d45776  e8456b8dff              CALL 0x0061c2c0
00d4577b  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d45780  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d45785  90                      NOP
00d45786  b9d4000000              MOV ECX,0xd4
00d4578b  31ff                    XOR EDI,EDI
00d4578d  488d05a94c3b00          LEA RAX,[0x10fa43d]
00d45794  bb0c000000              MOV EBX,0xc
00d45799  e802548dff              CALL 0x0061aba0
00d4579e  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d457a3  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d457a8  488d3da9b6da00          LEA RDI,[0x1af0e58]
00d457af  be01000000              MOV ESI,0x1
00d457b4  e8076b8dff              CALL 0x0061c2c0
00d457b9  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d457be  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d457c3  90                      NOP
00d457c4  b9d4000000              MOV ECX,0xd4
00d457c9  31ff                    XOR EDI,EDI
00d457cb  488d05e4d13a00          LEA RAX,[0x10f29b6]
00d457d2  bb06000000              MOV EBX,0x6
00d457d7  e8c4538dff              CALL 0x0061aba0
00d457dc  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d457e1  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d457e6  488d3d6bb6da00          LEA RDI,[0x1af0e58]
00d457ed  be01000000              MOV ESI,0x1
00d457f2  e8c96a8dff              CALL 0x0061c2c0
00d457f7  e884ef7cff              CALL 0x00514780
00d457fc  4883c438                ADD RSP,0x38
00d45800  5d                      POP RBP
00d45801  c3                      RET
00d45802  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d45807  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4580c  e8cfc572ff              CALL 0x00471de0
00d45811  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d45816  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4581b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d45820  e99bfeffff              JMP 0x00d456c0
