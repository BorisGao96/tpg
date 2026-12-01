// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.(*KeyInfoData).BehaviorAuditEnabled
// function_id: FUNC-0xd1cfc0
// entry: 0xd1cfc0  body_end(excl): 0xd1d0e4
// instructions: 69

00d1cfc0  4c8d642488              LEA R12,[RSP + -0x78]
00d1cfc5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d1cfc9  0f86e4000000            JBE 0x00d1d0b3
00d1cfcf  55                      PUSH RBP
00d1cfd0  4889e5                  MOV RBP,RSP
00d1cfd3  4881ecf0000000          SUB RSP,0xf0
00d1cfda  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d1cfde  6690                    NOP
00d1cfe0  4d85e4                  TEST R12,R12
00d1cfe3  0f85de000000            JNZ 0x00d1d0c7
00d1cfe9  4885c0                  TEST RAX,RAX
00d1cfec  0f84bb000000            JZ 0x00d1d0ad
00d1cff2  488dbc2490000000        LEA RDI,[RSP + 0x90]
00d1cffa  4889c6                  MOV RSI,RAX
00d1cffd  0f1f00                  NOP dword ptr [RAX]
00d1d000  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1d005  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1d00a  e8dd7675ff              CALL 0x004746ec
00d1d00f  488b6d00                MOV RBP,qword ptr [RBP]
00d1d013  488d7c2430              LEA RDI,[RSP + 0x30]
00d1d018  488db42490000000        LEA RSI,[RSP + 0x90]
00d1d020  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d1d025  488d6c24f0              LEA RBP,[RSP + -0x10]
00d1d02a  e8bd7675ff              CALL 0x004746ec
00d1d02f  488b6d00                MOV RBP,qword ptr [RBP]
00d1d033  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00d1d038  4885d2                  TEST RDX,RDX
00d1d03b  7411                    JZ 0x00d1d04e
00d1d03d  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00d1d045  4889742420              MOV qword ptr [RSP + 0x20],RSI
00d1d04a  31c0                    XOR EAX,EAX
00d1d04c  eb15                    JMP 0x00d1d063
00d1d04e  b801000000              MOV EAX,0x1
00d1d053  4881c4f0000000          ADD RSP,0xf0
00d1d05a  5d                      POP RBP
00d1d05b  c3                      RET
00d1d05c  4883c210                ADD RDX,0x10
00d1d060  48ffc0                  INC RAX
00d1d063  4839f0                  CMP RAX,RSI
00d1d066  7d41                    JGE 0x00d1d0a9
00d1d068  48837a080e              CMP qword ptr [RDX + 0x8],0xe
00d1d06d  75ed                    JNZ 0x00d1d05c
00d1d06f  4889442418              MOV qword ptr [RSP + 0x18],RAX
00d1d074  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d1d079  488b02                  MOV RAX,qword ptr [RDX]
00d1d07c  488d1d10f23d00          LEA RBX,[0x10fc293]
00d1d083  b90e000000              MOV ECX,0xe
00d1d088  e8f3a66eff              CALL 0x00407780
00d1d08d  84c0                    TEST AL,AL
00d1d08f  7511                    JNZ 0x00d1d0a2
00d1d091  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00d1d096  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d1d09b  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00d1d0a0  ebba                    JMP 0x00d1d05c
00d1d0a2  b801000000              MOV EAX,0x1
00d1d0a7  ebaa                    JMP 0x00d1d053
00d1d0a9  31c0                    XOR EAX,EAX
00d1d0ab  eba6                    JMP 0x00d1d053
00d1d0ad  e8ce126fff              CALL 0x0040e380
00d1d0b3  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1d0b8  e8234d75ff              CALL 0x00471de0
00d1d0bd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1d0c2  e9f9feffff              JMP 0x00d1cfc0
00d1d0c7  4c8dac2400010000        LEA R13,[RSP + 0x100]
00d1d0cf  4d392c24                CMP qword ptr [R12],R13
00d1d0d3  0f8510ffffff            JNZ 0x00d1cfe9
00d1d0d9  49892424                MOV qword ptr [R12],RSP
00d1d0dd  0f1f00                  NOP dword ptr [RAX]
00d1d0e0  e904ffffff              JMP 0x00d1cfe9
