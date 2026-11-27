// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateThreadAndRun
// function_id: FUNC-0xe85180
// entry: 0xe85180  body_end(excl): 0xe85ce4
// instructions: 542

00e85180  4c8da42408fdffff        LEA R12,[RSP + -0x2f8]
00e85188  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00e8518c  0f86270b0000            JBE 0x00e85cb9
00e85192  55                      PUSH RBP
00e85193  4889e5                  MOV RBP,RSP
00e85196  4881ec70030000          SUB RSP,0x370
00e8519d  48899c2488030000        MOV qword ptr [RSP + 0x388],RBX
00e851a5  48898c2490030000        MOV qword ptr [RSP + 0x390],RCX
00e851ad  4889842480030000        MOV qword ptr [RSP + 0x380],RAX
00e851b5  488b9340010000          MOV RDX,qword ptr [RBX + 0x140]
00e851bc  4889c8                  MOV RAX,RCX
00e851bf  90                      NOP
00e851c0  ffd2                    CALL RDX
00e851c2  4883784000              CMP qword ptr [RAX + 0x40],0x0
00e851c7  7508                    JNZ 0x00e851d1
00e851c9  31c9                    XOR ECX,ECX
00e851cb  31db                    XOR EBX,EBX
00e851cd  31c0                    XOR EAX,EAX
00e851cf  eb42                    JMP 0x00e85213
00e851d1  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00e851d9  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e851e0  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e851e8  ffd2                    CALL RDX
00e851ea  488b5840                MOV RBX,qword ptr [RAX + 0x40]
00e851ee  488b4848                MOV RCX,qword ptr [RAX + 0x48]
00e851f2  48898c2470010000        MOV qword ptr [RSP + 0x170],RCX
00e851fa  488d059f081200          LEA RAX,[0xfa5aa0]
00e85201  e87aac58ff              CALL 0x0040fe80
00e85206  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e8520e  e80dc95fff              CALL 0x00481b20
00e85213  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e8521b  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e85223  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e8522b  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e85233  488bb240010000          MOV RSI,qword ptr [RDX + 0x140]
00e8523a  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e85242  ffd6                    CALL RSI
00e85244  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e8524c  488d058d551800          LEA RAX,[0x100a7e0]
00e85253  e828d158ff              CALL 0x00412380
00e85258  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e85260  48894808                MOV qword ptr [RAX + 0x8],RCX
00e85264  488b9424f8000000        MOV RDX,qword ptr [RSP + 0xf8]
00e8526c  48895010                MOV qword ptr [RAX + 0x10],RDX
00e85270  833d6943410100          CMP dword ptr [0x022995e0],0x0
00e85277  750a                    JNZ 0x00e85283
00e85279  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e85281  eb10                    JMP 0x00e85293
00e85283  e818ea5eff              CALL 0x00473ca0
00e85288  488bb42438010000        MOV RSI,qword ptr [RSP + 0x138]
00e85290  498933                  MOV qword ptr [R11],RSI
00e85293  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00e8529b  488930                  MOV qword ptr [RAX],RSI
00e8529e  488d1dfb17c700          LEA RBX,[0x1af6aa0]
00e852a5  4889c1                  MOV RCX,RAX
00e852a8  488d05f10c1200          LEA RAX,[0xfa5fa0]
00e852af  e8ccac58ff              CALL 0x0040ff80
00e852b4  4885c0                  TEST RAX,RAX
00e852b7  7445                    JZ 0x00e852fe
00e852b9  440f11bc2490010000      MOVUPS xmmword ptr [RSP + 0x190],XMM15
00e852c2  488d0dd717c700          LEA RCX,[0x1af6aa0]
00e852c9  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e852d1  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e852d9  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00e852e1  488d05f84b1800          LEA RAX,[0x1009ee0]
00e852e8  488d9c2490010000        LEA RBX,[RSP + 0x190]
00e852f0  e8cba758ff              CALL 0x0040fac0
00e852f5  488d0d9c60c700          LEA RCX,[0x1afb398]
00e852fc  eb43                    JMP 0x00e85341
00e852fe  440f11bc2480010000      MOVUPS xmmword ptr [RSP + 0x180],XMM15
00e85307  488d0d9217c700          LEA RCX,[0x1af6aa0]
00e8530e  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e85316  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00e8531e  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e85326  488d0553771700          LEA RAX,[0xffca80]
00e8532d  488d9c2480010000        LEA RBX,[RSP + 0x180]
00e85335  e886a758ff              CALL 0x0040fac0
00e8533a  488d0d7f60c700          LEA RCX,[0x1afb3c0]
00e85341  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e85349  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e8534d  833d8c42410100          CMP dword ptr [0x022995e0],0x0
00e85354  7410                    JZ 0x00e85366
00e85356  e865e95eff              CALL 0x00473cc0
00e8535b  498903                  MOV qword ptr [R11],RAX
00e8535e  488b4a48                MOV RCX,qword ptr [RDX + 0x48]
00e85362  49894b08                MOV qword ptr [R11 + 0x8],RCX
00e85366  48894248                MOV qword ptr [RDX + 0x48],RAX
00e8536a  488d050f9f1f00          LEA RAX,[0x107f280]
00e85371  e80ad058ff              CALL 0x00412380
00e85376  4889842478010000        MOV qword ptr [RSP + 0x178],RAX
00e8537e  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00e85386  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00e8538d  488d1dcc150900          LEA RBX,[0xf16960]
00e85394  4889c6                  MOV RSI,RAX
00e85397  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e8539f  4889f1                  MOV RCX,RSI
00e853a2  ffd2                    CALL RDX
00e853a4  4885c0                  TEST RAX,RAX
00e853a7  0f841e010000            JZ 0x00e854cb
00e853ad  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00e853b1  4889d8                  MOV RAX,RBX
00e853b4  ffd1                    CALL RCX
00e853b6  4889842470010000        MOV qword ptr [RSP + 0x170],RAX
00e853be  48899c2410010000        MOV qword ptr [RSP + 0x110],RBX
00e853c6  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00e853ce  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00e853d5  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e853dd  ffd2                    CALL RDX
00e853df  4889842460010000        MOV qword ptr [RSP + 0x160],RAX
00e853e7  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00e853ef  488d052a6f0c00          LEA RAX,[0xf4c320]
00e853f6  e885cf58ff              CALL 0x00412380
00e853fb  4889842458010000        MOV qword ptr [RSP + 0x158],RAX
00e85403  488b9c2410010000        MOV RBX,qword ptr [RSP + 0x110]
00e8540b  488b842470010000        MOV RAX,qword ptr [RSP + 0x170]
00e85413  e808a958ff              CALL 0x0040fd20
00e85418  488d0da1500b00          LEA RCX,[0xf3a4c0]
00e8541f  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e85427  48890a                  MOV qword ptr [RDX],RCX
00e8542a  833daf41410100          CMP dword ptr [0x022995e0],0x0
00e85431  7410                    JZ 0x00e85443
00e85433  e888e85eff              CALL 0x00473cc0
00e85438  498903                  MOV qword ptr [R11],RAX
00e8543b  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00e8543f  49897308                MOV qword ptr [R11 + 0x8],RSI
00e85443  48894208                MOV qword ptr [RDX + 0x8],RAX
00e85447  488b842460010000        MOV RAX,qword ptr [RSP + 0x160]
00e8544f  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00e85457  e8c4a858ff              CALL 0x0040fd20
00e8545c  488d0d5d500b00          LEA RCX,[0xf3a4c0]
00e85463  488b942458010000        MOV RDX,qword ptr [RSP + 0x158]
00e8546b  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e8546f  833d6a41410100          CMP dword ptr [0x022995e0],0x0
00e85476  7410                    JZ 0x00e85488
00e85478  e843e85eff              CALL 0x00473cc0
00e8547d  498903                  MOV qword ptr [R11],RAX
00e85480  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e85484  4d894308                MOV qword ptr [R11 + 0x8],R8
00e85488  48894218                MOV qword ptr [RDX + 0x18],RAX
00e8548c  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e85494  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e8549c  4889d1                  MOV RCX,RDX
00e8549f  bf02000000              MOV EDI,0x2
00e854a4  4889fe                  MOV RSI,RDI
00e854a7  e8f469e9ff              CALL 0x00d1bea0
00e854ac  b890010000              MOV EAX,0x190
00e854b1  bbe9030000              MOV EBX,0x3e9
00e854b6  488d0d1f452900          LEA RCX,[0x11199dc]
00e854bd  bf24000000              MOV EDI,0x24
00e854c2  4881c470030000          ADD RSP,0x370
00e854c9  5d                      POP RBP
00e854ca  c3                      RET
00e854cb  488b8c2488030000        MOV RCX,qword ptr [RSP + 0x388]
00e854d3  488b9140010000          MOV RDX,qword ptr [RCX + 0x140]
00e854da  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e854e2  ffd2                    CALL RDX
00e854e4  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e854ec  488d05ed521800          LEA RAX,[0x100a7e0]
00e854f3  e888ce58ff              CALL 0x00412380
00e854f8  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e85500  48894808                MOV qword ptr [RAX + 0x8],RCX
00e85504  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e8550c  48894810                MOV qword ptr [RAX + 0x10],RCX
00e85510  833dc940410100          CMP dword ptr [0x022995e0],0x0
00e85517  750a                    JNZ 0x00e85523
00e85519  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e85521  eb10                    JMP 0x00e85533
00e85523  e878e75eff              CALL 0x00473ca0
00e85528  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e85530  498913                  MOV qword ptr [R11],RDX
00e85533  4889842420010000        MOV qword ptr [RSP + 0x120],RAX
00e8553b  488910                  MOV qword ptr [RAX],RDX
00e8553e  488d1d5b15c700          LEA RBX,[0x1af6aa0]
00e85545  4889c1                  MOV RCX,RAX
00e85548  488d05510a1200          LEA RAX,[0xfa5fa0]
00e8554f  e82caa58ff              CALL 0x0040ff80
00e85554  4885c0                  TEST RAX,RAX
00e85557  743c                    JZ 0x00e85595
00e85559  488d0d4015c700          LEA RCX,[0x1af6aa0]
00e85560  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e85568  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e85570  4889942498010000        MOV qword ptr [RSP + 0x198],RDX
00e85578  488d0561491800          LEA RAX,[0x1009ee0]
00e8557f  488d9c2490010000        LEA RBX,[RSP + 0x190]
00e85587  e834a558ff              CALL 0x0040fac0
00e8558c  488d0d055ec700          LEA RCX,[0x1afb398]
00e85593  eb3a                    JMP 0x00e855cf
00e85595  488d0d0415c700          LEA RCX,[0x1af6aa0]
00e8559c  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e855a4  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00e855ac  4889942488010000        MOV qword ptr [RSP + 0x188],RDX
00e855b4  488d05c5741700          LEA RAX,[0xffca80]
00e855bb  488d9c2480010000        LEA RBX,[RSP + 0x180]
00e855c3  e8f8a458ff              CALL 0x0040fac0
00e855c8  488d0df15dc700          LEA RCX,[0x1afb3c0]
00e855cf  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e855d7  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e855db  833dfe3f410100          CMP dword ptr [0x022995e0],0x0
00e855e2  7410                    JZ 0x00e855f4
00e855e4  e8d7e65eff              CALL 0x00473cc0
00e855e9  498903                  MOV qword ptr [R11],RAX
00e855ec  4c8b4248                MOV R8,qword ptr [RDX + 0x48]
00e855f0  4d894308                MOV qword ptr [R11 + 0x8],R8
00e855f4  48894248                MOV qword ptr [RDX + 0x48],RAX
00e855f8  488bb42478010000        MOV RSI,qword ptr [RSP + 0x178]
00e85600  48837e3000              CMP qword ptr [RSI + 0x30],0x0
00e85605  0f84c3020000            JZ 0x00e858ce
00e8560b  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e85613  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e8561b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e85620  e8fb54e9ff              CALL 0x00d1ab20
00e85625  440f11bc24e8020000      MOVUPS xmmword ptr [RSP + 0x2e8],XMM15
00e8562e  488dbc24f0020000        LEA RDI,[RSP + 0x2f0]
00e85636  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e8563f  90                      NOP
00e85640  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85645  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8564a  e833ed5eff              CALL 0x00474382
00e8564f  488b6d00                MOV RBP,qword ptr [RBP]
00e85653  488b8c2480030000        MOV RCX,qword ptr [RSP + 0x380]
00e8565b  488b5118                MOV RDX,qword ptr [RCX + 0x18]
00e8565f  488b7120                MOV RSI,qword ptr [RCX + 0x20]
00e85663  488b5218                MOV RDX,qword ptr [RDX + 0x18]
00e85667  4889c7                  MOV RDI,RAX
00e8566a  4889f0                  MOV RAX,RSI
00e8566d  4889de                  MOV RSI,RBX
00e85670  488b9c2488030000        MOV RBX,qword ptr [RSP + 0x388]
00e85678  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e85680  ffd2                    CALL RDX
00e85682  488b1424                MOV RDX,qword ptr [RSP]
00e85686  48899424e8020000        MOV qword ptr [RSP + 0x2e8],RDX
00e8568e  488dbc24f0020000        LEA RDI,[RSP + 0x2f0]
00e85696  488d742408              LEA RSI,[RSP + 0x8]
00e8569b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e856a0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e856a5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e856aa  e821f05eff              CALL 0x004746d0
00e856af  488b6d00                MOV RBP,qword ptr [RBP]
00e856b3  488b9424e8020000        MOV RDX,qword ptr [RSP + 0x2e8]
00e856bb  4889942460020000        MOV qword ptr [RSP + 0x260],RDX
00e856c3  488dbc2468020000        LEA RDI,[RSP + 0x268]
00e856cb  488db424f0020000        LEA RSI,[RSP + 0x2f0]
00e856d3  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e856dc  0f1f4000                NOP dword ptr [RAX]
00e856e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e856e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e856ea  e8e1ef5eff              CALL 0x004746d0
00e856ef  488b6d00                MOV RBP,qword ptr [RBP]
00e856f3  4885c0                  TEST RAX,RAX
00e856f6  7524                    JNZ 0x00e8571c
00e856f8  488b942490020000        MOV RDX,qword ptr [RSP + 0x290]
00e85700  4c8b842498020000        MOV R8,qword ptr [RSP + 0x298]
00e85708  4c89842410010000        MOV qword ptr [RSP + 0x110],R8
00e85710  488bb42478010000        MOV RSI,qword ptr [RSP + 0x178]
00e85718  31c0                    XOR EAX,EAX
00e8571a  eb44                    JMP 0x00e85760
00e8571c  48898c24e8000000        MOV qword ptr [RSP + 0xe8],RCX
00e85724  488b1d6dcc3d01          MOV RBX,qword ptr [0x02262398]
00e8572b  488d058e9b1000          LEA RAX,[0xf8f2c0]
00e85732  e8090e59ff              CALL 0x00416540
00e85737  488b08                  MOV RCX,qword ptr [RAX]
00e8573a  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e8573e  b8f4010000              MOV EAX,0x1f4
00e85743  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00e8574b  4881c470030000          ADD RSP,0x370
00e85752  5d                      POP RBP
00e85753  c3                      RET
00e85754  4883c220                ADD RDX,0x20
00e85758  48ffc0                  INC RAX
00e8575b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e85760  4c39c0                  CMP RAX,R8
00e85763  0f8de2000000            JGE 0x00e8584b
00e85769  4889842408010000        MOV qword ptr [RSP + 0x108],RAX
00e85771  4889942450010000        MOV qword ptr [RSP + 0x150],RDX
00e85779  4c8b4a08                MOV R9,qword ptr [RDX + 0x8]
00e8577d  4c898c2400010000        MOV qword ptr [RSP + 0x100],R9
00e85785  488b4e30                MOV RCX,qword ptr [RSI + 0x30]
00e85789  488b1a                  MOV RBX,qword ptr [RDX]
00e8578c  48899c2470010000        MOV qword ptr [RSP + 0x170],RBX
00e85794  4c39c9                  CMP RCX,R9
00e85797  7404                    JZ 0x00e8579d
00e85799  31c9                    XOR ECX,ECX
00e8579b  eb3b                    JMP 0x00e857d8
00e8579d  488b4628                MOV RAX,qword ptr [RSI + 0x28]
00e857a1  e8da1f58ff              CALL 0x00407780
00e857a6  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e857ae  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e857b6  488bb42478010000        MOV RSI,qword ptr [RSP + 0x178]
00e857be  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e857c6  4c8b8c2400010000        MOV R9,qword ptr [RSP + 0x100]
00e857ce  89c1                    MOV ECX,EAX
00e857d0  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e857d8  84c9                    TEST CL,CL
00e857da  7407                    JZ 0x00e857e3
00e857dc  b901000000              MOV ECX,0x1
00e857e1  eb5d                    JMP 0x00e85840
00e857e3  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e857eb  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e857f3  e86821e9ff              CALL 0x00d17960
00e857f8  488b8c2400010000        MOV RCX,qword ptr [RSP + 0x100]
00e85800  4839cb                  CMP RBX,RCX
00e85803  7404                    JZ 0x00e85809
00e85805  31c0                    XOR EAX,EAX
00e85807  eb10                    JMP 0x00e85819
00e85809  4889d9                  MOV RCX,RBX
00e8580c  488b9c2470010000        MOV RBX,qword ptr [RSP + 0x170]
00e85814  e8671f58ff              CALL 0x00407780
00e85819  488b942450010000        MOV RDX,qword ptr [RSP + 0x150]
00e85821  488bb42478010000        MOV RSI,qword ptr [RSP + 0x178]
00e85829  4c8b842410010000        MOV R8,qword ptr [RSP + 0x110]
00e85831  89c1                    MOV ECX,EAX
00e85833  488b842408010000        MOV RAX,qword ptr [RSP + 0x108]
00e8583b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00e85840  84c9                    TEST CL,CL
00e85842  0f840cffffff            JZ 0x00e85754
00e85848  4c39c0                  CMP RAX,R8
00e8584b  0f8db5030000            JGE 0x00e85c06
00e85851  488b5650                MOV RDX,qword ptr [RSI + 0x50]
00e85855  4885d2                  TEST RDX,RDX
00e85858  7474                    JZ 0x00e858ce
00e8585a  803a00                  CMP byte ptr [RDX],0x0
00e8585d  756f                    JNZ 0x00e858ce
00e8585f  488d05ba6a0c00          LEA RAX,[0xf4c320]
00e85866  e815cb58ff              CALL 0x00412380
00e8586b  488d0d4e4c0b00          LEA RCX,[0xf3a4c0]
00e85872  488908                  MOV qword ptr [RAX],RCX
00e85875  488d1594c1c600          LEA RDX,[0x1af1a10]
00e8587c  48895008                MOV qword ptr [RAX + 0x8],RDX
00e85880  48894810                MOV qword ptr [RAX + 0x10],RCX
00e85884  488d0d95c1c600          LEA RCX,[0x1af1a20]
00e8588b  48894818                MOV qword ptr [RAX + 0x18],RCX
00e8588f  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e85897  4889c1                  MOV RCX,RAX
00e8589a  bf02000000              MOV EDI,0x2
00e8589f  4889fe                  MOV RSI,RDI
00e858a2  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e858aa  e8f165e9ff              CALL 0x00d1bea0
00e858af  b890010000              MOV EAX,0x190
00e858b4  bbe9030000              MOV EBX,0x3e9
00e858b9  488d0dd5582800          LEA RCX,[0x110b195]
00e858c0  bf1a000000              MOV EDI,0x1a
00e858c5  4881c470030000          ADD RSP,0x370
00e858cc  5d                      POP RBP
00e858cd  c3                      RET
00e858ce  488dbc2400020000        LEA RDI,[RSP + 0x200]
00e858d6  488d7fe0                LEA RDI,[RDI + -0x20]
00e858da  660f1f440000            NOP word ptr [RAX + RAX*0x1]
00e858e0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e858e5  488d6c24f0              LEA RBP,[RSP + -0x10]
00e858ea  e89cea5eff              CALL 0x0047438b
00e858ef  488b6d00                MOV RBP,qword ptr [RBP]
00e858f3  4889e7                  MOV RDI,RSP
00e858f6  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00e858ff  90                      NOP
00e85900  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85905  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8590a  e8dded5eff              CALL 0x004746ec
00e8590f  488b6d00                MOV RBP,qword ptr [RBP]
00e85913  488b842480030000        MOV RAX,qword ptr [RSP + 0x380]
00e8591b  488b9c2488030000        MOV RBX,qword ptr [RSP + 0x388]
00e85923  488b8c2490030000        MOV RCX,qword ptr [RSP + 0x390]
00e8592b  e8d0030000              CALL 0x00e85d00
00e85930  488d742460              LEA RSI,[RSP + 0x60]
00e85935  4889fa                  MOV RDX,RDI
00e85938  488dbc2400020000        LEA RDI,[RSP + 0x200]
00e85940  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85945  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8594a  e89ded5eff              CALL 0x004746ec
00e8594f  488b6d00                MOV RBP,qword ptr [RBP]
00e85953  488dbc24a0010000        LEA RDI,[RSP + 0x1a0]
00e8595b  488db42400020000        LEA RSI,[RSP + 0x200]
00e85963  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00e85968  488d6c24f0              LEA RBP,[RSP + -0x10]
00e8596d  e87aed5eff              CALL 0x004746ec
00e85972  488b6d00                MOV RBP,qword ptr [RBP]
00e85976  4885d2                  TEST RDX,RDX
00e85979  0f854c020000            JNZ 0x00e85bcb
00e8597f  90                      NOP
00e85980  84c0                    TEST AL,AL
00e85982  0f84c2000000            JZ 0x00e85a4a
00e85988  48899c2430010000        MOV qword ptr [RSP + 0x130],RBX
00e85990  48898c24d8000000        MOV qword ptr [RSP + 0xd8],RCX
00e85998  488d0581690c00          LEA RAX,[0xf4c320]
00e8599f  90                      NOP
00e859a0  e8dbc958ff              CALL 0x00412380
00e859a5  4889842448010000        MOV qword ptr [RSP + 0x148],RAX
00e859ad  488d0d0c4b0b00          LEA RCX,[0xf3a4c0]
00e859b4  488908                  MOV qword ptr [RAX],RCX
00e859b7  488d1582c0c600          LEA RDX,[0x1af1a40]
00e859be  48895008                MOV qword ptr [RAX + 0x8],RDX
00e859c2  488b9c24d8000000        MOV RBX,qword ptr [RSP + 0xd8]
00e859ca  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00e859d2  e849a358ff              CALL 0x0040fd20
00e859d7  488d0de24a0b00          LEA RCX,[0xf3a4c0]
00e859de  488b942448010000        MOV RDX,qword ptr [RSP + 0x148]
00e859e6  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e859ea  833def3b410100          CMP dword ptr [0x022995e0],0x0
00e859f1  7410                    JZ 0x00e85a03
00e859f3  e8c8e25eff              CALL 0x00473cc0
00e859f8  498903                  MOV qword ptr [R11],RAX
00e859fb  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e859ff  4d894308                MOV qword ptr [R11 + 0x8],R8
00e85a03  48894218                MOV qword ptr [RDX + 0x18],RAX
00e85a07  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e85a0f  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e85a17  4889d1                  MOV RCX,RDX
00e85a1a  bf02000000              MOV EDI,0x2
00e85a1f  4889fe                  MOV RSI,RDI
00e85a22  e87964e9ff              CALL 0x00d1bea0
00e85a27  b890010000              MOV EAX,0x190
00e85a2c  bbe9030000              MOV EBX,0x3e9
00e85a31  488b8c2430010000        MOV RCX,qword ptr [RSP + 0x130]
00e85a39  488bbc24d8000000        MOV RDI,qword ptr [RSP + 0xd8]
00e85a41  4881c470030000          ADD RSP,0x370
00e85a48  5d                      POP RBP
00e85a49  c3                      RET
00e85a4a  488d052f981f00          LEA RAX,[0x107f280]
00e85a51  488d9c24a0010000        LEA RBX,[RSP + 0x1a0]
00e85a59  e862a058ff              CALL 0x0040fac0
00e85a5e  4889c3                  MOV RBX,RAX
00e85a61  488d0518981f00          LEA RAX,[0x107f280]
00e85a68  e8f3c169ff              CALL 0x00521c60
00e85a6d  48899c24f0000000        MOV qword ptr [RSP + 0xf0],RBX
00e85a75  48898c24f8000000        MOV qword ptr [RSP + 0xf8],RCX
00e85a7d  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00e85a85  488b942488030000        MOV RDX,qword ptr [RSP + 0x388]
00e85a8d  488b9240010000          MOV RDX,qword ptr [RDX + 0x140]
00e85a94  488b842490030000        MOV RAX,qword ptr [RSP + 0x390]
00e85a9c  ffd2                    CALL RDX
00e85a9e  4889842468010000        MOV qword ptr [RSP + 0x168],RAX
00e85aa6  488d05334d1800          LEA RAX,[0x100a7e0]
00e85aad  e8cec858ff              CALL 0x00412380
00e85ab2  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00e85aba  48894808                MOV qword ptr [RAX + 0x8],RCX
00e85abe  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00e85ac6  48894810                MOV qword ptr [RAX + 0x10],RCX
00e85aca  833d0f3b410100          CMP dword ptr [0x022995e0],0x0
00e85ad1  750d                    JNZ 0x00e85ae0
00e85ad3  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e85adb  eb13                    JMP 0x00e85af0
00e85ae0  e8bbe15eff              CALL 0x00473ca0
00e85ae5  488b942438010000        MOV RDX,qword ptr [RSP + 0x138]
00e85aed  498913                  MOV qword ptr [R11],RDX
00e85af0  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00e85af8  488910                  MOV qword ptr [RAX],RDX
00e85afb  488d1d9e0fc700          LEA RBX,[0x1af6aa0]
00e85b02  4889c1                  MOV RCX,RAX
00e85b05  488d0594041200          LEA RAX,[0xfa5fa0]
00e85b0c  e86fa458ff              CALL 0x0040ff80
00e85b11  4885c0                  TEST RAX,RAX
00e85b14  743c                    JZ 0x00e85b52
00e85b16  488d0d830fc700          LEA RCX,[0x1af6aa0]
00e85b1d  48898c2490010000        MOV qword ptr [RSP + 0x190],RCX
00e85b25  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e85b2d  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00e85b35  488d05a4431800          LEA RAX,[0x1009ee0]
00e85b3c  488d9c2490010000        LEA RBX,[RSP + 0x190]
00e85b44  e8779f58ff              CALL 0x0040fac0
00e85b49  488d0d4858c700          LEA RCX,[0x1afb398]
00e85b50  eb3a                    JMP 0x00e85b8c
00e85b52  488d0d470fc700          LEA RCX,[0x1af6aa0]
00e85b59  48898c2480010000        MOV qword ptr [RSP + 0x180],RCX
00e85b61  488b8c2418010000        MOV RCX,qword ptr [RSP + 0x118]
00e85b69  48898c2488010000        MOV qword ptr [RSP + 0x188],RCX
00e85b71  488d05086f1700          LEA RAX,[0xffca80]
00e85b78  488d9c2480010000        LEA RBX,[RSP + 0x180]
00e85b80  e83b9f58ff              CALL 0x0040fac0
00e85b85  488d0d3458c700          LEA RCX,[0x1afb3c0]
00e85b8c  488b942468010000        MOV RDX,qword ptr [RSP + 0x168]
00e85b94  48894a40                MOV qword ptr [RDX + 0x40],RCX
00e85b98  833d413a410100          CMP dword ptr [0x022995e0],0x0
00e85b9f  90                      NOP
00e85ba0  7410                    JZ 0x00e85bb2
00e85ba2  e819e15eff              CALL 0x00473cc0
00e85ba7  498903                  MOV qword ptr [R11],RAX
00e85baa  488b7248                MOV RSI,qword ptr [RDX + 0x48]
00e85bae  49897308                MOV qword ptr [R11 + 0x8],RSI
00e85bb2  48894248                MOV qword ptr [RDX + 0x48],RAX
00e85bb6  b8c8000000              MOV EAX,0xc8
00e85bbb  31db                    XOR EBX,EBX
00e85bbd  31c9                    XOR ECX,ECX
00e85bbf  4889df                  MOV RDI,RBX
00e85bc2  4881c470030000          ADD RSP,0x370
00e85bc9  5d                      POP RBP
00e85bca  c3                      RET
00e85bcb  4c898424e0000000        MOV qword ptr [RSP + 0xe0],R8
00e85bd3  488b1dbec73d01          MOV RBX,qword ptr [0x02262398]
00e85bda  488d05df961000          LEA RAX,[0xf8f2c0]
00e85be1  4c89c1                  MOV RCX,R8
00e85be4  e8570959ff              CALL 0x00416540
00e85be9  488b08                  MOV RCX,qword ptr [RAX]
00e85bec  488b7808                MOV RDI,qword ptr [RAX + 0x8]
00e85bf0  b8f4010000              MOV EAX,0x1f4
00e85bf5  488b9c24e0000000        MOV RBX,qword ptr [RSP + 0xe0]
00e85bfd  4881c470030000          ADD RSP,0x370
00e85c04  5d                      POP RBP
00e85c05  c3                      RET
00e85c06  488d0513670c00          LEA RAX,[0xf4c320]
00e85c0d  e86ec758ff              CALL 0x00412380
00e85c12  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00e85c1a  488d0d9f480b00          LEA RCX,[0xf3a4c0]
00e85c21  488908                  MOV qword ptr [RAX],RCX
00e85c24  488d1505bec600          LEA RDX,[0x1af1a30]
00e85c2b  48895008                MOV qword ptr [RAX + 0x8],RDX
00e85c2f  488b942478010000        MOV RDX,qword ptr [RSP + 0x178]
00e85c37  488b5a28                MOV RBX,qword ptr [RDX + 0x28]
00e85c3b  488b5230                MOV RDX,qword ptr [RDX + 0x30]
00e85c3f  4889d8                  MOV RAX,RBX
00e85c42  4889d3                  MOV RBX,RDX
00e85c45  e8d6a058ff              CALL 0x0040fd20
00e85c4a  488d0d6f480b00          LEA RCX,[0xf3a4c0]
00e85c51  488b942440010000        MOV RDX,qword ptr [RSP + 0x140]
00e85c59  48894a10                MOV qword ptr [RDX + 0x10],RCX
00e85c5d  833d7c39410100          CMP dword ptr [0x022995e0],0x0
00e85c64  7410                    JZ 0x00e85c76
00e85c66  e855e05eff              CALL 0x00473cc0
00e85c6b  498903                  MOV qword ptr [R11],RAX
00e85c6e  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00e85c72  4d894308                MOV qword ptr [R11 + 0x8],R8
00e85c76  48894218                MOV qword ptr [RDX + 0x18],RAX
00e85c7a  488b842488030000        MOV RAX,qword ptr [RSP + 0x388]
00e85c82  488b9c2490030000        MOV RBX,qword ptr [RSP + 0x390]
00e85c8a  4889d1                  MOV RCX,RDX
00e85c8d  bf02000000              MOV EDI,0x2
00e85c92  4889fe                  MOV RSI,RDI
00e85c95  e80662e9ff              CALL 0x00d1bea0
00e85c9a  b890010000              MOV EAX,0x190
00e85c9f  bbe9030000              MOV EBX,0x3e9
00e85ca4  488d0d1add2800          LEA RCX,[0x11139c5]
00e85cab  bf20000000              MOV EDI,0x20
00e85cb0  4881c470030000          ADD RSP,0x370
00e85cb7  5d                      POP RBP
00e85cb8  c3                      RET
00e85cb9  4889442408              MOV qword ptr [RSP + 0x8],RAX
00e85cbe  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00e85cc3  48894c2418              MOV qword ptr [RSP + 0x18],RCX
00e85cc8  e813c15eff              CALL 0x00471de0
00e85ccd  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00e85cd2  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00e85cd7  488b4c2418              MOV RCX,qword ptr [RSP + 0x18]
00e85cdc  0f1f4000                NOP dword ptr [RAX]
00e85ce0  e99bf4ffff              JMP 0x00e85180
