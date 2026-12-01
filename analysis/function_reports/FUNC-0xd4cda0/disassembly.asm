// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getShortAnswer
// function_id: FUNC-0xd4cda0
// entry: 0xd4cda0  body_end(excl): 0xd4cf44
// instructions: 90

00d4cda0  4c8d6424e8              LEA R12,[RSP + -0x18]
00d4cda5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d4cda9  0f8677010000            JBE 0x00d4cf26
00d4cdaf  55                      PUSH RBP
00d4cdb0  4889e5                  MOV RBP,RSP
00d4cdb3  4881ec90000000          SUB RSP,0x90
00d4cdba  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d4cdc2  4883fb0f                CMP RBX,0xf
00d4cdc6  0f8eaf000000            JLE 0x00d4ce7b
00d4cdcc  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00d4cdd4  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00d4cddc  488d7c2440              LEA RDI,[RSP + 0x40]
00d4cde1  488d7fd0                LEA RDI,[RDI + -0x30]
00d4cde5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d4cdea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d4cdef  e89c7572ff              CALL 0x00474390
00d4cdf4  488b6d00                MOV RBP,qword ptr [RBP]
00d4cdf8  48c744244803000000      MOV qword ptr [RSP + 0x48],0x3
00d4ce01  488d1559cb3900          LEA RDX,[0x10e9961]
00d4ce08  4889542440              MOV qword ptr [RSP + 0x40],RDX
00d4ce0d  48c744245803000000      MOV qword ptr [RSP + 0x58],0x3
00d4ce16  488d15c4cc3900          LEA RDX,[0x10e9ae1]
00d4ce1d  4889542450              MOV qword ptr [RSP + 0x50],RDX
00d4ce22  48c744246803000000      MOV qword ptr [RSP + 0x68],0x3
00d4ce2b  488d15b7cd3900          LEA RDX,[0x10e9be9]
00d4ce32  4889542460              MOV qword ptr [RSP + 0x60],RDX
00d4ce37  48c744247801000000      MOV qword ptr [RSP + 0x78],0x1
00d4ce40  488d15b10bda00          LEA RDX,[0x1aed9f8]
00d4ce47  4889542470              MOV qword ptr [RSP + 0x70],RDX
00d4ce4c  48c784248800000001000000  MOV qword ptr [RSP + 0x88],0x1
00d4ce58  488d15c10bda00          LEA RDX,[0x1aeda20]
00d4ce5f  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00d4ce67  488d53f1                LEA RDX,[RBX + -0xf]
00d4ce6b  4889542420              MOV qword ptr [RSP + 0x20],RDX
00d4ce70  488d742440              LEA RSI,[RSP + 0x40]
00d4ce75  31c9                    XOR ECX,ECX
00d4ce77  31ff                    XOR EDI,EDI
00d4ce79  eb6b                    JMP 0x00d4cee6
00d4ce7b  4881c490000000          ADD RSP,0x90
00d4ce82  5d                      POP RBP
00d4ce83  c3                      RET
00d4ce84  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d4ce89  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00d4ce8e  4889742438              MOV qword ptr [RSP + 0x38],RSI
00d4ce93  488b0e                  MOV RCX,qword ptr [RSI]
00d4ce96  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00d4ce9a  4889d3                  MOV RBX,RDX
00d4ce9d  0f1f00                  NOP dword ptr [RAX]
00d4cea0  e8fb3f7cff              CALL 0x00510ea0
00d4cea5  488b742438              MOV RSI,qword ptr [RSP + 0x38]
00d4ceaa  4883c610                ADD RSI,0x10
00d4ceae  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d4ceb3  48ffc1                  INC RCX
00d4ceb6  4883f8ff                CMP RAX,-0x1
00d4ceba  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00d4cebf  4839f8                  CMP RAX,RDI
00d4cec2  4889fa                  MOV RDX,RDI
00d4cec5  480f4fd0                CMOVG RDX,RAX
00d4cec9  4883f8ff                CMP RAX,-0x1
00d4cecd  480f45fa                CMOVNZ RDI,RDX
00d4ced1  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00d4ced9  488b542420              MOV RDX,qword ptr [RSP + 0x20]
00d4cede  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00d4cee6  4883f905                CMP RCX,0x5
00d4ceea  7c98                    JL 0x00d4ce84
00d4ceec  488d53e2                LEA RDX,[RBX + -0x1e]
00d4cef0  4839d7                  CMP RDI,RDX
00d4cef3  480f4cfa                CMOVL RDI,RDX
00d4cef7  4839fb                  CMP RBX,RDI
00d4cefa  721c                    JC 0x00d4cf18
00d4cefc  4829fb                  SUB RBX,RDI
00d4ceff  4889d9                  MOV RCX,RBX
00d4cf02  48f7d9                  NEG RCX
00d4cf05  48c1f93f                SAR RCX,0x3f
00d4cf09  4821cf                  AND RDI,RCX
00d4cf0c  4801f8                  ADD RAX,RDI
00d4cf0f  4881c490000000          ADD RSP,0x90
00d4cf16  5d                      POP RBP
00d4cf17  c3                      RET
00d4cf18  4889f8                  MOV RAX,RDI
00d4cf1b  4889d9                  MOV RCX,RBX
00d4cf1e  6690                    NOP
00d4cf20  e8fb7172ff              CALL 0x00474120
00d4cf26  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d4cf2b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d4cf30  e8ab4e72ff              CALL 0x00471de0
00d4cf35  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4cf3a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d4cf3f  90                      NOP
00d4cf40  e95bfeffff              JMP 0x00d4cda0
