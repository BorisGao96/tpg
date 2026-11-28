// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch
// function_id: FUNC-0xe93500
// entry: 0xe93500  body_end(excl): 0xe95aad
// instructions: 1899

00e93500  4c8da42450fdffff        LEA R12,[RSP + -0x2b0]
00e93508  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e9350c  0f8662250000            JBE 0x00e95a74
00e93512  55                      PUSH RBP
00e93513  4889e5                  MOV RBP,RSP
00e93516  4881ec28030000          SUB RSP,0x328
00e9351d  66440fd6bc2420030000    MOVQ qword ptr [RSP + 0x320],XMM15
00e93527  48899c24f0050000        MOV qword ptr [RSP + 0x5f0],RBX
00e9352f  48898c24f8050000        MOV qword ptr [RSP + 0x5f8],RCX
00e93537  48898424e8050000        MOV qword ptr [RSP + 0x5e8],RAX
00e9353f  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e93544  440f11bc2490040000      MOVUPS xmmword ptr [RSP + 0x490],XMM15
00e9354d  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93555  488d7fd0                LEA RDI,[RDI + -0x30]
00e93559  0f1f8000000000          NOP dword ptr [RAX]
00e93560  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93565  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9356a  e8c50d5eff              CALL 0x00474334
00e9356f  488b6d00                MOV RBP,qword ptr [RBP]
00e93573  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e9357c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e93585  488d0554242300          LEA RAX,[0x10c59e0]
00e9358c  e8efed57ff              CALL 0x00412380
00e93591  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00e93599  833d4060400100          CMP dword ptr [0x022995e0],0x0
00e935a0  741f                    JZ 0x00e935c1
00e935a2  4889c3                  MOV RBX,RAX
00e935a5  488d8c2438030000        LEA RCX,[RSP + 0x338]
00e935ad  488d052c242300          LEA RAX,[0x10c59e0]
00e935b4  e8675558ff              CALL 0x00418b20
00e935b9  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e935c1  4c8b842438030000        MOV R8,qword ptr [RSP + 0x338]
00e935c9  4c8900                  MOV qword ptr [RAX],R8
00e935cc  488d7808                LEA RDI,[RAX + 0x8]
00e935d0  4889bc2498010000        MOV qword ptr [RSP + 0x198],RDI
00e935d8  488db42440030000        LEA RSI,[RSP + 0x340]
00e935e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e935e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e935ea  e82b105eff              CALL 0x0047461a
00e935ef  488b6d00                MOV RBP,qword ptr [RBP]
00e935f3  440f11bc24d0010000      MOVUPS xmmword ptr [RSP + 0x1d0],XMM15
00e935fc  4c8d05fd2b0000          LEA R8,[0xe96200]
00e93603  4c898424d0010000        MOV qword ptr [RSP + 0x1d0],R8
00e9360b  48898424d8010000        MOV qword ptr [RSP + 0x1d8],RAX
00e93613  4c8d8424d0010000        LEA R8,[RSP + 0x1d0]
00e9361b  4c89842420030000        MOV qword ptr [RSP + 0x320],R8
00e93623  c644244f01              MOV byte ptr [RSP + 0x4f],0x1
00e93628  4c8b4058                MOV R8,qword ptr [RAX + 0x58]
00e9362c  4d85c0                  TEST R8,R8
00e9362f  7414                    JZ 0x00e93645
00e93631  4c8b4850                MOV R9,qword ptr [RAX + 0x50]
00e93635  31c9                    XOR ECX,ECX
00e93637  31d2                    XOR EDX,EDX
00e93639  48c7c3ffffffff          MOV RBX,-0x1
00e93640  e97e000000              JMP 0x00e936c3
00e93645  488b00                  MOV RAX,qword ptr [RAX]
00e93648  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e93650  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93658  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e93660  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93665  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9366a  e8ab0f5eff              CALL 0x0047461a
00e9366f  488b6d00                MOV RBP,qword ptr [RBP]
00e93673  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e9367c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e93685  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e9368a  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e93692  488b02                  MOV RAX,qword ptr [RDX]
00e93695  ffd0                    CALL RAX
00e93697  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9369c  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e936a4  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e936ac  4881c428030000          ADD RSP,0x328
00e936b3  5d                      POP RBP
00e936b4  c3                      RET
00e936b5  4983c130                ADD R9,0x30
00e936b9  4c8d5301                LEA R10,[RBX + 0x1]
00e936bd  4889cb                  MOV RBX,RCX
00e936c0  4c89d1                  MOV RCX,R10
00e936c3  4c39c1                  CMP RCX,R8
00e936c6  0f8d8a000000            JGE 0x00e93756
00e936cc  410f1001                MOVUPS XMM0,xmmword ptr [R9]
00e936d0  0f11842420020000        MOVUPS xmmword ptr [RSP + 0x220],XMM0
00e936d8  410f104110              MOVUPS XMM0,xmmword ptr [R9 + 0x10]
00e936dd  0f11842430020000        MOVUPS xmmword ptr [RSP + 0x230],XMM0
00e936e5  410f104120              MOVUPS XMM0,xmmword ptr [R9 + 0x20]
00e936ea  0f11842440020000        MOVUPS xmmword ptr [RSP + 0x240],XMM0
00e936f2  4883bc24280200000a      CMP qword ptr [RSP + 0x228],0xa
00e936fb  7541                    JNZ 0x00e9373e
00e936fd  4c8b942420020000        MOV R10,qword ptr [RSP + 0x220]
00e93705  49bb7765625f73656172    MOV R11,0x726165735f626577
00e9370f  4d391a                  CMP qword ptr [R10],R11
00e93712  751c                    JNZ 0x00e93730
00e93714  6641817a086368          CMP word ptr [R10 + 0x8],0x6863
00e9371b  7508                    JNZ 0x00e93725
00e9371d  48ffc2                  INC RDX
00e93720  4889cb                  MOV RBX,RCX
00e93723  eb90                    JMP 0x00e936b5
00e93725  4889de                  MOV RSI,RBX
00e93728  4889cb                  MOV RBX,RCX
00e9372b  4889f1                  MOV RCX,RSI
00e9372e  eb85                    JMP 0x00e936b5
00e93730  4889de                  MOV RSI,RBX
00e93733  4889cb                  MOV RBX,RCX
00e93736  4889f1                  MOV RCX,RSI
00e93739  e977ffffff              JMP 0x00e936b5
00e9373e  49bb7765625f73656172    MOV R11,0x726165735f626577
00e93748  4889de                  MOV RSI,RBX
00e9374b  4889cb                  MOV RBX,RCX
00e9374e  4889f1                  MOV RCX,RSI
00e93751  e95fffffff              JMP 0x00e936b5
00e93756  4885d2                  TEST RDX,RDX
00e93759  0f8424020000            JZ 0x00e93983
00e9375f  90                      NOP
00e93760  4883fa01                CMP RDX,0x1
00e93764  0f8f24010000            JG 0x00e9388e
00e9376a  488b4858                MOV RCX,qword ptr [RAX + 0x58]
00e9376e  4839cb                  CMP RBX,RCX
00e93771  0f83d1220000            JNC 0x00e95a48
00e93777  4c8b4050                MOV R8,qword ptr [RAX + 0x50]
00e9377b  4c8d0c5b                LEA R9,[RBX + RBX*0x2]
00e9377f  49c1e104                SHL R9,0x4
00e93783  4f8b440818              MOV R8,qword ptr [R8 + R9*0x1 + 0x18]
00e93788  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00e93790  4d8b4818                MOV R9,qword ptr [R8 + 0x18]
00e93794  4d85c9                  TEST R9,R9
00e93797  0f85e8000000            JNZ 0x00e93885
00e9379d  4c8b4818                MOV R9,qword ptr [RAX + 0x18]
00e937a1  4d85c9                  TEST R9,R9
00e937a4  0f84d0000000            JZ 0x00e9387a
00e937aa  4c8b5010                MOV R10,qword ptr [RAX + 0x10]
00e937ae  4d6bc970                IMUL R9,R9,0x70
00e937b2  4f8b5c1198              MOV R11,qword ptr [R9 + R10*0x1 + -0x68]
00e937b7  4f8b641190              MOV R12,qword ptr [R9 + R10*0x1 + -0x70]
00e937bc  0f1f4000                NOP dword ptr [RAX]
00e937c0  4983fb04                CMP R11,0x4
00e937c4  0f85a7000000            JNZ 0x00e93871
00e937ca  41813c2475736572        CMP dword ptr [R12],0x72657375
00e937d2  0f8590000000            JNZ 0x00e93868
00e937d8  4f8b5c11a0              MOV R11,qword ptr [R9 + R10*0x1 + -0x60]
00e937dd  4f8b4c11a8              MOV R9,qword ptr [R9 + R10*0x1 + -0x58]
00e937e2  4d85db                  TEST R11,R11
00e937e5  7468                    JZ 0x00e9384f
00e937e7  458b5310                MOV R10D,dword ptr [R11 + 0x10]
00e937eb  4181fab8cd7807          CMP R10D,0x778cdb8
00e937f2  743a                    JZ 0x00e9382e
00e937f4  4181fa76de990d          CMP R10D,0xd99de76
00e937fb  7528                    JNZ 0x00e93825
00e937fd  4c8d15dc670900          LEA R10,[0xf29fe0]
00e93804  4d39d3                  CMP R11,R10
00e93807  754d                    JNZ 0x00e93856
00e93809  4d8b19                  MOV R11,qword ptr [R9]
00e9380c  4d8b4908                MOV R9,qword ptr [R9 + 0x8]
00e93810  4c898c24e0000000        MOV qword ptr [RSP + 0xe0],R9
00e93818  31c9                    XOR ECX,ECX
00e9381a  31d2                    XOR EDX,EDX
00e9381c  31db                    XOR EBX,EBX
00e9381e  6690                    NOP
00e93820  e9fd1f0000              JMP 0x00e95822
00e93825  4c8d15b4670900          LEA R10,[0xf29fe0]
00e9382c  eb28                    JMP 0x00e93856
00e9382e  4c8d158b6c0a00          LEA R10,[0xf3a4c0]
00e93835  4d39d3                  CMP R11,R10
00e93838  750c                    JNZ 0x00e93846
00e9383a  4d8b5908                MOV R11,qword ptr [R9 + 0x8]
00e9383e  4d8b09                  MOV R9,qword ptr [R9]
00e93841  e9cd1f0000              JMP 0x00e95813
00e93846  4c8d1593670900          LEA R10,[0xf29fe0]
00e9384d  eb07                    JMP 0x00e93856
00e9384f  4c8d158a670900          LEA R10,[0xf29fe0]
00e93856  4c8d15636c0a00          LEA R10,[0xf3a4c0]
00e9385d  4531db                  XOR R11D,R11D
00e93860  4531c9                  XOR R9D,R9D
00e93863  e9ab1f0000              JMP 0x00e95813
00e93868  31c9                    XOR ECX,ECX
00e9386a  31d2                    XOR EDX,EDX
00e9386c  e9971f0000              JMP 0x00e95808
00e93871  31c9                    XOR ECX,ECX
00e93873  31d2                    XOR EDX,EDX
00e93875  e98e1f0000              JMP 0x00e95808
00e9387a  31c9                    XOR ECX,ECX
00e9387c  31d2                    XOR EDX,EDX
00e9387e  6690                    NOP
00e93880  e9831f0000              JMP 0x00e95808
00e93885  4d8b5010                MOV R10,qword ptr [R8 + 0x10]
00e93889  e967010000              JMP 0x00e939f5
00e9388e  488b1d03eb3c01          MOV RBX,qword ptr [0x02262398]
00e93895  488d0524ba0f00          LEA RAX,[0xf8f2c0]
00e9389c  b984270000              MOV ECX,0x2784
00e938a1  e89a2c58ff              CALL 0x00416540
00e938a6  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e938aa  4889542458              MOV qword ptr [RSP + 0x58],RDX
00e938af  488b30                  MOV RSI,qword ptr [RAX]
00e938b2  4889b424f0000000        MOV qword ptr [RSP + 0xf0],RSI
00e938ba  488d055fe11200          LEA RAX,[0xfc1a20]
00e938c1  e8baea57ff              CALL 0x00412380
00e938c6  488b542458              MOV RDX,qword ptr [RSP + 0x58]
00e938cb  48895008                MOV qword ptr [RAX + 0x8],RDX
00e938cf  833d0a5d400100          CMP dword ptr [0x022995e0],0x0
00e938d6  750a                    JNZ 0x00e938e2
00e938d8  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e938e0  eb10                    JMP 0x00e938f2
00e938e2  e8b9035eff              CALL 0x00473ca0
00e938e7  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e938ef  49890b                  MOV qword ptr [R11],RCX
00e938f2  488908                  MOV qword ptr [RAX],RCX
00e938f5  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e938fd  488b09                  MOV RCX,qword ptr [RCX]
00e93900  48898c2490040000        MOV qword ptr [RSP + 0x490],RCX
00e93908  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93910  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e93918  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e93920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9392a  e8eb0c5eff              CALL 0x0047461a
00e9392f  488b6d00                MOV RBP,qword ptr [RBP]
00e93933  488d0d062cc600          LEA RCX,[0x1af6540]
00e9393a  48898c24c0010000        MOV qword ptr [RSP + 0x1c0],RCX
00e93942  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e9394a  48c744245084270000      MOV qword ptr [RSP + 0x50],0x2784
00e93953  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e93958  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e93960  488b02                  MOV RAX,qword ptr [RDX]
00e93963  ffd0                    CALL RAX
00e93965  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9396a  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e93972  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e9397a  4881c428030000          ADD RSP,0x328
00e93981  5d                      POP RBP
00e93982  c3                      RET
00e93983  488b00                  MOV RAX,qword ptr [RAX]
00e93986  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e9398e  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93996  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e9399e  6690                    NOP
00e939a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e939a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e939aa  e86b0c5eff              CALL 0x0047461a
00e939af  488b6d00                MOV RBP,qword ptr [RBP]
00e939b3  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e939bc  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e939c5  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e939ca  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e939d2  488b02                  MOV RAX,qword ptr [RDX]
00e939d5  ffd0                    CALL RAX
00e939d7  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e939dc  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e939e4  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e939ec  4881c428030000          ADD RSP,0x328
00e939f3  5d                      POP RBP
00e939f4  c3                      RET
00e939f5  4d85c9                  TEST R9,R9
00e939f8  0f84370a0000            JZ 0x00e94435
00e939fe  4c894c2470              MOV qword ptr [RSP + 0x70],R9
00e93a03  4c89942410010000        MOV qword ptr [RSP + 0x110],R10
00e93a0b  498378081a              CMP qword ptr [R8 + 0x8],0x1a
00e93a10  0f85e3010000            JNZ 0x00e93bf9
00e93a16  498b00                  MOV RAX,qword ptr [R8]
00e93a19  488d1d5f782700          LEA RBX,[0x110b27f]
00e93a20  b91a000000              MOV ECX,0x1a
00e93a25  e8563d57ff              CALL 0x00407780
00e93a2a  84c0                    TEST AL,AL
00e93a2c  0f84aa010000            JZ 0x00e93bdc
00e93a32  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e93a3a  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e93a3e  498b00                  MOV RAX,qword ptr [R8]
00e93a41  4983f90d                CMP R9,0xd
00e93a45  7528                    JNZ 0x00e93a6f
00e93a47  49ba646565707365656b    MOV R10,0x6b65657370656564
00e93a51  4c3910                  CMP qword ptr [RAX],R10
00e93a54  7519                    JNZ 0x00e93a6f
00e93a56  8178082d636861          CMP dword ptr [RAX + 0x8],0x6168632d
00e93a5d  7510                    JNZ 0x00e93a6f
00e93a5f  80780c74                CMP byte ptr [RAX + 0xc],0x74
00e93a63  750a                    JNZ 0x00e93a6f
00e93a65  ba01000000              MOV EDX,0x1
00e93a6a  e9b3000000              JMP 0x00e93b22
00e93a6f  4983f906                CMP R9,0x6
00e93a73  751a                    JNZ 0x00e93a8f
00e93a75  81386770742d            CMP dword ptr [RAX],0x2d747067
00e93a7b  7512                    JNZ 0x00e93a8f
00e93a7d  66817804346f            CMP word ptr [RAX + 0x4],0x6f34
00e93a83  750a                    JNZ 0x00e93a8f
00e93a85  ba01000000              MOV EDX,0x1
00e93a8a  e993000000              JMP 0x00e93b22
00e93a8f  4983f90b                CMP R9,0xb
00e93a93  7539                    JNZ 0x00e93ace
00e93a95  49ba53656e7365436861    MOV R10,0x61684365736e6553
00e93a9f  90                      NOP
00e93aa0  4c3910                  CMP qword ptr [RAX],R10
00e93aa3  7523                    JNZ 0x00e93ac8
00e93aa5  66817808742d            CMP word ptr [RAX + 0x8],0x2d74
00e93aab  7515                    JNZ 0x00e93ac2
00e93aad  80780a35                CMP byte ptr [RAX + 0xa],0x35
00e93ab1  7507                    JNZ 0x00e93aba
00e93ab3  ba01000000              MOV EDX,0x1
00e93ab8  eb68                    JMP 0x00e93b22
00e93aba  4983f906                CMP R9,0x6
00e93abe  6690                    NOP
00e93ac0  eb10                    JMP 0x00e93ad2
00e93ac2  4983f906                CMP R9,0x6
00e93ac6  eb0a                    JMP 0x00e93ad2
00e93ac8  4983f906                CMP R9,0x6
00e93acc  eb04                    JMP 0x00e93ad2
00e93ace  4983f906                CMP R9,0x6
00e93ad2  7d04                    JGE 0x00e93ad8
00e93ad4  31c0                    XOR EAX,EAX
00e93ad6  eb19                    JMP 0x00e93af1
00e93ad8  488d1d27ea2500          LEA RBX,[0x10f2506]
00e93adf  b906000000              MOV ECX,0x6
00e93ae4  e8973c57ff              CALL 0x00407780
00e93ae9  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e93af1  84c0                    TEST AL,AL
00e93af3  7407                    JZ 0x00e93afc
00e93af5  ba01000000              MOV EDX,0x1
00e93afa  eb26                    JMP 0x00e93b22
00e93afc  498b00                  MOV RAX,qword ptr [R8]
00e93aff  498b5808                MOV RBX,qword ptr [R8 + 0x8]
00e93b03  488d0d02ea2500          LEA RCX,[0x10f250c]
00e93b0a  bf06000000              MOV EDI,0x6
00e93b0f  e8ec1668ff              CALL 0x00515200
00e93b14  4885c0                  TEST RAX,RAX
00e93b17  0f9dc2                  SETGE DL
00e93b1a  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e93b22  84d2                    TEST DL,DL
00e93b24  7446                    JZ 0x00e93b6c
00e93b26  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e93b2e  48c7410804000000        MOV qword ptr [RCX + 0x8],0x4
00e93b36  833da35a400100          CMP dword ptr [0x022995e0],0x0
00e93b3d  740b                    JZ 0x00e93b4a
00e93b3f  4c8b09                  MOV R9,qword ptr [RCX]
00e93b42  e859015eff              CALL 0x00473ca0
00e93b47  4d890b                  MOV qword ptr [R11],R9
00e93b4a  4c8d0d126a2500          LEA R9,[0x10ea563]
00e93b51  4c8909                  MOV qword ptr [RCX],R9
00e93b54  4c89c0                  MOV RAX,R8
00e93b57  4989c8                  MOV R8,RCX
00e93b5a  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00e93b5f  4c8b942410010000        MOV R10,qword ptr [RSP + 0x110]
00e93b67  e98d000000              JMP 0x00e93bf9
00e93b6c  498b00                  MOV RAX,qword ptr [R8]
00e93b6f  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e93b77  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93b7f  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e93b87  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93b8c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e93b91  e8840a5eff              CALL 0x0047461a
00e93b96  488b6d00                MOV RBP,qword ptr [RBP]
00e93b9a  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e93ba3  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e93bac  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e93bb1  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e93bb9  488b02                  MOV RAX,qword ptr [RDX]
00e93bbc  ffd0                    CALL RAX
00e93bbe  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e93bc3  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e93bcb  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e93bd3  4881c428030000          ADD RSP,0x328
00e93bda  5d                      POP RBP
00e93bdb  c3                      RET
00e93bdc  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e93be4  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e93bec  4c8b4c2470              MOV R9,qword ptr [RSP + 0x70]
00e93bf1  4c8b942410010000        MOV R10,qword ptr [RSP + 0x110]
00e93bf9  4983780804              CMP qword ptr [R8 + 0x8],0x4
00e93bfe  6690                    NOP
00e93c00  757b                    JNZ 0x00e93c7d
00e93c02  498b08                  MOV RCX,qword ptr [R8]
00e93c05  81396e6f6e65            CMP dword ptr [RCX],0x656e6f6e
00e93c0b  7570                    JNZ 0x00e93c7d
00e93c0d  488b00                  MOV RAX,qword ptr [RAX]
00e93c10  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e93c18  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e93c20  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e93c28  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e93c2d  488d6c24f0              LEA RBP,[RSP + -0x10]
00e93c32  e8e3095eff              CALL 0x0047461a
00e93c37  488b6d00                MOV RBP,qword ptr [RBP]
00e93c3b  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e93c44  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e93c4d  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e93c52  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e93c5a  488b02                  MOV RAX,qword ptr [RDX]
00e93c5d  ffd0                    CALL RAX
00e93c5f  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e93c64  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e93c6c  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e93c74  4881c428030000          ADD RSP,0x328
00e93c7b  5d                      POP RBP
00e93c7c  c3                      RET
00e93c7d  488d057c920a00          LEA RAX,[0xf3cf00]
00e93c84  bb01000000              MOV EBX,0x1
00e93c89  e8726657ff              CALL 0x0040a300
00e93c8e  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e93c96  bb01000000              MOV EBX,0x1
00e93c9b  488d055e920a00          LEA RAX,[0xf3cf00]
00e93ca2  e8596657ff              CALL 0x0040a300
00e93ca7  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e93caf  bb01000000              MOV EBX,0x1
00e93cb4  488d0545920a00          LEA RAX,[0xf3cf00]
00e93cbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e93cc0  e83b6657ff              CALL 0x0040a300
00e93cc5  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e93ccd  bb01000000              MOV EBX,0x1
00e93cd2  488d0527920a00          LEA RAX,[0xf3cf00]
00e93cd9  e8226657ff              CALL 0x0040a300
00e93cde  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e93ce6  488d05d3670a00          LEA RAX,[0xf3a4c0]
00e93ced  e88ee657ff              CALL 0x00412380
00e93cf2  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e93cfa  48c70000000000          MOV qword ptr [RAX],0x0
00e93d01  488d05d8600900          LEA RAX,[0xf29de0]
00e93d08  e873e657ff              CALL 0x00412380
00e93d0d  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e93d15  488d0da4504001          LEA RCX,[0x2298dc0]
00e93d1c  488908                  MOV qword ptr [RAX],RCX
00e93d1f  488d051a690a00          LEA RAX,[0xf3a640]
00e93d26  e855e657ff              CALL 0x00412380
00e93d2b  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e93d33  48c700f4010000          MOV qword ptr [RAX],0x1f4
00e93d3a  488d057fa41b00          LEA RAX,[0x104e1c0]
00e93d41  e83ae657ff              CALL 0x00412380
00e93d46  488d0d73230000          LEA RCX,[0xe960c0]
00e93d4d  488908                  MOV qword ptr [RAX],RCX
00e93d50  833d8958400100          CMP dword ptr [0x022995e0],0x0
00e93d57  7527                    JNZ 0x00e93d80
00e93d59  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e93d61  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e93d69  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00e93d71  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e93d79  eb39                    JMP 0x00e93db4
00e93d80  e87bff5dff              CALL 0x00473d00
00e93d85  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e93d8d  49890b                  MOV qword ptr [R11],RCX
00e93d90  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e93d98  49895308                MOV qword ptr [R11 + 0x8],RDX
00e93d9c  488b9c2460010000        MOV RBX,qword ptr [RSP + 0x160]
00e93da4  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e93da8  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e93db0  49897318                MOV qword ptr [R11 + 0x18],RSI
00e93db4  48894808                MOV qword ptr [RAX + 0x8],RCX
00e93db8  48895010                MOV qword ptr [RAX + 0x10],RDX
00e93dbc  48895818                MOV qword ptr [RAX + 0x18],RBX
00e93dc0  48897020                MOV qword ptr [RAX + 0x20],RSI
00e93dc4  e877475bff              CALL 0x00448540
00e93dc9  488d05b0631e00          LEA RAX,[0x107a180]
00e93dd0  e8abe557ff              CALL 0x00412380
00e93dd5  488d0d84200000          LEA RCX,[0xe95e60]
00e93ddc  488908                  MOV qword ptr [RAX],RCX
00e93ddf  833dfa57400100          CMP dword ptr [0x022995e0],0x0
00e93de6  751a                    JNZ 0x00e93e02
00e93de8  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e93df0  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e93df8  488b9c24e8050000        MOV RBX,qword ptr [RSP + 0x5e8]
00e93e00  eb28                    JMP 0x00e93e2a
00e93e02  e8d9fe5dff              CALL 0x00473ce0
00e93e07  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e93e0f  49890b                  MOV qword ptr [R11],RCX
00e93e12  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e93e1a  49895308                MOV qword ptr [R11 + 0x8],RDX
00e93e1e  488b9c24e8050000        MOV RBX,qword ptr [RSP + 0x5e8]
00e93e26  49895b10                MOV qword ptr [R11 + 0x10],RBX
00e93e2a  48894808                MOV qword ptr [RAX + 0x8],RCX
00e93e2e  48895010                MOV qword ptr [RAX + 0x10],RDX
00e93e32  48895818                MOV qword ptr [RAX + 0x18],RBX
00e93e36  488b8c24f0050000        MOV RCX,qword ptr [RSP + 0x5f0]
00e93e3e  48894820                MOV qword ptr [RAX + 0x20],RCX
00e93e42  833d9757400100          CMP dword ptr [0x022995e0],0x0
00e93e49  750a                    JNZ 0x00e93e55
00e93e4b  488bb424f8050000        MOV RSI,qword ptr [RSP + 0x5f8]
00e93e53  eb10                    JMP 0x00e93e65
00e93e55  e846fe5dff              CALL 0x00473ca0
00e93e5a  488bb424f8050000        MOV RSI,qword ptr [RSP + 0x5f8]
00e93e62  498933                  MOV qword ptr [R11],RSI
00e93e65  48897028                MOV qword ptr [RAX + 0x28],RSI
00e93e69  488b7c2470              MOV RDI,qword ptr [RSP + 0x70]
00e93e6e  48897838                MOV qword ptr [RAX + 0x38],RDI
00e93e72  833d6757400100          CMP dword ptr [0x022995e0],0x0
00e93e79  751a                    JNZ 0x00e93e95
00e93e7b  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e93e83  4c8b8c24b0010000        MOV R9,qword ptr [RSP + 0x1b0]
00e93e8b  4c8b942450010000        MOV R10,qword ptr [RSP + 0x150]
00e93e93  eb28                    JMP 0x00e93ebd
00e93e95  e846fe5dff              CALL 0x00473ce0
00e93e9a  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e93ea2  4d8903                  MOV qword ptr [R11],R8
00e93ea5  4c8b8c24b0010000        MOV R9,qword ptr [RSP + 0x1b0]
00e93ead  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e93eb1  4c8b942450010000        MOV R10,qword ptr [RSP + 0x150]
00e93eb9  4d895310                MOV qword ptr [R11 + 0x10],R10
00e93ebd  4c894030                MOV qword ptr [RAX + 0x30],R8
00e93ec1  4c894840                MOV qword ptr [RAX + 0x40],R9
00e93ec5  4c895048                MOV qword ptr [RAX + 0x48],R10
00e93ec9  e872465bff              CALL 0x00448540
00e93ece  488d054bcb1c00          LEA RAX,[0x1060a20]
00e93ed5  e8a6e457ff              CALL 0x00412380
00e93eda  488d0ddf1b0000          LEA RCX,[0xe95ac0]
00e93ee1  488908                  MOV qword ptr [RAX],RCX
00e93ee4  833df556400100          CMP dword ptr [0x022995e0],0x0
00e93eeb  7513                    JNZ 0x00e93f00
00e93eed  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e93ef5  488b9424e8050000        MOV RDX,qword ptr [RSP + 0x5e8]
00e93efd  eb1d                    JMP 0x00e93f1c
00e93f00  e8bbfd5dff              CALL 0x00473cc0
00e93f05  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e93f0d  49890b                  MOV qword ptr [R11],RCX
00e93f10  488b9424e8050000        MOV RDX,qword ptr [RSP + 0x5e8]
00e93f18  49895308                MOV qword ptr [R11 + 0x8],RDX
00e93f1c  48894808                MOV qword ptr [RAX + 0x8],RCX
00e93f20  48895010                MOV qword ptr [RAX + 0x10],RDX
00e93f24  488b9c24f0050000        MOV RBX,qword ptr [RSP + 0x5f0]
00e93f2c  48895818                MOV qword ptr [RAX + 0x18],RBX
00e93f30  833da956400100          CMP dword ptr [0x022995e0],0x0
00e93f37  751a                    JNZ 0x00e93f53
00e93f39  488bb424f8050000        MOV RSI,qword ptr [RSP + 0x5f8]
00e93f41  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00e93f49  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e93f51  eb28                    JMP 0x00e93f7b
00e93f53  e888fd5dff              CALL 0x00473ce0
00e93f58  488bb424f8050000        MOV RSI,qword ptr [RSP + 0x5f8]
00e93f60  498933                  MOV qword ptr [R11],RSI
00e93f63  488bbc24a8010000        MOV RDI,qword ptr [RSP + 0x1a8]
00e93f6b  49897b08                MOV qword ptr [R11 + 0x8],RDI
00e93f6f  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e93f77  4d894310                MOV qword ptr [R11 + 0x10],R8
00e93f7b  48897020                MOV qword ptr [RAX + 0x20],RSI
00e93f7f  48897828                MOV qword ptr [RAX + 0x28],RDI
00e93f83  4c894030                MOV qword ptr [RAX + 0x30],R8
00e93f87  e8b4455bff              CALL 0x00448540
00e93f8c  440f11bc24e0010000      MOVUPS xmmword ptr [RSP + 0x1e0],XMM15
00e93f95  440f11bc24f0010000      MOVUPS xmmword ptr [RSP + 0x1f0],XMM15
00e93f9e  488b8c2460010000        MOV RCX,qword ptr [RSP + 0x160]
00e93fa6  48898c24f0010000        MOV qword ptr [RSP + 0x1f0],RCX
00e93fae  488b8c2458010000        MOV RCX,qword ptr [RSP + 0x158]
00e93fb6  48898c24e0010000        MOV qword ptr [RSP + 0x1e0],RCX
00e93fbe  488d8424e0010000        LEA RAX,[RSP + 0x1e0]
00e93fc6  488d9c24e8000000        LEA RBX,[RSP + 0xe8]
00e93fce  31c9                    XOR ECX,ECX
00e93fd0  31ff                    XOR EDI,EDI
00e93fd2  be02000000              MOV ESI,0x2
00e93fd7  41b801000000            MOV R8D,0x1
00e93fdd  0f1f00                  NOP dword ptr [RAX]
00e93fe0  e89bc05bff              CALL 0x00450080
00e93fe5  4885c0                  TEST RAX,RAX
00e93fe8  751e                    JNZ 0x00e94008
00e93fea  488b842468010000        MOV RAX,qword ptr [RSP + 0x168]
00e93ff2  31db                    XOR EBX,EBX
00e93ff4  e8077257ff              CALL 0x0040b200
00e93ff9  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e94001  31db                    XOR EBX,EBX
00e94003  e8f87157ff              CALL 0x0040b200
00e94008  488b8424b8010000        MOV RAX,qword ptr [RSP + 0x1b8]
00e94010  4883780806              CMP qword ptr [RAX + 0x8],0x6
00e94015  0f859a030000            JNZ 0x00e943b5
00e9401b  488b00                  MOV RAX,qword ptr [RAX]
00e9401e  813873656172            CMP dword ptr [RAX],0x72616573
00e94024  0f858b030000            JNZ 0x00e943b5
00e9402a  668178046368            CMP word ptr [RAX + 0x4],0x6863
00e94030  0f857f030000            JNZ 0x00e943b5
00e94036  e8c54264ff              CALL 0x004d8300
00e9403b  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e94043  48899c24d0000000        MOV qword ptr [RSP + 0xd0],RBX
00e9404b  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e94053  488b9424a8010000        MOV RDX,qword ptr [RSP + 0x1a8]
00e9405b  4c8b1a                  MOV R11,qword ptr [RDX]
00e9405e  488b9424a0010000        MOV RDX,qword ptr [RSP + 0x1a0]
00e94066  4c8b02                  MOV R8,qword ptr [RDX]
00e94069  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e9406d  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e94071  488bbc2410010000        MOV RDI,qword ptr [RSP + 0x110]
00e94079  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e9407e  488b8424e8050000        MOV RAX,qword ptr [RSP + 0x5e8]
00e94086  488b9c24f0050000        MOV RBX,qword ptr [RSP + 0x5f0]
00e9408e  488b8c24f8050000        MOV RCX,qword ptr [RSP + 0x5f8]
00e94096  e8a5230000              CALL 0x00e96440
00e9409b  48895c2468              MOV qword ptr [RSP + 0x68],RBX
00e940a0  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e940a8  488b8424f0050000        MOV RAX,qword ptr [RSP + 0x5f0]
00e940b0  488b9c24f8050000        MOV RBX,qword ptr [RSP + 0x5f8]
00e940b8  e80334e8ff              CALL 0x00d174c0
00e940bd  0f1f00                  NOP dword ptr [RAX]
00e940c0  84c0                    TEST AL,AL
00e940c2  757e                    JNZ 0x00e94142
00e940c4  e8374264ff              CALL 0x004d8300
00e940c9  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e940d1  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e940d9  4c8b842490010000        MOV R8,qword ptr [RSP + 0x190]
00e940e1  e85a3b64ff              CALL 0x004d7c40
00e940e6  4889c1                  MOV RCX,RAX
00e940e9  48c1f83f                SAR RAX,0x3f
00e940ed  4889c2                  MOV RDX,RAX
00e940f0  48b8db34b6d782de1b43    MOV RAX,0x431bde82d7b634db
00e940fa  4889d3                  MOV RBX,RDX
00e940fd  48f7e9                  IMUL RCX
00e94100  48c1fa12                SAR RDX,0x12
00e94104  4829da                  SUB RDX,RBX
00e94107  4889d0                  MOV RAX,RDX
00e9410a  e891bb57ff              CALL 0x0040fca0
00e9410f  488b8c24f0050000        MOV RCX,qword ptr [RSP + 0x5f0]
00e94117  488b8970010000          MOV RCX,qword ptr [RCX + 0x170]
00e9411e  488d1d50cd2700          LEA RBX,[0x1110e75]
00e94125  488d3dd4650a00          LEA RDI,[0xf3a700]
00e9412c  4889c6                  MOV RSI,RAX
00e9412f  488b8424f8050000        MOV RAX,qword ptr [RSP + 0x5f8]
00e94137  4889ca                  MOV RDX,RCX
00e9413a  b91e000000              MOV ECX,0x1e
00e9413f  90                      NOP
00e94140  ffd2                    CALL RDX
00e94142  488b442468              MOV RAX,qword ptr [RSP + 0x68]
00e94147  4885c0                  TEST RAX,RAX
00e9414a  0f84e3010000            JZ 0x00e94333
00e94150  488dbc24b0020000        LEA RDI,[RSP + 0x2b0]
00e94158  488d35b12bc700          LEA RSI,[0x1b06d10]
00e9415f  90                      NOP
00e94160  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94165  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9416a  e86f055eff              CALL 0x004746de
00e9416f  488b6d00                MOV RBP,qword ptr [RBP]
00e94173  e8884164ff              CALL 0x004d8300
00e94178  e8432964ff              CALL 0x004d6ac0
00e9417d  488d8880510100          LEA RCX,[RAX + 0x15180]
00e94184  48d1e9                  SHR RCX,0x1
00e94187  4889c2                  MOV RDX,RAX
00e9418a  48b8645578a799bcebdd    MOV RAX,-0x221443665887aa9c
00e94194  4889d3                  MOV RBX,RDX
00e94197  48f7e1                  MUL RCX
00e9419a  48c1ea12                SHR RDX,0x12
00e9419e  4869c2803a0900          IMUL RAX,RDX,0x93a80
00e941a5  4829c3                  SUB RBX,RAX
00e941a8  488d8380510100          LEA RAX,[RBX + 0x15180]
00e941af  4889c1                  MOV RCX,RAX
00e941b2  48b8b74a897206452ec2    MOV RAX,-0x3dd1baf98d76b549
00e941bc  48f7e9                  IMUL RCX
00e941bf  488d0413                LEA RAX,[RBX + RDX*0x1]
00e941c3  488d8080510100          LEA RAX,[RAX + 0x15180]
00e941ca  48c1f810                SAR RAX,0x10
00e941ce  48c1f93f                SAR RCX,0x3f
00e941d2  4829c8                  SUB RAX,RCX
00e941d5  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e941dd  0f1f00                  NOP dword ptr [RAX]
00e941e0  e81b4164ff              CALL 0x004d8300
00e941e5  488d3dbe082700          LEA RDI,[0x1104aaa]
00e941ec  be15000000              MOV ESI,0x15
00e941f1  e86aa763ff              CALL 0x004ce960
00e941f6  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e941fe  6690                    NOP
00e94200  4883f907                CMP RCX,0x7
00e94204  0f83f1150000            JNC 0x00e957fb
00e9420a  48c1e104                SHL RCX,0x4
00e9420e  4c8b840cb0020000        MOV R8,qword ptr [RSP + RCX*0x1 + 0x2b0]
00e94216  4c8b8c0cb8020000        MOV R9,qword ptr [RSP + RCX*0x1 + 0x2b8]
00e9421e  4889d9                  MOV RCX,RBX
00e94221  488d3d39572500          LEA RDI,[0x10e9961]
00e94228  be03000000              MOV ESI,0x3
00e9422d  4889c3                  MOV RBX,RAX
00e94230  31c0                    XOR EAX,EAX
00e94232  e8e9525cff              CALL 0x00459520
00e94237  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e9423f  48899c24a8000000        MOV qword ptr [RSP + 0xa8],RBX
00e94247  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e9424f  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e94254  0f84d2000000            JZ 0x00e9432c
00e9425a  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e9425e  4983780806              CMP qword ptr [R8 + 0x8],0x6
00e94263  0f85bc000000            JNZ 0x00e94325
00e94269  4d8b08                  MOV R9,qword ptr [R8]
00e9426c  41813973797374          CMP dword ptr [R9],0x74737973
00e94273  0f85a3000000            JNZ 0x00e9431c
00e94279  6641817904656d          CMP word ptr [R9 + 0x4],0x6d65
00e94280  0f858f000000            JNZ 0x00e94315
00e94286  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e9428a  4d85c9                  TEST R9,R9
00e9428d  7474                    JZ 0x00e94303
00e9428f  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e94293  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e94297  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e942a0  4181fab8cd7807          CMP R10D,0x778cdb8
00e942a7  7439                    JZ 0x00e942e2
00e942a9  4181fa76de990d          CMP R10D,0xd99de76
00e942b0  7526                    JNZ 0x00e942d8
00e942b2  4c8d15275d0900          LEA R10,[0xf29fe0]
00e942b9  4d39d1                  CMP R9,R10
00e942bc  754c                    JNZ 0x00e9430a
00e942be  4d8b08                  MOV R9,qword ptr [R8]
00e942c1  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e942c5  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e942cd  31c9                    XOR ECX,ECX
00e942cf  31f6                    XOR ESI,ESI
00e942d1  31ff                    XOR EDI,EDI
00e942d3  e9ec120000              JMP 0x00e955c4
00e942d8  4c8d15015d0900          LEA R10,[0xf29fe0]
00e942df  90                      NOP
00e942e0  eb28                    JMP 0x00e9430a
00e942e2  488d35d7610a00          LEA RSI,[0xf3a4c0]
00e942e9  4939f1                  CMP R9,RSI
00e942ec  750c                    JNZ 0x00e942fa
00e942ee  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e942f2  4d8b00                  MOV R8,qword ptr [R8]
00e942f5  e90b0f0000              JMP 0x00e95205
00e942fa  4c8d15df5c0900          LEA R10,[0xf29fe0]
00e94301  eb07                    JMP 0x00e9430a
00e94303  4c8d15d65c0900          LEA R10,[0xf29fe0]
00e9430a  4531c9                  XOR R9D,R9D
00e9430d  4531c0                  XOR R8D,R8D
00e94310  e9f00e0000              JMP 0x00e95205
00e94315  31c9                    XOR ECX,ECX
00e94317  e999010000              JMP 0x00e944b5
00e9431c  31c9                    XOR ECX,ECX
00e9431e  6690                    NOP
00e94320  e990010000              JMP 0x00e944b5
00e94325  31c9                    XOR ECX,ECX
00e94327  e989010000              JMP 0x00e944b5
00e9432c  31c9                    XOR ECX,ECX
00e9432e  e982010000              JMP 0x00e944b5
00e94333  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e9433b  488b00                  MOV RAX,qword ptr [RAX]
00e9433e  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e94346  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e9434e  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e94356  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e9435f  90                      NOP
00e94360  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94365  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9436a  e8ab025eff              CALL 0x0047461a
00e9436f  488b6d00                MOV RBP,qword ptr [RBP]
00e94373  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e9437c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e94385  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e9438a  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e94392  488b02                  MOV RAX,qword ptr [RDX]
00e94395  ffd0                    CALL RAX
00e94397  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9439c  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e943a4  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e943ac  4881c428030000          ADD RSP,0x328
00e943b3  5d                      POP RBP
00e943b4  c3                      RET
00e943b5  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e943bd  488b00                  MOV RAX,qword ptr [RAX]
00e943c0  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e943c8  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e943d0  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e943d8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e943e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e943e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e943ea  e82b025eff              CALL 0x0047461a
00e943ef  488b6d00                MOV RBP,qword ptr [RBP]
00e943f3  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e943fc  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e94405  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e9440a  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e94412  488b02                  MOV RAX,qword ptr [RDX]
00e94415  ffd0                    CALL RAX
00e94417  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9441c  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e94424  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e9442c  4881c428030000          ADD RSP,0x328
00e94433  5d                      POP RBP
00e94434  c3                      RET
00e94435  488b00                  MOV RAX,qword ptr [RAX]
00e94438  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e94440  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e94448  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e94450  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e94459  0f1f8000000000          NOP dword ptr [RAX]
00e94460  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94465  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9446a  e8ab015eff              CALL 0x0047461a
00e9446f  488b6d00                MOV RBP,qword ptr [RBP]
00e94473  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e9447c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e94485  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e9448a  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e94492  488b02                  MOV RAX,qword ptr [RDX]
00e94495  ffd0                    CALL RAX
00e94497  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9449c  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e944a4  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e944ac  4881c428030000          ADD RSP,0x328
00e944b3  5d                      POP RBP
00e944b4  c3                      RET
00e944b5  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e944b9  0f1f8000000000          NOP dword ptr [RAX]
00e944c0  4d85c0                  TEST R8,R8
00e944c3  0f84c3000000            JZ 0x00e9458c
00e944c9  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e944cd  4d6bc070                IMUL R8,R8,0x70
00e944d1  4f8b540898              MOV R10,qword ptr [R8 + R9*0x1 + -0x68]
00e944d6  4f8b5c0890              MOV R11,qword ptr [R8 + R9*0x1 + -0x70]
00e944db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e944e0  4983fa04                CMP R10,0x4
00e944e4  0f85a2000000            JNZ 0x00e9458c
00e944ea  41813b75736572          CMP dword ptr [R11],0x72657375
00e944f1  0f8595000000            JNZ 0x00e9458c
00e944f7  884c244e                MOV byte ptr [RSP + 0x4e],CL
00e944fb  4f8b5408a0              MOV R10,qword ptr [R8 + R9*0x1 + -0x60]
00e94500  4f8b4408a8              MOV R8,qword ptr [R8 + R9*0x1 + -0x58]
00e94505  4d85d2                  TEST R10,R10
00e94508  7470                    JZ 0x00e9457a
00e9450a  458b4a10                MOV R9D,dword ptr [R10 + 0x10]
00e9450e  4181f9b8cd7807          CMP R9D,0x778cdb8
00e94515  7442                    JZ 0x00e94559
00e94517  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e94520  4181f976de990d          CMP R9D,0xd99de76
00e94527  7527                    JNZ 0x00e94550
00e94529  4c8d0db05a0900          LEA R9,[0xf29fe0]
00e94530  4d39ca                  CMP R10,R9
00e94533  754c                    JNZ 0x00e94581
00e94535  4d8b10                  MOV R10,qword ptr [R8]
00e94538  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e9453c  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e94544  31f6                    XOR ESI,ESI
00e94546  31ff                    XOR EDI,EDI
00e94548  4531db                  XOR R11D,R11D
00e9454b  e9700a0000              JMP 0x00e94fc0
00e94550  4c8d0d895a0900          LEA R9,[0xf29fe0]
00e94557  eb28                    JMP 0x00e94581
00e94559  488d35605f0a00          LEA RSI,[0xf3a4c0]
00e94560  4939f2                  CMP R10,RSI
00e94563  750c                    JNZ 0x00e94571
00e94565  4d8b4808                MOV R9,qword ptr [R8 + 0x8]
00e94569  4d8b00                  MOV R8,qword ptr [R8]
00e9456c  e977060000              JMP 0x00e94be8
00e94571  4c8d0d685a0900          LEA R9,[0xf29fe0]
00e94578  eb07                    JMP 0x00e94581
00e9457a  4c8d0d5f5a0900          LEA R9,[0xf29fe0]
00e94581  4531c9                  XOR R9D,R9D
00e94584  4531c0                  XOR R8D,R8D
00e94587  e95c060000              JMP 0x00e94be8
00e9458c  84c9                    TEST CL,CL
00e9458e  0f85af020000            JNZ 0x00e94843
00e94594  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e94599  0f8491000000            JZ 0x00e94630
00e9459f  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e945a3  4983780806              CMP qword ptr [R8 + 0x8],0x6
00e945a8  0f8582000000            JNZ 0x00e94630
00e945ae  4d8b08                  MOV R9,qword ptr [R8]
00e945b1  41813973797374          CMP dword ptr [R9],0x74737973
00e945b8  7576                    JNZ 0x00e94630
00e945ba  6641817904656d          CMP word ptr [R9 + 0x4],0x6d65
00e945c1  756d                    JNZ 0x00e94630
00e945c3  4d8b4810                MOV R9,qword ptr [R8 + 0x10]
00e945c7  4d85c9                  TEST R9,R9
00e945ca  745b                    JZ 0x00e94627
00e945cc  458b5110                MOV R10D,dword ptr [R9 + 0x10]
00e945d0  4d8b4018                MOV R8,qword ptr [R8 + 0x18]
00e945d4  4181fab8cd7807          CMP R10D,0x778cdb8
00e945db  7432                    JZ 0x00e9460f
00e945dd  0f1f00                  NOP dword ptr [RAX]
00e945e0  4181fa76de990d          CMP R10D,0xd99de76
00e945e7  753e                    JNZ 0x00e94627
00e945e9  4c8d15f0590900          LEA R10,[0xf29fe0]
00e945f0  4d39d1                  CMP R9,R10
00e945f3  7532                    JNZ 0x00e94627
00e945f5  4d8b08                  MOV R9,qword ptr [R8]
00e945f8  4d8b4008                MOV R8,qword ptr [R8 + 0x8]
00e945fc  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e94604  31c9                    XOR ECX,ECX
00e94606  31f6                    XOR ESI,ESI
00e94608  31ff                    XOR EDI,EDI
00e9460a  e9c0030000              JMP 0x00e949cf
00e9460f  488d0daa5e0a00          LEA RCX,[0xf3a4c0]
00e94616  4939c9                  CMP R9,RCX
00e94619  750c                    JNZ 0x00e94627
00e9461b  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e9461f  498b38                  MOV RDI,qword ptr [R8]
00e94622  e993020000              JMP 0x00e948ba
00e94627  31f6                    XOR ESI,ESI
00e94629  31ff                    XOR EDI,EDI
00e9462b  e98a020000              JMP 0x00e948ba
00e94630  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00e94639  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e94642  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e9464a  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e9464f  e8ccb657ff              CALL 0x0040fd20
00e94654  488d0d655e0a00          LEA RCX,[0xf3a4c0]
00e9465b  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e94663  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e9466b  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e94673  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e9467b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e94680  e89bb657ff              CALL 0x0040fd20
00e94685  488d0d345e0a00          LEA RCX,[0xf3a4c0]
00e9468c  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e94694  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e9469c  488d0585c52a00          LEA RAX,[0x1140c28]
00e946a3  bb7e030000              MOV EBX,0x37e
00e946a8  bf02000000              MOV EDI,0x2
00e946ad  4889fe                  MOV RSI,RDI
00e946b0  488d8c2400020000        LEA RCX,[RSP + 0x200]
00e946b8  e803bb66ff              CALL 0x005001c0
00e946bd  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e946c5  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e946ca  b901000000              MOV ECX,0x1
00e946cf  488d054a3a1d00          LEA RAX,[0x1068120]
00e946d6  4889cb                  MOV RBX,RCX
00e946d9  e8220f5cff              CALL 0x00455600
00e946de  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e946e6  833df34e400100          CMP dword ptr [0x022995e0],0x0
00e946ed  740b                    JZ 0x00e946fa
00e946ef  488b08                  MOV RCX,qword ptr [RAX]
00e946f2  e8a9f55dff              CALL 0x00473ca0
00e946f7  49890b                  MOV qword ptr [R11],RCX
00e946fa  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e94702  488d0d09de2500          LEA RCX,[0x10f2512]
00e94709  488908                  MOV qword ptr [RAX],RCX
00e9470c  488b5c2460              MOV RBX,qword ptr [RSP + 0x60]
00e94711  488b842400010000        MOV RAX,qword ptr [RSP + 0x100]
00e94719  e802b657ff              CALL 0x0040fd20
00e9471e  488d0d9b5d0a00          LEA RCX,[0xf3a4c0]
00e94725  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e9472d  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e94731  833da84e400100          CMP dword ptr [0x022995e0],0x0
00e94738  7410                    JZ 0x00e9474a
00e9473a  e881f55dff              CALL 0x00473cc0
00e9473f  498903                  MOV qword ptr [R11],RAX
00e94742  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e94746  4d894308                MOV qword ptr [R11 + 0x8],R8
00e9474a  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9474e  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e94756  498b5818                MOV RBX,qword ptr [R8 + 0x18]
00e9475a  4c8d4b01                LEA R9,[RBX + 0x1]
00e9475e  498b7810                MOV RDI,qword ptr [R8 + 0x10]
00e94762  4983f901                CMP R9,0x1
00e94766  7707                    JA 0x00e9476f
00e94768  b901000000              MOV ECX,0x1
00e9476d  eb40                    JMP 0x00e947af
00e9476f  48899c24e0000000        MOV qword ptr [RSP + 0xe0],RBX
00e94777  4889bc2480010000        MOV qword ptr [RSP + 0x180],RDI
00e9477f  4889d0                  MOV RAX,RDX
00e94782  b901000000              MOV ECX,0x1
00e94787  4889df                  MOV RDI,RBX
00e9478a  488d358f391d00          LEA RSI,[0x1068120]
00e94791  4c89cb                  MOV RBX,R9
00e94794  e8470f5cff              CALL 0x004556e0
00e94799  488bbc2480010000        MOV RDI,qword ptr [RSP + 0x180]
00e947a1  4889c2                  MOV RDX,RAX
00e947a4  4989d9                  MOV R9,RBX
00e947a7  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e947af  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e947b7  4c898c24c8000000        MOV qword ptr [RSP + 0xc8],R9
00e947bf  4889942478010000        MOV qword ptr [RSP + 0x178],RDX
00e947c7  4d8d41ff                LEA R8,[R9 + -0x1]
00e947cb  4c8d51ff                LEA R10,[RCX + -0x1]
00e947cf  49f7da                  NEG R10
00e947d2  49c1fa3f                SAR R10,0x3f
00e947d6  4183e270                AND R10D,0x70
00e947da  4901d2                  ADD R10,RDX
00e947dd  488d053c391d00          LEA RAX,[0x1068120]
00e947e4  4889de                  MOV RSI,RBX
00e947e7  4c89d3                  MOV RBX,R10
00e947ea  4c89c1                  MOV RCX,R8
00e947ed  e86e4458ff              CALL 0x00418c60
00e947f2  488b9424c8000000        MOV RDX,qword ptr [RSP + 0xc8]
00e947fa  4c8b8424b0010000        MOV R8,qword ptr [RSP + 0x1b0]
00e94802  49895018                MOV qword ptr [R8 + 0x18],RDX
00e94806  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e9480e  49895020                MOV qword ptr [R8 + 0x20],RDX
00e94812  833dc74d400100          CMP dword ptr [0x022995e0],0x0
00e94819  750a                    JNZ 0x00e94825
00e9481b  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e94823  eb18                    JMP 0x00e9483d
00e94825  e896f45dff              CALL 0x00473cc0
00e9482a  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e94832  498903                  MOV qword ptr [R11],RAX
00e94835  498b4810                MOV RCX,qword ptr [R8 + 0x10]
00e94839  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e9483d  49894010                MOV qword ptr [R8 + 0x10],RAX
00e94841  eb72                    JMP 0x00e948b5
00e94843  488b02                  MOV RAX,qword ptr [RDX]
00e94846  4889842490040000        MOV qword ptr [RSP + 0x490],RAX
00e9484e  488dbc2498040000        LEA RDI,[RSP + 0x498]
00e94856  488bb42498010000        MOV RSI,qword ptr [RSP + 0x198]
00e9485e  6690                    NOP
00e94860  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94865  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9486a  e8abfd5dff              CALL 0x0047461a
00e9486f  488b6d00                MOV RBP,qword ptr [RBP]
00e94873  440f11bc24c0010000      MOVUPS xmmword ptr [RSP + 0x1c0],XMM15
00e9487c  48c744245000000000      MOV qword ptr [RSP + 0x50],0x0
00e94885  c644244f00              MOV byte ptr [RSP + 0x4f],0x0
00e9488a  488b942420030000        MOV RDX,qword ptr [RSP + 0x320]
00e94892  488b02                  MOV RAX,qword ptr [RDX]
00e94895  ffd0                    CALL RAX
00e94897  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e9489c  488b8424c0010000        MOV RAX,qword ptr [RSP + 0x1c0]
00e948a4  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e948ac  4881c428030000          ADD RSP,0x328
00e948b3  5d                      POP RBP
00e948b4  c3                      RET
00e948b5  4c89c2                  MOV RDX,R8
00e948b8  eb89                    JMP 0x00e94843
00e948ba  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e948bf  4889bc2418010000        MOV qword ptr [RSP + 0x118],RDI
00e948c7  440f11bc2400020000      MOVUPS xmmword ptr [RSP + 0x200],XMM15
00e948d0  440f11bc2410020000      MOVUPS xmmword ptr [RSP + 0x210],XMM15
00e948d9  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e948e1  488b5c2468              MOV RBX,qword ptr [RSP + 0x68]
00e948e6  e835b457ff              CALL 0x0040fd20
00e948eb  488d0dce5b0a00          LEA RCX,[0xf3a4c0]
00e948f2  48898c2400020000        MOV qword ptr [RSP + 0x200],RCX
00e948fa  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e94902  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9490a  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e94912  e809b457ff              CALL 0x0040fd20
00e94917  488d0da25b0a00          LEA RCX,[0xf3a4c0]
00e9491e  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00e94926  4889842418020000        MOV qword ptr [RSP + 0x218],RAX
00e9492e  488d0529732a00          LEA RAX,[0x113bc5e]
00e94935  bbc0000000              MOV EBX,0xc0
00e9493a  bf02000000              MOV EDI,0x2
00e9493f  4889fe                  MOV RSI,RDI
00e94942  488d8c2400020000        LEA RCX,[RSP + 0x200]
00e9494a  e871b866ff              CALL 0x005001c0
00e9494f  488b4c2478              MOV RCX,qword ptr [RSP + 0x78]
00e94954  488d3d9d8fc500          LEA RDI,[0x1aed8f8]
00e9495b  be01000000              MOV ESI,0x1
00e94960  4989c0                  MOV R8,RAX
00e94963  4989d9                  MOV R9,RBX
00e94966  31c0                    XOR EAX,EAX
00e94968  488b9c2418010000        MOV RBX,qword ptr [RSP + 0x118]
00e94970  e8ab4b5cff              CALL 0x00459520
00e94975  e8a6b357ff              CALL 0x0040fd20
00e9497a  488b8c24b0010000        MOV RCX,qword ptr [RSP + 0x1b0]
00e94982  4883791800              CMP qword ptr [RCX + 0x18],0x0
00e94987  7635                    JBE 0x00e949be
00e94989  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00e9498d  4c8d052c5b0a00          LEA R8,[0xf3a4c0]
00e94994  4c894310                MOV qword ptr [RBX + 0x10],R8
00e94998  833d414c400100          CMP dword ptr [0x022995e0],0x0
00e9499f  90                      NOP
00e949a0  7410                    JZ 0x00e949b2
00e949a2  e819f35dff              CALL 0x00473cc0
00e949a7  498903                  MOV qword ptr [R11],RAX
00e949aa  4c8b4318                MOV R8,qword ptr [RBX + 0x18]
00e949ae  4d894308                MOV qword ptr [R11 + 0x8],R8
00e949b2  48894318                MOV qword ptr [RBX + 0x18],RAX
00e949b6  4989c8                  MOV R8,RCX
00e949b9  e9f7feffff              JMP 0x00e948b5
00e949be  31c0                    XOR EAX,EAX
00e949c0  4889c1                  MOV RCX,RAX
00e949c3  e898f65dff              CALL 0x00474060
00e949c8  4983c110                ADD R9,0x10
00e949cc  48ffc1                  INC RCX
00e949cf  4c39c1                  CMP RCX,R8
00e949d2  0f8de2feffff            JGE 0x00e948ba
00e949d8  4d8b11                  MOV R10,qword ptr [R9]
00e949db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e949e0  4d85d2                  TEST R10,R10
00e949e3  0f841c010000            JZ 0x00e94b05
00e949e9  4c898c2488010000        MOV qword ptr [RSP + 0x188],R9
00e949f1  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e949f9  458b5a10                MOV R11D,dword ptr [R10 + 0x10]
00e949fd  4d8b6108                MOV R12,qword ptr [R9 + 0x8]
00e94a01  4181fbb8cd7807          CMP R11D,0x778cdb8
00e94a08  757b                    JNZ 0x00e94a85
00e94a0a  4c8d1daf5a0a00          LEA R11,[0xf3a4c0]
00e94a11  4d39da                  CMP R10,R11
00e94a14  755e                    JNZ 0x00e94a74
00e94a16  498b1424                MOV RDX,qword ptr [R12]
00e94a1a  4d8b442408              MOV R8,qword ptr [R12 + 0x8]
00e94a1f  31c0                    XOR EAX,EAX
00e94a21  4889fb                  MOV RBX,RDI
00e94a24  4889f1                  MOV RCX,RSI
00e94a27  4889d7                  MOV RDI,RDX
00e94a2a  4c89c6                  MOV RSI,R8
00e94a2d  e84e4a5cff              CALL 0x00459480
00e94a32  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e94a3a  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94a42  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e94a4a  4c8b8c2488010000        MOV R9,qword ptr [RSP + 0x188]
00e94a52  4c8d1da77d0f00          LEA R11,[0xf8c800]
00e94a59  4889de                  MOV RSI,RBX
00e94a5c  4889c7                  MOV RDI,RAX
00e94a5f  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e94a67  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e94a6f  e954ffffff              JMP 0x00e949c8
00e94a74  4c8d1d857d0f00          LEA R11,[0xf8c800]
00e94a7b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e94a80  e943ffffff              JMP 0x00e949c8
00e94a85  4181fba495a138          CMP R11D,0x38a195a4
00e94a8c  7567                    JNZ 0x00e94af5
00e94a8e  4c8d1d6b7d0f00          LEA R11,[0xf8c800]
00e94a95  4d39da                  CMP R10,R11
00e94a98  0f852affffff            JNZ 0x00e949c8
00e94a9e  4889742478              MOV qword ptr [RSP + 0x78],RSI
00e94aa3  4889bc2418010000        MOV qword ptr [RSP + 0x118],RDI
00e94aab  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e94ab3  488d7fe0                LEA RDI,[RDI + -0x20]
00e94ab7  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e94ac0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94ac5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e94aca  e8bcf85dff              CALL 0x0047438b
00e94acf  488b6d00                MOV RBP,qword ptr [RBP]
00e94ad3  4c89d8                  MOV RAX,R11
00e94ad6  4c89e3                  MOV RBX,R12
00e94ad9  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e94ae1  e8daf657ff              CALL 0x004141c0
00e94ae6  488b442478              MOV RAX,qword ptr [RSP + 0x78]
00e94aeb  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e94af3  eb49                    JMP 0x00e94b3e
00e94af5  4c8d1d047d0f00          LEA R11,[0xf8c800]
00e94afc  0f1f4000                NOP dword ptr [RAX]
00e94b00  e9c3feffff              JMP 0x00e949c8
00e94b05  4c8d1df47c0f00          LEA R11,[0xf8c800]
00e94b0c  e9b7feffff              JMP 0x00e949c8
00e94b11  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e94b19  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e94b21  488d842450020000        LEA RAX,[RSP + 0x250]
00e94b29  e832f957ff              CALL 0x00414460
00e94b2e  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e94b36  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e94b3e  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e94b47  745d                    JZ 0x00e94ba6
00e94b49  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e94b51  4c8b02                  MOV R8,qword ptr [RDX]
00e94b54  4d85c0                  TEST R8,R8
00e94b57  7442                    JZ 0x00e94b9b
00e94b59  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e94b61  7526                    JNZ 0x00e94b89
00e94b63  4c8d0d56590a00          LEA R9,[0xf3a4c0]
00e94b6a  4d39c8                  CMP R8,R9
00e94b6d  7521                    JNZ 0x00e94b90
00e94b6f  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e94b73  488b3a                  MOV RDI,qword ptr [RDX]
00e94b76  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e94b7a  4889cb                  MOV RBX,RCX
00e94b7d  4889c1                  MOV RCX,RAX
00e94b80  31c0                    XOR EAX,EAX
00e94b82  e8f9485cff              CALL 0x00459480
00e94b87  eb88                    JMP 0x00e94b11
00e94b89  4c8d0d30590a00          LEA R9,[0xf3a4c0]
00e94b90  4889c3                  MOV RBX,RAX
00e94b93  4889c8                  MOV RAX,RCX
00e94b96  e976ffffff              JMP 0x00e94b11
00e94b9b  4889c3                  MOV RBX,RAX
00e94b9e  4889c8                  MOV RAX,RCX
00e94ba1  e96bffffff              JMP 0x00e94b11
00e94ba6  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94bae  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e94bb6  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e94bbe  4c8b8c2488010000        MOV R9,qword ptr [RSP + 0x188]
00e94bc6  4c8d1d337c0f00          LEA R11,[0xf8c800]
00e94bcd  4889c6                  MOV RSI,RAX
00e94bd0  4889cf                  MOV RDI,RCX
00e94bd3  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e94bdb  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e94be3  e9e0fdffff              JMP 0x00e949c8
00e94be8  4c89c0                  MOV RAX,R8
00e94beb  4c89cb                  MOV RBX,R9
00e94bee  488d0d63632600          LEA RCX,[0x10faf58]
00e94bf5  bf0d000000              MOV EDI,0xd
00e94bfa  e8010668ff              CALL 0x00515200
00e94bff  90                      NOP
00e94c00  4885c0                  TEST RAX,RAX
00e94c03  0f8cbd000000            JL 0x00e94cc6
00e94c09  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94c11  488b4218                MOV RAX,qword ptr [RDX + 0x18]
00e94c15  4c8d50ff                LEA R10,[RAX + -0x1]
00e94c19  0f1f8000000000          NOP dword ptr [RAX]
00e94c20  4c39d0                  CMP RAX,R10
00e94c23  0f8680030000            JBE 0x00e94fa9
00e94c29  4c899424e0000000        MOV qword ptr [RSP + 0xe0],R10
00e94c31  4c8b5a10                MOV R11,qword ptr [RDX + 0x10]
00e94c35  4c6be070                IMUL R12,RAX,0x70
00e94c39  4c89a424c8000000        MOV qword ptr [RSP + 0xc8],R12
00e94c41  4f8b6c1ca0              MOV R13,qword ptr [R12 + R11*0x1 + -0x60]
00e94c46  4f8b5c1ca8              MOV R11,qword ptr [R12 + R11*0x1 + -0x58]
00e94c4b  4d85ed                  TEST R13,R13
00e94c4e  7467                    JZ 0x00e94cb7
00e94c50  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e94c54  4181ffb8cd7807          CMP R15D,0x778cdb8
00e94c5b  743b                    JZ 0x00e94c98
00e94c5d  0f1f00                  NOP dword ptr [RAX]
00e94c60  4181ff76de990d          CMP R15D,0xd99de76
00e94c67  7526                    JNZ 0x00e94c8f
00e94c69  4c8d3d70530900          LEA R15,[0xf29fe0]
00e94c70  4d39fd                  CMP R13,R15
00e94c73  7549                    JNZ 0x00e94cbe
00e94c75  4d8b2b                  MOV R13,qword ptr [R11]
00e94c78  4d8b5b08                MOV R11,qword ptr [R11 + 0x8]
00e94c7c  4c899c24c0000000        MOV qword ptr [RSP + 0xc0],R11
00e94c84  31c0                    XOR EAX,EAX
00e94c86  31c9                    XOR ECX,ECX
00e94c88  31db                    XOR EBX,EBX
00e94c8a  e9fb000000              JMP 0x00e94d8a
00e94c8f  4c8d3d4a530900          LEA R15,[0xf29fe0]
00e94c96  eb26                    JMP 0x00e94cbe
00e94c98  4c8d3d21580a00          LEA R15,[0xf3a4c0]
00e94c9f  90                      NOP
00e94ca0  4d39fd                  CMP R13,R15
00e94ca3  7509                    JNZ 0x00e94cae
00e94ca5  4d8b6b08                MOV R13,qword ptr [R11 + 0x8]
00e94ca9  4d8b1b                  MOV R11,qword ptr [R11]
00e94cac  eb3c                    JMP 0x00e94cea
00e94cae  4c8d3d2b530900          LEA R15,[0xf29fe0]
00e94cb5  eb07                    JMP 0x00e94cbe
00e94cb7  4c8d3d22530900          LEA R15,[0xf29fe0]
00e94cbe  4531ed                  XOR R13D,R13D
00e94cc1  4531db                  XOR R11D,R11D
00e94cc4  eb24                    JMP 0x00e94cea
00e94cc6  0fb644244e              MOVZX EAX,byte ptr [RSP + 0x4e]
00e94ccb  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94cd3  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e94cdb  89c1                    MOV ECX,EAX
00e94cdd  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e94ce5  e9a2f8ffff              JMP 0x00e9458c
00e94cea  4c89d8                  MOV RAX,R11
00e94ced  4c89eb                  MOV RBX,R13
00e94cf0  488d0d61622600          LEA RCX,[0x10faf58]
00e94cf7  bf0d000000              MOV EDI,0xd
00e94cfc  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e94d04  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e94d09  49c7c1ffffffff          MOV R9,-0x1
00e94d10  e86bfc67ff              CALL 0x00514980
00e94d15  e806b057ff              CALL 0x0040fd20
00e94d1a  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94d22  488b4a18                MOV RCX,qword ptr [RDX + 0x18]
00e94d26  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e94d2e  4c39d1                  CMP RCX,R10
00e94d31  7641                    JBE 0x00e94d74
00e94d33  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e94d37  4c8d0d82570a00          LEA R9,[0xf3a4c0]
00e94d3e  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00e94d46  4f894c02a0              MOV qword ptr [R10 + R8*0x1 + -0x60],R9
00e94d4b  833d8e48400100          CMP dword ptr [0x022995e0],0x0
00e94d52  7411                    JZ 0x00e94d65
00e94d54  e867ef5dff              CALL 0x00473cc0
00e94d59  498903                  MOV qword ptr [R11],RAX
00e94d5c  4f8b6402a8              MOV R12,qword ptr [R10 + R8*0x1 + -0x58]
00e94d61  4d896308                MOV qword ptr [R11 + 0x8],R12
00e94d65  4b894402a8              MOV qword ptr [R10 + R8*0x1 + -0x58],RAX
00e94d6a  b801000000              MOV EAX,0x1
00e94d6f  e957ffffff              JMP 0x00e94ccb
00e94d74  4c89d0                  MOV RAX,R10
00e94d77  e8e4f25dff              CALL 0x00474060
00e94d7c  4983c510                ADD R13,0x10
00e94d80  48ffc0                  INC RAX
00e94d83  4c8d3d56520900          LEA R15,[0xf29fe0]
00e94d8a  4c39d8                  CMP RAX,R11
00e94d8d  0f8d24010000            JGE 0x00e94eb7
00e94d93  498b7500                MOV RSI,qword ptr [R13]
00e94d97  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e94da0  4885f6                  TEST RSI,RSI
00e94da3  0f8402010000            JZ 0x00e94eab
00e94da9  4c89ac2488010000        MOV qword ptr [RSP + 0x188],R13
00e94db1  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e94db9  8b7e10                  MOV EDI,dword ptr [RSI + 0x10]
00e94dbc  4d8b4508                MOV R8,qword ptr [R13 + 0x8]
00e94dc0  81ffb8cd7807            CMP EDI,0x778cdb8
00e94dc6  756b                    JNZ 0x00e94e33
00e94dc8  4c8d3df1560a00          LEA R15,[0xf3a4c0]
00e94dcf  4c39fe                  CMP RSI,R15
00e94dd2  7553                    JNZ 0x00e94e27
00e94dd4  498b38                  MOV RDI,qword ptr [R8]
00e94dd7  498b7008                MOV RSI,qword ptr [R8 + 0x8]
00e94ddb  31c0                    XOR EAX,EAX
00e94ddd  0f1f00                  NOP dword ptr [RAX]
00e94de0  e89b465cff              CALL 0x00459480
00e94de5  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94ded  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e94df5  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e94dfd  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00e94e05  4c8bac2488010000        MOV R13,qword ptr [RSP + 0x188]
00e94e0d  4c8d3dec790f00          LEA R15,[0xf8c800]
00e94e14  4889d9                  MOV RCX,RBX
00e94e17  4889c3                  MOV RBX,RAX
00e94e1a  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e94e22  e955ffffff              JMP 0x00e94d7c
00e94e27  4c8d3dd2790f00          LEA R15,[0xf8c800]
00e94e2e  e949ffffff              JMP 0x00e94d7c
00e94e33  81ffa495a138            CMP EDI,0x38a195a4
00e94e39  7564                    JNZ 0x00e94e9f
00e94e3b  4c8d3dbe790f00          LEA R15,[0xf8c800]
00e94e42  4c39fe                  CMP RSI,R15
00e94e45  0f8531ffffff            JNZ 0x00e94d7c
00e94e4b  48898c2480000000        MOV qword ptr [RSP + 0x80],RCX
00e94e53  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e94e5b  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e94e63  488d7fe0                LEA RDI,[RDI + -0x20]
00e94e67  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e94e6c  488d6c24f0              LEA RBP,[RSP + -0x10]
00e94e71  e815f55dff              CALL 0x0047438b
00e94e76  488b6d00                MOV RBP,qword ptr [RBP]
00e94e7a  4c89f8                  MOV RAX,R15
00e94e7d  4c89c3                  MOV RBX,R8
00e94e80  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e94e88  e833f357ff              CALL 0x004141c0
00e94e8d  488b842480000000        MOV RAX,qword ptr [RSP + 0x80]
00e94e95  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e94e9d  eb56                    JMP 0x00e94ef5
00e94e9f  4c8d3d5a790f00          LEA R15,[0xf8c800]
00e94ea6  e9d1feffff              JMP 0x00e94d7c
00e94eab  4c8d3d4e790f00          LEA R15,[0xf8c800]
00e94eb2  e9c5feffff              JMP 0x00e94d7c
00e94eb7  4989cd                  MOV R13,RCX
00e94eba  4989db                  MOV R11,RBX
00e94ebd  0f1f00                  NOP dword ptr [RAX]
00e94ec0  e925feffff              JMP 0x00e94cea
00e94ec5  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e94ecd  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e94ed5  488d842450020000        LEA RAX,[RSP + 0x250]
00e94edd  0f1f00                  NOP dword ptr [RAX]
00e94ee0  e87bf557ff              CALL 0x00414460
00e94ee5  488b8424b0000000        MOV RAX,qword ptr [RSP + 0xb0]
00e94eed  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e94ef5  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e94efe  6690                    NOP
00e94f00  7465                    JZ 0x00e94f67
00e94f02  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e94f0a  4c8b02                  MOV R8,qword ptr [RDX]
00e94f0d  4d85c0                  TEST R8,R8
00e94f10  744a                    JZ 0x00e94f5c
00e94f12  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e94f1a  752e                    JNZ 0x00e94f4a
00e94f1c  4c8d0d9d550a00          LEA R9,[0xf3a4c0]
00e94f23  4d39c8                  CMP R8,R9
00e94f26  7529                    JNZ 0x00e94f51
00e94f28  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e94f2c  488b3a                  MOV RDI,qword ptr [RDX]
00e94f2f  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e94f33  4889cb                  MOV RBX,RCX
00e94f36  4889c1                  MOV RCX,RAX
00e94f39  31c0                    XOR EAX,EAX
00e94f3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e94f40  e83b455cff              CALL 0x00459480
00e94f45  e97bffffff              JMP 0x00e94ec5
00e94f4a  4c8d0d6f550a00          LEA R9,[0xf3a4c0]
00e94f51  4889c3                  MOV RBX,RAX
00e94f54  4889c8                  MOV RAX,RCX
00e94f57  e969ffffff              JMP 0x00e94ec5
00e94f5c  4889c3                  MOV RBX,RAX
00e94f5f  4889c8                  MOV RAX,RCX
00e94f62  e95effffff              JMP 0x00e94ec5
00e94f67  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e94f6f  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e94f77  4c8b9c24c0000000        MOV R11,qword ptr [RSP + 0xc0]
00e94f7f  4c8ba424c8000000        MOV R12,qword ptr [RSP + 0xc8]
00e94f87  4c8bac2488010000        MOV R13,qword ptr [RSP + 0x188]
00e94f8f  4c8d3d6a780f00          LEA R15,[0xf8c800]
00e94f96  4889cb                  MOV RBX,RCX
00e94f99  4889c1                  MOV RCX,RAX
00e94f9c  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e94fa4  e9d3fdffff              JMP 0x00e94d7c
00e94fa9  4889c1                  MOV RCX,RAX
00e94fac  4c89d0                  MOV RAX,R10
00e94faf  e8acf05dff              CALL 0x00474060
00e94fb4  4983c210                ADD R10,0x10
00e94fb8  48ffc6                  INC RSI
00e94fbb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e94fc0  4c39c6                  CMP RSI,R8
00e94fc3  0f8d48010000            JGE 0x00e95111
00e94fc9  4d8b22                  MOV R12,qword ptr [R10]
00e94fcc  4d85e4                  TEST R12,R12
00e94fcf  0f8430010000            JZ 0x00e95105
00e94fd5  4c89942488010000        MOV qword ptr [RSP + 0x188],R10
00e94fdd  4889b424c8000000        MOV qword ptr [RSP + 0xc8],RSI
00e94fe5  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e94fea  4d8b7a08                MOV R15,qword ptr [R10 + 0x8]
00e94fee  4181fdb8cd7807          CMP R13D,0x778cdb8
00e94ff5  0f8585000000            JNZ 0x00e95080
00e94ffb  4c8d2dbe540a00          LEA R13,[0xf3a4c0]
00e95002  4d39ec                  CMP R12,R13
00e95005  7565                    JNZ 0x00e9506c
00e95007  498b17                  MOV RDX,qword ptr [R15]
00e9500a  498b7708                MOV RSI,qword ptr [R15 + 0x8]
00e9500e  31c0                    XOR EAX,EAX
00e95010  4c89db                  MOV RBX,R11
00e95013  4889f9                  MOV RCX,RDI
00e95016  4889d7                  MOV RDI,RDX
00e95019  e862445cff              CALL 0x00459480
00e9501e  0fb64c244e              MOVZX ECX,byte ptr [RSP + 0x4e]
00e95023  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e9502b  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e95033  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e9503b  4c8d0d9e4f0900          LEA R9,[0xf29fe0]
00e95042  4c8b942488010000        MOV R10,qword ptr [RSP + 0x188]
00e9504a  4c8d2daf770f00          LEA R13,[0xf8c800]
00e95051  4889df                  MOV RDI,RBX
00e95054  4989c3                  MOV R11,RAX
00e95057  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e9505f  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e95067  e948ffffff              JMP 0x00e94fb4
00e9506c  4c8d2d8d770f00          LEA R13,[0xf8c800]
00e95073  e93cffffff              JMP 0x00e94fb4
00e95080  4181fda495a138          CMP R13D,0x38a195a4
00e95087  756f                    JNZ 0x00e950f8
00e95089  4c8d2d70770f00          LEA R13,[0xf8c800]
00e95090  4d39ec                  CMP R12,R13
00e95093  0f851bffffff            JNZ 0x00e94fb4
00e95099  4889bc2488000000        MOV qword ptr [RSP + 0x88],RDI
00e950a1  4c899c2428010000        MOV qword ptr [RSP + 0x128],R11
00e950a9  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e950b1  488d7fe0                LEA RDI,[RDI + -0x20]
00e950b5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e950be  6690                    NOP
00e950c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e950c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e950ca  e8bcf25dff              CALL 0x0047438b
00e950cf  488b6d00                MOV RBP,qword ptr [RBP]
00e950d3  4c89e8                  MOV RAX,R13
00e950d6  4c89fb                  MOV RBX,R15
00e950d9  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e950e1  e8daf057ff              CALL 0x004141c0
00e950e6  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e950ee  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e950f6  eb51                    JMP 0x00e95149
00e950f8  4c8d2d01770f00          LEA R13,[0xf8c800]
00e950ff  90                      NOP
00e95100  e9affeffff              JMP 0x00e94fb4
00e95105  4c8d2df4760f00          LEA R13,[0xf8c800]
00e9510c  e9a3feffff              JMP 0x00e94fb4
00e95111  4989f9                  MOV R9,RDI
00e95114  4d89d8                  MOV R8,R11
00e95117  e9ccfaffff              JMP 0x00e94be8
00e9511c  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e95124  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e9512c  488d842450020000        LEA RAX,[RSP + 0x250]
00e95134  e827f357ff              CALL 0x00414460
00e95139  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e95141  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e95149  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e95152  745e                    JZ 0x00e951b2
00e95154  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e9515c  4c8b02                  MOV R8,qword ptr [RDX]
00e9515f  90                      NOP
00e95160  4d85c0                  TEST R8,R8
00e95163  7442                    JZ 0x00e951a7
00e95165  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9516d  7526                    JNZ 0x00e95195
00e9516f  4c8d0d4a530a00          LEA R9,[0xf3a4c0]
00e95176  4d39c8                  CMP R8,R9
00e95179  7521                    JNZ 0x00e9519c
00e9517b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9517f  488b3a                  MOV RDI,qword ptr [RDX]
00e95182  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e95186  4889cb                  MOV RBX,RCX
00e95189  4889c1                  MOV RCX,RAX
00e9518c  31c0                    XOR EAX,EAX
00e9518e  e8ed425cff              CALL 0x00459480
00e95193  eb87                    JMP 0x00e9511c
00e95195  4c8d0d24530a00          LEA R9,[0xf3a4c0]
00e9519c  4889c3                  MOV RBX,RAX
00e9519f  4889c8                  MOV RAX,RCX
00e951a2  e975ffffff              JMP 0x00e9511c
00e951a7  4889c3                  MOV RBX,RAX
00e951aa  4889c8                  MOV RAX,RCX
00e951ad  e96affffff              JMP 0x00e9511c
00e951b2  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e951ba  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e951c2  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e951ca  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e951d2  4c8d0d074e0900          LEA R9,[0xf29fe0]
00e951d9  4c8b942488010000        MOV R10,qword ptr [RSP + 0x188]
00e951e1  4c8d2d18760f00          LEA R13,[0xf8c800]
00e951e8  4889c7                  MOV RDI,RAX
00e951eb  4989cb                  MOV R11,RCX
00e951ee  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e951f6  0fb64c244e              MOVZX ECX,byte ptr [RSP + 0x4e]
00e951fb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e95200  e9affdffff              JMP 0x00e94fb4
00e95205  4c89c0                  MOV RAX,R8
00e95208  4c89cb                  MOV RBX,R9
00e9520b  488d0d465d2600          LEA RCX,[0x10faf58]
00e95212  bf0d000000              MOV EDI,0xd
00e95217  e8e4ff67ff              CALL 0x00515200
00e9521c  0f1f4000                NOP dword ptr [RAX]
00e95220  4885c0                  TEST RAX,RAX
00e95223  0f8ca8000000            JL 0x00e952d1
00e95229  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e95231  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e95236  0f8677030000            JBE 0x00e955b3
00e9523c  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e95244  4c8b5210                MOV R10,qword ptr [RDX + 0x10]
00e95248  4d8b5a10                MOV R11,qword ptr [R10 + 0x10]
00e9524c  4d85db                  TEST R11,R11
00e9524f  7471                    JZ 0x00e952c2
00e95251  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e95255  4d8b5218                MOV R10,qword ptr [R10 + 0x18]
00e95259  0f1f8000000000          NOP dword ptr [RAX]
00e95260  4181fcb8cd7807          CMP R12D,0x778cdb8
00e95267  7439                    JZ 0x00e952a2
00e95269  4181fc76de990d          CMP R12D,0xd99de76
00e95270  7526                    JNZ 0x00e95298
00e95272  4c8d25674d0900          LEA R12,[0xf29fe0]
00e95279  4d39e3                  CMP R11,R12
00e9527c  754b                    JNZ 0x00e952c9
00e9527e  4d8b1a                  MOV R11,qword ptr [R10]
00e95281  4d8b5208                MOV R10,qword ptr [R10 + 0x8]
00e95285  4c899424c8000000        MOV qword ptr [RSP + 0xc8],R10
00e9528d  31c9                    XOR ECX,ECX
00e9528f  31db                    XOR EBX,EBX
00e95291  31f6                    XOR ESI,ESI
00e95293  e9f6000000              JMP 0x00e9538e
00e95298  4c8d25414d0900          LEA R12,[0xf29fe0]
00e9529f  90                      NOP
00e952a0  eb27                    JMP 0x00e952c9
00e952a2  4c8d2517520a00          LEA R12,[0xf3a4c0]
00e952a9  4d39e3                  CMP R11,R12
00e952ac  7509                    JNZ 0x00e952b7
00e952ae  4d8b5a08                MOV R11,qword ptr [R10 + 0x8]
00e952b2  4d8b12                  MOV R10,qword ptr [R10]
00e952b5  eb3a                    JMP 0x00e952f1
00e952b7  4c8d25224d0900          LEA R12,[0xf29fe0]
00e952be  6690                    NOP
00e952c0  eb07                    JMP 0x00e952c9
00e952c2  4c8d25174d0900          LEA R12,[0xf29fe0]
00e952c9  4531db                  XOR R11D,R11D
00e952cc  4531d2                  XOR R10D,R10D
00e952cf  eb20                    JMP 0x00e952f1
00e952d1  0f9dc1                  SETGE CL
00e952d4  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e952dc  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e952e4  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e952ec  e9c4f1ffff              JMP 0x00e944b5
00e952f1  4c89d0                  MOV RAX,R10
00e952f4  4c89db                  MOV RBX,R11
00e952f7  488d0d5a5c2600          LEA RCX,[0x10faf58]
00e952fe  bf0d000000              MOV EDI,0xd
00e95303  488bb42408010000        MOV RSI,qword ptr [RSP + 0x108]
00e9530b  4c8b442468              MOV R8,qword ptr [RSP + 0x68]
00e95310  49c7c1ffffffff          MOV R9,-0x1
00e95317  e864f667ff              CALL 0x00514980
00e9531c  0f1f4000                NOP dword ptr [RAX]
00e95320  e8fba957ff              CALL 0x0040fd20
00e95325  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e9532d  48837a1800              CMP qword ptr [RDX + 0x18],0x0
00e95332  7649                    JBE 0x00e9537d
00e95334  4c8b4210                MOV R8,qword ptr [RDX + 0x10]
00e95338  4c8d0d81510a00          LEA R9,[0xf3a4c0]
00e9533f  4d894810                MOV qword ptr [R8 + 0x10],R9
00e95343  833d9642400100          CMP dword ptr [0x022995e0],0x0
00e9534a  750d                    JNZ 0x00e95359
00e9534c  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e95354  4d85d2                  TEST R10,R10
00e95357  eb1b                    JMP 0x00e95374
00e95359  e862e95dff              CALL 0x00473cc0
00e9535e  498903                  MOV qword ptr [R11],RAX
00e95361  4d8b5018                MOV R10,qword ptr [R8 + 0x18]
00e95365  4d895308                MOV qword ptr [R11 + 0x8],R10
00e95369  4c8b9424e0000000        MOV R10,qword ptr [RSP + 0xe0]
00e95371  4d85d2                  TEST R10,R10
00e95374  49894018                MOV qword ptr [R8 + 0x18],RAX
00e95378  e954ffffff              JMP 0x00e952d1
00e9537d  31c0                    XOR EAX,EAX
00e9537f  4889c1                  MOV RCX,RAX
00e95382  e8d9ec5dff              CALL 0x00474060
00e95387  4983c310                ADD R11,0x10
00e9538b  48ffc1                  INC RCX
00e9538e  4c39d1                  CMP RCX,R10
00e95391  0f8d3a010000            JGE 0x00e954d1
00e95397  4d8b2b                  MOV R13,qword ptr [R11]
00e9539a  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e953a0  4d85ed                  TEST R13,R13
00e953a3  0f841c010000            JZ 0x00e954c5
00e953a9  4c899c2488010000        MOV qword ptr [RSP + 0x188],R11
00e953b1  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e953b9  458b7d10                MOV R15D,dword ptr [R13 + 0x10]
00e953bd  498b7b08                MOV RDI,qword ptr [R11 + 0x8]
00e953c1  4181ffb8cd7807          CMP R15D,0x778cdb8
00e953c8  7576                    JNZ 0x00e95440
00e953ca  4c8d3def500a00          LEA R15,[0xf3a4c0]
00e953d1  4d39fd                  CMP R13,R15
00e953d4  7558                    JNZ 0x00e9542e
00e953d6  488b17                  MOV RDX,qword ptr [RDI]
00e953d9  4c8b4708                MOV R8,qword ptr [RDI + 0x8]
00e953dd  31c0                    XOR EAX,EAX
00e953df  4889d9                  MOV RCX,RBX
00e953e2  4889d7                  MOV RDI,RDX
00e953e5  4889f3                  MOV RBX,RSI
00e953e8  4c89c6                  MOV RSI,R8
00e953eb  e890405cff              CALL 0x00459480
00e953f0  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e953f8  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e95400  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00e95408  4c8b9c2488010000        MOV R11,qword ptr [RSP + 0x188]
00e95410  4c8d25c94b0900          LEA R12,[0xf29fe0]
00e95417  4c8d3de2730f00          LEA R15,[0xf8c800]
00e9541e  4889c6                  MOV RSI,RAX
00e95421  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e95429  e959ffffff              JMP 0x00e95387
00e9542e  4c8d3dcb730f00          LEA R15,[0xf8c800]
00e95435  e94dffffff              JMP 0x00e95387
00e95440  4181ffa495a138          CMP R15D,0x38a195a4
00e95447  756f                    JNZ 0x00e954b8
00e95449  4c8d3db0730f00          LEA R15,[0xf8c800]
00e95450  4d39fd                  CMP R13,R15
00e95453  0f852effffff            JNZ 0x00e95387
00e95459  48899c2490000000        MOV qword ptr [RSP + 0x90],RBX
00e95461  4889b42430010000        MOV qword ptr [RSP + 0x130],RSI
00e95469  4889f8                  MOV RAX,RDI
00e9546c  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e95474  488d7fe0                LEA RDI,[RDI + -0x20]
00e95478  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e95480  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95485  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9548a  e8fcee5dff              CALL 0x0047438b
00e9548f  488b6d00                MOV RBP,qword ptr [RBP]
00e95493  4889c3                  MOV RBX,RAX
00e95496  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e9549e  4c89f8                  MOV RAX,R15
00e954a1  e81aed57ff              CALL 0x004141c0
00e954a6  488b842490000000        MOV RAX,qword ptr [RSP + 0x90]
00e954ae  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e954b6  eb51                    JMP 0x00e95509
00e954b8  4c8d3d41730f00          LEA R15,[0xf8c800]
00e954bf  90                      NOP
00e954c0  e9c2feffff              JMP 0x00e95387
00e954c5  4c8d3d34730f00          LEA R15,[0xf8c800]
00e954cc  e9b6feffff              JMP 0x00e95387
00e954d1  4989db                  MOV R11,RBX
00e954d4  4989f2                  MOV R10,RSI
00e954d7  e915feffff              JMP 0x00e952f1
00e954dc  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e954e4  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e954ec  488d842450020000        LEA RAX,[RSP + 0x250]
00e954f4  e867ef57ff              CALL 0x00414460
00e954f9  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e95501  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e95509  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e95512  745e                    JZ 0x00e95572
00e95514  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e9551c  4c8b02                  MOV R8,qword ptr [RDX]
00e9551f  90                      NOP
00e95520  4d85c0                  TEST R8,R8
00e95523  7442                    JZ 0x00e95567
00e95525  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9552d  7526                    JNZ 0x00e95555
00e9552f  4c8d0d8a4f0a00          LEA R9,[0xf3a4c0]
00e95536  4d39c8                  CMP R8,R9
00e95539  7521                    JNZ 0x00e9555c
00e9553b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9553f  488b3a                  MOV RDI,qword ptr [RDX]
00e95542  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e95546  4889cb                  MOV RBX,RCX
00e95549  4889c1                  MOV RCX,RAX
00e9554c  31c0                    XOR EAX,EAX
00e9554e  e82d3f5cff              CALL 0x00459480
00e95553  eb87                    JMP 0x00e954dc
00e95555  4c8d0d644f0a00          LEA R9,[0xf3a4c0]
00e9555c  4889c3                  MOV RBX,RAX
00e9555f  4889c8                  MOV RAX,RCX
00e95562  e975ffffff              JMP 0x00e954dc
00e95567  4889c3                  MOV RBX,RAX
00e9556a  4889c8                  MOV RAX,RCX
00e9556d  e96affffff              JMP 0x00e954dc
00e95572  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e9557a  4c8b9424c8000000        MOV R10,qword ptr [RSP + 0xc8]
00e95582  4c8b9c2488010000        MOV R11,qword ptr [RSP + 0x188]
00e9558a  4c8d254f4a0900          LEA R12,[0xf29fe0]
00e95591  4c8d3d68720f00          LEA R15,[0xf8c800]
00e95598  4889c3                  MOV RBX,RAX
00e9559b  4889ce                  MOV RSI,RCX
00e9559e  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e955a6  488b8c24c0000000        MOV RCX,qword ptr [RSP + 0xc0]
00e955ae  e9d4fdffff              JMP 0x00e95387
00e955b3  31c0                    XOR EAX,EAX
00e955b5  4889c1                  MOV RCX,RAX
00e955b8  e8a3ea5dff              CALL 0x00474060
00e955bd  4983c110                ADD R9,0x10
00e955c1  48ffc1                  INC RCX
00e955c4  4c39c1                  CMP RCX,R8
00e955c7  0f8d44010000            JGE 0x00e95711
00e955cd  4d8b19                  MOV R11,qword ptr [R9]
00e955d0  4d85db                  TEST R11,R11
00e955d3  0f842c010000            JZ 0x00e95705
00e955d9  4c898c2488010000        MOV qword ptr [RSP + 0x188],R9
00e955e1  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e955e9  458b6310                MOV R12D,dword ptr [R11 + 0x10]
00e955ed  4d8b6908                MOV R13,qword ptr [R9 + 0x8]
00e955f1  4181fcb8cd7807          CMP R12D,0x778cdb8
00e955f8  0f8582000000            JNZ 0x00e95680
00e955fe  4c8d25bb4e0a00          LEA R12,[0xf3a4c0]
00e95605  4d39e3                  CMP R11,R12
00e95608  7564                    JNZ 0x00e9566e
00e9560a  498b5500                MOV RDX,qword ptr [R13]
00e9560e  4d8b4508                MOV R8,qword ptr [R13 + 0x8]
00e95612  31c0                    XOR EAX,EAX
00e95614  4889fb                  MOV RBX,RDI
00e95617  4889f1                  MOV RCX,RSI
00e9561a  4889d7                  MOV RDI,RDX
00e9561d  4c89c6                  MOV RSI,R8
00e95620  e85b3e5cff              CALL 0x00459480
00e95625  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9562d  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e95635  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e9563d  4c8b8c2488010000        MOV R9,qword ptr [RSP + 0x188]
00e95645  4c8d1594490900          LEA R10,[0xf29fe0]
00e9564c  4c8d25ad710f00          LEA R12,[0xf8c800]
00e95653  4889de                  MOV RSI,RBX
00e95656  4889c7                  MOV RDI,RAX
00e95659  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e95661  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e95669  e94fffffff              JMP 0x00e955bd
00e9566e  4c8d258b710f00          LEA R12,[0xf8c800]
00e95675  e943ffffff              JMP 0x00e955bd
00e95680  4181fca495a138          CMP R12D,0x38a195a4
00e95687  756f                    JNZ 0x00e956f8
00e95689  4c8d2570710f00          LEA R12,[0xf8c800]
00e95690  4d39e3                  CMP R11,R12
00e95693  0f8524ffffff            JNZ 0x00e955bd
00e95699  4889b42498000000        MOV qword ptr [RSP + 0x98],RSI
00e956a1  4889bc2438010000        MOV qword ptr [RSP + 0x138],RDI
00e956a9  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e956b1  488d7fe0                LEA RDI,[RDI + -0x20]
00e956b5  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e956be  6690                    NOP
00e956c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e956c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e956ca  e8bcec5dff              CALL 0x0047438b
00e956cf  488b6d00                MOV RBP,qword ptr [RBP]
00e956d3  4c89e0                  MOV RAX,R12
00e956d6  4c89eb                  MOV RBX,R13
00e956d9  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e956e1  e8daea57ff              CALL 0x004141c0
00e956e6  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e956ee  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e956f6  eb51                    JMP 0x00e95749
00e956f8  4c8d2501710f00          LEA R12,[0xf8c800]
00e956ff  90                      NOP
00e95700  e9b8feffff              JMP 0x00e955bd
00e95705  4c8d25f4700f00          LEA R12,[0xf8c800]
00e9570c  e9acfeffff              JMP 0x00e955bd
00e95711  4989f1                  MOV R9,RSI
00e95714  4989f8                  MOV R8,RDI
00e95717  e9e9faffff              JMP 0x00e95205
00e9571c  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e95724  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e9572c  488d842450020000        LEA RAX,[RSP + 0x250]
00e95734  e827ed57ff              CALL 0x00414460
00e95739  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e95741  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e95749  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e95752  745e                    JZ 0x00e957b2
00e95754  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e9575c  4c8b02                  MOV R8,qword ptr [RDX]
00e9575f  90                      NOP
00e95760  4d85c0                  TEST R8,R8
00e95763  7442                    JZ 0x00e957a7
00e95765  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e9576d  7526                    JNZ 0x00e95795
00e9576f  4c8d0d4a4d0a00          LEA R9,[0xf3a4c0]
00e95776  4d39c8                  CMP R8,R9
00e95779  7521                    JNZ 0x00e9579c
00e9577b  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e9577f  488b3a                  MOV RDI,qword ptr [RDX]
00e95782  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e95786  4889cb                  MOV RBX,RCX
00e95789  4889c1                  MOV RCX,RAX
00e9578c  31c0                    XOR EAX,EAX
00e9578e  e8ed3c5cff              CALL 0x00459480
00e95793  eb87                    JMP 0x00e9571c
00e95795  4c8d0d244d0a00          LEA R9,[0xf3a4c0]
00e9579c  4889c3                  MOV RBX,RAX
00e9579f  4889c8                  MOV RAX,RCX
00e957a2  e975ffffff              JMP 0x00e9571c
00e957a7  4889c3                  MOV RBX,RAX
00e957aa  4889c8                  MOV RAX,RCX
00e957ad  e96affffff              JMP 0x00e9571c
00e957b2  488b9424b0010000        MOV RDX,qword ptr [RSP + 0x1b0]
00e957ba  488b9c24a8000000        MOV RBX,qword ptr [RSP + 0xa8]
00e957c2  4c8b8424e0000000        MOV R8,qword ptr [RSP + 0xe0]
00e957ca  4c8b8c2488010000        MOV R9,qword ptr [RSP + 0x188]
00e957d2  4c8d1507480900          LEA R10,[0xf29fe0]
00e957d9  4c8d2520700f00          LEA R12,[0xf8c800]
00e957e0  4889c6                  MOV RSI,RAX
00e957e3  4889cf                  MOV RDI,RCX
00e957e6  488b842448010000        MOV RAX,qword ptr [RSP + 0x148]
00e957ee  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e957f6  e9c2fdffff              JMP 0x00e955bd
00e957fb  4889c8                  MOV RAX,RCX
00e957fe  b907000000              MOV ECX,0x7
00e95803  e858e85dff              CALL 0x00474060
00e95808  4989c9                  MOV R9,RCX
00e9580b  4989d2                  MOV R10,RDX
00e9580e  e9e2e1ffff              JMP 0x00e939f5
00e95813  4c89d9                  MOV RCX,R11
00e95816  4c89ca                  MOV RDX,R9
00e95819  ebed                    JMP 0x00e95808
00e9581b  4983c310                ADD R11,0x10
00e9581f  48ffc1                  INC RCX
00e95822  4c39c9                  CMP RCX,R9
00e95825  0f8d26010000            JGE 0x00e95951
00e9582b  4d8b23                  MOV R12,qword ptr [R11]
00e9582e  4d85e4                  TEST R12,R12
00e95831  0f840e010000            JZ 0x00e95945
00e95837  4c899c2488010000        MOV qword ptr [RSP + 0x188],R11
00e9583f  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e95847  458b6c2410              MOV R13D,dword ptr [R12 + 0x10]
00e9584c  4d8b7b08                MOV R15,qword ptr [R11 + 0x8]
00e95850  4181fdb8cd7807          CMP R13D,0x778cdb8
00e95857  756c                    JNZ 0x00e958c5
00e95859  4c8d2d604c0a00          LEA R13,[0xf3a4c0]
00e95860  4d39ec                  CMP R12,R13
00e95863  7552                    JNZ 0x00e958b7
00e95865  498b3f                  MOV RDI,qword ptr [R15]
00e95868  498b7708                MOV RSI,qword ptr [R15 + 0x8]
00e9586c  31c0                    XOR EAX,EAX
00e9586e  4889d1                  MOV RCX,RDX
00e95871  e80a3c5cff              CALL 0x00459480
00e95876  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e9587e  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e95886  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00e9588e  4c8d154b470900          LEA R10,[0xf29fe0]
00e95895  4c8b9c2488010000        MOV R11,qword ptr [RSP + 0x188]
00e9589d  4c8d2d5c6f0f00          LEA R13,[0xf8c800]
00e958a4  4889da                  MOV RDX,RBX
00e958a7  4889c3                  MOV RBX,RAX
00e958aa  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e958b2  e964ffffff              JMP 0x00e9581b
00e958b7  4c8d2d426f0f00          LEA R13,[0xf8c800]
00e958be  6690                    NOP
00e958c0  e956ffffff              JMP 0x00e9581b
00e958c5  4181fda495a138          CMP R13D,0x38a195a4
00e958cc  756a                    JNZ 0x00e95938
00e958ce  4c8d2d2b6f0f00          LEA R13,[0xf8c800]
00e958d5  4d39ec                  CMP R12,R13
00e958d8  0f853dffffff            JNZ 0x00e9581b
00e958de  48899424a0000000        MOV qword ptr [RSP + 0xa0],RDX
00e958e6  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e958ee  488dbc2450020000        LEA RDI,[RSP + 0x250]
00e958f6  488d7fe0                LEA RDI,[RDI + -0x20]
00e958fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e95900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e95905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9590a  e87cea5dff              CALL 0x0047438b
00e9590f  488b6d00                MOV RBP,qword ptr [RBP]
00e95913  4c89e8                  MOV RAX,R13
00e95916  4c89fb                  MOV RBX,R15
00e95919  488d8c2450020000        LEA RCX,[RSP + 0x250]
00e95921  e89ae857ff              CALL 0x004141c0
00e95926  488b8424a0000000        MOV RAX,qword ptr [RSP + 0xa0]
00e9592e  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e95936  eb5d                    JMP 0x00e95995
00e95938  4c8d2dc16e0f00          LEA R13,[0xf8c800]
00e9593f  90                      NOP
00e95940  e9d6feffff              JMP 0x00e9581b
00e95945  4c8d2db46e0f00          LEA R13,[0xf8c800]
00e9594c  e9cafeffff              JMP 0x00e9581b
00e95951  4c8d15684b0a00          LEA R10,[0xf3a4c0]
00e95958  4989d3                  MOV R11,RDX
00e9595b  4989d9                  MOV R9,RBX
00e9595e  6690                    NOP
00e95960  e9aefeffff              JMP 0x00e95813
00e95965  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e9596d  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e95975  488d842450020000        LEA RAX,[RSP + 0x250]
00e9597d  0f1f00                  NOP dword ptr [RAX]
00e95980  e8dbea57ff              CALL 0x00414460
00e95985  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e9598d  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e95995  4883bc245002000000      CMP qword ptr [RSP + 0x250],0x0
00e9599e  6690                    NOP
00e959a0  7465                    JZ 0x00e95a07
00e959a2  488b942458020000        MOV RDX,qword ptr [RSP + 0x258]
00e959aa  4c8b02                  MOV R8,qword ptr [RDX]
00e959ad  4d85c0                  TEST R8,R8
00e959b0  744a                    JZ 0x00e959fc
00e959b2  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e959ba  752e                    JNZ 0x00e959ea
00e959bc  4c8d0dfd4a0a00          LEA R9,[0xf3a4c0]
00e959c3  4d39c8                  CMP R8,R9
00e959c6  7529                    JNZ 0x00e959f1
00e959c8  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e959cc  488b3a                  MOV RDI,qword ptr [RDX]
00e959cf  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e959d3  4889cb                  MOV RBX,RCX
00e959d6  4889c1                  MOV RCX,RAX
00e959d9  31c0                    XOR EAX,EAX
00e959db  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e959e0  e89b3a5cff              CALL 0x00459480
00e959e5  e97bffffff              JMP 0x00e95965
00e959ea  4c8d0dcf4a0a00          LEA R9,[0xf3a4c0]
00e959f1  4889c3                  MOV RBX,RAX
00e959f4  4889c8                  MOV RAX,RCX
00e959f7  e969ffffff              JMP 0x00e95965
00e959fc  4889c3                  MOV RBX,RAX
00e959ff  4889c8                  MOV RAX,RCX
00e95a02  e95effffff              JMP 0x00e95965
00e95a07  4c8b8424f8000000        MOV R8,qword ptr [RSP + 0xf8]
00e95a0f  4c8b8c24e0000000        MOV R9,qword ptr [RSP + 0xe0]
00e95a17  4c8d15c2450900          LEA R10,[0xf29fe0]
00e95a1e  4c8b9c2488010000        MOV R11,qword ptr [RSP + 0x188]
00e95a26  4c8d2dd36d0f00          LEA R13,[0xf8c800]
00e95a2d  4889c2                  MOV RDX,RAX
00e95a30  4889cb                  MOV RBX,RCX
00e95a33  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e95a3b  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e95a43  e9d3fdffff              JMP 0x00e9581b
00e95a48  4889d8                  MOV RAX,RBX
00e95a4b  e810e65dff              CALL 0x00474060
00e95a74  48898424b8020000        MOV qword ptr [RSP + 0x2b8],RAX
00e95a7c  48899c24c0020000        MOV qword ptr [RSP + 0x2c0],RBX
00e95a84  48898c24c8020000        MOV qword ptr [RSP + 0x2c8],RCX
00e95a8c  e84fc35dff              CALL 0x00471de0
00e95a91  488b8424b8020000        MOV RAX,qword ptr [RSP + 0x2b8]
00e95a99  488b9c24c0020000        MOV RBX,qword ptr [RSP + 0x2c0]
00e95aa1  488b8c24c8020000        MOV RCX,qword ptr [RSP + 0x2c8]
00e95aa9  e952daffff              JMP 0x00e93500
