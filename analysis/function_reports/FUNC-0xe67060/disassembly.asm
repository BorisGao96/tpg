// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImages
// function_id: FUNC-0xe67060
// entry: 0xe67060  body_end(excl): 0xe6730a
// instructions: 177

00e67060  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e67064  0f8697020000            JBE 0x00e67301
00e6706a  55                      PUSH RBP
00e6706b  4889e5                  MOV RBP,RSP
00e6706e  4883ec10                SUB RSP,0x10
00e67072  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e67077  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00e6707c  0f1f4000                NOP dword ptr [RAX]
00e67080  4883fa08                CMP RDX,0x8
00e67084  750f                    JNZ 0x00e67095
00e67086  48bf7061706572637574    MOV RDI,0x7475637265706170
00e67090  48393e                  CMP qword ptr [RSI],RDI
00e67093  7478                    JZ 0x00e6710d
00e67095  4883fa09                CMP RDX,0x9
00e67099  7515                    JNZ 0x00e670b0
00e6709b  48bf7265616c69737469    MOV RDI,0x697473696c616572
00e670a5  48393e                  CMP qword ptr [RSI],RDI
00e670a8  7506                    JNZ 0x00e670b0
00e670aa  807e0863                CMP byte ptr [RSI + 0x8],0x63
00e670ae  745d                    JZ 0x00e6710d
00e670b0  4883fa07                CMP RDX,0x7
00e670b4  7516                    JNZ 0x00e670cc
00e670b6  813e63617274            CMP dword ptr [RSI],0x74726163
00e670bc  750e                    JNZ 0x00e670cc
00e670be  66817e046f6f            CMP word ptr [RSI + 0x4],0x6f6f
00e670c4  7506                    JNZ 0x00e670cc
00e670c6  807e066e                CMP byte ptr [RSI + 0x6],0x6e
00e670ca  7441                    JZ 0x00e6710d
00e670cc  4883fa02                CMP RDX,0x2
00e670d0  7507                    JNZ 0x00e670d9
00e670d2  66813e4347              CMP word ptr [RSI],0x4743
00e670d7  7434                    JZ 0x00e6710d
00e670d9  4883fa0a                CMP RDX,0xa
00e670dd  7517                    JNZ 0x00e670f6
00e670df  48ba7265616c69737469    MOV RDX,0x697473696c616572
00e670e9  483916                  CMP qword ptr [RSI],RDX
00e670ec  7508                    JNZ 0x00e670f6
00e670ee  66817e086333            CMP word ptr [RSI + 0x8],0x3363
00e670f4  7417                    JZ 0x00e6710d
00e670f6  b801000000              MOV EAX,0x1
00e670fb  488d1d98102b00          LEA RBX,[0x111819a]
00e67102  b923000000              MOV ECX,0x23
00e67107  4883c410                ADD RSP,0x10
00e6710b  5d                      POP RBP
00e6710c  c3                      RET
00e6710d  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00e67112  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e67117  e8041e60ff              CALL 0x00468f20
00e6711c  0f1f4000                NOP dword ptr [RAX]
00e67120  483de8030000            CMP RAX,0x3e8
00e67126  0f8fbe010000            JG 0x00e672ea
00e6712c  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e67131  488b5c2458              MOV RBX,qword ptr [RSP + 0x58]
00e67136  e8e51d60ff              CALL 0x00468f20
00e6713b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67140  483de8030000            CMP RAX,0x3e8
00e67146  0f8f87010000            JG 0x00e672d3
00e6714c  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e67151  4885d2                  TEST RDX,RDX
00e67154  742b                    JZ 0x00e67181
00e67156  488b12                  MOV RDX,qword ptr [RDX]
00e67159  4883c2f8                ADD RDX,-0x8
00e6715d  0f1f00                  NOP dword ptr [RAX]
00e67160  4881faf8070000          CMP RDX,0x7f8
00e67167  7618                    JBE 0x00e67181
00e67169  b801000000              MOV EAX,0x1
00e6716e  488d1d88402a00          LEA RBX,[0x110b1fd]
00e67175  b91a000000              MOV ECX,0x1a
00e6717a  4883c410                ADD RSP,0x10
00e6717e  5d                      POP RBP
00e6717f  90                      NOP
00e67180  c3                      RET
00e67181  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e67186  4885d2                  TEST RDX,RDX
00e67189  7427                    JZ 0x00e671b2
00e6718b  488b12                  MOV RDX,qword ptr [RDX]
00e6718e  4883c2f8                ADD RDX,-0x8
00e67192  4881faf8070000          CMP RDX,0x7f8
00e67199  7617                    JBE 0x00e671b2
00e6719b  b801000000              MOV EAX,0x1
00e671a0  488d1d4b562a00          LEA RBX,[0x110c7f2]
00e671a7  b91b000000              MOV ECX,0x1b
00e671ac  4883c410                ADD RSP,0x10
00e671b0  5d                      POP RBP
00e671b1  c3                      RET
00e671b2  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e671ba  4885d2                  TEST RDX,RDX
00e671bd  7423                    JZ 0x00e671e2
00e671bf  488b12                  MOV RDX,qword ptr [RDX]
00e671c2  48ffca                  DEC RDX
00e671c5  4883fa03                CMP RDX,0x3
00e671c9  7617                    JBE 0x00e671e2
00e671cb  b801000000              MOV EAX,0x1
00e671d0  488d1dd52a2a00          LEA RBX,[0x1109cac]
00e671d7  b919000000              MOV ECX,0x19
00e671dc  4883c410                ADD RSP,0x10
00e671e0  5d                      POP RBP
00e671e1  c3                      RET
00e671e2  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e671ea  4885d2                  TEST RDX,RDX
00e671ed  7424                    JZ 0x00e67213
00e671ef  488b12                  MOV RDX,qword ptr [RDX]
00e671f2  4883c2ec                ADD RDX,-0x14
00e671f6  4883fa1e                CMP RDX,0x1e
00e671fa  7617                    JBE 0x00e67213
00e671fc  b801000000              MOV EAX,0x1
00e67201  488d1d5e702b00          LEA RBX,[0x111e266]
00e67208  b927000000              MOV ECX,0x27
00e6720d  4883c410                ADD RSP,0x10
00e67211  5d                      POP RBP
00e67212  c3                      RET
00e67213  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e6721b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e67220  4885d2                  TEST RDX,RDX
00e67223  741d                    JZ 0x00e67242
00e67225  48833a00                CMP qword ptr [RDX],0x0
00e67229  7f17                    JG 0x00e67242
00e6722b  b801000000              MOV EAX,0x1
00e67230  488d1d335c2900          LEA RBX,[0x10fce6a]
00e67237  b90f000000              MOV ECX,0xf
00e6723c  4883c410                ADD RSP,0x10
00e67240  5d                      POP RBP
00e67241  c3                      RET
00e67242  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e6724a  4885d2                  TEST RDX,RDX
00e6724d  7438                    JZ 0x00e67287
00e6724f  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e67253  f20f100ddd9cc800        MOVSD XMM1,qword ptr [0x01af0f38]
00e6725b  660f2ec1                UCOMISD XMM0,XMM1
00e6725f  90                      NOP
00e67260  720e                    JC 0x00e67270
00e67262  f20f100dd69cc800        MOVSD XMM1,qword ptr [0x01af0f40]
00e6726a  660f2ec8                UCOMISD XMM1,XMM0
00e6726e  7317                    JNC 0x00e67287
00e67270  b801000000              MOV EAX,0x1
00e67275  488d1d410f2b00          LEA RBX,[0x11181bd]
00e6727c  b923000000              MOV ECX,0x23
00e67281  4883c410                ADD RSP,0x10
00e67285  5d                      POP RBP
00e67286  c3                      RET
00e67287  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e6728f  4885d2                  TEST RDX,RDX
00e67292  7433                    JZ 0x00e672c7
00e67294  f20f1002                MOVSD XMM0,qword ptr [RDX]
00e67298  0f57c9                  XORPS XMM1,XMM1
00e6729b  660f2ec1                UCOMISD XMM0,XMM1
00e6729f  90                      NOP
00e672a0  720e                    JC 0x00e672b0
00e672a2  f20f100dce9bc800        MOVSD XMM1,qword ptr [0x01af0e78]
00e672aa  660f2ec8                UCOMISD XMM1,XMM0
00e672ae  7317                    JNC 0x00e672c7
00e672b0  b801000000              MOV EAX,0x1
00e672b5  488d1d5b3f2a00          LEA RBX,[0x110b217]
00e672bc  b91a000000              MOV ECX,0x1a
00e672c1  4883c410                ADD RSP,0x10
00e672c5  5d                      POP RBP
00e672c6  c3                      RET
00e672c7  31c0                    XOR EAX,EAX
00e672c9  31db                    XOR EBX,EBX
00e672cb  31c9                    XOR ECX,ECX
00e672cd  4883c410                ADD RSP,0x10
00e672d1  5d                      POP RBP
00e672d2  c3                      RET
00e672d3  b801000000              MOV EAX,0x1
00e672d8  488d1d98842b00          LEA RBX,[0x111f777]
00e672df  b928000000              MOV ECX,0x28
00e672e4  4883c410                ADD RSP,0x10
00e672e8  5d                      POP RBP
00e672e9  c3                      RET
00e672ea  b801000000              MOV EAX,0x1
00e672ef  488d1d56b02a00          LEA RBX,[0x111234c]
00e672f6  b91f000000              MOV ECX,0x1f
00e672fb  4883c410                ADD RSP,0x10
00e672ff  5d                      POP RBP
00e67300  c3                      RET
00e67301  e8daaa60ff              CALL 0x00471de0
00e67306  e955fdffff              JMP 0x00e67060
