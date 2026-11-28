// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1
// function_id: FUNC-0xe99300
// entry: 0xe99300  body_end(excl): 0xe99449
// instructions: 59

00e99300  4c8da424d8feffff        LEA R12,[RSP + -0x128]
00e99308  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9930c  0f862a010000            JBE 0x00e9943c
00e99312  55                      PUSH RBP
00e99313  4889e5                  MOV RBP,RSP
00e99316  4881eca0010000          SUB RSP,0x1a0
00e9931d  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e99326  c684247701000000        MOV byte ptr [RSP + 0x177],0x0
00e9932e  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e99332  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00e99336  488b5a20                MOV RBX,qword ptr [RDX + 0x20]
00e9933a  488b7230                MOV RSI,qword ptr [RDX + 0x30]
00e9933e  488b4a28                MOV RCX,qword ptr [RDX + 0x28]
00e99342  4c8d4e08                LEA R9,[RSI + 0x8]
00e99346  488b5210                MOV RDX,qword ptr [RDX + 0x10]
00e9934a  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e99352  4c8d151769b200          LEA R10,[0x19bfc70]
00e99359  4c89942490010000        MOV qword ptr [RSP + 0x190],R10
00e99361  c684247701000001        MOV byte ptr [RSP + 0x177],0x1
00e99369  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e99372  4c8d15e7000000          LEA R10,[0xe99460]
00e99379  4c89942480010000        MOV qword ptr [RSP + 0x180],R10
00e99381  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e99389  4c8d842480010000        LEA R8,[RSP + 0x180]
00e99391  4c89842498010000        MOV qword ptr [RSP + 0x198],R8
00e99399  c684247701000003        MOV byte ptr [RSP + 0x177],0x3
00e993a1  4c8b06                  MOV R8,qword ptr [RSI]
00e993a4  4c890424                MOV qword ptr [RSP],R8
00e993a8  488d7c2408              LEA RDI,[RSP + 0x8]
00e993ad  4c89ce                  MOV RSI,R9
00e993b0  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e993b9  0f1f8000000000          NOP dword ptr [RAX]
00e993c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e993c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e993ca  e84bb25dff              CALL 0x0047461a
00e993cf  488b6d00                MOV RBP,qword ptr [RBP]
00e993d3  e8e8e8ffff              CALL 0x00e97cc0
00e993d8  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e993e0  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e993e4  833df501400100          CMP dword ptr [0x022995e0],0x0
00e993eb  740f                    JZ 0x00e993fc
00e993ed  e8cea85dff              CALL 0x00473cc0
00e993f2  498903                  MOV qword ptr [R11],RAX
00e993f5  488b0a                  MOV RCX,qword ptr [RDX]
00e993f8  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e993fc  488902                  MOV qword ptr [RDX],RAX
00e993ff  c684247701000001        MOV byte ptr [RSP + 0x177],0x1
00e99407  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e9940f  488b02                  MOV RAX,qword ptr [RDX]
00e99412  ffd0                    CALL RAX
00e99414  c684247701000000        MOV byte ptr [RSP + 0x177],0x0
00e9941c  0f1f4000                NOP dword ptr [RAX]
00e99420  e87b7d0000              CALL 0x00ea11a0
00e99425  4881c4a0010000          ADD RSP,0x1a0
00e9942c  5d                      POP RBP
00e9942d  c3                      RET
00e9943c  0f1f4000                NOP dword ptr [RAX]
00e99440  e8fb885dff              CALL 0x00471d40
00e99445  e9b6feffff              JMP 0x00e99300
