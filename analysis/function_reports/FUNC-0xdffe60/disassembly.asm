// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessWhiteAnswer
// function_id: FUNC-0xdffe60
// entry: 0xdffe60  body_end(excl): 0xe00787
// instructions: 396

00dffe60  4c8da42410feffff        LEA R12,[RSP + -0x1f0]
00dffe68  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00dffe6c  0f869c080000            JBE 0x00e0070e
00dffe72  55                      PUSH RBP
00dffe73  4889e5                  MOV RBP,RSP
00dffe76  4881ec68020000          SUB RSP,0x268
00dffe7d  4889bc24e8030000        MOV qword ptr [RSP + 0x3e8],RDI
00dffe85  4c898c2400040000        MOV qword ptr [RSP + 0x400],R9
00dffe8d  48899c24d8030000        MOV qword ptr [RSP + 0x3d8],RBX
00dffe95  4c898424f8030000        MOV qword ptr [RSP + 0x3f8],R8
00dffe9d  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00dffea5  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00dffead  4889b424f0030000        MOV qword ptr [RSP + 0x3f0],RSI
00dffeb5  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00dffebd  4c8b942480020000        MOV R10,qword ptr [RSP + 0x280]
00dffec5  4889d7                  MOV RDI,RDX
00dffec8  4c89d6                  MOV RSI,R10
00dffecb  e8b0550200              CALL 0x00e25480
00dffed0  b870170000              MOV EAX,0x1770
00dffed5  e8461d87ff              CALL 0x00671c20
00dffeda  4869c040420f00          IMUL RAX,RAX,0xf4240
00dffee1  e85a0a67ff              CALL 0x00470940
00dffee6  488d8424f0000000        LEA RAX,[RSP + 0xf0]
00dffeee  488b9c24f8030000        MOV RBX,qword ptr [RSP + 0x3f8]
00dffef6  488b8c2400040000        MOV RCX,qword ptr [RSP + 0x400]
00dffefe  6690                    NOP
00dfff00  e87b9b65ff              CALL 0x00459a80
00dfff05  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00dfff0d  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00dfff15  31c9                    XOR ECX,ECX
00dfff17  31d2                    XOR EDX,EDX
00dfff19  31f6                    XOR ESI,ESI
00dfff1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00dfff20  e9a5000000              JMP 0x00dfffca
00dfff25  48895030                MOV qword ptr [RAX + 0x30],RDX
00dfff29  488bb424d0030000        MOV RSI,qword ptr [RSP + 0x3d0]
00dfff31  4c8b4610                MOV R8,qword ptr [RSI + 0x10]
00dfff35  488b9c24e8030000        MOV RBX,qword ptr [RSP + 0x3e8]
00dfff3d  488b8c24f0030000        MOV RCX,qword ptr [RSP + 0x3f0]
00dfff45  4889c7                  MOV RDI,RAX
00dfff48  4c89c0                  MOV RAX,R8
00dfff4b  e8900ff3ff              CALL 0x00d30ee0
00dfff50  31c0                    XOR EAX,EAX
00dfff52  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00dfff5a  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00dfff5f  90                      NOP
00dfff60  e89b9865ff              CALL 0x00459800
00dfff65  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00dfff6a  4889c7                  MOV RDI,RAX
00dfff6d  4889de                  MOV RSI,RBX
00dfff70  31c0                    XOR EAX,EAX
00dfff72  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00dfff7a  e8019565ff              CALL 0x00459480
00dfff7f  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00dfff87  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00dfff8c  b864000000              MOV EAX,0x64
00dfff91  e88a1c87ff              CALL 0x00671c20
00dfff96  4869c040420f00          IMUL RAX,RAX,0xf4240
00dfff9d  0f1f00                  NOP dword ptr [RAX]
00dfffa0  e89b0967ff              CALL 0x00470940
00dfffa5  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00dfffaa  48ffc1                  INC RCX
00dfffad  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00dfffb5  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00dfffbd  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00dfffc2  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00dfffca  4889542460              MOV qword ptr [RSP + 0x60],RDX
00dfffcf  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00dfffd7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00dfffe0  4839cb                  CMP RBX,RCX
00dfffe3  0f8e9d050000            JLE 0x00e00586
00dfffe9  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00dfffee  488d1488                LEA RDX,[RAX + RCX*0x4]
00dffff2  486312                  MOVSXD RDX,dword ptr [RDX]
00dffff5  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00dffffd  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00005  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0000d  e84e79f1ff              CALL 0x00d17960
00e00012  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e0001a  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e00022  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0002a  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00032  e8e9a4f1ff              CALL 0x00d1a520
00e00037  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e0003f  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00047  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0004f  e88ca8f1ff              CALL 0x00d1a8e0
00e00054  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e0005c  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00064  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0006c  e8afa4f1ff              CALL 0x00d1a520
00e00071  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e00079  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00081  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00089  e852a8f1ff              CALL 0x00d1a8e0
00e0008e  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e00096  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0009e  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e000a6  e835a5f1ff              CALL 0x00d1a5e0
00e000ab  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e000b3  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e000bb  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e000c3  e858a4f1ff              CALL 0x00d1a520
00e000c8  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e000d0  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e000d8  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e000e0  e8fba4f1ff              CALL 0x00d1a5e0
00e000e5  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e000ed  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e000f5  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e000fd  0f1f00                  NOP dword ptr [RAX]
00e00100  e81b76f1ff              CALL 0x00d17720
00e00105  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e0010d  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e00112  488dbc24c8010000        LEA RDI,[RSP + 0x1c8]
00e0011a  488d7fe0                LEA RDI,[RDI + -0x20]
00e0011e  6690                    NOP
00e00120  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e00125  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0012a  e8454267ff              CALL 0x00474374
00e0012f  488b6d00                MOV RBP,qword ptr [RBP]
00e00133  488b8c24a8010000        MOV RCX,qword ptr [RSP + 0x1a8]
00e0013b  48898c24f8010000        MOV qword ptr [RSP + 0x1f8],RCX
00e00143  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e0014b  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e00153  488d05c6be1500          LEA RAX,[0xf5c020]
00e0015a  e8212261ff              CALL 0x00412380
00e0015f  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e00167  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e0016f  31c0                    XOR EAX,EAX
00e00171  e88a9c65ff              CALL 0x00459e00
00e00176  e8a5fb60ff              CALL 0x0040fd20
00e0017b  488d0d3ea31300          LEA RCX,[0xf3a4c0]
00e00182  488b942498010000        MOV RDX,qword ptr [RSP + 0x198]
00e0018a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e0018e  488bb424a0000000        MOV RSI,qword ptr [RSP + 0xa0]
00e00196  488bbc2498000000        MOV RDI,qword ptr [RSP + 0x98]
00e0019e  4801fe                  ADD RSI,RDI
00e001a1  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00e001a9  488bbc2488000000        MOV RDI,qword ptr [RSP + 0x88]
00e001b1  4c8b842480000000        MOV R8,qword ptr [RSP + 0x80]
00e001b9  4c29c7                  SUB RDI,R8
00e001bc  4889bc24a0000000        MOV qword ptr [RSP + 0xa0],RDI
00e001c4  833d1594490100          CMP dword ptr [0x022995e0],0x0
00e001cb  7410                    JZ 0x00e001dd
00e001cd  e8ee3a67ff              CALL 0x00473cc0
00e001d2  498903                  MOV qword ptr [R11],RAX
00e001d5  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e001d9  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e001dd  48894218                MOV qword ptr [RDX + 0x18],RAX
00e001e1  48899424c8010000        MOV qword ptr [RSP + 0x1c8],RDX
00e001e9  48c78424d001000001000000  MOV qword ptr [RSP + 0x1d0],0x1
00e001f5  48c78424d801000001000000  MOV qword ptr [RSP + 0x1d8],0x1
00e00201  488d05d8612500          LEA RAX,[0x10563e0]
00e00208  e8732161ff              CALL 0x00412380
00e0020d  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e00215  48894808                MOV qword ptr [RAX + 0x8],RCX
00e00219  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e00221  488908                  MOV qword ptr [RAX],RCX
00e00224  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e0022c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e00230  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e00238  48894818                MOV qword ptr [RAX + 0x18],RCX
00e0023c  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e00244  48894820                MOV qword ptr [RAX + 0x20],RCX
00e00248  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e00250  488b8c24a0010000        MOV RCX,qword ptr [RSP + 0x1a0]
00e00258  48898c24e8010000        MOV qword ptr [RSP + 0x1e8],RCX
00e00260  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e00265  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e0026d  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e00275  488b9c2400040000        MOV RBX,qword ptr [RSP + 0x400]
00e0027d  0f1f00                  NOP dword ptr [RAX]
00e00280  e89b8c66ff              CALL 0x00468f20
00e00285  488d48ff                LEA RCX,[RAX + -0x1]
00e00289  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e0028e  4839ca                  CMP RDX,RCX
00e00291  0f8571020000            JNZ 0x00e00508
00e00297  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0029f  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e002a7  e8347bf1ff              CALL 0x00d17de0
00e002ac  4885db                  TEST RBX,RBX
00e002af  7508                    JNZ 0x00e002b9
00e002b1  31c9                    XOR ECX,ECX
00e002b3  31db                    XOR EBX,EBX
00e002b5  31c0                    XOR EAX,EAX
00e002b7  eb5f                    JMP 0x00e00318
00e002b9  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e002c1  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e002c9  e8127bf1ff              CALL 0x00d17de0
00e002ce  4889d9                  MOV RCX,RBX
00e002d1  4889c3                  MOV RBX,RAX
00e002d4  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00e002dc  0f1f4000                NOP dword ptr [RAX]
00e002e0  e8db9665ff              CALL 0x004599c0
00e002e5  e8b6b072ff              CALL 0x0052b3a0
00e002ea  84c0                    TEST AL,AL
00e002ec  7508                    JNZ 0x00e002f6
00e002ee  31c9                    XOR ECX,ECX
00e002f0  31db                    XOR EBX,EBX
00e002f2  31c0                    XOR EAX,EAX
00e002f4  eb22                    JMP 0x00e00318
00e002f6  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e002fe  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00306  e8d57af1ff              CALL 0x00d17de0
00e0030b  4889d9                  MOV RCX,RBX
00e0030e  4889c3                  MOV RBX,RAX
00e00311  31c0                    XOR EAX,EAX
00e00313  e8a89665ff              CALL 0x004599c0
00e00318  48894c2450              MOV qword ptr [RSP + 0x50],RCX
00e0031d  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e00322  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e0032a  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00332  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0033a  e8817bf1ff              CALL 0x00d17ec0
00e0033f  90                      NOP
00e00340  4885db                  TEST RBX,RBX
00e00343  7508                    JNZ 0x00e0034d
00e00345  31db                    XOR EBX,EBX
00e00347  31c9                    XOR ECX,ECX
00e00349  31c0                    XOR EAX,EAX
00e0034b  eb25                    JMP 0x00e00372
00e0034d  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00355  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0035d  0f1f00                  NOP dword ptr [RAX]
00e00360  e85b7bf1ff              CALL 0x00d17ec0
00e00365  4889d9                  MOV RCX,RBX
00e00368  4889c3                  MOV RBX,RAX
00e0036b  31c0                    XOR EAX,EAX
00e0036d  e84e9665ff              CALL 0x004599c0
00e00372  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e0037a  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e0037f  48894c2470              MOV qword ptr [RSP + 0x70],RCX
00e00384  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0038c  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00394  e887a1f1ff              CALL 0x00d1a520
00e00399  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e003a1  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e003a9  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e003b1  e82aa5f1ff              CALL 0x00d1a8e0
00e003b6  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e003be  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e003c6  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e003ce  e84da1f1ff              CALL 0x00d1a520
00e003d3  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00e003db  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e003e3  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e003eb  e8f0a4f1ff              CALL 0x00d1a8e0
00e003f0  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e003f8  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00400  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00408  e8d3a1f1ff              CALL 0x00d1a5e0
00e0040d  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e00415  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0041d  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00425  e8f6a0f1ff              CALL 0x00d1a520
00e0042a  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e00432  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0043a  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00442  e899a1f1ff              CALL 0x00d1a5e0
00e00447  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e0044f  488d058a5f2500          LEA RAX,[0x10563e0]
00e00456  e8251f61ff              CALL 0x00412380
00e0045b  488b8c24b8000000        MOV RCX,qword ptr [RSP + 0xb8]
00e00463  48894808                MOV qword ptr [RAX + 0x8],RCX
00e00467  488b8c24b0000000        MOV RCX,qword ptr [RSP + 0xb0]
00e0046f  488908                  MOV qword ptr [RAX],RCX
00e00472  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00e0047a  488b9424a0000000        MOV RDX,qword ptr [RSP + 0xa0]
00e00482  4801d1                  ADD RCX,RDX
00e00485  48894810                MOV qword ptr [RAX + 0x10],RCX
00e00489  488b8c2498000000        MOV RCX,qword ptr [RSP + 0x98]
00e00491  48894818                MOV qword ptr [RAX + 0x18],RCX
00e00495  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e0049d  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e004a5  4829d1                  SUB RCX,RDX
00e004a8  48894820                MOV qword ptr [RAX + 0x20],RCX
00e004ac  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e004b4  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e004bc  48898c2420020000        MOV qword ptr [RSP + 0x220],RCX
00e004c4  488b4c2448              MOV RCX,qword ptr [RSP + 0x48]
00e004c9  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e004d1  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e004d6  48898c2430020000        MOV qword ptr [RSP + 0x230],RCX
00e004de  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e004e6  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e004ee  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e004f3  48898c2440020000        MOV qword ptr [RSP + 0x240],RCX
00e004fb  488b4c2470              MOV RCX,qword ptr [RSP + 0x70]
00e00500  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e00508  488d0591732900          LEA RAX,[0x10978a0]
00e0050f  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00e00517  e8a4f560ff              CALL 0x0040fac0
00e0051c  4889c3                  MOV RBX,RAX
00e0051f  488d057a732900          LEA RAX,[0x10978a0]
00e00526  e8351772ff              CALL 0x00521c60
00e0052b  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e00530  48894c2440              MOV qword ptr [RSP + 0x40],RCX
00e00535  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e0053d  488d05dc5a2600          LEA RAX,[0x1066020]
00e00544  e8371e61ff              CALL 0x00412380
00e00549  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e0054e  48894838                MOV qword ptr [RAX + 0x38],RCX
00e00552  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e00557  48895040                MOV qword ptr [RAX + 0x40],RDX
00e0055b  833d7e90490100          CMP dword ptr [0x022995e0],0x0
00e00562  750d                    JNZ 0x00e00571
00e00564  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e0056c  e9b4f9ffff              JMP 0x00dfff25
00e00571  e82a3767ff              CALL 0x00473ca0
00e00576  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e0057e  498913                  MOV qword ptr [R11],RDX
00e00581  e99ff9ffff              JMP 0x00dfff25
00e00586  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e0058e  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e00596  e8256ff1ff              CALL 0x00d174c0
00e0059b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e005a0  84c0                    TEST AL,AL
00e005a2  0f8544010000            JNZ 0x00e006ec
00e005a8  31c0                    XOR EAX,EAX
00e005aa  bb0a000000              MOV EBX,0xa
00e005af  e8accb68ff              CALL 0x0048d160
00e005b4  e867f760ff              CALL 0x0040fd20
00e005b9  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e005c1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e005c8  488d1d29fa2e00          LEA RBX,[0x10efff8]
00e005cf  488d3dea9e1300          LEA RDI,[0xf3a4c0]
00e005d6  4889c6                  MOV RSI,RAX
00e005d9  488b8424e0030000        MOV RAX,qword ptr [RSP + 0x3e0]
00e005e1  b906000000              MOV ECX,0x6
00e005e6  ffd2                    CALL RDX
00e005e8  488b8424f8030000        MOV RAX,qword ptr [RSP + 0x3f8]
00e005f0  488b9c2400040000        MOV RBX,qword ptr [RSP + 0x400]
00e005f8  e823f760ff              CALL 0x0040fd20
00e005fd  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e00605  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0060c  488d1d34632f00          LEA RBX,[0x10f6947]
00e00613  488d3da69e1300          LEA RDI,[0xf3a4c0]
00e0061a  4889c6                  MOV RSI,RAX
00e0061d  488b8424e0030000        MOV RAX,qword ptr [RSP + 0x3e0]
00e00625  b909000000              MOV ECX,0x9
00e0062a  ffd2                    CALL RDX
00e0062c  488b842480010000        MOV RAX,qword ptr [RSP + 0x180]
00e00634  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e00639  e8e2f660ff              CALL 0x0040fd20
00e0063e  488b8c24d8030000        MOV RCX,qword ptr [RSP + 0x3d8]
00e00646  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0064d  488d1dd3542f00          LEA RBX,[0x10f5b27]
00e00654  488d3d659e1300          LEA RDI,[0xf3a4c0]
00e0065b  4889c6                  MOV RSI,RAX
00e0065e  488b8424e0030000        MOV RAX,qword ptr [RSP + 0x3e0]
00e00666  b908000000              MOV ECX,0x8
00e0066b  ffd2                    CALL RDX
00e0066d  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00e00675  488b9c24e0030000        MOV RBX,qword ptr [RSP + 0x3e0]
00e0067d  0f1f00                  NOP dword ptr [RAX]
00e00680  e8dbb2f1ff              CALL 0x00d1b960
00e00685  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e0068d  488b9c24d8030000        MOV RBX,qword ptr [RSP + 0x3d8]
00e00695  488b8c24e0030000        MOV RCX,qword ptr [RSP + 0x3e0]
00e0069d  488b8424d0030000        MOV RAX,qword ptr [RSP + 0x3d0]
00e006a5  e8d68c0100              CALL 0x00e19380
00e006aa  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e006b3  e868f660ff              CALL 0x0040fd20
00e006b8  488d0d019e1300          LEA RCX,[0xf3a4c0]
00e006bf  48898c24b8010000        MOV qword ptr [RSP + 0x1b8],RCX
00e006c7  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e006cf  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e006d7  488d9c24b8010000        LEA RBX,[RSP + 0x1b8]
00e006df  b901000000              MOV ECX,0x1
00e006e4  4889cf                  MOV RDI,RCX
00e006e7  e85442cdff              CALL 0x00ad4940
00e006ec  b864000000              MOV EAX,0x64
00e006f1  e82a1587ff              CALL 0x00671c20
00e006f6  4869c040420f00          IMUL RAX,RAX,0xf4240
00e006fd  0f1f00                  NOP dword ptr [RAX]
00e00700  e83b0267ff              CALL 0x00470940
00e00705  4881c468020000          ADD RSP,0x268
00e0070c  5d                      POP RBP
00e0070d  c3                      RET
00e0070e  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e00716  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e0071e  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e00726  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e0072e  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e00736  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e0073e  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e00746  e8951667ff              CALL 0x00471de0
00e0074b  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e00753  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e0075b  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e00763  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e0076b  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e00773  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e0077b  4c8b8c2490010000        MOV R9,qword ptr [RSP + 0x190]
00e00783  e9d8f6ffff              JMP 0x00dffe60
