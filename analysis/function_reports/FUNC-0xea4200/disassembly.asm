// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1
// function_id: FUNC-0xea4200
// entry: 0xea4200  body_end(excl): 0xea4764
// instructions: 237

00ea4200  4c8da42400feffff        LEA R12,[RSP + -0x200]
00ea4208  4d3b6610                CMP R12,qword ptr [R14 + 0x10]
00ea420c  0f8632050000            JBE 0x00ea4744
00ea4212  55                      PUSH RBP
00ea4213  4889e5                  MOV RBP,RSP
00ea4216  4881ec78020000          SUB RSP,0x278
00ea421d  4889842488020000        MOV qword ptr [RSP + 0x288],RAX
00ea4225  48899c2490020000        MOV qword ptr [RSP + 0x290],RBX
00ea422d  488b4a08                MOV RCX,qword ptr [RDX + 0x8]
00ea4231  48898c2420010000        MOV qword ptr [RSP + 0x120],RCX
00ea4239  488d05e0242100          LEA RAX,[0x10b6720]
00ea4240  e83be156ff              CALL 0x00412380
00ea4245  4889842440010000        MOV qword ptr [RSP + 0x140],RAX
00ea424d  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00ea4255  488b91a8010000          MOV RDX,qword ptr [RCX + 0x1a8]
00ea425c  488d1d7d150700          LEA RBX,[0xf157e0]
00ea4263  4889c6                  MOV RSI,RAX
00ea4266  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea426e  4889f1                  MOV RCX,RSI
00ea4271  ffd2                    CALL RDX
00ea4273  4885c0                  TEST RAX,RAX
00ea4276  0f84c5010000            JZ 0x00ea4441
00ea427c  488b4818                MOV RCX,qword ptr [RAX + 0x18]
00ea4280  4889d8                  MOV RAX,RBX
00ea4283  ffd1                    CALL RCX
00ea4285  4889842438010000        MOV qword ptr [RSP + 0x138],RAX
00ea428d  48899c2408010000        MOV qword ptr [RSP + 0x108],RBX
00ea4295  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00ea429d  488b91f0000000          MOV RDX,qword ptr [RCX + 0xf0]
00ea42a4  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea42ac  ffd2                    CALL RDX
00ea42ae  4889842430010000        MOV qword ptr [RSP + 0x130],RAX
00ea42b6  48899c2400010000        MOV qword ptr [RSP + 0x100],RBX
00ea42be  488d055b800a00          LEA RAX,[0xf4c320]
00ea42c5  e8b6e056ff              CALL 0x00412380
00ea42ca  4889842428010000        MOV qword ptr [RSP + 0x128],RAX
00ea42d2  488b9c2408010000        MOV RBX,qword ptr [RSP + 0x108]
00ea42da  488b842438010000        MOV RAX,qword ptr [RSP + 0x138]
00ea42e2  e839ba56ff              CALL 0x0040fd20
00ea42e7  488d0dd2610900          LEA RCX,[0xf3a4c0]
00ea42ee  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00ea42f6  48890a                  MOV qword ptr [RDX],RCX
00ea42f9  833de0523f0100          CMP dword ptr [0x022995e0],0x0
00ea4300  7410                    JZ 0x00ea4312
00ea4302  e8b9f95cff              CALL 0x00473cc0
00ea4307  498903                  MOV qword ptr [R11],RAX
00ea430a  488b7208                MOV RSI,qword ptr [RDX + 0x8]
00ea430e  49897308                MOV qword ptr [R11 + 0x8],RSI
00ea4312  48894208                MOV qword ptr [RDX + 0x8],RAX
00ea4316  488b842430010000        MOV RAX,qword ptr [RSP + 0x130]
00ea431e  488b9c2400010000        MOV RBX,qword ptr [RSP + 0x100]
00ea4326  e8f5b956ff              CALL 0x0040fd20
00ea432b  488d0d8e610900          LEA RCX,[0xf3a4c0]
00ea4332  488b942428010000        MOV RDX,qword ptr [RSP + 0x128]
00ea433a  48894a10                MOV qword ptr [RDX + 0x10],RCX
00ea433e  833d9b523f0100          CMP dword ptr [0x022995e0],0x0
00ea4345  7410                    JZ 0x00ea4357
00ea4347  e874f95cff              CALL 0x00473cc0
00ea434c  498903                  MOV qword ptr [R11],RAX
00ea434f  4c8b4218                MOV R8,qword ptr [RDX + 0x18]
00ea4353  4d894308                MOV qword ptr [R11 + 0x8],R8
00ea4357  48894218                MOV qword ptr [RDX + 0x18],RAX
00ea435b  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00ea4363  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00ea436b  4889d1                  MOV RCX,RDX
00ea436e  bf02000000              MOV EDI,0x2
00ea4373  4889fe                  MOV RSI,RDI
00ea4376  e8257be7ff              CALL 0x00d1bea0
00ea437b  488b1d16e03b01          MOV RBX,qword ptr [0x02262398]
00ea4382  488d0537af0e00          LEA RAX,[0xf8f2c0]
00ea4389  b9e9030000              MOV ECX,0x3e9
00ea438e  e8ad2157ff              CALL 0x00416540
00ea4393  488b10                  MOV RDX,qword ptr [RAX]
00ea4396  4c8b4008                MOV R8,qword ptr [RAX + 0x8]
00ea439a  440f11bc2420020000      MOVUPS xmmword ptr [RSP + 0x220],XMM15
00ea43a3  488dbc2428020000        LEA RDI,[RSP + 0x228]
00ea43ab  488d7fd0                LEA RDI,[RDI + -0x30]
00ea43af  660f1f840000000000      NOP word ptr [RAX + RAX*0x1]
00ea43b8  0f1f840000000000        NOP dword ptr [RAX + RAX*0x1]
00ea43c0  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea43c5  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea43ca  e8c1ff5cff              CALL 0x00474390
00ea43cf  488b6d00                MOV RBP,qword ptr [RBP]
00ea43d3  4c8d0d26e12400          LEA R9,[0x10f2500]
00ea43da  4c898c2458020000        MOV qword ptr [RSP + 0x258],R9
00ea43e2  48c784246002000006000000  MOV qword ptr [RSP + 0x260],0x6
00ea43ee  4889942468020000        MOV qword ptr [RSP + 0x268],RDX
00ea43f6  4c89842470020000        MOV qword ptr [RSP + 0x270],R8
00ea43fe  488d053b1d1b00          LEA RAX,[0x1056140]
00ea4405  488d9c2420020000        LEA RBX,[RSP + 0x220]
00ea440d  e8aeb656ff              CALL 0x0040fac0
00ea4412  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00ea441a  488b5228                MOV RDX,qword ptr [RDX + 0x28]
00ea441e  bbc8000000              MOV EBX,0xc8
00ea4423  488d0d161d1b00          LEA RCX,[0x1056140]
00ea442a  4889c7                  MOV RDI,RAX
00ea442d  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea4435  ffd2                    CALL RDX
00ea4437  4881c478020000          ADD RSP,0x278
00ea443e  5d                      POP RBP
00ea443f  90                      NOP
00ea4440  c3                      RET
00ea4441  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00ea4449  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00ea4451  e8ca66e7ff              CALL 0x00d1ab20
00ea4456  4883fb06                CMP RBX,0x6
00ea445a  7c05                    JL 0x00ea4461
00ea445c  bb06000000              MOV EBX,0x6
00ea4461  488b1548df3b01          MOV RDX,qword ptr [0x022623b0]
00ea4468  0f100d79d5c500          MOVUPS XMM1,xmmword ptr [0x01b019e8]
00ea446f  0f118c2488010000        MOVUPS xmmword ptr [RSP + 0x188],XMM1
00ea4477  0f100d7ad5c500          MOVUPS XMM1,xmmword ptr [0x01b019f8]
00ea447e  0f118c2498010000        MOVUPS xmmword ptr [RSP + 0x198],XMM1
00ea4486  0f100d7bd5c500          MOVUPS XMM1,xmmword ptr [0x01b01a08]
00ea448d  0f118c24a8010000        MOVUPS xmmword ptr [RSP + 0x1a8],XMM1
00ea4495  0f100d7cd5c500          MOVUPS XMM1,xmmword ptr [0x01b01a18]
00ea449c  0f118c24b8010000        MOVUPS xmmword ptr [RSP + 0x1b8],XMM1
00ea44a4  4c8b9c2440010000        MOV R11,qword ptr [RSP + 0x140]
00ea44ac  4d8b23                  MOV R12,qword ptr [R11]
00ea44af  498b4b08                MOV RCX,qword ptr [R11 + 0x8]
00ea44b3  4c89a42490010000        MOV qword ptr [RSP + 0x190],R12
00ea44bb  48898c2498010000        MOV qword ptr [RSP + 0x198],RCX
00ea44c3  48898424b0010000        MOV qword ptr [RSP + 0x1b0],RAX
00ea44cb  48899c24b8010000        MOV qword ptr [RSP + 0x1b8],RBX
00ea44d3  f20f10842488010000      MOVSD XMM0,qword ptr [RSP + 0x188]
00ea44dc  488bbc24a0010000        MOV RDI,qword ptr [RSP + 0x1a0]
00ea44e4  488bb424a8010000        MOV RSI,qword ptr [RSP + 0x1a8]
00ea44ec  4c8b9424c0010000        MOV R10,qword ptr [RSP + 0x1c0]
00ea44f4  4989c0                  MOV R8,RAX
00ea44f7  4989d9                  MOV R9,RBX
00ea44fa  4889d0                  MOV RAX,RDX
00ea44fd  4c89e3                  MOV RBX,R12
00ea4500  e83b54e5ff              CALL 0x00cf9940
00ea4505  488b942420010000        MOV RDX,qword ptr [RSP + 0x120]
00ea450d  4c8b5a18                MOV R11,qword ptr [RDX + 0x18]
00ea4511  488b4220                MOV RAX,qword ptr [RDX + 0x20]
00ea4515  498b5328                MOV RDX,qword ptr [R11 + 0x28]
00ea4519  4889e7                  MOV RDI,RSP
00ea451c  488bb42440010000        MOV RSI,qword ptr [RSP + 0x140]
00ea4524  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea4529  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea452e  e857015dff              CALL 0x0047468a
00ea4533  488b6d00                MOV RBP,qword ptr [RBP]
00ea4537  488b9c2488020000        MOV RBX,qword ptr [RSP + 0x288]
00ea453f  488b8c2490020000        MOV RCX,qword ptr [RSP + 0x290]
00ea4547  ffd2                    CALL RDX
00ea4549  4885ff                  TEST RDI,RDI
00ea454c  757f                    JNZ 0x00ea45cd
00ea454e  48898c24f0000000        MOV qword ptr [RSP + 0xf0],RCX
00ea4556  48899c24e8000000        MOV qword ptr [RSP + 0xe8],RBX
00ea455e  4889842418010000        MOV qword ptr [RSP + 0x118],RAX
00ea4566  488b842488020000        MOV RAX,qword ptr [RSP + 0x288]
00ea456e  488b9c2490020000        MOV RBX,qword ptr [RSP + 0x290]
00ea4576  e8452fe7ff              CALL 0x00d174c0
00ea457b  84c0                    TEST AL,AL
00ea457d  7545                    JNZ 0x00ea45c4
00ea457f  488b842418010000        MOV RAX,qword ptr [RSP + 0x118]
00ea4587  488b9c24e8000000        MOV RBX,qword ptr [RSP + 0xe8]
00ea458f  488b8c24f0000000        MOV RCX,qword ptr [RSP + 0xf0]
00ea4597  e824b856ff              CALL 0x0040fdc0
00ea459c  488b942488020000        MOV RDX,qword ptr [RSP + 0x288]
00ea45a4  488b92d0000000          MOV RDX,qword ptr [RDX + 0xd0]
00ea45ab  bbc8000000              MOV EBX,0xc8
00ea45b0  488d0d09c90d00          LEA RCX,[0xf80ec0]
00ea45b7  4889c7                  MOV RDI,RAX
00ea45ba  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea45c2  ffd2                    CALL RDX
00ea45c4  4881c478020000          ADD RSP,0x278
00ea45cb  5d                      POP RBP
00ea45cc  c3                      RET
00ea45cd  4c898424f8000000        MOV qword ptr [RSP + 0xf8],R8
00ea45d5  488b0dd4dd3b01          MOV RCX,qword ptr [0x022623b0]
00ea45dc  48898c2410010000        MOV qword ptr [RSP + 0x110],RCX
00ea45e4  4c89c0                  MOV RAX,R8
00ea45e7  bb0a000000              MOV EBX,0xa
00ea45ec  e86f8b5eff              CALL 0x0048d160
00ea45f1  0f100530d4c500          MOVUPS XMM0,xmmword ptr [0x01b01a28]
00ea45f8  0f11842448010000        MOVUPS xmmword ptr [RSP + 0x148],XMM0
00ea4600  0f100531d4c500          MOVUPS XMM0,xmmword ptr [0x01b01a38]
00ea4607  0f11842458010000        MOVUPS xmmword ptr [RSP + 0x158],XMM0
00ea460f  0f100532d4c500          MOVUPS XMM0,xmmword ptr [0x01b01a48]
00ea4616  0f11842468010000        MOVUPS xmmword ptr [RSP + 0x168],XMM0
00ea461e  0f100533d4c500          MOVUPS XMM0,xmmword ptr [0x01b01a58]
00ea4625  0f11842478010000        MOVUPS xmmword ptr [RSP + 0x178],XMM0
00ea462d  4889842450010000        MOV qword ptr [RSP + 0x150],RAX
00ea4635  48899c2458010000        MOV qword ptr [RSP + 0x158],RBX
00ea463d  f20f10842448010000      MOVSD XMM0,qword ptr [RSP + 0x148]
00ea4646  488bbc2460010000        MOV RDI,qword ptr [RSP + 0x160]
00ea464e  488bb42468010000        MOV RSI,qword ptr [RSP + 0x168]
00ea4656  4c8b842470010000        MOV R8,qword ptr [RSP + 0x170]
00ea465e  4c8b8c2478010000        MOV R9,qword ptr [RSP + 0x178]
00ea4666  4c8b942480010000        MOV R10,qword ptr [RSP + 0x180]
00ea466e  4889d9                  MOV RCX,RBX
00ea4671  4889c3                  MOV RBX,RAX
00ea4674  488b842410010000        MOV RAX,qword ptr [RSP + 0x110]
00ea467c  0f1f4000                NOP dword ptr [RAX]
00ea4680  e8bb52e5ff              CALL 0x00cf9940
00ea4685  488b1d0cdd3b01          MOV RBX,qword ptr [0x02262398]
00ea468c  488d052dac0e00          LEA RAX,[0xf8f2c0]
00ea4693  488b8c24f8000000        MOV RCX,qword ptr [RSP + 0xf8]
00ea469b  0f1f440000              NOP dword ptr [RAX + RAX*0x1]
00ea46a0  e89b1e57ff              CALL 0x00416540
00ea46a5  488b08                  MOV RCX,qword ptr [RAX]
00ea46a8  488b5008                MOV RDX,qword ptr [RAX + 0x8]
00ea46ac  440f11bc24c8010000      MOVUPS xmmword ptr [RSP + 0x1c8],XMM15
00ea46b5  488dbc24d0010000        LEA RDI,[RSP + 0x1d0]
00ea46bd  488d7fd0                LEA RDI,[RDI + -0x30]
00ea46c1  48896c24f0              MOV qword ptr [RSP + -0x10],RBP
00ea46c6  488d6c24f0              LEA RBP,[RSP + -0x10]
00ea46cb  e8c0fc5cff              CALL 0x00474390
00ea46d0  488b6d00                MOV RBP,qword ptr [RBP]
00ea46d4  488d3525de2400          LEA RSI,[0x10f2500]
00ea46db  4889b42400020000        MOV qword ptr [RSP + 0x200],RSI
00ea46e3  48c784240802000006000000  MOV qword ptr [RSP + 0x208],0x6
00ea46ef  48898c2410020000        MOV qword ptr [RSP + 0x210],RCX
00ea46f7  4889942418020000        MOV qword ptr [RSP + 0x218],RDX
00ea46ff  488d053a1a1b00          LEA RAX,[0x1056140]
00ea4706  488d9c24c8010000        LEA RBX,[RSP + 0x1c8]
00ea470e  e8adb356ff              CALL 0x0040fac0
00ea4713  488b8c2488020000        MOV RCX,qword ptr [RSP + 0x288]
00ea471b  488b4928                MOV RCX,qword ptr [RCX + 0x28]
00ea471f  bbc8000000              MOV EBX,0xc8
00ea4724  4889c7                  MOV RDI,RAX
00ea4727  488b842490020000        MOV RAX,qword ptr [RSP + 0x290]
00ea472f  4889ca                  MOV RDX,RCX
00ea4732  488d0d071a1b00          LEA RCX,[0x1056140]
00ea4739  ffd2                    CALL RDX
00ea473b  4881c478020000          ADD RSP,0x278
00ea4742  5d                      POP RBP
00ea4743  c3                      RET
00ea4744  4889442408              MOV qword ptr [RSP + 0x8],RAX
00ea4749  48895c2410              MOV qword ptr [RSP + 0x10],RBX
00ea474e  e8edd55cff              CALL 0x00471d40
00ea4753  488b442408              MOV RAX,qword ptr [RSP + 0x8]
00ea4758  488b5c2410              MOV RBX,qword ptr [RSP + 0x10]
00ea475d  0f1f00                  NOP dword ptr [RAX]
00ea4760  e99bfaffff              JMP 0x00ea4200
