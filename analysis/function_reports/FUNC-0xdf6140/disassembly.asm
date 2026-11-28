// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1
// function_id: FUNC-0xdf6140
// entry: 0xdf6140  body_end(excl): 0xdf6294
// instructions: 78

00df6140  493b6610                CMP RSP,qword ptr [R14 + 0x10]
00df6144  0f8641010000            JBE 0x00df628b
00df614a  55                      PUSH RBP
00df614b  4889e5                  MOV RBP,RSP
00df614e  4883ec70                SUB RSP,0x70
00df6152  66440fd67c2468          MOVQ qword ptr [RSP + 0x68],XMM15
00df6159  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00df615e  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00df6162  488b7a20                MOV RDI,qword ptr [RDX + 0x20]
00df6166  4c8b6248                MOV R12,qword ptr [RDX + 0x48]
00df616a  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00df616e  4c8b6a40                MOV R13,qword ptr [RDX + 0x40]
00df6172  4c8b7a38                MOV R15,qword ptr [RDX + 0x38]
00df6176  488b7228                MOV RSI,qword ptr [RDX + 0x28]
00df617a  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00df617e  4c8b4230                MOV R8,qword ptr [RDX + 0x30]
00df6182  488b5250                MOV RDX,qword ptr [RDX + 0x50]
00df6186  4889542460              MOV qword ptr [RSP + 0x60],RDX
00df618b  488d15a6a8bc00          LEA RDX,[0x19c0a38]
00df6192  4889542468              MOV qword ptr [RSP + 0x68],RDX
00df6197  c644245f01              MOV byte ptr [RSP + 0x5f],0x1
00df619c  498b5378                MOV RDX,qword ptr [R11 + 0x78]
00df61a0  4d8b9b80000000          MOV R11,qword ptr [R11 + 0x80]
00df61a7  488b5240                MOV RDX,qword ptr [RDX + 0x40]
00df61ab  4c893c24                MOV qword ptr [RSP],R15
00df61af  4c896c2408              MOV qword ptr [RSP + 0x8],R13
00df61b4  4c89642410              MOV qword ptr [RSP + 0x10],R12
00df61b9  4c8d0d350e3000          LEA R9,[0x10f6ff5]
00df61c0  41ba09000000            MOV R10D,0x9
00df61c6  4c89d8                  MOV RAX,R11
00df61c9  ffd2                    CALL RDX
00df61cb  4885db                  TEST RBX,RBX
00df61ce  0f8599000000            JNZ 0x00df626d
00df61d4  4885c0                  TEST RAX,RAX
00df61d7  0f8490000000            JZ 0x00df626d
00df61dd  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00df61e1  488b5020                MOV RDX,qword ptr [RAX + 0x20]
00df61e5  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00df61ea  48894b08                MOV qword ptr [RBX + 0x8],RCX
00df61ee  833deb334a0100          CMP dword ptr [0x022995e0],0x0
00df61f5  740f                    JZ 0x00df6206
00df61f7  e8c4da67ff              CALL 0x00473cc0
00df61fc  498913                  MOV qword ptr [R11],RDX
00df61ff  488b0b                  MOV RCX,qword ptr [RBX]
00df6202  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df6206  488913                  MOV qword ptr [RBX],RDX
00df6209  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00df620d  488b5040                MOV RDX,qword ptr [RAX + 0x40]
00df6211  48894b18                MOV qword ptr [RBX + 0x18],RCX
00df6215  833dc4334a0100          CMP dword ptr [0x022995e0],0x0
00df621c  7412                    JZ 0x00df6230
00df621e  6690                    NOP
00df6220  e89bda67ff              CALL 0x00473cc0
00df6225  498913                  MOV qword ptr [R11],RDX
00df6228  488b4b10                MOV RCX,qword ptr [RBX + 0x10]
00df622c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df6230  48895310                MOV qword ptr [RBX + 0x10],RDX
00df6234  488b4858                MOV RCX,qword ptr [RAX + 0x58]
00df6238  488b5060                MOV RDX,qword ptr [RAX + 0x60]
00df623c  488b7050                MOV RSI,qword ptr [RAX + 0x50]
00df6240  48894b28                MOV qword ptr [RBX + 0x28],RCX
00df6244  48895330                MOV qword ptr [RBX + 0x30],RDX
00df6248  833d91334a0100          CMP dword ptr [0x022995e0],0x0
00df624f  7410                    JZ 0x00df6261
00df6251  e86ada67ff              CALL 0x00473cc0
00df6256  498933                  MOV qword ptr [R11],RSI
00df6259  488b4b20                MOV RCX,qword ptr [RBX + 0x20]
00df625d  49894b08                MOV qword ptr [R11 + 0x8],RCX
00df6261  48897320                MOV qword ptr [RBX + 0x20],RSI
00df6265  488b4078                MOV RAX,qword ptr [RAX + 0x78]
00df6269  48894338                MOV qword ptr [RBX + 0x38],RAX
00df626d  c644245f00              MOV byte ptr [RSP + 0x5f],0x0
00df6272  e8e9480300              CALL 0x00e2ab60
00df6277  4883c470                ADD RSP,0x70
00df627b  5d                      POP RBP
00df627c  c3                      RET
00df628b  e8b0ba67ff              CALL 0x00471d40
00df6290  e9abfeffff              JMP 0x00df6140
