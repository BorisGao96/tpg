// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult
// function_id: FUNC-0xd340c0
// entry: 0xd340c0  body_end(excl): 0xd361c9
// instructions: 1450

00d340c0  4c8da42428f4ffff        LEA R12,[RSP + -0xbd8]
00d340c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00d340cc  0f8694200000            JBE 0x00d36166
00d340d2  55                      PUSH RBP
00d340d3  4889e5                  MOV RBP,RSP
00d340d6  4881ec500c0000          SUB RSP,0xc50
00d340dd  48899c24700c0000        MOV qword ptr [RSP + 0xc70],RBX
00d340e5  66440fd6bc24480c0000    MOVQ qword ptr [RSP + 0xc48],XMM15
00d340ef  4c899c24a80c0000        MOV qword ptr [RSP + 0xca8],R11
00d340f7  4c899424a00c0000        MOV qword ptr [RSP + 0xca0],R10
00d340ff  4c898c24980c0000        MOV qword ptr [RSP + 0xc98],R9
00d34107  4c898424900c0000        MOV qword ptr [RSP + 0xc90],R8
00d3410f  4889b424880c0000        MOV qword ptr [RSP + 0xc88],RSI
00d34117  4889bc24800c0000        MOV qword ptr [RSP + 0xc80],RDI
00d3411f  48898c24780c0000        MOV qword ptr [RSP + 0xc78],RCX
00d34127  48899c2460040000        MOV qword ptr [RSP + 0x460],RBX
00d3412f  4889842458040000        MOV qword ptr [RSP + 0x458],RAX
00d34137  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d3413f  440f11bc2488040000      MOVUPS xmmword ptr [RSP + 0x488],XMM15
00d34148  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d34154  488d05c5342b00          LEA RAX,[0xfe7620]
00d3415b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d34160  e81be26dff              CALL 0x00412380
00d34165  4889842470040000        MOV qword ptr [RSP + 0x470],RAX
00d3416d  4c8b8c24880c0000        MOV R9,qword ptr [RSP + 0xc88]
00d34175  4983f91f                CMP R9,0x1f
00d34179  740e                    JZ 0x00d34189
00d3417b  b90c000000              MOV ECX,0xc
00d34180  488d15b6653c00          LEA RDX,[0x10fa73d]
00d34187  eb4a                    JMP 0x00d341d3
00d34189  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d34191  488d1d7ce83d00          LEA RBX,[0x1112a14]
00d34198  b91f000000              MOV ECX,0x1f
00d3419d  0f1f00                  NOP dword ptr [RAX]
00d341a0  e8db356dff              CALL 0x00407780
00d341a5  84c0                    TEST AL,AL
00d341a7  7416                    JZ 0x00d341bf
00d341a9  4c8b8c24880c0000        MOV R9,qword ptr [RSP + 0xc88]
00d341b1  b908000000              MOV ECX,0x8
00d341b6  488d15ba193c00          LEA RDX,[0x10f5b77]
00d341bd  eb14                    JMP 0x00d341d3
00d341bf  4c8b8c24880c0000        MOV R9,qword ptr [RSP + 0xc88]
00d341c7  b90c000000              MOV ECX,0xc
00d341cc  488d156a653c00          LEA RDX,[0x10fa73d]
00d341d3  488b842458040000        MOV RAX,qword ptr [RSP + 0x458]
00d341db  488b9c2460040000        MOV RBX,qword ptr [RSP + 0x460]
00d341e3  4889d7                  MOV RDI,RDX
00d341e6  4889ce                  MOV RSI,RCX
00d341e9  4c8b8424800c0000        MOV R8,qword ptr [RSP + 0xc80]
00d341f1  488b8c24780c0000        MOV RCX,qword ptr [RSP + 0xc78]
00d341f9  e842fdffff              CALL 0x00d33f40
00d341fe  6690                    NOP
00d34200  4885db                  TEST RBX,RBX
00d34203  0f8468060000            JZ 0x00d34871
00d34209  48899c24b8020000        MOV qword ptr [RSP + 0x2b8],RBX
00d34211  48898424d8030000        MOV qword ptr [RSP + 0x3d8],RAX
00d34219  e802bb6dff              CALL 0x0040fd20
00d3421e  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00d34226  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d3422d  488d1dfdff3b00          LEA RBX,[0x10f4231]
00d34234  488d3d85622000          LEA RDI,[0xf3a4c0]
00d3423b  4889c6                  MOV RSI,RAX
00d3423e  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d34246  b907000000              MOV ECX,0x7
00d3424b  ffd2                    CALL RDX
00d3424d  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00d34255  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d3425e  6690                    NOP
00d34260  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34265  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3426a  e8890074ff              CALL 0x004742f8
00d3426f  488b6d00                MOV RBP,qword ptr [RBP]
00d34273  e8e82efeff              CALL 0x00d17160
00d34278  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00d34280  4889e6                  MOV RSI,RSP
00d34283  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34288  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3428d  e8ee0274ff              CALL 0x00474580
00d34292  488b6d00                MOV RBP,qword ptr [RBP]
00d34296  488dbc2448080000        LEA RDI,[RSP + 0x848]
00d3429e  488db424480a0000        LEA RSI,[RSP + 0xa48]
00d342a6  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d342ab  488d6c24f0              LEA RBP,[RSP + -0x10]
00d342b0  e8cb0274ff              CALL 0x00474580
00d342b5  488b6d00                MOV RBP,qword ptr [RBP]
00d342b9  4885c0                  TEST RAX,RAX
00d342bc  7409                    JZ 0x00d342c7
00d342be  31ff                    XOR EDI,EDI
00d342c0  4531c0                  XOR R8D,R8D
00d342c3  31d2                    XOR EDX,EDX
00d342c5  eb2e                    JMP 0x00d342f5
00d342c7  488b9424f0090000        MOV RDX,qword ptr [RSP + 0x9f0]
00d342cf  488bb424e8090000        MOV RSI,qword ptr [RSP + 0x9e8]
00d342d7  0fb6bc24f9090000        MOVZX EDI,byte ptr [RSP + 0x9f9]
00d342df  4885d2                  TEST RDX,RDX
00d342e2  41b800000000            MOV R8D,0x0
00d342e8  4c0f45c2                CMOVNZ R8,RDX
00d342ec  ba00000000              MOV EDX,0x0
00d342f1  480f45d6                CMOVNZ RDX,RSI
00d342f5  4c89842428020000        MOV qword ptr [RSP + 0x228],R8
00d342fd  4889942458030000        MOV qword ptr [RSP + 0x358],RDX
00d34305  4084ff                  TEST DIL,DIL
00d34308  0f84f1000000            JZ 0x00d343ff
00d3430e  488bb424880c0000        MOV RSI,qword ptr [RSP + 0xc88]
00d34316  4883fe1f                CMP RSI,0x1f
00d3431a  7406                    JZ 0x00d34322
00d3431c  31c0                    XOR EAX,EAX
00d3431e  6690                    NOP
00d34320  eb31                    JMP 0x00d34353
00d34322  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d3432a  488d1de3e63d00          LEA RBX,[0x1112a14]
00d34331  b91f000000              MOV ECX,0x1f
00d34336  e845346dff              CALL 0x00407780
00d3433b  488b942458030000        MOV RDX,qword ptr [RSP + 0x358]
00d34343  488bb424880c0000        MOV RSI,qword ptr [RSP + 0xc88]
00d3434b  4c8b842428020000        MOV R8,qword ptr [RSP + 0x228]
00d34353  84c0                    TEST AL,AL
00d34355  751d                    JNZ 0x00d34374
00d34357  488b8424900c0000        MOV RAX,qword ptr [RSP + 0xc90]
00d3435f  488b9c24980c0000        MOV RBX,qword ptr [RSP + 0xc98]
00d34367  488b8c24a00c0000        MOV RCX,qword ptr [RSP + 0xca0]
00d3436f  e9a3000000              JMP 0x00d34417
00d34374  488d05853f3800          LEA RAX,[0x10b8300]
00d3437b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d34380  e8fbdf6dff              CALL 0x00412380
00d34385  4889842478040000        MOV qword ptr [RSP + 0x478],RAX
00d3438d  488b9c24980c0000        MOV RBX,qword ptr [RSP + 0xc98]
00d34395  488b8c24a00c0000        MOV RCX,qword ptr [RSP + 0xca0]
00d3439d  488d3d3c111e00          LEA RDI,[0xf154e0]
00d343a4  4889c6                  MOV RSI,RAX
00d343a7  488b8424900c0000        MOV RAX,qword ptr [RSP + 0xc90]
00d343af  e84c707eff              CALL 0x0051b400
00d343b4  488b9c2478040000        MOV RBX,qword ptr [RSP + 0x478]
00d343bc  48c743080e000000        MOV qword ptr [RBX + 0x8],0xe
00d343c4  833d1552560100          CMP dword ptr [0x022995e0],0x0
00d343cb  740b                    JZ 0x00d343d8
00d343cd  488b0b                  MOV RCX,qword ptr [RBX]
00d343d0  e8cbf873ff              CALL 0x00473ca0
00d343d5  49890b                  MOV qword ptr [R11],RCX
00d343d8  488d0db2823c00          LEA RCX,[0x10fc691]
00d343df  48890b                  MOV qword ptr [RBX],RCX
00d343e2  488d05173f3800          LEA RAX,[0x10b8300]
00d343e9  e8d2b66dff              CALL 0x0040fac0
00d343ee  4889c3                  MOV RBX,RAX
00d343f1  488d05083f3800          LEA RAX,[0x10b8300]
00d343f8  e863d87eff              CALL 0x00521c60
00d343fd  eb18                    JMP 0x00d34417
00d343ff  488b8424900c0000        MOV RAX,qword ptr [RSP + 0xc90]
00d34407  488b9c24980c0000        MOV RBX,qword ptr [RSP + 0xc98]
00d3440f  488b8c24a00c0000        MOV RCX,qword ptr [RSP + 0xca0]
00d34417  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00d3441f  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00d34427  48898424c8030000        MOV qword ptr [RSP + 0x3c8],RAX
00d3442f  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d34437  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d3443f  90                      NOP
00d34440  e81b75feff              CALL 0x00d1b960
00d34445  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00d3444d  440f11bc24d0040000      MOVUPS xmmword ptr [RSP + 0x4d0],XMM15
00d34456  440f11bc24e0040000      MOVUPS xmmword ptr [RSP + 0x4e0],XMM15
00d3445f  488d0d5a602000          LEA RCX,[0xf3a4c0]
00d34466  48898c24d0040000        MOV qword ptr [RSP + 0x4d0],RCX
00d3446e  488d15db10dc00          LEA RDX,[0x1af5550]
00d34475  48899424d8040000        MOV qword ptr [RSP + 0x4d8],RDX
00d3447d  488b9c24c8030000        MOV RBX,qword ptr [RSP + 0x3c8]
00d34485  31c0                    XOR EAX,EAX
00d34487  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00d3448f  e86c5372ff              CALL 0x00459800
00d34494  e887b86dff              CALL 0x0040fd20
00d34499  488d0d20602000          LEA RCX,[0xf3a4c0]
00d344a0  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00d344a8  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00d344b0  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00d344b8  488d9c24d0040000        LEA RBX,[RSP + 0x4d0]
00d344c0  bf02000000              MOV EDI,0x2
00d344c5  4889f9                  MOV RCX,RDI
00d344c8  e87304daff              CALL 0x00ad4940
00d344cd  90                      NOP
00d344ce  440f11bc2468050000      MOVUPS xmmword ptr [RSP + 0x568],XMM15
00d344d7  440f11bc2470050000      MOVUPS xmmword ptr [RSP + 0x570],XMM15
00d344e0  440f11bc2480050000      MOVUPS xmmword ptr [RSP + 0x580],XMM15
00d344e9  488d0d10290000          LEA RCX,[0xd36e00]
00d344f0  48898c2468050000        MOV qword ptr [RSP + 0x568],RCX
00d344f8  48c78424780500000c000000  MOV qword ptr [RSP + 0x578],0xc
00d34504  488d0d92563c00          LEA RCX,[0x10f9b9d]
00d3450b  48898c2470050000        MOV qword ptr [RSP + 0x570],RCX
00d34513  48c784248805000010000000  MOV qword ptr [RSP + 0x588],0x10
00d3451f  488d0d629c3c00          LEA RCX,[0x10fe188]
00d34526  48898c2480050000        MOV qword ptr [RSP + 0x580],RCX
00d3452e  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d34536  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d3453e  6690                    NOP
00d34540  e8db65feff              CALL 0x00d1ab20
00d34545  b907000000              MOV ECX,0x7
00d3454a  4889c7                  MOV RDI,RAX
00d3454d  4889de                  MOV RSI,RBX
00d34550  31c0                    XOR EAX,EAX
00d34552  488d1d83f73b00          LEA RBX,[0x10f3cdc]
00d34559  e8224f72ff              CALL 0x00459480
00d3455e  440f11bc2440050000      MOVUPS xmmword ptr [RSP + 0x540],XMM15
00d34567  440f11bc2448050000      MOVUPS xmmword ptr [RSP + 0x548],XMM15
00d34570  440f11bc2458050000      MOVUPS xmmword ptr [RSP + 0x558],XMM15
00d34579  488d0d00280000          LEA RCX,[0xd36d80]
00d34580  48898c2440050000        MOV qword ptr [RSP + 0x540],RCX
00d34588  48c78424500500000d000000  MOV qword ptr [RSP + 0x550],0xd
00d34594  488d0d49663c00          LEA RCX,[0x10fabe4]
00d3459b  48898c2448050000        MOV qword ptr [RSP + 0x548],RCX
00d345a3  48899c2460050000        MOV qword ptr [RSP + 0x560],RBX
00d345ab  4889842458050000        MOV qword ptr [RSP + 0x558],RAX
00d345b3  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d345bb  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d345c3  e81869feff              CALL 0x00d1aee0
00d345c8  bb0a000000              MOV EBX,0xa
00d345cd  e88e8b75ff              CALL 0x0048d160
00d345d2  440f11bc2418050000      MOVUPS xmmword ptr [RSP + 0x518],XMM15
00d345db  440f11bc2420050000      MOVUPS xmmword ptr [RSP + 0x520],XMM15
00d345e4  440f11bc2430050000      MOVUPS xmmword ptr [RSP + 0x530],XMM15
00d345ed  488d0d0c270000          LEA RCX,[0xd36d00]
00d345f4  48898c2418050000        MOV qword ptr [RSP + 0x518],RCX
00d345fc  48c784242805000013000000  MOV qword ptr [RSP + 0x528],0x13
00d34608  488d0dfdd93c00          LEA RCX,[0x110200c]
00d3460f  48898c2420050000        MOV qword ptr [RSP + 0x520],RCX
00d34617  48899c2438050000        MOV qword ptr [RSP + 0x538],RBX
00d3461f  4889842430050000        MOV qword ptr [RSP + 0x530],RAX
00d34627  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d3462f  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d34637  e8e430feff              CALL 0x00d17720
00d3463c  440f11bc24f0040000      MOVUPS xmmword ptr [RSP + 0x4f0],XMM15
00d34645  440f11bc24f8040000      MOVUPS xmmword ptr [RSP + 0x4f8],XMM15
00d3464e  440f11bc2408050000      MOVUPS xmmword ptr [RSP + 0x508],XMM15
00d34657  488d0d22260000          LEA RCX,[0xd36c80]
00d3465e  48898c24f0040000        MOV qword ptr [RSP + 0x4f0],RCX
00d34666  48c78424000500000c000000  MOV qword ptr [RSP + 0x500],0xc
00d34672  488d0dd0603c00          LEA RCX,[0x10fa749]
00d34679  48898c24f8040000        MOV qword ptr [RSP + 0x4f8],RCX
00d34681  48899c2410050000        MOV qword ptr [RSP + 0x510],RBX
00d34689  4889842408050000        MOV qword ptr [RSP + 0x508],RAX
00d34691  90                      NOP
00d34692  488d0547612d00          LEA RAX,[0x100a7e0]
00d34699  e8e2dc6dff              CALL 0x00412380
00d3469e  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00d346a6  48894808                MOV qword ptr [RAX + 0x8],RCX
00d346aa  488b9424a8020000        MOV RDX,qword ptr [RSP + 0x2a8]
00d346b2  48895010                MOV qword ptr [RAX + 0x10],RDX
00d346b6  833d234f560100          CMP dword ptr [0x022995e0],0x0
00d346bd  750a                    JNZ 0x00d346c9
00d346bf  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00d346c7  eb10                    JMP 0x00d346d9
00d346c9  e8d2f573ff              CALL 0x00473ca0
00d346ce  488b9424c8030000        MOV RDX,qword ptr [RSP + 0x3c8]
00d346d6  498913                  MOV qword ptr [R11],RDX
00d346d9  488910                  MOV qword ptr [RAX],RDX
00d346dc  90                      NOP
00d346dd  440f11bc2498040000      MOVUPS xmmword ptr [RSP + 0x498],XMM15
00d346e6  4c8d0533250000          LEA R8,[0xd36c20]
00d346ed  4c89842498040000        MOV qword ptr [RSP + 0x498],R8
00d346f5  48898424a0040000        MOV qword ptr [RSP + 0x4a0],RAX
00d346fd  440f11bc24c0050000      MOVUPS xmmword ptr [RSP + 0x5c0],XMM15
00d34706  440f11bc24d0050000      MOVUPS xmmword ptr [RSP + 0x5d0],XMM15
00d3470f  440f11bc24e0050000      MOVUPS xmmword ptr [RSP + 0x5e0],XMM15
00d34718  4c8d0549cbc800          LEA R8,[0x19c1268]
00d3471f  4c898424c0050000        MOV qword ptr [RSP + 0x5c0],R8
00d34727  4c8d842468050000        LEA R8,[RSP + 0x568]
00d3472f  4c898424c8050000        MOV qword ptr [RSP + 0x5c8],R8
00d34737  4c8d842440050000        LEA R8,[RSP + 0x540]
00d3473f  4c898424d0050000        MOV qword ptr [RSP + 0x5d0],R8
00d34747  4c8d842418050000        LEA R8,[RSP + 0x518]
00d3474f  4c898424d8050000        MOV qword ptr [RSP + 0x5d8],R8
00d34757  4c8d8424f0040000        LEA R8,[RSP + 0x4f0]
00d3475f  4c898424e0050000        MOV qword ptr [RSP + 0x5e0],R8
00d34767  4c8d842498040000        LEA R8,[RSP + 0x498]
00d3476f  4c898424e8050000        MOV qword ptr [RSP + 0x5e8],R8
00d34777  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00d3477f  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00d34787  488d8c24c0050000        LEA RCX,[RSP + 0x5c0]
00d3478f  bf06000000              MOV EDI,0x6
00d34794  4889fe                  MOV RSI,RDI
00d34797  e80488ffff              CALL 0x00d2cfa0
00d3479c  48898424c0030000        MOV qword ptr [RSP + 0x3c0],RAX
00d347a4  488d0575993000          LEA RAX,[0x103e120]
00d347ab  e8d0db6dff              CALL 0x00412380
00d347b0  488b1581e35201          MOV RDX,qword ptr [0x02262b38]
00d347b7  4c8d05422adc00          LEA R8,[0x1af7200]
00d347be  4c8900                  MOV qword ptr [RAX],R8
00d347c1  833d184e560100          CMP dword ptr [0x022995e0],0x0
00d347c8  7408                    JZ 0x00d347d2
00d347ca  e8d1f473ff              CALL 0x00473ca0
00d347cf  498913                  MOV qword ptr [R11],RDX
00d347d2  48895008                MOV qword ptr [RAX + 0x8],RDX
00d347d6  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00d347de  8401                    TEST byte ptr [RCX],AL
00d347e0  833df94d560100          CMP dword ptr [0x022995e0],0x0
00d347e7  7410                    JZ 0x00d347f9
00d347e9  e8d2f473ff              CALL 0x00473cc0
00d347ee  498903                  MOV qword ptr [R11],RAX
00d347f1  488b5158                MOV RDX,qword ptr [RCX + 0x58]
00d347f5  49895308                MOV qword ptr [R11 + 0x8],RDX
00d347f9  48894158                MOV qword ptr [RCX + 0x58],RAX
00d347fd  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00d34805  488b9ab0000000          MOV RBX,qword ptr [RDX + 0xb0]
00d3480c  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d34814  ffd3                    CALL RBX
00d34816  4885c0                  TEST RAX,RAX
00d34819  750a                    JNZ 0x00d34825
00d3481b  31c0                    XOR EAX,EAX
00d3481d  0f1f00                  NOP dword ptr [RAX]
00d34820  e9a0040000              JMP 0x00d34cc5
00d34825  48898424a8030000        MOV qword ptr [RSP + 0x3a8],RAX
00d3482d  488dbc2430060000        LEA RDI,[RSP + 0x630]
00d34835  488d7fe0                LEA RDI,[RDI + -0x20]
00d34839  0f1f8000000000          NOP dword ptr [RAX]
00d34840  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34845  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3484a  e83cfb73ff              CALL 0x0047438b
00d3484f  488b6d00                MOV RBP,qword ptr [RBP]
00d34853  4889c3                  MOV RBX,RAX
00d34856  488d8c2430060000        LEA RCX,[RSP + 0x630]
00d3485e  488d059b0d3500          LEA RAX,[0x1085600]
00d34865  e856f96dff              CALL 0x004141c0
00d3486a  31c0                    XOR EAX,EAX
00d3486c  e9c8010000              JMP 0x00d34a39
00d34871  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d34879  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d34881  e8da64feff              CALL 0x00d1ad60
00d34886  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d3488e  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d34896  488d05e3ab2100          LEA RAX,[0xf4f480]
00d3489d  0f1f00                  NOP dword ptr [RAX]
00d348a0  e8dbda6dff              CALL 0x00412380
00d348a5  4889842440040000        MOV qword ptr [RSP + 0x440],RAX
00d348ad  488d0d0c5c2000          LEA RCX,[0xf3a4c0]
00d348b4  488908                  MOV qword ptr [RAX],RCX
00d348b7  488d15820cdc00          LEA RDX,[0x1af5540]
00d348be  48895008                MOV qword ptr [RAX + 0x8],RDX
00d348c2  488b9c24880c0000        MOV RBX,qword ptr [RSP + 0xc88]
00d348ca  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d348d2  e849b46dff              CALL 0x0040fd20
00d348d7  488d0de25b2000          LEA RCX,[0xf3a4c0]
00d348de  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00d348e6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d348ea  833def4c560100          CMP dword ptr [0x022995e0],0x0
00d348f1  7410                    JZ 0x00d34903
00d348f3  e8c8f373ff              CALL 0x00473cc0
00d348f8  498903                  MOV qword ptr [R11],RAX
00d348fb  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d348ff  49897308                MOV qword ptr [R11 + 0x8],RSI
00d34903  48894218                MOV qword ptr [RDX + 0x18],RAX
00d34907  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00d3490f  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00d34917  e804b46dff              CALL 0x0040fd20
00d3491c  488d0d9d5b2000          LEA RCX,[0xf3a4c0]
00d34923  488b942440040000        MOV RDX,qword ptr [RSP + 0x440]
00d3492b  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d3492f  833daa4c560100          CMP dword ptr [0x022995e0],0x0
00d34936  7410                    JZ 0x00d34948
00d34938  e883f373ff              CALL 0x00473cc0
00d3493d  498903                  MOV qword ptr [R11],RAX
00d34940  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d34944  4d894308                MOV qword ptr [R11 + 0x8],R8
00d34948  48894228                MOV qword ptr [RDX + 0x28],RAX
00d3494c  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d34954  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d3495c  4889d1                  MOV RCX,RDX
00d3495f  bf03000000              MOV EDI,0x3
00d34964  4889fe                  MOV RSI,RDI
00d34967  e83475feff              CALL 0x00d1bea0
00d3496c  e8af38d2ff              CALL 0x00a58220
00d34971  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d34979  488d0500122d00          LEA RAX,[0x1005b80]
00d34980  e8fbd96dff              CALL 0x00412380
00d34985  48c7400821000000        MOV qword ptr [RAX + 0x8],0x21
00d3498d  488d15031a3e00          LEA RDX,[0x1116397]
00d34994  488910                  MOV qword ptr [RAX],RDX
00d34997  833d424c560100          CMP dword ptr [0x022995e0],0x0
00d3499e  6690                    NOP
00d349a0  750a                    JNZ 0x00d349ac
00d349a2  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00d349aa  eb10                    JMP 0x00d349bc
00d349ac  e8eff273ff              CALL 0x00473ca0
00d349b1  488b942438040000        MOV RDX,qword ptr [RSP + 0x438]
00d349b9  498913                  MOV qword ptr [R11],RDX
00d349bc  48895010                MOV qword ptr [RAX + 0x10],RDX
00d349c0  488d15591bdc00          LEA RDX,[0x1af6520]
00d349c7  4889942488040000        MOV qword ptr [RSP + 0x488],RDX
00d349cf  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d349d7  48c784240802000094270000  MOV qword ptr [RSP + 0x208],0x2794
00d349e3  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d349eb  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d349f3  b994270000              MOV ECX,0x2794
00d349f8  4881c4500c0000          ADD RSP,0xc50
00d349ff  5d                      POP RBP
00d34a00  c3                      RET
00d34a01  488b8c2438060000        MOV RCX,qword ptr [RSP + 0x638]
00d34a09  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00d34a0d  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00d34a15  488d842430060000        LEA RAX,[RSP + 0x630]
00d34a1d  0f1f00                  NOP dword ptr [RAX]
00d34a20  e83bfa6dff              CALL 0x00414460
00d34a25  488b8c2418020000        MOV RCX,qword ptr [RSP + 0x218]
00d34a2d  488b942450020000        MOV RDX,qword ptr [RSP + 0x250]
00d34a35  488d040a                LEA RAX,[RDX + RCX*0x1]
00d34a39  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00d34a41  4883bc243006000000      CMP qword ptr [RSP + 0x630],0x0
00d34a4a  75b5                    JNZ 0x00d34a01
00d34a4c  4889c3                  MOV RBX,RAX
00d34a4f  4889d9                  MOV RCX,RBX
00d34a52  488d05675a2000          LEA RAX,[0xf3a4c0]
00d34a59  e8a20b72ff              CALL 0x00455600
00d34a5e  4889842430040000        MOV qword ptr [RSP + 0x430],RAX
00d34a66  488b9424a8030000        MOV RDX,qword ptr [RSP + 0x3a8]
00d34a6e  488b1a                  MOV RBX,qword ptr [RDX]
00d34a71  440f11bc2490050000      MOVUPS xmmword ptr [RSP + 0x590],XMM15
00d34a7a  440f11bc24a0050000      MOVUPS xmmword ptr [RSP + 0x5a0],XMM15
00d34a83  440f11bc24b0050000      MOVUPS xmmword ptr [RSP + 0x5b0],XMM15
00d34a8c  4883fb08                CMP RBX,0x8
00d34a90  7f31                    JG 0x00d34ac3
00d34a92  488dbc24f8060000        LEA RDI,[RSP + 0x6f8]
00d34a9a  488d7fd0                LEA RDI,[RDI + -0x30]
00d34a9e  6690                    NOP
00d34aa0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34aa5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d34aaa  e885f873ff              CALL 0x00474334
00d34aaf  488b6d00                MOV RBP,qword ptr [RBP]
00d34ab3  488db424f8060000        LEA RSI,[RSP + 0x6f8]
00d34abb  4889b424a0050000        MOV qword ptr [RSP + 0x5a0],RSI
00d34ac3  488d05360b3500          LEA RAX,[0x1085600]
00d34aca  488d8c2490050000        LEA RCX,[RSP + 0x590]
00d34ad2  e889e36dff              CALL 0x00412e60
00d34ad7  4889842428040000        MOV qword ptr [RSP + 0x428],RAX
00d34adf  488dbc2430060000        LEA RDI,[RSP + 0x630]
00d34ae7  488d7fe0                LEA RDI,[RDI + -0x20]
00d34aeb  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34af0  488d6c24f0              LEA RBP,[RSP + -0x10]
00d34af5  e891f873ff              CALL 0x0047438b
00d34afa  488b6d00                MOV RBP,qword ptr [RBP]
00d34afe  488b9c24a8030000        MOV RBX,qword ptr [RSP + 0x3a8]
00d34b06  488d8c2430060000        LEA RCX,[RSP + 0x630]
00d34b0e  488d05eb0a3500          LEA RAX,[0x1085600]
00d34b15  e8a6f66dff              CALL 0x004141c0
00d34b1a  488b842450020000        MOV RAX,qword ptr [RSP + 0x250]
00d34b22  488b8c2430040000        MOV RCX,qword ptr [RSP + 0x430]
00d34b2a  eb2d                    JMP 0x00d34b59
00d34b2c  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d34b34  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00d34b3c  488d842430060000        LEA RAX,[RSP + 0x630]
00d34b44  e817f96dff              CALL 0x00414460
00d34b49  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d34b51  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00d34b59  488b942430060000        MOV RDX,qword ptr [RSP + 0x630]
00d34b61  4885d2                  TEST RDX,RDX
00d34b64  0f8453010000            JZ 0x00d34cbd
00d34b6a  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00d34b72  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00d34b7a  4c8b842438060000        MOV R8,qword ptr [RSP + 0x638]
00d34b82  498b38                  MOV RDI,qword ptr [R8]
00d34b85  4c8b0a                  MOV R9,qword ptr [RDX]
00d34b88  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00d34b8c  4885ff                  TEST RDI,RDI
00d34b8f  0f84d9000000            JZ 0x00d34c6e
00d34b95  4c898c24a0030000        MOV qword ptr [RSP + 0x3a0],R9
00d34b9d  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00d34ba5  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00d34ba9  4889cb                  MOV RBX,RCX
00d34bac  4889c1                  MOV RCX,RAX
00d34baf  488d050a592000          LEA RAX,[0xf3a4c0]
00d34bb6  e8a5406eff              CALL 0x00418c60
00d34bbb  488b9c2420020000        MOV RBX,qword ptr [RSP + 0x220]
00d34bc3  4839d8                  CMP RAX,RBX
00d34bc6  0f876b150000            JA 0x00d36137
00d34bcc  4889842458020000        MOV qword ptr [RSP + 0x258],RAX
00d34bd4  488d05250a3500          LEA RAX,[0x1085600]
00d34bdb  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00d34be3  488b8c24a0030000        MOV RCX,qword ptr [RSP + 0x3a0]
00d34beb  488bbc2490020000        MOV RDI,qword ptr [RSP + 0x290]
00d34bf3  e868326eff              CALL 0x00417e60
00d34bf8  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00d34c00  48895008                MOV qword ptr [RAX + 0x8],RDX
00d34c04  48895010                MOV qword ptr [RAX + 0x10],RDX
00d34c08  833dd149560100          CMP dword ptr [0x022995e0],0x0
00d34c0f  7515                    JNZ 0x00d34c26
00d34c11  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d34c19  4839ca                  CMP RDX,RCX
00d34c1c  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d34c24  eb22                    JMP 0x00d34c48
00d34c26  e895f073ff              CALL 0x00473cc0
00d34c2b  488b9c2450030000        MOV RBX,qword ptr [RSP + 0x350]
00d34c33  49891b                  MOV qword ptr [R11],RBX
00d34c36  488b30                  MOV RSI,qword ptr [RAX]
00d34c39  49897308                MOV qword ptr [R11 + 0x8],RSI
00d34c3d  488b8c2420020000        MOV RCX,qword ptr [RSP + 0x220]
00d34c45  4839ca                  CMP RDX,RCX
00d34c48  488918                  MOV qword ptr [RAX],RBX
00d34c4b  0f87de140000            JA 0x00d3612f
00d34c51  4829d1                  SUB RCX,RDX
00d34c54  4889c8                  MOV RAX,RCX
00d34c57  48f7d9                  NEG RCX
00d34c5a  48c1e204                SHL RDX,0x4
00d34c5e  48c1f93f                SAR RCX,0x3f
00d34c62  4821ca                  AND RDX,RCX
00d34c65  488d0c13                LEA RCX,[RBX + RDX*0x1]
00d34c69  e9befeffff              JMP 0x00d34b2c
00d34c6e  488d058b093500          LEA RAX,[0x1085600]
00d34c75  488b9c2428040000        MOV RBX,qword ptr [RSP + 0x428]
00d34c7d  4c89c9                  MOV RCX,R9
00d34c80  4889d7                  MOV RDI,RDX
00d34c83  e8d8316eff              CALL 0x00417e60
00d34c88  440f117808              MOVUPS xmmword ptr [RAX + 0x8],XMM15
00d34c8d  833d4c49560100          CMP dword ptr [0x022995e0],0x0
00d34c94  740b                    JZ 0x00d34ca1
00d34c96  488b08                  MOV RCX,qword ptr [RAX]
00d34c99  e802f073ff              CALL 0x00473ca0
00d34c9e  49890b                  MOV qword ptr [R11],RCX
00d34ca1  48c70000000000          MOV qword ptr [RAX],0x0
00d34ca8  488b842420020000        MOV RAX,qword ptr [RSP + 0x220]
00d34cb0  488b8c2450030000        MOV RCX,qword ptr [RSP + 0x350]
00d34cb8  e96ffeffff              JMP 0x00d34b2c
00d34cbd  488b842428040000        MOV RAX,qword ptr [RSP + 0x428]
00d34cc5  488dbc2430060000        LEA RDI,[RSP + 0x630]
00d34ccd  488d7fe0                LEA RDI,[RDI + -0x20]
00d34cd1  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d34cda  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d34ce0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d34ce5  488d6c24f0              LEA RBP,[RSP + -0x10]
00d34cea  e89cf673ff              CALL 0x0047438b
00d34cef  488b6d00                MOV RBP,qword ptr [RBP]
00d34cf3  4889c3                  MOV RBX,RAX
00d34cf6  488d8c2430060000        LEA RCX,[RSP + 0x630]
00d34cfe  488d05fb083500          LEA RAX,[0x1085600]
00d34d05  e8b6f46dff              CALL 0x004141c0
00d34d0a  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00d34d12  eb1c                    JMP 0x00d34d30
00d34d14  488d842430060000        LEA RAX,[RSP + 0x630]
00d34d1c  0f1f4000                NOP dword ptr [RAX]
00d34d20  e83bf76dff              CALL 0x00414460
00d34d25  488b8c24c0030000        MOV RCX,qword ptr [RSP + 0x3c0]
00d34d2d  4889ca                  MOV RDX,RCX
00d34d30  488bb42430060000        MOV RSI,qword ptr [RSP + 0x630]
00d34d38  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00d34d40  4885f6                  TEST RSI,RSI
00d34d43  0f8462010000            JZ 0x00d34eab
00d34d49  488b4e08                MOV RCX,qword ptr [RSI + 0x8]
00d34d4d  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00d34d55  4c8b842438060000        MOV R8,qword ptr [RSP + 0x638]
00d34d5d  488b06                  MOV RAX,qword ptr [RSI]
00d34d60  4889842498030000        MOV qword ptr [RSP + 0x398],RAX
00d34d68  498b30                  MOV RSI,qword ptr [R8]
00d34d6b  4889b42448030000        MOV qword ptr [RSP + 0x348],RSI
00d34d73  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00d34d77  4883f90c                CMP RCX,0xc
00d34d7b  7d05                    JGE 0x00d34d82
00d34d7d  31db                    XOR EBX,EBX
00d34d7f  90                      NOP
00d34d80  eb43                    JMP 0x00d34dc5
00d34d82  4c898424d0020000        MOV qword ptr [RSP + 0x2d0],R8
00d34d8a  488d1dc4593c00          LEA RBX,[0x10fa755]
00d34d91  b90c000000              MOV ECX,0xc
00d34d96  e8e5296dff              CALL 0x00407780
00d34d9b  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d34da3  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00d34dab  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00d34db3  4c8b8424d0020000        MOV R8,qword ptr [RSP + 0x2d0]
00d34dbb  89c3                    MOV EBX,EAX
00d34dbd  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d34dc5  84db                    TEST BL,BL
00d34dc7  0f8447ffffff            JZ 0x00d34d14
00d34dcd  4d85c0                  TEST R8,R8
00d34dd0  0f843effffff            JZ 0x00d34d14
00d34dd6  4883f90c                CMP RCX,0xc
00d34dda  7d06                    JGE 0x00d34de2
00d34ddc  31db                    XOR EBX,EBX
00d34dde  6690                    NOP
00d34de0  eb33                    JMP 0x00d34e15
00d34de2  488d1d6c593c00          LEA RBX,[0x10fa755]
00d34de9  b90c000000              MOV ECX,0xc
00d34dee  e88d296dff              CALL 0x00407780
00d34df3  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00d34dfb  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00d34e03  488bb42448030000        MOV RSI,qword ptr [RSP + 0x348]
00d34e0b  89c3                    MOV EBX,EAX
00d34e0d  488b842498030000        MOV RAX,qword ptr [RSP + 0x398]
00d34e15  84db                    TEST BL,BL
00d34e17  7426                    JZ 0x00d34e3f
00d34e19  0f1f8000000000          NOP dword ptr [RAX]
00d34e20  4883f90c                CMP RCX,0xc
00d34e24  0f82fb120000            JC 0x00d36125
00d34e2a  4883c1f4                ADD RCX,-0xc
00d34e2e  4989c8                  MOV R8,RCX
00d34e31  49f7d8                  NEG R8
00d34e34  49c1f83f                SAR R8,0x3f
00d34e38  4183e00c                AND R8D,0xc
00d34e3c  4c01c0                  ADD RAX,R8
00d34e3f  488b5a40                MOV RBX,qword ptr [RDX + 0x40]
00d34e43  4c8b4608                MOV R8,qword ptr [RSI + 0x8]
00d34e47  4c898424d8020000        MOV qword ptr [RSP + 0x2d8],R8
00d34e4f  488b36                  MOV RSI,qword ptr [RSI]
00d34e52  4889b42448040000        MOV qword ptr [RSP + 0x448],RSI
00d34e5a  4889cf                  MOV RDI,RCX
00d34e5d  4889c1                  MOV RCX,RAX
00d34e60  488d05f9732500          LEA RAX,[0xf8c260]
00d34e67  e8f42f6eff              CALL 0x00417e60
00d34e6c  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00d34e74  48895008                MOV qword ptr [RAX + 0x8],RDX
00d34e78  833d6147560100          CMP dword ptr [0x022995e0],0x0
00d34e7f  90                      NOP
00d34e80  750a                    JNZ 0x00d34e8c
00d34e82  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00d34e8a  eb17                    JMP 0x00d34ea3
00d34e8c  e82fee73ff              CALL 0x00473cc0
00d34e91  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00d34e99  49890b                  MOV qword ptr [R11],RCX
00d34e9c  488b10                  MOV RDX,qword ptr [RAX]
00d34e9f  49895308                MOV qword ptr [R11 + 0x8],RDX
00d34ea3  488908                  MOV qword ptr [RAX],RCX
00d34ea6  e969feffff              JMP 0x00d34d14
00d34eab  488bb424880c0000        MOV RSI,qword ptr [RSP + 0xc88]
00d34eb3  4883fe1f                CMP RSI,0x1f
00d34eb7  0f85c1000000            JNZ 0x00d34f7e
00d34ebd  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d34ec5  488d1d48db3d00          LEA RBX,[0x1112a14]
00d34ecc  b91f000000              MOV ECX,0x1f
00d34ed1  e8aa286dff              CALL 0x00407780
00d34ed6  84c0                    TEST AL,AL
00d34ed8  0f84a0000000            JZ 0x00d34f7e
00d34ede  488bb42428020000        MOV RSI,qword ptr [RSP + 0x228]
00d34ee6  4885f6                  TEST RSI,RSI
00d34ee9  0f848f000000            JZ 0x00d34f7e
00d34eef  31c0                    XOR EAX,EAX
00d34ef1  488d1de4ed3b00          LEA RBX,[0x10f3cdc]
00d34ef8  b907000000              MOV ECX,0x7
00d34efd  488bbc2458030000        MOV RDI,qword ptr [RSP + 0x358]
00d34f05  e8764572ff              CALL 0x00459480
00d34f0a  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d34f12  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d34f1a  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00d34f22  4c8b4240                MOV R8,qword ptr [RDX + 0x40]
00d34f26  488d0db75c3c00          LEA RCX,[0x10fabe4]
00d34f2d  bf0d000000              MOV EDI,0xd
00d34f32  488d0527732500          LEA RAX,[0xf8c260]
00d34f39  4c89c3                  MOV RBX,R8
00d34f3c  0f1f4000                NOP dword ptr [RAX]
00d34f40  e81b2f6eff              CALL 0x00417e60
00d34f45  488b9424d8020000        MOV RDX,qword ptr [RSP + 0x2d8]
00d34f4d  48895008                MOV qword ptr [RAX + 0x8],RDX
00d34f51  833d8846560100          CMP dword ptr [0x022995e0],0x0
00d34f58  750a                    JNZ 0x00d34f64
00d34f5a  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00d34f62  eb17                    JMP 0x00d34f7b
00d34f64  e857ed73ff              CALL 0x00473cc0
00d34f69  488b8c2448040000        MOV RCX,qword ptr [RSP + 0x448]
00d34f71  49890b                  MOV qword ptr [R11],RCX
00d34f74  488b10                  MOV RDX,qword ptr [RAX]
00d34f77  49895308                MOV qword ptr [R11 + 0x8],RDX
00d34f7b  488908                  MOV qword ptr [RAX],RCX
00d34f7e  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d34f86  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d34f8e  e8cd69feff              CALL 0x00d1b960
00d34f93  4889842450040000        MOV qword ptr [RSP + 0x450],RAX
00d34f9b  440f11bc24d0040000      MOVUPS xmmword ptr [RSP + 0x4d0],XMM15
00d34fa4  440f11bc24e0040000      MOVUPS xmmword ptr [RSP + 0x4e0],XMM15
00d34fad  488d0d0c552000          LEA RCX,[0xf3a4c0]
00d34fb4  48898c24d0040000        MOV qword ptr [RSP + 0x4d0],RCX
00d34fbc  488d159d05dc00          LEA RDX,[0x1af5560]
00d34fc3  48899424d8040000        MOV qword ptr [RSP + 0x4d8],RDX
00d34fcb  488b9c24b8020000        MOV RBX,qword ptr [RSP + 0x2b8]
00d34fd3  488b8424d8030000        MOV RAX,qword ptr [RSP + 0x3d8]
00d34fdb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d34fe0  e83bad6dff              CALL 0x0040fd20
00d34fe5  488d0dd4542000          LEA RCX,[0xf3a4c0]
00d34fec  48898c24e0040000        MOV qword ptr [RSP + 0x4e0],RCX
00d34ff4  48898424e8040000        MOV qword ptr [RSP + 0x4e8],RAX
00d34ffc  488b842450040000        MOV RAX,qword ptr [RSP + 0x450]
00d35004  488d9c24d0040000        LEA RBX,[RSP + 0x4d0]
00d3500c  bf02000000              MOV EDI,0x2
00d35011  4889f9                  MOV RCX,RDI
00d35014  e827f9d9ff              CALL 0x00ad4940
00d35019  488d0dc074dc00          LEA RCX,[0x1afc4e0]
00d35020  488b9424c0030000        MOV RDX,qword ptr [RSP + 0x3c0]
00d35028  48894a18                MOV qword ptr [RDX + 0x18],RCX
00d3502c  833dad45560100          CMP dword ptr [0x022995e0],0x0
00d35033  740c                    JZ 0x00d35041
00d35035  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00d35039  e862ec73ff              CALL 0x00473ca0
00d3503e  498903                  MOV qword ptr [R11],RAX
00d35041  488d05783d5601          LEA RAX,[0x2298dc0]
00d35048  48894220                MOV qword ptr [RDX + 0x20],RAX
00d3504c  c684240602000001        MOV byte ptr [RSP + 0x206],0x1
00d35054  e8a7327aff              CALL 0x004d8300
00d35059  48898424b8040000        MOV qword ptr [RSP + 0x4b8],RAX
00d35061  48899c24c0040000        MOV qword ptr [RSP + 0x4c0],RBX
00d35069  48898c24c8040000        MOV qword ptr [RSP + 0x4c8],RCX
00d35071  e88a327aff              CALL 0x004d8300
00d35076  48898424d0020000        MOV qword ptr [RSP + 0x2d0],RAX
00d3507e  48899c24c8020000        MOV qword ptr [RSP + 0x2c8],RBX
00d35086  48898c2420040000        MOV qword ptr [RSP + 0x420],RCX
00d3508e  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35096  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d3509e  6690                    NOP
00d350a0  e8bb5cfeff              CALL 0x00d1ad60
00d350a5  48898424d0030000        MOV qword ptr [RSP + 0x3d0],RAX
00d350ad  48899c24b0020000        MOV qword ptr [RSP + 0x2b0],RBX
00d350b5  48c784246002000000000000  MOV qword ptr [RSP + 0x260],0x0
00d350c1  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d350c9  488b9c24880c0000        MOV RBX,qword ptr [RSP + 0xc88]
00d350d1  e84aac6dff              CALL 0x0040fd20
00d350d6  488b8c2460040000        MOV RCX,qword ptr [RSP + 0x460]
00d350de  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00d350e5  488d1d36313c00          LEA RBX,[0x10f8222]
00d350ec  488d3dcd532000          LEA RDI,[0xf3a4c0]
00d350f3  4889c6                  MOV RSI,RAX
00d350f6  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d350fe  b90a000000              MOV ECX,0xa
00d35103  ffd2                    CALL RDX
00d35105  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d3510d  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d35115  e80654feff              CALL 0x00d1a520
00d3511a  488b0d8fd25201          MOV RCX,qword ptr [0x022623b0]
00d35121  0f57c0                  XORPS XMM0,XMM0
00d35124  f2480f2ac0              CVTSI2SD XMM0,RAX
00d35129  0f100d90cddc00          MOVUPS XMM1,xmmword ptr [0x01b01ec0]
00d35130  0f118c24f0050000        MOVUPS xmmword ptr [RSP + 0x5f0],XMM1
00d35138  0f100d91cddc00          MOVUPS XMM1,xmmword ptr [0x01b01ed0]
00d3513f  0f118c2400060000        MOVUPS xmmword ptr [RSP + 0x600],XMM1
00d35147  0f100d92cddc00          MOVUPS XMM1,xmmword ptr [0x01b01ee0]
00d3514e  0f118c2410060000        MOVUPS xmmword ptr [RSP + 0x610],XMM1
00d35156  0f100d93cddc00          MOVUPS XMM1,xmmword ptr [0x01b01ef0]
00d3515d  0f118c2420060000        MOVUPS xmmword ptr [RSP + 0x620],XMM1
00d35165  f20f118424f0050000      MOVSD qword ptr [RSP + 0x5f0],XMM0
00d3516e  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d35176  48898424f8050000        MOV qword ptr [RSP + 0x5f8],RAX
00d3517e  488b9424880c0000        MOV RDX,qword ptr [RSP + 0xc88]
00d35186  4889942400060000        MOV qword ptr [RSP + 0x600],RDX
00d3518e  4c8b8424d0030000        MOV R8,qword ptr [RSP + 0x3d0]
00d35196  4c89842418060000        MOV qword ptr [RSP + 0x618],R8
00d3519e  4c8b8c24b0020000        MOV R9,qword ptr [RSP + 0x2b0]
00d351a6  4c898c2420060000        MOV qword ptr [RSP + 0x620],R9
00d351ae  48c784242806000001000000  MOV qword ptr [RSP + 0x628],0x1
00d351ba  f20f108424f0050000      MOVSD XMM0,qword ptr [RSP + 0x5f0]
00d351c3  488b9c24f8050000        MOV RBX,qword ptr [RSP + 0x5f8]
00d351cb  488bbc2408060000        MOV RDI,qword ptr [RSP + 0x608]
00d351d3  488bb42410060000        MOV RSI,qword ptr [RSP + 0x610]
00d351db  41ba01000000            MOV R10D,0x1
00d351e1  4889c8                  MOV RAX,RCX
00d351e4  4889d1                  MOV RCX,RDX
00d351e7  e85447fcff              CALL 0x00cf9940
00d351ec  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00d351f4  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00d351fd  0f1f00                  NOP dword ptr [RAX]
00d35200  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d35205  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3520a  e8e9f073ff              CALL 0x004742f8
00d3520f  488b6d00                MOV RBP,qword ptr [RBP]
00d35213  e8481ffeff              CALL 0x00d17160
00d35218  488dbc24480a0000        LEA RDI,[RSP + 0xa48]
00d35220  4889e6                  MOV RSI,RSP
00d35223  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d35228  488d6c24f0              LEA RBP,[RSP + -0x10]
00d3522d  e84ef373ff              CALL 0x00474580
00d35232  488b6d00                MOV RBP,qword ptr [RBP]
00d35236  488dbc2448080000        LEA RDI,[RSP + 0x848]
00d3523e  488db424480a0000        LEA RSI,[RSP + 0xa48]
00d35246  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d3524b  488d6c24f0              LEA RBP,[RSP + -0x10]
00d35250  e82bf373ff              CALL 0x00474580
00d35255  488b6d00                MOV RBP,qword ptr [RBP]
00d35259  4885c0                  TEST RAX,RAX
00d3525c  7407                    JZ 0x00d35265
00d3525e  ba58020000              MOV EDX,0x258
00d35263  eb31                    JMP 0x00d35296
00d35265  488b9c2440090000        MOV RBX,qword ptr [RSP + 0x940]
00d3526d  488d05cc712500          LEA RAX,[0xf8c440]
00d35274  488d0d05843d00          LEA RCX,[0x110d680]
00d3527b  bf1b000000              MOV EDI,0x1b
00d35280  e8fb276eff              CALL 0x00417a80
00d35285  84db                    TEST BL,BL
00d35287  7408                    JZ 0x00d35291
00d35289  488b10                  MOV RDX,qword ptr [RAX]
00d3528c  4885d2                  TEST RDX,RDX
00d3528f  7f05                    JG 0x00d35296
00d35291  ba58020000              MOV EDX,0x258
00d35296  4869ca00ca9a3b          IMUL RCX,RDX,0x3b9aca00
00d3529d  488d050cb5dc00          LEA RAX,[0x1b007b0]
00d352a4  488d1d153b5601          LEA RBX,[0x2298dc0]
00d352ab  e8b09780ff              CALL 0x0053ea60
00d352b0  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d352b8  48899c24b8030000        MOV qword ptr [RSP + 0x3b8],RBX
00d352c0  48898c24480c0000        MOV qword ptr [RSP + 0xc48],RCX
00d352c8  c684240702000001        MOV byte ptr [RSP + 0x207],0x1
00d352d0  440f11bc2490060000      MOVUPS xmmword ptr [RSP + 0x690],XMM15
00d352d9  488dbc2498060000        LEA RDI,[RSP + 0x698]
00d352e1  488d7fe0                LEA RDI,[RDI + -0x20]
00d352e5  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00d352ea  488d6c24f0              LEA RBP,[RSP + -0x10]
00d352ef  e897f073ff              CALL 0x0047438b
00d352f4  488b6d00                MOV RBP,qword ptr [RBP]
00d352f8  488d15e10e0000          LEA RDX,[0xd361e0]
00d352ff  4889942490060000        MOV qword ptr [RSP + 0x690],RDX
00d35307  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00d3530f  4889942498060000        MOV qword ptr [RSP + 0x698],RDX
00d35317  488b9424a80c0000        MOV RDX,qword ptr [RSP + 0xca8]
00d3531f  48899424a0060000        MOV qword ptr [RSP + 0x6a0],RDX
00d35327  488d942406020000        LEA RDX,[RSP + 0x206]
00d3532f  48899424a8060000        MOV qword ptr [RSP + 0x6a8],RDX
00d35337  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00d3533f  48899424b0060000        MOV qword ptr [RSP + 0x6b0],RDX
00d35347  488bb424780c0000        MOV RSI,qword ptr [RSP + 0xc78]
00d3534f  4889b424b8060000        MOV qword ptr [RSP + 0x6b8],RSI
00d35357  488dbc24b8040000        LEA RDI,[RSP + 0x4b8]
00d3535f  4889bc24c0060000        MOV qword ptr [RSP + 0x6c0],RDI
00d35367  488bbc24880c0000        MOV RDI,qword ptr [RSP + 0xc88]
00d3536f  4889bc24d0060000        MOV qword ptr [RSP + 0x6d0],RDI
00d35377  4c8b8424800c0000        MOV R8,qword ptr [RSP + 0xc80]
00d3537f  4c898424c8060000        MOV qword ptr [RSP + 0x6c8],R8
00d35387  4c8b8c24b0020000        MOV R9,qword ptr [RSP + 0x2b0]
00d3538f  4c898c24e0060000        MOV qword ptr [RSP + 0x6e0],R9
00d35397  4c8b8c24d0030000        MOV R9,qword ptr [RSP + 0x3d0]
00d3539f  4c898c24d8060000        MOV qword ptr [RSP + 0x6d8],R9
00d353a7  4c8d8c2460020000        LEA R9,[RSP + 0x260]
00d353af  4c898c24e8060000        MOV qword ptr [RSP + 0x6e8],R9
00d353b7  4c8b8c24600c0000        MOV R9,qword ptr [RSP + 0xc60]
00d353bf  4c898c24f0060000        MOV qword ptr [RSP + 0x6f0],R9
00d353c7  488b8c24a0020000        MOV RCX,qword ptr [RSP + 0x2a0]
00d353cf  488d842420030000        LEA RAX,[RSP + 0x320]
00d353d7  488b9c24c8030000        MOV RBX,qword ptr [RSP + 0x3c8]
00d353df  90                      NOP
00d353e0  e81b4472ff              CALL 0x00459800
00d353e5  488b8c24b8030000        MOV RCX,qword ptr [RSP + 0x3b8]
00d353ed  4889c7                  MOV RDI,RAX
00d353f0  4889de                  MOV RSI,RBX
00d353f3  4c8d842490060000        LEA R8,[RSP + 0x690]
00d353fb  488b8424c0030000        MOV RAX,qword ptr [RSP + 0x3c0]
00d35403  488b9c2448040000        MOV RBX,qword ptr [RSP + 0x448]
00d3540b  e8307dffff              CALL 0x00d2d140
00d35410  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00d35418  48899c24b0030000        MOV qword ptr [RSP + 0x3b0],RBX
00d35420  e8db2e7aff              CALL 0x004d8300
00d35425  488bbc24d0020000        MOV RDI,qword ptr [RSP + 0x2d0]
00d3542d  488bb424c8020000        MOV RSI,qword ptr [RSP + 0x2c8]
00d35435  4c8b842420040000        MOV R8,qword ptr [RSP + 0x420]
00d3543d  0f1f00                  NOP dword ptr [RAX]
00d35440  e8fb277aff              CALL 0x004d7c40
00d35445  4889c2                  MOV RDX,RAX
00d35448  48c1f83f                SAR RAX,0x3f
00d3544c  4889c1                  MOV RCX,RAX
00d3544f  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00d35459  48f7ea                  IMUL RDX
00d3545c  48c1fa12                SAR RDX,0x12
00d35460  4829ca                  SUB RDX,RCX
00d35463  4889d0                  MOV RAX,RDX
00d35466  e835a86dff              CALL 0x0040fca0
00d3546b  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00d35473  488bb270010000          MOV RSI,qword ptr [RDX + 0x170]
00d3547a  488d1d8d2d3c00          LEA RBX,[0x10f820e]
00d35481  b90a000000              MOV ECX,0xa
00d35486  488d3d73522000          LEA RDI,[0xf3a700]
00d3548d  4989c0                  MOV R8,RAX
00d35490  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d35498  4989f1                  MOV R9,RSI
00d3549b  4c89c6                  MOV RSI,R8
00d3549e  6690                    NOP
00d354a0  41ffd1                  CALL R9
00d354a3  488b842460020000        MOV RAX,qword ptr [RSP + 0x260]
00d354ab  e8f0a76dff              CALL 0x0040fca0
00d354b0  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00d354b8  488bb270010000          MOV RSI,qword ptr [RDX + 0x170]
00d354bf  488d1d9fd23c00          LEA RBX,[0x1102765]
00d354c6  b913000000              MOV ECX,0x13
00d354cb  488d3d2e522000          LEA RDI,[0xf3a700]
00d354d2  4989c0                  MOV R8,RAX
00d354d5  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d354dd  4989f1                  MOV R9,RSI
00d354e0  4c89c6                  MOV RSI,R8
00d354e3  41ffd1                  CALL R9
00d354e6  488d05f3682100          LEA RAX,[0xf4bde0]
00d354ed  e88ece6dff              CALL 0x00412380
00d354f2  4889842418040000        MOV qword ptr [RSP + 0x418],RAX
00d354fa  66c700656e              MOV word ptr [RAX],0x6e65
00d354ff  c6400264                MOV byte ptr [RAX + 0x2],0x64
00d35503  488d0576d02100          LEA RAX,[0xf52580]
00d3550a  e871ce6dff              CALL 0x00412380
00d3550f  4889842410040000        MOV qword ptr [RSP + 0x410],RAX
00d35517  66c7006f6b              MOV word ptr [RAX],0x6b6f
00d3551c  488d05fd0a3300          LEA RAX,[0x1066020]
00d35523  e858ce6dff              CALL 0x00412380
00d35528  48c7405003000000        MOV qword ptr [RAX + 0x50],0x3
00d35530  48c7405803000000        MOV qword ptr [RAX + 0x58],0x3
00d35538  833da140560100          CMP dword ptr [0x022995e0],0x0
00d3553f  90                      NOP
00d35540  750a                    JNZ 0x00d3554c
00d35542  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00d3554a  eb10                    JMP 0x00d3555c
00d3554c  e84fe773ff              CALL 0x00473ca0
00d35551  488b8c2418040000        MOV RCX,qword ptr [RSP + 0x418]
00d35559  49890b                  MOV qword ptr [R11],RCX
00d3555c  48894848                MOV qword ptr [RAX + 0x48],RCX
00d35560  48c7403802000000        MOV qword ptr [RAX + 0x38],0x2
00d35568  48c7404002000000        MOV qword ptr [RAX + 0x40],0x2
00d35570  833d6940560100          CMP dword ptr [0x022995e0],0x0
00d35577  750a                    JNZ 0x00d35583
00d35579  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00d35581  eb10                    JMP 0x00d35593
00d35583  e818e773ff              CALL 0x00473ca0
00d35588  488b8c2410040000        MOV RCX,qword ptr [RSP + 0x410]
00d35590  49890b                  MOV qword ptr [R11],RCX
00d35593  48894830                MOV qword ptr [RAX + 0x30],RCX
00d35597  4889842468040000        MOV qword ptr [RSP + 0x468],RAX
00d3559f  488b8424600c0000        MOV RAX,qword ptr [RSP + 0xc60]
00d355a7  488d9c2468040000        LEA RBX,[RSP + 0x468]
00d355af  e82c4f6dff              CALL 0x0040a4e0
00d355b4  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00d355bc  0f1f4000                NOP dword ptr [RAX]
00d355c0  4885c9                  TEST RCX,RCX
00d355c3  0f84080b0000            JZ 0x00d360d1
00d355c9  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d355cd  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d355d5  ffd2                    CALL RDX
00d355d7  4889842470030000        MOV qword ptr [RSP + 0x370],RAX
00d355df  48899c2440020000        MOV qword ptr [RSP + 0x240],RBX
00d355e7  b8ad010000              MOV EAX,0x1ad
00d355ec  e86f10a8ff              CALL 0x007b6660
00d355f1  4889c1                  MOV RCX,RAX
00d355f4  4889df                  MOV RDI,RBX
00d355f7  488b842470030000        MOV RAX,qword ptr [RSP + 0x370]
00d355ff  488b9c2440020000        MOV RBX,qword ptr [RSP + 0x240]
00d35607  e8f4fb7dff              CALL 0x00515200
00d3560c  4885c0                  TEST RAX,RAX
00d3560f  0f8c2c020000            JL 0x00d35841
00d35615  440f11bc24a8040000      MOVUPS xmmword ptr [RSP + 0x4a8],XMM15
00d3561e  488b8424800c0000        MOV RAX,qword ptr [RSP + 0xc80]
00d35626  488b9c24880c0000        MOV RBX,qword ptr [RSP + 0xc88]
00d3562e  e8eda66dff              CALL 0x0040fd20
00d35633  488d0d864e2000          LEA RCX,[0xf3a4c0]
00d3563a  48898c24a8040000        MOV qword ptr [RSP + 0x4a8],RCX
00d35642  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00d3564a  488d05163d3c00          LEA RAX,[0x10f9367]
00d35651  bb0b000000              MOV EBX,0xb
00d35656  bf01000000              MOV EDI,0x1
00d3565b  4889fe                  MOV RSI,RDI
00d3565e  488d8c24a8040000        LEA RCX,[RSP + 0x4a8]
00d35666  e855ab7cff              CALL 0x005001c0
00d3566b  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d35673  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d3567b  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00d35683  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d35687  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d3568f  ffd2                    CALL RDX
00d35691  4889842408040000        MOV qword ptr [RSP + 0x408],RAX
00d35699  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00d356a1  488d05786c2100          LEA RAX,[0xf4c320]
00d356a8  e8d3cc6dff              CALL 0x00412380
00d356ad  4889842400040000        MOV qword ptr [RSP + 0x400],RAX
00d356b5  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00d356bd  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00d356c5  e856a66dff              CALL 0x0040fd20
00d356ca  488d0def4d2000          LEA RCX,[0xf3a4c0]
00d356d1  488b942400040000        MOV RDX,qword ptr [RSP + 0x400]
00d356d9  48890a                  MOV qword ptr [RDX],RCX
00d356dc  833dfd3e560100          CMP dword ptr [0x022995e0],0x0
00d356e3  7410                    JZ 0x00d356f5
00d356e5  e8d6e573ff              CALL 0x00473cc0
00d356ea  498903                  MOV qword ptr [R11],RAX
00d356ed  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00d356f1  49897308                MOV qword ptr [R11 + 0x8],RSI
00d356f5  48894208                MOV qword ptr [RDX + 0x8],RAX
00d356f9  488b842408040000        MOV RAX,qword ptr [RSP + 0x408]
00d35701  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00d35709  e812a66dff              CALL 0x0040fd20
00d3570e  488d0dab4d2000          LEA RCX,[0xf3a4c0]
00d35715  488b942400040000        MOV RDX,qword ptr [RSP + 0x400]
00d3571d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d35721  833db83e560100          CMP dword ptr [0x022995e0],0x0
00d35728  7410                    JZ 0x00d3573a
00d3572a  e891e573ff              CALL 0x00473cc0
00d3572f  498903                  MOV qword ptr [R11],RAX
00d35732  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d35736  4d894308                MOV qword ptr [R11 + 0x8],R8
00d3573a  48894218                MOV qword ptr [RDX + 0x18],RAX
00d3573e  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35746  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d3574e  4889d1                  MOV RCX,RDX
00d35751  bf02000000              MOV EDI,0x2
00d35756  4889fe                  MOV RSI,RDI
00d35759  e84267feff              CALL 0x00d1bea0
00d3575e  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00d35766  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d3576a  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d35772  ffd2                    CALL RDX
00d35774  48899c2480020000        MOV qword ptr [RSP + 0x280],RBX
00d3577c  4889842490030000        MOV qword ptr [RSP + 0x390],RAX
00d35784  e8972ad2ff              CALL 0x00a58220
00d35789  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d35791  488d05e8032d00          LEA RAX,[0x1005b80]
00d35798  e8e3cb6dff              CALL 0x00412380
00d3579d  488b942480020000        MOV RDX,qword ptr [RSP + 0x280]
00d357a5  48895008                MOV qword ptr [RAX + 0x8],RDX
00d357a9  833d303e560100          CMP dword ptr [0x022995e0],0x0
00d357b0  7512                    JNZ 0x00d357c4
00d357b2  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00d357ba  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d357c2  eb1c                    JMP 0x00d357e0
00d357c4  e8f7e473ff              CALL 0x00473cc0
00d357c9  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00d357d1  49890b                  MOV qword ptr [R11],RCX
00d357d4  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d357dc  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d357e0  488908                  MOV qword ptr [RAX],RCX
00d357e3  48895810                MOV qword ptr [RAX + 0x10],RBX
00d357e7  488d0d320ddc00          LEA RCX,[0x1af6520]
00d357ee  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00d357f6  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d357fe  48c784240802000095270000  MOV qword ptr [RSP + 0x208],0x2795
00d3580a  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d35812  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d3581a  488b02                  MOV RAX,qword ptr [RDX]
00d3581d  ffd0                    CALL RAX
00d3581f  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d35827  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d3582f  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d35837  4881c4500c0000          ADD RSP,0xc50
00d3583e  5d                      POP RBP
00d3583f  90                      NOP
00d35840  c3                      RET
00d35841  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00d35849  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d3584d  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d35855  ffd2                    CALL RDX
00d35857  4889842468030000        MOV qword ptr [RSP + 0x368],RAX
00d3585f  48899c2438020000        MOV qword ptr [RSP + 0x238],RBX
00d35867  b890010000              MOV EAX,0x190
00d3586c  e8ef0da8ff              CALL 0x007b6660
00d35871  4889c1                  MOV RCX,RAX
00d35874  4889df                  MOV RDI,RBX
00d35877  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00d3587f  488b9c2438020000        MOV RBX,qword ptr [RSP + 0x238]
00d35887  e874f97dff              CALL 0x00515200
00d3588c  4885c0                  TEST RAX,RAX
00d3588f  0f8c74030000            JL 0x00d35c09
00d35895  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00d3589d  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d358a1  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d358a9  ffd2                    CALL RDX
00d358ab  48899c2430020000        MOV qword ptr [RSP + 0x230],RBX
00d358b3  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00d358bb  b890010000              MOV EAX,0x190
00d358c0  e89b0da8ff              CALL 0x007b6660
00d358c5  440f11bc24a8040000      MOVUPS xmmword ptr [RSP + 0x4a8],XMM15
00d358ce  e84da46dff              CALL 0x0040fd20
00d358d3  488d0de64b2000          LEA RCX,[0xf3a4c0]
00d358da  48898c24a8040000        MOV qword ptr [RSP + 0x4a8],RCX
00d358e2  48898424b0040000        MOV qword ptr [RSP + 0x4b0],RAX
00d358ea  488d0594ef3d00          LEA RAX,[0x1114885]
00d358f1  bb20000000              MOV EBX,0x20
00d358f6  bf01000000              MOV EDI,0x1
00d358fb  4889fe                  MOV RSI,RDI
00d358fe  488d8c24a8040000        LEA RCX,[RSP + 0x4a8]
00d35906  e8b5a87cff              CALL 0x005001c0
00d3590b  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d35913  4839cb                  CMP RBX,RCX
00d35916  7e04                    JLE 0x00d3591c
00d35918  31c0                    XOR EAX,EAX
00d3591a  eb2b                    JMP 0x00d35947
00d3591c  48899c2448020000        MOV qword ptr [RSP + 0x248],RBX
00d35924  4889d9                  MOV RCX,RBX
00d35927  4889c3                  MOV RBX,RAX
00d3592a  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d35932  e8491e6dff              CALL 0x00407780
00d35937  488b8c2430020000        MOV RCX,qword ptr [RSP + 0x230]
00d3593f  488b9c2448020000        MOV RBX,qword ptr [RSP + 0x248]
00d35947  84c0                    TEST AL,AL
00d35949  7427                    JZ 0x00d35972
00d3594b  4839cb                  CMP RBX,RCX
00d3594e  0f87c8070000            JA 0x00d3611c
00d35954  4829d9                  SUB RCX,RBX
00d35957  4889ca                  MOV RDX,RCX
00d3595a  48f7d9                  NEG RCX
00d3595d  48c1f93f                SAR RCX,0x3f
00d35961  4821cb                  AND RBX,RCX
00d35964  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00d3596c  488d040b                LEA RAX,[RBX + RCX*0x1]
00d35970  eb0b                    JMP 0x00d3597d
00d35972  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00d3597a  4889ca                  MOV RDX,RCX
00d3597d  4889942410020000        MOV qword ptr [RSP + 0x210],RDX
00d35985  4889842440030000        MOV qword ptr [RSP + 0x340],RAX
00d3598d  488d050c1c2900          LEA RAX,[0xfc75a0]
00d35994  e8e7c96dff              CALL 0x00412380
00d35999  4889842480040000        MOV qword ptr [RSP + 0x480],RAX
00d359a1  48c70000000000          MOV qword ptr [RAX],0x0
00d359a8  48c7401000000000        MOV qword ptr [RAX + 0x10],0x0
00d359b0  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00d359b8  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d359c0  31c0                    XOR EAX,EAX
00d359c2  e8f93f72ff              CALL 0x004599c0
00d359c7  488d3d92fb1d00          LEA RDI,[0xf15560]
00d359ce  488bb42480040000        MOV RSI,qword ptr [RSP + 0x480]
00d359d6  e8255a7eff              CALL 0x0051b400
00d359db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d359e0  4885c0                  TEST RAX,RAX
00d359e3  0f8500050000            JNZ 0x00d35ee9
00d359e9  488b942480040000        MOV RDX,qword ptr [RSP + 0x480]
00d359f1  48837a080e              CMP qword ptr [RDX + 0x8],0xe
00d359f6  0f8502020000            JNZ 0x00d35bfe
00d359fc  4c8b02                  MOV R8,qword ptr [RDX]
00d359ff  49b9636f6e74656e745f    MOV R9,0x5f746e65746e6f63
00d35a09  4d3908                  CMP qword ptr [R8],R9
00d35a0c  0f85ec010000            JNZ 0x00d35bfe
00d35a12  4181780866696c74        CMP dword ptr [R8 + 0x8],0x746c6966
00d35a1a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00d35a20  0f85d8010000            JNZ 0x00d35bfe
00d35a26  664181780c6572          CMP word ptr [R8 + 0xc],0x7265
00d35a2d  0f85cb010000            JNZ 0x00d35bfe
00d35a33  488b942460040000        MOV RDX,qword ptr [RSP + 0x460]
00d35a3b  4c8b8270010000          MOV R8,qword ptr [RDX + 0x170]
00d35a42  488b8424780c0000        MOV RAX,qword ptr [RSP + 0xc78]
00d35a4a  488d1dc7273c00          LEA RBX,[0x10f8218]
00d35a51  b90a000000              MOV ECX,0xa
00d35a56  488d3da34a2000          LEA RDI,[0xf3a500]
00d35a5d  488d3564d04d01          LEA RSI,[0x2212ac8]
00d35a64  41ffd0                  CALL R8
00d35a67  488d0592343e00          LEA RAX,[0x1118f00]
00d35a6e  bb23000000              MOV EBX,0x23
00d35a73  31c9                    XOR ECX,ECX
00d35a75  31ff                    XOR EDI,EDI
00d35a77  4889fe                  MOV RSI,RDI
00d35a7a  e841a77cff              CALL 0x005001c0
00d35a7f  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d35a87  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d35a8f  488d05aa6d2100          LEA RAX,[0xf4c840]
00d35a96  e8e5c86dff              CALL 0x00412380
00d35a9b  48898424f8030000        MOV qword ptr [RSP + 0x3f8],RAX
00d35aa3  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00d35aab  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00d35ab3  e868a26dff              CALL 0x0040fd20
00d35ab8  488d15014a2000          LEA RDX,[0xf3a4c0]
00d35abf  488b8c24f8030000        MOV RCX,qword ptr [RSP + 0x3f8]
00d35ac7  488911                  MOV qword ptr [RCX],RDX
00d35aca  833d0f3b560100          CMP dword ptr [0x022995e0],0x0
00d35ad1  7410                    JZ 0x00d35ae3
00d35ad3  e8e8e173ff              CALL 0x00473cc0
00d35ad8  498903                  MOV qword ptr [R11],RAX
00d35adb  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00d35adf  49895308                MOV qword ptr [R11 + 0x8],RDX
00d35ae3  48894108                MOV qword ptr [RCX + 0x8],RAX
00d35ae7  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35aef  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d35af7  bf01000000              MOV EDI,0x1
00d35afc  4889fe                  MOV RSI,RDI
00d35aff  90                      NOP
00d35b00  e89b63feff              CALL 0x00d1bea0
00d35b05  488d8424e0020000        LEA RAX,[RSP + 0x2e0]
00d35b0d  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00d35b15  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d35b1d  0f1f00                  NOP dword ptr [RAX]
00d35b20  e89b3e72ff              CALL 0x004599c0
00d35b25  4889d9                  MOV RCX,RBX
00d35b28  4889c3                  MOV RBX,RAX
00d35b2b  31c0                    XOR EAX,EAX
00d35b2d  e8ce3c72ff              CALL 0x00459800
00d35b32  48899c2470020000        MOV qword ptr [RSP + 0x270],RBX
00d35b3a  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00d35b42  e8d926d2ff              CALL 0x00a58220
00d35b47  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d35b4f  488d052a002d00          LEA RAX,[0x1005b80]
00d35b56  e825c86dff              CALL 0x00412380
00d35b5b  488b942470020000        MOV RDX,qword ptr [RSP + 0x270]
00d35b63  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35b67  833d723a560100          CMP dword ptr [0x022995e0],0x0
00d35b6e  7512                    JNZ 0x00d35b82
00d35b70  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00d35b78  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35b80  eb1c                    JMP 0x00d35b9e
00d35b82  e839e173ff              CALL 0x00473cc0
00d35b87  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00d35b8f  49890b                  MOV qword ptr [R11],RCX
00d35b92  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35b9a  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d35b9e  488908                  MOV qword ptr [RAX],RCX
00d35ba1  48895810                MOV qword ptr [RAX + 0x10],RBX
00d35ba5  488d0d7409dc00          LEA RCX,[0x1af6520]
00d35bac  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00d35bb4  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d35bbc  48c784240802000098270000  MOV qword ptr [RSP + 0x208],0x2798
00d35bc8  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d35bd0  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d35bd8  488b02                  MOV RAX,qword ptr [RDX]
00d35bdb  ffd0                    CALL RAX
00d35bdd  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d35be5  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d35bed  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d35bf5  4881c4500c0000          ADD RSP,0xc50
00d35bfc  5d                      POP RBP
00d35bfd  c3                      RET
00d35bfe  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00d35c03  0f8596010000            JNZ 0x00d35d9f
00d35c09  488b8c2498020000        MOV RCX,qword ptr [RSP + 0x298]
00d35c11  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00d35c15  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d35c1d  ffd2                    CALL RDX
00d35c1f  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d35c27  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d35c2f  488d05ea662100          LEA RAX,[0xf4c320]
00d35c36  e845c76dff              CALL 0x00412380
00d35c3b  48898424f0030000        MOV qword ptr [RSP + 0x3f0],RAX
00d35c43  488d0d76482000          LEA RCX,[0xf3a4c0]
00d35c4a  488908                  MOV qword ptr [RAX],RCX
00d35c4d  488d153cf9db00          LEA RDX,[0x1af5590]
00d35c54  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35c58  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00d35c60  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00d35c68  e8b3a06dff              CALL 0x0040fd20
00d35c6d  488d0d4c482000          LEA RCX,[0xf3a4c0]
00d35c74  488b9424f0030000        MOV RDX,qword ptr [RSP + 0x3f0]
00d35c7c  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d35c80  833d5939560100          CMP dword ptr [0x022995e0],0x0
00d35c87  7410                    JZ 0x00d35c99
00d35c89  e832e073ff              CALL 0x00473cc0
00d35c8e  498903                  MOV qword ptr [R11],RAX
00d35c91  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d35c95  4d894308                MOV qword ptr [R11 + 0x8],R8
00d35c99  48894218                MOV qword ptr [RDX + 0x18],RAX
00d35c9d  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35ca5  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d35cad  4889d1                  MOV RCX,RDX
00d35cb0  bf02000000              MOV EDI,0x2
00d35cb5  4889fe                  MOV RSI,RDI
00d35cb8  e8e361feff              CALL 0x00d1bea0
00d35cbd  488b942498020000        MOV RDX,qword ptr [RSP + 0x298]
00d35cc5  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00d35cc9  488b8424b0030000        MOV RAX,qword ptr [RSP + 0x3b0]
00d35cd1  ffd2                    CALL RDX
00d35cd3  48899c2468020000        MOV qword ptr [RSP + 0x268],RBX
00d35cdb  4889842478030000        MOV qword ptr [RSP + 0x378],RAX
00d35ce3  e83825d2ff              CALL 0x00a58220
00d35ce8  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d35cf0  488d0589fe2c00          LEA RAX,[0x1005b80]
00d35cf7  e884c66dff              CALL 0x00412380
00d35cfc  488b942468020000        MOV RDX,qword ptr [RSP + 0x268]
00d35d04  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35d08  833dd138560100          CMP dword ptr [0x022995e0],0x0
00d35d0f  7512                    JNZ 0x00d35d23
00d35d11  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00d35d19  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35d21  eb1c                    JMP 0x00d35d3f
00d35d23  e898df73ff              CALL 0x00473cc0
00d35d28  488b8c2478030000        MOV RCX,qword ptr [RSP + 0x378]
00d35d30  49890b                  MOV qword ptr [R11],RCX
00d35d33  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35d3b  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d35d3f  488908                  MOV qword ptr [RAX],RCX
00d35d42  48895810                MOV qword ptr [RAX + 0x10],RBX
00d35d46  488d0dd307dc00          LEA RCX,[0x1af6520]
00d35d4d  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00d35d55  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d35d5d  48c784240802000094270000  MOV qword ptr [RSP + 0x208],0x2794
00d35d69  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d35d71  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d35d79  488b02                  MOV RAX,qword ptr [RDX]
00d35d7c  ffd0                    CALL RAX
00d35d7e  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d35d86  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d35d8e  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d35d96  4881c4500c0000          ADD RSP,0xc50
00d35d9d  5d                      POP RBP
00d35d9e  c3                      RET
00d35d9f  488d057a652100          LEA RAX,[0xf4c320]
00d35da6  e8d5c56dff              CALL 0x00412380
00d35dab  48898424e8030000        MOV qword ptr [RSP + 0x3e8],RAX
00d35db3  488d0d06472000          LEA RCX,[0xf3a4c0]
00d35dba  488908                  MOV qword ptr [RAX],RCX
00d35dbd  488d15bcf7db00          LEA RDX,[0x1af5580]
00d35dc4  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35dc8  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d35dd0  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d35dd8  e8439f6dff              CALL 0x0040fd20
00d35ddd  488d0ddc462000          LEA RCX,[0xf3a4c0]
00d35de4  488b9424e8030000        MOV RDX,qword ptr [RSP + 0x3e8]
00d35dec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d35df0  833de937560100          CMP dword ptr [0x022995e0],0x0
00d35df7  7410                    JZ 0x00d35e09
00d35df9  e8c2de73ff              CALL 0x00473cc0
00d35dfe  498903                  MOV qword ptr [R11],RAX
00d35e01  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00d35e05  4d894308                MOV qword ptr [R11 + 0x8],R8
00d35e09  48894218                MOV qword ptr [RDX + 0x18],RAX
00d35e0d  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35e15  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d35e1d  4889d1                  MOV RCX,RDX
00d35e20  bf02000000              MOV EDI,0x2
00d35e25  4889fe                  MOV RSI,RDI
00d35e28  e87360feff              CALL 0x00d1bea0
00d35e2d  e8ee23d2ff              CALL 0x00a58220
00d35e32  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d35e3a  488d053ffd2c00          LEA RAX,[0x1005b80]
00d35e41  e83ac56dff              CALL 0x00412380
00d35e46  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00d35e4e  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35e52  833d8737560100          CMP dword ptr [0x022995e0],0x0
00d35e59  7512                    JNZ 0x00d35e6d
00d35e5b  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d35e63  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35e6b  eb1c                    JMP 0x00d35e89
00d35e6d  e84ede73ff              CALL 0x00473cc0
00d35e72  488b8c2440030000        MOV RCX,qword ptr [RSP + 0x340]
00d35e7a  49890b                  MOV qword ptr [R11],RCX
00d35e7d  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d35e85  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d35e89  488908                  MOV qword ptr [RAX],RCX
00d35e8c  48895810                MOV qword ptr [RAX + 0x10],RBX
00d35e90  488d0d8906dc00          LEA RCX,[0x1af6520]
00d35e97  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00d35e9f  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d35ea7  48c784240802000099270000  MOV qword ptr [RSP + 0x208],0x2799
00d35eb3  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d35ebb  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d35ec3  488b02                  MOV RAX,qword ptr [RDX]
00d35ec6  ffd0                    CALL RAX
00d35ec8  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d35ed0  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d35ed8  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d35ee0  4881c4500c0000          ADD RSP,0xc50
00d35ee7  5d                      POP RBP
00d35ee8  c3                      RET
00d35ee9  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00d35eed  4889d8                  MOV RAX,RBX
00d35ef0  ffd1                    CALL RCX
00d35ef2  4889842448040000        MOV qword ptr [RSP + 0x448],RAX
00d35efa  48899c24d8020000        MOV qword ptr [RSP + 0x2d8],RBX
00d35f02  488d0577952100          LEA RAX,[0xf4f480]
00d35f09  e872c46dff              CALL 0x00412380
00d35f0e  48898424e0030000        MOV qword ptr [RSP + 0x3e0],RAX
00d35f16  488d0da3452000          LEA RCX,[0xf3a4c0]
00d35f1d  488908                  MOV qword ptr [RAX],RCX
00d35f20  488d1549f6db00          LEA RDX,[0x1af5570]
00d35f27  48895008                MOV qword ptr [RAX + 0x8],RDX
00d35f2b  488b9c24d8020000        MOV RBX,qword ptr [RSP + 0x2d8]
00d35f33  488b842448040000        MOV RAX,qword ptr [RSP + 0x448]
00d35f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00d35f40  e8db9d6dff              CALL 0x0040fd20
00d35f45  488d0d74452000          LEA RCX,[0xf3a4c0]
00d35f4c  488b9424e0030000        MOV RDX,qword ptr [RSP + 0x3e0]
00d35f54  48894a10                MOV qword ptr [RDX + 0x10],RCX
00d35f58  833d8136560100          CMP dword ptr [0x022995e0],0x0
00d35f5f  90                      NOP
00d35f60  7410                    JZ 0x00d35f72
00d35f62  e859dd73ff              CALL 0x00473cc0
00d35f67  498903                  MOV qword ptr [R11],RAX
00d35f6a  488b7218                MOV RSI,qword ptr [RDX + 0x18]
00d35f6e  49897308                MOV qword ptr [R11 + 0x8],RSI
00d35f72  48894218                MOV qword ptr [RDX + 0x18],RAX
00d35f76  488b842440030000        MOV RAX,qword ptr [RSP + 0x340]
00d35f7e  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00d35f86  e8959d6dff              CALL 0x0040fd20
00d35f8b  488d0d2e452000          LEA RCX,[0xf3a4c0]
00d35f92  488b9424e0030000        MOV RDX,qword ptr [RSP + 0x3e0]
00d35f9a  48894a20                MOV qword ptr [RDX + 0x20],RCX
00d35f9e  833d3b36560100          CMP dword ptr [0x022995e0],0x0
00d35fa5  7410                    JZ 0x00d35fb7
00d35fa7  e814dd73ff              CALL 0x00473cc0
00d35fac  498903                  MOV qword ptr [R11],RAX
00d35faf  4c8b4228                MOV R8,qword ptr [RDX + 0x28]
00d35fb3  4d894308                MOV qword ptr [R11 + 0x8],R8
00d35fb7  48894228                MOV qword ptr [RDX + 0x28],RAX
00d35fbb  488b842460040000        MOV RAX,qword ptr [RSP + 0x460]
00d35fc3  488b9c24780c0000        MOV RBX,qword ptr [RSP + 0xc78]
00d35fcb  4889d1                  MOV RCX,RDX
00d35fce  bf03000000              MOV EDI,0x3
00d35fd3  4889fe                  MOV RSI,RDI
00d35fd6  e8c55efeff              CALL 0x00d1bea0
00d35fdb  488d842400030000        LEA RAX,[RSP + 0x300]
00d35fe3  488b9c2440030000        MOV RBX,qword ptr [RSP + 0x340]
00d35feb  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00d35ff3  e8c83972ff              CALL 0x004599c0
00d35ff8  4889d9                  MOV RCX,RBX
00d35ffb  4889c3                  MOV RBX,RAX
00d35ffe  31c0                    XOR EAX,EAX
00d36000  e8fb3772ff              CALL 0x00459800
00d36005  48899c2478020000        MOV qword ptr [RSP + 0x278],RBX
00d3600d  4889842488030000        MOV qword ptr [RSP + 0x388],RAX
00d36015  e80622d2ff              CALL 0x00a58220
00d3601a  4889842438040000        MOV qword ptr [RSP + 0x438],RAX
00d36022  488d0557fb2c00          LEA RAX,[0x1005b80]
00d36029  e852c36dff              CALL 0x00412380
00d3602e  488b942478020000        MOV RDX,qword ptr [RSP + 0x278]
00d36036  48895008                MOV qword ptr [RAX + 0x8],RDX
00d3603a  833d9f35560100          CMP dword ptr [0x022995e0],0x0
00d36041  7512                    JNZ 0x00d36055
00d36043  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00d3604b  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d36053  eb1c                    JMP 0x00d36071
00d36055  e866dc73ff              CALL 0x00473cc0
00d3605a  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00d36062  49890b                  MOV qword ptr [R11],RCX
00d36065  488b9c2438040000        MOV RBX,qword ptr [RSP + 0x438]
00d3606d  49895b08                MOV qword ptr [R11 + 0x8],RBX
00d36071  488908                  MOV qword ptr [RAX],RCX
00d36074  48895810                MOV qword ptr [RAX + 0x10],RBX
00d36078  488d0da104dc00          LEA RCX,[0x1af6520]
00d3607f  48898c2488040000        MOV qword ptr [RSP + 0x488],RCX
00d36087  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00d3608f  48c784240802000096270000  MOV qword ptr [RSP + 0x208],0x2796
00d3609b  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d360a3  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d360ab  488b02                  MOV RAX,qword ptr [RDX]
00d360ae  ffd0                    CALL RAX
00d360b0  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d360b8  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d360c0  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d360c8  4881c4500c0000          ADD RSP,0xc50
00d360cf  5d                      POP RBP
00d360d0  c3                      RET
00d360d1  440f11bc2488040000      MOVUPS xmmword ptr [RSP + 0x488],XMM15
00d360da  48c784240802000000000000  MOV qword ptr [RSP + 0x208],0x0
00d360e6  c684240702000000        MOV byte ptr [RSP + 0x207],0x0
00d360ee  488b9424480c0000        MOV RDX,qword ptr [RSP + 0xc48]
00d360f6  488b02                  MOV RAX,qword ptr [RDX]
00d360f9  ffd0                    CALL RAX
00d360fb  488b8c2408020000        MOV RCX,qword ptr [RSP + 0x208]
00d36103  488b9c2490040000        MOV RBX,qword ptr [RSP + 0x490]
00d3610b  488b842488040000        MOV RAX,qword ptr [RSP + 0x488]
00d36113  4881c4500c0000          ADD RSP,0xc50
00d3611a  5d                      POP RBP
00d3611b  c3                      RET
00d3611c  4889d8                  MOV RAX,RBX
00d3611f  90                      NOP
00d36120  e8fbdf73ff              CALL 0x00474120
00d36125  b80c000000              MOV EAX,0xc
00d3612a  e8f1df73ff              CALL 0x00474120
00d3612f  4889d0                  MOV RAX,RDX
00d36132  e8e9df73ff              CALL 0x00474120
00d36137  4889c2                  MOV RDX,RAX
00d3613a  e861e073ff              CALL 0x004741a0
00d36166  4889442410              MOV qword ptr [RSP + 0x10],RAX
00d3616b  48895c2418              MOV qword ptr [RSP + 0x18],RBX
00d36170  48894c2420              MOV qword ptr [RSP + 0x20],RCX
00d36175  48897c2428              MOV qword ptr [RSP + 0x28],RDI
00d3617a  4889742430              MOV qword ptr [RSP + 0x30],RSI
00d3617f  4c89442438              MOV qword ptr [RSP + 0x38],R8
00d36184  4c894c2440              MOV qword ptr [RSP + 0x40],R9
00d36189  4c89542448              MOV qword ptr [RSP + 0x48],R10
00d3618e  4c895c2450              MOV qword ptr [RSP + 0x50],R11
00d36193  e848bc73ff              CALL 0x00471de0
00d36198  488b442410              MOV RAX,qword ptr [RSP + 0x10]
00d3619d  488b5c2418              MOV RBX,qword ptr [RSP + 0x18]
00d361a2  488b4c2420              MOV RCX,qword ptr [RSP + 0x20]
00d361a7  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00d361ac  488b742430              MOV RSI,qword ptr [RSP + 0x30]
00d361b1  4c8b442438              MOV R8,qword ptr [RSP + 0x38]
00d361b6  4c8b4c2440              MOV R9,qword ptr [RSP + 0x40]
00d361bb  4c8b542448              MOV R10,qword ptr [RSP + 0x48]
00d361c0  4c8b5c2450              MOV R11,qword ptr [RSP + 0x50]
00d361c5  e9f6deffff              JMP 0x00d340c0
