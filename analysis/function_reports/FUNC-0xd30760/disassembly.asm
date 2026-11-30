// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).Close
// function_id: FUNC-0xd30760
// entry: 0xd30760  body_end(excl): 0xd308b5
// instructions: 68

00d30760  4c8d6424c0              LEA R12,[RSP + -0x40]
00d30765  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d30769  0f8633010000            JBE 0x00d308a2
00d3076f  55                      PUSH RBP
00d30770  4889e5                  MOV RBP,RSP
00d30773  4881ecb8000000          SUB RSP,0xb8
00d3077a  66440fd6bc24b0000000    MOVQ qword ptr [RSP + 0xb0],XMM15
00d30784  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00d3078c  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d30791  8400                    TEST byte ptr [RAX],AL
00d30793  488d4838                LEA RCX,[RAX + 0x38]
00d30797  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00d3079c  4889c8                  MOV RAX,RCX
00d3079f  90                      NOP
00d307a0  e8dbfa74ff              CALL 0x00480280
00d307a5  440f117c2440            MOVUPS xmmword ptr [RSP + 0x40],XMM15
00d307ab  488d0d0e010000          LEA RCX,[0xd308c0]
00d307b2  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00d307b7  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00d307bc  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d307c1  488d4c2440              LEA RCX,[RSP + 0x40]
00d307c6  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00d307ce  c644242701              MOV byte ptr [RSP + 0x27],0x1
00d307d3  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00d307db  488b5930                MOV RBX,qword ptr [RCX + 0x30]
00d307df  488d7c2450              LEA RDI,[RSP + 0x50]
00d307e4  488d7fe0                LEA RDI,[RDI + -0x20]
00d307e8  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d307ed  488d6c24f0              LEA RBP,[RSP + -0x10]
00d307f2  e8943b74ff              CALL 0x0047438b
00d307f7  488b6d00                MOV RBP,qword ptr [RBP]
00d307fb  488d05debe2500          LEA RAX,[0xf8c6e0]
00d30802  488d4c2450              LEA RCX,[RSP + 0x50]
00d30807  e8b4396eff              CALL 0x004141c0
00d3080c  eb61                    JMP 0x00d3086f
00d3080e  488b0e                  MOV RCX,qword ptr [RSI]
00d30811  48894c2430              MOV qword ptr [RSP + 0x30],RCX
00d30816  488b7e08                MOV RDI,qword ptr [RSI + 0x8]
00d3081a  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00d3081f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d30827  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d3082b  488d05aebe2500          LEA RAX,[0xf8c6e0]
00d30832  e8896e6eff              CALL 0x004176c0
00d30837  488b00                  MOV RAX,qword ptr [RAX]
00d3083a  e8810c0000              CALL 0x00d314c0
00d3083f  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00d30847  488b5a30                MOV RBX,qword ptr [RDX + 0x30]
00d3084b  488d058ebe2500          LEA RAX,[0xf8c6e0]
00d30852  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d30857  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00d3085c  0f1f4000                NOP dword ptr [RAX]
00d30860  e81b7a6eff              CALL 0x00418280
00d30865  488d442450              LEA RAX,[RSP + 0x50]
00d3086a  e8f13b6eff              CALL 0x00414460
00d3086f  488b742450              MOV RSI,qword ptr [RSP + 0x50]
00d30874  4885f6                  TEST RSI,RSI
00d30877  7595                    JNZ 0x00d3080e
00d30879  c644242700              MOV byte ptr [RSP + 0x27],0x0
00d3087e  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00d30886  488b02                  MOV RAX,qword ptr [RDX]
00d30889  ffd0                    CALL RAX
00d3088b  4881c4b8000000          ADD RSP,0xb8
00d30892  5d                      POP RBP
00d30893  c3                      RET
00d308a2  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d308a7  e8341574ff              CALL 0x00471de0
00d308ac  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d308b1  e9aafeffff              JMP 0x00d30760
