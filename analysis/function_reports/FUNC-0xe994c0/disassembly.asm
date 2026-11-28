// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultByRagModeration
// function_id: FUNC-0xe994c0
// entry: 0xe994c0  body_end(excl): 0xe99c91
// instructions: 370

00e994c0  4c8da42480feffff        LEA R12,[RSP + -0x180]
00e994c8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e994cc  0f8621070000            JBE 0x00e99bf3
00e994d2  55                      PUSH RBP
00e994d3  4889e5                  MOV RBP,RSP
00e994d6  4881ecf8010000          SUB RSP,0x1f8
00e994dd  4889bc2478030000        MOV qword ptr [RSP + 0x378],RDI
00e994e5  4c898c2490030000        MOV qword ptr [RSP + 0x390],R9
00e994ed  48898c2470030000        MOV qword ptr [RSP + 0x370],RCX
00e994f5  48899c2468030000        MOV qword ptr [RSP + 0x368],RBX
00e994fd  488b942420020000        MOV RDX,qword ptr [RSP + 0x220]
00e99505  4885d2                  TEST RDX,RDX
00e99508  0f8405010000            JZ 0x00e99613
00e9950e  4c8ba42418020000        MOV R12,qword ptr [RSP + 0x218]
00e99516  486bd270                IMUL RDX,RDX,0x70
00e9951a  4e8b6c2298              MOV R13,qword ptr [RDX + R12*0x1 + -0x68]
00e9951f  4e8b7c2290              MOV R15,qword ptr [RDX + R12*0x1 + -0x70]
00e99524  4983fd04                CMP R13,0x4
00e99528  0f85de000000            JNZ 0x00e9960c
00e9952e  41813f75736572          CMP dword ptr [R15],0x72657375
00e99535  0f85ca000000            JNZ 0x00e99605
00e9953b  4e8b6c22a0              MOV R13,qword ptr [RDX + R12*0x1 + -0x60]
00e99540  4a8b5422a8              MOV RDX,qword ptr [RDX + R12*0x1 + -0x58]
00e99545  4d85ed                  TEST R13,R13
00e99548  0f84a3000000            JZ 0x00e995f1
00e9954e  458b6510                MOV R12D,dword ptr [R13 + 0x10]
00e99552  4181fcb8cd7807          CMP R12D,0x778cdb8
00e99559  747e                    JZ 0x00e995d9
00e9955b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e99560  4181fc76de990d          CMP R12D,0xd99de76
00e99567  0f8584000000            JNZ 0x00e995f1
00e9956d  4c8d256c0a0900          LEA R12,[0xf29fe0]
00e99574  4d39e5                  CMP R13,R12
00e99577  7578                    JNZ 0x00e995f1
00e99579  4889842460030000        MOV qword ptr [RSP + 0x360],RAX
00e99581  4889bc2478030000        MOV qword ptr [RSP + 0x378],RDI
00e99589  4c899c24a0030000        MOV qword ptr [RSP + 0x3a0],R11
00e99591  4c89942498030000        MOV qword ptr [RSP + 0x398],R10
00e99599  4c89842488030000        MOV qword ptr [RSP + 0x388],R8
00e995a1  4c898c2490030000        MOV qword ptr [RSP + 0x390],R9
00e995a9  4889b42480030000        MOV qword ptr [RSP + 0x380],RSI
00e995b1  4c8b22                  MOV R12,qword ptr [RDX]
00e995b4  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e995b8  48899424d0000000        MOV qword ptr [RSP + 0xd0],RDX
00e995c0  4531ed                  XOR R13D,R13D
00e995c3  4531ff                  XOR R15D,R15D
00e995c6  4531ed                  XOR R13D,R13D
00e995c9  4c89ac24e0000000        MOV qword ptr [RSP + 0xe0],R13
00e995d1  4531ed                  XOR R13D,R13D
00e995d4  e990030000              JMP 0x00e99969
00e995d9  4c8d25e00e0a00          LEA R12,[0xf3a4c0]
00e995e0  4d39e5                  CMP R13,R12
00e995e3  750c                    JNZ 0x00e995f1
00e995e5  4c8b6a08                MOV R13,qword ptr [RDX + 0x8]
00e995e9  488b12                  MOV RDX,qword ptr [RDX]
00e995ec  e956030000              JMP 0x00e99947
00e995f1  4c8d25c80e0a00          LEA R12,[0xf3a4c0]
00e995f8  4531ed                  XOR R13D,R13D
00e995fb  31d2                    XOR EDX,EDX
00e995fd  0f1f00                  NOP dword ptr [RAX]
00e99600  e942030000              JMP 0x00e99947
00e99605  31d2                    XOR EDX,EDX
00e99607  4531e4                  XOR R12D,R12D
00e9960a  eb14                    JMP 0x00e99620
00e9960c  31d2                    XOR EDX,EDX
00e9960e  4531e4                  XOR R12D,R12D
00e99611  eb0d                    JMP 0x00e99620
00e99613  31d2                    XOR EDX,EDX
00e99615  4531e4                  XOR R12D,R12D
00e99618  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e99620  4885d2                  TEST RDX,RDX
00e99623  0f8411030000            JZ 0x00e9993a
00e99629  4989fd                  MOV R13,RDI
00e9962c  488dbc2468010000        LEA RDI,[RSP + 0x168]
00e99634  488d7fd0                LEA RDI,[RDI + -0x30]
00e99638  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00e99640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e9964a  e82aad5dff              CALL 0x00474379
00e9964f  488b6d00                MOV RBP,qword ptr [RBP]
00e99653  4c89a42468010000        MOV qword ptr [RSP + 0x168],R12
00e9965b  4889942470010000        MOV qword ptr [RSP + 0x170],RDX
00e99663  4c89ac2478010000        MOV qword ptr [RSP + 0x178],R13
00e9966b  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e99673  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e9967b  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e99683  4c89942498010000        MOV qword ptr [RSP + 0x198],R10
00e9968b  4c899c24a0010000        MOV qword ptr [RSP + 0x1a0],R11
00e99693  488d15cb182600          LEA RDX,[0x10faf65]
00e9969a  48899424a8010000        MOV qword ptr [RSP + 0x1a8],RDX
00e996a2  48c78424b00100000d000000  MOV qword ptr [RSP + 0x1b0],0xd
00e996ae  c68424b801000001        MOV byte ptr [RSP + 0x1b8],0x1
00e996b6  488d15798e2500          LEA RDX,[0x10f2536]
00e996bd  48899424c0010000        MOV qword ptr [RSP + 0x1c0],RDX
00e996c5  48c78424c801000006000000  MOV qword ptr [RSP + 0x1c8],0x6
00e996d1  488d15e35e2600          LEA RDX,[0x10ff5bb]
00e996d8  48899424d0010000        MOV qword ptr [RSP + 0x1d0],RDX
00e996e0  48c78424d801000011000000  MOV qword ptr [RSP + 0x1d8],0x11
00e996ec  48c78424e001000001000000  MOV qword ptr [RSP + 0x1e0],0x1
00e996f8  c68424e801000001        MOV byte ptr [RSP + 0x1e8],0x1
00e99700  f20f10051078c500        MOVSD XMM0,qword ptr [0x01af0f18]
00e99708  f20f118424f0010000      MOVSD qword ptr [RSP + 0x1f0],XMM0
00e99711  488b5078                MOV RDX,qword ptr [RAX + 0x78]
00e99715  488b8080000000          MOV RAX,qword ptr [RAX + 0x80]
00e9971c  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00e99720  4889e7                  MOV RDI,RSP
00e99723  488db42468010000        LEA RSI,[RSP + 0x168]
00e9972b  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99730  488d6c24f0              LEA RBP,[RSP + -0x10]
00e99735  e888af5dff              CALL 0x004746c2
00e9973a  488b6d00                MOV RBP,qword ptr [RBP]
00e9973e  488d3d8fb32600          LEA RDI,[0x1104ad4]
00e99745  be15000000              MOV ESI,0x15
00e9974a  ffd2                    CALL RDX
00e9974c  4885db                  TEST RBX,RBX
00e9974f  0f84ff000000            JZ 0x00e99854
00e99755  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e9975d  488d057cca1100          LEA RAX,[0xfb61e0]
00e99764  e8178c57ff              CALL 0x00412380
00e99769  4889842400010000        MOV qword ptr [RSP + 0x100],RAX
00e99771  48c70000000000          MOV qword ptr [RAX],0x0
00e99778  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e99780  488b5910                MOV RBX,qword ptr [RCX + 0x10]
00e99784  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e99788  31c0                    XOR EAX,EAX
00e9978a  4889d1                  MOV RCX,RDX
00e9978d  e82e025cff              CALL 0x004599c0
00e99792  488d3d47f00800          LEA RDI,[0xf287e0]
00e99799  488bb42400010000        MOV RSI,qword ptr [RSP + 0x100]
00e997a1  e85a1c68ff              CALL 0x0051b400
00e997a6  4885c0                  TEST RAX,RAX
00e997a9  0f85ea000000            JNZ 0x00e99899
00e997af  488b942400010000        MOV RDX,qword ptr [RSP + 0x100]
00e997b7  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e997bb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e997c0  4885f6                  TEST RSI,RSI
00e997c3  0f848b000000            JZ 0x00e99854
00e997c9  4889b424d0000000        MOV qword ptr [RSP + 0xd0],RSI
00e997d1  488b12                  MOV RDX,qword ptr [RDX]
00e997d4  48899424d8000000        MOV qword ptr [RSP + 0xd8],RDX
00e997dc  488d0416                LEA RAX,[RSI + RDX*0x1]
00e997e0  488d40ff                LEA RAX,[RAX + -0x1]
00e997e4  488d1da545c500          LEA RBX,[0x1aedd90]
00e997eb  b901000000              MOV ECX,0x1
00e997f0  e88bdf56ff              CALL 0x00407780
00e997f5  84c0                    TEST AL,AL
00e997f7  740d                    JZ 0x00e99806
00e997f9  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e99801  48ffce                  DEC RSI
00e99804  eb08                    JMP 0x00e9980e
00e99806  488bb424d0000000        MOV RSI,qword ptr [RSP + 0xd0]
00e9980e  90                      NOP
00e9980f  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e99817  4889f3                  MOV RBX,RSI
00e9981a  488d0d5e0d2500          LEA RCX,[0x10ea57f]
00e99821  bf04000000              MOV EDI,0x4
00e99826  31f6                    XOR ESI,ESI
00e99828  49c7c0ffffffff          MOV R8,-0x1
00e9982f  e80c7f67ff              CALL 0x00511740
00e99834  4883fb02                CMP RBX,0x2
00e99838  751a                    JNZ 0x00e99854
00e9983a  488b5010                MOV RDX,qword ptr [RAX + 0x10]
00e9983e  488b5818                MOV RBX,qword ptr [RAX + 0x18]
00e99842  4889d0                  MOV RAX,RDX
00e99845  b940000000              MOV ECX,0x40
00e9984a  e8b1dd5eff              CALL 0x00487600
00e9984f  4885c0                  TEST RAX,RAX
00e99852  740d                    JZ 0x00e99861
00e99854  31c0                    XOR EAX,EAX
00e99856  31db                    XOR EBX,EBX
00e99858  4881c4f8010000          ADD RSP,0x1f8
00e9985f  5d                      POP RBP
00e99860  c3                      RET
00e99861  f20f100d9776c500        MOVSD XMM1,qword ptr [0x01af0f00]
00e99869  660f2ec1                UCOMISD XMM0,XMM1
00e9986d  7215                    JC 0x00e99884
00e9986f  488d05c68c2500          LEA RAX,[0x10f253c]
00e99876  bb06000000              MOV EBX,0x6
00e9987b  4881c4f8010000          ADD RSP,0x1f8
00e99882  5d                      POP RBP
00e99883  c3                      RET
00e99884  488d05d9002500          LEA RAX,[0x10e9964]
00e9988b  bb03000000              MOV EBX,0x3
00e99890  4881c4f8010000          ADD RSP,0x1f8
00e99897  5d                      POP RBP
00e99898  c3                      RET
00e99899  488d05802a0b00          LEA RAX,[0xf4c320]
00e998a0  e8db8a57ff              CALL 0x00412380
00e998a5  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e998ad  488d0d0c0c0a00          LEA RCX,[0xf3a4c0]
00e998b4  488908                  MOV qword ptr [RAX],RCX
00e998b7  488d152283c500          LEA RDX,[0x1af1be0]
00e998be  48895008                MOV qword ptr [RAX + 0x8],RDX
00e998c2  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e998ca  488b5a10                MOV RBX,qword ptr [RDX + 0x10]
00e998ce  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e998d2  4889d8                  MOV RAX,RBX
00e998d5  4889d3                  MOV RBX,RDX
00e998d8  e8436457ff              CALL 0x0040fd20
00e998dd  488d0ddc0b0a00          LEA RCX,[0xf3a4c0]
00e998e4  488b9424f0000000        MOV RDX,qword ptr [RSP + 0xf0]
00e998ec  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e998f0  833de9fc3f0100          CMP dword ptr [0x022995e0],0x0
00e998f7  7410                    JZ 0x00e99909
00e998f9  e8c2a35dff              CALL 0x00473cc0
00e998fe  498903                  MOV qword ptr [R11],RAX
00e99901  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e99905  4d894308                MOV qword ptr [R11 + 0x8],R8
00e99909  48894218                MOV qword ptr [RDX + 0x18],RAX
00e9990d  488b842468030000        MOV RAX,qword ptr [RSP + 0x368]
00e99915  488b9c2470030000        MOV RBX,qword ptr [RSP + 0x370]
00e9991d  4889d1                  MOV RCX,RDX
00e99920  bf02000000              MOV EDI,0x2
00e99925  4889fe                  MOV RSI,RDI
00e99928  e87325e8ff              CALL 0x00d1bea0
00e9992d  31c0                    XOR EAX,EAX
00e9992f  31db                    XOR EBX,EBX
00e99931  4881c4f8010000          ADD RSP,0x1f8
00e99938  5d                      POP RBP
00e99939  c3                      RET
00e9993a  31c0                    XOR EAX,EAX
00e9993c  31db                    XOR EBX,EBX
00e9993e  4881c4f8010000          ADD RSP,0x1f8
00e99945  5d                      POP RBP
00e99946  c3                      RET
00e99947  4989d4                  MOV R12,RDX
00e9994a  4c89ea                  MOV RDX,R13
00e9994d  e9cefcffff              JMP 0x00e99620
00e99952  4983c410                ADD R12,0x10
00e99956  49ffc5                  INC R13
00e99959  48898c24e0000000        MOV qword ptr [RSP + 0xe0],RCX
00e99961  488b8c2470030000        MOV RCX,qword ptr [RSP + 0x370]
00e99969  4939d5                  CMP R13,RDX
00e9996c  0f8d75010000            JGE 0x00e99ae7
00e99972  498b0c24                MOV RCX,qword ptr [R12]
00e99976  4885c9                  TEST RCX,RCX
00e99979  0f845b010000            JZ 0x00e99ada
00e9997f  4c89ac24c8000000        MOV qword ptr [RSP + 0xc8],R13
00e99987  4c89a424e8000000        MOV qword ptr [RSP + 0xe8],R12
00e9998f  8b5910                  MOV EBX,dword ptr [RCX + 0x10]
00e99992  498b442408              MOV RAX,qword ptr [R12 + 0x8]
00e99997  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e999a0  81fbb8cd7807            CMP EBX,0x778cdb8
00e999a6  0f8599000000            JNZ 0x00e99a45
00e999ac  4c89db                  MOV RBX,R11
00e999af  4c8d1d0a0b0a00          LEA R11,[0xf3a4c0]
00e999b6  4c39d9                  CMP RCX,R11
00e999b9  757c                    JNZ 0x00e99a37
00e999bb  488b38                  MOV RDI,qword ptr [RAX]
00e999be  488b7008                MOV RSI,qword ptr [RAX + 0x8]
00e999c2  31c0                    XOR EAX,EAX
00e999c4  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e999cc  4c89f9                  MOV RCX,R15
00e999cf  e8acfa5bff              CALL 0x00459480
00e999d4  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e999dc  488bb42480030000        MOV RSI,qword ptr [RSP + 0x380]
00e999e4  488bbc2478030000        MOV RDI,qword ptr [RSP + 0x378]
00e999ec  4c8b842488030000        MOV R8,qword ptr [RSP + 0x388]
00e999f4  4c8b8c2490030000        MOV R9,qword ptr [RSP + 0x390]
00e999fc  4c8b942498030000        MOV R10,qword ptr [RSP + 0x398]
00e99a04  4c8b9c24a0030000        MOV R11,qword ptr [RSP + 0x3a0]
00e99a0c  4c8ba424e8000000        MOV R12,qword ptr [RSP + 0xe8]
00e99a14  4c8bac24c8000000        MOV R13,qword ptr [RSP + 0xc8]
00e99a1c  4989df                  MOV R15,RBX
00e99a1f  4889c1                  MOV RCX,RAX
00e99a22  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e99a2a  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e99a32  e91bffffff              JMP 0x00e99952
00e99a37  4c8d1dc22d0f00          LEA R11,[0xf8c800]
00e99a3e  6690                    NOP
00e99a40  e97d000000              JMP 0x00e99ac2
00e99a45  81fba495a138            CMP EBX,0x38a195a4
00e99a4b  756b                    JNZ 0x00e99ab8
00e99a4d  4c89db                  MOV RBX,R11
00e99a50  4c8d1da92d0f00          LEA R11,[0xf8c800]
00e99a57  4c39d9                  CMP RCX,R11
00e99a5a  7566                    JNZ 0x00e99ac2
00e99a5c  4c89bc24b8000000        MOV qword ptr [RSP + 0xb8],R15
00e99a64  488dbc2408010000        LEA RDI,[RSP + 0x108]
00e99a6c  488d7fe0                LEA RDI,[RDI + -0x20]
00e99a70  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e99a79  0f1f8000000000          NOP dword ptr [RAX]
00e99a80  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e99a85  488d6c24f0              LEA RBP,[RSP + -0x10]
00e99a8a  e8fca85dff              CALL 0x0047438b
00e99a8f  488b6d00                MOV RBP,qword ptr [RBP]
00e99a93  4889c3                  MOV RBX,RAX
00e99a96  488d8c2408010000        LEA RCX,[RSP + 0x108]
00e99a9e  4c89d8                  MOV RAX,R11
00e99aa1  e81aa757ff              CALL 0x004141c0
00e99aa6  488b8424b8000000        MOV RAX,qword ptr [RSP + 0xb8]
00e99aae  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e99ab6  eb73                    JMP 0x00e99b2b
00e99ab8  4c89db                  MOV RBX,R11
00e99abb  4c8d1d3e2d0f00          LEA R11,[0xf8c800]
00e99ac2  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e99aca  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e99ad2  4c8b9c24a0030000        MOV R11,qword ptr [RSP + 0x3a0]
00e99ada  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e99ae2  e96bfeffff              JMP 0x00e99952
00e99ae7  4c8d25d2090a00          LEA R12,[0xf3a4c0]
00e99aee  4d89fd                  MOV R13,R15
00e99af1  488b9424e0000000        MOV RDX,qword ptr [RSP + 0xe0]
00e99af9  e949feffff              JMP 0x00e99947
00e99afe  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e99b06  48899c24c0000000        MOV qword ptr [RSP + 0xc0],RBX
00e99b0e  488d842408010000        LEA RAX,[RSP + 0x108]
00e99b16  e845a957ff              CALL 0x00414460
00e99b1b  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e99b23  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e99b2b  4883bc240801000000      CMP qword ptr [RSP + 0x108],0x0
00e99b34  745d                    JZ 0x00e99b93
00e99b36  488b942410010000        MOV RDX,qword ptr [RSP + 0x110]
00e99b3e  4c8b02                  MOV R8,qword ptr [RDX]
00e99b41  4d85c0                  TEST R8,R8
00e99b44  7442                    JZ 0x00e99b88
00e99b46  41817810b8cd7807        CMP dword ptr [R8 + 0x10],0x778cdb8
00e99b4e  7526                    JNZ 0x00e99b76
00e99b50  4c8d0d69090a00          LEA R9,[0xf3a4c0]
00e99b57  4d39c8                  CMP R8,R9
00e99b5a  7521                    JNZ 0x00e99b7d
00e99b5c  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e99b60  488b3a                  MOV RDI,qword ptr [RDX]
00e99b63  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e99b67  4889cb                  MOV RBX,RCX
00e99b6a  4889c1                  MOV RCX,RAX
00e99b6d  31c0                    XOR EAX,EAX
00e99b6f  e80cf95bff              CALL 0x00459480
00e99b74  eb88                    JMP 0x00e99afe
00e99b76  4c8d0d43090a00          LEA R9,[0xf3a4c0]
00e99b7d  4889c3                  MOV RBX,RAX
00e99b80  4889c8                  MOV RAX,RCX
00e99b83  e976ffffff              JMP 0x00e99afe
00e99b88  4889c3                  MOV RBX,RAX
00e99b8b  4889c8                  MOV RAX,RCX
00e99b8e  e96bffffff              JMP 0x00e99afe
00e99b93  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e99b9b  488b9c2468030000        MOV RBX,qword ptr [RSP + 0x368]
00e99ba3  488bb42480030000        MOV RSI,qword ptr [RSP + 0x380]
00e99bab  488bbc2478030000        MOV RDI,qword ptr [RSP + 0x378]
00e99bb3  4c8b842488030000        MOV R8,qword ptr [RSP + 0x388]
00e99bbb  4c8b8c2490030000        MOV R9,qword ptr [RSP + 0x390]
00e99bc3  4c8b942498030000        MOV R10,qword ptr [RSP + 0x398]
00e99bcb  4c8b9c24a0030000        MOV R11,qword ptr [RSP + 0x3a0]
00e99bd3  4c8ba424e8000000        MOV R12,qword ptr [RSP + 0xe8]
00e99bdb  4c8bac24c8000000        MOV R13,qword ptr [RSP + 0xc8]
00e99be3  4989c7                  MOV R15,RAX
00e99be6  488b842460030000        MOV RAX,qword ptr [RSP + 0x360]
00e99bee  e95ffdffff              JMP 0x00e99952
00e99bf3  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e99bfb  48899c2468010000        MOV qword ptr [RSP + 0x168],RBX
00e99c03  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e99c0b  4889bc2478010000        MOV qword ptr [RSP + 0x178],RDI
00e99c13  4889b42480010000        MOV qword ptr [RSP + 0x180],RSI
00e99c1b  4c89842488010000        MOV qword ptr [RSP + 0x188],R8
00e99c23  4c898c2490010000        MOV qword ptr [RSP + 0x190],R9
00e99c2b  4c89942498010000        MOV qword ptr [RSP + 0x198],R10
00e99c33  4c899c24a0010000        MOV qword ptr [RSP + 0x1a0],R11
00e99c3b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e99c40  e89b815dff              CALL 0x00471de0
00e99c45  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e99c4d  488b9c2468010000        MOV RBX,qword ptr [RSP + 0x168]
00e99c55  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e99c5d  488bbc2478010000        MOV RDI,qword ptr [RSP + 0x178]
00e99c65  488bb42480010000        MOV RSI,qword ptr [RSP + 0x180]
00e99c6d  4c8b842488010000        MOV R8,qword ptr [RSP + 0x188]
00e99c75  4c8b8c2490010000        MOV R9,qword ptr [RSP + 0x190]
00e99c7d  4c8b942498010000        MOV R10,qword ptr [RSP + 0x198]
00e99c85  4c8b9c24a0010000        MOV R11,qword ptr [RSP + 0x1a0]
00e99c8d  e92ef8ffff              JMP 0x00e994c0
