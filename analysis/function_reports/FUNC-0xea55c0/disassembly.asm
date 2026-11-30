// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router::app/internal/router.setWebRouter
// function_id: FUNC-0xea55c0
// entry: 0xea55c0  body_end(excl): 0xea5884
// instructions: 153

00ea55c0  4c8d6424e0              LEA R12,[RSP + -0x20]
00ea55c5  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea55c9  0f869d020000            JBE 0x00ea586c
00ea55cf  55                      PUSH RBP
00ea55d0  4889e5                  MOV RBP,RSP
00ea55d3  4881ec98000000          SUB RSP,0x98
00ea55da  48898424a8000000        MOV qword ptr [RSP + 0xa8],RAX
00ea55e2  488b5830                MOV RBX,qword ptr [RAX + 0x30]
00ea55e6  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00ea55eb  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00ea55ef  4889542438              MOV qword ptr [RSP + 0x38],RDX
00ea55f4  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00ea55f8  488b7010                MOV RSI,qword ptr [RAX + 0x10]
00ea55fc  4889742440              MOV qword ptr [RSP + 0x40],RSI
00ea5601  4889d0                  MOV RAX,RDX
00ea5604  e897f6f4ff              CALL 0x00df4ca0
00ea5609  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00ea5611  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00ea5619  488d0580431600          LEA RAX,[0x10099a0]
00ea5620  e85bcd56ff              CALL 0x00412380
00ea5625  833db43f3f0100          CMP dword ptr [0x022995e0],0x0
00ea562c  7507                    JNZ 0x00ea5635
00ea562e  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea5633  eb0d                    JMP 0x00ea5642
00ea5635  e866e65cff              CALL 0x00473ca0
00ea563a  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00ea563f  49890b                  MOV qword ptr [R11],RCX
00ea5642  488908                  MOV qword ptr [RAX],RCX
00ea5645  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00ea564a  48894808                MOV qword ptr [RAX + 0x8],RCX
00ea564e  833d8b3f3f0100          CMP dword ptr [0x022995e0],0x0
00ea5655  7509                    JNZ 0x00ea5660
00ea5657  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00ea565c  eb0f                    JMP 0x00ea566d
00ea5660  e83be65cff              CALL 0x00473ca0
00ea5665  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00ea566a  49890b                  MOV qword ptr [R11],RCX
00ea566d  48894810                MOV qword ptr [RAX + 0x10],RCX
00ea5671  488b8c2488000000        MOV RCX,qword ptr [RSP + 0x88]
00ea5679  48894818                MOV qword ptr [RAX + 0x18],RCX
00ea567d  833d5c3f3f0100          CMP dword ptr [0x022995e0],0x0
00ea5684  750a                    JNZ 0x00ea5690
00ea5686  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00ea568e  eb10                    JMP 0x00ea56a0
00ea5690  e80be65cff              CALL 0x00473ca0
00ea5695  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00ea569d  49890b                  MOV qword ptr [R11],RCX
00ea56a0  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00ea56a8  48894820                MOV qword ptr [RAX + 0x20],RCX
00ea56ac  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00ea56b4  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00ea56b8  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00ea56bc  488b92f0000000          MOV RDX,qword ptr [RDX + 0xf0]
00ea56c3  4889d8                  MOV RAX,RBX
00ea56c6  ffd2                    CALL RDX
00ea56c8  4889442478              MOV qword ptr [RSP + 0x78],RAX
00ea56cd  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00ea56d5  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00ea56d9  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00ea56dd  488b9270020000          MOV RDX,qword ptr [RDX + 0x270]
00ea56e4  4889d8                  MOV RAX,RBX
00ea56e7  ffd2                    CALL RDX
00ea56e9  4889442470              MOV qword ptr [RSP + 0x70],RAX
00ea56ee  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00ea56f6  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00ea56fa  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00ea56fe  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00ea5702  4889d8                  MOV RAX,RBX
00ea5705  ffd2                    CALL RDX
00ea5707  4889442468              MOV qword ptr [RSP + 0x68],RAX
00ea570c  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00ea5714  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00ea5718  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00ea571c  488b9208010000          MOV RDX,qword ptr [RDX + 0x108]
00ea5723  4889d8                  MOV RAX,RBX
00ea5726  ffd2                    CALL RDX
00ea5728  4889442460              MOV qword ptr [RSP + 0x60],RAX
00ea572d  488b8c24a8000000        MOV RCX,qword ptr [RSP + 0xa8]
00ea5735  488b5138                MOV RDX,qword ptr [RCX + 0x38]
00ea5739  488b5940                MOV RBX,qword ptr [RCX + 0x40]
00ea573d  488b9218010000          MOV RDX,qword ptr [RDX + 0x118]
00ea5744  4889d8                  MOV RAX,RBX
00ea5747  ffd2                    CALL RDX
00ea5749  4889442458              MOV qword ptr [RSP + 0x58],RAX
00ea574e  488d05ab710a00          LEA RAX,[0xf4c900]
00ea5755  e826cc56ff              CALL 0x00412380
00ea575a  833d7f3e3f0100          CMP dword ptr [0x022995e0],0x0
00ea5761  751d                    JNZ 0x00ea5780
00ea5763  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00ea5768  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00ea576d  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00ea5772  4c8b642460              MOV R12,qword ptr [RSP + 0x60]
00ea5777  4c8b6c2458              MOV R13,qword ptr [RSP + 0x58]
00ea577c  eb33                    JMP 0x00ea57b1
00ea5780  e89be55cff              CALL 0x00473d20
00ea5785  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00ea578a  498913                  MOV qword ptr [R11],RDX
00ea578d  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00ea5792  4d894b08                MOV qword ptr [R11 + 0x8],R9
00ea5796  4c8b542468              MOV R10,qword ptr [RSP + 0x68]
00ea579b  4d895310                MOV qword ptr [R11 + 0x10],R10
00ea579f  4c8b642460              MOV R12,qword ptr [RSP + 0x60]
00ea57a4  4d896318                MOV qword ptr [R11 + 0x18],R12
00ea57a8  4c8b6c2458              MOV R13,qword ptr [RSP + 0x58]
00ea57ad  4d896b20                MOV qword ptr [R11 + 0x20],R13
00ea57b1  488910                  MOV qword ptr [RAX],RDX
00ea57b4  4c894808                MOV qword ptr [RAX + 0x8],R9
00ea57b8  4c895010                MOV qword ptr [RAX + 0x10],R10
00ea57bc  4c896018                MOV qword ptr [RAX + 0x18],R12
00ea57c0  4c896820                MOV qword ptr [RAX + 0x20],R13
00ea57c4  488b9424a8000000        MOV RDX,qword ptr [RSP + 0xa8]
00ea57cc  4c8b0a                  MOV R9,qword ptr [RDX]
00ea57cf  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00ea57d3  4d8b4918                MOV R9,qword ptr [R9 + 0x18]
00ea57d7  488d1d21362400          LEA RBX,[0x10e8dff]
00ea57de  b902000000              MOV ECX,0x2
00ea57e3  4889c7                  MOV RDI,RAX
00ea57e6  be05000000              MOV ESI,0x5
00ea57eb  4989f0                  MOV R8,RSI
00ea57ee  4889d0                  MOV RAX,RDX
00ea57f1  41ffd1                  CALL R9
00ea57f4  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00ea57f9  4889442430              MOV qword ptr [RSP + 0x30],RAX
00ea57fe  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00ea5806  e875e0ffff              CALL 0x00ea3880
00ea580b  4889442478              MOV qword ptr [RSP + 0x78],RAX
00ea5810  488d0589700a00          LEA RAX,[0xf4c8a0]
00ea5817  e864cb56ff              CALL 0x00412380
00ea581c  833dbd3d3f0100          CMP dword ptr [0x022995e0],0x0
00ea5823  7507                    JNZ 0x00ea582c
00ea5825  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00ea582a  eb0d                    JMP 0x00ea5839
00ea582c  e86fe45cff              CALL 0x00473ca0
00ea5831  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00ea5836  498913                  MOV qword ptr [R11],RDX
00ea5839  488910                  MOV qword ptr [RAX],RDX
00ea583c  488b542430              MOV RDX,qword ptr [RSP + 0x30]
00ea5841  488b5250                MOV RDX,qword ptr [RDX + 0x50]
00ea5845  488d1d2e9a2500          LEA RBX,[0x10ff27a]
00ea584c  b911000000              MOV ECX,0x11
00ea5851  4889c7                  MOV RDI,RAX
00ea5854  be01000000              MOV ESI,0x1
00ea5859  4989f0                  MOV R8,RSI
00ea585c  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00ea5861  ffd2                    CALL RDX
00ea5863  4881c498000000          ADD RSP,0x98
00ea586a  5d                      POP RBP
00ea586b  c3                      RET
00ea586c  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea5871  e86ac55cff              CALL 0x00471de0
00ea5876  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea587b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea5880  e93bfdffff              JMP 0x00ea55c0
