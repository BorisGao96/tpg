// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.generateAuthorizationHeader
// function_id: FUNC-0xd44680
// entry: 0xd44680  body_end(excl): 0xd448a6
// instructions: 114

00d44680  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d44684  0f86c3010000            JBE 0x00d4484d
00d4468a  55                      PUSH RBP
00d4468b  4889e5                  MOV RBP,RSP
00d4468e  4883ec68                SUB RSP,0x68
00d44692  4c898c24a8000000        MOV qword ptr [RSP + 0xa8],R9
00d4469a  4889442478              MOV qword ptr [RSP + 0x78],RAX
00d4469f  48898c2488000000        MOV qword ptr [RSP + 0x88],RCX
00d446a7  4889bc2490000000        MOV qword ptr [RSP + 0x90],RDI
00d446af  4c898424a0000000        MOV qword ptr [RSP + 0xa0],R8
00d446b7  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00d446bf  48899c2480000000        MOV qword ptr [RSP + 0x80],RBX
00d446c7  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00d446cd  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00d446d3  4c89c8                  MOV RAX,R9
00d446d6  4c89d3                  MOV RBX,R10
00d446d9  e842b66cff              CALL 0x0040fd20
00d446de  488d0ddb5d1f00          LEA RCX,[0xf3a4c0]
00d446e5  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d446ea  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d446ef  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00d446f7  488b9c24a0000000        MOV RBX,qword ptr [RSP + 0xa0]
00d446ff  90                      NOP
00d44700  e81bb66cff              CALL 0x0040fd20
00d44705  488d0db45d1f00          LEA RCX,[0xf3a4c0]
00d4470c  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d44711  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d44716  488d0527493c00          LEA RAX,[0x1109044]
00d4471d  bb18000000              MOV EBX,0x18
00d44722  bf02000000              MOV EDI,0x2
00d44727  4889fe                  MOV RSI,RDI
00d4472a  488d4c2448              LEA RCX,[RSP + 0x48]
00d4472f  e88cba7bff              CALL 0x005001c0
00d44734  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d44739  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d4473e  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00d44746  31c0                    XOR EAX,EAX
00d44748  488b9c2488000000        MOV RBX,qword ptr [RSP + 0x88]
00d44750  e86b5271ff              CALL 0x004599c0
00d44755  4889cf                  MOV RDI,RCX
00d44758  4889d9                  MOV RCX,RBX
00d4475b  4889c3                  MOV RBX,RAX
00d4475e  488d05ebbbc700          LEA RAX,[0x19c0350]
00d44765  e816029aff              CALL 0x006e4980
00d4476a  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d4476f  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00d44774  488b4c2428              MOV RCX,qword ptr [RSP + 0x28]
00d44779  31c0                    XOR EAX,EAX
00d4477b  488b5c2438              MOV RBX,qword ptr [RSP + 0x38]
00d44780  e83b5271ff              CALL 0x004599c0
00d44785  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00d4478a  488b7238                MOV RSI,qword ptr [RDX + 0x38]
00d4478e  4889cf                  MOV RDI,RCX
00d44791  4889d9                  MOV RCX,RBX
00d44794  4889c3                  MOV RBX,RAX
00d44797  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d4479c  ffd6                    CALL RSI
00d4479e  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00d447a3  488b4930                MOV RCX,qword ptr [RCX + 0x30]
00d447a7  488b442440              MOV RAX,qword ptr [RSP + 0x40]
00d447ac  31db                    XOR EBX,EBX
00d447ae  31ff                    XOR EDI,EDI
00d447b0  4889ca                  MOV RDX,RCX
00d447b3  4889f9                  MOV RCX,RDI
00d447b6  ffd2                    CALL RDX
00d447b8  488b1509d55101          MOV RDX,qword ptr [0x02261cc8]
00d447bf  4889cf                  MOV RDI,RCX
00d447c2  4889d9                  MOV RCX,RBX
00d447c5  4889c3                  MOV RBX,RAX
00d447c8  4889d0                  MOV RAX,RDX
00d447cb  e8b07277ff              CALL 0x004bba80
00d447d0  4889442438              MOV qword ptr [RSP + 0x38],RAX
00d447d5  48895c2428              MOV qword ptr [RSP + 0x28],RBX
00d447da  440f117c2448            MOVUPS xmmword ptr [RSP + 0x48],XMM15
00d447e0  440f117c2458            MOVUPS xmmword ptr [RSP + 0x58],XMM15
00d447e6  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00d447eb  488b9c2480000000        MOV RBX,qword ptr [RSP + 0x80]
00d447f3  e828b56cff              CALL 0x0040fd20
00d447f8  488d0dc15c1f00          LEA RCX,[0xf3a4c0]
00d447ff  48894c2448              MOV qword ptr [RSP + 0x48],RCX
00d44804  4889442450              MOV qword ptr [RSP + 0x50],RAX
00d44809  488b442438              MOV RAX,qword ptr [RSP + 0x38]
00d4480e  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00d44813  e808b56cff              CALL 0x0040fd20
00d44818  488d0da15c1f00          LEA RCX,[0xf3a4c0]
00d4481f  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00d44824  4889442460              MOV qword ptr [RSP + 0x60],RAX
00d44829  488d05a9373f00          LEA RAX,[0x1137fd9]
00d44830  bb58000000              MOV EBX,0x58
00d44835  488d4c2448              LEA RCX,[RSP + 0x48]
00d4483a  bf02000000              MOV EDI,0x2
00d4483f  4889fe                  MOV RSI,RDI
00d44842  e879b97bff              CALL 0x005001c0
00d44847  4883c468                ADD RSP,0x68
00d4484b  5d                      POP RBP
00d4484c  c3                      RET
00d4484d  4889442408              MOV qword ptr [RSP + 0x8],RAX
00d44852  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00d44857  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00d4485c  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00d44861  4889742428              MOV qword ptr [RSP + 0x28],RSI
00d44866  4c89442430              MOV qword ptr [RSP + 0x30],R8
00d4486b  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00d44870  4c89542440              MOV qword ptr [RSP + 0x40],R10
00d44875  e866d572ff              CALL 0x00471de0
00d4487a  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00d4487f  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00d44884  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00d44889  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00d4488e  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00d44893  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00d44898  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00d4489d  4c8b542440              MOV R10,qword ptr [RSP + 0x40]
00d448a2  e9d9fdffff              JMP 0x00d44680
