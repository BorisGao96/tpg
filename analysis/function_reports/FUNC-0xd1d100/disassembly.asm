// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.(*KeyInfoData).ContentAuditEnabled
// function_id: FUNC-0xd1d100
// entry: 0xd1d100  body_end(excl): 0xd1d224
// instructions: 69

00d1d100  4c8d642488              LEA R12,[RSP + -0x78]
00d1d105  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1d109  0f86e4000000            JBE 0x00d1d1f3
00d1d10f  55                      PUSH RBP
00d1d110  4889e5                  MOV RBP,RSP
00d1d113  4881ecf0000000          SUB RSP,0xf0
00d1d11a  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d1d11e  6690                    NOP
00d1d120  4d85e4                  TEST R12,R12
00d1d123  0f85de000000            JNZ 0x00d1d207
00d1d129  4885c0                  TEST RAX,RAX
00d1d12c  0f84bb000000            JZ 0x00d1d1ed
00d1d132  488dbc2490000000        LEA RDI,[RSP + 0x90]
00d1d13a  4889c6                  MOV RSI,RAX
00d1d13d  0f1f00                  NOP dword ptr [RAX]
00d1d140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1d145  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1d14a  e89d7575ff              CALL 0x004746ec
00d1d14f  488b6d00                MOV RBP,qword ptr [RBP]
00d1d153  488d7c2430              LEA RDI,[RSP + 0x30]
00d1d158  488db42490000000        LEA RSI,[RSP + 0x90]
00d1d160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1d165  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1d16a  e87d7575ff              CALL 0x004746ec
00d1d16f  488b6d00                MOV RBP,qword ptr [RBP]
00d1d173  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d1d178  4885d2                  TEST RDX,RDX
00d1d17b  7411                    JZ 0x00d1d18e
00d1d17d  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d1d185  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d1d18a  31c0                    XOR EAX,EAX
00d1d18c  eb15                    JMP 0x00d1d1a3
00d1d18e  b801000000              MOV EAX,0x1
00d1d193  4881c4f0000000          ADD RSP,0xf0
00d1d19a  5d                      POP RBP
00d1d19b  c3                      RET
00d1d19c  4883c210                ADD RDX,0x10
00d1d1a0  48ffc0                  INC RAX
00d1d1a3  4839f0                  CMP RAX,RSI
00d1d1a6  7d41                    JGE 0x00d1d1e9
00d1d1a8  48837a080d              CMP qword ptr [RDX + 0x8],0xd
00d1d1ad  75ed                    JNZ 0x00d1d19c
00d1d1af  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d1d1b4  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d1d1b9  488b02                  MOV RAX,qword ptr [RDX]
00d1d1bc  488d1d00e23d00          LEA RBX,[0x10fb3c3]
00d1d1c3  b90d000000              MOV ECX,0xd
00d1d1c8  e8b3a56eff              CALL 0x00407780
00d1d1cd  84c0                    TEST AL,AL
00d1d1cf  7511                    JNZ 0x00d1d1e2
00d1d1d1  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d1d1d6  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1d1db  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d1d1e0  ebba                    JMP 0x00d1d19c
00d1d1e2  b801000000              MOV EAX,0x1
00d1d1e7  ebaa                    JMP 0x00d1d193
00d1d1e9  31c0                    XOR EAX,EAX
00d1d1eb  eba6                    JMP 0x00d1d193
00d1d1ed  e88e116fff              CALL 0x0040e380
00d1d1f3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d1f8  e8e34b75ff              CALL 0x00471de0
00d1d1fd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d202  e9f9feffff              JMP 0x00d1d100
00d1d207  4c8dac2400010000        LEA R13,[RSP + 0x100]
00d1d20f  4d392c24                CMP qword ptr [R12],R13
00d1d213  0f8510ffffff            JNZ 0x00d1d129
00d1d219  49892424                MOV qword ptr [R12],RSP
00d1d21d  0f1f00                  NOP dword ptr [RAX]
00d1d220  e904ffffff              JMP 0x00d1d129
