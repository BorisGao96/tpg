// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData.BehaviorAuditEnabled
// function_id: FUNC-0xd1ce40
// entry: 0xd1ce40  body_end(excl): 0xd1cefe
// instructions: 48

00d1ce40  4c8d6424e8              LEA R12,[RSP + -0x18]
00d1ce45  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1ce49  0f86a6000000            JBE 0x00d1cef5
00d1ce4f  55                      PUSH RBP
00d1ce50  4889e5                  MOV RBP,RSP
00d1ce53  4881ec90000000          SUB RSP,0x90
00d1ce5a  488d7c2430              LEA RDI,[RSP + 0x30]
00d1ce5f  488db424a0000000        LEA RSI,[RSP + 0xa0]
00d1ce67  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1ce6c  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1ce71  e8767875ff              CALL 0x004746ec
00d1ce76  488b6d00                MOV RBP,qword ptr [RBP]
00d1ce7a  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d1ce7f  90                      NOP
00d1ce80  4885d2                  TEST RDX,RDX
00d1ce83  7411                    JZ 0x00d1ce96
00d1ce85  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d1ce8d  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d1ce92  31c0                    XOR EAX,EAX
00d1ce94  eb15                    JMP 0x00d1ceab
00d1ce96  b801000000              MOV EAX,0x1
00d1ce9b  4881c490000000          ADD RSP,0x90
00d1cea2  5d                      POP RBP
00d1cea3  c3                      RET
00d1cea4  4883c210                ADD RDX,0x10
00d1cea8  48ffc0                  INC RAX
00d1ceab  4839f0                  CMP RAX,RSI
00d1ceae  7d41                    JGE 0x00d1cef1
00d1ceb0  48837a080e              CMP qword ptr [RDX + 0x8],0xe
00d1ceb5  75ed                    JNZ 0x00d1cea4
00d1ceb7  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d1cebc  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d1cec1  488b02                  MOV RAX,qword ptr [RDX]
00d1cec4  488d1dc8f33d00          LEA RBX,[0x10fc293]
00d1cecb  b90e000000              MOV ECX,0xe
00d1ced0  e8aba86eff              CALL 0x00407780
00d1ced5  84c0                    TEST AL,AL
00d1ced7  7511                    JNZ 0x00d1ceea
00d1ced9  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d1cede  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1cee3  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d1cee8  ebba                    JMP 0x00d1cea4
00d1ceea  b801000000              MOV EAX,0x1
00d1ceef  ebaa                    JMP 0x00d1ce9b
00d1cef1  31c0                    XOR EAX,EAX
00d1cef3  eba6                    JMP 0x00d1ce9b
00d1cef5  e8e64e75ff              CALL 0x00471de0
00d1cefa  e941ffffff              JMP 0x00d1ce40
