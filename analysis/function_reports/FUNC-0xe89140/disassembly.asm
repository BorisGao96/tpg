// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser.func1
// function_id: FUNC-0xe89140
// entry: 0xe89140  body_end(excl): 0xe892a5
// instructions: 84

00e89140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00e89144  0f8634010000            JBE 0x00e8927e
00e8914a  55                      PUSH RBP
00e8914b  4889e5                  MOV RBP,RSP
00e8914e  4883ec68                SUB RSP,0x68
00e89152  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00e8915a  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00e89160  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e89165  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e89169  4c8b5248                MOV R10,qword ptr [RDX + 0x48]
00e8916d  4c8b5a10                MOV R11,qword ptr [RDX + 0x10]
00e89171  4c8b6218                MOV R12,qword ptr [RDX + 0x18]
00e89175  4c8b6a28                MOV R13,qword ptr [RDX + 0x28]
00e89179  4c8b7a30                MOV R15,qword ptr [RDX + 0x30]
00e8917d  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00e89181  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00e89185  4c89df                  MOV RDI,R11
00e89188  4c8d1d096bb300          LEA R11,[0x19bfc98]
00e8918f  4c895c2460              MOV qword ptr [RSP + 0x60],R11
00e89194  c644243701              MOV byte ptr [RSP + 0x37],0x1
00e89199  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00e8919f  4c8d1d1a010000          LEA R11,[0xe892c0]
00e891a6  4c895c2448              MOV qword ptr [RSP + 0x48],R11
00e891ab  4c894c2450              MOV qword ptr [RSP + 0x50],R9
00e891b0  4c8d4c2448              LEA R9,[RSP + 0x48]
00e891b5  4c894c2458              MOV qword ptr [RSP + 0x58],R9
00e891ba  c644243703              MOV byte ptr [RSP + 0x37],0x3
00e891bf  90                      NOP
00e891c0  4d85d2                  TEST R10,R10
00e891c3  0f84a4000000            JZ 0x00e8926d
00e891c9  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e891ce  4c89642438              MOV qword ptr [RSP + 0x38],R12
00e891d3  48897c2440              MOV qword ptr [RSP + 0x40],RDI
00e891d8  488b02                  MOV RAX,qword ptr [RDX]
00e891db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e891e0  4983faff                CMP R10,-0x1
00e891e4  7507                    JNZ 0x00e891ed
00e891e6  48f7d8                  NEG RAX
00e891e9  31d2                    XOR EDX,EDX
00e891eb  eb05                    JMP 0x00e891f2
00e891ed  4899                    CQO
00e891ef  49f7fa                  IDIV R10
00e891f2  4889df                  MOV RDI,RBX
00e891f5  4989c0                  MOV R8,RAX
00e891f8  4c89e8                  MOV RAX,R13
00e891fb  4c89fb                  MOV RBX,R15
00e891fe  4889ca                  MOV RDX,RCX
00e89201  4889f1                  MOV RCX,RSI
00e89204  4889d6                  MOV RSI,RDX
00e89207  e814010000              CALL 0x00e89320
00e8920c  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e89211  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e89216  4839ca                  CMP RDX,RCX
00e89219  734a                    JNC 0x00e89265
00e8921b  48c1e204                SHL RDX,0x4
00e8921f  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e89224  48895c1108              MOV qword ptr [RCX + RDX*0x1 + 0x8],RBX
00e89229  833db003410100          CMP dword ptr [0x022995e0],0x0
00e89230  7410                    JZ 0x00e89242
00e89232  e889aa5eff              CALL 0x00473cc0
00e89237  498903                  MOV qword ptr [R11],RAX
00e8923a  488b1c11                MOV RBX,qword ptr [RCX + RDX*0x1]
00e8923e  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e89242  48890411                MOV qword ptr [RCX + RDX*0x1],RAX
00e89246  c644243701              MOV byte ptr [RSP + 0x37],0x1
00e8924b  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e89250  488b02                  MOV RAX,qword ptr [RDX]
00e89253  ffd0                    CALL RAX
00e89255  c644243700              MOV byte ptr [RSP + 0x37],0x0
00e8925a  e8c1830100              CALL 0x00ea1620
00e8925f  4883c468                ADD RSP,0x68
00e89263  5d                      POP RBP
00e89264  c3                      RET
00e89265  4889d0                  MOV RAX,RDX
00e89268  e8f3ad5eff              CALL 0x00474060
00e8926d  e82e245bff              CALL 0x0043b6a0
00e8927e  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e89283  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e89288  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e8928d  e8ae8a5eff              CALL 0x00471d40
00e89292  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e89297  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e8929c  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e892a1  e99afeffff              JMP 0x00e89140
