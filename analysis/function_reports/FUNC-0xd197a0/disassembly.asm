// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.ReportCostInt
// function_id: FUNC-0xd197a0
// entry: 0xd197a0  body_end(excl): 0xd19844
// instructions: 47

00d197a0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d197a4  0f867c000000            JBE 0x00d19826
00d197aa  55                      PUSH RBP
00d197ab  4889e5                  MOV RBP,RSP
00d197ae  4883ec18                SUB RSP,0x18
00d197b2  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d197b7  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d197bc  0f1f4000                NOP dword ptr [RAX]
00d197c0  e8fbdcffff              CALL 0x00d174c0
00d197c5  84c0                    TEST AL,AL
00d197c7  7542                    JNZ 0x00d1980b
00d197c9  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d197ce  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d197d2  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d197d7  488d1deffa3d00          LEA RBX,[0x10f92cd]
00d197de  b90b000000              MOV ECX,0xb
00d197e3  ffd2                    CALL RDX
00d197e5  84c9                    TEST CL,CL
00d197e7  741a                    JZ 0x00d19803
00d197e9  4885c0                  TEST RAX,RAX
00d197ec  7415                    JZ 0x00d19803
00d197ee  488d150b0f2200          LEA RDX,[0xf3a700]
00d197f5  4839d0                  CMP RAX,RDX
00d197f8  7519                    JNZ 0x00d19813
00d197fa  488b03                  MOV RAX,qword ptr [RBX]
00d197fd  4883c418                ADD RSP,0x18
00d19801  5d                      POP RBP
00d19802  c3                      RET
00d19803  31c0                    XOR EAX,EAX
00d19805  4883c418                ADD RSP,0x18
00d19809  5d                      POP RBP
00d1980a  c3                      RET
00d1980b  31c0                    XOR EAX,EAX
00d1980d  4883c418                ADD RSP,0x18
00d19811  5d                      POP RBP
00d19812  c3                      RET
00d19813  4889d3                  MOV RBX,RDX
00d19816  488d0d03b32500          LEA RCX,[0xf74b20]
00d1981d  0f1f00                  NOP dword ptr [RAX]
00d19820  e81b616fff              CALL 0x0040f940
00d19826  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d1982b  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19830  e8ab8575ff              CALL 0x00471de0
00d19835  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d1983a  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d1983f  90                      NOP
00d19840  e95bffffff              JMP 0x00d197a0
