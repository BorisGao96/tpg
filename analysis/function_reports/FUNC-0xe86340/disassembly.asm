// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForListRuns
// function_id: FUNC-0xe86340
// entry: 0xe86340  body_end(excl): 0xe86bba
// instructions: 402

00e86340  4c8da42408ffffff        LEA R12,[RSP + -0xf8]
00e86348  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8634c  0f8641080000            JBE 0x00e86b93
00e86352  55                      PUSH RBP
00e86353  4889e5                  MOV RBP,RSP
00e86356  4881ec70010000          SUB RSP,0x170
00e8635d  48899c2488010000        MOV qword ptr [RSP + 0x188],RBX
00e86365  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e8636d  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e86374  4889c8                  MOV RAX,RCX
00e86377  ffd2                    CALL RDX
00e86379  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e8637e  6690                    NOP
00e86380  7508                    JNZ 0x00e8638a
00e86382  31c9                    XOR ECX,ECX
00e86384  31db                    XOR EBX,EBX
00e86386  31c0                    XOR EAX,EAX
00e86388  eb42                    JMP 0x00e863cc
00e8638a  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e86392  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e86399  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e863a1  ffd2                    CALL RDX
00e863a3  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e863a7  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e863ab  48898c2498000000        MOV qword ptr [RSP + 0x98],RCX
00e863b3  488d05e6f61100          LEA RAX,[0xfa5aa0]
00e863ba  e8c19a58ff              CALL 0x0040fe80
00e863bf  488b9c2498000000        MOV RBX,qword ptr [RSP + 0x98]
00e863c7  e854b75fff              CALL 0x00481b20
00e863cc  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e863d1  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e863d6  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e863db  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e863e3  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e863ea  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e863f2  ffd6                    CALL RSI
00e863f4  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e863fc  488d05dd431800          LEA RAX,[0x100a7e0]
00e86403  e878bf58ff              CALL 0x00412380
00e86408  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8640d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e86411  488b542438              MOV RDX,qword ptr [RSP + 0x38]
00e86416  48895010                MOV qword ptr [RAX + 0x10],RDX
00e8641a  833dbf31410100          CMP dword ptr [0x022995e0],0x0
00e86421  7507                    JNZ 0x00e8642a
00e86423  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e86428  eb0d                    JMP 0x00e86437
00e8642a  e871d85eff              CALL 0x00473ca0
00e8642f  488b742470              MOV RSI,qword ptr [RSP + 0x70]
00e86434  498933                  MOV qword ptr [R11],RSI
00e86437  4889442468              MOV qword ptr [RSP + 0x68],RAX
00e8643c  488930                  MOV qword ptr [RAX],RSI
00e8643f  488d1d5a06c700          LEA RBX,[0x1af6aa0]
00e86446  4889c1                  MOV RCX,RAX
00e86449  488d0550fb1100          LEA RAX,[0xfa5fa0]
00e86450  e82b9b58ff              CALL 0x0040ff80
00e86455  4885c0                  TEST RAX,RAX
00e86458  7442                    JZ 0x00e8649c
00e8645a  440f11bc24b8000000      MOVUPS xmmword ptr [RSP + 0xb8],XMM15
00e86463  488d0d3606c700          LEA RCX,[0x1af6aa0]
00e8646a  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e86472  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e86477  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e8647f  488d055a3a1800          LEA RAX,[0x1009ee0]
00e86486  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e8648e  e82d9658ff              CALL 0x0040fac0
00e86493  488d0dfe4ec700          LEA RCX,[0x1afb398]
00e8649a  eb40                    JMP 0x00e864dc
00e8649c  440f11bc24a8000000      MOVUPS xmmword ptr [RSP + 0xa8],XMM15
00e864a5  488d0df405c700          LEA RCX,[0x1af6aa0]
00e864ac  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e864b4  488b542468              MOV RDX,qword ptr [RSP + 0x68]
00e864b9  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e864c1  488d05b8651700          LEA RAX,[0xffca80]
00e864c8  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e864d0  e8eb9558ff              CALL 0x0040fac0
00e864d5  488d0de44ec700          LEA RCX,[0x1afb3c0]
00e864dc  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e864e4  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e864e8  833df130410100          CMP dword ptr [0x022995e0],0x0
00e864ef  7410                    JZ 0x00e86501
00e864f1  e8cad75eff              CALL 0x00473cc0
00e864f6  498903                  MOV qword ptr [R11],RAX
00e864f9  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e864fd  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e86501  48894248                MOV qword ptr [RDX + 0x48],RAX
00e86505  488d0514c41b00          LEA RAX,[0x1042920]
00e8650c  e86fbe58ff              CALL 0x00412380
00e86511  48898424a0000000        MOV qword ptr [RSP + 0xa0],RAX
00e86519  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e86521  488b91b8010000          MOV RDX,qword ptr [RCX + 0x1b8]
00e86528  488d1df1040900          LEA RBX,[0xf16a20]
00e8652f  4889c6                  MOV RSI,RAX
00e86532  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e8653a  4889f1                  MOV RCX,RSI
00e8653d  ffd2                    CALL RDX
00e8653f  90                      NOP
00e86540  4885c0                  TEST RAX,RAX
00e86543  0f8412010000            JZ 0x00e8665b
00e86549  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e8654d  4889d8                  MOV RAX,RBX
00e86550  ffd1                    CALL RCX
00e86552  4889842498000000        MOV qword ptr [RSP + 0x98],RAX
00e8655a  48895c2448              MOV qword ptr [RSP + 0x48],RBX
00e8655f  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e86567  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e8656e  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e86576  ffd2                    CALL RDX
00e86578  4889842488000000        MOV qword ptr [RSP + 0x88],RAX
00e86580  48895c2440              MOV qword ptr [RSP + 0x40],RBX
00e86585  488d05945d0c00          LEA RAX,[0xf4c320]
00e8658c  e8efbd58ff              CALL 0x00412380
00e86591  4889842480000000        MOV qword ptr [RSP + 0x80],RAX
00e86599  488b5c2448              MOV RBX,qword ptr [RSP + 0x48]
00e8659e  488b842498000000        MOV RAX,qword ptr [RSP + 0x98]
00e865a6  e8759758ff              CALL 0x0040fd20
00e865ab  488d0d0e3f0b00          LEA RCX,[0xf3a4c0]
00e865b2  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e865ba  48890a                  MOV qword ptr [RDX],RCX
00e865bd  833d1c30410100          CMP dword ptr [0x022995e0],0x0
00e865c4  7410                    JZ 0x00e865d6
00e865c6  e8f5d65eff              CALL 0x00473cc0
00e865cb  498903                  MOV qword ptr [R11],RAX
00e865ce  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e865d2  49897308                MOV qword ptr [R11 + 0x8],RSI
00e865d6  48894208                MOV qword ptr [RDX + 0x8],RAX
00e865da  488b842488000000        MOV RAX,qword ptr [RSP + 0x88]
00e865e2  488b5c2440              MOV RBX,qword ptr [RSP + 0x40]
00e865e7  e8349758ff              CALL 0x0040fd20
00e865ec  488d0dcd3e0b00          LEA RCX,[0xf3a4c0]
00e865f3  488b942480000000        MOV RDX,qword ptr [RSP + 0x80]
00e865fb  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e865ff  833dda2f410100          CMP dword ptr [0x022995e0],0x0
00e86606  7410                    JZ 0x00e86618
00e86608  e8b3d65eff              CALL 0x00473cc0
00e8660d  498903                  MOV qword ptr [R11],RAX
00e86610  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e86614  4d894308                MOV qword ptr [R11 + 0x8],R8
00e86618  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8661c  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e86624  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e8662c  4889d1                  MOV RCX,RDX
00e8662f  bf02000000              MOV EDI,0x2
00e86634  4889fe                  MOV RSI,RDI
00e86637  e86458e9ff              CALL 0x00d1bea0
00e8663c  b890010000              MOV EAX,0x190
00e86641  bbe9030000              MOV EBX,0x3e9
00e86646  488d0d8f332900          LEA RCX,[0x11199dc]
00e8664d  bf24000000              MOV EDI,0x24
00e86652  4881c470010000          ADD RSP,0x170
00e86659  5d                      POP RBP
00e8665a  c3                      RET
00e8665b  488b8c2488010000        MOV RCX,qword ptr [RSP + 0x188]
00e86663  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e8666a  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e86672  ffd2                    CALL RDX
00e86674  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e8667c  488d055d411800          LEA RAX,[0x100a7e0]
00e86683  e8f8bc58ff              CALL 0x00412380
00e86688  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e8668d  48894808                MOV qword ptr [RAX + 0x8],RCX
00e86691  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e86696  48894810                MOV qword ptr [RAX + 0x10],RCX
00e8669a  833d3f2f410100          CMP dword ptr [0x022995e0],0x0
00e866a1  7507                    JNZ 0x00e866aa
00e866a3  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e866a8  eb0d                    JMP 0x00e866b7
00e866aa  e8f1d55eff              CALL 0x00473ca0
00e866af  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e866b4  498913                  MOV qword ptr [R11],RDX
00e866b7  4889442460              MOV qword ptr [RSP + 0x60],RAX
00e866bc  488910                  MOV qword ptr [RAX],RDX
00e866bf  488d1dda03c700          LEA RBX,[0x1af6aa0]
00e866c6  4889c1                  MOV RCX,RAX
00e866c9  488d05d0f81100          LEA RAX,[0xfa5fa0]
00e866d0  e8ab9858ff              CALL 0x0040ff80
00e866d5  4885c0                  TEST RAX,RAX
00e866d8  7439                    JZ 0x00e86713
00e866da  488d0dbf03c700          LEA RCX,[0x1af6aa0]
00e866e1  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e866e9  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e866ee  48899424c0000000        MOV qword ptr [RSP + 0xc0],RDX
00e866f6  488d05e3371800          LEA RAX,[0x1009ee0]
00e866fd  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e86705  e8b69358ff              CALL 0x0040fac0
00e8670a  488d0d874cc700          LEA RCX,[0x1afb398]
00e86711  eb39                    JMP 0x00e8674c
00e86713  488d0d8603c700          LEA RCX,[0x1af6aa0]
00e8671a  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e86722  488b542460              MOV RDX,qword ptr [RSP + 0x60]
00e86727  48899424b0000000        MOV qword ptr [RSP + 0xb0],RDX
00e8672f  488d054a631700          LEA RAX,[0xffca80]
00e86736  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e8673e  6690                    NOP
00e86740  e87b9358ff              CALL 0x0040fac0
00e86745  488d0d744cc700          LEA RCX,[0x1afb3c0]
00e8674c  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e86754  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e86758  833d812e410100          CMP dword ptr [0x022995e0],0x0
00e8675f  90                      NOP
00e86760  7410                    JZ 0x00e86772
00e86762  e859d55eff              CALL 0x00473cc0
00e86767  498903                  MOV qword ptr [R11],RAX
00e8676a  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e8676e  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e86772  48894248                MOV qword ptr [RDX + 0x48],RAX
00e86776  488b8c24a0000000        MOV RCX,qword ptr [RSP + 0xa0]
00e8677e  488b11                  MOV RDX,qword ptr [RCX]
00e86781  4889942438010000        MOV qword ptr [RSP + 0x138],RDX
00e86789  0f104108                MOVUPS XMM0,xmmword ptr [RCX + 0x8]
00e8678d  0f11842440010000        MOVUPS xmmword ptr [RSP + 0x140],XMM0
00e86795  0f104118                MOVUPS XMM0,xmmword ptr [RCX + 0x18]
00e86799  0f11842450010000        MOVUPS xmmword ptr [RSP + 0x150],XMM0
00e867a1  0f104128                MOVUPS XMM0,xmmword ptr [RCX + 0x28]
00e867a5  0f11842460010000        MOVUPS xmmword ptr [RSP + 0x160],XMM0
00e867ad  440f11bc24c8000000      MOVUPS xmmword ptr [RSP + 0xc8],XMM15
00e867b6  440f11bc24d0000000      MOVUPS xmmword ptr [RSP + 0xd0],XMM15
00e867bf  440f11bc24e0000000      MOVUPS xmmword ptr [RSP + 0xe0],XMM15
00e867c8  440f11bc24f0000000      MOVUPS xmmword ptr [RSP + 0xf0],XMM15
00e867d1  4883bc243801000000      CMP qword ptr [RSP + 0x138],0x0
00e867da  750c                    JNZ 0x00e867e8
00e867dc  48c784243801000014000000  MOV qword ptr [RSP + 0x138],0x14
00e867e8  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e867f0  48ffc9                  DEC RCX
00e867f3  4883f963                CMP RCX,0x63
00e867f7  7656                    JBE 0x00e8684f
00e867f9  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e86801  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e86809  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e86811  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e86819  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e86821  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e86829  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e86831  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e86839  b801000000              MOV EAX,0x1
00e8683e  b92d000000              MOV ECX,0x2d
00e86843  488d152bea2900          LEA RDX,[0x1125275]
00e8684a  e9f0000000              JMP 0x00e8693f
00e8684f  4883bc244801000000      CMP qword ptr [RSP + 0x148],0x0
00e86858  751b                    JNZ 0x00e86875
00e8685a  488d0d163d2600          LEA RCX,[0x10ea577]
00e86861  48898c2440010000        MOV qword ptr [RSP + 0x140],RCX
00e86869  48c784244801000004000000  MOV qword ptr [RSP + 0x148],0x4
00e86875  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e8687d  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e86885  4883f903                CMP RCX,0x3
00e86889  750d                    JNZ 0x00e86898
00e8688b  66813a6173              CMP word ptr [RDX],0x7361
00e86890  7506                    JNZ 0x00e86898
00e86892  807a0263                CMP byte ptr [RDX + 0x2],0x63
00e86896  740e                    JZ 0x00e868a6
00e86898  4883f904                CMP RCX,0x4
00e8689c  7550                    JNZ 0x00e868ee
00e8689e  813a64657363            CMP dword ptr [RDX],0x63736564
00e868a4  7548                    JNZ 0x00e868ee
00e868a6  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e868ae  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e868b6  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e868be  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e868c6  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e868ce  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e868d6  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e868de  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e868e6  31c0                    XOR EAX,EAX
00e868e8  31c9                    XOR ECX,ECX
00e868ea  31d2                    XOR EDX,EDX
00e868ec  eb51                    JMP 0x00e8693f
00e868ee  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e868f6  48898c24c8000000        MOV qword ptr [RSP + 0xc8],RCX
00e868fe  0f10842440010000        MOVUPS XMM0,xmmword ptr [RSP + 0x140]
00e86906  0f118424d0000000        MOVUPS xmmword ptr [RSP + 0xd0],XMM0
00e8690e  0f10842450010000        MOVUPS XMM0,xmmword ptr [RSP + 0x150]
00e86916  0f118424e0000000        MOVUPS xmmword ptr [RSP + 0xe0],XMM0
00e8691e  0f10842460010000        MOVUPS XMM0,xmmword ptr [RSP + 0x160]
00e86926  0f118424f0000000        MOVUPS xmmword ptr [RSP + 0xf0],XMM0
00e8692e  b801000000              MOV EAX,0x1
00e86933  b921000000              MOV ECX,0x21
00e86938  488d1543eb2800          LEA RDX,[0x1115482]
00e8693f  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e86947  4889b42400010000        MOV qword ptr [RSP + 0x100],RSI
00e8694f  0f108424d0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xd0]
00e86957  0f11842408010000        MOVUPS xmmword ptr [RSP + 0x108],XMM0
00e8695f  0f108424e0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xe0]
00e86967  0f11842418010000        MOVUPS xmmword ptr [RSP + 0x118],XMM0
00e8696f  0f108424f0000000        MOVUPS XMM0,xmmword ptr [RSP + 0xf0]
00e86977  0f11842428010000        MOVUPS xmmword ptr [RSP + 0x128],XMM0
00e8697f  90                      NOP
00e86980  84c0                    TEST AL,AL
00e86982  0f84ab000000            JZ 0x00e86a33
00e86988  48894c2428              MOV qword ptr [RSP + 0x28],RCX
00e8698d  4889542450              MOV qword ptr [RSP + 0x50],RDX
00e86992  488d0587590c00          LEA RAX,[0xf4c320]
00e86999  e8e2b958ff              CALL 0x00412380
00e8699e  4889442478              MOV qword ptr [RSP + 0x78],RAX
00e869a3  488d0d163b0b00          LEA RCX,[0xf3a4c0]
00e869aa  488908                  MOV qword ptr [RAX],RCX
00e869ad  488d158cb0c600          LEA RDX,[0x1af1a40]
00e869b4  48895008                MOV qword ptr [RAX + 0x8],RDX
00e869b8  488b5c2428              MOV RBX,qword ptr [RSP + 0x28]
00e869bd  488b442450              MOV RAX,qword ptr [RSP + 0x50]
00e869c2  e8599358ff              CALL 0x0040fd20
00e869c7  488d0df23a0b00          LEA RCX,[0xf3a4c0]
00e869ce  488b542478              MOV RDX,qword ptr [RSP + 0x78]
00e869d3  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e869d7  833d022c410100          CMP dword ptr [0x022995e0],0x0
00e869de  6690                    NOP
00e869e0  7410                    JZ 0x00e869f2
00e869e2  e8d9d25eff              CALL 0x00473cc0
00e869e7  498903                  MOV qword ptr [R11],RAX
00e869ea  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e869ee  4d894308                MOV qword ptr [R11 + 0x8],R8
00e869f2  48894218                MOV qword ptr [RDX + 0x18],RAX
00e869f6  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e869fe  488b9c2490010000        MOV RBX,qword ptr [RSP + 0x190]
00e86a06  4889d1                  MOV RCX,RDX
00e86a09  bf02000000              MOV EDI,0x2
00e86a0e  4889fe                  MOV RSI,RDI
00e86a11  e88a54e9ff              CALL 0x00d1bea0
00e86a16  b890010000              MOV EAX,0x190
00e86a1b  bbe9030000              MOV EBX,0x3e9
00e86a20  488b4c2450              MOV RCX,qword ptr [RSP + 0x50]
00e86a25  488b7c2428              MOV RDI,qword ptr [RSP + 0x28]
00e86a2a  4881c470010000          ADD RSP,0x170
00e86a31  5d                      POP RBP
00e86a32  c3                      RET
00e86a33  488d05e6be1b00          LEA RAX,[0x1042920]
00e86a3a  488d9c2400010000        LEA RBX,[RSP + 0x100]
00e86a42  e8799058ff              CALL 0x0040fac0
00e86a47  4889c3                  MOV RBX,RAX
00e86a4a  488d05cfbe1b00          LEA RAX,[0x1042920]
00e86a51  e80ab269ff              CALL 0x00521c60
00e86a56  48895c2430              MOV qword ptr [RSP + 0x30],RBX
00e86a5b  48894c2438              MOV qword ptr [RSP + 0x38],RCX
00e86a60  4889442470              MOV qword ptr [RSP + 0x70],RAX
00e86a65  488b942488010000        MOV RDX,qword ptr [RSP + 0x188]
00e86a6d  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e86a74  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e86a7c  ffd2                    CALL RDX
00e86a7e  4889842490000000        MOV qword ptr [RSP + 0x90],RAX
00e86a86  488d05533d1800          LEA RAX,[0x100a7e0]
00e86a8d  e8eeb858ff              CALL 0x00412380
00e86a92  488b4c2430              MOV RCX,qword ptr [RSP + 0x30]
00e86a97  48894808                MOV qword ptr [RAX + 0x8],RCX
00e86a9b  488b4c2438              MOV RCX,qword ptr [RSP + 0x38]
00e86aa0  48894810                MOV qword ptr [RAX + 0x10],RCX
00e86aa4  833d352b410100          CMP dword ptr [0x022995e0],0x0
00e86aab  7507                    JNZ 0x00e86ab4
00e86aad  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e86ab2  eb0d                    JMP 0x00e86ac1
00e86ab4  e8e7d15eff              CALL 0x00473ca0
00e86ab9  488b542470              MOV RDX,qword ptr [RSP + 0x70]
00e86abe  498913                  MOV qword ptr [R11],RDX
00e86ac1  4889442458              MOV qword ptr [RSP + 0x58],RAX
00e86ac6  488910                  MOV qword ptr [RAX],RDX
00e86ac9  488d1dd0ffc600          LEA RBX,[0x1af6aa0]
00e86ad0  4889c1                  MOV RCX,RAX
00e86ad3  488d05c6f41100          LEA RAX,[0xfa5fa0]
00e86ada  e8a19458ff              CALL 0x0040ff80
00e86adf  90                      NOP
00e86ae0  4885c0                  TEST RAX,RAX
00e86ae3  7439                    JZ 0x00e86b1e
00e86ae5  488d0db4ffc600          LEA RCX,[0x1af6aa0]
00e86aec  48898c24b8000000        MOV qword ptr [RSP + 0xb8],RCX
00e86af4  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e86af9  48898c24c0000000        MOV qword ptr [RSP + 0xc0],RCX
00e86b01  488d05d8331800          LEA RAX,[0x1009ee0]
00e86b08  488d9c24b8000000        LEA RBX,[RSP + 0xb8]
00e86b10  e8ab8f58ff              CALL 0x0040fac0
00e86b15  488d0d7c48c700          LEA RCX,[0x1afb398]
00e86b1c  eb37                    JMP 0x00e86b55
00e86b1e  488d0d7bffc600          LEA RCX,[0x1af6aa0]
00e86b25  48898c24a8000000        MOV qword ptr [RSP + 0xa8],RCX
00e86b2d  488b4c2458              MOV RCX,qword ptr [RSP + 0x58]
00e86b32  48898c24b0000000        MOV qword ptr [RSP + 0xb0],RCX
00e86b3a  488d053f5f1700          LEA RAX,[0xffca80]
00e86b41  488d9c24a8000000        LEA RBX,[RSP + 0xa8]
00e86b49  e8728f58ff              CALL 0x0040fac0
00e86b4e  488d0d6b48c700          LEA RCX,[0x1afb3c0]
00e86b55  488b942490000000        MOV RDX,qword ptr [RSP + 0x90]
00e86b5d  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e86b61  833d782a410100          CMP dword ptr [0x022995e0],0x0
00e86b68  7410                    JZ 0x00e86b7a
00e86b6a  e851d15eff              CALL 0x00473cc0
00e86b6f  498903                  MOV qword ptr [R11],RAX
00e86b72  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e86b76  49897308                MOV qword ptr [R11 + 0x8],RSI
00e86b7a  48894248                MOV qword ptr [RDX + 0x48],RAX
00e86b7e  b8c8000000              MOV EAX,0xc8
00e86b83  31db                    XOR EBX,EBX
00e86b85  31c9                    XOR ECX,ECX
00e86b87  4889df                  MOV RDI,RBX
00e86b8a  4881c470010000          ADD RSP,0x170
00e86b91  5d                      POP RBP
00e86b92  c3                      RET
00e86b93  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e86b98  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e86b9d  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e86ba2  e839b25eff              CALL 0x00471de0
00e86ba7  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e86bac  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e86bb1  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e86bb6  e985f7ffff              JMP 0x00e86340
