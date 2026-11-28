// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelRedirect
// function_id: FUNC-0xe16060
// entry: 0xe16060  body_end(excl): 0xe16364
// instructions: 153

00e16060  4c8da42438feffff        LEA R12,[RSP + -0x1c8]
00e16068  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e1606c  0f86b6020000            JBE 0x00e16328
00e16072  55                      PUSH RBP
00e16073  4889e5                  MOV RBP,RSP
00e16076  4881ec40020000          SUB RSP,0x240
00e1607d  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e16085  48899c2458020000        MOV qword ptr [RSP + 0x258],RBX
00e1608d  48898c2460020000        MOV qword ptr [RSP + 0x260],RCX
00e16095  4889bc2468020000        MOV qword ptr [RSP + 0x268],RDI
00e1609d  4889b42470020000        MOV qword ptr [RSP + 0x270],RSI
00e160a5  488b93b0000000          MOV RDX,qword ptr [RBX + 0xb0]
00e160ac  4889c8                  MOV RAX,RCX
00e160af  ffd2                    CALL RDX
00e160b1  488d1d2c4b2e00          LEA RBX,[0x10fabe4]
00e160b8  b90d000000              MOV ECX,0xd
00e160bd  0f1f00                  NOP dword ptr [RAX]
00e160c0  e8fb8a92ff              CALL 0x0073ebc0
00e160c5  4883fb07                CMP RBX,0x7
00e160c9  7d04                    JGE 0x00e160cf
00e160cb  31c9                    XOR ECX,ECX
00e160cd  eb33                    JMP 0x00e16102
00e160cf  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e160d7  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e160df  488d1df6db2d00          LEA RBX,[0x10f3cdc]
00e160e6  b907000000              MOV ECX,0x7
00e160eb  e890165fff              CALL 0x00407780
00e160f0  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e160f8  89c1                    MOV ECX,EAX
00e160fa  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e16102  84c9                    TEST CL,CL
00e16104  741e                    JZ 0x00e16124
00e16106  4883fb07                CMP RBX,0x7
00e1610a  0f820a020000            JC 0x00e1631a
00e16110  4883c3f9                ADD RBX,-0x7
00e16114  4889da                  MOV RDX,RBX
00e16117  48f7da                  NEG RDX
00e1611a  48c1fa3f                SAR RDX,0x3f
00e1611e  83e207                  AND EDX,0x7
00e16121  4801d0                  ADD RAX,RDX
00e16124  440f11bc24b8010000      MOVUPS xmmword ptr [RSP + 0x1b8],XMM15
00e1612d  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e16135  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e1613e  6690                    NOP
00e16140  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16145  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1614a  e833e265ff              CALL 0x00474382
00e1614f  488b6d00                MOV RBP,qword ptr [RBP]
00e16153  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00e1615b  4c8b4278                MOV R8,qword ptr [RDX + 0x78]
00e1615f  488b9280000000          MOV RDX,qword ptr [RDX + 0x80]
00e16166  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e1616a  488b8c2460020000        MOV RCX,qword ptr [RSP + 0x260]
00e16172  4889c7                  MOV RDI,RAX
00e16175  4889de                  MOV RSI,RBX
00e16178  4889d0                  MOV RAX,RDX
00e1617b  488b9c2458020000        MOV RBX,qword ptr [RSP + 0x258]
00e16183  41ffd0                  CALL R8
00e16186  488b1424                MOV RDX,qword ptr [RSP]
00e1618a  48899424b8010000        MOV qword ptr [RSP + 0x1b8],RDX
00e16192  488dbc24c0010000        LEA RDI,[RSP + 0x1c0]
00e1619a  488d742408              LEA RSI,[RSP + 0x8]
00e1619f  90                      NOP
00e161a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e161a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e161aa  e821e565ff              CALL 0x004746d0
00e161af  488b6d00                MOV RBP,qword ptr [RBP]
00e161b3  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e161bb  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e161c3  488dbc2438010000        LEA RDI,[RSP + 0x138]
00e161cb  488db424c0010000        LEA RSI,[RSP + 0x1c0]
00e161d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e161dc  0f1f4000                NOP dword ptr [RAX]
00e161e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e161e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e161ea  e8e1e465ff              CALL 0x004746d0
00e161ef  488b6d00                MOV RBP,qword ptr [RBP]
00e161f3  4885c0                  TEST RAX,RAX
00e161f6  7563                    JNZ 0x00e1625b
00e161f8  4883bc243001000000      CMP qword ptr [RSP + 0x130],0x0
00e16201  7546                    JNZ 0x00e16249
00e16203  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e1620b  488dbc24d0000000        LEA RDI,[RSP + 0xd0]
00e16213  488d7fe0                LEA RDI,[RDI + -0x20]
00e16217  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e16220  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e16225  488d6c24f0              LEA RBP,[RSP + -0x10]
00e1622a  e85ce165ff              CALL 0x0047438b
00e1622f  488b6d00                MOV RBP,qword ptr [RBP]
00e16233  488d0526601700          LEA RAX,[0xf8c260]
00e1623a  488d8c24d0000000        LEA RCX,[RSP + 0xd0]
00e16242  e879df5fff              CALL 0x004141c0
00e16247  eb56                    JMP 0x00e1629f
00e16249  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e16251  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e16259  eb22                    JMP 0x00e1627d
00e1625b  4889df                  MOV RDI,RBX
00e1625e  4889ce                  MOV RSI,RCX
00e16261  488b9c2470020000        MOV RBX,qword ptr [RSP + 0x270]
00e16269  4889c1                  MOV RCX,RAX
00e1626c  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e16274  4881c440020000          ADD RSP,0x240
00e1627b  5d                      POP RBP
00e1627c  c3                      RET
00e1627d  4889c3                  MOV RBX,RAX
00e16280  31ff                    XOR EDI,EDI
00e16282  31f6                    XOR ESI,ESI
00e16284  4889c8                  MOV RAX,RCX
00e16287  31c9                    XOR ECX,ECX
00e16289  4881c440020000          ADD RSP,0x240
00e16290  5d                      POP RBP
00e16291  c3                      RET
00e16292  488d8424d0000000        LEA RAX,[RSP + 0xd0]
00e1629a  e8c1e15fff              CALL 0x00414460
00e1629f  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e162a7  4885d2                  TEST RDX,RDX
00e162aa  7459                    JZ 0x00e16305
00e162ac  488bb424d8000000        MOV RSI,qword ptr [RSP + 0xd8]
00e162b4  488b3e                  MOV RDI,qword ptr [RSI]
00e162b7  488b7608                MOV RSI,qword ptr [RSI + 0x8]
00e162bb  488b8c2470020000        MOV RCX,qword ptr [RSP + 0x270]
00e162c3  48394a08                CMP qword ptr [RDX + 0x8],RCX
00e162c7  75c9                    JNZ 0x00e16292
00e162c9  4889b424b8000000        MOV qword ptr [RSP + 0xb8],RSI
00e162d1  4889bc24c8000000        MOV qword ptr [RSP + 0xc8],RDI
00e162d9  488b1a                  MOV RBX,qword ptr [RDX]
00e162dc  488b842468020000        MOV RAX,qword ptr [RSP + 0x268]
00e162e4  e897145fff              CALL 0x00407780
00e162e9  84c0                    TEST AL,AL
00e162eb  74a5                    JZ 0x00e16292
00e162ed  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e162f5  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e162fd  0f1f00                  NOP dword ptr [RAX]
00e16300  e978ffffff              JMP 0x00e1627d
00e16305  488b842470020000        MOV RAX,qword ptr [RSP + 0x270]
00e1630d  488b8c2468020000        MOV RCX,qword ptr [RSP + 0x268]
00e16315  e963ffffff              JMP 0x00e1627d
00e1631a  b807000000              MOV EAX,0x7
00e1631f  4889d9                  MOV RCX,RBX
00e16322  e8f9dd65ff              CALL 0x00474120
00e16328  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e1632d  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e16332  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e16337  48897c2420              MOV qword ptr [RSP + 0x20],RDI
00e1633c  4889742428              MOV qword ptr [RSP + 0x28],RSI
00e16341  e89aba65ff              CALL 0x00471de0
00e16346  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e1634b  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e16350  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e16355  488b7c2420              MOV RDI,qword ptr [RSP + 0x20]
00e1635a  488b742428              MOV RSI,qword ptr [RSP + 0x28]
00e1635f  90                      NOP
00e16360  e9fbfcffff              JMP 0x00e16060
