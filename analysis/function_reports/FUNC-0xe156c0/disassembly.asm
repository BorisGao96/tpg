// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelParamForEval
// function_id: FUNC-0xe156c0
// entry: 0xe156c0  body_end(excl): 0xe16045
// instructions: 462

00e156c0  4c8da424b0f8ffff        LEA R12,[RSP + -0x750]
00e156c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e156cc  0f864c090000            JBE 0x00e1601e
00e156d2  55                      PUSH RBP
00e156d3  4889e5                  MOV RBP,RSP
00e156d6  4881ecc8070000          SUB RSP,0x7c8
00e156dd  48898c2428080000        MOV qword ptr [RSP + 0x828],RCX
00e156e5  48899c2420080000        MOV qword ptr [RSP + 0x820],RBX
00e156ed  488dbc2488060000        LEA RDI,[RSP + 0x688]
00e156f5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e156fe  6690                    NOP
00e15700  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15705  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1570a  e82eec65ff              CALL 0x0047433d
00e1570f  488b6d00                MOV RBP,qword ptr [RBP]
00e15713  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e15717  488b8080000000          MOV RAX,qword ptr [RAX + 0x80]
00e1571e  488b5220                MOV RDX,qword ptr [RDX + 0x20]
00e15722  488bbc24d8070000        MOV RDI,qword ptr [RSP + 0x7d8]
00e1572a  488bb424e0070000        MOV RSI,qword ptr [RSP + 0x7e0]
00e15732  ffd2                    CALL RDX
00e15734  488dbc2488060000        LEA RDI,[RSP + 0x688]
00e1573c  4889e6                  MOV RSI,RSP
00e1573f  90                      NOP
00e15740  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15745  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1574a  e8d9ee65ff              CALL 0x00474628
00e1574f  488b6d00                MOV RBP,qword ptr [RBP]
00e15753  488dbc2448050000        LEA RDI,[RSP + 0x548]
00e1575b  488db42488060000        LEA RSI,[RSP + 0x688]
00e15763  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15768  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1576d  e8b6ee65ff              CALL 0x00474628
00e15772  488b6d00                MOV RBP,qword ptr [RBP]
00e15776  4885c0                  TEST RAX,RAX
00e15779  0f85b2040000            JNZ 0x00e15c31
00e1577f  80bc248205000000        CMP byte ptr [RSP + 0x582],0x0
00e15787  0f8585010000            JNZ 0x00e15912
00e1578d  4883bc24e007000006      CMP qword ptr [RSP + 0x7e0],0x6
00e15796  7c24                    JL 0x00e157bc
00e15798  488b8424d8070000        MOV RAX,qword ptr [RSP + 0x7d8]
00e157a0  488d1d5fcd2d00          LEA RBX,[0x10f2506]
00e157a7  b906000000              MOV ECX,0x6
00e157ac  e8cf1f5fff              CALL 0x00407780
00e157b1  84c0                    TEST AL,AL
00e157b3  7407                    JZ 0x00e157bc
00e157b5  ba01000000              MOV EDX,0x1
00e157ba  eb27                    JMP 0x00e157e3
00e157bc  488b8424d8070000        MOV RAX,qword ptr [RSP + 0x7d8]
00e157c4  488b9c24e0070000        MOV RBX,qword ptr [RSP + 0x7e0]
00e157cc  488d0d39cd2d00          LEA RCX,[0x10f250c]
00e157d3  bf06000000              MOV EDI,0x6
00e157d8  e823fa6fff              CALL 0x00515200
00e157dd  4885c0                  TEST RAX,RAX
00e157e0  0f9dc2                  SETGE DL
00e157e3  84d2                    TEST DL,DL
00e157e5  0f841c010000            JZ 0x00e15907
00e157eb  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e157f4  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00e157fd  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00e15806  488dbc2438040000        LEA RDI,[RSP + 0x438]
00e1580e  488d7fd0                LEA RDI,[RDI + -0x30]
00e15812  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1581b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e15820  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15825  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1582a  e81ceb65ff              CALL 0x0047434b
00e1582f  488b6d00                MOV RBP,qword ptr [RBP]
00e15833  488d842438040000        LEA RAX,[RSP + 0x438]
00e1583b  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e15843  e8b84d64ff              CALL 0x0045a600
00e15848  898424ec010000          MOV dword ptr [RSP + 0x1ec],EAX
00e1584f  488d050a6a1700          LEA RAX,[0xf8c260]
00e15856  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e1585e  488d0dee4c2d00          LEA RCX,[0x10ea553]
00e15865  bf04000000              MOV EDI,0x4
00e1586a  e8f12560ff              CALL 0x00417e60
00e1586f  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e15877  833d623d480100          CMP dword ptr [0x022995e0],0x0
00e1587e  6690                    NOP
00e15880  740b                    JZ 0x00e1588d
00e15882  488b10                  MOV RDX,qword ptr [RAX]
00e15885  e816e465ff              CALL 0x00473ca0
00e1588a  498913                  MOV qword ptr [R11],RDX
00e1588d  488d15bf4c2d00          LEA RDX,[0x10ea553]
00e15894  488910                  MOV qword ptr [RAX],RDX
00e15897  488d05c2691700          LEA RAX,[0xf8c260]
00e1589e  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e158a6  488d0d15962d00          LEA RCX,[0x10eeec2]
00e158ad  bf05000000              MOV EDI,0x5
00e158b2  e8a92560ff              CALL 0x00417e60
00e158b7  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e158bf  833d1a3d480100          CMP dword ptr [0x022995e0],0x0
00e158c6  740b                    JZ 0x00e158d3
00e158c8  488b10                  MOV RDX,qword ptr [RAX]
00e158cb  e8d0e365ff              CALL 0x00473ca0
00e158d0  498913                  MOV qword ptr [R11],RDX
00e158d3  488d1538cc2d00          LEA RDX,[0x10f2512]
00e158da  488910                  MOV qword ptr [RAX],RDX
00e158dd  488b9424e8070000        MOV RDX,qword ptr [RSP + 0x7e8]
00e158e5  4c8b8424f0070000        MOV R8,qword ptr [RSP + 0x7f0]
00e158ed  4c89842480010000        MOV qword ptr [RSP + 0x180],R8
00e158f5  31c0                    XOR EAX,EAX
00e158f7  31c9                    XOR ECX,ECX
00e158f9  488d1dc0344801          LEA RBX,[0x2298dc0]
00e15900  31f6                    XOR ESI,ESI
00e15902  e9b9030000              JMP 0x00e15cc0
00e15907  31c0                    XOR EAX,EAX
00e15909  31c9                    XOR ECX,ECX
00e1590b  31d2                    XOR EDX,EDX
00e1590d  e948030000              JMP 0x00e15c5a
00e15912  488d0567891300          LEA RAX,[0xf4e280]
00e15919  e862ca5fff              CALL 0x00412380
00e1591e  48b95b223c656f643e22    MOV RCX,0x223e646f653c225b
00e15928  488908                  MOV qword ptr [RAX],RCX
00e1592b  c640085d                MOV byte ptr [RAX + 0x8],0x5d
00e1592f  488dbc2488030000        LEA RDI,[RSP + 0x388]
00e15937  488d35325ecf00          LEA RSI,[0x1b0b770]
00e1593e  6690                    NOP
00e15940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1594a  e857ed65ff              CALL 0x004746a6
00e1594f  488b6d00                MOV RBP,qword ptr [RBP]
00e15953  488b8c24e8070000        MOV RCX,qword ptr [RSP + 0x7e8]
00e1595b  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e15963  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e1596b  48898c2488030000        MOV qword ptr [RSP + 0x388],RCX
00e15973  4889942490030000        MOV qword ptr [RSP + 0x390],RDX
00e1597b  48899c2498030000        MOV qword ptr [RSP + 0x398],RBX
00e15983  bb09000000              MOV EBX,0x9
00e15988  4889d9                  MOV RCX,RBX
00e1598b  e830a45fff              CALL 0x0040fdc0
00e15990  488d0d29b51600          LEA RCX,[0xf80ec0]
00e15997  48898c24e0030000        MOV qword ptr [RSP + 0x3e0],RCX
00e1599f  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e159a7  4883bc24e007000023      CMP qword ptr [RSP + 0x7e0],0x23
00e159b0  7d04                    JGE 0x00e159b6
00e159b2  31c0                    XOR EAX,EAX
00e159b4  eb20                    JMP 0x00e159d6
00e159b6  488b8424d8070000        MOV RAX,qword ptr [RSP + 0x7d8]
00e159be  488d1dfc2d3000          LEA RBX,[0x11187c1]
00e159c5  b923000000              MOV ECX,0x23
00e159ca  e8b11d5fff              CALL 0x00407780
00e159cf  488d0deab41600          LEA RCX,[0xf80ec0]
00e159d6  84c0                    TEST AL,AL
00e159d8  7408                    JZ 0x00e159e2
00e159da  b801000000              MOV EAX,0x1
00e159df  90                      NOP
00e159e0  eb2f                    JMP 0x00e15a11
00e159e2  4883bc24e007000023      CMP qword ptr [RSP + 0x7e0],0x23
00e159eb  7d04                    JGE 0x00e159f1
00e159ed  31c0                    XOR EAX,EAX
00e159ef  eb20                    JMP 0x00e15a11
00e159f1  488b8424d8070000        MOV RAX,qword ptr [RSP + 0x7d8]
00e159f9  488d1de42d3000          LEA RBX,[0x11187e4]
00e15a00  b923000000              MOV ECX,0x23
00e15a05  e8761d5fff              CALL 0x00407780
00e15a0a  488d0dafb41600          LEA RCX,[0xf80ec0]
00e15a11  84c0                    TEST AL,AL
00e15a13  7535                    JNZ 0x00e15a4a
00e15a15  4883bc24e00700001f      CMP qword ptr [RSP + 0x7e0],0x1f
00e15a1e  6690                    NOP
00e15a20  7d04                    JGE 0x00e15a26
00e15a22  31c0                    XOR EAX,EAX
00e15a24  eb20                    JMP 0x00e15a46
00e15a26  488b8424d8070000        MOV RAX,qword ptr [RSP + 0x7d8]
00e15a2e  488d1ddfcf2f00          LEA RBX,[0x1112a14]
00e15a35  b91f000000              MOV ECX,0x1f
00e15a3a  e8411d5fff              CALL 0x00407780
00e15a3f  488d0d7ab41600          LEA RCX,[0xf80ec0]
00e15a46  84c0                    TEST AL,AL
00e15a48  7422                    JZ 0x00e15a6c
00e15a4a  f20f100516b4cd00        MOVSD XMM0,qword ptr [0x01af0e68]
00e15a52  f20f118424b8030000      MOVSD qword ptr [RSP + 0x3b8],XMM0
00e15a5b  f20f1005f5b6cd00        MOVSD XMM0,qword ptr [0x01af1158]
00e15a63  f20f118424c0030000      MOVSD qword ptr [RSP + 0x3c0],XMM0
00e15a6c  488b9c2470050000        MOV RBX,qword ptr [RSP + 0x570]
00e15a74  488b842468050000        MOV RAX,qword ptr [RSP + 0x568]
00e15a7c  0f1f4000                NOP dword ptr [RAX]
00e15a80  4883fb02                CMP RBX,0x2
00e15a84  7507                    JNZ 0x00e15a8d
00e15a86  6681385b5d              CMP word ptr [RAX],0x5d5b
00e15a8b  7424                    JZ 0x00e15ab1
00e15a8d  488b8c2478050000        MOV RCX,qword ptr [RSP + 0x578]
00e15a95  e826a35fff              CALL 0x0040fdc0
00e15a9a  488d151fb41600          LEA RDX,[0xf80ec0]
00e15aa1  48899424e0030000        MOV qword ptr [RSP + 0x3e0],RDX
00e15aa9  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00e15ab1  488b8c2408080000        MOV RCX,qword ptr [RSP + 0x808]
00e15ab9  4885c9                  TEST RCX,RCX
00e15abc  740b                    JZ 0x00e15ac9
00e15abe  488b09                  MOV RCX,qword ptr [RCX]
00e15ac1  48898c24d0030000        MOV qword ptr [RSP + 0x3d0],RCX
00e15ac9  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e15ad1  4885c9                  TEST RCX,RCX
00e15ad4  740a                    JZ 0x00e15ae0
00e15ad6  0fb609                  MOVZX ECX,byte ptr [RCX]
00e15ad9  888c24d8030000          MOV byte ptr [RSP + 0x3d8],CL
00e15ae0  488d05d9832900          LEA RAX,[0x10adec0]
00e15ae7  488d9c2488030000        LEA RBX,[RSP + 0x388]
00e15aef  e8cc9f5fff              CALL 0x0040fac0
00e15af4  4889c3                  MOV RBX,RAX
00e15af7  488d05c2832900          LEA RAX,[0x10adec0]
00e15afe  6690                    NOP
00e15b00  e85bc170ff              CALL 0x00521c60
00e15b05  4885ff                  TEST RDI,RDI
00e15b08  0f843c010000            JZ 0x00e15c4a
00e15b0e  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e15b16  4889b424a8010000        MOV qword ptr [RSP + 0x1a8],RSI
00e15b1e  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e15b22  4889f0                  MOV RAX,RSI
00e15b25  ffd1                    CALL RCX
00e15b27  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e15b2f  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e15b37  488d0542991300          LEA RAX,[0xf4f480]
00e15b3e  6690                    NOP
00e15b40  e83bc85fff              CALL 0x00412380
00e15b45  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e15b4d  488d0d6c491200          LEA RCX,[0xf3a4c0]
00e15b54  488908                  MOV qword ptr [RAX],RCX
00e15b57  488d1592e4cd00          LEA RDX,[0x1af3ff0]
00e15b5e  48895008                MOV qword ptr [RAX + 0x8],RDX
00e15b62  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e15b6a  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e15b72  e8a9a15fff              CALL 0x0040fd20
00e15b77  488d0d42491200          LEA RCX,[0xf3a4c0]
00e15b7e  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e15b86  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e15b8a  833d4f3a480100          CMP dword ptr [0x022995e0],0x0
00e15b91  7410                    JZ 0x00e15ba3
00e15b93  e828e165ff              CALL 0x00473cc0
00e15b98  498903                  MOV qword ptr [R11],RAX
00e15b9b  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e15b9f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e15ba3  48894218                MOV qword ptr [RDX + 0x18],RAX
00e15ba7  488d0512832900          LEA RAX,[0x10adec0]
00e15bae  488d9c2488030000        LEA RBX,[RSP + 0x388]
00e15bb6  e8059f5fff              CALL 0x0040fac0
00e15bbb  488d0dfe822900          LEA RCX,[0x10adec0]
00e15bc2  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e15bca  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e15bce  833d0b3a480100          CMP dword ptr [0x022995e0],0x0
00e15bd5  7410                    JZ 0x00e15be7
00e15bd7  e8e4e065ff              CALL 0x00473cc0
00e15bdc  498903                  MOV qword ptr [R11],RAX
00e15bdf  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e15be3  4d894308                MOV qword ptr [R11 + 0x8],R8
00e15be7  48894228                MOV qword ptr [RDX + 0x28],RAX
00e15beb  488b842420080000        MOV RAX,qword ptr [RSP + 0x820]
00e15bf3  488b9c2428080000        MOV RBX,qword ptr [RSP + 0x828]
00e15bfb  4889d1                  MOV RCX,RDX
00e15bfe  bf03000000              MOV EDI,0x3
00e15c03  4889fe                  MOV RSI,RDI
00e15c06  e89562f0ff              CALL 0x00d1bea0
00e15c0b  31c0                    XOR EAX,EAX
00e15c0d  31db                    XOR EBX,EBX
00e15c0f  4889d9                  MOV RCX,RBX
00e15c12  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e15c1a  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e15c22  41b888270000            MOV R8D,0x2788
00e15c28  4881c4c8070000          ADD RSP,0x7c8
00e15c2f  5d                      POP RBP
00e15c30  c3                      RET
00e15c31  4889c7                  MOV RDI,RAX
00e15c34  4889de                  MOV RSI,RBX
00e15c37  4989c8                  MOV R8,RCX
00e15c3a  31c0                    XOR EAX,EAX
00e15c3c  31db                    XOR EBX,EBX
00e15c3e  4889d9                  MOV RCX,RBX
00e15c41  4881c4c8070000          ADD RSP,0x7c8
00e15c48  5d                      POP RBP
00e15c49  c3                      RET
00e15c4a  31ff                    XOR EDI,EDI
00e15c4c  31f6                    XOR ESI,ESI
00e15c4e  4531c0                  XOR R8D,R8D
00e15c51  4881c4c8070000          ADD RSP,0x7c8
00e15c58  5d                      POP RBP
00e15c59  c3                      RET
00e15c5a  4889cb                  MOV RBX,RCX
00e15c5d  4889c1                  MOV RCX,RAX
00e15c60  4889d0                  MOV RAX,RDX
00e15c63  ebe5                    JMP 0x00e15c4a
00e15c65  488db42480020000        LEA RSI,[RSP + 0x280]
00e15c6d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e15c76  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e15c7f  90                      NOP
00e15c80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15c85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e15c8a  e84fea65ff              CALL 0x004746de
00e15c8f  488b6d00                MOV RBP,qword ptr [RBP]
00e15c93  488b9424d8010000        MOV RDX,qword ptr [RSP + 0x1d8]
00e15c9b  4883c270                ADD RDX,0x70
00e15c9f  4c8b8c2498010000        MOV R9,qword ptr [RSP + 0x198]
00e15ca7  49ffc1                  INC R9
00e15caa  4c8b842480010000        MOV R8,qword ptr [RSP + 0x180]
00e15cb2  4889de                  MOV RSI,RBX
00e15cb5  4889c3                  MOV RBX,RAX
00e15cb8  4c89c8                  MOV RAX,R9
00e15cbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e15cc0  4c39c0                  CMP RAX,R8
00e15cc3  0f8d81010000            JGE 0x00e15e4a
00e15cc9  48899c24a0010000        MOV qword ptr [RSP + 0x1a0],RBX
00e15cd1  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e15cd9  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e15ce1  48899424d8010000        MOV qword ptr [RSP + 0x1d8],RDX
00e15ce9  488dbc2410020000        LEA RDI,[RSP + 0x210]
00e15cf1  4889f0                  MOV RAX,RSI
00e15cf4  4889d6                  MOV RSI,RDX
00e15cf7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e15d00  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15d05  488d6c24f0              LEA RBP,[RSP + -0x10]
00e15d0a  e8cfe965ff              CALL 0x004746de
00e15d0f  488b6d00                MOV RBP,qword ptr [RBP]
00e15d13  488dbc2480020000        LEA RDI,[RSP + 0x280]
00e15d1b  488d7ff0                LEA RDI,[RDI + -0x10]
00e15d1f  90                      NOP
00e15d20  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15d25  488d6c24f0              LEA RBP,[RSP + -0x10]
00e15d2a  e857e665ff              CALL 0x00474386
00e15d2f  488b6d00                MOV RBP,qword ptr [RBP]
00e15d33  4c8d4001                LEA R8,[RAX + 0x1]
00e15d37  4c89842490010000        MOV qword ptr [RSP + 0x190],R8
00e15d3f  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e15d47  488bbc2418020000        MOV RDI,qword ptr [RSP + 0x218]
00e15d4f  488d050a651700          LEA RAX,[0xf8c260]
00e15d56  488d9c24e0010000        LEA RBX,[RSP + 0x1e0]
00e15d5e  6690                    NOP
00e15d60  e85b1960ff              CALL 0x004176c0
00e15d65  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e15d69  4c8b00                  MOV R8,qword ptr [RAX]
00e15d6c  4c89842480020000        MOV qword ptr [RSP + 0x280],R8
00e15d74  4889942488020000        MOV qword ptr [RSP + 0x288],RDX
00e15d7c  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e15d84  4c8b842428020000        MOV R8,qword ptr [RSP + 0x228]
00e15d8c  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e15d94  4c89842498020000        MOV qword ptr [RSP + 0x298],R8
00e15d9c  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e15da4  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e15dac  4839d9                  CMP RCX,RBX
00e15daf  720a                    JC 0x00e15dbb
00e15db1  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e15db9  eb19                    JMP 0x00e15dd4
00e15dbb  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e15dc3  bf01000000              MOV EDI,0x1
00e15dc8  488d3551232500          LEA RSI,[0x1068120]
00e15dcf  e80cf963ff              CALL 0x004556e0
00e15dd4  486bd370                IMUL RDX,RBX,0x70
00e15dd8  488d3c02                LEA RDI,[RDX + RAX*0x1]
00e15ddc  488d7f90                LEA RDI,[RDI + -0x70]
00e15de0  833df937480100          CMP dword ptr [0x022995e0],0x0
00e15de7  0f8478feffff            JZ 0x00e15c65
00e15ded  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e15df5  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e15dfd  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e15e05  4889bc24c8010000        MOV qword ptr [RSP + 0x1c8],RDI
00e15e0d  488d050c232500          LEA RAX,[0x1068120]
00e15e14  4889fb                  MOV RBX,RDI
00e15e17  488d8c2480020000        LEA RCX,[RSP + 0x280]
00e15e1f  90                      NOP
00e15e20  e8fb2c60ff              CALL 0x00418b20
00e15e25  488b8424d0010000        MOV RAX,qword ptr [RSP + 0x1d0]
00e15e2d  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e15e35  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e15e3d  488bbc24c8010000        MOV RDI,qword ptr [RSP + 0x1c8]
00e15e45  e91bfeffff              JMP 0x00e15c65
00e15e4a  48c78424f002000000000000  MOV qword ptr [RSP + 0x2f0],0x0
00e15e56  488dbc24f8020000        LEA RDI,[RSP + 0x2f8]
00e15e5e  4889f0                  MOV RAX,RSI
00e15e61  488d35e844cf00          LEA RSI,[0x1b0a350]
00e15e68  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e15e6d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e15e72  e84be865ff              CALL 0x004746c2
00e15e77  488b6d00                MOV RBP,qword ptr [RBP]
00e15e7b  48899c24f0020000        MOV qword ptr [RSP + 0x2f0],RBX
00e15e83  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e15e8b  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e15e93  488b8c2408080000        MOV RCX,qword ptr [RSP + 0x808]
00e15e9b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e15ea0  4885c9                  TEST RCX,RCX
00e15ea3  7418                    JZ 0x00e15ebd
00e15ea5  488b09                  MOV RCX,qword ptr [RCX]
00e15ea8  488d51ff                LEA RDX,[RCX + -0x1]
00e15eac  4881faff070000          CMP RDX,0x7ff
00e15eb3  7708                    JA 0x00e15ebd
00e15eb5  48898c2408030000        MOV qword ptr [RSP + 0x308],RCX
00e15ebd  488d055c362800          LEA RAX,[0x1099520]
00e15ec4  488d9c24f0020000        LEA RBX,[RSP + 0x2f0]
00e15ecc  e8ef9b5fff              CALL 0x0040fac0
00e15ed1  4889c3                  MOV RBX,RAX
00e15ed4  488d0545362800          LEA RAX,[0x1099520]
00e15edb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e15ee0  e87bbd70ff              CALL 0x00521c60
00e15ee5  4885ff                  TEST RDI,RDI
00e15ee8  750e                    JNZ 0x00e15ef8
00e15eea  4889c2                  MOV RDX,RAX
00e15eed  4889c8                  MOV RAX,RCX
00e15ef0  4889d9                  MOV RCX,RBX
00e15ef3  e962fdffff              JMP 0x00e15c5a
00e15ef8  4889b424a8010000        MOV qword ptr [RSP + 0x1a8],RSI
00e15f00  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e15f08  488b4f18                MOV RCX,qword ptr [RDI + 0x18]
00e15f0c  4889f0                  MOV RAX,RSI
00e15f0f  ffd1                    CALL RCX
00e15f11  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e15f19  48899c2480010000        MOV qword ptr [RSP + 0x180],RBX
00e15f21  488d0558951300          LEA RAX,[0xf4f480]
00e15f28  e853c45fff              CALL 0x00412380
00e15f2d  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e15f35  488d0d84451200          LEA RCX,[0xf3a4c0]
00e15f3c  488908                  MOV qword ptr [RAX],RCX
00e15f3f  488d15aae0cd00          LEA RDX,[0x1af3ff0]
00e15f46  48895008                MOV qword ptr [RAX + 0x8],RDX
00e15f4a  488b9c2480010000        MOV RBX,qword ptr [RSP + 0x180]
00e15f52  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e15f5a  e8c19d5fff              CALL 0x0040fd20
00e15f5f  488d0d5a451200          LEA RCX,[0xf3a4c0]
00e15f66  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e15f6e  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e15f72  833d6736480100          CMP dword ptr [0x022995e0],0x0
00e15f79  7415                    JZ 0x00e15f90
00e15f7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e15f80  e83bdd65ff              CALL 0x00473cc0
00e15f85  498903                  MOV qword ptr [R11],RAX
00e15f88  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e15f8c  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e15f90  48894218                MOV qword ptr [RDX + 0x18],RAX
00e15f94  488d0585352800          LEA RAX,[0x1099520]
00e15f9b  488d9c24f0020000        LEA RBX,[RSP + 0x2f0]
00e15fa3  e8189b5fff              CALL 0x0040fac0
00e15fa8  488d0d71352800          LEA RCX,[0x1099520]
00e15faf  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e15fb7  48894a20                MOV qword ptr [RDX + 0x20],RCX
00e15fbb  833d1e36480100          CMP dword ptr [0x022995e0],0x0
00e15fc2  7410                    JZ 0x00e15fd4
00e15fc4  e8f7dc65ff              CALL 0x00473cc0
00e15fc9  498903                  MOV qword ptr [R11],RAX
00e15fcc  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00e15fd0  4d894308                MOV qword ptr [R11 + 0x8],R8
00e15fd4  48894228                MOV qword ptr [RDX + 0x28],RAX
00e15fd8  488b842420080000        MOV RAX,qword ptr [RSP + 0x820]
00e15fe0  488b9c2428080000        MOV RBX,qword ptr [RSP + 0x828]
00e15fe8  4889d1                  MOV RCX,RDX
00e15feb  bf03000000              MOV EDI,0x3
00e15ff0  4889fe                  MOV RSI,RDI
00e15ff3  e8a85ef0ff              CALL 0x00d1bea0
00e15ff8  31c0                    XOR EAX,EAX
00e15ffa  31db                    XOR EBX,EBX
00e15ffc  4889d9                  MOV RCX,RBX
00e15fff  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e16007  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00e1600f  41b888270000            MOV R8D,0x2788
00e16015  4881c4c8070000          ADD RSP,0x7c8
00e1601c  5d                      POP RBP
00e1601d  c3                      RET
00e1601e  4889442448              MOV qword ptr [RSP + 0x48],RAX
00e16023  48895c2450              MOV qword ptr [RSP + 0x50],RBX
00e16028  48894c2458              MOV qword ptr [RSP + 0x58],RCX
00e1602d  e8aebd65ff              CALL 0x00471de0
00e16032  488b442448              MOV RAX,qword ptr [RSP + 0x48]
00e16037  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e1603c  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e16041  e97af6ffff              JMP 0x00e156c0
