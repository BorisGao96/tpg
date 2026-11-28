// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1
// function_id: FUNC-0xe24260
// entry: 0xe24260  body_end(excl): 0xe24807
// instructions: 290

00e24260  4c8da42448ffffff        LEA R12,[RSP + -0xb8]
00e24268  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e2426c  0f8682050000            JBE 0x00e247f4
00e24272  55                      PUSH RBP
00e24273  4889e5                  MOV RBP,RSP
00e24276  4881ec30010000          SUB RSP,0x130
00e2427d  66440fd6bc2428010000    MOVQ qword ptr [RSP + 0x128],XMM15
00e24287  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e2428f  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e24294  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00e24298  4889c3                  MOV RBX,RAX
00e2429b  48c1f83f                SAR RAX,0x3f
00e2429f  4889c6                  MOV RSI,RAX
00e242a2  48b8073a6da0d3063a6d    MOV RAX,0x6d3a06d3a06d3a07
00e242ac  4889d7                  MOV RDI,RDX
00e242af  48f7eb                  IMUL RBX
00e242b2  48c1fa07                SAR RDX,0x7
00e242b6  4829f2                  SUB RDX,RSI
00e242b9  4889942480000000        MOV qword ptr [RSP + 0x80],RDX
00e242c1  488db32c010000          LEA RSI,[RBX + 0x12c]
00e242c8  4889742460              MOV qword ptr [RSP + 0x60],RSI
00e242cd  4c8b4710                MOV R8,qword ptr [RDI + 0x10]
00e242d1  4c89842400010000        MOV qword ptr [RSP + 0x100],R8
00e242d9  4869c2002d3101          IMUL RAX,RDX,0x1312d00
00e242e0  4c8b4f30                MOV R9,qword ptr [RDI + 0x30]
00e242e4  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e242ec  4c8b5738                MOV R10,qword ptr [RDI + 0x38]
00e242f0  4c89542440              MOV qword ptr [RSP + 0x40],R10
00e242f5  4c8b5f50                MOV R11,qword ptr [RDI + 0x50]
00e242f9  4c899c24f8000000        MOV qword ptr [RSP + 0xf8],R11
00e24301  4c8b6758                MOV R12,qword ptr [RDI + 0x58]
00e24305  4c89a42408010000        MOV qword ptr [RSP + 0x108],R12
00e2430d  4c8b6f18                MOV R13,qword ptr [RDI + 0x18]
00e24311  4c89ac24e0000000        MOV qword ptr [RSP + 0xe0],R13
00e24319  4c8b7f20                MOV R15,qword ptr [RDI + 0x20]
00e2431d  4c897c2468              MOV qword ptr [RSP + 0x68],R15
00e24322  4c8b5f28                MOV R11,qword ptr [RDI + 0x28]
00e24326  4c899c24f0000000        MOV qword ptr [RSP + 0xf0],R11
00e2432e  488b7f48                MOV RDI,qword ptr [RDI + 0x48]
00e24332  4889bc2410010000        MOV qword ptr [RSP + 0x110],RDI
00e2433a  440f11bc2418010000      MOVUPS xmmword ptr [RSP + 0x118],XMM15
00e24343  4c8d25d6040000          LEA R12,[0xe24820]
00e2434a  4c89a42418010000        MOV qword ptr [RSP + 0x118],R12
00e24352  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00e2435a  488d8c2418010000        LEA RCX,[RSP + 0x118]
00e24362  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e2436a  c644243f01              MOV byte ptr [RSP + 0x3f],0x1
00e2436f  e8ccc564ff              CALL 0x00470940
00e24374  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e2437c  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e24380  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e24384  488b742460              MOV RSI,qword ptr [RSP + 0x60]
00e24389  4839f3                  CMP RBX,RSI
00e2438c  480f4cf3                CMOVL RSI,RBX
00e24390  4839f2                  CMP RDX,RSI
00e24393  0f8241040000            JC 0x00e247da
00e24399  488b842440010000        MOV RAX,qword ptr [RSP + 0x140]
00e243a1  4839f0                  CMP RAX,RSI
00e243a4  0f8728040000            JA 0x00e247d2
00e243aa  4889742460              MOV qword ptr [RSP + 0x60],RSI
00e243af  4c8b01                  MOV R8,qword ptr [RCX]
00e243b2  4829c6                  SUB RSI,RAX
00e243b5  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e243ba  4829c2                  SUB RDX,RAX
00e243bd  48c1e002                SHL RAX,0x2
00e243c1  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e243c6  4889d7                  MOV RDI,RDX
00e243c9  48f7da                  NEG RDX
00e243cc  48c1fa3f                SAR RDX,0x3f
00e243d0  4821c2                  AND RDX,RAX
00e243d3  498d1c10                LEA RBX,[R8 + RDX*0x1]
00e243d7  31c0                    XOR EAX,EAX
00e243d9  4889f1                  MOV RCX,RSI
00e243dc  0f1f4000                NOP dword ptr [RAX]
00e243e0  e83b5863ff              CALL 0x00459c20
00e243e5  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e243ed  4889c7                  MOV RDI,RAX
00e243f0  4889de                  MOV RSI,RBX
00e243f3  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e243fb  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e24400  e83b050000              CALL 0x00e24940
00e24405  4885f6                  TEST RSI,RSI
00e24408  7478                    JZ 0x00e24482
00e2440a  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e2440f  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e24417  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e24420  4839c1                  CMP RCX,RAX
00e24423  0f86a4030000            JBE 0x00e247cd
00e24429  48c1e005                SHL RAX,0x5
00e2442d  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e24435  c6040100                MOV byte ptr [RCX + RAX*0x1],0x0
00e24439  c644010100              MOV byte ptr [RCX + RAX*0x1 + 0x1],0x0
00e2443e  4889740108              MOV qword ptr [RCX + RAX*0x1 + 0x8],RSI
00e24443  4c894c0118              MOV qword ptr [RCX + RAX*0x1 + 0x18],R9
00e24448  833d9151470100          CMP dword ptr [0x022995e0],0x0
00e2444f  7411                    JZ 0x00e24462
00e24451  e86af864ff              CALL 0x00473cc0
00e24456  4d8903                  MOV qword ptr [R11],R8
00e24459  488b5c0110              MOV RBX,qword ptr [RCX + RAX*0x1 + 0x10]
00e2445e  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e24462  4c89440110              MOV qword ptr [RCX + RAX*0x1 + 0x10],R8
00e24467  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e2446c  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e24474  488b02                  MOV RAX,qword ptr [RDX]
00e24477  ffd0                    CALL RAX
00e24479  4881c430010000          ADD RSP,0x130
00e24480  5d                      POP RBP
00e24481  c3                      RET
00e24482  4885ff                  TEST RDI,RDI
00e24485  0f84b7010000            JZ 0x00e24642
00e2448b  8844243e                MOV byte ptr [RSP + 0x3e],AL
00e2448f  885c243d                MOV byte ptr [RSP + 0x3d],BL
00e24493  48897c2458              MOV qword ptr [RSP + 0x58],RDI
00e24498  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e244a0  488bb42410010000        MOV RSI,qword ptr [RSP + 0x110]
00e244a8  48833e00                CMP qword ptr [RSI],0x0
00e244ac  0f85c5000000            JNZ 0x00e24577
00e244b2  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e244ba  488b5610                MOV RDX,qword ptr [RSI + 0x10]
00e244be  4c8b442460              MOV R8,qword ptr [RSP + 0x60]
00e244c3  4c39c2                  CMP RDX,R8
00e244c6  0f82f9020000            JC 0x00e247c5
00e244cc  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e244d4  4d8b08                  MOV R9,qword ptr [R8]
00e244d7  4c898c24d8000000        MOV qword ptr [RSP + 0xd8],R9
00e244df  4d8b5008                MOV R10,qword ptr [R8 + 0x8]
00e244e3  4c89542450              MOV qword ptr [RSP + 0x50],R10
00e244e8  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00e244f0  4c29da                  SUB RDX,R11
00e244f3  4889d7                  MOV RDI,RDX
00e244f6  48f7da                  NEG RDX
00e244f9  48c1fa3f                SAR RDX,0x3f
00e244fd  4c8b5c2470              MOV R11,qword ptr [RSP + 0x70]
00e24502  4921d3                  AND R11,RDX
00e24505  488b16                  MOV RDX,qword ptr [RSI]
00e24508  4a8d1c1a                LEA RBX,[RDX + R11*0x1]
00e2450c  488d8424a8000000        LEA RAX,[RSP + 0xa8]
00e24514  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e24519  e8025763ff              CALL 0x00459c20
00e2451e  4889c1                  MOV RCX,RAX
00e24521  4889df                  MOV RDI,RBX
00e24524  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e2452c  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e24531  49c7c1ffffffff          MOV R9,-0x1
00e24538  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e24540  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e24545  e836046fff              CALL 0x00514980
00e2454a  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e24552  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e24556  833d8350470100          CMP dword ptr [0x022995e0],0x0
00e2455d  7410                    JZ 0x00e2456f
00e2455f  90                      NOP
00e24560  e85bf764ff              CALL 0x00473cc0
00e24565  498903                  MOV qword ptr [R11],RAX
00e24568  488b1a                  MOV RBX,qword ptr [RDX]
00e2456b  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e2456f  488902                  MOV qword ptr [RDX],RAX
00e24572  e9c1000000              JMP 0x00e24638
00e24577  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e2457f  488b5610                MOV RDX,qword ptr [RSI + 0x10]
00e24583  4c8b442460              MOV R8,qword ptr [RSP + 0x60]
00e24588  4c39c2                  CMP RDX,R8
00e2458b  0f822c020000            JC 0x00e247bd
00e24591  4c8b842408010000        MOV R8,qword ptr [RSP + 0x108]
00e24599  4d8b08                  MOV R9,qword ptr [R8]
00e2459c  4c898c24d0000000        MOV qword ptr [RSP + 0xd0],R9
00e245a4  4d8b5008                MOV R10,qword ptr [R8 + 0x8]
00e245a8  4c89542448              MOV qword ptr [RSP + 0x48],R10
00e245ad  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00e245b5  4c29da                  SUB RDX,R11
00e245b8  4889d7                  MOV RDI,RDX
00e245bb  48f7da                  NEG RDX
00e245be  48c1fa3f                SAR RDX,0x3f
00e245c2  4c8b5c2470              MOV R11,qword ptr [RSP + 0x70]
00e245c7  4921d3                  AND R11,RDX
00e245ca  488b16                  MOV RDX,qword ptr [RSI]
00e245cd  4a8d1c1a                LEA RBX,[RDX + R11*0x1]
00e245d1  488d842488000000        LEA RAX,[RSP + 0x88]
00e245d9  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e245de  6690                    NOP
00e245e0  e83b5663ff              CALL 0x00459c20
00e245e5  4889c1                  MOV RCX,RAX
00e245e8  4889df                  MOV RDI,RBX
00e245eb  488bb424e8000000        MOV RSI,qword ptr [RSP + 0xe8]
00e245f3  4c8b442458              MOV R8,qword ptr [RSP + 0x58]
00e245f8  49c7c1ffffffff          MOV R9,-0x1
00e245ff  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e24607  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e2460c  e86f036fff              CALL 0x00514980
00e24611  488b942408010000        MOV RDX,qword ptr [RSP + 0x108]
00e24619  48895a08                MOV qword ptr [RDX + 0x8],RBX
00e2461d  833dbc4f470100          CMP dword ptr [0x022995e0],0x0
00e24624  740f                    JZ 0x00e24635
00e24626  e895f664ff              CALL 0x00473cc0
00e2462b  498903                  MOV qword ptr [R11],RAX
00e2462e  488b1a                  MOV RBX,qword ptr [RDX]
00e24631  49895b08                MOV qword ptr [R11 + 0x8],RBX
00e24635  488902                  MOV qword ptr [RDX],RAX
00e24638  0fb644243e              MOVZX EAX,byte ptr [RSP + 0x3e]
00e2463d  0fb65c243d              MOVZX EBX,byte ptr [RSP + 0x3d]
00e24642  84c0                    TEST AL,AL
00e24644  747a                    JZ 0x00e246c0
00e24646  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e2464b  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e24653  4839c1                  CMP RCX,RAX
00e24656  0f865c010000            JBE 0x00e247b8
00e2465c  48c1e005                SHL RAX,0x5
00e24660  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e24668  c6040101                MOV byte ptr [RCX + RAX*0x1],0x1
00e2466c  c644010100              MOV byte ptr [RCX + RAX*0x1 + 0x1],0x0
00e24671  48c744010800000000      MOV qword ptr [RCX + RAX*0x1 + 0x8],0x0
00e2467a  48c744011800000000      MOV qword ptr [RCX + RAX*0x1 + 0x18],0x0
00e24683  833d564f470100          CMP dword ptr [0x022995e0],0x0
00e2468a  740d                    JZ 0x00e24699
00e2468c  488b5c0110              MOV RBX,qword ptr [RCX + RAX*0x1 + 0x10]
00e24691  e80af664ff              CALL 0x00473ca0
00e24696  49891b                  MOV qword ptr [R11],RBX
00e24699  48c744011000000000      MOV qword ptr [RCX + RAX*0x1 + 0x10],0x0
00e246a2  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e246a7  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e246af  488b02                  MOV RAX,qword ptr [RDX]
00e246b2  ffd0                    CALL RAX
00e246b4  4881c430010000          ADD RSP,0x130
00e246bb  5d                      POP RBP
00e246bc  c3                      RET
00e246c0  84db                    TEST BL,BL
00e246c2  7477                    JZ 0x00e2473b
00e246c4  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e246c9  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e246d1  4839c1                  CMP RCX,RAX
00e246d4  0f86d9000000            JBE 0x00e247b3
00e246da  48c1e005                SHL RAX,0x5
00e246de  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e246e6  c6040100                MOV byte ptr [RCX + RAX*0x1],0x0
00e246ea  c644010101              MOV byte ptr [RCX + RAX*0x1 + 0x1],0x1
00e246ef  48c744010800000000      MOV qword ptr [RCX + RAX*0x1 + 0x8],0x0
00e246f8  48c744011800000000      MOV qword ptr [RCX + RAX*0x1 + 0x18],0x0
00e24701  833dd84e470100          CMP dword ptr [0x022995e0],0x0
00e24708  740d                    JZ 0x00e24717
00e2470a  488b5c0110              MOV RBX,qword ptr [RCX + RAX*0x1 + 0x10]
00e2470f  e88cf564ff              CALL 0x00473ca0
00e24714  49891b                  MOV qword ptr [R11],RBX
00e24717  48c744011000000000      MOV qword ptr [RCX + RAX*0x1 + 0x10],0x0
00e24720  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e24725  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e2472d  488b02                  MOV RAX,qword ptr [RDX]
00e24730  ffd0                    CALL RAX
00e24732  4881c430010000          ADD RSP,0x130
00e24739  5d                      POP RBP
00e2473a  c3                      RET
00e2473b  488b4c2440              MOV RCX,qword ptr [RSP + 0x40]
00e24740  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e24748  4839c1                  CMP RCX,RAX
00e2474b  7661                    JBE 0x00e247ae
00e2474d  48c1e005                SHL RAX,0x5
00e24751  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e24759  c6040100                MOV byte ptr [RCX + RAX*0x1],0x0
00e2475d  c644010100              MOV byte ptr [RCX + RAX*0x1 + 0x1],0x0
00e24762  48c744010800000000      MOV qword ptr [RCX + RAX*0x1 + 0x8],0x0
00e2476b  48c744011800000000      MOV qword ptr [RCX + RAX*0x1 + 0x18],0x0
00e24774  833d654e470100          CMP dword ptr [0x022995e0],0x0
00e2477b  740d                    JZ 0x00e2478a
00e2477d  488b5c0110              MOV RBX,qword ptr [RCX + RAX*0x1 + 0x10]
00e24782  e819f564ff              CALL 0x00473ca0
00e24787  49891b                  MOV qword ptr [R11],RBX
00e2478a  48c744011000000000      MOV qword ptr [RCX + RAX*0x1 + 0x10],0x0
00e24793  c644243f00              MOV byte ptr [RSP + 0x3f],0x0
00e24798  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e247a0  488b02                  MOV RAX,qword ptr [RDX]
00e247a3  ffd0                    CALL RAX
00e247a5  4881c430010000          ADD RSP,0x130
00e247ac  5d                      POP RBP
00e247ad  c3                      RET
00e247ae  e8adf864ff              CALL 0x00474060
00e247b3  e8a8f864ff              CALL 0x00474060
00e247b8  e8a3f864ff              CALL 0x00474060
00e247bd  4c89c1                  MOV RCX,R8
00e247c0  e81bf964ff              CALL 0x004740e0
00e247c5  4c89c1                  MOV RCX,R8
00e247c8  e813f964ff              CALL 0x004740e0
00e247cd  e88ef864ff              CALL 0x00474060
00e247d2  4889f1                  MOV RCX,RSI
00e247d5  e846f964ff              CALL 0x00474120
00e247da  4889f1                  MOV RCX,RSI
00e247dd  0f1f00                  NOP dword ptr [RAX]
00e247e0  e8fbf864ff              CALL 0x004740e0
00e247f4  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e247f9  e842d564ff              CALL 0x00471d40
00e247fe  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e24803  e958faffff              JMP 0x00e24260
