// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForOpenaiImagesGenerations.func1
// function_id: FUNC-0xe48740
// entry: 0xe48740  body_end(excl): 0xe491e5
// instructions: 511

00e48740  4c8da42418ffffff        LEA R12,[RSP + -0xe8]
00e48748  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e4874c  0f86760a0000            JBE 0x00e491c8
00e48752  55                      PUSH RBP
00e48753  4889e5                  MOV RBP,RSP
00e48756  4881ec60010000          SUB RSP,0x160
00e4875d  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e48765  48899c2478010000        MOV qword ptr [RSP + 0x178],RBX
00e4876d  488b8840010000          MOV RCX,qword ptr [RAX + 0x140]
00e48774  488b5208                MOV RDX,qword ptr [RDX + 0x8]
00e48778  48899424a8000000        MOV qword ptr [RSP + 0xa8],RDX
00e48780  4889d8                  MOV RAX,RBX
00e48783  ffd1                    CALL RCX
00e48785  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e4878a  7508                    JNZ 0x00e48794
00e4878c  31c9                    XOR ECX,ECX
00e4878e  31db                    XOR EBX,EBX
00e48790  31c0                    XOR EAX,EAX
00e48792  eb42                    JMP 0x00e487d6
00e48794  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e4879c  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e487a3  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e487ab  ffd2                    CALL RDX
00e487ad  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e487b1  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e487b5  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00e487bd  488d05dcd21500          LEA RAX,[0xfa5aa0]
00e487c4  e8b7765cff              CALL 0x0040fe80
00e487c9  488b9c24f0000000        MOV RBX,qword ptr [RSP + 0xf0]
00e487d1  e84a9363ff              CALL 0x00481b20
00e487d6  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e487db  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e487e0  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e487e8  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e487f0  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e487f7  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e487ff  90                      NOP
00e48800  ffd6                    CALL RSI
00e48802  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e4880a  488d05cf1f1c00          LEA RAX,[0x100a7e0]
00e48811  e86a9b5cff              CALL 0x00412380
00e48816  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e4881b  48894808                MOV qword ptr [RAX + 0x8],RCX
00e4881f  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e48824  48894810                MOV qword ptr [RAX + 0x10],RCX
00e48828  833db10d450100          CMP dword ptr [0x022995e0],0x0
00e4882f  750f                    JNZ 0x00e48840
00e48831  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e48839  eb15                    JMP 0x00e48850
00e48840  e85bb462ff              CALL 0x00473ca0
00e48845  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e4884d  498913                  MOV qword ptr [R11],RDX
00e48850  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e48858  488910                  MOV qword ptr [RAX],RDX
00e4885b  488d1d3ee2ca00          LEA RBX,[0x1af6aa0]
00e48862  4889c1                  MOV RCX,RAX
00e48865  488d0534d71500          LEA RAX,[0xfa5fa0]
00e4886c  e80f775cff              CALL 0x0040ff80
00e48871  4885c0                  TEST RAX,RAX
00e48874  7445                    JZ 0x00e488bb
00e48876  440f11bc2410010000      MOVUPS xmmword ptr [RSP + 0x110],XMM15
00e4887f  488d0d1ae2ca00          LEA RCX,[0x1af6aa0]
00e48886  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4888e  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e48896  4889942418010000        MOV qword ptr [RSP + 0x118],RDX
00e4889e  488d053b161c00          LEA RAX,[0x1009ee0]
00e488a5  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e488ad  e80e725cff              CALL 0x0040fac0
00e488b2  488d0ddf2acb00          LEA RCX,[0x1afb398]
00e488b9  eb43                    JMP 0x00e488fe
00e488bb  440f11bc2400010000      MOVUPS xmmword ptr [RSP + 0x100],XMM15
00e488c4  488d0dd5e1ca00          LEA RCX,[0x1af6aa0]
00e488cb  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e488d3  488b942498000000        MOV RDX,qword ptr [RSP + 0x98]
00e488db  4889942408010000        MOV qword ptr [RSP + 0x108],RDX
00e488e3  488d0596411b00          LEA RAX,[0xffca80]
00e488ea  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e488f2  e8c9715cff              CALL 0x0040fac0
00e488f7  488d0dc22acb00          LEA RCX,[0x1afb3c0]
00e488fe  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e48906  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4890a  833dcf0c450100          CMP dword ptr [0x022995e0],0x0
00e48911  7410                    JZ 0x00e48923
00e48913  e8a8b362ff              CALL 0x00473cc0
00e48918  498903                  MOV qword ptr [R11],RAX
00e4891b  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e4891f  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48923  48894248                MOV qword ptr [RDX + 0x48],RAX
00e48927  488d05d2642300          LEA RAX,[0x107ee00]
00e4892e  e84d9a5cff              CALL 0x00412380
00e48933  48898424f8000000        MOV qword ptr [RSP + 0xf8],RAX
00e4893b  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e48943  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e4894a  488d1d4fd60c00          LEA RBX,[0xf15fa0]
00e48951  4889c6                  MOV RSI,RAX
00e48954  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4895c  4889f1                  MOV RCX,RSI
00e4895f  90                      NOP
00e48960  ffd2                    CALL RDX
00e48962  4885c0                  TEST RAX,RAX
00e48965  0f85b4050000            JNZ 0x00e48f1f
00e4896b  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48973  48837b1000              CMP qword ptr [RBX + 0x10],0x0
00e48978  754e                    JNZ 0x00e489c8
00e4897a  488d053f1b0f00          LEA RAX,[0xf3a4c0]
00e48981  e8fa995cff              CALL 0x00412380
00e48986  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00e4898e  488d0dbacc2a00          LEA RCX,[0x10f564f]
00e48995  488908                  MOV qword ptr [RAX],RCX
00e48998  833d410c450100          CMP dword ptr [0x022995e0],0x0
00e4899f  90                      NOP
00e489a0  750a                    JNZ 0x00e489ac
00e489a2  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e489aa  eb18                    JMP 0x00e489c4
00e489ac  e80fb362ff              CALL 0x00473cc0
00e489b1  498903                  MOV qword ptr [R11],RAX
00e489b4  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e489bc  488b4b10                MOV RCX,qword ptr [RBX + 0x10]
00e489c0  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e489c4  48894310                MOV qword ptr [RBX + 0x10],RAX
00e489c8  48837b1800              CMP qword ptr [RBX + 0x18],0x0
00e489cd  7542                    JNZ 0x00e48a11
00e489cf  488d056a1c0f00          LEA RAX,[0xf3a640]
00e489d6  e8a5995cff              CALL 0x00412380
00e489db  48c70001000000          MOV qword ptr [RAX],0x1
00e489e2  833df70b450100          CMP dword ptr [0x022995e0],0x0
00e489e9  750a                    JNZ 0x00e489f5
00e489eb  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e489f3  eb18                    JMP 0x00e48a0d
00e489f5  e8c6b262ff              CALL 0x00473cc0
00e489fa  498903                  MOV qword ptr [R11],RAX
00e489fd  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48a05  488b4b18                MOV RCX,qword ptr [RBX + 0x18]
00e48a09  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48a0d  48894318                MOV qword ptr [RBX + 0x18],RAX
00e48a11  48837b2000              CMP qword ptr [RBX + 0x20],0x0
00e48a16  7550                    JNZ 0x00e48a68
00e48a18  488d05a11a0f00          LEA RAX,[0xf3a4c0]
00e48a1f  90                      NOP
00e48a20  e85b995cff              CALL 0x00412380
00e48a25  48c7400808000000        MOV qword ptr [RAX + 0x8],0x8
00e48a2d  488d0d23cc2a00          LEA RCX,[0x10f5657]
00e48a34  488908                  MOV qword ptr [RAX],RCX
00e48a37  833da20b450100          CMP dword ptr [0x022995e0],0x0
00e48a3e  6690                    NOP
00e48a40  750a                    JNZ 0x00e48a4c
00e48a42  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48a4a  eb18                    JMP 0x00e48a64
00e48a4c  e86fb262ff              CALL 0x00473cc0
00e48a51  498903                  MOV qword ptr [R11],RAX
00e48a54  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48a5c  488b4b20                MOV RCX,qword ptr [RBX + 0x20]
00e48a60  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48a64  48894320                MOV qword ptr [RBX + 0x20],RAX
00e48a68  48837b3000              CMP qword ptr [RBX + 0x30],0x0
00e48a6d  754f                    JNZ 0x00e48abe
00e48a6f  488d054a1a0f00          LEA RAX,[0xf3a4c0]
00e48a76  e805995cff              CALL 0x00412380
00e48a7b  48c7400809000000        MOV qword ptr [RAX + 0x8],0x9
00e48a83  488d0dabde2a00          LEA RCX,[0x10f6935]
00e48a8a  488908                  MOV qword ptr [RAX],RCX
00e48a8d  833d4c0b450100          CMP dword ptr [0x022995e0],0x0
00e48a94  750c                    JNZ 0x00e48aa2
00e48a96  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48a9e  6690                    NOP
00e48aa0  eb18                    JMP 0x00e48aba
00e48aa2  e819b262ff              CALL 0x00473cc0
00e48aa7  498903                  MOV qword ptr [R11],RAX
00e48aaa  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48ab2  488b4b30                MOV RCX,qword ptr [RBX + 0x30]
00e48ab6  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48aba  48894330                MOV qword ptr [RBX + 0x30],RAX
00e48abe  48837b2800              CMP qword ptr [RBX + 0x28],0x0
00e48ac3  754d                    JNZ 0x00e48b12
00e48ac5  488d05f4190f00          LEA RAX,[0xf3a4c0]
00e48acc  e8af985cff              CALL 0x00412380
00e48ad1  48c7400803000000        MOV qword ptr [RAX + 0x8],0x3
00e48ad9  488d0d1e0e2a00          LEA RCX,[0x10e98fe]
00e48ae0  488908                  MOV qword ptr [RAX],RCX
00e48ae3  833df60a450100          CMP dword ptr [0x022995e0],0x0
00e48aea  750a                    JNZ 0x00e48af6
00e48aec  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48af4  eb18                    JMP 0x00e48b0e
00e48af6  e8c5b162ff              CALL 0x00473cc0
00e48afb  498903                  MOV qword ptr [R11],RAX
00e48afe  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48b06  488b4b28                MOV RCX,qword ptr [RBX + 0x28]
00e48b0a  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48b0e  48894328                MOV qword ptr [RBX + 0x28],RAX
00e48b12  48837b3800              CMP qword ptr [RBX + 0x38],0x0
00e48b17  754f                    JNZ 0x00e48b68
00e48b19  488d05a0190f00          LEA RAX,[0xf3a4c0]
00e48b20  e85b985cff              CALL 0x00412380
00e48b25  48c7400805000000        MOV qword ptr [RAX + 0x8],0x5
00e48b2d  488d0d98632a00          LEA RCX,[0x10eeecc]
00e48b34  488908                  MOV qword ptr [RAX],RCX
00e48b37  833da20a450100          CMP dword ptr [0x022995e0],0x0
00e48b3e  6690                    NOP
00e48b40  750a                    JNZ 0x00e48b4c
00e48b42  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48b4a  eb18                    JMP 0x00e48b64
00e48b4c  e86fb162ff              CALL 0x00473cc0
00e48b51  498903                  MOV qword ptr [R11],RAX
00e48b54  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48b5c  488b4b38                MOV RCX,qword ptr [RBX + 0x38]
00e48b60  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48b64  48894338                MOV qword ptr [RBX + 0x38],RAX
00e48b68  48837b4000              CMP qword ptr [RBX + 0x40],0x0
00e48b6d  7542                    JNZ 0x00e48bb1
00e48b6f  488d054a190f00          LEA RAX,[0xf3a4c0]
00e48b76  e805985cff              CALL 0x00412380
00e48b7b  48c70000000000          MOV qword ptr [RAX],0x0
00e48b82  833d570a450100          CMP dword ptr [0x022995e0],0x0
00e48b89  750a                    JNZ 0x00e48b95
00e48b8b  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48b93  eb18                    JMP 0x00e48bad
00e48b95  e826b162ff              CALL 0x00473cc0
00e48b9a  498903                  MOV qword ptr [R11],RAX
00e48b9d  488b9c24f8000000        MOV RBX,qword ptr [RSP + 0xf8]
00e48ba5  488b4b40                MOV RCX,qword ptr [RBX + 0x40]
00e48ba9  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e48bad  48894340                MOV qword ptr [RBX + 0x40],RAX
00e48bb1  488d0548622300          LEA RAX,[0x107ee00]
00e48bb8  e8036f5cff              CALL 0x0040fac0
00e48bbd  4889c3                  MOV RBX,RAX
00e48bc0  488d0539622300          LEA RAX,[0x107ee00]
00e48bc7  e894906dff              CALL 0x00521c60
00e48bcc  48895c2460              MOV qword ptr [RSP + 0x60],RBX
00e48bd1  48894c2468              MOV qword ptr [RSP + 0x68],RCX
00e48bd6  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e48bde  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e48be6  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e48bed  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e48bf5  ffd6                    CALL RSI
00e48bf7  48898424e8000000        MOV qword ptr [RSP + 0xe8],RAX
00e48bff  488d05da1b1c00          LEA RAX,[0x100a7e0]
00e48c06  e875975cff              CALL 0x00412380
00e48c0b  488b4c2460              MOV RCX,qword ptr [RSP + 0x60]
00e48c10  48894808                MOV qword ptr [RAX + 0x8],RCX
00e48c14  488b4c2468              MOV RCX,qword ptr [RSP + 0x68]
00e48c19  48894810                MOV qword ptr [RAX + 0x10],RCX
00e48c1d  833dbc09450100          CMP dword ptr [0x022995e0],0x0
00e48c24  750a                    JNZ 0x00e48c30
00e48c26  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e48c2e  eb10                    JMP 0x00e48c40
00e48c30  e86bb062ff              CALL 0x00473ca0
00e48c35  488b9424c0000000        MOV RDX,qword ptr [RSP + 0xc0]
00e48c3d  498913                  MOV qword ptr [R11],RDX
00e48c40  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e48c48  488910                  MOV qword ptr [RAX],RDX
00e48c4b  488d1d4edeca00          LEA RBX,[0x1af6aa0]
00e48c52  4889c1                  MOV RCX,RAX
00e48c55  488d0544d31500          LEA RAX,[0xfa5fa0]
00e48c5c  0f1f4000                NOP dword ptr [RAX]
00e48c60  e81b735cff              CALL 0x0040ff80
00e48c65  4885c0                  TEST RAX,RAX
00e48c68  743c                    JZ 0x00e48ca6
00e48c6a  488d0d2fdeca00          LEA RCX,[0x1af6aa0]
00e48c71  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e48c79  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e48c81  48898c2418010000        MOV qword ptr [RSP + 0x118],RCX
00e48c89  488d0550121c00          LEA RAX,[0x1009ee0]
00e48c90  488d9c2410010000        LEA RBX,[RSP + 0x110]
00e48c98  e8236e5cff              CALL 0x0040fac0
00e48c9d  488d0df426cb00          LEA RCX,[0x1afb398]
00e48ca4  eb3a                    JMP 0x00e48ce0
00e48ca6  488d0df3ddca00          LEA RCX,[0x1af6aa0]
00e48cad  48898c2400010000        MOV qword ptr [RSP + 0x100],RCX
00e48cb5  488b8c2490000000        MOV RCX,qword ptr [RSP + 0x90]
00e48cbd  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e48cc5  488d05b43d1b00          LEA RAX,[0xffca80]
00e48ccc  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e48cd4  e8e76d5cff              CALL 0x0040fac0
00e48cd9  488d0de026cb00          LEA RCX,[0x1afb3c0]
00e48ce0  488b9424e8000000        MOV RDX,qword ptr [RSP + 0xe8]
00e48ce8  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e48cec  833ded08450100          CMP dword ptr [0x022995e0],0x0
00e48cf3  7410                    JZ 0x00e48d05
00e48cf5  e8c6af62ff              CALL 0x00473cc0
00e48cfa  498903                  MOV qword ptr [R11],RAX
00e48cfd  4c8b4a48                MOV R9,qword ptr [RDX + 0x48]
00e48d01  4d894b08                MOV qword ptr [R11 + 0x8],R9
00e48d05  48894248                MOV qword ptr [RDX + 0x48],RAX
00e48d09  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e48d11  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e48d15  498b39                  MOV RDI,qword ptr [R9]
00e48d18  498b7108                MOV RSI,qword ptr [R9 + 0x8]
00e48d1c  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e48d20  488b8424a8000000        MOV RAX,qword ptr [RSP + 0xa8]
00e48d28  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e48d30  488b8c2478010000        MOV RCX,qword ptr [RSP + 0x178]
00e48d38  e8830d0000              CALL 0x00e49ac0
00e48d3d  0f1f00                  NOP dword ptr [RAX]
00e48d40  483dc8000000            CMP RAX,0xc8
00e48d46  0f84ca010000            JZ 0x00e48f16
00e48d4c  48898c24a0000000        MOV qword ptr [RSP + 0xa0],RCX
00e48d54  48897c2448              MOV qword ptr [RSP + 0x48],RDI
00e48d59  4889442450              MOV qword ptr [RSP + 0x50],RAX
00e48d5e  48895c2458              MOV qword ptr [RSP + 0x58],RBX
00e48d63  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e48d6b  488b9168010000          MOV RDX,qword ptr [RCX + 0x168]
00e48d72  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e48d7a  ffd2                    CALL RDX
00e48d7c  488b4828                MOV RCX,qword ptr [RAX + 0x28]
00e48d80  4889d8                  MOV RAX,RBX
00e48d83  ffd1                    CALL RCX
00e48d85  48898424b0000000        MOV qword ptr [RSP + 0xb0],RAX
00e48d8d  90                      NOP
00e48d8e  bb0c000000              MOV EBX,0xc
00e48d93  488d05030e2b00          LEA RAX,[0x10f9b9d]
00e48d9a  e861858fff              CALL 0x00741300
00e48d9f  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e48da7  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e48dac  488d054d4a1000          LEA RAX,[0xf4d800]
00e48db3  e8c8955cff              CALL 0x00412380
00e48db8  48898424e0000000        MOV qword ptr [RSP + 0xe0],RAX
00e48dc0  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e48dc8  488d0d3f952c00          LEA RCX,[0x111230e]
00e48dcf  488908                  MOV qword ptr [RAX],RCX
00e48dd2  488b9c24b0000000        MOV RBX,qword ptr [RSP + 0xb0]
00e48dda  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e48de2  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e48de7  488d0572fb1e00          LEA RAX,[0x1038960]
00e48dee  e86df05cff              CALL 0x00417e60
00e48df3  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e48dfb  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e48e03  833dd607450100          CMP dword ptr [0x022995e0],0x0
00e48e0a  750a                    JNZ 0x00e48e16
00e48e0c  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e48e14  eb17                    JMP 0x00e48e2d
00e48e16  e8a5ae62ff              CALL 0x00473cc0
00e48e1b  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e48e23  49890b                  MOV qword ptr [R11],RCX
00e48e26  488b10                  MOV RDX,qword ptr [RAX]
00e48e29  49895308                MOV qword ptr [R11 + 0x8],RDX
00e48e2d  488908                  MOV qword ptr [RAX],RCX
00e48e30  488b442458              MOV RAX,qword ptr [RSP + 0x58]
00e48e35  bb0a000000              MOV EBX,0xa
00e48e3a  e8214364ff              CALL 0x0048d160
00e48e3f  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e48e47  48895c2438              MOV qword ptr [RSP + 0x38],RBX
00e48e4c  488b0d45954101          MOV RCX,qword ptr [0x02262398]
00e48e53  488d0566641400          LEA RAX,[0xf8f2c0]
00e48e5a  4889cb                  MOV RBX,RCX
00e48e5d  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e48e62  e8d9d65cff              CALL 0x00416540
00e48e67  488b18                  MOV RBX,qword ptr [RAX]
00e48e6a  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e48e6e  440f11bc2420010000      MOVUPS xmmword ptr [RSP + 0x120],XMM15
00e48e77  440f11bc2430010000      MOVUPS xmmword ptr [RSP + 0x130],XMM15
00e48e80  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e48e88  4889942420010000        MOV qword ptr [RSP + 0x120],RDX
00e48e90  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e48e95  4889942428010000        MOV qword ptr [RSP + 0x128],RDX
00e48e9d  31c0                    XOR EAX,EAX
00e48e9f  488d3d8a4dca00          LEA RDI,[0x1aedc30]
00e48ea6  be01000000              MOV ESI,0x1
00e48eab  4c8b8424a0000000        MOV R8,qword ptr [RSP + 0xa0]
00e48eb3  4c8b4c2448              MOV R9,qword ptr [RSP + 0x48]
00e48eb8  e8630661ff              CALL 0x00459520
00e48ebd  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00e48ec5  48899c2438010000        MOV qword ptr [RSP + 0x138],RBX
00e48ecd  488d05cce61700          LEA RAX,[0xfc75a0]
00e48ed4  488d9c2420010000        LEA RBX,[RSP + 0x120]
00e48edc  0f1f4000                NOP dword ptr [RAX]
00e48ee0  e8db6b5cff              CALL 0x0040fac0
00e48ee5  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e48eed  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e48ef1  488b5c2450              MOV RBX,qword ptr [RSP + 0x50]
00e48ef6  4889c7                  MOV RDI,RAX
00e48ef9  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e48f01  4889ca                  MOV RDX,RCX
00e48f04  488d0d95e61700          LEA RCX,[0xfc75a0]
00e48f0b  ffd2                    CALL RDX
00e48f0d  4881c460010000          ADD RSP,0x160
00e48f14  5d                      POP RBP
00e48f15  c3                      RET
00e48f16  4881c460010000          ADD RSP,0x160
00e48f1d  5d                      POP RBP
00e48f1e  c3                      RET
00e48f1f  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e48f23  4889d8                  MOV RAX,RBX
00e48f26  ffd1                    CALL RCX
00e48f28  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e48f30  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e48f35  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e48f3d  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e48f44  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e48f4c  ffd2                    CALL RDX
00e48f4e  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e48f56  48895c2470              MOV qword ptr [RSP + 0x70],RBX
00e48f5b  488d05be331000          LEA RAX,[0xf4c320]
00e48f62  e819945cff              CALL 0x00412380
00e48f67  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e48f6f  488b5c2478              MOV RBX,qword ptr [RSP + 0x78]
00e48f74  488b8424f0000000        MOV RAX,qword ptr [RSP + 0xf0]
00e48f7c  0f1f4000                NOP dword ptr [RAX]
00e48f80  e89b6d5cff              CALL 0x0040fd20
00e48f85  488d0d34150f00          LEA RCX,[0xf3a4c0]
00e48f8c  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e48f94  48890a                  MOV qword ptr [RDX],RCX
00e48f97  833d4206450100          CMP dword ptr [0x022995e0],0x0
00e48f9e  6690                    NOP
00e48fa0  7410                    JZ 0x00e48fb2
00e48fa2  e819ad62ff              CALL 0x00473cc0
00e48fa7  498903                  MOV qword ptr [R11],RAX
00e48faa  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e48fae  49897308                MOV qword ptr [R11 + 0x8],RSI
00e48fb2  48894208                MOV qword ptr [RDX + 0x8],RAX
00e48fb6  488b8424d8000000        MOV RAX,qword ptr [RSP + 0xd8]
00e48fbe  488b5c2470              MOV RBX,qword ptr [RSP + 0x70]
00e48fc3  e8586d5cff              CALL 0x0040fd20
00e48fc8  488d0df1140f00          LEA RCX,[0xf3a4c0]
00e48fcf  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e48fd7  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e48fdb  833dfe05450100          CMP dword ptr [0x022995e0],0x0
00e48fe2  7410                    JZ 0x00e48ff4
00e48fe4  e8d7ac62ff              CALL 0x00473cc0
00e48fe9  498903                  MOV qword ptr [R11],RAX
00e48fec  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e48ff0  4d894308                MOV qword ptr [R11 + 0x8],R8
00e48ff4  48894218                MOV qword ptr [RDX + 0x18],RAX
00e48ff8  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e49000  488b9c2478010000        MOV RBX,qword ptr [RSP + 0x178]
00e49008  4889d1                  MOV RCX,RDX
00e4900b  bf02000000              MOV EDI,0x2
00e49010  4889fe                  MOV RSI,RDI
00e49013  e8882eedff              CALL 0x00d1bea0
00e49018  488b942470010000        MOV RDX,qword ptr [RSP + 0x170]
00e49020  4c8b8268010000          MOV R8,qword ptr [RDX + 0x168]
00e49027  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e4902f  41ffd0                  CALL R8
00e49032  488b5028                MOV RDX,qword ptr [RAX + 0x28]
00e49036  4889d8                  MOV RAX,RBX
00e49039  ffd2                    CALL RDX
00e4903b  48898424b8000000        MOV qword ptr [RSP + 0xb8],RAX
00e49043  90                      NOP
00e49044  bb0c000000              MOV EBX,0xc
00e49049  488d054d0b2b00          LEA RAX,[0x10f9b9d]
00e49050  e8ab828fff              CALL 0x00741300
00e49055  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e4905d  48895c2478              MOV qword ptr [RSP + 0x78],RBX
00e49062  488d0597471000          LEA RAX,[0xf4d800]
00e49069  e812935cff              CALL 0x00412380
00e4906e  48898424c8000000        MOV qword ptr [RSP + 0xc8],RAX
00e49076  48c740081f000000        MOV qword ptr [RAX + 0x8],0x1f
00e4907e  488d1589922c00          LEA RDX,[0x111230e]
00e49085  488910                  MOV qword ptr [RAX],RDX
00e49088  488b9c24b8000000        MOV RBX,qword ptr [RSP + 0xb8]
00e49090  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e49098  488b7c2478              MOV RDI,qword ptr [RSP + 0x78]
00e4909d  488d05bcf81e00          LEA RAX,[0x1038960]
00e490a4  e8b7ed5cff              CALL 0x00417e60
00e490a9  48c7400801000000        MOV qword ptr [RAX + 0x8],0x1
00e490b1  48c7401001000000        MOV qword ptr [RAX + 0x10],0x1
00e490b9  833d2005450100          CMP dword ptr [0x022995e0],0x0
00e490c0  750a                    JNZ 0x00e490cc
00e490c2  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e490ca  eb17                    JMP 0x00e490e3
00e490cc  e8efab62ff              CALL 0x00473cc0
00e490d1  488b8c24c8000000        MOV RCX,qword ptr [RSP + 0xc8]
00e490d9  49890b                  MOV qword ptr [R11],RCX
00e490dc  488b10                  MOV RDX,qword ptr [RAX]
00e490df  49895308                MOV qword ptr [R11 + 0x8],RDX
00e490e3  488908                  MOV qword ptr [RAX],RCX
00e490e6  b8e9030000              MOV EAX,0x3e9
00e490eb  bb0a000000              MOV EBX,0xa
00e490f0  e86b4064ff              CALL 0x0048d160
00e490f5  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e490fd  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e49102  488b0d8f924101          MOV RCX,qword ptr [0x02262398]
00e49109  488d05b0611400          LEA RAX,[0xf8f2c0]
00e49110  4889cb                  MOV RBX,RCX
00e49113  b9e9030000              MOV ECX,0x3e9
00e49118  e823d45cff              CALL 0x00416540
00e4911d  488b18                  MOV RBX,qword ptr [RAX]
00e49120  488b4808                MOV RCX,qword ptr [RAX + 0x8]
00e49124  440f11bc2440010000      MOVUPS xmmword ptr [RSP + 0x140],XMM15
00e4912d  440f11bc2450010000      MOVUPS xmmword ptr [RSP + 0x150],XMM15
00e49136  488b942488000000        MOV RDX,qword ptr [RSP + 0x88]
00e4913e  4889942440010000        MOV qword ptr [RSP + 0x140],RDX
00e49146  488b542440              MOV RDX,qword ptr [RSP + 0x40]
00e4914b  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e49153  31c0                    XOR EAX,EAX
00e49155  488d3dd44aca00          LEA RDI,[0x1aedc30]
00e4915c  be01000000              MOV ESI,0x1
00e49161  4c8d0574082d00          LEA R8,[0x11199dc]
00e49168  41b924000000            MOV R9D,0x24
00e4916e  e8ad0361ff              CALL 0x00459520
00e49173  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e4917b  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e49183  488d0516e41700          LEA RAX,[0xfc75a0]
00e4918a  488d9c2440010000        LEA RBX,[RSP + 0x140]
00e49192  e829695cff              CALL 0x0040fac0
00e49197  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e4919f  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00e491a3  bb90010000              MOV EBX,0x190
00e491a8  4889c7                  MOV RDI,RAX
00e491ab  488b842478010000        MOV RAX,qword ptr [RSP + 0x178]
00e491b3  4889ca                  MOV RDX,RCX
00e491b6  488d0de3e31700          LEA RCX,[0xfc75a0]
00e491bd  ffd2                    CALL RDX
00e491bf  4881c460010000          ADD RSP,0x160
00e491c6  5d                      POP RBP
00e491c7  c3                      RET
00e491c8  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e491cd  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e491d2  e8698b62ff              CALL 0x00471d40
00e491d7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e491dc  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e491e1  e95af5ffff              JMP 0x00e48740
