// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func3
// function_id: FUNC-0xe06160
// entry: 0xe06160  body_end(excl): 0xe0638a
// instructions: 103

00e06160  4c8da42498feffff        LEA R12,[RSP + -0x168]
00e06168  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e0616c  0f860f020000            JBE 0x00e06381
00e06172  55                      PUSH RBP
00e06173  4889e5                  MOV RBP,RSP
00e06176  4881ece0010000          SUB RSP,0x1e0
00e0617d  66440fd6bc24d8010000    MOVQ qword ptr [RSP + 0x1d8],XMM15
00e06187  c684248f01000000        MOV byte ptr [RSP + 0x18f],0x0
00e0618f  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e06193  48898c24d0010000        MOV qword ptr [RSP + 0x1d0],RCX
00e0619b  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e0619f  48899c2490010000        MOV qword ptr [RSP + 0x190],RBX
00e061a7  488b7240                MOV RSI,qword ptr [RDX + 0x40]
00e061ab  4889b42498010000        MOV qword ptr [RSP + 0x198],RSI
00e061b3  488b7a18                MOV RDI,qword ptr [RDX + 0x18]
00e061b7  4889bc24b0010000        MOV qword ptr [RSP + 0x1b0],RDI
00e061bf  4c8b4238                MOV R8,qword ptr [RDX + 0x38]
00e061c3  4c898424c0010000        MOV qword ptr [RSP + 0x1c0],R8
00e061cb  4c8b4a20                MOV R9,qword ptr [RDX + 0x20]
00e061cf  4c898c24b8010000        MOV qword ptr [RSP + 0x1b8],R9
00e061d7  4c8b5250                MOV R10,qword ptr [RDX + 0x50]
00e061db  4c899424c8010000        MOV qword ptr [RSP + 0x1c8],R10
00e061e3  4c8b5a30                MOV R11,qword ptr [RDX + 0x30]
00e061e7  4c899c24a8010000        MOV qword ptr [RSP + 0x1a8],R11
00e061ef  4c8b6248                MOV R12,qword ptr [RDX + 0x48]
00e061f3  4c89a424a0010000        MOV qword ptr [RSP + 0x1a0],R12
00e061fb  0fb65210                MOVZX EDX,byte ptr [RDX + 0x10]
00e061ff  8894248e010000          MOV byte ptr [RSP + 0x18e],DL
00e06206  4c8d2deba7bb00          LEA R13,[0x19c09f8]
00e0620d  4c89ac24d8010000        MOV qword ptr [RSP + 0x1d8],R13
00e06215  c684248f01000001        MOV byte ptr [RSP + 0x18f],0x1
00e0621d  b880969800              MOV EAX,0x989680
00e06222  e819a766ff              CALL 0x00470940
00e06227  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e0622f  488d1d8a421300          LEA RBX,[0xf3a4c0]
00e06236  488d0d73dcce00          LEA RCX,[0x1af3eb0]
00e0623d  0f1f00                  NOP dword ptr [RAX]
00e06240  e8db6f67ff              CALL 0x0047d220
00e06245  888c248d010000          MOV byte ptr [RSP + 0x18d],CL
00e0624c  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e06254  488d1d65421300          LEA RBX,[0xf3a4c0]
00e0625b  488d0d5edcce00          LEA RCX,[0x1af3ec0]
00e06262  e8b96f67ff              CALL 0x0047d220
00e06267  0fb694248e010000        MOVZX EDX,byte ptr [RSP + 0x18e]
00e0626f  84d2                    TEST DL,DL
00e06271  74aa                    JZ 0x00e0621d
00e06273  440fb68c248d010000      MOVZX R9D,byte ptr [RSP + 0x18d]
00e0627c  0f1f4000                NOP dword ptr [RAX]
00e06280  4584c9                  TEST R9B,R9B
00e06283  7498                    JZ 0x00e0621d
00e06285  84c9                    TEST CL,CL
00e06287  7494                    JZ 0x00e0621d
00e06289  488bb424c0010000        MOV RSI,qword ptr [RSP + 0x1c0]
00e06291  488b16                  MOV RDX,qword ptr [RSI]
00e06294  48891424                MOV qword ptr [RSP],RDX
00e06298  4883c608                ADD RSI,0x8
00e0629c  488d7c2408              LEA RDI,[RSP + 0x8]
00e062a1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e062a6  488d6c24f0              LEA RBP,[RSP + -0x10]
00e062ab  e86ae366ff              CALL 0x0047461a
00e062b0  488b6d00                MOV RBP,qword ptr [RBP]
00e062b4  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e062bc  488d1d55d6d000          LEA RBX,[0x1b13918]
00e062c3  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e062cb  488bbc24d0010000        MOV RDI,qword ptr [RSP + 0x1d0]
00e062d3  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e062db  4c8b8424a0010000        MOV R8,qword ptr [RSP + 0x1a0]
00e062e3  e8f8d1ffff              CALL 0x00e034e0
00e062e8  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e062f0  488902                  MOV qword ptr [RDX],RAX
00e062f3  833de632490100          CMP dword ptr [0x022995e0],0x0
00e062fa  7414                    JZ 0x00e06310
00e062fc  0f1f4000                NOP dword ptr [RAX]
00e06300  e8bbd966ff              CALL 0x00473cc0
00e06305  49891b                  MOV qword ptr [R11],RBX
00e06308  488b4208                MOV RAX,qword ptr [RDX + 0x8]
00e0630c  49894308                MOV qword ptr [R11 + 0x8],RAX
00e06310  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e06314  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e0631c  488908                  MOV qword ptr [RAX],RCX
00e0631f  488b0a                  MOV RCX,qword ptr [RDX]
00e06322  4885c9                  TEST RCX,RCX
00e06325  7435                    JZ 0x00e0635c
00e06327  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e0632b  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e06333  48894b08                MOV qword ptr [RBX + 0x8],RCX
00e06337  833da232490100          CMP dword ptr [0x022995e0],0x0
00e0633e  6690                    NOP
00e06340  7410                    JZ 0x00e06352
00e06342  e879d966ff              CALL 0x00473cc0
00e06347  498913                  MOV qword ptr [R11],RDX
00e0634a  488b4b10                MOV RCX,qword ptr [RBX + 0x10]
00e0634e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e06352  48895310                MOV qword ptr [RBX + 0x10],RDX
00e06356  488b00                  MOV RAX,qword ptr [RAX]
00e06359  488903                  MOV qword ptr [RBX],RAX
00e0635c  c684248f01000000        MOV byte ptr [RSP + 0x18f],0x0
00e06364  e8973b0200              CALL 0x00e29f00
00e06369  4881c4e0010000          ADD RSP,0x1e0
00e06370  5d                      POP RBP
00e06371  c3                      RET
00e06381  e8bab966ff              CALL 0x00471d40
00e06386  e9d5fdffff              JMP 0x00e06160
