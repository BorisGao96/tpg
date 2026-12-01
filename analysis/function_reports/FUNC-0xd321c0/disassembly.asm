// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.selectSecurityAction
// function_id: FUNC-0xd321c0
// entry: 0xd321c0  body_end(excl): 0xd3239c
// instructions: 99

00d321c0  4c8d6424d0              LEA R12,[RSP + -0x30]
00d321c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d321c9  0f86a6010000            JBE 0x00d32375
00d321cf  55                      PUSH RBP
00d321d0  4889e5                  MOV RBP,RSP
00d321d3  4881eca8000000          SUB RSP,0xa8
00d321da  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00d321e2  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00d321ea  488d7c2448              LEA RDI,[RSP + 0x48]
00d321ef  488d7fe0                LEA RDI,[RDI + -0x20]
00d321f3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d321fc  0f1f4000                NOP dword ptr [RAX]
00d32200  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d32205  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3220a  e87c2174ff              CALL 0x0047438b
00d3220f  488b6d00                MOV RBP,qword ptr [RBP]
00d32213  48c744245006000000      MOV qword ptr [RSP + 0x50],0x6
00d3221c  488d0d69073c00          LEA RCX,[0x10f298c]
00d32223  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d32228  48c744246005000000      MOV qword ptr [RSP + 0x60],0x5
00d32231  488d0d9fd03b00          LEA RCX,[0x10ef2d7]
00d32238  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d3223d  48c744247006000000      MOV qword ptr [RSP + 0x70],0x6
00d32246  488d0d45073c00          LEA RCX,[0x10f2992]
00d3224d  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00d32252  48c784248000000008000000  MOV qword ptr [RSP + 0x80],0x8
00d3225e  488d0d0a393c00          LEA RCX,[0x10f5b6f]
00d32265  48894c2478              MOV qword ptr [RSP + 0x78],RCX
00d3226a  48c784249000000007000000  MOV qword ptr [RSP + 0x90],0x7
00d32276  488d0de51f3c00          LEA RCX,[0x10f4262]
00d3227d  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d32285  48c78424a000000004000000  MOV qword ptr [RSP + 0xa0],0x4
00d32291  488d0d63873b00          LEA RCX,[0x10ea9fb]
00d32298  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00d322a0  488d4c2448              LEA RCX,[RSP + 0x48]
00d322a5  31d2                    XOR EDX,EDX
00d322a7  eb0a                    JMP 0x00d322b3
00d322a9  4883c110                ADD RCX,0x10
00d322ad  48ffc2                  INC RDX
00d322b0  4c89c0                  MOV RAX,R8
00d322b3  4883fa06                CMP RDX,0x6
00d322b7  7d23                    JGE 0x00d322dc
00d322b9  4889542428              MOV qword ptr [RSP + 0x28],RDX
00d322be  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d322c3  488b31                  MOV RSI,qword ptr [RCX]
00d322c6  4889742430              MOV qword ptr [RSP + 0x30],RSI
00d322cb  488b7908                MOV RDI,qword ptr [RCX + 0x8]
00d322cf  48897c2418              MOV qword ptr [RSP + 0x18],RDI
00d322d4  4989c0                  MOV R8,RAX
00d322d7  4531c9                  XOR R9D,R9D
00d322da  eb44                    JMP 0x00d32320
00d322dc  31c0                    XOR EAX,EAX
00d322de  31db                    XOR EBX,EBX
00d322e0  4881c4a8000000          ADD RSP,0xa8
00d322e7  5d                      POP RBP
00d322e8  c3                      RET
00d322e9  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d322ee  4883c010                ADD RAX,0x10
00d322f2  4c8b4c2420              MOV R9,qword ptr [RSP + 0x20]
00d322f7  49ffc1                  INC R9
00d322fa  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00d322ff  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d32304  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00d3230c  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d32311  488b7c2418              MOV RDI,qword ptr [RSP + 0x18]
00d32316  4c8b8424b8000000        MOV R8,qword ptr [RSP + 0xb8]
00d3231e  6690                    NOP
00d32320  4c39cb                  CMP RBX,R9
00d32323  7e84                    JLE 0x00d322a9
00d32325  4c894c2420              MOV qword ptr [RSP + 0x20],R9
00d3232a  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d3232f  488b08                  MOV RCX,qword ptr [RAX]
00d32332  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00d32336  4889c8                  MOV RAX,RCX
00d32339  e862000000              CALL 0x00d323a0
00d3233e  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d32343  4839cb                  CMP RBX,RCX
00d32346  75a1                    JNZ 0x00d322e9
00d32348  4889d9                  MOV RCX,RBX
00d3234b  488b5c2430              MOV RBX,qword ptr [RSP + 0x30]
00d32350  e82b546dff              CALL 0x00407780
00d32355  84c0                    TEST AL,AL
00d32357  7509                    JNZ 0x00d32362
00d32359  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d3235e  6690                    NOP
00d32360  eb87                    JMP 0x00d322e9
00d32362  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d32367  488b5c2418              MOV RBX,qword ptr [RSP + 0x18]
00d3236c  4881c4a8000000          ADD RSP,0xa8
00d32373  5d                      POP RBP
00d32374  c3                      RET
00d32375  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d3237a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d3237f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d32384  e857fa73ff              CALL 0x00471de0
00d32389  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d3238e  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d32393  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d32398  e923feffff              JMP 0x00d321c0
