// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForEvaluate
// function_id: FUNC-0xe46ea0
// entry: 0xe46ea0  body_end(excl): 0xe486b8
// instructions: 1117

00e46ea0  4c8da42418faffff        LEA R12,[RSP + -0x5e8]
00e46ea8  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e46eac  0f86de170000            JBE 0x00e48690
00e46eb2  55                      PUSH RBP
00e46eb3  4889e5                  MOV RBP,RSP
00e46eb6  4881ec60060000          SUB RSP,0x660
00e46ebd  48899c2478060000        MOV qword ptr [RSP + 0x678],RBX
00e46ec5  48898c2480060000        MOV qword ptr [RSP + 0x680],RCX
00e46ecd  4889842470060000        MOV qword ptr [RSP + 0x670],RAX
00e46ed5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e46edc  4889c8                  MOV RAX,RCX
00e46edf  90                      NOP
00e46ee0  ffd2                    CALL RDX
00e46ee2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e46ee7  7508                    JNZ 0x00e46ef1
00e46ee9  31db                    XOR EBX,EBX
00e46eeb  31c9                    XOR ECX,ECX
00e46eed  31c0                    XOR EAX,EAX
00e46eef  eb42                    JMP 0x00e46f33
00e46ef1  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00e46ef9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e46f00  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e46f08  ffd2                    CALL RDX
00e46f0a  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e46f0e  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e46f12  48898c2408020000        MOV qword ptr [RSP + 0x208],RCX
00e46f1a  488d057feb1500          LEA RAX,[0xfa5aa0]
00e46f21  e85a8f5cff              CALL 0x0040fe80
00e46f26  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e46f2e  e8edab63ff              CALL 0x00481b20
00e46f33  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e46f3b  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e46f43  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e46f4b  488b942478060000        MOV RDX,qword ptr [RSP + 0x678]
00e46f53  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e46f5a  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e46f62  ffd6                    CALL RSI
00e46f64  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e46f6c  488d056d381c00          LEA RAX,[0x100a7e0]
00e46f73  e808b45cff              CALL 0x00412380
00e46f78  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e46f80  48894808                MOV qword ptr [RAX + 0x8],RCX
00e46f84  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e46f8c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e46f90  833d4926450100          CMP dword ptr [0x022995e0],0x0
00e46f97  750a                    JNZ 0x00e46fa3
00e46f99  488bb424b8010000        MOV RSI,qword ptr [RSP + 0x1b8]
00e46fa1  eb10                    JMP 0x00e46fb3
00e46fa3  e8f8cc62ff              CALL 0x00473ca0
00e46fa8  488bb424b8010000        MOV RSI,qword ptr [RSP + 0x1b8]
00e46fb0  498933                  MOV qword ptr [R11],RSI
00e46fb3  4889842480010000        MOV qword ptr [RSP + 0x180],RAX
00e46fbb  488930                  MOV qword ptr [RAX],RSI
00e46fbe  488d1ddbfaca00          LEA RBX,[0x1af6aa0]
00e46fc5  4889c1                  MOV RCX,RAX
00e46fc8  488d05d1ef1500          LEA RAX,[0xfa5fa0]
00e46fcf  e8ac8f5cff              CALL 0x0040ff80
00e46fd4  4885c0                  TEST RAX,RAX
00e46fd7  7445                    JZ 0x00e4701e
00e46fd9  440f11bc2488020000      MOVUPS xmmword ptr [RSP + 0x288],XMM15
00e46fe2  488d0db7faca00          LEA RCX,[0x1af6aa0]
00e46fe9  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e46ff1  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e46ff9  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e47001  488d05d82e1c00          LEA RAX,[0x1009ee0]
00e47008  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e47010  e8ab8a5cff              CALL 0x0040fac0
00e47015  488d0d7c43cb00          LEA RCX,[0x1afb398]
00e4701c  eb43                    JMP 0x00e47061
00e4701e  440f11bc2478020000      MOVUPS xmmword ptr [RSP + 0x278],XMM15
00e47027  488d0d72faca00          LEA RCX,[0x1af6aa0]
00e4702e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e47036  488b942480010000        MOV RDX,qword ptr [RSP + 0x180]
00e4703e  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00e47046  488d05335a1b00          LEA RAX,[0xffca80]
00e4704d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e47055  e8668a5cff              CALL 0x0040fac0
00e4705a  488d0d5f43cb00          LEA RCX,[0x1afb3c0]
00e47061  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e47069  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4706d  833d6c25450100          CMP dword ptr [0x022995e0],0x0
00e47074  7410                    JZ 0x00e47086
00e47076  e845cc62ff              CALL 0x00473cc0
00e4707b  498903                  MOV qword ptr [R11],RAX
00e4707e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e47082  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e47086  48894248                MOV qword ptr [RDX + 0x48],RAX
00e4708a  488d052ff42000          LEA RAX,[0x10564c0]
00e47091  e8eab25cff              CALL 0x00412380
00e47096  4889842410020000        MOV qword ptr [RSP + 0x210],RAX
00e4709e  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00e470a6  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e470ad  488d1dece60c00          LEA RBX,[0xf157a0]
00e470b4  4889c6                  MOV RSI,RAX
00e470b7  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e470bf  4889f1                  MOV RCX,RSI
00e470c2  ffd2                    CALL RDX
00e470c4  4885c0                  TEST RAX,RAX
00e470c7  0f841e010000            JZ 0x00e471eb
00e470cd  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e470d1  4889d8                  MOV RAX,RBX
00e470d4  ffd1                    CALL RCX
00e470d6  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e470de  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e470e6  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00e470ee  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e470f5  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e470fd  ffd2                    CALL RDX
00e470ff  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e47107  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e4710f  488d050a521000          LEA RAX,[0xf4c320]
00e47116  e865b25cff              CALL 0x00412380
00e4711b  48898424f0010000        MOV qword ptr [RSP + 0x1f0],RAX
00e47123  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e4712b  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e47133  e8e88b5cff              CALL 0x0040fd20
00e47138  488d0d81330f00          LEA RCX,[0xf3a4c0]
00e4713f  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e47147  48890a                  MOV qword ptr [RDX],RCX
00e4714a  833d8f24450100          CMP dword ptr [0x022995e0],0x0
00e47151  7410                    JZ 0x00e47163
00e47153  e868cb62ff              CALL 0x00473cc0
00e47158  498903                  MOV qword ptr [R11],RAX
00e4715b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e4715f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e47163  48894208                MOV qword ptr [RDX + 0x8],RAX
00e47167  488b8424f8010000        MOV RAX,qword ptr [RSP + 0x1f8]
00e4716f  488b9c2450010000        MOV RBX,qword ptr [RSP + 0x150]
00e47177  e8a48b5cff              CALL 0x0040fd20
00e4717c  488d0d3d330f00          LEA RCX,[0xf3a4c0]
00e47183  488b9424f0010000        MOV RDX,qword ptr [RSP + 0x1f0]
00e4718b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e4718f  833d4a24450100          CMP dword ptr [0x022995e0],0x0
00e47196  7410                    JZ 0x00e471a8
00e47198  e823cb62ff              CALL 0x00473cc0
00e4719d  498903                  MOV qword ptr [R11],RAX
00e471a0  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e471a4  4d894308                MOV qword ptr [R11 + 0x8],R8
00e471a8  48894218                MOV qword ptr [RDX + 0x18],RAX
00e471ac  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e471b4  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e471bc  4889d1                  MOV RCX,RDX
00e471bf  bf02000000              MOV EDI,0x2
00e471c4  4889fe                  MOV RSI,RDI
00e471c7  e8d44cedff              CALL 0x00d1bea0
00e471cc  b890010000              MOV EAX,0x190
00e471d1  bbe9030000              MOV EBX,0x3e9
00e471d6  488d0dff272d00          LEA RCX,[0x11199dc]
00e471dd  bf24000000              MOV EDI,0x24
00e471e2  4881c460060000          ADD RSP,0x660
00e471e9  5d                      POP RBP
00e471ea  c3                      RET
00e471eb  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00e471f3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e471fa  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e47202  ffd2                    CALL RDX
00e47204  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e4720c  488d05cd351c00          LEA RAX,[0x100a7e0]
00e47213  e868b15cff              CALL 0x00412380
00e47218  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e47220  48894808                MOV qword ptr [RAX + 0x8],RCX
00e47224  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e4722c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e47230  833da923450100          CMP dword ptr [0x022995e0],0x0
00e47237  750a                    JNZ 0x00e47243
00e47239  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e47241  eb10                    JMP 0x00e47253
00e47243  e858ca62ff              CALL 0x00473ca0
00e47248  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e47250  498913                  MOV qword ptr [R11],RDX
00e47253  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e4725b  488910                  MOV qword ptr [RAX],RDX
00e4725e  488d1d3bf8ca00          LEA RBX,[0x1af6aa0]
00e47265  4889c1                  MOV RCX,RAX
00e47268  488d0531ed1500          LEA RAX,[0xfa5fa0]
00e4726f  e80c8d5cff              CALL 0x0040ff80
00e47274  4885c0                  TEST RAX,RAX
00e47277  743c                    JZ 0x00e472b5
00e47279  488d0d20f8ca00          LEA RCX,[0x1af6aa0]
00e47280  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e47288  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e47290  4889942490020000        MOV qword ptr [RSP + 0x290],RDX
00e47298  488d05412c1c00          LEA RAX,[0x1009ee0]
00e4729f  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e472a7  e814885cff              CALL 0x0040fac0
00e472ac  488d0de540cb00          LEA RCX,[0x1afb398]
00e472b3  eb3a                    JMP 0x00e472ef
00e472b5  488d0de4f7ca00          LEA RCX,[0x1af6aa0]
00e472bc  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e472c4  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e472cc  4889942480020000        MOV qword ptr [RSP + 0x280],RDX
00e472d4  488d05a5571b00          LEA RAX,[0xffca80]
00e472db  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e472e3  e8d8875cff              CALL 0x0040fac0
00e472e8  488d0dd140cb00          LEA RCX,[0x1afb3c0]
00e472ef  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e472f7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e472fb  833dde22450100          CMP dword ptr [0x022995e0],0x0
00e47302  7410                    JZ 0x00e47314
00e47304  e8b7c962ff              CALL 0x00473cc0
00e47309  498903                  MOV qword ptr [R11],RAX
00e4730c  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e47310  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e47314  48894248                MOV qword ptr [RDX + 0x48],RAX
00e47318  488b9c2410020000        MOV RBX,qword ptr [RSP + 0x210]
00e47320  48c743080a000000        MOV qword ptr [RBX + 0x8],0xa
00e47328  833db122450100          CMP dword ptr [0x022995e0],0x0
00e4732f  740b                    JZ 0x00e4733c
00e47331  488b0b                  MOV RCX,qword ptr [RBX]
00e47334  e867c962ff              CALL 0x00473ca0
00e47339  49890b                  MOV qword ptr [R11],RCX
00e4733c  488d0d0d092b00          LEA RCX,[0x10f7c50]
00e47343  48890b                  MOV qword ptr [RBX],RCX
00e47346  488d0573f12000          LEA RAX,[0x10564c0]
00e4734d  e86e875cff              CALL 0x0040fac0
00e47352  4889c3                  MOV RBX,RAX
00e47355  488d0564f12000          LEA RAX,[0x10564c0]
00e4735c  0f1f4000                NOP dword ptr [RAX]
00e47360  e8fba86dff              CALL 0x00521c60
00e47365  48899c2420010000        MOV qword ptr [RSP + 0x120],RBX
00e4736d  48898c2428010000        MOV qword ptr [RSP + 0x128],RCX
00e47375  48898424b8010000        MOV qword ptr [RSP + 0x1b8],RAX
00e4737d  488b942478060000        MOV RDX,qword ptr [RSP + 0x678]
00e47385  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e4738c  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e47394  ffd6                    CALL RSI
00e47396  4889842400020000        MOV qword ptr [RSP + 0x200],RAX
00e4739e  488d053b341c00          LEA RAX,[0x100a7e0]
00e473a5  e8d6af5cff              CALL 0x00412380
00e473aa  488b8c2420010000        MOV RCX,qword ptr [RSP + 0x120]
00e473b2  48894808                MOV qword ptr [RAX + 0x8],RCX
00e473b6  488b8c2428010000        MOV RCX,qword ptr [RSP + 0x128]
00e473be  48894810                MOV qword ptr [RAX + 0x10],RCX
00e473c2  833d1722450100          CMP dword ptr [0x022995e0],0x0
00e473c9  750a                    JNZ 0x00e473d5
00e473cb  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e473d3  eb10                    JMP 0x00e473e5
00e473d5  e8c6c862ff              CALL 0x00473ca0
00e473da  488b9424b8010000        MOV RDX,qword ptr [RSP + 0x1b8]
00e473e2  498913                  MOV qword ptr [R11],RDX
00e473e5  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e473ed  488910                  MOV qword ptr [RAX],RDX
00e473f0  488d1da9f6ca00          LEA RBX,[0x1af6aa0]
00e473f7  4889c1                  MOV RCX,RAX
00e473fa  488d059feb1500          LEA RAX,[0xfa5fa0]
00e47401  e87a8b5cff              CALL 0x0040ff80
00e47406  4885c0                  TEST RAX,RAX
00e47409  743c                    JZ 0x00e47447
00e4740b  488d0d8ef6ca00          LEA RCX,[0x1af6aa0]
00e47412  48898c2488020000        MOV qword ptr [RSP + 0x288],RCX
00e4741a  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e47422  48898c2490020000        MOV qword ptr [RSP + 0x290],RCX
00e4742a  488d05af2a1c00          LEA RAX,[0x1009ee0]
00e47431  488d9c2488020000        LEA RBX,[RSP + 0x288]
00e47439  e882865cff              CALL 0x0040fac0
00e4743e  488d0d533fcb00          LEA RCX,[0x1afb398]
00e47445  eb3a                    JMP 0x00e47481
00e47447  488d0d52f6ca00          LEA RCX,[0x1af6aa0]
00e4744e  48898c2478020000        MOV qword ptr [RSP + 0x278],RCX
00e47456  488b8c2470010000        MOV RCX,qword ptr [RSP + 0x170]
00e4745e  48898c2480020000        MOV qword ptr [RSP + 0x280],RCX
00e47466  488d0513561b00          LEA RAX,[0xffca80]
00e4746d  488d9c2478020000        LEA RBX,[RSP + 0x278]
00e47475  e846865cff              CALL 0x0040fac0
00e4747a  488d0d3f3fcb00          LEA RCX,[0x1afb3c0]
00e47481  488b942400020000        MOV RDX,qword ptr [RSP + 0x200]
00e47489  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e4748d  833d4c21450100          CMP dword ptr [0x022995e0],0x0
00e47494  7410                    JZ 0x00e474a6
00e47496  e825c862ff              CALL 0x00473cc0
00e4749b  498903                  MOV qword ptr [R11],RAX
00e4749e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e474a2  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e474a6  48894248                MOV qword ptr [RDX + 0x48],RAX
00e474aa  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e474b2  488b01                  MOV RAX,qword ptr [RCX]
00e474b5  488b5908                MOV RBX,qword ptr [RCX + 0x8]
00e474b9  e862885cff              CALL 0x0040fd20
00e474be  488b8c2478060000        MOV RCX,qword ptr [RSP + 0x678]
00e474c6  488b9170010000          MOV RDX,qword ptr [RCX + 0x170]
00e474cd  488d1dee792a00          LEA RBX,[0x10eeec2]
00e474d4  488d3de52f0f00          LEA RDI,[0xf3a4c0]
00e474db  4889c6                  MOV RSI,RAX
00e474de  488b842480060000        MOV RAX,qword ptr [RSP + 0x680]
00e474e6  b905000000              MOV ECX,0x5
00e474eb  ffd2                    CALL RDX
00e474ed  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e474f5  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e474fd  0f1f00                  NOP dword ptr [RAX]
00e47500  e81b36edff              CALL 0x00d1ab20
00e47505  440f11bc24c8040000      MOVUPS xmmword ptr [RSP + 0x4c8],XMM15
00e4750e  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e47516  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4751f  90                      NOP
00e47520  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47525  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4752a  e853ce62ff              CALL 0x00474382
00e4752f  488b6d00                MOV RBP,qword ptr [RBP]
00e47533  488b8c2470060000        MOV RCX,qword ptr [RSP + 0x670]
00e4753b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e4753f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e47543  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e47547  4889c7                  MOV RDI,RAX
00e4754a  4889f0                  MOV RAX,RSI
00e4754d  4889de                  MOV RSI,RBX
00e47550  488b9c2478060000        MOV RBX,qword ptr [RSP + 0x678]
00e47558  488b8c2480060000        MOV RCX,qword ptr [RSP + 0x680]
00e47560  ffd2                    CALL RDX
00e47562  488b1424                MOV RDX,qword ptr [RSP]
00e47566  48899424c8040000        MOV qword ptr [RSP + 0x4c8],RDX
00e4756e  488dbc24d0040000        LEA RDI,[RSP + 0x4d0]
00e47576  488d742408              LEA RSI,[RSP + 0x8]
00e4757b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e47580  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47585  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4758a  e841d162ff              CALL 0x004746d0
00e4758f  488b6d00                MOV RBP,qword ptr [RBP]
00e47593  488b9424c8040000        MOV RDX,qword ptr [RSP + 0x4c8]
00e4759b  4889942440040000        MOV qword ptr [RSP + 0x440],RDX
00e475a3  488dbc2448040000        LEA RDI,[RSP + 0x448]
00e475ab  488db424d0040000        LEA RSI,[RSP + 0x4d0]
00e475b3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e475bc  0f1f4000                NOP dword ptr [RAX]
00e475c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e475c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e475ca  e801d162ff              CALL 0x004746d0
00e475cf  488b6d00                MOV RBP,qword ptr [RBP]
00e475d3  4885c0                  TEST RAX,RAX
00e475d6  752e                    JNZ 0x00e47606
00e475d8  488b942470040000        MOV RDX,qword ptr [RSP + 0x470]
00e475e0  488bb42478040000        MOV RSI,qword ptr [RSP + 0x478]
00e475e8  4889b42458010000        MOV qword ptr [RSP + 0x158],RSI
00e475f0  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00e475f8  31c0                    XOR EAX,EAX
00e475fa  b964000000              MOV ECX,0x64
00e475ff  bbc0d40100              MOV EBX,0x1d4c0
00e47604  eb43                    JMP 0x00e47649
00e47606  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00e4760e  488b1d83ad4101          MOV RBX,qword ptr [0x02262398]
00e47615  488d05a47c1400          LEA RAX,[0xf8f2c0]
00e4761c  0f1f4000                NOP dword ptr [RAX]
00e47620  e81bef5cff              CALL 0x00416540
00e47625  488b08                  MOV RCX,qword ptr [RAX]
00e47628  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e4762c  b8f4010000              MOV EAX,0x1f4
00e47631  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e47639  4881c460060000          ADD RSP,0x660
00e47640  5d                      POP RBP
00e47641  c3                      RET
00e47642  4883c220                ADD RDX,0x20
00e47646  48ffc0                  INC RAX
00e47649  48899c24c8000000        MOV qword ptr [RSP + 0xc8],RBX
00e47651  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e47659  0f1f8000000000          NOP dword ptr [RAX]
00e47660  4839f0                  CMP RAX,RSI
00e47663  0f8db1000000            JGE 0x00e4771a
00e47669  4c8b4208                MOV R8,qword ptr [RDX + 0x8]
00e4766d  4c8b4a10                MOV R9,qword ptr [RDX + 0x10]
00e47671  4c8b5218                MOV R10,qword ptr [RDX + 0x18]
00e47675  4c394708                CMP qword ptr [RDI + 0x8],R8
00e47679  75c7                    JNZ 0x00e47642
00e4767b  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e47683  48899424e8010000        MOV qword ptr [RSP + 0x1e8],RDX
00e4768b  4c89942448010000        MOV qword ptr [RSP + 0x148],R10
00e47693  4c898c2440010000        MOV qword ptr [RSP + 0x140],R9
00e4769b  488b02                  MOV RAX,qword ptr [RDX]
00e4769e  488b1f                  MOV RBX,qword ptr [RDI]
00e476a1  4c89c1                  MOV RCX,R8
00e476a4  e8d7005cff              CALL 0x00407780
00e476a9  84c0                    TEST AL,AL
00e476ab  7438                    JZ 0x00e476e5
00e476ad  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e476b5  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e476bd  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e476c5  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00e476cd  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e476d5  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e476dd  0f1f00                  NOP dword ptr [RAX]
00e476e0  e95dffffff              JMP 0x00e47642
00e476e5  488b842450010000        MOV RAX,qword ptr [RSP + 0x150]
00e476ed  488b9424e8010000        MOV RDX,qword ptr [RSP + 0x1e8]
00e476f5  488bb42458010000        MOV RSI,qword ptr [RSP + 0x158]
00e476fd  488bbc2410020000        MOV RDI,qword ptr [RSP + 0x210]
00e47705  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e4770d  488b9c24c8000000        MOV RBX,qword ptr [RSP + 0xc8]
00e47715  e928ffffff              JMP 0x00e47642
00e4771a  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e47722  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e4772a  e83133edff              CALL 0x00d1aa60
00e4772f  bb0a000000              MOV EBX,0xa
00e47734  e8275a64ff              CALL 0x0048d160
00e47739  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e47741  48899c24b8000000        MOV qword ptr [RSP + 0xb8],RBX
00e47749  440f11bc24b0020000      MOVUPS xmmword ptr [RSP + 0x2b0],XMM15
00e47752  440f11bc24c0020000      MOVUPS xmmword ptr [RSP + 0x2c0],XMM15
00e4775b  440f11bc24d0020000      MOVUPS xmmword ptr [RSP + 0x2d0],XMM15
00e47764  488dbc2450050000        LEA RDI,[RSP + 0x550]
00e4776c  488d7fd0                LEA RDI,[RDI + -0x30]
00e47770  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e47779  0f1f8000000000          NOP dword ptr [RAX]
00e47780  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47785  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4778a  e8bccb62ff              CALL 0x0047434b
00e4778f  488b6d00                MOV RBP,qword ptr [RBP]
00e47793  488d8c2450050000        LEA RCX,[RSP + 0x550]
00e4779b  48898c24c0020000        MOV qword ptr [RSP + 0x2c0],RCX
00e477a3  e8582e61ff              CALL 0x0045a600
00e477a8  898424bc020000          MOV dword ptr [RSP + 0x2bc],EAX
00e477af  488d05aa4a1400          LEA RAX,[0xf8c260]
00e477b6  488d9c24b0020000        LEA RBX,[RSP + 0x2b0]
00e477be  488d0d8a2d2a00          LEA RCX,[0x10ea54f]
00e477c5  bf04000000              MOV EDI,0x4
00e477ca  e891065dff              CALL 0x00417e60
00e477cf  48c7400804000000        MOV qword ptr [RAX + 0x8],0x4
00e477d7  833d021e450100          CMP dword ptr [0x022995e0],0x0
00e477de  6690                    NOP
00e477e0  740b                    JZ 0x00e477ed
00e477e2  488b10                  MOV RDX,qword ptr [RAX]
00e477e5  e8b6c462ff              CALL 0x00473ca0
00e477ea  498913                  MOV qword ptr [R11],RDX
00e477ed  488d155f2d2a00          LEA RDX,[0x10ea553]
00e477f4  488910                  MOV qword ptr [RAX],RDX
00e477f7  488d05624a1400          LEA RAX,[0xf8c260]
00e477fe  488d9c24b0020000        LEA RBX,[RSP + 0x2b0]
00e47806  488d0d3f212a00          LEA RCX,[0x10e994c]
00e4780d  bf03000000              MOV EDI,0x3
00e47812  e849065dff              CALL 0x00417e60
00e47817  48c7400806000000        MOV qword ptr [RAX + 0x8],0x6
00e4781f  833dba1d450100          CMP dword ptr [0x022995e0],0x0
00e47826  740b                    JZ 0x00e47833
00e47828  488b10                  MOV RDX,qword ptr [RAX]
00e4782b  e870c462ff              CALL 0x00473ca0
00e47830  498913                  MOV qword ptr [R11],RDX
00e47833  488d15d8ac2a00          LEA RDX,[0x10f2512]
00e4783a  488910                  MOV qword ptr [RAX],RDX
00e4783d  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47845  4c8b5a10                MOV R11,qword ptr [RDX + 0x10]
00e47849  4c8b6218                MOV R12,qword ptr [RDX + 0x18]
00e4784d  4c89a42458010000        MOV qword ptr [RSP + 0x158],R12
00e47855  31c0                    XOR EAX,EAX
00e47857  31c9                    XOR ECX,ECX
00e47859  488d9c24b0000000        LEA RBX,[RSP + 0xb0]
00e47861  31f6                    XOR ESI,ESI
00e47863  eb5e                    JMP 0x00e478c3
00e47865  488db424d0030000        LEA RSI,[RSP + 0x3d0]
00e4786d  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e47876  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e4787f  90                      NOP
00e47880  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47885  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4788a  e84fce62ff              CALL 0x004746de
00e4788f  488b6d00                MOV RBP,qword ptr [RBP]
00e47893  4c8b9c24e8010000        MOV R11,qword ptr [RSP + 0x1e8]
00e4789b  4983c370                ADD R11,0x70
00e4789f  4c8bac2450010000        MOV R13,qword ptr [RSP + 0x150]
00e478a7  49ffc5                  INC R13
00e478aa  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e478b2  4c8ba42458010000        MOV R12,qword ptr [RSP + 0x158]
00e478ba  4889de                  MOV RSI,RBX
00e478bd  4889c3                  MOV RBX,RAX
00e478c0  4c89e8                  MOV RAX,R13
00e478c3  4c39e0                  CMP RAX,R12
00e478c6  0f8d7e010000            JGE 0x00e47a4a
00e478cc  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00e478d4  48898c2408010000        MOV qword ptr [RSP + 0x108],RCX
00e478dc  48899c24b0010000        MOV qword ptr [RSP + 0x1b0],RBX
00e478e4  4c899c24e8010000        MOV qword ptr [RSP + 0x1e8],R11
00e478ec  488dbc2460030000        LEA RDI,[RSP + 0x360]
00e478f4  4889f0                  MOV RAX,RSI
00e478f7  4c89de                  MOV RSI,R11
00e478fa  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e47900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4790a  e8cfcd62ff              CALL 0x004746de
00e4790f  488b6d00                MOV RBP,qword ptr [RBP]
00e47913  488dbc24d0030000        LEA RDI,[RSP + 0x3d0]
00e4791b  488d7ff0                LEA RDI,[RDI + -0x10]
00e4791f  90                      NOP
00e47920  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47925  488d6c24f0              LEA RBP,[RSP + -0x10]
00e4792a  e857ca62ff              CALL 0x00474386
00e4792f  488b6d00                MOV RBP,qword ptr [RBP]
00e47933  488d5001                LEA RDX,[RAX + 0x1]
00e47937  4889942448010000        MOV qword ptr [RSP + 0x148],RDX
00e4793f  488b8c2460030000        MOV RCX,qword ptr [RSP + 0x360]
00e47947  488bbc2468030000        MOV RDI,qword ptr [RSP + 0x368]
00e4794f  488d050a491400          LEA RAX,[0xf8c260]
00e47956  488d9c24b0020000        LEA RBX,[RSP + 0x2b0]
00e4795e  6690                    NOP
00e47960  e85bfd5cff              CALL 0x004176c0
00e47965  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00e47969  4c8b00                  MOV R8,qword ptr [RAX]
00e4796c  4c898424d0030000        MOV qword ptr [RSP + 0x3d0],R8
00e47974  48899424d8030000        MOV qword ptr [RSP + 0x3d8],RDX
00e4797c  488b942470030000        MOV RDX,qword ptr [RSP + 0x370]
00e47984  4c8b842478030000        MOV R8,qword ptr [RSP + 0x378]
00e4798c  48899424e0030000        MOV qword ptr [RSP + 0x3e0],RDX
00e47994  4c898424e8030000        MOV qword ptr [RSP + 0x3e8],R8
00e4799c  488b8c2408010000        MOV RCX,qword ptr [RSP + 0x108]
00e479a4  488b9c2448010000        MOV RBX,qword ptr [RSP + 0x148]
00e479ac  4839d9                  CMP RCX,RBX
00e479af  720a                    JC 0x00e479bb
00e479b1  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e479b9  eb19                    JMP 0x00e479d4
00e479bb  488b8424b0010000        MOV RAX,qword ptr [RSP + 0x1b0]
00e479c3  bf01000000              MOV EDI,0x1
00e479c8  488d3551072200          LEA RSI,[0x1068120]
00e479cf  e80cdd60ff              CALL 0x004556e0
00e479d4  486bd370                IMUL RDX,RBX,0x70
00e479d8  488d3c02                LEA RDI,[RDX + RAX*0x1]
00e479dc  488d7f90                LEA RDI,[RDI + -0x70]
00e479e0  833df91b450100          CMP dword ptr [0x022995e0],0x0
00e479e7  0f8478feffff            JZ 0x00e47865
00e479ed  48898424e0010000        MOV qword ptr [RSP + 0x1e0],RAX
00e479f5  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00e479fd  48898c2438010000        MOV qword ptr [RSP + 0x138],RCX
00e47a05  4889bc24d8010000        MOV qword ptr [RSP + 0x1d8],RDI
00e47a0d  488d050c072200          LEA RAX,[0x1068120]
00e47a14  4889fb                  MOV RBX,RDI
00e47a17  488d8c24d0030000        LEA RCX,[RSP + 0x3d0]
00e47a1f  90                      NOP
00e47a20  e8fb105dff              CALL 0x00418b20
00e47a25  488b8424e0010000        MOV RAX,qword ptr [RSP + 0x1e0]
00e47a2d  488b8c2438010000        MOV RCX,qword ptr [RSP + 0x138]
00e47a35  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00e47a3d  488bbc24d8010000        MOV RDI,qword ptr [RSP + 0x1d8]
00e47a45  e91bfeffff              JMP 0x00e47865
00e47a4a  488b3a                  MOV RDI,qword ptr [RDX]
00e47a4d  4c8b5a08                MOV R11,qword ptr [RDX + 0x8]
00e47a51  4c8da424b0000000        LEA R12,[RSP + 0xb0]
00e47a59  4c892424                MOV qword ptr [RSP],R12
00e47a5d  440f117c2408            MOVUPS xmmword ptr [RSP + 0x8],XMM15
00e47a63  488b842470060000        MOV RAX,qword ptr [RSP + 0x670]
00e47a6b  4989d8                  MOV R8,RBX
00e47a6e  4989f1                  MOV R9,RSI
00e47a71  4989ca                  MOV R10,RCX
00e47a74  488b9c2478060000        MOV RBX,qword ptr [RSP + 0x678]
00e47a7c  488b8c2480060000        MOV RCX,qword ptr [RSP + 0x680]
00e47a84  4c89de                  MOV RSI,R11
00e47a87  e8d4c90100              CALL 0x00e64460
00e47a8c  48898424d0000000        MOV qword ptr [RSP + 0xd0],RAX
00e47a94  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47a9c  48837a0806              CMP qword ptr [RDX + 0x8],0x6
00e47aa1  7c27                    JL 0x00e47aca
00e47aa3  488b02                  MOV RAX,qword ptr [RDX]
00e47aa6  488d1d59aa2a00          LEA RBX,[0x10f2506]
00e47aad  b906000000              MOV ECX,0x6
00e47ab2  e8c9fc5bff              CALL 0x00407780
00e47ab7  84c0                    TEST AL,AL
00e47ab9  7407                    JZ 0x00e47ac2
00e47abb  ba01000000              MOV EDX,0x1
00e47ac0  eb29                    JMP 0x00e47aeb
00e47ac2  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47aca  488b02                  MOV RAX,qword ptr [RDX]
00e47acd  488b5a08                MOV RBX,qword ptr [RDX + 0x8]
00e47ad1  488d0d34aa2a00          LEA RCX,[0x10f250c]
00e47ad8  bf06000000              MOV EDI,0x6
00e47add  0f1f00                  NOP dword ptr [RAX]
00e47ae0  e81bd76cff              CALL 0x00515200
00e47ae5  4885c0                  TEST RAX,RAX
00e47ae8  0f9dc2                  SETGE DL
00e47aeb  84d2                    TEST DL,DL
00e47aed  740f                    JZ 0x00e47afe
00e47aef  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47af7  b800040000              MOV EAX,0x400
00e47afc  eb44                    JMP 0x00e47b42
00e47afe  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47b06  48837a0803              CMP qword ptr [RDX + 0x8],0x3
00e47b0b  7d04                    JGE 0x00e47b11
00e47b0d  31c0                    XOR EAX,EAX
00e47b0f  eb31                    JMP 0x00e47b42
00e47b11  488b02                  MOV RAX,qword ptr [RDX]
00e47b14  488d1d281e2a00          LEA RBX,[0x10e9943]
00e47b1b  b903000000              MOV ECX,0x3
00e47b20  e85bfc5bff              CALL 0x00407780
00e47b25  84c0                    TEST AL,AL
00e47b27  740f                    JZ 0x00e47b38
00e47b29  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47b31  b8a00f0000              MOV EAX,0xfa0
00e47b36  eb0a                    JMP 0x00e47b42
00e47b38  488b942410020000        MOV RDX,qword ptr [RSP + 0x210]
00e47b40  31c0                    XOR EAX,EAX
00e47b42  488b4a30                MOV RCX,qword ptr [RDX + 0x30]
00e47b46  4885c9                  TEST RCX,RCX
00e47b49  7403                    JZ 0x00e47b4e
00e47b4b  488b01                  MOV RAX,qword ptr [RCX]
00e47b4e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e47b56  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e47b5e  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e47b66  e8f53dedff              CALL 0x00d1b960
00e47b6b  48898424a8010000        MOV qword ptr [RSP + 0x1a8],RAX
00e47b73  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00e47b7c  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e47b84  488b19                  MOV RBX,qword ptr [RCX]
00e47b87  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e47b8b  488d3d6693ca00          LEA RDI,[0x1af0ef8]
00e47b92  be01000000              MOV ESI,0x1
00e47b97  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e47b9f  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e47ba7  4c8d1519732a00          LEA R10,[0x10eeec7]
00e47bae  41bb05000000            MOV R11D,0x5
00e47bb4  31c0                    XOR EAX,EAX
00e47bb6  4889d1                  MOV RCX,RDX
00e47bb9  e8221a61ff              CALL 0x004595e0
00e47bbe  6690                    NOP
00e47bc0  e85b815cff              CALL 0x0040fd20
00e47bc5  488d0df4280f00          LEA RCX,[0xf3a4c0]
00e47bcc  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e47bd4  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e47bdc  488d05017a2c00          LEA RAX,[0x110f5e4]
00e47be3  bb1d000000              MOV EBX,0x1d
00e47be8  bf01000000              MOV EDI,0x1
00e47bed  4889fe                  MOV RSI,RDI
00e47bf0  488d8c2468020000        LEA RCX,[RSP + 0x268]
00e47bf8  e8c3856bff              CALL 0x005001c0
00e47bfd  440f11bc2458020000      MOVUPS xmmword ptr [RSP + 0x258],XMM15
00e47c06  e815815cff              CALL 0x0040fd20
00e47c0b  488d0dae280f00          LEA RCX,[0xf3a4c0]
00e47c12  48898c2458020000        MOV qword ptr [RSP + 0x258],RCX
00e47c1a  4889842460020000        MOV qword ptr [RSP + 0x260],RAX
00e47c22  488b9424d0000000        MOV RDX,qword ptr [RSP + 0xd0]
00e47c2a  488bb42418010000        MOV RSI,qword ptr [RSP + 0x118]
00e47c32  488d3c16                LEA RDI,[RSI + RDX*0x1]
00e47c36  4889bc2458010000        MOV qword ptr [RSP + 0x158],RDI
00e47c3e  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e47c43  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e47c4c  488b8424a8010000        MOV RAX,qword ptr [RSP + 0x1a8]
00e47c54  31db                    XOR EBX,EBX
00e47c56  41b801000000            MOV R8D,0x1
00e47c5c  4d89c1                  MOV R9,R8
00e47c5f  31c9                    XOR ECX,ECX
00e47c61  31ff                    XOR EDI,EDI
00e47c63  488db42458020000        LEA RSI,[RSP + 0x258]
00e47c6b  e850dcc8ff              CALL 0x00ad58c0
00e47c70  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e47c78  488b19                  MOV RBX,qword ptr [RCX]
00e47c7b  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e47c7f  31c0                    XOR EAX,EAX
00e47c81  488d3d7092ca00          LEA RDI,[0x1af0ef8]
00e47c88  be01000000              MOV ESI,0x1
00e47c8d  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e47c95  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e47c9d  4c8d1523722a00          LEA R10,[0x10eeec7]
00e47ca4  41bb05000000            MOV R11D,0x5
00e47caa  4889d1                  MOV RCX,RDX
00e47cad  e82e1961ff              CALL 0x004595e0
00e47cb2  488b8c2470060000        MOV RCX,qword ptr [RSP + 0x670]
00e47cba  488b5110                MOV RDX,qword ptr [RCX + 0x10]
00e47cbe  488b7108                MOV RSI,qword ptr [RCX + 0x8]
00e47cc2  488bb680000000          MOV RSI,qword ptr [RSI + 0x80]
00e47cc9  488d3de861ca00          LEA RDI,[0x1aedeb8]
00e47cd0  41b8404b4c00            MOV R8D,0x4c4b40
00e47cd6  4989c1                  MOV R9,RAX
00e47cd9  4889d0                  MOV RAX,RDX
00e47cdc  4989da                  MOV R10,RBX
00e47cdf  4c89cb                  MOV RBX,R9
00e47ce2  4c89d1                  MOV RCX,R10
00e47ce5  4989f4                  MOV R12,RSI
00e47ce8  be01000000              MOV ESI,0x1
00e47ced  41ffd4                  CALL R12
00e47cf0  4885db                  TEST RBX,RBX
00e47cf3  0f8594080000            JNZ 0x00e4858d
00e47cf9  0f1f8000000000          NOP dword ptr [RAX]
00e47d00  84c0                    TEST AL,AL
00e47d02  0f84d5070000            JZ 0x00e484dd
00e47d08  e8f30569ff              CALL 0x004d8300
00e47d0d  4889842498020000        MOV qword ptr [RSP + 0x298],RAX
00e47d15  48899c24a0020000        MOV qword ptr [RSP + 0x2a0],RBX
00e47d1d  48898c24a8020000        MOV qword ptr [RSP + 0x2a8],RCX
00e47d25  488b842498020000        MOV RAX,qword ptr [RSP + 0x298]
00e47d2d  480fbae03f              BT RAX,0x3f
00e47d32  731a                    JNC 0x00e47d4e
00e47d34  4889c2                  MOV RDX,RAX
00e47d37  48d1e0                  SHL RAX,0x1
00e47d3a  48c1e81f                SHR RAX,0x1f
00e47d3e  49bc807fb1d70d000000    MOV R12,0xdd7b17f80
00e47d48  498d1c04                LEA RBX,[R12 + RAX*0x1]
00e47d4c  eb03                    JMP 0x00e47d51
00e47d4e  4889c2                  MOV RDX,RAX
00e47d51  4c8ba42410020000        MOV R12,qword ptr [RSP + 0x210]
00e47d59  4d8b2c24                MOV R13,qword ptr [R12]
00e47d5d  498b4c2408              MOV RCX,qword ptr [R12 + 0x8]
00e47d62  4c69fb00ca9a3b          IMUL R15,RBX,0x3b9aca00
00e47d69  81e2ffffff3f            AND EDX,0x3fffffff
00e47d6f  4863d2                  MOVSXD RDX,EDX
00e47d72  4c01fa                  ADD RDX,R15
00e47d75  4889942430010000        MOV qword ptr [RSP + 0x130],RDX
00e47d7d  49bf00001a3deb03b2a1    MOV R15,-0x5e4dfc14c2e60000
00e47d87  498d0417                LEA RAX,[R15 + RDX*0x1]
00e47d8b  48898424c0000000        MOV qword ptr [RSP + 0xc0],RAX
00e47d93  4c89eb                  MOV RBX,R13
00e47d96  488d3d5b91ca00          LEA RDI,[0x1af0ef8]
00e47d9d  be01000000              MOV ESI,0x1
00e47da2  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e47daa  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e47db2  4c8d151cbf2a00          LEA R10,[0x10f3cd5]
00e47db9  41bb07000000            MOV R11D,0x7
00e47dbf  31c0                    XOR EAX,EAX
00e47dc1  e81a1861ff              CALL 0x004595e0
00e47dc6  488b942470060000        MOV RDX,qword ptr [RSP + 0x670]
00e47dce  4c8b6210                MOV R12,qword ptr [RDX + 0x10]
00e47dd2  4c8b6a08                MOV R13,qword ptr [RDX + 0x8]
00e47dd6  4d8b6d48                MOV R13,qword ptr [R13 + 0x48]
00e47dda  4889d9                  MOV RCX,RBX
00e47ddd  4889c3                  MOV RBX,RAX
00e47de0  4c89e0                  MOV RAX,R12
00e47de3  41ffd5                  CALL R13
00e47de6  4885db                  TEST RBX,RBX
00e47de9  751a                    JNZ 0x00e47e05
00e47deb  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e47df3  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e47dfb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e47e00  e99b010000              JMP 0x00e47fa0
00e47e05  90                      NOP
00e47e06  488d0deb90ca00          LEA RCX,[0x1af0ef8]
00e47e0d  bf01000000              MOV EDI,0x1
00e47e12  31f6                    XOR ESI,ESI
00e47e14  49c7c0ffffffff          MOV R8,-0x1
00e47e1b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e47e20  e81b996cff              CALL 0x00511740
00e47e25  4885db                  TEST RBX,RBX
00e47e28  0f8657080000            JBE 0x00e48685
00e47e2e  48899c24b0000000        MOV qword ptr [RSP + 0xb0],RBX
00e47e36  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e47e3e  488b10                  MOV RDX,qword ptr [RAX]
00e47e41  488b5808                MOV RBX,qword ptr [RAX + 0x8]
00e47e45  b90a000000              MOV ECX,0xa
00e47e4a  bf40000000              MOV EDI,0x40
00e47e4f  4889d0                  MOV RAX,RDX
00e47e52  e8290664ff              CALL 0x00488480
00e47e57  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e47e5f  90                      NOP
00e47e60  4883fa01                CMP RDX,0x1
00e47e64  0f860b080000            JBE 0x00e48675
00e47e6a  48898424f0000000        MOV qword ptr [RSP + 0xf0],RAX
00e47e72  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e47e7a  488b4210                MOV RAX,qword ptr [RDX + 0x10]
00e47e7e  488b5a18                MOV RBX,qword ptr [RDX + 0x18]
00e47e82  b90a000000              MOV ECX,0xa
00e47e87  bf40000000              MOV EDI,0x40
00e47e8c  e8ef0564ff              CALL 0x00488480
00e47e91  488b9424b0000000        MOV RDX,qword ptr [RSP + 0xb0]
00e47e99  0f1f8000000000          NOP dword ptr [RAX]
00e47ea0  4883fa02                CMP RDX,0x2
00e47ea4  0f86be070000            JBE 0x00e48668
00e47eaa  48898424d8000000        MOV qword ptr [RSP + 0xd8],RAX
00e47eb2  488b942460010000        MOV RDX,qword ptr [RSP + 0x160]
00e47eba  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00e47ebe  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e47ec2  b90a000000              MOV ECX,0xa
00e47ec7  bf40000000              MOV EDI,0x40
00e47ecc  e8af0564ff              CALL 0x00488480
00e47ed1  488b942430010000        MOV RDX,qword ptr [RSP + 0x130]
00e47ed9  4829c2                  SUB RDX,RAX
00e47edc  48be00001a3deb03b2a1    MOV RSI,-0x5e4dfc14c2e60000
00e47ee6  4801f2                  ADD RDX,RSI
00e47ee9  488b8c24e8000000        MOV RCX,qword ptr [RSP + 0xe8]
00e47ef1  4889ce                  MOV RSI,RCX
00e47ef4  480faff2                IMUL RSI,RDX
00e47ef8  4989f0                  MOV R8,RSI
00e47efb  48c1fe3f                SAR RSI,0x3f
00e47eff  48b88988888888888888    MOV RAX,-0x7777777777777777
00e47f09  4889d3                  MOV RBX,RDX
00e47f0c  49f7e8                  IMUL R8
00e47f0f  4c01c2                  ADD RDX,R8
00e47f12  48c1fa05                SAR RDX,0x5
00e47f16  4829f2                  SUB RDX,RSI
00e47f19  4889d6                  MOV RSI,RDX
00e47f1c  48c1fa3f                SAR RDX,0x3f
00e47f20  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00e47f2a  4889d7                  MOV RDI,RDX
00e47f2d  48f7ee                  IMUL RSI
00e47f30  48c1fa1c                SAR RDX,0x1c
00e47f34  4829fa                  SUB RDX,RDI
00e47f37  488bb424f0000000        MOV RSI,qword ptr [RSP + 0xf0]
00e47f3f  4801f2                  ADD RDX,RSI
00e47f42  488bb424c8000000        MOV RSI,qword ptr [RSP + 0xc8]
00e47f4a  480fafde                IMUL RBX,RSI
00e47f4e  48b88988888888888888    MOV RAX,-0x7777777777777777
00e47f58  4889d7                  MOV RDI,RDX
00e47f5b  48f7eb                  IMUL RBX
00e47f5e  4801da                  ADD RDX,RBX
00e47f61  48c1fa05                SAR RDX,0x5
00e47f65  48c1fb3f                SAR RBX,0x3f
00e47f69  4829da                  SUB RDX,RBX
00e47f6c  48b8cc525a9ba02fb844    MOV RAX,0x44b82fa09b5a52cc
00e47f76  4889d3                  MOV RBX,RDX
00e47f79  48f7ea                  IMUL RDX
00e47f7c  48c1fa1c                SAR RDX,0x1c
00e47f80  48c1fb3f                SAR RBX,0x3f
00e47f84  4829da                  SUB RDX,RBX
00e47f87  4c8b8424d8000000        MOV R8,qword ptr [RSP + 0xd8]
00e47f8f  4c01c2                  ADD RDX,R8
00e47f92  4839f9                  CMP RCX,RDI
00e47f95  480f4fcf                CMOVG RCX,RDI
00e47f99  4839d6                  CMP RSI,RDX
00e47f9c  480f4ff2                CMOVG RSI,RDX
00e47fa0  4889b424e0000000        MOV qword ptr [RSP + 0xe0],RSI
00e47fa8  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e47fb0  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e47fb8  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e47fc0  e89b39edff              CALL 0x00d1b960
00e47fc5  4889842498010000        MOV qword ptr [RSP + 0x198],RAX
00e47fcd  488dbc2410030000        LEA RDI,[RSP + 0x310]
00e47fd5  488d7fd0                LEA RDI,[RDI + -0x30]
00e47fd9  0f1f8000000000          NOP dword ptr [RAX]
00e47fe0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e47fe5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e47fea  e8a1c362ff              CALL 0x00474390
00e47fef  488b6d00                MOV RBP,qword ptr [RBP]
00e47ff3  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e47ffb  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e48000  e89b7c5cff              CALL 0x0040fca0
00e48005  488d0df4260f00          LEA RCX,[0xf3a700]
00e4800c  48898c2410030000        MOV qword ptr [RSP + 0x310],RCX
00e48014  4889842418030000        MOV qword ptr [RSP + 0x318],RAX
00e4801c  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e48024  e8777c5cff              CALL 0x0040fca0
00e48029  488d0d10260f00          LEA RCX,[0xf3a640]
00e48030  48898c2420030000        MOV qword ptr [RSP + 0x320],RCX
00e48038  4889842428030000        MOV qword ptr [RSP + 0x328],RAX
00e48040  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e48048  e8537c5cff              CALL 0x0040fca0
00e4804d  488d0dec250f00          LEA RCX,[0xf3a640]
00e48054  48898c2430030000        MOV qword ptr [RSP + 0x330],RCX
00e4805c  4889842438030000        MOV qword ptr [RSP + 0x338],RAX
00e48064  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e4806c  e82f7c5cff              CALL 0x0040fca0
00e48071  488d0d88260f00          LEA RCX,[0xf3a700]
00e48078  48898c2440030000        MOV qword ptr [RSP + 0x340],RCX
00e48080  4889842448030000        MOV qword ptr [RSP + 0x348],RAX
00e48088  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e48090  e80b7c5cff              CALL 0x0040fca0
00e48095  488d0d64260f00          LEA RCX,[0xf3a700]
00e4809c  48898c2450030000        MOV qword ptr [RSP + 0x350],RCX
00e480a4  4889842458030000        MOV qword ptr [RSP + 0x358],RAX
00e480ac  488d0548e02e00          LEA RAX,[0x11360fb]
00e480b3  bb4a000000              MOV EBX,0x4a
00e480b8  bf05000000              MOV EDI,0x5
00e480bd  4889fe                  MOV RSI,RDI
00e480c0  488d8c2410030000        LEA RCX,[RSP + 0x310]
00e480c8  e8f3806bff              CALL 0x005001c0
00e480cd  440f11bc2438020000      MOVUPS xmmword ptr [RSP + 0x238],XMM15
00e480d6  e8457c5cff              CALL 0x0040fd20
00e480db  488d0dde230f00          LEA RCX,[0xf3a4c0]
00e480e2  48898c2438020000        MOV qword ptr [RSP + 0x238],RCX
00e480ea  4889842440020000        MOV qword ptr [RSP + 0x240],RAX
00e480f2  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e480f7  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e48100  488b842498010000        MOV RAX,qword ptr [RSP + 0x198]
00e48108  31db                    XOR EBX,EBX
00e4810a  31ff                    XOR EDI,EDI
00e4810c  488db42438020000        LEA RSI,[RSP + 0x238]
00e48114  41b801000000            MOV R8D,0x1
00e4811a  4d89c1                  MOV R9,R8
00e4811d  31c9                    XOR ECX,ECX
00e4811f  90                      NOP
00e48120  e89bd7c8ff              CALL 0x00ad58c0
00e48125  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4812d  4885c0                  TEST RAX,RAX
00e48130  0f8ec6020000            JLE 0x00e483fc
00e48136  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e4813e  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e48146  4839d1                  CMP RCX,RDX
00e48149  0f8d4c010000            JGE 0x00e4829b
00e4814f  4885c0                  TEST RAX,RAX
00e48152  0f8ea4020000            JLE 0x00e483fc
00e48158  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e48160  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e48168  e8f337edff              CALL 0x00d1b960
00e4816d  4889842488010000        MOV qword ptr [RSP + 0x188],RAX
00e48175  440f11bc24e0020000      MOVUPS xmmword ptr [RSP + 0x2e0],XMM15
00e4817e  440f11bc24f0020000      MOVUPS xmmword ptr [RSP + 0x2f0],XMM15
00e48187  440f11bc2400030000      MOVUPS xmmword ptr [RSP + 0x300],XMM15
00e48190  488b8424d0000000        MOV RAX,qword ptr [RSP + 0xd0]
00e48198  e8037b5cff              CALL 0x0040fca0
00e4819d  488d0d9c240f00          LEA RCX,[0xf3a640]
00e481a4  48898c24e0020000        MOV qword ptr [RSP + 0x2e0],RCX
00e481ac  48898424e8020000        MOV qword ptr [RSP + 0x2e8],RAX
00e481b4  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00e481bc  0f1f4000                NOP dword ptr [RAX]
00e481c0  e8db7a5cff              CALL 0x0040fca0
00e481c5  488d0d74240f00          LEA RCX,[0xf3a640]
00e481cc  48898c24f0020000        MOV qword ptr [RSP + 0x2f0],RCX
00e481d4  48898424f8020000        MOV qword ptr [RSP + 0x2f8],RAX
00e481dc  488b8424e0000000        MOV RAX,qword ptr [RSP + 0xe0]
00e481e4  e8b77a5cff              CALL 0x0040fca0
00e481e9  488d0d10250f00          LEA RCX,[0xf3a700]
00e481f0  48898c2400030000        MOV qword ptr [RSP + 0x300],RCX
00e481f8  4889842408030000        MOV qword ptr [RSP + 0x308],RAX
00e48200  488d0556b62e00          LEA RAX,[0x113385d]
00e48207  bb42000000              MOV EBX,0x42
00e4820c  488d8c24e0020000        LEA RCX,[RSP + 0x2e0]
00e48214  bf03000000              MOV EDI,0x3
00e48219  4889fe                  MOV RSI,RDI
00e4821c  0f1f4000                NOP dword ptr [RAX]
00e48220  e89b7f6bff              CALL 0x005001c0
00e48225  440f11bc2418020000      MOVUPS xmmword ptr [RSP + 0x218],XMM15
00e4822e  e8ed7a5cff              CALL 0x0040fd20
00e48233  488d0d86220f00          LEA RCX,[0xf3a4c0]
00e4823a  48898c2418020000        MOV qword ptr [RSP + 0x218],RCX
00e48242  4889842420020000        MOV qword ptr [RSP + 0x220],RAX
00e4824a  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e4824f  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e48258  488b842488010000        MOV RAX,qword ptr [RSP + 0x188]
00e48260  31db                    XOR EBX,EBX
00e48262  31c9                    XOR ECX,ECX
00e48264  31ff                    XOR EDI,EDI
00e48266  488db42418020000        LEA RSI,[RSP + 0x218]
00e4826e  41b801000000            MOV R8D,0x1
00e48274  4d89c1                  MOV R9,R8
00e48277  e844d6c8ff              CALL 0x00ad58c0
00e4827c  b8ad010000              MOV EAX,0x1ad
00e48281  bbed030000              MOV EBX,0x3ed
00e48286  488d0d8b5f2d00          LEA RCX,[0x111e218]
00e4828d  bf27000000              MOV EDI,0x27
00e48292  4881c460060000          ADD RSP,0x660
00e48299  5d                      POP RBP
00e4829a  c3                      RET
00e4829b  48ffc8                  DEC RAX
00e4829e  bb0a000000              MOV EBX,0xa
00e482a3  e8b84e64ff              CALL 0x0048d160
00e482a8  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e482b0  48899c2450010000        MOV qword ptr [RSP + 0x150],RBX
00e482b8  488b8c24e0000000        MOV RCX,qword ptr [RSP + 0xe0]
00e482c0  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e482c8  4829d1                  SUB RCX,RDX
00e482cb  4889c8                  MOV RAX,RCX
00e482ce  bb0a000000              MOV EBX,0xa
00e482d3  e8884e64ff              CALL 0x0048d160
00e482d8  48898424f8010000        MOV qword ptr [RSP + 0x1f8],RAX
00e482e0  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e482e8  488b8424c0000000        MOV RAX,qword ptr [RSP + 0xc0]
00e482f0  bb0a000000              MOV EBX,0xa
00e482f5  e8664e64ff              CALL 0x0048d160
00e482fa  48898424d0010000        MOV qword ptr [RSP + 0x1d0],RAX
00e48302  48899c2448010000        MOV qword ptr [RSP + 0x148],RBX
00e4830a  488b8c2410020000        MOV RCX,qword ptr [RSP + 0x210]
00e48312  488b11                  MOV RDX,qword ptr [RCX]
00e48315  488b4908                MOV RCX,qword ptr [RCX + 0x8]
00e48319  488d3dd88bca00          LEA RDI,[0x1af0ef8]
00e48320  be01000000              MOV ESI,0x1
00e48325  4c8b842468010000        MOV R8,qword ptr [RSP + 0x168]
00e4832d  4c8b8c24b8000000        MOV R9,qword ptr [RSP + 0xb8]
00e48335  4c8d1599b92a00          LEA R10,[0x10f3cd5]
00e4833c  41bb07000000            MOV R11D,0x7
00e48342  31c0                    XOR EAX,EAX
00e48344  4889d3                  MOV RBX,RDX
00e48347  e8941261ff              CALL 0x004595e0
00e4834c  48898424c8010000        MOV qword ptr [RSP + 0x1c8],RAX
00e48354  48899c2440010000        MOV qword ptr [RSP + 0x140],RBX
00e4835c  488b8c24d0010000        MOV RCX,qword ptr [RSP + 0x1d0]
00e48364  48890c24                MOV qword ptr [RSP],RCX
00e48368  488b8c2448010000        MOV RCX,qword ptr [RSP + 0x148]
00e48370  48894c2408              MOV qword ptr [RSP + 0x8],RCX
00e48375  488b8c2450010000        MOV RCX,qword ptr [RSP + 0x150]
00e4837d  488d3d748bca00          LEA RDI,[0x1af0ef8]
00e48384  be01000000              MOV ESI,0x1
00e48389  4c8b8424f8010000        MOV R8,qword ptr [RSP + 0x1f8]
00e48391  4c8b8c2458010000        MOV R9,qword ptr [RSP + 0x158]
00e48399  4989fa                  MOV R10,RDI
00e4839c  4989f3                  MOV R11,RSI
00e4839f  31c0                    XOR EAX,EAX
00e483a1  488b9c2408020000        MOV RBX,qword ptr [RSP + 0x208]
00e483a9  e8321361ff              CALL 0x004596e0
00e483ae  488b8c2470060000        MOV RCX,qword ptr [RSP + 0x670]
00e483b6  488b5108                MOV RDX,qword ptr [RCX + 0x8]
00e483ba  488b4910                MOV RCX,qword ptr [RCX + 0x10]
00e483be  488b5278                MOV RDX,qword ptr [RDX + 0x78]
00e483c2  4889c7                  MOV RDI,RAX
00e483c5  4889de                  MOV RSI,RBX
00e483c8  49b8005847f80d000000    MOV R8,0xdf8475800
00e483d2  4889c8                  MOV RAX,RCX
00e483d5  488b9c24c8010000        MOV RBX,qword ptr [RSP + 0x1c8]
00e483dd  488b8c2440010000        MOV RCX,qword ptr [RSP + 0x140]
00e483e5  ffd2                    CALL RDX
00e483e7  b8c8000000              MOV EAX,0xc8
00e483ec  31db                    XOR EBX,EBX
00e483ee  31c9                    XOR ECX,ECX
00e483f0  4889df                  MOV RDI,RBX
00e483f3  4881c460060000          ADD RSP,0x660
00e483fa  5d                      POP RBP
00e483fb  c3                      RET
00e483fc  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e48404  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e4840c  e84f35edff              CALL 0x00d1b960
00e48411  4889842490010000        MOV qword ptr [RSP + 0x190],RAX
00e48419  440f11bc2468020000      MOVUPS xmmword ptr [RSP + 0x268],XMM15
00e48422  488b8424f8000000        MOV RAX,qword ptr [RSP + 0xf8]
00e4842a  e871785cff              CALL 0x0040fca0
00e4842f  488d0dca220f00          LEA RCX,[0xf3a700]
00e48436  48898c2468020000        MOV qword ptr [RSP + 0x268],RCX
00e4843e  4889842470020000        MOV qword ptr [RSP + 0x270],RAX
00e48446  488d05b1cf2c00          LEA RAX,[0x11153fe]
00e4844d  bb21000000              MOV EBX,0x21
00e48452  488d8c2468020000        LEA RCX,[RSP + 0x268]
00e4845a  bf01000000              MOV EDI,0x1
00e4845f  4889fe                  MOV RSI,RDI
00e48462  e8597d6bff              CALL 0x005001c0
00e48467  440f11bc2428020000      MOVUPS xmmword ptr [RSP + 0x228],XMM15
00e48470  e8ab785cff              CALL 0x0040fd20
00e48475  488d0d44200f00          LEA RCX,[0xf3a4c0]
00e4847c  48898c2428020000        MOV qword ptr [RSP + 0x228],RCX
00e48484  4889842430020000        MOV qword ptr [RSP + 0x230],RAX
00e4848c  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e48491  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4849a  488b842490010000        MOV RAX,qword ptr [RSP + 0x190]
00e484a2  31db                    XOR EBX,EBX
00e484a4  31c9                    XOR ECX,ECX
00e484a6  31ff                    XOR EDI,EDI
00e484a8  488db42428020000        LEA RSI,[RSP + 0x228]
00e484b0  41b801000000            MOV R8D,0x1
00e484b6  4d89c1                  MOV R9,R8
00e484b9  e802d4c8ff              CALL 0x00ad58c0
00e484be  b8ad010000              MOV EAX,0x1ad
00e484c3  bbed030000              MOV EBX,0x3ed
00e484c8  488d0d912d2d00          LEA RCX,[0x111b260]
00e484cf  bf25000000              MOV EDI,0x25
00e484d4  4881c460060000          ADD RSP,0x660
00e484db  5d                      POP RBP
00e484dc  c3                      RET
00e484dd  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e484e5  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e484ed  e86e34edff              CALL 0x00d1b960
00e484f2  48898424a0010000        MOV qword ptr [RSP + 0x1a0],RAX
00e484fa  bb14000000              MOV EBX,0x14
00e484ff  31c9                    XOR ECX,ECX
00e48501  31ff                    XOR EDI,EDI
00e48503  4889fe                  MOV RSI,RDI
00e48506  488d05d7af2b00          LEA RAX,[0x11034e4]
00e4850d  e8ae7c6bff              CALL 0x005001c0
00e48512  440f11bc2448020000      MOVUPS xmmword ptr [RSP + 0x248],XMM15
00e4851b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e48520  e8fb775cff              CALL 0x0040fd20
00e48525  488d0d941f0f00          LEA RCX,[0xf3a4c0]
00e4852c  48898c2448020000        MOV qword ptr [RSP + 0x248],RCX
00e48534  4889842450020000        MOV qword ptr [RSP + 0x250],RAX
00e4853c  440f113c24              MOVUPS xmmword ptr [RSP],XMM15
00e48541  48c744241000000000      MOV qword ptr [RSP + 0x10],0x0
00e4854a  488b8424a0010000        MOV RAX,qword ptr [RSP + 0x1a0]
00e48552  31db                    XOR EBX,EBX
00e48554  31c9                    XOR ECX,ECX
00e48556  31ff                    XOR EDI,EDI
00e48558  488db42448020000        LEA RSI,[RSP + 0x248]
00e48560  41b801000000            MOV R8D,0x1
00e48566  4d89c1                  MOV R9,R8
00e48569  e852d3c8ff              CALL 0x00ad58c0
00e4856e  b8ad010000              MOV EAX,0x1ad
00e48573  bbed030000              MOV EBX,0x3ed
00e48578  488d0de12c2d00          LEA RCX,[0x111b260]
00e4857f  bf25000000              MOV EDI,0x25
00e48584  4881c460060000          ADD RSP,0x660
00e4858b  5d                      POP RBP
00e4858c  c3                      RET
00e4858d  488b5318                MOV RDX,qword ptr [RBX + 0x18]
00e48591  4889c8                  MOV RAX,RCX
00e48594  ffd2                    CALL RDX
00e48596  4889842408020000        MOV qword ptr [RSP + 0x208],RAX
00e4859e  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00e485a6  488d05733d1000          LEA RAX,[0xf4c320]
00e485ad  e8ce9d5cff              CALL 0x00412380
00e485b2  48898424c0010000        MOV qword ptr [RSP + 0x1c0],RAX
00e485ba  488d0dff1e0f00          LEA RCX,[0xf3a4c0]
00e485c1  488908                  MOV qword ptr [RAX],RCX
00e485c4  488d158593ca00          LEA RDX,[0x1af1950]
00e485cb  48895008                MOV qword ptr [RAX + 0x8],RDX
00e485cf  488b9c2458010000        MOV RBX,qword ptr [RSP + 0x158]
00e485d7  488b842408020000        MOV RAX,qword ptr [RSP + 0x208]
00e485df  90                      NOP
00e485e0  e83b775cff              CALL 0x0040fd20
00e485e5  488d0dd41e0f00          LEA RCX,[0xf3a4c0]
00e485ec  488b9424c0010000        MOV RDX,qword ptr [RSP + 0x1c0]
00e485f4  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e485f8  833de10f450100          CMP dword ptr [0x022995e0],0x0
00e485ff  90                      NOP
00e48600  7410                    JZ 0x00e48612
00e48602  e8b9b662ff              CALL 0x00473cc0
00e48607  498903                  MOV qword ptr [R11],RAX
00e4860a  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e4860e  4d894308                MOV qword ptr [R11 + 0x8],R8
00e48612  48894218                MOV qword ptr [RDX + 0x18],RAX
00e48616  488b842478060000        MOV RAX,qword ptr [RSP + 0x678]
00e4861e  488b9c2480060000        MOV RBX,qword ptr [RSP + 0x680]
00e48626  4889d1                  MOV RCX,RDX
00e48629  bf02000000              MOV EDI,0x2
00e4862e  4889fe                  MOV RSI,RDI
00e48631  e86a38edff              CALL 0x00d1bea0
00e48636  488b1d5b9d4101          MOV RBX,qword ptr [0x02262398]
00e4863d  488d057c6c1400          LEA RAX,[0xf8f2c0]
00e48644  b9eb030000              MOV ECX,0x3eb
00e48649  e8f2de5cff              CALL 0x00416540
00e4864e  488b08                  MOV RCX,qword ptr [RAX]
00e48651  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e48655  b8f4010000              MOV EAX,0x1f4
00e4865a  bbeb030000              MOV EBX,0x3eb
00e4865f  4881c460060000          ADD RSP,0x660
00e48666  5d                      POP RBP
00e48667  c3                      RET
00e48668  b802000000              MOV EAX,0x2
00e4866d  4889c1                  MOV RCX,RAX
00e48670  e8ebb962ff              CALL 0x00474060
00e48675  b801000000              MOV EAX,0x1
00e4867a  4889c1                  MOV RCX,RAX
00e4867d  0f1f00                  NOP dword ptr [RAX]
00e48680  e8dbb962ff              CALL 0x00474060
00e48685  31c0                    XOR EAX,EAX
00e48687  4889c1                  MOV RCX,RAX
00e4868a  e8d1b962ff              CALL 0x00474060
00e48690  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e48695  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e4869a  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e4869f  90                      NOP
00e486a0  e83b9762ff              CALL 0x00471de0
00e486a5  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e486aa  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e486af  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e486b4  e9e7e7ffff              JMP 0x00e46ea0
