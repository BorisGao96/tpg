// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm
// function_id: FUNC-0xd257c0
// entry: 0xd257c0  body_end(excl): 0xd2585b
// instructions: 39

00d257c0  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d257c4  766e                    JBE 0x00d25834
00d257c6  55                      PUSH RBP
00d257c7  4889e5                  MOV RBP,RSP
00d257ca  4883ec18                SUB RSP,0x18
00d257ce  4d8b6620                MOV R12,qword ptr [R14 + 0x20]
00d257d2  4d85e4                  TEST R12,R12
00d257d5  7571                    JNZ 0x00d25848
00d257d7  4889442428              MOV qword ptr [RSP + 0x28],RAX
00d257dc  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00d257e0  48894c2410              MOV qword ptr [RSP + 0x10],RCX
00d257e5  488d05d4dc2d00          LEA RAX,[0x10034c0]
00d257ec  e88fcb6eff              CALL 0x00412380
00d257f1  488d0de85b1000          LEA RCX,[0xe2b3e0]
00d257f8  488908                  MOV qword ptr [RAX],RCX
00d257fb  833dde3d570100          CMP dword ptr [0x022995e0],0x0
00d25802  750c                    JNZ 0x00d25810
00d25804  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d25809  488b542410              MOV RDX,qword ptr [RSP + 0x10]
00d2580e  eb16                    JMP 0x00d25826
00d25810  e8abe474ff              CALL 0x00473cc0
00d25815  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d2581a  49890b                  MOV qword ptr [R11],RCX
00d2581d  488b542410              MOV RDX,qword ptr [RSP + 0x10]
00d25822  49895308                MOV qword ptr [R11 + 0x8],RDX
00d25826  48894808                MOV qword ptr [RAX + 0x8],RCX
00d2582a  48895010                MOV qword ptr [RAX + 0x10],RDX
00d2582e  4883c418                ADD RSP,0x18
00d25832  5d                      POP RBP
00d25833  c3                      RET
00d25834  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d25839  e802c574ff              CALL 0x00471d40
00d2583e  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d25843  e978ffffff              JMP 0x00d257c0
00d25848  4c8d6c2428              LEA R13,[RSP + 0x28]
00d2584d  4d392c24                CMP qword ptr [R12],R13
00d25851  7584                    JNZ 0x00d257d7
00d25853  49892424                MOV qword ptr [R12],RSP
00d25857  e97bffffff              JMP 0x00d257d7
