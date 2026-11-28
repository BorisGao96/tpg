// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.ParseEndpoint
// function_id: FUNC-0xe191c0
// entry: 0xe191c0  body_end(excl): 0xe19364
// instructions: 114

00e191c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e191c4  0f8678010000            JBE 0x00e19342
00e191ca  55                      PUSH RBP
00e191cb  4889e5                  MOV RBP,RSP
00e191ce  4883ec78                SUB RSP,0x78
00e191d2  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e191da  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e191e2  e8d92477ff              CALL 0x0058b6c0
00e191e7  4885db                  TEST RBX,RBX
00e191ea  7412                    JZ 0x00e191fe
00e191ec  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e191f4  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e191fc  eb1f                    JMP 0x00e1921d
00e191fe  488b4830                MOV RCX,qword ptr [RAX + 0x30]
00e19202  4885c9                  TEST RCX,RCX
00e19205  7406                    JZ 0x00e1920d
00e19207  488b4028                MOV RAX,qword ptr [RAX + 0x28]
00e1920b  eb10                    JMP 0x00e1921d
00e1920d  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e19215  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e1921d  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e19222  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e19227  4889cb                  MOV RBX,RCX
00e1922a  e8f18375ff              CALL 0x00571620
00e1922f  4885f6                  TEST RSI,RSI
00e19232  7457                    JZ 0x00e1928b
00e19234  488b4e18                MOV RCX,qword ptr [RSI + 0x18]
00e19238  4c89c0                  MOV RAX,R8
00e1923b  ffd1                    CALL RCX
00e1923d  488d0d51112e00          LEA RCX,[0x10fa395]
00e19244  bf0c000000              MOV EDI,0xc
00e19249  e8b2bf6fff              CALL 0x00515200
00e1924e  4885c0                  TEST RAX,RAX
00e19251  7c28                    JL 0x00e1927b
00e19253  31c0                    XOR EAX,EAX
00e19255  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e1925a  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e1925f  488d3d7e082d00          LEA RDI,[0x10e9ae4]
00e19266  be03000000              MOV ESI,0x3
00e1926b  e8100264ff              CALL 0x00459480
00e19270  e84bffffff              CALL 0x00e191c0
00e19275  4883c478                ADD RSP,0x78
00e19279  5d                      POP RBP
00e1927a  c3                      RET
00e1927b  31c0                    XOR EAX,EAX
00e1927d  31db                    XOR EBX,EBX
00e1927f  4889c1                  MOV RCX,RAX
00e19282  4889df                  MOV RDI,RBX
00e19285  4883c478                ADD RSP,0x78
00e19289  5d                      POP RBP
00e1928a  c3                      RET
00e1928b  48894c2460              MOV qword ptr [RSP + 0x60],RCX
00e19290  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00e19295  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e1929a  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e1929f  90                      NOP
00e192a0  e89b5675ff              CALL 0x0056e940
00e192a5  0f100424                MOVUPS XMM0,xmmword ptr [RSP]
00e192a9  0f11442450              MOVUPS xmmword ptr [RSP + 0x50],XMM0
00e192ae  0f10442450              MOVUPS XMM0,xmmword ptr [RSP + 0x50]
00e192b3  0f11442440              MOVUPS xmmword ptr [RSP + 0x40],XMM0
00e192b8  84c0                    TEST AL,AL
00e192ba  7407                    JZ 0x00e192c3
00e192bc  488d442440              LEA RAX,[RSP + 0x40]
00e192c1  eb02                    JMP 0x00e192c5
00e192c3  31c0                    XOR EAX,EAX
00e192c5  4885c0                  TEST RAX,RAX
00e192c8  755e                    JNZ 0x00e19328
00e192ca  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e192cf  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e192d4  e887a975ff              CALL 0x00573c60
00e192d9  4885ff                  TEST RDI,RDI
00e192dc  753a                    JNZ 0x00e19318
00e192de  6690                    NOP
00e192e0  4885db                  TEST RBX,RBX
00e192e3  7510                    JNZ 0x00e192f5
00e192e5  31c0                    XOR EAX,EAX
00e192e7  31db                    XOR EBX,EBX
00e192e9  4889c1                  MOV RCX,RAX
00e192ec  4889df                  MOV RDI,RBX
00e192ef  4883c478                ADD RSP,0x78
00e192f3  5d                      POP RBP
00e192f4  c3                      RET
00e192f5  488b10                  MOV RDX,qword ptr [RAX]
00e192f8  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e192fc  488b4810                MOV RCX,qword ptr [RAX + 0x10]
00e19300  4889d0                  MOV RAX,RDX
00e19303  e8784475ff              CALL 0x0056d780
00e19308  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e1930d  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e19312  4883c478                ADD RSP,0x78
00e19316  5d                      POP RBP
00e19317  c3                      RET
00e19318  31c0                    XOR EAX,EAX
00e1931a  31db                    XOR EBX,EBX
00e1931c  4889c1                  MOV RCX,RAX
00e1931f  4889df                  MOV RDI,RBX
00e19322  4883c478                ADD RSP,0x78
00e19326  5d                      POP RBP
00e19327  c3                      RET
00e19328  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e1932d  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00e19332  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e19337  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e1933c  4883c478                ADD RSP,0x78
00e19340  5d                      POP RBP
00e19341  c3                      RET
00e19342  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e19347  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e1934c  e88f8a65ff              CALL 0x00471de0
00e19351  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e19356  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e1935b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e19360  e95bfeffff              JMP 0x00e191c0
