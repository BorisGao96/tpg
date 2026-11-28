// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.contentAuditEnabledForContext
// function_id: FUNC-0xdf5440
// entry: 0xdf5440  body_end(excl): 0xdf557e
// instructions: 75

00df5440  4c8d642488              LEA R12,[RSP + -0x78]
00df5445  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00df5449  0f8609010000            JBE 0x00df5558
00df544f  55                      PUSH RBP
00df5450  4889e5                  MOV RBP,RSP
00df5453  4881ecf0000000          SUB RSP,0xf0
00df545a  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00df5462  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00df546a  888c2410010000          MOV byte ptr [RSP + 0x110],CL
00df5471  e80a92f2ff              CALL 0x00d1e680
00df5476  0fb68c2410010000        MOVZX ECX,byte ptr [RSP + 0x110]
00df547e  6690                    NOP
00df5480  84c9                    TEST CL,CL
00df5482  7478                    JZ 0x00df54fc
00df5484  4885c0                  TEST RAX,RAX
00df5487  746c                    JZ 0x00df54f5
00df5489  488d7020                LEA RSI,[RAX + 0x20]
00df548d  488dbc2490000000        LEA RDI,[RSP + 0x90]
00df5495  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00df549e  6690                    NOP
00df54a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df54a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df54aa  e83df267ff              CALL 0x004746ec
00df54af  488b6d00                MOV RBP,qword ptr [RBP]
00df54b3  488d7c2430              LEA RDI,[RSP + 0x30]
00df54b8  488db42490000000        LEA RSI,[RSP + 0x90]
00df54c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00df54c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00df54ca  e81df267ff              CALL 0x004746ec
00df54cf  488b6d00                MOV RBP,qword ptr [RBP]
00df54d3  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00df54d8  4885d2                  TEST RDX,RDX
00df54db  7411                    JZ 0x00df54ee
00df54dd  488bb42480000000        MOV RSI,qword ptr [RSP + 0x80]
00df54e5  4889742420              MOV qword ptr [RSP + 0x20],RSI
00df54ea  31c0                    XOR EAX,EAX
00df54ec  eb20                    JMP 0x00df550e
00df54ee  b801000000              MOV EAX,0x1
00df54f3  eb09                    JMP 0x00df54fe
00df54f5  b801000000              MOV EAX,0x1
00df54fa  eb02                    JMP 0x00df54fe
00df54fc  31c0                    XOR EAX,EAX
00df54fe  4881c4f0000000          ADD RSP,0xf0
00df5505  5d                      POP RBP
00df5506  c3                      RET
00df5507  4883c210                ADD RDX,0x10
00df550b  48ffc0                  INC RAX
00df550e  4839f0                  CMP RAX,RSI
00df5511  7d41                    JGE 0x00df5554
00df5513  48837a080d              CMP qword ptr [RDX + 0x8],0xd
00df5518  75ed                    JNZ 0x00df5507
00df551a  4889442418              MOV qword ptr [RSP + 0x18],RAX
00df551f  4889542428              MOV qword ptr [RSP + 0x28],RDX
00df5524  488b02                  MOV RAX,qword ptr [RDX]
00df5527  488d1d955e3000          LEA RBX,[0x10fb3c3]
00df552e  b90d000000              MOV ECX,0xd
00df5533  e8482261ff              CALL 0x00407780
00df5538  84c0                    TEST AL,AL
00df553a  7511                    JNZ 0x00df554d
00df553c  488b442418              MOV RAX,qword ptr [RSP + 0x18]
00df5541  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00df5546  488b742420              MOV RSI,qword ptr [RSP + 0x20]
00df554b  ebba                    JMP 0x00df5507
00df554d  b801000000              MOV EAX,0x1
00df5552  ebaa                    JMP 0x00df54fe
00df5554  31c0                    XOR EAX,EAX
00df5556  eba6                    JMP 0x00df54fe
00df5558  4889442408              MOV qword ptr [RSP + 0x8],RAX
00df555d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00df5562  884c2418                MOV byte ptr [RSP + 0x18],CL
00df5566  e875c867ff              CALL 0x00471de0
00df556b  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00df5570  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00df5575  0fb64c2418              MOVZX ECX,byte ptr [RSP + 0x18]
00df557a  e9c1feffff              JMP 0x00df5440
