// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processModelGenerateNotStream
// function_id: FUNC-0xe03ee0
// entry: 0xe03ee0  body_end(excl): 0xe048dc
// instructions: 440

00e03ee0  4c8da424f0f9ffff        LEA R12,[RSP + -0x610]
00e03ee8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e03eec  0f86a1090000            JBE 0x00e04893
00e03ef2  55                      PUSH RBP
00e03ef3  4889e5                  MOV RBP,RSP
00e03ef6  4881ec88060000          SUB RSP,0x688
00e03efd  4889bc2470020000        MOV qword ptr [RSP + 0x270],RDI
00e03f05  48899c24f8070000        MOV qword ptr [RSP + 0x7f8],RBX
00e03f0d  48898c2400080000        MOV qword ptr [RSP + 0x800],RCX
00e03f15  48898424f0070000        MOV qword ptr [RSP + 0x7f0],RAX
00e03f1d  0f1f00                  NOP dword ptr [RAX]
00e03f20  e8db436dff              CALL 0x004d8300
00e03f25  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00e03f2d  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e03f35  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e03f3d  488b942498060000        MOV RDX,qword ptr [RSP + 0x698]
00e03f45  48891424                MOV qword ptr [RSP],RDX
00e03f49  488d7c2408              LEA RDI,[RSP + 0x8]
00e03f4e  488db424a0060000        LEA RSI,[RSP + 0x6a0]
00e03f56  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e03f5f  90                      NOP
00e03f60  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e03f65  488d6c24f0              LEA RBP,[RSP + -0x10]
00e03f6a  e8ab0667ff              CALL 0x0047461a
00e03f6f  488b6d00                MOV RBP,qword ptr [RBP]
00e03f73  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e03f7b  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e03f83  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e03f8b  e8f0230100              CALL 0x00e16380
00e03f90  4c89942420020000        MOV qword ptr [RSP + 0x220],R10
00e03f98  4c898c2450020000        MOV qword ptr [RSP + 0x250],R9
00e03fa0  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e03fa8  4c89842460020000        MOV qword ptr [RSP + 0x260],R8
00e03fb0  4889bc2410020000        MOV qword ptr [RSP + 0x210],RDI
00e03fb8  4889b42418020000        MOV qword ptr [RSP + 0x218],RSI
00e03fc0  4889842498060000        MOV qword ptr [RSP + 0x698],RAX
00e03fc8  48899c24a0060000        MOV qword ptr [RSP + 0x6a0],RBX
00e03fd0  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e03fd8  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e03fe0  e8db34f1ff              CALL 0x00d174c0
00e03fe5  84c0                    TEST AL,AL
00e03fe7  757a                    JNZ 0x00e04063
00e03fe9  e812436dff              CALL 0x004d8300
00e03fee  488bbc2430020000        MOV RDI,qword ptr [RSP + 0x230]
00e03ff6  488bb42438020000        MOV RSI,qword ptr [RSP + 0x238]
00e03ffe  4c8b842468020000        MOV R8,qword ptr [RSP + 0x268]
00e04006  e8353c6dff              CALL 0x004d7c40
00e0400b  4889c1                  MOV RCX,RAX
00e0400e  48c1f83f                SAR RAX,0x3f
00e04012  4889c2                  MOV RDX,RAX
00e04015  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e0401f  4889d3                  MOV RBX,RDX
00e04022  48f7e9                  IMUL RCX
00e04025  48c1fa12                SAR RDX,0x12
00e04029  4829da                  SUB RDX,RBX
00e0402c  4889d0                  MOV RAX,RDX
00e0402f  e86cbc60ff              CALL 0x0040fca0
00e04034  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e0403c  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e04043  488d1d42fc2f00          LEA RBX,[0x1103c8c]
00e0404a  488d3daf661300          LEA RDI,[0xf3a700]
00e04051  4889c6                  MOV RSI,RAX
00e04054  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e0405c  b914000000              MOV ECX,0x14
00e04061  ffd2                    CALL RDX
00e04063  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e0406b  4885c9                  TEST RCX,RCX
00e0406e  0f84ff010000            JZ 0x00e04273
00e04074  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e0407c  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e04084  e83734f1ff              CALL 0x00d174c0
00e04089  84c0                    TEST AL,AL
00e0408b  0f8589010000            JNZ 0x00e0421a
00e04091  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e04099  bb0a000000              MOV EBX,0xa
00e0409e  6690                    NOP
00e040a0  e8bb9068ff              CALL 0x0048d160
00e040a5  e876bc60ff              CALL 0x0040fd20
00e040aa  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e040b2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e040b9  488d1d38bf2e00          LEA RBX,[0x10efff8]
00e040c0  488d3df9631300          LEA RDI,[0xf3a4c0]
00e040c7  4889c6                  MOV RSI,RAX
00e040ca  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e040d2  b906000000              MOV ECX,0x6
00e040d7  ffd2                    CALL RDX
00e040d9  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e040e1  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e040e8  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e040f0  488d1df2282f00          LEA RBX,[0x10f69e9]
00e040f7  488d3d42651300          LEA RDI,[0xf3a640]
00e040fe  488d3543d0ce00          LEA RSI,[0x1af1148]
00e04105  b909000000              MOV ECX,0x9
00e0410a  ffd2                    CALL RDX
00e0410c  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e04114  483da2270000            CMP RAX,0x27a2
00e0411a  753c                    JNZ 0x00e04158
00e0411c  488b9424f8070000        MOV RDX,qword ptr [RSP + 0x7f8]
00e04124  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e0412b  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04133  488d1daf282f00          LEA RBX,[0x10f69e9]
00e0413a  b909000000              MOV ECX,0x9
00e0413f  488d3dfa641300          LEA RDI,[0xf3a640]
00e04146  488d3503d0ce00          LEA RSI,[0x1af1150]
00e0414d  41ffd0                  CALL R8
00e04150  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e04158  e8834e0100              CALL 0x00e18fe0
00e0415d  4889d9                  MOV RCX,RBX
00e04160  4889c3                  MOV RBX,RAX
00e04163  31c0                    XOR EAX,EAX
00e04165  e8965665ff              CALL 0x00459800
00e0416a  e8b1bb60ff              CALL 0x0040fd20
00e0416f  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e04177  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0417e  488d1dc2272f00          LEA RBX,[0x10f6947]
00e04185  488d3d34631300          LEA RDI,[0xf3a4c0]
00e0418c  4889c6                  MOV RSI,RAX
00e0418f  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04197  b909000000              MOV ECX,0x9
00e0419c  ffd2                    CALL RDX
00e0419e  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e041a6  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e041ae  e8ad77f1ff              CALL 0x00d1b960
00e041b3  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e041bb  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e041c3  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e041cb  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e041d3  e8a8510100              CALL 0x00e19380
00e041d8  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e041e1  e83abb60ff              CALL 0x0040fd20
00e041e6  488d0dd3621300          LEA RCX,[0xf3a4c0]
00e041ed  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e041f5  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e041fd  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e04205  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e0420d  bf01000000              MOV EDI,0x1
00e04212  4889f9                  MOV RCX,RDI
00e04215  e82607cdff              CALL 0x00ad4940
00e0421a  90                      NOP
00e0421b  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e04223  488d1d96621300          LEA RBX,[0xf3a4c0]
00e0422a  488d0ddffcce00          LEA RCX,[0x1af3f10]
00e04231  488d3dc8621300          LEA RDI,[0xf3a500]
00e04238  488d3589e84001          LEA RSI,[0x2212ac8]
00e0423f  90                      NOP
00e04240  e89b9b67ff              CALL 0x0047dde0
00e04245  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0424d  e88e4d0100              CALL 0x00e18fe0
00e04252  488bbc2460020000        MOV RDI,qword ptr [RSP + 0x260]
00e0425a  488bb42450020000        MOV RSI,qword ptr [RSP + 0x250]
00e04262  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e0426a  4881c488060000          ADD RSP,0x688
00e04271  5d                      POP RBP
00e04272  c3                      RET
00e04273  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e0427b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e04280  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e04285  488d6c24f0              LEA RBP,[RSP + -0x10]
00e0428a  e8690067ff              CALL 0x004742f8
00e0428f  488b6d00                MOV RBP,qword ptr [RBP]
00e04293  e8c82ef1ff              CALL 0x00d17160
00e04298  488dbc2488040000        LEA RDI,[RSP + 0x488]
00e042a0  4889e6                  MOV RSI,RSP
00e042a3  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e042a8  488d6c24f0              LEA RBP,[RSP + -0x10]
00e042ad  e8ce0267ff              CALL 0x00474580
00e042b2  488b6d00                MOV RBP,qword ptr [RBP]
00e042b6  488dbc2488020000        LEA RDI,[RSP + 0x288]
00e042be  488db42488040000        LEA RSI,[RSP + 0x488]
00e042c6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e042cb  488d6c24f0              LEA RBP,[RSP + -0x10]
00e042d0  e8ab0267ff              CALL 0x00474580
00e042d5  488b6d00                MOV RBP,qword ptr [RBP]
00e042d9  4885c0                  TEST RAX,RAX
00e042dc  7407                    JZ 0x00e042e5
00e042de  31d2                    XOR EDX,EDX
00e042e0  4531db                  XOR R11D,R11D
00e042e3  eb11                    JMP 0x00e042f6
00e042e5  0fb6942438040000        MOVZX EDX,byte ptr [RSP + 0x438]
00e042ed  440fb69c2439040000      MOVZX R11D,byte ptr [RSP + 0x439]
00e042f6  84d2                    TEST DL,DL
00e042f8  7406                    JZ 0x00e04300
00e042fa  31c0                    XOR EAX,EAX
00e042fc  eb33                    JMP 0x00e04331
00e04300  4584db                  TEST R11B,R11B
00e04303  7404                    JZ 0x00e04309
00e04305  31c0                    XOR EAX,EAX
00e04307  eb28                    JMP 0x00e04331
00e04309  4883bc24a00600001f      CMP qword ptr [RSP + 0x6a0],0x1f
00e04312  7d04                    JGE 0x00e04318
00e04314  31c0                    XOR EAX,EAX
00e04316  eb19                    JMP 0x00e04331
00e04318  488b842498060000        MOV RAX,qword ptr [RSP + 0x698]
00e04320  488d1dede63000          LEA RBX,[0x1112a14]
00e04327  b91f000000              MOV ECX,0x1f
00e0432c  e84f3460ff              CALL 0x00407780
00e04331  84c0                    TEST AL,AL
00e04333  0f847a020000            JZ 0x00e045b3
00e04339  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e04341  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00e04345  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e04349  4d8b5b28                MOV R11,qword ptr [R11 + 0x28]
00e0434d  488bbc2498060000        MOV RDI,qword ptr [RSP + 0x698]
00e04355  488bb424a0060000        MOV RSI,qword ptr [RSP + 0x6a0]
00e0435d  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e04365  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e0436d  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00e04375  4c8b8c2410020000        MOV R9,qword ptr [RSP + 0x210]
00e0437d  4c8b942418020000        MOV R10,qword ptr [RSP + 0x218]
00e04385  41ffd3                  CALL R11
00e04388  4885ff                  TEST RDI,RDI
00e0438b  0f8477020000            JZ 0x00e04608
00e04391  4c89842420020000        MOV qword ptr [RSP + 0x220],R8
00e04399  4889bc2428020000        MOV qword ptr [RSP + 0x228],RDI
00e043a1  4889b42450020000        MOV qword ptr [RSP + 0x250],RSI
00e043a9  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e043b1  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e043b9  e80231f1ff              CALL 0x00d174c0
00e043be  6690                    NOP
00e043c0  84c0                    TEST AL,AL
00e043c2  0f8591010000            JNZ 0x00e04559
00e043c8  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e043d0  bb0a000000              MOV EBX,0xa
00e043d5  e8868d68ff              CALL 0x0048d160
00e043da  e841b960ff              CALL 0x0040fd20
00e043df  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e043e7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e043ee  488d1d03bc2e00          LEA RBX,[0x10efff8]
00e043f5  488d3dc4601300          LEA RDI,[0xf3a4c0]
00e043fc  4889c6                  MOV RSI,RAX
00e043ff  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04407  b906000000              MOV ECX,0x6
00e0440c  ffd2                    CALL RDX
00e0440e  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e04416  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e0441d  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04425  488d1dbd252f00          LEA RBX,[0x10f69e9]
00e0442c  488d3d0d621300          LEA RDI,[0xf3a640]
00e04433  488d350ecdce00          LEA RSI,[0x1af1148]
00e0443a  b909000000              MOV ECX,0x9
00e0443f  90                      NOP
00e04440  ffd2                    CALL RDX
00e04442  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0444a  483d9f270000            CMP RAX,0x279f
00e04450  753c                    JNZ 0x00e0448e
00e04452  488b9424f8070000        MOV RDX,qword ptr [RSP + 0x7f8]
00e0445a  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e04461  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04469  488d1d79252f00          LEA RBX,[0x10f69e9]
00e04470  b909000000              MOV ECX,0x9
00e04475  488d3dc4611300          LEA RDI,[0xf3a640]
00e0447c  488d35cdccce00          LEA RSI,[0x1af1150]
00e04483  41ffd0                  CALL R8
00e04486  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0448e  e84d4b0100              CALL 0x00e18fe0
00e04493  4889d9                  MOV RCX,RBX
00e04496  4889c3                  MOV RBX,RAX
00e04499  31c0                    XOR EAX,EAX
00e0449b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e044a0  e85b5365ff              CALL 0x00459800
00e044a5  e876b860ff              CALL 0x0040fd20
00e044aa  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e044b2  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e044b9  488d1d87242f00          LEA RBX,[0x10f6947]
00e044c0  488d3df95f1300          LEA RDI,[0xf3a4c0]
00e044c7  4889c6                  MOV RSI,RAX
00e044ca  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e044d2  b909000000              MOV ECX,0x9
00e044d7  ffd2                    CALL RDX
00e044d9  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e044e1  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e044e9  e87274f1ff              CALL 0x00d1b960
00e044ee  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e044f6  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e044fe  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e04506  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e0450e  e86d4e0100              CALL 0x00e19380
00e04513  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e0451c  0f1f4000                NOP dword ptr [RAX]
00e04520  e8fbb760ff              CALL 0x0040fd20
00e04525  488d0d945f1300          LEA RCX,[0xf3a4c0]
00e0452c  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e04534  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e0453c  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e04544  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e0454c  bf01000000              MOV EDI,0x1
00e04551  4889f9                  MOV RCX,RDI
00e04554  e8e703cdff              CALL 0x00ad4940
00e04559  90                      NOP
00e0455a  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e04562  488d1d575f1300          LEA RBX,[0xf3a4c0]
00e04569  488d0da0f9ce00          LEA RCX,[0x1af3f10]
00e04570  488d3d895f1300          LEA RDI,[0xf3a500]
00e04577  488d354ae54001          LEA RSI,[0x2212ac8]
00e0457e  6690                    NOP
00e04580  e85b9867ff              CALL 0x0047dde0
00e04585  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0458d  e84e4a0100              CALL 0x00e18fe0
00e04592  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e0459a  488bb42450020000        MOV RSI,qword ptr [RSP + 0x250]
00e045a2  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e045aa  4881c488060000          ADD RSP,0x688
00e045b1  5d                      POP RBP
00e045b2  c3                      RET
00e045b3  488b9424f0070000        MOV RDX,qword ptr [RSP + 0x7f0]
00e045bb  4c8b5a28                MOV R11,qword ptr [RDX + 0x28]
00e045bf  488b4230                MOV RAX,qword ptr [RDX + 0x30]
00e045c3  4d8b5b38                MOV R11,qword ptr [R11 + 0x38]
00e045c7  488bbc2498060000        MOV RDI,qword ptr [RSP + 0x698]
00e045cf  488bb424a0060000        MOV RSI,qword ptr [RSP + 0x6a0]
00e045d7  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e045df  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e045e7  4c8b842448020000        MOV R8,qword ptr [RSP + 0x248]
00e045ef  4c8b8c2410020000        MOV R9,qword ptr [RSP + 0x210]
00e045f7  4c8b942418020000        MOV R10,qword ptr [RSP + 0x218]
00e045ff  90                      NOP
00e04600  41ffd3                  CALL R11
00e04603  4885ff                  TEST RDI,RDI
00e04606  756a                    JNZ 0x00e04672
00e04608  48899c2400020000        MOV qword ptr [RSP + 0x200],RBX
00e04610  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e04618  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e04620  90                      NOP
00e04621  488d3dd85e1300          LEA RDI,[0xf3a500]
00e04628  488d3599e44001          LEA RSI,[0x2212ac8]
00e0462f  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e04637  488d1d825e1300          LEA RBX,[0xf3a4c0]
00e0463e  488d0ddbf8ce00          LEA RCX,[0x1af3f20]
00e04645  e8969767ff              CALL 0x0047dde0
00e0464a  488b842440020000        MOV RAX,qword ptr [RSP + 0x240]
00e04652  488b9c2400020000        MOV RBX,qword ptr [RSP + 0x200]
00e0465a  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00e04662  31ff                    XOR EDI,EDI
00e04664  31f6                    XOR ESI,ESI
00e04666  4531c0                  XOR R8D,R8D
00e04669  4881c488060000          ADD RSP,0x688
00e04670  5d                      POP RBP
00e04671  c3                      RET
00e04672  4889bc2428020000        MOV qword ptr [RSP + 0x228],RDI
00e0467a  4c89842420020000        MOV qword ptr [RSP + 0x220],R8
00e04682  4889b42450020000        MOV qword ptr [RSP + 0x250],RSI
00e0468a  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e04692  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e0469a  e8212ef1ff              CALL 0x00d174c0
00e0469f  90                      NOP
00e046a0  84c0                    TEST AL,AL
00e046a2  0f8591010000            JNZ 0x00e04839
00e046a8  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e046b0  bb0a000000              MOV EBX,0xa
00e046b5  e8a68a68ff              CALL 0x0048d160
00e046ba  e861b660ff              CALL 0x0040fd20
00e046bf  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e046c7  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e046ce  488d1d23b92e00          LEA RBX,[0x10efff8]
00e046d5  488d3de45d1300          LEA RDI,[0xf3a4c0]
00e046dc  4889c6                  MOV RSI,RAX
00e046df  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e046e7  b906000000              MOV ECX,0x6
00e046ec  ffd2                    CALL RDX
00e046ee  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e046f6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e046fd  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04705  488d1ddd222f00          LEA RBX,[0x10f69e9]
00e0470c  488d3d2d5f1300          LEA RDI,[0xf3a640]
00e04713  488d352ecace00          LEA RSI,[0x1af1148]
00e0471a  b909000000              MOV ECX,0x9
00e0471f  90                      NOP
00e04720  ffd2                    CALL RDX
00e04722  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0472a  483d95270000            CMP RAX,0x2795
00e04730  753c                    JNZ 0x00e0476e
00e04732  488b9424f8070000        MOV RDX,qword ptr [RSP + 0x7f8]
00e0473a  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00e04741  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e04749  488d1d99222f00          LEA RBX,[0x10f69e9]
00e04750  b909000000              MOV ECX,0x9
00e04755  488d3de45e1300          LEA RDI,[0xf3a640]
00e0475c  488d35edc9ce00          LEA RSI,[0x1af1150]
00e04763  41ffd0                  CALL R8
00e04766  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0476e  e86d480100              CALL 0x00e18fe0
00e04773  4889d9                  MOV RCX,RBX
00e04776  4889c3                  MOV RBX,RAX
00e04779  31c0                    XOR EAX,EAX
00e0477b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e04780  e87b5065ff              CALL 0x00459800
00e04785  e896b560ff              CALL 0x0040fd20
00e0478a  488b8c24f8070000        MOV RCX,qword ptr [RSP + 0x7f8]
00e04792  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e04799  488d1da7212f00          LEA RBX,[0x10f6947]
00e047a0  488d3d195d1300          LEA RDI,[0xf3a4c0]
00e047a7  4889c6                  MOV RSI,RAX
00e047aa  488b842400080000        MOV RAX,qword ptr [RSP + 0x800]
00e047b2  b909000000              MOV ECX,0x9
00e047b7  ffd2                    CALL RDX
00e047b9  488b8424f8070000        MOV RAX,qword ptr [RSP + 0x7f8]
00e047c1  488b9c2400080000        MOV RBX,qword ptr [RSP + 0x800]
00e047c9  e89271f1ff              CALL 0x00d1b960
00e047ce  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00e047d6  488b9c24f8070000        MOV RBX,qword ptr [RSP + 0x7f8]
00e047de  488b8c2400080000        MOV RCX,qword ptr [RSP + 0x800]
00e047e6  488b8424f0070000        MOV RAX,qword ptr [RSP + 0x7f0]
00e047ee  e88d4b0100              CALL 0x00e19380
00e047f3  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e047fc  0f1f4000                NOP dword ptr [RAX]
00e04800  e81bb560ff              CALL 0x0040fd20
00e04805  488d0db45c1300          LEA RCX,[0xf3a4c0]
00e0480c  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e04814  4889842480020000        MOV qword ptr [RSP + 0x280],RAX
00e0481c  488b842458020000        MOV RAX,qword ptr [RSP + 0x258]
00e04824  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e0482c  bf01000000              MOV EDI,0x1
00e04831  4889f9                  MOV RCX,RDI
00e04834  e80701cdff              CALL 0x00ad4940
00e04839  90                      NOP
00e0483a  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e04842  488d1d775c1300          LEA RBX,[0xf3a4c0]
00e04849  488d0dc0f6ce00          LEA RCX,[0x1af3f10]
00e04850  488d3da95c1300          LEA RDI,[0xf3a500]
00e04857  488d356ae24001          LEA RSI,[0x2212ac8]
00e0485e  6690                    NOP
00e04860  e87b9567ff              CALL 0x0047dde0
00e04865  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00e0486d  e86e470100              CALL 0x00e18fe0
00e04872  488bbc2428020000        MOV RDI,qword ptr [RSP + 0x228]
00e0487a  488bb42450020000        MOV RSI,qword ptr [RSP + 0x250]
00e04882  4c8b842420020000        MOV R8,qword ptr [RSP + 0x220]
00e0488a  4881c488060000          ADD RSP,0x688
00e04891  5d                      POP RBP
00e04892  c3                      RET
00e04893  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e0489b  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e048a3  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e048ab  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e048b3  e828d566ff              CALL 0x00471de0
00e048b8  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e048c0  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e048c8  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e048d0  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e048d8  e903f6ffff              JMP 0x00e03ee0
