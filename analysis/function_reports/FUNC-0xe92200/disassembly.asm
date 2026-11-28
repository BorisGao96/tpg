// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getRetrievalResult
// function_id: FUNC-0xe92200
// entry: 0xe92200  body_end(excl): 0xe92ae4
// instructions: 403

00e92200  4c8da42478fcffff        LEA R12,[RSP + -0x388]
00e92208  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9220c  0f8683080000            JBE 0x00e92a95
00e92212  55                      PUSH RBP
00e92213  4889e5                  MOV RBP,RSP
00e92216  4881ec00040000          SUB RSP,0x400
00e9221d  4889bc2428040000        MOV qword ptr [RSP + 0x428],RDI
00e92225  4c89842438040000        MOV qword ptr [RSP + 0x438],R8
00e9222d  4c898c2440040000        MOV qword ptr [RSP + 0x440],R9
00e92235  48899c2418040000        MOV qword ptr [RSP + 0x418],RBX
00e9223d  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00e92245  4889fa                  MOV RDX,RDI
00e92248  488dbc2470030000        LEA RDI,[RSP + 0x370]
00e92250  488d7fd0                LEA RDI,[RDI + -0x30]
00e92254  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9225d  0f1f00                  NOP dword ptr [RAX]
00e92260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e92265  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9226a  e80a215eff              CALL 0x00474379
00e9226f  488b6d00                MOV RBP,qword ptr [RBP]
00e92273  4889942470030000        MOV qword ptr [RSP + 0x370],RDX
00e9227b  4889b42478030000        MOV qword ptr [RSP + 0x378],RSI
00e92283  498b5058                MOV RDX,qword ptr [R8 + 0x58]
00e92287  4d8b5060                MOV R10,qword ptr [R8 + 0x60]
00e9228b  4d8b5868                MOV R11,qword ptr [R8 + 0x68]
00e9228f  4889942480030000        MOV qword ptr [RSP + 0x380],RDX
00e92297  4c89942488030000        MOV qword ptr [RSP + 0x388],R10
00e9229f  4c899c2490030000        MOV qword ptr [RSP + 0x390],R11
00e922a7  498b5070                MOV RDX,qword ptr [R8 + 0x70]
00e922ab  4d8b5078                MOV R10,qword ptr [R8 + 0x78]
00e922af  4d8b9880000000          MOV R11,qword ptr [R8 + 0x80]
00e922b6  4889942498030000        MOV qword ptr [RSP + 0x398],RDX
00e922be  4c899424a0030000        MOV qword ptr [RSP + 0x3a0],R10
00e922c6  4c899c24a8030000        MOV qword ptr [RSP + 0x3a8],R11
00e922ce  488d15908c2600          LEA RDX,[0x10faf65]
00e922d5  48899424b0030000        MOV qword ptr [RSP + 0x3b0],RDX
00e922dd  48c78424b80300000d000000  MOV qword ptr [RSP + 0x3b8],0xd
00e922e9  c68424c003000001        MOV byte ptr [RSP + 0x3c0],0x1
00e922f1  488d153e022600          LEA RDX,[0x10f2536]
00e922f8  48899424c8030000        MOV qword ptr [RSP + 0x3c8],RDX
00e92300  48c78424d003000006000000  MOV qword ptr [RSP + 0x3d0],0x6
00e9230c  488d158ee72600          LEA RDX,[0x1100aa1]
00e92313  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e9231b  48c78424e003000012000000  MOV qword ptr [RSP + 0x3e0],0x12
00e92327  498b5030                MOV RDX,qword ptr [R8 + 0x30]
00e9232b  48899424e8030000        MOV qword ptr [RSP + 0x3e8],RDX
00e92333  c68424f003000001        MOV byte ptr [RSP + 0x3f0],0x1
00e9233b  f2410f104038            MOVSD XMM0,qword ptr [R8 + 0x38]
00e92341  f20f118424f8030000      MOVSD qword ptr [RSP + 0x3f8],XMM0
00e9234a  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e9234e  488b8080000000          MOV RAX,qword ptr [RAX + 0x80]
00e92355  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e92359  4d8b5010                MOV R10,qword ptr [R8 + 0x10]
00e9235d  4d8b5818                MOV R11,qword ptr [R8 + 0x18]
00e92361  4889e7                  MOV RDI,RSP
00e92364  488db42470030000        LEA RSI,[RSP + 0x370]
00e9236c  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e92371  488d6c24f0              LEA RBP,[RSP + -0x10]
00e92376  e847235eff              CALL 0x004746c2
00e9237b  488b6d00                MOV RBP,qword ptr [RBP]
00e9237f  4c89d7                  MOV RDI,R10
00e92382  4c89de                  MOV RSI,R11
00e92385  ffd2                    CALL RDX
00e92387  4885ff                  TEST RDI,RDI
00e9238a  752a                    JNZ 0x00e923b6
00e9238c  48899c2418010000        MOV qword ptr [RSP + 0x118],RBX
00e92394  31c9                    XOR ECX,ECX
00e92396  31d2                    XOR EDX,EDX
00e92398  31f6                    XOR ESI,ESI
00e9239a  488bbc2440040000        MOV RDI,qword ptr [RSP + 0x440]
00e923a2  4531c0                  XOR R8D,R8D
00e923a5  4531c9                  XOR R9D,R9D
00e923a8  4531d2                  XOR R10D,R10D
00e923ab  4531db                  XOR R11D,R11D
00e923ae  4531e4                  XOR R12D,R12D
00e923b1  e997000000              JMP 0x00e9244d
00e923b6  31c0                    XOR EAX,EAX
00e923b8  31db                    XOR EBX,EBX
00e923ba  4881c400040000          ADD RSP,0x400
00e923c1  5d                      POP RBP
00e923c2  c3                      RET
00e923c3  4d8d2c38                LEA R13,[R8 + RDI*0x1]
00e923c7  4d8d6db0                LEA R13,[R13 + -0x50]
00e923cb  4c8bbc24b0020000        MOV R15,qword ptr [RSP + 0x2b0]
00e923d3  4d897c38a8              MOV qword ptr [R8 + RDI*0x1 + -0x58],R15
00e923d8  4989f8                  MOV R8,RDI
00e923db  4c89ef                  MOV RDI,R13
00e923de  4989f1                  MOV R9,RSI
00e923e1  488db424b8020000        LEA RSI,[RSP + 0x2b8]
00e923e9  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e923ee  488d6c24f0              LEA RBP,[RSP + -0x10]
00e923f3  e802235eff              CALL 0x004746fa
00e923f8  488b6d00                MOV RBP,qword ptr [RBP]
00e923fc  4c8bac2490020000        MOV R13,qword ptr [RSP + 0x290]
00e92404  4983c568                ADD R13,0x68
00e92408  4c8bbc24d0000000        MOV R15,qword ptr [RSP + 0xd0]
00e92410  49ffc7                  INC R15
00e92413  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e9241b  4c89e8                  MOV RAX,R13
00e9241e  488bb42488020000        MOV RSI,qword ptr [RSP + 0x288]
00e92426  4c89cf                  MOV RDI,R9
00e92429  4989d1                  MOV R9,RDX
00e9242c  4d89c2                  MOV R10,R8
00e9242f  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e92437  4c8ba42468020000        MOV R12,qword ptr [RSP + 0x268]
00e9243f  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e92447  4989c8                  MOV R8,RCX
00e9244a  4c89f9                  MOV RCX,R15
00e9244d  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e92455  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e9245d  4c89942470020000        MOV qword ptr [RSP + 0x270],R10
00e92465  4c899c24c8000000        MOV qword ptr [RSP + 0xc8],R11
00e9246d  4c89a42468020000        MOV qword ptr [RSP + 0x268],R12
00e92475  4839cb                  CMP RBX,RCX
00e92478  0f8e57040000            JLE 0x00e928d5
00e9247e  48898c24d0000000        MOV qword ptr [RSP + 0xd0],RCX
00e92486  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e9248e  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e92496  4889bc24b8000000        MOV qword ptr [RSP + 0xb8],RDI
00e9249e  4889842490020000        MOV qword ptr [RSP + 0x290],RAX
00e924a6  488b10                  MOV RDX,qword ptr [RAX]
00e924a9  4889942408030000        MOV qword ptr [RSP + 0x308],RDX
00e924b1  488d7008                LEA RSI,[RAX + 0x8]
00e924b5  488dbc2410030000        LEA RDI,[RSP + 0x310]
00e924bd  0f1f00                  NOP dword ptr [RAX]
00e924c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e924c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e924ca  e81d225eff              CALL 0x004746ec
00e924cf  488b6d00                MOV RBP,qword ptr [RBP]
00e924d3  488b9c2408030000        MOV RBX,qword ptr [RSP + 0x308]
00e924db  488b8c2410030000        MOV RCX,qword ptr [RSP + 0x310]
00e924e3  488d8424e0010000        LEA RAX,[RSP + 0x1e0]
00e924eb  e890755cff              CALL 0x00459a80
00e924f0  4c8b9c2420030000        MOV R11,qword ptr [RSP + 0x320]
00e924f8  4d85db                  TEST R11,R11
00e924fb  7528                    JNZ 0x00e92525
00e924fd  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00e92505  49b8696e74657276656e    MOV R8,0x6e65767265746e69
00e9250f  4c8b8c24c0000000        MOV R9,qword ptr [RSP + 0xc0]
00e92517  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e9251f  90                      NOP
00e92520  e9e9000000              JMP 0x00e9260e
00e92525  4c8b942418030000        MOV R10,qword ptr [RSP + 0x318]
00e9252d  488bbc2408030000        MOV RDI,qword ptr [RSP + 0x308]
00e92535  488bb42410030000        MOV RSI,qword ptr [RSP + 0x310]
00e9253d  488d842440010000        LEA RAX,[RSP + 0x140]
00e92545  488d1d55442600          LEA RBX,[0x10f69a1]
00e9254c  b909000000              MOV ECX,0x9
00e92551  4c8d0584572600          LEA R8,[0x10f7cdc]
00e92558  41b90a000000            MOV R9D,0xa
00e9255e  6690                    NOP
00e92560  e87b705cff              CALL 0x004595e0
00e92565  4889d9                  MOV RCX,RBX
00e92568  4889c3                  MOV RBX,RAX
00e9256b  488d842460010000        LEA RAX,[RSP + 0x160]
00e92573  e808755cff              CALL 0x00459a80
00e92578  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00e92580  48837a5009              CMP qword ptr [RDX + 0x50],0x9
00e92585  756d                    JNZ 0x00e925f4
00e92587  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e9258b  49b8696e74657276656e    MOV R8,0x6e65767265746e69
00e92595  4c3906                  CMP qword ptr [RSI],R8
00e92598  7548                    JNZ 0x00e925e2
00e9259a  807e0865                CMP byte ptr [RSI + 0x8],0x65
00e9259e  6690                    NOP
00e925a0  752d                    JNZ 0x00e925cf
00e925a2  488bb424c0000000        MOV RSI,qword ptr [RSP + 0xc0]
00e925aa  4885f6                  TEST RSI,RSI
00e925ad  7513                    JNZ 0x00e925c2
00e925af  488bb42418030000        MOV RSI,qword ptr [RSP + 0x318]
00e925b7  4c8b8c2420030000        MOV R9,qword ptr [RSP + 0x320]
00e925bf  90                      NOP
00e925c0  eb4c                    JMP 0x00e9260e
00e925c2  4989f1                  MOV R9,RSI
00e925c5  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e925cd  eb3f                    JMP 0x00e9260e
00e925cf  4c8b8c24c0000000        MOV R9,qword ptr [RSP + 0xc0]
00e925d7  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e925df  90                      NOP
00e925e0  eb2c                    JMP 0x00e9260e
00e925e2  4c8b8c24c0000000        MOV R9,qword ptr [RSP + 0xc0]
00e925ea  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e925f2  eb1a                    JMP 0x00e9260e
00e925f4  49b8696e74657276656e    MOV R8,0x6e65767265746e69
00e925fe  4c8b8c24c0000000        MOV R9,qword ptr [RSP + 0xc0]
00e92606  488bb42460020000        MOV RSI,qword ptr [RSP + 0x260]
00e9260e  4c898c2410010000        MOV qword ptr [RSP + 0x110],R9
00e92616  4889b42488020000        MOV qword ptr [RSP + 0x288],RSI
00e9261e  4c8b9424b8000000        MOV R10,qword ptr [RSP + 0xb8]
00e92626  4939da                  CMP R10,RBX
00e92629  7d24                    JGE 0x00e9264f
00e9262b  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e92633  4d85db                  TEST R11,R11
00e92636  0f8f69020000            JG 0x00e928a5
00e9263c  0f1f4000                NOP dword ptr [RAX]
00e92640  4939da                  CMP R10,RBX
00e92643  7d12                    JGE 0x00e92657
00e92645  4939ca                  CMP R10,RCX
00e92648  7610                    JBE 0x00e9265a
00e9264a  e93a040000              JMP 0x00e92a89
00e9264f  4c8b9c24d0000000        MOV R11,qword ptr [RSP + 0xd0]
00e92657  4989da                  MOV R10,RBX
00e9265a  4c89942408010000        MOV qword ptr [RSP + 0x108],R10
00e92662  4889c3                  MOV RBX,RAX
00e92665  4889cf                  MOV RDI,RCX
00e92668  488d842420010000        LEA RAX,[RSP + 0x120]
00e92670  4c89d1                  MOV RCX,R10
00e92673  e8a8755cff              CALL 0x00459c20
00e92678  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e92680  4889c7                  MOV RDI,RAX
00e92683  4889de                  MOV RSI,RBX
00e92686  4c8d0571c82500          LEA R8,[0x10eeefe]
00e9268d  41b905000000            MOV R9D,0x5
00e92693  31c0                    XOR EAX,EAX
00e92695  488b9c2468020000        MOV RBX,qword ptr [RSP + 0x268]
00e9269d  0f1f00                  NOP dword ptr [RAX]
00e926a0  e87b6e5cff              CALL 0x00459520
00e926a5  4889842468020000        MOV qword ptr [RSP + 0x268],RAX
00e926ad  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e926b5  488b9424d8000000        MOV RDX,qword ptr [RSP + 0xd8]
00e926bd  48ffc2                  INC RDX
00e926c0  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00e926c9  488dbc24b8020000        LEA RDI,[RSP + 0x2b8]
00e926d1  488d7fd0                LEA RDI,[RDI + -0x30]
00e926d5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e926de  6690                    NOP
00e926e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e926e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e926ea  e8a11c5eff              CALL 0x00474390
00e926ef  488b6d00                MOV RBP,qword ptr [RBP]
00e926f3  488bb42408030000        MOV RSI,qword ptr [RSP + 0x308]
00e926fb  4c8b842410030000        MOV R8,qword ptr [RSP + 0x310]
00e92703  4889b424d0020000        MOV qword ptr [RSP + 0x2d0],RSI
00e9270b  4c898424d8020000        MOV qword ptr [RSP + 0x2d8],R8
00e92713  488bb42418030000        MOV RSI,qword ptr [RSP + 0x318]
00e9271b  4c8b842420030000        MOV R8,qword ptr [RSP + 0x320]
00e92723  4889b424e0020000        MOV qword ptr [RSP + 0x2e0],RSI
00e9272b  4c898424e8020000        MOV qword ptr [RSP + 0x2e8],R8
00e92733  f20f10842458030000      MOVSD XMM0,qword ptr [RSP + 0x358]
00e9273c  f20f118424f0020000      MOVSD qword ptr [RSP + 0x2f0],XMM0
00e92745  488bb42438030000        MOV RSI,qword ptr [RSP + 0x338]
00e9274d  4c8b842440030000        MOV R8,qword ptr [RSP + 0x340]
00e92755  4889b424c0020000        MOV qword ptr [RSP + 0x2c0],RSI
00e9275d  4c898424c8020000        MOV qword ptr [RSP + 0x2c8],R8
00e92765  488bb42428030000        MOV RSI,qword ptr [RSP + 0x328]
00e9276d  4c8b842430030000        MOV R8,qword ptr [RSP + 0x330]
00e92775  4889b424b0020000        MOV qword ptr [RSP + 0x2b0],RSI
00e9277d  4c898424b8020000        MOV qword ptr [RSP + 0x2b8],R8
00e92785  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00e9278d  4c8b842450030000        MOV R8,qword ptr [RSP + 0x350]
00e92795  4889b424f8020000        MOV qword ptr [RSP + 0x2f8],RSI
00e9279d  4c89842400030000        MOV qword ptr [RSP + 0x300],R8
00e927a5  488bb424b8000000        MOV RSI,qword ptr [RSP + 0xb8]
00e927ad  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e927b5  4c29c6                  SUB RSI,R8
00e927b8  4889b42408010000        MOV qword ptr [RSP + 0x108],RSI
00e927c0  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e927c8  4839d1                  CMP RCX,RDX
00e927cb  720a                    JC 0x00e927d7
00e927cd  488bbc2470020000        MOV RDI,qword ptr [RSP + 0x270]
00e927d5  eb3a                    JMP 0x00e92811
00e927d7  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e927df  4889d3                  MOV RBX,RDX
00e927e2  bf01000000              MOV EDI,0x1
00e927e7  488d3532631d00          LEA RSI,[0x1068b20]
00e927ee  e8ed2e5cff              CALL 0x004556e0
00e927f3  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e927fb  4889c7                  MOV RDI,RAX
00e927fe  4889da                  MOV RDX,RBX
00e92801  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e92809  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e92811  4c6bc258                IMUL R8,RDX,0x58
00e92815  4d8d0c38                LEA R9,[R8 + RDI*0x1]
00e92819  4d8d49a8                LEA R9,[R9 + -0x58]
00e9281d  833dbc6d400100          CMP dword ptr [0x022995e0],0x0
00e92824  0f8499fbffff            JZ 0x00e923c3
00e9282a  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00e92832  4889bc2480020000        MOV qword ptr [RSP + 0x280],RDI
00e9283a  48899424f8000000        MOV qword ptr [RSP + 0xf8],RDX
00e92842  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e9284a  488d05cf621d00          LEA RAX,[0x1068b20]
00e92851  4c89cb                  MOV RBX,R9
00e92854  488d8c24b0020000        LEA RCX,[RSP + 0x2b0]
00e9285c  0f1f4000                NOP dword ptr [RAX]
00e92860  e8bb6258ff              CALL 0x00418b20
00e92865  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e9286d  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e92875  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e9287d  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e92885  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e9288d  488bbc2480020000        MOV RDI,qword ptr [RSP + 0x280]
00e92895  4c8b842400010000        MOV R8,qword ptr [RSP + 0x100]
00e9289d  0f1f00                  NOP dword ptr [RAX]
00e928a0  e91efbffff              JMP 0x00e923c3
00e928a5  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e928ad  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e928b5  4c8b942470020000        MOV R10,qword ptr [RSP + 0x270]
00e928bd  4c8b9c24c8000000        MOV R11,qword ptr [RSP + 0xc8]
00e928c5  4c8ba42468020000        MOV R12,qword ptr [RSP + 0x268]
00e928cd  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e928d5  4885d2                  TEST RDX,RDX
00e928d8  0f8487000000            JZ 0x00e92965
00e928de  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e928e6  4889b42460020000        MOV qword ptr [RSP + 0x260],RSI
00e928ee  488b842418040000        MOV RAX,qword ptr [RSP + 0x418]
00e928f6  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00e928fe  6690                    NOP
00e92900  e8bb4be8ff              CALL 0x00d174c0
00e92905  84c0                    TEST AL,AL
00e92907  7544                    JNZ 0x00e9294d
00e92909  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00e92911  488b9c24c0000000        MOV RBX,qword ptr [RSP + 0xc0]
00e92919  e802d457ff              CALL 0x0040fd20
00e9291e  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00e92926  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e9292d  488d1d3e342700          LEA RBX,[0x1105d72]
00e92934  488d3d857b0a00          LEA RDI,[0xf3a4c0]
00e9293b  4889c6                  MOV RSI,RAX
00e9293e  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e92946  b916000000              MOV ECX,0x16
00e9294b  ffd2                    CALL RDX
00e9294d  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e92955  4c8b8c24d8000000        MOV R9,qword ptr [RSP + 0xd8]
00e9295d  4c8b942470020000        MOV R10,qword ptr [RSP + 0x270]
00e92965  4c89942498020000        MOV qword ptr [RSP + 0x298],R10
00e9296d  4c898c24a0020000        MOV qword ptr [RSP + 0x2a0],R9
00e92975  4c898424a8020000        MOV qword ptr [RSP + 0x2a8],R8
00e9297d  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00e92985  4c89cb                  MOV RBX,R9
00e92988  4c89c1                  MOV RCX,R8
00e9298b  e830d457ff              CALL 0x0040fdc0
00e92990  4889c3                  MOV RBX,RAX
00e92993  488d0586511300          LEA RAX,[0xfc7b20]
00e9299a  e8c1f268ff              CALL 0x00521c60
00e9299f  4889842478020000        MOV qword ptr [RSP + 0x278],RAX
00e929a7  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00e929af  488b842418040000        MOV RAX,qword ptr [RSP + 0x418]
00e929b7  488b9c2420040000        MOV RBX,qword ptr [RSP + 0x420]
00e929bf  90                      NOP
00e929c0  e8fb4ae8ff              CALL 0x00d174c0
00e929c5  84c0                    TEST AL,AL
00e929c7  7550                    JNZ 0x00e92a19
00e929c9  31c0                    XOR EAX,EAX
00e929cb  488b9c2478020000        MOV RBX,qword ptr [RSP + 0x278]
00e929d3  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e929db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e929e0  e81b6e5cff              CALL 0x00459800
00e929e5  e836d357ff              CALL 0x0040fd20
00e929ea  488b942418040000        MOV RDX,qword ptr [RSP + 0x418]
00e929f2  488b9270010000          MOV RDX,qword ptr [RDX + 0x170]
00e929f9  488d1daf2c2600          LEA RBX,[0x10f56af]
00e92a00  b908000000              MOV ECX,0x8
00e92a05  488d3db47a0a00          LEA RDI,[0xf3a4c0]
00e92a0c  4889c6                  MOV RSI,RAX
00e92a0f  488b842420040000        MOV RAX,qword ptr [RSP + 0x420]
00e92a17  ffd2                    CALL RDX
00e92a19  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e92a21  4883f904                CMP RCX,0x4
00e92a25  7d04                    JGE 0x00e92a2b
00e92a27  31c0                    XOR EAX,EAX
00e92a29  eb29                    JMP 0x00e92a54
00e92a2b  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00e92a33  488d0411                LEA RAX,[RCX + RDX*0x1]
00e92a37  488d40fc                LEA RAX,[RAX + -0x4]
00e92a3b  488d1d397b2500          LEA RBX,[0x10ea57b]
00e92a42  b904000000              MOV ECX,0x4
00e92a47  e8344d57ff              CALL 0x00407780
00e92a4c  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e92a54  84c0                    TEST AL,AL
00e92a56  740f                    JZ 0x00e92a67
00e92a58  488d71fc                LEA RSI,[RCX + -0x4]
00e92a5c  0f1f4000                NOP dword ptr [RAX]
00e92a60  4839f1                  CMP RCX,RSI
00e92a63  7305                    JNC 0x00e92a6a
00e92a65  eb17                    JMP 0x00e92a7e
00e92a67  4889ce                  MOV RSI,RCX
00e92a6a  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e92a72  4889f3                  MOV RBX,RSI
00e92a75  4881c400040000          ADD RSP,0x400
00e92a7c  5d                      POP RBP
00e92a7d  c3                      RET
00e92a7e  4889ca                  MOV RDX,RCX
00e92a81  4889f1                  MOV RCX,RSI
00e92a84  e817165eff              CALL 0x004740a0
00e92a89  4889ca                  MOV RDX,RCX
00e92a8c  4c89d1                  MOV RCX,R10
00e92a8f  e84c165eff              CALL 0x004740e0
00e92a95  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e92a9a  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e92a9f  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e92aa4  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e92aa9  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e92aae  4c89442430              MOV qword ptr [RSP + 0x30],R8
00e92ab3  4c894c2438              MOV qword ptr [RSP + 0x38],R9
00e92ab8  e823f35dff              CALL 0x00471de0
00e92abd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e92ac2  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e92ac7  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e92acc  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e92ad1  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e92ad6  4c8b442430              MOV R8,qword ptr [RSP + 0x30]
00e92adb  4c8b4c2438              MOV R9,qword ptr [RSP + 0x38]
00e92ae0  e91bf7ffff              JMP 0x00e92200
