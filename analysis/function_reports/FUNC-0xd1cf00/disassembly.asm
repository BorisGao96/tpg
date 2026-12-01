// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData.ContentAuditEnabled
// function_id: FUNC-0xd1cf00
// entry: 0xd1cf00  body_end(excl): 0xd1cfbe
// instructions: 48

00d1cf00  4c8d6424e8              LEA R12,[RSP + -0x18]
00d1cf05  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1cf09  0f86a6000000            JBE 0x00d1cfb5
00d1cf0f  55                      PUSH RBP
00d1cf10  4889e5                  MOV RBP,RSP
00d1cf13  4881ec90000000          SUB RSP,0x90
00d1cf1a  488d7c2430              LEA RDI,[RSP + 0x30]
00d1cf1f  488db424a0000000        LEA RSI,[RSP + 0xa0]
00d1cf27  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1cf2c  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1cf31  e8b67775ff              CALL 0x004746ec
00d1cf36  488b6d00                MOV RBP,qword ptr [RBP]
00d1cf3a  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d1cf3f  90                      NOP
00d1cf40  4885d2                  TEST RDX,RDX
00d1cf43  7411                    JZ 0x00d1cf56
00d1cf45  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d1cf4d  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d1cf52  31c0                    XOR EAX,EAX
00d1cf54  eb15                    JMP 0x00d1cf6b
00d1cf56  b801000000              MOV EAX,0x1
00d1cf5b  4881c490000000          ADD RSP,0x90
00d1cf62  5d                      POP RBP
00d1cf63  c3                      RET
00d1cf64  4883c210                ADD RDX,0x10
00d1cf68  48ffc0                  INC RAX
00d1cf6b  4839f0                  CMP RAX,RSI
00d1cf6e  7d41                    JGE 0x00d1cfb1
00d1cf70  48837a080d              CMP qword ptr [RDX + 0x8],0xd
00d1cf75  75ed                    JNZ 0x00d1cf64
00d1cf77  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d1cf7c  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d1cf81  488b02                  MOV RAX,qword ptr [RDX]
00d1cf84  488d1d38e43d00          LEA RBX,[0x10fb3c3]
00d1cf8b  b90d000000              MOV ECX,0xd
00d1cf90  e8eba76eff              CALL 0x00407780
00d1cf95  84c0                    TEST AL,AL
00d1cf97  7511                    JNZ 0x00d1cfaa
00d1cf99  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d1cf9e  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1cfa3  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d1cfa8  ebba                    JMP 0x00d1cf64
00d1cfaa  b801000000              MOV EAX,0x1
00d1cfaf  ebaa                    JMP 0x00d1cf5b
00d1cfb1  31c0                    XOR EAX,EAX
00d1cfb3  eba6                    JMP 0x00d1cf5b
00d1cfb5  e8264e75ff              CALL 0x00471de0
00d1cfba  e941ffffff              JMP 0x00d1cf00
