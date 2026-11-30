// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.containsDoubleNewline
// function_id: FUNC-0xd2f3a0
// entry: 0xd2f3a0  body_end(excl): 0xd2f589
// instructions: 124

00d2f3a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d2f3a4  0f86b8010000            JBE 0x00d2f562
00d2f3aa  55                      PUSH RBP
00d2f3ab  4889e5                  MOV RBP,RSP
00d2f3ae  4883ec60                SUB RSP,0x60
00d2f3b2  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00d2f3ba  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00d2f3bf  4889442470              MOV qword ptr [RSP + 0x70],RAX
00d2f3c4  66c74424340d0d          MOV word ptr [RSP + 0x34],0xd0d
00d2f3cb  488d7c2434              LEA RDI,[RSP + 0x34]
00d2f3d0  be02000000              MOV ESI,0x2
00d2f3d5  4989f0                  MOV R8,RSI
00d2f3d8  e8c3af7eff              CALL 0x0051a3a0
00d2f3dd  4889442458              MOV qword ptr [RSP + 0x58],RAX
00d2f3e2  66c74424320a0a          MOV word ptr [RSP + 0x32],0xa0a
00d2f3e9  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2f3ee  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d2f3f6  488d7c2432              LEA RDI,[RSP + 0x32]
00d2f3fb  be02000000              MOV ESI,0x2
00d2f400  4989f0                  MOV R8,RSI
00d2f403  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d2f408  e893af7eff              CALL 0x0051a3a0
00d2f40d  4889442440              MOV qword ptr [RSP + 0x40],RAX
00d2f412  66c74424390d0a          MOV word ptr [RSP + 0x39],0xa0d
00d2f419  c644243b0a              MOV byte ptr [RSP + 0x3b],0xa
00d2f41e  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2f423  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d2f42b  488d7c2439              LEA RDI,[RSP + 0x39]
00d2f430  be03000000              MOV ESI,0x3
00d2f435  4989f0                  MOV R8,RSI
00d2f438  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d2f43d  0f1f00                  NOP dword ptr [RAX]
00d2f440  e85baf7eff              CALL 0x0051a3a0
00d2f445  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d2f44a  66c74424360a0d          MOV word ptr [RSP + 0x36],0xd0a
00d2f451  c64424380a              MOV byte ptr [RSP + 0x38],0xa
00d2f456  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2f45b  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d2f463  488d7c2436              LEA RDI,[RSP + 0x36]
00d2f468  be03000000              MOV ESI,0x3
00d2f46d  4989f0                  MOV R8,RSI
00d2f470  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d2f475  e826af7eff              CALL 0x0051a3a0
00d2f47a  4889442448              MOV qword ptr [RSP + 0x48],RAX
00d2f47f  c744243c0d0a0d0a        MOV dword ptr [RSP + 0x3c],0xa0d0a0d
00d2f487  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00d2f48c  488b8c2480000000        MOV RCX,qword ptr [RSP + 0x80]
00d2f494  488d7c243c              LEA RDI,[RSP + 0x3c]
00d2f499  be04000000              MOV ESI,0x4
00d2f49e  4989f0                  MOV R8,RSI
00d2f4a1  488b442470              MOV RAX,qword ptr [RSP + 0x70]
00d2f4a6  e8f5ae7eff              CALL 0x0051a3a0
00d2f4ab  488b542448              MOV RDX,qword ptr [RSP + 0x48]
00d2f4b0  4885d2                  TEST RDX,RDX
00d2f4b3  7d05                    JGE 0x00d2f4ba
00d2f4b5  4889c1                  MOV RCX,RAX
00d2f4b8  eb1d                    JMP 0x00d2f4d7
00d2f4ba  4885c0                  TEST RAX,RAX
00d2f4bd  7d08                    JGE 0x00d2f4c7
00d2f4bf  4889c1                  MOV RCX,RAX
00d2f4c2  4889d0                  MOV RAX,RDX
00d2f4c5  eb10                    JMP 0x00d2f4d7
00d2f4c7  4839d0                  CMP RAX,RDX
00d2f4ca  7d05                    JGE 0x00d2f4d1
00d2f4cc  4889c1                  MOV RCX,RAX
00d2f4cf  eb06                    JMP 0x00d2f4d7
00d2f4d1  4889c1                  MOV RCX,RAX
00d2f4d4  4889d0                  MOV RAX,RDX
00d2f4d7  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d2f4dc  0f1f4000                NOP dword ptr [RAX]
00d2f4e0  4885f6                  TEST RSI,RSI
00d2f4e3  7c12                    JL 0x00d2f4f7
00d2f4e5  4885c0                  TEST RAX,RAX
00d2f4e8  7d05                    JGE 0x00d2f4ef
00d2f4ea  4889f0                  MOV RAX,RSI
00d2f4ed  eb08                    JMP 0x00d2f4f7
00d2f4ef  4839c6                  CMP RSI,RAX
00d2f4f2  7f03                    JG 0x00d2f4f7
00d2f4f4  4889f0                  MOV RAX,RSI
00d2f4f7  488b7c2440              MOV RDI,qword ptr [RSP + 0x40]
00d2f4fc  0f1f4000                NOP dword ptr [RAX]
00d2f500  4885ff                  TEST RDI,RDI
00d2f503  7c12                    JL 0x00d2f517
00d2f505  4885c0                  TEST RAX,RAX
00d2f508  7d05                    JGE 0x00d2f50f
00d2f50a  4889f8                  MOV RAX,RDI
00d2f50d  eb08                    JMP 0x00d2f517
00d2f50f  4839c7                  CMP RDI,RAX
00d2f512  7f03                    JG 0x00d2f517
00d2f514  4889f8                  MOV RAX,RDI
00d2f517  488b7c2458              MOV RDI,qword ptr [RSP + 0x58]
00d2f51c  0f1f4000                NOP dword ptr [RAX]
00d2f520  4885ff                  TEST RDI,RDI
00d2f523  7c12                    JL 0x00d2f537
00d2f525  4885c0                  TEST RAX,RAX
00d2f528  7d05                    JGE 0x00d2f52f
00d2f52a  4889f8                  MOV RAX,RDI
00d2f52d  eb08                    JMP 0x00d2f537
00d2f52f  4839c7                  CMP RDI,RAX
00d2f532  7f03                    JG 0x00d2f537
00d2f534  4889f8                  MOV RAX,RDI
00d2f537  4839c1                  CMP RCX,RAX
00d2f53a  7507                    JNZ 0x00d2f543
00d2f53c  b904000000              MOV ECX,0x4
00d2f541  eb16                    JMP 0x00d2f559
00d2f543  4839c6                  CMP RSI,RAX
00d2f546  7405                    JZ 0x00d2f54d
00d2f548  4839c2                  CMP RDX,RAX
00d2f54b  7507                    JNZ 0x00d2f554
00d2f54d  b903000000              MOV ECX,0x3
00d2f552  eb05                    JMP 0x00d2f559
00d2f554  b902000000              MOV ECX,0x2
00d2f559  4889cb                  MOV RBX,RCX
00d2f55c  4883c460                ADD RSP,0x60
00d2f560  5d                      POP RBP
00d2f561  c3                      RET
00d2f562  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d2f567  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d2f56c  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d2f571  e86a2874ff              CALL 0x00471de0
00d2f576  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d2f57b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d2f580  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d2f585  e916feffff              JMP 0x00d2f3a0
