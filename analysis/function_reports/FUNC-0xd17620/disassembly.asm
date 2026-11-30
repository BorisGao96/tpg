// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/code::app/internal/web/code.map.init.0
// function_id: FUNC-0xd17620
// entry: 0xd17620  body_end(excl): 0xd1770d
// instructions: 56

00d17620  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00d17624  0f86da000000            JBE 0x00d17704
00d1762a  55                      PUSH RBP
00d1762b  4889e5                  MOV RBP,RSP
00d1762e  4883ec38                SUB RSP,0x38
00d17632  488d05877c2700          LEA RAX,[0xf8f2c0]
00d17639  bb30010000              MOV EBX,0x130
00d1763e  31c9                    XOR ECX,ECX
00d17640  e81bb86fff              CALL 0x00412e60
00d17645  4889442430              MOV qword ptr [RSP + 0x30],RAX
00d1764a  31c9                    XOR ECX,ECX
00d1764c  eb12                    JMP 0x00d17660
00d1764e  488910                  MOV qword ptr [RAX],RDX
00d17651  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d17656  48ffc1                  INC RCX
00d17659  488b442430              MOV RAX,qword ptr [RSP + 0x30]
00d1765e  6690                    NOP
00d17660  4881f930010000          CMP RCX,0x130
00d17667  7d72                    JGE 0x00d176db
00d17669  48894c2420              MOV qword ptr [RSP + 0x20],RCX
00d1766e  488d15933de000          LEA RDX,[0x1b1b408]
00d17675  488b34ca                MOV RSI,qword ptr [RDX + RCX*0x8]
00d17679  48c1e104                SHL RCX,0x4
00d1767d  4c8d051cb3e000          LEA R8,[0x1b229a0]
00d17684  4d8b4c0808              MOV R9,qword ptr [R8 + RCX*0x1 + 0x8]
00d17689  4c894c2418              MOV qword ptr [RSP + 0x18],R9
00d1768e  4d8b1408                MOV R10,qword ptr [R8 + RCX*0x1]
00d17692  4c89542428              MOV qword ptr [RSP + 0x28],R10
00d17697  4889c3                  MOV RBX,RAX
00d1769a  4889f1                  MOV RCX,RSI
00d1769d  488d051c7c2700          LEA RAX,[0xf8f2c0]
00d176a4  e8d7f16fff              CALL 0x00416880
00d176a9  488b542418              MOV RDX,qword ptr [RSP + 0x18]
00d176ae  48895008                MOV qword ptr [RAX + 0x8],RDX
00d176b2  833d271f580100          CMP dword ptr [0x022995e0],0x0
00d176b9  7507                    JNZ 0x00d176c2
00d176bb  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d176c0  eb8c                    JMP 0x00d1764e
00d176c2  e8f9c575ff              CALL 0x00473cc0
00d176c7  488b542428              MOV RDX,qword ptr [RSP + 0x28]
00d176cc  498913                  MOV qword ptr [R11],RDX
00d176cf  488b30                  MOV RSI,qword ptr [RAX]
00d176d2  49897308                MOV qword ptr [R11 + 0x8],RSI
00d176d6  e973ffffff              JMP 0x00d1764e
00d176db  833dfe1e580100          CMP dword ptr [0x022995e0],0x0
00d176e2  7413                    JZ 0x00d176f7
00d176e4  e8d7c575ff              CALL 0x00473cc0
00d176e9  498903                  MOV qword ptr [R11],RAX
00d176ec  488b0da5ac5401          MOV RCX,qword ptr [0x02262398]
00d176f3  49894b08                MOV qword ptr [R11 + 0x8],RCX
00d176f7  4889059aac5401          MOV qword ptr [0x02262398],RAX
00d176fe  4883c438                ADD RSP,0x38
00d17702  5d                      POP RBP
00d17703  c3                      RET
00d17704  e8d7a675ff              CALL 0x00471de0
00d17709  e912ffffff              JMP 0x00d17620
