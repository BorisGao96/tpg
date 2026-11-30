// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/intid::app/internal/pkg/intid.IsRetrievalEmptyBool
// function_id: FUNC-0xd19e60
// entry: 0xd19e60  body_end(excl): 0xd19f06
// instructions: 45

00d19e60  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d19e64  0f867f000000            JBE 0x00d19ee9
00d19e6a  55                      PUSH RBP
00d19e6b  4889e5                  MOV RBP,RSP
00d19e6e  4883ec18                SUB RSP,0x18
00d19e72  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d19e77  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00d19e7c  0f1f4000                NOP dword ptr [RAX]
00d19e80  e83bd6ffff              CALL 0x00d174c0
00d19e85  84c0                    TEST AL,AL
00d19e87  7545                    JNZ 0x00d19ece
00d19e89  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d19e8e  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00d19e92  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d19e97  488d1df16b3e00          LEA RBX,[0x1100a8f]
00d19e9e  b912000000              MOV ECX,0x12
00d19ea3  ffd2                    CALL RDX
00d19ea5  84c9                    TEST CL,CL
00d19ea7  741a                    JZ 0x00d19ec3
00d19ea9  4885c0                  TEST RAX,RAX
00d19eac  7415                    JZ 0x00d19ec3
00d19eae  488d154b062200          LEA RDX,[0xf3a500]
00d19eb5  4839d0                  CMP RAX,RDX
00d19eb8  751f                    JNZ 0x00d19ed9
00d19eba  0fb603                  MOVZX EAX,byte ptr [RBX]
00d19ebd  4883c418                ADD RSP,0x18
00d19ec1  5d                      POP RBP
00d19ec2  c3                      RET
00d19ec3  b801000000              MOV EAX,0x1
00d19ec8  4883c418                ADD RSP,0x18
00d19ecc  5d                      POP RBP
00d19ecd  c3                      RET
00d19ece  b801000000              MOV EAX,0x1
00d19ed3  4883c418                ADD RSP,0x18
00d19ed7  5d                      POP RBP
00d19ed8  c3                      RET
00d19ed9  4889d3                  MOV RBX,RDX
00d19edc  488d0d3dac2500          LEA RCX,[0xf74b20]
00d19ee3  e8585a6fff              CALL 0x0040f940
00d19ee9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d19eee  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d19ef3  e8e87e75ff              CALL 0x00471de0
00d19ef8  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d19efd  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d19f02  e959ffffff              JMP 0x00d19e60
